/// Dokument- & Tabellen-Paket (§10.21): Widget-Tests für den
/// CSV-Grid-Editor (Zelle bearbeiten, Undo, Zeile hinzufügen,
/// Speichern schreibt die Tresor-Datei) und den Text-Editor mit
/// Kodierungs-Erhalt (UTF-16-Datei bleibt UTF-16).
///
/// Hinweis zur Harness: Die Screens laden/speichern über Drift
/// (eigener Isolate) und echte Datei-IO. Im FakeAsync-Kontext von
/// testWidgets kommen diese Futures nur in `tester.runAsync`-
/// Fenstern ans Ziel; [pumpUntilLoaded] pumpt daher abwechselnd
/// echte Wartezeit und Frames, bis der Ladezustand verlassen ist.
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/app/providers.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/docs/csv_document.dart';
import 'package:umzugtresor/core/docs/text_codec.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/documents/presentation/csv_grid_screen.dart';
import 'package:umzugtresor/features/documents/presentation/external_text_editor_screen.dart';

import 'test_wrap.dart';

/// Pumpt abwechselnd echte Zeit (für Drift-/IO-Futures) und Frames,
/// bis kein Lade-Spinner mehr sichtbar ist.
Future<void> pumpUntilLoaded(WidgetTester tester) async {
  for (var i = 0; i < 50; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    if (find.byType(CircularProgressIndicator).evaluate().isEmpty) break;
  }
  await tester.pump();
}

/// Wartet, bis [condition] erfüllt ist (für Speicher-Vorgänge ohne
/// sichtbaren Ladezustand). Die Runden pumpen abwechselnd echte Zeit
/// und Frames: Die Speicher-Kette der Screens läuft über mehrere
/// verkettete Futures (Datei + Drift + Index), deren Fortsetzungen
/// im FakeAsync-Kontext nur durch wiederholtes Pumpen weiterlaufen.
Future<void> waitReal(
  WidgetTester tester,
  Future<bool> Function() condition,
) async {
  for (var i = 0; i < 60; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    var ok = false;
    await tester.runAsync(() async {
      ok = await condition();
    });
    if (ok) break;
  }
  await tester.pump();
}

