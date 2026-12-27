import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/update/app_version.dart';
import 'package:umzugtresor/core/update/update_service.dart';

const _bodyNewer =
    '{"latest_version":"1.4.0","build":5,'
    '"url":"https://github.com/FouaadAI/umzugtresor/releases",'
    '"notes":"Neues in 1.4.0"}';
const _bodySame =
    '{"latest_version":"1.3.0","build":4,'
    '"url":"https://github.com/FouaadAI/umzugtresor/releases","notes":""}';

UpdateChecker _checker(
  Future<String> Function(Uri) fetch, {
  String current = '1.3.0',
  int build = 4,
  Duration timeout = const Duration(seconds: 8),
}) {
  return UpdateChecker(
    fetchJson: fetch,
    currentVersion: AppVersion.tryParse(current, build: build)!,
    timeout: timeout,
  );
}

void main() {
  group('AppVersion', () {
    test('Vergleich segmentweise, fehlende Segmente zählen als 0', () {
      expect(AppVersion.tryParse('1.3.0')! > AppVersion.tryParse('1.2.9')!,
          isTrue);
      expect(AppVersion.tryParse('1.3')! == AppVersion.tryParse('1.3.0')!,
          isTrue);
      expect(AppVersion.tryParse('2.0.0')! > AppVersion.tryParse('1.99.99')!,
          isTrue);
      expect(AppVersion.tryParse('1.3.0')! < AppVersion.tryParse('1.3.1')!,
          isTrue);
    });

    test('Build entscheidet bei gleichen Segmenten', () {
      expect(
          AppVersion.tryParse('1.3.0', build: 5)! >
              AppVersion.tryParse('1.3.0', build: 4)!,
          isTrue);
      expect(
          AppVersion.tryParse('1.3.0', build: 4)! ==
              AppVersion.tryParse('1.3.0', build: 4)!,
          isTrue);
    });

    test('Ungültige Angaben ergeben null', () {
      expect(AppVersion.tryParse(''), isNull);
      expect(AppVersion.tryParse('1.x.0'), isNull);
      expect(AppVersion.tryParse('abc'), isNull);
      expect(AppVersion.tryParse('1.-2.0'), isNull);
    });

    test('Installierte Version kommt aus den App-Konstanten', () {
      final current = currentAppVersion();
      expect(current.toString(), appVersionName);
      expect(current.build, appBuildNumber);
    });

    test('Konstanten stimmen mit der pubspec überein (nur Repo-Lauf)',
        () {
      // Im Harness heißt das Paket ut_codegen — dort überspringen.
      final pubspec = File('pubspec.yaml');
      if (!pubspec.existsSync()) return;
      final content = pubspec.readAsStringSync();
      if (!content.contains('name: umzugtresor')) return;
      final match =
          RegExp(r'^version:\s*([0-9.]+)\+(\d+)\s*$', multiLine: true)
              .firstMatch(content);
      expect(match, isNotNull, reason: 'version-Zeile in pubspec.yaml');
      expect(match!.group(1), appVersionName);
      expect(int.parse(match.group(2)!), appBuildNumber);
    });
  });

  group('UpdateInfo.tryParseJson', () {
    test('Gültige Datei wird gelesen', () {
      final info = UpdateInfo.tryParseJson(_bodyNewer)!;
      expect(info.version.toString(), '1.4.0');
      expect(info.version.build, 5);
      expect(info.url.host, 'github.com');
      expect(info.notes, 'Neues in 1.4.0');
    });

    test('Fehlende/ungültige Angaben ergeben null', () {
      expect(UpdateInfo.tryParseJson('kein json'), isNull);
      expect(UpdateInfo.tryParseJson('[]'), isNull);
      expect(UpdateInfo.tryParseJson('{"latest_version":"1.4.0"}'), isNull);
      expect(
          UpdateInfo.tryParseJson(
              '{"latest_version":"x","url":"https://example.com"}'),
          isNull);
      // Nur https-Links werden akzeptiert.
      expect(
          UpdateInfo.tryParseJson(
              '{"latest_version":"1.4.0","url":"http://example.com"}'),
          isNull);
    });

    test('Build und Notes sind optional', () {
      final info = UpdateInfo.tryParseJson(
          '{"latest_version":"2.0.0","url":"https://example.com/r"}')!;
      expect(info.version.build, 0);
      expect(info.notes, '');
    });
  });

  group('UpdateChecker', () {
    test('Neuere Version wird gemeldet', () async {
      final result = await _checker((_) async => _bodyNewer).check();
      expect(result, isA<UpdateAvailable>());
      final info = (result as UpdateAvailable).info;
      expect(info.version.toString(), '1.4.0');
    });

    test('Gleiche Version ist aktuell', () async {
      final result = await _checker((_) async => _bodySame).check();
      expect(result, isA<UpdateUpToDate>());
    });

    test('Ältere Version ist aktuell (kein Downgrade-Hinweis)', () async {
      final result = await _checker(
        (_) async =>
            '{"latest_version":"1.2.0","build":3,'
            '"url":"https://example.com/r","notes":""}',
      ).check();
      expect(result, isA<UpdateUpToDate>());
    });

    test('Höherer Build bei gleicher Version wird gemeldet', () async {
      final result = await _checker(
        (_) async =>
            '{"latest_version":"1.3.0","build":9,'
            '"url":"https://example.com/r","notes":""}',
      ).check();
      expect(result, isA<UpdateAvailable>());
    });

    test('Netzfehler endet still als fehlgeschlagen, nie als Ausnahme',
        () async {
      final result = await _checker(
        (_) async => throw const SocketException('offline'),
      ).check();
      expect(result, isA<UpdateCheckFailed>());
    });

    test('Kaputte Versionsdatei endet als fehlgeschlagen', () async {
      final result = await _checker((_) async => 'null').check();
      expect(result, isA<UpdateCheckFailed>());
    });

    test('Timeout endet als fehlgeschlagen', () async {
      final result = await _checker(
        (_) => Completer<String>().future,
        timeout: const Duration(milliseconds: 50),
      ).check();
      expect(result, isA<UpdateCheckFailed>());
    });

    test('Standard-Endpunkt ist die offria.sy-Versionsdatei', () {
      expect(
        _checker((_) async => _bodySame).endpoint,
        Uri.parse('https://offria.sy/umzugtresor/version.json'),
      );
    });
  });

  group('Offline-Modus erzwingen (§13)', () {
    UpdateChecker checkerWithCounter(
      void Function() onFetch, {
      required Future<bool> Function() offlineForced,
    }) {
      return UpdateChecker(
        fetchJson: (_) async {
          onFetch();
          return _bodyNewer;
        },
        currentVersion: AppVersion.tryParse('1.3.0', build: 4)!,
        offlineForced: offlineForced,
      );
    }

    test('Aktiv: Fetcher wird nie aufgerufen, Ergebnis ist blockiert',
        () async {
      var calls = 0;
      final result = await checkerWithCounter(
        () => calls++,
        offlineForced: () async => true,
      ).check();
      expect(result, isA<UpdateCheckBlocked>());
      expect(calls, 0);
    });

    test('Inaktiv: Prüfung läuft normal über den Fetcher', () async {
      var calls = 0;
      final result = await checkerWithCounter(
        () => calls++,
        offlineForced: () async => false,
      ).check();
      expect(result, isA<UpdateAvailable>());
      expect(calls, 1);
    });

    test('Lesefehler der Einstellung blockiert sicherheitshalber',
        () async {
      var calls = 0;
      final result = await checkerWithCounter(
        () => calls++,
        offlineForced: () async => throw StateError('DB nicht lesbar'),
      ).check();
      expect(result, isA<UpdateCheckBlocked>());
      expect(calls, 0);
    });
  });
}
