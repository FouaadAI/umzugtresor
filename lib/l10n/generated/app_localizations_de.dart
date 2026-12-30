// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get add => 'Hinzufügen';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Bei $countString Übergabe(n) liegen keine Komponenten-Hashes vor (Altbestand) — dort gilt nur das Gesamtergebnis der Kette.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Abweichende Komponente(n): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Übergabe $label ($id): Kette stimmt NICHT überein.';
  }

  @override
  String get auditChainNone =>
      'Keine signierten Übergaben vorhanden — nichts zu prüfen.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Alle $totalString signierten Übergabe(n) verifiziert (Ketten-Hash und, wo vorhanden, Komponenten-Hashes stimmen überein).';
  }

  @override
  String auditChainPartial(int failures, String list, int ok, int total) {
    final intl.NumberFormat failuresNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String failuresString = failuresNumberFormat.format(failures);
    final intl.NumberFormat okNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String okString = okNumberFormat.format(ok);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$okString von $totalString signierten Übergabe(n) verifiziert, $failuresString mit Abweichung/Fehler. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString signierte Übergabe(n) vorhanden, aber die Verifikation war in diesem Kontext nicht verfügbar.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Übergabe $id: Verifikation fehlgeschlagen ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Die Integritätsprüfung konnte nicht ausgeführt werden ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Zusätzlich $countString Fremdschlüssel-Verletzung(en) (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check lieferte kein Ergebnis.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok\" (wörtlich). PRAGMA foreign_key_check: keine Verletzungen. Schema-Version $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Bitte ein Backup aus einer intakten Datei wiederherstellen.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check meldete: $violations';
  }

  @override
  String get auditFilesClean => 'Keine verwaisten und keine fehlenden Dateien.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString DB-Eintrag/-Einträge ohne Datei (fehlend): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString verwaiste Datei(en) ohne DB-Eintrag. ';
  }

  @override
  String auditFilesSummary(int onDisk, int referenced, int thumbnails) {
    final intl.NumberFormat onDiskNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String onDiskString = onDiskNumberFormat.format(onDisk);
    final intl.NumberFormat referencedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String referencedString = referencedNumberFormat.format(referenced);
    final intl.NumberFormat thumbnailsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String thumbnailsString = thumbnailsNumberFormat.format(thumbnails);

    return '$onDiskString Datei(en) im Medienordner, $referencedString referenzierte Pfade, $thumbnailsString Thumbnail(s) (abgeleitet, ohne eigene Referenz). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Index-Zeile(n) verweisen auf Datensätze, die es nicht mehr gibt (veraltete Suchtreffer möglich).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Das FTS5-Kommando „integrity-check\" meldete einen Fehler.';

  @override
  String get auditFtsIntegrityOk =>
      'Das FTS5-Kommando „integrity-check\" lief erfolgreich (interne Index-Struktur in Ordnung).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Das FTS5-Kommando „integrity-check\" wird von der gebündelten SQLite-Version nicht unterstützt — geprüft wurde stattdessen der Verweis-Abgleich unten.';

  @override
  String get auditFtsMissing =>
      'Die FTS5-Tabelle „search_index\" existiert nicht — die Volltextsuche fällt auf die langsamere LIKE-Suche zurück.';

  @override
  String get auditFtsNoDangling =>
      'Keine Index-Zeilen verweisen auf gelöschte Datensätze.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Index-Zeilen: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Alle $totalString Dateien mit gespeichertem Hash wurden geprüft (keine Stichproben-Kürzung nötig).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Datei(en) stimmen NICHT mit dem gespeicherten Hash überein oder fehlen: $list';
  }

  @override
  String get auditHashesNone =>
      'Keine Dateien mit gespeichertem SHA-256 vorhanden — nichts zu prüfen.';

  @override
  String get auditHashesOkSuffix => 'Alle geprüften Hashes stimmen überein.';

  @override
  String auditHashesSampleNote(int checked, int limit, int rest, int total) {
    final intl.NumberFormat checkedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String checkedString = checkedNumberFormat.format(checked);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String restString = restNumberFormat.format(rest);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Stichprobe von $checkedString Dateien (von $totalString Dateien mit gespeichertem Hash; Begrenzung auf $limitString aus Performance-Gründen, Auswahl in Pfad-Reihenfolge — die übrigen $restString Dateien waren nicht Teil der Stichprobe).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Offline-Modus erzwingen\" ist AN: Die Update-Prüfung ist vollständig blockiert, es findet keinerlei Internet-Zugriff statt.';

  @override
  String get auditOfflineNotForced =>
      '„Offline-Modus erzwingen\" ist AUS: Die einzige Netz-Nutzung der App bleibt die optionale Update-Prüfung; alle Funktionen arbeiten offline.';

  @override
  String get auditPermBootPurpose =>
      'Erinnerungen nach Geräteneustart neu planen.';

  @override
  String get auditPermCameraPurpose => 'QR-Scan und Fotos in der App.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Berechtigungen sind im Manifest deklariert. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Nur für die Update-Prüfung (kleine Versionsdatei).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Zur Laufzeit nicht einzeln prüfbar (kein vorhandener Mechanismus) — nur deklariert.';

  @override
  String get auditPermNotificationsPurpose => 'Lokale Erinnerungen an Fristen.';

  @override
  String get auditPermRuntimeDenied => 'Laufzeit-Status: NICHT erteilt.';

  @override
  String get auditPermRuntimeGranted => 'Laufzeit-Status: erteilt.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Laufzeit-Status hier nicht abfragbar.';

  @override
  String get auditPermRuntimeUnknown => 'Laufzeit-Status nicht ermittelbar.';

  @override
  String get auditPermVibratePurpose => 'Vibration bei Benachrichtigungen.';

  @override
  String get auditReasonHashDiffers => 'Hash weicht ab';

  @override
  String get auditReasonMissing => 'Datei fehlt';

  @override
  String get auditReasonUnreadable => 'nicht lesbar';

  @override
  String get auditSourceDefectPhoto => 'Mangelfoto';

  @override
  String get auditSourceMeterPhoto => 'Zählerfoto';

  @override
  String get auditSourceMoveCasePhoto => 'Retouren-/Schadensfoto';

  @override
  String get auditSourceSignature => 'Gespeicherte Signatur (SVG)';

  @override
  String get auditSourceVaultDocument => 'Tresor-Dokument';

  @override
  String get auditTitleDbIntegrity => 'Datenbank-Integrität';

  @override
  String get auditTitleFileHashes => 'Datei-Hashes (SHA-256)';

  @override
  String get auditTitleFiles => 'Dateien-Abgleich';

  @override
  String get auditTitleFts => 'Suchindex (FTS5)';

  @override
  String get auditTitleHashChain => 'Hashkette signierter Übergaben';

  @override
  String get auditTitleOfflineMode => 'Offline-Modus';

  @override
  String get auditTitlePermissions => 'Berechtigungen';

  @override
  String get auditTitleUpdateCheck => 'Letzter Update-Check';

  @override
  String get auditUpdateNotStored =>
      'Nicht gespeichert: Die App speichert Zeitpunkt und Ergebnis der Update-Prüfung derzeit nicht dauerhaft — das Ergebnis ist nur während der laufenden Sitzung in den Einstellungen („Nach Updates suchen\") sichtbar. Ein älterer Zeitpunkt kann daher ehrlich nicht angezeigt werden.';

  @override
  String get backup => 'Backup';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Datensätze',
      one: '1 Datensatz',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Bitte bestätige unten: Passwort verloren = Backup verloren.';

  @override
  String get backupContinue => 'Weiter';

  @override
  String get backupContinueWithout => 'Ohne fortfahren';

  @override
  String get backupCreateFull => 'Verschlüsseltes Voll-Backup erstellen';

  @override
  String get backupCreatePartial => 'Verschlüsseltes Teil-Backup erstellen';

  @override
  String get backupEnterPasswordFirst =>
      'Bitte zuerst das Backup-Passwort eingeben.';

  @override
  String get backupExportCancelled =>
      'Backup liegt im App-Ordner (Export abgebrochen).';

  @override
  String get backupFailed => 'Backup fehlgeschlagen';

  @override
  String get backupFreeSpaceNote =>
      'Bitte vor dem Erstellen prüfen, dass am Zielort genügend freier Speicher vorhanden ist — der freie Speicher lässt sich aus der App heraus nicht zuverlässig abfragen.';

  @override
  String get backupFromNewerVersion =>
      'Dieses Backup stammt aus einer neueren App-Version. Bitte zuerst die App aktualisieren — es wurde nichts verändert.';

  @override
  String get backupFullSelectionNote =>
      'Alle Bereiche gewählt: Es wird ein Voll-Backup erstellt.';

  @override
  String get backupLoadingOverview => 'Bestand wird gelesen …';

  @override
  String get backupLossCheckbox =>
      'Ich weiß: Wenn ich das Passwort verliere, ist das Backup endgültig verloren.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor speichert nichts auf Servern. Das verschlüsselte Backup ist die einzige Sicherung. Ohne Passwort kann das Backup niemand öffnen — auch nicht der Support. Passwort verloren = Backup verloren.';

  @override
  String get backupNoCloudTitle => 'Kein Cloud-Backup';

  @override
  String backupOverviewAreaLine(
    String area,
    int media,
    int records,
    String size,
  ) {
    final intl.NumberFormat mediaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String mediaString = mediaNumberFormat.format(media);
    final intl.NumberFormat recordsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String recordsString = recordsNumberFormat.format(records);

    return '$area: $recordsString Datensätze, $mediaString Mediendateien ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Datenbank: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Geschätzter Speicherbedarf für die Auswahl: $size (Schätzung)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Geschätzter Speicherbedarf für die Auswahl: $size (Schätzung, Obergrenze — ein Teil-Backup ist meist kleiner)';
  }

  @override
  String get backupOverviewLoadFailed =>
      'Übersicht konnte nicht geladen werden';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'App-Version $appVersion · Datenbank-Schema $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Die Bereiche $areas wurden aus dem Backup übernommen. Alle anderen Bereiche sind unverändert. Ein Neustart der App ist nicht nötig.';
  }

  @override
  String get backupPartialRestoreDoneTitle =>
      'Teil-Wiederherstellung abgeschlossen';

  @override
  String get backupPartialSelectionNote =>
      'Teil-Backup: Nur die gewählten Bereiche kommen ins Backup; beim Wiederherstellen bleiben alle anderen Bereiche unverändert.';

  @override
  String get backupPasswordLabel => 'Backup-Passwort (mind. 10 Zeichen)';

  @override
  String get backupPasswordRepeatLabel => 'Passwort wiederholen';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Passwortstärke: $strengthString von 4';
  }

  @override
  String get backupPasswordsMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get backupPickFile => 'Backup-Datei wählen und Vorschau ansehen';

  @override
  String get backupRestoreAborted =>
      'Wiederherstellung abgebrochen — es wurde nichts verändert.';

  @override
  String backupRestoreCounts(int documents, int media, int moves) {
    final intl.NumberFormat documentsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String documentsString = documentsNumberFormat.format(documents);
    final intl.NumberFormat mediaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String mediaString = mediaNumberFormat.format(media);
    final intl.NumberFormat movesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String movesString = movesNumberFormat.format(moves);

    return 'Umzüge: $movesString, Dokumente: $documentsString, Mediendateien: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Die bisherigen Daten wurden nicht ersetzt.';

  @override
  String get backupRestoreDoneMessage =>
      'Bitte die App jetzt vollständig beenden und neu starten, damit die wiederhergestellte Datenbank geöffnet wird.';

  @override
  String get backupRestoreDoneTitle => 'Wiederherstellung abgeschlossen';

  @override
  String get backupRestoreFullNote =>
      'Die aktuellen Daten werden vorher im App-Ordner gesichert und dann durch das Backup ersetzt. ';

  @override
  String get backupRestoreFullTitle => 'Backup wiederherstellen?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Erstellt am $createdAt\nApp-Version $appVersion, Schema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Hinweis: Es wird ohne Sicherheitskopie fortgefahren.';

  @override
  String get backupRestoreOperation => 'Wiederherstellung';

  @override
  String get backupRestorePartialNote =>
      'Nur die enthaltenen Bereiche werden ersetzt; alle anderen Daten bleiben unverändert. ';

  @override
  String get backupRestorePartialTitle => 'Teil-Backup wiederherstellen?';

  @override
  String get backupRestorePasswordLabel => 'Passwort des Backups';

  @override
  String get backupRestoreSafetyOffer =>
      'Vorher wird ein Sicherheits-Backup des aktuellen Bestands angeboten.';

  @override
  String get backupRestoreScopeFull => 'Voll-Backup';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Umfang: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Teil-Backup ($areas)';
  }

  @override
  String get backupRestoreSection => 'Backup wiederherstellen';

  @override
  String get backupSafetyCreated =>
      'Sicherheits-Backup des aktuellen Bestands wurde im App-Ordner erstellt.';

  @override
  String get backupSafetyPasswordLabel => 'Passwort für das Sicherheits-Backup';

  @override
  String get backupSafetyText =>
      'Vor der Wiederherstellung kann der aktuelle Bestand als eigenes Voll-Backup (Dateiname mit „sicherheit“) gesichert werden. So lässt sich der Restore rückgängig machen.';

  @override
  String get backupSafetyTitle => 'Sicherheits-Backup erstellen?';

  @override
  String get backupSaveAndContinue => 'Sichern & fortfahren';

  @override
  String get backupSaved =>
      'Backup gespeichert. Bewahre Datei und Passwort getrennt und sicher auf.';

  @override
  String get backupSelectAreaRequired =>
      'Bitte mindestens einen Bereich auswählen.';

  @override
  String get backupShared => 'Backup wurde geteilt.';

  @override
  String get backupSignatureNote =>
      'Hinweis zur Signatur: Ob diese Installation eine Test-Version oder eine regulär signierte Version ist, kann die App selbst nicht zuverlässig erkennen. Falls diese Installation noch eine Test-Version ist, kann eine später regulär signierte Version nicht einfach darüber installiert werden — dann zuerst ein Backup erstellen, die alte Version deinstallieren und das Backup in der neuen Version wiederherstellen.';

  @override
  String get backupStep1Overview => 'Schritt 1: Übersicht';

  @override
  String get backupStep2Areas => 'Schritt 2: Bereiche wählen';

  @override
  String get backupStep3Password => 'Schritt 3: Passwort';

  @override
  String get backupStep4Create => 'Schritt 4: Erstellen & Export';

  @override
  String get backupTitle => 'Backup & Wiederherstellung';

  @override
  String get backupUnderstood => 'Verstanden';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Passwort falsch oder Datei beschädigt — es wurde nichts verändert.';

  @override
  String get boxAddItem => 'Gegenstand hinzufügen';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Gegenständen',
      one: '1 Gegenstand',
    );
    return 'Der Karton wird mit $_temp0 endgültig gelöscht. Die Kartonnummer wird nicht wiederverwendet.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Karton $numberString löschen?';
  }

  @override
  String get boxDeleteTooltip => 'Karton löschen';

  @override
  String get boxHistoryEmpty => 'Noch keine Statusänderungen protokolliert.';

  @override
  String get boxHistoryError => 'Verlauf konnte nicht geladen werden.';

  @override
  String get boxHistoryLoading => 'Verlauf wird geladen …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ wird aus dem Karton entfernt.';
  }

  @override
  String get boxItemDeleteTitle => 'Gegenstand löschen?';

  @override
  String get boxItemDeleteTooltip => 'Gegenstand löschen';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontage: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontage (optional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nTürbreite: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Türbreite (cm, optional)';

  @override
  String get boxItemEditTitle => 'Gegenstand bearbeiten';

  @override
  String get boxItemEditTooltip => 'Gegenstand bearbeiten';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Schätzwert: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Statusverlauf';

  @override
  String get boxItemNameLabel => 'Name *';

  @override
  String get boxItemNotesLabel => 'Notiz';

  @override
  String get boxItemQuantityLabel => 'Menge';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Menge: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nTreppenhaus/Zugang: $note';
  }

  @override
  String get boxItemStairsLabel => 'Treppenhaus / Zugang (optional)';

  @override
  String get boxItemStatusDamaged => 'beschädigt';

  @override
  String get boxItemStatusMissing => 'fehlt';

  @override
  String get boxItemStatusPacked => 'gepackt';

  @override
  String get boxItemStatusUnpacked => 'ausgepackt';

  @override
  String get boxItemValueLabel => 'Schätzwert (optional)';

  @override
  String get boxItemsEmpty => 'Noch keine Gegenstände in diesem Karton.';

  @override
  String get boxItemsTotalLabel => 'Summe Schätzwerte';

  @override
  String get boxLabelField => 'Label';

  @override
  String get boxNotFound => 'Karton nicht gefunden.';

  @override
  String get boxNotesField => 'Notizen';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Karton $numberString';
  }

  @override
  String get boxOpenFirst => 'Sofort öffnen';

  @override
  String get boxOpenFirstHint =>
      'Dieser Karton wird am Ziel zuerst gebraucht (Badge in der Kartonliste).';

  @override
  String get boxRoomField => 'Zielraum';

  @override
  String get boxSaveButton => 'Karton speichern';

  @override
  String get boxSavedMessage => 'Karton gespeichert.';

  @override
  String get boxSectionItems => 'Gegenstände';

  @override
  String get boxSegPacking => 'Packen';

  @override
  String get boxSegSealed => 'Zu';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Ausgepackt';

  @override
  String get boxStatusHistoryTitle => 'Statusverlauf des Kartons';

  @override
  String get boxStatusPacking => 'wird gepackt';

  @override
  String get boxStatusSealed => 'verschlossen';

  @override
  String get boxStatusTransit => 'im Transport';

  @override
  String get boxStatusUnpacked => 'ausgepackt';

  @override
  String boxTargetPrefix(String room) {
    return 'Ziel: $room';
  }

  @override
  String get boxTitle => 'Karton';

  @override
  String get boxesAddLabel => 'Karton';

  @override
  String get boxesEmpty =>
      'Noch keine Kartons. Lege den ersten Karton an — die Nummer und der QR-Code werden automatisch vergeben.';

  @override
  String get boxesNoOpenFirst =>
      'Keine Sofort-öffnen-Kartons markiert. Die Markierung wird im Karton gesetzt.';

  @override
  String get boxesOnlyOpenFirst => 'Nur Sofort-öffnen-Kartons';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString von $totalString Kartons';
  }

  @override
  String get boxesOpenFirstHint =>
      'Kartons anzeigen, die am Ziel zuerst geöffnet werden';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString von $totalString Kartons gepackt';
  }

  @override
  String get boxesPackingProgressTitle => 'Packquote je Zielraum';

  @override
  String get boxesTitle => 'Kartons';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get cancelPkgCreateAction => 'Anlegen';

  @override
  String get cancelPkgCreateTitle => 'Kündigungs-Paket anlegen';

  @override
  String get cancelPkgDeleteMessage =>
      'Das Paket mit seinem Versandnachweis wird gelöscht. Vertrag und Kündigung-Entwurf bleiben erhalten.';

  @override
  String get cancelPkgDeleteTitle => 'Kündigungs-Paket löschen?';

  @override
  String get cancelPkgDraftDeleted => 'Entwurf wurde gelöscht';

  @override
  String get cancelPkgEditTitle => 'Kündigungs-Paket bearbeiten';

  @override
  String get cancelPkgEmpty => 'Noch kein Kündigungs-Paket zu diesem Vertrag.';

  @override
  String get cancelPkgFab => 'Paket';

  @override
  String cancelPkgForTitle(String title) {
    return 'Zu: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Zum Vorlagen-Bereich';

  @override
  String get cancelPkgIntro =>
      'Die App versendet nichts. Das Paket dokumentiert nur deinen eigenen Versand der Kündigung — Entwurf, Versandweg, Datum und Sendungsnummer an einem Ort.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Kündigung: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Versand: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Sendungsnummer: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Kündigungs-Pakete konnten nicht geladen werden';

  @override
  String get cancelPkgNewTemplateAction =>
      'Neue Kündigung im Vorlagen-Bereich erstellen';

  @override
  String get cancelPkgNoDraft =>
      'Noch kein Kündigung-Entwurf vorhanden. Lege zuerst im Vorlagen-Bereich eine Kündigung an — das Paket kann auch ohne Entwurf angelegt und später verknüpft werden.';

  @override
  String get cancelPkgNoSendNote =>
      'Die App versendet die Kündigung nicht — das Paket dokumentiert nur deinen eigenen Versand.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (andere Vorlage)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Versanddatum';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' am $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-Mail';

  @override
  String get cancelPkgSentViaLabel => 'Versandweg';

  @override
  String get cancelPkgSentViaNone => 'Noch nicht versendet';

  @override
  String get cancelPkgSentViaPersonal => 'Persönlich übergeben';

  @override
  String get cancelPkgSentViaPortal => 'Online-Portal';

  @override
  String get cancelPkgSentViaPost => 'Post';

  @override
  String get cancelPkgStatusAcknowledged => 'Bestätigt';

  @override
  String get cancelPkgStatusCancelled => 'Abgebrochen';

  @override
  String get cancelPkgStatusDraft => 'Entwurf';

  @override
  String get cancelPkgStatusSent => 'Versendet';

  @override
  String get cancelPkgTemplateLabel => 'Kündigung (Vorlagen-Entwurf)';

  @override
  String get cancelPkgTitle => 'Kündigungs-Paket';

  @override
  String get cancelPkgTrackingLabel => 'Sendungsnummer (Freitext, optional)';

  @override
  String get cancelPkgWithoutDraft => 'Ohne Entwurf';

  @override
  String get checklistAddTask => 'Aufgabe';

  @override
  String get checklistCategoryAdmin => 'Behörden & Anmeldung';

  @override
  String get checklistCategoryContracts => 'Verträge';

  @override
  String get checklistCategoryFinance => 'Finanzen';

  @override
  String get checklistCategoryHome => 'Wohnung & Packen';

  @override
  String get checklistCategoryOther => 'Sonstiges';

  @override
  String get checklistCustomTaskTitle => 'Eigene Aufgabe';

  @override
  String get checklistDisclaimer =>
      'Fristen (z. B. Ummeldung) sind übliche Orientierungswerte und je nach Kommune verschieden — bitte örtlich prüfen. Keine Rechtsberatung.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · fällig $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Keine Aufgaben vorhanden.';

  @override
  String get checklistFieldCategory => 'Kategorie';

  @override
  String get checklistFieldDescription => 'Beschreibung';

  @override
  String get checklistFieldOffsetHelper =>
      'z. B. -14 = 14 Tage vorher, 7 = danach';

  @override
  String get checklistFieldOffsetLabel => 'Tage relativ zum Umzugstag';

  @override
  String get checklistFieldTitle => 'Titel *';

  @override
  String get checklistNoMovingDay =>
      'Kein Umzugstag festgelegt — Fristen werden ohne Datum angezeigt. Umzugstag im Umzug eintragen.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Offset $daysString Tage';
  }

  @override
  String checklistProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Fortschritt: $doneString von $totalString';
  }

  @override
  String get checklistTitle => 'Checkliste';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Fehler';

  @override
  String get commonGenericError =>
      'Das hat leider nicht geklappt. Bitte versuche es erneut.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation fehlgeschlagen.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation fehlgeschlagen: $detail';
  }

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonShowFullText => 'Volltext anzeigen';

  @override
  String get commonShowLess => 'Weniger anzeigen';

  @override
  String commonSomethingWrong(String error) {
    return 'Etwas ist schiefgegangen.\n$error';
  }

  @override
  String get composeAddPage => 'Seite hinzufügen';

  @override
  String get composeCreateAndSave => 'PDF erstellen und im Tresor speichern';

  @override
  String get composeCreateFailed => 'Erstellen fehlgeschlagen';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Seiten',
      one: '1 Seite',
    );
    return 'PDF erstellt und im Tresor gespeichert ($_temp0, SHA-256: $hash). Es ist über die Dokumentenliste im Viewer öffenbar.';
  }

  @override
  String get composeDeleteElement => 'Element löschen';

  @override
  String get composeDeletePage => 'Seite löschen';

  @override
  String composeDeletePageMessage(int count, int page) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Elementen',
      one: '1 Element',
    );
    return 'Seite $pageString mit $_temp0 wird aus der Komposition entfernt.';
  }

  @override
  String get composeDeletePageTitle => 'Seite löschen?';

  @override
  String get composeEditText => 'Text bearbeiten';

  @override
  String get composeElementsHeading =>
      'Elemente der Seite (Zeichenreihenfolge):';

  @override
  String get composeEnterTitle => 'Bitte einen Titel eingeben.';

  @override
  String get composeExportExtra => 'Erstelltes PDF zusätzlich exportieren';

  @override
  String get composeExportExtraSaved => 'PDF zusätzlich gespeichert.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Seiten',
      one: '1 Seite',
    );
    return 'füllt ca. $_temp0 dieses Formats bei dieser Schriftgröße';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported =>
      'Es wird immer der vollständige Text exportiert.';

  @override
  String get composeFullTextNote =>
      'Es wird immer der vollständige Text übernommen und exportiert — das Feld zeigt bei langem Text nur einen Ausschnitt.';

  @override
  String get composeLandscape => 'Querformat';

  @override
  String get composeMoveUpDraw => 'Nach oben (darüber zeichnen)';

  @override
  String get composeNewPdf => 'Neues PDF';

  @override
  String get composeNoElements => 'Noch keine Elemente — oben hinzufügen.';

  @override
  String get composeOverflowWarning =>
      'Warnung: Der Textblock läuft über den unteren Seitenrand hinaus. Der Export zeichnet ihn wie eingegeben — bitte Position oder Größe prüfen.';

  @override
  String get composePageBack => 'Seite nach hinten';

  @override
  String get composePageForward => 'Seite nach vorn';

  @override
  String get composePortrait => 'Hochformat';

  @override
  String get composeRedo => 'Wiederholen';

  @override
  String get composeTextBlock => 'Textblock';

  @override
  String get composeTextMultilineLabel => 'Text (mehrzeilig möglich)';

  @override
  String composeTextPreview(String preview) {
    return 'Text: $preview';
  }

  @override
  String get composeTitleInVault => 'Titel im Tresor';

  @override
  String get composeToggleVisibility =>
      'Ein-/Ausblenden (ausgeblendete Elemente werden nicht exportiert)';

  @override
  String get composeUndo => 'Rückgängig';

  @override
  String get composeWrapNote =>
      'Der Text wird im Block umbrochen. Verbindlich ist der Umbruch der PDF-Schrift beim Export — die Vorschau kann minimal abweichen.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString umbrochene Zeilen',
      one: '1 umbrochene Zeile',
    );
    return 'ca. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Kosten eintragen';

  @override
  String get costsAddItem => 'Position hinzufügen';

  @override
  String get costsAddLabel => 'Kosten';

  @override
  String costsBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budget überschritten um $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Differenz: B − A)';
  }

  @override
  String get costsCompareLoading => 'Vergleich wird geladen …';

  @override
  String get costsCompareTitle => 'Szenarien gegenüberstellen';

  @override
  String get costsCreate => 'Anlegen';

  @override
  String get costsCreateScenario => 'Szenario anlegen';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Der Eintrag „$title“ wird gelöscht.';
  }

  @override
  String get costsDeleteEntryTitle => 'Eintrag löschen?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Das Szenario „$name“ wird mit allen Positionen gelöscht.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Szenario löschen?';

  @override
  String get costsDeleteScenarioTooltip => 'Szenario löschen';

  @override
  String get costsEmpty =>
      'Noch keine Kosten erfasst. Umzugskosten hier eintragen — mit Belegfoto, wenn vorhanden.';

  @override
  String get costsFieldAmount => 'Betrag (Ausgabe)';

  @override
  String get costsFieldAmountPlain => 'Betrag';

  @override
  String get costsFieldDate => 'Datum';

  @override
  String get costsFieldKind => 'Art';

  @override
  String get costsFieldName => 'Name *';

  @override
  String get costsFieldTitle => 'Bezeichnung *';

  @override
  String costsIncome(String amount) {
    return 'Eingänge: $amount';
  }

  @override
  String get costsInvalidAmount => 'Bitte gültigen Betrag eingeben.';

  @override
  String get costsItemDeleteTooltip => 'Position löschen';

  @override
  String get costsItemsError => 'Positionen nicht ladbar.';

  @override
  String get costsLoading => 'Lädt …';

  @override
  String get costsNoBudget =>
      'Kein Budget gesetzt — im Umzug ein Budget eintragen, um den Fortschrittsbalken zu sehen.';

  @override
  String get costsNoReceipt => 'Kein Belegfoto';

  @override
  String get costsOnlyInA => 'nur in A';

  @override
  String get costsOnlyInB => 'nur in B';

  @override
  String get costsReceiptButton => 'Beleg';

  @override
  String get costsReceiptPresent => 'Belegfoto vorhanden';

  @override
  String get costsScenarioA => 'Szenario A';

  @override
  String get costsScenarioAlternative => 'Alternativ-Szenario';

  @override
  String get costsScenarioB => 'Szenario B';

  @override
  String get costsScenarioEstimate => 'Kostenvoranschlag';

  @override
  String get costsScenarioInvoice => 'Rechnung';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Szenarien',
      one: '1 Szenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Voranschlag, Rechnung und Alternativen vergleichen';

  @override
  String get costsScenariosTitle => 'Kosten-Szenarien';

  @override
  String get costsSumLabel => 'Summe';

  @override
  String get costsTitle => 'Kosten & Budget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Ausgaben gesamt: $amount';
  }

  @override
  String get costsTotalLabel => 'Gesamt';

  @override
  String get customRemindersBody =>
      'Lokale Benachrichtigungen vor dem Kündigungstag oder dem Vertragsende. Leer = keine eigenen Erinnerungen.';

  @override
  String get customRemindersEmpty => 'Keine eigenen Erinnerungen.';

  @override
  String get customRemindersTitle => 'Eigene Erinnerungen';

  @override
  String get dashboardActiveMove => 'Aktiver Umzug';

  @override
  String get dashboardBackupOld => 'Letztes Backup ist über 30 Tage alt';

  @override
  String get dashboardBackupWarning =>
      'Ohne Backup sind deine Daten bei Geräteverlust weg. Erstelle ein verschlüsseltes .utvault-Backup.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Kündigen: $title';
  }

  @override
  String dashboardChecklistProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Checkliste: $doneString von $totalString erledigt';
  }

  @override
  String get dashboardLastHandover => 'Letzte Übergabe';

  @override
  String dashboardMovingDay(String date) {
    return 'Umzugstag: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Nächste Fristen';

  @override
  String get dashboardNoActiveMove => 'Kein aktiver Umzug';

  @override
  String get dashboardNoActiveMoveHint =>
      'Lege einen Umzug an, um Kartons und die Checkliste zu nutzen.';

  @override
  String get dashboardNoBackupYet => 'Noch kein Backup erstellt';

  @override
  String get dashboardNoDeadlines => 'Keine Fristen vorhanden.';

  @override
  String get dashboardNoHandover => 'Noch keine Übergabe';

  @override
  String get dashboardSignedSuffix => ' · unterschrieben';

  @override
  String get dashboardTagline =>
      'Alles auf diesem Gerät — ohne Konto, ohne Netz.';

  @override
  String get dashboardVaultCardText =>
      'Dokumente, Abos mit Kosten-Hochrechnung und die Notfallkarte findest du im Tresor-Tab.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'in $daysString Tagen fällig';
  }

  @override
  String deadlineOverdue(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Frist verstrichen (vor $daysString Tagen)',
      one: 'Frist verstrichen (vor 1 Tag)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'heute fällig';

  @override
  String get deadlineTomorrow => 'morgen fällig';

  @override
  String get defectsFirstRecorded => 'erstmals erfasst';

  @override
  String get defectsHeader => 'Mängel im Verlauf';

  @override
  String get defectsNoPhotos => 'Keine Fotos';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Erfassungen',
      one: '1 Erfassung',
    );
    return '$_temp0, zuerst $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Foto $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Raumzustand: $condition · Schwere: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Raumzustände im Verlauf';

  @override
  String get defectsSeverityMajor => 'erheblich';

  @override
  String get defectsSeverityMinor => 'gering';

  @override
  String get defectsTimelineEmpty =>
      'Keine Mängel in den Übergaben dieser Wohnung.';

  @override
  String get defectsTimelineTitle => 'Mängel-Timeline';

  @override
  String get delete => 'Löschen';

  @override
  String get depositAdd => 'Kaution';

  @override
  String get depositAmountLabel => 'Kautionsbetrag *';

  @override
  String get depositCreateTitle => 'Kaution anlegen';

  @override
  String get depositDeadlineKindReturn => 'Kautions-Rückzahlung';

  @override
  String get depositDeadlineKindUtilities => 'Nebenkostenabrechnung';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Die hier eingetragenen Fristen stammen von dir. Die App erinnert nur daran — sie prüft keine Rechtslage und gibt keine Rechtsberatung.';

  @override
  String get depositDeadlinesOwnTitle => 'Fristen sind eigene Angaben';

  @override
  String depositDeleteMessage(String amount) {
    return 'Der Kautions-Eintrag über $amount wird mit seinen Dokument-Verknüpfungen gelöscht. Die verknüpften Dokumente selbst bleiben im Tresor erhalten.';
  }

  @override
  String get depositDeleteTitle => 'Kaution löschen?';

  @override
  String get depositDeleted => 'Kaution gelöscht.';

  @override
  String get depositEditTitle => 'Kaution bearbeiten';

  @override
  String get depositEmpty =>
      'Noch keine Kaution erfasst.\nLege Betrag, Zahlungsstand und deine Fristen an — die App erinnert dich daran.';

  @override
  String depositHandoverLine(String address) {
    return 'Übergabe: $address';
  }

  @override
  String get depositHint =>
      'Hinweis: Fristen sind deine eigenen Angaben. Die App erinnert nur daran und gibt keine Rechtsberatung.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Verknüpfte Dokumente: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Verknüpfte Tresor-Dokumente';

  @override
  String get depositMemoTitle => 'Merkposten Kaution';

  @override
  String get depositNextDeadline => 'Nächste Frist';

  @override
  String get depositNoVaultDocs =>
      'Keine Dokumente im Tresor. Lege z. B. die Kautionsquittung zuerst im Tresor an.';

  @override
  String get depositNotSet => 'nicht gesetzt';

  @override
  String get depositNotesLabel => 'Notizen';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'seit $daysString Tagen überfällig',
      one: 'seit 1 Tag überfällig',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Gezahlter Betrag (optional)';

  @override
  String depositPaymentLine(String status) {
    return 'Zahlung: $status';
  }

  @override
  String get depositPaymentOpen => 'offen';

  @override
  String get depositPaymentPaid => 'vollständig gezahlt';

  @override
  String get depositPaymentPartial => 'teilweise gezahlt';

  @override
  String get depositPaymentStatusLabel => 'Zahlungsstatus';

  @override
  String get depositRemoveDeadline => 'Frist entfernen';

  @override
  String get depositReturnDueLabel => 'Frist Rückzahlung (eigene Angabe)';

  @override
  String depositReturnDueLine(String date) {
    return 'Rückzahlung bis: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Rückzahlung: $status';
  }

  @override
  String get depositReturnOpen => 'offen';

  @override
  String get depositReturnPartial => 'teilweise zurückgezahlt';

  @override
  String get depositReturnReturned => 'vollständig zurückgezahlt';

  @override
  String get depositReturnStatusLabel => 'Rückzahlungsstatus';

  @override
  String get depositReturnWithheld => 'einbehalten';

  @override
  String get depositReturnedAmountLabel => 'Zurückgezahlter Betrag (optional)';

  @override
  String get depositSaved => 'Kaution gespeichert.';

  @override
  String depositTileTitle(String amount) {
    return 'Kaution: $amount';
  }

  @override
  String get depositTitle => 'Kautions-Safe';

  @override
  String get depositUtilitiesDueLabel =>
      'Frist Nebenkostenabrechnung (eigene Angabe)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Nebenkostenabrechnung bis: $date';
  }

  @override
  String get diffValueNo => 'Nein';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zeilen',
      one: '1 Zeile',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'ausgewählt';

  @override
  String get diffValueYes => 'Ja';

  @override
  String get docAddTitle => 'Dokument hinzufügen';

  @override
  String get docAddedLabel => 'Hinzugefügt';

  @override
  String get docCategory => 'Kategorie';

  @override
  String get docContractEndLabel => 'Vertragsende / Ablaufdatum';

  @override
  String docDeleteMessage(String title) {
    return 'Das Dokument „$title“ und seine Datei werden aus dem Tresor gelöscht.';
  }

  @override
  String get docDeleteTitle => 'Dokument löschen?';

  @override
  String get docDocxSaved => 'Dokument gespeichert.';

  @override
  String get docDocxTextLevelText =>
      'Geänderter Text übernimmt die Formatierung des ersten Absatz-Abschnitts (Run). Tabellen und Bilder bleiben unverändert erhalten, sind aber nicht editierbar. Vor dem Speichern prüft die App das Ergebnis durch erneutes Lesen.';

  @override
  String get docDocxTextLevelTitle => 'Textebene des Word-Dokuments';

  @override
  String get docDocxViewSubtitle =>
      'Gezeigt werden die Absätze des Dokuments. Über „Text bearbeiten“ (Stift-Symbol oben) lassen sich die Absatztexte ändern; Tabellen und Bilder bleiben unverändert erhalten, sind aber nicht editierbar.';

  @override
  String get docDocxViewTitle => 'Textansicht des Word-Dokuments';

  @override
  String get docEditImage => 'Bild bearbeiten';

  @override
  String get docEditInEditorTooltip => 'Im Editor bearbeiten';

  @override
  String get docEditMetadataTooltip => 'Metadaten bearbeiten';

  @override
  String get docEditText => 'Text bearbeiten';

  @override
  String get docEditWordText => 'Word-Text bearbeiten';

  @override
  String get docEmptyDocument => '(Leeres Dokument)';

  @override
  String get docEmptyParagraphHint =>
      'Leerer Absatz — hier Text einfügen möglich';

  @override
  String get docExportAsDocx => 'Als DOCX exportieren';

  @override
  String get docExportAsMarkdown => 'Als Markdown exportieren';

  @override
  String get docExportAsPdf => 'Als PDF exportieren';

  @override
  String get docExportCancelled => 'Export abgebrochen.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export gespeichert: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Export wird geteilt: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportieren';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Datei konnte nicht geladen werden';

  @override
  String get docFileReplaced => 'Datei ersetzt';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Datei ersetzt: $size';
  }

  @override
  String get docFileSaved => 'Datei gespeichert.';

  @override
  String get docGuaranteeHint =>
      'Hinweis: Das Gewährleistungsdatum ist deine eigene Angabe/Schätzung. Die App kennt die rechtliche Lage deines Einzelfalls nicht — das ist keine Rechtsberatung und keine geprüfte Frist.';

  @override
  String get docGuaranteeUntilLabel =>
      'Gewährleistung endet am (eigene Angabe)';

  @override
  String get docImageCannotShow => 'Bild kann nicht angezeigt werden';

  @override
  String get docImageFallbackTitle => 'Bild';

  @override
  String get docImageMissing => 'Bild fehlt im App-Ordner';

  @override
  String get docImageNotLoaded =>
      'Dieses Bild wird nicht geladen (keine Netz-Bilder in der App).';

  @override
  String get docImportAnyFile =>
      'Beliebige Datei importieren (nur speichern/teilen)';

  @override
  String get docImportFileLabel => 'Datei importieren (PDF/Bild/Text/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht bearbeitet werden.';

  @override
  String get docInvalidUtf8View =>
      'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht angezeigt werden.';

  @override
  String get docLinkCreateAction => 'Verknüpfen';

  @override
  String get docLinkCreateTitle => 'Verknüpfung anlegen';

  @override
  String get docLinkDeleteMessage =>
      'Die Verknüpfung wird entfernt. Die Dokumente selbst bleiben im Tresor.';

  @override
  String get docLinkDeleteTitle => 'Verknüpfung löschen?';

  @override
  String get docLinkDeleteTooltip => 'Verknüpfung löschen';

  @override
  String get docLinkDeletedDocument => 'Gelöschtes Dokument';

  @override
  String get docLinkFab => 'Verknüpfung';

  @override
  String get docLinkKindLabel => 'Art';

  @override
  String get docLinkLabelHint => 'z. B. Nachtrag Nr. 2';

  @override
  String get docLinkLabelOptional => 'Bezeichnung (optional)';

  @override
  String get docLinkLoadFailed => 'Verknüpfungen konnten nicht geladen werden';

  @override
  String get docLinkNoSecondDocument =>
      'Es gibt noch kein zweites Dokument im Tresor, mit dem dieses Dokument verknüpft werden könnte.';

  @override
  String get docLinkRelationCancellation => 'Kündigung';

  @override
  String get docLinkRelationInvoice => 'Rechnung';

  @override
  String get docLinkRelationRelated => 'Sonstiger Bezug';

  @override
  String get docLinkRelationSupplement => 'Nachtrag / Ergänzung';

  @override
  String get docLinkTargetLabel => 'Verweist auf Dokument';

  @override
  String get docLinksEmpty =>
      'Noch keine Verknüpfungen.\nVerknüpfe dieses Dokument z. B. mit seinem Nachtrag, der zugehörigen Kündigung oder einer Rechnung.';

  @override
  String get docLinksIncoming => 'Wird verwiesen von';

  @override
  String get docLinksIntro =>
      'Der Stammbaum zeigt, welche Dokumente zusammenhängen — z. B. Vertrag, Nachtrag, Kündigung und Rechnung.';

  @override
  String get docLinksNotOpened =>
      'Links werden nicht geöffnet — die App arbeitet vollständig offline.';

  @override
  String get docLinksOutgoing => 'Verweist auf';

  @override
  String get docLinksTitle => 'Vertrags-Stammbaum';

  @override
  String get docLinksTooltip => 'Vertrags-Stammbaum (Verknüpfungen)';

  @override
  String get docLoadFailed => 'Dokument konnte nicht geladen werden';

  @override
  String get docMimeTypeLabel => 'Dateityp';

  @override
  String get docModifiedLabel => 'Zuletzt geändert';

  @override
  String get docNextPage => 'Nächste Seite';

  @override
  String get docNoChanges => 'Keine Änderungen.';

  @override
  String get docNoPreviewSubtitle =>
      'Die Datei ist im Tresor gespeichert (mit Hash und Größe) und kann geteilt bzw. über das Teilen-Menü in einer anderen App geöffnet werden.';

  @override
  String get docNoPreviewTitle => 'Für diesen Dateityp gibt es keine Vorschau';

  @override
  String get docNotFound => 'Dokument nicht gefunden.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Kündigung spätestens am: $deadline (Vertragsende: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Vor dem Vertragsende, in der gewählten Einheit.';

  @override
  String get docNoticePeriodLabel => 'Kündigungsfrist';

  @override
  String get docOcrHelper =>
      'Text aus dem Dokument hier einfügen, damit die Volltextsuche ihn findet. Automatische Texterkennung (OCR) folgt in einer späteren Version — sie braucht ein mitgeliefertes Modell, weil die App für solche Funktionen kein Internet nutzt.';

  @override
  String get docOcrLabel => 'Erkannter Text (optional)';

  @override
  String get docOpenInRichEditorTooltip => 'Im Rich-Text-Editor öffnen';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Seite $pageString von $totalString';
  }

  @override
  String get docPageRenderFailed => 'Seite konnte nicht gerendert werden';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Absatz $indexString';
  }

  @override
  String get docPrevPage => 'Vorherige Seite';

  @override
  String get docPreview => 'Vorschau';

  @override
  String get docRawText => 'Rohtext';

  @override
  String get docReminderActivate => 'Erinnerung aktivieren';

  @override
  String get docReminderSubtitle =>
      'Lokale Benachrichtigung vor der Frist (Standard 14 und 3 Tage vorher, in den Einstellungen änderbar). Gilt mit denselben Vorläufen auch für das Garantie- und das Gewährleistungsdatum.';

  @override
  String get docRichReadError =>
      'Das Rich-Text-Dokument konnte nicht gelesen werden.';

  @override
  String get docShareOpenOtherApp => 'Teilen / in anderer App öffnen';

  @override
  String get docShow => 'Anzeigen';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Größe';

  @override
  String get docStatusActive => 'Aktiv';

  @override
  String get docStatusArchived => 'Archiviert';

  @override
  String get docStatusCancelled => 'Gekündigt';

  @override
  String get docStatusHelper =>
      'Gekündigte und archivierte Dokumente lösen keine Erinnerungen mehr aus.';

  @override
  String get docTableAddColumn => 'Spalte';

  @override
  String get docTableAddRow => 'Zeile';

  @override
  String get docTableApply => 'Übernehmen';

  @override
  String get docTableCellHint => 'Zelle';

  @override
  String get docTableEditTitle => 'Tabelle bearbeiten';

  @override
  String get docTableFirstRowHeader => 'Erste Zeile ist Kopfzeile';

  @override
  String get docTableHeaderHint => 'Kopf';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Spalte $indexString entfernen';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Zeile $indexString entfernen';
  }

  @override
  String get docTextHint => 'Text des Dokuments';

  @override
  String get docTitleLabel => 'Titel *';

  @override
  String get docTitlePlain => 'Titel';

  @override
  String get docUnknown => 'unbekannt';

  @override
  String get docWarrantyUntilLabel => 'Garantie endet am';

  @override
  String get done => 'Fertig';

  @override
  String get edit => 'Bearbeiten';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zeichen',
      one: '1 Zeichen',
    );
    return '$_temp0 · Es wird immer der vollständige Text übernommen und exportiert.';
  }

  @override
  String get editorConvertNote =>
      'Der Text wird vollständig übernommen und als neues Rich-Text-Dokument gespeichert — das Original bleibt unverändert.';

  @override
  String get editorDiscard => 'Verwerfen';

  @override
  String get editorDiscardBody =>
      'Das Dokument wurde geändert, aber nicht gespeichert.';

  @override
  String get editorDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get editorEditDocument => 'Dokument bearbeiten';

  @override
  String get editorEditTable => 'Tabelle bearbeiten';

  @override
  String get editorExportDocx => 'Als DOCX exportieren';

  @override
  String get editorExportMarkdown => 'Als Markdown exportieren';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Als PDF exportieren';

  @override
  String editorExportSaved(String fileName) {
    return 'Export gespeichert: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Export wird geteilt: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportieren';

  @override
  String get editorFontHuge => 'Sehr groß';

  @override
  String get editorFontLarge => 'Groß';

  @override
  String get editorFontMonospace => 'Festbreite';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Klein';

  @override
  String get editorImageMissing => 'Bild fehlt im App-Ordner';

  @override
  String get editorImageNotDisplayable => 'Bild kann nicht angezeigt werden';

  @override
  String get editorImageUnreadable => 'Bild konnte nicht gelesen werden';

  @override
  String get editorInsertImage => 'Bild einfügen';

  @override
  String get editorInsertTable => 'Tabelle einfügen';

  @override
  String get editorKeepEditing => 'Weiter bearbeiten';

  @override
  String get editorLinksOffline =>
      'Links werden nicht geöffnet — die App arbeitet vollständig offline.';

  @override
  String get editorLoadFailed => 'Dokument konnte nicht geladen werden';

  @override
  String get editorNewDocument => 'Neues Dokument';

  @override
  String get editorNotRichText =>
      'Dieses Dokument ist kein Rich-Text-Dokument oder wurde gelöscht.';

  @override
  String get editorNotUtf8 =>
      'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht umgewandelt werden.';

  @override
  String get editorOpenInEditor => 'Im Editor öffnen';

  @override
  String get editorPlaceholder => 'Text schreiben …';

  @override
  String get editorSaved => 'Dokument gespeichert.';

  @override
  String get editorSaving => 'Speichern …';

  @override
  String editorTableSize(int cols, int rows) {
    final intl.NumberFormat colsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String colsString = colsNumberFormat.format(cols);
    final intl.NumberFormat rowsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rowsString = rowsNumberFormat.format(rows);

    return 'Tabelle $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabelle konnte nicht gelesen werden';

  @override
  String get editorTitleLabel => 'Titel';

  @override
  String get emergencyAllergiesLabel => 'Allergien / Unverträglichkeiten';

  @override
  String get emergencyBloodTypeLabel => 'Blutgruppe';

  @override
  String get emergencyContact1Label => 'Notfallkontakt 1 (Name, Telefon)';

  @override
  String get emergencyContact2Label => 'Notfallkontakt 2 (Name, Telefon)';

  @override
  String get emergencyContactsOnlySubject => 'Notfallkarte — Nur Notkontakte';

  @override
  String get emergencyContactsOnlyText =>
      'Erzeugt eine reduzierte Karte zum Teilen, die ausschließlich Name und die beiden Notkontakte enthält — keine Blutgruppe, keine Medikamente, keine Versicherungsdaten.';

  @override
  String get emergencyContactsOnlyTitle => 'Export: Nur Notkontakte';

  @override
  String get emergencyInsuranceLabel => 'Krankenversicherung';

  @override
  String get emergencyMedicationsLabel => 'Medikamente';

  @override
  String get emergencyNameLabel => 'Name';

  @override
  String get emergencyNotesLabel => 'Weitere Hinweise';

  @override
  String get emergencyPdfPreviewTab => 'PDF-Vorschau';

  @override
  String get emergencyPolicyNumberLabel => 'Versichertennummer';

  @override
  String get emergencySaved => 'Notfallkarte gespeichert.';

  @override
  String get emergencySensitiveText =>
      'Die Notfallkarte enthält Gesundheitsdaten. Sie bleibt auf dem Gerät — teile das PDF nur bewusst mit vertrauenswürdigen Personen.';

  @override
  String get emergencySensitiveTitle => 'Sensible Daten';

  @override
  String get emergencyShareContactsOnly => 'Nur Notkontakte als PDF teilen';

  @override
  String get emergencySharePdfTooltip => 'PDF teilen';

  @override
  String get emergencyTitle => 'Notfallkarte';

  @override
  String errBackupFromNewerVersion(int backupVersion, int supportedVersion) {
    final intl.NumberFormat backupVersionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String backupVersionString = backupVersionNumberFormat.format(
      backupVersion,
    );
    final intl.NumberFormat supportedVersionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String supportedVersionString = supportedVersionNumberFormat.format(
      supportedVersion,
    );

    return 'Das Backup stammt aus einer neueren App-Version (Schema $backupVersionString, unterstützt: $supportedVersionString). Bitte zuerst die App aktualisieren.';
  }

  @override
  String get errCropEmpty => 'Der Zuschnitt-Bereich ist leer.';

  @override
  String get errDocxInvalidZip =>
      'Die Datei ist kein gültiges DOCX (ZIP defekt).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Die Datei ist kein gültiges DOCX ($entry fehlt).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Absatz $indexString existiert nicht ($totalString Absätze).';
  }

  @override
  String get errDocxUnreadable =>
      'Das DOCX-Dokument konnte nicht gelesen werden.';

  @override
  String get errDocxValidationCountChanged =>
      'Validierung fehlgeschlagen: Absatzanzahl hat sich geändert.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validierung fehlgeschlagen: Absatz $indexString wurde nicht korrekt geschrieben.';
  }

  @override
  String get errElementOutsidePage => 'Ein Element liegt außerhalb der Seite.';

  @override
  String get errElementSizeInvalid => 'Ein Element hat keine gültige Größe.';

  @override
  String get errFontSizePositive => 'Die Schriftgröße muss größer als 0 sein.';

  @override
  String get errHandoverNotSigned => 'Diese Übergabe ist nicht unterschrieben.';

  @override
  String get errImageAspectInvalid =>
      'Das Seitenverhältnis des Bildes ist ungültig.';

  @override
  String get errImageUnreadable =>
      'Das Bild konnte nicht gelesen werden (unbekanntes oder defektes Format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Integritätsprüfung fehlgeschlagen: $countString Foto(s) stimmen nicht mit dem gespeicherten Hash überein. Das Protokoll wird nicht unterschrieben.';
  }

  @override
  String get errLinkCycle =>
      'Diese Verknüpfung würde einen Kreis im Vertrags-Stammbaum erzeugen und wird deshalb abgelehnt.';

  @override
  String get errLinkDocumentsMissing =>
      'Beide Dokumente der Verknüpfung müssen im Tresor vorhanden sein.';

  @override
  String get errLinkDuplicate => 'Diese Verknüpfung gibt es bereits.';

  @override
  String get errLinkSelfReference =>
      'Ein Dokument kann nicht auf sich selbst verweisen.';

  @override
  String get errLinkUnknownRelation => 'Unbekannte Verknüpfungs-Art.';

  @override
  String get errMergeMinTwo =>
      'Zum Zusammenführen sind mindestens 2 PDFs nötig.';

  @override
  String get errNoPagesToMerge => 'Keine Seiten zum Zusammenführen.';

  @override
  String get errNoRedactAreas => 'Keine Schwärzungsbereiche angegeben.';

  @override
  String get errPageSizeInvalid => 'Die Seitengröße ist ungültig.';

  @override
  String get errPasswordTooShort =>
      'Das Passwort muss mindestens 10 Zeichen lang sein.';

  @override
  String get errSelectArea => 'Bitte mindestens einen Bereich auswählen.';

  @override
  String get errSelectObjects => 'Bitte mindestens ein Objekt auswählen.';

  @override
  String get errSignatureNameRequired =>
      'Bitte einen Namen für die Signatur angeben.';

  @override
  String get errVaultAuth => 'Passwort falsch oder Datei beschädigt.';

  @override
  String get errVaultChecksumMismatch =>
      'Prüfsumme des Backup-Inhalts stimmt nicht überein.';

  @override
  String get errVaultContentDamaged => 'Backup-Inhalt ist beschädigt.';

  @override
  String get errVaultFileTooShort =>
      'Datei ist zu kurz für ein .utvault-Backup.';

  @override
  String get errVaultHeaderDamaged => 'Backup-Header ist beschädigt.';

  @override
  String get errVaultInvalidFile => 'Keine gültige .utvault-Datei.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Unbekannte Formatversion $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Unbekanntes KDF-Verfahren: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Beruf & Bewerbung';

  @override
  String get galleryAreaHousing => 'Wohnen & Übergabe';

  @override
  String get galleryAreaLegal => 'Recht & Vollmachten';

  @override
  String get galleryAreaMoney => 'Geld & Geschäft';

  @override
  String get galleryAreaMoving => 'Umzug';

  @override
  String get galleryAreaOther => 'Sonstiges';

  @override
  String get galleryAreaPrivate => 'Privat & Feiern';

  @override
  String get galleryAreaTerminations => 'Kündigungen';

  @override
  String get galleryAreaWork => 'Arbeit & Organisation';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ wird gelöscht. Ein bereits im Tresor gespeichertes PDF bleibt dort erhalten.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Dokument löschen?';

  @override
  String get galleryDeleteDocumentTooltip => 'Dokument löschen';

  @override
  String get galleryDeleteDraftTitle => 'Entwurf löschen?';

  @override
  String get galleryDeleteDraftTooltip => 'Entwurf löschen';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ wird entfernt. Gespeicherte Entwürfe bleiben bestehen, lassen sich aber ohne das Paket nicht mehr öffnen.';
  }

  @override
  String get galleryDeletePackageTitle => 'Paket löschen?';

  @override
  String get galleryDeletePackageTooltip => 'Importiertes Paket löschen';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Designs',
      one: '1 Design',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Design: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokument gelöscht.';

  @override
  String get galleryHtmlTemplate => 'HTML-Vorlage';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF im Tresor';

  @override
  String get galleryImportRejected => 'Import abgelehnt';

  @override
  String galleryImportSuccess(String title) {
    return 'Vorlage „$title“ importiert und geprüft.';
  }

  @override
  String get galleryImportZip => 'Eigenes Vorlagen-Paket importieren (ZIP)';

  @override
  String get galleryImportedPackage => 'Importiertes Paket';

  @override
  String get galleryInVaultSuffix => ' · im Tresor gespeichert';

  @override
  String get galleryIntro =>
      'Erst ein Design wählen, dann das Formular ausfüllen — der Text ist danach frei editierbar. Alles bleibt offline auf diesem Gerät. Einträge mit HTML-Badge sind Vorlagen der lokalen HTML-Engine (Formular, Direkt-Bearbeitung und Schwarz-Weiß-Druckmodus).';

  @override
  String get galleryLoadError => 'Fehler beim Laden';

  @override
  String get galleryLoadFailed => 'Vorlagen konnten nicht geladen werden';

  @override
  String get galleryMyDocuments => 'Meine Dokumente';

  @override
  String get galleryMyHtmlDrafts => 'Meine HTML-Entwürfe';

  @override
  String get galleryNoDocuments =>
      'Noch keine Dokumente. Wähle oben eine Vorlage, um das erste zu erstellen.';

  @override
  String get galleryTitle => 'Vorlagen & Designs';

  @override
  String get handoverAddressLabel => 'Adresse der Wohnung *';

  @override
  String get handoverAddressRequired => 'Bitte Adresse eingeben';

  @override
  String get handoverClose => 'Schließen';

  @override
  String get handoverCompareBanner =>
      'Der Bericht vergleicht Räume und Mängel des Einzugs mit diesem Auszug und rechnet die Reparaturkosten neuer Mängel gegen die Kaution (Ledger, Bereich Kaution).';

  @override
  String get handoverCompareFailed => 'Vergleich fehlgeschlagen';

  @override
  String get handoverCompareNoMoveIn =>
      'Zu dieser Auszugs-Übergabe wurde keine Einzugs-Übergabe gefunden (gleicher Umzug oder gleiche Adresse). Bitte zuerst die Einzugs-Übergabe erfassen.';

  @override
  String get handoverCompareSubtitle =>
      'Einzug gegen Auszug vergleichen, Reparaturkosten gegen die Kaution abrechnen (PDF)';

  @override
  String get handoverCompareTitle => 'Vergleich + Kaution';

  @override
  String get handoverDateLabel => 'Datum der Übergabe';

  @override
  String handoverDeleteMessage(String address) {
    return 'Die Übergabe „$address“ wird mit allen Räumen, Mängeln, Fotos, Zählerständen und Schlüsseln endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get handoverDeleteTitle => 'Übergabe löschen?';

  @override
  String get handoverDepositSubtitle =>
      'Betrag, Zahlungs-/Rückzahlungsstand, eigene Fristen und verknüpfte Dokumente';

  @override
  String get handoverDeviationsText =>
      'Diese Komponenten stimmen nicht mehr mit dem Stand bei der Unterschrift überein. Tippe auf eine Komponente, um zur Stelle zu springen:';

  @override
  String get handoverDeviationsTitle => 'Abweichung gefunden';

  @override
  String get handoverEditTitle => 'Übergabe bearbeiten';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nÄnderungen sind nur als neue Version möglich.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Typ, Anzahl, Beschriftung, übergeben ja/nein';

  @override
  String get handoverLandlordLabel => 'Vermieter/in';

  @override
  String get handoverLandlordSubtitle =>
      'Einseitige Bestätigung für die Anmeldung beim Bürgeramt, aus den Protokolldaten vorbefüllt (PDF)';

  @override
  String get handoverLandlordTitle => 'Wohnungsgeberbestätigung';

  @override
  String get handoverLedgerSubtitle =>
      'Lokales Ledger — kein Konto, keine IBAN nötig';

  @override
  String get handoverLedgerTitle => 'Kaution & Miete';

  @override
  String get handoverListEmpty =>
      'Noch keine Übergabe.\nLege deine erste Übergabe an — Räume, Zähler und Schlüssel werden Schritt für Schritt erfasst.';

  @override
  String get handoverListTitle => 'Übergaben';

  @override
  String get handoverLockedText =>
      'Diese Übergabe kann nicht mehr geändert werden. Für Korrekturen bitte eine neue Version erstellen.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Ablesungen je Zähler über alle Übergaben, mit Verbrauchsdifferenzen und Kurve';

  @override
  String get handoverMetersSubtitle =>
      'Strom, Gas, Wasser, Heizung — mit Plausibilitätsprüfung';

  @override
  String get handoverMoveIn => 'Einzug';

  @override
  String get handoverMoveOut => 'Auszug';

  @override
  String get handoverNew => 'Übergabe';

  @override
  String get handoverNewTitle => 'Neue Übergabe';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopiert alle Inhalte in eine neue, bearbeitbare Übergabe; die alte Version bleibt unverändert erhalten.';

  @override
  String get handoverNewVersionTitle => 'Neue Version erstellen';

  @override
  String get handoverNoAddress => '(ohne Adresse)';

  @override
  String get handoverNoHandoverYet => 'Noch keine Übergabe vorhanden.';

  @override
  String get handoverNoPreset => 'Kein Preset — Standardräume';

  @override
  String get handoverNotFound => 'Übergabe nicht gefunden.';

  @override
  String get handoverNotesLabel => 'Anmerkungen';

  @override
  String get handoverOpenHtmlTemplate =>
      'Als HTML-Vorlage öffnen (mit S/W-Export)';

  @override
  String get handoverOpenStatus => 'offen';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Achtung: $countString Fotos stimmen nicht mit dem gespeicherten Hash überein oder fehlen.',
      one:
          'Achtung: 1 Foto stimmt nicht mit dem gespeicherten Hash überein oder fehlt.',
    );
    return '$_temp0 Das Protokoll kann so nicht als unverändert gelten.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Diese Übergabe ist unterschrieben und gesperrt. Die Vorlage erzeugt ein neues Dokument; das Original bleibt unverändert.';

  @override
  String get handoverPdfRecheck => 'Erneut prüfen';

  @override
  String get handoverPdfSubtitle =>
      'Erstellen, prüfen und teilen (mit Hashkette)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Übergabeprotokoll – $address';
  }

  @override
  String get handoverPdfTitle => 'Protokoll-PDF';

  @override
  String get handoverPdfUnsignedBanner =>
      'Diese Übergabe ist noch nicht unterschrieben. Das PDF zeigt „nicht unterschrieben“ und keine Hashkette.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Übergabe wählen';

  @override
  String get handoverPresetCreate => 'Erstellen';

  @override
  String get handoverPresetCreateTitle => 'Preset anlegen';

  @override
  String handoverPresetCreated(String name) {
    return 'Preset „$name“ erstellt.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Das Preset „$name“ wird gelöscht. Bereits erstellte Übergaben bleiben unverändert.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Preset löschen?';

  @override
  String get handoverPresetEditTitle => 'Preset bearbeiten';

  @override
  String get handoverPresetFromHandover => 'Aus Übergabe erstellen';

  @override
  String get handoverPresetFromSubtitle =>
      'Räume und Zähler einer Übergabe übernehmen';

  @override
  String get handoverPresetHelper =>
      'Füllt Räume und Zähler der neuen Übergabe vor';

  @override
  String get handoverPresetLabel => 'Wohnungs-Preset (optional)';

  @override
  String get handoverPresetManual => 'Manuell anlegen';

  @override
  String get handoverPresetManualSubtitle => 'Name und Räume eingeben';

  @override
  String get handoverPresetMetersKept =>
      'Zähler des Presets bleiben erhalten. Zähler änderst du am einfachsten über „Aus Übergabe erstellen“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zähler',
      one: '1 Zähler',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Name des Presets';

  @override
  String get handoverPresetNameRequired => 'Bitte einen Namen eingeben.';

  @override
  String get handoverPresetNameStarLabel => 'Name *';

  @override
  String get handoverPresetNameTitle => 'Preset benennen';

  @override
  String get handoverPresetRoomsHint => 'Küche\nBad\nFlur';

  @override
  String get handoverPresetRoomsLabel => 'Räume (einer pro Zeile)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Räume',
      one: '1 Raum',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Noch keine Presets.\nLege ein Preset an oder erstelle eines aus einer bestehenden Übergabe — neue Übergaben werden damit mit einem Tipp vorbefüllt.';

  @override
  String get handoverPresetsTitle => 'Wohnungs-Presets';

  @override
  String get handoverRoomsSubtitle =>
      'Raum für Raum prüfen, Mängel mit Fotos erfassen';

  @override
  String get handoverSaving => 'Speichern …';

  @override
  String get handoverSignedLocked => 'Unterschrieben und gesperrt';

  @override
  String get handoverSignedStatus => 'unterschrieben';

  @override
  String get handoverTenantLabel => 'Mieter/in';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Mieter/in: $tenant · Vermieter/in: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Beweis-Verlauf aller Mängel dieser Wohnung über Einzug und Auszug hinweg';

  @override
  String get handoverTitle => 'Übergabe';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Abweichung gefunden: Die gespeicherten Daten stimmen nicht mehr mit dem Protokoll-Hash überein. Für diese Übergabe liegen keine Komponenten-Hashes vor (Altbestand), daher kann die Stelle nicht genauer bestimmt werden.';

  @override
  String get handoverVerifyOperation => 'Prüfung';

  @override
  String get handoverVerifySubtitle =>
      'Hashkette und Foto-Hashes neu berechnen und vergleichen';

  @override
  String get handoverVerifySuccess =>
      'Prüfung erfolgreich: Die Hashkette stimmt überein.';

  @override
  String get handoverVerifyTitle => 'Protokoll prüfen';

  @override
  String get healthAuditFailedFallback =>
      'Der Audit konnte nicht ausgeführt werden.';

  @override
  String get healthDeleteAction => 'Löschen …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Datei(en) ohne Datenbank-Eintrag werden endgültig gelöscht:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nDas kann nicht rückgängig gemacht werden.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… und $countString weitere';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Listet die Dateien vorher auf und löscht erst nach deiner ausdrücklichen Bestätigung im Dialog.';

  @override
  String get healthDeleteOrphansTitle => 'Verwaiste Dateien löschen?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Verwaiste Dateien löschen ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Endgültig löschen';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString verwaiste Dateien gelöscht.',
      one: '1 verwaiste Datei gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String healthDeletedPartialMessage(int deleted, int failed) {
    final intl.NumberFormat deletedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String deletedString = deletedNumberFormat.format(deleted);
    final intl.NumberFormat failedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    return '$deletedString gelöscht, $failedString konnten nicht gelöscht werden.';
  }

  @override
  String get healthNoResult => 'Kein Audit-Ergebnis verfügbar.';

  @override
  String healthOverallSummary(int errors, int ok, int warnings) {
    final intl.NumberFormat errorsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String errorsString = errorsNumberFormat.format(errors);
    final intl.NumberFormat okNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String okString = okNumberFormat.format(ok);
    final intl.NumberFormat warningsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String warningsString = warningsNumberFormat.format(warnings);

    return '$okString OK · $warningsString Warnung(en) · $errorsString Fehler. Der Audit ist rein lesend und verändert nichts.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Gesamtergebnis: $label';
  }

  @override
  String get healthRepairNote =>
      'Nur auf deine ausdrückliche Aktion — der Audit selbst repariert und löscht nichts.';

  @override
  String get healthRepairSection => 'Reparatur-Aktionen';

  @override
  String get healthRerunTooltip => 'Audit erneut ausführen';

  @override
  String get healthRescheduleAction => 'Neu planen';

  @override
  String get healthRescheduleFailedFallback =>
      'Erinnerungen konnten nicht neu geplant werden. Bitte versuche es erneut.';

  @override
  String get healthRescheduleSubtitle =>
      'Plant alle Erinnerungen aus dem aktuellen Datenbestand neu (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Erinnerungen wurden neu geplant. Hinweis: Fehler des Benachrichtigungs-Plugins werden von der Erinnerungs-Synchronisation intern protokolliert und nicht als Ausnahme weitergereicht — ein stiller Plugin-Fehler kann hier daher nicht einzeln ausgewiesen werden.';

  @override
  String get healthRescheduleTitle => 'Erinnerungen neu planen';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Warnung';

  @override
  String get healthTitle => 'Gesundheits- & Schutz-Audit';

  @override
  String get htmlAddRow => 'Zeile hinzufügen';

  @override
  String get htmlBack => 'Zurück';

  @override
  String get htmlBlockDivider => 'Trennlinie';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Überschrift $levelString';
  }

  @override
  String get htmlBlockList => 'Liste';

  @override
  String get htmlBlockNotEditable =>
      'Dieser Blocktyp wird im Formular gepflegt und kann hier nur verschoben oder gelöscht werden.';

  @override
  String get htmlBlockPageBreak => 'Seitenumbruch';

  @override
  String get htmlBlockParagraph => 'Absatz';

  @override
  String get htmlBlockSignature => 'Unterschrift';

  @override
  String get htmlBlockTable => 'Tabelle';

  @override
  String get htmlBlocksStale =>
      'Das Formular wurde geändert. Die Blöcke unten sind noch der alte Stand.';

  @override
  String get htmlBwDescription =>
      'Striktes Schwarz-Weiß: Text reines Schwarz, Flächen weiß (Tabellenköpfe hellgrau), Linien schwarz — für sauberen Ausdruck und handschriftliches Ausfüllen.';

  @override
  String get htmlBwMode => 'Schwarz-Weiß (Druck)';

  @override
  String get htmlChangeKindChanged => 'geändert';

  @override
  String get htmlChangeKindNew => 'neu';

  @override
  String get htmlChangeKindRemoved => 'entfernt';

  @override
  String get htmlClose => 'Schließen';

  @override
  String get htmlColorDescription =>
      'Farbvorschau wie im Design der Vorlage. Für Ausdrucke auf S/W-Druckern lohnt der Schwarz-Weiß-Modus.';

  @override
  String get htmlColorMode => 'Farbe';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Spalte $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Bitte noch vervollständigen';

  @override
  String get htmlCreate => 'Erstellen';

  @override
  String get htmlDateFormatHint => 'TT.MM.JJJJ';

  @override
  String get htmlDeleteBlock => 'Block löschen';

  @override
  String get htmlDeleteRow => 'Zeile löschen';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Textblock $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Dieser Entwurf weicht von der leeren Vorlage ab:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Änderungen gegenüber der Vorlage';

  @override
  String get htmlDirectHint =>
      'Tippe auf einen Block, um seinen Text zu ändern. Überschriften lassen sich in Absätze umwandeln und umgekehrt; Blöcke können verschoben, gelöscht und neu eingefügt werden.';

  @override
  String get htmlDocumentTitleLabel => 'Titel des Dokuments';

  @override
  String get htmlDraftNotFound => 'Dieser Entwurf wurde nicht gefunden.';

  @override
  String get htmlDraftSaved => 'Entwurf gespeichert.';

  @override
  String get htmlEditListTitle => 'Liste bearbeiten';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Zeile $numberString bearbeiten';
  }

  @override
  String get htmlEditTableTitle => 'Tabelle bearbeiten';

  @override
  String get htmlEditTextTitle => 'Text bearbeiten';

  @override
  String get htmlExportAnyway => 'Trotzdem exportieren';

  @override
  String get htmlInsertBlock => 'Block einfügen';

  @override
  String get htmlKindLabel => 'Art';

  @override
  String get htmlLegalHint =>
      'Formulierungshilfe dieser App — keine Rechtsberatung. Fristen und Formvorgaben ergeben sich aus Vertrag und Gesetz.';

  @override
  String get htmlListHint => 'Ein Punkt pro Zeile';

  @override
  String htmlLoadFailed(String error) {
    return 'Die Vorlage konnte nicht geladen werden.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDF exportieren (SAF)';

  @override
  String get htmlMenuPortfolio => 'Bewerbungsmappe bauen';

  @override
  String get htmlMenuPreview => 'PDF-Vorschau';

  @override
  String get htmlMenuShare => 'PDF teilen';

  @override
  String get htmlMenuVault => 'PDF im Tresor speichern';

  @override
  String get htmlModeDesign => 'Design & S/W';

  @override
  String get htmlModeDirect => 'Direkt';

  @override
  String get htmlModeForm => 'Formular';

  @override
  String get htmlMoveDown => 'Nach unten';

  @override
  String get htmlMoveUp => 'Nach oben';

  @override
  String get htmlNewHeading => 'Neue Überschrift';

  @override
  String get htmlNewParagraph => 'Neuer Absatz';

  @override
  String get htmlNoRows => 'Noch keine Zeilen.';

  @override
  String get htmlNoSignatureHint =>
      'Keine gespeicherte Signatur — es wird eine Linie gedruckt. Signaturen verwaltest du im Tresor.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Diese Vorlage wurde seit dem letzten Speichern dieses Entwurfs geändert$versions. Dein Entwurf bleibt unverändert — neue oder geänderte Felder der Vorlage sind hier möglicherweise nicht sichtbar. Speichern setzt diesen Hinweis zurück.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (Entwurf: Version $draftVersion, Vorlage: Version $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Datum wählen';

  @override
  String get htmlPortfolioBuildTitle => 'Bewerbungsmappe bauen';

  @override
  String get htmlPortfolioBuilding => 'Wird erstellt …';

  @override
  String get htmlPortfolioCertificates => 'Zeugnisse aus dem Tresor';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Anschreiben (Entwurf)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Deckblatt (Entwurf)';

  @override
  String get htmlPortfolioCreate => 'Mappe erstellen';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Die Mappe liegt im Tresor ($pagesString Seiten):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Bewerbungsmappe erstellt';

  @override
  String get htmlPortfolioImage => 'Bild';

  @override
  String get htmlPortfolioIntro =>
      'Reihenfolge: Deckblatt, Anschreiben, dieser Lebenslauf, dann die Zeugnisse. Zeugnisse werden als PDF-Seiten (Text bleibt erhalten) oder als Bildseiten übernommen — andere Formate (z. B. DOCX) lassen sich nicht einbetten und stehen nicht zur Auswahl.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Die Auswahl konnte nicht geladen werden.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Keine PDF- oder Bild-Dokumente im Tresor.';

  @override
  String get htmlPortfolioNone => '— keins —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString Seiten',
      one: '• $label — 1 Seite',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNicht übernommen:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Die Vorlage „$id“ fehlt.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Bewerbungsmappe — $title';
  }

  @override
  String get htmlRegenerate => 'Neu erzeugen';

  @override
  String get htmlRow => 'Zeile';

  @override
  String get htmlSaveDraftTooltip => 'Entwurf speichern';

  @override
  String get htmlSignatureHint =>
      'Gespeicherte Signatur wählen oder Linie drucken.';

  @override
  String get htmlSignatureLineOption => 'Linie (ohne Signaturbild)';

  @override
  String get htmlStayHere => 'Hier bleiben';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Kopf: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Die Vorlage wurde nicht gefunden.';

  @override
  String get htmlTemplateTitle => 'Vorlage';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Die Vorlage „$id“ ist nicht mehr verfügbar.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Hinweise zur Vorlage: $warnings';
  }

  @override
  String get htmlTextLabel => 'Text';

  @override
  String get htmlUnderstood => 'Verstanden';

  @override
  String get htmlVaultSavedText =>
      'Das PDF liegt jetzt im Tresor und kann dort mit den PDF-Werkzeugen weiterbearbeitet werden (zusammenführen, signieren, Seiten verwalten, schwärzen).';

  @override
  String get htmlVaultSavedTitle => 'Im Tresor gespeichert';

  @override
  String get htmlViewInVault => 'Im Tresor ansehen';

  @override
  String get imageApplyCrop => 'Zuschneiden anwenden';

  @override
  String get imageClearStrokes => 'Striche löschen';

  @override
  String get imageCrop => 'Zuschneiden';

  @override
  String get imageDoneSave => 'Fertig — speichern';

  @override
  String get imageDragHint => 'Bereich mit dem Finger oder der Maus aufziehen.';

  @override
  String get imageDraw => 'Zeichnen';

  @override
  String get imageDrawHint =>
      'Mit dem Finger oder der Maus auf dem Bild zeichnen (rot).';

  @override
  String get imageEditTitle => 'Bild bearbeiten';

  @override
  String get imageLoadFailed => 'Bild konnte nicht geladen werden';

  @override
  String get imageNoChanges => 'Keine Änderungen.';

  @override
  String get imageReplace => 'Ersetzen';

  @override
  String get imageReplaced => 'Bild ersetzt.';

  @override
  String get imageRotate => 'Drehen';

  @override
  String get imageSaveAsNew => 'Als neue Datei speichern';

  @override
  String get imageSaveBody =>
      'Als neue Datei speichern legt ein neues Dokument im Tresor an und das Original bleibt unverändert. Ersetzen überschreibt das Original unwiderruflich.';

  @override
  String get imageSaveTitle => 'Bearbeitetes Bild speichern';

  @override
  String get imageSavedAsNew => 'Als neues Dokument gespeichert.';

  @override
  String get imageSaving => 'Speichern …';

  @override
  String get imageStrokeLabel => 'Strich:';

  @override
  String get imageStrokeMedium => 'Mittel';

  @override
  String get imageStrokeThick => 'Dick';

  @override
  String get imageStrokeThin => 'Dünn';

  @override
  String imageTitleEdited(String title) {
    return '$title (bearbeitet)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportiert.';

  @override
  String get inventoryCsvTooltip => 'Als CSV exportieren';

  @override
  String get inventoryExportCancelled => 'Export abgebrochen.';

  @override
  String get inventoryHtmlTooltip =>
      'Als HTML-Vorlage öffnen (Inventar & Checkliste, S/W-Druck)';

  @override
  String inventoryIntro(String title) {
    return 'Inventar von „$title“ mit Schätzwerten — für die Hausrat- oder Umzugsversicherung. Die Werte sind deine Schätzungen, keine Bewertung.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Gegenstände',
      one: '1 Gegenstand',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'lädt …';

  @override
  String get inventoryNoBoxes => 'Keine Kartons vorhanden.';

  @override
  String get inventoryOverview => 'Übersicht';

  @override
  String get inventoryPdfPreview => 'PDF-Vorschau';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventar & Checkliste – $title';
  }

  @override
  String get inventoryTitle => 'Versicherungsinventar';

  @override
  String get keysAdd => 'Schlüssel';

  @override
  String get keysAddTitle => 'Schlüssel hinzufügen';

  @override
  String get keysAllHandedOver =>
      'Alle Schlüssel sind als übergeben markiert — es fehlt keiner zur Nachlieferung.';

  @override
  String keysDeleteMessage(String type) {
    return 'Der Eintrag „$type“ wird gelöscht.';
  }

  @override
  String get keysDeleteTitle => 'Schlüsseleintrag löschen?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Schlüssel-Nachlieferung – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Fehlende (nicht übergebene) Schlüssel als Nachlieferung dokumentieren (HTML-Vorlage, PDF)';

  @override
  String get keysDeliveryTitle => 'Nachlieferung dokumentieren';

  @override
  String get keysEmpty => 'Noch keine Schlüssel erfasst.';

  @override
  String get keysHandedOver => 'übergeben';

  @override
  String get keysHandedOverLabel => 'Übergeben';

  @override
  String get keysLabelLabel => 'Beschriftung';

  @override
  String get keysNoLabel => 'ohne Beschriftung';

  @override
  String get keysNotHandedOver => 'nicht übergeben';

  @override
  String get keysQuantityLabel => 'Anzahl';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Schlüsselquittung – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Vorbefüllte Quittung über die übergebenen Schlüssel (HTML-Vorlage, PDF)';

  @override
  String get keysReceiptTitle => 'Schlüsselquittung erstellen';

  @override
  String get keysTitle => 'Schlüsselverzeichnis';

  @override
  String get keysTypeLabel => 'Schlüsseltyp';

  @override
  String get labelsDecreaseStartTooltip => 'Startposition verringern';

  @override
  String get labelsIncreaseStartTooltip => 'Startposition erhöhen';

  @override
  String get labelsLayoutCompact => 'Kompakt (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Layout:';

  @override
  String get labelsLayoutLarge => 'Groß (2 × 4)';

  @override
  String get labelsLayoutList => 'Liste A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Etiketten am Anfang des ersten Bogens bleiben frei.',
      one: '1 Etikett am Anfang des ersten Bogens bleibt frei.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Restbogen: Druck beginnt ab Etikett';

  @override
  String get labelsListLayoutNote =>
      'Im Listen-Layout gibt es keine festen Etikettenplätze — die Startposition wird dort nicht angewendet.';

  @override
  String get labelsNewSheetNote =>
      'Neuer Bogen: Druck beginnt beim ersten Etikett.';

  @override
  String get labelsNoneUnprinted =>
      'Keine ungedruckten Etiketten. Schalter aus, um alle Etiketten erneut zu drucken.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString von $totalString Kartons auf dem Bogen';
  }

  @override
  String get labelsOnlyUnprinted => 'Nur noch nicht gedruckte Etiketten';

  @override
  String get labelsShareButton => 'Teilen';

  @override
  String get labelsShareSubject => 'QR-Etiketten';

  @override
  String get labelsSheetSaved => 'Etikettenbogen gespeichert.';

  @override
  String get labelsSheetShared => 'Etikettenbogen wurde geteilt.';

  @override
  String get labelsTitle => 'QR-Etikettenbogen';

  @override
  String get landlordAddressLabel => 'Anschrift der Wohnung *';

  @override
  String landlordDocTitle(String address) {
    return 'Wohnungsgeberbestätigung $address';
  }

  @override
  String get landlordFillAll =>
      'Bitte alle Angaben ausfüllen — die Vorschau erscheint dann hier.';

  @override
  String get landlordLandlordLabel => 'Wohnungsgeber / Vermieter/in *';

  @override
  String get landlordMoveInDateLabel => 'Datum des Einzugs';

  @override
  String get landlordSaveToVault => 'Im Tresor speichern';

  @override
  String get landlordSavedToVault => 'PDF im Tresor gespeichert.';

  @override
  String get landlordSaving => 'Wird gespeichert …';

  @override
  String get landlordTenantLabel => 'Einziehende Person (Mieter/in) *';

  @override
  String get ledgerAdd => 'Eintrag';

  @override
  String get ledgerAmountLabel => 'Betrag';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Datum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Der Eintrag „$title“ wird gelöscht.';
  }

  @override
  String get ledgerDeleteTitle => 'Eintrag löschen?';

  @override
  String get ledgerDeposit => 'Kaution';

  @override
  String get ledgerEmpty =>
      'Keine Einträge. Kaution und Mietzahlungen hier festhalten — sie erscheinen im Übergabeprotokoll.';

  @override
  String get ledgerEntryTitle => 'Ledger-Eintrag';

  @override
  String get ledgerExpense => 'Ausgabe';

  @override
  String get ledgerIncoming => 'Eingang';

  @override
  String get ledgerInvalidAmount => 'Bitte gültigen Betrag eingeben.';

  @override
  String get ledgerLocalNote =>
      'Rein lokales Kassenbuch für Kaution und Miete. Es findet keine Zahlung statt und es wird keine IBAN benötigt.';

  @override
  String get ledgerNoteLabel => 'Notiz';

  @override
  String get ledgerRent => 'Miete';

  @override
  String get ledgerTitleLabel => 'Bezeichnung *';

  @override
  String get legalBackupText =>
      'Backups sind mit AES-256-GCM verschlüsselt; der Schlüssel wird per PBKDF2 (210.000 Iterationen) aus deinem Passwort abgeleitet. Es gibt keine Passwort-Wiederherstellung: Passwort verloren = Backup verloren.';

  @override
  String get legalBackupTitle => 'Backup und Passwort';

  @override
  String get legalDeadlinesText =>
      'Alle Fristen (z. B. Ummeldung beim Bürgeramt, Kündigungsfristen, Nachsendeauftrag) sind unverbindliche Orientierungswerte. Gesetzliche Fristen können je nach Ort, Vertrag und Einzelfall abweichen — örtlich und im Vertrag prüfen. Die App bietet keine Rechtsberatung.';

  @override
  String get legalDeadlinesTitle =>
      'Fristen in Checkliste, Dokumenten und Abos';

  @override
  String get legalDepositRentText =>
      'Das Kautions- und Mietbuch ist eine rein private, lokale Aufzeichnung. Es findet keine Zahlung über die App statt, es wird keine IBAN benötigt und kein Zahlungsdienst eingebunden.';

  @override
  String get legalDepositRentTitle => 'Kaution und Miete';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKurzform (auf jeder Protokoll-PDF): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Übergabeprotokoll und Unterschriften';

  @override
  String get legalHashChainText =>
      'Jedes unterschriebene Protokoll enthält eine SHA-256-Hashkette. Sie macht nachträgliche Änderungen an den erfassten Daten erkennbar (Prüfung in der App möglich). Sie verhindert Änderungen nicht und ersetzt keine notariellen oder behördlichen Verfahren.';

  @override
  String get legalHashChainTitle => 'Hashkette';

  @override
  String get legalInventoryText =>
      'Die im Inventar erfassten Werte sind Schätzwerte des Nutzers. Sie sind keine Bewertung und keine Zusage einer Versicherung.';

  @override
  String get legalInventoryTitle => 'Versicherungsinventar und Schätzwerte';

  @override
  String get legalPrivacyText =>
      'UmzugTresor erhebt keine Daten, betreibt keine Server, bindet keine Drittanbieter-SDKs ein und hat keine Berechtigung für Internet oder Netzwerkstatus. Alle Daten bleiben lokal auf dem Gerät. Exporte erfolgen nur, wenn du sie aktiv über den Systemdialog speicherst oder teilst. Die vollständige Datenschutzerklärung liegt dem Projekt unter docs/privacy-policy.html bei.';

  @override
  String get legalPrivacyTitle => 'Datenschutz';

  @override
  String get legalRedactionText =>
      'Die Schwärzung arbeitet auf Rasterbasis: Die Seite wird als Bild gerendert, die gewählten Bereiche werden als Pixel geschwärzt, und das Ergebnis ist ein neues PDF ohne Textlayer. Der geschwärzte Inhalt ist im Ergebnis nicht enthalten. Das Original bleibt unverändert auf dem Gerät — prüfe vor dem Weitergeben immer das Ergebnis und gib nie versehentlich das Original weiter.';

  @override
  String get legalRedactionTitle => 'PDF-Schwärzung';

  @override
  String get legalRemindersText =>
      'Erinnerungen werden lokal mit ungenauen Alarmen geplant (gegen 09:00 Uhr). Je nach Gerätehersteller und Akku-Optimierung können sie verspätet eintreffen. Für kritische Fristen zusätzlich einen eigenen Wecker stellen.';

  @override
  String get legalRemindersTitle => 'Erinnerungen';

  @override
  String get legalTitle => 'Rechtliches & Hinweise';

  @override
  String get metersAdd => 'Zähler';

  @override
  String get metersAddTitle => 'Zählerstand hinzufügen';

  @override
  String get metersCheckTitle => 'Zählerstand prüfen';

  @override
  String get metersConfirmValue => 'Wert stimmt — speichern';

  @override
  String get metersCourseEmpty =>
      'Noch keine Zählerstände in den Übergaben dieser Wohnung.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Startwert';

  @override
  String get metersCourseTitle => 'Zähler-Verlauf';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Gesamt $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Neuer Stand *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Der neue Stand ($current) ist NIEDRIGER als der alte Stand ($previous). Das ist ungewöhnlich und kann auf einen Ablese- oder Eingabefehler hindeuten.\n\nNur speichern, wenn der Wert wirklich stimmt (z. B. Zählertausch). Die bestätigte Warnung wird im Protokoll ausgewiesen.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Der Zählerstand für $type wird gelöscht.';
  }

  @override
  String get metersDeleteTitle => 'Zählerstand löschen?';

  @override
  String get metersEditTitle => 'Zählerstand bearbeiten';

  @override
  String get metersEmpty => 'Noch keine Zählerstände erfasst.';

  @override
  String get metersInvalidReading =>
      'Bitte einen gültigen neuen Zählerstand eingeben.';

  @override
  String get metersNoPhoto => 'Kein Foto';

  @override
  String get metersNumberLabel => 'Zählernummer';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Alt: $old · Neu: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Foto';

  @override
  String get metersPhotoPresent => 'Foto vorhanden';

  @override
  String get metersPreviousLabel => 'Alter Stand (optional)';

  @override
  String get metersTitle => 'Zählerstände';

  @override
  String get metersTypeElectricity => 'Strom';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Heizung';

  @override
  String get metersTypeLabel => 'Zählerart';

  @override
  String get metersTypeOther => 'Sonstiger';

  @override
  String get metersTypeWaterCold => 'Kaltwasser';

  @override
  String get metersTypeWaterWarm => 'Warmwasser';

  @override
  String get metersUnitLabel => 'Einheit';

  @override
  String get metersWarningLine => '⚠ Warnung wurde bestätigt';

  @override
  String get moneyEnterAmount => 'Bitte Betrag eingeben';

  @override
  String get moneyInvalidAmount => 'Kein gültiger Betrag (z. B. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Betrag darf nicht negativ sein';

  @override
  String get moreAboutText =>
      'Offline-first · kein Konto · keine Werbung · kein Tracking. Alle Daten bleiben auf diesem Gerät; Internet nutzt die App nur für die Update-Prüfung.';

  @override
  String get moreBackupSubtitle =>
      'Verschlüsseltes .utvault-Backup erstellen oder einspielen';

  @override
  String get moreLegalSubtitle => 'Haftungshinweise, Fristen, Datenschutz';

  @override
  String get moreSearchSubtitle => 'Alle Module durchsuchen (lokal, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Design, Erinnerungen, Foto-Import';

  @override
  String get moreStorageSubtitle =>
      'Speicherverbrauch und Dateiprüfung ansehen';

  @override
  String get moreTemplatesSubtitle =>
      'Lebenslauf, Kündigungen, Rechnung und mehr — Design wählen, ausfüllen, als PDF speichern';

  @override
  String get moreTemplatesTitle => 'Vorlagen & Lebenslauf';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nBetrag: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Ändern';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Der Vorgang „$title“ wird mit seinen Foto-Einträgen endgültig gelöscht.';
  }

  @override
  String get moveCaseDeleteTitle => 'Vorgang löschen?';

  @override
  String get moveCaseDeleteTooltip => 'Vorgang löschen';

  @override
  String get moveCaseFallbackTitle => 'Vorgang';

  @override
  String get moveCaseLinkReceiptHint =>
      'Optional: Rechnung/Kaufbeleg verknüpfen';

  @override
  String get moveCaseNoLink => 'Keine Verknüpfung';

  @override
  String get moveCaseNoReceiptLinked => 'Kein Beleg verknüpft';

  @override
  String get moveCaseNotFound => 'Vorgang nicht gefunden.';

  @override
  String get moveCasePhotoImportFailed => 'Foto konnte nicht importiert werden';

  @override
  String get moveCasePhotoRemoveTooltip => 'Foto entfernen';

  @override
  String get moveCasePhotosLoadFailed => 'Fotos konnten nicht geladen werden';

  @override
  String get moveCasePickReceiptTitle => 'Beleg wählen';

  @override
  String get moveCaseSectionPhotos => 'Fotos';

  @override
  String get moveCaseSectionReceipt => 'Kaufbeleg aus dem Tresor';

  @override
  String get moveCaseStatusClosed => 'abgeschlossen';

  @override
  String get moveCaseStatusInProgress => 'in Bearbeitung';

  @override
  String get moveCaseStatusOpen => 'offen';

  @override
  String get moveCaseStatusResolved => 'erledigt';

  @override
  String get moveCaseTypeDamage => 'Schaden';

  @override
  String get moveCaseTypeReturn => 'Retoure';

  @override
  String get moveCaseVaultError => 'Tresor konnte nicht geladen werden.';

  @override
  String get moveCaseVaultLoading => 'Tresor wird geladen …';

  @override
  String get moveCasesAddLabel => 'Vorgang';

  @override
  String get moveCasesCreate => 'Anlegen';

  @override
  String get moveCasesCreateTitle => 'Vorgang anlegen';

  @override
  String get moveCasesEmpty =>
      'Noch keine Vorgänge. Retouren und Schäden hier festhalten — mit Fotos und Kaufbeleg aus dem Tresor.';

  @override
  String get moveCasesFieldAmount => 'Betrag (optional)';

  @override
  String get moveCasesFieldDescription => 'Beschreibung';

  @override
  String get moveCasesFieldTitle => 'Titel *';

  @override
  String get moveCasesTitle => 'Retouren & Schäden';

  @override
  String get moveDetailBoxesSubtitle =>
      'Kartons anlegen, Gegenstände erfassen, Status pflegen';

  @override
  String get moveDetailBoxesTitle => 'Kartons';

  @override
  String get moveDetailCasesSubtitle =>
      'Vorgänge mit Fotos, Status und Kaufbeleg aus dem Tresor';

  @override
  String get moveDetailChecklistSubtitle =>
      'Deutsche Umzugscheckliste mit Fristen zum Umzugstag';

  @override
  String get moveDetailCostsSubtitle =>
      'Umzugskosten mit Budget-Fortschrittsbalken und Belegen';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Der Umzug „$title“ wird mit allen Kartons, Gegenständen, Checklistenpunkten und Kosten endgültig gelöscht.';
  }

  @override
  String get moveDetailDeleteTitle => 'Umzug löschen?';

  @override
  String get moveDetailFindSubtitle =>
      'Gegenstand suchen — Standort, Zielraum und Status auf einen Blick';

  @override
  String get moveDetailFindTitle => 'Wo ist …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Von: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Inventar mit Schätzwerten als PDF exportieren';

  @override
  String get moveDetailLabelsSubtitle =>
      'A4-Bogen mit Schneidemarkierungen als PDF';

  @override
  String get moveDetailMovingDayOpen => 'Umzugstag offen';

  @override
  String get moveDetailScanSubtitle =>
      'Etikett scannen — der Karton öffnet sich direkt (offline)';

  @override
  String get moveDetailTitle => 'Umzug';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Karton $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontage: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Türbreite $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Suchbegriff eingeben — gesucht wird in Kartons, Gegenständen und ihren Notizen (auch Türbreite, Treppenhaus und Demontage). Alles offline.';

  @override
  String get moveFindFieldLabel => 'Gegenstand, Raum oder Notiz suchen';

  @override
  String get moveFindHintExample => 'z. B. Bohrmaschine, Küche, Treppenhaus';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Standort: ';

  @override
  String get moveFindNoRoom => 'kein Zielraum';

  @override
  String moveFindNotFound(String query) {
    return 'Nichts gefunden für „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Zielraum $room';
  }

  @override
  String get moveFindSearchFailed =>
      'Die Suche konnte nicht ausgeführt werden.';

  @override
  String moveFindStairs(String note) {
    return '\nTreppenhaus/Zugang: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Wo ist …?';

  @override
  String get moveFormBudgetLabel => 'Budget (optional)';

  @override
  String get moveFormChecklistNote =>
      'Beim Anlegen wird die deutsche Umzugscheckliste mit relativen Fristen zum Umzugstag automatisch erstellt.';

  @override
  String get moveFormEditTitle => 'Umzug bearbeiten';

  @override
  String get moveFormInvalidAmount => 'Kein gültiger Betrag';

  @override
  String get moveFormMovingDayLabel => 'Umzugstag';

  @override
  String get moveFormMovingDayUnset =>
      'Noch nicht festgelegt (Checklisten-Fristen brauchen ihn)';

  @override
  String get moveFormNewAddress => 'Neue Adresse';

  @override
  String get moveFormNewTitle => 'Neuer Umzug';

  @override
  String get moveFormOldAddress => 'Alte Adresse';

  @override
  String get moveFormSaving => 'Speichern …';

  @override
  String get moveFormTitleLabel => 'Titel *';

  @override
  String get moveFormTitleRequired => 'Bitte Titel eingeben';

  @override
  String get moveListAddLabel => 'Umzug';

  @override
  String get moveListEmpty =>
      'Noch kein Umzug.\nLege einen Umzug an — die deutsche Umzugscheckliste wird automatisch mit Fristen angelegt.';

  @override
  String get moveListTitle => 'Umzüge';

  @override
  String moveListToAddress(String address) {
    return 'Nach: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Umzugstag: $date';
  }

  @override
  String get moveMovingDayOpen => 'Umzugstag noch offen';

  @override
  String get moveNotFound => 'Umzug nicht gefunden.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Aktiv';

  @override
  String get moveStatusArchived => 'Archiviert';

  @override
  String get moveStatusDone => 'Abgeschlossen';

  @override
  String get moveStatusPlanning => 'In Planung';

  @override
  String get navHandover => 'Übergabe';

  @override
  String get navMore => 'Mehr';

  @override
  String get navMove => 'Umzug';

  @override
  String get navStart => 'Start';

  @override
  String get navVault => 'Tresor';

  @override
  String get notifyChannelDescription =>
      'Erinnerungen an Kündigungs- und Ablauffristen (lokal, ohne Server).';

  @override
  String get notifyChannelName => 'Fristen-Erinnerungen';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Frist: $title';
  }

  @override
  String get notifyDepositBody =>
      'Die selbst gesetzte Frist für die Kaution-Rückzahlung ist erreicht — Stand prüfen.';

  @override
  String get notifyDepositTitle => 'Kaution: Rückzahlung fällig';

  @override
  String get notifyExpiryBody =>
      'Vertrag/Dokument läuft bald aus — jetzt prüfen.';

  @override
  String get notifyGuaranteeBody =>
      'Das von dir eingetragene Gewährleistungsende rückt näher — eigene Angabe, keine Rechtsberatung.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Gewährleistung (eigene Angabe) endet: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Der letzte Kündigungstag rückt näher — jetzt prüfen.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Kündigung spätestens: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Die selbst gesetzte Frist für die Nebenkostenabrechnung ist erreicht — Stand prüfen.';

  @override
  String get notifyUtilitiesTitle => 'Nebenkostenabrechnung: Frist';

  @override
  String get notifyWarrantyBody =>
      'Die eingetragene Garantie endet bald — jetzt prüfen.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garantie läuft aus: $title';
  }

  @override
  String get offlineNote =>
      'Alles bleibt auf deinem Gerät — Internet nur für die Update-Prüfung, kein Konto, keine Werbung.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String offsetMonths(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String offsetWeeks(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor braucht kein Konto und keine Cloud. Alle Funktionen laufen auf diesem Gerät und alle Daten bleiben hier. Das Internet nutzt die App nur für die Update-Prüfung — eine kleine Versionsdatei, ohne dass Daten dein Gerät verlassen.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Übergabeprotokolle mit Hashkette und Unterschriften, Kartons mit QR-Etiketten und Scanner, Checkliste mit Fristen — plus Tresor für Dokumente, Abos und die Notfallkarte.';

  @override
  String get onboardingPage2Title => 'Übergabe, Umzug, Tresor';

  @override
  String get onboardingPage3Text =>
      'Weil nichts in einer Cloud liegt, sicherst du deine Daten selbst: als verschlüsselte .utvault-Datei mit deinem Passwort. Passwort verloren = Backup verloren. Erstelle regelmäßig ein Backup unter „Mehr → Backup“.';

  @override
  String get onboardingPage3Title => 'Backup ist deine Aufgabe';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingStart => 'Loslegen';

  @override
  String get onboardingWelcome => 'Willkommen';

  @override
  String get pdfApply => 'Übernehmen';

  @override
  String get pdfBackgroundLabel => 'Hintergrund:';

  @override
  String get pdfBold => 'Fett';

  @override
  String get pdfColorBlack => 'Schwarz';

  @override
  String get pdfColorBlue => 'Blau';

  @override
  String get pdfColorChoose => 'Farbe wählen';

  @override
  String get pdfColorFieldLabel => 'Farbe';

  @override
  String get pdfColorGreen => 'Grün';

  @override
  String get pdfColorGrey => 'Grau';

  @override
  String get pdfColorLabel => 'Farbe:';

  @override
  String get pdfColorPicker => 'Farbwähler';

  @override
  String get pdfColorRed => 'Rot';

  @override
  String get pdfColorSampled => 'Farbe aus der Seite übernommen.';

  @override
  String get pdfColorWhite => 'Weiß';

  @override
  String get pdfColorYellow => 'Gelb';

  @override
  String get pdfContinueToPlacement => 'Weiter zur Platzierung';

  @override
  String get pdfCoverApplied =>
      'Bereich abgedeckt (neue Arbeitsdatei). Jetzt kann Text oder ein Bild an dieser Stelle platziert oder das Ergebnis exportiert werden.';

  @override
  String get pdfCoverArea => 'Bereich abdecken';

  @override
  String get pdfCoverFailed => 'Abdecken fehlgeschlagen';

  @override
  String get pdfCoverImageHere => 'Bild hier platzieren';

  @override
  String get pdfCoverInfoBody =>
      'Das Rechteck wird farbig übermalt. Der Inhalt darunter bleibt in der Datei enthalten und kopierbar — zum endgültigen Entfernen bitte „Echt schwärzen\" nutzen.';

  @override
  String get pdfCoverInfoTitle => 'Nur visuell abdecken';

  @override
  String get pdfCoverPhotoHint =>
      'Hinweis: Über Fotos oder Mustern kann die Abdeckung sichtbar sein. Für solche Stellen ist „Schwärzen\" die sauberere Wahl.';

  @override
  String get pdfCoverPlaceTextTitle => 'Text an dieser Stelle platzieren';

  @override
  String get pdfCoverTextHere => 'Text hier platzieren';

  @override
  String get pdfDragAreaHint =>
      'Bereich mit dem Finger oder der Maus aufziehen:';

  @override
  String get pdfDuplicate => 'Duplizieren';

  @override
  String get pdfEditAddTextBlock => 'Textblock hinzufügen';

  @override
  String get pdfEditAllHidden => 'Alle Elemente sind ausgeblendet.';

  @override
  String get pdfEditApplyElements => 'Elemente auf die Seite schreiben';

  @override
  String get pdfEditApplyFailed => 'Anwenden fehlgeschlagen';

  @override
  String get pdfEditElementsHeading => 'Elemente (Zeichenreihenfolge):';

  @override
  String get pdfEditElementsMode => 'Elemente';

  @override
  String pdfEditElementsWritten(int count, int page) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Elemente',
      one: '1 Element',
    );
    return '$_temp0 auf Seite $pageString geschrieben (neue Datei).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Die Schrift wird so ähnlich wie möglich nachgebildet. Die Originalschrift ist in der Datei nur teilweise enthalten und kann nicht exakt wiederverwendet werden.';

  @override
  String get pdfEditInfoBody =>
      '„Zeile bearbeiten\": Textzeile antippen und visuell ersetzen — der ursprüngliche Text bleibt in der Datei enthalten und kann weiterhin gefunden und kopiert werden; endgültiges Entfernen geht nur über „Schwärzen\". „Elemente\": neuen Text, Bilder und Signaturen auf die Seite legen. Die Unterschrift wird als Bild eingefügt — keine digitale (kryptografische) Signatur.';

  @override
  String get pdfEditInfoTitle => 'Zwei Wege auf einer Seite';

  @override
  String get pdfEditLineMode => 'Zeile bearbeiten';

  @override
  String get pdfEditLineReplaced =>
      'Zeile ersetzt (neue Datei). Der ursprüngliche Text bleibt in der Datei enthalten und kopierbar.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Textzeilen erkannt — tippe eine Zeile an.',
      one: '1 Textzeile erkannt — tippe eine Zeile an.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Längerer Ersatztext wird nicht automatisch umgebrochen wie in Word. Prüfe nach dem Ersetzen, ob alles auf die Seite passt.';

  @override
  String get pdfEditNewLineText => 'Neuer Zeilentext';

  @override
  String get pdfEditNoLineHere => 'Keine Textzeile an dieser Stelle.';

  @override
  String get pdfEditNoTextLayer =>
      'Diese Seite hat keinen Textlayer (Scan) — Zeilen-Bearbeitung ist nicht möglich, Elemente schon.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → neu gezeichnet als $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Seite konnte nicht geladen werden';

  @override
  String get pdfEditReplaceAction => 'Ersetzen';

  @override
  String get pdfEditReplaceLineTitle => 'Zeile ersetzen (visuell)';

  @override
  String get pdfEditShowLines => 'Erkannte Zeilen einblenden';

  @override
  String get pdfEditTitle => 'Seite bearbeiten';

  @override
  String get pdfEditToggleVisibility => 'Ein-/Ausblenden';

  @override
  String get pdfEditUnknownFont => 'unbekannte Schrift';

  @override
  String get pdfEnterText => 'Bitte einen Text eingeben.';

  @override
  String get pdfExportCancelled => 'Export abgebrochen.';

  @override
  String get pdfExportCancelledShort => 'Abgebrochen.';

  @override
  String get pdfExportCurrent => 'Aktuellen Stand exportieren';

  @override
  String get pdfExportCurrentSaved => 'Aktueller Stand gespeichert.';

  @override
  String get pdfExportCurrentShared => 'Aktueller Stand wurde geteilt.';

  @override
  String get pdfExportFileSaved => 'Datei gespeichert.';

  @override
  String get pdfExportFileShared => 'Datei wurde geteilt.';

  @override
  String get pdfExportNewPdfSaved => 'Neues PDF gespeichert.';

  @override
  String get pdfExportNewPdfShared => 'Neues PDF wurde geteilt.';

  @override
  String get pdfExportPdfSaved => 'PDF gespeichert.';

  @override
  String get pdfExportPdfShared => 'PDF wurde geteilt.';

  @override
  String get pdfExportRedactedSaved => 'Geschwärztes PDF gespeichert.';

  @override
  String get pdfExportRedactedShared => 'Geschwärztes PDF wurde geteilt.';

  @override
  String get pdfExportResult => 'Ergebnis exportieren';

  @override
  String get pdfExportResultInAppFolder =>
      'Ergebnis liegt im App-Ordner (Export abgebrochen).';

  @override
  String get pdfExportStampedSaved => 'Gestempeltes PDF gespeichert.';

  @override
  String get pdfExportStampedShared => 'Gestempeltes PDF wurde geteilt.';

  @override
  String get pdfEyedropper => 'Pipette';

  @override
  String get pdfImage => 'Bild';

  @override
  String get pdfItalic => 'Kursiv';

  @override
  String get pdfLine => 'Linie';

  @override
  String get pdfLoadFailed => 'PDF konnte nicht gelesen werden';

  @override
  String get pdfLock => 'Sperren';

  @override
  String get pdfMoveDown => 'Nach unten';

  @override
  String get pdfMoveUp => 'Nach oben';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Seite $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Annotationen';

  @override
  String get pdfObjectsEmptyBody =>
      'Dieses PDF enthält keine Annotationen und keine Formularfelder.';

  @override
  String get pdfObjectsEmptyTitle => 'Keine Objekte vorhanden';

  @override
  String get pdfObjectsFormFields => 'Formularfelder';

  @override
  String get pdfObjectsInfoBody =>
      'Entfernte Objekte sind im Ergebnis wirklich weg (kein Übermalen). Formularfelder erscheinen nicht zusätzlich als Annotationen — ihre Widget-Annotation wird mit dem Feld entfernt.';

  @override
  String get pdfObjectsInfoTitle => 'Annotationen und Formularfelder';

  @override
  String get pdfObjectsLoadFailed => 'Objekte konnten nicht gelesen werden';

  @override
  String get pdfObjectsRemoveConfirm => 'Entfernen';

  @override
  String get pdfObjectsRemoveFailed => 'Entfernen fehlgeschlagen';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString Objekte werden aus einer neuen Arbeitskopie entfernt. Das Original bleibt unverändert.',
      one:
          '1 Objekt wird aus einer neuen Arbeitskopie entfernt. Das Original bleibt unverändert.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Auswahl entfernen ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Objekte entfernen?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString Objekte entfernt (neue Arbeitsdatei). Exportiere das Ergebnis, wenn alles passt.',
      one:
          '1 Objekt entfernt (neue Arbeitsdatei). Exportiere das Ergebnis, wenn alles passt.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Objekte entfernen';

  @override
  String get pdfObjectsUnnamed => '(ohne Name)';

  @override
  String get pdfPageColon => 'Seite:';

  @override
  String get pdfPageLoadFailed => 'Seite konnte nicht gerendert werden';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Seite $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Reihenfolge anwenden';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString Seiten werden aus der Arbeitskopie entfernt (Original bleibt unverändert).',
      one:
          '1 Seite wird aus der Arbeitskopie entfernt (Original bleibt unverändert).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Auswahl löschen';

  @override
  String get pdfPagesDeleteTitle => 'Seiten löschen?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Seiten gelöscht.',
      one: '1 Seite gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Seiten löschen, sortieren, rotieren und teilen arbeitet strukturell — der Text der Seiten bleibt Text. Bestehenden Text ändern geht nicht. Das Original bleibt unverändert; exportiere am Ende das Ergebnis.';

  @override
  String get pdfPagesInfoTitle => 'Text bleibt erhalten';

  @override
  String get pdfPagesOrderApplied => 'Neue Reihenfolge übernommen.';

  @override
  String get pdfPagesRotateFirst => 'Rotieren (erste Auswahl)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Seite $pageString um 90° gedreht.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Seiten ausgewählt.',
      one: '1 Seite ausgewählt.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Teilen an Auswahl';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Bereich Seite $startString–$endString als eigene Datei gespeichert.';
  }

  @override
  String get pdfPagesSplitShared => 'Bereich wurde geteilt.';

  @override
  String get pdfPagesTapToSelect => 'Seiten antippen zum Auswählen.';

  @override
  String get pdfPagesTitle => 'Seiten verwalten';

  @override
  String get pdfPick => 'PDF auswählen';

  @override
  String pdfPickOther(String name) {
    return 'Andere PDF auswählen ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Bild platzieren';

  @override
  String get pdfPlaceTextTitle => 'Text platzieren';

  @override
  String get pdfPlacementApply => 'Platzieren und als neues PDF exportieren';

  @override
  String get pdfPlacementFailed => 'Platzieren fehlgeschlagen';

  @override
  String get pdfPlacementHint =>
      'Element mit dem Finger ziehen, am Eckgriff unten rechts skalieren. Das Original bleibt unverändert — das Ergebnis ist eine neue Datei.';

  @override
  String get pdfPlacementUnknownElement => 'Unbekanntes Element.';

  @override
  String pdfPositionWidth(int width, int x, int y) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);
    final intl.NumberFormat xNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String xString = xNumberFormat.format(x);
    final intl.NumberFormat yNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String yString = yNumberFormat.format(y);

    return 'Position: $xString × $yString pt · Breite: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Rechteck farbig abdecken, danach Text/Bild platzieren';

  @override
  String get pdfProCreatePdf => 'PDF erstellen';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Leere Seiten komponieren (Text, Bild, Formen) und im Tresor speichern';

  @override
  String get pdfProCurrentDate => 'Aktuelles Datum';

  @override
  String get pdfProEnterStampText => 'Bitte zuerst einen Stempeltext eingeben.';

  @override
  String get pdfProFavorites => 'Favoriten';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Stempel-Favoriten konnten nicht geladen werden';

  @override
  String get pdfProInfoBody =>
      'PDF Pro arbeitet strukturell: Vorhandener Text bleibt erhalten und kopierbar. Ehrliche Grenze: Bestehenden Text kann man nur visuell ersetzen (abdecken und neu schreiben) — der Originaltext bleibt dabei in der Datei enthalten; endgültiges Entfernen geht nur über die Raster-Schwärzung. Das Original bleibt immer unverändert.';

  @override
  String get pdfProInfoTitle => 'Echtes Editieren mit Textlayer';

  @override
  String get pdfProManagePagesSubtitle =>
      'Löschen, umsortieren, rotieren, teilen — mit Vorschau';

  @override
  String get pdfProManageSignatures => 'Gespeicherte Signaturen verwalten';

  @override
  String get pdfProManageSignaturesSubtitle => 'Anlegen, ansehen, löschen';

  @override
  String get pdfProObjectsSubtitle =>
      'Annotationen und Formularfelder auflisten und löschen';

  @override
  String get pdfProPageEditor => 'Seite bearbeiten (Editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Zeile antippen und ersetzen — oder Text, Bilder und Signaturen auf die Seite legen';

  @override
  String get pdfProPageNumbers => 'Seitenzahlen („Seite X von Y\")';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Seiten',
      one: '1 Seite',
    );
    return 'Andere PDF auswählen ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Foto oder Bild aus einer Datei';

  @override
  String get pdfProPlaceSignature => 'Gespeicherte Signatur platzieren';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Wiederverwendbare Signatur einfügen';

  @override
  String get pdfProPlaceStamp => 'Stempel platzieren';

  @override
  String get pdfProPlaceStampSubtitle => 'Text in Rahmen, rot oder grau';

  @override
  String get pdfProPlaceTextSubtitle => 'Freier Text mit Größe und Farbe';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Text suchen, abdecken und neu schreiben — Originaltext bleibt in der Datei enthalten';

  @override
  String get pdfProSaveFavorite => 'Als Favorit speichern';

  @override
  String get pdfProStampAction => 'Stempeln';

  @override
  String get pdfProStampAllTitle => 'Auf alle Seiten stempeln';

  @override
  String get pdfProStampPages => 'Seitenzahlen / Datum stempeln';

  @override
  String get pdfProStampPagesSubtitle => 'Auf alle Seiten, unten mittig';

  @override
  String get pdfRectangle => 'Rechteck';

  @override
  String get pdfReplaceAnyway => 'Trotzdem ersetzen';

  @override
  String get pdfReplaceApplyExport => 'Ersetzen und als neues PDF exportieren';

  @override
  String get pdfReplaceBgSampled =>
      'Hintergrundfarbe aus der Seite übernommen.';

  @override
  String get pdfReplaceCaseSensitive => 'Groß-/Kleinschreibung beachten';

  @override
  String get pdfReplaceEnterQuery => 'Bitte einen Suchtext eingeben.';

  @override
  String get pdfReplaceEnterReplacement => 'Bitte einen Ersatztext eingeben.';

  @override
  String get pdfReplaceFailed => 'Ersetzen fehlgeschlagen';

  @override
  String get pdfReplaceFontNote =>
      'Die Schrift wird so ähnlich wie möglich nachgebildet. Die Originalschrift ist in der Datei nur teilweise enthalten und kann nicht exakt wiederverwendet werden. Längerer Ersatztext wird nicht automatisch umgebrochen wie in Word — prüfe nach dem Ersetzen, ob alles auf die Seite passt.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Die Schriftgröße muss größer als 0 sein.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString Treffer gefunden. Tippe auf einen markierten Treffer, um ihn zu ersetzen.',
      one:
          '1 Treffer gefunden. Tippe auf einen markierten Treffer, um ihn zu ersetzen.',
    );
    return '$_temp0';
  }

  @override
  String pdfReplaceHitsOnPage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Treffer auf dieser Seite',
      one: '1 Treffer auf dieser Seite',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Der neue Text wird über die abgedeckte Stelle geschrieben. Der ursprüngliche Text bleibt in der Datei enthalten und kann weiterhin gefunden und kopiert werden. Um Text endgültig zu entfernen, nutze „Schwärzen\".';

  @override
  String get pdfReplaceInfoTitle => 'Visuelles Ersetzen';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Kein Treffer für „$query\".';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Kein Treffer für „$query\". Hinweis: Seite(n) $pages haben keinen Textlayer (Scan) — dort kann nicht gesucht werden.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Seite(n) $pages haben keinen Textlayer (Scan) und wurden nicht durchsucht.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nDer Ersatz bleibt dadurch im Dokument erkennbar. Trotzdem ersetzen?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Ersatz fällt möglicherweise auf';

  @override
  String get pdfReplaceReplacementLabel => 'Ersatztext';

  @override
  String get pdfReplaceSearchLabel => 'Suchtext';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Bitte zuerst einen Treffer auswählen.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Ausgewählt: „$text\" (Seite $pageString';
  }

  @override
  String pdfReplaceSelectedFont(String name) {
    return ', $name';
  }

  @override
  String pdfReplaceSelectedSize(String size) {
    return ', $size pt';
  }

  @override
  String get pdfReplaceTitle => 'Text ersetzen (visuell)';

  @override
  String get pdfSaveSafTooltip => 'PDF speichern (SAF)';

  @override
  String get pdfSaved => 'PDF gespeichert.';

  @override
  String get pdfSearchButton => 'Suchen';

  @override
  String get pdfSearchFailed => 'Suche fehlgeschlagen';

  @override
  String pdfSelectedElement(String label) {
    return 'Ausgewählt: $label';
  }

  @override
  String get pdfShareTooltip => 'PDF teilen';

  @override
  String get pdfShared => 'PDF wurde geteilt.';

  @override
  String get pdfSignature => 'Signatur';

  @override
  String get pdfSizePtLabel => 'Größe (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Größe: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Tippe die Seite an …';

  @override
  String get pdfText => 'Text';

  @override
  String get pdfTextColorLabel => 'Textfarbe:';

  @override
  String get pdfToolsCompress => 'PDF komprimieren';

  @override
  String pdfToolsCompressNotSmaller(int originalBytes, int resultBytes) {
    final intl.NumberFormat originalBytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String originalBytesString = originalBytesNumberFormat.format(
      originalBytes,
    );
    final intl.NumberFormat resultBytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String resultBytesString = resultBytesNumberFormat.format(
      resultBytes,
    );

    return 'Das Ergebnis ($resultBytesString Bytes) ist nicht kleiner als das Original ($originalBytesString Bytes). Es wurde nichts exportiert — das Original bleibt die bessere Datei.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Seiten als Bilder neu kodieren — ehrlich mit Größenvergleich';

  @override
  String pdfToolsCompressed(int originalBytes, int resultBytes) {
    final intl.NumberFormat originalBytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String originalBytesString = originalBytesNumberFormat.format(
      originalBytes,
    );
    final intl.NumberFormat resultBytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String resultBytesString = resultBytesNumberFormat.format(
      resultBytes,
    );

    return 'Komprimiert: $originalBytesString → $resultBytesString Bytes.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Signatur einbetten';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Gespeicherte oder neue Signatur frei auf der Seite platzieren (keine qualifizierte Signatur)';

  @override
  String get pdfToolsHowBody =>
      'Seiten werden auf dem Gerät als Bilder verarbeitet. Das Ergebnis ist ein neues PDF ohne Textlayer (Seiten sind nicht durchsuchbar) und ohne Metadaten des Originals. Das Original bleibt immer unverändert.';

  @override
  String get pdfToolsHowTitle => 'So arbeiten die Werkzeuge';

  @override
  String get pdfToolsMerge => 'PDFs zusammenführen';

  @override
  String get pdfToolsMergeSubtitle =>
      'Mehrere PDFs in gewählter Reihenfolge zu einem PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Zusammengeführt: $countString PDFs → neue Datei erstellt.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Text, Stempel und Bilder platzieren, Seiten verwalten — der Textlayer bleibt erhalten';

  @override
  String get pdfToolsProcessing =>
      'Wird verarbeitet — große PDFs brauchen einen Moment.';

  @override
  String get pdfToolsRedact => 'Echt schwärzen (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Bereiche werden als Pixel entfernt — nicht nur übermalt';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Signaturen einmal zeichnen und beliebig oft verwenden';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Bitte mindestens 2 PDFs auswählen.';

  @override
  String get pdfToolsTitle => 'PDF-Werkzeuge';

  @override
  String get pdfUnlock => 'Entsperren';

  @override
  String get redactApply => 'Anwenden';

  @override
  String get redactApplyExport => 'Schwärzen und als neues PDF exportieren';

  @override
  String get redactConfirmLabel => 'Schwärzen';

  @override
  String get redactConfirmMessage =>
      'Die markierten Bereiche werden auf einer Rasterkopie der Seite dauerhaft als Pixel geschwärzt. Das Ergebnis ist ein neues PDF ohne Textlayer; das Original bleibt unverändert. Prüfe das Ergebnis vor dem Weitergeben.';

  @override
  String get redactConfirmTitle => 'Wirklich schwärzen?';

  @override
  String get redactDeleteProfileTooltip => 'Profil löschen';

  @override
  String get redactDragHint =>
      'Bereiche mit dem Finger oder der Maus aufziehen:';

  @override
  String get redactFailed => 'Schwärzung fehlgeschlagen';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Bereiche',
      one: '1 Bereich',
    );
    return 'Die aktuellen Bereiche auf dieser Seite werden durch die $_temp0 des Profils ersetzt. Profile sind seitenunabhängig (relative Koordinaten): Auf Seiten mit anderem Format liegen die Bereiche relativ gleich, decken aber möglicherweise andere Inhalte ab — prüfe die Markierungen vor dem Schwärzen.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Profil „$name\" anwenden?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name\" ist beschädigt';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil konnte nicht gelöscht werden';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Profil „$name\" wirklich löschen?';
  }

  @override
  String get redactProfileDeleteTitle => 'Profil löschen?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name\" hat keine Bereiche.';
  }

  @override
  String get redactProfileNameLabel => 'Profilname (z. B. Ausweiskopie)';

  @override
  String get redactProfileSaveFailed =>
      'Profil konnte nicht gespeichert werden';

  @override
  String get redactProfileSaveTitle => 'Profil speichern';

  @override
  String redactProfileSaved(String name) {
    return 'Profil „$name\" gespeichert.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profile konnten nicht geladen werden';

  @override
  String get redactProfilesNote =>
      'Profile sind seitenunabhängig (relative Koordinaten). Anwenden ersetzt die Bereiche der aktuell gewählten Seite — immer erst nach Bestätigung.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Bereiche',
      one: '1 Bereich',
    );
    return '$_temp0';
  }

  @override
  String redactRegionCoords(String h, String w, String x, String y) {
    return 'x $x %, y $y %, $w % × $h %';
  }

  @override
  String redactRegionDefault(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Bereich $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Bezeichnung Bereich $indexString';
  }

  @override
  String get redactRemoveRegion => 'Bereich entfernen';

  @override
  String get redactSaveRegionsAsProfile => 'Bereiche als Profil speichern';

  @override
  String get redactSavedProfiles => 'Gespeicherte Profile';

  @override
  String get redactTitle => 'Echt schwärzen';

  @override
  String get redactVerifyButton => 'Schwärzung prüfen (Prüfcheck)';

  @override
  String get redactVerifyCoveredTitle => 'Im Original abgedeckte Begriffe:';

  @override
  String get redactVerifyFailed => 'Prüfcheck fehlgeschlagen';

  @override
  String get redactVerifyImportant =>
      'Wichtig: Der Check prüft die Textebene. Was auf dem Bild selbst lesbar bliebe, kann er nicht sehen — gleiche die Begriffsliste oben mit dem Ergebnisbild ab, bevor du es weitergibst.';

  @override
  String get redactVerifyNoText =>
      'Unter den geschwärzten Bereichen lag kein lesbarer Text (z. B. Scan ohne Textlayer) — der Text-Check konnte keine Begriffe prüfen. Kontrolliere das Ergebnisbild selbst.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Nur teilweise abgedeckt — bitte im Ergebnisbild kontrollieren: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Alle abgedeckten Begriffe sind im Ergebnis nicht mehr auffindbar.';

  @override
  String get redactVerifyRasterNote =>
      'Das Ergebnis ist ein Rasterbild ohne Textlayer — Begriffe sind dort nicht durchsuchbar oder kopierbar.';

  @override
  String get redactVerifyTitle => 'Prüfcheck der Schwärzung';

  @override
  String redactVerifyWarning(String terms) {
    return 'Warnung: Diese Begriffe wurden im Ergebnis noch gefunden: $terms';
  }

  @override
  String get redactWhyBody =>
      'Einfaches Übermalen lässt den Text im PDF zurück — er bleibt kopierbar. Hier wird die Seite als Bild gerendert und die Bereiche werden als Pixel ersetzt. Preis: Das Ergebnis ist ein Bild-PDF ohne Textlayer und nicht durchsuchbar. Das Original bleibt immer unverändert.';

  @override
  String get redactWhyTitle => 'Warum Raster-Schwärzung?';

  @override
  String get reminderAddButton => 'Erinnerung hinzufügen';

  @override
  String get reminderAnchorContractEnd => 'Vertragsende';

  @override
  String get reminderAnchorFieldLabel => 'Bezugspunkt';

  @override
  String get reminderAnchorNoticeDay => 'Kündigungstag';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset vor dem $anchor → Ankerdatum fehlt';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset vorher → Erinnerung am $date';
  }

  @override
  String get reminderValueFieldLabel => 'Wert';

  @override
  String get reminderWholeNumberError => 'Bitte eine ganze Zahl ab 1 eingeben.';

  @override
  String get roomsAdd => 'Raum';

  @override
  String get roomsAddDefect => 'Mangel hinzufügen';

  @override
  String get roomsAddTitle => 'Raum hinzufügen';

  @override
  String get roomsConditionDefect => 'Mängel';

  @override
  String get roomsConditionHeader => 'Zustand';

  @override
  String roomsConditionLine(String condition) {
    return 'Zustand: $condition';
  }

  @override
  String get roomsConditionOk => 'in Ordnung';

  @override
  String get roomsConditionOpen => 'offen';

  @override
  String get roomsConditionUninspected => 'nicht geprüft';

  @override
  String get roomsDefectCostHelper =>
      'Für die Kautionsabrechnung beim Auszug; leer = nicht beziffert.';

  @override
  String get roomsDefectCostInvalid => 'Kein gültiger Betrag (z. B. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Reparaturkosten (optional)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Der Mangel „$title“ wird mit allen Fotos gelöscht.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Mangel löschen?';

  @override
  String get roomsDefectDeleteTooltip => 'Mangel löschen';

  @override
  String get roomsDefectDescLabel => 'Beschreibung';

  @override
  String get roomsDefectEditTitle => 'Mangel bearbeiten';

  @override
  String get roomsDefectTitleLabel => 'Bezeichnung *';

  @override
  String get roomsDefectsHeader => 'Mängel';

  @override
  String get roomsDeleteRoom => 'Raum löschen';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Der Raum „$name“ wird mit allen Mängeln und Fotos gelöscht.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Raum löschen?';

  @override
  String get roomsEmpty => 'Keine Räume vorhanden.';

  @override
  String get roomsNameLabel => 'Raumname';

  @override
  String get roomsNoDefects => 'Keine Mängel in diesem Raum.';

  @override
  String get roomsNotFound => 'Raum nicht gefunden.';

  @override
  String get roomsPhotoImportFailed => 'Foto konnte nicht importiert werden';

  @override
  String get roomsPhotosLoadFailed => 'Fotos konnten nicht geladen werden';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Reparaturkosten: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Reparaturkosten: nicht beziffert';

  @override
  String get roomsRoom => 'Raum';

  @override
  String get roomsTitle => 'Räume & Mängel';

  @override
  String get save => 'Speichern';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Dieser Karton wurde nicht gefunden (Karton $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Fremder QR-Code (wird nicht ausgeführt):\n$code';
  }

  @override
  String get scanHint =>
      'Etikett eines Kartons in den Rahmen halten — der Karton öffnet sich direkt. Funktioniert komplett offline.';

  @override
  String get scanTitle => 'QR-Code scannen';

  @override
  String get scanTorchTooltip => 'Taschenlampe';

  @override
  String get search => 'Suche';

  @override
  String get searchBoxGone => 'Karton nicht mehr vorhanden.';

  @override
  String get searchBoxItems => 'Kartoninhalte';

  @override
  String get searchBoxes => 'Kartons';

  @override
  String get searchChecklist => 'Checkliste';

  @override
  String get searchDocuments => 'Dokumente';

  @override
  String get searchEmptyPrompt =>
      'Suchbegriff eingeben, um alle Module zu durchsuchen.';

  @override
  String get searchEntryGone => 'Eintrag nicht mehr vorhanden.';

  @override
  String get searchFieldLabel => 'Suchen';

  @override
  String get searchHandovers => 'Übergaben';

  @override
  String get searchHintExample =>
      'z. B. Küchenmaschine, Mietvertrag, Ummeldung …';

  @override
  String get searchLedger => 'Buchungen';

  @override
  String get searchLocalNote =>
      'Die Suche läuft vollständig auf diesem Gerät (FTS5-Index). Es werden keine Daten gesendet.';

  @override
  String get searchNoDetailPage =>
      'Für diesen Treffer gibt es keine Detailseite.';

  @override
  String searchNoResults(String query) {
    return 'Keine Treffer für „$query“.';
  }

  @override
  String get searchOther => 'Sonstige';

  @override
  String get searchSubscriptions => 'Abos & Verträge';

  @override
  String get searchTaskGone => 'Aufgabe nicht mehr vorhanden.';

  @override
  String get searchTemplateDrafts => 'Vorlagen-Entwürfe';

  @override
  String get seedItemBroadcastFee => 'Rundfunkbeitrag ummelden';

  @override
  String get seedItemCarInsurance =>
      'Kfz ummelden (falls vorhanden), Versicherungen Adresse ändern';

  @override
  String get seedItemDefrostFridge =>
      'Kühlschrank abtauen, Gefriergut verbrauchen';

  @override
  String get seedItemDepositReturn =>
      'Kautionsrückzahlung alte Wohnung verfolgen';

  @override
  String get seedItemDepositReturnDesc =>
      'Im Kautions-Ledger der Übergabe dokumentieren.';

  @override
  String get seedItemHandoverProtocol =>
      'Übergabeprotokoll alte und neue Wohnung mit Fotos + Signatur';

  @override
  String get seedItemInternet =>
      'Internet/Telefon ummelden oder neu abschließen';

  @override
  String get seedItemKeyHandoverDates =>
      'Schlüsselübergabe-Termine alt/neu vereinbaren';

  @override
  String get seedItemLeaseSigned =>
      'Mietvertrag neue Wohnung unterschrieben, Kaution geklärt';

  @override
  String get seedItemMailForwarding =>
      'Nachsendeauftrag bei der Post einrichten';

  @override
  String get seedItemMeterPhotos => 'Zählerstände alte Wohnung fotografieren';

  @override
  String get seedItemMeterPhotosDesc =>
      'Am besten direkt im Übergabe-Modul erfassen.';

  @override
  String get seedItemMovers =>
      'Umzugsfirma/Transport buchen oder Helfer organisieren';

  @override
  String get seedItemMovingDay =>
      'Umzugstag: Kartons zählen, QR-Scan beim Ein-/Ausladen';

  @override
  String get seedItemNamePlates =>
      'Namensschilder Klingel/Briefkasten, Wohnung auf Mängel prüfen';

  @override
  String get seedItemNotifyAddress =>
      'Arbeitgeber, Krankenkasse, Bank über neue Adresse informieren';

  @override
  String get seedItemPackingSupplies =>
      'Kartons, Verpackung, Etiketten besorgen; ausmisten';

  @override
  String get seedItemRegistration => 'Ummeldung beim Bürgeramt';

  @override
  String get seedItemRegistrationDesc =>
      'Übliche Frist: 14 Tage nach Einzug — bitte örtlich prüfen.';

  @override
  String get seedItemStandingOrders =>
      'Daueraufträge und Abos auf neue Adresse/Kosten prüfen';

  @override
  String get seedItemTerminateOld => 'Alte Wohnung fristgerecht kündigen';

  @override
  String get seedItemTerminateOldDesc => 'Frist im eigenen Mietvertrag prüfen.';

  @override
  String get seedItemUnpackInventory =>
      'Alle Kartons ausgepackt? Inventar für Hausratversicherung exportieren';

  @override
  String get seedItemUtilities => 'Strom/Gas: Abmeldung alt, Anmeldung neu';

  @override
  String get seedItemUtilitiesDesc =>
      'Zählerstände am Übergabetag notieren (Übergabe-Modul).';

  @override
  String get seedKeyTypeBasement => 'Keller';

  @override
  String get seedKeyTypeFlat => 'Wohnung';

  @override
  String get seedKeyTypeFrontDoor => 'Haustür';

  @override
  String get seedKeyTypeGarage => 'Garage';

  @override
  String get seedKeyTypeMailbox => 'Briefkasten';

  @override
  String get seedKeyTypeOther => 'Sonstige';

  @override
  String get seedRoomBalcony => 'Balkon/Terrasse';

  @override
  String get seedRoomBasement => 'Keller';

  @override
  String get seedRoomBathroom => 'Bad';

  @override
  String get seedRoomBedroom => 'Schlafzimmer';

  @override
  String get seedRoomGarage => 'Garage/Stellplatz';

  @override
  String get seedRoomHallway => 'Flur';

  @override
  String get seedRoomKidsRoom => 'Kinderzimmer';

  @override
  String get seedRoomKitchen => 'Küche';

  @override
  String get seedRoomLivingRoom => 'Wohnzimmer';

  @override
  String get seedRoomOffice => 'Büro';

  @override
  String get seedRoomStorage => 'Abstellraum';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsBackupReminderSubtitle =>
      'Hinweis, wenn noch nie oder seit über 30 Tagen kein Backup erstellt wurde.';

  @override
  String get settingsBackupReminderTitle =>
      'Backup-Erinnerung auf dem Startbildschirm';

  @override
  String get settingsBrowserOpenFailed =>
      'Der Browser konnte nicht geöffnet werden — bitte die Adresse oben manuell aufrufen.';

  @override
  String get settingsCheckUpdates => 'Nach Updates suchen';

  @override
  String get settingsCopyDiagnostics => 'Diagnoseinfos kopieren';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopiert App-Version und Geräteinfos in die Zwischenablage. Es wird nichts automatisch gesendet.';

  @override
  String get settingsDiagnosticsCopied => 'Diagnoseinfos kopiert.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nSchema-Version: $schemaString\nPlattform: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Blockiert die Update-Prüfung vollständig: Es findet keinerlei Internet-Zugriff statt — auch nicht bei „Nach Updates suchen“.';

  @override
  String get settingsForceOfflineTitle => 'Offline-Modus erzwingen';

  @override
  String get settingsInstalledVersion => 'Installierte Version';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageHint =>
      'Sprache der App-Oberfläche. „Systemsprache“ übernimmt die Sprache deines Geräts, wenn sie unterstützt wird, sonst Englisch.';

  @override
  String get settingsLanguageSystem => 'Systemsprache';

  @override
  String get settingsOpenReleasePage => 'Release-Seite öffnen';

  @override
  String get settingsReminderLeadEmpty =>
      'Bitte mindestens einen gültigen Vorlauf angeben.';

  @override
  String get settingsReminderLeadHelper =>
      'Z. B. „14,3“ = 14 und 3 Tage vor der Frist. Es werden ungenaue Alarme verwendet (kein exakter Wecker), Erinnerungen kommen gegen 09:00 Uhr.';

  @override
  String get settingsReminderLeadInvalid =>
      'Bitte nur ganze Zahlen, kommagetrennt angeben — nicht gespeichert.';

  @override
  String get settingsReminderLeadLabel =>
      'Erinnerungs-Vorlauf (Tage, kommagetrennt)';

  @override
  String get settingsReminderLeadSaved => 'Vorlauf gespeichert.';

  @override
  String get settingsSectionAppearance => 'Darstellung';

  @override
  String get settingsSectionDiagnostics => 'Diagnose';

  @override
  String get settingsSectionPhotos => 'Fotos';

  @override
  String get settingsSectionReminders => 'Erinnerungen';

  @override
  String get settingsSectionUpdates => 'Updates';

  @override
  String get settingsStripExifSubtitle =>
      'Entfernt u. a. GPS-Positionen aus importierten Fotos. Pro Foto im Importdialog änderbar.';

  @override
  String get settingsStripExifTitle =>
      'EXIF-Daten beim Import entfernen (Standard)';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeSystem => 'Systemstandard';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Version $version ist verfügbar';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Version $version ist verfügbar.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Die Update-Prüfung ist durch den erzwungenen Offline-Modus blockiert.';

  @override
  String get settingsUpdateCheckFailed =>
      'Prüfung gerade nicht möglich (kein Netz oder Server nicht erreichbar) — die App läuft offline normal weiter.';

  @override
  String get settingsUpdateInfoText =>
      'Die App arbeitet vollständig offline. Nur die Update-Prüfung nutzt das Internet: Sie lädt eine kleine Versionsdatei und vergleicht die Version — es werden keine Daten von deinem Gerät gesendet. Updates lädst du selbst über die Release-Seite; die App installiert nichts von selbst.';

  @override
  String get settingsUpdateUpToDate => 'Du bist auf dem neuesten Stand.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Trotzdem unterschreiben';

  @override
  String get signBackToCheck => 'Zurück zur Prüfung';

  @override
  String get signBothRequired =>
      'Beide Unterschriften werden benötigt (bitte richtig unterschreiben, nicht nur antippen).';

  @override
  String get signChooseTitle => 'Signatur wählen';

  @override
  String get signClearSignature => 'Signatur löschen';

  @override
  String get signConfirmMessage =>
      'Nach dem Unterschreiben ist das Protokoll gesperrt und kann nicht mehr geändert werden. Die Hashkette wird eingefroren. Korrekturen sind danach nur als neue Version möglich.';

  @override
  String get signConfirmTitle => 'Übergabe unterschreiben?';

  @override
  String signCreatedOn(String date) {
    return 'Erstellt am $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Die Signatur „$name\" wird mit ihren Dateien gelöscht. Bereits erstellte PDFs bleiben unverändert.';
  }

  @override
  String get signDeleteTitle => 'Signatur löschen?';

  @override
  String get signDeleteTooltip => 'Signatur löschen';

  @override
  String get signDeleted => 'Signatur gelöscht.';

  @override
  String get signDisclaimerShort =>
      'Die Unterschriften sind einfache elektronische Signaturen und keine qualifizierte elektronische Signatur nach eIDAS. Die Hashkette macht nachträgliche Änderungen erkennbar.';

  @override
  String get signDisclaimerTime =>
      'Hinweis: Zeitangaben stammen von der Geräteuhr und sind nicht fälschungssicher. Die Unterschriften sind keine qualifizierte elektronische Signatur nach eIDAS.';

  @override
  String get signDrawNew => 'Neu zeichnen';

  @override
  String get signDrawNewEllipsis => 'Neu zeichnen …';

  @override
  String get signDrawTitle => 'Signatur zeichnen';

  @override
  String get signEmptyOrTooShort => 'Die Signatur ist leer oder zu kurz.';

  @override
  String get signEmptyText =>
      'Noch keine Signatur gespeichert.\nZeichne eine Signatur und verwende sie beliebig oft zum Einbetten in PDFs.';

  @override
  String get signFileMissing => 'Datei fehlt!';

  @override
  String get signImageNote =>
      'Die Unterschrift wird als Bild eingefügt. Das ist keine digitale (kryptografische) Signatur.';

  @override
  String get signIncompleteText =>
      'Diese Punkte fehlen noch. Sie können jetzt zurück zur Prüfung oder bewusst trotzdem unterschreiben.';

  @override
  String get signIncompleteTitle => 'Protokoll ist noch unvollständig';

  @override
  String get signInfoBody =>
      'Einmal zeichnen, beliebig oft auf PDF-Seiten platzieren. Gespeichert wird nur die Strichzeichnung (transparent) — das ist keine qualifizierte elektronische Signatur nach eIDAS.';

  @override
  String get signInfoTitle => 'Wofür sind gespeicherte Signaturen?';

  @override
  String get signIntro =>
      'Beide Parteien unterschreiben direkt auf dem Gerät. Danach wird die Hashkette berechnet und die Übergabe gesperrt.';

  @override
  String signLandlordSignature(String name) {
    return 'Unterschrift Vermieter/in ($name)';
  }

  @override
  String get signNameHint => 'z. B. Mein Name';

  @override
  String get signNameLabel => 'Name der Signatur';

  @override
  String get signNameRequired => 'Bitte einen Namen für die Signatur angeben.';

  @override
  String get signNavSubtitleSigned => 'Signaturen und Hashkette prüfen';

  @override
  String get signNavSubtitleUnsigned =>
      'Mieter/in und Vermieter/in unterschreiben, Hashkette einfrieren';

  @override
  String get signNoneYetLong =>
      'Noch keine gespeicherte Signatur — lege zuerst eine unter „Gespeicherte Signaturen\" an.';

  @override
  String get signNoneYetShort =>
      'Noch keine Signatur gespeichert — lege zuerst eine an.';

  @override
  String get signNowButton => 'Jetzt unterschreiben und sperren';

  @override
  String get signPadLabel => 'Unterschrift';

  @override
  String get signPlaceTitle => 'Signatur platzieren';

  @override
  String get signRenderFailed => 'Die Signatur konnte nicht gerendert werden.';

  @override
  String get signSaved => 'Signatur gespeichert.';

  @override
  String get signSavedFile => 'Signatur gespeichert (SVG-Datei)';

  @override
  String get signSavedTitle => 'Gespeicherte Signaturen';

  @override
  String get signSignedSubtitle => 'Diese Übergabe ist gesperrt.';

  @override
  String get signSignedTitle => 'Unterschrieben';

  @override
  String get signSigningButton => 'Wird unterschrieben …';

  @override
  String get signSuccess => 'Übergabe unterschrieben und gesperrt.';

  @override
  String signTenantSignature(String name) {
    return 'Unterschrift Mieter/in ($name)';
  }

  @override
  String get signTitle => 'Unterschreiben';

  @override
  String get signUndoStroke => 'Letzten Strich zurücknehmen';

  @override
  String get signViewTitle => 'Unterschriften ansehen';

  @override
  String statsLine(int chars, int lines, int words) {
    final intl.NumberFormat charsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String charsString = charsNumberFormat.format(chars);
    final intl.NumberFormat linesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String linesString = linesNumberFormat.format(lines);
    final intl.NumberFormat wordsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String wordsString = wordsNumberFormat.format(words);

    String _temp0 = intl.Intl.pluralLogic(
      chars,
      locale: localeName,
      other: '$charsString Zeichen',
      one: '1 Zeichen',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString Wörter',
      one: '1 Wort',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString Zeilen',
      one: '1 Zeile',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 Zeichen';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ wird endgültig gelöscht.';
  }

  @override
  String get storageDeleteExportTitle => 'Export löschen?';

  @override
  String get storageDeleteExportTooltip => 'Export löschen';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ wird endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get storageDeleteFileTitle => 'Datei löschen?';

  @override
  String get storageDeleteFileTooltip => 'Datei löschen';

  @override
  String get storageEmptyReport => 'Kein Bericht verfügbar.';

  @override
  String get storageExportsSection => 'Exporte';

  @override
  String get storageHealthSubtitle =>
      'Erweiterte Prüfung: Datenbank, Suchindex, Dateien, Hashketten, Berechtigungen, Update- und Offline-Stand. Rein lesend; Reparaturen nur auf ausdrückliche Aktion.';

  @override
  String get storageIntegrityError => 'Datenbank-Integrität: FEHLER';

  @override
  String get storageIntegrityNote =>
      'Geprüft mit PRAGMA integrity_check. Bei Fehlern bitte ein Backup aus einer intakten Datei wiederherstellen.';

  @override
  String get storageIntegrityOk => 'Datenbank-Integrität: in Ordnung';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Mediendateien',
      one: '1 Mediendatei',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Keine Exportdateien vorhanden.';

  @override
  String get storageNoOrphans => 'Keine Waisen gefunden.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Dateien ohne Referenz',
      one: '1 Datei ohne Referenz',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Diese Dateien werden von keinem Eintrag mehr verwendet. Löschen ist endgültig.';

  @override
  String get storageOrphansSection => 'Mediendateien ohne Referenz (Waisen)';

  @override
  String get storageTitle => 'Speicher & Integrität';

  @override
  String storageTotalSize(String size) {
    return 'Gesamtgröße: $size';
  }

  @override
  String get subAddTitle => 'Abo hinzufügen';

  @override
  String get subAmountLabel => 'Betrag';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/Monat)';
  }

  @override
  String get subBillingLabel => 'Abrechnung';

  @override
  String subCancelBySuffix(String date) {
    return '\nKündigen bis: $date';
  }

  @override
  String get subCycleHalfyearly => 'halbjährlich';

  @override
  String get subCycleMonthly => 'monatlich';

  @override
  String get subCycleQuarterly => 'vierteljährlich';

  @override
  String get subCycleWeekly => 'wöchentlich';

  @override
  String get subCycleYearly => 'jährlich';

  @override
  String get subDeadlinePassedSuffix => ' — Frist verstrichen!';

  @override
  String subDeleteMessage(String title) {
    return 'Das Abo „$title“ wird gelöscht.';
  }

  @override
  String get subDeleteTitle => 'Abo löschen?';

  @override
  String get subEditTitle => 'Abo bearbeiten';

  @override
  String get subEmpty =>
      'Keine Abos oder Verträge erfasst.\nTrage deine laufenden Verträge ein, um Monats- und Jahreskosten sowie Kündigungsfristen im Blick zu behalten.';

  @override
  String get subFab => 'Abo';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Das Abo „$title“ wird als gekündigt markiert und zählt nicht mehr zur Monatsbelastung.';
  }

  @override
  String get subMarkCancelledTitle => 'Als gekündigt markieren?';

  @override
  String get subMarkCancelledTooltip => 'Als gekündigt markieren';

  @override
  String get subMonthlyTotalTitle => 'Monatsbelastung aller Abos';

  @override
  String get subNextRenewalLabel => 'Nächste Verlängerung / Vertragsende';

  @override
  String get subNotFound => 'Abo nicht gefunden.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Kündigung spätestens am: $deadline (Verlängerung: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Kündigen bis“ = Verlängerung minus Frist.';

  @override
  String subPerYear(String amount) {
    return 'pro Jahr: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Hochrechnung: $monthly pro Monat · $yearly pro Jahr';
  }

  @override
  String get subProviderLabel => 'Anbieter';

  @override
  String subRenewalSuffix(String date) {
    return '\nVerlängerung: $date';
  }

  @override
  String get subTitle => 'Abos & Verträge';

  @override
  String get termAidCatAll => 'Alle';

  @override
  String get termAidCatBehoerde => 'Behörden & Nachweise';

  @override
  String get termAidCatGeld => 'Geld & Kaution';

  @override
  String get termAidCatUebergabe => 'Übergabe';

  @override
  String get termAidCatUmzug => 'Umzug & Logistik';

  @override
  String get termAidCatVertrag => 'Vertrag & Kündigung';

  @override
  String get termAidDisclaimer =>
      'Kurze Orientierung im Alltag — keine Rechtsberatung.';

  @override
  String get termAidEntrySubtitle =>
      'Deutsche Fachbegriffe übersetzt und kurz erklärt';

  @override
  String get termAidExplanationLabel => 'Erklärung auf Deutsch';

  @override
  String get termAidGermanLabel => 'Deutscher Begriff';

  @override
  String get termAidIntro =>
      'Deutsche Fachbegriffe rund um Miete und Umzug — übersetzt und kurz erklärt, damit du Briefe, Verträge und Dokumente richtig zuordnen kannst.';

  @override
  String get termAidNoResults => 'Keinen Begriff gefunden.';

  @override
  String get termAidSearchHint => 'Begriff suchen …';

  @override
  String get termAidTitle => 'Begriffshilfe Deutsch';

  @override
  String tplAddEntry(String label) {
    return '$label: Eintrag hinzufügen';
  }

  @override
  String get tplAddItem => 'Position hinzufügen';

  @override
  String get tplAlignCenter => 'Zentriert';

  @override
  String get tplAlignLeft => 'Links';

  @override
  String get tplApply => 'Anwenden';

  @override
  String get tplChangeDesign => 'Design wechseln';

  @override
  String get tplChoosePhoto => 'Foto auswählen';

  @override
  String get tplContinueToForm => 'Weiter zum Formular';

  @override
  String get tplContinueToText => 'Weiter zum Text';

  @override
  String get tplCreatePdf => 'PDF erstellen';

  @override
  String get tplCustomRateHint => 'z. B. 8,5';

  @override
  String get tplCustomRateLabel => 'Eigener Satz (in Prozent)';

  @override
  String get tplDesignIntro =>
      'Wähle zuerst ein Design. Du kannst es später mit denselben Daten wechseln.';

  @override
  String get tplDocumentGone => 'Dieses Dokument existiert nicht mehr.';

  @override
  String get tplDocumentNotFound => 'Dokument nicht gefunden';

  @override
  String get tplDocumentTextLabel => 'Dokumenttext (frei editierbar)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Eintrag $numberString';
  }

  @override
  String get tplExport => 'Exportieren';

  @override
  String get tplExportCancelled => 'Export abgebrochen.';

  @override
  String get tplFillAtLeastOneItem =>
      'Bitte mindestens eine Position ausfüllen.';

  @override
  String tplFillField(String label) {
    return 'Bitte „$label“ ausfüllen.';
  }

  @override
  String get tplFullTextNote =>
      'Es wird immer der vollständige Text in das PDF übernommen.';

  @override
  String get tplItemDescription => 'Beschreibung';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Position $numberString';
  }

  @override
  String get tplItemQuantity => 'Menge';

  @override
  String get tplItemUnitPrice => 'Einzelpreis';

  @override
  String get tplItems => 'Positionen';

  @override
  String get tplPdfSaved => 'PDF gespeichert.';

  @override
  String get tplPdfSavedToVault => 'PDF im Tresor gespeichert.';

  @override
  String get tplPdfShared => 'PDF wurde geteilt.';

  @override
  String get tplPhotoTaken => 'Foto übernommen.';

  @override
  String get tplRemoveEntry => 'Eintrag entfernen';

  @override
  String get tplRemoveItem => 'Position entfernen';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Pflichtfeld fehlt: $label';
  }

  @override
  String get tplReset => 'Zurücksetzen';

  @override
  String get tplSaveToVault => 'Im Tresor speichern';

  @override
  String get tplSaveToVaultAgain => 'Erneut im Tresor speichern';

  @override
  String get tplSavedInVaultBanner => 'Dieses PDF ist im Tresor gespeichert.';

  @override
  String get tplShare => 'Teilen';

  @override
  String get tplSmallBusinessNote =>
      'Kleinunternehmer (§ 19 UStG): keine MwSt.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Formular';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Schritt $stepString von $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Text';

  @override
  String tplTotalsGross(String gross) {
    return 'Gesamt: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Netto $net · MwSt. $vat';
  }

  @override
  String get tplTypoAccentColor => 'Akzent-/Kopfband-Farbe';

  @override
  String get tplTypoBodyText => 'Fließtext';

  @override
  String get tplTypoBodyWeight => 'Gewicht Text';

  @override
  String get tplTypoCustomColorLabel => 'Eigene Farbe (Hex, z. B. 37474F)';

  @override
  String get tplTypoDefault => 'Standard';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — Änderungen werden mit dem Entwurf gespeichert.';
  }

  @override
  String get tplTypoFontFamily => 'Schriftfamilie';

  @override
  String get tplTypoFontSizeTotal => 'Schriftgröße gesamt';

  @override
  String get tplTypoHeaderAlign => 'Kopfausrichtung';

  @override
  String get tplTypoHeadingLetterSpacing => 'Laufweite Überschriften';

  @override
  String get tplTypoHeadingWeight => 'Gewicht Überschriften';

  @override
  String get tplTypoHeadings => 'Überschriften';

  @override
  String get tplTypoLineSpacing => 'Zeilenabstand';

  @override
  String get tplTypoOverflowWarning =>
      'Hinweis: Die gewählte Größe ist sehr groß. Lange Abschnitte können dadurch auf weitere Seiten fließen oder in festen Layouts (Sidebar/Kopfband) überlaufen — die Vorschau zeigt das Ergebnis unverändert.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Textfarbe';

  @override
  String get tplTypography => 'Typografie';

  @override
  String get tplWeightBold => 'Fett';

  @override
  String get tplWeightLight => 'Leicht';

  @override
  String get tplWeightMedium => 'Mittel';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Dünn';

  @override
  String get unitDays => 'Tage';

  @override
  String get unitMonths => 'Monate';

  @override
  String get unitWeeks => 'Wochen';

  @override
  String get vaultCategoryContract => 'Vertrag';

  @override
  String get vaultCategoryIdCopy => 'Ausweis/Kopie';

  @override
  String get vaultCategoryInsurance => 'Versicherung';

  @override
  String get vaultCategoryInvoice => 'Rechnung';

  @override
  String get vaultCategoryOther => 'Sonstiges';

  @override
  String get vaultCategoryWarranty => 'Garantie';

  @override
  String get vaultCreateImportFile => 'Datei importieren';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Bestehende Datei (PDF, Bild, Text …) in den Tresor legen';

  @override
  String get vaultCreateNewTextDoc => 'Neues Textdokument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Im Editor schreiben — mit Formatierung, Tabellen und Bildern, jederzeit wieder bearbeitbar';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · kündigen bis $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · endet $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · Erinnerung an';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle => 'Notfalldaten als druckbares PDF';

  @override
  String get vaultEmptyCategory => 'Keine Dokumente in dieser Kategorie.';

  @override
  String get vaultEmptyDocuments =>
      'Noch keine Dokumente im Tresor.\nDokumente werden per Dateiauswahl importiert und bleiben auf dem Gerät.';

  @override
  String get vaultFilterAll => 'Alle';

  @override
  String get vaultNotes => 'Notizen';

  @override
  String get vaultNotificationsNotAllowed =>
      'Benachrichtigungen sind nicht erlaubt — die Frist bleibt in der App sichtbar, es kommt aber keine Erinnerung.';

  @override
  String get vaultPdfToolsTile => 'PDF-Werkzeuge';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Zusammenführen, komprimieren, Signatur einbetten, echt schwärzen';

  @override
  String get vaultSaving => 'Speichern …';

  @override
  String get vaultShare => 'Teilen';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle =>
      'Monats-/Jahreskosten und Kündigungsfristen';

  @override
  String get vaultTitle => 'Tresor & Fristen';

  @override
  String get vaultTitleRequired => 'Bitte Titel eingeben';

  @override
  String get vaultUnitLabel => 'Einheit';

  @override
  String get csvAddColumn => 'Spalte hinzufügen';

  @override
  String get csvAddRow => 'Zeile hinzufügen';

  @override
  String csvCellTitle(int row, int col) {
    final intl.NumberFormat rowNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rowString = rowNumberFormat.format(row);
    final intl.NumberFormat colNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String colString = colNumberFormat.format(col);

    return 'Zelle $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Spalte löschen';

  @override
  String get csvDeleteRow => 'Zeile löschen';

  @override
  String get csvEditorTitle => 'Tabellen-Editor';

  @override
  String get csvExportCsv => 'Als CSV exportieren';

  @override
  String get csvExportPdf => 'Als PDF exportieren';

  @override
  String get csvFilterHint => 'Filter (Zeilen filtern)';

  @override
  String get csvFormulaHint =>
      'Hinweis: Beginnt der Inhalt mit =, +, - oder @, wird er beim Export als Text neutralisiert.';

  @override
  String get csvFormulaWarning =>
      'Einige Zellen beginnen mit =, +, - oder @. Beim Speichern und Exportieren werden sie als Text neutralisiert, damit Tabellenprogramme sie nicht als Formel ausführen.';

  @override
  String get csvFormulaWarningTitle => 'Formel-Schutz aktiv';

  @override
  String csvMetaInfo(String delimiter, String encoding, int rows, int cols) {
    final intl.NumberFormat rowsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rowsString = rowsNumberFormat.format(rows);
    final intl.NumberFormat colsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String colsString = colsNumberFormat.format(cols);

    return 'Trennzeichen: $delimiter · Kodierung: $encoding · $rowsString Zeilen · $colsString Spalten';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Vorschau auf die ersten $countString Zeilen begrenzt.';
  }

  @override
  String get csvSortAsc => 'Aufsteigend sortieren';

  @override
  String get csvSortDesc => 'Absteigend sortieren';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Die Tabelle hat $cellsString Zellen — der Editor unterstützt höchstens $maxString Zellen.';
  }

  @override
  String get docEditRaw => 'Rohtext bearbeiten';

  @override
  String get docFind => 'Suchen';

  @override
  String get docFindHint => 'Suchtext';

  @override
  String get docFindNext => 'Weiter';

  @override
  String get docFindPrevious => 'Zurück';

  @override
  String get docNoMatches => 'Keine Treffer';

  @override
  String get docReplace => 'Ersetzen';

  @override
  String get docReplaceAll => 'Alle ersetzen';

  @override
  String get docReplaceHint => 'Ersetzung';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Ersetzungen vorgenommen.';
  }

  @override
  String get docxStructExportDocx => 'Als DOCX exportieren';

  @override
  String get docxStructExportPdf => 'Als PDF exportieren';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Überschrift $levelString';
  }

  @override
  String get docxStructHint =>
      'Tippe auf einen Block, um seinen Text zu ändern. Formatierung und Bilder bleiben erhalten.';

  @override
  String get docxStructListItem => 'Listeneintrag';

  @override
  String get docxStructParagraph => 'Absatz';

  @override
  String docxStructTable(int rows, int cols) {
    final intl.NumberFormat rowsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rowsString = rowsNumberFormat.format(rows);
    final intl.NumberFormat colsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String colsString = colsNumberFormat.format(cols);

    return 'Tabelle ($rowsString Zeilen, $colsString Spalten)';
  }

  @override
  String docxStructCell(int row, int col) {
    final intl.NumberFormat rowNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rowString = rowNumberFormat.format(row);
    final intl.NumberFormat colNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String colString = colNumberFormat.format(col);

    return 'Zelle $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Struktur-Editor';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Das Dokument hat $paragraphsString Absätze — der Struktur-Editor unterstützt höchstens $maxString Absätze.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Die CSV-Datei enthält ein nicht geschlossenes Anführungszeichen.';

  @override
  String get errTextOddUtf16Length =>
      'Die Textdatei ist beschädigt (ungerade Byte-Anzahl für UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Ein Eintrag im Archiv ist zu groß.';

  @override
  String get errZipInvalid => 'Das Archiv ist kein gültiges ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Das Archiv hat ein verdächtiges Kompressionsverhältnis und wurde abgelehnt.';

  @override
  String get errZipTooLarge => 'Das Archiv ist insgesamt zu groß.';

  @override
  String get errZipTooManyEntries => 'Das Archiv enthält zu viele Einträge.';

  @override
  String get errZipUnsafeName =>
      'Das Archiv enthält einen unsicheren Dateinamen und wurde abgelehnt.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodierung: $encoding · Zeilenende: $lineEnding · Version $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importiert';

  @override
  String get extDocLegacyFormat =>
      'Dieses alte Format (.doc/.odt) kann nur gespeichert und weitergegeben werden. Zum Bearbeiten bitte zuerst in ein modernes Format umwandeln (z. B. DOCX).';

  @override
  String get extDocLegacyTitle => 'Altes Format — nur Anzeige';

  @override
  String get extDocOpenEditor => 'Im Editor öffnen (Kodierung bleibt erhalten)';

  @override
  String get extDocProvenanceTitle => 'Herkunft';

  @override
  String get extDocReadFailed => 'Die Datei konnte nicht gelesen werden.';

  @override
  String get extDocRedo => 'Wiederholen';

  @override
  String get extDocSaveBackFailed =>
      'Zurückspeichern ins Original ist fehlgeschlagen — die Tresor-Kopie wurde gespeichert.';

  @override
  String get extDocSaveBackNoGrant =>
      'Keine Schreibberechtigung für das Original — die Tresor-Kopie wurde gespeichert.';

  @override
  String get extDocSaveToOriginal => 'Im Original speichern';

  @override
  String get extDocSavedToOriginal => 'Im Original und im Tresor gespeichert.';

  @override
  String get extDocTooLarge => 'Die Datei ist zu groß zum Öffnen.';

  @override
  String get extDocTooLargeForEditor => 'Die Datei ist zu groß für den Editor.';

  @override
  String get extDocUndo => 'Rückgängig';

  @override
  String get extDocUnsupported =>
      'Dieses Format kann nur gespeichert und weitergegeben werden.';

  @override
  String get extDocVersionLabel => 'Version';
}
