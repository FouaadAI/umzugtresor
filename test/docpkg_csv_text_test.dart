import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/docs/csv_document.dart';
import 'package:umzugtresor/core/docs/text_codec.dart';

/// Baut UTF-16-Bytes mit BOM aus den Code-Einheiten eines Strings.
List<int> utf16Bytes(String text, {required bool littleEndian}) {
  final out = <int>[...(littleEndian ? [0xFF, 0xFE] : [0xFE, 0xFF])];
  for (final unit in text.codeUnits) {
    if (littleEndian) {
      out.add(unit & 0xFF);
      out.add((unit >> 8) & 0xFF);
    } else {
      out.add((unit >> 8) & 0xFF);
      out.add(unit & 0xFF);
    }
  }
  return out;
}

void main() {
  group('TextCodec', () {
    test('UTF-8 ohne BOM wird als UTF-8 erkannt', () {
      final decoded = TextCodec.decode(utf8.encode('Hallo Müller'));
      expect(decoded.encoding, TextEncoding.utf8);
      expect(decoded.hadBom, isFalse);
      expect(decoded.text, 'Hallo Müller');
      expect(decoded.lineEnding, '\n');
      expect(TextCodec.encodingLabel(decoded.encoding), 'UTF-8');
    });

    test('UTF-8 mit BOM: BOM erkannt und Round-Trip byte-genau', () {
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode('Grüße aus Berlin')];
      final decoded = TextCodec.decode(bytes);
      expect(decoded.encoding, TextEncoding.utf8);
      expect(decoded.hadBom, isTrue);
      expect(decoded.text, 'Grüße aus Berlin');
      expect(TextCodec.encode(decoded, decoded.text), bytes);
    });

    test('UTF-16 LE mit BOM: Umlaute und Emoji, Round-Trip byte-genau', () {
      final bytes = utf16Bytes('Grüße 😀 Berlin', littleEndian: true);
      final decoded = TextCodec.decode(bytes);
      expect(decoded.encoding, TextEncoding.utf16le);
      expect(decoded.hadBom, isTrue);
      expect(decoded.text, 'Grüße 😀 Berlin');
      expect(TextCodec.encode(decoded, decoded.text), bytes);
    });

    test('UTF-16 BE mit BOM: Umlaute und Emoji, Round-Trip byte-genau', () {
      final bytes = utf16Bytes('Grüße 😀 Berlin', littleEndian: false);
      final decoded = TextCodec.decode(bytes);
      expect(decoded.encoding, TextEncoding.utf16be);
      expect(decoded.hadBom, isTrue);
      expect(decoded.text, 'Grüße 😀 Berlin');
      expect(TextCodec.encode(decoded, decoded.text), bytes);
    });

    test('Latin-1-Rückfall bei ungültigem UTF-8, Round-Trip byte-genau', () {
      // 0xE4 ist in Latin-1 'ä', als UTF-8-Anfangsbyte ohne gültige
      // Folgebytes ungültig; 'Müller' trägt 0xFC ('ü'), ebenfalls
      // kein gültiges UTF-8.
      expect(TextCodec.decode([0xE4]).encoding, TextEncoding.latin1);
      expect(TextCodec.decode([0xE4]).text, 'ä');
      final bytes = latin1.encode('Müller');
      final decoded = TextCodec.decode(bytes);
      expect(decoded.encoding, TextEncoding.latin1);
      expect(decoded.hadBom, isFalse);
      expect(decoded.text, 'Müller');
      expect(TextCodec.encode(decoded, decoded.text), bytes);
    });

    test('CRLF wird erkannt, normalisiert und beim Kodieren erhalten', () {
      final bytes = utf8.encode('Zeile 1\r\nZeile 2\r\n');
      final decoded = TextCodec.decode(bytes);
      expect(decoded.lineEnding, '\r\n');
      expect(decoded.text, 'Zeile 1\nZeile 2\n');
      expect(TextCodec.encode(decoded, decoded.text), bytes);
    });

    test('Einsames CR (altes Mac-Format) wird zu LF normalisiert', () {
      final decoded = TextCodec.decode(utf8.encode('eins\rzwei'));
      expect(decoded.text, 'eins\nzwei');
      expect(decoded.lineEnding, '\n');
    });

    test('Leere Eingabe ergibt UTF-8 mit leerem Text', () {
      final decoded = TextCodec.decode([]);
      expect(decoded.encoding, TextEncoding.utf8);
      expect(decoded.hadBom, isFalse);
      expect(decoded.text, '');
      expect(decoded.lineEnding, '\n');
    });

    test('Ungerade UTF-16-Bytezahl wirft eine TextCodecException', () {
      expect(
        () => TextCodec.decode([0xFF, 0xFE, 0x61]),
        throwsA(
          isA<TextCodecException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errTextOddUtf16Length',
          ),
        ),
      );
    });
  });

  group('CSV', () {
    test('Trenner-Erkennung: Semikolon', () {
      expect(
        detectCsvDelimiter('Name;Stadt\nAnna;Berlin\nBen;Bonn'),
        ';',
      );
    });

    test('Trenner-Erkennung: Komma', () {
      expect(detectCsvDelimiter('Name,City\nAnna,Berlin\nBen,Bonn'), ',');
    });

    test('Trenner-Erkennung: Tab', () {
      expect(detectCsvDelimiter('Name\tStadt\nAnna\tBerlin'), '\t');
    });

    test('Trenner-Erkennung: Pipe', () {
      expect(detectCsvDelimiter('Name|Stadt\nAnna|Berlin'), '|');
    });

    test('Quote-Felder mit Trenner, Newline und ""-Escape', () {
      final rows = parseCsvText(
        '"a;1";b\n"Zeile 1\nZeile 2";c\n"Er sagte ""Hallo""";d',
        ';',
      );
      expect(rows, [
        ['a;1', 'b'],
        ['Zeile 1\nZeile 2', 'c'],
        ['Er sagte "Hallo"', 'd'],
      ]);
    });

    test('Round-Trip: Parsen nach Serialisieren erhält alle Zeilen', () {
      final table = CsvTable(
        rows: [
          ['Name', 'Notiz', 'Betrag'],
          ['Anna', 'mit; Semikolon', '3,14'],
          ['Ben', 'mehr\nzeilig', '1,99'],
          ['Zitat', 'Er sagte "Hallo"', ''],
        ],
        delimiter: ';',
        encoding: TextEncoding.utf8,
        hadBom: true,
        lineEnding: '\r\n',
      );
      final reparsed = parseCsvBytes(serializeCsvBytes(table));
      expect(reparsed.rows, table.rows);
      expect(reparsed.delimiter, ';');
      expect(reparsed.encoding, TextEncoding.utf8);
      expect(reparsed.hadBom, isTrue);
      expect(reparsed.lineEnding, '\r\n');
    });

    test('Formel-Erkennung: echte Formel-Zellen', () {
      expect(isFormulaCell('+49 170 1234567'), isTrue);
      expect(isFormulaCell('=SUM(A1:A2)'), isTrue);
      expect(isFormulaCell('@SUM(A1:A2)'), isTrue);
      expect(isFormulaCell('\t=1+1'), isTrue);
      expect(isFormulaCell('  =1+1'), isTrue);
    });

    test('Formel-Erkennung: negative Zahlen und normaler Text sind sicher', () {
      expect(isFormulaCell('-5'), isFalse);
      expect(isFormulaCell('-3.14'), isFalse);
      expect(isFormulaCell('-3,14'), isFalse);
      expect(isFormulaCell('Hallo Welt'), isFalse);
      expect(isFormulaCell(''), isFalse);
    });

    test('Serialisierung neutralisiert Formel-Zellen, Rest unverändert', () {
      final table = CsvTable(
        rows: [
          ['=SUM(A1:A2)', 'normal'],
          ['+49 170 1234567', '-5'],
        ],
        delimiter: ';',
        encoding: TextEncoding.utf8,
        hadBom: false,
        lineEnding: '\n',
      );
      final text = TextCodec.decode(serializeCsvBytes(table)).text;
      expect(text, "'=SUM(A1:A2);normal\n'+49 170 1234567;-5\n");
    });

    test('Nicht geschlossenes Quote wirft eine CsvException', () {
      expect(
        () => parseCsvText('"nicht geschlossen;zwei', ';'),
        throwsA(
          isA<CsvException>().having(
            (e) => e.messageKey,
            'messageKey',
            'errCsvUnclosedQuote',
          ),
        ),
      );
    });

    test('Deutsches Excel-Beispiel: Semikolon und Komma-Dezimalzahlen', () {
      final bytes = [
        0xEF,
        0xBB,
        0xBF,
        ...utf8.encode(
          'Produkt;Preis;Menge\r\nApfel;3,14;2\r\nBirne;1,99;5\r\n',
        ),
      ];
      final table = parseCsvBytes(bytes);
      expect(table.delimiter, ';');
      expect(table.columnCount, 3);
      expect(table.rows, [
        ['Produkt', 'Preis', 'Menge'],
        ['Apfel', '3,14', '2'],
        ['Birne', '1,99', '5'],
      ]);
    });

    test('Leere Eingabe ergibt eine Tabelle mit null Zeilen', () {
      final table = parseCsvBytes([]);
      expect(table.rows, isEmpty);
      expect(table.columnCount, 0);
    });
  });
}
