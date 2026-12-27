/// Update-Prüfung (Spezifikation §13): der **einzige** Netzwerk-Code
/// der App. Leitprinzip: Die App darf nie vom Internet abhängen —
/// die Prüfung ist strikt optional. Sie blockiert nichts, erzwingt
/// nichts, und jeder Fehler (kein Netz, Timeout, kaputte Antwort)
/// endet still in [UpdateCheckFailed]; die App läuft in allen Fällen
/// vollständig offline weiter. Hat der Nutzer den Offline-Modus
/// erzwungen (Einstellung, §13), findet gar kein Abruf statt —
/// die Prüfung endet dann mit [UpdateCheckBlocked].
///
/// Ablauf: kleine JSON-Datei per GET abrufen
/// ({"latest_version":"1.3.0","build":4,"url":"…","notes":"…"}) und
/// mit der installierten Version vergleichen. Bei einer neueren
/// Version zeigt die App einen dezenten Hinweis in den Einstellungen;
/// der Link öffnet nur die Release-Seite im Browser — kein
/// In-App-Download, keine Installation durch die App.
///
/// Dieses File ist reines Dart ohne HTTP-Client: Der eigentliche
/// Abruf wird als [UpdateJsonFetcher] injiziert (Produktiv-Code in
/// `lib/app/providers.dart` auf Basis von `package:http`), Tests
/// nutzen Fake-Clients.
library;

import 'dart:async';
import 'dart:convert';

import 'app_version.dart';

/// Standard-Endpunkt der Versionsdatei.
final Uri defaultUpdateEndpoint =
    Uri.parse('https://offria.sy/umzugtresor/version.json');

/// Lädt den JSON-Text einer URL. Wirft bei jedem Fehler (Netz, HTTP).
typedef UpdateJsonFetcher = Future<String> Function(Uri url);

/// Eine vergleichbare Version: numerische Segmente + Build-Nummer.
class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.segments, {this.build = 0});

  /// Versionssegmente, z. B. [1, 3, 0] für '1.3.0'.
  final List<int> segments;

  /// Build-Nummer (bei Gleichstand der Segmente entscheidend).
  final int build;

  /// Parst '1.3.0' (Segmente numerisch, fehlende zählen als 0).
  /// Gibt null zurück, wenn ein Segment nicht numerisch ist.
  static AppVersion? tryParse(String raw, {int build = 0}) {
    final s = raw.trim();
    if (s.isEmpty) return null;
    final segments = <int>[];
    for (final part in s.split('.')) {
      final v = int.tryParse(part);
      if (v == null || v < 0) return null;
      segments.add(v);
    }
    if (segments.isEmpty || build < 0) return null;
    return AppVersion(segments, build: build);
  }

  @override
  int compareTo(AppVersion other) {
    final length = segments.length > other.segments.length
        ? segments.length
        : other.segments.length;
    for (var i = 0; i < length; i++) {
      final a = i < segments.length ? segments[i] : 0;
      final b = i < other.segments.length ? other.segments[i] : 0;
      if (a != b) return a.compareTo(b);
    }
    return build.compareTo(other.build);
  }

  bool operator >(AppVersion other) => compareTo(other) > 0;
  bool operator <(AppVersion other) => compareTo(other) < 0;
  bool operator >=(AppVersion other) => compareTo(other) >= 0;
  bool operator <=(AppVersion other) => compareTo(other) <= 0;

  @override
  bool operator ==(Object other) =>
      other is AppVersion && compareTo(other) == 0;

  @override
  int get hashCode {
    var end = segments.length;
    while (end > 0 && segments[end - 1] == 0) {
      end--;
    }
    return Object.hash(Object.hashAll(segments.sublist(0, end)), build);
  }

  @override
  String toString() => segments.join('.');
}

/// Die installierte Version dieser App (aus [app_version.dart]).
AppVersion currentAppVersion() => AppVersion.tryParse(
      appVersionName,
      build: appBuildNumber,
    )!;

/// Informationen zu einer verfügbaren neueren Version.
class UpdateInfo {
  const UpdateInfo({
    required this.version,
    required this.url,
    required this.notes,
  });

  /// Die neueste verfügbare Version (inkl. Build).
  final AppVersion version;

  /// Release-Seite, die im Browser geöffnet wird.
  final Uri url;

  /// Kurze Versionshinweise aus der Versionsdatei (kann leer sein).
  final String notes;

