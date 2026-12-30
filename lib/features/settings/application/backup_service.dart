/// Backup/Restore als verschlüsseltes `.utvault` (Spezifikation §8).
/// Restore ist atomar: Erst wird alles in einem Staging-Verzeichnis
/// geprüft (Version, GCM-Tag, Hashes, Zip-Slip, DB-Integritätscheck),
/// dann der Bestand gesichert und erst danach übernommen. Bei jedem
/// Fehler bleibt der Bestand unverändert.
///
/// Paket 4 (Teil A): zusätzlich Teil-Backups. Der Nutzer wählt Bereiche
/// (Übergabe, Umzug, Tresor, Einstellungen); das Manifest kennzeichnet
/// sie ehrlich (`scope: full|partial`, `areas: [...]`). Ein Teil-Backup
/// entsteht aus einem DB-Snapshot, in dem die nicht gewählten Bereiche
/// geleert werden, und enthält nur die Mediendateien der gewählten
/// Bereiche. Beim Restore eines Teil-Backups werden nur die enthaltenen
/// Bereiche ersetzt (Tabellen in einer Transaktion, Medien des Bereichs
/// danach), alle anderen Bereiche bleiben unangetastet. Alte Backups
/// ohne `scope`-Feld gelten als Voll-Backups (abwärtskompatibel).
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

import '../../../core/crypto/vault_archive.dart';
import '../../../core/crypto/vault_packer.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_connection.dart';
import '../../../core/media/media_store.dart';
import '../../../core/update/app_version.dart';

/// Ein wählbarer Backup-Bereich mit seiner Tabellen- und Medien-Zuordnung.
///
/// Die Zuordnung ist bewusst tabellenbasiert dokumentiert:
/// - [handover]: Übergaben inkl. Räume, Mängel/Fotos, Zähler, Schlüssel,
///   Kaution (Deposits), Presets und Komponenten-Hashes.
/// - [move]: Umzüge inkl. Kartons/Gegenstände, Checklisten, Status-
///   Historie, Retouren-/Schadensakten und Kosten-Szenarien.
/// - [vault]: Tresor inkl. Dokumente, Abos, Vorlagen-Dokumente,
///   Erinnerungen, Notfallkarte, Signaturen, Dokument-Verknüpfungen,
///   Kündigungs-Pakete, Ledger (Geld-Buch) sowie PDF-Studio-Profile und
///   Stempel-Favoriten. Das Ledger liegt hier, weil es Geld-/Vertrags-
///   vorgänge bündelt (Kaution, Miete, Abos) und kein eigener Bereich ist.
/// - [settings]: nur `app_settings`.
///
/// Verknüpfungszeilen, die zwei Bereiche verbinden (`deposit_documents`:
/// Übergabe ↔ Tresor), sind nur dann Inhalt eines Teil-Backups, wenn
/// beide Bereiche gewählt sind — sonst würden sie auf Daten zeigen, die
/// im Backup fehlen.
enum BackupArea {
  handover('handover', 'Übergabe'),
  move('move', 'Umzug'),
  vault('vault', 'Tresor'),
  settings('settings', 'Einstellungen');

  const BackupArea(this.key, this.label);

  /// Stabile Kennung im Manifest (`areas`-Liste).
  final String key;

  /// Deutscher Anzeigename für den Wizard.
  final String label;

  static BackupArea? fromKey(String key) {
    for (final area in BackupArea.values) {
      if (area.key == key) return area;
    }
    return null;
  }

  /// Tabellen des Bereichs in Eltern-vor-Kindern-Reihenfolge
  /// (Einfüge-Reihenfolge beim Restore; Löschen läuft umgekehrt).
  List<String> get tablesParentFirst => switch (this) {
    BackupArea.handover => const [
      'handovers',
      'handover_rooms',
      'handover_defects',
      'defect_photos',
      'meter_readings',
      'keys_inventory',
      'deposits',
      'deposit_documents',
      'handover_presets',
      'handover_component_hashes',
    ],
    BackupArea.move => const [
      'moves',
      'boxes',
      'box_items',
      'checklist_items',
      'status_history',
      'move_cases',
      'move_case_photos',
      'cost_scenarios',
      'cost_scenario_items',
    ],
    BackupArea.vault => const [
      'vault_documents',
      'external_documents',
      'external_document_versions',
      'subscriptions',
      'template_documents',
      'custom_reminders',
      'emergency_cards',
      'saved_signatures',
      'document_links',
      'cancellation_packages',
      'ledger_entries',
      'redaction_profiles',
      'stamp_favorites',
    ],
    BackupArea.settings => const ['app_settings'],
  };

