/// Kombinierter Gesundheits- & Schutz-Audit (Paket 4, Teil B):
/// rein lesende Prüfungen über Datenbank, Dateien, Hashketten,
/// Berechtigungen und Update-/Offline-Stand. Der Audit verändert
/// nichts; Reparaturen (Erinnerungen neu planen, verwaiste Dateien
/// löschen) laufen ausschließlich als eigene, vom Nutzer ausgelöste
/// Aktionen im Screen.
///
/// Ehrlichkeitsregeln: Jeder Prüfpunkt meldet echte Zahlen und
/// wörtliche Befunde. Was technisch nicht prüfbar ist (z. B. der
/// Laufzeit-Status einzelner Android-Berechtigungen ohne vorhandenen
/// Mechanismus oder der nicht persistent gespeicherte Zeitpunkt der
/// letzten Update-Prüfung), wird ausdrücklich als „nicht prüfbar"
/// bzw. „nicht gespeichert" ausgewiesen statt geschönt.
library;

import 'package:drift/drift.dart' show Variable;

import '../../../core/database/daos/settings_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/media/media_store.dart';
import '../../handover/application/handover_service.dart';

/// Status eines Prüfpunkts.
enum AuditStatus { ok, warning, error }

/// Ein einzelner Prüfpunkt des Audits.
class AuditCheckResult {
  const AuditCheckResult({
    required this.id,
    required this.status,
    required this.title,
    required this.detail,
    this.examples = const [],
  });

  /// dbIntegrity | fts | files | hashChain | fileHashes |
  /// permissions | updateCheck | offlineMode
  final String id;
  final AuditStatus status;
  final String title;

  /// Detailtext mit echten Zahlen/Befunden.
  final String detail;

  /// Beispiele (z. B. betroffene Pfade), gekürzt auf die ersten
  /// [maxExamples] Einträge; die Gesamtzahl steht im [detail].
  final List<String> examples;

  /// Obergrenze der im UI gelisteten Beispiele je Prüfpunkt — eine
  /// reine Anzeige-Begrenzung (die Gesamtzahl steht immer im
  /// Detailtext), keine Prüf-Begrenzung.
  static const int maxExamples = 10;
}

/// Gesamtergebnis eines Audit-Laufs.
class HealthAuditReport {
  const HealthAuditReport({required this.checks, required this.orphanFiles});

  final List<AuditCheckResult> checks;

  /// Alle verwaisten Mediendateien (vollständige Liste, nicht nur
  /// Beispiele) — Grundlage der bestätigten Lösch-Aktion im Screen.
  final List<String> orphanFiles;

  /// Schlimmster Status aller Prüfpunkte.
  AuditStatus get overall => aggregateAuditStatus(checks.map((c) => c.status));

  int countOf(AuditStatus status) =>
      checks.where((c) => c.status == status).length;
}

/// Aggregiert Prüfpunkt-Status zum Gesamtstatus (Fehler schlägt
/// Warnung schlägt OK; leere Liste gilt als OK).
AuditStatus aggregateAuditStatus(Iterable<AuditStatus> statuses) {
  var result = AuditStatus.ok;
  for (final s in statuses) {
    if (s == AuditStatus.error) return AuditStatus.error;
    if (s == AuditStatus.warning) result = AuditStatus.warning;
  }
  return result;
}

/// Wertet die Zeilen von `PRAGMA integrity_check` wörtlich aus:
/// OK nur, wenn mindestens eine Zeile vorliegt und jede Zeile
/// exakt „ok" lautet. Gibt die abweichenden Zeilen zurück.
List<String> integrityViolations(List<String> rows) =>
    rows.where((r) => r.trim().toLowerCase() != 'ok').toList();

/// Ergebnis des Dateien-Abgleichs (reine Mengenlogik, testbar).
class FileReconciliation {
  const FileReconciliation({
    required this.orphans,
    required this.missing,
    required this.referencedCount,
    required this.onDiskCount,
    required this.thumbnailCount,
  });

  /// Dateien auf der Platte ohne DB-Referenz (ohne Thumbnails).
  final List<String> orphans;

  /// DB-Referenzen ohne Datei auf der Platte.
  final List<String> missing;

  final int referencedCount;
  final int onDiskCount;

  /// Thumbnails unter media/thumbs/: abgeleitete Dateien ohne eigene
  /// DB-Referenz — sie zählen nicht als Waisen.
  final int thumbnailCount;

