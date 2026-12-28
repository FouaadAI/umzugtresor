/// Paket F: Modell- und Adapter-Tests des Rich-Text-Editors.
///
/// Belegt die verlustfreien Roundtrips des `.utdoc`-Modells
/// (JSON und Delta-Sicht, inkl. Inline-Läufen, Tabelle und Bild),
/// die Kanonisierung beider Delta-Schreibweisen (Modell-Form und
/// Editor-Form) und die Brücke zum flutter_quill-Delta über den
/// Adapter (Embeds als JSON-Strings).
library;

import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/editor/quill_adapter.dart';
import 'package:umzugtresor/core/editor/text_conversion.dart';

RichDocument referenceDocument() => RichDocument(
  title: 'Übergabe & Notizen',
  blocks: [
    const TextBlock(text: 'Protokoll', attributes: {'header': 1}),
    TextBlock.rich(
      runs: const [
        TextRun('Der Zustand ist '),
        TextRun('gut', {'bold': true}),
        TextRun(', aber die Küche hat '),
        TextRun('Mängel', {'italic': true, 'color': '#c00000'}),
        TextRun('.'),
      ],
    ),
    const TextBlock(text: 'Wasser abstellen', attributes: {'list': 'bullet'}),
    const TextBlock(text: 'Strom ablesen', attributes: {'list': 'bullet'}),
    const TextBlock(text: 'Schritt eins', attributes: {'list': 'ordered'}),
    const TextBlock(text: 'Schritt zwei', attributes: {'list': 'ordered'}),
    const TextBlock(
      text: 'Nicht vergessen',
      attributes: {'list': 'unchecked'},
    ),
    const TextBlock(text: 'Ein Zitat', attributes: {'blockquote': true}),
    TableBlock(
      rows: const [
        [
          TableCell(text: 'Raum', header: true),
          TableCell(text: 'Zustand', header: true),
        ],
        [TableCell(text: 'Küche'), TableCell(text: 'gut')],
      ],
    ),
    const ImageBlock(
      relativePath: 'media/foto-1.jpg',
      alt: 'Küche',
      width: 800,
      height: 600,
    ),
    const TextBlock(text: 'Ende.'),
  ],
);

