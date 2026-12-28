/// Bild-Editor-Logik (Spezifikation §10.8): Zuschneiden, Rotieren und
/// Zeichnen auf gespeicherten Bildern — reines Dart über das `image`-
/// Paket, ohne Flutter/IO, damit die Logik im Harness unit-testbar ist.
/// Die UI übergibt relative Koordinaten (0..1, Muster aus
/// core/pdf/pdf_raster_tools.dart) und Punkte-Listen aus dem
/// Canvas-Overlay; hier entstehen die neuen Bild-Bytes.
library;

import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../pdf/pdf_raster_tools.dart';

/// Fehler beim Bearbeiten eines Bildes (defekte Datei, leerer Bereich).
class ImageEditException implements Exception {
  ImageEditException(this.message, {this.messageKey});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs = const {};
  @override
  String toString() => 'ImageEditException: $message';
}

img.Image _decode(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) {
    throw ImageEditException(
      'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).',
      messageKey: 'errImageUnreadable',
    );
  }
  return img.bakeOrientation(decoded);
}

/// Kodiert ein bearbeitetes Bild im selben Grundformat wie die Eingabe:
/// PNG bleibt PNG, alles andere wird JPEG (Qualität 90).
Uint8List _encodeLike(img.Image image, Uint8List sourceBytes) {
  final isPng =
      sourceBytes.length >= 4 &&
      sourceBytes[0] == 0x89 &&
      sourceBytes[1] == 0x50 &&
      sourceBytes[2] == 0x4E &&
      sourceBytes[3] == 0x47;
  return isPng ? img.encodePng(image) : img.encodeJpg(image, quality: 90);
}

/// Schneidet das Bild auf das relative Rechteck (0..1) zu.
Uint8List cropImageBytes(Uint8List bytes, RelativeRect rect) {
  final source = _decode(bytes);
  final r = rect.normalized();
  final x = (r.left * source.width).round();
  final y = (r.top * source.height).round();
  final w = (r.width * source.width).round();
  final h = (r.height * source.height).round();
  if (w <= 0 || h <= 0) {
    throw ImageEditException(
      'Der Zuschnitt-Bereich ist leer.',
      messageKey: 'errCropEmpty',
    );
  }
  final cropped = img.copyCrop(source, x: x, y: y, width: w, height: h);
  return _encodeLike(cropped, bytes);
}

/// Rotiert das Bild um 90, 180 oder 270 Grad im Uhrzeigersinn.
Uint8List rotateImageBytes(Uint8List bytes, int degreesClockwise) {
  if (degreesClockwise != 90 &&
      degreesClockwise != 180 &&
      degreesClockwise != 270) {
    throw ArgumentError('Nur 90, 180 oder 270 Grad sind erlaubt.');
  }
  final source = _decode(bytes);
  final rotated = img.copyRotate(source, angle: degreesClockwise);
  return _encodeLike(rotated, bytes);
}

/// Ein Zeichenstrich: Punkte in relativen Koordinaten (0..1) plus
/// Farbe (ARGB) und Strichbreite in Pixeln des Zielbildes.
class DrawStroke {
  const DrawStroke({
    required this.points,
    required this.argbColor,
    required this.widthPx,
  });

  /// Punkte als (x, y) in relativen Koordinaten 0..1.
  final List<(double, double)> points;
  final int argbColor;
  final double widthPx;
}

/// Zeichnet Striche als Linienzug auf das Bild. Einzelpunkte werden als
/// gefüllter Kreis in Strichbreite gezeichnet, damit Tippen sichtbar ist.
Uint8List drawStrokesOnImageBytes(Uint8List bytes, List<DrawStroke> strokes) {
  if (strokes.isEmpty) {
    return Uint8List.fromList(bytes);
  }
  final source = _decode(bytes);
  for (final stroke in strokes) {
    if (stroke.points.isEmpty) continue;
    final color = img.ColorRgba8(
      (stroke.argbColor >> 16) & 0xFF,
      (stroke.argbColor >> 8) & 0xFF,
      stroke.argbColor & 0xFF,
      (stroke.argbColor >> 24) & 0xFF,
    );
    final width = stroke.widthPx < 1 ? 1 : stroke.widthPx.round();
    (int, int) toPixel((double, double) p) => (
      (p.$1.clamp(0.0, 1.0) * (source.width - 1)).round(),
      (p.$2.clamp(0.0, 1.0) * (source.height - 1)).round(),
    );
    if (stroke.points.length == 1) {
      final (cx, cy) = toPixel(stroke.points.first);
      img.fillCircle(source, x: cx, y: cy, radius: width, color: color);
      continue;
    }
    for (var i = 0; i < stroke.points.length - 1; i++) {
      final (x1, y1) = toPixel(stroke.points[i]);
      final (x2, y2) = toPixel(stroke.points[i + 1]);
      // Dicke Linie als Folge überlappender Kreise entlang des Segments,
      // damit die Breite unabhängig von der image-Linienlogik stimmt.
      final dx = x2 - x1;
      final dy = y2 - y1;
      final steps = (dx.abs() > dy.abs() ? dx.abs() : dy.abs());
      if (steps == 0) {
        img.fillCircle(source, x: x1, y: y1, radius: width, color: color);
        continue;
      }
      for (var s = 0; s <= steps; s++) {
        final cx = x1 + (dx * s / steps).round();
        final cy = y1 + (dy * s / steps).round();
        img.fillCircle(source, x: cx, y: cy, radius: width, color: color);
      }
    }
  }
  return _encodeLike(source, bytes);
}
