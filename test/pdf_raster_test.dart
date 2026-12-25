import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:umzugtresor/core/pdf/pdf_raster_tools.dart';

Uint8List whitePng(int w, int h) {
  final image = img.Image(width: w, height: h);
  img.fill(image, color: img.ColorRgb8(255, 255, 255));
  return img.encodePng(image);
}

void main() {
  group('raster redaction', () {
    test('Rechteck wird dauerhaft als Pixel geschwärzt', () {
      final png = whitePng(100, 100);
      final result = blackenRectsOnPng(png, [
        const RelativeRect(left: 0.25, top: 0.25, width: 0.5, height: 0.5),
      ]);
      final decoded = img.decodeImage(result)!;
      final center = decoded.getPixel(50, 50);
      expect(center.r, 0);
      expect(center.g, 0);
      expect(center.b, 0);
      final corner = decoded.getPixel(2, 2);
      expect(corner.r, 255);
      expect(corner.g, 255);
      expect(corner.b, 255);
    });

    test('RelativeRect.normalized klemmt auf die Seite', () {
      final r = const RelativeRect(
              left: 0.9, top: 0.9, width: 0.5, height: 0.5)
          .normalized();
      expect(r.left + r.width, lessThanOrEqualTo(1.0));
      expect(r.top + r.height, lessThanOrEqualTo(1.0));
    });

    test('buildPdfFromRenderedPages erzeugt ein PDF ohne Text der Seite',
        () async {
      final page = RenderedPage(
        pngBytes: whitePng(200, 100),
        widthPx: 200,
        heightPx: 100,
        dpi: 100,
      );
      final bytes = await buildPdfFromRenderedPages([page]);
      final header = ascii.decode(bytes.sublist(0, 5));
      expect(header, '%PDF-');
      expect(bytes.length, greaterThan(200));
    });

    test('Signatur wird auf das Bitmap eingebettet', () {
      final page = whitePng(100, 100);
      final sigImage = img.Image(width: 20, height: 10);
      img.fill(sigImage, color: img.ColorRgb8(0, 0, 255));
      final sigPng = img.encodePng(sigImage);
      final result = embedSignatureOnPng(
        page,
        sigPng,
        const RelativeRect(left: 0.1, top: 0.1, width: 0.2, height: 0.1),
      );
      final decoded = img.decodeImage(result)!;
      final px = decoded.getPixel(15, 12);
      expect(px.b, greaterThan(100));
    });
  });
}
