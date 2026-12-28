/// Tiny photos built byte by byte, so the metadata tests need no files.
library;

import 'dart:convert';
import 'dart:typed_data';

const String secretText = 'GPS 32.7959 35.5300';
final List<int> secret = latin1.encode(secretText);

List<int> _u32(int v, {bool little = false}) {
  final data = ByteData(4)
    ..setUint32(0, v, little ? Endian.little : Endian.big);
  return data.buffer.asUint8List();
}

/// A PNG chunk. The checksum is not checked by the code under test.
List<int> pngChunk(String name, List<int> data) => [
  ..._u32(data.length),
  ...latin1.encode(name),
  ...data,
  ...[1, 2, 3, 4],
];

Uint8List pngPhoto({
  List<List<int>> extra = const [],
  List<int> after = const [],
}) => Uint8List.fromList([
  ...[0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A],
  ...pngChunk('IHDR', List.filled(13, 1)),
  for (final c in extra) ...c,
  ...pngChunk('IDAT', [7, 7, 7]),
  ...pngChunk('IEND', []),
  ...after,
]);

List<int> webpChunk(String name, List<int> data) => [
  ...latin1.encode(name),
  ..._u32(data.length, little: true),
  ...data,
  if (data.length.isOdd) 0,
];

Uint8List webpPhoto({
  List<List<int>> extra = const [],
  List<int> after = const [],
}) {
  final body = [
    ...latin1.encode('WEBP'),
    // Flags: colour profile, transparency, EXIF and XMP.
    ...webpChunk('VP8X', [
      0x20 | 0x10 | 0x08 | 0x04,
      0,
      0,
      0,
      1,
      0,
      0,
      1,
      0,
      0,
    ]),
    ...webpChunk('VP8 ', [7, 7, 7]),
    for (final c in extra) ...c,
  ];
  return Uint8List.fromList([
    ...latin1.encode('RIFF'),
    ..._u32(body.length, little: true),
    ...body,
    ...after,
  ]);
}

List<int> jpegSegment(int marker, List<int> data) => [
  ...[0xFF, marker],
  ...[(data.length + 2) >> 8, (data.length + 2) & 0xFF],
  ...data,
];

/// EXIF data with a rotation and a text, in either byte order.
List<int> exif({required int orientation, Endian endian = Endian.big}) {
  final tiff = ByteData(8 + 2 + 12 + 4)
    ..setUint16(0, endian == Endian.big ? 0x4D4D : 0x4949)
    ..setUint16(2, 42, endian)
    ..setUint32(4, 8, endian)
    ..setUint16(8, 1, endian)
    ..setUint16(10, 0x0112, endian)
    ..setUint16(12, 3, endian)
    ..setUint32(14, 1, endian)
    ..setUint16(18, orientation, endian);
  return [
    ...latin1.encode('Exif'),
    ...[0, 0],
    ...tiff.buffer.asUint8List(),
    ...secret,
  ];
}

Uint8List jpegPhoto({
  List<List<int>> segments = const [],
  List<int> after = const [],
}) => Uint8List.fromList([
  ...[0xFF, 0xD8],
  for (final s in segments) ...s,
  ...[0xFF, 0xDA, 0x00, 0x02, 0x11, 0x22, 0xFF, 0xD9],
  ...after,
]);
