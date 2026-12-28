/// Bootstrap: Datenbank und Medienablage öffnen, ProviderScope mit
/// Overrides starten, Erinnerungen initialisieren und neu planen.
/// Die App funktioniert ab dem ersten Start vollständig offline.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'core/l10n/app_locales.dart';
import 'l10n/generated/app_localizations.dart';
import 'app/router.dart';
import 'core/database/daos/settings_dao.dart';
import 'core/database/daos/vault_dao.dart';
import 'core/database/database_connection.dart';
import 'core/media/media_store.dart';
import 'core/notifications/reminder_scheduler.dart';
import 'features/vault/application/reminder_sync.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = openAppDatabase();
  final mediaStore = await MediaStore.create();
  final settings = SettingsDao(db);
  final onboardingSeen =
      await settings.getBool(SettingKeys.onboardingSeen, defaultValue: false);

  // Erinnerungen nach App-Start neu planen (§12): deckt Neustart und
  // Restore ab (Restore verlangt ohnehin einen Neustart). Fehler hier
  // dürfen den App-Start nie blockieren — Erinnerungen sind Komfort,
  // die Fristen bleiben in der App sichtbar.
  try {
    final reminderSync = ReminderSync(
      scheduler: ReminderScheduler(FlutterLocalNotificationsPlugin()),
      vaultDao: VaultDao(db),
      settingsDao: settings,
    );
    // Benachrichtigungstexte in der aufgelösten Sprache (§10.20):
    // manuelle Einstellung vor Gerätesprache, sonst Englisch.
    final languageSetting = await settings.get(SettingKeys.appLanguage);
    final locale = resolveAppLocale(
      settingValue: languageSetting,
      deviceLocale: WidgetsBinding.instance.platformDispatcher.locale,
    );
    final l10n = await AppLocalizations.delegate.load(locale);
    reminderSync.setLocalizations(l10n);
    await reminderSync.rescheduleAll();
  } catch (_) {
    // Bewusst verschluckt: ohne geplante Benachrichtigungen startet
    // die App trotzdem vollständig (siehe Kommentar oben).
  }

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