  /// SQL-Abfragen, die alle vom Bereich referenzierten Medienpfade
  /// (Spalten mit Dateipfaden) liefern — je Abfrage eine Spalte `p`.
  List<String> get mediaPathQueries => switch (this) {
    BackupArea.handover => const [
      'SELECT tenant_sig_path AS p FROM handovers',
      'SELECT landlord_sig_path AS p FROM handovers',
      'SELECT photo_path AS p FROM defect_photos',
      'SELECT photo_path AS p FROM meter_readings',
    ],
    BackupArea.move => const [
      'SELECT photo_path AS p FROM box_items',
      'SELECT photo_path AS p FROM move_case_photos',
    ],
    BackupArea.vault => const [
      'SELECT file_path AS p FROM vault_documents',
      'SELECT receipt_path AS p FROM ledger_entries',
      'SELECT svg_path AS p FROM saved_signatures',
      'SELECT png_path AS p FROM saved_signatures',
    ],
    BackupArea.settings => const [],
  };

  /// FTS-Entitätstypen (search_index), die zu diesem Bereich gehören.
  List<String> get searchEntityTypes => switch (this) {
    BackupArea.handover => const ['handover'],
    BackupArea.move => const ['box', 'box_item', 'checklist'],
    BackupArea.vault => const ['document', 'subscription', 'ledger'],
    BackupArea.settings => const [],
  };
}

/// Umfang eines Backups laut Manifest.
enum BackupScope { full, partial }

/// Reine Schätzfunktion für den Wizard (testbar): verschlüsseltes Backup
/// ≈ DB-Größe + Mediengröße + fester Container-/Manifest-Puffer +
/// 2 % für ZIP-/Verschlüsselungs-Overhead. Es ist eine Schätzung,
/// keine Zusage — die UI beschriftet sie genau so.
int estimateBackupBytes({required int databaseBytes, required int mediaBytes}) {
  final raw = databaseBytes + mediaBytes;
  return raw + 4096 + (raw * 0.02).ceil();
}

/// Datensatz-/Medien-Überblick zu einem Bereich (Wizard-Übersicht).
class BackupAreaOverview {
  const BackupAreaOverview({
    required this.area,
    required this.recordCount,
    required this.mediaFileCount,
    required this.mediaBytes,
  });

  final BackupArea area;

  /// Summe der Zeilen über alle Tabellen des Bereichs.
  final int recordCount;
  final int mediaFileCount;
  final int mediaBytes;
}

/// Übersicht über den aktuellen Bestand für den Backup-Wizard.
class BackupOverview {
  const BackupOverview({
    required this.appVersion,
    required this.schemaVersion,
    required this.databaseBytes,
    required this.areas,
  });

  final String appVersion;
  final int schemaVersion;

  /// Logische DB-Größe (page_count × page_size) in Bytes.
  final int databaseBytes;
  final List<BackupAreaOverview> areas;

  BackupAreaOverview areaOverview(BackupArea area) =>
      areas.firstWhere((a) => a.area == area);

  /// Geschätzte Backup-Größe für die gewählten Bereiche. Der DB-Anteil
  /// geht mit der vollen DB-Größe ein (ein Teil-Snapshot ist kleiner) —
  /// die Schätzung ist für Teil-Backups also eine Obergrenze.
  int estimatedBytesFor(Set<BackupArea> selected) {
    var media = 0;
    for (final a in areas) {
      if (selected.contains(a.area)) media += a.mediaBytes;
    }
    return estimateBackupBytes(databaseBytes: databaseBytes, mediaBytes: media);
  }
}

/// Vorschau auf ein Backup, bevor der Restore startet.
class BackupPreview {
  const BackupPreview({
    required this.createdAtIso,
    required this.appVersion,
    required this.schemaVersion,
    required this.moveCount,
    required this.documentCount,
    required this.mediaFileCount,
    required this.scope,
    required this.areas,
    required this.areaCounts,
  });

  final String createdAtIso;
  final String appVersion;
  final int schemaVersion;
  final int moveCount;
  final int documentCount;
  final int mediaFileCount;

