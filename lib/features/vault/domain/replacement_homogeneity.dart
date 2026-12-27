/// Homogenitäts-Prüfung beim visuellen Ersetzen (Paket 3,
/// PDF-Studio): Warnt, wenn der Ersatztext stark vom Original
/// abweicht und dadurch im Dokument auffallen würde. Reine Logik,
/// keine UI — die Screens zeigen bei [ReplacementHomogeneity
/// .hasWarning] einen Dialog mit „Trotzdem ersetzen" (kein hartes
/// Blockieren).
///
/// Verfügbare Original-Metadaten (aus `PdfProService`-Treffern bzw.
/// Zeilen-Extraktion): Schriftgröße (`PdfTextHit.fontSize` /
/// `PdfLineData.fontSize`, 0 = unbekannt) — aber KEINE Textfarbe:
/// Der Extraktor liefert keine Farbe. Die Screens tasten die
/// Original-Textfarbe deshalb aus dem Seiten-Raster ab (dunkelste
/// Farbe in der Zeile) und reichen sie als [originalColorArgb]
/// durch; ohne Abtastung bleibt der Farbvergleich ehrlich
/// ausgenommen (null → keine Farbprüfung).
library;

import 'dart:math' as math;

/// Untere Schranke des Schriftgrößen-Verhältnisses
/// (Ersatz ÷ Original). Darunter wirkt der Ersatz sichtbar kleiner.
const double kFontSizeRatioMin = 0.8;

/// Obere Schranke des Schriftgrößen-Verhältnisses
/// (Ersatz ÷ Original). Darüber wirkt der Ersatz sichtbar größer.
const double kFontSizeRatioMax = 1.25;

/// Maximale tolerierte Differenz der relativen Leuchtdichte
/// (WCAG, 0..1) zwischen Original- und Ersatz-Textfarbe. Darüber
/// hebt sich der Ersatz farblich deutlich vom Original ab
/// (z. B. Schwarz statt Hellgrau).
const double kLuminanceDifferenceThreshold = 0.35;

/// Relative Leuchtdichte (WCAG 2.x) einer ARGB-Farbe, 0..1.
double relativeLuminanceOfArgb(int argb) {
  double linearize(int channel8) {
    final c = channel8 / 255.0;
    return c <= 0.03928
        ? c / 12.92
        : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
  }

  final r = linearize((argb >> 16) & 0xFF);
  final g = linearize((argb >> 8) & 0xFF);
  final b = linearize(argb & 0xFF);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

/// Ergebnis der Homogenitäts-Prüfung eines Ersetzungsvorgangs.
class ReplacementHomogeneity {
  const ReplacementHomogeneity({
    required this.fontSizeRatio,
    required this.luminanceDifference,
  });

  /// Verhältnis Ersatz- zu Original-Schriftgröße. Null, wenn die
  /// Originalgröße unbekannt ist (Extraktor lieferte 0) — dann wurde
  /// die Größe nicht geprüft.
  final double? fontSizeRatio;

  /// Differenz der relativen Leuchtdichten von Original- und
  /// Ersatz-Textfarbe. Null, wenn eine der Farben unbekannt ist —
  /// dann wurde die Farbe nicht geprüft.
  final double? luminanceDifference;

  bool get fontSizeDeviates =>
      fontSizeRatio != null &&
      (fontSizeRatio! < kFontSizeRatioMin ||
          fontSizeRatio! > kFontSizeRatioMax);

  bool get colorDeviates =>
      luminanceDifference != null &&
      luminanceDifference! > kLuminanceDifferenceThreshold;

  bool get hasWarning => fontSizeDeviates || colorDeviates;

  /// Deutsche Warntexte für den Bestätigungsdialog (leer = keine
  /// Warnung).
  List<String> get warningMessages => [
        if (fontSizeDeviates)
          'Die neue Schriftgröße weicht stark von der ursprünglichen '
              'ab (Faktor ${fontSizeRatio!.toStringAsFixed(2)} statt '
              'ähnlich groß).',
        if (colorDeviates)
          'Die neue Textfarbe ist deutlich heller oder dunkler als '
              'die ursprüngliche — der Ersatz fällt dadurch auf.',
      ];
}

/// Bewertet einen Ersetzungsvorgang. Nicht verfügbare
/// Original-Metadaten (Größe ≤ 0 oder Farbe null) nehmen den
/// jeweiligen Teil ehrlich aus der Prüfung, statt zu raten.
ReplacementHomogeneity evaluateReplacementHomogeneity({
  required double originalFontSize,
  required double newFontSize,
  int? originalColorArgb,
  int? newColorArgb,
}) {
  final ratio = (originalFontSize > 0 && newFontSize > 0)
      ? newFontSize / originalFontSize
      : null;
  final luminanceDifference =
      (originalColorArgb != null && newColorArgb != null)
          ? (relativeLuminanceOfArgb(originalColorArgb) -
                  relativeLuminanceOfArgb(newColorArgb))
              .abs()
          : null;
  return ReplacementHomogeneity(
    fontSizeRatio: ratio,
    luminanceDifference: luminanceDifference,
  );
}
