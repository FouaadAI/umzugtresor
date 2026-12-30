import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/docs/docx_structure.dart';
import 'package:umzugtresor/core/docs/docx_text.dart';
import 'package:umzugtresor/core/docs/safe_zip.dart';

const _wNs =
    'xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"';

/// Dokument mit Überschriften (Formatvorlage englisch + deutsch),
/// Normalabsatz, Listenpunkt und einer 2×2-Tabelle, deren letzte
/// Zelle zwei Absätze trägt. Absatzindizes in Dokumentreihenfolge:
/// 0 Haupttitel, 1 Untertitel, 2 Normaler Absatz, 3 Listenpunkt,
/// 4 A1, 5 B1, 6 A2, 7 B2a, 8 B2b.
const _structureXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<w:document $_wNs>'
    '<w:body>'
    '<w:p><w:pPr><w:pStyle w:val="Heading1"/></w:pPr>'
    '<w:r><w:t>Haupttitel</w:t></w:r></w:p>'
    '<w:p><w:pPr><w:pStyle w:val="Überschrift 2"/></w:pPr>'
    '<w:r><w:t>Untertitel</w:t></w:r></w:p>'
    '<w:p><w:r><w:t>Normaler Absatz</w:t></w:r></w:p>'
    '<w:p><w:pPr><w:numPr><w:ilvl w:val="0"/><w:numId w:val="1"/></w:numPr>'
    '</w:pPr><w:r><w:t>Listenpunkt</w:t></w:r></w:p>'
    '<w:tbl>'
    '<w:tr>'
    '<w:tc><w:p><w:r><w:t>A1</w:t></w:r></w:p></w:tc>'
    '<w:tc><w:p><w:r><w:t>B1</w:t></w:r></w:p></w:tc>'
    '</w:tr>'
    '<w:tr>'
    '<w:tc><w:p><w:r><w:t>A2</w:t></w:r></w:p></w:tc>'
    '<w:tc><w:p><w:r><w:t>B2a</w:t></w:r></w:p>'
    '<w:p><w:r><w:t>B2b</w:t></w:r></w:p></w:tc>'
    '</w:tr>'
    '</w:tbl>'
    '</w:body></w:document>';

/// Dokument für die Vorrangregeln: Gliederungsebene statt
/// Formatvorlage und ein nummerierter Absatz mit
/// Überschriften-Formatvorlage (Überschrift muss gewinnen).
const _priorityXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<w:document $_wNs>'
    '<w:body>'
    '<w:p><w:pPr><w:outlineLvl w:val="2"/></w:pPr>'
    '<w:r><w:t>Nur Gliederungsebene</w:t></w:r></w:p>'
    '<w:p><w:pPr><w:pStyle w:val="Heading3"/>'
    '<w:numPr><w:ilvl w:val="0"/><w:numId w:val="1"/></w:numPr></w:pPr>'
    '<w:r><w:t>Nummerierte Überschrift</w:t></w:r></w:p>'
    '</w:body></w:document>';

