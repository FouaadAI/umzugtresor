/// Paket F: Widget-Test des Rich-Text-Editors.
///
/// Fährt den echten Screen (Anlegen-Modus): Text eingeben, Tabelle
/// über die Werkzeugleiste einfügen und Zellen füllen, speichern —
/// danach wird die Viewer-Route angesteuert und der Store hat das
/// Dokument mit Text und Tabelle erhalten.
///
/// Der Store ist hier ein speicherbasierter Fake am Port
/// ([UtdocStore]): Der echte VaultUtdocStore schreibt Dateien über
/// den MediaStore — echtes Datei-IO vollendet in der
/// Fake-Async-Zone eines Widget-Tests nicht (bekannte
/// Testumgebungs-Grenze, kein App-Verhalten). Die echte
/// Speicher-Kette (Controller-Delta → RichDocument → VaultUtdocStore
/// → Tresor-Datei + DB + Suche) beweist der reine Test
/// `paket_f_save_chain_test.dart` in der echten Ereignisschleife,
/// die Ablage-Details zusätzlich `paket_f_store_test.dart`.
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill_test/flutter_quill_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'test_wrap.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:umzugtresor/app/providers.dart';
import 'package:umzugtresor/core/contracts/editor/editor_ports.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/vault/presentation/rich_editor_screen.dart';

/// Speicherbasierter [UtdocStore] ohne Datei-IO (siehe Dateikopf).
class FakeUtdocStore implements UtdocStore {
  final Map<String, RichDocument> documents = {};
  RichDocument? lastSaved;
  var _counter = 0;

  @override
  Future<UtdocRef> save(RichDocument document,
      {String? vaultDocumentId}) async {
    final id = vaultDocumentId ?? 'fake-doc-${++_counter}';
    documents[id] = document;
    lastSaved = document;
    return UtdocRef(
      vaultDocumentId: id,
      relativePath: 'media/$id.utdoc',
      title: document.title,
    );
  }

  @override
  Future<RichDocument?> load(String vaultDocumentId) async =>
      documents[vaultDocumentId];

  @override
  Future<RichDocument> loadByRelativePath(String relativePath) async {
    final id = relativePath.split('/').last.split('.').first;
    final document = documents[id];
    if (document == null) {
      throw StateError('Kein Dokument unter $relativePath.');
    }
    return document;
  }

  @override
  Future<UtdocRef?> refFor(String vaultDocumentId) async {
    final document = documents[vaultDocumentId];
    if (document == null) return null;
    return UtdocRef(
      vaultDocumentId: vaultDocumentId,
      relativePath: 'media/$vaultDocumentId.utdoc',
      title: document.title,
    );
  }

  @override
  Future<bool> exists(String vaultDocumentId) async =>
      documents.containsKey(vaultDocumentId);

  @override
  Future<bool> delete(String vaultDocumentId) async =>
      documents.remove(vaultDocumentId) != null;
}

void main() {
  late FakeUtdocStore store;
  late AppDatabase db;
  late Directory tempDir;
  late MediaStore mediaStore;

  setUp(() async {
    store = FakeUtdocStore();
    // Der Screen liest im Aufbau den mediaStoreProvider (Bild-
    // Embeds) und der Export-Port den databaseProvider — beide
    // wie in der App mit echten, hier temporären Instanzen
    // überschreiben (Anlegen in setUp = echte Ereignisschleife).
    db = AppDatabase(NativeDatabase.memory());
    tempDir = await Directory.systemTemp.createTemp('utdoc_editor_test');
    mediaStore = MediaStore(tempDir);
    await mediaStore.ensureDirs();
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  GoRouter buildRouter() {
    return GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const RichEditorScreen(),
        ),
        GoRoute(
          path: '/vault/doc/:id/view',
          builder: (context, state) => Scaffold(
            body: Text('VIEW ${state.pathParameters['id']}'),
          ),
        ),
      ],
    );
  }

  testWidgets('Anlegen: Text + Tabelle eingeben und speichern',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          utdocStoreProvider.overrideWithValue(store),
          databaseProvider.overrideWithValue(db),
          mediaStoreProvider.overrideWithValue(mediaStore),
        ],
        child: MaterialApp.router(
          locale: const Locale('de'),
          supportedLocales: kTestSupportedLocales,
          localizationsDelegates: kTestLocalizationDelegates,
          routerConfig: buildRouter(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Editor und Werkzeugleiste sind da.
    expect(find.byType(QuillEditor), findsOneWidget);
    expect(find.byType(QuillSimpleToolbar), findsOneWidget);
    expect(find.byTooltip('Tabelle einfügen'), findsOneWidget);
    expect(find.byTooltip('Bild einfügen'), findsOneWidget);

    // Titel und Text eingeben.
    await tester.enterText(find.byType(TextField).first, 'Mein Editor-Test');
    await tester.quillEnterText(
      find.byType(QuillEditor),
      'Hallo Editor\n',
    );
    await tester.pumpAndSettle();

    // Tabelle einfügen: Dialog öffnet sich, Zellen füllen, übernehmen.
    await tester.tap(find.byTooltip('Tabelle einfügen'));
    await tester.pumpAndSettle();
    expect(find.text('Tabelle bearbeiten'), findsOneWidget);
    final cellFields = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );
    expect(cellFields, findsNWidgets(4));
    await tester.enterText(cellFields.at(0), 'Raum');
    await tester.enterText(cellFields.at(2), 'Küche');
    await tester.tap(find.text('Übernehmen'));
    await tester.pumpAndSettle();
    expect(find.text('Tabelle 2×2'), findsOneWidget);

    // Speichern → der Store erhält das Dokument und die
    // Viewer-Route wird angesteuert.
    await tester.tap(find.text('Speichern'));
    await tester.pumpAndSettle();
    expect(find.text('VIEW fake-doc-1'), findsOneWidget);

    final saved = store.lastSaved;
    expect(saved, isNotNull);
    expect(saved!.title, 'Mein Editor-Test');
    // Das Tabellen-Embed landet an der Cursorposition (hier mitten
    // im Wort „Hallo"), der Klartext führt die Tabellenzellen daher
    // zwischen den Textteilen — Inhalt und Tabelle sind vollständig.
    expect(saved.plainText, contains('allo Editor'));
    expect(saved.plainText, contains('Raum'));
    expect(saved.tableBlocks.single.rows[0][0].text, 'Raum');
    expect(saved.tableBlocks.single.rows[1][0].text, 'Küche');
    expect(saved.tableBlocks.single.rows[0][0].header, isTrue);
  });
}
