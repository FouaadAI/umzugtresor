/// App-Wurzel: MaterialApp.router mit Theme aus den Einstellungen und
/// deutscher Lokalisierung (ARB, flutter_localizations).
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    return MaterialApp.router(
      title: 'UmzugTresor',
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
      supportedLocales: const [Locale('de')],
      locale: const Locale('de'),
    );
  }
}
