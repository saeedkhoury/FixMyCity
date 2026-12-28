/// Removes hidden data (position, device, dates, comments) from uploaded
/// photos before they are stored (NFR-V1). Pure Dart, no packages.
///
/// Every function returns null for data it cannot read to the end, so the
/// caller refuses the photo instead of storing it with its metadata.
library;

import 'dart:typed_data';

/// The photo types a report accepts.
const Set<String> photoTypes = {'image/jpeg', 'image/png', 'image/webp'};

/// The type of a photo, read from its first bytes, or null when it is none of
/// [photoTypes]. Phones do not always say which type a chosen photo has.
String? photoTypeOf(Uint8List data) {
  bool has(int offset, List<int> bytes) {
    if (data.length < offset + bytes.length) return false;
    for (var i = 0; i < bytes.length; i++) {
      if (data[offset + i] != bytes[i]) return false;
    }
    return true;
  }

  if (has(0, [0xFF, 0xD8, 0xFF])) return 'image/jpeg';
  if (has(0, _pngSignature)) return 'image/png';
  if (has(0, 'RIFF'.codeUnits) && has(8, 'WEBP'.codeUnits)) {
    return 'image/webp';
  }
  return null;
}

/// [data] without metadata, or null when it is not a readable [type] photo.
Uint8List? stripPhotoMetadata(Uint8List data, String type) => switch (type) {
  'image/jpeg' => stripJpegMetadata(data),
  'image/png' => stripPngMetadata(data),
  'image/webp' => stripWebpMetadata(data),
  _ => null,
};

/// Removes metadata from a JPEG: APP1 (EXIF/XMP, can hold GPS), APP13
/// (IPTC), comments, and anything after the end-of-image marker (phones may
/// append a second image with its own EXIF there). Only the rotation is kept,
/// in a new EXIF block of its own: without it phone photos lie on their side.
Uint8List? stripJpegMetadata(Uint8List data) {
  if (data.length < 4 || data[0] != 0xFF || data[1] != 0xD8) return null;
  final kept = BytesBuilder(copy: false);
  int? orientation;
  var i = 2;
  while (i + 4 <= data.length) {
    if (data[i] != 0xFF) return null;
    final marker = data[i + 1];
    if (marker == 0xDA) {
      if (!_copyScan(data, i, kept)) return null;
      return (BytesBuilder(copy: false)
            ..add([0xFF, 0xD8])
            ..add(_orientationSegment(orientation))
            ..add(kept.takeBytes()))
          .takeBytes();
    }
    final length = (data[i + 2] << 8) | data[i + 3];
    final end = i + 2 + length;
    if (length < 2 || end > data.length) return null;
    final segment = Uint8List.sublistView(data, i, end);
    if (marker == 0xE1) orientation ??= _orientationOf(segment);
    final isMetadata = marker == 0xE1 || marker == 0xED || marker == 0xFE;
    if (!isMetadata) kept.add(segment);
    i = end;
  }
  return null;
}

/// Copies from the start of scan up to and including the first end-of-image
/// marker. Inside scan data 0xFF is always followed by 0x00 or a restart
/// marker, so the first FF D9 is the real end.
bool _copyScan(Uint8List data, int start, BytesBuilder out) {
  for (var j = start + 2; j + 1 < data.length; j++) {
    if (data[j] == 0xFF && data[j + 1] == 0xD9) {
      out.add(Uint8List.sublistView(data, start, j + 2));
      return true;
    }
  }
  return false;
}

const int _orientationTag = 0x0112;
const List<int> _exifHeader = [0x45, 0x78, 0x69, 0x66, 0, 0]; // "Exif"

/// The rotation (1 to 8) stored in an EXIF [segment], or null.
int? _orientationOf(Uint8List segment) {
  const tiff = 10; // marker, length and "Exif\0\0" come first
  if (segment.length < tiff + 8) return null;
  for (var i = 0; i < _exifHeader.length; i++) {
    if (segment[4 + i] != _exifHeader[i]) return null;
  }
  final view = ByteData.sublistView(segment, tiff);
  final endian = switch (view.getUint16(0)) {
    0x4949 => Endian.little,
    0x4D4D => Endian.big,
    _ => null,
  };
  if (endian == null) return null;
  final directory = view.getUint32(4, endian);
  if (directory + 2 > view.lengthInBytes) return null;
  final count = view.getUint16(directory, endian);
  for (var n = 0; n < count; n++) {
    final entry = directory + 2 + n * 12;
    if (entry + 12 > view.lengthInBytes) return null;
    if (view.getUint16(entry, endian) != _orientationTag) continue;
    final value = view.getUint16(entry + 8, endian);
    return value >= 1 && value <= 8 ? value : null;
  }
  return null;
}

