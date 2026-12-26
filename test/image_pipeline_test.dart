import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:umzugtresor/core/media/image_pipeline.dart';

Uint8List solidPng(int w, int h) {
  final image = img.Image(width: w, height: h);
  img.fill(image, color: img.ColorRgb8(120, 40, 200));
  return img.encodePng(image);
}

Uint8List solidJpg(int w, int h) {
  final image = img.Image(width: w, height: h);
  img.fill(image, color: img.ColorRgb8(10, 120, 60));
  return img.encodeJpg(image, quality: 90);
}

void main() {
  group('Bild-Pipeline: Original-Erhalt', () {
    test('Großes PNG (2400 px) bleibt byte-identisch, keine Verkleinerung',
        () {
      final input = solidPng(2400, 1200);
      final result =
          processImageJob(ImageJob(inputBytes: input, stripExif: false));
      expect(result.storedBytes, input);
      expect(result.extension, 'png');
      expect(result.width, 2400);
      expect(result.height, 1200);
      expect(result.sha256, sha256.convert(input).toString());
    });

    test('Großes JPEG (2000 px) bleibt byte-identisch', () {
      final input = solidJpg(2000, 1000);
      final result =
          processImageJob(ImageJob(inputBytes: input, stripExif: false));
      expect(result.storedBytes, input);
      expect(result.extension, 'jpg');
      expect(result.width, 2000);
      expect(result.height, 1000);
    });

    test('Thumbnail ist eine separate Ableitung mit max. 300 px', () {
      final input = solidPng(2400, 1200);
      final result =
          processImageJob(ImageJob(inputBytes: input, stripExif: false));
      final thumb = img.decodeImage(result.thumbnailBytes)!;
      expect(thumb.width, 300);
      expect(thumb.height, 150);
      // Das Original bleibt davon unberührt.
      expect(result.storedBytes, input);
    });

    test('EXIF-Entfernung: volle Auflösung bleibt, Ergebnis ist JPEG',
        () {
      final input = solidPng(2400, 1200);
      final result =
          processImageJob(ImageJob(inputBytes: input, stripExif: true));
      expect(result.extension, 'jpg');
      expect(result.width, 2400);
      expect(result.height, 1200);
      final decoded = img.decodeImage(result.storedBytes)!;
      expect(decoded.width, 2400);
      expect(decoded.height, 1200);
      expect(result.sha256, sha256.convert(result.storedBytes).toString());
    });

    test('GIF wird in voller Auflösung als JPEG gespeichert', () {
      final image = img.Image(width: 800, height: 600);
      img.fill(image, color: img.ColorRgb8(200, 200, 10));
      final input = img.encodeGif(image);
      final result =
          processImageJob(ImageJob(inputBytes: input, stripExif: false));
      expect(result.extension, 'jpg');
      expect(result.width, 800);
      expect(result.height, 600);
      expect(img.decodeImage(result.storedBytes), isNotNull);
    });

    test('Defekte Bytes werden abgelehnt', () {
      expect(
        () => processImageJob(ImageJob(
            inputBytes: Uint8List.fromList([1, 2, 3, 4]), stripExif: false)),
        throwsA(isA<ImageProcessingException>()),
      );
    });

    test('imageExtensionForBytes erkennt die Formate', () {
      expect(imageExtensionForBytes(solidJpg(4, 4)), 'jpg');
      expect(imageExtensionForBytes(solidPng(4, 4)), 'png');
      expect(
        imageExtensionForBytes(
            Uint8List.fromList([0x47, 0x49, 0x46, 0x38, 0x39, 0x61])),
        'gif',
      );
    });
  });
}
