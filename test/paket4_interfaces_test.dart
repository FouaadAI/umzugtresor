/// Paket 4, Teil D: Modell-Tests der Schnittstellen-Vorbereitung
/// für Paket F (Editor), OCR und die Lokalisierung/Begriffshilfe.
///
/// Geprüft werden nur die reinen Dart-Modelle der Verträge unter
/// `lib/core/contracts/` (JSON- und Delta-Roundtrips, Invarianten).
/// Es gibt bewusst keine Implementierungen der Ports zu testen —
/// die Folgepakete bauen sie.
library;

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/contracts/editor/editor_ports.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/contracts/l10n/term_aid.dart';
import 'package:umzugtresor/core/contracts/ocr/ocr_models.dart';
import 'package:umzugtresor/core/contracts/ocr/ocr_port.dart';

RichDocument sampleDocument() => RichDocument(
  title: 'Übergabeprotokoll',
  blocks: [
    const TextBlock(text: 'Wohnungsübergabe', attributes: {'header': 1}),
    const TextBlock(
      text: 'Zählerstand Strom: 12345',
      attributes: {'bold': true},
    ),
    TableBlock(
      rows: const [
        [
          TableCell(text: 'Raum', header: true),
          TableCell(text: 'Zustand', header: true),
        ],
        [TableCell(text: 'Küche'), TableCell(text: 'gut')],
        [TableCell(text: 'Bad'), TableCell(text: 'kleine Macke')],
      ],
    ),
    const TextBlock(text: 'Unterschrift folgt.'),
  ],
);

