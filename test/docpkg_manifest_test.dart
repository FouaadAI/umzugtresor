/// Dokument- & Tabellen-Paket (§10.21): „Öffnen mit…"-Intent-Filter
/// im AndroidManifest — ACTION_VIEW/ACTION_EDIT für TXT, MD, CSV,
/// DOCX und PDF müssen registriert sein, ohne die Manifest-
/// Invarianten (§13: keine zusätzlichen Permissions) zu verletzen.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AndroidManifest — Öffnen-mit-Filter (§10.21)', () {
    late String manifest;

    setUpAll(() {
      final file = File('android/app/src/main/AndroidManifest.xml');
      expect(file.existsSync(), isTrue);
      manifest = file.readAsStringSync();
    });

    test('ACTION_VIEW und ACTION_EDIT sind registriert', () {
      expect(manifest,
          contains('android.intent.action.VIEW'));
      expect(manifest,
          contains('android.intent.action.EDIT'));
    });

    test('Alle fünf Formate sind als MIME-Typ hinterlegt', () {
      for (final mime in [
        'text/plain',
        'text/markdown',
        'text/csv',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'application/pdf',
      ]) {
        expect(manifest, contains('android:mimeType="$mime"'),
            reason: 'MIME-Typ $mime fehlt im Intent-Filter');
      }
    });

    test('Kein BROWSABLE/Scheme — nur content:// und file://', () {
      // Ohne android:scheme matchen die Filter keine http(s)-Links;
      // BROWSABLE würde die App im Browser anbieten (§13 Offline).
      final filterStart = manifest.indexOf('android.intent.action.VIEW');
      expect(filterStart, greaterThanOrEqualTo(0));
      final filterBlock = manifest.substring(filterStart);
      expect(filterBlock.contains('android.intent.category.BROWSABLE'),
          isFalse);
    });

    test('Keine neuen gefährlichen Permissions durch das Paket', () {
      final permissionTags = RegExp(r'<uses-permission\b[^>]*>')
          .allMatches(manifest)
          .map((m) => m.group(0)!)
          .toList();
      for (final tag in permissionTags) {
        expect(tag, isNot(contains('MANAGE_EXTERNAL_STORAGE')));
        expect(tag, isNot(contains('REQUEST_INSTALL_PACKAGES')));
        expect(tag, isNot(contains('READ_EXTERNAL_STORAGE')));
      }
    });
  });
}
