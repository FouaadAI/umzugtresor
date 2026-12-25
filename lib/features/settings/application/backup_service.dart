/// Backup/Restore als verschlüsseltes `.utvault` (Spezifikation §8).
/// Restore ist atomar: Erst wird alles in einem Staging-Verzeichnis
/// geprüft (Version, GCM-Tag, Hashes, Zip-Slip, DB-Integritätscheck),
/// dann der Bestand gesichert und erst danach übernommen. Bei jedem
/// Fehler bleibt der Bestand unverändert.
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

import '../../../core/crypto/vault_archive.dart';
import '../../../core/crypto/vault_packer.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_connection.dart';
import '../../../core/media/media_store.dart';

/// App-Version für das Backup-Manifest (mit pubspec synchron halten).
const String backupAppVersion = '1.0.0';

/// Vorschau auf ein Backup, bevor der Restore startet.
class BackupPreview {
  const BackupPreview({
    required this.createdAtIso,
    required this.appVersion,
    required this.schemaVersion,
    required this.moveCount,
    required this.documentCount,
    required this.mediaFileCount,
  });

  final String createdAtIso;
  final String appVersion;
  final int schemaVersion;
  final int moveCount;
  final int documentCount;
  final int mediaFileCount;
}

class BackupService {
  BackupService({required this.db, required this.mediaStore});

  final AppDatabase db;
  final MediaStore mediaStore;

  /// Erstellt ein verschlüsseltes Backup und gibt die Datei im
  /// exports-Ordner zurück (Export danach über SAF/Share durch die UI).
  Future<File> createBackup({required String password}) async {
    final stamp = DateTime.now();
    final fileName =
        'umzugtresor-backup-${stamp.year}${_two(stamp.month)}${_two(stamp.day)}'
        '-${_two(stamp.hour)}${_two(stamp.minute)}.utvault';
    await mediaStore.ensureDirs();
    final staging = Directory(
        p.join(mediaStore.root.path, 'staging', 'backup-${stamp.millisecondsSinceEpoch}'));
    await staging.create(recursive: true);
    try {
      // Konsistenter DB-Snapshot per VACUUM INTO (keine Live-Datei kopieren).
      final snapshotPath = p.join(staging.path, 'database.sqlite');
      await createDatabaseSnapshot(db, snapshotPath);
      final snapshotBytes = await File(snapshotPath).readAsBytes();

      final entries = <String, List<int>>{};
      entries['database.sqlite'] = snapshotBytes;

      var moveCount = 0;
      var documentCount = 0;
      final moves = await db.select(db.moves).get();
      moveCount = moves.length;
      final docs = await db.select(db.vaultDocuments).get();
      documentCount = docs.length;

      final mediaPaths = await mediaStore.listMediaRelativePaths();
      for (final rel in mediaPaths) {
        entries[rel.replaceAll(Platform.pathSeparator, '/')] =
            await mediaStore.readBytes(rel);
      }

      final manifest = <String, Object?>{
        'schema_version': db.schemaVersion,
        'app_version': backupAppVersion,
        'created_at': stamp.toUtc().toIso8601String(),
        'counts': <String, Object?>{
          'moves': moveCount,
          'documents': documentCount,
          'media_files': mediaPaths.length,
        },
      };
      entries['manifest.json'] = utf8.encode(jsonEncode(manifest));

      final zipBytes = buildPayloadZip(entries);
      final vaultBytes = await packVault(
        password: password,
        zipPayload: zipBytes,
        schemaVersion: db.schemaVersion,
        appVersion: backupAppVersion,
        createdAt: stamp,
      );
      final target =
          File(p.join(mediaStore.exportsDir.path, fileName));
      await target.writeAsBytes(vaultBytes, flush: true);
      return target;
    } finally {
      if (await staging.exists()) {
        await staging.delete(recursive: true);
      }
    }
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
    return BackupPreview(
      createdAtIso: header.createdAtIso,
      appVersion: header.appVersion,
      schemaVersion: header.schemaVersion,
      moveCount: (counts['moves'] as num?)?.toInt() ?? 0,
      documentCount: (counts['documents'] as num?)?.toInt() ?? 0,
      mediaFileCount: (counts['media_files'] as num?)?.toInt() ?? 0,
    );
  }

  /// Stellt ein Backup wieder her. [closeDatabase] wird aufgerufen, nachdem
  /// alles geprüft ist und bevor Dateien ausgetauscht werden — die App muss
  /// danach neu gestartet werden (die UI weist darauf hin).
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
          'Das Backup hat eine unbekannte oder neuere Schema-Version.');
    }
    final dbBytes = entries['database.sqlite'];
    if (dbBytes == null) {
      throw VaultCorruptedException('database.sqlite fehlt im Backup.');
    }

    final stamp = DateTime.now().millisecondsSinceEpoch;
    final staging =
        Directory(p.join(mediaStore.root.path, 'staging', 'restore-$stamp'));
    await staging.create(recursive: true);
    try {
      // 1. DB im Staging prüfen: öffnen + integrity_check + Tabellenprobe.
      final stagedDbFile = File(p.join(staging.path, 'database.sqlite'));
      await stagedDbFile.writeAsBytes(dbBytes, flush: true);
      final stagedDb = AppDatabase(NativeDatabase(stagedDbFile));
      try {
        final integrity = await stagedDb
            .customSelect('PRAGMA integrity_check')
            .getSingle();
        final result = integrity.data.values.first?.toString();
        if (result != 'ok') {
          throw VaultCorruptedException(
              'Die Datenbank im Backup ist beschädigt (integrity_check).');
        }
        await stagedDb.customSelect('SELECT COUNT(*) AS c FROM moves').get();
        await stagedDb
            .customSelect('SELECT COUNT(*) AS c FROM vault_documents')
            .get();
      } finally {
        await stagedDb.close();
      }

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
      final safetyDir = Directory(p.join(
          mediaStore.root.path, 'backups', 'pre-restore-$stamp'));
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

  String _two(int v) => v.toString().padLeft(2, '0');
}
