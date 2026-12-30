import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('cs'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hr'),
    Locale('hu'),
    Locale('it'),
    Locale('ka'),
    Locale('ku'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sq'),
    Locale('sr'),
    Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Latn'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
  ];

  /// No description provided for @add.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get add;

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor & Editor'**
  String get appTitle;

  /// No description provided for @auditChainComponentNote.
  ///
  /// In de, this message translates to:
  /// **' Bei {count} Übergabe(n) liegen keine Komponenten-Hashes vor (Altbestand) — dort gilt nur das Gesamtergebnis der Kette.'**
  String auditChainComponentNote(int count);

  /// No description provided for @auditChainDeviating.
  ///
  /// In de, this message translates to:
  /// **' Abweichende Komponente(n): {list}.'**
  String auditChainDeviating(String list);

  /// No description provided for @auditChainFailureEntry.
  ///
  /// In de, this message translates to:
  /// **'Übergabe {label} ({id}): Kette stimmt NICHT überein.'**
  String auditChainFailureEntry(String id, String label);

  /// No description provided for @auditChainNone.
  ///
  /// In de, this message translates to:
  /// **'Keine signierten Übergaben vorhanden — nichts zu prüfen.'**
  String get auditChainNone;

  /// No description provided for @auditChainOk.
  ///
  /// In de, this message translates to:
  /// **'Alle {total} signierten Übergabe(n) verifiziert (Ketten-Hash und, wo vorhanden, Komponenten-Hashes stimmen überein).'**
  String auditChainOk(int total);

  /// No description provided for @auditChainPartial.
  ///
  /// In de, this message translates to:
  /// **'{ok} von {total} signierten Übergabe(n) verifiziert, {failures} mit Abweichung/Fehler. {list}'**
  String auditChainPartial(int failures, String list, int ok, int total);

  /// No description provided for @auditChainUnavailable.
  ///
  /// In de, this message translates to:
  /// **'{count} signierte Übergabe(n) vorhanden, aber die Verifikation war in diesem Kontext nicht verfügbar.'**
  String auditChainUnavailable(int count);

  /// No description provided for @auditChainVerifyFailed.
  ///
  /// In de, this message translates to:
  /// **'Übergabe {id}: Verifikation fehlgeschlagen ({error}).'**
  String auditChainVerifyFailed(String error, String id);

  /// No description provided for @auditDbFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Integritätsprüfung konnte nicht ausgeführt werden ({error}).'**
  String auditDbFailed(String error);

  /// No description provided for @auditDbFkNote.
  ///
  /// In de, this message translates to:
  /// **' Zusätzlich {count} Fremdschlüssel-Verletzung(en) (PRAGMA foreign_key_check).'**
  String auditDbFkNote(int count);

  /// No description provided for @auditDbNoResult.
  ///
  /// In de, this message translates to:
  /// **'PRAGMA integrity_check lieferte kein Ergebnis.'**
  String get auditDbNoResult;

  /// No description provided for @auditDbOk.
  ///
  /// In de, this message translates to:
  /// **'PRAGMA integrity_check: „ok\" (wörtlich). PRAGMA foreign_key_check: keine Verletzungen. Schema-Version {version}.'**
  String auditDbOk(int version);

  /// No description provided for @auditDbRestoreHint.
  ///
  /// In de, this message translates to:
  /// **' Bitte ein Backup aus einer intakten Datei wiederherstellen.'**
  String get auditDbRestoreHint;

  /// No description provided for @auditDbViolations.
  ///
  /// In de, this message translates to:
  /// **'PRAGMA integrity_check meldete: {violations}'**
  String auditDbViolations(String violations);

  /// No description provided for @auditFilesClean.
  ///
  /// In de, this message translates to:
  /// **'Keine verwaisten und keine fehlenden Dateien.'**
  String get auditFilesClean;

  /// No description provided for @auditFilesMissing.
  ///
  /// In de, this message translates to:
  /// **'{count} DB-Eintrag/-Einträge ohne Datei (fehlend): {list}'**
  String auditFilesMissing(int count, String list);

  /// No description provided for @auditFilesOrphans.
  ///
  /// In de, this message translates to:
  /// **'{count} verwaiste Datei(en) ohne DB-Eintrag. '**
  String auditFilesOrphans(int count);

  /// No description provided for @auditFilesSummary.
  ///
  /// In de, this message translates to:
  /// **'{onDisk} Datei(en) im Medienordner, {referenced} referenzierte Pfade, {thumbnails} Thumbnail(s) (abgeleitet, ohne eigene Referenz). '**
  String auditFilesSummary(int onDisk, int referenced, int thumbnails);

  /// No description provided for @auditFtsDangling.
  ///
  /// In de, this message translates to:
  /// **'{count} Index-Zeile(n) verweisen auf Datensätze, die es nicht mehr gibt (veraltete Suchtreffer möglich).'**
  String auditFtsDangling(int count);

  /// No description provided for @auditFtsIntegrityError.
  ///
  /// In de, this message translates to:
  /// **'Das FTS5-Kommando „integrity-check\" meldete einen Fehler.'**
  String get auditFtsIntegrityError;

  /// No description provided for @auditFtsIntegrityOk.
  ///
  /// In de, this message translates to:
  /// **'Das FTS5-Kommando „integrity-check\" lief erfolgreich (interne Index-Struktur in Ordnung).'**
  String get auditFtsIntegrityOk;

  /// No description provided for @auditFtsIntegrityUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Das FTS5-Kommando „integrity-check\" wird von der gebündelten SQLite-Version nicht unterstützt — geprüft wurde stattdessen der Verweis-Abgleich unten.'**
  String get auditFtsIntegrityUnsupported;

  /// No description provided for @auditFtsMissing.
  ///
  /// In de, this message translates to:
  /// **'Die FTS5-Tabelle „search_index\" existiert nicht — die Volltextsuche fällt auf die langsamere LIKE-Suche zurück.'**
  String get auditFtsMissing;

  /// No description provided for @auditFtsNoDangling.
  ///
  /// In de, this message translates to:
  /// **'Keine Index-Zeilen verweisen auf gelöschte Datensätze.'**
  String get auditFtsNoDangling;

  /// No description provided for @auditFtsRows.
  ///
  /// In de, this message translates to:
  /// **'Index-Zeilen: {count}.'**
  String auditFtsRows(int count);

  /// No description provided for @auditHashesAllChecked.
  ///
  /// In de, this message translates to:
  /// **'Alle {total} Dateien mit gespeichertem Hash wurden geprüft (keine Stichproben-Kürzung nötig).'**
  String auditHashesAllChecked(int total);

  /// No description provided for @auditHashesMismatch.
  ///
  /// In de, this message translates to:
  /// **'{count} Datei(en) stimmen NICHT mit dem gespeicherten Hash überein oder fehlen: {list}'**
  String auditHashesMismatch(int count, String list);

  /// No description provided for @auditHashesNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Dateien mit gespeichertem SHA-256 vorhanden — nichts zu prüfen.'**
  String get auditHashesNone;

  /// No description provided for @auditHashesOkSuffix.
  ///
  /// In de, this message translates to:
  /// **'Alle geprüften Hashes stimmen überein.'**
  String get auditHashesOkSuffix;

  /// No description provided for @auditHashesSampleNote.
  ///
  /// In de, this message translates to:
  /// **'Stichprobe von {checked} Dateien (von {total} Dateien mit gespeichertem Hash; Begrenzung auf {limit} aus Performance-Gründen, Auswahl in Pfad-Reihenfolge — die übrigen {rest} Dateien waren nicht Teil der Stichprobe).'**
  String auditHashesSampleNote(int checked, int limit, int rest, int total);

  /// No description provided for @auditMismatchEntry.
  ///
  /// In de, this message translates to:
  /// **'{path} ({label}: {reason})'**
  String auditMismatchEntry(String label, String path, String reason);

  /// No description provided for @auditOfflineForced.
  ///
  /// In de, this message translates to:
  /// **'„Offline-Modus erzwingen\" ist AN: Die Update-Prüfung ist vollständig blockiert, es findet keinerlei Internet-Zugriff statt.'**
  String get auditOfflineForced;

  /// No description provided for @auditOfflineNotForced.
  ///
  /// In de, this message translates to:
  /// **'„Offline-Modus erzwingen\" ist AUS: Die einzige Netz-Nutzung der App bleibt die optionale Update-Prüfung; alle Funktionen arbeiten offline.'**
  String get auditOfflineNotForced;

  /// No description provided for @auditPermBootPurpose.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen nach Geräteneustart neu planen.'**
  String get auditPermBootPurpose;

  /// No description provided for @auditPermCameraPurpose.
  ///
  /// In de, this message translates to:
  /// **'QR-Scan und Fotos in der App.'**
  String get auditPermCameraPurpose;

  /// No description provided for @auditPermDetailHead.
  ///
  /// In de, this message translates to:
  /// **'{count} Berechtigungen sind im Manifest deklariert. '**
  String auditPermDetailHead(int count);

  /// No description provided for @auditPermInternetPurpose.
  ///
  /// In de, this message translates to:
  /// **'Nur für die Update-Prüfung (kleine Versionsdatei).'**
  String get auditPermInternetPurpose;

  /// No description provided for @auditPermLine.
  ///
  /// In de, this message translates to:
  /// **'{name}: {purpose} {runtime}'**
  String auditPermLine(String name, String purpose, String runtime);

  /// No description provided for @auditPermNotCheckable.
  ///
  /// In de, this message translates to:
  /// **'Zur Laufzeit nicht einzeln prüfbar (kein vorhandener Mechanismus) — nur deklariert.'**
  String get auditPermNotCheckable;

  /// No description provided for @auditPermNotificationsPurpose.
  ///
  /// In de, this message translates to:
  /// **'Lokale Erinnerungen an Fristen.'**
  String get auditPermNotificationsPurpose;

  /// No description provided for @auditPermRuntimeDenied.
  ///
  /// In de, this message translates to:
  /// **'Laufzeit-Status: NICHT erteilt.'**
  String get auditPermRuntimeDenied;

  /// No description provided for @auditPermRuntimeGranted.
  ///
  /// In de, this message translates to:
  /// **'Laufzeit-Status: erteilt.'**
  String get auditPermRuntimeGranted;

  /// No description provided for @auditPermRuntimeNotQueryable.
  ///
  /// In de, this message translates to:
  /// **'Laufzeit-Status hier nicht abfragbar.'**
  String get auditPermRuntimeNotQueryable;

  /// No description provided for @auditPermRuntimeUnknown.
  ///
  /// In de, this message translates to:
  /// **'Laufzeit-Status nicht ermittelbar.'**
  String get auditPermRuntimeUnknown;

  /// No description provided for @auditPermVibratePurpose.
  ///
  /// In de, this message translates to:
  /// **'Vibration bei Benachrichtigungen.'**
  String get auditPermVibratePurpose;

  /// No description provided for @auditReasonHashDiffers.
  ///
  /// In de, this message translates to:
  /// **'Hash weicht ab'**
  String get auditReasonHashDiffers;

  /// No description provided for @auditReasonMissing.
  ///
  /// In de, this message translates to:
  /// **'Datei fehlt'**
  String get auditReasonMissing;

  /// No description provided for @auditReasonUnreadable.
  ///
  /// In de, this message translates to:
  /// **'nicht lesbar'**
  String get auditReasonUnreadable;

  /// No description provided for @auditSourceDefectPhoto.
  ///
  /// In de, this message translates to:
  /// **'Mangelfoto'**
  String get auditSourceDefectPhoto;

  /// No description provided for @auditSourceMeterPhoto.
  ///
  /// In de, this message translates to:
  /// **'Zählerfoto'**
  String get auditSourceMeterPhoto;

  /// No description provided for @auditSourceMoveCasePhoto.
  ///
  /// In de, this message translates to:
  /// **'Retouren-/Schadensfoto'**
  String get auditSourceMoveCasePhoto;

  /// No description provided for @auditSourceSignature.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Signatur (SVG)'**
  String get auditSourceSignature;

  /// No description provided for @auditSourceVaultDocument.
  ///
  /// In de, this message translates to:
  /// **'Tresor-Dokument'**
  String get auditSourceVaultDocument;

  /// No description provided for @auditTitleDbIntegrity.
  ///
  /// In de, this message translates to:
  /// **'Datenbank-Integrität'**
  String get auditTitleDbIntegrity;

  /// No description provided for @auditTitleFileHashes.
  ///
  /// In de, this message translates to:
  /// **'Datei-Hashes (SHA-256)'**
  String get auditTitleFileHashes;

  /// No description provided for @auditTitleFiles.
  ///
  /// In de, this message translates to:
  /// **'Dateien-Abgleich'**
  String get auditTitleFiles;

  /// No description provided for @auditTitleFts.
  ///
  /// In de, this message translates to:
  /// **'Suchindex (FTS5)'**
  String get auditTitleFts;

  /// No description provided for @auditTitleHashChain.
  ///
  /// In de, this message translates to:
  /// **'Hashkette signierter Übergaben'**
  String get auditTitleHashChain;

  /// No description provided for @auditTitleOfflineMode.
  ///
  /// In de, this message translates to:
  /// **'Offline-Modus'**
  String get auditTitleOfflineMode;

  /// No description provided for @auditTitlePermissions.
  ///
  /// In de, this message translates to:
  /// **'Berechtigungen'**
  String get auditTitlePermissions;

  /// No description provided for @auditTitleUpdateCheck.
  ///
  /// In de, this message translates to:
  /// **'Letzter Update-Check'**
  String get auditTitleUpdateCheck;

  /// No description provided for @auditUpdateNotStored.
  ///
  /// In de, this message translates to:
  /// **'Nicht gespeichert: Die App speichert Zeitpunkt und Ergebnis der Update-Prüfung derzeit nicht dauerhaft — das Ergebnis ist nur während der laufenden Sitzung in den Einstellungen („Nach Updates suchen\") sichtbar. Ein älterer Zeitpunkt kann daher ehrlich nicht angezeigt werden.'**
  String get auditUpdateNotStored;

  /// No description provided for @backup.
  ///
  /// In de, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @backupAreaRecords.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Datensatz} other{{count} Datensätze}}'**
  String backupAreaRecords(int count);

  /// No description provided for @backupConfirmLossRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte bestätige unten: Passwort verloren = Backup verloren.'**
  String get backupConfirmLossRequired;

  /// No description provided for @backupContinue.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get backupContinue;

  /// No description provided for @backupContinueWithout.
  ///
  /// In de, this message translates to:
  /// **'Ohne fortfahren'**
  String get backupContinueWithout;

  /// No description provided for @backupCreateFull.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsseltes Voll-Backup erstellen'**
  String get backupCreateFull;

  /// No description provided for @backupCreatePartial.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsseltes Teil-Backup erstellen'**
  String get backupCreatePartial;

  /// No description provided for @backupEnterPasswordFirst.
  ///
  /// In de, this message translates to:
  /// **'Bitte zuerst das Backup-Passwort eingeben.'**
  String get backupEnterPasswordFirst;

  /// No description provided for @backupExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Backup liegt im App-Ordner (Export abgebrochen).'**
  String get backupExportCancelled;

  /// No description provided for @backupFailed.
  ///
  /// In de, this message translates to:
  /// **'Backup fehlgeschlagen'**
  String get backupFailed;

  /// No description provided for @backupFreeSpaceNote.
  ///
  /// In de, this message translates to:
  /// **'Bitte vor dem Erstellen prüfen, dass am Zielort genügend freier Speicher vorhanden ist — der freie Speicher lässt sich aus der App heraus nicht zuverlässig abfragen.'**
  String get backupFreeSpaceNote;

  /// No description provided for @backupFromNewerVersion.
  ///
  /// In de, this message translates to:
  /// **'Dieses Backup stammt aus einer neueren App-Version. Bitte zuerst die App aktualisieren — es wurde nichts verändert.'**
  String get backupFromNewerVersion;

  /// No description provided for @backupFullSelectionNote.
  ///
  /// In de, this message translates to:
  /// **'Alle Bereiche gewählt: Es wird ein Voll-Backup erstellt.'**
  String get backupFullSelectionNote;

  /// No description provided for @backupLoadingOverview.
  ///
  /// In de, this message translates to:
  /// **'Bestand wird gelesen …'**
  String get backupLoadingOverview;

  /// No description provided for @backupLossCheckbox.
  ///
  /// In de, this message translates to:
  /// **'Ich weiß: Wenn ich das Passwort verliere, ist das Backup endgültig verloren.'**
  String get backupLossCheckbox;

  /// No description provided for @backupNoCloudText.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor speichert nichts auf Servern. Das verschlüsselte Backup ist die einzige Sicherung. Ohne Passwort kann das Backup niemand öffnen — auch nicht der Support. Passwort verloren = Backup verloren.'**
  String get backupNoCloudText;

  /// No description provided for @backupNoCloudTitle.
  ///
  /// In de, this message translates to:
  /// **'Kein Cloud-Backup'**
  String get backupNoCloudTitle;

  /// No description provided for @backupOverviewAreaLine.
  ///
  /// In de, this message translates to:
  /// **'{area}: {records} Datensätze, {media} Mediendateien ({size})'**
  String backupOverviewAreaLine(
    String area,
    int media,
    int records,
    String size,
  );

  /// No description provided for @backupOverviewDatabase.
  ///
  /// In de, this message translates to:
  /// **'Datenbank: {size}'**
  String backupOverviewDatabase(String size);

  /// No description provided for @backupOverviewEstimateFull.
  ///
  /// In de, this message translates to:
  /// **'Geschätzter Speicherbedarf für die Auswahl: {size} (Schätzung)'**
  String backupOverviewEstimateFull(String size);

  /// No description provided for @backupOverviewEstimatePartial.
  ///
  /// In de, this message translates to:
  /// **'Geschätzter Speicherbedarf für die Auswahl: {size} (Schätzung, Obergrenze — ein Teil-Backup ist meist kleiner)'**
  String backupOverviewEstimatePartial(String size);

  /// No description provided for @backupOverviewLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Übersicht konnte nicht geladen werden'**
  String get backupOverviewLoadFailed;

  /// No description provided for @backupOverviewVersion.
  ///
  /// In de, this message translates to:
  /// **'App-Version {appVersion} · Datenbank-Schema {schema}'**
  String backupOverviewVersion(String appVersion, int schema);

  /// No description provided for @backupPartialRestoreDoneMessage.
  ///
  /// In de, this message translates to:
  /// **'Die Bereiche {areas} wurden aus dem Backup übernommen. Alle anderen Bereiche sind unverändert. Ein Neustart der App ist nicht nötig.'**
  String backupPartialRestoreDoneMessage(String areas);

  /// No description provided for @backupPartialRestoreDoneTitle.
  ///
  /// In de, this message translates to:
  /// **'Teil-Wiederherstellung abgeschlossen'**
  String get backupPartialRestoreDoneTitle;

  /// No description provided for @backupPartialSelectionNote.
  ///
  /// In de, this message translates to:
  /// **'Teil-Backup: Nur die gewählten Bereiche kommen ins Backup; beim Wiederherstellen bleiben alle anderen Bereiche unverändert.'**
  String get backupPartialSelectionNote;

  /// No description provided for @backupPasswordLabel.
  ///
  /// In de, this message translates to:
  /// **'Backup-Passwort (mind. 10 Zeichen)'**
  String get backupPasswordLabel;

  /// No description provided for @backupPasswordRepeatLabel.
  ///
  /// In de, this message translates to:
  /// **'Passwort wiederholen'**
  String get backupPasswordRepeatLabel;

  /// No description provided for @backupPasswordStrength.
  ///
  /// In de, this message translates to:
  /// **'Passwortstärke: {strength} von 4'**
  String backupPasswordStrength(int strength);

  /// No description provided for @backupPasswordsMismatch.
  ///
  /// In de, this message translates to:
  /// **'Die Passwörter stimmen nicht überein.'**
  String get backupPasswordsMismatch;

  /// No description provided for @backupPickFile.
  ///
  /// In de, this message translates to:
  /// **'Backup-Datei wählen und Vorschau ansehen'**
  String get backupPickFile;

  /// No description provided for @backupRestoreAborted.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellung abgebrochen — es wurde nichts verändert.'**
  String get backupRestoreAborted;

  /// No description provided for @backupRestoreCounts.
  ///
  /// In de, this message translates to:
  /// **'Umzüge: {moves}, Dokumente: {documents}, Mediendateien: {media}'**
  String backupRestoreCounts(int documents, int media, int moves);

  /// No description provided for @backupRestoreDataKept.
  ///
  /// In de, this message translates to:
  /// **'Die bisherigen Daten wurden nicht ersetzt.'**
  String get backupRestoreDataKept;

  /// No description provided for @backupRestoreDoneMessage.
  ///
  /// In de, this message translates to:
  /// **'Bitte die App jetzt vollständig beenden und neu starten, damit die wiederhergestellte Datenbank geöffnet wird.'**
  String get backupRestoreDoneMessage;

  /// No description provided for @backupRestoreDoneTitle.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellung abgeschlossen'**
  String get backupRestoreDoneTitle;

  /// No description provided for @backupRestoreFullNote.
  ///
  /// In de, this message translates to:
  /// **'Die aktuellen Daten werden vorher im App-Ordner gesichert und dann durch das Backup ersetzt. '**
  String get backupRestoreFullNote;

  /// No description provided for @backupRestoreFullTitle.
  ///
  /// In de, this message translates to:
  /// **'Backup wiederherstellen?'**
  String get backupRestoreFullTitle;

  /// No description provided for @backupRestoreMeta.
  ///
  /// In de, this message translates to:
  /// **'Erstellt am {createdAt}\nApp-Version {appVersion}, Schema {schema}'**
  String backupRestoreMeta(String appVersion, String createdAt, int schema);

  /// No description provided for @backupRestoreNoSafetyNote.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Es wird ohne Sicherheitskopie fortgefahren.'**
  String get backupRestoreNoSafetyNote;

  /// No description provided for @backupRestoreOperation.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellung'**
  String get backupRestoreOperation;

  /// No description provided for @backupRestorePartialNote.
  ///
  /// In de, this message translates to:
  /// **'Nur die enthaltenen Bereiche werden ersetzt; alle anderen Daten bleiben unverändert. '**
  String get backupRestorePartialNote;

  /// No description provided for @backupRestorePartialTitle.
  ///
  /// In de, this message translates to:
  /// **'Teil-Backup wiederherstellen?'**
  String get backupRestorePartialTitle;

  /// No description provided for @backupRestorePasswordLabel.
  ///
  /// In de, this message translates to:
  /// **'Passwort des Backups'**
  String get backupRestorePasswordLabel;

  /// No description provided for @backupRestoreSafetyOffer.
  ///
  /// In de, this message translates to:
  /// **'Vorher wird ein Sicherheits-Backup des aktuellen Bestands angeboten.'**
  String get backupRestoreSafetyOffer;

  /// No description provided for @backupRestoreScopeFull.
  ///
  /// In de, this message translates to:
  /// **'Voll-Backup'**
  String get backupRestoreScopeFull;

  /// No description provided for @backupRestoreScopeLine.
  ///
  /// In de, this message translates to:
  /// **'Umfang: {scope}'**
  String backupRestoreScopeLine(String scope);

  /// No description provided for @backupRestoreScopePartial.
  ///
  /// In de, this message translates to:
  /// **'Teil-Backup ({areas})'**
  String backupRestoreScopePartial(String areas);

  /// No description provided for @backupRestoreSection.
  ///
  /// In de, this message translates to:
  /// **'Backup wiederherstellen'**
  String get backupRestoreSection;

  /// No description provided for @backupSafetyCreated.
  ///
  /// In de, this message translates to:
  /// **'Sicherheits-Backup des aktuellen Bestands wurde im App-Ordner erstellt.'**
  String get backupSafetyCreated;

  /// No description provided for @backupSafetyPasswordLabel.
  ///
  /// In de, this message translates to:
  /// **'Passwort für das Sicherheits-Backup'**
  String get backupSafetyPasswordLabel;

  /// No description provided for @backupSafetyText.
  ///
  /// In de, this message translates to:
  /// **'Vor der Wiederherstellung kann der aktuelle Bestand als eigenes Voll-Backup (Dateiname mit „sicherheit“) gesichert werden. So lässt sich der Restore rückgängig machen.'**
  String get backupSafetyText;

  /// No description provided for @backupSafetyTitle.
  ///
  /// In de, this message translates to:
  /// **'Sicherheits-Backup erstellen?'**
  String get backupSafetyTitle;

  /// No description provided for @backupSaveAndContinue.
  ///
  /// In de, this message translates to:
  /// **'Sichern & fortfahren'**
  String get backupSaveAndContinue;

  /// No description provided for @backupSaved.
  ///
  /// In de, this message translates to:
  /// **'Backup gespeichert. Bewahre Datei und Passwort getrennt und sicher auf.'**
  String get backupSaved;

  /// No description provided for @backupSelectAreaRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens einen Bereich auswählen.'**
  String get backupSelectAreaRequired;

  /// No description provided for @backupShared.
  ///
  /// In de, this message translates to:
  /// **'Backup wurde geteilt.'**
  String get backupShared;

  /// No description provided for @backupSignatureNote.
  ///
  /// In de, this message translates to:
  /// **'Hinweis zur Signatur: Ob diese Installation eine Test-Version oder eine regulär signierte Version ist, kann die App selbst nicht zuverlässig erkennen. Falls diese Installation noch eine Test-Version ist, kann eine später regulär signierte Version nicht einfach darüber installiert werden — dann zuerst ein Backup erstellen, die alte Version deinstallieren und das Backup in der neuen Version wiederherstellen.'**
  String get backupSignatureNote;

  /// No description provided for @backupStep1Overview.
  ///
  /// In de, this message translates to:
  /// **'Schritt 1: Übersicht'**
  String get backupStep1Overview;

  /// No description provided for @backupStep2Areas.
  ///
  /// In de, this message translates to:
  /// **'Schritt 2: Bereiche wählen'**
  String get backupStep2Areas;

  /// No description provided for @backupStep3Password.
  ///
  /// In de, this message translates to:
  /// **'Schritt 3: Passwort'**
  String get backupStep3Password;

  /// No description provided for @backupStep4Create.
  ///
  /// In de, this message translates to:
  /// **'Schritt 4: Erstellen & Export'**
  String get backupStep4Create;

  /// No description provided for @backupTitle.
  ///
  /// In de, this message translates to:
  /// **'Backup & Wiederherstellung'**
  String get backupTitle;

  /// No description provided for @backupUnderstood.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get backupUnderstood;

  /// No description provided for @backupWrongPasswordOrCorrupt.
  ///
  /// In de, this message translates to:
  /// **'Passwort falsch oder Datei beschädigt — es wurde nichts verändert.'**
  String get backupWrongPasswordOrCorrupt;

  /// No description provided for @boxAddItem.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand hinzufügen'**
  String get boxAddItem;

  /// No description provided for @boxDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Karton wird mit {count, plural, =1{1 Gegenstand} other{{count} Gegenständen}} endgültig gelöscht. Die Kartonnummer wird nicht wiederverwendet.'**
  String boxDeleteMessage(int count);

  /// No description provided for @boxDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Karton {number} löschen?'**
  String boxDeleteTitle(int number);

  /// No description provided for @boxDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Karton löschen'**
  String get boxDeleteTooltip;

  /// No description provided for @boxHistoryEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Statusänderungen protokolliert.'**
  String get boxHistoryEmpty;

  /// No description provided for @boxHistoryError.
  ///
  /// In de, this message translates to:
  /// **'Verlauf konnte nicht geladen werden.'**
  String get boxHistoryError;

  /// No description provided for @boxHistoryLoading.
  ///
  /// In de, this message translates to:
  /// **'Verlauf wird geladen …'**
  String get boxHistoryLoading;

  /// No description provided for @boxItemDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ wird aus dem Karton entfernt.'**
  String boxItemDeleteMessage(String name);

  /// No description provided for @boxItemDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand löschen?'**
  String get boxItemDeleteTitle;

  /// No description provided for @boxItemDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand löschen'**
  String get boxItemDeleteTooltip;

  /// No description provided for @boxItemDisassembly.
  ///
  /// In de, this message translates to:
  /// **'\nDemontage: {note}'**
  String boxItemDisassembly(String note);

  /// No description provided for @boxItemDisassemblyLabel.
  ///
  /// In de, this message translates to:
  /// **'Demontage (optional)'**
  String get boxItemDisassemblyLabel;

  /// No description provided for @boxItemDoorWidth.
  ///
  /// In de, this message translates to:
  /// **'\nTürbreite: {width} cm'**
  String boxItemDoorWidth(int width);

  /// No description provided for @boxItemDoorWidthLabel.
  ///
  /// In de, this message translates to:
  /// **'Türbreite (cm, optional)'**
  String get boxItemDoorWidthLabel;

  /// No description provided for @boxItemEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand bearbeiten'**
  String get boxItemEditTitle;

  /// No description provided for @boxItemEditTooltip.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand bearbeiten'**
  String get boxItemEditTooltip;

  /// No description provided for @boxItemEstimatedValue.
  ///
  /// In de, this message translates to:
  /// **' · Schätzwert: {value}'**
  String boxItemEstimatedValue(String value);

  /// No description provided for @boxItemHistoryTooltip.
  ///
  /// In de, this message translates to:
  /// **'Statusverlauf'**
  String get boxItemHistoryTooltip;

  /// No description provided for @boxItemNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name *'**
  String get boxItemNameLabel;

  /// No description provided for @boxItemNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Notiz'**
  String get boxItemNotesLabel;

  /// No description provided for @boxItemQuantityLabel.
  ///
  /// In de, this message translates to:
  /// **'Menge'**
  String get boxItemQuantityLabel;

  /// No description provided for @boxItemQuantityStatus.
  ///
  /// In de, this message translates to:
  /// **'Menge: {quantity} · Status: {status}'**
  String boxItemQuantityStatus(int quantity, String status);

  /// No description provided for @boxItemStairs.
  ///
  /// In de, this message translates to:
  /// **'\nTreppenhaus/Zugang: {note}'**
  String boxItemStairs(String note);

  /// No description provided for @boxItemStairsLabel.
  ///
  /// In de, this message translates to:
  /// **'Treppenhaus / Zugang (optional)'**
  String get boxItemStairsLabel;

  /// No description provided for @boxItemStatusDamaged.
  ///
  /// In de, this message translates to:
  /// **'beschädigt'**
  String get boxItemStatusDamaged;

  /// No description provided for @boxItemStatusMissing.
  ///
  /// In de, this message translates to:
  /// **'fehlt'**
  String get boxItemStatusMissing;

  /// No description provided for @boxItemStatusPacked.
  ///
  /// In de, this message translates to:
  /// **'gepackt'**
  String get boxItemStatusPacked;

  /// No description provided for @boxItemStatusUnpacked.
  ///
  /// In de, this message translates to:
  /// **'ausgepackt'**
  String get boxItemStatusUnpacked;

  /// No description provided for @boxItemValueLabel.
  ///
  /// In de, this message translates to:
  /// **'Schätzwert (optional)'**
  String get boxItemValueLabel;

  /// No description provided for @boxItemsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Gegenstände in diesem Karton.'**
  String get boxItemsEmpty;

  /// No description provided for @boxItemsTotalLabel.
  ///
  /// In de, this message translates to:
  /// **'Summe Schätzwerte'**
  String get boxItemsTotalLabel;

  /// No description provided for @boxLabelField.
  ///
  /// In de, this message translates to:
  /// **'Label'**
  String get boxLabelField;

  /// No description provided for @boxNotFound.
  ///
  /// In de, this message translates to:
  /// **'Karton nicht gefunden.'**
  String get boxNotFound;

  /// No description provided for @boxNotesField.
  ///
  /// In de, this message translates to:
  /// **'Notizen'**
  String get boxNotesField;

  /// No description provided for @boxNumberTitle.
  ///
  /// In de, this message translates to:
  /// **'Karton {number}'**
  String boxNumberTitle(int number);

  /// No description provided for @boxOpenFirst.
  ///
  /// In de, this message translates to:
  /// **'Sofort öffnen'**
  String get boxOpenFirst;

  /// No description provided for @boxOpenFirstHint.
  ///
  /// In de, this message translates to:
  /// **'Dieser Karton wird am Ziel zuerst gebraucht (Badge in der Kartonliste).'**
  String get boxOpenFirstHint;

  /// No description provided for @boxRoomField.
  ///
  /// In de, this message translates to:
  /// **'Zielraum'**
  String get boxRoomField;

  /// No description provided for @boxSaveButton.
  ///
  /// In de, this message translates to:
  /// **'Karton speichern'**
  String get boxSaveButton;

  /// No description provided for @boxSavedMessage.
  ///
  /// In de, this message translates to:
  /// **'Karton gespeichert.'**
  String get boxSavedMessage;

  /// No description provided for @boxSectionItems.
  ///
  /// In de, this message translates to:
  /// **'Gegenstände'**
  String get boxSectionItems;

  /// No description provided for @boxSegPacking.
  ///
  /// In de, this message translates to:
  /// **'Packen'**
  String get boxSegPacking;

  /// No description provided for @boxSegSealed.
  ///
  /// In de, this message translates to:
  /// **'Zu'**
  String get boxSegSealed;

  /// No description provided for @boxSegTransit.
  ///
  /// In de, this message translates to:
  /// **'Transport'**
  String get boxSegTransit;

  /// No description provided for @boxSegUnpacked.
  ///
  /// In de, this message translates to:
  /// **'Ausgepackt'**
  String get boxSegUnpacked;

  /// No description provided for @boxStatusHistoryTitle.
  ///
  /// In de, this message translates to:
  /// **'Statusverlauf des Kartons'**
  String get boxStatusHistoryTitle;

  /// No description provided for @boxStatusPacking.
  ///
  /// In de, this message translates to:
  /// **'wird gepackt'**
  String get boxStatusPacking;

  /// No description provided for @boxStatusSealed.
  ///
  /// In de, this message translates to:
  /// **'verschlossen'**
  String get boxStatusSealed;

  /// No description provided for @boxStatusTransit.
  ///
  /// In de, this message translates to:
  /// **'im Transport'**
  String get boxStatusTransit;

  /// No description provided for @boxStatusUnpacked.
  ///
  /// In de, this message translates to:
  /// **'ausgepackt'**
  String get boxStatusUnpacked;

  /// No description provided for @boxTargetPrefix.
  ///
  /// In de, this message translates to:
  /// **'Ziel: {room}'**
  String boxTargetPrefix(String room);

  /// No description provided for @boxTitle.
  ///
  /// In de, this message translates to:
  /// **'Karton'**
  String get boxTitle;

  /// No description provided for @boxesAddLabel.
  ///
  /// In de, this message translates to:
  /// **'Karton'**
  String get boxesAddLabel;

  /// No description provided for @boxesEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Kartons. Lege den ersten Karton an — die Nummer und der QR-Code werden automatisch vergeben.'**
  String get boxesEmpty;

  /// No description provided for @boxesNoOpenFirst.
  ///
  /// In de, this message translates to:
  /// **'Keine Sofort-öffnen-Kartons markiert. Die Markierung wird im Karton gesetzt.'**
  String get boxesNoOpenFirst;

  /// No description provided for @boxesOnlyOpenFirst.
  ///
  /// In de, this message translates to:
  /// **'Nur Sofort-öffnen-Kartons'**
  String get boxesOnlyOpenFirst;

  /// No description provided for @boxesOpenFirstCount.
  ///
  /// In de, this message translates to:
  /// **'{shown} von {total} Kartons'**
  String boxesOpenFirstCount(int shown, int total);

  /// No description provided for @boxesOpenFirstHint.
  ///
  /// In de, this message translates to:
  /// **'Kartons anzeigen, die am Ziel zuerst geöffnet werden'**
  String get boxesOpenFirstHint;

  /// No description provided for @boxesPackingProgressSubtitle.
  ///
  /// In de, this message translates to:
  /// **'{packed} von {total} Kartons gepackt'**
  String boxesPackingProgressSubtitle(int packed, int total);

  /// No description provided for @boxesPackingProgressTitle.
  ///
  /// In de, this message translates to:
  /// **'Packquote je Zielraum'**
  String get boxesPackingProgressTitle;

  /// No description provided for @boxesTitle.
  ///
  /// In de, this message translates to:
  /// **'Kartons'**
  String get boxesTitle;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @cancelPkgCreateAction.
  ///
  /// In de, this message translates to:
  /// **'Anlegen'**
  String get cancelPkgCreateAction;

  /// No description provided for @cancelPkgCreateTitle.
  ///
  /// In de, this message translates to:
  /// **'Kündigungs-Paket anlegen'**
  String get cancelPkgCreateTitle;

  /// No description provided for @cancelPkgDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Paket mit seinem Versandnachweis wird gelöscht. Vertrag und Kündigung-Entwurf bleiben erhalten.'**
  String get cancelPkgDeleteMessage;

  /// No description provided for @cancelPkgDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Kündigungs-Paket löschen?'**
  String get cancelPkgDeleteTitle;

  /// No description provided for @cancelPkgDraftDeleted.
  ///
  /// In de, this message translates to:
  /// **'Entwurf wurde gelöscht'**
  String get cancelPkgDraftDeleted;

  /// No description provided for @cancelPkgEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Kündigungs-Paket bearbeiten'**
  String get cancelPkgEditTitle;

  /// No description provided for @cancelPkgEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Kündigungs-Paket zu diesem Vertrag.'**
  String get cancelPkgEmpty;

  /// No description provided for @cancelPkgFab.
  ///
  /// In de, this message translates to:
  /// **'Paket'**
  String get cancelPkgFab;

  /// No description provided for @cancelPkgForTitle.
  ///
  /// In de, this message translates to:
  /// **'Zu: {title}'**
  String cancelPkgForTitle(String title);

  /// No description provided for @cancelPkgGoToTemplates.
  ///
  /// In de, this message translates to:
  /// **'Zum Vorlagen-Bereich'**
  String get cancelPkgGoToTemplates;

  /// No description provided for @cancelPkgIntro.
  ///
  /// In de, this message translates to:
  /// **'Die App versendet nichts. Das Paket dokumentiert nur deinen eigenen Versand der Kündigung — Entwurf, Versandweg, Datum und Sendungsnummer an einem Ort.'**
  String get cancelPkgIntro;

  /// No description provided for @cancelPkgLineCancellation.
  ///
  /// In de, this message translates to:
  /// **'Kündigung: {title}'**
  String cancelPkgLineCancellation(String title);

  /// No description provided for @cancelPkgLineSent.
  ///
  /// In de, this message translates to:
  /// **'Versand: {via}'**
  String cancelPkgLineSent(String via);

  /// No description provided for @cancelPkgLineTracking.
  ///
  /// In de, this message translates to:
  /// **'Sendungsnummer: {number}'**
  String cancelPkgLineTracking(String number);

  /// No description provided for @cancelPkgLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Kündigungs-Pakete konnten nicht geladen werden'**
  String get cancelPkgLoadFailed;

  /// No description provided for @cancelPkgNewTemplateAction.
  ///
  /// In de, this message translates to:
  /// **'Neue Kündigung im Vorlagen-Bereich erstellen'**
  String get cancelPkgNewTemplateAction;

  /// No description provided for @cancelPkgNoDraft.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Kündigung-Entwurf vorhanden. Lege zuerst im Vorlagen-Bereich eine Kündigung an — das Paket kann auch ohne Entwurf angelegt und später verknüpft werden.'**
  String get cancelPkgNoDraft;

  /// No description provided for @cancelPkgNoSendNote.
  ///
  /// In de, this message translates to:
  /// **'Die App versendet die Kündigung nicht — das Paket dokumentiert nur deinen eigenen Versand.'**
  String get cancelPkgNoSendNote;

  /// No description provided for @cancelPkgOtherTemplateSuffix.
  ///
  /// In de, this message translates to:
  /// **'{title} (andere Vorlage)'**
  String cancelPkgOtherTemplateSuffix(String title);

  /// No description provided for @cancelPkgSentDateLabel.
  ///
  /// In de, this message translates to:
  /// **'Versanddatum'**
  String get cancelPkgSentDateLabel;

  /// No description provided for @cancelPkgSentOnSuffix.
  ///
  /// In de, this message translates to:
  /// **' am {date}'**
  String cancelPkgSentOnSuffix(String date);

  /// No description provided for @cancelPkgSentViaEmail.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get cancelPkgSentViaEmail;

  /// No description provided for @cancelPkgSentViaLabel.
  ///
  /// In de, this message translates to:
  /// **'Versandweg'**
  String get cancelPkgSentViaLabel;

  /// No description provided for @cancelPkgSentViaNone.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht versendet'**
  String get cancelPkgSentViaNone;

  /// No description provided for @cancelPkgSentViaPersonal.
  ///
  /// In de, this message translates to:
  /// **'Persönlich übergeben'**
  String get cancelPkgSentViaPersonal;

  /// No description provided for @cancelPkgSentViaPortal.
  ///
  /// In de, this message translates to:
  /// **'Online-Portal'**
  String get cancelPkgSentViaPortal;

  /// No description provided for @cancelPkgSentViaPost.
  ///
  /// In de, this message translates to:
  /// **'Post'**
  String get cancelPkgSentViaPost;

  /// No description provided for @cancelPkgStatusAcknowledged.
  ///
  /// In de, this message translates to:
  /// **'Bestätigt'**
  String get cancelPkgStatusAcknowledged;

  /// No description provided for @cancelPkgStatusCancelled.
  ///
  /// In de, this message translates to:
  /// **'Abgebrochen'**
  String get cancelPkgStatusCancelled;

  /// No description provided for @cancelPkgStatusDraft.
  ///
  /// In de, this message translates to:
  /// **'Entwurf'**
  String get cancelPkgStatusDraft;

  /// No description provided for @cancelPkgStatusSent.
  ///
  /// In de, this message translates to:
  /// **'Versendet'**
  String get cancelPkgStatusSent;

  /// No description provided for @cancelPkgTemplateLabel.
  ///
  /// In de, this message translates to:
  /// **'Kündigung (Vorlagen-Entwurf)'**
  String get cancelPkgTemplateLabel;

  /// No description provided for @cancelPkgTitle.
  ///
  /// In de, this message translates to:
  /// **'Kündigungs-Paket'**
  String get cancelPkgTitle;

  /// No description provided for @cancelPkgTrackingLabel.
  ///
  /// In de, this message translates to:
  /// **'Sendungsnummer (Freitext, optional)'**
  String get cancelPkgTrackingLabel;

  /// No description provided for @cancelPkgWithoutDraft.
  ///
  /// In de, this message translates to:
  /// **'Ohne Entwurf'**
  String get cancelPkgWithoutDraft;

  /// No description provided for @checklistAddTask.
  ///
  /// In de, this message translates to:
  /// **'Aufgabe'**
  String get checklistAddTask;

  /// No description provided for @checklistCategoryAdmin.
  ///
  /// In de, this message translates to:
  /// **'Behörden & Anmeldung'**
  String get checklistCategoryAdmin;

  /// No description provided for @checklistCategoryContracts.
  ///
  /// In de, this message translates to:
  /// **'Verträge'**
  String get checklistCategoryContracts;

  /// No description provided for @checklistCategoryFinance.
  ///
  /// In de, this message translates to:
  /// **'Finanzen'**
  String get checklistCategoryFinance;

  /// No description provided for @checklistCategoryHome.
  ///
  /// In de, this message translates to:
  /// **'Wohnung & Packen'**
  String get checklistCategoryHome;

  /// No description provided for @checklistCategoryOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get checklistCategoryOther;

  /// No description provided for @checklistCustomTaskTitle.
  ///
  /// In de, this message translates to:
  /// **'Eigene Aufgabe'**
  String get checklistCustomTaskTitle;

  /// No description provided for @checklistDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Fristen (z. B. Ummeldung) sind übliche Orientierungswerte und je nach Kommune verschieden — bitte örtlich prüfen. Keine Rechtsberatung.'**
  String get checklistDisclaimer;

  /// No description provided for @checklistDue.
  ///
  /// In de, this message translates to:
  /// **' · fällig {date} ({deadline})'**
  String checklistDue(String date, String deadline);

  /// No description provided for @checklistEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Aufgaben vorhanden.'**
  String get checklistEmpty;

  /// No description provided for @checklistFieldCategory.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get checklistFieldCategory;

  /// No description provided for @checklistFieldDescription.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get checklistFieldDescription;

  /// No description provided for @checklistFieldOffsetHelper.
  ///
  /// In de, this message translates to:
  /// **'z. B. -14 = 14 Tage vorher, 7 = danach'**
  String get checklistFieldOffsetHelper;

  /// No description provided for @checklistFieldOffsetLabel.
  ///
  /// In de, this message translates to:
  /// **'Tage relativ zum Umzugstag'**
  String get checklistFieldOffsetLabel;

  /// No description provided for @checklistFieldTitle.
  ///
  /// In de, this message translates to:
  /// **'Titel *'**
  String get checklistFieldTitle;

  /// No description provided for @checklistNoMovingDay.
  ///
  /// In de, this message translates to:
  /// **'Kein Umzugstag festgelegt — Fristen werden ohne Datum angezeigt. Umzugstag im Umzug eintragen.'**
  String get checklistNoMovingDay;

  /// No description provided for @checklistOffset.
  ///
  /// In de, this message translates to:
  /// **' · Offset {days} Tage'**
  String checklistOffset(int days);

  /// No description provided for @checklistProgress.
  ///
  /// In de, this message translates to:
  /// **'Fortschritt: {done} von {total}'**
  String checklistProgress(int done, int total);

  /// No description provided for @checklistTitle.
  ///
  /// In de, this message translates to:
  /// **'Checkliste'**
  String get checklistTitle;

  /// No description provided for @commonBaseWithDetail.
  ///
  /// In de, this message translates to:
  /// **'{base}: {detail}'**
  String commonBaseWithDetail(String base, String detail);

  /// No description provided for @commonError.
  ///
  /// In de, this message translates to:
  /// **'Fehler'**
  String get commonError;

  /// No description provided for @commonGenericError.
  ///
  /// In de, this message translates to:
  /// **'Das hat leider nicht geklappt. Bitte versuche es erneut.'**
  String get commonGenericError;

  /// No description provided for @commonOperationFailed.
  ///
  /// In de, this message translates to:
  /// **'{operation} fehlgeschlagen.'**
  String commonOperationFailed(String operation);

  /// No description provided for @commonOperationFailedDetail.
  ///
  /// In de, this message translates to:
  /// **'{operation} fehlgeschlagen: {detail}'**
  String commonOperationFailedDetail(String detail, String operation);

  /// No description provided for @commonRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get commonRetry;

  /// No description provided for @commonShowFullText.
  ///
  /// In de, this message translates to:
  /// **'Volltext anzeigen'**
  String get commonShowFullText;

  /// No description provided for @commonShowLess.
  ///
  /// In de, this message translates to:
  /// **'Weniger anzeigen'**
  String get commonShowLess;

  /// No description provided for @commonSomethingWrong.
  ///
  /// In de, this message translates to:
  /// **'Etwas ist schiefgegangen.\n{error}'**
  String commonSomethingWrong(String error);

  /// No description provided for @composeAddPage.
  ///
  /// In de, this message translates to:
  /// **'Seite hinzufügen'**
  String get composeAddPage;

  /// No description provided for @composeCreateAndSave.
  ///
  /// In de, this message translates to:
  /// **'PDF erstellen und im Tresor speichern'**
  String get composeCreateAndSave;

  /// No description provided for @composeCreateFailed.
  ///
  /// In de, this message translates to:
  /// **'Erstellen fehlgeschlagen'**
  String get composeCreateFailed;

  /// No description provided for @composeCreated.
  ///
  /// In de, this message translates to:
  /// **'PDF erstellt und im Tresor gespeichert ({count, plural, =1{1 Seite} other{{count} Seiten}}, SHA-256: {hash}). Es ist über die Dokumentenliste im Viewer öffenbar.'**
  String composeCreated(int count, String hash);

  /// No description provided for @composeDeleteElement.
  ///
  /// In de, this message translates to:
  /// **'Element löschen'**
  String get composeDeleteElement;

  /// No description provided for @composeDeletePage.
  ///
  /// In de, this message translates to:
  /// **'Seite löschen'**
  String get composeDeletePage;

  /// No description provided for @composeDeletePageMessage.
  ///
  /// In de, this message translates to:
  /// **'Seite {page} mit {count, plural, =1{1 Element} other{{count} Elementen}} wird aus der Komposition entfernt.'**
  String composeDeletePageMessage(int count, int page);

  /// No description provided for @composeDeletePageTitle.
  ///
  /// In de, this message translates to:
  /// **'Seite löschen?'**
  String get composeDeletePageTitle;

  /// No description provided for @composeEditText.
  ///
  /// In de, this message translates to:
  /// **'Text bearbeiten'**
  String get composeEditText;

  /// No description provided for @composeElementsHeading.
  ///
  /// In de, this message translates to:
  /// **'Elemente der Seite (Zeichenreihenfolge):'**
  String get composeElementsHeading;

  /// No description provided for @composeEnterTitle.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Titel eingeben.'**
  String get composeEnterTitle;

  /// No description provided for @composeExportExtra.
  ///
  /// In de, this message translates to:
  /// **'Erstelltes PDF zusätzlich exportieren'**
  String get composeExportExtra;

  /// No description provided for @composeExportExtraSaved.
  ///
  /// In de, this message translates to:
  /// **'PDF zusätzlich gespeichert.'**
  String get composeExportExtraSaved;

  /// No description provided for @composeFillsPages.
  ///
  /// In de, this message translates to:
  /// **'füllt ca. {count, plural, =1{1 Seite} other{{count} Seiten}} dieses Formats bei dieser Schriftgröße'**
  String composeFillsPages(int count);

  /// No description provided for @composeFormatLabel.
  ///
  /// In de, this message translates to:
  /// **'Format:'**
  String get composeFormatLabel;

  /// No description provided for @composeFullTextExported.
  ///
  /// In de, this message translates to:
  /// **'Es wird immer der vollständige Text exportiert.'**
  String get composeFullTextExported;

  /// No description provided for @composeFullTextNote.
  ///
  /// In de, this message translates to:
  /// **'Es wird immer der vollständige Text übernommen und exportiert — das Feld zeigt bei langem Text nur einen Ausschnitt.'**
  String get composeFullTextNote;

  /// No description provided for @composeLandscape.
  ///
  /// In de, this message translates to:
  /// **'Querformat'**
  String get composeLandscape;

  /// No description provided for @composeMoveUpDraw.
  ///
  /// In de, this message translates to:
  /// **'Nach oben (darüber zeichnen)'**
  String get composeMoveUpDraw;

  /// No description provided for @composeNewPdf.
  ///
  /// In de, this message translates to:
  /// **'Neues PDF'**
  String get composeNewPdf;

  /// No description provided for @composeNoElements.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Elemente — oben hinzufügen.'**
  String get composeNoElements;

  /// No description provided for @composeOverflowWarning.
  ///
  /// In de, this message translates to:
  /// **'Warnung: Der Textblock läuft über den unteren Seitenrand hinaus. Der Export zeichnet ihn wie eingegeben — bitte Position oder Größe prüfen.'**
  String get composeOverflowWarning;

  /// No description provided for @composePageBack.
  ///
  /// In de, this message translates to:
  /// **'Seite nach hinten'**
  String get composePageBack;

  /// No description provided for @composePageForward.
  ///
  /// In de, this message translates to:
  /// **'Seite nach vorn'**
  String get composePageForward;

  /// No description provided for @composePortrait.
  ///
  /// In de, this message translates to:
  /// **'Hochformat'**
  String get composePortrait;

  /// No description provided for @composeRedo.
  ///
  /// In de, this message translates to:
  /// **'Wiederholen'**
  String get composeRedo;

  /// No description provided for @composeTextBlock.
  ///
  /// In de, this message translates to:
  /// **'Textblock'**
  String get composeTextBlock;

  /// No description provided for @composeTextMultilineLabel.
  ///
  /// In de, this message translates to:
  /// **'Text (mehrzeilig möglich)'**
  String get composeTextMultilineLabel;

  /// No description provided for @composeTextPreview.
  ///
  /// In de, this message translates to:
  /// **'Text: {preview}'**
  String composeTextPreview(String preview);

  /// No description provided for @composeTitleInVault.
  ///
  /// In de, this message translates to:
  /// **'Titel im Tresor'**
  String get composeTitleInVault;

  /// No description provided for @composeToggleVisibility.
  ///
  /// In de, this message translates to:
  /// **'Ein-/Ausblenden (ausgeblendete Elemente werden nicht exportiert)'**
  String get composeToggleVisibility;

  /// No description provided for @composeUndo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get composeUndo;

  /// No description provided for @composeWrapNote.
  ///
  /// In de, this message translates to:
  /// **'Der Text wird im Block umbrochen. Verbindlich ist der Umbruch der PDF-Schrift beim Export — die Vorschau kann minimal abweichen.'**
  String get composeWrapNote;

  /// No description provided for @composeWrappedLines.
  ///
  /// In de, this message translates to:
  /// **'ca. {count, plural, =1{1 umbrochene Zeile} other{{count} umbrochene Zeilen}}'**
  String composeWrappedLines(int count);

  /// No description provided for @costsAddEntryTitle.
  ///
  /// In de, this message translates to:
  /// **'Kosten eintragen'**
  String get costsAddEntryTitle;

  /// No description provided for @costsAddItem.
  ///
  /// In de, this message translates to:
  /// **'Position hinzufügen'**
  String get costsAddItem;

  /// No description provided for @costsAddLabel.
  ///
  /// In de, this message translates to:
  /// **'Kosten'**
  String get costsAddLabel;

  /// No description provided for @costsBudget.
  ///
  /// In de, this message translates to:
  /// **'Budget: {amount}'**
  String costsBudget(String amount);

  /// No description provided for @costsBudgetExceeded.
  ///
  /// In de, this message translates to:
  /// **'Budget überschritten um {amount}'**
  String costsBudgetExceeded(String amount);

  /// No description provided for @costsCompareHeader.
  ///
  /// In de, this message translates to:
  /// **'{nameA} → {nameB} (Differenz: B − A)'**
  String costsCompareHeader(String nameA, String nameB);

  /// No description provided for @costsCompareLoading.
  ///
  /// In de, this message translates to:
  /// **'Vergleich wird geladen …'**
  String get costsCompareLoading;

  /// No description provided for @costsCompareTitle.
  ///
  /// In de, this message translates to:
  /// **'Szenarien gegenüberstellen'**
  String get costsCompareTitle;

  /// No description provided for @costsCreate.
  ///
  /// In de, this message translates to:
  /// **'Anlegen'**
  String get costsCreate;

  /// No description provided for @costsCreateScenario.
  ///
  /// In de, this message translates to:
  /// **'Szenario anlegen'**
  String get costsCreateScenario;

  /// No description provided for @costsDeleteEntryMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Eintrag „{title}“ wird gelöscht.'**
  String costsDeleteEntryMessage(String title);

  /// No description provided for @costsDeleteEntryTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintrag löschen?'**
  String get costsDeleteEntryTitle;

  /// No description provided for @costsDeleteScenarioMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Szenario „{name}“ wird mit allen Positionen gelöscht.'**
  String costsDeleteScenarioMessage(String name);

  /// No description provided for @costsDeleteScenarioTitle.
  ///
  /// In de, this message translates to:
  /// **'Szenario löschen?'**
  String get costsDeleteScenarioTitle;

  /// No description provided for @costsDeleteScenarioTooltip.
  ///
  /// In de, this message translates to:
  /// **'Szenario löschen'**
  String get costsDeleteScenarioTooltip;

  /// No description provided for @costsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Kosten erfasst. Umzugskosten hier eintragen — mit Belegfoto, wenn vorhanden.'**
  String get costsEmpty;

  /// No description provided for @costsFieldAmount.
  ///
  /// In de, this message translates to:
  /// **'Betrag (Ausgabe)'**
  String get costsFieldAmount;

  /// No description provided for @costsFieldAmountPlain.
  ///
  /// In de, this message translates to:
  /// **'Betrag'**
  String get costsFieldAmountPlain;

  /// No description provided for @costsFieldDate.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get costsFieldDate;

  /// No description provided for @costsFieldKind.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get costsFieldKind;

  /// No description provided for @costsFieldName.
  ///
  /// In de, this message translates to:
  /// **'Name *'**
  String get costsFieldName;

  /// No description provided for @costsFieldTitle.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung *'**
  String get costsFieldTitle;

  /// No description provided for @costsIncome.
  ///
  /// In de, this message translates to:
  /// **'Eingänge: {amount}'**
  String costsIncome(String amount);

  /// No description provided for @costsInvalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Bitte gültigen Betrag eingeben.'**
  String get costsInvalidAmount;

  /// No description provided for @costsItemDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Position löschen'**
  String get costsItemDeleteTooltip;

  /// No description provided for @costsItemsError.
  ///
  /// In de, this message translates to:
  /// **'Positionen nicht ladbar.'**
  String get costsItemsError;

  /// No description provided for @costsLoading.
  ///
  /// In de, this message translates to:
  /// **'Lädt …'**
  String get costsLoading;

  /// No description provided for @costsNoBudget.
  ///
  /// In de, this message translates to:
  /// **'Kein Budget gesetzt — im Umzug ein Budget eintragen, um den Fortschrittsbalken zu sehen.'**
  String get costsNoBudget;

  /// No description provided for @costsNoReceipt.
  ///
  /// In de, this message translates to:
  /// **'Kein Belegfoto'**
  String get costsNoReceipt;

  /// No description provided for @costsOnlyInA.
  ///
  /// In de, this message translates to:
  /// **'nur in A'**
  String get costsOnlyInA;

  /// No description provided for @costsOnlyInB.
  ///
  /// In de, this message translates to:
  /// **'nur in B'**
  String get costsOnlyInB;

  /// No description provided for @costsReceiptButton.
  ///
  /// In de, this message translates to:
  /// **'Beleg'**
  String get costsReceiptButton;

  /// No description provided for @costsReceiptPresent.
  ///
  /// In de, this message translates to:
  /// **'Belegfoto vorhanden'**
  String get costsReceiptPresent;

  /// No description provided for @costsScenarioA.
  ///
  /// In de, this message translates to:
  /// **'Szenario A'**
  String get costsScenarioA;

  /// No description provided for @costsScenarioAlternative.
  ///
  /// In de, this message translates to:
  /// **'Alternativ-Szenario'**
  String get costsScenarioAlternative;

  /// No description provided for @costsScenarioB.
  ///
  /// In de, this message translates to:
  /// **'Szenario B'**
  String get costsScenarioB;

  /// No description provided for @costsScenarioEstimate.
  ///
  /// In de, this message translates to:
  /// **'Kostenvoranschlag'**
  String get costsScenarioEstimate;

  /// No description provided for @costsScenarioInvoice.
  ///
  /// In de, this message translates to:
  /// **'Rechnung'**
  String get costsScenarioInvoice;

  /// No description provided for @costsScenariosCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Szenario} other{{count} Szenarien}}'**
  String costsScenariosCount(int count);

  /// No description provided for @costsScenariosSubtitleEmpty.
  ///
  /// In de, this message translates to:
  /// **'Voranschlag, Rechnung und Alternativen vergleichen'**
  String get costsScenariosSubtitleEmpty;

  /// No description provided for @costsScenariosTitle.
  ///
  /// In de, this message translates to:
  /// **'Kosten-Szenarien'**
  String get costsScenariosTitle;

  /// No description provided for @costsSumLabel.
  ///
  /// In de, this message translates to:
  /// **'Summe'**
  String get costsSumLabel;

  /// No description provided for @costsTitle.
  ///
  /// In de, this message translates to:
  /// **'Kosten & Budget'**
  String get costsTitle;

  /// No description provided for @costsTotalExpenses.
  ///
  /// In de, this message translates to:
  /// **'Ausgaben gesamt: {amount}'**
  String costsTotalExpenses(String amount);

  /// No description provided for @costsTotalLabel.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get costsTotalLabel;

  /// No description provided for @customRemindersBody.
  ///
  /// In de, this message translates to:
  /// **'Lokale Benachrichtigungen vor dem Kündigungstag oder dem Vertragsende. Leer = keine eigenen Erinnerungen.'**
  String get customRemindersBody;

  /// No description provided for @customRemindersEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine eigenen Erinnerungen.'**
  String get customRemindersEmpty;

  /// No description provided for @customRemindersTitle.
  ///
  /// In de, this message translates to:
  /// **'Eigene Erinnerungen'**
  String get customRemindersTitle;

  /// No description provided for @dashboardActiveMove.
  ///
  /// In de, this message translates to:
  /// **'Aktiver Umzug'**
  String get dashboardActiveMove;

  /// No description provided for @dashboardBackupOld.
  ///
  /// In de, this message translates to:
  /// **'Letztes Backup ist über 30 Tage alt'**
  String get dashboardBackupOld;

  /// No description provided for @dashboardBackupWarning.
  ///
  /// In de, this message translates to:
  /// **'Ohne Backup sind deine Daten bei Geräteverlust weg. Erstelle ein verschlüsseltes .utvault-Backup.'**
  String get dashboardBackupWarning;

  /// No description provided for @dashboardCancelDeadline.
  ///
  /// In de, this message translates to:
  /// **'Kündigen: {title}'**
  String dashboardCancelDeadline(String title);

  /// No description provided for @dashboardChecklistProgress.
  ///
  /// In de, this message translates to:
  /// **'Checkliste: {done} von {total} erledigt'**
  String dashboardChecklistProgress(int done, int total);

  /// No description provided for @dashboardLastHandover.
  ///
  /// In de, this message translates to:
  /// **'Letzte Übergabe'**
  String get dashboardLastHandover;

  /// No description provided for @dashboardMovingDay.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag: {date}'**
  String dashboardMovingDay(String date);

  /// No description provided for @dashboardNextDeadlines.
  ///
  /// In de, this message translates to:
  /// **'Nächste Fristen'**
  String get dashboardNextDeadlines;

  /// No description provided for @dashboardNoActiveMove.
  ///
  /// In de, this message translates to:
  /// **'Kein aktiver Umzug'**
  String get dashboardNoActiveMove;

  /// No description provided for @dashboardNoActiveMoveHint.
  ///
  /// In de, this message translates to:
  /// **'Lege einen Umzug an, um Kartons und die Checkliste zu nutzen.'**
  String get dashboardNoActiveMoveHint;

  /// No description provided for @dashboardNoBackupYet.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Backup erstellt'**
  String get dashboardNoBackupYet;

  /// No description provided for @dashboardNoDeadlines.
  ///
  /// In de, this message translates to:
  /// **'Keine Fristen vorhanden.'**
  String get dashboardNoDeadlines;

  /// No description provided for @dashboardNoHandover.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Übergabe'**
  String get dashboardNoHandover;

  /// No description provided for @dashboardSignedSuffix.
  ///
  /// In de, this message translates to:
  /// **' · unterschrieben'**
  String get dashboardSignedSuffix;

  /// No description provided for @dashboardTagline.
  ///
  /// In de, this message translates to:
  /// **'Alles auf diesem Gerät — ohne Konto, ohne Netz.'**
  String get dashboardTagline;

  /// No description provided for @dashboardVaultCardText.
  ///
  /// In de, this message translates to:
  /// **'Dokumente, Abos mit Kosten-Hochrechnung und die Notfallkarte findest du im Tresor-Tab.'**
  String get dashboardVaultCardText;

  /// No description provided for @deadlineInDays.
  ///
  /// In de, this message translates to:
  /// **'in {days} Tagen fällig'**
  String deadlineInDays(int days);

  /// No description provided for @deadlineOverdue.
  ///
  /// In de, this message translates to:
  /// **'{days, plural, =1{Frist verstrichen (vor 1 Tag)} other{Frist verstrichen (vor {days} Tagen)}}'**
  String deadlineOverdue(int days);

  /// No description provided for @deadlineToday.
  ///
  /// In de, this message translates to:
  /// **'heute fällig'**
  String get deadlineToday;

  /// No description provided for @deadlineTomorrow.
  ///
  /// In de, this message translates to:
  /// **'morgen fällig'**
  String get deadlineTomorrow;

  /// No description provided for @defectsFirstRecorded.
  ///
  /// In de, this message translates to:
  /// **'erstmals erfasst'**
  String get defectsFirstRecorded;

  /// No description provided for @defectsHeader.
  ///
  /// In de, this message translates to:
  /// **'Mängel im Verlauf'**
  String get defectsHeader;

  /// No description provided for @defectsNoPhotos.
  ///
  /// In de, this message translates to:
  /// **'Keine Fotos'**
  String get defectsNoPhotos;

  /// No description provided for @defectsOccurrences.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Erfassung} other{{count} Erfassungen}}, zuerst {date}'**
  String defectsOccurrences(int count, String date);

  /// No description provided for @defectsPhotoLine.
  ///
  /// In de, this message translates to:
  /// **'Foto {date} · Hash {hash}…'**
  String defectsPhotoLine(String date, String hash);

  /// No description provided for @defectsRoomConditionLine.
  ///
  /// In de, this message translates to:
  /// **'Raumzustand: {condition} · Schwere: {severity}'**
  String defectsRoomConditionLine(String condition, String severity);

  /// No description provided for @defectsRoomConditionsHeader.
  ///
  /// In de, this message translates to:
  /// **'Raumzustände im Verlauf'**
  String get defectsRoomConditionsHeader;

  /// No description provided for @defectsSeverityMajor.
  ///
  /// In de, this message translates to:
  /// **'erheblich'**
  String get defectsSeverityMajor;

  /// No description provided for @defectsSeverityMinor.
  ///
  /// In de, this message translates to:
  /// **'gering'**
  String get defectsSeverityMinor;

  /// No description provided for @defectsTimelineEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Mängel in den Übergaben dieser Wohnung.'**
  String get defectsTimelineEmpty;

  /// No description provided for @defectsTimelineTitle.
  ///
  /// In de, this message translates to:
  /// **'Mängel-Timeline'**
  String get defectsTimelineTitle;

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @depositAdd.
  ///
  /// In de, this message translates to:
  /// **'Kaution'**
  String get depositAdd;

  /// No description provided for @depositAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Kautionsbetrag *'**
  String get depositAmountLabel;

  /// No description provided for @depositCreateTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution anlegen'**
  String get depositCreateTitle;

  /// No description provided for @depositDeadlineKindReturn.
  ///
  /// In de, this message translates to:
  /// **'Kautions-Rückzahlung'**
  String get depositDeadlineKindReturn;

  /// No description provided for @depositDeadlineKindUtilities.
  ///
  /// In de, this message translates to:
  /// **'Nebenkostenabrechnung'**
  String get depositDeadlineKindUtilities;

  /// No description provided for @depositDeadlineLine.
  ///
  /// In de, this message translates to:
  /// **'{kind}: {date} ({when})'**
  String depositDeadlineLine(String date, String kind, String when);

  /// No description provided for @depositDeadlinesOwnText.
  ///
  /// In de, this message translates to:
  /// **'Die hier eingetragenen Fristen stammen von dir. Die App erinnert nur daran — sie prüft keine Rechtslage und gibt keine Rechtsberatung.'**
  String get depositDeadlinesOwnText;

  /// No description provided for @depositDeadlinesOwnTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristen sind eigene Angaben'**
  String get depositDeadlinesOwnTitle;

  /// No description provided for @depositDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Kautions-Eintrag über {amount} wird mit seinen Dokument-Verknüpfungen gelöscht. Die verknüpften Dokumente selbst bleiben im Tresor erhalten.'**
  String depositDeleteMessage(String amount);

  /// No description provided for @depositDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution löschen?'**
  String get depositDeleteTitle;

  /// No description provided for @depositDeleted.
  ///
  /// In de, this message translates to:
  /// **'Kaution gelöscht.'**
  String get depositDeleted;

  /// No description provided for @depositEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution bearbeiten'**
  String get depositEditTitle;

  /// No description provided for @depositEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Kaution erfasst.\nLege Betrag, Zahlungsstand und deine Fristen an — die App erinnert dich daran.'**
  String get depositEmpty;

  /// No description provided for @depositHandoverLine.
  ///
  /// In de, this message translates to:
  /// **'Übergabe: {address}'**
  String depositHandoverLine(String address);

  /// No description provided for @depositHint.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Fristen sind deine eigenen Angaben. Die App erinnert nur daran und gibt keine Rechtsberatung.'**
  String get depositHint;

  /// No description provided for @depositLinkedDocs.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfte Dokumente: {count}'**
  String depositLinkedDocs(int count);

  /// No description provided for @depositLinkedDocsHeader.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfte Tresor-Dokumente'**
  String get depositLinkedDocsHeader;

  /// No description provided for @depositMemoTitle.
  ///
  /// In de, this message translates to:
  /// **'Merkposten Kaution'**
  String get depositMemoTitle;

  /// No description provided for @depositNextDeadline.
  ///
  /// In de, this message translates to:
  /// **'Nächste Frist'**
  String get depositNextDeadline;

  /// No description provided for @depositNoVaultDocs.
  ///
  /// In de, this message translates to:
  /// **'Keine Dokumente im Tresor. Lege z. B. die Kautionsquittung zuerst im Tresor an.'**
  String get depositNoVaultDocs;

  /// No description provided for @depositNotSet.
  ///
  /// In de, this message translates to:
  /// **'nicht gesetzt'**
  String get depositNotSet;

  /// No description provided for @depositNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Notizen'**
  String get depositNotesLabel;

  /// No description provided for @depositOverdueDays.
  ///
  /// In de, this message translates to:
  /// **'{days, plural, =1{seit 1 Tag überfällig} other{seit {days} Tagen überfällig}}'**
  String depositOverdueDays(int days);

  /// No description provided for @depositPaidAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Gezahlter Betrag (optional)'**
  String get depositPaidAmountLabel;

  /// No description provided for @depositPaymentLine.
  ///
  /// In de, this message translates to:
  /// **'Zahlung: {status}'**
  String depositPaymentLine(String status);

  /// No description provided for @depositPaymentOpen.
  ///
  /// In de, this message translates to:
  /// **'offen'**
  String get depositPaymentOpen;

  /// No description provided for @depositPaymentPaid.
  ///
  /// In de, this message translates to:
  /// **'vollständig gezahlt'**
  String get depositPaymentPaid;

  /// No description provided for @depositPaymentPartial.
  ///
  /// In de, this message translates to:
  /// **'teilweise gezahlt'**
  String get depositPaymentPartial;

  /// No description provided for @depositPaymentStatusLabel.
  ///
  /// In de, this message translates to:
  /// **'Zahlungsstatus'**
  String get depositPaymentStatusLabel;

  /// No description provided for @depositRemoveDeadline.
  ///
  /// In de, this message translates to:
  /// **'Frist entfernen'**
  String get depositRemoveDeadline;

  /// No description provided for @depositReturnDueLabel.
  ///
  /// In de, this message translates to:
  /// **'Frist Rückzahlung (eigene Angabe)'**
  String get depositReturnDueLabel;

  /// No description provided for @depositReturnDueLine.
  ///
  /// In de, this message translates to:
  /// **'Rückzahlung bis: {date}'**
  String depositReturnDueLine(String date);

  /// No description provided for @depositReturnLine.
  ///
  /// In de, this message translates to:
  /// **'Rückzahlung: {status}'**
  String depositReturnLine(String status);

  /// No description provided for @depositReturnOpen.
  ///
  /// In de, this message translates to:
  /// **'offen'**
  String get depositReturnOpen;

  /// No description provided for @depositReturnPartial.
  ///
  /// In de, this message translates to:
  /// **'teilweise zurückgezahlt'**
  String get depositReturnPartial;

  /// No description provided for @depositReturnReturned.
  ///
  /// In de, this message translates to:
  /// **'vollständig zurückgezahlt'**
  String get depositReturnReturned;

  /// No description provided for @depositReturnStatusLabel.
  ///
  /// In de, this message translates to:
  /// **'Rückzahlungsstatus'**
  String get depositReturnStatusLabel;

  /// No description provided for @depositReturnWithheld.
  ///
  /// In de, this message translates to:
  /// **'einbehalten'**
  String get depositReturnWithheld;

  /// No description provided for @depositReturnedAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Zurückgezahlter Betrag (optional)'**
  String get depositReturnedAmountLabel;

  /// No description provided for @depositSaved.
  ///
  /// In de, this message translates to:
  /// **'Kaution gespeichert.'**
  String get depositSaved;

  /// No description provided for @depositTileTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution: {amount}'**
  String depositTileTitle(String amount);

  /// No description provided for @depositTitle.
  ///
  /// In de, this message translates to:
  /// **'Kautions-Safe'**
  String get depositTitle;

  /// No description provided for @depositUtilitiesDueLabel.
  ///
  /// In de, this message translates to:
  /// **'Frist Nebenkostenabrechnung (eigene Angabe)'**
  String get depositUtilitiesDueLabel;

  /// No description provided for @depositUtilitiesDueLine.
  ///
  /// In de, this message translates to:
  /// **'Nebenkostenabrechnung bis: {date}'**
  String depositUtilitiesDueLine(String date);

  /// No description provided for @diffValueNo.
  ///
  /// In de, this message translates to:
  /// **'Nein'**
  String get diffValueNo;

  /// No description provided for @diffValueRows.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Zeile} other{{count} Zeilen}}'**
  String diffValueRows(int count);

  /// No description provided for @diffValueSelected.
  ///
  /// In de, this message translates to:
  /// **'ausgewählt'**
  String get diffValueSelected;

  /// No description provided for @diffValueYes.
  ///
  /// In de, this message translates to:
  /// **'Ja'**
  String get diffValueYes;

  /// No description provided for @docAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Dokument hinzufügen'**
  String get docAddTitle;

  /// No description provided for @docAddedLabel.
  ///
  /// In de, this message translates to:
  /// **'Hinzugefügt'**
  String get docAddedLabel;

  /// No description provided for @docCategory.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get docCategory;

  /// No description provided for @docContractEndLabel.
  ///
  /// In de, this message translates to:
  /// **'Vertragsende / Ablaufdatum'**
  String get docContractEndLabel;

  /// No description provided for @docDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Dokument „{title}“ und seine Datei werden aus dem Tresor gelöscht.'**
  String docDeleteMessage(String title);

  /// No description provided for @docDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Dokument löschen?'**
  String get docDeleteTitle;

  /// No description provided for @docDocxSaved.
  ///
  /// In de, this message translates to:
  /// **'Dokument gespeichert.'**
  String get docDocxSaved;

  /// No description provided for @docDocxTextLevelText.
  ///
  /// In de, this message translates to:
  /// **'Geänderter Text übernimmt die Formatierung des ersten Absatz-Abschnitts (Run). Tabellen und Bilder bleiben unverändert erhalten, sind aber nicht editierbar. Vor dem Speichern prüft die App das Ergebnis durch erneutes Lesen.'**
  String get docDocxTextLevelText;

  /// No description provided for @docDocxTextLevelTitle.
  ///
  /// In de, this message translates to:
  /// **'Textebene des Word-Dokuments'**
  String get docDocxTextLevelTitle;

  /// No description provided for @docDocxViewSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Gezeigt werden die Absätze des Dokuments. Über „Text bearbeiten“ (Stift-Symbol oben) lassen sich die Absatztexte ändern; Tabellen und Bilder bleiben unverändert erhalten, sind aber nicht editierbar.'**
  String get docDocxViewSubtitle;

  /// No description provided for @docDocxViewTitle.
  ///
  /// In de, this message translates to:
  /// **'Textansicht des Word-Dokuments'**
  String get docDocxViewTitle;

  /// No description provided for @docEditImage.
  ///
  /// In de, this message translates to:
  /// **'Bild bearbeiten'**
  String get docEditImage;

  /// No description provided for @docEditInEditorTooltip.
  ///
  /// In de, this message translates to:
  /// **'Im Editor bearbeiten'**
  String get docEditInEditorTooltip;

  /// No description provided for @docEditMetadataTooltip.
  ///
  /// In de, this message translates to:
  /// **'Metadaten bearbeiten'**
  String get docEditMetadataTooltip;

  /// No description provided for @docEditText.
  ///
  /// In de, this message translates to:
  /// **'Text bearbeiten'**
  String get docEditText;

  /// No description provided for @docEditWordText.
  ///
  /// In de, this message translates to:
  /// **'Word-Text bearbeiten'**
  String get docEditWordText;

  /// No description provided for @docEmptyDocument.
  ///
  /// In de, this message translates to:
  /// **'(Leeres Dokument)'**
  String get docEmptyDocument;

  /// No description provided for @docEmptyParagraphHint.
  ///
  /// In de, this message translates to:
  /// **'Leerer Absatz — hier Text einfügen möglich'**
  String get docEmptyParagraphHint;

  /// No description provided for @docExportAsDocx.
  ///
  /// In de, this message translates to:
  /// **'Als DOCX exportieren'**
  String get docExportAsDocx;

  /// No description provided for @docExportAsMarkdown.
  ///
  /// In de, this message translates to:
  /// **'Als Markdown exportieren'**
  String get docExportAsMarkdown;

  /// No description provided for @docExportAsPdf.
  ///
  /// In de, this message translates to:
  /// **'Als PDF exportieren'**
  String get docExportAsPdf;

  /// No description provided for @docExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Export abgebrochen.'**
  String get docExportCancelled;

  /// No description provided for @docExportOperation.
  ///
  /// In de, this message translates to:
  /// **'Export'**
  String get docExportOperation;

  /// No description provided for @docExportSaved.
  ///
  /// In de, this message translates to:
  /// **'Export gespeichert: {fileName}'**
  String docExportSaved(String fileName);

  /// No description provided for @docExportShared.
  ///
  /// In de, this message translates to:
  /// **'Export wird geteilt: {fileName}'**
  String docExportShared(String fileName);

  /// No description provided for @docExportTooltip.
  ///
  /// In de, this message translates to:
  /// **'Exportieren'**
  String get docExportTooltip;

  /// No description provided for @docFallbackTitle.
  ///
  /// In de, this message translates to:
  /// **'Dokument'**
  String get docFallbackTitle;

  /// No description provided for @docFileLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Datei konnte nicht geladen werden'**
  String get docFileLoadFailed;

  /// No description provided for @docFileReplaced.
  ///
  /// In de, this message translates to:
  /// **'Datei ersetzt'**
  String get docFileReplaced;

  /// No description provided for @docFileReplacedWithSize.
  ///
  /// In de, this message translates to:
  /// **'Datei ersetzt: {size}'**
  String docFileReplacedWithSize(String size);

  /// No description provided for @docFileSaved.
  ///
  /// In de, this message translates to:
  /// **'Datei gespeichert.'**
  String get docFileSaved;

  /// No description provided for @docGuaranteeHint.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Das Gewährleistungsdatum ist deine eigene Angabe/Schätzung. Die App kennt die rechtliche Lage deines Einzelfalls nicht — das ist keine Rechtsberatung und keine geprüfte Frist.'**
  String get docGuaranteeHint;

  /// No description provided for @docGuaranteeUntilLabel.
  ///
  /// In de, this message translates to:
  /// **'Gewährleistung endet am (eigene Angabe)'**
  String get docGuaranteeUntilLabel;

  /// No description provided for @docImageCannotShow.
  ///
  /// In de, this message translates to:
  /// **'Bild kann nicht angezeigt werden'**
  String get docImageCannotShow;

  /// No description provided for @docImageFallbackTitle.
  ///
  /// In de, this message translates to:
  /// **'Bild'**
  String get docImageFallbackTitle;

  /// No description provided for @docImageMissing.
  ///
  /// In de, this message translates to:
  /// **'Bild fehlt im App-Ordner'**
  String get docImageMissing;

  /// No description provided for @docImageNotLoaded.
  ///
  /// In de, this message translates to:
  /// **'Dieses Bild wird nicht geladen (keine Netz-Bilder in der App).'**
  String get docImageNotLoaded;

  /// No description provided for @docImportAnyFile.
  ///
  /// In de, this message translates to:
  /// **'Beliebige Datei importieren (nur speichern/teilen)'**
  String get docImportAnyFile;

  /// No description provided for @docImportFileLabel.
  ///
  /// In de, this message translates to:
  /// **'Datei importieren (PDF/Bild/Text/DOCX)'**
  String get docImportFileLabel;

  /// No description provided for @docInvalidUtf8Edit.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht bearbeitet werden.'**
  String get docInvalidUtf8Edit;

  /// No description provided for @docInvalidUtf8View.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht angezeigt werden.'**
  String get docInvalidUtf8View;

  /// No description provided for @docLinkCreateAction.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfen'**
  String get docLinkCreateAction;

  /// No description provided for @docLinkCreateTitle.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfung anlegen'**
  String get docLinkCreateTitle;

  /// No description provided for @docLinkDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Die Verknüpfung wird entfernt. Die Dokumente selbst bleiben im Tresor.'**
  String get docLinkDeleteMessage;

  /// No description provided for @docLinkDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfung löschen?'**
  String get docLinkDeleteTitle;

  /// No description provided for @docLinkDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfung löschen'**
  String get docLinkDeleteTooltip;

  /// No description provided for @docLinkDeletedDocument.
  ///
  /// In de, this message translates to:
  /// **'Gelöschtes Dokument'**
  String get docLinkDeletedDocument;

  /// No description provided for @docLinkFab.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfung'**
  String get docLinkFab;

  /// No description provided for @docLinkKindLabel.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get docLinkKindLabel;

  /// No description provided for @docLinkLabelHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Nachtrag Nr. 2'**
  String get docLinkLabelHint;

  /// No description provided for @docLinkLabelOptional.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung (optional)'**
  String get docLinkLabelOptional;

  /// No description provided for @docLinkLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Verknüpfungen konnten nicht geladen werden'**
  String get docLinkLoadFailed;

  /// No description provided for @docLinkNoSecondDocument.
  ///
  /// In de, this message translates to:
  /// **'Es gibt noch kein zweites Dokument im Tresor, mit dem dieses Dokument verknüpft werden könnte.'**
  String get docLinkNoSecondDocument;

  /// No description provided for @docLinkRelationCancellation.
  ///
  /// In de, this message translates to:
  /// **'Kündigung'**
  String get docLinkRelationCancellation;

  /// No description provided for @docLinkRelationInvoice.
  ///
  /// In de, this message translates to:
  /// **'Rechnung'**
  String get docLinkRelationInvoice;

  /// No description provided for @docLinkRelationRelated.
  ///
  /// In de, this message translates to:
  /// **'Sonstiger Bezug'**
  String get docLinkRelationRelated;

  /// No description provided for @docLinkRelationSupplement.
  ///
  /// In de, this message translates to:
  /// **'Nachtrag / Ergänzung'**
  String get docLinkRelationSupplement;

  /// No description provided for @docLinkTargetLabel.
  ///
  /// In de, this message translates to:
  /// **'Verweist auf Dokument'**
  String get docLinkTargetLabel;

  /// No description provided for @docLinksEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Verknüpfungen.\nVerknüpfe dieses Dokument z. B. mit seinem Nachtrag, der zugehörigen Kündigung oder einer Rechnung.'**
  String get docLinksEmpty;

  /// No description provided for @docLinksIncoming.
  ///
  /// In de, this message translates to:
  /// **'Wird verwiesen von'**
  String get docLinksIncoming;

  /// No description provided for @docLinksIntro.
  ///
  /// In de, this message translates to:
  /// **'Der Stammbaum zeigt, welche Dokumente zusammenhängen — z. B. Vertrag, Nachtrag, Kündigung und Rechnung.'**
  String get docLinksIntro;

  /// No description provided for @docLinksNotOpened.
  ///
  /// In de, this message translates to:
  /// **'Links werden nicht geöffnet — die App arbeitet vollständig offline.'**
  String get docLinksNotOpened;

  /// No description provided for @docLinksOutgoing.
  ///
  /// In de, this message translates to:
  /// **'Verweist auf'**
  String get docLinksOutgoing;

  /// No description provided for @docLinksTitle.
  ///
  /// In de, this message translates to:
  /// **'Vertrags-Stammbaum'**
  String get docLinksTitle;

  /// No description provided for @docLinksTooltip.
  ///
  /// In de, this message translates to:
  /// **'Vertrags-Stammbaum (Verknüpfungen)'**
  String get docLinksTooltip;

  /// No description provided for @docLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Dokument konnte nicht geladen werden'**
  String get docLoadFailed;

  /// No description provided for @docMimeTypeLabel.
  ///
  /// In de, this message translates to:
  /// **'Dateityp'**
  String get docMimeTypeLabel;

  /// No description provided for @docModifiedLabel.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt geändert'**
  String get docModifiedLabel;

  /// No description provided for @docNextPage.
  ///
  /// In de, this message translates to:
  /// **'Nächste Seite'**
  String get docNextPage;

  /// No description provided for @docNoChanges.
  ///
  /// In de, this message translates to:
  /// **'Keine Änderungen.'**
  String get docNoChanges;

  /// No description provided for @docNoPreviewSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist im Tresor gespeichert (mit Hash und Größe) und kann geteilt bzw. über das Teilen-Menü in einer anderen App geöffnet werden.'**
  String get docNoPreviewSubtitle;

  /// No description provided for @docNoPreviewTitle.
  ///
  /// In de, this message translates to:
  /// **'Für diesen Dateityp gibt es keine Vorschau'**
  String get docNoPreviewTitle;

  /// No description provided for @docNotFound.
  ///
  /// In de, this message translates to:
  /// **'Dokument nicht gefunden.'**
  String get docNotFound;

  /// No description provided for @docNoticeDeadlineLine.
  ///
  /// In de, this message translates to:
  /// **'Kündigung spätestens am: {deadline} (Vertragsende: {contractEnd})'**
  String docNoticeDeadlineLine(String contractEnd, String deadline);

  /// No description provided for @docNoticePeriodHelper.
  ///
  /// In de, this message translates to:
  /// **'Vor dem Vertragsende, in der gewählten Einheit.'**
  String get docNoticePeriodHelper;

  /// No description provided for @docNoticePeriodLabel.
  ///
  /// In de, this message translates to:
  /// **'Kündigungsfrist'**
  String get docNoticePeriodLabel;

  /// No description provided for @docOcrHelper.
  ///
  /// In de, this message translates to:
  /// **'Text aus dem Dokument hier einfügen, damit die Volltextsuche ihn findet. Automatische Texterkennung (OCR) folgt in einer späteren Version — sie braucht ein mitgeliefertes Modell, weil die App für solche Funktionen kein Internet nutzt.'**
  String get docOcrHelper;

  /// No description provided for @docOcrLabel.
  ///
  /// In de, this message translates to:
  /// **'Erkannter Text (optional)'**
  String get docOcrLabel;

  /// No description provided for @docOpenInRichEditorTooltip.
  ///
  /// In de, this message translates to:
  /// **'Im Rich-Text-Editor öffnen'**
  String get docOpenInRichEditorTooltip;

  /// No description provided for @docPageOf.
  ///
  /// In de, this message translates to:
  /// **'Seite {page} von {total}'**
  String docPageOf(int page, int total);

  /// No description provided for @docPageRenderFailed.
  ///
  /// In de, this message translates to:
  /// **'Seite konnte nicht gerendert werden'**
  String get docPageRenderFailed;

  /// No description provided for @docParagraphLabel.
  ///
  /// In de, this message translates to:
  /// **'Absatz {index}'**
  String docParagraphLabel(int index);

  /// No description provided for @docPrevPage.
  ///
  /// In de, this message translates to:
  /// **'Vorherige Seite'**
  String get docPrevPage;

  /// No description provided for @docPreview.
  ///
  /// In de, this message translates to:
  /// **'Vorschau'**
  String get docPreview;

  /// No description provided for @docRawText.
  ///
  /// In de, this message translates to:
  /// **'Rohtext'**
  String get docRawText;

  /// No description provided for @docReminderActivate.
  ///
  /// In de, this message translates to:
  /// **'Erinnerung aktivieren'**
  String get docReminderActivate;

  /// No description provided for @docReminderSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Lokale Benachrichtigung vor der Frist (Standard 14 und 3 Tage vorher, in den Einstellungen änderbar). Gilt mit denselben Vorläufen auch für das Garantie- und das Gewährleistungsdatum.'**
  String get docReminderSubtitle;

  /// No description provided for @docRichReadError.
  ///
  /// In de, this message translates to:
  /// **'Das Rich-Text-Dokument konnte nicht gelesen werden.'**
  String get docRichReadError;

  /// No description provided for @docShareOpenOtherApp.
  ///
  /// In de, this message translates to:
  /// **'Teilen / in anderer App öffnen'**
  String get docShareOpenOtherApp;

  /// No description provided for @docShow.
  ///
  /// In de, this message translates to:
  /// **'Anzeigen'**
  String get docShow;

  /// No description provided for @docSizeKb.
  ///
  /// In de, this message translates to:
  /// **'{size} KB'**
  String docSizeKb(String size);

  /// No description provided for @docSizeLabel.
  ///
  /// In de, this message translates to:
  /// **'Größe'**
  String get docSizeLabel;

  /// No description provided for @docStatusActive.
  ///
  /// In de, this message translates to:
  /// **'Aktiv'**
  String get docStatusActive;

  /// No description provided for @docStatusArchived.
  ///
  /// In de, this message translates to:
  /// **'Archiviert'**
  String get docStatusArchived;

  /// No description provided for @docStatusCancelled.
  ///
  /// In de, this message translates to:
  /// **'Gekündigt'**
  String get docStatusCancelled;

  /// No description provided for @docStatusHelper.
  ///
  /// In de, this message translates to:
  /// **'Gekündigte und archivierte Dokumente lösen keine Erinnerungen mehr aus.'**
  String get docStatusHelper;

  /// No description provided for @docTableAddColumn.
  ///
  /// In de, this message translates to:
  /// **'Spalte'**
  String get docTableAddColumn;

  /// No description provided for @docTableAddRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile'**
  String get docTableAddRow;

  /// No description provided for @docTableApply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get docTableApply;

  /// No description provided for @docTableCellHint.
  ///
  /// In de, this message translates to:
  /// **'Zelle'**
  String get docTableCellHint;

  /// No description provided for @docTableEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Tabelle bearbeiten'**
  String get docTableEditTitle;

  /// No description provided for @docTableFirstRowHeader.
  ///
  /// In de, this message translates to:
  /// **'Erste Zeile ist Kopfzeile'**
  String get docTableFirstRowHeader;

  /// No description provided for @docTableHeaderHint.
  ///
  /// In de, this message translates to:
  /// **'Kopf'**
  String get docTableHeaderHint;

  /// No description provided for @docTableRemoveColumn.
  ///
  /// In de, this message translates to:
  /// **'Spalte {index} entfernen'**
  String docTableRemoveColumn(int index);

  /// No description provided for @docTableRemoveRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile {index} entfernen'**
  String docTableRemoveRow(int index);

  /// No description provided for @docTextHint.
  ///
  /// In de, this message translates to:
  /// **'Text des Dokuments'**
  String get docTextHint;

  /// No description provided for @docTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Titel *'**
  String get docTitleLabel;

  /// No description provided for @docTitlePlain.
  ///
  /// In de, this message translates to:
  /// **'Titel'**
  String get docTitlePlain;

  /// No description provided for @docUnknown.
  ///
  /// In de, this message translates to:
  /// **'unbekannt'**
  String get docUnknown;

  /// No description provided for @docWarrantyUntilLabel.
  ///
  /// In de, this message translates to:
  /// **'Garantie endet am'**
  String get docWarrantyUntilLabel;

  /// No description provided for @done.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get edit;

  /// No description provided for @editorCharCountNote.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Zeichen} other{{count} Zeichen}} · Es wird immer der vollständige Text übernommen und exportiert.'**
  String editorCharCountNote(int count);

  /// No description provided for @editorConvertNote.
  ///
  /// In de, this message translates to:
  /// **'Der Text wird vollständig übernommen und als neues Rich-Text-Dokument gespeichert — das Original bleibt unverändert.'**
  String get editorConvertNote;

  /// No description provided for @editorDiscard.
  ///
  /// In de, this message translates to:
  /// **'Verwerfen'**
  String get editorDiscard;

  /// No description provided for @editorDiscardBody.
  ///
  /// In de, this message translates to:
  /// **'Das Dokument wurde geändert, aber nicht gespeichert.'**
  String get editorDiscardBody;

  /// No description provided for @editorDiscardTitle.
  ///
  /// In de, this message translates to:
  /// **'Änderungen verwerfen?'**
  String get editorDiscardTitle;

  /// No description provided for @editorEditDocument.
  ///
  /// In de, this message translates to:
  /// **'Dokument bearbeiten'**
  String get editorEditDocument;

  /// No description provided for @editorEditTable.
  ///
  /// In de, this message translates to:
  /// **'Tabelle bearbeiten'**
  String get editorEditTable;

  /// No description provided for @editorExportDocx.
  ///
  /// In de, this message translates to:
  /// **'Als DOCX exportieren'**
  String get editorExportDocx;

  /// No description provided for @editorExportMarkdown.
  ///
  /// In de, this message translates to:
  /// **'Als Markdown exportieren'**
  String get editorExportMarkdown;

  /// No description provided for @editorExportOp.
  ///
  /// In de, this message translates to:
  /// **'Export'**
  String get editorExportOp;

  /// No description provided for @editorExportPdf.
  ///
  /// In de, this message translates to:
  /// **'Als PDF exportieren'**
  String get editorExportPdf;

  /// No description provided for @editorExportSaved.
  ///
  /// In de, this message translates to:
  /// **'Export gespeichert: {fileName}'**
  String editorExportSaved(String fileName);

  /// No description provided for @editorExportShared.
  ///
  /// In de, this message translates to:
  /// **'Export wird geteilt: {fileName}'**
  String editorExportShared(String fileName);

  /// No description provided for @editorExportTooltip.
  ///
  /// In de, this message translates to:
  /// **'Exportieren'**
  String get editorExportTooltip;

  /// No description provided for @editorFontHuge.
  ///
  /// In de, this message translates to:
  /// **'Sehr groß'**
  String get editorFontHuge;

  /// No description provided for @editorFontLarge.
  ///
  /// In de, this message translates to:
  /// **'Groß'**
  String get editorFontLarge;

  /// No description provided for @editorFontMonospace.
  ///
  /// In de, this message translates to:
  /// **'Festbreite'**
  String get editorFontMonospace;

  /// No description provided for @editorFontSerif.
  ///
  /// In de, this message translates to:
  /// **'Serif'**
  String get editorFontSerif;

  /// No description provided for @editorFontSmall.
  ///
  /// In de, this message translates to:
  /// **'Klein'**
  String get editorFontSmall;

  /// No description provided for @editorImageMissing.
  ///
  /// In de, this message translates to:
  /// **'Bild fehlt im App-Ordner'**
  String get editorImageMissing;

  /// No description provided for @editorImageNotDisplayable.
  ///
  /// In de, this message translates to:
  /// **'Bild kann nicht angezeigt werden'**
  String get editorImageNotDisplayable;

  /// No description provided for @editorImageUnreadable.
  ///
  /// In de, this message translates to:
  /// **'Bild konnte nicht gelesen werden'**
  String get editorImageUnreadable;

  /// No description provided for @editorInsertImage.
  ///
  /// In de, this message translates to:
  /// **'Bild einfügen'**
  String get editorInsertImage;

  /// No description provided for @editorInsertTable.
  ///
  /// In de, this message translates to:
  /// **'Tabelle einfügen'**
  String get editorInsertTable;

  /// No description provided for @editorKeepEditing.
  ///
  /// In de, this message translates to:
  /// **'Weiter bearbeiten'**
  String get editorKeepEditing;

  /// No description provided for @editorLinksOffline.
  ///
  /// In de, this message translates to:
  /// **'Links werden nicht geöffnet — die App arbeitet vollständig offline.'**
  String get editorLinksOffline;

  /// No description provided for @editorLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Dokument konnte nicht geladen werden'**
  String get editorLoadFailed;

  /// No description provided for @editorNewDocument.
  ///
  /// In de, this message translates to:
  /// **'Neues Dokument'**
  String get editorNewDocument;

  /// No description provided for @editorNotRichText.
  ///
  /// In de, this message translates to:
  /// **'Dieses Dokument ist kein Rich-Text-Dokument oder wurde gelöscht.'**
  String get editorNotRichText;

  /// No description provided for @editorNotUtf8.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht umgewandelt werden.'**
  String get editorNotUtf8;

  /// No description provided for @editorOpenInEditor.
  ///
  /// In de, this message translates to:
  /// **'Im Editor öffnen'**
  String get editorOpenInEditor;

  /// No description provided for @editorPlaceholder.
  ///
  /// In de, this message translates to:
  /// **'Text schreiben …'**
  String get editorPlaceholder;

  /// No description provided for @editorSaved.
  ///
  /// In de, this message translates to:
  /// **'Dokument gespeichert.'**
  String get editorSaved;

  /// No description provided for @editorSaving.
  ///
  /// In de, this message translates to:
  /// **'Speichern …'**
  String get editorSaving;

  /// No description provided for @editorTableSize.
  ///
  /// In de, this message translates to:
  /// **'Tabelle {rows}×{cols}'**
  String editorTableSize(int cols, int rows);

  /// No description provided for @editorTableUnreadable.
  ///
  /// In de, this message translates to:
  /// **'Tabelle konnte nicht gelesen werden'**
  String get editorTableUnreadable;

  /// No description provided for @editorTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Titel'**
  String get editorTitleLabel;

  /// No description provided for @emergencyAllergiesLabel.
  ///
  /// In de, this message translates to:
  /// **'Allergien / Unverträglichkeiten'**
  String get emergencyAllergiesLabel;

  /// No description provided for @emergencyBloodTypeLabel.
  ///
  /// In de, this message translates to:
  /// **'Blutgruppe'**
  String get emergencyBloodTypeLabel;

  /// No description provided for @emergencyContact1Label.
  ///
  /// In de, this message translates to:
  /// **'Notfallkontakt 1 (Name, Telefon)'**
  String get emergencyContact1Label;

  /// No description provided for @emergencyContact2Label.
  ///
  /// In de, this message translates to:
  /// **'Notfallkontakt 2 (Name, Telefon)'**
  String get emergencyContact2Label;

  /// No description provided for @emergencyContactsOnlySubject.
  ///
  /// In de, this message translates to:
  /// **'Notfallkarte — Nur Notkontakte'**
  String get emergencyContactsOnlySubject;

  /// No description provided for @emergencyContactsOnlyText.
  ///
  /// In de, this message translates to:
  /// **'Erzeugt eine reduzierte Karte zum Teilen, die ausschließlich Name und die beiden Notkontakte enthält — keine Blutgruppe, keine Medikamente, keine Versicherungsdaten.'**
  String get emergencyContactsOnlyText;

  /// No description provided for @emergencyContactsOnlyTitle.
  ///
  /// In de, this message translates to:
  /// **'Export: Nur Notkontakte'**
  String get emergencyContactsOnlyTitle;

  /// No description provided for @emergencyInsuranceLabel.
  ///
  /// In de, this message translates to:
  /// **'Krankenversicherung'**
  String get emergencyInsuranceLabel;

  /// No description provided for @emergencyMedicationsLabel.
  ///
  /// In de, this message translates to:
  /// **'Medikamente'**
  String get emergencyMedicationsLabel;

  /// No description provided for @emergencyNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get emergencyNameLabel;

  /// No description provided for @emergencyNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Weitere Hinweise'**
  String get emergencyNotesLabel;

  /// No description provided for @emergencyPdfPreviewTab.
  ///
  /// In de, this message translates to:
  /// **'PDF-Vorschau'**
  String get emergencyPdfPreviewTab;

  /// No description provided for @emergencyPolicyNumberLabel.
  ///
  /// In de, this message translates to:
  /// **'Versichertennummer'**
  String get emergencyPolicyNumberLabel;

  /// No description provided for @emergencySaved.
  ///
  /// In de, this message translates to:
  /// **'Notfallkarte gespeichert.'**
  String get emergencySaved;

  /// No description provided for @emergencySensitiveText.
  ///
  /// In de, this message translates to:
  /// **'Die Notfallkarte enthält Gesundheitsdaten. Sie bleibt auf dem Gerät — teile das PDF nur bewusst mit vertrauenswürdigen Personen.'**
  String get emergencySensitiveText;

  /// No description provided for @emergencySensitiveTitle.
  ///
  /// In de, this message translates to:
  /// **'Sensible Daten'**
  String get emergencySensitiveTitle;

  /// No description provided for @emergencyShareContactsOnly.
  ///
  /// In de, this message translates to:
  /// **'Nur Notkontakte als PDF teilen'**
  String get emergencyShareContactsOnly;

  /// No description provided for @emergencySharePdfTooltip.
  ///
  /// In de, this message translates to:
  /// **'PDF teilen'**
  String get emergencySharePdfTooltip;

  /// No description provided for @emergencyTitle.
  ///
  /// In de, this message translates to:
  /// **'Notfallkarte'**
  String get emergencyTitle;

  /// No description provided for @errBackupFromNewerVersion.
  ///
  /// In de, this message translates to:
  /// **'Das Backup stammt aus einer neueren App-Version (Schema {backupVersion}, unterstützt: {supportedVersion}). Bitte zuerst die App aktualisieren.'**
  String errBackupFromNewerVersion(int backupVersion, int supportedVersion);

  /// No description provided for @errCropEmpty.
  ///
  /// In de, this message translates to:
  /// **'Der Zuschnitt-Bereich ist leer.'**
  String get errCropEmpty;

  /// No description provided for @errDocxInvalidZip.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist kein gültiges DOCX (ZIP defekt).'**
  String get errDocxInvalidZip;

  /// No description provided for @errDocxMissingEntry.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist kein gültiges DOCX ({entry} fehlt).'**
  String errDocxMissingEntry(String entry);

  /// No description provided for @errDocxParagraphMissing.
  ///
  /// In de, this message translates to:
  /// **'Absatz {index} existiert nicht ({total} Absätze).'**
  String errDocxParagraphMissing(int index, int total);

  /// No description provided for @errDocxUnreadable.
  ///
  /// In de, this message translates to:
  /// **'Das DOCX-Dokument konnte nicht gelesen werden.'**
  String get errDocxUnreadable;

  /// No description provided for @errDocxValidationCountChanged.
  ///
  /// In de, this message translates to:
  /// **'Validierung fehlgeschlagen: Absatzanzahl hat sich geändert.'**
  String get errDocxValidationCountChanged;

  /// No description provided for @errDocxValidationParagraph.
  ///
  /// In de, this message translates to:
  /// **'Validierung fehlgeschlagen: Absatz {index} wurde nicht korrekt geschrieben.'**
  String errDocxValidationParagraph(int index);

  /// No description provided for @errElementOutsidePage.
  ///
  /// In de, this message translates to:
  /// **'Ein Element liegt außerhalb der Seite.'**
  String get errElementOutsidePage;

  /// No description provided for @errElementSizeInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ein Element hat keine gültige Größe.'**
  String get errElementSizeInvalid;

  /// No description provided for @errFontSizePositive.
  ///
  /// In de, this message translates to:
  /// **'Die Schriftgröße muss größer als 0 sein.'**
  String get errFontSizePositive;

  /// No description provided for @errHandoverNotSigned.
  ///
  /// In de, this message translates to:
  /// **'Diese Übergabe ist nicht unterschrieben.'**
  String get errHandoverNotSigned;

  /// No description provided for @errImageAspectInvalid.
  ///
  /// In de, this message translates to:
  /// **'Das Seitenverhältnis des Bildes ist ungültig.'**
  String get errImageAspectInvalid;

  /// No description provided for @errImageUnreadable.
  ///
  /// In de, this message translates to:
  /// **'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).'**
  String get errImageUnreadable;

  /// No description provided for @errIntegrityCheckFailed.
  ///
  /// In de, this message translates to:
  /// **'Integritätsprüfung fehlgeschlagen: {count} Foto(s) stimmen nicht mit dem gespeicherten Hash überein. Das Protokoll wird nicht unterschrieben.'**
  String errIntegrityCheckFailed(int count);

  /// No description provided for @errLinkCycle.
  ///
  /// In de, this message translates to:
  /// **'Diese Verknüpfung würde einen Kreis im Vertrags-Stammbaum erzeugen und wird deshalb abgelehnt.'**
  String get errLinkCycle;

  /// No description provided for @errLinkDocumentsMissing.
  ///
  /// In de, this message translates to:
  /// **'Beide Dokumente der Verknüpfung müssen im Tresor vorhanden sein.'**
  String get errLinkDocumentsMissing;

  /// No description provided for @errLinkDuplicate.
  ///
  /// In de, this message translates to:
  /// **'Diese Verknüpfung gibt es bereits.'**
  String get errLinkDuplicate;

  /// No description provided for @errLinkSelfReference.
  ///
  /// In de, this message translates to:
  /// **'Ein Dokument kann nicht auf sich selbst verweisen.'**
  String get errLinkSelfReference;

  /// No description provided for @errLinkUnknownRelation.
  ///
  /// In de, this message translates to:
  /// **'Unbekannte Verknüpfungs-Art.'**
  String get errLinkUnknownRelation;

  /// No description provided for @errMergeMinTwo.
  ///
  /// In de, this message translates to:
  /// **'Zum Zusammenführen sind mindestens 2 PDFs nötig.'**
  String get errMergeMinTwo;

  /// No description provided for @errNoPagesToMerge.
  ///
  /// In de, this message translates to:
  /// **'Keine Seiten zum Zusammenführen.'**
  String get errNoPagesToMerge;

  /// No description provided for @errNoRedactAreas.
  ///
  /// In de, this message translates to:
  /// **'Keine Schwärzungsbereiche angegeben.'**
  String get errNoRedactAreas;

  /// No description provided for @errPageSizeInvalid.
  ///
  /// In de, this message translates to:
  /// **'Die Seitengröße ist ungültig.'**
  String get errPageSizeInvalid;

  /// No description provided for @errPasswordTooShort.
  ///
  /// In de, this message translates to:
  /// **'Das Passwort muss mindestens 10 Zeichen lang sein.'**
  String get errPasswordTooShort;

  /// No description provided for @errSelectArea.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens einen Bereich auswählen.'**
  String get errSelectArea;

  /// No description provided for @errSelectObjects.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens ein Objekt auswählen.'**
  String get errSelectObjects;

  /// No description provided for @errSignatureNameRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Namen für die Signatur angeben.'**
  String get errSignatureNameRequired;

  /// No description provided for @errVaultAuth.
  ///
  /// In de, this message translates to:
  /// **'Passwort falsch oder Datei beschädigt.'**
  String get errVaultAuth;

  /// No description provided for @errVaultChecksumMismatch.
  ///
  /// In de, this message translates to:
  /// **'Prüfsumme des Backup-Inhalts stimmt nicht überein.'**
  String get errVaultChecksumMismatch;

  /// No description provided for @errVaultContentDamaged.
  ///
  /// In de, this message translates to:
  /// **'Backup-Inhalt ist beschädigt.'**
  String get errVaultContentDamaged;

  /// No description provided for @errVaultFileTooShort.
  ///
  /// In de, this message translates to:
  /// **'Datei ist zu kurz für ein .utvault-Backup.'**
  String get errVaultFileTooShort;

  /// No description provided for @errVaultHeaderDamaged.
  ///
  /// In de, this message translates to:
  /// **'Backup-Header ist beschädigt.'**
  String get errVaultHeaderDamaged;

  /// No description provided for @errVaultInvalidFile.
  ///
  /// In de, this message translates to:
  /// **'Keine gültige .utvault-Datei.'**
  String get errVaultInvalidFile;

  /// No description provided for @errVaultUnknownFormatVersion.
  ///
  /// In de, this message translates to:
  /// **'Unbekannte Formatversion {version}.'**
  String errVaultUnknownFormatVersion(int version);

  /// No description provided for @errVaultUnknownKdf.
  ///
  /// In de, this message translates to:
  /// **'Unbekanntes KDF-Verfahren: {kdfType}'**
  String errVaultUnknownKdf(String kdfType);

  /// No description provided for @galleryAreaCareer.
  ///
  /// In de, this message translates to:
  /// **'Beruf & Bewerbung'**
  String get galleryAreaCareer;

  /// No description provided for @galleryAreaHousing.
  ///
  /// In de, this message translates to:
  /// **'Wohnen & Übergabe'**
  String get galleryAreaHousing;

  /// No description provided for @galleryAreaLegal.
  ///
  /// In de, this message translates to:
  /// **'Recht & Vollmachten'**
  String get galleryAreaLegal;

  /// No description provided for @galleryAreaMoney.
  ///
  /// In de, this message translates to:
  /// **'Geld & Geschäft'**
  String get galleryAreaMoney;

  /// No description provided for @galleryAreaMoving.
  ///
  /// In de, this message translates to:
  /// **'Umzug'**
  String get galleryAreaMoving;

  /// No description provided for @galleryAreaOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get galleryAreaOther;

  /// No description provided for @galleryAreaPrivate.
  ///
  /// In de, this message translates to:
  /// **'Privat & Feiern'**
  String get galleryAreaPrivate;

  /// No description provided for @galleryAreaTerminations.
  ///
  /// In de, this message translates to:
  /// **'Kündigungen'**
  String get galleryAreaTerminations;

  /// No description provided for @galleryAreaWork.
  ///
  /// In de, this message translates to:
  /// **'Arbeit & Organisation'**
  String get galleryAreaWork;

  /// No description provided for @galleryDeleteDocumentMessage.
  ///
  /// In de, this message translates to:
  /// **'„{title}“ wird gelöscht. Ein bereits im Tresor gespeichertes PDF bleibt dort erhalten.'**
  String galleryDeleteDocumentMessage(String title);

  /// No description provided for @galleryDeleteDocumentTitle.
  ///
  /// In de, this message translates to:
  /// **'Dokument löschen?'**
  String get galleryDeleteDocumentTitle;

  /// No description provided for @galleryDeleteDocumentTooltip.
  ///
  /// In de, this message translates to:
  /// **'Dokument löschen'**
  String get galleryDeleteDocumentTooltip;

  /// No description provided for @galleryDeleteDraftTitle.
  ///
  /// In de, this message translates to:
  /// **'Entwurf löschen?'**
  String get galleryDeleteDraftTitle;

  /// No description provided for @galleryDeleteDraftTooltip.
  ///
  /// In de, this message translates to:
  /// **'Entwurf löschen'**
  String get galleryDeleteDraftTooltip;

  /// No description provided for @galleryDeletePackageMessage.
  ///
  /// In de, this message translates to:
  /// **'„{title}“ wird entfernt. Gespeicherte Entwürfe bleiben bestehen, lassen sich aber ohne das Paket nicht mehr öffnen.'**
  String galleryDeletePackageMessage(String title);

  /// No description provided for @galleryDeletePackageTitle.
  ///
  /// In de, this message translates to:
  /// **'Paket löschen?'**
  String get galleryDeletePackageTitle;

  /// No description provided for @galleryDeletePackageTooltip.
  ///
  /// In de, this message translates to:
  /// **'Importiertes Paket löschen'**
  String get galleryDeletePackageTooltip;

  /// No description provided for @galleryDesignCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Design} other{{count} Designs}}'**
  String galleryDesignCount(int count);

  /// No description provided for @galleryDocSubtitle.
  ///
  /// In de, this message translates to:
  /// **'{templateTitle} · Design: {designName}'**
  String galleryDocSubtitle(String designName, String templateTitle);

  /// No description provided for @galleryDocumentDeleted.
  ///
  /// In de, this message translates to:
  /// **'Dokument gelöscht.'**
  String get galleryDocumentDeleted;

  /// No description provided for @galleryHtmlTemplate.
  ///
  /// In de, this message translates to:
  /// **'HTML-Vorlage'**
  String get galleryHtmlTemplate;

  /// No description provided for @galleryHtmlVaultSuffix.
  ///
  /// In de, this message translates to:
  /// **' · PDF im Tresor'**
  String get galleryHtmlVaultSuffix;

  /// No description provided for @galleryImportRejected.
  ///
  /// In de, this message translates to:
  /// **'Import abgelehnt'**
  String get galleryImportRejected;

  /// No description provided for @galleryImportSuccess.
  ///
  /// In de, this message translates to:
  /// **'Vorlage „{title}“ importiert und geprüft.'**
  String galleryImportSuccess(String title);

  /// No description provided for @galleryImportZip.
  ///
  /// In de, this message translates to:
  /// **'Eigenes Vorlagen-Paket importieren (ZIP)'**
  String get galleryImportZip;

  /// No description provided for @galleryImportedPackage.
  ///
  /// In de, this message translates to:
  /// **'Importiertes Paket'**
  String get galleryImportedPackage;

  /// No description provided for @galleryInVaultSuffix.
  ///
  /// In de, this message translates to:
  /// **' · im Tresor gespeichert'**
  String get galleryInVaultSuffix;

  /// No description provided for @galleryIntro.
  ///
  /// In de, this message translates to:
  /// **'Erst ein Design wählen, dann das Formular ausfüllen — der Text ist danach frei editierbar. Alles bleibt offline auf diesem Gerät. Einträge mit HTML-Badge sind Vorlagen der lokalen HTML-Engine (Formular, Direkt-Bearbeitung und Schwarz-Weiß-Druckmodus).'**
  String get galleryIntro;

  /// No description provided for @galleryLoadError.
  ///
  /// In de, this message translates to:
  /// **'Fehler beim Laden'**
  String get galleryLoadError;

  /// No description provided for @galleryLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Vorlagen konnten nicht geladen werden'**
  String get galleryLoadFailed;

  /// No description provided for @galleryMyDocuments.
  ///
  /// In de, this message translates to:
  /// **'Meine Dokumente'**
  String get galleryMyDocuments;

  /// No description provided for @galleryMyHtmlDrafts.
  ///
  /// In de, this message translates to:
  /// **'Meine HTML-Entwürfe'**
  String get galleryMyHtmlDrafts;

  /// No description provided for @galleryNoDocuments.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Dokumente. Wähle oben eine Vorlage, um das erste zu erstellen.'**
  String get galleryNoDocuments;

  /// No description provided for @galleryTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorlagen & Designs'**
  String get galleryTitle;

  /// No description provided for @handoverAddressLabel.
  ///
  /// In de, this message translates to:
  /// **'Adresse der Wohnung *'**
  String get handoverAddressLabel;

  /// No description provided for @handoverAddressRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte Adresse eingeben'**
  String get handoverAddressRequired;

  /// No description provided for @handoverClose.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get handoverClose;

  /// No description provided for @handoverCompareBanner.
  ///
  /// In de, this message translates to:
  /// **'Der Bericht vergleicht Räume und Mängel des Einzugs mit diesem Auszug und rechnet die Reparaturkosten neuer Mängel gegen die Kaution (Ledger, Bereich Kaution).'**
  String get handoverCompareBanner;

  /// No description provided for @handoverCompareFailed.
  ///
  /// In de, this message translates to:
  /// **'Vergleich fehlgeschlagen'**
  String get handoverCompareFailed;

  /// No description provided for @handoverCompareNoMoveIn.
  ///
  /// In de, this message translates to:
  /// **'Zu dieser Auszugs-Übergabe wurde keine Einzugs-Übergabe gefunden (gleicher Umzug oder gleiche Adresse). Bitte zuerst die Einzugs-Übergabe erfassen.'**
  String get handoverCompareNoMoveIn;

  /// No description provided for @handoverCompareSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Einzug gegen Auszug vergleichen, Reparaturkosten gegen die Kaution abrechnen (PDF)'**
  String get handoverCompareSubtitle;

  /// No description provided for @handoverCompareTitle.
  ///
  /// In de, this message translates to:
  /// **'Vergleich + Kaution'**
  String get handoverCompareTitle;

  /// No description provided for @handoverDateLabel.
  ///
  /// In de, this message translates to:
  /// **'Datum der Übergabe'**
  String get handoverDateLabel;

  /// No description provided for @handoverDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Die Übergabe „{address}“ wird mit allen Räumen, Mängeln, Fotos, Zählerständen und Schlüsseln endgültig gelöscht. Das kann nicht rückgängig gemacht werden.'**
  String handoverDeleteMessage(String address);

  /// No description provided for @handoverDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabe löschen?'**
  String get handoverDeleteTitle;

  /// No description provided for @handoverDepositSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Betrag, Zahlungs-/Rückzahlungsstand, eigene Fristen und verknüpfte Dokumente'**
  String get handoverDepositSubtitle;

  /// No description provided for @handoverDeviationsText.
  ///
  /// In de, this message translates to:
  /// **'Diese Komponenten stimmen nicht mehr mit dem Stand bei der Unterschrift überein. Tippe auf eine Komponente, um zur Stelle zu springen:'**
  String get handoverDeviationsText;

  /// No description provided for @handoverDeviationsTitle.
  ///
  /// In de, this message translates to:
  /// **'Abweichung gefunden'**
  String get handoverDeviationsTitle;

  /// No description provided for @handoverEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabe bearbeiten'**
  String get handoverEditTitle;

  /// No description provided for @handoverHashChanges.
  ///
  /// In de, this message translates to:
  /// **'Hash: {hash}\nÄnderungen sind nur als neue Version möglich.'**
  String handoverHashChanges(String hash);

  /// No description provided for @handoverKeysSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Typ, Anzahl, Beschriftung, übergeben ja/nein'**
  String get handoverKeysSubtitle;

  /// No description provided for @handoverLandlordLabel.
  ///
  /// In de, this message translates to:
  /// **'Vermieter/in'**
  String get handoverLandlordLabel;

  /// No description provided for @handoverLandlordSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Einseitige Bestätigung für die Anmeldung beim Bürgeramt, aus den Protokolldaten vorbefüllt (PDF)'**
  String get handoverLandlordSubtitle;

  /// No description provided for @handoverLandlordTitle.
  ///
  /// In de, this message translates to:
  /// **'Wohnungsgeberbestätigung'**
  String get handoverLandlordTitle;

  /// No description provided for @handoverLedgerSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Lokales Ledger — kein Konto, keine IBAN nötig'**
  String get handoverLedgerSubtitle;

  /// No description provided for @handoverLedgerTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution & Miete'**
  String get handoverLedgerTitle;

  /// No description provided for @handoverListEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Übergabe.\nLege deine erste Übergabe an — Räume, Zähler und Schlüssel werden Schritt für Schritt erfasst.'**
  String get handoverListEmpty;

  /// No description provided for @handoverListTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergaben'**
  String get handoverListTitle;

  /// No description provided for @handoverLockedText.
  ///
  /// In de, this message translates to:
  /// **'Diese Übergabe kann nicht mehr geändert werden. Für Korrekturen bitte eine neue Version erstellen.'**
  String get handoverLockedText;

  /// No description provided for @handoverMeterCourseSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Ablesungen je Zähler über alle Übergaben, mit Verbrauchsdifferenzen und Kurve'**
  String get handoverMeterCourseSubtitle;

  /// No description provided for @handoverMetersSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Strom, Gas, Wasser, Heizung — mit Plausibilitätsprüfung'**
  String get handoverMetersSubtitle;

  /// No description provided for @handoverMoveIn.
  ///
  /// In de, this message translates to:
  /// **'Einzug'**
  String get handoverMoveIn;

  /// No description provided for @handoverMoveOut.
  ///
  /// In de, this message translates to:
  /// **'Auszug'**
  String get handoverMoveOut;

  /// No description provided for @handoverNew.
  ///
  /// In de, this message translates to:
  /// **'Übergabe'**
  String get handoverNew;

  /// No description provided for @handoverNewTitle.
  ///
  /// In de, this message translates to:
  /// **'Neue Übergabe'**
  String get handoverNewTitle;

  /// No description provided for @handoverNewVersionSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Kopiert alle Inhalte in eine neue, bearbeitbare Übergabe; die alte Version bleibt unverändert erhalten.'**
  String get handoverNewVersionSubtitle;

  /// No description provided for @handoverNewVersionTitle.
  ///
  /// In de, this message translates to:
  /// **'Neue Version erstellen'**
  String get handoverNewVersionTitle;

  /// No description provided for @handoverNoAddress.
  ///
  /// In de, this message translates to:
  /// **'(ohne Adresse)'**
  String get handoverNoAddress;

  /// No description provided for @handoverNoHandoverYet.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Übergabe vorhanden.'**
  String get handoverNoHandoverYet;

  /// No description provided for @handoverNoPreset.
  ///
  /// In de, this message translates to:
  /// **'Kein Preset — Standardräume'**
  String get handoverNoPreset;

  /// No description provided for @handoverNotFound.
  ///
  /// In de, this message translates to:
  /// **'Übergabe nicht gefunden.'**
  String get handoverNotFound;

  /// No description provided for @handoverNotesLabel.
  ///
  /// In de, this message translates to:
  /// **'Anmerkungen'**
  String get handoverNotesLabel;

  /// No description provided for @handoverOpenHtmlTemplate.
  ///
  /// In de, this message translates to:
  /// **'Als HTML-Vorlage öffnen (mit S/W-Export)'**
  String get handoverOpenHtmlTemplate;

  /// No description provided for @handoverOpenStatus.
  ///
  /// In de, this message translates to:
  /// **'offen'**
  String get handoverOpenStatus;

  /// No description provided for @handoverPdfIntegrityWarning.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Achtung: 1 Foto stimmt nicht mit dem gespeicherten Hash überein oder fehlt.} other{Achtung: {count} Fotos stimmen nicht mit dem gespeicherten Hash überein oder fehlen.}} Das Protokoll kann so nicht als unverändert gelten.'**
  String handoverPdfIntegrityWarning(int count);

  /// No description provided for @handoverPdfLockedNote.
  ///
  /// In de, this message translates to:
  /// **'Diese Übergabe ist unterschrieben und gesperrt. Die Vorlage erzeugt ein neues Dokument; das Original bleibt unverändert.'**
  String get handoverPdfLockedNote;

  /// No description provided for @handoverPdfRecheck.
  ///
  /// In de, this message translates to:
  /// **'Erneut prüfen'**
  String get handoverPdfRecheck;

  /// No description provided for @handoverPdfSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Erstellen, prüfen und teilen (mit Hashkette)'**
  String get handoverPdfSubtitle;

  /// No description provided for @handoverPdfTemplateTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabeprotokoll – {address}'**
  String handoverPdfTemplateTitle(String address);

  /// No description provided for @handoverPdfTitle.
  ///
  /// In de, this message translates to:
  /// **'Protokoll-PDF'**
  String get handoverPdfTitle;

  /// No description provided for @handoverPdfUnsignedBanner.
  ///
  /// In de, this message translates to:
  /// **'Diese Übergabe ist noch nicht unterschrieben. Das PDF zeigt „nicht unterschrieben“ und keine Hashkette.'**
  String get handoverPdfUnsignedBanner;

  /// No description provided for @handoverPresetAdd.
  ///
  /// In de, this message translates to:
  /// **'Preset'**
  String get handoverPresetAdd;

  /// No description provided for @handoverPresetChooseHandover.
  ///
  /// In de, this message translates to:
  /// **'Übergabe wählen'**
  String get handoverPresetChooseHandover;

  /// No description provided for @handoverPresetCreate.
  ///
  /// In de, this message translates to:
  /// **'Erstellen'**
  String get handoverPresetCreate;

  /// No description provided for @handoverPresetCreateTitle.
  ///
  /// In de, this message translates to:
  /// **'Preset anlegen'**
  String get handoverPresetCreateTitle;

  /// No description provided for @handoverPresetCreated.
  ///
  /// In de, this message translates to:
  /// **'Preset „{name}“ erstellt.'**
  String handoverPresetCreated(String name);

  /// No description provided for @handoverPresetDefaultName.
  ///
  /// In de, this message translates to:
  /// **'Preset'**
  String get handoverPresetDefaultName;

  /// No description provided for @handoverPresetDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Preset „{name}“ wird gelöscht. Bereits erstellte Übergaben bleiben unverändert.'**
  String handoverPresetDeleteMessage(String name);

  /// No description provided for @handoverPresetDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Preset löschen?'**
  String get handoverPresetDeleteTitle;

  /// No description provided for @handoverPresetEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Preset bearbeiten'**
  String get handoverPresetEditTitle;

  /// No description provided for @handoverPresetFromHandover.
  ///
  /// In de, this message translates to:
  /// **'Aus Übergabe erstellen'**
  String get handoverPresetFromHandover;

  /// No description provided for @handoverPresetFromSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Räume und Zähler einer Übergabe übernehmen'**
  String get handoverPresetFromSubtitle;

  /// No description provided for @handoverPresetHelper.
  ///
  /// In de, this message translates to:
  /// **'Füllt Räume und Zähler der neuen Übergabe vor'**
  String get handoverPresetHelper;

  /// No description provided for @handoverPresetLabel.
  ///
  /// In de, this message translates to:
  /// **'Wohnungs-Preset (optional)'**
  String get handoverPresetLabel;

  /// No description provided for @handoverPresetManual.
  ///
  /// In de, this message translates to:
  /// **'Manuell anlegen'**
  String get handoverPresetManual;

  /// No description provided for @handoverPresetManualSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Name und Räume eingeben'**
  String get handoverPresetManualSubtitle;

  /// No description provided for @handoverPresetMetersKept.
  ///
  /// In de, this message translates to:
  /// **'Zähler des Presets bleiben erhalten. Zähler änderst du am einfachsten über „Aus Übergabe erstellen“.'**
  String get handoverPresetMetersKept;

  /// No description provided for @handoverPresetMetersLine.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Zähler} other{{count} Zähler}}: {meters}'**
  String handoverPresetMetersLine(int count, String meters);

  /// No description provided for @handoverPresetNameFrom.
  ///
  /// In de, this message translates to:
  /// **'Preset: {address}'**
  String handoverPresetNameFrom(String address);

  /// No description provided for @handoverPresetNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name des Presets'**
  String get handoverPresetNameLabel;

  /// No description provided for @handoverPresetNameRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Namen eingeben.'**
  String get handoverPresetNameRequired;

  /// No description provided for @handoverPresetNameStarLabel.
  ///
  /// In de, this message translates to:
  /// **'Name *'**
  String get handoverPresetNameStarLabel;

  /// No description provided for @handoverPresetNameTitle.
  ///
  /// In de, this message translates to:
  /// **'Preset benennen'**
  String get handoverPresetNameTitle;

  /// No description provided for @handoverPresetRoomsHint.
  ///
  /// In de, this message translates to:
  /// **'Küche\nBad\nFlur'**
  String get handoverPresetRoomsHint;

  /// No description provided for @handoverPresetRoomsLabel.
  ///
  /// In de, this message translates to:
  /// **'Räume (einer pro Zeile)'**
  String get handoverPresetRoomsLabel;

  /// No description provided for @handoverPresetRoomsLine.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Raum} other{{count} Räume}}: {rooms}'**
  String handoverPresetRoomsLine(int count, String rooms);

  /// No description provided for @handoverPresetsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Presets.\nLege ein Preset an oder erstelle eines aus einer bestehenden Übergabe — neue Übergaben werden damit mit einem Tipp vorbefüllt.'**
  String get handoverPresetsEmpty;

  /// No description provided for @handoverPresetsTitle.
  ///
  /// In de, this message translates to:
  /// **'Wohnungs-Presets'**
  String get handoverPresetsTitle;

  /// No description provided for @handoverRoomsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Raum für Raum prüfen, Mängel mit Fotos erfassen'**
  String get handoverRoomsSubtitle;

  /// No description provided for @handoverSaving.
  ///
  /// In de, this message translates to:
  /// **'Speichern …'**
  String get handoverSaving;

  /// No description provided for @handoverSignedLocked.
  ///
  /// In de, this message translates to:
  /// **'Unterschrieben und gesperrt'**
  String get handoverSignedLocked;

  /// No description provided for @handoverSignedStatus.
  ///
  /// In de, this message translates to:
  /// **'unterschrieben'**
  String get handoverSignedStatus;

  /// No description provided for @handoverTenantLabel.
  ///
  /// In de, this message translates to:
  /// **'Mieter/in'**
  String get handoverTenantLabel;

  /// No description provided for @handoverTenantLine.
  ///
  /// In de, this message translates to:
  /// **'Mieter/in: {tenant} · Vermieter/in: {landlord}'**
  String handoverTenantLine(String landlord, String tenant);

  /// No description provided for @handoverTimelineSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Beweis-Verlauf aller Mängel dieser Wohnung über Einzug und Auszug hinweg'**
  String get handoverTimelineSubtitle;

  /// No description provided for @handoverTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabe'**
  String get handoverTitle;

  /// No description provided for @handoverVerifyMismatchLegacy.
  ///
  /// In de, this message translates to:
  /// **'Abweichung gefunden: Die gespeicherten Daten stimmen nicht mehr mit dem Protokoll-Hash überein. Für diese Übergabe liegen keine Komponenten-Hashes vor (Altbestand), daher kann die Stelle nicht genauer bestimmt werden.'**
  String get handoverVerifyMismatchLegacy;

  /// No description provided for @handoverVerifyOperation.
  ///
  /// In de, this message translates to:
  /// **'Prüfung'**
  String get handoverVerifyOperation;

  /// No description provided for @handoverVerifySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Hashkette und Foto-Hashes neu berechnen und vergleichen'**
  String get handoverVerifySubtitle;

  /// No description provided for @handoverVerifySuccess.
  ///
  /// In de, this message translates to:
  /// **'Prüfung erfolgreich: Die Hashkette stimmt überein.'**
  String get handoverVerifySuccess;

  /// No description provided for @handoverVerifyTitle.
  ///
  /// In de, this message translates to:
  /// **'Protokoll prüfen'**
  String get handoverVerifyTitle;

  /// No description provided for @healthAuditFailedFallback.
  ///
  /// In de, this message translates to:
  /// **'Der Audit konnte nicht ausgeführt werden.'**
  String get healthAuditFailedFallback;

  /// No description provided for @healthDeleteAction.
  ///
  /// In de, this message translates to:
  /// **'Löschen …'**
  String get healthDeleteAction;

  /// No description provided for @healthDeleteOrphansIntro.
  ///
  /// In de, this message translates to:
  /// **'{count} Datei(en) ohne Datenbank-Eintrag werden endgültig gelöscht:\n\n{listed}'**
  String healthDeleteOrphansIntro(int count, String listed);

  /// No description provided for @healthDeleteOrphansIrreversible.
  ///
  /// In de, this message translates to:
  /// **'\n\nDas kann nicht rückgängig gemacht werden.'**
  String get healthDeleteOrphansIrreversible;

  /// No description provided for @healthDeleteOrphansMore.
  ///
  /// In de, this message translates to:
  /// **'\n… und {count} weitere'**
  String healthDeleteOrphansMore(int count);

  /// No description provided for @healthDeleteOrphansSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Listet die Dateien vorher auf und löscht erst nach deiner ausdrücklichen Bestätigung im Dialog.'**
  String get healthDeleteOrphansSubtitle;

  /// No description provided for @healthDeleteOrphansTitle.
  ///
  /// In de, this message translates to:
  /// **'Verwaiste Dateien löschen?'**
  String get healthDeleteOrphansTitle;

  /// No description provided for @healthDeleteOrphansTitleCount.
  ///
  /// In de, this message translates to:
  /// **'Verwaiste Dateien löschen ({count})'**
  String healthDeleteOrphansTitleCount(int count);

  /// No description provided for @healthDeletePermanently.
  ///
  /// In de, this message translates to:
  /// **'Endgültig löschen'**
  String get healthDeletePermanently;

  /// No description provided for @healthDeletedMessage.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 verwaiste Datei gelöscht.} other{{count} verwaiste Dateien gelöscht.}}'**
  String healthDeletedMessage(int count);

  /// No description provided for @healthDeletedPartialMessage.
  ///
  /// In de, this message translates to:
  /// **'{deleted} gelöscht, {failed} konnten nicht gelöscht werden.'**
  String healthDeletedPartialMessage(int deleted, int failed);

  /// No description provided for @healthNoResult.
  ///
  /// In de, this message translates to:
  /// **'Kein Audit-Ergebnis verfügbar.'**
  String get healthNoResult;

  /// No description provided for @healthOverallSummary.
  ///
  /// In de, this message translates to:
  /// **'{ok} OK · {warnings} Warnung(en) · {errors} Fehler. Der Audit ist rein lesend und verändert nichts.'**
  String healthOverallSummary(int errors, int ok, int warnings);

  /// No description provided for @healthOverallTitle.
  ///
  /// In de, this message translates to:
  /// **'Gesamtergebnis: {label}'**
  String healthOverallTitle(String label);

  /// No description provided for @healthRepairNote.
  ///
  /// In de, this message translates to:
  /// **'Nur auf deine ausdrückliche Aktion — der Audit selbst repariert und löscht nichts.'**
  String get healthRepairNote;

  /// No description provided for @healthRepairSection.
  ///
  /// In de, this message translates to:
  /// **'Reparatur-Aktionen'**
  String get healthRepairSection;

  /// No description provided for @healthRerunTooltip.
  ///
  /// In de, this message translates to:
  /// **'Audit erneut ausführen'**
  String get healthRerunTooltip;

  /// No description provided for @healthRescheduleAction.
  ///
  /// In de, this message translates to:
  /// **'Neu planen'**
  String get healthRescheduleAction;

  /// No description provided for @healthRescheduleFailedFallback.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen konnten nicht neu geplant werden. Bitte versuche es erneut.'**
  String get healthRescheduleFailedFallback;

  /// No description provided for @healthRescheduleSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Plant alle Erinnerungen aus dem aktuellen Datenbestand neu (ReminderSync.rescheduleAll).'**
  String get healthRescheduleSubtitle;

  /// No description provided for @healthRescheduleSuccess.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen wurden neu geplant. Hinweis: Fehler des Benachrichtigungs-Plugins werden von der Erinnerungs-Synchronisation intern protokolliert und nicht als Ausnahme weitergereicht — ein stiller Plugin-Fehler kann hier daher nicht einzeln ausgewiesen werden.'**
  String get healthRescheduleSuccess;

  /// No description provided for @healthRescheduleTitle.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen neu planen'**
  String get healthRescheduleTitle;

  /// No description provided for @healthStatusOk.
  ///
  /// In de, this message translates to:
  /// **'OK'**
  String get healthStatusOk;

  /// No description provided for @healthStatusWarning.
  ///
  /// In de, this message translates to:
  /// **'Warnung'**
  String get healthStatusWarning;

  /// No description provided for @healthTitle.
  ///
  /// In de, this message translates to:
  /// **'Gesundheits- & Schutz-Audit'**
  String get healthTitle;

  /// No description provided for @htmlAddRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile hinzufügen'**
  String get htmlAddRow;

  /// No description provided for @htmlBack.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get htmlBack;

  /// No description provided for @htmlBlockDivider.
  ///
  /// In de, this message translates to:
  /// **'Trennlinie'**
  String get htmlBlockDivider;

  /// No description provided for @htmlBlockHeading.
  ///
  /// In de, this message translates to:
  /// **'Überschrift {level}'**
  String htmlBlockHeading(int level);

  /// No description provided for @htmlBlockList.
  ///
  /// In de, this message translates to:
  /// **'Liste'**
  String get htmlBlockList;

  /// No description provided for @htmlBlockNotEditable.
  ///
  /// In de, this message translates to:
  /// **'Dieser Blocktyp wird im Formular gepflegt und kann hier nur verschoben oder gelöscht werden.'**
  String get htmlBlockNotEditable;

  /// No description provided for @htmlBlockPageBreak.
  ///
  /// In de, this message translates to:
  /// **'Seitenumbruch'**
  String get htmlBlockPageBreak;

  /// No description provided for @htmlBlockParagraph.
  ///
  /// In de, this message translates to:
  /// **'Absatz'**
  String get htmlBlockParagraph;

  /// No description provided for @htmlBlockSignature.
  ///
  /// In de, this message translates to:
  /// **'Unterschrift'**
  String get htmlBlockSignature;

  /// No description provided for @htmlBlockTable.
  ///
  /// In de, this message translates to:
  /// **'Tabelle'**
  String get htmlBlockTable;

  /// No description provided for @htmlBlocksStale.
  ///
  /// In de, this message translates to:
  /// **'Das Formular wurde geändert. Die Blöcke unten sind noch der alte Stand.'**
  String get htmlBlocksStale;

  /// No description provided for @htmlBwDescription.
  ///
  /// In de, this message translates to:
  /// **'Striktes Schwarz-Weiß: Text reines Schwarz, Flächen weiß (Tabellenköpfe hellgrau), Linien schwarz — für sauberen Ausdruck und handschriftliches Ausfüllen.'**
  String get htmlBwDescription;

  /// No description provided for @htmlBwMode.
  ///
  /// In de, this message translates to:
  /// **'Schwarz-Weiß (Druck)'**
  String get htmlBwMode;

  /// No description provided for @htmlChangeKindChanged.
  ///
  /// In de, this message translates to:
  /// **'geändert'**
  String get htmlChangeKindChanged;

  /// No description provided for @htmlChangeKindNew.
  ///
  /// In de, this message translates to:
  /// **'neu'**
  String get htmlChangeKindNew;

  /// No description provided for @htmlChangeKindRemoved.
  ///
  /// In de, this message translates to:
  /// **'entfernt'**
  String get htmlChangeKindRemoved;

  /// No description provided for @htmlClose.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get htmlClose;

  /// No description provided for @htmlColorDescription.
  ///
  /// In de, this message translates to:
  /// **'Farbvorschau wie im Design der Vorlage. Für Ausdrucke auf S/W-Druckern lohnt der Schwarz-Weiß-Modus.'**
  String get htmlColorDescription;

  /// No description provided for @htmlColorMode.
  ///
  /// In de, this message translates to:
  /// **'Farbe'**
  String get htmlColorMode;

  /// No description provided for @htmlColumnLabel.
  ///
  /// In de, this message translates to:
  /// **'Spalte {number}'**
  String htmlColumnLabel(int number);

  /// No description provided for @htmlCompleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Bitte noch vervollständigen'**
  String get htmlCompleteTitle;

  /// No description provided for @htmlCreate.
  ///
  /// In de, this message translates to:
  /// **'Erstellen'**
  String get htmlCreate;

  /// No description provided for @htmlDateFormatHint.
  ///
  /// In de, this message translates to:
  /// **'TT.MM.JJJJ'**
  String get htmlDateFormatHint;

  /// No description provided for @htmlDeleteBlock.
  ///
  /// In de, this message translates to:
  /// **'Block löschen'**
  String get htmlDeleteBlock;

  /// No description provided for @htmlDeleteRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile löschen'**
  String get htmlDeleteRow;

  /// No description provided for @htmlDiffBlockLine.
  ///
  /// In de, this message translates to:
  /// **'• Textblock {kind}: {text}'**
  String htmlDiffBlockLine(String kind, String text);

  /// No description provided for @htmlDiffFieldLine.
  ///
  /// In de, this message translates to:
  /// **'• {label}: {before} → {after}'**
  String htmlDiffFieldLine(String after, String before, String label);

  /// No description provided for @htmlDiffIntro.
  ///
  /// In de, this message translates to:
  /// **'Dieser Entwurf weicht von der leeren Vorlage ab:\n\n{lines}'**
  String htmlDiffIntro(String lines);

  /// No description provided for @htmlDiffTitle.
  ///
  /// In de, this message translates to:
  /// **'Änderungen gegenüber der Vorlage'**
  String get htmlDiffTitle;

  /// No description provided for @htmlDirectHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf einen Block, um seinen Text zu ändern. Überschriften lassen sich in Absätze umwandeln und umgekehrt; Blöcke können verschoben, gelöscht und neu eingefügt werden.'**
  String get htmlDirectHint;

  /// No description provided for @htmlDocumentTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Titel des Dokuments'**
  String get htmlDocumentTitleLabel;

  /// No description provided for @htmlDraftNotFound.
  ///
  /// In de, this message translates to:
  /// **'Dieser Entwurf wurde nicht gefunden.'**
  String get htmlDraftNotFound;

  /// No description provided for @htmlDraftSaved.
  ///
  /// In de, this message translates to:
  /// **'Entwurf gespeichert.'**
  String get htmlDraftSaved;

  /// No description provided for @htmlEditListTitle.
  ///
  /// In de, this message translates to:
  /// **'Liste bearbeiten'**
  String get htmlEditListTitle;

  /// No description provided for @htmlEditRowTitle.
  ///
  /// In de, this message translates to:
  /// **'Zeile {number} bearbeiten'**
  String htmlEditRowTitle(int number);

  /// No description provided for @htmlEditTableTitle.
  ///
  /// In de, this message translates to:
  /// **'Tabelle bearbeiten'**
  String get htmlEditTableTitle;

  /// No description provided for @htmlEditTextTitle.
  ///
  /// In de, this message translates to:
  /// **'Text bearbeiten'**
  String get htmlEditTextTitle;

  /// No description provided for @htmlExportAnyway.
  ///
  /// In de, this message translates to:
  /// **'Trotzdem exportieren'**
  String get htmlExportAnyway;

  /// No description provided for @htmlInsertBlock.
  ///
  /// In de, this message translates to:
  /// **'Block einfügen'**
  String get htmlInsertBlock;

  /// No description provided for @htmlKindLabel.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get htmlKindLabel;

  /// No description provided for @htmlLegalHint.
  ///
  /// In de, this message translates to:
  /// **'Formulierungshilfe dieser App — keine Rechtsberatung. Fristen und Formvorgaben ergeben sich aus Vertrag und Gesetz.'**
  String get htmlLegalHint;

  /// No description provided for @htmlListHint.
  ///
  /// In de, this message translates to:
  /// **'Ein Punkt pro Zeile'**
  String get htmlListHint;

  /// No description provided for @htmlLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Vorlage konnte nicht geladen werden.\n{error}'**
  String htmlLoadFailed(String error);

  /// No description provided for @htmlMenuExport.
  ///
  /// In de, this message translates to:
  /// **'PDF exportieren (SAF)'**
  String get htmlMenuExport;

  /// No description provided for @htmlMenuPortfolio.
  ///
  /// In de, this message translates to:
  /// **'Bewerbungsmappe bauen'**
  String get htmlMenuPortfolio;

  /// No description provided for @htmlMenuPreview.
  ///
  /// In de, this message translates to:
  /// **'PDF-Vorschau'**
  String get htmlMenuPreview;

  /// No description provided for @htmlMenuShare.
  ///
  /// In de, this message translates to:
  /// **'PDF teilen'**
  String get htmlMenuShare;

  /// No description provided for @htmlMenuVault.
  ///
  /// In de, this message translates to:
  /// **'PDF im Tresor speichern'**
  String get htmlMenuVault;

  /// No description provided for @htmlModeDesign.
  ///
  /// In de, this message translates to:
  /// **'Design & S/W'**
  String get htmlModeDesign;

  /// No description provided for @htmlModeDirect.
  ///
  /// In de, this message translates to:
  /// **'Direkt'**
  String get htmlModeDirect;

  /// No description provided for @htmlModeForm.
  ///
  /// In de, this message translates to:
  /// **'Formular'**
  String get htmlModeForm;

  /// No description provided for @htmlMoveDown.
  ///
  /// In de, this message translates to:
  /// **'Nach unten'**
  String get htmlMoveDown;

  /// No description provided for @htmlMoveUp.
  ///
  /// In de, this message translates to:
  /// **'Nach oben'**
  String get htmlMoveUp;

  /// No description provided for @htmlNewHeading.
  ///
  /// In de, this message translates to:
  /// **'Neue Überschrift'**
  String get htmlNewHeading;

  /// No description provided for @htmlNewParagraph.
  ///
  /// In de, this message translates to:
  /// **'Neuer Absatz'**
  String get htmlNewParagraph;

  /// No description provided for @htmlNoRows.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Zeilen.'**
  String get htmlNoRows;

  /// No description provided for @htmlNoSignatureHint.
  ///
  /// In de, this message translates to:
  /// **'Keine gespeicherte Signatur — es wird eine Linie gedruckt. Signaturen verwaltest du im Tresor.'**
  String get htmlNoSignatureHint;

  /// No description provided for @htmlPackageChanged.
  ///
  /// In de, this message translates to:
  /// **'Diese Vorlage wurde seit dem letzten Speichern dieses Entwurfs geändert{versions}. Dein Entwurf bleibt unverändert — neue oder geänderte Felder der Vorlage sind hier möglicherweise nicht sichtbar. Speichern setzt diesen Hinweis zurück.'**
  String htmlPackageChanged(String versions);

  /// No description provided for @htmlPackageChangedVersions.
  ///
  /// In de, this message translates to:
  /// **' (Entwurf: Version {draftVersion}, Vorlage: Version {templateVersion})'**
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  );

  /// No description provided for @htmlPickDateTooltip.
  ///
  /// In de, this message translates to:
  /// **'Datum wählen'**
  String get htmlPickDateTooltip;

  /// No description provided for @htmlPortfolioBuildTitle.
  ///
  /// In de, this message translates to:
  /// **'Bewerbungsmappe bauen'**
  String get htmlPortfolioBuildTitle;

  /// No description provided for @htmlPortfolioBuilding.
  ///
  /// In de, this message translates to:
  /// **'Wird erstellt …'**
  String get htmlPortfolioBuilding;

  /// No description provided for @htmlPortfolioCertificates.
  ///
  /// In de, this message translates to:
  /// **'Zeugnisse aus dem Tresor'**
  String get htmlPortfolioCertificates;

  /// No description provided for @htmlPortfolioCoverLetterLabel.
  ///
  /// In de, this message translates to:
  /// **'Anschreiben (Entwurf)'**
  String get htmlPortfolioCoverLetterLabel;

  /// No description provided for @htmlPortfolioCoverSheetLabel.
  ///
  /// In de, this message translates to:
  /// **'Deckblatt (Entwurf)'**
  String get htmlPortfolioCoverSheetLabel;

  /// No description provided for @htmlPortfolioCreate.
  ///
  /// In de, this message translates to:
  /// **'Mappe erstellen'**
  String get htmlPortfolioCreate;

  /// No description provided for @htmlPortfolioCreatedText.
  ///
  /// In de, this message translates to:
  /// **'Die Mappe liegt im Tresor ({pages} Seiten):\n\n{parts}'**
  String htmlPortfolioCreatedText(int pages, String parts);

  /// No description provided for @htmlPortfolioCreatedTitle.
  ///
  /// In de, this message translates to:
  /// **'Bewerbungsmappe erstellt'**
  String get htmlPortfolioCreatedTitle;

  /// No description provided for @htmlPortfolioImage.
  ///
  /// In de, this message translates to:
  /// **'Bild'**
  String get htmlPortfolioImage;

  /// No description provided for @htmlPortfolioIntro.
  ///
  /// In de, this message translates to:
  /// **'Reihenfolge: Deckblatt, Anschreiben, dieser Lebenslauf, dann die Zeugnisse. Zeugnisse werden als PDF-Seiten (Text bleibt erhalten) oder als Bildseiten übernommen — andere Formate (z. B. DOCX) lassen sich nicht einbetten und stehen nicht zur Auswahl.'**
  String get htmlPortfolioIntro;

  /// No description provided for @htmlPortfolioLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Auswahl konnte nicht geladen werden.\n{error}'**
  String htmlPortfolioLoadFailed(String error);

  /// No description provided for @htmlPortfolioNoDocs.
  ///
  /// In de, this message translates to:
  /// **'Keine PDF- oder Bild-Dokumente im Tresor.'**
  String get htmlPortfolioNoDocs;

  /// No description provided for @htmlPortfolioNone.
  ///
  /// In de, this message translates to:
  /// **'— keins —'**
  String get htmlPortfolioNone;

  /// No description provided for @htmlPortfolioPartLine.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{• {label} — 1 Seite} other{• {label} — {count} Seiten}}'**
  String htmlPortfolioPartLine(int count, String label);

  /// No description provided for @htmlPortfolioPdf.
  ///
  /// In de, this message translates to:
  /// **'PDF'**
  String get htmlPortfolioPdf;

  /// No description provided for @htmlPortfolioSkipped.
  ///
  /// In de, this message translates to:
  /// **'\n\nNicht übernommen:\n{lines}'**
  String htmlPortfolioSkipped(String lines);

  /// No description provided for @htmlPortfolioSkippedLine.
  ///
  /// In de, this message translates to:
  /// **'• {title}: {reason}'**
  String htmlPortfolioSkippedLine(String reason, String title);

  /// No description provided for @htmlPortfolioTemplateMissing.
  ///
  /// In de, this message translates to:
  /// **'Die Vorlage „{id}“ fehlt.'**
  String htmlPortfolioTemplateMissing(String id);

  /// No description provided for @htmlPortfolioVaultTitle.
  ///
  /// In de, this message translates to:
  /// **'Bewerbungsmappe — {title}'**
  String htmlPortfolioVaultTitle(String title);

  /// No description provided for @htmlRegenerate.
  ///
  /// In de, this message translates to:
  /// **'Neu erzeugen'**
  String get htmlRegenerate;

  /// No description provided for @htmlRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile'**
  String get htmlRow;

  /// No description provided for @htmlSaveDraftTooltip.
  ///
  /// In de, this message translates to:
  /// **'Entwurf speichern'**
  String get htmlSaveDraftTooltip;

  /// No description provided for @htmlSignatureHint.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Signatur wählen oder Linie drucken.'**
  String get htmlSignatureHint;

  /// No description provided for @htmlSignatureLineOption.
  ///
  /// In de, this message translates to:
  /// **'Linie (ohne Signaturbild)'**
  String get htmlSignatureLineOption;

  /// No description provided for @htmlStayHere.
  ///
  /// In de, this message translates to:
  /// **'Hier bleiben'**
  String get htmlStayHere;

  /// No description provided for @htmlTableHeaderLine.
  ///
  /// In de, this message translates to:
  /// **'Kopf: {cells}'**
  String htmlTableHeaderLine(String cells);

  /// No description provided for @htmlTemplateNotFound.
  ///
  /// In de, this message translates to:
  /// **'Die Vorlage wurde nicht gefunden.'**
  String get htmlTemplateNotFound;

  /// No description provided for @htmlTemplateTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorlage'**
  String get htmlTemplateTitle;

  /// No description provided for @htmlTemplateUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Die Vorlage „{id}“ ist nicht mehr verfügbar.'**
  String htmlTemplateUnavailable(String id);

  /// No description provided for @htmlTemplateWarnings.
  ///
  /// In de, this message translates to:
  /// **'Hinweise zur Vorlage: {warnings}'**
  String htmlTemplateWarnings(String warnings);

  /// No description provided for @htmlTextLabel.
  ///
  /// In de, this message translates to:
  /// **'Text'**
  String get htmlTextLabel;

  /// No description provided for @htmlUnderstood.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get htmlUnderstood;

  /// No description provided for @htmlVaultSavedText.
  ///
  /// In de, this message translates to:
  /// **'Das PDF liegt jetzt im Tresor und kann dort mit den PDF-Werkzeugen weiterbearbeitet werden (zusammenführen, signieren, Seiten verwalten, schwärzen).'**
  String get htmlVaultSavedText;

  /// No description provided for @htmlVaultSavedTitle.
  ///
  /// In de, this message translates to:
  /// **'Im Tresor gespeichert'**
  String get htmlVaultSavedTitle;

  /// No description provided for @htmlViewInVault.
  ///
  /// In de, this message translates to:
  /// **'Im Tresor ansehen'**
  String get htmlViewInVault;

  /// No description provided for @imageApplyCrop.
  ///
  /// In de, this message translates to:
  /// **'Zuschneiden anwenden'**
  String get imageApplyCrop;

  /// No description provided for @imageClearStrokes.
  ///
  /// In de, this message translates to:
  /// **'Striche löschen'**
  String get imageClearStrokes;

  /// No description provided for @imageCrop.
  ///
  /// In de, this message translates to:
  /// **'Zuschneiden'**
  String get imageCrop;

  /// No description provided for @imageDoneSave.
  ///
  /// In de, this message translates to:
  /// **'Fertig — speichern'**
  String get imageDoneSave;

  /// No description provided for @imageDragHint.
  ///
  /// In de, this message translates to:
  /// **'Bereich mit dem Finger oder der Maus aufziehen.'**
  String get imageDragHint;

  /// No description provided for @imageDraw.
  ///
  /// In de, this message translates to:
  /// **'Zeichnen'**
  String get imageDraw;

  /// No description provided for @imageDrawHint.
  ///
  /// In de, this message translates to:
  /// **'Mit dem Finger oder der Maus auf dem Bild zeichnen (rot).'**
  String get imageDrawHint;

  /// No description provided for @imageEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Bild bearbeiten'**
  String get imageEditTitle;

  /// No description provided for @imageLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Bild konnte nicht geladen werden'**
  String get imageLoadFailed;

  /// No description provided for @imageNoChanges.
  ///
  /// In de, this message translates to:
  /// **'Keine Änderungen.'**
  String get imageNoChanges;

  /// No description provided for @imageReplace.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get imageReplace;

  /// No description provided for @imageReplaced.
  ///
  /// In de, this message translates to:
  /// **'Bild ersetzt.'**
  String get imageReplaced;

  /// No description provided for @imageRotate.
  ///
  /// In de, this message translates to:
  /// **'Drehen'**
  String get imageRotate;

  /// No description provided for @imageSaveAsNew.
  ///
  /// In de, this message translates to:
  /// **'Als neue Datei speichern'**
  String get imageSaveAsNew;

  /// No description provided for @imageSaveBody.
  ///
  /// In de, this message translates to:
  /// **'Als neue Datei speichern legt ein neues Dokument im Tresor an und das Original bleibt unverändert. Ersetzen überschreibt das Original unwiderruflich.'**
  String get imageSaveBody;

  /// No description provided for @imageSaveTitle.
  ///
  /// In de, this message translates to:
  /// **'Bearbeitetes Bild speichern'**
  String get imageSaveTitle;

  /// No description provided for @imageSavedAsNew.
  ///
  /// In de, this message translates to:
  /// **'Als neues Dokument gespeichert.'**
  String get imageSavedAsNew;

  /// No description provided for @imageSaving.
  ///
  /// In de, this message translates to:
  /// **'Speichern …'**
  String get imageSaving;

  /// No description provided for @imageStrokeLabel.
  ///
  /// In de, this message translates to:
  /// **'Strich:'**
  String get imageStrokeLabel;

  /// No description provided for @imageStrokeMedium.
  ///
  /// In de, this message translates to:
  /// **'Mittel'**
  String get imageStrokeMedium;

  /// No description provided for @imageStrokeThick.
  ///
  /// In de, this message translates to:
  /// **'Dick'**
  String get imageStrokeThick;

  /// No description provided for @imageStrokeThin.
  ///
  /// In de, this message translates to:
  /// **'Dünn'**
  String get imageStrokeThin;

  /// No description provided for @imageTitleEdited.
  ///
  /// In de, this message translates to:
  /// **'{title} (bearbeitet)'**
  String imageTitleEdited(String title);

  /// No description provided for @inventoryCsvExported.
  ///
  /// In de, this message translates to:
  /// **'CSV exportiert.'**
  String get inventoryCsvExported;

  /// No description provided for @inventoryCsvTooltip.
  ///
  /// In de, this message translates to:
  /// **'Als CSV exportieren'**
  String get inventoryCsvTooltip;

  /// No description provided for @inventoryExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Export abgebrochen.'**
  String get inventoryExportCancelled;

  /// No description provided for @inventoryHtmlTooltip.
  ///
  /// In de, this message translates to:
  /// **'Als HTML-Vorlage öffnen (Inventar & Checkliste, S/W-Druck)'**
  String get inventoryHtmlTooltip;

  /// No description provided for @inventoryIntro.
  ///
  /// In de, this message translates to:
  /// **'Inventar von „{title}“ mit Schätzwerten — für die Hausrat- oder Umzugsversicherung. Die Werte sind deine Schätzungen, keine Bewertung.'**
  String inventoryIntro(String title);

  /// No description provided for @inventoryItemCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Gegenstand} other{{count} Gegenstände}}'**
  String inventoryItemCount(int count);

  /// No description provided for @inventoryLoading.
  ///
  /// In de, this message translates to:
  /// **'lädt …'**
  String get inventoryLoading;

  /// No description provided for @inventoryNoBoxes.
  ///
  /// In de, this message translates to:
  /// **'Keine Kartons vorhanden.'**
  String get inventoryNoBoxes;

  /// No description provided for @inventoryOverview.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get inventoryOverview;

  /// No description provided for @inventoryPdfPreview.
  ///
  /// In de, this message translates to:
  /// **'PDF-Vorschau'**
  String get inventoryPdfPreview;

  /// No description provided for @inventoryTemplateTitle.
  ///
  /// In de, this message translates to:
  /// **'Inventar & Checkliste – {title}'**
  String inventoryTemplateTitle(String title);

  /// No description provided for @inventoryTitle.
  ///
  /// In de, this message translates to:
  /// **'Versicherungsinventar'**
  String get inventoryTitle;

  /// No description provided for @keysAdd.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel'**
  String get keysAdd;

  /// No description provided for @keysAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel hinzufügen'**
  String get keysAddTitle;

  /// No description provided for @keysAllHandedOver.
  ///
  /// In de, this message translates to:
  /// **'Alle Schlüssel sind als übergeben markiert — es fehlt keiner zur Nachlieferung.'**
  String get keysAllHandedOver;

  /// No description provided for @keysDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Eintrag „{type}“ wird gelöscht.'**
  String keysDeleteMessage(String type);

  /// No description provided for @keysDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüsseleintrag löschen?'**
  String get keysDeleteTitle;

  /// No description provided for @keysDeliveryDocTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel-Nachlieferung – {address}'**
  String keysDeliveryDocTitle(String address);

  /// No description provided for @keysDeliverySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Fehlende (nicht übergebene) Schlüssel als Nachlieferung dokumentieren (HTML-Vorlage, PDF)'**
  String get keysDeliverySubtitle;

  /// No description provided for @keysDeliveryTitle.
  ///
  /// In de, this message translates to:
  /// **'Nachlieferung dokumentieren'**
  String get keysDeliveryTitle;

  /// No description provided for @keysEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Schlüssel erfasst.'**
  String get keysEmpty;

  /// No description provided for @keysHandedOver.
  ///
  /// In de, this message translates to:
  /// **'übergeben'**
  String get keysHandedOver;

  /// No description provided for @keysHandedOverLabel.
  ///
  /// In de, this message translates to:
  /// **'Übergeben'**
  String get keysHandedOverLabel;

  /// No description provided for @keysLabelLabel.
  ///
  /// In de, this message translates to:
  /// **'Beschriftung'**
  String get keysLabelLabel;

  /// No description provided for @keysNoLabel.
  ///
  /// In de, this message translates to:
  /// **'ohne Beschriftung'**
  String get keysNoLabel;

  /// No description provided for @keysNotHandedOver.
  ///
  /// In de, this message translates to:
  /// **'nicht übergeben'**
  String get keysNotHandedOver;

  /// No description provided for @keysQuantityLabel.
  ///
  /// In de, this message translates to:
  /// **'Anzahl'**
  String get keysQuantityLabel;

  /// No description provided for @keysReceiptDocTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüsselquittung – {address}'**
  String keysReceiptDocTitle(String address);

  /// No description provided for @keysReceiptSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Vorbefüllte Quittung über die übergebenen Schlüssel (HTML-Vorlage, PDF)'**
  String get keysReceiptSubtitle;

  /// No description provided for @keysReceiptTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüsselquittung erstellen'**
  String get keysReceiptTitle;

  /// No description provided for @keysTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüsselverzeichnis'**
  String get keysTitle;

  /// No description provided for @keysTypeLabel.
  ///
  /// In de, this message translates to:
  /// **'Schlüsseltyp'**
  String get keysTypeLabel;

  /// No description provided for @labelsDecreaseStartTooltip.
  ///
  /// In de, this message translates to:
  /// **'Startposition verringern'**
  String get labelsDecreaseStartTooltip;

  /// No description provided for @labelsIncreaseStartTooltip.
  ///
  /// In de, this message translates to:
  /// **'Startposition erhöhen'**
  String get labelsIncreaseStartTooltip;

  /// No description provided for @labelsLayoutCompact.
  ///
  /// In de, this message translates to:
  /// **'Kompakt (3 × 7)'**
  String get labelsLayoutCompact;

  /// No description provided for @labelsLayoutLabel.
  ///
  /// In de, this message translates to:
  /// **'Layout:'**
  String get labelsLayoutLabel;

  /// No description provided for @labelsLayoutLarge.
  ///
  /// In de, this message translates to:
  /// **'Groß (2 × 4)'**
  String get labelsLayoutLarge;

  /// No description provided for @labelsLayoutList.
  ///
  /// In de, this message translates to:
  /// **'Liste A4'**
  String get labelsLayoutList;

  /// No description provided for @labelsLeftoverNote.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Etikett am Anfang des ersten Bogens bleibt frei.} other{{count} Etiketten am Anfang des ersten Bogens bleiben frei.}}'**
  String labelsLeftoverNote(int count);

  /// No description provided for @labelsLeftoverSheet.
  ///
  /// In de, this message translates to:
  /// **'Restbogen: Druck beginnt ab Etikett'**
  String get labelsLeftoverSheet;

  /// No description provided for @labelsListLayoutNote.
  ///
  /// In de, this message translates to:
  /// **'Im Listen-Layout gibt es keine festen Etikettenplätze — die Startposition wird dort nicht angewendet.'**
  String get labelsListLayoutNote;

  /// No description provided for @labelsNewSheetNote.
  ///
  /// In de, this message translates to:
  /// **'Neuer Bogen: Druck beginnt beim ersten Etikett.'**
  String get labelsNewSheetNote;

  /// No description provided for @labelsNoneUnprinted.
  ///
  /// In de, this message translates to:
  /// **'Keine ungedruckten Etiketten. Schalter aus, um alle Etiketten erneut zu drucken.'**
  String get labelsNoneUnprinted;

  /// No description provided for @labelsOnSheet.
  ///
  /// In de, this message translates to:
  /// **'{included} von {total} Kartons auf dem Bogen'**
  String labelsOnSheet(int included, int total);

  /// No description provided for @labelsOnlyUnprinted.
  ///
  /// In de, this message translates to:
  /// **'Nur noch nicht gedruckte Etiketten'**
  String get labelsOnlyUnprinted;

  /// No description provided for @labelsShareButton.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get labelsShareButton;

  /// No description provided for @labelsShareSubject.
  ///
  /// In de, this message translates to:
  /// **'QR-Etiketten'**
  String get labelsShareSubject;

  /// No description provided for @labelsSheetSaved.
  ///
  /// In de, this message translates to:
  /// **'Etikettenbogen gespeichert.'**
  String get labelsSheetSaved;

  /// No description provided for @labelsSheetShared.
  ///
  /// In de, this message translates to:
  /// **'Etikettenbogen wurde geteilt.'**
  String get labelsSheetShared;

  /// No description provided for @labelsTitle.
  ///
  /// In de, this message translates to:
  /// **'QR-Etikettenbogen'**
  String get labelsTitle;

  /// No description provided for @landlordAddressLabel.
  ///
  /// In de, this message translates to:
  /// **'Anschrift der Wohnung *'**
  String get landlordAddressLabel;

  /// No description provided for @landlordDocTitle.
  ///
  /// In de, this message translates to:
  /// **'Wohnungsgeberbestätigung {address}'**
  String landlordDocTitle(String address);

  /// No description provided for @landlordFillAll.
  ///
  /// In de, this message translates to:
  /// **'Bitte alle Angaben ausfüllen — die Vorschau erscheint dann hier.'**
  String get landlordFillAll;

  /// No description provided for @landlordLandlordLabel.
  ///
  /// In de, this message translates to:
  /// **'Wohnungsgeber / Vermieter/in *'**
  String get landlordLandlordLabel;

  /// No description provided for @landlordMoveInDateLabel.
  ///
  /// In de, this message translates to:
  /// **'Datum des Einzugs'**
  String get landlordMoveInDateLabel;

  /// No description provided for @landlordSaveToVault.
  ///
  /// In de, this message translates to:
  /// **'Im Tresor speichern'**
  String get landlordSaveToVault;

  /// No description provided for @landlordSavedToVault.
  ///
  /// In de, this message translates to:
  /// **'PDF im Tresor gespeichert.'**
  String get landlordSavedToVault;

  /// No description provided for @landlordSaving.
  ///
  /// In de, this message translates to:
  /// **'Wird gespeichert …'**
  String get landlordSaving;

  /// No description provided for @landlordTenantLabel.
  ///
  /// In de, this message translates to:
  /// **'Einziehende Person (Mieter/in) *'**
  String get landlordTenantLabel;

  /// No description provided for @ledgerAdd.
  ///
  /// In de, this message translates to:
  /// **'Eintrag'**
  String get ledgerAdd;

  /// No description provided for @ledgerAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Betrag'**
  String get ledgerAmountLabel;

  /// No description provided for @ledgerBalance.
  ///
  /// In de, this message translates to:
  /// **'Saldo'**
  String get ledgerBalance;

  /// No description provided for @ledgerDateLabel.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get ledgerDateLabel;

  /// No description provided for @ledgerDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Eintrag „{title}“ wird gelöscht.'**
  String ledgerDeleteMessage(String title);

  /// No description provided for @ledgerDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Eintrag löschen?'**
  String get ledgerDeleteTitle;

  /// No description provided for @ledgerDeposit.
  ///
  /// In de, this message translates to:
  /// **'Kaution'**
  String get ledgerDeposit;

  /// No description provided for @ledgerEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Einträge. Kaution und Mietzahlungen hier festhalten — sie erscheinen im Übergabeprotokoll.'**
  String get ledgerEmpty;

  /// No description provided for @ledgerEntryTitle.
  ///
  /// In de, this message translates to:
  /// **'Ledger-Eintrag'**
  String get ledgerEntryTitle;

  /// No description provided for @ledgerExpense.
  ///
  /// In de, this message translates to:
  /// **'Ausgabe'**
  String get ledgerExpense;

  /// No description provided for @ledgerIncoming.
  ///
  /// In de, this message translates to:
  /// **'Eingang'**
  String get ledgerIncoming;

  /// No description provided for @ledgerInvalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Bitte gültigen Betrag eingeben.'**
  String get ledgerInvalidAmount;

  /// No description provided for @ledgerLocalNote.
  ///
  /// In de, this message translates to:
  /// **'Rein lokales Kassenbuch für Kaution und Miete. Es findet keine Zahlung statt und es wird keine IBAN benötigt.'**
  String get ledgerLocalNote;

  /// No description provided for @ledgerNoteLabel.
  ///
  /// In de, this message translates to:
  /// **'Notiz'**
  String get ledgerNoteLabel;

  /// No description provided for @ledgerRent.
  ///
  /// In de, this message translates to:
  /// **'Miete'**
  String get ledgerRent;

  /// No description provided for @ledgerTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung *'**
  String get ledgerTitleLabel;

  /// No description provided for @legalBackupText.
  ///
  /// In de, this message translates to:
  /// **'Backups sind mit AES-256-GCM verschlüsselt; der Schlüssel wird per PBKDF2 (210.000 Iterationen) aus deinem Passwort abgeleitet. Es gibt keine Passwort-Wiederherstellung: Passwort verloren = Backup verloren.'**
  String get legalBackupText;

  /// No description provided for @legalBackupTitle.
  ///
  /// In de, this message translates to:
  /// **'Backup und Passwort'**
  String get legalBackupTitle;

  /// No description provided for @legalDeadlinesText.
  ///
  /// In de, this message translates to:
  /// **'Alle Fristen (z. B. Ummeldung beim Bürgeramt, Kündigungsfristen, Nachsendeauftrag) sind unverbindliche Orientierungswerte. Gesetzliche Fristen können je nach Ort, Vertrag und Einzelfall abweichen — örtlich und im Vertrag prüfen. Die App bietet keine Rechtsberatung.'**
  String get legalDeadlinesText;

  /// No description provided for @legalDeadlinesTitle.
  ///
  /// In de, this message translates to:
  /// **'Fristen in Checkliste, Dokumenten und Abos'**
  String get legalDeadlinesTitle;

  /// No description provided for @legalDepositRentText.
  ///
  /// In de, this message translates to:
  /// **'Das Kautions- und Mietbuch ist eine rein private, lokale Aufzeichnung. Es findet keine Zahlung über die App statt, es wird keine IBAN benötigt und kein Zahlungsdienst eingebunden.'**
  String get legalDepositRentText;

  /// No description provided for @legalDepositRentTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution und Miete'**
  String get legalDepositRentTitle;

  /// No description provided for @legalHandoverText.
  ///
  /// In de, this message translates to:
  /// **'{longText}\n\nKurzform (auf jeder Protokoll-PDF): {shortText}'**
  String legalHandoverText(String longText, String shortText);

  /// No description provided for @legalHandoverTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabeprotokoll und Unterschriften'**
  String get legalHandoverTitle;

  /// No description provided for @legalHashChainText.
  ///
  /// In de, this message translates to:
  /// **'Jedes unterschriebene Protokoll enthält eine SHA-256-Hashkette. Sie macht nachträgliche Änderungen an den erfassten Daten erkennbar (Prüfung in der App möglich). Sie verhindert Änderungen nicht und ersetzt keine notariellen oder behördlichen Verfahren.'**
  String get legalHashChainText;

  /// No description provided for @legalHashChainTitle.
  ///
  /// In de, this message translates to:
  /// **'Hashkette'**
  String get legalHashChainTitle;

  /// No description provided for @legalInventoryText.
  ///
  /// In de, this message translates to:
  /// **'Die im Inventar erfassten Werte sind Schätzwerte des Nutzers. Sie sind keine Bewertung und keine Zusage einer Versicherung.'**
  String get legalInventoryText;

  /// No description provided for @legalInventoryTitle.
  ///
  /// In de, this message translates to:
  /// **'Versicherungsinventar und Schätzwerte'**
  String get legalInventoryTitle;

  /// No description provided for @legalPrivacyText.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor erhebt keine Daten, betreibt keine Server, bindet keine Drittanbieter-SDKs ein und hat keine Berechtigung für Internet oder Netzwerkstatus. Alle Daten bleiben lokal auf dem Gerät. Exporte erfolgen nur, wenn du sie aktiv über den Systemdialog speicherst oder teilst. Die vollständige Datenschutzerklärung liegt dem Projekt unter docs/privacy-policy.html bei.'**
  String get legalPrivacyText;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get legalPrivacyTitle;

  /// No description provided for @legalRedactionText.
  ///
  /// In de, this message translates to:
  /// **'Die Schwärzung arbeitet auf Rasterbasis: Die Seite wird als Bild gerendert, die gewählten Bereiche werden als Pixel geschwärzt, und das Ergebnis ist ein neues PDF ohne Textlayer. Der geschwärzte Inhalt ist im Ergebnis nicht enthalten. Das Original bleibt unverändert auf dem Gerät — prüfe vor dem Weitergeben immer das Ergebnis und gib nie versehentlich das Original weiter.'**
  String get legalRedactionText;

  /// No description provided for @legalRedactionTitle.
  ///
  /// In de, this message translates to:
  /// **'PDF-Schwärzung'**
  String get legalRedactionTitle;

  /// No description provided for @legalRemindersText.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen werden lokal mit ungenauen Alarmen geplant (gegen 09:00 Uhr). Je nach Gerätehersteller und Akku-Optimierung können sie verspätet eintreffen. Für kritische Fristen zusätzlich einen eigenen Wecker stellen.'**
  String get legalRemindersText;

  /// No description provided for @legalRemindersTitle.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get legalRemindersTitle;

  /// No description provided for @legalTitle.
  ///
  /// In de, this message translates to:
  /// **'Rechtliches & Hinweise'**
  String get legalTitle;

  /// No description provided for @metersAdd.
  ///
  /// In de, this message translates to:
  /// **'Zähler'**
  String get metersAdd;

  /// No description provided for @metersAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Zählerstand hinzufügen'**
  String get metersAddTitle;

  /// No description provided for @metersCheckTitle.
  ///
  /// In de, this message translates to:
  /// **'Zählerstand prüfen'**
  String get metersCheckTitle;

  /// No description provided for @metersConfirmValue.
  ///
  /// In de, this message translates to:
  /// **'Wert stimmt — speichern'**
  String get metersConfirmValue;

  /// No description provided for @metersCourseEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Zählerstände in den Übergaben dieser Wohnung.'**
  String get metersCourseEmpty;

  /// No description provided for @metersCourseMinMax.
  ///
  /// In de, this message translates to:
  /// **'Min {min} · Max {max} {unit}'**
  String metersCourseMinMax(String max, String min, String unit);

  /// No description provided for @metersCourseStartValue.
  ///
  /// In de, this message translates to:
  /// **'Startwert'**
  String get metersCourseStartValue;

  /// No description provided for @metersCourseTitle.
  ///
  /// In de, this message translates to:
  /// **'Zähler-Verlauf'**
  String get metersCourseTitle;

  /// No description provided for @metersCourseTotal.
  ///
  /// In de, this message translates to:
  /// **'Gesamt {delta} {unit}'**
  String metersCourseTotal(String delta, String unit);

  /// No description provided for @metersCurrentLabel.
  ///
  /// In de, this message translates to:
  /// **'Neuer Stand *'**
  String get metersCurrentLabel;

  /// No description provided for @metersDecreasedMessage.
  ///
  /// In de, this message translates to:
  /// **'Der neue Stand ({current}) ist NIEDRIGER als der alte Stand ({previous}). Das ist ungewöhnlich und kann auf einen Ablese- oder Eingabefehler hindeuten.\n\nNur speichern, wenn der Wert wirklich stimmt (z. B. Zählertausch). Die bestätigte Warnung wird im Protokoll ausgewiesen.'**
  String metersDecreasedMessage(String current, String previous);

  /// No description provided for @metersDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Zählerstand für {type} wird gelöscht.'**
  String metersDeleteMessage(String type);

  /// No description provided for @metersDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Zählerstand löschen?'**
  String get metersDeleteTitle;

  /// No description provided for @metersEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Zählerstand bearbeiten'**
  String get metersEditTitle;

  /// No description provided for @metersEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Zählerstände erfasst.'**
  String get metersEmpty;

  /// No description provided for @metersInvalidReading.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen gültigen neuen Zählerstand eingeben.'**
  String get metersInvalidReading;

  /// No description provided for @metersNoPhoto.
  ///
  /// In de, this message translates to:
  /// **'Kein Foto'**
  String get metersNoPhoto;

  /// No description provided for @metersNumberLabel.
  ///
  /// In de, this message translates to:
  /// **'Zählernummer'**
  String get metersNumberLabel;

  /// No description provided for @metersNumberSuffix.
  ///
  /// In de, this message translates to:
  /// **'Nr. {number}'**
  String metersNumberSuffix(String number);

  /// No description provided for @metersOldNewLine.
  ///
  /// In de, this message translates to:
  /// **'Alt: {old} · Neu: {current} {unit}'**
  String metersOldNewLine(String current, String old, String unit);

  /// No description provided for @metersPhotoButton.
  ///
  /// In de, this message translates to:
  /// **'Foto'**
  String get metersPhotoButton;

  /// No description provided for @metersPhotoPresent.
  ///
  /// In de, this message translates to:
  /// **'Foto vorhanden'**
  String get metersPhotoPresent;

  /// No description provided for @metersPreviousLabel.
  ///
  /// In de, this message translates to:
  /// **'Alter Stand (optional)'**
  String get metersPreviousLabel;

  /// No description provided for @metersTitle.
  ///
  /// In de, this message translates to:
  /// **'Zählerstände'**
  String get metersTitle;

  /// No description provided for @metersTypeElectricity.
  ///
  /// In de, this message translates to:
  /// **'Strom'**
  String get metersTypeElectricity;

  /// No description provided for @metersTypeGas.
  ///
  /// In de, this message translates to:
  /// **'Gas'**
  String get metersTypeGas;

  /// No description provided for @metersTypeHeating.
  ///
  /// In de, this message translates to:
  /// **'Heizung'**
  String get metersTypeHeating;

  /// No description provided for @metersTypeLabel.
  ///
  /// In de, this message translates to:
  /// **'Zählerart'**
  String get metersTypeLabel;

  /// No description provided for @metersTypeOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiger'**
  String get metersTypeOther;

  /// No description provided for @metersTypeWaterCold.
  ///
  /// In de, this message translates to:
  /// **'Kaltwasser'**
  String get metersTypeWaterCold;

  /// No description provided for @metersTypeWaterWarm.
  ///
  /// In de, this message translates to:
  /// **'Warmwasser'**
  String get metersTypeWaterWarm;

  /// No description provided for @metersUnitLabel.
  ///
  /// In de, this message translates to:
  /// **'Einheit'**
  String get metersUnitLabel;

  /// No description provided for @metersWarningLine.
  ///
  /// In de, this message translates to:
  /// **'⚠ Warnung wurde bestätigt'**
  String get metersWarningLine;

  /// No description provided for @moneyEnterAmount.
  ///
  /// In de, this message translates to:
  /// **'Bitte Betrag eingeben'**
  String get moneyEnterAmount;

  /// No description provided for @moneyInvalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Kein gültiger Betrag (z. B. 12,50)'**
  String get moneyInvalidAmount;

  /// No description provided for @moneyNegativeNotAllowed.
  ///
  /// In de, this message translates to:
  /// **'Betrag darf nicht negativ sein'**
  String get moneyNegativeNotAllowed;

  /// No description provided for @moreAboutText.
  ///
  /// In de, this message translates to:
  /// **'Offline-first · kein Konto · keine Werbung · kein Tracking. Alle Daten bleiben auf diesem Gerät; Internet nutzt die App nur für die Update-Prüfung.'**
  String get moreAboutText;

  /// No description provided for @moreBackupSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Verschlüsseltes .utvault-Backup erstellen oder einspielen'**
  String get moreBackupSubtitle;

  /// No description provided for @moreLegalSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Haftungshinweise, Fristen, Datenschutz'**
  String get moreLegalSubtitle;

  /// No description provided for @moreSearchSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Alle Module durchsuchen (lokal, FTS5)'**
  String get moreSearchSubtitle;

  /// No description provided for @moreSettingsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Design, Erinnerungen, Foto-Import'**
  String get moreSettingsSubtitle;

  /// No description provided for @moreStorageSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Speicherverbrauch und Dateiprüfung ansehen'**
  String get moreStorageSubtitle;

  /// No description provided for @moreTemplatesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Lebenslauf, Kündigungen, Rechnung und mehr — Design wählen, ausfüllen, als PDF speichern'**
  String get moreTemplatesSubtitle;

  /// No description provided for @moreTemplatesTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorlagen & Lebenslauf'**
  String get moreTemplatesTitle;

  /// No description provided for @moreVersionTitle.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor {version}'**
  String moreVersionTitle(String version);

  /// No description provided for @moveCaseAmountLine.
  ///
  /// In de, this message translates to:
  /// **'\nBetrag: {amount}'**
  String moveCaseAmountLine(String amount);

  /// No description provided for @moveCaseChangeButton.
  ///
  /// In de, this message translates to:
  /// **'Ändern'**
  String get moveCaseChangeButton;

  /// No description provided for @moveCaseDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Vorgang „{title}“ wird mit seinen Foto-Einträgen endgültig gelöscht.'**
  String moveCaseDeleteMessage(String title);

  /// No description provided for @moveCaseDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorgang löschen?'**
  String get moveCaseDeleteTitle;

  /// No description provided for @moveCaseDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Vorgang löschen'**
  String get moveCaseDeleteTooltip;

  /// No description provided for @moveCaseFallbackTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorgang'**
  String get moveCaseFallbackTitle;

  /// No description provided for @moveCaseLinkReceiptHint.
  ///
  /// In de, this message translates to:
  /// **'Optional: Rechnung/Kaufbeleg verknüpfen'**
  String get moveCaseLinkReceiptHint;

  /// No description provided for @moveCaseNoLink.
  ///
  /// In de, this message translates to:
  /// **'Keine Verknüpfung'**
  String get moveCaseNoLink;

  /// No description provided for @moveCaseNoReceiptLinked.
  ///
  /// In de, this message translates to:
  /// **'Kein Beleg verknüpft'**
  String get moveCaseNoReceiptLinked;

  /// No description provided for @moveCaseNotFound.
  ///
  /// In de, this message translates to:
  /// **'Vorgang nicht gefunden.'**
  String get moveCaseNotFound;

  /// No description provided for @moveCasePhotoImportFailed.
  ///
  /// In de, this message translates to:
  /// **'Foto konnte nicht importiert werden'**
  String get moveCasePhotoImportFailed;

  /// No description provided for @moveCasePhotoRemoveTooltip.
  ///
  /// In de, this message translates to:
  /// **'Foto entfernen'**
  String get moveCasePhotoRemoveTooltip;

  /// No description provided for @moveCasePhotosLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Fotos konnten nicht geladen werden'**
  String get moveCasePhotosLoadFailed;

  /// No description provided for @moveCasePickReceiptTitle.
  ///
  /// In de, this message translates to:
  /// **'Beleg wählen'**
  String get moveCasePickReceiptTitle;

  /// No description provided for @moveCaseSectionPhotos.
  ///
  /// In de, this message translates to:
  /// **'Fotos'**
  String get moveCaseSectionPhotos;

  /// No description provided for @moveCaseSectionReceipt.
  ///
  /// In de, this message translates to:
  /// **'Kaufbeleg aus dem Tresor'**
  String get moveCaseSectionReceipt;

  /// No description provided for @moveCaseStatusClosed.
  ///
  /// In de, this message translates to:
  /// **'abgeschlossen'**
  String get moveCaseStatusClosed;

  /// No description provided for @moveCaseStatusInProgress.
  ///
  /// In de, this message translates to:
  /// **'in Bearbeitung'**
  String get moveCaseStatusInProgress;

  /// No description provided for @moveCaseStatusOpen.
  ///
  /// In de, this message translates to:
  /// **'offen'**
  String get moveCaseStatusOpen;

  /// No description provided for @moveCaseStatusResolved.
  ///
  /// In de, this message translates to:
  /// **'erledigt'**
  String get moveCaseStatusResolved;

  /// No description provided for @moveCaseTypeDamage.
  ///
  /// In de, this message translates to:
  /// **'Schaden'**
  String get moveCaseTypeDamage;

  /// No description provided for @moveCaseTypeReturn.
  ///
  /// In de, this message translates to:
  /// **'Retoure'**
  String get moveCaseTypeReturn;

  /// No description provided for @moveCaseVaultError.
  ///
  /// In de, this message translates to:
  /// **'Tresor konnte nicht geladen werden.'**
  String get moveCaseVaultError;

  /// No description provided for @moveCaseVaultLoading.
  ///
  /// In de, this message translates to:
  /// **'Tresor wird geladen …'**
  String get moveCaseVaultLoading;

  /// No description provided for @moveCasesAddLabel.
  ///
  /// In de, this message translates to:
  /// **'Vorgang'**
  String get moveCasesAddLabel;

  /// No description provided for @moveCasesCreate.
  ///
  /// In de, this message translates to:
  /// **'Anlegen'**
  String get moveCasesCreate;

  /// No description provided for @moveCasesCreateTitle.
  ///
  /// In de, this message translates to:
  /// **'Vorgang anlegen'**
  String get moveCasesCreateTitle;

  /// No description provided for @moveCasesEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Vorgänge. Retouren und Schäden hier festhalten — mit Fotos und Kaufbeleg aus dem Tresor.'**
  String get moveCasesEmpty;

  /// No description provided for @moveCasesFieldAmount.
  ///
  /// In de, this message translates to:
  /// **'Betrag (optional)'**
  String get moveCasesFieldAmount;

  /// No description provided for @moveCasesFieldDescription.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get moveCasesFieldDescription;

  /// No description provided for @moveCasesFieldTitle.
  ///
  /// In de, this message translates to:
  /// **'Titel *'**
  String get moveCasesFieldTitle;

  /// No description provided for @moveCasesTitle.
  ///
  /// In de, this message translates to:
  /// **'Retouren & Schäden'**
  String get moveCasesTitle;

  /// No description provided for @moveDetailBoxesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Kartons anlegen, Gegenstände erfassen, Status pflegen'**
  String get moveDetailBoxesSubtitle;

  /// No description provided for @moveDetailBoxesTitle.
  ///
  /// In de, this message translates to:
  /// **'Kartons'**
  String get moveDetailBoxesTitle;

  /// No description provided for @moveDetailCasesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Vorgänge mit Fotos, Status und Kaufbeleg aus dem Tresor'**
  String get moveDetailCasesSubtitle;

  /// No description provided for @moveDetailChecklistSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Deutsche Umzugscheckliste mit Fristen zum Umzugstag'**
  String get moveDetailChecklistSubtitle;

  /// No description provided for @moveDetailCostsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Umzugskosten mit Budget-Fortschrittsbalken und Belegen'**
  String get moveDetailCostsSubtitle;

  /// No description provided for @moveDetailDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Umzug „{title}“ wird mit allen Kartons, Gegenständen, Checklistenpunkten und Kosten endgültig gelöscht.'**
  String moveDetailDeleteMessage(String title);

  /// No description provided for @moveDetailDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Umzug löschen?'**
  String get moveDetailDeleteTitle;

  /// No description provided for @moveDetailFindSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand suchen — Standort, Zielraum und Status auf einen Blick'**
  String get moveDetailFindSubtitle;

  /// No description provided for @moveDetailFindTitle.
  ///
  /// In de, this message translates to:
  /// **'Wo ist …?'**
  String get moveDetailFindTitle;

  /// No description provided for @moveDetailFromAddress.
  ///
  /// In de, this message translates to:
  /// **'Von: {address}'**
  String moveDetailFromAddress(String address);

  /// No description provided for @moveDetailInventorySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Inventar mit Schätzwerten als PDF exportieren'**
  String get moveDetailInventorySubtitle;

  /// No description provided for @moveDetailLabelsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'A4-Bogen mit Schneidemarkierungen als PDF'**
  String get moveDetailLabelsSubtitle;

  /// No description provided for @moveDetailMovingDayOpen.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag offen'**
  String get moveDetailMovingDayOpen;

  /// No description provided for @moveDetailScanSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Etikett scannen — der Karton öffnet sich direkt (offline)'**
  String get moveDetailScanSubtitle;

  /// No description provided for @moveDetailTitle.
  ///
  /// In de, this message translates to:
  /// **'Umzug'**
  String get moveDetailTitle;

  /// No description provided for @moveFindBoxStatus.
  ///
  /// In de, this message translates to:
  /// **' · Karton {status}'**
  String moveFindBoxStatus(String status);

  /// No description provided for @moveFindDisassembly.
  ///
  /// In de, this message translates to:
  /// **'\nDemontage: {note}'**
  String moveFindDisassembly(String note);

  /// No description provided for @moveFindDoorWidth.
  ///
  /// In de, this message translates to:
  /// **' · Türbreite {width} cm'**
  String moveFindDoorWidth(int width);

  /// No description provided for @moveFindEmptyPrompt.
  ///
  /// In de, this message translates to:
  /// **'Suchbegriff eingeben — gesucht wird in Kartons, Gegenständen und ihren Notizen (auch Türbreite, Treppenhaus und Demontage). Alles offline.'**
  String get moveFindEmptyPrompt;

  /// No description provided for @moveFindFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Gegenstand, Raum oder Notiz suchen'**
  String get moveFindFieldLabel;

  /// No description provided for @moveFindHintExample.
  ///
  /// In de, this message translates to:
  /// **'z. B. Bohrmaschine, Küche, Treppenhaus'**
  String get moveFindHintExample;

  /// No description provided for @moveFindItemLine.
  ///
  /// In de, this message translates to:
  /// **'{name} (×{quantity})'**
  String moveFindItemLine(String name, int quantity);

  /// No description provided for @moveFindLocationLabel.
  ///
  /// In de, this message translates to:
  /// **'Standort: '**
  String get moveFindLocationLabel;

  /// No description provided for @moveFindNoRoom.
  ///
  /// In de, this message translates to:
  /// **'kein Zielraum'**
  String get moveFindNoRoom;

  /// No description provided for @moveFindNotFound.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden für „{query}“.'**
  String moveFindNotFound(String query);

  /// No description provided for @moveFindRoom.
  ///
  /// In de, this message translates to:
  /// **'Zielraum {room}'**
  String moveFindRoom(String room);

  /// No description provided for @moveFindSearchFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Suche konnte nicht ausgeführt werden.'**
  String get moveFindSearchFailed;

  /// No description provided for @moveFindStairs.
  ///
  /// In de, this message translates to:
  /// **'\nTreppenhaus/Zugang: {note}'**
  String moveFindStairs(String note);

  /// No description provided for @moveFindStatusLine.
  ///
  /// In de, this message translates to:
  /// **'Status: {status}'**
  String moveFindStatusLine(String status);

  /// No description provided for @moveFindTitle.
  ///
  /// In de, this message translates to:
  /// **'Wo ist …?'**
  String get moveFindTitle;

  /// No description provided for @moveFormBudgetLabel.
  ///
  /// In de, this message translates to:
  /// **'Budget (optional)'**
  String get moveFormBudgetLabel;

  /// No description provided for @moveFormChecklistNote.
  ///
  /// In de, this message translates to:
  /// **'Beim Anlegen wird die deutsche Umzugscheckliste mit relativen Fristen zum Umzugstag automatisch erstellt.'**
  String get moveFormChecklistNote;

  /// No description provided for @moveFormEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Umzug bearbeiten'**
  String get moveFormEditTitle;

  /// No description provided for @moveFormInvalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Kein gültiger Betrag'**
  String get moveFormInvalidAmount;

  /// No description provided for @moveFormMovingDayLabel.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag'**
  String get moveFormMovingDayLabel;

  /// No description provided for @moveFormMovingDayUnset.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht festgelegt (Checklisten-Fristen brauchen ihn)'**
  String get moveFormMovingDayUnset;

  /// No description provided for @moveFormNewAddress.
  ///
  /// In de, this message translates to:
  /// **'Neue Adresse'**
  String get moveFormNewAddress;

  /// No description provided for @moveFormNewTitle.
  ///
  /// In de, this message translates to:
  /// **'Neuer Umzug'**
  String get moveFormNewTitle;

  /// No description provided for @moveFormOldAddress.
  ///
  /// In de, this message translates to:
  /// **'Alte Adresse'**
  String get moveFormOldAddress;

  /// No description provided for @moveFormSaving.
  ///
  /// In de, this message translates to:
  /// **'Speichern …'**
  String get moveFormSaving;

  /// No description provided for @moveFormTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Titel *'**
  String get moveFormTitleLabel;

  /// No description provided for @moveFormTitleRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte Titel eingeben'**
  String get moveFormTitleRequired;

  /// No description provided for @moveListAddLabel.
  ///
  /// In de, this message translates to:
  /// **'Umzug'**
  String get moveListAddLabel;

  /// No description provided for @moveListEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Umzug.\nLege einen Umzug an — die deutsche Umzugscheckliste wird automatisch mit Fristen angelegt.'**
  String get moveListEmpty;

  /// No description provided for @moveListTitle.
  ///
  /// In de, this message translates to:
  /// **'Umzüge'**
  String get moveListTitle;

  /// No description provided for @moveListToAddress.
  ///
  /// In de, this message translates to:
  /// **'Nach: {address}'**
  String moveListToAddress(String address);

  /// No description provided for @moveMovingDay.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag: {date}'**
  String moveMovingDay(String date);

  /// No description provided for @moveMovingDayOpen.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag noch offen'**
  String get moveMovingDayOpen;

  /// No description provided for @moveNotFound.
  ///
  /// In de, this message translates to:
  /// **'Umzug nicht gefunden.'**
  String get moveNotFound;

  /// No description provided for @moveSectionStatus.
  ///
  /// In de, this message translates to:
  /// **'Status'**
  String get moveSectionStatus;

  /// No description provided for @moveStatusActive.
  ///
  /// In de, this message translates to:
  /// **'Aktiv'**
  String get moveStatusActive;

  /// No description provided for @moveStatusArchived.
  ///
  /// In de, this message translates to:
  /// **'Archiviert'**
  String get moveStatusArchived;

  /// No description provided for @moveStatusDone.
  ///
  /// In de, this message translates to:
  /// **'Abgeschlossen'**
  String get moveStatusDone;

  /// No description provided for @moveStatusPlanning.
  ///
  /// In de, this message translates to:
  /// **'In Planung'**
  String get moveStatusPlanning;

  /// No description provided for @navHandover.
  ///
  /// In de, this message translates to:
  /// **'Übergabe'**
  String get navHandover;

  /// No description provided for @navMore.
  ///
  /// In de, this message translates to:
  /// **'Mehr'**
  String get navMore;

  /// No description provided for @navMove.
  ///
  /// In de, this message translates to:
  /// **'Umzug'**
  String get navMove;

  /// No description provided for @navStart.
  ///
  /// In de, this message translates to:
  /// **'Start'**
  String get navStart;

  /// No description provided for @navVault.
  ///
  /// In de, this message translates to:
  /// **'Tresor'**
  String get navVault;

  /// No description provided for @notifyChannelDescription.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen an Kündigungs- und Ablauffristen (lokal, ohne Server).'**
  String get notifyChannelDescription;

  /// No description provided for @notifyChannelName.
  ///
  /// In de, this message translates to:
  /// **'Fristen-Erinnerungen'**
  String get notifyChannelName;

  /// No description provided for @notifyDeadlineTitle.
  ///
  /// In de, this message translates to:
  /// **'Frist: {title}'**
  String notifyDeadlineTitle(String title);

  /// No description provided for @notifyDepositBody.
  ///
  /// In de, this message translates to:
  /// **'Die selbst gesetzte Frist für die Kaution-Rückzahlung ist erreicht — Stand prüfen.'**
  String get notifyDepositBody;

  /// No description provided for @notifyDepositTitle.
  ///
  /// In de, this message translates to:
  /// **'Kaution: Rückzahlung fällig'**
  String get notifyDepositTitle;

  /// No description provided for @notifyExpiryBody.
  ///
  /// In de, this message translates to:
  /// **'Vertrag/Dokument läuft bald aus — jetzt prüfen.'**
  String get notifyExpiryBody;

  /// No description provided for @notifyGuaranteeBody.
  ///
  /// In de, this message translates to:
  /// **'Das von dir eingetragene Gewährleistungsende rückt näher — eigene Angabe, keine Rechtsberatung.'**
  String get notifyGuaranteeBody;

  /// No description provided for @notifyGuaranteeTitle.
  ///
  /// In de, this message translates to:
  /// **'Gewährleistung (eigene Angabe) endet: {title}'**
  String notifyGuaranteeTitle(String title);

  /// No description provided for @notifyNoticeBody.
  ///
  /// In de, this message translates to:
  /// **'Der letzte Kündigungstag rückt näher — jetzt prüfen.'**
  String get notifyNoticeBody;

  /// No description provided for @notifyNoticeTitle.
  ///
  /// In de, this message translates to:
  /// **'Kündigung spätestens: {title}'**
  String notifyNoticeTitle(String title);

  /// No description provided for @notifyUtilitiesBody.
  ///
  /// In de, this message translates to:
  /// **'Die selbst gesetzte Frist für die Nebenkostenabrechnung ist erreicht — Stand prüfen.'**
  String get notifyUtilitiesBody;

  /// No description provided for @notifyUtilitiesTitle.
  ///
  /// In de, this message translates to:
  /// **'Nebenkostenabrechnung: Frist'**
  String get notifyUtilitiesTitle;

  /// No description provided for @notifyWarrantyBody.
  ///
  /// In de, this message translates to:
  /// **'Die eingetragene Garantie endet bald — jetzt prüfen.'**
  String get notifyWarrantyBody;

  /// No description provided for @notifyWarrantyTitle.
  ///
  /// In de, this message translates to:
  /// **'Garantie läuft aus: {title}'**
  String notifyWarrantyTitle(String title);

  /// No description provided for @offlineNote.
  ///
  /// In de, this message translates to:
  /// **'Alles bleibt auf deinem Gerät — Internet nur für die Update-Prüfung, kein Konto, keine Werbung.'**
  String get offlineNote;

  /// No description provided for @offsetDays.
  ///
  /// In de, this message translates to:
  /// **'{value, plural, =1{1 Tag} other{{value} Tage}}'**
  String offsetDays(int value);

  /// No description provided for @offsetMonths.
  ///
  /// In de, this message translates to:
  /// **'{value, plural, =1{1 Monat} other{{value} Monate}}'**
  String offsetMonths(int value);

  /// No description provided for @offsetWeeks.
  ///
  /// In de, this message translates to:
  /// **'{value, plural, =1{1 Woche} other{{value} Wochen}}'**
  String offsetWeeks(int value);

  /// No description provided for @onboardingNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get onboardingNext;

  /// No description provided for @onboardingPage1Text.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor braucht kein Konto und keine Cloud. Alle Funktionen laufen auf diesem Gerät und alle Daten bleiben hier. Das Internet nutzt die App nur für die Update-Prüfung — eine kleine Versionsdatei, ohne dass Daten dein Gerät verlassen.'**
  String get onboardingPage1Text;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In de, this message translates to:
  /// **'Offline-first'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage2Text.
  ///
  /// In de, this message translates to:
  /// **'Übergabeprotokolle mit Hashkette und Unterschriften, Kartons mit QR-Etiketten und Scanner, Checkliste mit Fristen — plus Tresor für Dokumente, Abos und die Notfallkarte.'**
  String get onboardingPage2Text;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In de, this message translates to:
  /// **'Übergabe, Umzug, Tresor'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage3Text.
  ///
  /// In de, this message translates to:
  /// **'Weil nichts in einer Cloud liegt, sicherst du deine Daten selbst: als verschlüsselte .utvault-Datei mit deinem Passwort. Passwort verloren = Backup verloren. Erstelle regelmäßig ein Backup unter „Mehr → Backup“.'**
  String get onboardingPage3Text;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In de, this message translates to:
  /// **'Backup ist deine Aufgabe'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingSkip.
  ///
  /// In de, this message translates to:
  /// **'Überspringen'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In de, this message translates to:
  /// **'Loslegen'**
  String get onboardingStart;

  /// No description provided for @onboardingWelcome.
  ///
  /// In de, this message translates to:
  /// **'Willkommen'**
  String get onboardingWelcome;

  /// No description provided for @pdfApply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get pdfApply;

  /// No description provided for @pdfBackgroundLabel.
  ///
  /// In de, this message translates to:
  /// **'Hintergrund:'**
  String get pdfBackgroundLabel;

  /// No description provided for @pdfBold.
  ///
  /// In de, this message translates to:
  /// **'Fett'**
  String get pdfBold;

  /// No description provided for @pdfColorBlack.
  ///
  /// In de, this message translates to:
  /// **'Schwarz'**
  String get pdfColorBlack;

  /// No description provided for @pdfColorBlue.
  ///
  /// In de, this message translates to:
  /// **'Blau'**
  String get pdfColorBlue;

  /// No description provided for @pdfColorChoose.
  ///
  /// In de, this message translates to:
  /// **'Farbe wählen'**
  String get pdfColorChoose;

  /// No description provided for @pdfColorFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Farbe'**
  String get pdfColorFieldLabel;

  /// No description provided for @pdfColorGreen.
  ///
  /// In de, this message translates to:
  /// **'Grün'**
  String get pdfColorGreen;

  /// No description provided for @pdfColorGrey.
  ///
  /// In de, this message translates to:
  /// **'Grau'**
  String get pdfColorGrey;

  /// No description provided for @pdfColorLabel.
  ///
  /// In de, this message translates to:
  /// **'Farbe:'**
  String get pdfColorLabel;

  /// No description provided for @pdfColorPicker.
  ///
  /// In de, this message translates to:
  /// **'Farbwähler'**
  String get pdfColorPicker;

  /// No description provided for @pdfColorRed.
  ///
  /// In de, this message translates to:
  /// **'Rot'**
  String get pdfColorRed;

  /// No description provided for @pdfColorSampled.
  ///
  /// In de, this message translates to:
  /// **'Farbe aus der Seite übernommen.'**
  String get pdfColorSampled;

  /// No description provided for @pdfColorWhite.
  ///
  /// In de, this message translates to:
  /// **'Weiß'**
  String get pdfColorWhite;

  /// No description provided for @pdfColorYellow.
  ///
  /// In de, this message translates to:
  /// **'Gelb'**
  String get pdfColorYellow;

  /// No description provided for @pdfContinueToPlacement.
  ///
  /// In de, this message translates to:
  /// **'Weiter zur Platzierung'**
  String get pdfContinueToPlacement;

  /// No description provided for @pdfCoverApplied.
  ///
  /// In de, this message translates to:
  /// **'Bereich abgedeckt (neue Arbeitsdatei). Jetzt kann Text oder ein Bild an dieser Stelle platziert oder das Ergebnis exportiert werden.'**
  String get pdfCoverApplied;

  /// No description provided for @pdfCoverArea.
  ///
  /// In de, this message translates to:
  /// **'Bereich abdecken'**
  String get pdfCoverArea;

  /// No description provided for @pdfCoverFailed.
  ///
  /// In de, this message translates to:
  /// **'Abdecken fehlgeschlagen'**
  String get pdfCoverFailed;

  /// No description provided for @pdfCoverImageHere.
  ///
  /// In de, this message translates to:
  /// **'Bild hier platzieren'**
  String get pdfCoverImageHere;

  /// No description provided for @pdfCoverInfoBody.
  ///
  /// In de, this message translates to:
  /// **'Das Rechteck wird farbig übermalt. Der Inhalt darunter bleibt in der Datei enthalten und kopierbar — zum endgültigen Entfernen bitte „Echt schwärzen\" nutzen.'**
  String get pdfCoverInfoBody;

  /// No description provided for @pdfCoverInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Nur visuell abdecken'**
  String get pdfCoverInfoTitle;

  /// No description provided for @pdfCoverPhotoHint.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Über Fotos oder Mustern kann die Abdeckung sichtbar sein. Für solche Stellen ist „Schwärzen\" die sauberere Wahl.'**
  String get pdfCoverPhotoHint;

  /// No description provided for @pdfCoverPlaceTextTitle.
  ///
  /// In de, this message translates to:
  /// **'Text an dieser Stelle platzieren'**
  String get pdfCoverPlaceTextTitle;

  /// No description provided for @pdfCoverTextHere.
  ///
  /// In de, this message translates to:
  /// **'Text hier platzieren'**
  String get pdfCoverTextHere;

  /// No description provided for @pdfDragAreaHint.
  ///
  /// In de, this message translates to:
  /// **'Bereich mit dem Finger oder der Maus aufziehen:'**
  String get pdfDragAreaHint;

  /// No description provided for @pdfDuplicate.
  ///
  /// In de, this message translates to:
  /// **'Duplizieren'**
  String get pdfDuplicate;

  /// No description provided for @pdfEditAddTextBlock.
  ///
  /// In de, this message translates to:
  /// **'Textblock hinzufügen'**
  String get pdfEditAddTextBlock;

  /// No description provided for @pdfEditAllHidden.
  ///
  /// In de, this message translates to:
  /// **'Alle Elemente sind ausgeblendet.'**
  String get pdfEditAllHidden;

  /// No description provided for @pdfEditApplyElements.
  ///
  /// In de, this message translates to:
  /// **'Elemente auf die Seite schreiben'**
  String get pdfEditApplyElements;

  /// No description provided for @pdfEditApplyFailed.
  ///
  /// In de, this message translates to:
  /// **'Anwenden fehlgeschlagen'**
  String get pdfEditApplyFailed;

  /// No description provided for @pdfEditElementsHeading.
  ///
  /// In de, this message translates to:
  /// **'Elemente (Zeichenreihenfolge):'**
  String get pdfEditElementsHeading;

  /// No description provided for @pdfEditElementsMode.
  ///
  /// In de, this message translates to:
  /// **'Elemente'**
  String get pdfEditElementsMode;

  /// No description provided for @pdfEditElementsWritten.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Element} other{{count} Elemente}} auf Seite {page} geschrieben (neue Datei).'**
  String pdfEditElementsWritten(int count, int page);

  /// No description provided for @pdfEditFontApproxNote.
  ///
  /// In de, this message translates to:
  /// **'Die Schrift wird so ähnlich wie möglich nachgebildet. Die Originalschrift ist in der Datei nur teilweise enthalten und kann nicht exakt wiederverwendet werden.'**
  String get pdfEditFontApproxNote;

  /// No description provided for @pdfEditInfoBody.
  ///
  /// In de, this message translates to:
  /// **'„Zeile bearbeiten\": Textzeile antippen und visuell ersetzen — der ursprüngliche Text bleibt in der Datei enthalten und kann weiterhin gefunden und kopiert werden; endgültiges Entfernen geht nur über „Schwärzen\". „Elemente\": neuen Text, Bilder und Signaturen auf die Seite legen. Die Unterschrift wird als Bild eingefügt — keine digitale (kryptografische) Signatur.'**
  String get pdfEditInfoBody;

  /// No description provided for @pdfEditInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Zwei Wege auf einer Seite'**
  String get pdfEditInfoTitle;

  /// No description provided for @pdfEditLineMode.
  ///
  /// In de, this message translates to:
  /// **'Zeile bearbeiten'**
  String get pdfEditLineMode;

  /// No description provided for @pdfEditLineReplaced.
  ///
  /// In de, this message translates to:
  /// **'Zeile ersetzt (neue Datei). Der ursprüngliche Text bleibt in der Datei enthalten und kopierbar.'**
  String get pdfEditLineReplaced;

  /// No description provided for @pdfEditLinesDetected.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Textzeile erkannt — tippe eine Zeile an.} other{{count} Textzeilen erkannt — tippe eine Zeile an.}}'**
  String pdfEditLinesDetected(int count);

  /// No description provided for @pdfEditLongerTextNote.
  ///
  /// In de, this message translates to:
  /// **'Längerer Ersatztext wird nicht automatisch umgebrochen wie in Word. Prüfe nach dem Ersetzen, ob alles auf die Seite passt.'**
  String get pdfEditLongerTextNote;

  /// No description provided for @pdfEditNewLineText.
  ///
  /// In de, this message translates to:
  /// **'Neuer Zeilentext'**
  String get pdfEditNewLineText;

  /// No description provided for @pdfEditNoLineHere.
  ///
  /// In de, this message translates to:
  /// **'Keine Textzeile an dieser Stelle.'**
  String get pdfEditNoLineHere;

  /// No description provided for @pdfEditNoTextLayer.
  ///
  /// In de, this message translates to:
  /// **'Diese Seite hat keinen Textlayer (Scan) — Zeilen-Bearbeitung ist nicht möglich, Elemente schon.'**
  String get pdfEditNoTextLayer;

  /// No description provided for @pdfEditOriginalFont.
  ///
  /// In de, this message translates to:
  /// **'Original: {fontName} → neu gezeichnet als {family}.'**
  String pdfEditOriginalFont(String family, String fontName);

  /// No description provided for @pdfEditPageLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Seite konnte nicht geladen werden'**
  String get pdfEditPageLoadFailed;

  /// No description provided for @pdfEditReplaceAction.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get pdfEditReplaceAction;

  /// No description provided for @pdfEditReplaceLineTitle.
  ///
  /// In de, this message translates to:
  /// **'Zeile ersetzen (visuell)'**
  String get pdfEditReplaceLineTitle;

  /// No description provided for @pdfEditShowLines.
  ///
  /// In de, this message translates to:
  /// **'Erkannte Zeilen einblenden'**
  String get pdfEditShowLines;

  /// No description provided for @pdfEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Seite bearbeiten'**
  String get pdfEditTitle;

  /// No description provided for @pdfEditToggleVisibility.
  ///
  /// In de, this message translates to:
  /// **'Ein-/Ausblenden'**
  String get pdfEditToggleVisibility;

  /// No description provided for @pdfEditUnknownFont.
  ///
  /// In de, this message translates to:
  /// **'unbekannte Schrift'**
  String get pdfEditUnknownFont;

  /// No description provided for @pdfEnterText.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Text eingeben.'**
  String get pdfEnterText;

  /// No description provided for @pdfExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Export abgebrochen.'**
  String get pdfExportCancelled;

  /// No description provided for @pdfExportCancelledShort.
  ///
  /// In de, this message translates to:
  /// **'Abgebrochen.'**
  String get pdfExportCancelledShort;

  /// No description provided for @pdfExportCurrent.
  ///
  /// In de, this message translates to:
  /// **'Aktuellen Stand exportieren'**
  String get pdfExportCurrent;

  /// No description provided for @pdfExportCurrentSaved.
  ///
  /// In de, this message translates to:
  /// **'Aktueller Stand gespeichert.'**
  String get pdfExportCurrentSaved;

  /// No description provided for @pdfExportCurrentShared.
  ///
  /// In de, this message translates to:
  /// **'Aktueller Stand wurde geteilt.'**
  String get pdfExportCurrentShared;

  /// No description provided for @pdfExportFileSaved.
  ///
  /// In de, this message translates to:
  /// **'Datei gespeichert.'**
  String get pdfExportFileSaved;

  /// No description provided for @pdfExportFileShared.
  ///
  /// In de, this message translates to:
  /// **'Datei wurde geteilt.'**
  String get pdfExportFileShared;

  /// No description provided for @pdfExportNewPdfSaved.
  ///
  /// In de, this message translates to:
  /// **'Neues PDF gespeichert.'**
  String get pdfExportNewPdfSaved;

  /// No description provided for @pdfExportNewPdfShared.
  ///
  /// In de, this message translates to:
  /// **'Neues PDF wurde geteilt.'**
  String get pdfExportNewPdfShared;

  /// No description provided for @pdfExportPdfSaved.
  ///
  /// In de, this message translates to:
  /// **'PDF gespeichert.'**
  String get pdfExportPdfSaved;

  /// No description provided for @pdfExportPdfShared.
  ///
  /// In de, this message translates to:
  /// **'PDF wurde geteilt.'**
  String get pdfExportPdfShared;

  /// No description provided for @pdfExportRedactedSaved.
  ///
  /// In de, this message translates to:
  /// **'Geschwärztes PDF gespeichert.'**
  String get pdfExportRedactedSaved;

  /// No description provided for @pdfExportRedactedShared.
  ///
  /// In de, this message translates to:
  /// **'Geschwärztes PDF wurde geteilt.'**
  String get pdfExportRedactedShared;

  /// No description provided for @pdfExportResult.
  ///
  /// In de, this message translates to:
  /// **'Ergebnis exportieren'**
  String get pdfExportResult;

  /// No description provided for @pdfExportResultInAppFolder.
  ///
  /// In de, this message translates to:
  /// **'Ergebnis liegt im App-Ordner (Export abgebrochen).'**
  String get pdfExportResultInAppFolder;

  /// No description provided for @pdfExportStampedSaved.
  ///
  /// In de, this message translates to:
  /// **'Gestempeltes PDF gespeichert.'**
  String get pdfExportStampedSaved;

  /// No description provided for @pdfExportStampedShared.
  ///
  /// In de, this message translates to:
  /// **'Gestempeltes PDF wurde geteilt.'**
  String get pdfExportStampedShared;

  /// No description provided for @pdfEyedropper.
  ///
  /// In de, this message translates to:
  /// **'Pipette'**
  String get pdfEyedropper;

  /// No description provided for @pdfImage.
  ///
  /// In de, this message translates to:
  /// **'Bild'**
  String get pdfImage;

  /// No description provided for @pdfItalic.
  ///
  /// In de, this message translates to:
  /// **'Kursiv'**
  String get pdfItalic;

  /// No description provided for @pdfLine.
  ///
  /// In de, this message translates to:
  /// **'Linie'**
  String get pdfLine;

  /// No description provided for @pdfLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'PDF konnte nicht gelesen werden'**
  String get pdfLoadFailed;

  /// No description provided for @pdfLock.
  ///
  /// In de, this message translates to:
  /// **'Sperren'**
  String get pdfLock;

  /// No description provided for @pdfMoveDown.
  ///
  /// In de, this message translates to:
  /// **'Nach unten'**
  String get pdfMoveDown;

  /// No description provided for @pdfMoveUp.
  ///
  /// In de, this message translates to:
  /// **'Nach oben'**
  String get pdfMoveUp;

  /// No description provided for @pdfObjectsAnnotationPage.
  ///
  /// In de, this message translates to:
  /// **'{type} · Seite {page}'**
  String pdfObjectsAnnotationPage(int page, String type);

  /// No description provided for @pdfObjectsAnnotations.
  ///
  /// In de, this message translates to:
  /// **'Annotationen'**
  String get pdfObjectsAnnotations;

  /// No description provided for @pdfObjectsEmptyBody.
  ///
  /// In de, this message translates to:
  /// **'Dieses PDF enthält keine Annotationen und keine Formularfelder.'**
  String get pdfObjectsEmptyBody;

  /// No description provided for @pdfObjectsEmptyTitle.
  ///
  /// In de, this message translates to:
  /// **'Keine Objekte vorhanden'**
  String get pdfObjectsEmptyTitle;

  /// No description provided for @pdfObjectsFormFields.
  ///
  /// In de, this message translates to:
  /// **'Formularfelder'**
  String get pdfObjectsFormFields;

  /// No description provided for @pdfObjectsInfoBody.
  ///
  /// In de, this message translates to:
  /// **'Entfernte Objekte sind im Ergebnis wirklich weg (kein Übermalen). Formularfelder erscheinen nicht zusätzlich als Annotationen — ihre Widget-Annotation wird mit dem Feld entfernt.'**
  String get pdfObjectsInfoBody;

  /// No description provided for @pdfObjectsInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Annotationen und Formularfelder'**
  String get pdfObjectsInfoTitle;

  /// No description provided for @pdfObjectsLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Objekte konnten nicht gelesen werden'**
  String get pdfObjectsLoadFailed;

  /// No description provided for @pdfObjectsRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get pdfObjectsRemoveConfirm;

  /// No description provided for @pdfObjectsRemoveFailed.
  ///
  /// In de, this message translates to:
  /// **'Entfernen fehlgeschlagen'**
  String get pdfObjectsRemoveFailed;

  /// No description provided for @pdfObjectsRemoveMessage.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Objekt wird aus einer neuen Arbeitskopie entfernt. Das Original bleibt unverändert.} other{{count} Objekte werden aus einer neuen Arbeitskopie entfernt. Das Original bleibt unverändert.}}'**
  String pdfObjectsRemoveMessage(int count);

  /// No description provided for @pdfObjectsRemoveSelection.
  ///
  /// In de, this message translates to:
  /// **'Auswahl entfernen ({count})'**
  String pdfObjectsRemoveSelection(int count);

  /// No description provided for @pdfObjectsRemoveTitle.
  ///
  /// In de, this message translates to:
  /// **'Objekte entfernen?'**
  String get pdfObjectsRemoveTitle;

  /// No description provided for @pdfObjectsRemoved.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Objekt entfernt (neue Arbeitsdatei). Exportiere das Ergebnis, wenn alles passt.} other{{count} Objekte entfernt (neue Arbeitsdatei). Exportiere das Ergebnis, wenn alles passt.}}'**
  String pdfObjectsRemoved(int count);

  /// No description provided for @pdfObjectsTitle.
  ///
  /// In de, this message translates to:
  /// **'Objekte entfernen'**
  String get pdfObjectsTitle;

  /// No description provided for @pdfObjectsUnnamed.
  ///
  /// In de, this message translates to:
  /// **'(ohne Name)'**
  String get pdfObjectsUnnamed;

  /// No description provided for @pdfPageColon.
  ///
  /// In de, this message translates to:
  /// **'Seite:'**
  String get pdfPageColon;

  /// No description provided for @pdfPageLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Seite konnte nicht gerendert werden'**
  String get pdfPageLoadFailed;

  /// No description provided for @pdfPageNumber.
  ///
  /// In de, this message translates to:
  /// **'Seite {page}'**
  String pdfPageNumber(int page);

  /// No description provided for @pdfPagesApplyOrder.
  ///
  /// In de, this message translates to:
  /// **'Reihenfolge anwenden'**
  String get pdfPagesApplyOrder;

  /// No description provided for @pdfPagesDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Seite wird aus der Arbeitskopie entfernt (Original bleibt unverändert).} other{{count} Seiten werden aus der Arbeitskopie entfernt (Original bleibt unverändert).}}'**
  String pdfPagesDeleteMessage(int count);

  /// No description provided for @pdfPagesDeleteSelection.
  ///
  /// In de, this message translates to:
  /// **'Auswahl löschen'**
  String get pdfPagesDeleteSelection;

  /// No description provided for @pdfPagesDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Seiten löschen?'**
  String get pdfPagesDeleteTitle;

  /// No description provided for @pdfPagesDeleted.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Seite gelöscht.} other{{count} Seiten gelöscht.}}'**
  String pdfPagesDeleted(int count);

  /// No description provided for @pdfPagesInfoBody.
  ///
  /// In de, this message translates to:
  /// **'Seiten löschen, sortieren, rotieren und teilen arbeitet strukturell — der Text der Seiten bleibt Text. Bestehenden Text ändern geht nicht. Das Original bleibt unverändert; exportiere am Ende das Ergebnis.'**
  String get pdfPagesInfoBody;

  /// No description provided for @pdfPagesInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Text bleibt erhalten'**
  String get pdfPagesInfoTitle;

  /// No description provided for @pdfPagesOrderApplied.
  ///
  /// In de, this message translates to:
  /// **'Neue Reihenfolge übernommen.'**
  String get pdfPagesOrderApplied;

  /// No description provided for @pdfPagesRotateFirst.
  ///
  /// In de, this message translates to:
  /// **'Rotieren (erste Auswahl)'**
  String get pdfPagesRotateFirst;

  /// No description provided for @pdfPagesRotated.
  ///
  /// In de, this message translates to:
  /// **'Seite {page} um 90° gedreht.'**
  String pdfPagesRotated(int page);

  /// No description provided for @pdfPagesSelected.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Seite ausgewählt.} other{{count} Seiten ausgewählt.}}'**
  String pdfPagesSelected(int count);

  /// No description provided for @pdfPagesSplitAtSelection.
  ///
  /// In de, this message translates to:
  /// **'Teilen an Auswahl'**
  String get pdfPagesSplitAtSelection;

  /// No description provided for @pdfPagesSplitSaved.
  ///
  /// In de, this message translates to:
  /// **'Bereich Seite {start}–{end} als eigene Datei gespeichert.'**
  String pdfPagesSplitSaved(int end, int start);

  /// No description provided for @pdfPagesSplitShared.
  ///
  /// In de, this message translates to:
  /// **'Bereich wurde geteilt.'**
  String get pdfPagesSplitShared;

  /// No description provided for @pdfPagesTapToSelect.
  ///
  /// In de, this message translates to:
  /// **'Seiten antippen zum Auswählen.'**
  String get pdfPagesTapToSelect;

  /// No description provided for @pdfPagesTitle.
  ///
  /// In de, this message translates to:
  /// **'Seiten verwalten'**
  String get pdfPagesTitle;

  /// No description provided for @pdfPick.
  ///
  /// In de, this message translates to:
  /// **'PDF auswählen'**
  String get pdfPick;

  /// No description provided for @pdfPickOther.
  ///
  /// In de, this message translates to:
  /// **'Andere PDF auswählen ({name})'**
  String pdfPickOther(String name);

  /// No description provided for @pdfPlaceImageTitle.
  ///
  /// In de, this message translates to:
  /// **'Bild platzieren'**
  String get pdfPlaceImageTitle;

  /// No description provided for @pdfPlaceTextTitle.
  ///
  /// In de, this message translates to:
  /// **'Text platzieren'**
  String get pdfPlaceTextTitle;

  /// No description provided for @pdfPlacementApply.
  ///
  /// In de, this message translates to:
  /// **'Platzieren und als neues PDF exportieren'**
  String get pdfPlacementApply;

  /// No description provided for @pdfPlacementFailed.
  ///
  /// In de, this message translates to:
  /// **'Platzieren fehlgeschlagen'**
  String get pdfPlacementFailed;

  /// No description provided for @pdfPlacementHint.
  ///
  /// In de, this message translates to:
  /// **'Element mit dem Finger ziehen, am Eckgriff unten rechts skalieren. Das Original bleibt unverändert — das Ergebnis ist eine neue Datei.'**
  String get pdfPlacementHint;

  /// No description provided for @pdfPlacementUnknownElement.
  ///
  /// In de, this message translates to:
  /// **'Unbekanntes Element.'**
  String get pdfPlacementUnknownElement;

  /// No description provided for @pdfPositionWidth.
  ///
  /// In de, this message translates to:
  /// **'Position: {x} × {y} pt · Breite: {width} pt'**
  String pdfPositionWidth(int width, int x, int y);

  /// No description provided for @pdfProCoverSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Rechteck farbig abdecken, danach Text/Bild platzieren'**
  String get pdfProCoverSubtitle;

  /// No description provided for @pdfProCreatePdf.
  ///
  /// In de, this message translates to:
  /// **'PDF erstellen'**
  String get pdfProCreatePdf;

  /// No description provided for @pdfProCreatePdfSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Leere Seiten komponieren (Text, Bild, Formen) und im Tresor speichern'**
  String get pdfProCreatePdfSubtitle;

  /// No description provided for @pdfProCurrentDate.
  ///
  /// In de, this message translates to:
  /// **'Aktuelles Datum'**
  String get pdfProCurrentDate;

  /// No description provided for @pdfProEnterStampText.
  ///
  /// In de, this message translates to:
  /// **'Bitte zuerst einen Stempeltext eingeben.'**
  String get pdfProEnterStampText;

  /// No description provided for @pdfProFavorites.
  ///
  /// In de, this message translates to:
  /// **'Favoriten'**
  String get pdfProFavorites;

  /// No description provided for @pdfProFavoritesLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Stempel-Favoriten konnten nicht geladen werden'**
  String get pdfProFavoritesLoadFailed;

  /// No description provided for @pdfProInfoBody.
  ///
  /// In de, this message translates to:
  /// **'PDF Pro arbeitet strukturell: Vorhandener Text bleibt erhalten und kopierbar. Ehrliche Grenze: Bestehenden Text kann man nur visuell ersetzen (abdecken und neu schreiben) — der Originaltext bleibt dabei in der Datei enthalten; endgültiges Entfernen geht nur über die Raster-Schwärzung. Das Original bleibt immer unverändert.'**
  String get pdfProInfoBody;

  /// No description provided for @pdfProInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Echtes Editieren mit Textlayer'**
  String get pdfProInfoTitle;

  /// No description provided for @pdfProManagePagesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Löschen, umsortieren, rotieren, teilen — mit Vorschau'**
  String get pdfProManagePagesSubtitle;

  /// No description provided for @pdfProManageSignatures.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Signaturen verwalten'**
  String get pdfProManageSignatures;

  /// No description provided for @pdfProManageSignaturesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Anlegen, ansehen, löschen'**
  String get pdfProManageSignaturesSubtitle;

  /// No description provided for @pdfProObjectsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Annotationen und Formularfelder auflisten und löschen'**
  String get pdfProObjectsSubtitle;

  /// No description provided for @pdfProPageEditor.
  ///
  /// In de, this message translates to:
  /// **'Seite bearbeiten (Editor)'**
  String get pdfProPageEditor;

  /// No description provided for @pdfProPageEditorSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Zeile antippen und ersetzen — oder Text, Bilder und Signaturen auf die Seite legen'**
  String get pdfProPageEditorSubtitle;

  /// No description provided for @pdfProPageNumbers.
  ///
  /// In de, this message translates to:
  /// **'Seitenzahlen („Seite X von Y\")'**
  String get pdfProPageNumbers;

  /// No description provided for @pdfProPickOtherPages.
  ///
  /// In de, this message translates to:
  /// **'Andere PDF auswählen ({name}, {count, plural, =1{1 Seite} other{{count} Seiten}})'**
  String pdfProPickOtherPages(int count, String name);

  /// No description provided for @pdfProPlaceImageSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Foto oder Bild aus einer Datei'**
  String get pdfProPlaceImageSubtitle;

  /// No description provided for @pdfProPlaceSignature.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Signatur platzieren'**
  String get pdfProPlaceSignature;

  /// No description provided for @pdfProPlaceSignatureSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Wiederverwendbare Signatur einfügen'**
  String get pdfProPlaceSignatureSubtitle;

  /// No description provided for @pdfProPlaceStamp.
  ///
  /// In de, this message translates to:
  /// **'Stempel platzieren'**
  String get pdfProPlaceStamp;

  /// No description provided for @pdfProPlaceStampSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Text in Rahmen, rot oder grau'**
  String get pdfProPlaceStampSubtitle;

  /// No description provided for @pdfProPlaceTextSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Freier Text mit Größe und Farbe'**
  String get pdfProPlaceTextSubtitle;

  /// No description provided for @pdfProReplaceTextSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Text suchen, abdecken und neu schreiben — Originaltext bleibt in der Datei enthalten'**
  String get pdfProReplaceTextSubtitle;

  /// No description provided for @pdfProSaveFavorite.
  ///
  /// In de, this message translates to:
  /// **'Als Favorit speichern'**
  String get pdfProSaveFavorite;

  /// No description provided for @pdfProStampAction.
  ///
  /// In de, this message translates to:
  /// **'Stempeln'**
  String get pdfProStampAction;

  /// No description provided for @pdfProStampAllTitle.
  ///
  /// In de, this message translates to:
  /// **'Auf alle Seiten stempeln'**
  String get pdfProStampAllTitle;

  /// No description provided for @pdfProStampPages.
  ///
  /// In de, this message translates to:
  /// **'Seitenzahlen / Datum stempeln'**
  String get pdfProStampPages;

  /// No description provided for @pdfProStampPagesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Auf alle Seiten, unten mittig'**
  String get pdfProStampPagesSubtitle;

  /// No description provided for @pdfRectangle.
  ///
  /// In de, this message translates to:
  /// **'Rechteck'**
  String get pdfRectangle;

  /// No description provided for @pdfReplaceAnyway.
  ///
  /// In de, this message translates to:
  /// **'Trotzdem ersetzen'**
  String get pdfReplaceAnyway;

  /// No description provided for @pdfReplaceApplyExport.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen und als neues PDF exportieren'**
  String get pdfReplaceApplyExport;

  /// No description provided for @pdfReplaceBgSampled.
  ///
  /// In de, this message translates to:
  /// **'Hintergrundfarbe aus der Seite übernommen.'**
  String get pdfReplaceBgSampled;

  /// No description provided for @pdfReplaceCaseSensitive.
  ///
  /// In de, this message translates to:
  /// **'Groß-/Kleinschreibung beachten'**
  String get pdfReplaceCaseSensitive;

  /// No description provided for @pdfReplaceEnterQuery.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Suchtext eingeben.'**
  String get pdfReplaceEnterQuery;

  /// No description provided for @pdfReplaceEnterReplacement.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Ersatztext eingeben.'**
  String get pdfReplaceEnterReplacement;

  /// No description provided for @pdfReplaceFailed.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen fehlgeschlagen'**
  String get pdfReplaceFailed;

  /// No description provided for @pdfReplaceFontNote.
  ///
  /// In de, this message translates to:
  /// **'Die Schrift wird so ähnlich wie möglich nachgebildet. Die Originalschrift ist in der Datei nur teilweise enthalten und kann nicht exakt wiederverwendet werden. Längerer Ersatztext wird nicht automatisch umgebrochen wie in Word — prüfe nach dem Ersetzen, ob alles auf die Seite passt.'**
  String get pdfReplaceFontNote;

  /// No description provided for @pdfReplaceFontSizePositive.
  ///
  /// In de, this message translates to:
  /// **'Die Schriftgröße muss größer als 0 sein.'**
  String get pdfReplaceFontSizePositive;

  /// No description provided for @pdfReplaceFound.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Treffer gefunden. Tippe auf einen markierten Treffer, um ihn zu ersetzen.} other{{count} Treffer gefunden. Tippe auf einen markierten Treffer, um ihn zu ersetzen.}}'**
  String pdfReplaceFound(int count);

  /// No description provided for @pdfReplaceHitsOnPage.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Treffer auf dieser Seite} other{{count} Treffer auf dieser Seite}}'**
  String pdfReplaceHitsOnPage(int count);

  /// No description provided for @pdfReplaceInfoBody.
  ///
  /// In de, this message translates to:
  /// **'Der neue Text wird über die abgedeckte Stelle geschrieben. Der ursprüngliche Text bleibt in der Datei enthalten und kann weiterhin gefunden und kopiert werden. Um Text endgültig zu entfernen, nutze „Schwärzen\".'**
  String get pdfReplaceInfoBody;

  /// No description provided for @pdfReplaceInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Visuelles Ersetzen'**
  String get pdfReplaceInfoTitle;

  /// No description provided for @pdfReplaceNoHit.
  ///
  /// In de, this message translates to:
  /// **'Kein Treffer für „{query}\".'**
  String pdfReplaceNoHit(String query);

  /// No description provided for @pdfReplaceNoHitScan.
  ///
  /// In de, this message translates to:
  /// **'Kein Treffer für „{query}\". Hinweis: Seite(n) {pages} haben keinen Textlayer (Scan) — dort kann nicht gesucht werden.'**
  String pdfReplaceNoHitScan(String pages, String query);

  /// No description provided for @pdfReplaceNotSearchedSuffix.
  ///
  /// In de, this message translates to:
  /// **' Seite(n) {pages} haben keinen Textlayer (Scan) und wurden nicht durchsucht.'**
  String pdfReplaceNotSearchedSuffix(String pages);

  /// No description provided for @pdfReplaceNoticeableBody.
  ///
  /// In de, this message translates to:
  /// **'{warnings}\n\nDer Ersatz bleibt dadurch im Dokument erkennbar. Trotzdem ersetzen?'**
  String pdfReplaceNoticeableBody(String warnings);

  /// No description provided for @pdfReplaceNoticeableTitle.
  ///
  /// In de, this message translates to:
  /// **'Ersatz fällt möglicherweise auf'**
  String get pdfReplaceNoticeableTitle;

  /// No description provided for @pdfReplaceReplacementLabel.
  ///
  /// In de, this message translates to:
  /// **'Ersatztext'**
  String get pdfReplaceReplacementLabel;

  /// No description provided for @pdfReplaceSearchLabel.
  ///
  /// In de, this message translates to:
  /// **'Suchtext'**
  String get pdfReplaceSearchLabel;

  /// No description provided for @pdfReplaceSelectHitFirst.
  ///
  /// In de, this message translates to:
  /// **'Bitte zuerst einen Treffer auswählen.'**
  String get pdfReplaceSelectHitFirst;

  /// No description provided for @pdfReplaceSelectedBase.
  ///
  /// In de, this message translates to:
  /// **'Ausgewählt: „{text}\" (Seite {page}'**
  String pdfReplaceSelectedBase(int page, String text);

  /// No description provided for @pdfReplaceSelectedFont.
  ///
  /// In de, this message translates to:
  /// **', {name}'**
  String pdfReplaceSelectedFont(String name);

  /// No description provided for @pdfReplaceSelectedSize.
  ///
  /// In de, this message translates to:
  /// **', {size} pt'**
  String pdfReplaceSelectedSize(String size);

  /// No description provided for @pdfReplaceTitle.
  ///
  /// In de, this message translates to:
  /// **'Text ersetzen (visuell)'**
  String get pdfReplaceTitle;

  /// No description provided for @pdfSaveSafTooltip.
  ///
  /// In de, this message translates to:
  /// **'PDF speichern (SAF)'**
  String get pdfSaveSafTooltip;

  /// No description provided for @pdfSaved.
  ///
  /// In de, this message translates to:
  /// **'PDF gespeichert.'**
  String get pdfSaved;

  /// No description provided for @pdfSearchButton.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get pdfSearchButton;

  /// No description provided for @pdfSearchFailed.
  ///
  /// In de, this message translates to:
  /// **'Suche fehlgeschlagen'**
  String get pdfSearchFailed;

  /// No description provided for @pdfSelectedElement.
  ///
  /// In de, this message translates to:
  /// **'Ausgewählt: {label}'**
  String pdfSelectedElement(String label);

  /// No description provided for @pdfShareTooltip.
  ///
  /// In de, this message translates to:
  /// **'PDF teilen'**
  String get pdfShareTooltip;

  /// No description provided for @pdfShared.
  ///
  /// In de, this message translates to:
  /// **'PDF wurde geteilt.'**
  String get pdfShared;

  /// No description provided for @pdfSignature.
  ///
  /// In de, this message translates to:
  /// **'Signatur'**
  String get pdfSignature;

  /// No description provided for @pdfSizePtLabel.
  ///
  /// In de, this message translates to:
  /// **'Größe (pt)'**
  String get pdfSizePtLabel;

  /// No description provided for @pdfSizeValue.
  ///
  /// In de, this message translates to:
  /// **'Größe: {size}'**
  String pdfSizeValue(int size);

  /// No description provided for @pdfTapPageHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe die Seite an …'**
  String get pdfTapPageHint;

  /// No description provided for @pdfText.
  ///
  /// In de, this message translates to:
  /// **'Text'**
  String get pdfText;

  /// No description provided for @pdfTextColorLabel.
  ///
  /// In de, this message translates to:
  /// **'Textfarbe:'**
  String get pdfTextColorLabel;

  /// No description provided for @pdfToolsCompress.
  ///
  /// In de, this message translates to:
  /// **'PDF komprimieren'**
  String get pdfToolsCompress;

  /// No description provided for @pdfToolsCompressNotSmaller.
  ///
  /// In de, this message translates to:
  /// **'Das Ergebnis ({resultBytes} Bytes) ist nicht kleiner als das Original ({originalBytes} Bytes). Es wurde nichts exportiert — das Original bleibt die bessere Datei.'**
  String pdfToolsCompressNotSmaller(int originalBytes, int resultBytes);

  /// No description provided for @pdfToolsCompressSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Seiten als Bilder neu kodieren — ehrlich mit Größenvergleich'**
  String get pdfToolsCompressSubtitle;

  /// No description provided for @pdfToolsCompressed.
  ///
  /// In de, this message translates to:
  /// **'Komprimiert: {originalBytes} → {resultBytes} Bytes.'**
  String pdfToolsCompressed(int originalBytes, int resultBytes);

  /// No description provided for @pdfToolsEmbedSignature.
  ///
  /// In de, this message translates to:
  /// **'Signatur einbetten'**
  String get pdfToolsEmbedSignature;

  /// No description provided for @pdfToolsEmbedSignatureSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte oder neue Signatur frei auf der Seite platzieren (keine qualifizierte Signatur)'**
  String get pdfToolsEmbedSignatureSubtitle;

  /// No description provided for @pdfToolsHowBody.
  ///
  /// In de, this message translates to:
  /// **'Seiten werden auf dem Gerät als Bilder verarbeitet. Das Ergebnis ist ein neues PDF ohne Textlayer (Seiten sind nicht durchsuchbar) und ohne Metadaten des Originals. Das Original bleibt immer unverändert.'**
  String get pdfToolsHowBody;

  /// No description provided for @pdfToolsHowTitle.
  ///
  /// In de, this message translates to:
  /// **'So arbeiten die Werkzeuge'**
  String get pdfToolsHowTitle;

  /// No description provided for @pdfToolsMerge.
  ///
  /// In de, this message translates to:
  /// **'PDFs zusammenführen'**
  String get pdfToolsMerge;

  /// No description provided for @pdfToolsMergeSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Mehrere PDFs in gewählter Reihenfolge zu einem PDF'**
  String get pdfToolsMergeSubtitle;

  /// No description provided for @pdfToolsMerged.
  ///
  /// In de, this message translates to:
  /// **'Zusammengeführt: {count} PDFs → neue Datei erstellt.'**
  String pdfToolsMerged(int count);

  /// No description provided for @pdfToolsPro.
  ///
  /// In de, this message translates to:
  /// **'PDF Pro'**
  String get pdfToolsPro;

  /// No description provided for @pdfToolsProSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Text, Stempel und Bilder platzieren, Seiten verwalten — der Textlayer bleibt erhalten'**
  String get pdfToolsProSubtitle;

  /// No description provided for @pdfToolsProcessing.
  ///
  /// In de, this message translates to:
  /// **'Wird verarbeitet — große PDFs brauchen einen Moment.'**
  String get pdfToolsProcessing;

  /// No description provided for @pdfToolsRedact.
  ///
  /// In de, this message translates to:
  /// **'Echt schwärzen (Redaction)'**
  String get pdfToolsRedact;

  /// No description provided for @pdfToolsRedactSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Bereiche werden als Pixel entfernt — nicht nur übermalt'**
  String get pdfToolsRedactSubtitle;

  /// No description provided for @pdfToolsSavedSignaturesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Signaturen einmal zeichnen und beliebig oft verwenden'**
  String get pdfToolsSavedSignaturesSubtitle;

  /// No description provided for @pdfToolsSelectAtLeastTwo.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens 2 PDFs auswählen.'**
  String get pdfToolsSelectAtLeastTwo;

  /// No description provided for @pdfToolsTitle.
  ///
  /// In de, this message translates to:
  /// **'PDF-Werkzeuge'**
  String get pdfToolsTitle;

  /// No description provided for @pdfUnlock.
  ///
  /// In de, this message translates to:
  /// **'Entsperren'**
  String get pdfUnlock;

  /// No description provided for @redactApply.
  ///
  /// In de, this message translates to:
  /// **'Anwenden'**
  String get redactApply;

  /// No description provided for @redactApplyExport.
  ///
  /// In de, this message translates to:
  /// **'Schwärzen und als neues PDF exportieren'**
  String get redactApplyExport;

  /// No description provided for @redactConfirmLabel.
  ///
  /// In de, this message translates to:
  /// **'Schwärzen'**
  String get redactConfirmLabel;

  /// No description provided for @redactConfirmMessage.
  ///
  /// In de, this message translates to:
  /// **'Die markierten Bereiche werden auf einer Rasterkopie der Seite dauerhaft als Pixel geschwärzt. Das Ergebnis ist ein neues PDF ohne Textlayer; das Original bleibt unverändert. Prüfe das Ergebnis vor dem Weitergeben.'**
  String get redactConfirmMessage;

  /// No description provided for @redactConfirmTitle.
  ///
  /// In de, this message translates to:
  /// **'Wirklich schwärzen?'**
  String get redactConfirmTitle;

  /// No description provided for @redactDeleteProfileTooltip.
  ///
  /// In de, this message translates to:
  /// **'Profil löschen'**
  String get redactDeleteProfileTooltip;

  /// No description provided for @redactDragHint.
  ///
  /// In de, this message translates to:
  /// **'Bereiche mit dem Finger oder der Maus aufziehen:'**
  String get redactDragHint;

  /// No description provided for @redactFailed.
  ///
  /// In de, this message translates to:
  /// **'Schwärzung fehlgeschlagen'**
  String get redactFailed;

  /// No description provided for @redactProfileApplyMessage.
  ///
  /// In de, this message translates to:
  /// **'Die aktuellen Bereiche auf dieser Seite werden durch die {count, plural, =1{1 Bereich} other{{count} Bereiche}} des Profils ersetzt. Profile sind seitenunabhängig (relative Koordinaten): Auf Seiten mit anderem Format liegen die Bereiche relativ gleich, decken aber möglicherweise andere Inhalte ab — prüfe die Markierungen vor dem Schwärzen.'**
  String redactProfileApplyMessage(int count);

  /// No description provided for @redactProfileApplyTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil „{name}\" anwenden?'**
  String redactProfileApplyTitle(String name);

  /// No description provided for @redactProfileCorrupt.
  ///
  /// In de, this message translates to:
  /// **'Profil „{name}\" ist beschädigt'**
  String redactProfileCorrupt(String name);

  /// No description provided for @redactProfileDeleteFailed.
  ///
  /// In de, this message translates to:
  /// **'Profil konnte nicht gelöscht werden'**
  String get redactProfileDeleteFailed;

  /// No description provided for @redactProfileDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Profil „{name}\" wirklich löschen?'**
  String redactProfileDeleteMessage(String name);

  /// No description provided for @redactProfileDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil löschen?'**
  String get redactProfileDeleteTitle;

  /// No description provided for @redactProfileEmpty.
  ///
  /// In de, this message translates to:
  /// **'Profil „{name}\" hat keine Bereiche.'**
  String redactProfileEmpty(String name);

  /// No description provided for @redactProfileNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Profilname (z. B. Ausweiskopie)'**
  String get redactProfileNameLabel;

  /// No description provided for @redactProfileSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Profil konnte nicht gespeichert werden'**
  String get redactProfileSaveFailed;

  /// No description provided for @redactProfileSaveTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil speichern'**
  String get redactProfileSaveTitle;

  /// No description provided for @redactProfileSaved.
  ///
  /// In de, this message translates to:
  /// **'Profil „{name}\" gespeichert.'**
  String redactProfileSaved(String name);

  /// No description provided for @redactProfilesLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Profile konnten nicht geladen werden'**
  String get redactProfilesLoadFailed;

  /// No description provided for @redactProfilesNote.
  ///
  /// In de, this message translates to:
  /// **'Profile sind seitenunabhängig (relative Koordinaten). Anwenden ersetzt die Bereiche der aktuell gewählten Seite — immer erst nach Bestätigung.'**
  String get redactProfilesNote;

  /// No description provided for @redactRectCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Bereich} other{{count} Bereiche}}'**
  String redactRectCount(int count);

  /// No description provided for @redactRegionCoords.
  ///
  /// In de, this message translates to:
  /// **'x {x} %, y {y} %, {w} % × {h} %'**
  String redactRegionCoords(String h, String w, String x, String y);

  /// No description provided for @redactRegionDefault.
  ///
  /// In de, this message translates to:
  /// **'Bereich {index}'**
  String redactRegionDefault(int index);

  /// No description provided for @redactRegionLabel.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung Bereich {index}'**
  String redactRegionLabel(int index);

  /// No description provided for @redactRemoveRegion.
  ///
  /// In de, this message translates to:
  /// **'Bereich entfernen'**
  String get redactRemoveRegion;

  /// No description provided for @redactSaveRegionsAsProfile.
  ///
  /// In de, this message translates to:
  /// **'Bereiche als Profil speichern'**
  String get redactSaveRegionsAsProfile;

  /// No description provided for @redactSavedProfiles.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Profile'**
  String get redactSavedProfiles;

  /// No description provided for @redactTitle.
  ///
  /// In de, this message translates to:
  /// **'Echt schwärzen'**
  String get redactTitle;

  /// No description provided for @redactVerifyButton.
  ///
  /// In de, this message translates to:
  /// **'Schwärzung prüfen (Prüfcheck)'**
  String get redactVerifyButton;

  /// No description provided for @redactVerifyCoveredTitle.
  ///
  /// In de, this message translates to:
  /// **'Im Original abgedeckte Begriffe:'**
  String get redactVerifyCoveredTitle;

  /// No description provided for @redactVerifyFailed.
  ///
  /// In de, this message translates to:
  /// **'Prüfcheck fehlgeschlagen'**
  String get redactVerifyFailed;

  /// No description provided for @redactVerifyImportant.
  ///
  /// In de, this message translates to:
  /// **'Wichtig: Der Check prüft die Textebene. Was auf dem Bild selbst lesbar bliebe, kann er nicht sehen — gleiche die Begriffsliste oben mit dem Ergebnisbild ab, bevor du es weitergibst.'**
  String get redactVerifyImportant;

  /// No description provided for @redactVerifyNoText.
  ///
  /// In de, this message translates to:
  /// **'Unter den geschwärzten Bereichen lag kein lesbarer Text (z. B. Scan ohne Textlayer) — der Text-Check konnte keine Begriffe prüfen. Kontrolliere das Ergebnisbild selbst.'**
  String get redactVerifyNoText;

  /// No description provided for @redactVerifyPartial.
  ///
  /// In de, this message translates to:
  /// **'Nur teilweise abgedeckt — bitte im Ergebnisbild kontrollieren: {terms}'**
  String redactVerifyPartial(String terms);

  /// No description provided for @redactVerifyPassed.
  ///
  /// In de, this message translates to:
  /// **'Alle abgedeckten Begriffe sind im Ergebnis nicht mehr auffindbar.'**
  String get redactVerifyPassed;

  /// No description provided for @redactVerifyRasterNote.
  ///
  /// In de, this message translates to:
  /// **'Das Ergebnis ist ein Rasterbild ohne Textlayer — Begriffe sind dort nicht durchsuchbar oder kopierbar.'**
  String get redactVerifyRasterNote;

  /// No description provided for @redactVerifyTitle.
  ///
  /// In de, this message translates to:
  /// **'Prüfcheck der Schwärzung'**
  String get redactVerifyTitle;

  /// No description provided for @redactVerifyWarning.
  ///
  /// In de, this message translates to:
  /// **'Warnung: Diese Begriffe wurden im Ergebnis noch gefunden: {terms}'**
  String redactVerifyWarning(String terms);

  /// No description provided for @redactWhyBody.
  ///
  /// In de, this message translates to:
  /// **'Einfaches Übermalen lässt den Text im PDF zurück — er bleibt kopierbar. Hier wird die Seite als Bild gerendert und die Bereiche werden als Pixel ersetzt. Preis: Das Ergebnis ist ein Bild-PDF ohne Textlayer und nicht durchsuchbar. Das Original bleibt immer unverändert.'**
  String get redactWhyBody;

  /// No description provided for @redactWhyTitle.
  ///
  /// In de, this message translates to:
  /// **'Warum Raster-Schwärzung?'**
  String get redactWhyTitle;

  /// No description provided for @reminderAddButton.
  ///
  /// In de, this message translates to:
  /// **'Erinnerung hinzufügen'**
  String get reminderAddButton;

  /// No description provided for @reminderAnchorContractEnd.
  ///
  /// In de, this message translates to:
  /// **'Vertragsende'**
  String get reminderAnchorContractEnd;

  /// No description provided for @reminderAnchorFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Bezugspunkt'**
  String get reminderAnchorFieldLabel;

  /// No description provided for @reminderAnchorNoticeDay.
  ///
  /// In de, this message translates to:
  /// **'Kündigungstag'**
  String get reminderAnchorNoticeDay;

  /// No description provided for @reminderBeforeAnchorMissingDate.
  ///
  /// In de, this message translates to:
  /// **'{offset} vor dem {anchor} → Ankerdatum fehlt'**
  String reminderBeforeAnchorMissingDate(String anchor, String offset);

  /// No description provided for @reminderChipText.
  ///
  /// In de, this message translates to:
  /// **'{offset} vorher → Erinnerung am {date}'**
  String reminderChipText(String date, String offset);

  /// No description provided for @reminderValueFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Wert'**
  String get reminderValueFieldLabel;

  /// No description provided for @reminderWholeNumberError.
  ///
  /// In de, this message translates to:
  /// **'Bitte eine ganze Zahl ab 1 eingeben.'**
  String get reminderWholeNumberError;

  /// No description provided for @roomsAdd.
  ///
  /// In de, this message translates to:
  /// **'Raum'**
  String get roomsAdd;

  /// No description provided for @roomsAddDefect.
  ///
  /// In de, this message translates to:
  /// **'Mangel hinzufügen'**
  String get roomsAddDefect;

  /// No description provided for @roomsAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Raum hinzufügen'**
  String get roomsAddTitle;

  /// No description provided for @roomsConditionDefect.
  ///
  /// In de, this message translates to:
  /// **'Mängel'**
  String get roomsConditionDefect;

  /// No description provided for @roomsConditionHeader.
  ///
  /// In de, this message translates to:
  /// **'Zustand'**
  String get roomsConditionHeader;

  /// No description provided for @roomsConditionLine.
  ///
  /// In de, this message translates to:
  /// **'Zustand: {condition}'**
  String roomsConditionLine(String condition);

  /// No description provided for @roomsConditionOk.
  ///
  /// In de, this message translates to:
  /// **'in Ordnung'**
  String get roomsConditionOk;

  /// No description provided for @roomsConditionOpen.
  ///
  /// In de, this message translates to:
  /// **'offen'**
  String get roomsConditionOpen;

  /// No description provided for @roomsConditionUninspected.
  ///
  /// In de, this message translates to:
  /// **'nicht geprüft'**
  String get roomsConditionUninspected;

  /// No description provided for @roomsDefectCostHelper.
  ///
  /// In de, this message translates to:
  /// **'Für die Kautionsabrechnung beim Auszug; leer = nicht beziffert.'**
  String get roomsDefectCostHelper;

  /// No description provided for @roomsDefectCostInvalid.
  ///
  /// In de, this message translates to:
  /// **'Kein gültiger Betrag (z. B. 120,50)'**
  String get roomsDefectCostInvalid;

  /// No description provided for @roomsDefectCostLabel.
  ///
  /// In de, this message translates to:
  /// **'Reparaturkosten (optional)'**
  String get roomsDefectCostLabel;

  /// No description provided for @roomsDefectDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Mangel „{title}“ wird mit allen Fotos gelöscht.'**
  String roomsDefectDeleteMessage(String title);

  /// No description provided for @roomsDefectDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Mangel löschen?'**
  String get roomsDefectDeleteTitle;

  /// No description provided for @roomsDefectDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Mangel löschen'**
  String get roomsDefectDeleteTooltip;

  /// No description provided for @roomsDefectDescLabel.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get roomsDefectDescLabel;

  /// No description provided for @roomsDefectEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Mangel bearbeiten'**
  String get roomsDefectEditTitle;

  /// No description provided for @roomsDefectTitleLabel.
  ///
  /// In de, this message translates to:
  /// **'Bezeichnung *'**
  String get roomsDefectTitleLabel;

  /// No description provided for @roomsDefectsHeader.
  ///
  /// In de, this message translates to:
  /// **'Mängel'**
  String get roomsDefectsHeader;

  /// No description provided for @roomsDeleteRoom.
  ///
  /// In de, this message translates to:
  /// **'Raum löschen'**
  String get roomsDeleteRoom;

  /// No description provided for @roomsDeleteRoomMessage.
  ///
  /// In de, this message translates to:
  /// **'Der Raum „{name}“ wird mit allen Mängeln und Fotos gelöscht.'**
  String roomsDeleteRoomMessage(String name);

  /// No description provided for @roomsDeleteRoomTitle.
  ///
  /// In de, this message translates to:
  /// **'Raum löschen?'**
  String get roomsDeleteRoomTitle;

  /// No description provided for @roomsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Räume vorhanden.'**
  String get roomsEmpty;

  /// No description provided for @roomsNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Raumname'**
  String get roomsNameLabel;

  /// No description provided for @roomsNoDefects.
  ///
  /// In de, this message translates to:
  /// **'Keine Mängel in diesem Raum.'**
  String get roomsNoDefects;

  /// No description provided for @roomsNotFound.
  ///
  /// In de, this message translates to:
  /// **'Raum nicht gefunden.'**
  String get roomsNotFound;

  /// No description provided for @roomsPhotoImportFailed.
  ///
  /// In de, this message translates to:
  /// **'Foto konnte nicht importiert werden'**
  String get roomsPhotoImportFailed;

  /// No description provided for @roomsPhotosLoadFailed.
  ///
  /// In de, this message translates to:
  /// **'Fotos konnten nicht geladen werden'**
  String get roomsPhotosLoadFailed;

  /// No description provided for @roomsRepairCostLine.
  ///
  /// In de, this message translates to:
  /// **'Reparaturkosten: {amount}'**
  String roomsRepairCostLine(String amount);

  /// No description provided for @roomsRepairCostUnknown.
  ///
  /// In de, this message translates to:
  /// **'Reparaturkosten: nicht beziffert'**
  String get roomsRepairCostUnknown;

  /// No description provided for @roomsRoom.
  ///
  /// In de, this message translates to:
  /// **'Raum'**
  String get roomsRoom;

  /// No description provided for @roomsTitle.
  ///
  /// In de, this message translates to:
  /// **'Räume & Mängel'**
  String get roomsTitle;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// No description provided for @scanBoxNotFound.
  ///
  /// In de, this message translates to:
  /// **'Dieser Karton wurde nicht gefunden (Karton {boxNumber}).'**
  String scanBoxNotFound(int boxNumber);

  /// No description provided for @scanForeignCode.
  ///
  /// In de, this message translates to:
  /// **'Fremder QR-Code (wird nicht ausgeführt):\n{code}'**
  String scanForeignCode(String code);

  /// No description provided for @scanHint.
  ///
  /// In de, this message translates to:
  /// **'Etikett eines Kartons in den Rahmen halten — der Karton öffnet sich direkt. Funktioniert komplett offline.'**
  String get scanHint;

  /// No description provided for @scanTitle.
  ///
  /// In de, this message translates to:
  /// **'QR-Code scannen'**
  String get scanTitle;

  /// No description provided for @scanTorchTooltip.
  ///
  /// In de, this message translates to:
  /// **'Taschenlampe'**
  String get scanTorchTooltip;

  /// No description provided for @search.
  ///
  /// In de, this message translates to:
  /// **'Suche'**
  String get search;

  /// No description provided for @searchBoxGone.
  ///
  /// In de, this message translates to:
  /// **'Karton nicht mehr vorhanden.'**
  String get searchBoxGone;

  /// No description provided for @searchBoxItems.
  ///
  /// In de, this message translates to:
  /// **'Kartoninhalte'**
  String get searchBoxItems;

  /// No description provided for @searchBoxes.
  ///
  /// In de, this message translates to:
  /// **'Kartons'**
  String get searchBoxes;

  /// No description provided for @searchChecklist.
  ///
  /// In de, this message translates to:
  /// **'Checkliste'**
  String get searchChecklist;

  /// No description provided for @searchDocuments.
  ///
  /// In de, this message translates to:
  /// **'Dokumente'**
  String get searchDocuments;

  /// No description provided for @searchEmptyPrompt.
  ///
  /// In de, this message translates to:
  /// **'Suchbegriff eingeben, um alle Module zu durchsuchen.'**
  String get searchEmptyPrompt;

  /// No description provided for @searchEntryGone.
  ///
  /// In de, this message translates to:
  /// **'Eintrag nicht mehr vorhanden.'**
  String get searchEntryGone;

  /// No description provided for @searchFieldLabel.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get searchFieldLabel;

  /// No description provided for @searchHandovers.
  ///
  /// In de, this message translates to:
  /// **'Übergaben'**
  String get searchHandovers;

  /// No description provided for @searchHintExample.
  ///
  /// In de, this message translates to:
  /// **'z. B. Küchenmaschine, Mietvertrag, Ummeldung …'**
  String get searchHintExample;

  /// No description provided for @searchLedger.
  ///
  /// In de, this message translates to:
  /// **'Buchungen'**
  String get searchLedger;

  /// No description provided for @searchLocalNote.
  ///
  /// In de, this message translates to:
  /// **'Die Suche läuft vollständig auf diesem Gerät (FTS5-Index). Es werden keine Daten gesendet.'**
  String get searchLocalNote;

  /// No description provided for @searchNoDetailPage.
  ///
  /// In de, this message translates to:
  /// **'Für diesen Treffer gibt es keine Detailseite.'**
  String get searchNoDetailPage;

  /// No description provided for @searchNoResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Treffer für „{query}“.'**
  String searchNoResults(String query);

  /// No description provided for @searchOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstige'**
  String get searchOther;

  /// No description provided for @searchSubscriptions.
  ///
  /// In de, this message translates to:
  /// **'Abos & Verträge'**
  String get searchSubscriptions;

  /// No description provided for @searchTaskGone.
  ///
  /// In de, this message translates to:
  /// **'Aufgabe nicht mehr vorhanden.'**
  String get searchTaskGone;

  /// No description provided for @searchTemplateDrafts.
  ///
  /// In de, this message translates to:
  /// **'Vorlagen-Entwürfe'**
  String get searchTemplateDrafts;

  /// No description provided for @seedItemBroadcastFee.
  ///
  /// In de, this message translates to:
  /// **'Rundfunkbeitrag ummelden'**
  String get seedItemBroadcastFee;

  /// No description provided for @seedItemCarInsurance.
  ///
  /// In de, this message translates to:
  /// **'Kfz ummelden (falls vorhanden), Versicherungen Adresse ändern'**
  String get seedItemCarInsurance;

  /// No description provided for @seedItemDefrostFridge.
  ///
  /// In de, this message translates to:
  /// **'Kühlschrank abtauen, Gefriergut verbrauchen'**
  String get seedItemDefrostFridge;

  /// No description provided for @seedItemDepositReturn.
  ///
  /// In de, this message translates to:
  /// **'Kautionsrückzahlung alte Wohnung verfolgen'**
  String get seedItemDepositReturn;

  /// No description provided for @seedItemDepositReturnDesc.
  ///
  /// In de, this message translates to:
  /// **'Im Kautions-Ledger der Übergabe dokumentieren.'**
  String get seedItemDepositReturnDesc;

  /// No description provided for @seedItemHandoverProtocol.
  ///
  /// In de, this message translates to:
  /// **'Übergabeprotokoll alte und neue Wohnung mit Fotos + Signatur'**
  String get seedItemHandoverProtocol;

  /// No description provided for @seedItemInternet.
  ///
  /// In de, this message translates to:
  /// **'Internet/Telefon ummelden oder neu abschließen'**
  String get seedItemInternet;

  /// No description provided for @seedItemKeyHandoverDates.
  ///
  /// In de, this message translates to:
  /// **'Schlüsselübergabe-Termine alt/neu vereinbaren'**
  String get seedItemKeyHandoverDates;

  /// No description provided for @seedItemLeaseSigned.
  ///
  /// In de, this message translates to:
  /// **'Mietvertrag neue Wohnung unterschrieben, Kaution geklärt'**
  String get seedItemLeaseSigned;

  /// No description provided for @seedItemMailForwarding.
  ///
  /// In de, this message translates to:
  /// **'Nachsendeauftrag bei der Post einrichten'**
  String get seedItemMailForwarding;

  /// No description provided for @seedItemMeterPhotos.
  ///
  /// In de, this message translates to:
  /// **'Zählerstände alte Wohnung fotografieren'**
  String get seedItemMeterPhotos;

  /// No description provided for @seedItemMeterPhotosDesc.
  ///
  /// In de, this message translates to:
  /// **'Am besten direkt im Übergabe-Modul erfassen.'**
  String get seedItemMeterPhotosDesc;

  /// No description provided for @seedItemMovers.
  ///
  /// In de, this message translates to:
  /// **'Umzugsfirma/Transport buchen oder Helfer organisieren'**
  String get seedItemMovers;

  /// No description provided for @seedItemMovingDay.
  ///
  /// In de, this message translates to:
  /// **'Umzugstag: Kartons zählen, QR-Scan beim Ein-/Ausladen'**
  String get seedItemMovingDay;

  /// No description provided for @seedItemNamePlates.
  ///
  /// In de, this message translates to:
  /// **'Namensschilder Klingel/Briefkasten, Wohnung auf Mängel prüfen'**
  String get seedItemNamePlates;

  /// No description provided for @seedItemNotifyAddress.
  ///
  /// In de, this message translates to:
  /// **'Arbeitgeber, Krankenkasse, Bank über neue Adresse informieren'**
  String get seedItemNotifyAddress;

  /// No description provided for @seedItemPackingSupplies.
  ///
  /// In de, this message translates to:
  /// **'Kartons, Verpackung, Etiketten besorgen; ausmisten'**
  String get seedItemPackingSupplies;

  /// No description provided for @seedItemRegistration.
  ///
  /// In de, this message translates to:
  /// **'Ummeldung beim Bürgeramt'**
  String get seedItemRegistration;

  /// No description provided for @seedItemRegistrationDesc.
  ///
  /// In de, this message translates to:
  /// **'Übliche Frist: 14 Tage nach Einzug — bitte örtlich prüfen.'**
  String get seedItemRegistrationDesc;

  /// No description provided for @seedItemStandingOrders.
  ///
  /// In de, this message translates to:
  /// **'Daueraufträge und Abos auf neue Adresse/Kosten prüfen'**
  String get seedItemStandingOrders;

  /// No description provided for @seedItemTerminateOld.
  ///
  /// In de, this message translates to:
  /// **'Alte Wohnung fristgerecht kündigen'**
  String get seedItemTerminateOld;

  /// No description provided for @seedItemTerminateOldDesc.
  ///
  /// In de, this message translates to:
  /// **'Frist im eigenen Mietvertrag prüfen.'**
  String get seedItemTerminateOldDesc;

  /// No description provided for @seedItemUnpackInventory.
  ///
  /// In de, this message translates to:
  /// **'Alle Kartons ausgepackt? Inventar für Hausratversicherung exportieren'**
  String get seedItemUnpackInventory;

  /// No description provided for @seedItemUtilities.
  ///
  /// In de, this message translates to:
  /// **'Strom/Gas: Abmeldung alt, Anmeldung neu'**
  String get seedItemUtilities;

  /// No description provided for @seedItemUtilitiesDesc.
  ///
  /// In de, this message translates to:
  /// **'Zählerstände am Übergabetag notieren (Übergabe-Modul).'**
  String get seedItemUtilitiesDesc;

  /// No description provided for @seedKeyTypeBasement.
  ///
  /// In de, this message translates to:
  /// **'Keller'**
  String get seedKeyTypeBasement;

  /// No description provided for @seedKeyTypeFlat.
  ///
  /// In de, this message translates to:
  /// **'Wohnung'**
  String get seedKeyTypeFlat;

  /// No description provided for @seedKeyTypeFrontDoor.
  ///
  /// In de, this message translates to:
  /// **'Haustür'**
  String get seedKeyTypeFrontDoor;

  /// No description provided for @seedKeyTypeGarage.
  ///
  /// In de, this message translates to:
  /// **'Garage'**
  String get seedKeyTypeGarage;

  /// No description provided for @seedKeyTypeMailbox.
  ///
  /// In de, this message translates to:
  /// **'Briefkasten'**
  String get seedKeyTypeMailbox;

  /// No description provided for @seedKeyTypeOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstige'**
  String get seedKeyTypeOther;

  /// No description provided for @seedRoomBalcony.
  ///
  /// In de, this message translates to:
  /// **'Balkon/Terrasse'**
  String get seedRoomBalcony;

  /// No description provided for @seedRoomBasement.
  ///
  /// In de, this message translates to:
  /// **'Keller'**
  String get seedRoomBasement;

  /// No description provided for @seedRoomBathroom.
  ///
  /// In de, this message translates to:
  /// **'Bad'**
  String get seedRoomBathroom;

  /// No description provided for @seedRoomBedroom.
  ///
  /// In de, this message translates to:
  /// **'Schlafzimmer'**
  String get seedRoomBedroom;

  /// No description provided for @seedRoomGarage.
  ///
  /// In de, this message translates to:
  /// **'Garage/Stellplatz'**
  String get seedRoomGarage;

  /// No description provided for @seedRoomHallway.
  ///
  /// In de, this message translates to:
  /// **'Flur'**
  String get seedRoomHallway;

  /// No description provided for @seedRoomKidsRoom.
  ///
  /// In de, this message translates to:
  /// **'Kinderzimmer'**
  String get seedRoomKidsRoom;

  /// No description provided for @seedRoomKitchen.
  ///
  /// In de, this message translates to:
  /// **'Küche'**
  String get seedRoomKitchen;

  /// No description provided for @seedRoomLivingRoom.
  ///
  /// In de, this message translates to:
  /// **'Wohnzimmer'**
  String get seedRoomLivingRoom;

  /// No description provided for @seedRoomOffice.
  ///
  /// In de, this message translates to:
  /// **'Büro'**
  String get seedRoomOffice;

  /// No description provided for @seedRoomStorage.
  ///
  /// In de, this message translates to:
  /// **'Abstellraum'**
  String get seedRoomStorage;

  /// No description provided for @seedRoomWc.
  ///
  /// In de, this message translates to:
  /// **'WC'**
  String get seedRoomWc;

  /// No description provided for @settings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get settings;

  /// No description provided for @settingsBackupReminderSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Hinweis, wenn noch nie oder seit über 30 Tagen kein Backup erstellt wurde.'**
  String get settingsBackupReminderSubtitle;

  /// No description provided for @settingsBackupReminderTitle.
  ///
  /// In de, this message translates to:
  /// **'Backup-Erinnerung auf dem Startbildschirm'**
  String get settingsBackupReminderTitle;

  /// No description provided for @settingsBrowserOpenFailed.
  ///
  /// In de, this message translates to:
  /// **'Der Browser konnte nicht geöffnet werden — bitte die Adresse oben manuell aufrufen.'**
  String get settingsBrowserOpenFailed;

  /// No description provided for @settingsCheckUpdates.
  ///
  /// In de, this message translates to:
  /// **'Nach Updates suchen'**
  String get settingsCheckUpdates;

  /// No description provided for @settingsCopyDiagnostics.
  ///
  /// In de, this message translates to:
  /// **'Diagnoseinfos kopieren'**
  String get settingsCopyDiagnostics;

  /// No description provided for @settingsCopyDiagnosticsSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Kopiert App-Version und Geräteinfos in die Zwischenablage. Es wird nichts automatisch gesendet.'**
  String get settingsCopyDiagnosticsSubtitle;

  /// No description provided for @settingsDiagnosticsCopied.
  ///
  /// In de, this message translates to:
  /// **'Diagnoseinfos kopiert.'**
  String get settingsDiagnosticsCopied;

  /// No description provided for @settingsDiagnosticsInfo.
  ///
  /// In de, this message translates to:
  /// **'UmzugTresor {version} (Build {build})\nSchema-Version: {schema}\nPlattform: Android (offline)'**
  String settingsDiagnosticsInfo(int build, int schema, String version);

  /// No description provided for @settingsForceOfflineSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Blockiert die Update-Prüfung vollständig: Es findet keinerlei Internet-Zugriff statt — auch nicht bei „Nach Updates suchen“.'**
  String get settingsForceOfflineSubtitle;

  /// No description provided for @settingsForceOfflineTitle.
  ///
  /// In de, this message translates to:
  /// **'Offline-Modus erzwingen'**
  String get settingsForceOfflineTitle;

  /// No description provided for @settingsInstalledVersion.
  ///
  /// In de, this message translates to:
  /// **'Installierte Version'**
  String get settingsInstalledVersion;

  /// No description provided for @settingsLanguage.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageHint.
  ///
  /// In de, this message translates to:
  /// **'Sprache der App-Oberfläche. „Systemsprache“ übernimmt die Sprache deines Geräts, wenn sie unterstützt wird, sonst Englisch.'**
  String get settingsLanguageHint;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In de, this message translates to:
  /// **'Systemsprache'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsOpenReleasePage.
  ///
  /// In de, this message translates to:
  /// **'Release-Seite öffnen'**
  String get settingsOpenReleasePage;

  /// No description provided for @settingsReminderLeadEmpty.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens einen gültigen Vorlauf angeben.'**
  String get settingsReminderLeadEmpty;

  /// No description provided for @settingsReminderLeadHelper.
  ///
  /// In de, this message translates to:
  /// **'Z. B. „14,3“ = 14 und 3 Tage vor der Frist. Es werden ungenaue Alarme verwendet (kein exakter Wecker), Erinnerungen kommen gegen 09:00 Uhr.'**
  String get settingsReminderLeadHelper;

  /// No description provided for @settingsReminderLeadInvalid.
  ///
  /// In de, this message translates to:
  /// **'Bitte nur ganze Zahlen, kommagetrennt angeben — nicht gespeichert.'**
  String get settingsReminderLeadInvalid;

  /// No description provided for @settingsReminderLeadLabel.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungs-Vorlauf (Tage, kommagetrennt)'**
  String get settingsReminderLeadLabel;

  /// No description provided for @settingsReminderLeadSaved.
  ///
  /// In de, this message translates to:
  /// **'Vorlauf gespeichert.'**
  String get settingsReminderLeadSaved;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In de, this message translates to:
  /// **'Darstellung'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionDiagnostics.
  ///
  /// In de, this message translates to:
  /// **'Diagnose'**
  String get settingsSectionDiagnostics;

  /// No description provided for @settingsSectionPhotos.
  ///
  /// In de, this message translates to:
  /// **'Fotos'**
  String get settingsSectionPhotos;

  /// No description provided for @settingsSectionReminders.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get settingsSectionReminders;

  /// No description provided for @settingsSectionUpdates.
  ///
  /// In de, this message translates to:
  /// **'Updates'**
  String get settingsSectionUpdates;

  /// No description provided for @settingsStripExifSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Entfernt u. a. GPS-Positionen aus importierten Fotos. Pro Foto im Importdialog änderbar.'**
  String get settingsStripExifSubtitle;

  /// No description provided for @settingsStripExifTitle.
  ///
  /// In de, this message translates to:
  /// **'EXIF-Daten beim Import entfernen (Standard)'**
  String get settingsStripExifTitle;

  /// No description provided for @settingsThemeDark.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeLight.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In de, this message translates to:
  /// **'Systemstandard'**
  String get settingsThemeSystem;

  /// No description provided for @settingsUpdateAvailable.
  ///
  /// In de, this message translates to:
  /// **'Version {version} ist verfügbar'**
  String settingsUpdateAvailable(String version);

  /// No description provided for @settingsUpdateAvailableMessage.
  ///
  /// In de, this message translates to:
  /// **'Version {version} ist verfügbar.'**
  String settingsUpdateAvailableMessage(String version);

  /// No description provided for @settingsUpdateBlockedOffline.
  ///
  /// In de, this message translates to:
  /// **'Die Update-Prüfung ist durch den erzwungenen Offline-Modus blockiert.'**
  String get settingsUpdateBlockedOffline;

  /// No description provided for @settingsUpdateCheckFailed.
  ///
  /// In de, this message translates to:
  /// **'Prüfung gerade nicht möglich (kein Netz oder Server nicht erreichbar) — die App läuft offline normal weiter.'**
  String get settingsUpdateCheckFailed;

  /// No description provided for @settingsUpdateInfoText.
  ///
  /// In de, this message translates to:
  /// **'Die App arbeitet vollständig offline. Nur die Update-Prüfung nutzt das Internet: Sie lädt eine kleine Versionsdatei und vergleicht die Version — es werden keine Daten von deinem Gerät gesendet. Updates lädst du selbst über die Release-Seite; die App installiert nichts von selbst.'**
  String get settingsUpdateInfoText;

  /// No description provided for @settingsUpdateUpToDate.
  ///
  /// In de, this message translates to:
  /// **'Du bist auf dem neuesten Stand.'**
  String get settingsUpdateUpToDate;

  /// No description provided for @settingsVersionBuild.
  ///
  /// In de, this message translates to:
  /// **'{version} (Build {build})'**
  String settingsVersionBuild(int build, String version);

  /// No description provided for @signAnyway.
  ///
  /// In de, this message translates to:
  /// **'Trotzdem unterschreiben'**
  String get signAnyway;

  /// No description provided for @signBackToCheck.
  ///
  /// In de, this message translates to:
  /// **'Zurück zur Prüfung'**
  String get signBackToCheck;

  /// No description provided for @signBothRequired.
  ///
  /// In de, this message translates to:
  /// **'Beide Unterschriften werden benötigt (bitte richtig unterschreiben, nicht nur antippen).'**
  String get signBothRequired;

  /// No description provided for @signChooseTitle.
  ///
  /// In de, this message translates to:
  /// **'Signatur wählen'**
  String get signChooseTitle;

  /// No description provided for @signClearSignature.
  ///
  /// In de, this message translates to:
  /// **'Signatur löschen'**
  String get signClearSignature;

  /// No description provided for @signConfirmMessage.
  ///
  /// In de, this message translates to:
  /// **'Nach dem Unterschreiben ist das Protokoll gesperrt und kann nicht mehr geändert werden. Die Hashkette wird eingefroren. Korrekturen sind danach nur als neue Version möglich.'**
  String get signConfirmMessage;

  /// No description provided for @signConfirmTitle.
  ///
  /// In de, this message translates to:
  /// **'Übergabe unterschreiben?'**
  String get signConfirmTitle;

  /// No description provided for @signCreatedOn.
  ///
  /// In de, this message translates to:
  /// **'Erstellt am {date}'**
  String signCreatedOn(String date);

  /// No description provided for @signDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Die Signatur „{name}\" wird mit ihren Dateien gelöscht. Bereits erstellte PDFs bleiben unverändert.'**
  String signDeleteMessage(String name);

  /// No description provided for @signDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Signatur löschen?'**
  String get signDeleteTitle;

  /// No description provided for @signDeleteTooltip.
  ///
  /// In de, this message translates to:
  /// **'Signatur löschen'**
  String get signDeleteTooltip;

  /// No description provided for @signDeleted.
  ///
  /// In de, this message translates to:
  /// **'Signatur gelöscht.'**
  String get signDeleted;

  /// No description provided for @signDisclaimerShort.
  ///
  /// In de, this message translates to:
  /// **'Die Unterschriften sind einfache elektronische Signaturen und keine qualifizierte elektronische Signatur nach eIDAS. Die Hashkette macht nachträgliche Änderungen erkennbar.'**
  String get signDisclaimerShort;

  /// No description provided for @signDisclaimerTime.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Zeitangaben stammen von der Geräteuhr und sind nicht fälschungssicher. Die Unterschriften sind keine qualifizierte elektronische Signatur nach eIDAS.'**
  String get signDisclaimerTime;

  /// No description provided for @signDrawNew.
  ///
  /// In de, this message translates to:
  /// **'Neu zeichnen'**
  String get signDrawNew;

  /// No description provided for @signDrawNewEllipsis.
  ///
  /// In de, this message translates to:
  /// **'Neu zeichnen …'**
  String get signDrawNewEllipsis;

  /// No description provided for @signDrawTitle.
  ///
  /// In de, this message translates to:
  /// **'Signatur zeichnen'**
  String get signDrawTitle;

  /// No description provided for @signEmptyOrTooShort.
  ///
  /// In de, this message translates to:
  /// **'Die Signatur ist leer oder zu kurz.'**
  String get signEmptyOrTooShort;

  /// No description provided for @signEmptyText.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Signatur gespeichert.\nZeichne eine Signatur und verwende sie beliebig oft zum Einbetten in PDFs.'**
  String get signEmptyText;

  /// No description provided for @signFileMissing.
  ///
  /// In de, this message translates to:
  /// **'Datei fehlt!'**
  String get signFileMissing;

  /// No description provided for @signImageNote.
  ///
  /// In de, this message translates to:
  /// **'Die Unterschrift wird als Bild eingefügt. Das ist keine digitale (kryptografische) Signatur.'**
  String get signImageNote;

  /// No description provided for @signIncompleteText.
  ///
  /// In de, this message translates to:
  /// **'Diese Punkte fehlen noch. Sie können jetzt zurück zur Prüfung oder bewusst trotzdem unterschreiben.'**
  String get signIncompleteText;

  /// No description provided for @signIncompleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Protokoll ist noch unvollständig'**
  String get signIncompleteTitle;

  /// No description provided for @signInfoBody.
  ///
  /// In de, this message translates to:
  /// **'Einmal zeichnen, beliebig oft auf PDF-Seiten platzieren. Gespeichert wird nur die Strichzeichnung (transparent) — das ist keine qualifizierte elektronische Signatur nach eIDAS.'**
  String get signInfoBody;

  /// No description provided for @signInfoTitle.
  ///
  /// In de, this message translates to:
  /// **'Wofür sind gespeicherte Signaturen?'**
  String get signInfoTitle;

  /// No description provided for @signIntro.
  ///
  /// In de, this message translates to:
  /// **'Beide Parteien unterschreiben direkt auf dem Gerät. Danach wird die Hashkette berechnet und die Übergabe gesperrt.'**
  String get signIntro;

  /// No description provided for @signLandlordSignature.
  ///
  /// In de, this message translates to:
  /// **'Unterschrift Vermieter/in ({name})'**
  String signLandlordSignature(String name);

  /// No description provided for @signNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Mein Name'**
  String get signNameHint;

  /// No description provided for @signNameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name der Signatur'**
  String get signNameLabel;

  /// No description provided for @signNameRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Namen für die Signatur angeben.'**
  String get signNameRequired;

  /// No description provided for @signNavSubtitleSigned.
  ///
  /// In de, this message translates to:
  /// **'Signaturen und Hashkette prüfen'**
  String get signNavSubtitleSigned;

  /// No description provided for @signNavSubtitleUnsigned.
  ///
  /// In de, this message translates to:
  /// **'Mieter/in und Vermieter/in unterschreiben, Hashkette einfrieren'**
  String get signNavSubtitleUnsigned;

  /// No description provided for @signNoneYetLong.
  ///
  /// In de, this message translates to:
  /// **'Noch keine gespeicherte Signatur — lege zuerst eine unter „Gespeicherte Signaturen\" an.'**
  String get signNoneYetLong;

  /// No description provided for @signNoneYetShort.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Signatur gespeichert — lege zuerst eine an.'**
  String get signNoneYetShort;

  /// No description provided for @signNowButton.
  ///
  /// In de, this message translates to:
  /// **'Jetzt unterschreiben und sperren'**
  String get signNowButton;

  /// No description provided for @signPadLabel.
  ///
  /// In de, this message translates to:
  /// **'Unterschrift'**
  String get signPadLabel;

  /// No description provided for @signPlaceTitle.
  ///
  /// In de, this message translates to:
  /// **'Signatur platzieren'**
  String get signPlaceTitle;

  /// No description provided for @signRenderFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Signatur konnte nicht gerendert werden.'**
  String get signRenderFailed;

  /// No description provided for @signSaved.
  ///
  /// In de, this message translates to:
  /// **'Signatur gespeichert.'**
  String get signSaved;

  /// No description provided for @signSavedFile.
  ///
  /// In de, this message translates to:
  /// **'Signatur gespeichert (SVG-Datei)'**
  String get signSavedFile;

  /// No description provided for @signSavedTitle.
  ///
  /// In de, this message translates to:
  /// **'Gespeicherte Signaturen'**
  String get signSavedTitle;

  /// No description provided for @signSignedSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Diese Übergabe ist gesperrt.'**
  String get signSignedSubtitle;

  /// No description provided for @signSignedTitle.
  ///
  /// In de, this message translates to:
  /// **'Unterschrieben'**
  String get signSignedTitle;

  /// No description provided for @signSigningButton.
  ///
  /// In de, this message translates to:
  /// **'Wird unterschrieben …'**
  String get signSigningButton;

  /// No description provided for @signSuccess.
  ///
  /// In de, this message translates to:
  /// **'Übergabe unterschrieben und gesperrt.'**
  String get signSuccess;

  /// No description provided for @signTenantSignature.
  ///
  /// In de, this message translates to:
  /// **'Unterschrift Mieter/in ({name})'**
  String signTenantSignature(String name);

  /// No description provided for @signTitle.
  ///
  /// In de, this message translates to:
  /// **'Unterschreiben'**
  String get signTitle;

  /// No description provided for @signUndoStroke.
  ///
  /// In de, this message translates to:
  /// **'Letzten Strich zurücknehmen'**
  String get signUndoStroke;

  /// No description provided for @signViewTitle.
  ///
  /// In de, this message translates to:
  /// **'Unterschriften ansehen'**
  String get signViewTitle;

  /// No description provided for @statsLine.
  ///
  /// In de, this message translates to:
  /// **'{chars, plural, =1{1 Zeichen} other{{chars} Zeichen}} · {words, plural, =1{1 Wort} other{{words} Wörter}} · {lines, plural, =1{1 Zeile} other{{lines} Zeilen}}'**
  String statsLine(int chars, int lines, int words);

  /// No description provided for @statsZeroChars.
  ///
  /// In de, this message translates to:
  /// **'0 Zeichen'**
  String get statsZeroChars;

  /// No description provided for @storageDeleteExportMessage.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ wird endgültig gelöscht.'**
  String storageDeleteExportMessage(String name);

  /// No description provided for @storageDeleteExportTitle.
  ///
  /// In de, this message translates to:
  /// **'Export löschen?'**
  String get storageDeleteExportTitle;

  /// No description provided for @storageDeleteExportTooltip.
  ///
  /// In de, this message translates to:
  /// **'Export löschen'**
  String get storageDeleteExportTooltip;

  /// No description provided for @storageDeleteFileMessage.
  ///
  /// In de, this message translates to:
  /// **'„{path}“ wird endgültig gelöscht. Das kann nicht rückgängig gemacht werden.'**
  String storageDeleteFileMessage(String path);

  /// No description provided for @storageDeleteFileTitle.
  ///
  /// In de, this message translates to:
  /// **'Datei löschen?'**
  String get storageDeleteFileTitle;

  /// No description provided for @storageDeleteFileTooltip.
  ///
  /// In de, this message translates to:
  /// **'Datei löschen'**
  String get storageDeleteFileTooltip;

  /// No description provided for @storageEmptyReport.
  ///
  /// In de, this message translates to:
  /// **'Kein Bericht verfügbar.'**
  String get storageEmptyReport;

  /// No description provided for @storageExportsSection.
  ///
  /// In de, this message translates to:
  /// **'Exporte'**
  String get storageExportsSection;

  /// No description provided for @storageHealthSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Erweiterte Prüfung: Datenbank, Suchindex, Dateien, Hashketten, Berechtigungen, Update- und Offline-Stand. Rein lesend; Reparaturen nur auf ausdrückliche Aktion.'**
  String get storageHealthSubtitle;

  /// No description provided for @storageIntegrityError.
  ///
  /// In de, this message translates to:
  /// **'Datenbank-Integrität: FEHLER'**
  String get storageIntegrityError;

  /// No description provided for @storageIntegrityNote.
  ///
  /// In de, this message translates to:
  /// **'Geprüft mit PRAGMA integrity_check. Bei Fehlern bitte ein Backup aus einer intakten Datei wiederherstellen.'**
  String get storageIntegrityNote;

  /// No description provided for @storageIntegrityOk.
  ///
  /// In de, this message translates to:
  /// **'Datenbank-Integrität: in Ordnung'**
  String get storageIntegrityOk;

  /// No description provided for @storageMediaCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Mediendatei} other{{count} Mediendateien}}'**
  String storageMediaCount(int count);

  /// No description provided for @storageNoExports.
  ///
  /// In de, this message translates to:
  /// **'Keine Exportdateien vorhanden.'**
  String get storageNoExports;

  /// No description provided for @storageNoOrphans.
  ///
  /// In de, this message translates to:
  /// **'Keine Waisen gefunden.'**
  String get storageNoOrphans;

  /// No description provided for @storageOrphanCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Datei ohne Referenz} other{{count} Dateien ohne Referenz}}'**
  String storageOrphanCount(int count);

  /// No description provided for @storageOrphanNote.
  ///
  /// In de, this message translates to:
  /// **'Diese Dateien werden von keinem Eintrag mehr verwendet. Löschen ist endgültig.'**
  String get storageOrphanNote;

  /// No description provided for @storageOrphansSection.
  ///
  /// In de, this message translates to:
  /// **'Mediendateien ohne Referenz (Waisen)'**
  String get storageOrphansSection;

  /// No description provided for @storageTitle.
  ///
  /// In de, this message translates to:
  /// **'Speicher & Integrität'**
  String get storageTitle;

  /// No description provided for @storageTotalSize.
  ///
  /// In de, this message translates to:
  /// **'Gesamtgröße: {size}'**
  String storageTotalSize(String size);

  /// No description provided for @subAddTitle.
  ///
  /// In de, this message translates to:
  /// **'Abo hinzufügen'**
  String get subAddTitle;

  /// No description provided for @subAmountLabel.
  ///
  /// In de, this message translates to:
  /// **'Betrag'**
  String get subAmountLabel;

  /// No description provided for @subApproxPerMonth.
  ///
  /// In de, this message translates to:
  /// **'(≈ {amount}/Monat)'**
  String subApproxPerMonth(String amount);

  /// No description provided for @subBillingLabel.
  ///
  /// In de, this message translates to:
  /// **'Abrechnung'**
  String get subBillingLabel;

  /// No description provided for @subCancelBySuffix.
  ///
  /// In de, this message translates to:
  /// **'\nKündigen bis: {date}'**
  String subCancelBySuffix(String date);

  /// No description provided for @subCycleHalfyearly.
  ///
  /// In de, this message translates to:
  /// **'halbjährlich'**
  String get subCycleHalfyearly;

  /// No description provided for @subCycleMonthly.
  ///
  /// In de, this message translates to:
  /// **'monatlich'**
  String get subCycleMonthly;

  /// No description provided for @subCycleQuarterly.
  ///
  /// In de, this message translates to:
  /// **'vierteljährlich'**
  String get subCycleQuarterly;

  /// No description provided for @subCycleWeekly.
  ///
  /// In de, this message translates to:
  /// **'wöchentlich'**
  String get subCycleWeekly;

  /// No description provided for @subCycleYearly.
  ///
  /// In de, this message translates to:
  /// **'jährlich'**
  String get subCycleYearly;

  /// No description provided for @subDeadlinePassedSuffix.
  ///
  /// In de, this message translates to:
  /// **' — Frist verstrichen!'**
  String get subDeadlinePassedSuffix;

  /// No description provided for @subDeleteMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Abo „{title}“ wird gelöscht.'**
  String subDeleteMessage(String title);

  /// No description provided for @subDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Abo löschen?'**
  String get subDeleteTitle;

  /// No description provided for @subEditTitle.
  ///
  /// In de, this message translates to:
  /// **'Abo bearbeiten'**
  String get subEditTitle;

  /// No description provided for @subEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Abos oder Verträge erfasst.\nTrage deine laufenden Verträge ein, um Monats- und Jahreskosten sowie Kündigungsfristen im Blick zu behalten.'**
  String get subEmpty;

  /// No description provided for @subFab.
  ///
  /// In de, this message translates to:
  /// **'Abo'**
  String get subFab;

  /// No description provided for @subMarkCancelledMessage.
  ///
  /// In de, this message translates to:
  /// **'Das Abo „{title}“ wird als gekündigt markiert und zählt nicht mehr zur Monatsbelastung.'**
  String subMarkCancelledMessage(String title);

  /// No description provided for @subMarkCancelledTitle.
  ///
  /// In de, this message translates to:
  /// **'Als gekündigt markieren?'**
  String get subMarkCancelledTitle;

  /// No description provided for @subMarkCancelledTooltip.
  ///
  /// In de, this message translates to:
  /// **'Als gekündigt markieren'**
  String get subMarkCancelledTooltip;

  /// No description provided for @subMonthlyTotalTitle.
  ///
  /// In de, this message translates to:
  /// **'Monatsbelastung aller Abos'**
  String get subMonthlyTotalTitle;

  /// No description provided for @subNextRenewalLabel.
  ///
  /// In de, this message translates to:
  /// **'Nächste Verlängerung / Vertragsende'**
  String get subNextRenewalLabel;

  /// No description provided for @subNotFound.
  ///
  /// In de, this message translates to:
  /// **'Abo nicht gefunden.'**
  String get subNotFound;

  /// No description provided for @subNoticeDeadlineLine.
  ///
  /// In de, this message translates to:
  /// **'Kündigung spätestens am: {deadline} (Verlängerung: {renewal})'**
  String subNoticeDeadlineLine(String deadline, String renewal);

  /// No description provided for @subNoticePeriodHelper.
  ///
  /// In de, this message translates to:
  /// **'„Kündigen bis“ = Verlängerung minus Frist.'**
  String get subNoticePeriodHelper;

  /// No description provided for @subPerYear.
  ///
  /// In de, this message translates to:
  /// **'pro Jahr: {amount}'**
  String subPerYear(String amount);

  /// No description provided for @subProjection.
  ///
  /// In de, this message translates to:
  /// **'Hochrechnung: {monthly} pro Monat · {yearly} pro Jahr'**
  String subProjection(String monthly, String yearly);

  /// No description provided for @subProviderLabel.
  ///
  /// In de, this message translates to:
  /// **'Anbieter'**
  String get subProviderLabel;

  /// No description provided for @subRenewalSuffix.
  ///
  /// In de, this message translates to:
  /// **'\nVerlängerung: {date}'**
  String subRenewalSuffix(String date);

  /// No description provided for @subTitle.
  ///
  /// In de, this message translates to:
  /// **'Abos & Verträge'**
  String get subTitle;

  /// No description provided for @termAidCatAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get termAidCatAll;

  /// No description provided for @termAidCatBehoerde.
  ///
  /// In de, this message translates to:
  /// **'Behörden & Nachweise'**
  String get termAidCatBehoerde;

  /// No description provided for @termAidCatGeld.
  ///
  /// In de, this message translates to:
  /// **'Geld & Kaution'**
  String get termAidCatGeld;

  /// No description provided for @termAidCatUebergabe.
  ///
  /// In de, this message translates to:
  /// **'Übergabe'**
  String get termAidCatUebergabe;

  /// No description provided for @termAidCatUmzug.
  ///
  /// In de, this message translates to:
  /// **'Umzug & Logistik'**
  String get termAidCatUmzug;

  /// No description provided for @termAidCatVertrag.
  ///
  /// In de, this message translates to:
  /// **'Vertrag & Kündigung'**
  String get termAidCatVertrag;

  /// No description provided for @termAidDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Kurze Orientierung im Alltag — keine Rechtsberatung.'**
  String get termAidDisclaimer;

  /// No description provided for @termAidEntrySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Deutsche Fachbegriffe übersetzt und kurz erklärt'**
  String get termAidEntrySubtitle;

  /// No description provided for @termAidExplanationLabel.
  ///
  /// In de, this message translates to:
  /// **'Erklärung auf Deutsch'**
  String get termAidExplanationLabel;

  /// No description provided for @termAidGermanLabel.
  ///
  /// In de, this message translates to:
  /// **'Deutscher Begriff'**
  String get termAidGermanLabel;

  /// No description provided for @termAidIntro.
  ///
  /// In de, this message translates to:
  /// **'Deutsche Fachbegriffe rund um Miete und Umzug — übersetzt und kurz erklärt, damit du Briefe, Verträge und Dokumente richtig zuordnen kannst.'**
  String get termAidIntro;

  /// No description provided for @termAidNoResults.
  ///
  /// In de, this message translates to:
  /// **'Keinen Begriff gefunden.'**
  String get termAidNoResults;

  /// No description provided for @termAidSearchHint.
  ///
  /// In de, this message translates to:
  /// **'Begriff suchen …'**
  String get termAidSearchHint;

  /// No description provided for @termAidTitle.
  ///
  /// In de, this message translates to:
  /// **'Begriffshilfe Deutsch'**
  String get termAidTitle;

  /// No description provided for @tplAddEntry.
  ///
  /// In de, this message translates to:
  /// **'{label}: Eintrag hinzufügen'**
  String tplAddEntry(String label);

  /// No description provided for @tplAddItem.
  ///
  /// In de, this message translates to:
  /// **'Position hinzufügen'**
  String get tplAddItem;

  /// No description provided for @tplAlignCenter.
  ///
  /// In de, this message translates to:
  /// **'Zentriert'**
  String get tplAlignCenter;

  /// No description provided for @tplAlignLeft.
  ///
  /// In de, this message translates to:
  /// **'Links'**
  String get tplAlignLeft;

  /// No description provided for @tplApply.
  ///
  /// In de, this message translates to:
  /// **'Anwenden'**
  String get tplApply;

  /// No description provided for @tplChangeDesign.
  ///
  /// In de, this message translates to:
  /// **'Design wechseln'**
  String get tplChangeDesign;

  /// No description provided for @tplChoosePhoto.
  ///
  /// In de, this message translates to:
  /// **'Foto auswählen'**
  String get tplChoosePhoto;

  /// No description provided for @tplContinueToForm.
  ///
  /// In de, this message translates to:
  /// **'Weiter zum Formular'**
  String get tplContinueToForm;

  /// No description provided for @tplContinueToText.
  ///
  /// In de, this message translates to:
  /// **'Weiter zum Text'**
  String get tplContinueToText;

  /// No description provided for @tplCreatePdf.
  ///
  /// In de, this message translates to:
  /// **'PDF erstellen'**
  String get tplCreatePdf;

  /// No description provided for @tplCustomRateHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. 8,5'**
  String get tplCustomRateHint;

  /// No description provided for @tplCustomRateLabel.
  ///
  /// In de, this message translates to:
  /// **'Eigener Satz (in Prozent)'**
  String get tplCustomRateLabel;

  /// No description provided for @tplDesignIntro.
  ///
  /// In de, this message translates to:
  /// **'Wähle zuerst ein Design. Du kannst es später mit denselben Daten wechseln.'**
  String get tplDesignIntro;

  /// No description provided for @tplDocumentGone.
  ///
  /// In de, this message translates to:
  /// **'Dieses Dokument existiert nicht mehr.'**
  String get tplDocumentGone;

  /// No description provided for @tplDocumentNotFound.
  ///
  /// In de, this message translates to:
  /// **'Dokument nicht gefunden'**
  String get tplDocumentNotFound;

  /// No description provided for @tplDocumentTextLabel.
  ///
  /// In de, this message translates to:
  /// **'Dokumenttext (frei editierbar)'**
  String get tplDocumentTextLabel;

  /// No description provided for @tplEntryNumber.
  ///
  /// In de, this message translates to:
  /// **'Eintrag {number}'**
  String tplEntryNumber(int number);

  /// No description provided for @tplExport.
  ///
  /// In de, this message translates to:
  /// **'Exportieren'**
  String get tplExport;

  /// No description provided for @tplExportCancelled.
  ///
  /// In de, this message translates to:
  /// **'Export abgebrochen.'**
  String get tplExportCancelled;

  /// No description provided for @tplFillAtLeastOneItem.
  ///
  /// In de, this message translates to:
  /// **'Bitte mindestens eine Position ausfüllen.'**
  String get tplFillAtLeastOneItem;

  /// No description provided for @tplFillField.
  ///
  /// In de, this message translates to:
  /// **'Bitte „{label}“ ausfüllen.'**
  String tplFillField(String label);

  /// No description provided for @tplFullTextNote.
  ///
  /// In de, this message translates to:
  /// **'Es wird immer der vollständige Text in das PDF übernommen.'**
  String get tplFullTextNote;

  /// No description provided for @tplItemDescription.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get tplItemDescription;

  /// No description provided for @tplItemNumber.
  ///
  /// In de, this message translates to:
  /// **'Position {number}'**
  String tplItemNumber(int number);

  /// No description provided for @tplItemQuantity.
  ///
  /// In de, this message translates to:
  /// **'Menge'**
  String get tplItemQuantity;

  /// No description provided for @tplItemUnitPrice.
  ///
  /// In de, this message translates to:
  /// **'Einzelpreis'**
  String get tplItemUnitPrice;

  /// No description provided for @tplItems.
  ///
  /// In de, this message translates to:
  /// **'Positionen'**
  String get tplItems;

  /// No description provided for @tplPdfSaved.
  ///
  /// In de, this message translates to:
  /// **'PDF gespeichert.'**
  String get tplPdfSaved;

  /// No description provided for @tplPdfSavedToVault.
  ///
  /// In de, this message translates to:
  /// **'PDF im Tresor gespeichert.'**
  String get tplPdfSavedToVault;

  /// No description provided for @tplPdfShared.
  ///
  /// In de, this message translates to:
  /// **'PDF wurde geteilt.'**
  String get tplPdfShared;

  /// No description provided for @tplPhotoTaken.
  ///
  /// In de, this message translates to:
  /// **'Foto übernommen.'**
  String get tplPhotoTaken;

  /// No description provided for @tplRemoveEntry.
  ///
  /// In de, this message translates to:
  /// **'Eintrag entfernen'**
  String get tplRemoveEntry;

  /// No description provided for @tplRemoveItem.
  ///
  /// In de, this message translates to:
  /// **'Position entfernen'**
  String get tplRemoveItem;

  /// No description provided for @tplRequiredFieldMissing.
  ///
  /// In de, this message translates to:
  /// **'Pflichtfeld fehlt: {label}'**
  String tplRequiredFieldMissing(String label);

  /// No description provided for @tplReset.
  ///
  /// In de, this message translates to:
  /// **'Zurücksetzen'**
  String get tplReset;

  /// No description provided for @tplSaveToVault.
  ///
  /// In de, this message translates to:
  /// **'Im Tresor speichern'**
  String get tplSaveToVault;

  /// No description provided for @tplSaveToVaultAgain.
  ///
  /// In de, this message translates to:
  /// **'Erneut im Tresor speichern'**
  String get tplSaveToVaultAgain;

  /// No description provided for @tplSavedInVaultBanner.
  ///
  /// In de, this message translates to:
  /// **'Dieses PDF ist im Tresor gespeichert.'**
  String get tplSavedInVaultBanner;

  /// No description provided for @tplShare.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get tplShare;

  /// No description provided for @tplSmallBusinessNote.
  ///
  /// In de, this message translates to:
  /// **'Kleinunternehmer (§ 19 UStG): keine MwSt.'**
  String get tplSmallBusinessNote;

  /// No description provided for @tplStepDesign.
  ///
  /// In de, this message translates to:
  /// **'Design'**
  String get tplStepDesign;

  /// No description provided for @tplStepForm.
  ///
  /// In de, this message translates to:
  /// **'Formular'**
  String get tplStepForm;

  /// No description provided for @tplStepIndicator.
  ///
  /// In de, this message translates to:
  /// **'Schritt {step} von {total}: {name}'**
  String tplStepIndicator(String name, int step, int total);

  /// No description provided for @tplStepPdf.
  ///
  /// In de, this message translates to:
  /// **'PDF'**
  String get tplStepPdf;

  /// No description provided for @tplStepText.
  ///
  /// In de, this message translates to:
  /// **'Text'**
  String get tplStepText;

  /// No description provided for @tplTotalsGross.
  ///
  /// In de, this message translates to:
  /// **'Gesamt: {gross}'**
  String tplTotalsGross(String gross);

  /// No description provided for @tplTotalsSummary.
  ///
  /// In de, this message translates to:
  /// **'Netto {net} · MwSt. {vat}'**
  String tplTotalsSummary(String net, String vat);

  /// No description provided for @tplTypoAccentColor.
  ///
  /// In de, this message translates to:
  /// **'Akzent-/Kopfband-Farbe'**
  String get tplTypoAccentColor;

  /// No description provided for @tplTypoBodyText.
  ///
  /// In de, this message translates to:
  /// **'Fließtext'**
  String get tplTypoBodyText;

  /// No description provided for @tplTypoBodyWeight.
  ///
  /// In de, this message translates to:
  /// **'Gewicht Text'**
  String get tplTypoBodyWeight;

  /// No description provided for @tplTypoCustomColorLabel.
  ///
  /// In de, this message translates to:
  /// **'Eigene Farbe (Hex, z. B. 37474F)'**
  String get tplTypoCustomColorLabel;

  /// No description provided for @tplTypoDefault.
  ///
  /// In de, this message translates to:
  /// **'Standard'**
  String get tplTypoDefault;

  /// No description provided for @tplTypoDesignNote.
  ///
  /// In de, this message translates to:
  /// **'Design: {name} — Änderungen werden mit dem Entwurf gespeichert.'**
  String tplTypoDesignNote(String name);

  /// No description provided for @tplTypoFontFamily.
  ///
  /// In de, this message translates to:
  /// **'Schriftfamilie'**
  String get tplTypoFontFamily;

  /// No description provided for @tplTypoFontSizeTotal.
  ///
  /// In de, this message translates to:
  /// **'Schriftgröße gesamt'**
  String get tplTypoFontSizeTotal;

  /// No description provided for @tplTypoHeaderAlign.
  ///
  /// In de, this message translates to:
  /// **'Kopfausrichtung'**
  String get tplTypoHeaderAlign;

  /// No description provided for @tplTypoHeadingLetterSpacing.
  ///
  /// In de, this message translates to:
  /// **'Laufweite Überschriften'**
  String get tplTypoHeadingLetterSpacing;

  /// No description provided for @tplTypoHeadingWeight.
  ///
  /// In de, this message translates to:
  /// **'Gewicht Überschriften'**
  String get tplTypoHeadingWeight;

  /// No description provided for @tplTypoHeadings.
  ///
  /// In de, this message translates to:
  /// **'Überschriften'**
  String get tplTypoHeadings;

  /// No description provided for @tplTypoLineSpacing.
  ///
  /// In de, this message translates to:
  /// **'Zeilenabstand'**
  String get tplTypoLineSpacing;

  /// No description provided for @tplTypoOverflowWarning.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Die gewählte Größe ist sehr groß. Lange Abschnitte können dadurch auf weitere Seiten fließen oder in festen Layouts (Sidebar/Kopfband) überlaufen — die Vorschau zeigt das Ergebnis unverändert.'**
  String get tplTypoOverflowWarning;

  /// No description provided for @tplTypoPtValue.
  ///
  /// In de, this message translates to:
  /// **'{value} pt'**
  String tplTypoPtValue(String value);

  /// No description provided for @tplTypoTextColor.
  ///
  /// In de, this message translates to:
  /// **'Textfarbe'**
  String get tplTypoTextColor;

  /// No description provided for @tplTypography.
  ///
  /// In de, this message translates to:
  /// **'Typografie'**
  String get tplTypography;

  /// No description provided for @tplWeightBold.
  ///
  /// In de, this message translates to:
  /// **'Fett'**
  String get tplWeightBold;

  /// No description provided for @tplWeightLight.
  ///
  /// In de, this message translates to:
  /// **'Leicht'**
  String get tplWeightLight;

  /// No description provided for @tplWeightMedium.
  ///
  /// In de, this message translates to:
  /// **'Mittel'**
  String get tplWeightMedium;

  /// No description provided for @tplWeightRegular.
  ///
  /// In de, this message translates to:
  /// **'Normal'**
  String get tplWeightRegular;

  /// No description provided for @tplWeightThin.
  ///
  /// In de, this message translates to:
  /// **'Dünn'**
  String get tplWeightThin;

  /// No description provided for @unitDays.
  ///
  /// In de, this message translates to:
  /// **'Tage'**
  String get unitDays;

  /// No description provided for @unitMonths.
  ///
  /// In de, this message translates to:
  /// **'Monate'**
  String get unitMonths;

  /// No description provided for @unitWeeks.
  ///
  /// In de, this message translates to:
  /// **'Wochen'**
  String get unitWeeks;

  /// No description provided for @vaultCategoryContract.
  ///
  /// In de, this message translates to:
  /// **'Vertrag'**
  String get vaultCategoryContract;

  /// No description provided for @vaultCategoryIdCopy.
  ///
  /// In de, this message translates to:
  /// **'Ausweis/Kopie'**
  String get vaultCategoryIdCopy;

  /// No description provided for @vaultCategoryInsurance.
  ///
  /// In de, this message translates to:
  /// **'Versicherung'**
  String get vaultCategoryInsurance;

  /// No description provided for @vaultCategoryInvoice.
  ///
  /// In de, this message translates to:
  /// **'Rechnung'**
  String get vaultCategoryInvoice;

  /// No description provided for @vaultCategoryOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get vaultCategoryOther;

  /// No description provided for @vaultCategoryWarranty.
  ///
  /// In de, this message translates to:
  /// **'Garantie'**
  String get vaultCategoryWarranty;

  /// No description provided for @vaultCreateImportFile.
  ///
  /// In de, this message translates to:
  /// **'Datei importieren'**
  String get vaultCreateImportFile;

  /// No description provided for @vaultCreateImportFileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Bestehende Datei (PDF, Bild, Text …) in den Tresor legen'**
  String get vaultCreateImportFileSubtitle;

  /// No description provided for @vaultCreateNewTextDoc.
  ///
  /// In de, this message translates to:
  /// **'Neues Textdokument'**
  String get vaultCreateNewTextDoc;

  /// No description provided for @vaultCreateNewTextDocSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Im Editor schreiben — mit Formatierung, Tabellen und Bildern, jederzeit wieder bearbeitbar'**
  String get vaultCreateNewTextDocSubtitle;

  /// No description provided for @vaultDocCancelBySuffix.
  ///
  /// In de, this message translates to:
  /// **' · kündigen bis {date}'**
  String vaultDocCancelBySuffix(String date);

  /// No description provided for @vaultDocEndsSuffix.
  ///
  /// In de, this message translates to:
  /// **' · endet {date}'**
  String vaultDocEndsSuffix(String date);

  /// No description provided for @vaultDocReminderOnSuffix.
  ///
  /// In de, this message translates to:
  /// **' · Erinnerung an'**
  String get vaultDocReminderOnSuffix;

  /// No description provided for @vaultDocumentFab.
  ///
  /// In de, this message translates to:
  /// **'Dokument'**
  String get vaultDocumentFab;

  /// No description provided for @vaultEmergencyTileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Notfalldaten als druckbares PDF'**
  String get vaultEmergencyTileSubtitle;

  /// No description provided for @vaultEmptyCategory.
  ///
  /// In de, this message translates to:
  /// **'Keine Dokumente in dieser Kategorie.'**
  String get vaultEmptyCategory;

  /// No description provided for @vaultEmptyDocuments.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Dokumente im Tresor.\nDokumente werden per Dateiauswahl importiert und bleiben auf dem Gerät.'**
  String get vaultEmptyDocuments;

  /// No description provided for @vaultFilterAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get vaultFilterAll;

  /// No description provided for @vaultNotes.
  ///
  /// In de, this message translates to:
  /// **'Notizen'**
  String get vaultNotes;

  /// No description provided for @vaultNotificationsNotAllowed.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen sind nicht erlaubt — die Frist bleibt in der App sichtbar, es kommt aber keine Erinnerung.'**
  String get vaultNotificationsNotAllowed;

  /// No description provided for @vaultPdfToolsTile.
  ///
  /// In de, this message translates to:
  /// **'PDF-Werkzeuge'**
  String get vaultPdfToolsTile;

  /// No description provided for @vaultPdfToolsTileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Zusammenführen, komprimieren, Signatur einbetten, echt schwärzen'**
  String get vaultPdfToolsTileSubtitle;

  /// No description provided for @vaultSaving.
  ///
  /// In de, this message translates to:
  /// **'Speichern …'**
  String get vaultSaving;

  /// No description provided for @vaultShare.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get vaultShare;

  /// No description provided for @vaultStatus.
  ///
  /// In de, this message translates to:
  /// **'Status'**
  String get vaultStatus;

  /// No description provided for @vaultSubsTileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Monats-/Jahreskosten und Kündigungsfristen'**
  String get vaultSubsTileSubtitle;

  /// No description provided for @vaultTitle.
  ///
  /// In de, this message translates to:
  /// **'Tresor & Fristen'**
  String get vaultTitle;

  /// No description provided for @vaultTitleRequired.
  ///
  /// In de, this message translates to:
  /// **'Bitte Titel eingeben'**
  String get vaultTitleRequired;

  /// No description provided for @vaultUnitLabel.
  ///
  /// In de, this message translates to:
  /// **'Einheit'**
  String get vaultUnitLabel;

  /// No description provided for @csvAddColumn.
  ///
  /// In de, this message translates to:
  /// **'Spalte hinzufügen'**
  String get csvAddColumn;

  /// No description provided for @csvAddRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile hinzufügen'**
  String get csvAddRow;

  /// No description provided for @csvCellTitle.
  ///
  /// In de, this message translates to:
  /// **'Zelle {row}, {col}'**
  String csvCellTitle(int row, int col);

  /// No description provided for @csvDeleteColumn.
  ///
  /// In de, this message translates to:
  /// **'Spalte löschen'**
  String get csvDeleteColumn;

  /// No description provided for @csvDeleteRow.
  ///
  /// In de, this message translates to:
  /// **'Zeile löschen'**
  String get csvDeleteRow;

  /// No description provided for @csvEditorTitle.
  ///
  /// In de, this message translates to:
  /// **'Tabellen-Editor'**
  String get csvEditorTitle;

  /// No description provided for @csvExportCsv.
  ///
  /// In de, this message translates to:
  /// **'Als CSV exportieren'**
  String get csvExportCsv;

  /// No description provided for @csvExportPdf.
  ///
  /// In de, this message translates to:
  /// **'Als PDF exportieren'**
  String get csvExportPdf;

  /// No description provided for @csvFilterHint.
  ///
  /// In de, this message translates to:
  /// **'Filter (Zeilen filtern)'**
  String get csvFilterHint;

  /// No description provided for @csvFormulaHint.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Beginnt der Inhalt mit =, +, - oder @, wird er beim Export als Text neutralisiert.'**
  String get csvFormulaHint;

  /// No description provided for @csvFormulaWarning.
  ///
  /// In de, this message translates to:
  /// **'Einige Zellen beginnen mit =, +, - oder @. Beim Speichern und Exportieren werden sie als Text neutralisiert, damit Tabellenprogramme sie nicht als Formel ausführen.'**
  String get csvFormulaWarning;

  /// No description provided for @csvFormulaWarningTitle.
  ///
  /// In de, this message translates to:
  /// **'Formel-Schutz aktiv'**
  String get csvFormulaWarningTitle;

  /// No description provided for @csvMetaInfo.
  ///
  /// In de, this message translates to:
  /// **'Trennzeichen: {delimiter} · Kodierung: {encoding} · {rows} Zeilen · {cols} Spalten'**
  String csvMetaInfo(String delimiter, String encoding, int rows, int cols);

  /// No description provided for @csvPreviewTruncated.
  ///
  /// In de, this message translates to:
  /// **'Vorschau auf die ersten {count} Zeilen begrenzt.'**
  String csvPreviewTruncated(int count);

  /// No description provided for @csvSortAsc.
  ///
  /// In de, this message translates to:
  /// **'Aufsteigend sortieren'**
  String get csvSortAsc;

  /// No description provided for @csvSortDesc.
  ///
  /// In de, this message translates to:
  /// **'Absteigend sortieren'**
  String get csvSortDesc;

  /// No description provided for @csvTooManyCells.
  ///
  /// In de, this message translates to:
  /// **'Die Tabelle hat {cells} Zellen — der Editor unterstützt höchstens {max} Zellen.'**
  String csvTooManyCells(int cells, int max);

  /// No description provided for @docEditRaw.
  ///
  /// In de, this message translates to:
  /// **'Rohtext bearbeiten'**
  String get docEditRaw;

  /// No description provided for @docFind.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get docFind;

  /// No description provided for @docFindHint.
  ///
  /// In de, this message translates to:
  /// **'Suchtext'**
  String get docFindHint;

  /// No description provided for @docFindNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get docFindNext;

  /// No description provided for @docFindPrevious.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get docFindPrevious;

  /// No description provided for @docNoMatches.
  ///
  /// In de, this message translates to:
  /// **'Keine Treffer'**
  String get docNoMatches;

  /// No description provided for @docReplace.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get docReplace;

  /// No description provided for @docReplaceAll.
  ///
  /// In de, this message translates to:
  /// **'Alle ersetzen'**
  String get docReplaceAll;

  /// No description provided for @docReplaceHint.
  ///
  /// In de, this message translates to:
  /// **'Ersetzung'**
  String get docReplaceHint;

  /// No description provided for @docReplacedCount.
  ///
  /// In de, this message translates to:
  /// **'{count} Ersetzungen vorgenommen.'**
  String docReplacedCount(int count);

  /// No description provided for @docxStructExportDocx.
  ///
  /// In de, this message translates to:
  /// **'Als DOCX exportieren'**
  String get docxStructExportDocx;

  /// No description provided for @docxStructExportPdf.
  ///
  /// In de, this message translates to:
  /// **'Als PDF exportieren'**
  String get docxStructExportPdf;

  /// No description provided for @docxStructHeading.
  ///
  /// In de, this message translates to:
  /// **'Überschrift {level}'**
  String docxStructHeading(int level);

  /// No description provided for @docxStructHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf einen Block, um seinen Text zu ändern. Formatierung und Bilder bleiben erhalten.'**
  String get docxStructHint;

  /// No description provided for @docxStructListItem.
  ///
  /// In de, this message translates to:
  /// **'Listeneintrag'**
  String get docxStructListItem;

  /// No description provided for @docxStructParagraph.
  ///
  /// In de, this message translates to:
  /// **'Absatz'**
  String get docxStructParagraph;

  /// No description provided for @docxStructTable.
  ///
  /// In de, this message translates to:
  /// **'Tabelle ({rows} Zeilen, {cols} Spalten)'**
  String docxStructTable(int rows, int cols);

  /// No description provided for @docxStructCell.
  ///
  /// In de, this message translates to:
  /// **'Zelle {row}, {col}'**
  String docxStructCell(int row, int col);

  /// No description provided for @docxStructTitle.
  ///
  /// In de, this message translates to:
  /// **'Struktur-Editor'**
  String get docxStructTitle;

  /// No description provided for @docxStructTooLarge.
  ///
  /// In de, this message translates to:
  /// **'Das Dokument hat {paragraphs} Absätze — der Struktur-Editor unterstützt höchstens {max} Absätze.'**
  String docxStructTooLarge(int paragraphs, int max);

  /// No description provided for @errCsvUnclosedQuote.
  ///
  /// In de, this message translates to:
  /// **'Die CSV-Datei enthält ein nicht geschlossenes Anführungszeichen.'**
  String get errCsvUnclosedQuote;

  /// No description provided for @errTextOddUtf16Length.
  ///
  /// In de, this message translates to:
  /// **'Die Textdatei ist beschädigt (ungerade Byte-Anzahl für UTF-16).'**
  String get errTextOddUtf16Length;

  /// No description provided for @errZipEntryTooLarge.
  ///
  /// In de, this message translates to:
  /// **'Ein Eintrag im Archiv ist zu groß.'**
  String get errZipEntryTooLarge;

  /// No description provided for @errZipInvalid.
  ///
  /// In de, this message translates to:
  /// **'Das Archiv ist kein gültiges ZIP.'**
  String get errZipInvalid;

  /// No description provided for @errZipSuspiciousRatio.
  ///
  /// In de, this message translates to:
  /// **'Das Archiv hat ein verdächtiges Kompressionsverhältnis und wurde abgelehnt.'**
  String get errZipSuspiciousRatio;

  /// No description provided for @errZipTooLarge.
  ///
  /// In de, this message translates to:
  /// **'Das Archiv ist insgesamt zu groß.'**
  String get errZipTooLarge;

  /// No description provided for @errZipTooManyEntries.
  ///
  /// In de, this message translates to:
  /// **'Das Archiv enthält zu viele Einträge.'**
  String get errZipTooManyEntries;

  /// No description provided for @errZipUnsafeName.
  ///
  /// In de, this message translates to:
  /// **'Das Archiv enthält einen unsicheren Dateinamen und wurde abgelehnt.'**
  String get errZipUnsafeName;

  /// No description provided for @extDocEncodingInfo.
  ///
  /// In de, this message translates to:
  /// **'Kodierung: {encoding} · Zeilenende: {lineEnding} · Version {version}'**
  String extDocEncodingInfo(String encoding, String lineEnding, int version);

  /// No description provided for @extDocImportedLabel.
  ///
  /// In de, this message translates to:
  /// **'Importiert'**
  String get extDocImportedLabel;

  /// No description provided for @extDocLegacyFormat.
  ///
  /// In de, this message translates to:
  /// **'Dieses alte Format (.doc/.odt) kann nur gespeichert und weitergegeben werden. Zum Bearbeiten bitte zuerst in ein modernes Format umwandeln (z. B. DOCX).'**
  String get extDocLegacyFormat;

  /// No description provided for @extDocLegacyTitle.
  ///
  /// In de, this message translates to:
  /// **'Altes Format — nur Anzeige'**
  String get extDocLegacyTitle;

  /// No description provided for @extDocOpenEditor.
  ///
  /// In de, this message translates to:
  /// **'Im Editor öffnen (Kodierung bleibt erhalten)'**
  String get extDocOpenEditor;

  /// No description provided for @extDocProvenanceTitle.
  ///
  /// In de, this message translates to:
  /// **'Herkunft'**
  String get extDocProvenanceTitle;

  /// No description provided for @extDocReadFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Datei konnte nicht gelesen werden.'**
  String get extDocReadFailed;

  /// No description provided for @extDocRedo.
  ///
  /// In de, this message translates to:
  /// **'Wiederholen'**
  String get extDocRedo;

  /// No description provided for @extDocSaveBackFailed.
  ///
  /// In de, this message translates to:
  /// **'Zurückspeichern ins Original ist fehlgeschlagen — die Tresor-Kopie wurde gespeichert.'**
  String get extDocSaveBackFailed;

  /// No description provided for @extDocSaveBackNoGrant.
  ///
  /// In de, this message translates to:
  /// **'Keine Schreibberechtigung für das Original — die Tresor-Kopie wurde gespeichert.'**
  String get extDocSaveBackNoGrant;

  /// No description provided for @extDocSaveToOriginal.
  ///
  /// In de, this message translates to:
  /// **'Im Original speichern'**
  String get extDocSaveToOriginal;

  /// No description provided for @extDocSavedToOriginal.
  ///
  /// In de, this message translates to:
  /// **'Im Original und im Tresor gespeichert.'**
  String get extDocSavedToOriginal;

  /// No description provided for @extDocTooLarge.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist zu groß zum Öffnen.'**
  String get extDocTooLarge;

  /// No description provided for @extDocTooLargeForEditor.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist zu groß für den Editor.'**
  String get extDocTooLargeForEditor;

  /// No description provided for @extDocUndo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get extDocUndo;

  /// No description provided for @extDocUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Dieses Format kann nur gespeichert und weitergegeben werden.'**
  String get extDocUnsupported;

  /// No description provided for @extDocVersionLabel.
  ///
  /// In de, this message translates to:
  /// **'Version'**
  String get extDocVersionLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'cs',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fr',
    'hr',
    'hu',
    'it',
    'ka',
    'ku',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sq',
    'sr',
    'tr',
    'uk',
    'vi',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'sr':
      {
        switch (locale.scriptCode) {
          case 'Latn':
            return AppLocalizationsSrLatn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'ka':
      return AppLocalizationsKa();
    case 'ku':
      return AppLocalizationsKu();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
