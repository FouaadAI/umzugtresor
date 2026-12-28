/// Bequemer Zugriff auf die generierten Übersetzungen (§10.20).
library;

import 'package:flutter/widgets.dart';

import '../l10n/generated/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  /// Die Übersetzungen der aktuell effektiven Locale.
  /// (`nullable-getter: false` — die Delegate ist immer registriert.)
  AppLocalizations get l10n => AppLocalizations.of(this);
}
