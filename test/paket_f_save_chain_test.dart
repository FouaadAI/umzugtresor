/// Paket F: Die Speicher-Kette des Editors in der echten
/// Ereignisschleife (kein Widget-Test): Ein QuillController wird wie
/// im RichEditorScreen befüllt (Text + Tabellen-Embed über den
/// Adapter), das Delta über `quillDeltaToRichDocument` in das
/// Vertragsmodell überführt und über den echten [VaultUtdocStore]
/// im Tresor abgelegt — Datei, DB-Datensatz und Suchindex — und
/// wieder geladen.
///
/// Warum kein Widget-Test? Der echte Store schreibt Dateien über
/// den MediaStore; echtes Datei-IO vollendet in der
/// Fake-Async-Zone eines Widget-Tests nicht. Der Widget-Test
/// (`paket_f_editor_widget_test.dart`) fährt deshalb denselben
/// Screen mit einem speicherbasierten Store-Fake am Port und prüft
/// UI-Fluss und Navigation; diese Datei beweist die echte Kette.
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart' hide TableCell;
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/contracts/editor/rich_document.dart';
import 'package:umzugtresor/core/database/daos/search_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/editor/quill_adapter.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/vault/application/utdoc_store.dart';

void main() {
  test(
      'Editor-Kette: Controller → RichDocument → VaultUtdocStore → '
      'Laden', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final db = AppDatabase(NativeDatabase.memory());
    final tempDir = await Directory.systemTemp.createTemp('utdoc_chain');
    final mediaStore = MediaStore(tempDir);
    await mediaStore.ensureDirs();
    try {
      // Wie der Screen: leerer Anfang, Text eingeben, Tabelle als
      // Embed einfügen (Zellen wie im Dialog gefüllt).
      final controller = QuillController(
        document: Document.fromDelta(
          richDocumentToQuillDelta(
            RichDocument(title: '', blocks: const [TextBlock(text: '')]),
          ),
        ),
        selection: const TextSelection.collapsed(offset: 0),
      );
      controller.replaceText(
        0,
        0,
        'Hallo Editor\n',
        const TextSelection.collapsed(offset: 13),
      );
      final table = TableBlock(
        rows: const [
          [
            TableCell(text: 'Raum', header: true),
            TableCell(text: '', header: true),
          ],
          [TableCell(text: 'Küche'), TableCell(text: '')],
        ],
      );
      controller.replaceText(
        13,
        0,
        CustomBlockEmbed(kUtdocTableEmbedType, tableBlockToEmbedData(table)),
        const TextSelection.collapsed(offset: 14),
      );

      final rich = quillDeltaToRichDocument(
        controller.document.toDelta(),
        title: 'Mein Editor-Test',
      );
      expect(rich.plainText, contains('Hallo Editor'));
      expect(rich.tableBlocks.single.rows[0][0].text, 'Raum');

      final dao = VaultDao(db);
      final store = VaultUtdocStore(
        dao: dao,
        mediaStore: mediaStore,
        searchDao: SearchDao(db),
      );
      final saved = await store.save(rich);
      expect(saved.title, 'Mein Editor-Test');

      // DB-Datensatz + Datei existieren, Dokument lädt verlustfrei.
      final docRow = await dao.getDocument(saved.vaultDocumentId);
      expect(docRow, isNotNull);
      expect(isUtdocDocument(docRow!), isTrue);
      expect(
        File('${tempDir.path}/${saved.relativePath}').existsSync(),
        isTrue,
      );
      final loaded = await store.load(saved.vaultDocumentId);
      expect(loaded, isNotNull);
      expect(loaded!.title, 'Mein Editor-Test');
      expect(loaded.plainText, contains('Hallo Editor'));
      expect(loaded.tableBlocks.single.rows[0][0].text, 'Raum');
      expect(loaded.tableBlocks.single.rows[1][0].text, 'Küche');
      expect(loaded.tableBlocks.single.rows[0][0].header, isTrue);
    } finally {
      await db.close();
      await tempDir.delete(recursive: true);
    }
  });
}