  /// [BackupScope.full] auch für Alt-Backups ohne `scope`-Feld.
  final BackupScope scope;

  /// Enthaltene Bereiche (bei Voll-Backups alle vier).
  final Set<BackupArea> areas;

  /// Datensätze je Bereich aus dem Manifest (leer bei Alt-Backups).
  final Map<String, int> areaCounts;

  bool get isPartial => scope == BackupScope.partial;
}

/// Interne Zählungen für das Manifest: je Bereich plus die
/// historischen Kopf-Zähler (Umzüge/Dokumente).
class _BackupCounts {
  const _BackupCounts({
    required this.areas,
    required this.moves,
    required this.documents,
  });

  final Map<String, int> areas;
  final int moves;
  final int documents;
}

class BackupService {
  BackupService({required this.db, required this.mediaStore});

  final AppDatabase db;
  final MediaStore mediaStore;

  /// Liest den Bestand für die Wizard-Übersicht: echte Dateigrößen
  /// (Medien) und logische DB-Größe, Datensätze je Bereich.
  Future<BackupOverview> overview() async {
    final pageCount = await _pragmaInt(db, 'page_count');
    final pageSize = await _pragmaInt(db, 'page_size');
    final allMedia = await mediaStore.listMediaRelativePaths();
    final mediaSizes = <String, int>{};
    for (final rel in allMedia) {
      mediaSizes[rel] = await File(mediaStore.resolve(rel)).length();
    }
    final areas = <BackupAreaOverview>[];
    for (final area in BackupArea.values) {
      var records = 0;
      for (final table in area.tablesParentFirst) {
        records += await _countRows(db, table);
      }
      final referenced = await referencedMediaPaths(db, {
        area,
      }, available: allMedia.toSet());
      var bytes = 0;
      for (final rel in referenced) {
        bytes += mediaSizes[rel] ?? 0;
      }
      areas.add(
        BackupAreaOverview(
          area: area,
          recordCount: records,
          mediaFileCount: referenced.length,
          mediaBytes: bytes,
        ),
      );
    }
    return BackupOverview(
      appVersion: appVersionName,
      schemaVersion: db.schemaVersion,
      databaseBytes: pageCount * pageSize,
      areas: areas,
    );
  }

  /// Freier Speicher im App-Verzeichnis — mit dart:io gibt es keine
  /// portable Abfrage dafür (kein statvfs). Statt zu raten, gibt diese
  /// Methode ehrlich `null` zurück; der Wizard weist dann allgemein
  /// darauf hin, auf genügend freien Speicher zu achten.
  Future<int?> availableStagingSpaceBytes() async => null;

  /// Alle von den gewählten Bereichen referenzierten Medienpfade in
  /// [database] (inkl. vorhandener Thumbnails zu diesen Dateien).
  /// [available] begrenzt auf tatsächlich vorhandene Dateien.
  Future<Set<String>> referencedMediaPaths(
    AppDatabase database,
    Set<BackupArea> areas, {
    required Set<String> available,
  }) async {
    final result = <String>{};
    for (final area in areas) {
      for (final sql in area.mediaPathQueries) {
        final rows = await database.customSelect(sql).get();
        for (final row in rows) {
          final value = row.data['p'];
          if (value is String && value.isNotEmpty) result.add(value);
        }
      }
    }
    result.removeWhere((rel) => !available.contains(rel));
    // Thumbnails (media/thumbs/<id>.jpg) zu referenzierten Dateien
    // gehören zum selben Bereich wie die Originaldatei.
    final thumbs = <String>{};
    for (final rel in result) {
      final base = p.basenameWithoutExtension(rel);
      final thumb = 'media/thumbs/$base.jpg';
      if (available.contains(thumb)) thumbs.add(thumb);
    }
    result.addAll(thumbs);
    return result;
  }

