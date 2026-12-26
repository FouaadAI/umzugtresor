import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/core/pdf/pdf_pro_planner.dart';
import 'package:umzugtresor/features/vault/application/pdf_pro_service.dart';

/// Regressionstests v1.4: eigener Glyphen-Suchindex (statt
/// Syncfusion findText) und der einheitliche Seiten-Editor
/// (Tap-a-line-Anwenden, Elemente auf bestehende Seite legen).
/// Die hier mit Syncfusion gebauten Fixtures prüfen die
/// Fragment-Logik über echte Extraktionsdaten; das Skia/CID-
/// Fixture (Chromium-Export, Fouaads „Hardware Notes"-Fall) liegt
/// als DTO-Fixture in den Harness-Tests (pdf_search_index_test)
/// und wurde zusätzlich lokal gegen die echte Datei geprüft.

Future<List<int>> buildFragmentedPdf() async {
  final document = PdfDocument();
  document.pageSettings.margins.all = 0;
  final page = document.pages.add();
  final bold25 = PdfStandardFont(
    PdfFontFamily.helvetica,
    25,
    style: PdfFontStyle.bold,
  );
  final symbol = PdfStandardFont(PdfFontFamily.symbol, 25);
  final brush = PdfSolidBrush(PdfColor(0, 0, 0));
  // Symbol-Run VOR der Phrase (wie der Type-3-Emoji-Run im
  // Chromium-Export).
  page.graphics.drawString('q', symbol, brush: brush,
      bounds: const Rect.fromLTWH(45, 43, 36, 34));
  // „Hardware Notes" als zwei getrennte drawString-Läufe, nur durch
  // Abstand getrennt — kein Leerzeichen im Zeichenstrom.
  page.graphics.drawString('Hardware', bold25, brush: brush,
      bounds: const Rect.fromLTWH(87, 43, 135, 34));
  page.graphics.drawString('Notes', bold25, brush: brush,
      bounds: const Rect.fromLTWH(228.5, 43, 82, 34));
  // Wort über zwei Läufe ohne Abstand gesplittet (TJ-Operator).
  page.graphics.drawString('Hard', bold25, brush: brush,
      bounds: const Rect.fromLTWH(87, 120, 66, 34));
  page.graphics.drawString('ware', bold25, brush: brush,
      bounds: const Rect.fromLTWH(153, 120, 69, 34));
  // Zweite, leere Seite (Scan-ähnlich: kein Textlayer).
  document.pages.add();
  final bytes = await document.save();
  document.dispose();
  return bytes;
}

Uint8List tinyPng() {
  final image = img.Image(width: 16, height: 8);
  img.fill(image, color: img.ColorRgb8(30, 30, 120));
  return img.encodePng(image);
}