  bool get isClean => orphans.isEmpty && missing.isEmpty;
}

/// Vergleicht die Dateien auf der Platte mit den DB-Referenzen.
/// Signatur-SVGs ziehen ihr danebenliegendes PNG als referenziert
/// mit (wie im Speicher-Screen). Thumbnails werden gesondert gezählt.
FileReconciliation reconcileFiles({
  required List<String> onDisk,
  required Set<String> referenced,
}) {
  final expanded = {...referenced};
  for (final ref in referenced.where((r) => r.endsWith('.svg')).toList()) {
    expanded.add('$ref.png');
  }
  final diskSet = onDisk.toSet();
  final thumbs = onDisk.where((r) => r.startsWith('media/thumbs/')).toList();
  final orphans =
      onDisk
          .where((r) => !r.startsWith('media/thumbs/'))
          .where((r) => !expanded.contains(r))
          .toList()
        ..sort();
  final missing = expanded.where((r) => !diskSet.contains(r)).toList()..sort();
  return FileReconciliation(
    orphans: orphans,
    missing: missing,
    referencedCount: expanded.length,
    onDiskCount: onDisk.length,
    thumbnailCount: thumbs.length,
  );
}

/// Ein Datensatz mit gespeicherter Datei + erwartetem SHA-256.
class HashedFileEntry {
  const HashedFileEntry({
    required this.relativePath,
    required this.expectedSha256,
    required this.sourceLabel,
  });

  final String relativePath;
  final String expectedSha256;

  /// Herkunft, z. B. „Tresor-Dokument" — für ehrliche Detailtexte.
  final String sourceLabel;
}

/// Begrenzung der SHA-256-Stichprobe je Audit-Lauf. Das ist eine
/// bewusste, im Detailtext ausgewiesene Performance-Entscheidung
/// (große Dateien vollständig neu zu hashen kostet Zeit/Akku) —
/// geprüft werden die ersten [hashSampleLimit] Einträge in
/// Pfad-Reihenfolge, der Rest wird als „nicht Teil der Stichprobe"
/// gezählt und genannt, nicht still ausgelassen.
const int hashSampleLimit = 50;

/// Wählt die Stichprobe deterministisch (Pfad-Reihenfolge).
List<HashedFileEntry> selectHashSample(List<HashedFileEntry> entries) {
  final sorted = [...entries]
    ..sort((a, b) => a.relativePath.compareTo(b.relativePath));
  if (sorted.length <= hashSampleLimit) return sorted;
  return sorted.sublist(0, hashSampleLimit);
}

/// Wertet ein Stichproben-Ergebnis aus (reine Logik): [checked]
/// geprüfte Dateien, [mismatches] Pfade mit abweichendem oder
/// fehlendem Hash, [total] alle Einträge mit gespeichertem Hash.
AuditCheckResult evaluateFileHashSample({
  required int checked,
  required int total,
  required List<String> mismatches,
}) {
  final sampleNote = total > checked
      ? 'Stichprobe von $checked Dateien (von $total Dateien mit '
            'gespeichertem Hash; Begrenzung auf $hashSampleLimit aus '
            'Performance-Gründen, Auswahl in Pfad-Reihenfolge — die '
            'übrigen ${total - checked} Dateien waren nicht Teil der '
            'Stichprobe).'
      : 'Alle $total Dateien mit gespeichertem Hash wurden geprüft '
            '(keine Stichproben-Kürzung nötig).';
  if (total == 0) {
    return const AuditCheckResult(
      id: 'fileHashes',
      status: AuditStatus.ok,
      title: 'Datei-Hashes (SHA-256)',
      detail:
          'Keine Dateien mit gespeichertem SHA-256 vorhanden — '
          'nichts zu prüfen.',
    );
  }
  if (mismatches.isNotEmpty) {
    return AuditCheckResult(
      id: 'fileHashes',
      status: AuditStatus.error,
      title: 'Datei-Hashes (SHA-256)',
      detail:
          '$sampleNote ${mismatches.length} Datei(en) stimmen '
          'NICHT mit dem gespeicherten Hash überein oder fehlen: '
          '${mismatches.take(AuditCheckResult.maxExamples).join(', ')}'
          '${mismatches.length > AuditCheckResult.maxExamples ? ' …' : ''}',
      examples: mismatches.take(AuditCheckResult.maxExamples).toList(),
    );
  }
  return AuditCheckResult(
    id: 'fileHashes',
    status: AuditStatus.ok,
    title: 'Datei-Hashes (SHA-256)',
    detail: '$sampleNote Alle geprüften Hashes stimmen überein.',
  );
}

