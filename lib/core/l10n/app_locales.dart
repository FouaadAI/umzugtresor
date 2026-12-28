/// Sprach-Infrastruktur der App (v2.0.0, Spezifikation §10.20):
/// unterstützte Sprachen, Auflösung der effektiven Locale und die
/// Eigennamen der Sprachen für die Auswahl in den Einstellungen.
///
/// Reine Dart-Logik ohne Flutter-Abhängigkeit ausser [Locale] —
/// vollständig offline, keine Laufzeit-Übersetzung, kein Netz.
library;

import 'package:flutter/widgets.dart';

/// Alle von der App unterstützten Sprachen (Deutsch ist Quellsprache).
/// Die Reihenfolge ist zugleich die Anzeige-Reihenfolge in der
/// Sprachauswahl (Deutsch und Englisch zuerst, Rest alphabetisch
/// nach Eigennamen gruppiert).
const List<Locale> kSupportedLocales = [
  Locale('de'),
  Locale('en'),
  Locale('ar'),
  Locale('bg'),
  Locale('el'),
  Locale('es'),
  Locale('fa'),
  Locale('fr'),
  Locale('hr'),
  Locale('it'),
  Locale('ka'),
  Locale('ku'),
  Locale('nl'),
  Locale('pl'),
  Locale('pt'),
  Locale('ro'),
  Locale('ru'),
  Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Latn'),
  Locale('sq'),
  Locale('cs'),
  Locale('tr'),
  Locale('uk'),
  Locale('hu'),
  Locale('vi'),
];

/// Sprach-Tag, wie es im Setting `app_language` gespeichert wird
/// (z. B. `de`, `ar`, `sr_Latn`). Leerer String = Systemsprache.
String localeToSettingValue(Locale locale) {
  if (locale.scriptCode != null) {
    return '${locale.languageCode}_${locale.scriptCode}';
  }
  return locale.languageCode;
}

/// Gegenstück zu [localeToSettingValue]; `null` bei leer/unbekannt.
Locale? localeFromSettingValue(String? value) {
  if (value == null || value.isEmpty) return null;
  for (final locale in kSupportedLocales) {
    if (localeToSettingValue(locale) == value) return locale;
  }
  return null;
}

/// Effektive Locale der App:
///
/// 1. Eine manuelle Wahl in den Einstellungen schlägt alles.
/// 2. Sonst die Geräte-Sprache, wenn sie unterstützt wird
///    (Abgleich über den Sprach-Code; bei Serbisch zählt die
///    lateinische Variante als einziger unterstützter Eintrag).
/// 3. Sonst Englisch — nie ein Sprachmix (Spezifikation §10.17).
Locale resolveAppLocale({String? settingValue, Locale? deviceLocale}) {
  final manual = localeFromSettingValue(settingValue);
  if (manual != null) return manual;
  if (deviceLocale != null) {
    for (final locale in kSupportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) {
        // Exakter Skript-Treffer gewinnt, sonst der erste Eintrag
        // mit diesem Sprach-Code.
        if (locale.scriptCode == deviceLocale.scriptCode) return locale;
      }
    }
    for (final locale in kSupportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) return locale;
    }
  }
  return const Locale('en');
}

/// Ist die Locale eine RTL-Sprache (Arabisch, Persisch)?
bool isRtlLocale(Locale locale) =>
    locale.languageCode == 'ar' || locale.languageCode == 'fa';

/// Eigennamen der Sprachen (Anzeige in der Sprachauswahl — bewusst
/// nicht übersetzt, damit jede Sprache in jeder UI-Sprache auffindbar
/// bleibt).
const Map<String, String> kLanguageNativeNames = {
  'de': 'Deutsch',
  'en': 'English',
  'ar': 'العربية',
  'bg': 'Български',
  'el': 'Ελληνικά',
  'es': 'Español',
  'fa': 'فارسی',
  'fr': 'Français',
  'hr': 'Hrvatski',
  'it': 'Italiano',
  'ka': 'ქართული',
  'ku': 'Kurdî',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'ro': 'Română',
  'ru': 'Русский',
  'sr_Latn': 'Srpski',
  'sq': 'Shqip',
  'cs': 'Čeština',
  'tr': 'Türkçe',
  'uk': 'Українська',
  'hu': 'Magyar',
  'vi': 'Tiếng Việt',
};
