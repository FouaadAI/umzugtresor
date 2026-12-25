/// Journey-Test: App startet mit leerer In-Memory-Datenbank, das
/// Dashboard erscheint, die Bottom-Navigation wechselt zwischen den
/// Modulen, und ein angelegter Umzug taucht in der Liste auf.
///
/// Läuft mit `flutter test integration_test/` auf einem Gerät/Emulator
/// bzw. als Widget-Test auf dem Host. Ersetzt kein manuelles Testen der
/// Plattform-Features (Scanner, SAF-Dialoge, Benachrichtigungen).
library;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/app/app.dart';
import 'package:umzugtresor/app/providers.dart';
import 'package:umzugtresor/app/router.dart';
import 'package:umzugtresor/core/database/daos/move_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/media/media_store.dart';

import 'dart:io';

void main() {
  testWidgets('Start, Navigation und Umzug anlegen', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = MediaStore(Directory.systemTemp.createTempSync());
    final moveDao = MoveDao(db);
    await moveDao.createMove(
      title: 'Umzug nach Spandau',
      targetDate: DateTime(2026, 7, 1),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          mediaStoreProvider.overrideWithValue(store),
          onboardingSeenProvider.overrideWith((ref) => true),
        ],
        child: const UmzugTresorApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Dashboard zeigt den aktiven Umzug.
    expect(find.text('UmzugTresor'), findsWidgets);
    expect(find.text('Umzug nach Spandau'), findsWidgets);

    // Navigation in den Umzug-Tab: Liste zeigt denselben Umzug.
    await tester.tap(find.text('Umzug').last);
    await tester.pumpAndSettle();
    expect(find.text('Umzug nach Spandau'), findsWidgets);

    // Tresor-Tab ist erreichbar.
    await tester.tap(find.text('Tresor').last);
    await tester.pumpAndSettle();

    // Mehr-Tab zeigt Backup-Einstieg.
    await tester.tap(find.text('Mehr').last);
    await tester.pumpAndSettle();
    expect(find.text('Backup & Wiederherstellung'), findsWidgets);

    await db.close();
  });
}
