import 'dart:convert';
import 'dart:typed_data';

import 'package:fixmycity/data/photo_metadata.dart';
import 'package:flutter_test/flutter_test.dart';

import 'photo_samples.dart';

String _text(Uint8List? bytes) => latin1.decode(bytes!);

void main() {
  group('PNG (NFR-V1)', () {
    test('position, texts and unknown data are removed', () {
      for (final name in ['eXIf', 'tEXt', 'zTXt', 'iTXt', 'tIME', 'prVt']) {
        final clean = stripPngMetadata(
          pngPhoto(extra: [pngChunk(name, secret)]),
        );
        expect(clean, pngPhoto(), reason: name);
      }
    });

    test('what is needed to draw the photo stays', () {
      final photo = pngPhoto(
        extra: [
          pngChunk('iCCP', [1, 2]),
          pngChunk('PLTE', [1, 2, 3]),
          pngChunk('tRNS', [9]),
        ],
      );
      expect(stripPngMetadata(photo), photo);
    });

    test('data hidden after the end of the photo is removed', () {
      expect(stripPngMetadata(pngPhoto(after: secret)), pngPhoto());
    });

    test('a file that is cut off or not a PNG is refused', () {
      final photo = pngPhoto();
      expect(stripPngMetadata(photo.sublist(0, photo.length - 5)), isNull);
      expect(stripPngMetadata(photo.sublist(0, 4)), isNull);
      expect(stripPngMetadata(jpegPhoto()), isNull);
      final hugeChunk = Uint8List.fromList(photo)..[8] = 0xFF;
      expect(stripPngMetadata(hugeChunk), isNull);
    });
  });

  group('WebP (NFR-V1)', () {
    test('EXIF, XMP and unknown data are removed', () {
      for (final name in ['EXIF', 'XMP ', 'PRVT']) {
        final clean = stripWebpMetadata(
          webpPhoto(extra: [webpChunk(name, secret)]),
        )!;
        expect(_text(clean), isNot(contains(secretText)), reason: name);
        expect(_text(clean), isNot(contains(name)), reason: name);
      }
    });

    test('the size and the flags match what is left', () {
      final clean = stripWebpMetadata(
        webpPhoto(extra: [webpChunk('EXIF', secret)]),
      )!;
      final size = ByteData.sublistView(clean).getUint32(4, Endian.little);
      expect(size, clean.length - 8);
      expect(clean[20], 0x20 | 0x10, reason: 'colour and transparency stay');
      expect(stripWebpMetadata(clean), clean);
    });

    test('data hidden after the photo is removed', () {
      final clean = stripWebpMetadata(webpPhoto(after: secret));
      expect(_text(clean), isNot(contains(secretText)));
    });

    test('a file that is cut off or not a WebP is refused', () {
      final photo = webpPhoto();
      expect(stripWebpMetadata(photo.sublist(0, photo.length - 3)), isNull);
      expect(stripWebpMetadata(pngPhoto()), isNull);
      expect(stripWebpMetadata(Uint8List(0)), isNull);
    });
  });

  group('JPEG (NFR-V1)', () {
    test('the position goes, the rotation stays', () {
      for (final endian in [Endian.big, Endian.little]) {
        final clean = stripJpegMetadata(
          jpegPhoto(
            segments: [jpegSegment(0xE1, exif(orientation: 6, endian: endian))],
          ),
        )!;
        expect(_text(clean), isNot(contains(secretText)));
        // The new block is read back by the same rules as a phone's.
        final again = stripJpegMetadata(clean);
        expect(again, clean, reason: 'rotation 6 is kept');
        expect(clean.length, jpegPhoto().length + 36);
      }
    });

    test('an upright photo gets no EXIF at all', () {
      expect(
        stripJpegMetadata(
          jpegPhoto(segments: [jpegSegment(0xE1, exif(orientation: 1))]),
        ),
        jpegPhoto(),
      );
    });

    test('a broken rotation is ignored, not copied', () {
      for (final value in [0, 9, 0xFFFF]) {
        expect(
          stripJpegMetadata(
            jpegPhoto(segments: [jpegSegment(0xE1, exif(orientation: value))]),
          ),
          jpegPhoto(),
        );
      }
      final short = latin1.encode('Exif') + [0, 0, 0x4D, 0x4D, 0, 42];
      expect(
        stripJpegMetadata(jpegPhoto(segments: [jpegSegment(0xE1, short)])),
        jpegPhoto(),
      );
    });

    test('IPTC, comments and a second image are removed', () {
      final clean = stripJpegMetadata(
        jpegPhoto(
          segments: [jpegSegment(0xED, secret), jpegSegment(0xFE, secret)],
          after: secret,
        ),
      );
      expect(clean, jpegPhoto());
    });
  });

  test('the type is read from the photo itself', () {
    expect(photoTypeOf(jpegPhoto()), 'image/jpeg');
    expect(photoTypeOf(pngPhoto()), 'image/png');
    expect(photoTypeOf(webpPhoto()), 'image/webp');
    expect(photoTypeOf(Uint8List.fromList(secret)), isNull);
    expect(photoTypeOf(Uint8List(0)), isNull);
  });

  test('an unknown photo type is refused', () {
    expect(stripPhotoMetadata(pngPhoto(), 'image/gif'), isNull);
  });
}