  /// Parst die Versionsdatei. Gibt null zurück, wenn Pflichtfelder
  /// fehlen oder ungültig sind — eine kaputte Datei ist kein Fehler,
  /// der den Nutzer etwas angeht (die Prüfung endet dann als
  /// fehlgeschlagen/still).
  static UpdateInfo? tryParseJson(String body) {
    final Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, dynamic>) return null;
    final versionRaw = decoded['latest_version'];
    final urlRaw = decoded['url'];
    if (versionRaw is! String || urlRaw is! String) return null;
    final buildRaw = decoded['build'];
    final build = buildRaw is int ? buildRaw : 0;
    final version = AppVersion.tryParse(versionRaw, build: build);
    if (version == null) return null;
    final url = Uri.tryParse(urlRaw);
    if (url == null || !url.hasScheme || url.scheme != 'https') return null;
    final notesRaw = decoded['notes'];
    return UpdateInfo(
      version: version,
      url: url,
      notes: notesRaw is String ? notesRaw : '',
    );
  }
}

/// Ergebnis einer Update-Prüfung.
sealed class UpdateCheckResult {
  const UpdateCheckResult();
}

/// Eine neuere Version ist verfügbar.
class UpdateAvailable extends UpdateCheckResult {
  const UpdateAvailable(this.info);
  final UpdateInfo info;
}

/// Die installierte Version ist aktuell.
class UpdateUpToDate extends UpdateCheckResult {
  const UpdateUpToDate();
}

/// Die Prüfung war nicht möglich (kein Netz, Timeout, Server- oder
/// Formatfehler). [reason] ist nur für Diagnose gedacht — die App
/// zeigt daraus höchstens einen dezenten Hinweis in den Einstellungen
/// und arbeitet normal weiter.
class UpdateCheckFailed extends UpdateCheckResult {
  const UpdateCheckFailed(this.reason);
  final String reason;
}

/// Die Prüfung wurde gar nicht erst ausgeführt, weil der Nutzer den
/// Offline-Modus erzwungen hat (Einstellungen, §13): Es fand
/// keinerlei Netzaufruf statt — auch nicht bei einem manuellen Check.
class UpdateCheckBlocked extends UpdateCheckResult {
  const UpdateCheckBlocked();
}

/// Führt die Update-Prüfung aus. Wirft nie: Jeder Fehler wird zu
/// [UpdateCheckFailed].
class UpdateChecker {
  UpdateChecker({
    required this.fetchJson,
    required this.currentVersion,
    Uri? endpoint,
    this.timeout = const Duration(seconds: 8),
    this.offlineForced,
  }) : endpoint = endpoint ?? defaultUpdateEndpoint;

  /// Injizierter Abruf (Produktiv: HTTP-GET; Tests: Fake).
  final UpdateJsonFetcher fetchJson;

  /// Liefert true, wenn der Nutzer den Offline-Modus erzwungen hat
  /// (Einstellung `force_offline`, §13). Dann endet [check], ohne den
  /// Fetcher aufzurufen, mit [UpdateCheckBlocked]. Schlägt das Lesen
  /// der Einstellung fehl, wird sicherheitshalber blockiert statt
  /// geprüft — der erzwungene Offline-Modus ist eine harte Invariante.
  final Future<bool> Function()? offlineForced;

  /// Die installierte Version, gegen die verglichen wird.
  final AppVersion currentVersion;

  /// URL der Versionsdatei.
  final Uri endpoint;

  /// Kurzes Timeout: Die Prüfung darf den Start nie spürbar verzögern.
  final Duration timeout;

  Future<UpdateCheckResult> check() async {
    final forced = offlineForced;
    if (forced != null) {
      bool isForced;
      try {
        isForced = await forced();
      } catch (_) {
        // Lesbarkeit der Einstellung ist nicht herstellbar — im
        // Zweifel gilt der erzwungene Offline-Modus (harte Invariante).
        isForced = true;
      }
      if (isForced) return const UpdateCheckBlocked();
    }
    final String body;
    try {
      body = await fetchJson(endpoint).timeout(timeout);
    } on TimeoutException {
      return const UpdateCheckFailed('Zeitüberschreitung');
    } catch (e) {
      return UpdateCheckFailed('Abruf fehlgeschlagen: $e');
    }
    final info = UpdateInfo.tryParseJson(body);
    if (info == null) {
      return const UpdateCheckFailed('Versionsdatei ungültig');
    }
    if (info.version > currentVersion) {
      return UpdateAvailable(info);
    }
    return const UpdateUpToDate();
  }
}