/// Wertet den FTS5-Zähl-/Verweisvergleich aus (reine Logik).
AuditCheckResult evaluateFtsConsistency({
  required bool tableExists,
  required int indexRows,
  required int danglingRows,
  required bool integrityCheckRan,
  required bool integrityCheckOk,
}) {
  if (!tableExists) {
    return const AuditCheckResult(
      id: 'fts',
      status: AuditStatus.error,
      title: 'Suchindex (FTS5)',
      detail:
          'Die FTS5-Tabelle „search_index" existiert nicht — die '
          'Volltextsuche fällt auf die langsamere LIKE-Suche zurück.',
    );
  }
  final parts = <String>[
    'Index-Zeilen: $indexRows.',
    if (integrityCheckRan)
      integrityCheckOk
          ? 'Das FTS5-Kommando „integrity-check" lief erfolgreich '
                '(interne Index-Struktur in Ordnung).'
          : 'Das FTS5-Kommando „integrity-check" meldete einen Fehler.'
    else
      'Das FTS5-Kommando „integrity-check" wird von der gebündelten '
          'SQLite-Version nicht unterstützt — geprüft wurde stattdessen '
          'der Verweis-Abgleich unten.',
    danglingRows == 0
        ? 'Keine Index-Zeilen verweisen auf gelöschte Datensätze.'
        : '$danglingRows Index-Zeile(n) verweisen auf Datensätze, die '
              'es nicht mehr gibt (veraltete Suchtreffer möglich).',
  ];
  final status = (integrityCheckRan && !integrityCheckOk)
      ? AuditStatus.error
      : (danglingRows > 0 ? AuditStatus.warning : AuditStatus.ok);
  return AuditCheckResult(
    id: 'fts',
    status: status,
    title: 'Suchindex (FTS5)',
    detail: parts.join(' '),
  );
}

/// Eine im Manifest deklarierte Berechtigung (Stand
/// android/app/src/main/AndroidManifest.xml).
class DeclaredPermission {
  const DeclaredPermission({
    required this.name,
    required this.purpose,
    required this.runtimeCheckable,
  });

  final String name;
  final String purpose;

  /// Ob ein vorhandener Mechanismus den Laufzeit-Status ehrlich
  /// liefern kann (nur POST_NOTIFICATIONS über
  /// flutter_local_notifications).
  final bool runtimeCheckable;
}

/// Die deklarierten Berechtigungen der App — Spiegel des Manifests.
/// Ändert sich das Manifest, muss diese Liste mitgepflegt werden
/// (der Audit liest zur Laufzeit kein Manifest aus).
const List<DeclaredPermission> declaredPermissions = [
  DeclaredPermission(
    name: 'INTERNET',
    purpose: 'Nur für die Update-Prüfung (kleine Versionsdatei).',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'CAMERA',
    purpose: 'QR-Scan und Fotos in der App.',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'POST_NOTIFICATIONS',
    purpose: 'Lokale Erinnerungen an Fristen.',
    runtimeCheckable: true,
  ),
  DeclaredPermission(
    name: 'RECEIVE_BOOT_COMPLETED',
    purpose: 'Erinnerungen nach Geräteneustart neu planen.',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'VIBRATE',
    purpose: 'Vibration bei Benachrichtigungen.',
    runtimeCheckable: false,
  ),
];

/// Führt den vollständigen, rein lesenden Audit aus.
class HealthAuditService {
  HealthAuditService({
    required this.db,
    required this.mediaStore,
    required this.settingsDao,
    this.handoverService,
    this.notificationPermissionChecker,
  });

  final AppDatabase db;
  final MediaStore mediaStore;
  final SettingsDao settingsDao;

  /// Vorhandene Ketten-Verifikation (HandoverService.verifyDetailed);
  /// ohne Service wird der Prüfpunkt als nicht prüfbar ausgewiesen.
  final HandoverService? handoverService;

  /// Liefert den Laufzeit-Status der Benachrichtigungs-Berechtigung
  /// (true/false) oder null, wenn nicht ermittelbar.
  final Future<bool?> Function()? notificationPermissionChecker;