void main() {
  late AppDatabase db;
  late Directory tempDir;
  late MediaStore mediaStore;
  late VaultDocumentRow preiseDoc;
  late VaultDocumentRow boeseDoc;
  late VaultDocumentRow notizDoc;

  // Das Anlegen muss in der setUp-Phase (echte Ereignisschleife)
  // passieren — Drift-/IO-Futures im FakeAsync-Testkörper kämen
  // nie ans Ziel.
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    tempDir = await Directory.systemTemp.createTemp('ut_docpkg_widget_');
    mediaStore = MediaStore(Directory('${tempDir.path}/media'));
    await mediaStore.ensureDirs();

    Future<VaultDocumentRow> seedDoc(
      String name,
      String ext,
      String mime,
      List<int> bytes,
    ) async {
      final relPath = mediaStore.mediaRelativePath('seed-$name', ext);
      await mediaStore.writeAtomic(relPath, bytes);
      return VaultDao(db).addDocument(
        title: name,
        filePath: relPath,
        mimeType: mime,
        fileSizeBytes: bytes.length,
      );
    }

    preiseDoc = await seedDoc(
      'preise.csv',
      'csv',
      'text/csv',
      utf8.encode('Name;Preis\nApfel;10\nBirne;20'),
    );
    boeseDoc = await seedDoc(
      'boese.csv',
      'csv',
      'text/csv',
      utf8.encode('a,b\n=1+1,x'),
    );
    final template = DecodedText(
      text: '',
      encoding: TextEncoding.utf16le,
      hadBom: true,
      lineEnding: '\r\n',
    );
    notizDoc = await seedDoc(
      'notiz.txt',
      'txt',
      'text/plain',
      TextCodec.encode(template, 'Zeile eins\nZeile zwei'),
    );
  });

  tearDown(() async {
    await db.close();
    if (await tempDir.exists()) await tempDir.delete(recursive: true);
  });

  Widget wrap(Widget child) {
    return ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        mediaStoreProvider.overrideWithValue(mediaStore),
      ],
      child: MaterialApp(
        locale: const Locale('de'),
        supportedLocales: kTestSupportedLocales,
        localizationsDelegates: kTestLocalizationDelegates,
        home: child,
      ),
    );
  }

  testWidgets('CSV-Grid: Zelle bearbeiten, Undo, Zeile hinzufügen, speichern',
      (tester) async {
    final doc = preiseDoc;
    await tester.pumpWidget(wrap(CsvGridScreen(id: doc.id)));
    await pumpUntilLoaded(tester);

    // Grid zeigt die Werte; Meta-Zeile nennt Trennzeichen + Kodierung.
    expect(find.text('Apfel'), findsOneWidget);
    expect(find.text('Birne'), findsOneWidget);
    expect(find.textContaining('Trennzeichen'), findsOneWidget);

    // Undo ist ohne Änderung deaktiviert.
    IconButton undoButton() => tester.widget<IconButton>(
          find.ancestor(
            of: find.byIcon(Icons.undo),
            matching: find.byType(IconButton),
          ),
        );
    expect(undoButton().onPressed, isNull);

    // Zelle (Zeile 2, Spalte 2) antippen → Dialog → Wert ändern.
    await tester.tap(find.text('10'));
    await tester.pumpAndSettle();
    expect(find.text('Zelle 2, 2'), findsOneWidget);
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      '12',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Speichern'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('12'), findsOneWidget);
    expect(undoButton().onPressed, isNotNull);

    // Undo stellt den alten Wert wieder her.
    await tester.tap(find.byIcon(Icons.undo));
    await tester.pumpAndSettle();
    expect(find.text('10'), findsOneWidget);

    // Zeile hinzufügen → eine leere Zeile mehr im Grid.
    await tester.tap(find.text('Zeile hinzufügen'));
    await tester.pumpAndSettle();
    expect(find.text('4'), findsWidgets);

    // Speichern schreibt die Datei im Tresor (Delimiter bleibt ';').
    final target = File(mediaStore.resolve(doc.filePath!));
    await tester.tap(find.byIcon(Icons.save_outlined).last);
    await waitReal(tester, () async {
      if (!await target.exists()) return false;
      return parseCsvBytes(await target.readAsBytes()).rows.length == 4;
    });
    late CsvTable saved;
    await tester.runAsync(() async {
      saved = parseCsvBytes(await target.readAsBytes());
    });
    expect(saved.delimiter, ';');
    expect(saved.rows.length, 4);
    expect(saved.rows[1], ['Apfel', '10']);
  });

  testWidgets('CSV-Grid: Formel-Warnung erscheint bei Formel-Zellen',
      (tester) async {
    final doc = boeseDoc;
    await tester.pumpWidget(wrap(CsvGridScreen(id: doc.id)));
    await pumpUntilLoaded(tester);
    expect(find.text('Formel-Schutz aktiv'), findsOneWidget);
  });

  testWidgets('Text-Editor: UTF-16-Datei wird kodierungserhaltend gespeichert',
      (tester) async {
    final doc = notizDoc;
    await tester.pumpWidget(wrap(ExternalTextEditorScreen(id: doc.id)));
    await pumpUntilLoaded(tester);

    // Editor zeigt den Text und die Kodierungs-Info.
    expect(find.textContaining('UTF-16 LE'), findsOneWidget);
    final field = tester.widget<TextField>(find.byType(TextField).first);
    expect(field.controller!.text, contains('Zeile eins'));

    // Text ändern und speichern.
    await tester.enterText(
      find.byType(TextField).first,
      'Zeile eins\r\nGeändert',
    );
    final target = File(mediaStore.resolve(doc.filePath!));
    await tester.tap(find.byIcon(Icons.save_outlined).last);
    await waitReal(tester, () async {
      if (!await target.exists()) return false;
      final decoded = TextCodec.decode(await target.readAsBytes());
      return decoded.text.contains('Geändert');
    });
    late DecodedText decoded;
    await tester.runAsync(() async {
      decoded = TextCodec.decode(await target.readAsBytes());
    });
    expect(decoded.encoding, TextEncoding.utf16le);
    expect(decoded.hadBom, isTrue);
    expect(decoded.lineEnding, '\r\n');
    // Decode normalisiert Zeilenenden auf \n (TextCodec-Vertrag).
    expect(decoded.text, 'Zeile eins\nGeändert');
  });
}
