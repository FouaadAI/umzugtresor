/// Paket 4 Teil A: Backup-Wizard-Logik, Teil-Backups je Bereich,
/// Manifest-Kennzeichnung (full/partial), Abwärtskompatibilität
/// (Manifest ohne scope = full) und Sicherheits-Backup.
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:umzugtresor/core/crypto/vault_archive.dart';
import 'package:umzugtresor/core/crypto/vault_packer.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/database/database_connection.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/core/update/app_version.dart';
import 'package:umzugtresor/features/settings/application/backup_service.dart';

const _pw = 'test-passwort-123';

void main() {
  late Directory tmp;
  late AppDatabase db;
  late MediaStore mediaStore;
  late BackupService service;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('paket4_backup_');
    db = AppDatabase(NativeDatabase(File(p.join(tmp.path, 'app.sqlite'))));
    mediaStore = MediaStore(Directory(p.join(tmp.path, 'root')));
    await mediaStore.ensureDirs();
    service = BackupService(db: db, mediaStore: mediaStore);
  });

  tearDown(() async {
    await db.close();
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  Future<void> sql(String statement, [List<Object?> args = const []]) =>
      db.customStatement(statement, args);

  Future<int> countWhere(String sqlText) async {
    final row = await db.customSelect(sqlText).getSingle();
    return (row.data.values.first as num).toInt();
  }

  /// Legt in jedem Bereich je einen erkennbaren Datensatz + Medien an.
  Future<void> seedAll() async {
    await sql(
      "INSERT INTO moves (id, title, created_at, updated_at) VALUES ('move-1', 'Umzug A', 1, 1)",
    );
    await sql(
      "INSERT INTO boxes (id, move_id, box_number, label, qr_payload, created_at, updated_at) VALUES ('box-1', 'move-1', 1, 'Küche', 'UT1:box-1:1', 1, 1)",
    );
    await sql(
      "INSERT INTO box_items (id, box_id, name, photo_path, created_at, updated_at) VALUES ('item-1', 'box-1', 'Teller', 'media/item-1.jpg', 1, 1)",
    );
    await sql(
      "INSERT INTO handovers (id, type, handover_date, tenant_sig_path, created_at, updated_at) VALUES ('ho-1', 'move_in', 1, 'media/sig-1.svg', 1, 1)",
    );
    await sql(
      "INSERT INTO vault_documents (id, title, file_path, created_at, updated_at) VALUES ('doc-1', 'Vertrag', 'media/doc-1.pdf', 1, 1)",
    );
    await sql(
      "INSERT INTO app_settings (key, value) VALUES ('theme_mode', 'dark')",
    );
    await mediaStore.writeAtomic('media/item-1.jpg', [1, 2, 3]);
    await mediaStore.writeAtomic('media/thumbs/item-1.jpg', [9, 9]);
    await mediaStore.writeAtomic('media/doc-1.pdf', [4, 5, 6]);
    await mediaStore.writeAtomic('media/sig-1.svg', [7, 8]);
  }

  test('Schätzung: reine Funktion mit Container-Puffer und 2 % Overhead', () {
    expect(
      estimateBackupBytes(databaseBytes: 1000, mediaBytes: 2000),
      3000 + 4096 + 60,
    );
    expect(estimateBackupBytes(databaseBytes: 0, mediaBytes: 0), 4096);
    expect(
      estimateBackupBytes(databaseBytes: 5000, mediaBytes: 0),
      greaterThan(5000),
    );
  });

  test('Übersicht: echte Zählungen und Größen je Bereich', () async {
    await seedAll();
    final overview = await service.overview();
    expect(overview.appVersion, appVersionName);
    expect(overview.schemaVersion, 6);
    expect(overview.databaseBytes, greaterThan(0));
    final move = overview.areaOverview(BackupArea.move);
    expect(move.recordCount, 3); // move + box + item
    expect(move.mediaFileCount, 2); // Foto + Thumbnail
    expect(move.mediaBytes, 3 + 2);
    final vault = overview.areaOverview(BackupArea.vault);
    expect(vault.recordCount, 1);
    expect(vault.mediaBytes, 3);
    expect(overview.areaOverview(BackupArea.settings).recordCount, 1);
    expect(
      overview.estimatedBytesFor({BackupArea.move}),
      estimateBackupBytes(
        databaseBytes: overview.databaseBytes,
        mediaBytes: move.mediaBytes,
      ),
    );
    // Freier Speicher ist per dart:io nicht ermittelbar -> ehrlich null.
    expect(await service.availableStagingSpaceBytes(), isNull);
  });

  test('Manifest: Voll-Backup ist scope=full mit allen Bereichen', () async {
    await seedAll();
    final file = await service.createBackup(password: _pw);
    expect(file.path, isNot(contains('teil')));
    final preview = await service.previewBackup(
      fileBytes: await file.readAsBytes(),
      password: _pw,
    );
    expect(preview.scope, BackupScope.full);
    expect(preview.isPartial, isFalse);
    expect(preview.areas, BackupArea.values.toSet());
    expect(preview.moveCount, 1);
    expect(preview.documentCount, 1);
    expect(preview.mediaFileCount, 4);
    expect(preview.areaCounts['move'], 3);
    expect(preview.areaCounts['vault'], 1);
  });

  test('Manifest: Teil-Backup ist scope=partial mit Bereichsliste', () async {
    await seedAll();
    final file = await service.createBackup(
      password: _pw,
      areas: {BackupArea.move},
    );
    expect(file.path, contains('teil'));
    final preview = await service.previewBackup(
      fileBytes: await file.readAsBytes(),
      password: _pw,
    );
    expect(preview.scope, BackupScope.partial);
    expect(preview.areas, {BackupArea.move});
    expect(preview.areaCounts['move'], 3);
    expect(preview.areaCounts['vault'], 0);
    expect(preview.areaCounts['handover'], 0);
    // Nur Umzug-Medien (Foto + Thumbnail), keine Tresor-/Übergabe-Dateien.
    expect(preview.mediaFileCount, 2);
    expect(preview.documentCount, 0);
  });

  test('Abwärtskompatibilität: Manifest ohne scope gilt als full', () async {
    await seedAll();
    final snapshotPath = p.join(tmp.path, 'snap.sqlite');
    await createDatabaseSnapshot(db, snapshotPath);
    final entries = <String, List<int>>{
      'database.sqlite': await File(snapshotPath).readAsBytes(),
      'manifest.json': utf8.encode(
        jsonEncode({
          'schema_version': 5,
          'app_version': appVersionName,
          'created_at': DateTime.now().toUtc().toIso8601String(),
          'counts': {'moves': 1, 'documents': 1, 'media_files': 0},
        }),
      ),
    };
    final vaultBytes = await packVault(
      password: _pw,
      zipPayload: buildPayloadZip(entries),
      schemaVersion: 5,
      appVersion: appVersionName,
    );
    final preview = await service.previewBackup(
      fileBytes: vaultBytes,
      password: _pw,
    );
    expect(preview.scope, BackupScope.full);
    expect(preview.areas, BackupArea.values.toSet());
    expect(preview.areaCounts, isEmpty);
  });

  test('Sicherheits-Backup: Voll-Backup mit sicherheit-Marker', () async {
    await seedAll();
    final file = await service.createSafetyBackup(password: _pw);
    expect(file.path, contains('sicherheit'));
    final preview = await service.previewBackup(
      fileBytes: await file.readAsBytes(),
      password: _pw,
    );
    expect(preview.scope, BackupScope.full);
  });

  // Roundtrip je Bereich: Teil-Backup nur Bereich X -> Bestand in X
  // ändern (löschen + neu anlegen) und einen anderen Bereich ändern ->
  // Restore -> X ist wie gesichert, der andere Bereich bleibt geändert.
  for (final area in BackupArea.values) {
    test('Roundtrip Teil-Backup: nur Bereich ${area.key} wird ersetzt', () async {
      await seedAll();
      final file = await service.createBackup(password: _pw, areas: {area});
      final bytes = await file.readAsBytes();

      // Zielbereich verändern: Original löschen, neuen Datensatz anlegen.
      switch (area) {
        case BackupArea.move:
          await sql('DELETE FROM box_items');
          await sql('DELETE FROM boxes');
          await sql('DELETE FROM moves');
          await sql(
            "INSERT INTO moves (id, title, created_at, updated_at) VALUES ('move-neu', 'Neu', 2, 2)",
          );
          await sql(
            "INSERT INTO boxes (id, move_id, box_number, label, qr_payload, created_at, updated_at) VALUES ('box-neu', 'move-neu', 1, 'Neu', 'UT1:box-neu:1', 2, 2)",
          );
          await sql(
            "INSERT INTO box_items (id, box_id, name, photo_path, created_at, updated_at) VALUES ('item-neu', 'box-neu', 'Neu', 'media/item-neu.jpg', 2, 2)",
          );
          await mediaStore.writeAtomic('media/item-neu.jpg', [42]);
          await File(mediaStore.resolve('media/item-1.jpg')).delete();
        case BackupArea.handover:
          await sql('DELETE FROM handovers');
          await sql(
            "INSERT INTO handovers (id, type, handover_date, created_at, updated_at) VALUES ('ho-neu', 'move_out', 2, 2, 2)",
          );
          await File(mediaStore.resolve('media/sig-1.svg')).delete();
        case BackupArea.vault:
          await sql('DELETE FROM vault_documents');
          await sql(
            "INSERT INTO vault_documents (id, title, created_at, updated_at) VALUES ('doc-neu', 'Neu', 2, 2)",
          );
          await File(mediaStore.resolve('media/doc-1.pdf')).delete();
        case BackupArea.settings:
          await sql('DELETE FROM app_settings');
          await sql(
            "INSERT INTO app_settings (key, value) VALUES ('sprache', 'ar')",
          );
      }

      // Anderen Bereich verändern (muss vom Restore unberührt bleiben).
      if (area != BackupArea.vault) {
        await sql(
          "INSERT INTO vault_documents (id, title, created_at, updated_at) VALUES ('doc-extra', 'Extra', 3, 3)",
        );
      } else {
        await sql(
          "INSERT INTO moves (id, title, created_at, updated_at) VALUES ('move-extra', 'Extra', 3, 3)",
        );
      }

      await service.restoreBackup(
        fileBytes: bytes,
        password: _pw,
        closeDatabase: () async {},
      );

      // Zielbereich ist wieder wie gesichert.
      switch (area) {
        case BackupArea.move:
          expect(
            await countWhere("SELECT COUNT(*) FROM moves WHERE id = 'move-1'"),
            1,
          );
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM moves WHERE id = 'move-neu'",
            ),
            0,
          );
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM box_items WHERE id = 'item-1'",
            ),
            1,
          );
          // Medien des Bereichs wieder da, neue Bereichs-Medien entfernt.
          expect(
            await File(mediaStore.resolve('media/item-1.jpg')).exists(),
            isTrue,
          );
          expect(
            await File(mediaStore.resolve('media/item-1.jpg')).readAsBytes(),
            [1, 2, 3],
          );
          expect(
            await File(mediaStore.resolve('media/item-neu.jpg')).exists(),
            isFalse,
          );
        case BackupArea.handover:
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM handovers WHERE id = 'ho-1'",
            ),
            1,
          );
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM handovers WHERE id = 'ho-neu'",
            ),
            0,
          );
          expect(
            await File(mediaStore.resolve('media/sig-1.svg')).exists(),
            isTrue,
          );
        case BackupArea.vault:
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM vault_documents WHERE id = 'doc-1'",
            ),
            1,
          );
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM vault_documents WHERE id = 'doc-neu'",
            ),
            0,
          );
          expect(
            await File(mediaStore.resolve('media/doc-1.pdf')).exists(),
            isTrue,
          );
        case BackupArea.settings:
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM app_settings WHERE key = 'theme_mode' AND value = 'dark'",
            ),
            1,
          );
          expect(
            await countWhere(
              "SELECT COUNT(*) FROM app_settings WHERE key = 'sprache'",
            ),
            0,
          );
      }

      // Anderer Bereich unverändert (Extra-Datensatz noch da, und die
      // übrigen Originale der nicht gewählten Bereiche auch).
      if (area != BackupArea.vault) {
        expect(
          await countWhere(
            "SELECT COUNT(*) FROM vault_documents WHERE id = 'doc-extra'",
          ),
          1,
        );
        expect(
          await countWhere(
            "SELECT COUNT(*) FROM vault_documents WHERE id = 'doc-1'",
          ),
          1,
        );
      } else {
        expect(
          await countWhere(
            "SELECT COUNT(*) FROM moves WHERE id = 'move-extra'",
          ),
          1,
        );
        expect(
          await countWhere("SELECT COUNT(*) FROM moves WHERE id = 'move-1'"),
          1,
        );
      }
      if (area != BackupArea.handover) {
        expect(
          await countWhere("SELECT COUNT(*) FROM handovers WHERE id = 'ho-1'"),
          1,
        );
      }
      if (area != BackupArea.settings) {
        expect(
          await countWhere(
            "SELECT COUNT(*) FROM app_settings WHERE key = 'theme_mode'",
          ),
          1,
        );
      }
    });
  }

  test('Teil-Restore mit falschem Passwort verändert nichts', () async {
    await seedAll();
    final file = await service.createBackup(
      password: _pw,
      areas: {BackupArea.move},
    );
    final bytes = await file.readAsBytes();
    await sql('DELETE FROM box_items');
    await sql('DELETE FROM boxes');
    await sql('DELETE FROM moves');
    await expectLater(
      service.restoreBackup(
        fileBytes: bytes,
        password: 'falsches-passwort',
        closeDatabase: () async {},
      ),
      throwsA(isA<VaultAuthenticationException>()),
    );
    expect(await countWhere('SELECT COUNT(*) FROM moves'), 0);
    expect(await countWhere('SELECT COUNT(*) FROM vault_documents'), 1);
  });
}