void main() {
  late Directory tempDir;
  late PdfProService service;
  late String sourcePath;

  setUp(() async {
    tempDir = Directory.systemTemp.createTempSync('pdf_search_editor_test');
    service = PdfProService(mediaStore: MediaStore(tempDir));
    sourcePath = '${tempDir.path}/source.pdf';
    await File(sourcePath).writeAsBytes(await buildFragmentedPdf());
  });

  tearDown(() {
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  group('Suchindex (Regression: fragmentierte Phrase)', () {
    test('findet „Hardware Notes" über die Fragment-Grenze', () async {
      final result = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'Hardware Notes',
      );
      expect(result.hits.length, 1);
      final hit = result.hits.single;
      expect(hit.pageNumber, 1);
      expect(hit.text, contains('Hardware'));
      expect(hit.lineBounds, isNotNull);
      expect(hit.lineRects, isNotEmpty);
      expect(hit.fontSize, closeTo(25, 1.5));
      expect(hit.bold, isTrue);
    });

    test('findet ein über Läufe gesplittetes Wort', () async {
      final result = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'Hardware',
      );
      // Einmal als Phrase-Anfang (Zeile 1), einmal gesplittet
      // (Zeile 2) — beide Zeilen liefern je einen Treffer.
      expect(result.hits.length, 2);
    });

    test('Groß-/Kleinschreibung ist eine echte Option', () async {
      final insensitive = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'hardware notes',
      );
      expect(insensitive.hits, hasLength(1));
      final sensitive = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'hardware notes',
        caseSensitive: true,
      );
      expect(sensitive.hits, isEmpty);
    });

    test('leere Seite steht in pagesWithoutTextLayer', () async {
      final result = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'Hardware Notes',
      );
      expect(result.pageCount, 2);
      expect(result.pagesWithoutTextLayer, [2]);
    });

    test('findTextMatches-Fassade liefert dieselben Treffer', () async {
      final hits = await service.findTextMatches(
        absolutePath: sourcePath,
        query: 'Hardware Notes',
      );
      expect(hits, hasLength(1));
    });
  });

  group('Tap-a-line anwenden (replaceLineVisually)', () {
    test('neuer Text ist extrahierbar, Original bleibt (ehrlich)',
        () async {
      final result = await service.searchDocument(
        absolutePath: sourcePath,
        query: 'Hardware Notes',
      );
      final hit = result.hits.single;
      final out = await service.replaceLineVisually(
        absolutePath: sourcePath,
        pageNumber: hit.pageNumber,
        lineBounds: hit.lineBounds!,
        replacement: 'Geräte Notizen',
        coverColor: const Color(0xFFFFFFFF),
        textColor: const Color(0xFF000000),
        fontSize: hit.fontSize,
        fontFamily: composeFontFamilyForExtractedName(hit.fontName),
        bold: true,
      );
      final page = await service.extractPageText(
        absolutePath: out.path,
        pageNumber: 1,
      );
      final texts = [for (final l in page.lines) l.text].join('\n');
      expect(texts, contains('Geräte'));
      // Visuelles Ersetzen: Das Original bleibt im Zeichenstrom
      // (dafür gibt es „Schwärzen") — der Test hält genau dieses
      // ehrliche Verhalten fest.
      expect(texts, contains('Hardware'));
    });
  });

  group('Elemente auf bestehende Seite (applyElementsToPage)', () {
    test('Text- und Signatur-Element landen auf der Seite', () async {
      final out = await service.applyElementsToPage(
        absolutePath: sourcePath,
        pageNumber: 1,
        elements: [
          const PdfComposeElement(
            kind: PdfComposeElementKind.text,
            rect: PdfPointRect(left: 60, top: 300, width: 300, height: 40),
            text: 'Neuer Block',
            fontSize: 16,
          ),
          PdfComposeElement(
            kind: PdfComposeElementKind.signature,
            rect: const PdfPointRect(
                left: 60, top: 400, width: 120, height: 60),
            imageBytes: tinyPng(),
          ),
        ],
      );
      final page = await service.extractPageText(
        absolutePath: out.path,
        pageNumber: 1,
      );
      expect(
        [for (final l in page.lines) l.text].join('\n'),
        contains('Neuer Block'),
      );
    });

    test('versteckte Elemente werden nicht gezeichnet', () async {
      final out = await service.applyElementsToPage(
        absolutePath: sourcePath,
        pageNumber: 1,
        elements: [
          const PdfComposeElement(
            kind: PdfComposeElementKind.text,
            rect: PdfPointRect(left: 60, top: 300, width: 300, height: 40),
            text: 'UnsichtbarXYZ',
            fontSize: 16,
            hidden: true,
          ),
        ],
      );
      final page = await service.extractPageText(
        absolutePath: out.path,
        pageNumber: 1,
      );
      expect(
        [for (final l in page.lines) l.text].join('\n'),
        isNot(contains('UnsichtbarXYZ')),
      );
    });
  });

  group('Punkt-Umkehr (displayPointToStoredPoint)', () {
    test('Roundtrip über storedRectToDisplayRect für alle Rotationen',
        () {
      const stored = PdfPointRect(left: 100, top: 200, width: 150, height: 40);
      for (final rotation in [0, 90, 180, 270]) {
        final display = storedRectToDisplayRect(
          storedRect: stored,
          pageWidthPt: 595,
          pageHeightPt: 842,
          rotationDegrees: rotation,
        );
        final back = displayPointToStoredPoint(
          x: display.left + display.width / 2,
          y: display.top + display.height / 2,
          pageWidthPt: 595,
          pageHeightPt: 842,
          rotationDegrees: rotation,
        );
        expect(back.x, closeTo(175, 0.001), reason: 'rot $rotation');
        expect(back.y, closeTo(220, 0.001), reason: 'rot $rotation');
      }
    });
  });

  group('Export-Umbruch (layoutComposeTextLines)', () {
    test('langer Text bricht in mehrere Zeilen um', () {
      final lines = service.layoutComposeTextLines(
        text: 'Dies ist ein längerer Satz der in einem schmalen '
            'Block umgebrochen werden muss',
        fontSize: 12,
        family: PdfComposeFontFamily.helvetica,
        maxWidthPt: 120,
      );
      expect(lines.length, greaterThan(1));
      expect(lines.join(' '), contains('umgebrochen'));
    });

    test('harte Zeilenumbrüche bleiben erhalten', () {
      final lines = service.layoutComposeTextLines(
        text: 'Zeile eins\nZeile zwei',
        fontSize: 12,
        family: PdfComposeFontFamily.helvetica,
        maxWidthPt: 400,
      );
      expect(lines, ['Zeile eins', 'Zeile zwei']);
    });
  });
}
