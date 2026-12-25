/// Erzeugt aus Signatur-Strichen (Punkte je Strich) einen SVG-Pfad.
/// Reines Dart, damit Export und Hash-Berechnung testbar sind.
library;

/// Ein Punkt eines Signaturstrichs (Koordinaten im Canvas-Raum).
class SignaturePoint {
  const SignaturePoint(this.x, this.y);

  final double x;
  final double y;
}

/// Prüft, ob eine Signatur speicherbar ist: mindestens ein Strich mit
/// mindestens zwei Punkten und einer Mindest-Gesamtlänge (gegen
/// versehentliches Antippen, Spezifikation §10.6).
bool isSignatureValid(List<List<SignaturePoint>> strokes) {
  var totalLength = 0.0;
  var pointCount = 0;
  for (final stroke in strokes) {
    pointCount += stroke.length;
    for (var i = 1; i < stroke.length; i++) {
      final dx = stroke[i].x - stroke[i - 1].x;
      final dy = stroke[i].y - stroke[i - 1].y;
      totalLength += (dx * dx + dy * dy);
    }
  }
  // Summe der quadrierten Teilstrecken als günstiger Längenindikator.
  return pointCount >= 2 && totalLength >= 100.0;
}

/// Baut die SVG-Pfaddaten ("d"-Attribut) aus den Strichen.
String buildSignaturePathData(List<List<SignaturePoint>> strokes) {
  final buffer = StringBuffer();
  for (final stroke in strokes) {
    if (stroke.isEmpty) continue;
    buffer.write('M ${_fmt(stroke.first.x)} ${_fmt(stroke.first.y)}');
    for (var i = 1; i < stroke.length; i++) {
      buffer.write(' L ${_fmt(stroke[i].x)} ${_fmt(stroke[i].y)}');
    }
    buffer.write(' ');
  }
  return buffer.toString().trim();
}

/// Erzeugt ein vollständiges, eigenständiges SVG-Dokument der Signatur.
String buildSignatureSvg(
  List<List<SignaturePoint>> strokes, {
  required double width,
  required double height,
}) {
  final d = buildSignaturePathData(strokes);
  return '<svg xmlns="http://www.w3.org/2000/svg" '
      'width="${_fmt(width)}" height="${_fmt(height)}" '
      'viewBox="0 0 ${_fmt(width)} ${_fmt(height)}">'
      '<path d="$d" fill="none" stroke="#000000" stroke-width="2.5" '
      'stroke-linecap="round" stroke-linejoin="round"/></svg>';
}

String _fmt(double v) {
  if (v == v.truncateToDouble()) return v.toInt().toString();
  return v.toStringAsFixed(2);
}
