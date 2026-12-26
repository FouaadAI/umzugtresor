import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/docs/docx_text.dart';
import 'package:xml/xml.dart';

const _documentXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
    '<w:body>'
    '<w:p><w:r><w:t>Erster</w:t></w:r><w:r><w:t> Absatz</w:t></w:r></w:p>'
    '<w:p><w:r><w:t>Zweiter Absatz</w:t></w:r></w:p>'
    '<w:p/>'
    '</w:body></w:document>';

const _stylesXml =
    '<w:styles xmlns:w="http://schemas.openxmlformats.org/'
    'wordprocessingml/2006/main"><w:style w:styleId="Standard"/></w:styles>';

Uint8List buildTestDocx() {
  final archive = Archive();
  final docBytes = utf8.encode(_documentXml);
  archive.addFile(ArchiveFile('word/document.xml', docBytes.length, docBytes));
  final styleBytes = utf8.encode(_stylesXml);
  archive.addFile(
    ArchiveFile('word/styles.xml', styleBytes.length, styleBytes),
  );
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

String documentXmlOf(Uint8List docx) {
  final archive = ZipDecoder().decodeBytes(docx);
  final entry = archive.files.firstWhere((f) => f.name == 'word/document.xml');
  return utf8.decode(entry.content as List<int>);
}

void main() {
  group('docx textebene', () {
    test('Absätze werden extrahiert (Mehr-Run-Absatz zusammengeführt)', () {
      final paragraphs = extractDocxParagraphs(buildTestDocx());
      expect(paragraphs, ['Erster Absatz', 'Zweiter Absatz', '']);
    });

    test('Ersetzen schreibt in den ersten Run und leert die übrigen', () {
      final result = replaceDocxParagraphs(buildTestDocx(), {0: 'Neuer Text'});
      expect(extractDocxParagraphs(result), [
        'Neuer Text',
        'Zweiter Absatz',
        '',
      ]);
      final xml = XmlDocument.parse(documentXmlOf(result));
      final textNodes = xml.descendants
          .whereType<XmlElement>()
          .where((e) => e.name.local == 't')
          .map((e) => e.innerText)
          .toList();
      expect(textNodes.first, 'Neuer Text');
      expect(textNodes[1], '');
    });

    test('Leerzeichen am Rand setzen xml:space="preserve"', () {
      final result = replaceDocxParagraphs(buildTestDocx(), {
        1: ' mit Leerzeichen ',
      });
      expect(extractDocxParagraphs(result)[1], ' mit Leerzeichen ');
      expect(documentXmlOf(result), contains('xml:space="preserve"'));
    });

    test('Leerer Absatz ohne Run bekommt einen neuen Run', () {
      final result = replaceDocxParagraphs(buildTestDocx(), {2: 'Gefüllt'});
      expect(extractDocxParagraphs(result)[2], 'Gefüllt');
    });

    test('Andere ZIP-Einträge bleiben byte-genau unverändert (Roundtrip)', () {
      final original = buildTestDocx();
      final result = replaceDocxParagraphs(original, {0: 'X'});
      final before = ZipDecoder().decodeBytes(original);
      final after = ZipDecoder().decodeBytes(result);
      final beforeStyles = before.files.firstWhere(
        (f) => f.name == 'word/styles.xml',
      );
      final afterStyles = after.files.firstWhere(
        (f) => f.name == 'word/styles.xml',
      );
      expect(
        afterStyles.content as List<int>,
        beforeStyles.content as List<int>,
      );
      expect(after.files.map((f) => f.name), before.files.map((f) => f.name));
    });

    test('Defekte Datei wird mit verständlichem Fehler abgelehnt', () {
      expect(
        () => extractDocxParagraphs([1, 2, 3]),
        throwsA(isA<DocxTextException>()),
      );
      expect(
        () => replaceDocxParagraphs(buildTestDocx(), {9: 'x'}),
        throwsA(isA<DocxTextException>()),
      );
    });
  });
}