Uint8List buildDocxWith(String documentXml) {
  final archive = Archive();
  final docBytes = utf8.encode(documentXml);
  archive.addFile(ArchiveFile('word/document.xml', docBytes.length, docBytes));
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

Uint8List buildZip(Map<String, List<int>> entries) {
  final archive = Archive();
  entries.forEach((name, data) {
    archive.addFile(ArchiveFile(name, data.length, data));
  });
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  group('docx strukturmodell', () {
    test('Blockarten und -reihenfolge inkl. Überschriften-Ebenen', () {
      final structure = parseDocxStructure(buildDocxWith(_structureXml));
      expect(structure.blocks.map((b) => b.kind), [
        DocxBlockKind.heading,
        DocxBlockKind.heading,
        DocxBlockKind.paragraph,
        DocxBlockKind.listItem,
        DocxBlockKind.table,
      ]);
      expect(structure.blocks[0].headingLevel, 1);
      expect(structure.blocks[1].headingLevel, 2);
      expect(structure.blocks[2].headingLevel, isNull);
      expect(structure.blocks[0].paragraphIndices, [0]);
      expect(structure.blocks[1].paragraphIndices, [1]);
      expect(structure.blocks[2].paragraphIndices, [2]);
      expect(structure.blocks[3].paragraphIndices, [3]);
      expect(structure.blocks[4].paragraphIndices, isEmpty);
      expect(structure.blocks[4].tableRows, isNotNull);
    });

    test('Tabellen-Zellen tragen die globalen Absatzindizes', () {
      final structure = parseDocxStructure(buildDocxWith(_structureXml));
      final rows = structure.blocks[4].tableRows!;
      expect(rows, hasLength(2));
      expect(rows[0].cells.map((c) => c.paragraphIndices), [
        [4],
        [5],
      ]);
      expect(rows[1].cells.map((c) => c.paragraphIndices), [
        [6],
        [7, 8],
      ]);
      expect(structure.textOfParagraphs(rows[0].cells[0].paragraphIndices), 'A1');
      expect(
        structure.textOfParagraphs(rows[1].cells[1].paragraphIndices),
        'B2a\nB2b',
      );
    });

    test('paragraphTexts stimmen mit extractDocxParagraphs überein', () {
      final bytes = buildDocxWith(_structureXml);
      final structure = parseDocxStructure(bytes);
      expect(structure.paragraphTexts, extractDocxParagraphs(bytes));
      expect(structure.paragraphTexts, [
        'Haupttitel',
        'Untertitel',
        'Normaler Absatz',
        'Listenpunkt',
        'A1',
        'B1',
        'A2',
        'B2a',
        'B2b',
      ]);
      // Jeder Absatzindex ist genau einem Block bzw. einer Zelle
      // zugeordnet (Indexdeckung wie in der Bibliotheks-Dokumentation).
      final assigned = <int>[];
      for (final block in structure.blocks) {
        assigned.addAll(block.paragraphIndices);
        for (final row in block.tableRows ?? const <DocxTableRow>[]) {
          for (final cell in row.cells) {
            assigned.addAll(cell.paragraphIndices);
          }
        }
      }
      assigned.sort();
      expect(assigned, List.generate(structure.paragraphTexts.length, (i) => i));
    });

    test('outlineLvl zählt als Überschrift, Überschrift schlägt Liste', () {
      final structure = parseDocxStructure(buildDocxWith(_priorityXml));
      expect(structure.blocks.map((b) => b.kind), [
        DocxBlockKind.heading,
        DocxBlockKind.heading,
      ]);
      expect(structure.blocks[0].headingLevel, 3);
      expect(structure.blocks[1].headingLevel, 3);
    });

    test('Ersetzen in einer Tabellenzelle ist nach erneutem Parsen sichtbar', () {
      final bytes = buildDocxWith(_structureXml);
      final replaced = replaceDocxParagraphs(bytes, {5: 'B1 neu'});
      final structure = parseDocxStructure(replaced);
      final cell = structure.blocks[4].tableRows![0].cells[1];
      expect(cell.paragraphIndices, [5]);
      expect(structure.textOfParagraphs(cell.paragraphIndices), 'B1 neu');
      expect(extractDocxParagraphs(replaced)[5], 'B1 neu');
    });

    test('Defektes XML und defektes ZIP werden getrennt gemeldet', () {
      expect(
        () => parseDocxStructure(buildDocxWith('<w:document><w:body>')),
        throwsA(
          isA<DocxTextException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errDocxUnreadable',
          ),
        ),
      );
      expect(
        () => parseDocxStructure([1, 2, 3]),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipInvalid',
          ),
        ),
      );
    });
  });

  group('safe zip', () {
    test('Zip-Slip-Namen werden abgelehnt', () {
      for (final name in ['../evil.txt', '/abs.txt', 'C:\\evil', 'a/../../b']) {
        expect(isSafeZipEntryName(name), isFalse, reason: name);
        expect(
          () => readZipSafely(buildZip({name: utf8.encode('x')})),
          throwsA(
            isA<ZipGuardException>().having(
              (e) => e.messageKey,
              'messageKey',
              'errZipUnsafeName',
            ),
          ),
          reason: name,
        );
      }
    });

    test('Normale relative Namen sind sicher', () {
      expect(isSafeZipEntryName('word/document.xml'), isTrue);
      expect(isSafeZipEntryName('a/b/c.txt'), isTrue);
      expect(isSafeZipEntryName('a/..b/c.txt'), isTrue);
      expect(isSafeZipEntryName(''), isFalse);
    });

    test('Zu viele Einträge werden abgelehnt', () {
      final bytes = buildZip({
        'a.txt': utf8.encode('a'),
        'b.txt': utf8.encode('b'),
        'c.txt': utf8.encode('c'),
      });
      expect(
        () => readZipSafely(bytes, limits: const SafeZipLimits(maxEntries: 2)),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipTooManyEntries',
          ),
        ),
      );
    });

    test('Bombe: Gesamtgröße über dem Limit wird abgelehnt', () {
      // 2 MB Nullbytes komprimieren auf wenige KB; das hohe
      // Verhältnis-Limit isoliert hier bewusst die Gesamtgrößen-Prüfung.
      final bytes = buildZip({'bomb.bin': List<int>.filled(2 * 1024 * 1024, 0)});
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(
            maxTotalExpandedBytes: 1024,
            maxCompressionRatio: 1000000,
          ),
        ),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipTooLarge',
          ),
        ),
      );
    });

    test('Bombe: einzelner Eintrag über dem Limit wird abgelehnt', () {
      final bytes = buildZip({'big.bin': List<int>.filled(2048, 7)});
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(maxEntryExpandedBytes: 1024),
        ),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipEntryTooLarge',
          ),
        ),
      );
    });

    test('Bombe: verdächtiges Kompressionsverhältnis wird abgelehnt', () {
      final bytes = buildZip({'bomb.bin': List<int>.filled(2 * 1024 * 1024, 0)});
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(maxCompressionRatio: 10),
        ),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipSuspiciousRatio',
          ),
        ),
      );
    });

    test('Gültiges kleines ZIP passiert die Prüfung', () {
      final bytes = buildZip({
        'word/document.xml': utf8.encode('<w:document/>'),
        'docProps/core.xml': utf8.encode('<cp:coreProperties/>'),
      });
      final archive = readZipSafely(bytes);
      expect(archive.files.map((f) => f.name), [
        'word/document.xml',
        'docProps/core.xml',
      ]);
    });

    test('Kaputte Bytes werden als errZipInvalid abgelehnt', () {
      expect(
        () => readZipSafely([1, 2, 3]),
        throwsA(
          isA<ZipGuardException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errZipInvalid',
          ),
        ),
      );
    });
  });
}