  /// Erstellt ein verschlüsseltes Backup und gibt die Datei im
  /// exports-Ordner zurück (Export danach über SAF/Share durch die UI).
  ///
  /// [areas] = null oder alle Bereiche → Voll-Backup (`scope: full`).
  /// Sonst Teil-Backup (`scope: partial`): Im Snapshot werden die nicht
  /// gewählten Bereiche geleert, und nur deren Medien entfallen.
  /// [fileNameMarker] erscheint erkennbar im Dateinamen (z. B.
  /// `sicherheit` für das Vorab-Sicherheitsbackup); Teil-Backups ohne
  /// Marker erhalten automatisch den Marker `teil`.
  Future<File> createBackup({
    required String password,
    Set<BackupArea>? areas,
    String? fileNameMarker,
  }) async {
    final selected = areas ?? BackupArea.values.toSet();
    if (selected.isEmpty) {
      throw VaultException(
        'Bitte mindestens einen Bereich auswählen.',
        messageKey: 'errSelectArea',
      );
    }
    final isFull = selected.length == BackupArea.values.length;
    final stamp = DateTime.now();
    final marker = fileNameMarker ?? (isFull ? null : 'teil');
    final fileName =
        'umzugtresor-backup-'
        '${marker != null ? '$marker-' : ''}'
        '${stamp.year}${_two(stamp.month)}${_two(stamp.day)}'
        '-${_two(stamp.hour)}${_two(stamp.minute)}.utvault';
    await mediaStore.ensureDirs();
    final staging = Directory(
      p.join(
        mediaStore.root.path,
        'staging',
        'backup-${stamp.millisecondsSinceEpoch}',
      ),
    );
    await staging.create(recursive: true);
    try {
      // Konsistenter DB-Snapshot per VACUUM INTO (keine Live-Datei kopieren).
      final snapshotPath = p.join(staging.path, 'database.sqlite');
      await createDatabaseSnapshot(db, snapshotPath);

      final allMediaPaths = await mediaStore.listMediaRelativePaths();
      final Set<String> mediaToPack;
      final _BackupCounts areaCounts;
      if (isFull) {
        mediaToPack = allMediaPaths.toSet();
        areaCounts = await _areaCounts(db);
      } else {
        // Snapshot-Kopie öffnen, nicht gewählte Bereiche leeren, dann
        // Medien und Zählungen aus der bereinigten Kopie bestimmen —
        // so beschreibt das Manifest exakt den verpackten Inhalt.
        final snapshotDb = AppDatabase(NativeDatabase(File(snapshotPath)));
        try {
          await _pruneSnapshot(snapshotDb, selected);
          mediaToPack = await referencedMediaPaths(
            snapshotDb,
            selected,
            available: allMediaPaths.toSet(),
          );
          areaCounts = await _areaCounts(snapshotDb);
        } finally {
          await snapshotDb.close();
        }
      }
      final snapshotBytes = await File(snapshotPath).readAsBytes();

      final entries = <String, List<int>>{};
      entries['database.sqlite'] = snapshotBytes;
      final sortedMedia = mediaToPack.toList()..sort();
      for (final rel in sortedMedia) {
        entries[rel.replaceAll(Platform.pathSeparator, '/')] = await mediaStore
            .readBytes(rel);
      }

      final manifest = <String, Object?>{
        'schema_version': db.schemaVersion,
        'app_version': appVersionName,
        'created_at': stamp.toUtc().toIso8601String(),
        'scope': isFull ? 'full' : 'partial',
        'areas': [
          for (final a in BackupArea.values)
            if (selected.contains(a)) a.key,
        ],
        'counts': <String, Object?>{
          'moves': areaCounts.moves,
          'documents': areaCounts.documents,
          'media_files': sortedMedia.length,
          'areas': areaCounts.areas,
        },
      };
      entries['manifest.json'] = utf8.encode(jsonEncode(manifest));

      final zipBytes = buildPayloadZip(entries);
      final vaultBytes = await packVault(
        password: password,
        zipPayload: zipBytes,
        schemaVersion: db.schemaVersion,
        appVersion: appVersionName,
        createdAt: stamp,
      );
      final target = File(p.join(mediaStore.exportsDir.path, fileName));
      await target.writeAsBytes(vaultBytes, flush: true);
      return target;
    } finally {
      if (await staging.exists()) {
        await staging.delete(recursive: true);
      }
    }
  }

  /// Sicherheits-Backup des aktuellen Bestands vor einem Restore:
  /// ein Voll-Backup mit erkennbarem `sicherheit`-Marker im Dateinamen.
  Future<File> createSafetyBackup({required String password}) =>
      createBackup(password: password, fileNameMarker: 'sicherheit');

