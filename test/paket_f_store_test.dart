/// Paket F: Tests der [UtdocStore]-Implementierung auf VaultDao,
/// MediaStore und Suchindex (In-Memory-DB + Temp-Verzeichnis).
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/vault/application/utdoc_store.dart';

void main() {
  late AppDatabase db;
  late VaultDao dao;
  late SearchDao searchDao;
  late Directory tempDir;
  late MediaStore mediaStore;
  late VaultUtdocStore store;

  RichDocument sampleDoc(String title) => RichDocument(
    title: title,
    blocks: [
      const TextBlock(text: 'Inhalt eins', attributes: {'header': 1}),
      TableBlock(
        rows: const [
          [TableCell(text: 'A', header: true)],
          [TableCell(text: 'B')],
        ],
      ),
    ],
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    dao = VaultDao(db);
    searchDao = SearchDao(db);
    tempDir = await Directory.systemTemp.createTemp('utdoc_store_test');
    mediaStore = MediaStore(tempDir);
    await mediaStore.ensureDirs();
    store = VaultUtdocStore(
      dao: dao,
      mediaStore: mediaStore,
      searchDao: searchDao,
    );
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  test('Neues Dokument: Datei, Datensatz und Suchindex stimmen', () async {
    final doc = sampleDoc('Protokoll A');
    final ref = await store.save(doc);

    expect(ref.relativePath, endsWith('.utdoc'));
    expect(ref.title, 'Protokoll A');
    expect(await mediaStore.exists(ref.relativePath), isTrue);

    final row = await dao.getDocument(ref.vaultDocumentId);
    expect(row, isNotNull);
    expect(row!.mimeType, utdocMimeType);
    expect(row.fileSizeBytes, greaterThan(0));
    expect(row.fileSha256, hasLength(64));
    expect(row.ocrText, contains('Inhalt eins'));

    final hits = await searchDao.search('Inhalt');
    expect(
      hits.where((h) => h.entityId == ref.vaultDocumentId),
      isNotEmpty,
    );

    final loaded = await store.load(ref.vaultDocumentId);
    expect(loaded, doc);
  });

  test('Überschreiben erhält ID und Pfad, ersetzt Inhalt', () async {
    final first = await store.save(sampleDoc('Version 1'));
    final updated = RichDocument(
      title: 'Version 2',
      blocks: const [TextBlock(text: 'Ganz neuer Inhalt')],
    );
    final second = await store.save(
      updated,
      vaultDocumentId: first.vaultDocumentId,
    );
    expect(second.vaultDocumentId, first.vaultDocumentId);
    expect(second.relativePath, first.relativePath);
    expect(await store.load(first.vaultDocumentId), updated);
    final row = await dao.getDocument(first.vaultDocumentId);
    expect(row!.title, 'Version 2');
  });

  test('refFor / exists / loadByRelativePath', () async {
    final ref = await store.save(sampleDoc('Referenz'));
    expect(await store.refFor(ref.vaultDocumentId), ref);
    expect(await store.exists(ref.vaultDocumentId), isTrue);
    expect(
      await store.loadByRelativePath(ref.relativePath),
      sampleDoc('Referenz'),
    );
    expect(await store.refFor('gibt-es-nicht'), isNull);
    expect(await store.load('gibt-es-nicht'), isNull);
  });

  test('Löschen entfernt Datei, Datensatz und Indexeintrag', () async {
    final ref = await store.save(sampleDoc('Weg damit'));
    expect(await store.delete(ref.vaultDocumentId), isTrue);
    expect(await mediaStore.exists(ref.relativePath), isFalse);
    expect(await dao.getDocument(ref.vaultDocumentId), isNull);
    expect(await store.load(ref.vaultDocumentId), isNull);
    final hits = await searchDao.search('Inhalt');
    expect(hits.where((h) => h.entityId == ref.vaultDocumentId), isEmpty);
    expect(await store.delete(ref.vaultDocumentId), isFalse);
  });

  test('Fremde Dokumente (PDF) werden nicht als utdoc behandelt', () async {
    final row = await dao.addDocument(
      title: 'Rechnung.pdf',
      filePath: 'media/rechnung.pdf',
      mimeType: 'application/pdf',
      fileSizeBytes: 10,
    );
    expect(await store.load(row.id), isNull);
    expect(await store.refFor(row.id), isNull);
    expect(await store.delete(row.id), isFalse);
    // Der PDF-Datensatz bleibt unangetastet.
    expect(await dao.getDocument(row.id), isNotNull);
    await expectLater(
      store.save(sampleDoc('X'), vaultDocumentId: row.id),
      throwsStateError,
    );
  });

  test('Leerer Titel wird mit Standardtitel gespeichert', () async {
    final ref = await store.save(
      RichDocument(title: '  ', blocks: const [TextBlock(text: 'x')]),
    );
    expect(ref.title, 'Neues Dokument');
  });
}
