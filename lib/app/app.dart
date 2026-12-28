/// App-Wurzel: MaterialApp.router mit Theme und Sprache aus den
/// Einstellungen (ARB-Lokalisierung, §10.20).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/app_locales.dart';
import '../l10n/generated/app_localizations.dart';
import 'providers.dart';
import 'router.dart';
import 'theme.dart';

class UmzugTresorApp extends ConsumerWidget {
  const UmzugTresorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Stille Update-Prüfung beim Start anstoßen (einmal pro Sitzung,
    // Ergebnis nur als Hinweis in den Einstellungen — §13).
    ref.watch(startupUpdateCheckProvider);
    final themeSetting = ref.watch(themeModeSettingProvider);
    final themeMode = themeModeFromSetting(themeSetting.valueOrNull);
    final locale = ref.watch(appLocaleProvider);
    // Sprachwechsel: bereits geplante Benachrichtigungen in der neuen
    // Sprache neu schreiben (§10.20). Fehler sind hier nur ein
    // Komfort-Verlust und dürfen die UI nie blockieren.
    ref.listen(appLocaleProvider, (previous, next) {
      if (previous != null && previous != next) {
        unawaited(() async {
          try {
            await ref.read(reminderSyncProvider).rescheduleAll();
          } catch (_) {
            // Bewusst verschluckt (siehe Kommentar oben).
          }
        }());
      }
    });
    return MaterialApp.router(
      title: 'UmzugTresor & Editor',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: themeMode,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: kSupportedLocales,
      locale: locale,
      // Sicherheitsnetz: nie ein Sprachmix — unbekannte Locale
      // fällt auf Englisch zurück (§10.17).
      localeResolutionCallback: (deviceLocale, supported) {
        return resolveAppLocale(
          settingValue: localeToSettingValue(locale),
          deviceLocale: deviceLocale,
        );
      },
    );
  }
}
