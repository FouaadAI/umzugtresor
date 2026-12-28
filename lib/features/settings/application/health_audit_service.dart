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
import '../../../l10n/generated/app_localizations.dart';
import '../../../l10n/generated/app_localizations_de.dart';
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
  AppLocalizations? l10n,
}) {
  final texts = l10n ?? AppLocalizationsDe();
  final sampleNote = total > checked
      ? texts.auditHashesSampleNote(
          checked,
          hashSampleLimit,
          total - checked,
          total,
        )
      : texts.auditHashesAllChecked(total);
  if (total == 0) {
    return AuditCheckResult(
      id: 'fileHashes',
      status: AuditStatus.ok,
      title: texts.auditTitleFileHashes,
      detail: texts.auditHashesNone,
    );
  }
  if (mismatches.isNotEmpty) {
    return AuditCheckResult(
      id: 'fileHashes',
      status: AuditStatus.error,
      title: texts.auditTitleFileHashes,
      detail:
          '$sampleNote ${texts.auditHashesMismatch(mismatches.length, mismatches.take(AuditCheckResult.maxExamples).join(', '))}'
          '${mismatches.length > AuditCheckResult.maxExamples ? ' …' : ''}',
      examples: mismatches.take(AuditCheckResult.maxExamples).toList(),
    );
  }
  return AuditCheckResult(
    id: 'fileHashes',
    status: AuditStatus.ok,
    title: texts.auditTitleFileHashes,
    detail: '$sampleNote ${texts.auditHashesOkSuffix}',
  );
}

/// Wertet den FTS5-Zähl-/Verweisvergleich aus (reine Logik).
AuditCheckResult evaluateFtsConsistency({
  required bool tableExists,
  required int indexRows,
  required int danglingRows,
  required bool integrityCheckRan,
  required bool integrityCheckOk,
  AppLocalizations? l10n,
}) {
  final texts = l10n ?? AppLocalizationsDe();
  if (!tableExists) {
    return AuditCheckResult(
      id: 'fts',
      status: AuditStatus.error,
      title: texts.auditTitleFts,
      detail: texts.auditFtsMissing,
    );
  }
  final parts = <String>[
    texts.auditFtsRows(indexRows),
    if (integrityCheckRan)
      integrityCheckOk
          ? texts.auditFtsIntegrityOk
          : texts.auditFtsIntegrityError
    else
      texts.auditFtsIntegrityUnsupported,
    danglingRows == 0
        ? texts.auditFtsNoDangling
        : texts.auditFtsDangling(danglingRows),
  ];
  final status = (integrityCheckRan && !integrityCheckOk)
      ? AuditStatus.error
      : (danglingRows > 0 ? AuditStatus.warning : AuditStatus.ok);
  return AuditCheckResult(
    id: 'fts',
    status: status,
    title: texts.auditTitleFts,
    detail: parts.join(' '),
  );
}

/// Eine im Manifest deklarierte Berechtigung (Stand
/// android/app/src/main/AndroidManifest.xml).
class DeclaredPermission {
  const DeclaredPermission({
    required this.name,
    required this.purposeKey,
    required this.runtimeCheckable,
  });

  final String name;

  /// l10n-Schlüssel des Zwecktexts (Anzeige im Audit, §10.20).
  final String purposeKey;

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
    purposeKey: 'auditPermInternetPurpose',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'CAMERA',
    purposeKey: 'auditPermCameraPurpose',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'POST_NOTIFICATIONS',
    purposeKey: 'auditPermNotificationsPurpose',
    runtimeCheckable: true,
  ),
  DeclaredPermission(
    name: 'RECEIVE_BOOT_COMPLETED',
    purposeKey: 'auditPermBootPurpose',
    runtimeCheckable: false,
  ),
  DeclaredPermission(
    name: 'VIBRATE',
    purposeKey: 'auditPermVibratePurpose',
    runtimeCheckable: false,
  ),
];

