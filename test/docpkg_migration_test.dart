/// Dokument- & Tabellen-Paket (§10.21): Migration v5 → v6.
/// Die Migration darf ausschließlich die beiden neuen Tabellen
/// `external_documents` / `external_document_versions` ergänzen
/// (additiv, guard-gesichert/idempotent); Bestandsdaten und die
/// Übergabe-Hash-Kette bleiben unberührt.
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:umzugtresor/core/database/daos/external_document_dao.dart';
import 'package:umzugtresor/core/database/database.dart';

void main() {
  group('Migration v5 -> v6 (§10.21)', () {
    test('erhält Bestandsdaten und ergänzt die neuen Tabellen', () async {
      final dir = await Directory.systemTemp.createTemp('ut_migration_v5_');
      addTearDown(() async {
        if (await dir.exists()) await dir.delete(recursive: true);
      });
      final file = File(p.join(dir.path, 'v5.db'));
      final db = AppDatabase(
        NativeDatabase(file, setup: _createV5Fixture),
      );
      addTearDown(db.close);

      expect(db.schemaVersion, 6);

      // Bestandsdokument ist unverändert lesbar.
      final docs = await db.select(db.vaultDocuments).get();
      expect(docs.length, 1);
      expect(docs.first.title, 'Bestandsvertrag');

      // Neue Tabellen existieren und sind sofort nutzbar.
      final tables = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final names = tables.map((r) => r.read<String>('name')).toSet();
      expect(names, contains('external_documents'));
      expect(names, contains('external_document_versions'));
      expect(await db.select(db.externalDocuments).get(), isEmpty);
      expect(await db.select(db.externalDocumentVersions).get(), isEmpty);

      // DAO-Roundtrip auf der migrierten DB.
      final dao = ExternalDocumentDao(db);
      final row = await dao.recordImport(
        documentId: 'd1',
        sourceUri: 'content://example/doc',
        displayName: 'vertrag.docx',
        mimeType:
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        format: 'docx',
        sizeBytes: 42,
        sha256: 'abc',
        canWriteBack: true,
      );
      expect(row.currentVersion, 1);
      final versions = await dao.versionsOf(row.id);
      expect(versions.length, 1);
      expect(versions.single.origin, 'imported');
    });

    test('Guard: bereits vorhandene Tabellen werden nicht erneut angelegt',
        () async {
      final dir = await Directory.systemTemp.createTemp('ut_migration_v6g_');
      addTearDown(() async {
        if (await dir.exists()) await dir.delete(recursive: true);
      });
      final file = File(p.join(dir.path, 'v5partial.db'));
      final db = AppDatabase(
        NativeDatabase(file, setup: _createV5FixtureWithExternalTables),
      );
      addTearDown(db.close);

      // Öffnen darf trotz vorhandener Tabellen nicht fehlschlagen.
      final tables = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final names = tables.map((r) => r.read<String>('name')).toList();
      expect(names.where((n) => n == 'external_documents').length, 1);
      expect(
          names.where((n) => n == 'external_document_versions').length, 1);
      final docs = await db.select(db.vaultDocuments).get();
      expect(docs.single.title, 'Bestandsvertrag');
    });

    test('FK-Cascade: Dokument löschen entfernt Herkunft + Versionen',
        () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.into(db.vaultDocuments).insert(VaultDocumentsCompanion.insert(
            id: 'd1',
            title: 'Extern',
            createdAt: now,
            updatedAt: now,
          ));
      final dao = ExternalDocumentDao(db);
      await dao.recordImport(
        documentId: 'd1',
        sourceUri: 'content://example/x',
        displayName: 'x.txt',
        mimeType: 'text/plain',
        format: 'txt',
        sizeBytes: 3,
        sha256: 's',
        canWriteBack: false,
      );
      await (db.delete(db.vaultDocuments)
            ..where((t) => t.id.equals('d1')))
          .go();
      expect(await db.select(db.externalDocuments).get(), isEmpty);
      expect(await db.select(db.externalDocumentVersions).get(), isEmpty);
    });
  });
}

/// v5-Schema der Bestandstabelle vault_documents (inkl. der in v5
/// ergänzten Garantie-Spalten) + ein Bestandsdatensatz,
/// user_version = 5.
void _createV5Fixture(dynamic rawDb) {
  final db = rawDb as dynamic;
  db.execute('''
CREATE TABLE vault_documents (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'other',
  file_path TEXT NULL,
  file_sha256 TEXT NULL,
  mime_type TEXT NOT NULL DEFAULT '',
  file_size_bytes INTEGER NOT NULL DEFAULT 0,
  is_encrypted INTEGER NOT NULL DEFAULT 0,
  ocr_text TEXT NULL,
  status TEXT NOT NULL DEFAULT 'active',
  cancelled_at INTEGER NULL,
  contract_end_date INTEGER NULL,
  notice_period_days INTEGER NULL,
  notice_period_unit TEXT NOT NULL DEFAULT 'days',
  warranty_until INTEGER NULL,
  guarantee_until INTEGER NULL,
  reminder_enabled INTEGER NOT NULL DEFAULT 0,
  notes TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)''');
  db.execute(
      'INSERT INTO vault_documents (id, title, created_at, updated_at) '
      "VALUES ('d1', 'Bestandsvertrag', 1, 1)");
  db.execute('PRAGMA user_version = 5');
}

/// Wie [_createV5Fixture], aber die v6-Tabellen existieren bereits
/// (Teilzustand, z. B. nach abgebrochenem früheren Lauf) — die
/// Migration muss das per Guard überstehen.
void _createV5FixtureWithExternalTables(dynamic rawDb) {
  _createV5Fixture(rawDb);
  final db = rawDb as dynamic;
  db.execute('''
CREATE TABLE external_documents (
  id TEXT NOT NULL PRIMARY KEY,
  document_id TEXT NOT NULL REFERENCES vault_documents(id) ON DELETE CASCADE,
  source_uri TEXT NOT NULL DEFAULT '',
  display_name TEXT NOT NULL DEFAULT '',
  mime_type TEXT NOT NULL DEFAULT '',
  format TEXT NOT NULL DEFAULT 'other',
  size_bytes INTEGER NOT NULL DEFAULT 0,
  sha256 TEXT NOT NULL DEFAULT '',
  can_write_back INTEGER NOT NULL DEFAULT 0,
  current_version INTEGER NOT NULL DEFAULT 1,
  imported_at INTEGER NOT NULL,
  last_edited_at INTEGER NULL
)''');
  db.execute('''
CREATE TABLE external_document_versions (
  id TEXT NOT NULL PRIMARY KEY,
  external_document_id TEXT NOT NULL REFERENCES external_documents(id) ON DELETE CASCADE,
  version INTEGER NOT NULL,
  origin TEXT NOT NULL DEFAULT 'imported',
  sha256 TEXT NOT NULL DEFAULT '',
  size_bytes INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL
)''');
}
