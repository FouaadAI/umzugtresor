/// PDF Pro (v1.2, Spezifikation §10.7): bestehende PDFs strukturell
/// editieren — der vorhandene Textlayer bleibt erhalten, es wird nichts
/// gerastert. Engine: syncfusion_flutter_pdf (reines Dart, offline,
/// kein Lizenz-Key-Aufruf und kein Netz; Auflagen in SPEC §4.3).
/// Originale werden nie überschrieben; jede Operation schreibt eine
/// neue Datei nach exports/. Die reine Planungslogik (Koordinaten,
/// Seitenfolgen) liegt in core/pdf/pdf_pro_planner.dart.
library;

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../../../core/media/media_store.dart';
import '../../../core/pdf/pdf_pro_planner.dart';

class PdfProService {
  PdfProService({required this.mediaStore});

  final MediaStore mediaStore;

  Future<PdfDocument> _load(String absolutePath) async {
    final bytes = await File(absolutePath).readAsBytes();
    return PdfDocument(inputBytes: bytes);
  }

  Future<File> _saveResult(List<int> bytes, String suffix) async {
    await mediaStore.ensureDirs();
    final name = 'pdf-${DateTime.now().millisecondsSinceEpoch}-$suffix.pdf';
    return mediaStore.writeAtomic('exports/$name', bytes);
  }

  Future<File> _saveDocument(PdfDocument document, String suffix) async {
    try {
      final bytes = await document.save();
      return await _saveResult(bytes, suffix);
    } finally {
      document.dispose();
    }
  }

  /// Seitenzahl eines PDFs.
  Future<int> pageCount(String absolutePath) async {
    final document = await _load(absolutePath);
    try {
      return document.pages.count;
    } finally {
      document.dispose();
    }
  }

  /// Größe (Punkte, unrotiert) und gespeicherte Rotation einer Seite.
  Future<({double widthPt, double heightPt, int rotationDegrees})> pageInfo(
    String absolutePath,
    int pageNumber,
  ) async {
    final document = await _load(absolutePath);
    try {
      validatePageNumber(pageNumber, document.pages.count);
      final page = document.pages[pageNumber - 1];
      return (
        widthPt: page.size.width,
        heightPt: page.size.height,
        rotationDegrees: page.rotation.index * 90,
      );
    } finally {
      document.dispose();
    }
  }

  /// Zeichnet Text an einer Position (Rechteck in PDF-Punkten).
  Future<File> drawText({
    required String absolutePath,
    required int pageNumber,
    required String text,
    required PdfPointRect rect,
    required double fontSize,
    required Color color,
  }) async {
    if (text.trim().isEmpty) {
      throw ArgumentError('Bitte einen Text eingeben.');
    }
    if (fontSize < 6 || fontSize > 96) {
      throw ArgumentError('Die Schriftgröße muss zwischen 6 und 96 liegen.');
    }
    final document = await _load(absolutePath);
    validatePageNumber(pageNumber, document.pages.count);
    final page = document.pages[pageNumber - 1];
    page.graphics.drawString(
      text,
      PdfStandardFont(PdfFontFamily.helvetica, fontSize),
      brush: PdfSolidBrush(_toPdfColor(color)),
      bounds: Rect.fromLTWH(rect.left, rect.top, rect.width, rect.height),
    );
    return _saveDocument(document, 'pro-text');
  }

  /// Zeichnet einen Stempel (Text in Rahmen) an einer Position.
  /// [red] für „Bezahlt"-artige Stempel, sonst grau.
  Future<File> drawStamp({
    required String absolutePath,
    required int pageNumber,
    required String text,
    required PdfPointRect rect,
    required bool red,
  }) async {
    if (text.trim().isEmpty) {
      throw ArgumentError('Bitte einen Stempeltext eingeben.');
    }
    final document = await _load(absolutePath);
    validatePageNumber(pageNumber, document.pages.count);
    final page = document.pages[pageNumber - 1];
    final color = red ? const PdfColor(178, 34, 34) : const PdfColor(90, 90, 90);
    final bounds = Rect.fromLTWH(rect.left, rect.top, rect.width, rect.height);
    page.graphics.drawRectangle(
      pen: PdfPen(color, width: 2),
      bounds: bounds,
    );
    page.graphics.drawString(
      text,
      PdfStandardFont(PdfFontFamily.helvetica, 14, style: PdfFontStyle.bold),
      brush: PdfSolidBrush(color),
      bounds: bounds,
      format: PdfStringFormat(
        alignment: PdfTextAlignment.center,
        lineAlignment: PdfVerticalAlignment.middle,
      ),
    );
    return _saveDocument(document, 'pro-stempel');
  }