/// Löst den Zwecktext einer deklarierten Berechtigung in der
/// Audit-Sprache auf.
String auditPermissionPurpose(AppLocalizations l10n, String purposeKey) {
  switch (purposeKey) {
    case 'auditPermInternetPurpose':
      return l10n.auditPermInternetPurpose;
    case 'auditPermCameraPurpose':
      return l10n.auditPermCameraPurpose;
    case 'auditPermNotificationsPurpose':
      return l10n.auditPermNotificationsPurpose;
    case 'auditPermBootPurpose':
      return l10n.auditPermBootPurpose;
    case 'auditPermVibratePurpose':
      return l10n.auditPermVibratePurpose;
    default:
      return purposeKey;
  }
}

/// Führt den vollständigen, rein lesenden Audit aus.
class HealthAuditService {
  HealthAuditService({
    required this.db,
    required this.mediaStore,
    required this.settingsDao,
    this.handoverService,
    this.notificationPermissionChecker,
    AppLocalizations? l10n,
  }) : _l10n = l10n ?? AppLocalizationsDe();

  /// Sprache aller Audit-Texte (§10.20); Standard Quellsprache Deutsch,
  /// der Screen übergibt die aktive UI-Sprache.
  final AppLocalizations _l10n;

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
        return AuditCheckResult(
          id: 'dbIntegrity',
          status: AuditStatus.error,
          title: _l10n.auditTitleDbIntegrity,
          detail: _l10n.auditDbNoResult,
        );
      }
      if (violations.isNotEmpty || fkRows.isNotEmpty) {
        return AuditCheckResult(
          id: 'dbIntegrity',
          status: AuditStatus.error,
          title: _l10n.auditTitleDbIntegrity,
          detail:
              '${_l10n.auditDbViolations(violations.join(' | '))}'
              '${fkRows.isNotEmpty ? _l10n.auditDbFkNote(fkRows.length) : ''}'
              '${_l10n.auditDbRestoreHint}',
          examples: violations.take(AuditCheckResult.maxExamples).toList(),
        );
      }
      return AuditCheckResult(
        id: 'dbIntegrity',
        status: AuditStatus.ok,
        title: _l10n.auditTitleDbIntegrity,
        detail: _l10n.auditDbOk(db.schemaVersion),
      );
    } catch (e) {
      return AuditCheckResult(
        id: 'dbIntegrity',
        status: AuditStatus.error,
        title: _l10n.auditTitleDbIntegrity,
        detail: _l10n.auditDbFailed('$e'),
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
        l10n: _l10n,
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
      l10n: _l10n,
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
      _l10n.auditSourceDefectPhoto,
    );
    await collectHashed(
      'SELECT photo_path AS path, photo_sha256 AS hash FROM move_case_photos',
      _l10n.auditSourceMoveCasePhoto,
    );
    await collectHashed(
      'SELECT file_path AS path, file_sha256 AS hash FROM vault_documents '
          'WHERE file_path IS NOT NULL',
      _l10n.auditSourceVaultDocument,
    );
    await collectHashed(
      'SELECT photo_path AS path, photo_sha256 AS hash FROM meter_readings '
          'WHERE photo_path IS NOT NULL AND photo_sha256 IS NOT NULL',
      _l10n.auditSourceMeterPhoto,
    );
    await collectHashed(
      'SELECT svg_path AS path, sha256 AS hash FROM saved_signatures',
      _l10n.auditSourceSignature,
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
        _l10n.auditFilesSummary(
          rec.onDiskCount,
          rec.referencedCount,
          rec.thumbnailCount,
        ),
      );
    if (rec.isClean) {
      detail.write(_l10n.auditFilesClean);
    } else {
      if (rec.orphans.isNotEmpty) {
        detail.write(_l10n.auditFilesOrphans(rec.orphans.length));
      }
      if (rec.missing.isNotEmpty) {
        detail.write(
          '${_l10n.auditFilesMissing(rec.missing.length, rec.missing.take(AuditCheckResult.maxExamples).join(', '))}'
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
        title: _l10n.auditTitleFiles,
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
      return AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.ok,
        title: _l10n.auditTitleHashChain,
        detail: _l10n.auditChainNone,
      );
    }
    if (service == null) {
      return AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.warning,
        title: _l10n.auditTitleHashChain,
        detail: _l10n.auditChainUnavailable(signedCount),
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
              ? _l10n.auditChainDeviating(
                  result.deviatingComponents.map((d) => d.label).join(', '),
                )
              : '';
          failures.add(
            '${_l10n.auditChainFailureEntry(h.id, h.propertyAddress.isEmpty ? h.id : h.propertyAddress)}$deviating',
          );
        }
      } catch (e) {
        failures.add(_l10n.auditChainVerifyFailed('$e', h.id));
      }
    }
    final componentNote = withoutComponents > 0
        ? _l10n.auditChainComponentNote(withoutComponents)
        : '';
    if (failures.isNotEmpty) {
      return AuditCheckResult(
        id: 'hashChain',
        status: AuditStatus.error,
        title: _l10n.auditTitleHashChain,
        detail:
            '${_l10n.auditChainPartial(failures.length, failures.take(AuditCheckResult.maxExamples).join(' '), okCount, signed.length)}'
            '$componentNote',
        examples: failures.take(AuditCheckResult.maxExamples).toList(),
      );
    }
    return AuditCheckResult(
      id: 'hashChain',
      status: AuditStatus.ok,
      title: _l10n.auditTitleHashChain,
      detail: '${_l10n.auditChainOk(signed.length)}$componentNote',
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
            _l10n.auditMismatchEntry(
              entry.sourceLabel,
              entry.relativePath,
              _l10n.auditReasonMissing,
            ),
          );
          continue;
        }
        final actual = await mediaStore.sha256OfFile(entry.relativePath);
        if (actual.toLowerCase() != entry.expectedSha256.trim().toLowerCase()) {
          mismatches.add(
            _l10n.auditMismatchEntry(
              entry.sourceLabel,
              entry.relativePath,
              _l10n.auditReasonHashDiffers,
            ),
          );
        }
      } catch (e) {
        mismatches.add(
          _l10n.auditMismatchEntry(
            entry.sourceLabel,
            entry.relativePath,
            _l10n.auditReasonUnreadable,
          ),
        );
      }
    }
    return evaluateFileHashSample(
      checked: sample.length,
      total: entries.length,
      mismatches: mismatches,
      l10n: _l10n,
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
                      ? _l10n.auditPermRuntimeUnknown
                      : (notifications
                            ? _l10n.auditPermRuntimeGranted
                            : _l10n.auditPermRuntimeDenied))
                : _l10n.auditPermRuntimeNotQueryable)
          : _l10n.auditPermNotCheckable;
      return _l10n.auditPermLine(
        perm.name,
        auditPermissionPurpose(_l10n, perm.purposeKey),
        runtime,
      );
    }).toList();
    final warn = checkerRan && notifications == false;
    return AuditCheckResult(
      id: 'permissions',
      status: warn ? AuditStatus.warning : AuditStatus.ok,
      title: _l10n.auditTitlePermissions,
      detail:
          '${_l10n.auditPermDetailHead(declaredPermissions.length)}'
          '${lines.join(' ')}',
      examples: lines,
    );
  }

  Future<AuditCheckResult> _checkUpdateInfo() async {
    // Ehrlicher Befund: Zeitpunkt und Ergebnis der Update-Prüfung
    // werden von der App derzeit NICHT in den Einstellungen
    // gespeichert — settings_screen.dart hält das Ergebnis nur
    // sitzungsintern im Widget-State. Der Audit erfindet daher
    // keinen Zeitpunkt, sondern weist die Lücke aus.
    return AuditCheckResult(
      id: 'updateCheck',
      status: AuditStatus.warning,
      title: _l10n.auditTitleUpdateCheck,
      detail: _l10n.auditUpdateNotStored,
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
      title: _l10n.auditTitleOfflineMode,
      detail: forced ? _l10n.auditOfflineForced : _l10n.auditOfflineNotForced,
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
