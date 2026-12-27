/// Paket 4 (Teil C): Manifest-Invarianten als Host-Test.
///
/// Zurrt die Netz-/Sicherheitsregeln aus SPEC §13/§14.1 direkt an der
/// Quelldatei `android/app/src/main/AndroidManifest.xml` fest, damit
/// eine versehentliche Manifest-Änderung schon in `flutter test`
/// auffällt — nicht erst im CI-Permission-Gate (§15.1) an der
/// gebauten APK. Der Test liest die Datei relativ zum Projektroot,
/// wie `template_catalog_test.dart` die Assets liest.
///
/// Geprüft wird gezielt auf `<uses-permission>`-Elemente, nicht auf
/// den Rohtext: Die Kommentare im Manifest erwähnen die verbotenen
/// Permissions erklärend, ohne sie zu deklarieren.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AndroidManifest.xml — Invarianten (SPEC §13/§14.1)', () {
    late String manifest;
    late List<String> permissionTags;

    setUpAll(() {
      final file = File('android/app/src/main/AndroidManifest.xml');
      expect(file.existsSync(), isTrue,
          reason: 'Manifest muss relativ zum Projektroot lesbar sein');
      manifest = file.readAsStringSync();
      permissionTags = RegExp(r'<uses-permission\b[^>]*>')
          .allMatches(manifest)
          .map((m) => m.group(0)!)
          .toList();
    });

    String? tagFor(String permission) {
      for (final tag in permissionTags) {
        if (tag.contains('android:name="$permission"')) return tag;
      }
      return null;
    }

    test('INTERNET ist deklariert (Pflicht, nur Update-Prüfung §13)', () {
      final tag = tagFor('android.permission.INTERNET');
      expect(tag, isNotNull,
          reason: 'INTERNET muss deklariert sein — ohne sie kann die '
              'Update-Prüfung (§13) nicht laufen; das CI-Gate (§15.1) '
              'lässt den Build sonst fehlschlagen.');
      expect(tag, isNot(contains('tools:node="remove"')),
          reason: 'INTERNET darf nicht per tools:node entfernt werden.');
    });

    test('ACCESS_NETWORK_STATE ist per tools:node="remove" entfernt', () {
      final tag = tagFor('android.permission.ACCESS_NETWORK_STATE');
      expect(tag, isNotNull,
          reason: 'Der Remove-Eintrag muss stehen bleiben, damit ein '
              'Plugin ACCESS_NETWORK_STATE nicht einschleusen kann.');
      expect(tag, contains('tools:node="remove"'));
    });

    test('usesCleartextTraffic="false" ist gesetzt', () {
      expect(manifest, contains('android:usesCleartextTraffic="false"'));
    });

    test('allowBackup="false" ist gesetzt', () {
      expect(manifest, contains('android:allowBackup="false"'));
    });

    test('MANAGE_EXTERNAL_STORAGE ist nicht deklariert', () {
      expect(tagFor('android.permission.MANAGE_EXTERNAL_STORAGE'), isNull,
          reason: 'Breiter Speicherzugriff ist verboten (SPEC §13/N7); '
              'Exporte laufen nur über SAF/Share-Sheet.');
    });

    test('REQUEST_INSTALL_PACKAGES ist nicht deklariert', () {
      expect(tagFor('android.permission.REQUEST_INSTALL_PACKAGES'), isNull,
          reason: 'Die App installiert keine Updates selbst (§13); der '
              'Update-Hinweis verlinkt nur auf die Release-Seite.');
    });
  });
}