  /// Leert in der Snapshot-Kopie alle nicht gewählten Bereiche:
  /// Tabellen der Bereiche löschen, bereichsübergreifende Verweise auf
  /// entfernte Bereiche neutralisieren, FTS-Einträge der entfernten
  /// Bereiche löschen, danach VACUUM (Datei wirklich verkleinern).
  Future<void> _pruneSnapshot(
    AppDatabase snapshotDb,
    Set<BackupArea> selected,
  ) async {
    final removed = BackupArea.values
        .where((a) => !selected.contains(a))
        .toSet();
    await snapshotDb.customStatement('PRAGMA foreign_keys = OFF');
    try {
      await snapshotDb.transaction(() async {
        for (final area in removed) {
          for (final table in area.tablesParentFirst.reversed) {
            await snapshotDb.customStatement('DELETE FROM "$table"');
          }
        }
        // Verknüpfungszeilen Übergabe ↔ Tresor nur behalten, wenn beide
        // Bereiche gewählt sind (sonst zeigen sie ins Leere).
        if (selected.contains(BackupArea.handover) &&
            !selected.contains(BackupArea.vault)) {
          await snapshotDb.customStatement('DELETE FROM deposit_documents');
        }
        // Verweise aus behaltenen Bereichen auf entfernte Bereiche lösen.
        if (!selected.contains(BackupArea.move) &&
            selected.contains(BackupArea.handover)) {
          await snapshotDb.customStatement(
            'UPDATE handovers SET move_id = NULL',
          );
        }
        if (!selected.contains(BackupArea.vault) &&
            selected.contains(BackupArea.move)) {
          await snapshotDb.customStatement(
            'UPDATE move_cases SET linked_document_id = NULL',
          );
        }
        // FTS-Index: Einträge entfernter Bereiche löschen.
        if (await _tableExists(snapshotDb, 'search_index')) {
          for (final area in removed) {
            for (final type in area.searchEntityTypes) {
              await snapshotDb.customStatement(
                'DELETE FROM search_index WHERE entity_type = ?',
                [type],
              );
            }
          }
        }
      });
    } finally {
      await snapshotDb.customStatement('PRAGMA foreign_keys = ON');
    }
    await snapshotDb.customStatement('VACUUM');
  }

  /// Zählungen je Bereich plus die historischen Kopf-Zähler
  /// (moves/documents) für das Manifest.
  Future<_BackupCounts> _areaCounts(AppDatabase database) async {
    final areas = <String, int>{};
    for (final area in BackupArea.values) {
      var total = 0;
      for (final table in area.tablesParentFirst) {
        total += await _countRows(database, table);
      }
      areas[area.key] = total;
    }
    return _BackupCounts(
      areas: areas,
      moves: await _countRows(database, 'moves'),
      documents: await _countRows(database, 'vault_documents'),
    );
  }

  /// Entschlüsselt ein Backup vollständig und gibt die Vorschau zurück,
  /// ohne irgendetwas zu verändern.
  Future<BackupPreview> previewBackup({
    required List<int> fileBytes,
    required String password,
  }) async {
    final header = readVaultHeader(fileBytes);
    final zipBytes = await unpackVault(
      fileBytes: fileBytes,
      password: password,
      maxSupportedSchemaVersion: db.schemaVersion,
    );
    final entries = extractPayloadZip(zipBytes);
    final manifest = readPayloadManifest(entries);
    final counts = (manifest['counts'] as Map?) ?? const {};
    final areaCountsRaw = (counts['areas'] as Map?) ?? const {};
    final (scope, areas) = _parseScope(manifest);
    return BackupPreview(
      createdAtIso: header.createdAtIso,
      appVersion: header.appVersion,
      schemaVersion: header.schemaVersion,
      moveCount: (counts['moves'] as num?)?.toInt() ?? 0,
      documentCount: (counts['documents'] as num?)?.toInt() ?? 0,
      mediaFileCount: (counts['media_files'] as num?)?.toInt() ?? 0,
      scope: scope,
      areas: areas,
      areaCounts: {
        for (final e in areaCountsRaw.entries)
          e.key.toString(): (e.value as num?)?.toInt() ?? 0,
      },
    );
  }

