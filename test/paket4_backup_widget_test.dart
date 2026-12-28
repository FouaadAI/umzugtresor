/// Paket 4 Teil A: Backup-Wizard zeigt Übersicht, Bereichsauswahl,
/// Passwort- und Erstellen-Schritte sowie den ehrlichen Signatur-Hinweis.
///
/// Die Übersicht kommt aus einem Fake-Service mit festen Werten — der
/// Widget-Test soll die UI prüfen, nicht DB/Dateizugriffe (echte
/// dart:io-Zugriffe blockieren in der Fake-Async-Zone von testWidgets;
/// die Service-Logik selbst ist in paket4_backup_test.dart abgedeckt).
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'test_wrap.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/app/providers.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';
import 'package:umzugtresor/features/settings/application/backup_service.dart';
import 'package:umzugtresor/features/settings/presentation/backup_screen.dart';

class _FakeBackupService extends BackupService {
  _FakeBackupService({required super.db, required super.mediaStore});

  @override
  Future<BackupOverview> overview() async => const BackupOverview(
    appVersion: '1.7.0',
    schemaVersion: 5,
    databaseBytes: 204800,
    areas: [
      BackupAreaOverview(
        area: BackupArea.handover,
        recordCount: 12,
        mediaFileCount: 3,
        mediaBytes: 3000,
      ),
      BackupAreaOverview(
        area: BackupArea.move,
        recordCount: 7,
        mediaFileCount: 2,
        mediaBytes: 2000,
      ),
      BackupAreaOverview(
        area: BackupArea.vault,
        recordCount: 4,
        mediaFileCount: 1,
        mediaBytes: 1000,
      ),
      BackupAreaOverview(
        area: BackupArea.settings,
        recordCount: 5,
        mediaFileCount: 0,
        mediaBytes: 0,
      ),
    ],
  );
}

void main() {
  testWidgets('Backup-Wizard: Schritte, Bereiche und Hinweise sichtbar', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final mediaStore = MediaStore(Directory('/tmp/paket4_widget_fake'));
    final fake = _FakeBackupService(db: db, mediaStore: mediaStore);

    // Großes Test-Viewport, damit die lange Wizard-Liste vollständig
    // aufgebaut wird (ListView baut sonst nur den sichtbaren Teil).
    tester.view.physicalSize = const Size(1080, 5200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          mediaStoreProvider.overrideWithValue(mediaStore),
          backupServiceProvider.overrideWithValue(fake),
        ],
        child: MaterialApp(
          locale: const Locale('de'),
          supportedLocales: kTestSupportedLocales,
          localizationsDelegates: kTestLocalizationDelegates,
          home: const BackupScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Backup & Wiederherstellung'), findsOneWidget);
    expect(find.text('Schritt 1: Übersicht'), findsOneWidget);
    expect(find.text('Schritt 2: Bereiche wählen'), findsOneWidget);
    expect(find.text('Schritt 3: Passwort'), findsOneWidget);
    expect(find.text('Schritt 4: Erstellen & Export'), findsOneWidget);
    expect(find.text('Übergabe'), findsWidgets);
    expect(find.text('Tresor'), findsWidgets);
    expect(find.text('Einstellungen'), findsWidgets);
    // Übersichtswerte des Fake-Service werden angezeigt.
    expect(find.textContaining('App-Version 1.7.0'), findsOneWidget);
    expect(find.textContaining('Datenbank-Schema 5'), findsOneWidget);
    // Ehrliche Hinweise: Schätzung und Signatur ohne falsche Behauptung.
    expect(find.textContaining('Geschätzter Speicherbedarf'), findsOneWidget);
    expect(find.textContaining('Test-Version'), findsWidgets);
    expect(find.textContaining('Voll-Backup erstellt'), findsOneWidget);
  });
}
