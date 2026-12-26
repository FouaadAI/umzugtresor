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
    final color = red ? PdfColor(178, 34, 34) : PdfColor(90, 90, 90);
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
    final brush = PdfSolidBrush(PdfColor(90, 90, 90));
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

  // ---------------------------------------------------------------------
  // PDF Studio (Paket C): visuelles Ersetzen, Abdecken, Objekte
  // entfernen, PDF erstellen. Koordinatenräume und die
  // Bounds-Umrechnung stehen in core/pdf/pdf_pro_planner.dart.
  // ---------------------------------------------------------------------

  /// Sucht [query] im ganzen Dokument und liefert alle Treffer mit
  /// Bounds (angezeigter Seitenraum, Punkte), Schriftgröße und Stil.
  /// Größe/Stil kommen aus der Wort-Ebene (`extractTextLines`), deren
  /// Bounds den Treffer überlappen; ohne Wort-Treffer bleibt die Größe
  /// 0 und der Aufrufer fällt auf die Trefferhöhe zurück.
  Future<List<PdfTextHit>> findTextMatches({
    required String absolutePath,
    required String query,
  }) async {
    final needle = query.trim();
    if (needle.isEmpty) {
      throw ArgumentError('Bitte einen Suchtext eingeben.');
    }
    final document = await _load(absolutePath);
    try {
      final extractor = PdfTextExtractor(document);
      final matched = extractor.findText([needle]);
      final hits = <PdfTextHit>[];
      // Wort-Ebene je Seite einmal laden (Stil-/Größen-Quelle).
      final wordsByPage = <int, List<TextWord>>{};
      for (final item in matched) {
        final words = wordsByPage.putIfAbsent(item.pageIndex, () {
          final lines = extractor.extractTextLines(
            startPageIndex: item.pageIndex,
            endPageIndex: item.pageIndex,
          );
          return [for (final line in lines) ...line.wordCollection];
        });
        TextWord? best;
        var bestOverlap = 0.0;
        for (final word in words) {
          final overlap = _overlapArea(word.bounds, item.bounds);
          if (overlap > bestOverlap) {
            bestOverlap = overlap;
            best = word;
          }
        }
        hits.add(PdfTextHit(
          pageNumber: item.pageIndex + 1,
          text: item.text,
          bounds: PdfPointRect(
            left: item.bounds.left,
            top: item.bounds.top,
            width: item.bounds.width,
            height: item.bounds.height,
          ),
          fontSize: best?.fontSize ?? 0,
          fontName: best?.fontName ?? '',
          bold: best?.fontStyle.contains(PdfFontStyle.bold) ?? false,
          italic: best?.fontStyle.contains(PdfFontStyle.italic) ?? false,
        ));
      }
      hits.sort((a, b) {
        final byPage = a.pageNumber.compareTo(b.pageNumber);
        if (byPage != 0) return byPage;
        final byTop = a.bounds.top.compareTo(b.bounds.top);
        return byTop != 0 ? byTop : a.bounds.left.compareTo(b.bounds.left);
      });
      return hits;
    } finally {
      document.dispose();
    }
  }

  double _overlapArea(Rect a, Rect b) {
    final w = (a.right < b.right ? a.right : b.right) -
        (a.left > b.left ? a.left : b.left);
    final h = (a.bottom < b.bottom ? a.bottom : b.bottom) -
        (a.top > b.top ? a.top : b.top);
    return (w <= 0 || h <= 0) ? 0 : w * h;
  }

  /// Ersetzt einen Treffer VISUELL: Das alte Wort wird mit einem
  /// Rechteck in [coverColor] abgedeckt, der Ersatztext wird mit der
  /// extrahierten Größe/dem extrahierten Stil in der Standardschrift
  /// Helvetica darüber gezeichnet. Der Originaltext bleibt im
  /// Content-Stream enthalten und durchsuchbar — das ist KEIN
  /// Entfernen (dafür: Raster-Schwärzung). [hit] trägt die Bounds im
  /// angezeigten Seitenraum; umgerechnet wird über den Planner
  /// (Rotation + CropBox, siehe pdf_pro_planner.dart).
  Future<File> replaceTextVisually({
    required String absolutePath,
    required PdfTextHit hit,
    required String replacement,
    required Color coverColor,
  }) async {
    if (replacement.trim().isEmpty) {
      throw ArgumentError('Bitte einen Ersatztext eingeben.');
    }
    final document = await _load(absolutePath);
    validatePageNumber(hit.pageNumber, document.pages.count);
    final page = document.pages[hit.pageNumber - 1];
    final drawRect = extractedRectToDrawRect(
      displayRect: hit.bounds,
      pageWidthPt: page.size.width,
      pageHeightPt: page.size.height,
      rotationDegrees: page.rotation.index * 90,
    );
    final coverRect = padAndClampRect(
      drawRect,
      pageWidthPt: page.size.width,
      pageHeightPt: page.size.height,
    );
    page.graphics.drawRectangle(
      brush: PdfSolidBrush(_toPdfColor(coverColor)),
      bounds: Rect.fromLTWH(
          coverRect.left, coverRect.top, coverRect.width, coverRect.height),
    );
    final fontSize = hit.fontSize > 0 ? hit.fontSize : hit.bounds.height;
    if (fontSize < 6 || fontSize > 96) {
      throw ArgumentError('Die Schriftgröße muss zwischen 6 und 96 liegen.');
    }
    final styles = <PdfFontStyle>[
      if (hit.bold) PdfFontStyle.bold,
      if (hit.italic) PdfFontStyle.italic,
    ];
    final font = PdfStandardFont(
      PdfFontFamily.helvetica,
      fontSize,
      style: styles.isEmpty ? PdfFontStyle.regular : null,
      multiStyle: styles.isEmpty ? null : styles,
    );
    // Ersatz darf länger sein als das Original: Zeichenbreite bis zum
    // Seitenrand, Höhe eine Zeile — kein Reflow (Grenze §10.7).
    final availableWidth = page.size.width - drawRect.left;
    final textWidth =
        availableWidth > drawRect.width ? availableWidth : drawRect.width;
    page.graphics.drawString(
      replacement,
      font,
      brush: PdfSolidBrush(PdfColor(0, 0, 0)),
      bounds: Rect.fromLTWH(
          drawRect.left, drawRect.top, textWidth, fontSize * 1.5),
    );
    return _saveDocument(document, 'pro-ersetzt');
  }

  /// Deckt einen Bereich (Rechteck im gespeicherten Seitenraum, Punkte)
  /// mit einer Volltonfarbe ab — visuelles Abdecken wie beim Ersetzen,
  /// nur ohne Text. Der Inhalt darunter bleibt in der Datei enthalten;
  /// endgültiges Entfernen geht nur über die Raster-Schwärzung.
  Future<File> coverArea({
    required String absolutePath,
    required int pageNumber,
    required PdfPointRect rect,
    required Color color,
  }) async {
    if (rect.width <= 0 || rect.height <= 0) {
      throw ArgumentError('Der Abdeckbereich ist leer.');
    }
    final document = await _load(absolutePath);
    validatePageNumber(pageNumber, document.pages.count);
    final page = document.pages[pageNumber - 1];
    final clamped = padAndClampRect(
      rect,
      pageWidthPt: page.size.width,
      pageHeightPt: page.size.height,
      padding: 0,
    );
    page.graphics.drawRectangle(
      brush: PdfSolidBrush(_toPdfColor(color)),
      bounds: Rect.fromLTWH(
          clamped.left, clamped.top, clamped.width, clamped.height),
    );
    return _saveDocument(document, 'pro-abgedeckt');
  }

  /// Listet alle entfernbaren Objekte eines PDFs: Annotationen je
  /// Seite (ohne Widget-Annotationen — die gehören zu den
  /// Formularfeldern und werden über diese entfernt) und alle
  /// Formularfelder des Dokuments.
  Future<PdfRemovableObjects> listRemovableObjects(
    String absolutePath,
  ) async {
    final document = await _load(absolutePath);
    try {
      final annotations = <PdfAnnotationInfo>[];
      for (var p = 0; p < document.pages.count; p++) {
        final pageAnnotations = document.pages[p].annotations;
        for (var i = 0; i < pageAnnotations.count; i++) {
          final annotation = pageAnnotations[i];
          // Widget-Annotationen gehören zu Formularfeldern und werden
          // über diese entfernt. Die Klasse ist im Paket nicht
          // exportiert, daher der Abgleich über den Typnamen.
          if (annotation.runtimeType.toString() == 'WidgetAnnotation') {
            continue;
          }
          annotations.add(PdfAnnotationInfo(
            pageNumber: p + 1,
            index: i,
            typeName: annotation.runtimeType.toString(),
            text: annotation.text,
          ));
        }
      }
      final fields = <PdfFormFieldInfo>[];
      final formFields = document.form.fields;
      for (var i = 0; i < formFields.count; i++) {
        final field = formFields[i];
        fields.add(PdfFormFieldInfo(
          index: i,
          name: field.name ?? '',
          typeName: field.runtimeType.toString(),
        ));
      }
      return PdfRemovableObjects(
          annotations: annotations, formFields: fields);
    } finally {
      document.dispose();
    }
  }

  /// Entfernt die ausgewählten Annotationen und Formularfelder und
  /// speichert das Ergebnis als neue Datei. Die Auswahl wird über die
  /// Indizes aus [listRemovableObjects] adressiert; erst werden die
  /// Feld- und Annotations-Objekte eingesammelt, dann entfernt
  /// (Objektreferenzen statt Indizes — Entfernen verschiebt Indizes).
  Future<File> removeObjects({
    required String absolutePath,
    required List<PdfAnnotationInfo> annotations,
    required List<PdfFormFieldInfo> formFields,
  }) async {
    if (annotations.isEmpty && formFields.isEmpty) {
      throw ArgumentError('Bitte mindestens ein Objekt auswählen.');
    }
    final document = await _load(absolutePath);
    final fieldTargets = <PdfField>[];
    for (final info in formFields) {
      if (info.index < 0 || info.index >= document.form.fields.count) {
        throw ArgumentError(
            'Formularfeld ${info.index + 1} existiert nicht mehr.');
      }
      fieldTargets.add(document.form.fields[info.index]);
    }
    final annotationTargets = <(PdfPage, PdfAnnotation)>[];
    for (final info in annotations) {
      validatePageNumber(info.pageNumber, document.pages.count);
      final page = document.pages[info.pageNumber - 1];
      if (info.index < 0 || info.index >= page.annotations.count) {
        throw ArgumentError(
            'Annotation ${info.index + 1} auf Seite ${info.pageNumber} '
            'existiert nicht mehr.');
      }
      annotationTargets.add((page, page.annotations[info.index]));
    }
    for (final field in fieldTargets) {
      document.form.fields.remove(field);
    }
    for (final (page, annotation) in annotationTargets) {
      page.annotations.remove(annotation);
    }
    return _saveDocument(document, 'pro-objekte');
  }

  /// Erstellt ein neues PDF aus der Komposition (Seiten + Elemente,
  /// Planner-Modell) und speichert es als neue Datei in exports/.
  /// Die Ablage als Tresor-Dokument (Hash + DB) macht der Aufrufer
  /// über den VaultDao — wie bei den Vorlagen (§10.10).
  Future<File> createPdf({
    required List<PdfComposePageSpec> pages,
  }) async {
    validateComposePages(pages);
    final document = PdfDocument();
    for (final spec in pages) {
      final size = composePageSizePt(spec.format, landscape: spec.landscape);
      // Frische Settings je Seite (der Seiten-Clone beim Hinzufügen
      // übernimmt sie — dasselbe Muster wie in _copyPages), damit
      // Format-/Ausrichtungswechsel zwischen Seiten nicht an der
      // Reihenfolge der Setter hängen.
      document.pageSettings = PdfPageSettings(
        spec.format == PdfComposeFormat.a4
            ? PdfPageSize.a4
            : PdfPageSize.letter,
        spec.landscape
            ? PdfPageOrientation.landscape
            : PdfPageOrientation.portrait,
      );
      document.pageSettings.margins.all = 0;
      final page = document.pages.add();
      // Seitenmaß gegen die Planner-Größe prüfen (Engine-Konstanten).
      if ((page.size.width - size.width).abs() > 1 ||
          (page.size.height - size.height).abs() > 1) {
        document.dispose();
        throw StateError('Die Engine hat ein unerwartetes Seitenmaß '
            '(${page.size.width}×${page.size.height} statt '
            '${size.width}×${size.height}) erzeugt.');
      }
      for (final element in spec.elements) {
        final bounds = Rect.fromLTWH(element.rect.left, element.rect.top,
            element.rect.width, element.rect.height);
        final color = _pdfColorFromArgb(element.colorArgb);
        switch (element.kind) {
          case PdfComposeElementKind.text:
            page.graphics.drawString(
              element.text,
              PdfStandardFont(PdfFontFamily.helvetica, element.fontSize),
              brush: PdfSolidBrush(color),
              bounds: bounds,
            );
          case PdfComposeElementKind.image:
            page.graphics.drawImage(PdfBitmap(element.imageBytes!), bounds);
          case PdfComposeElementKind.rectangle:
            page.graphics.drawRectangle(
              brush: PdfSolidBrush(color),
              bounds: bounds,
            );
          case PdfComposeElementKind.line:
            page.graphics.drawLine(
              PdfPen(color, width: 1.5),
              Offset(element.rect.left, element.rect.top),
              Offset(element.rect.left + element.rect.width,
                  element.rect.top + element.rect.height),
            );
        }
      }
    }
    return _saveDocument(document, 'pro-erstellt');
  }

  PdfColor _pdfColorFromArgb(int argb) {
    return PdfColor(
      (argb >> 16) & 0xFF,
      (argb >> 8) & 0xFF,
      argb & 0xFF,
    );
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

/// Eine Annotation eines PDFs (PDF Studio, „Objekte entfernen"):
/// adressiert über Seite (1-basiert) + Index in der Annotationsliste
/// der Seite, wie von [PdfProService.listRemovableObjects] geliefert.
class PdfAnnotationInfo {
  const PdfAnnotationInfo({
    required this.pageNumber,
    required this.index,
    required this.typeName,
    required this.text,
  });

  final int pageNumber;
  final int index;
  final String typeName;
  final String text;

  @override
  bool operator ==(Object other) =>
      other is PdfAnnotationInfo &&
      other.pageNumber == pageNumber &&
      other.index == index;

  @override
  int get hashCode => Object.hash(pageNumber, index);
}

/// Ein Formularfeld eines PDFs (PDF Studio, „Objekte entfernen"):
/// adressiert über den Index in der Feldliste des Dokuments.
class PdfFormFieldInfo {
  const PdfFormFieldInfo({
    required this.index,
    required this.name,
    required this.typeName,
  });

  final int index;
  final String name;
  final String typeName;

  @override
  bool operator ==(Object other) =>
      other is PdfFormFieldInfo && other.index == index;

  @override
  int get hashCode => index.hashCode;
}

/// Ergebnis von [PdfProService.listRemovableObjects].
class PdfRemovableObjects {
  const PdfRemovableObjects({
    required this.annotations,
    required this.formFields,
  });

  final List<PdfAnnotationInfo> annotations;
  final List<PdfFormFieldInfo> formFields;

  bool get isEmpty => annotations.isEmpty && formFields.isEmpty;
}
