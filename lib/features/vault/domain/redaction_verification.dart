/// Redaktions-Prüfcheck (Paket 3, PDF-Studio): reine Logik, welche
/// Wörter einer Originalseite von den Schwärzungs-Rechtecken abgedeckt
/// werden. Die Rechtecke liegen relativ (0..1) zur ANGEZEIGTEN Seite
/// vor; die Wort-Bounds des Extraktors liegen in PDF-Punkten im
/// gespeicherten Seitenraum. Die Umrechnung läuft über
/// [relativeRectToPoints] des Planners (behandelt auch die
/// Seitenrotation), danach wird die Schnittfläche je Wort bestimmt.
library;

import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../../../core/pdf/pdf_search_index.dart';

/// Abdeckungs-Schwelle des Prüfchecks: Ein Wort gilt als „abgedeckt",
/// wenn mindestens die Hälfte seiner Fläche unter Schwärzungs-
/// Rechtecken liegt. Darunter gilt es nur als berührt (teilweise) —
/// der Nutzer muss es im Ergebnisbild selbst kontrollieren.
const double kRedactionCoverageThreshold = 0.5;

/// Wie vollständig ein Wort von den Rechtecken überdeckt wird.
enum WordCoverageKind {
  /// Rechtecke überdecken (nahezu) die ganze Wortfläche.
  full,

  /// Rechtecke berühren das Wort, decken aber weniger als die
  /// volle Fläche ab.
  partial,

  /// Keine Überschneidung.
  none,
}

/// Ein Wort der Originalseite mit seiner Abdeckung durch die
/// Schwärzungs-Rechtecke.
class CoveredWord {
  const CoveredWord({
    required this.text,
    required this.bounds,
    required this.coverageRatio,
  });

  final String text;

  /// Wort-Bounds in PDF-Punkten (gespeicherter Seitenraum).
  final PdfPointRect bounds;

  /// Anteil der Wortfläche unter Rechtecken, 0..1. Bei mehreren
  /// Rechtecken werden die Schnittflächen addiert und bei 1
  /// gekappt — überlappende Rechtecke können den Wert dadurch
  /// leicht überschätzen, nie aber unterschätzen.
  final double coverageRatio;

  WordCoverageKind get kind {
    if (coverageRatio >= 0.999) return WordCoverageKind.full;
    if (coverageRatio > 0) return WordCoverageKind.partial;
    return WordCoverageKind.none;
  }

  /// Ob das Wort für den Prüfcheck als abgedeckt zählt
  /// (siehe [kRedactionCoverageThreshold]).
  bool get isCovered => coverageRatio >= kRedactionCoverageThreshold;
}

double _intersectionArea(PdfPointRect a, PdfPointRect b) {
  final w = (a.left + a.width < b.left + b.width
          ? a.left + a.width
          : b.left + b.width) -
      (a.left > b.left ? a.left : b.left);
  final h = (a.top + a.height < b.top + b.height
          ? a.top + a.height
          : b.top + b.height) -
      (a.top > b.top ? a.top : b.top);
  return (w <= 0 || h <= 0) ? 0 : w * h;
}

/// Bestimmt für jedes Wort der Seite, welcher Anteil seiner Fläche
/// von den Schwärzungs-Rechtecken überdeckt wird.
///
/// [rects] sind die relativen Rechtecke (0..1) der angezeigten Seite,
/// [pageWidthPt]/[pageHeightPt] die unrotierte Seitengröße in Punkten
/// und [rotationDegrees] die gespeicherte Seitenrotation.
List<CoveredWord> coveredWordsOnPage({
  required List<PdfWordData> words,
  required List<RelativeRect> rects,
  required double pageWidthPt,
  required double pageHeightPt,
  int rotationDegrees = 0,
}) {
  final rectsPt = [
    for (final rect in rects)
      relativeRectToPoints(
        relLeft: rect.left,
        relTop: rect.top,
        relWidth: rect.width,
        relHeight: rect.height,
        pageWidthPt: pageWidthPt,
        pageHeightPt: pageHeightPt,
        rotationDegrees: rotationDegrees,
      ),
  ];
  return [
    for (final word in words)
      CoveredWord(
        text: word.text,
        bounds: word.bounds,
        coverageRatio: _coverageRatio(word.bounds, rectsPt),
      ),
  ];
}

double _coverageRatio(PdfPointRect wordBounds, List<PdfPointRect> rectsPt) {
  final wordArea = wordBounds.width * wordBounds.height;
  if (wordArea <= 0) return 0;
  var covered = 0.0;
  for (final rect in rectsPt) {
    covered += _intersectionArea(wordBounds, rect);
  }
  final ratio = covered / wordArea;
  return ratio > 1 ? 1 : ratio;
}

/// Die abgedeckten Begriffe einer Seite: eindeutige Worttexte mit
/// Abdeckung ≥ [kRedactionCoverageThreshold], in Reihenfolge ihres
/// ersten Auftretens. Nur diese Begriffe prüft der Prüfcheck im
/// Ergebnis-PDF — Begriffe außerhalb der Rechtecke sind nicht Teil
/// der Schwärzung und würden im Ergebnis legitimerweise auffindbar
/// bleiben (das Ergebnis ist ohnehin ein Rasterbild, siehe
/// [RedactionVerification]).
List<String> coveredTermsOf(List<CoveredWord> coveredWords) {
  final seen = <String>{};
  return [
    for (final word in coveredWords)
      if (word.isCovered && word.text.trim().isNotEmpty && seen.add(word.text))
        word.text,
  ];
}

/// Ergebnis des Redaktions-Prüfchecks (Service-Ebene,
/// `PdfProService.verifyRedaction`): Die im Original unter den
/// Rechtecken liegenden Begriffe wurden im Ergebnis-PDF gesucht.
///
/// Ehrliche Einordnung: Das Schwärzungs-Ergebnis ist ein Rasterbild
/// OHNE Textlayer — Begriffe sind dort strukturell nicht auffindbar.
/// Der Check weist das zusätzlich über die Textebene nach
/// ([resultHasTextLayer] ist dann false). Was auf dem Bild selbst
/// lesbar bliebe (z. B. ein nur teilweise abgedecktes Wort), kann
/// kein Text-Check sehen — dafür zeigt die UI die abgedeckten
/// Begriffe als Liste zum Abgleich mit dem Bild.
class RedactionVerification {
  const RedactionVerification({
    required this.coveredTerms,
    required this.stillFoundTerms,
    required this.resultHasTextLayer,
    required this.partiallyCoveredTerms,
  });

  /// Begriffe, die im Original unter den Rechtecken lagen
  /// (Abdeckung ≥ Schwelle) und deshalb geprüft wurden.
  final List<String> coveredTerms;

  /// Geprüfte Begriffe, die im Ergebnis-PDF trotzdem noch über die
  /// Textebene gefunden wurden. Leer = Prüfung bestanden.
  final List<String> stillFoundTerms;

  /// Ob das Ergebnis-PDF auf der geprüften Seite überhaupt einen
  /// Textlayer hat. Beim echten Schwärzungs-Ergebnis: false.
  final bool resultHasTextLayer;

  /// Begriffe, die von den Rechtecken nur teilweise abgedeckt wurden
  /// (Abdeckung > 0, aber < Schwelle). Sie wurden NICHT als abgedeckt
  /// gewertet; der Nutzer muss sie im Ergebnisbild kontrollieren.
  final List<String> partiallyCoveredTerms;

  bool get passed => stillFoundTerms.isEmpty;
}
