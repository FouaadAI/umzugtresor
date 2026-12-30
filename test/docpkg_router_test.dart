/// Dokument- & Tabellen-Paket (§10.21): ExternalDocumentRouter mit
/// Fake-Kanal — Format-Erkennung, Ablage im Tresor, Herkunfts- und
/// Versions-Metadaten, FTS-Indexierung und sanitisierte Fehler-Codes.
library;

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:umzugtresor/core/database/daos/external_document_dao.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/docs/document_format.dart';
import 'package:umzugtresor/core/external/external_document_channel.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/documents/application/external_document_router.dart';

class _FakeChannel implements ExternalDocumentChannel {
  _FakeChannel(this.files);

  /// uri → (Dateiname, MIME, Bytes) oder ExternalDocumentChannelException.
  final Map<String, Object> files;
  final List<String> writtenBack = [];

  @override
  Future<ExternalDocumentIntent?> takeInitialIntent() async => null;

  @override
  Stream<ExternalDocumentIntent> get intents => const Stream.empty();

  @override
  Future<ExternalDocumentContent> readIntentDocument(
    ExternalDocumentIntent intent,
  ) async {
    final entry = files[intent.uri];
    if (entry == null) {
      throw ExternalDocumentChannelException('not_found');
    }
    if (entry is ExternalDocumentChannelException) throw entry;
    final (name, mime, bytes, canWrite, dir) =
        entry as (String, String, List<int>, bool, Directory);
    final file = File(p.join(dir.path, 'cache-$name'));
    await file.writeAsBytes(bytes);
    return ExternalDocumentContent(
      localPath: file.path,
      displayName: name,
      mimeType: mime,
      sizeBytes: bytes.length,
      canWriteBack: canWrite,
    );
  }

  @override
  Future<void> writeBackToUri({
    required String uri,
    required String localPath,
  }) async {
    writtenBack.add(uri);
  }
}

List<int> _minimalDocx(String paragraphText) {
  final xml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
      '<w:body><w:p><w:r><w:t>$paragraphText</w:t></w:r></w:p></w:body>'
      '</w:document>';
  final archive = Archive()
    ..addFile(ArchiveFile('word/document.xml', xml.length, utf8.encode(xml)));
  return ZipEncoder().encode(archive);
}

void main() {
  group('ExternalDocumentRouter (§10.21)', () {
    late Directory tempDir;
    late AppDatabase db;
    late MediaStore mediaStore;
    late ExternalDocumentDao externalDao;
    late _FakeChannel channel;
    late ExternalDocumentRouter router;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('ut_docpkg_router_');
      db = AppDatabase(NativeDatabase.memory());
      mediaStore = MediaStore(Directory(p.join(tempDir.path, 'media')));
      externalDao = ExternalDocumentDao(db);
      channel = _FakeChannel({});
      router = ExternalDocumentRouter(
        channel: channel,
        vaultDao: VaultDao(db),
        externalDao: externalDao,
        mediaStore: mediaStore,
        searchDao: SearchDao(db),
      );
    });

    tearDown(() async {
      await db.close();
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    void register(
      String uri,
      String name,
      String mime,
      List<int> bytes, {
      bool canWrite = false,
    }) {
      channel.files[uri] = (name, mime, bytes, canWrite, tempDir);
    }

    test('TXT wird abgelegt, erkannt und mit Herkunft vermerkt', () async {
      register('content://x/1', 'notizen.txt', 'text/plain',
          utf8.encode('Hallo Welt'));
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/1',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.isError, isFalse);
      expect(outcome.format, ExternalDocumentFormat.txt);
      final doc = outcome.document!;
      expect(doc.title, 'notizen.txt');
      // Datei liegt im Tresor-Medienordner, Cache-Kopie ist weg.
      expect(File(mediaStore.resolve(doc.filePath!)).existsSync(), isTrue);
      final external = await externalDao.byDocumentId(doc.id);
      expect(external, isNotNull);
      expect(external!.sourceUri, 'content://x/1');
      expect(external.format, 'txt');
      expect(external.currentVersion, 1);
      expect(external.canWriteBack, isFalse);
      final versions = await externalDao.versionsOf(external.id);
      expect(versions.single.origin, 'imported');
      // FTS: über den Text auffindbar.
      final hits = await SearchDao(db).search('Hallo');
      expect(hits.map((h) => h.entityId), contains(doc.id));
    });

    test('CSV wird als CSV erkannt (Endung schlägt generisches text/plain)',
        () async {
      register('content://x/2', 'preise.csv', 'text/plain',
          utf8.encode('a;b\n1;2'));
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/2',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.format, ExternalDocumentFormat.csv);
    });

    test('DOCX wird per Endung erkannt und der Text indexiert', () async {
      register('content://x/3', 'brief.docx', '', _minimalDocx('Mietvertrag'));
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/3',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.format, ExternalDocumentFormat.docx);
      final hits = await SearchDao(db).search('Mietvertrag');
      expect(hits.map((h) => h.entityId), contains(outcome.document!.id));
    });

    test('PDF wird als PDF erkannt (Magic Bytes)', () async {
      register('content://x/4', 'scan.bin', '',
          utf8.encode('%PDF-1.7 fake'));
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/4',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.format, ExternalDocumentFormat.pdf);
    });

    test('Legacy .doc wird ehrlich als legacy geführt', () async {
      register('content://x/5', 'alt.doc', 'application/msword',
          [0xD0, 0xCF, 0x11, 0xE0, 1, 2, 3, 4]);
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/5',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.format, ExternalDocumentFormat.legacy);
    });

    test('Kanal-Fehler werden als feste Codes durchgereicht', () async {
      channel.files['content://x/big'] =
          ExternalDocumentChannelException('too_large');
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/big',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.isError, isTrue);
      expect(outcome.errorCode, 'too_large');
      expect(await db.select(db.vaultDocuments).get(), isEmpty);
    });

    test('Unbekannte URI → not_found, keine Ablage', () async {
      final outcome = await router.handleIntent(
        const ExternalDocumentIntent(
          uri: 'content://x/missing',
          action: 'android.intent.action.VIEW',
        ),
      );
      expect(outcome.errorCode, 'not_found');
      expect(await db.select(db.vaultDocuments).get(), isEmpty);
    });
  });
}