  /// Liest `scope`/`areas` aus dem Manifest. Alt-Backups ohne diese
  /// Felder sind Voll-Backups (abwärtskompatibel).
  (BackupScope, Set<BackupArea>) _parseScope(Map<String, dynamic> manifest) {
    final scopeRaw = manifest['scope'];
    if (scopeRaw == null) {
      return (BackupScope.full, BackupArea.values.toSet());
    }
    if (scopeRaw == 'full') {
      return (BackupScope.full, BackupArea.values.toSet());
    }
    if (scopeRaw == 'partial') {
      final areasRaw = manifest['areas'];
      final areas = <BackupArea>{};
      if (areasRaw is List) {
        for (final raw in areasRaw) {
          final area = raw is String ? BackupArea.fromKey(raw) : null;
          if (area != null) areas.add(area);
        }
      }
      if (areas.isEmpty) {
        throw VaultCorruptedException(
          'Das Teil-Backup enthält keine gültige Bereichsliste.',
        );
      }
      return (BackupScope.partial, areas);
    }
    throw VaultCorruptedException('Unbekannter Backup-Umfang: $scopeRaw');
  }

  /// Stellt ein Backup wieder her.
  ///
  /// Voll-Backup: wie bisher — [closeDatabase] wird aufgerufen, nachdem
  /// alles geprüft ist und bevor Dateien ausgetauscht werden; die App
  /// muss danach neu gestartet werden (die UI weist darauf hin).
  ///
  /// Teil-Backup: Nur die enthaltenen Bereiche werden in den laufenden
  /// Bestand übernommen (Tabellen in einer Transaktion ersetzen, Medien
  /// des Bereichs ersetzen); [closeDatabase] wird nicht aufgerufen und
  /// kein Neustart ist nötig. Schlägt ein Schritt fehl, bleibt der
  /// Bestand unverändert (die Transaktion wird zurückgerollt).
  Future<void> restoreBackup({
    required List<int> fileBytes,
    required String password,
    required Future<void> Function() closeDatabase,
  }) async {
    final zipBytes = await unpackVault(
      fileBytes: fileBytes,
      password: password,
      maxSupportedSchemaVersion: db.schemaVersion,
    );
    final entries = extractPayloadZip(zipBytes);
    final manifest = readPayloadManifest(entries);
    final backupSchema = (manifest['schema_version'] as num?)?.toInt();
    if (backupSchema == null || backupSchema > db.schemaVersion) {
      throw VaultCorruptedException(
        'Das Backup hat eine unbekannte oder neuere Schema-Version.',
      );
    }
    final dbBytes = entries['database.sqlite'];
    if (dbBytes == null) {
      throw VaultCorruptedException('database.sqlite fehlt im Backup.');
    }
    final (scope, areas) = _parseScope(manifest);
    if (scope == BackupScope.full) {
      await _restoreFull(
        entries: entries,
        dbBytes: dbBytes,
        closeDatabase: closeDatabase,
      );
    } else {
      await _restorePartial(entries: entries, dbBytes: dbBytes, areas: areas);
    }
  }

  Future<void> _restoreFull({
    required Map<String, Uint8List> entries,
    required Uint8List dbBytes,
    required Future<void> Function() closeDatabase,
  }) async {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final staging = Directory(
      p.join(mediaStore.root.path, 'staging', 'restore-$stamp'),
    );
    await staging.create(recursive: true);
    try {
      // 1. DB im Staging prüfen: öffnen + integrity_check + Tabellenprobe.
      final stagedDbFile = File(p.join(staging.path, 'database.sqlite'));
      await stagedDbFile.writeAsBytes(dbBytes, flush: true);
      await _verifyStagedDatabase(stagedDbFile);

      // 2. Medien im Staging ablegen und Pfade erneut prüfen.
      final stagedMedia = Directory(p.join(staging.path, 'media'));
      for (final entry in entries.entries) {
        if (!entry.key.startsWith('media/')) continue;
        validateZipEntryPath(entry.key);
        final target = File(p.join(staging.path, entry.key));
        await target.parent.create(recursive: true);
        await target.writeAsBytes(entry.value, flush: true);
      }

      // 3. Bestand sichern, dann übernehmen.
      await closeDatabase();
      final safetyDir = Directory(
        p.join(mediaStore.root.path, 'backups', 'pre-restore-$stamp'),
      );
      await safetyDir.create(recursive: true);
      final currentDbPath = await appDatabaseFilePath();
      final currentDb = File(currentDbPath);
      if (await currentDb.exists()) {
        await currentDb.copy(p.join(safetyDir.path, 'database.sqlite'));
      }
      final currentMedia = mediaStore.mediaDir;
      if (await currentMedia.exists()) {
        await currentMedia.rename(p.join(safetyDir.path, 'media'));
      }
      await stagedDbFile.copy(currentDbPath);
      if (await stagedMedia.exists()) {
        await stagedMedia.rename(currentMedia.path);
      }
    } finally {
      if (await staging.exists()) {
        await staging.delete(recursive: true);
      }
    }
  }

