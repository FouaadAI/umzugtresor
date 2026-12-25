/// Bootstrap: Datenbank und Medienablage öffnen, ProviderScope mit
/// Overrides starten, Erinnerungen initialisieren und neu planen.
/// Die App funktioniert ab dem ersten Start vollständig offline.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'app/router.dart';
import 'core/database/daos/settings_dao.dart';
import 'core/database/database_connection.dart';
import 'core/media/media_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = openAppDatabase();
  final mediaStore = await MediaStore.create();
  final settings = SettingsDao(db);
  final onboardingSeen =
      await settings.getBool(SettingKeys.onboardingSeen, defaultValue: false);

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        mediaStoreProvider.overrideWithValue(mediaStore),
        onboardingSeenProvider.overrideWith((ref) => onboardingSeen),
      ],
      child: const UmzugTresorApp(),
    ),
  );
}
