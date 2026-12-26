import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:umzugtresor/core/media/image_edit.dart';
import 'package:umzugtresor/core/pdf/pdf_raster_tools.dart';

Uint8List whitePng(int w, int h) {
  final image = img.Image(width: w, height: h);
  img.fill(image, color: img.ColorRgb8(255, 255, 255));
  return img.encodePng(image);
}

void main() {
  group('bild-editor', () {
    test('Zuschneiden liefert die erwarteten Dimensionen', () {
      final result = cropImageBytes(
        whitePng(100, 80),
        const RelativeRect(left: 0.1, top: 0.25, width: 0.5, height: 0.5),
      );
      final decoded = img.decodeImage(result)!;
      expect(decoded.width, 50);
      expect(decoded.height, 40);
    });

    test('Leerer Zuschnitt wird abgelehnt', () {
      expect(
        () => cropImageBytes(
          whitePng(10, 10),
          const RelativeRect(left: 0, top: 0, width: 0, height: 0.5),
        ),
        throwsA(isA<ImageEditException>()),
      );
    });

    test('Rotieren tauscht bei 90 Grad Breite und Höhe', () {
      final rotated90 = img.decodeImage(
        rotateImageBytes(whitePng(100, 80), 90),
      )!;
      expect(rotated90.width, 80);
      expect(rotated90.height, 100);
      final rotated180 = img.decodeImage(
        rotateImageBytes(whitePng(100, 80), 180),
      )!;
      expect(rotated180.width, 100);
      expect(rotated180.height, 80);
      final rotated270 = img.decodeImage(
        rotateImageBytes(whitePng(100, 80), 270),
      )!;
      expect(rotated270.width, 80);
      expect(rotated270.height, 100);
    });

    test('Ungültiger Rotationswinkel wird abgelehnt', () {
      expect(
        () => rotateImageBytes(whitePng(10, 10), 45),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('Zeichnen setzt die Strichfarbe an der Linienposition', () {
      final result = drawStrokesOnImageBytes(whitePng(100, 100), [
        const DrawStroke(
          points: [(0.1, 0.5), (0.9, 0.5)],
          argbColor: 0xFFFF0000,
          widthPx: 3,
        ),
      ]);
      final decoded = img.decodeImage(result)!;
      final onLine = decoded.getPixel(50, 50);
      expect(onLine.r, greaterThan(200));
      expect(onLine.g, lessThan(60));
      final corner = decoded.getPixel(2, 2);
      expect(corner.r, 255);
      expect(corner.g, 255);
    });

    test('Ohne Striche bleibt das Bild unverändert', () {
      final source = whitePng(20, 20);
      expect(drawStrokesOnImageBytes(source, const []), source);
    });
  });
}