void main() {
  group('RichDocument (Paket-F-Modell)', () {
    test('JSON-Roundtrip erhält Titel, Blöcke, Tabelle und Attribute', () {
      final doc = sampleDocument();
      final restored = RichDocument.decode(doc.encode());
      expect(restored, doc);
      expect(restored.title, 'Übergabeprotokoll');
      expect(restored.tableBlocks.single.columnCount, 2);
      expect(restored.tableBlocks.single.rowCount, 3);
      expect(restored.textBlocks.first.attributes, {'header': 1});
    });

    test('Delta-Roundtrip erhält die Blockfolge inkl. Tabelle', () {
      final doc = sampleDocument();
      final restored = RichDocument.fromDelta(doc.toDelta(), title: doc.title);
      expect(restored, doc);
    });

    test('Delta-Form: Text als insert mit Umbruch, Tabelle als Embed', () {
      final delta = sampleDocument().toDelta();
      expect(delta.first, {
        'insert': 'Wohnungsübergabe\n',
        'attributes': {'header': 1},
      });
      final embed = delta.firstWhere((op) => op['insert'] is Map);
      expect((embed['insert'] as Map).containsKey('utdocTable'), isTrue);
    });

    test('plainText enthält Textblöcke und Tabellenzellen', () {
      final text = sampleDocument().plainText;
      expect(text, contains('Wohnungsübergabe'));
      expect(text, contains('Küche\tgut'));
      expect(text, contains('Unterschrift folgt.'));
    });

    test('Tabelle erzwingt gleiche Zeilenbreite und Mindestgröße', () {
      expect(
        () => TableBlock(
          rows: const [
            [TableCell(text: 'a')],
            [TableCell(text: 'a'), TableCell(text: 'b')],
          ],
        ),
        throwsArgumentError,
      );
      expect(() => TableBlock(rows: const []), throwsArgumentError);
    });

    test('Unbekannter Block-Typ und neuere Version werden abgelehnt', () {
      expect(
        () => RichDocument.fromJson(const {
          'format': 'utdoc',
          'version': 1,
          'title': 'x',
          'blocks': [
            {'type': 'video'},
          ],
        }),
        throwsFormatException,
      );
      expect(
        () => RichDocument.fromJson(const {
          'format': 'utdoc',
          'version': 99,
          'title': 'x',
          'blocks': <dynamic>[],
        }),
        throwsFormatException,
      );
    });

    test('Blöcke sind von außen unveränderlich', () {
      final doc = sampleDocument();
      expect(
        () => doc.blocks.add(const TextBlock(text: 'x')),
        throwsUnsupportedError,
      );
    });

    test('UtdocRef-Roundtrip (Editor-Ports)', () {
      const ref = UtdocRef(
        vaultDocumentId: 'doc-1',
        relativePath: 'media/doc-1.utdoc',
        title: 'Protokoll',
      );
      expect(UtdocRef.fromJson(ref.toJson()), ref);
      expect(DocumentExportFormat.pdf.fileExtension, 'pdf');
      expect(DocumentExportFormat.markdown.fileExtension, 'md');
    });
  });

  group('OcrResult (OCR-Modell)', () {
    OcrResult sampleResult() => OcrResult(
      fullText: 'Rechnung Strom Mai',
      languages: const ['deu'],
      engineName: 'tesseract',
      engineVersion: '5.x',
      pages: [
        OcrPage(
          pageIndex: 0,
          imageWidth: 1000,
          imageHeight: 1400,
          words: [
            OcrWord(
              text: 'Rechnung',
              box: const OcrBoundingBox(x: 10, y: 20, width: 200, height: 40),
              confidence: 0.98,
            ),
            OcrWord(
              text: 'Strom',
              box: const OcrBoundingBox(x: 220, y: 20, width: 120, height: 40),
              confidence: 0.9,
            ),
            OcrWord(
              text: 'Mai',
              box: const OcrBoundingBox(x: 350, y: 20, width: 80, height: 40),
              confidence: 0.82,
            ),
          ],
        ),
      ],
    );

    test('JSON-Roundtrip erhält Volltext, Wörter, Boxen, Konfidenzen', () {
      final result = sampleResult();
      final restored = OcrResult.decode(result.encode());
      expect(restored, result);
      expect(restored.allWords.length, 3);
      expect(restored.allWords.first.box.right, 210);
      expect(restored.pages.single.plainText, 'Rechnung Strom Mai');
    });

    test('Mittlere Konfidenz über alle Wörter', () {
      expect(sampleResult().meanConfidence, closeTo(0.9, 0.0001));
      final empty = OcrResult(
        fullText: '',
        languages: const ['deu'],
        pages: const [],
      );
      expect(empty.meanConfidence, 0.0);
    });

    test('Konfidenz außerhalb 0..1 wird abgelehnt', () {
      expect(
        () => OcrWord(
          text: 'x',
          box: const OcrBoundingBox(x: 0, y: 0, width: 1, height: 1),
          confidence: 1.5,
        ),
        throwsArgumentError,
      );
    });

    test('OcrInput erzwingt genau eine Quelle und eine Sprache', () {
      final fileInput = OcrInput.file(
        path: '/tmp/a.png',
        languages: const ['deu'],
      );
      expect(fileInput.filePath, '/tmp/a.png');
      expect(fileInput.imageBytes, isNull);
      final bytesInput = OcrInput.bytes(
        bytes: Uint8List.fromList([1, 2]),
        languages: const ['ara'],
      );
      expect(bytesInput.filePath, isNull);
      expect(
        () => OcrInput.file(path: '/tmp/a.png', languages: const []),
        throwsArgumentError,
      );
    });
  });

  group('TermAidEntry (Begriffshilfe-Modell)', () {
    test('JSON-Roundtrip inkl. Kategorie', () {
      const entry = TermAidEntry(
        termDe: 'Kaution',
        translation: 'وديعة تأمين',
        context: 'Betrag, den der Vermieter als Sicherheit behält.',
        targetLanguage: 'ar',
        category: 'geld',
      );
      expect(TermAidEntry.decode(entry.encode()), entry);
    });

    test('Fehlende Pflichtfelder werden abgelehnt', () {
      expect(
        () => TermAidEntry.fromJson(const {'termDe': 'Kaution'}),
        throwsFormatException,
      );
    });
  });
}