void main() {
  group('RichDocument mit Läufen, Tabelle und Bild (Paket F)', () {
    test('JSON-Roundtrip ist verlustfrei', () {
      final doc = referenceDocument();
      final restored = RichDocument.decode(doc.encode());
      expect(restored, doc);
      expect(restored.imageBlocks.single.relativePath, 'media/foto-1.jpg');
      expect(restored.imageBlocks.single.width, 800);
      final richBlock = restored.textBlocks.elementAt(1);
      expect(richBlock.inlineRuns.length, 5);
      expect(richBlock.inlineRuns[1].attributes, {'bold': true});
      expect(richBlock.inlineRuns[3].attributes['color'], '#c00000');
    });

    test('Delta-Roundtrip ist verlustfrei', () {
      final doc = referenceDocument();
      final restored = RichDocument.fromDelta(doc.toDelta(), title: doc.title);
      expect(restored, doc);
    });

    test('Editor-Delta (Lauf-Ops + Umbruch-Op) wird verlustfrei gelesen', () {
      // Schreibweise eines echten Editors: Inline-Attribute an den
      // Lauf-Ops, Block-Attribute am Umbruch-Op, Embeds als Maps.
      final ops = <Map<String, dynamic>>[
        {'insert': 'Protokoll'},
        {
          'insert': '\n',
          'attributes': {'header': 1},
        },
        {'insert': 'Der Zustand ist '},
        {
          'insert': 'gut',
          'attributes': {'bold': true},
        },
        {'insert': ', aber die Küche hat '},
        {
          'insert': 'Mängel',
          'attributes': {'italic': true, 'color': '#c00000'},
        },
        {'insert': '.'},
        {'insert': '\n'},
        {
          'insert': 'Wasser abstellen',
        },
        {
          'insert': '\n',
          'attributes': {'list': 'bullet'},
        },
        {
          'insert': 'Strom ablesen',
        },
        {
          'insert': '\n',
          'attributes': {'list': 'bullet'},
        },
        {'insert': 'Schritt eins'},
        {
          'insert': '\n',
          'attributes': {'list': 'ordered'},
        },
        {'insert': 'Schritt zwei'},
        {
          'insert': '\n',
          'attributes': {'list': 'ordered'},
        },
        {'insert': 'Nicht vergessen'},
        {
          'insert': '\n',
          'attributes': {'list': 'unchecked'},
        },
        {'insert': 'Ein Zitat'},
        {
          'insert': '\n',
          'attributes': {'blockquote': true},
        },
        {
          'insert': {
            'utdocTable': {
              'rows': [
                [
                  {'text': 'Raum', 'header': true},
                  {'text': 'Zustand', 'header': true},
                ],
                [
                  {'text': 'Küche'},
                  {'text': 'gut'},
                ],
              ],
            },
          },
        },
        {'insert': '\n'},
        {
          'insert': {
            'utdocImage': {
              'path': 'media/foto-1.jpg',
              'alt': 'Küche',
              'width': 800,
              'height': 600,
            },
          },
        },
        {'insert': '\n'},
        {'insert': 'Ende.'},
        {'insert': '\n'},
      ];
      final doc = RichDocument.fromDelta(ops, title: 'Übergabe & Notizen');
      expect(doc, referenceDocument());
      // Und der Rückweg über das Modell-Delta bleibt stabil.
      expect(RichDocument.fromDelta(doc.toDelta(), title: doc.title), doc);
    });

    test('Einfache und Lauf-Form desselben Absatzes sind gleich', () {
      const legacy = TextBlock(
        text: 'Wichtig',
        attributes: {'bold': true, 'header': 2},
      );
      final rich = TextBlock.rich(
        runs: const [
          TextRun('Wichtig', {'bold': true}),
        ],
        attributes: const {'header': 2},
      );
      expect(rich, legacy);
      expect(rich.hashCode, legacy.hashCode);
    });

    test('TextBlock.rich lehnt Inline-Attribute am Block ab', () {
      expect(
        () => TextBlock.rich(
          runs: const [TextRun('x')],
          attributes: const {'bold': true},
        ),
        throwsArgumentError,
      );
    });

    test('Fremdes Embed im Delta wird abgelehnt', () {
      expect(
        () => RichDocument.fromDelta(const [
          {
            'insert': {'video': 'https://example.invalid/v.mp4'},
          },
          {'insert': '\n'},
        ]),
        throwsFormatException,
      );
    });

    test('plainText enthält Läufe, Tabellenzellen und Bild-Alt-Text', () {
      final text = referenceDocument().plainText;
      expect(text, contains('Der Zustand ist gut, aber die Küche hat Mängel.'));
      expect(text, contains('Küche\tgut'));
      expect(text, contains('Küche'));
    });
  });

  group('Quill-Adapter', () {
    test('Modell → Editor-Delta → Modell ist verlustfrei', () {
      final doc = referenceDocument();
      final delta = richDocumentToQuillDelta(doc);
      // Das Delta muss ein gültiges Editor-Dokument ergeben.
      final quillDocument = Document.fromDelta(delta);
      expect(quillDocument.toPlainText(), contains('Der Zustand ist gut'));
      final restored = quillDeltaToRichDocument(delta, title: doc.title);
      expect(restored, doc);
    });

    test('Editor-Delta mit Embed-Strings wird gelesen', () {
      final table = TableBlock(
        rows: const [
          [TableCell(text: 'A', header: true)],
          [TableCell(text: 'B')],
        ],
      );
      final delta = Delta()
        ..insert('Vorher\n')
        ..insert({kUtdocTableEmbedType: tableBlockToEmbedData(table)})
        ..insert('\n')
        ..insert('Nachher\n');
      final doc = quillDeltaToRichDocument(delta, title: 'T');
      expect(doc.blocks.length, 3);
      expect(doc.tableBlocks.single, table);
      expect(doc.textBlocks.first.text, 'Vorher');
      expect(doc.textBlocks.last.text, 'Nachher');
    });

    test('Tabellen- und Bild-Embed-Daten runden sich selbst', () {
      final table = TableBlock(
        rows: const [
          [TableCell(text: 'x', header: true), TableCell(text: 'y')],
        ],
      );
      expect(tableBlockFromEmbedData(tableBlockToEmbedData(table)), table);
      const image = ImageBlock(
        relativePath: 'media/a.png',
        alt: 'A',
        width: 10,
        height: 20,
      );
      expect(imageBlockFromEmbedData(imageBlockToEmbedData(image)), image);
    });
  });

  group('Text-Umwandlung (Abwärtskompatibilität)', () {
    test('Zeilen werden Absätze, Fließtext bleibt identisch', () {
      const source = 'Erste Zeile\nZweite Zeile\n\nVierte Zeile';
      final doc = textToRichDocument(source, title: 'Alt');
      expect(doc.blocks.length, 4);
      expect(doc.plainText, source);
    });

    test('Abschließender Umbruch erzeugt keinen Leer-Absatz', () {
      final doc = textToRichDocument('Nur eine Zeile\n', title: 'Alt');
      expect(doc.blocks.length, 1);
      expect(doc.plainText, 'Nur eine Zeile');
    });

    test('CRLF wird auf LF normalisiert', () {
      final doc = textToRichDocument('A\r\nB\r\n', title: 'Alt');
      expect(doc.plainText, 'A\nB');
    });

    test('Leerer Text ergibt einen leeren Absatz', () {
      final doc = textToRichDocument('', title: 'Alt');
      expect(doc.blocks.length, 1);
      expect(doc.plainText, '');
    });
  });
}
