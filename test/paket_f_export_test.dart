/// Paket F: Export-Tests (PDF/DOCX/Markdown) am Referenzdokument.
///
/// Das Referenzdokument enthält Überschrift, formatierte Läufe,
/// Aufzählung, Nummerierung, Checkbox-Listen, Zitat, Code-Block,
/// Tabelle mit Kopfzeile und ein Bild. Geprüft wird je Format der
/// erzeugte Inhalt: Markdown als exakte Ausgabe, DOCX über seine
/// XML-Struktur und die app-eigene Absatz-Extraktion, PDF über die
/// Text-Extraktion (Syncfusion, wie in den Bestands-PDF-Tests).
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/contracts/editor/editor_ports.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/docs/docx_text.dart';
import 'package:umzugtresor/core/editor/docx_export.dart';
import 'package:umzugtresor/core/editor/markdown_export.dart';
import 'package:umzugtresor/core/editor/pdf_export.dart';

Uint8List testPngBytes() {
  final image = img.Image(width: 4, height: 3);
  img.fill(image, color: img.ColorRgb8(34, 55, 72));
  return Uint8List.fromList(img.encodePng(image));
}

RichDocument referenceDocument() => RichDocument(
  title: 'Mein Protokoll',
  blocks: [
    const TextBlock(text: 'Überschrift Eins', attributes: {'header': 1}),
    TextBlock.rich(
      runs: const [
        TextRun('Normal, '),
        TextRun('fett', {'bold': true}),
        TextRun(' und '),
        TextRun('kursiv', {'italic': true}),
        TextRun(' sowie '),
        TextRun('unterstrichen', {'underline': true}),
        TextRun('.'),
      ],
    ),
    const TextBlock(text: 'Punkt A', attributes: {'list': 'bullet'}),
    const TextBlock(text: 'Punkt B', attributes: {'list': 'bullet'}),
    const TextBlock(text: 'Erstens', attributes: {'list': 'ordered'}),
    const TextBlock(text: 'Zweitens', attributes: {'list': 'ordered'}),
    const TextBlock(text: 'Offen', attributes: {'list': 'unchecked'}),
    const TextBlock(text: 'Erledigt', attributes: {'list': 'checked'}),
    const TextBlock(text: 'Wichtiges Zitat', attributes: {'blockquote': true}),
    const TextBlock(text: 'code();', attributes: {'code-block': true}),
    TableBlock(
      rows: const [
        [
          TableCell(text: 'Raum', header: true),
          TableCell(text: 'Zustand', header: true),
        ],
        [TableCell(text: 'Küche'), TableCell(text: 'gut')],
        [TableCell(text: 'Bad'), TableCell(text: 'ok')],
      ],
    ),
    const ImageBlock(
      relativePath: 'media/foto.png',
      alt: 'Foto der Küche',
      width: 4,
      height: 3,
    ),
    const TextBlock(text: 'Letzter Absatz.'),
  ],
);

Future<List<int>?> fakeResolver(String path) async =>
    path == 'media/foto.png' ? testPngBytes() : null;

String pdfText(List<int> bytes) {
  final doc = PdfDocument(inputBytes: bytes);
  try {
    return PdfTextExtractor(doc)
        .extractText()
        .replaceAll(RegExp(r'\s+'), ' ');
  } finally {
    doc.dispose();
  }
}

Archive zipOf(List<int> bytes) =>
    ZipDecoder().decodeBytes(bytes, verify: true);

