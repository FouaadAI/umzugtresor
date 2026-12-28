/// Gemeinsame Lokalisierungs-Verdrahtung für Widget-Tests (§10.20):
/// Seit der l10n-Migration brauchen alle Screens die generierten
/// Delegates — exakt wie in der echten App (app.dart).
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:umzugtresor/core/l10n/app_locales.dart';
import 'package:umzugtresor/l10n/generated/app_localizations.dart';

/// Die Delegates der echten App für Test-MaterialApps.
const List<LocalizationsDelegate<dynamic>> kTestLocalizationDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// Die unterstützten Locales der echten App für Test-MaterialApps.
const List<Locale> kTestSupportedLocales = kSupportedLocales;