  Future<void> _restorePartial({
    required Map<String, Uint8List> entries,
    required Uint8List dbBytes,
    required Set<BackupArea> areas,
  }) async {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final staging = Directory(
      p.join(mediaStore.root.path, 'staging', 'restore-partial-$stamp'),
    );
    await staging.create(recursive: true);
    try {
      // 1. DB im Staging prüfen (integrity_check + Tabellenprobe).
      final stagedDbFile = File(p.join(staging.path, 'database.sqlite'));
      await stagedDbFile.writeAsBytes(dbBytes, flush: true);
      await _verifyStagedDatabase(stagedDbFile);

      // 2. Medienpfade des Backups prüfen (Zip-Slip) und die im Backup
      //    enthaltenen Bereichs-Medien bestimmen.
      final backupMedia = <String>{};
      for (final entry in entries.entries) {
        if (!entry.key.startsWith('media/')) continue;
        validateZipEntryPath(entry.key);
        backupMedia.add(entry.key.replaceAll('/', Platform.pathSeparator));
      }

      final stagedDb = AppDatabase(NativeDatabase(stagedDbFile));
      try {
        // 3. Bisherige Medien der betroffenen Bereiche merken — sie
        //    werden ersetzt; alles andere bleibt auf der Platte.
        final existingMedia = (await mediaStore.listMediaRelativePaths())
            .toSet();
        final oldAreaMedia = await referencedMediaPaths(
          db,
          areas,
          available: existingMedia,
        );

        // 4. Neue Medien zuerst atomar schreiben (gleiche Pfade =
        //    gleicher Inhalt laut DB-Hashes; neue Pfade kommen hinzu).
        for (final rel in backupMedia) {
          final bytes = entries[rel.replaceAll(Platform.pathSeparator, '/')];
          if (bytes == null) continue;
          await mediaStore.writeAtomic(rel, bytes);
        }

        // 5. Tabellen der Bereiche in EINER Transaktion ersetzen:
        //    erst Kinder löschen, dann Eltern-vor-Kindern aus dem
        //    Staging einfügen. Fremdschlüssel sind währenddessen aus,
        //    damit bereichsübergreifende Verweise (z. B. Übergabe →
        //    Umzug) das Ersetzen nicht blockieren; danach werden
        //    Verweise auf nicht vorhandene Ziele bereinigt.
        final tablesParentFirst = <String>[
          for (final area in BackupArea.values)
            if (areas.contains(area)) ...area.tablesParentFirst,
        ];
        await db.customStatement('PRAGMA foreign_keys = OFF');
        try {
          await db.transaction(() async {
            for (final table in tablesParentFirst.reversed) {
              await db.customStatement('DELETE FROM "$table"');
            }
            for (final table in tablesParentFirst) {
              await _copyTableRows(from: stagedDb, to: db, table: table);
            }
            // FTS-Index der Bereiche aus dem Backup übernehmen.
            if (await _tableExists(db, 'search_index') &&
                await _tableExists(stagedDb, 'search_index')) {
              final types = <String>[
                for (final area in areas) ...area.searchEntityTypes,
              ];
              for (final type in types) {
                await db.customStatement(
                  'DELETE FROM search_index WHERE entity_type = ?',
                  [type],
                );
              }
              if (types.isNotEmpty) {
                final rows = await stagedDb
                    .customSelect('SELECT * FROM search_index')
                    .get();
                for (final row in rows) {
                  final type = row.data['entity_type'];
                  if (!types.contains(type)) continue;
                  await db.customInsert(
                    'INSERT INTO search_index '
                    '(entity_type, entity_id, title, body) VALUES (?, ?, ?, ?)',
                    variables: [
                      Variable(type),
                      Variable(row.data['entity_id']),
                      Variable(row.data['title']),
                      Variable(row.data['body']),
                    ],
                  );
                }
              }
            }
            await _repairDanglingReferences(db);
          });
        } finally {
          await db.customStatement('PRAGMA foreign_keys = ON');
        }

        // 6. Alte Bereichs-Medien löschen, die das Backup nicht enthält.
        for (final rel in oldAreaMedia.difference(backupMedia)) {
          await mediaStore.deleteFile(rel);
        }
      } finally {
        await stagedDb.close();
      }
    } finally {
      if (await staging.exists()) {
        await staging.delete(recursive: true);
      }
    }
  }