String zipEntryText(Archive archive, String name) {
  final entry = archive.files.firstWhere((f) => f.name == name);
  return utf8.decode(entry.content as List<int>);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Markdown-Export (exakte Ausgabe)', () {
    test('Referenzdokument wird exakt abgebildet', () async {
      const exporter = UtdocMarkdownExport();
      final bytes = await exporter.export(referenceDocument());
      final markdown = utf8.decode(bytes);
      const expected = '# Mein Protokoll\n'
          '\n'
          '# Überschrift Eins\n'
          '\n'
          'Normal, **fett** und *kursiv* sowie <u>unterstrichen</u>.\n'
          '\n'
          '- Punkt A\n'
          '- Punkt B\n'
          '1. Erstens\n'
          '2. Zweitens\n'
          '- [ ] Offen\n'
          '- [x] Erledigt\n'
          '\n'
          '> Wichtiges Zitat\n'
          '\n'
          '```\n'
          'code();\n'
          '```\n'
          '\n'
          '| Raum | Zustand |\n'
          '| --- | --- |\n'
          '| Küche | gut |\n'
          '| Bad | ok |\n'
          '\n'
          '![Foto der Küche](media/foto.png)\n'
          '\n'
          'Letzter Absatz.\n';
      expect(markdown, expected);
    });

    test('Ohne Titel-Option entfällt die Titelzeile', () async {
      const exporter = UtdocMarkdownExport();
      final bytes = await exporter.export(
        referenceDocument(),
        options: const DocumentExportOptions(includeTitle: false),
      );
      expect(utf8.decode(bytes).startsWith('# Überschrift Eins'), isTrue);
    });

    test('Nummerierung beginnt je Gruppe neu', () {
      const exporter = UtdocMarkdownExport();
      final doc = RichDocument(
        title: '',
        blocks: const [
          TextBlock(text: 'A', attributes: {'list': 'ordered'}),
          TextBlock(text: 'Trenner'),
          TextBlock(text: 'B', attributes: {'list': 'ordered'}),
        ],
      );
      expect(
        exporter.renderMarkdown(
          doc,
          options: const DocumentExportOptions(includeTitle: false),
        ),
        '1. A\n\nTrenner\n\n1. B\n',
      );
    });
  });

  group('DOCX-Export (XML-Struktur)', () {
    Future<Archive> buildDocx() async {
      final exporter = UtdocDocxExport(imageResolver: fakeResolver);
      return zipOf(await exporter.export(referenceDocument()));
    }

    test('Paket enthält alle Pflicht-Teile und das Bild', () async {
      final archive = await buildDocx();
      final names = archive.files.map((f) => f.name).toSet();
      expect(
        names,
        containsAll([
          '[Content_Types].xml',
          '_rels/.rels',
          'word/document.xml',
          'word/styles.xml',
          'word/numbering.xml',
          'word/_rels/document.xml.rels',
          'word/media/image1.png',
        ]),
      );
    });

    test('Absatz-Extraktion findet alle Texte inkl. Tabellenzellen',
        () async {
      final exporter = UtdocDocxExport(imageResolver: fakeResolver);
      final bytes = await exporter.export(referenceDocument());
      final paragraphs = extractDocxParagraphs(bytes);
      expect(paragraphs, contains('Mein Protokoll'));
      expect(paragraphs, contains('Überschrift Eins'));
      expect(
        paragraphs,
        contains('Normal, fett und kursiv sowie unterstrichen.'),
      );
      expect(paragraphs, contains('Wichtiges Zitat'));
      expect(paragraphs, contains('Raum'));
      expect(paragraphs, contains('Küche'));
      expect(paragraphs, contains('Letzter Absatz.'));
    });

    test('document.xml trägt Styles, Fett-Lauf, Nummerierung, Tabelle',
        () async {
      final archive = await buildDocx();
      final xml = zipEntryText(archive, 'word/document.xml');
      expect(xml, contains('w:val="Title"'));
      expect(xml, contains('w:val="Heading1"'));
      expect(xml, contains('w:val="Quote"'));
      expect(xml, contains('<w:b/>'));
      expect(xml, contains('<w:i/>'));
      expect(xml, contains('w:val="single"')); // Unterstrichen
      expect(xml, contains('<w:tbl>'));
      expect(xml, contains('w:fill="D9D9D9"')); // Kopfzeilen-Schattierung
      expect(xml, contains('<w:numId w:val="1"/>')); // Aufzählung
      expect(xml, contains('<w:numId w:val="2"/>')); // Nummerierung
      expect(xml, contains('☑')); // Checkbox erledigt
      expect(xml, contains('☐')); // Checkbox offen
      expect(xml, contains('r:embed="rIdImg1"'));
      final numbering = zipEntryText(archive, 'word/numbering.xml');
      expect(numbering, contains('w:val="bullet"'));
      expect(numbering, contains('w:val="decimal"'));
    });

    test('Fehlendes Bild bricht den Export mit Meldung ab', () async {
      final exporter = UtdocDocxExport(
        imageResolver: (path) async => null,
      );
      await expectLater(
        exporter.export(referenceDocument()),
        throwsStateError,
      );
    });
  });

  group('PDF-Export (Text-Extraktion)', () {
    test('Alle Inhalte sind als Text auffindbar', () async {
      final exporter = UtdocPdfExport(imageResolver: fakeResolver);
      final bytes = await exporter.export(referenceDocument());
      expect(bytes.take(4), [0x25, 0x50, 0x44, 0x46]); // %PDF
      final text = pdfText(bytes);
      expect(text, contains('Mein Protokoll'));
      expect(text, contains('Überschrift Eins'));
      expect(text, contains('Normal,'));
      expect(text, contains('fett'));
      expect(text, contains('kursiv'));
      expect(text, contains('Punkt A'));
      expect(text, contains('Erstens'));
      expect(text, contains('Wichtiges Zitat'));
      expect(text, contains('code();'));
      expect(text, contains('Raum'));
      expect(text, contains('Küche'));
      expect(text, contains('Letzter Absatz.'));
    });

    test('Papierformate A5 und Letter werden erzeugt', () async {
      final exporter = UtdocPdfExport(imageResolver: fakeResolver);
      for (final size in [DocumentPageSize.a5, DocumentPageSize.letter]) {
        final bytes = await exporter.export(
          referenceDocument(),
          options: DocumentExportOptions(pageSize: size),
        );
        expect(bytes.take(4), [0x25, 0x50, 0x44, 0x46]);
      }
    });
  });

  group('Export-Ports gemeinsam', () {
    test('Dateinamen-Vorschlag bereinigt Sonderzeichen', () {
      const pdf = UtdocPdfExport();
      final doc = RichDocument(
        title: 'A/B: Test?',
        blocks: const [TextBlock(text: 'x')],
      );
      expect(pdf.suggestedBaseName(doc), 'A-B- Test-');
      expect(
        const UtdocMarkdownExport().suggestedBaseName(
          RichDocument(title: '  ', blocks: const []),
        ),
        'dokument',
      );
    });

    test('Formate und Endungen der Ports', () {
      expect(const UtdocPdfExport().format, DocumentExportFormat.pdf);
      expect(const UtdocDocxExport().format, DocumentExportFormat.docx);
      expect(
        const UtdocMarkdownExport().format,
        DocumentExportFormat.markdown,
      );
    });
  });
}
