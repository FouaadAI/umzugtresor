// Lokalisierungsklasse zu lib/l10n/app_de.arb.
// Wird bei jedem Build von `flutter gen-l10n` aus der ARB-Datei neu
// erzeugt (siehe l10n.yaml); diese eingecheckte Fassung entspricht exakt
// dem aktuellen ARB-Stand, damit das Repository ohne Codegen lesbar ist.
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Deutsche Lokalisierung (v1; weitere Sprachen sind für v1.1 vorgesehen).
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    final result =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(result != null, 'AppLocalizations nicht gefunden');
    return result!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [Locale('de')];

  String get appTitle => 'UmzugTresor';
  String get navStart => 'Start';
  String get navHandover => 'Übergabe';
  String get navMove => 'Umzug';
  String get navVault => 'Tresor';
  String get navMore => 'Mehr';
  String get search => 'Suche';
  String get settings => 'Einstellungen';
  String get backup => 'Backup';
  String get cancel => 'Abbrechen';
  String get save => 'Speichern';
  String get delete => 'Löschen';
  String get add => 'Hinzufügen';
  String get edit => 'Bearbeiten';
  String get done => 'Fertig';
  String get offlineNote =>
      'Alles bleibt auf deinem Gerät — Internet nur für die '
      'Update-Prüfung, kein Konto, keine Werbung.';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'de';

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