/// An EXIF block that holds the rotation and nothing else.
List<int> _orientationSegment(int? orientation) {
  if (orientation == null || orientation == 1) return const [];
  return [
    ...[0xFF, 0xE1, 0x00, 0x22], // APP1, 34 bytes
    ..._exifHeader,
    ...[0x4D, 0x4D, 0x00, 0x2A, 0, 0, 0, 8], // big endian, directory at 8
    ...[0x00, 0x01], // one entry
    ...[0x01, 0x12, 0x00, 0x03, 0, 0, 0, 1, 0x00, orientation, 0, 0],
    ...[0, 0, 0, 0], // no further directory
  ];
}

const List<int> _pngSignature = [
  ...[0x89, 0x50, 0x4E, 0x47],
  ...[0x0D, 0x0A, 0x1A, 0x0A],
];

/// Chunks needed to draw a PNG as it was made. Everything else goes: EXIF,
/// texts (`tEXt`, `iTXt` with XMP), times and unknown chunks.
const Set<String> _pngDrawing = {
  ...{'IHDR', 'PLTE', 'IDAT', 'IEND', 'tRNS', 'bKGD', 'sBIT'},
  ...{'cHRM', 'gAMA', 'iCCP', 'sRGB', 'cICP', 'pHYs'},
  ...{'acTL', 'fcTL', 'fdAT'},
};

/// Removes metadata from a PNG, and anything after its last chunk.
Uint8List? stripPngMetadata(Uint8List data) {
  if (data.length < _pngSignature.length) return null;
  for (var i = 0; i < _pngSignature.length; i++) {
    if (data[i] != _pngSignature[i]) return null;
  }
  final view = ByteData.sublistView(data);
  final out = BytesBuilder(copy: false)..add(_pngSignature);
  var i = _pngSignature.length;
  var hasPixels = false;
  while (i + 12 <= data.length) {
    final end = i + 12 + view.getUint32(i); // length, name, data, checksum
    if (end > data.length) return null;
    final name = String.fromCharCodes(data, i + 4, i + 8);
    if (i == _pngSignature.length && name != 'IHDR') return null;
    if (_pngDrawing.contains(name)) {
      out.add(Uint8List.sublistView(data, i, end));
    }
    if (name == 'IDAT') hasPixels = true;
    if (name == 'IEND') return hasPixels ? out.takeBytes() : null;
    i = end;
  }
  return null;
}

/// Chunks needed to draw a WebP. `EXIF`, `XMP ` and unknown chunks go.
const Set<String> _webpDrawing = {
  ...{'VP8 ', 'VP8L', 'VP8X', 'ALPH', 'ICCP', 'ANIM', 'ANMF'},
};

/// The bits of the `VP8X` flags that announce EXIF and XMP.
const int _webpMetadataFlags = 0x08 | 0x04;

/// Removes metadata from a WebP, and anything after the image.
Uint8List? stripWebpMetadata(Uint8List data) {
  if (data.length < 20 ||
      String.fromCharCodes(data, 0, 4) != 'RIFF' ||
      String.fromCharCodes(data, 8, 12) != 'WEBP') {
    return null;
  }
  final view = ByteData.sublistView(data);
  final fileEnd = 8 + view.getUint32(4, Endian.little);
  if (fileEnd > data.length) return null;
  final chunks = BytesBuilder(copy: false);
  var i = 12;
  var hasPixels = false;
  while (i + 8 <= fileEnd) {
    final name = String.fromCharCodes(data, i, i + 4);
    final length = view.getUint32(i + 4, Endian.little);
    final end = i + 8 + length + (length.isOdd ? 1 : 0);
    if (end > fileEnd) return null;
    if (_webpDrawing.contains(name)) {
      final chunk = Uint8List.fromList(Uint8List.sublistView(data, i, end));
      if (name == 'VP8X' && length > 0) chunk[8] &= ~_webpMetadataFlags;
      chunks.add(chunk);
    }
    hasPixels |= name == 'VP8 ' || name == 'VP8L' || name == 'ANMF';
    i = end;
  }
  if (i != fileEnd || !hasPixels) return null;
  final body = chunks.takeBytes();
  final header = Uint8List.fromList(Uint8List.sublistView(data, 0, 12));
  ByteData.sublistView(header).setUint32(4, body.length + 4, Endian.little);
  return (BytesBuilder(copy: false)
        ..add(header)
        ..add(body))
      .takeBytes();
}
