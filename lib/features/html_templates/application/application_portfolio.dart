/// Bewerbungsmappe (Paket 2, Spezifikation §10.12): setzt aus
/// Engine-PDFs und Tresor-Dokumenten eine kombinierte PDF zusammen —
/// Reihenfolge: Deckblatt, Anschreiben (optional), Lebenslauf,
/// Zeugnisse. PDF-Anhänge werden seitenweise mit erhaltenem Textlayer
/// übernommen (Syncfusion-Vorlagentechnik wie im PDF-Studio), Bilder
/// als ganze A4-Seiten eingebettet. Was sich nicht einbetten lässt,
/// wird nicht still verschluckt, sondern im Ergebnis mit Grund als
/// übersprungen gemeldet. Alles lokal, kein Netz.
library;

import 'dart:typed_data';
import 'dart:ui' show Offset, Rect, Size;

import 'package:syncfusion_flutter_pdf/pdf.dart';

/// Art eines Mappen-Anhangs (Tresor-Dokument).
enum PortfolioAttachmentKind { pdf, image }

/// Ein ausgewähltes Tresor-Dokument für die Mappe.
class PortfolioAttachment {
  const PortfolioAttachment({
    required this.title,
    required this.kind,
    required this.bytes,
  });

  final String title;
  final PortfolioAttachmentKind kind;
  final Uint8List bytes;
}

/// Ein übernommener Teil der Mappe mit Seitenzahl.
class PortfolioPart {
  const PortfolioPart({required this.label, required this.pageCount});

  final String label;
  final int pageCount;
}

/// Ein nicht übernommener Teil — mit ehrlichem Grund.
class PortfolioSkipped {
  const PortfolioSkipped({required this.title, required this.reason});

  final String title;
  final String reason;
}

/// Ergebnis des Zusammenstellens.
class PortfolioBuildResult {
  const PortfolioBuildResult({
    required this.bytes,
    required this.parts,
    required this.skipped,
  });

  final Uint8List bytes;

  /// Übernommene Teile in Reihenfolge.
  final List<PortfolioPart> parts;

  /// Übersprungene Teile mit Grund (Reihenfolge wie übergeben).
  final List<PortfolioSkipped> skipped;

  int get totalPages => parts.fold(0, (sum, p) => sum + p.pageCount);
}

/// Baut die Bewerbungsmappe. Der Lebenslauf ist der Kern: Sind seine
/// Bytes kein lesbares PDF, wirft die Funktion eine [FormatException].
/// Deckblatt, Anschreiben und Anhänge sind optional; fehlerhafte
/// optionale Teile landen in [PortfolioBuildResult.skipped].
Future<PortfolioBuildResult> buildApplicationPortfolio({
  Uint8List? coverSheetPdf,
  Uint8List? coverLetterPdf,
  required Uint8List cvPdf,
  List<PortfolioAttachment> attachments = const [],
}) async {
  final parts = <PortfolioPart>[];
  final skipped = <PortfolioSkipped>[];
  final result = PdfDocument();
  result.pageSettings.margins.all = 0;
  try {
    if (coverSheetPdf != null) {
      final pages = _tryAppendPdf(result, coverSheetPdf);
      if (pages == null) {
        skipped.add(const PortfolioSkipped(
            title: 'Deckblatt',
            reason: 'Das Deckblatt-PDF konnte nicht gelesen werden.'));
      } else {
        parts.add(PortfolioPart(label: 'Deckblatt', pageCount: pages));
      }
    }
    if (coverLetterPdf != null) {
      final pages = _tryAppendPdf(result, coverLetterPdf);
      if (pages == null) {
        skipped.add(const PortfolioSkipped(
            title: 'Anschreiben',
            reason: 'Das Anschreiben-PDF konnte nicht gelesen werden.'));
      } else {
        parts.add(PortfolioPart(label: 'Anschreiben', pageCount: pages));
      }
    }
    final cvPages = _tryAppendPdf(result, cvPdf);
    if (cvPages == null) {
      throw const FormatException(
          'Der Lebenslauf konnte nicht als PDF gelesen werden.');
    }
    parts.add(PortfolioPart(label: 'Lebenslauf', pageCount: cvPages));
    for (final attachment in attachments) {
      switch (attachment.kind) {
        case PortfolioAttachmentKind.pdf:
          final pages = _tryAppendPdf(result, attachment.bytes);
          if (pages == null) {
            skipped.add(PortfolioSkipped(
                title: attachment.title,
                reason: 'Die PDF-Datei konnte nicht gelesen werden.'));
          } else {
            parts.add(
                PortfolioPart(label: attachment.title, pageCount: pages));
          }
        case PortfolioAttachmentKind.image:
          if (_tryAppendImage(result, attachment.bytes)) {
            parts.add(PortfolioPart(label: attachment.title, pageCount: 1));
          } else {
            skipped.add(PortfolioSkipped(
                title: attachment.title,
                reason: 'Das Bild konnte nicht eingebettet werden.'));
          }
      }
    }
    if (result.pages.count == 0) {
      throw const FormatException('Die Mappe enthält keine Seiten.');
    }
    final bytes = await result.save();
    return PortfolioBuildResult(
      bytes: Uint8List.fromList(bytes),
      parts: parts,
      skipped: skipped,
    );
  } finally {
    result.dispose();
  }
}

/// Hängt alle Seiten eines PDFs an [result] an (Inhalt als Vorlage,
/// Textlayer bleibt erhalten) und liefert die Seitenzahl — oder null,
/// wenn sich die Bytes nicht als PDF lesen lassen.
int? _tryAppendPdf(PdfDocument result, Uint8List bytes) {
  PdfDocument? source;
  try {
    source = PdfDocument(inputBytes: bytes);
    var count = 0;
    for (var i = 0; i < source.pages.count; i++) {
      final sourcePage = source.pages[i];
      final template = sourcePage.createTemplate();
      result.pageSettings.size = template.size;
      final page = result.pages.add();
      page.graphics.drawPdfTemplate(template, const Offset(0, 0));
      page.rotation = sourcePage.rotation;
      count++;
    }
    return count == 0 ? null : count;
  } catch (_) {
    return null;
  } finally {
    source?.dispose();
  }
}

/// Bettet ein Bild als eine A4-Seite (mit Rand, seitenfüllend
/// hinein skaliert) ein. False, wenn das Bild nicht dekodierbar ist.
bool _tryAppendImage(PdfDocument result, Uint8List bytes) {
  try {
    final bitmap = PdfBitmap(bytes);
    if (bitmap.width <= 0 || bitmap.height <= 0) return false;
    result.pageSettings.size = PdfPageSize.a4;
    final page = result.pages.add();
    const margin = 28.0;
    final available = Size(
      PdfPageSize.a4.width - margin * 2,
      PdfPageSize.a4.height - margin * 2,
    );
    final scaleW = available.width / bitmap.width;
    final scaleH = available.height / bitmap.height;
    final scale = scaleW < scaleH ? scaleW : scaleH;
    final w = bitmap.width * scale;
    final h = bitmap.height * scale;
    page.graphics.drawImage(
      bitmap,
      Rect.fromLTWH((PdfPageSize.a4.width - w) / 2,
          (PdfPageSize.a4.height - h) / 2, w, h),
    );
    return true;
  } catch (_) {
    return false;
  }
}
