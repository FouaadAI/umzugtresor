/// Dokument- & Tabellen-Paket (§10.21): Sicherheits-Tests —
/// Zip-Slip/Zip-Bomb-Grenzen des sicheren ZIP-Lesers, CSV-Formula-
/// Neutralisierung auf dem Exportpfad und das Offline-Gate (kein
/// Netzwerk-Code in den neuen Modulen; INTERNET bleibt der stillen
/// Update-Prüfung vorbehalten, §13).
library;

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/docs/csv_document.dart';
import 'package:umzugtresor/core/docs/safe_zip.dart';
import 'package:umzugtresor/core/docs/text_codec.dart';

List<int> _zipOf(Map<String, List<int>> entries) {
  final archive = Archive();
  entries.forEach((name, bytes) {
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  });
  return ZipEncoder().encode(archive);
}

void main() {
  group('SafeZip (§10.21)', () {
    test('Zip-Slip-Namen werden erkannt', () {
      for (final bad in [
        '../evil.txt',
        'a/../../evil.txt',
        '/abs.txt',
        'C:\\evil.txt',
        'a\\..\\evil.txt',
        '..',
      ]) {
        expect(isSafeZipEntryName(bad), isFalse, reason: bad);
      }
      for (final good in [
        'word/document.xml',
        '[Content_Types].xml',
        'a/b/c.png',
      ]) {
        expect(isSafeZipEntryName(good), isTrue, reason: good);
      }
    });

    test('Zip-Slip-Eintrag lässt readZipSafely fehlschlagen', () {
      final bytes = _zipOf({'../evil.xml': utf8.encode('<x/>')});
      expect(
        () => readZipSafely(bytes),
        throwsA(isA<ZipGuardException>()
            .having((e) => e.messageKey, 'messageKey', 'errZipUnsafeName')),
      );
    });

    test('Zu viele Einträge werden abgelehnt', () {
      final bytes = _zipOf({
        for (var i = 0; i < 5; i++) 'f$i.txt': utf8.encode('x'),
      });
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(maxEntries: 3),
        ),
        throwsA(isA<ZipGuardException>()
            .having((e) => e.messageKey, 'messageKey',
                'errZipTooManyEntries')),
      );
    });

    test('Einzelner übergroßer Eintrag wird abgelehnt', () {
      final bytes = _zipOf({'big.bin': List<int>.filled(2048, 65)});
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(maxEntryExpandedBytes: 1024),
        ),
        throwsA(isA<ZipGuardException>().having(
            (e) => e.messageKey, 'messageKey', 'errZipEntryTooLarge')),
      );
    });

    test('Gesamtgröße wird begrenzt (Zip-Bombe)', () {
      final bytes = _zipOf({
        'a.bin': List<int>.filled(900, 65),
        'b.bin': List<int>.filled(900, 66),
      });
      expect(
        () => readZipSafely(
          bytes,
          limits: const SafeZipLimits(maxTotalExpandedBytes: 1024),
        ),
        throwsA(isA<ZipGuardException>()
            .having((e) => e.messageKey, 'messageKey', 'errZipTooLarge')),
      );
    });

    test('Verdächtiges Kompressionsverhältnis wird abgelehnt', () {
      // 2 MB Nullen komprimieren extrem — klassische Zip-Bombe.
      final bytes = _zipOf({'bomb.bin': List<int>.filled(2 * 1024 * 1024, 0)});
      expect(
        () => readZipSafely(bytes),
        throwsA(isA<ZipGuardException>().having(
            (e) => e.messageKey, 'messageKey', 'errZipSuspiciousRatio')),
      );
    });

    test('Kein ZIP → errZipInvalid', () {
      expect(
        () => readZipSafely(utf8.encode('das ist kein zip')),
        throwsA(isA<ZipGuardException>()
            .having((e) => e.messageKey, 'messageKey', 'errZipInvalid')),
      );
    });

    test('Normales Archiv passiert unverändert', () {
      final bytes = _zipOf({'word/document.xml': utf8.encode('<w/>')});
      final archive = readZipSafely(bytes);
      expect(archive.files.map((f) => f.name), contains('word/document.xml'));
    });
  });

  group('CSV-Formula-Neutralisierung (§10.21)', () {
    test('Export neutralisiert Formel-Zellen, Zahlen bleiben Zahlen', () {
      final table = CsvTable(
        rows: const [
          ['=1+1', '+49 170', '-5', '@SUM(A1)', 'normal', '\t=cmd'],
        ],
        delimiter: ';',
        encoding: TextEncoding.utf8,
        hadBom: false,
        lineEnding: '\n',
      );
      final out = utf8.decode(serializeCsvBytes(table));
      expect(out.contains("'=1+1"), isTrue);
      expect(out.contains("'+49 170"), isTrue);
      expect(out.contains('-5'), isTrue);
      expect(out.contains('-5\''), isFalse);
      expect(out.contains("'@SUM(A1)"), isTrue);
      // Tab-Formel ist neutralisiert: Rücklesen zeigt das Apostroph-
      // Präfix statt der rohen Formelzelle.
      final reparsed = parseCsvBytes(serializeCsvBytes(table));
      expect(reparsed.rows.single.last, "'\t=cmd");
      expect(isFormulaCell(reparsed.rows.single.last), isFalse);
    });

    test('Rücklesen neutralisierter Zellen erzeugt keine Formeln', () {
      final table = CsvTable(
        rows: const [
          ['=HYPERLINK("http://evil")', 'x'],
        ],
        delimiter: ',',
        encoding: TextEncoding.utf8,
        hadBom: false,
        lineEnding: '\n',
      );
      final reparsed = parseCsvBytes(serializeCsvBytes(table));
      expect(isFormulaCell(reparsed.rows.single.first), isFalse);
    });
  });

  group('Offline-Gate (§13)', () {
    test('Neue Module enthalten keinen Netzwerk-Code', () {
      const files = [
        'lib/core/docs/text_codec.dart',
        'lib/core/docs/csv_document.dart',
        'lib/core/docs/safe_zip.dart',
        'lib/core/docs/docx_structure.dart',
        'lib/core/docs/document_format.dart',
        'lib/core/external/external_document_channel.dart',
        'lib/features/documents/application/external_document_router.dart',
        'lib/features/documents/application/document_edit_service.dart',
        'lib/features/documents/presentation/external_text_editor_screen.dart',
        'lib/features/documents/presentation/csv_grid_screen.dart',
        'lib/features/documents/presentation/docx_structure_screen.dart',
        'lib/features/documents/presentation/external_intent_gate.dart',
      ];
      final forbidden = RegExp(
        r'package:http|dart:io.*HttpClient|HttpClient\(|WebSocket|NetworkImage|CachedNetworkImage',
      );
      for (final path in files) {
        final content = File(path).readAsStringSync();
        expect(forbidden.hasMatch(content), isFalse,
            reason: '$path darf keinen Netzwerk-Code enthalten');
        expect(content.contains('http://'), isFalse,
            reason: '$path darf keine http-URL enthalten');
        expect(content.contains('https://'), isFalse,
            reason: '$path darf keine https-URL enthalten');
      }
    });
  });
}