  /// Fügt ein Bild (PNG-Bytes) in ein Zielrechteck (Punkte) ein.
  Future<File> drawImage({
    required String absolutePath,
    required int pageNumber,
    required Uint8List imageBytes,
    required PdfPointRect rect,
  }) async {
    if (imageBytes.isEmpty) {
      throw ArgumentError('Das Bild ist leer.');
    }
    final document = await _load(absolutePath);
    validatePageNumber(pageNumber, document.pages.count);
    final page = document.pages[pageNumber - 1];
    page.graphics.drawImage(
      PdfBitmap(imageBytes),
      Rect.fromLTWH(rect.left, rect.top, rect.width, rect.height),
    );
    return _saveDocument(document, 'pro-bild');
  }

  /// Exportiert einen Seitenbereich als eigene Datei (Split).
  Future<File> splitPages({
    required String absolutePath,
    required int startPage,
    required int endPage,
  }) async {
    final document = await _load(absolutePath);
    try {
      final pages = pagesInRange(document.pages.count, startPage, endPage);
      final result = _copyPages(document, pages);
      return await _saveDocument(result, 'pro-teil');
    } finally {
      document.dispose();
    }
  }

  /// Löscht die angegebenen Seiten (1-basiert) aus einer Kopie.
  Future<File> deletePages({
    required String absolutePath,
    required List<int> pages,
  }) async {
    final document = await _load(absolutePath);
    // Planner prüft: gültige Seiten, mindestens eine bleibt übrig.
    pageOrderAfterDelete(document.pages.count, pages.toSet());
    final descending = [...pages]..sort((a, b) => b.compareTo(a));
    for (final page in descending) {
      document.pages.removeAt(page - 1);
    }
    return _saveDocument(document, 'pro-seiten');
  }

  /// Sortiert alle Seiten in die angegebene Reihenfolge (1-basiert,
  /// vollständige Permutation) in einer neuen Datei.
  Future<File> reorderPages({
    required String absolutePath,
    required List<int> newOrder,
  }) async {
    final document = await _load(absolutePath);
    try {
      final order = validateReorder(document.pages.count, newOrder);
      final result = _copyPages(document, order);
      return await _saveDocument(result, 'pro-sortiert');
    } finally {
      document.dispose();
    }
  }

  /// Rotiert eine Seite um 90/180/270 Grad (zusätzlich zur bestehenden).
  Future<File> rotatePage({
    required String absolutePath,
    required int pageNumber,
    required int degrees,
  }) async {
    final document = await _load(absolutePath);
    validatePageNumber(pageNumber, document.pages.count);
    final page = document.pages[pageNumber - 1];
    final target = rotationAfter(page.rotation.index * 90, degrees);
    page.rotation = PdfPageRotateAngle.values[target ~/ 90];
    return _saveDocument(document, 'pro-rotiert');
  }

  /// Stempelt Seitenzahlen und/oder das Datum auf alle Seiten (unten
  /// mittig). Der Textlayer der Seiten bleibt unverändert erhalten.
  Future<File> stampAllPages({
    required String absolutePath,
    required bool pageNumbers,
    required bool dateStamp,
    DateTime? date,
  }) async {
    if (!pageNumbers && !dateStamp) {
      throw ArgumentError(
          'Bitte Seitenzahlen und/oder Datum zum Stempeln wählen.');
    }
    final document = await _load(absolutePath);
    final count = document.pages.count;
    final day = date ?? DateTime.now();
    final dateText = '${day.day.toString().padLeft(2, '0')}.'
        '${day.month.toString().padLeft(2, '0')}.${day.year}';
    final brush = PdfSolidBrush(const PdfColor(90, 90, 90));
    final font = PdfStandardFont(PdfFontFamily.helvetica, 8);
    for (var i = 0; i < count; i++) {
      final page = document.pages[i];
      final parts = [
        if (pageNumbers) 'Seite ${i + 1} von $count',
        if (dateStamp) dateText,
      ];
      page.graphics.drawString(
        parts.join('  ·  '),
        font,
        brush: brush,
        bounds: Rect.fromLTWH(0, page.size.height - 22, page.size.width, 14),
        format: PdfStringFormat(alignment: PdfTextAlignment.center),
      );
    }
    return _saveDocument(document, 'pro-nummeriert');
  }

  /// Baut ein neues Dokument aus den angegebenen Seiten (1-basiert) des
  /// Quelldokuments — Inhalt wird als Template übernommen, der Textlayer
  /// der kopierten Seiten bleibt dabei erhalten.
  PdfDocument _copyPages(PdfDocument source, List<int> oneBasedPages) {
    final result = PdfDocument();
    result.pageSettings.margins.all = 0;
    for (final number in oneBasedPages) {
      final sourcePage = source.pages[number - 1];
      final template = sourcePage.createTemplate();
      result.pageSettings.size = template.size;
      final page = result.pages.add();
      page.graphics.drawPdfTemplate(template, const Offset(0, 0));
      page.rotation = sourcePage.rotation;
    }
    return result;
  }

  PdfColor _toPdfColor(Color color) {
    return PdfColor(
      (color.r * 255).round(),
      (color.g * 255).round(),
      (color.b * 255).round(),
    );
  }
}