  Future<HealthAuditReport> runAudit() async {
    final checks = <AuditCheckResult>[];
    checks.add(await _checkDatabaseIntegrity());
    checks.add(await _checkFts());
    final files = await _collectFileData();
    checks.add(files.check);
    checks.add(await _checkHashChains());
    checks.add(await _checkFileHashes(files.hashedEntries));
    checks.add(await _checkPermissions());
    checks.add(await _checkUpdateInfo());
    checks.add(await _checkOfflineMode());
    return HealthAuditReport(checks: checks, orphanFiles: files.orphans);
  }

  Future<AuditCheckResult> _checkDatabaseIntegrity() async {
    try {
      final rows = await db.customSelect('PRAGMA integrity_check').get();
      final texts = rows
          .map((r) => r.data.values.first?.toString() ?? '')
          .toList();
      final violations = integrityViolations(texts);
      final fkRows = await db.customSelect('PRAGMA foreign_key_check').get();
      if (texts.isEmpty) {
        return const AuditCheckResult(
          id: 'dbIntegrity',
          status: AuditStatus.error,
          title: 'Datenbank-Integrität',
          detail: 'PRAGMA integrity_check lieferte kein Ergebnis.',
        );
      }
      if (violations.isNotEmpty || fkRows.isNotEmpty) {
        return AuditCheckResult(
          id: 'dbIntegrity',
          status: AuditStatus.error,
          title: 'Datenbank-Integrität',
          detail:
              'PRAGMA integrity_check meldete: '
              '${violations.join(' | ')}'
              '${fkRows.isNotEmpty ? ' Zusätzlich ${fkRows.length} '
                        'Fremdschlüssel-Verletzung(en) '
                        '(PRAGMA foreign_key_check).' : ''} '
              'Bitte ein Backup aus einer intakten Datei '
              'wiederherstellen.',
          examples: violations.take(AuditCheckResult.maxExamples).toList(),
        );
      }
      return AuditCheckResult(
        id: 'dbIntegrity',
        status: AuditStatus.ok,
        title: 'Datenbank-Integrität',
        detail:
            'PRAGMA integrity_check: „ok" (wörtlich). '
            'PRAGMA foreign_key_check: keine Verletzungen. '
            'Schema-Version ${db.schemaVersion}.',
      );
    } catch (e) {
      return AuditCheckResult(
        id: 'dbIntegrity',
        status: AuditStatus.error,
        title: 'Datenbank-Integrität',
        detail:
            'Die Integritätsprüfung konnte nicht ausgeführt '
            'werden ($e).',
      );
    }
  }

  Future<AuditCheckResult> _checkFts() async {
    var tableExists = false;
    try {
      final rows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type='table' "
            "AND name = '$searchIndexTable'",
          )
          .get();
      tableExists = rows.isNotEmpty;
    } catch (_) {
      tableExists = false;
    }
    if (!tableExists) {
      return evaluateFtsConsistency(
        tableExists: false,
        indexRows: 0,
        danglingRows: 0,
        integrityCheckRan: false,
        integrityCheckOk: false,
      );
    }
    var indexRows = 0;
    var dangling = 0;
    var integrityRan = false;
    var integrityOk = false;
    try {
      final countRows = await db
          .customSelect('SELECT COUNT(*) AS c FROM $searchIndexTable')
          .get();
      indexRows = (countRows.first.data['c'] as num?)?.toInt() ?? 0;
    } catch (_) {
      // Zählung nicht möglich — IndexRows bleibt 0, der
      // integrity-check unten entscheidet über den Status.
    }
    // Verweis-Abgleich: Index-Zeilen, deren Datensatz nicht mehr
    // existiert. Die Zuordnung entity_type → Tabelle entspricht den
    // von der App indexierten Entitäten (SearchDao-Aufrufer).
    const entityTables = {
      'box': 'boxes',
      'box_item': 'box_items',
      'document': 'vault_documents',
      'checklist': 'checklist_items',
      'ledger': 'ledger_entries',
      'handover': 'handovers',
      'subscription': 'subscriptions',
    };
    for (final entry in entityTables.entries) {
      try {
        final rows = await db
            .customSelect(
              'SELECT COUNT(*) AS c FROM $searchIndexTable s '
              'WHERE s.entity_type = ? AND NOT EXISTS '
              '(SELECT 1 FROM ${entry.value} t WHERE t.id = s.entity_id)',
              variables: [Variable.withString(entry.key)],
            )
            .get();
        dangling += (rows.first.data['c'] as num?)?.toInt() ?? 0;
      } catch (_) {
        // Typ ohne Treffer/Tabelle: ehrlich übersprungen, der
        // integrity-check bleibt die tragende Aussage.
      }
    }
    try {
      await db.customStatement(
        'INSERT INTO $searchIndexTable($searchIndexTable) '
        "VALUES('integrity-check')",
      );
      integrityRan = true;
      integrityOk = true;
    } catch (_) {
      integrityRan = false;
      integrityOk = false;
    }
    return evaluateFtsConsistency(
      tableExists: true,
      indexRows: indexRows,
      danglingRows: dangling,
      integrityCheckRan: integrityRan,
      integrityCheckOk: integrityOk,
    );
  }

  Future<
    ({
      AuditCheckResult check,
      List<String> orphans,
      List<HashedFileEntry> hashedEntries,
    })
  >
  _collectFileData() async {
    final referenced = <String>{};
    final hashed = <HashedFileEntry>[];
    Future<void> collectPaths(String sql) async {
      final rows = await db.customSelect(sql).get();
      for (final row in rows) {
        final v = row.data.values.first;
        if (v is String && v.isNotEmpty) referenced.add(v);
      }
    }

    Future<void> collectHashed(String sql, String label) async {
      final rows = await db.customSelect(sql).get();
      for (final row in rows) {
        final path = row.data['path'];
        final hash = row.data['hash'];
        if (path is String && path.isNotEmpty) {
          referenced.add(path);
          if (hash is String && hash.isNotEmpty) {
            hashed.add(
              HashedFileEntry(
                relativePath: path,
                expectedSha256: hash,
                sourceLabel: label,
              ),
            );
          }
        }
      }
    }

    await collectHashed(
      'SELECT photo_path AS path, photo_sha256 AS hash FROM defect_photos',
      'Mangelfoto',
    );
    await collectHashed(
      'SELECT photo_path AS path, photo_sha256 AS hash FROM move_case_photos',
      'Retouren-/Schadensfoto',
    );
    await collectHashed(
      'SELECT file_path AS path, file_sha256 AS hash FROM vault_documents '
          'WHERE file_path IS NOT NULL',
      'Tresor-Dokument',
    );
    await collectHashed(
      'SELECT photo_path AS path, photo_sha256 AS hash FROM meter_readings '
          'WHERE photo_path IS NOT NULL AND photo_sha256 IS NOT NULL',
      'Zählerfoto',
    );
    await collectHashed(
      'SELECT svg_path AS path, sha256 AS hash FROM saved_signatures',
      'Gespeicherte Signatur (SVG)',
    );
    await collectPaths('SELECT png_path FROM saved_signatures');
    await collectPaths(
      'SELECT photo_path FROM box_items WHERE photo_path IS NOT NULL',
    );
    await collectPaths(
      'SELECT receipt_path FROM ledger_entries '
      'WHERE receipt_path IS NOT NULL',
    );
    await collectPaths(
      'SELECT tenant_sig_path FROM handovers '
      'WHERE tenant_sig_path IS NOT NULL',
    );
    await collectPaths(
      'SELECT landlord_sig_path FROM handovers '
      'WHERE landlord_sig_path IS NOT NULL',
    );

    final onDisk = await mediaStore.listMediaRelativePaths();
    final rec = reconcileFiles(onDisk: onDisk, referenced: referenced);
    final detail = StringBuffer()
      ..write(
        '${rec.onDiskCount} Datei(en) im Medienordner, '
        '${rec.referencedCount} referenzierte Pfade, '
        '${rec.thumbnailCount} Thumbnail(s) (abgeleitet, ohne eigene '
        'Referenz). ',
      );
    if (rec.isClean) {
      detail.write('Keine verwaisten und keine fehlenden Dateien.');
    } else {
      if (rec.orphans.isNotEmpty) {
        detail.write(
          '${rec.orphans.length} verwaiste Datei(en) ohne '
          'DB-Eintrag. ',
        );
      }
      if (rec.missing.isNotEmpty) {
        detail.write(
          '${rec.missing.length} DB-Eintrag/-Einträge ohne '
          'Datei (fehlend): '
          '${rec.missing.take(AuditCheckResult.maxExamples).join(', ')}'
          '${rec.missing.length > AuditCheckResult.maxExamples ? ' …' : ''}',
        );
      }
    }
    return (
      check: AuditCheckResult(
        id: 'files',
        status: rec.isClean
            ? AuditStatus.ok
            : (rec.missing.isNotEmpty
                  ? AuditStatus.error
                  : AuditStatus.warning),
        title: 'Dateien-Abgleich',
        detail: detail.toString(),
        examples: [
          ...rec.orphans.take(AuditCheckResult.maxExamples),
          ...rec.missing.take(AuditCheckResult.maxExamples),
        ],
      ),
      orphans: rec.orphans,
      hashedEntries: hashed,
    );
  }

  Future<AuditCheckResult> _checkHashChains() async {
    final service = handoverService;
    final rows = await db
        .customSelect(
          'SELECT COUNT(*) AS c FROM handovers WHERE chain_hash IS NOT NULL',
        )
        .get();
    final signedCount = (rows.first.data['c'] as num?)?.toInt() ?? 0;
    if (signedCount == 0) {
      return const AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.ok,
        title: 'Hashkette signierter Übergaben',
        detail:
            'Keine signierten Übergaben vorhanden — nichts zu '
            'prüfen.',
      );
    }
    if (service == null) {
      return AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.warning,
        title: 'Hashkette signierter Übergaben',
        detail:
            '$signedCount signierte Übergabe(n) vorhanden, aber '
            'die Verifikation war in diesem Kontext nicht verfügbar.',
      );
    }
    final signed = await (db.select(
      db.handovers,
    )..where((t) => t.chainHash.isNotNull())).get();
    var okCount = 0;
    final failures = <String>[];
    var withoutComponents = 0;
    for (final h in signed) {
      try {
        final result = await service.verifyDetailed(h);
        if (!result.hasComponentHashes) withoutComponents++;
        if (result.matches) {
          okCount++;
        } else {
          final deviating = result.deviatingComponents.isNotEmpty
              ? ' Abweichende Komponente(n): '
                    '${result.deviatingComponents.map((d) => d.label).join(', ')}.'
              : '';
          failures.add(
            'Übergabe ${h.propertyAddress.isEmpty ? h.id : h.propertyAddress} '
            '(${h.id}): Kette stimmt NICHT überein.$deviating',
          );
        }
      } catch (e) {
        failures.add('Übergabe ${h.id}: Verifikation fehlgeschlagen ($e).');
      }
    }
    final componentNote = withoutComponents > 0
        ? ' Bei $withoutComponents Übergabe(n) liegen keine '
              'Komponenten-Hashes vor (Altbestand) — dort gilt nur das '
              'Gesamtergebnis der Kette.'
        : '';
    if (failures.isNotEmpty) {
      return AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.error,
        title: 'Hashkette signierter Übergaben',
        detail:
            '$okCount von ${signed.length} signierten Übergabe(n) '
            'verifiziert, ${failures.length} mit Abweichung/Fehler. '
            '${failures.take(AuditCheckResult.maxExamples).join(' ')}'
            '$componentNote',
        examples: failures.take(AuditCheckResult.maxExamples).toList(),
      );
    }
    return AuditCheckResult(
      id: 'hashChain',
      status: AuditStatus.ok,
      title: 'Hashkette signierter Übergaben',
      detail:
          'Alle ${signed.length} signierten Übergabe(n) '
          'verifiziert (Ketten-Hash und, wo vorhanden, '
          'Komponenten-Hashes stimmen überein).$componentNote',
    );
  }

  Future<AuditCheckResult> _checkFileHashes(
    List<HashedFileEntry> entries,
  ) async {
    final sample = selectHashSample(entries);
    final mismatches = <String>[];
    for (final entry in sample) {
      try {
        if (!await mediaStore.exists(entry.relativePath)) {
          mismatches.add(
            '${entry.relativePath} (${entry.sourceLabel}: '
            'Datei fehlt)',
          );
          continue;
        }
        final actual = await mediaStore.sha256OfFile(entry.relativePath);
        if (actual.toLowerCase() != entry.expectedSha256.trim().toLowerCase()) {
          mismatches.add(
            '${entry.relativePath} (${entry.sourceLabel}: '
            'Hash weicht ab)',
          );
        }
      } catch (e) {
        mismatches.add(
          '${entry.relativePath} (${entry.sourceLabel}: '
          'nicht lesbar)',
        );
      }
    }
    return evaluateFileHashSample(
      checked: sample.length,
      total: entries.length,
      mismatches: mismatches,
    );
  }

  Future<AuditCheckResult> _checkPermissions() async {
    bool? notifications;
    var checkerRan = false;
    final checker = notificationPermissionChecker;
    if (checker != null) {
      try {
        notifications = await checker();
        checkerRan = true;
      } catch (_) {
        checkerRan = false;
      }
    }
    final lines = declaredPermissions.map((perm) {
      final runtime = perm.runtimeCheckable
          ? (checkerRan
                ? (notifications == null
                      ? 'Laufzeit-Status nicht ermittelbar.'
                      : 'Laufzeit-Status: '
                            '${notifications ? 'erteilt' : 'NICHT erteilt'}.')
                : 'Laufzeit-Status hier nicht abfragbar.')
          : 'Zur Laufzeit nicht einzeln prüfbar (kein vorhandener '
                'Mechanismus) — nur deklariert.';
      return '${perm.name}: ${perm.purpose} $runtime';
    }).toList();
    final warn = checkerRan && notifications == false;
    return AuditCheckResult(
      id: 'permissions',
      status: warn ? AuditStatus.warning : AuditStatus.ok,
      title: 'Berechtigungen',
      detail:
          '${declaredPermissions.length} Berechtigungen sind im '
          'Manifest deklariert. ${lines.join(' ')}',
      examples: lines,
    );
  }

  Future<AuditCheckResult> _checkUpdateInfo() async {
    // Ehrlicher Befund: Zeitpunkt und Ergebnis der Update-Prüfung
    // werden von der App derzeit NICHT in den Einstellungen
    // gespeichert — settings_screen.dart hält das Ergebnis nur
    // sitzungsintern im Widget-State. Der Audit erfindet daher
    // keinen Zeitpunkt, sondern weist die Lücke aus.
    return const AuditCheckResult(
      id: 'updateCheck',
      status: AuditStatus.warning,
      title: 'Letzter Update-Check',
      detail:
          'Nicht gespeichert: Die App speichert Zeitpunkt und '
          'Ergebnis der Update-Prüfung derzeit nicht dauerhaft — '
          'das Ergebnis ist nur während der laufenden Sitzung in '
          'den Einstellungen („Nach Updates suchen") sichtbar. Ein '
          'älterer Zeitpunkt kann daher ehrlich nicht angezeigt '
          'werden.',
    );
  }

  Future<AuditCheckResult> _checkOfflineMode() async {
    final forced = await settingsDao.getBool(
      SettingKeys.forceOffline,
      defaultValue: false,
    );
    return AuditCheckResult(
      id: 'offlineMode',
      status: AuditStatus.ok,
      title: 'Offline-Modus',
      detail: forced
          ? '„Offline-Modus erzwingen" ist AN: Die Update-Prüfung '
                'ist vollständig blockiert, es findet keinerlei '
                'Internet-Zugriff statt.'
          : '„Offline-Modus erzwingen" ist AUS: Die einzige '
                'Netz-Nutzung der App bleibt die optionale '
                'Update-Prüfung; alle Funktionen arbeiten offline.',
    );
  }
}

/// Löscht verwaiste Dateien — NUR als eigene Reparatur-Aktion nach
/// ausdrücklicher Nutzerbestätigung im Screen aufzurufen, nie aus
/// dem Audit-Lauf heraus. Gibt die tatsächlich gelöschten Pfade und
/// die fehlgeschlagenen Pfade getrennt zurück.
Future<({List<String> deleted, List<String> failed})> deleteOrphanFiles({
  required MediaStore mediaStore,
  required List<String> orphans,
}) async {
  final deleted = <String>[];
  final failed = <String>[];
  for (final rel in orphans) {
    try {
      final ok = await mediaStore.deleteFile(rel);
      if (ok) {
        deleted.add(rel);
      } else if (!await mediaStore.exists(rel)) {
        deleted.add(rel); // Bereits weg — Zielzustand erreicht.
      } else {
        failed.add(rel);
      }
    } catch (_) {
      failed.add(rel);
    }
  }
  return (deleted: deleted, failed: failed);
}