  /// Kopiert alle Zeilen einer Tabelle vom Staging in den Bestand
  /// (nur Spalten, die in beiden Datenbanken existieren).
  Future<void> _copyTableRows({
    required AppDatabase from,
    required AppDatabase to,
    required String table,
  }) async {
    final fromColumns = await _tableColumns(from, table);
    final toColumns = await _tableColumns(to, table);
    final columns = toColumns.where(fromColumns.contains).toList();
    if (columns.isEmpty) return;
    final rows = await from.customSelect('SELECT * FROM "$table"').get();
    if (rows.isEmpty) return;
    final columnList = columns.map((c) => '"$c"').join(', ');
    final placeholders = List.filled(columns.length, '?').join(', ');
    for (final row in rows) {
      await to.customInsert(
        'INSERT INTO "$table" ($columnList) VALUES ($placeholders)',
        variables: [for (final c in columns) Variable(row.data[c])],
      );
    }
  }

  /// Setzt Verweise zurück, deren Ziel durch ein Teil-Restore (oder
  /// eine Teil-Sicherung) nicht (mehr) existiert. Idempotent und nur
  /// für tatsächlich hängende Verweise wirksam.
  Future<void> _repairDanglingReferences(AppDatabase database) async {
    await database.customStatement(
      'UPDATE handovers SET move_id = NULL WHERE move_id IS NOT NULL '
      'AND move_id NOT IN (SELECT id FROM moves)',
    );
    await database.customStatement(
      'UPDATE move_cases SET linked_document_id = NULL '
      'WHERE linked_document_id IS NOT NULL AND linked_document_id '
      'NOT IN (SELECT id FROM vault_documents)',
    );
    await database.customStatement(
      'UPDATE subscriptions SET linked_document_id = NULL '
      'WHERE linked_document_id IS NOT NULL AND linked_document_id '
      'NOT IN (SELECT id FROM vault_documents)',
    );
    await database.customStatement(
      'UPDATE template_documents SET vault_document_id = NULL '
      'WHERE vault_document_id IS NOT NULL AND vault_document_id '
      'NOT IN (SELECT id FROM vault_documents)',
    );
    await database.customStatement(
      'DELETE FROM deposit_documents WHERE deposit_id NOT IN '
      '(SELECT id FROM deposits) OR document_id NOT IN '
      '(SELECT id FROM vault_documents)',
    );
  }

  /// Öffnet die Staging-DB und prüft Integrität + Kern-Tabellen.
  Future<void> _verifyStagedDatabase(File stagedDbFile) async {
    final stagedDb = AppDatabase(NativeDatabase(stagedDbFile));
    try {
      final integrity = await stagedDb
          .customSelect('PRAGMA integrity_check')
          .getSingle();
      final result = integrity.data.values.first?.toString();
      if (result != 'ok') {
        throw VaultCorruptedException(
          'Die Datenbank im Backup ist beschädigt (integrity_check).',
        );
      }
      await stagedDb.customSelect('SELECT COUNT(*) AS c FROM moves').get();
      await stagedDb
          .customSelect('SELECT COUNT(*) AS c FROM vault_documents')
          .get();
    } finally {
      await stagedDb.close();
    }
  }

  Future<int> _pragmaInt(AppDatabase database, String pragma) async {
    final row = await database.customSelect('PRAGMA $pragma').getSingle();
    return (row.data.values.first as num?)?.toInt() ?? 0;
  }

  Future<int> _countRows(AppDatabase database, String table) async {
    final row = await database
        .customSelect('SELECT COUNT(*) AS c FROM "$table"')
        .getSingle();
    return (row.data['c'] as num?)?.toInt() ?? 0;
  }

  Future<bool> _tableExists(AppDatabase database, String table) async {
    final rows = await database
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type IN ('table','view') AND name = ?",
          variables: [Variable.withString(table)],
        )
        .get();
    return rows.isNotEmpty;
  }

  Future<List<String>> _tableColumns(AppDatabase database, String table) async {
    final rows = await database
        .customSelect('PRAGMA table_info("$table")')
        .get();
    return [for (final row in rows) row.data['name'] as String];
  }

  String _two(int v) => v.toString().padLeft(2, '0');
}
