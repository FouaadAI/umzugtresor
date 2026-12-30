// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get add => 'Toevoegen';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Bij $countString overdracht(en) zijn er geen componenthashes beschikbaar (oude gegevens) — daar geldt alleen het totaalresultaat van de keten.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Afwijkende component(en): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Overdracht $label ($id): keten komt NIET overeen.';
  }

  @override
  String get auditChainNone =>
      'Geen ondertekende overdrachten aanwezig — niets te controleren.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Alle $totalString ondertekende overdracht(en) geverifieerd (ketenhash en, waar aanwezig, componenthashes komen overeen).';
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

    return '$okString van $totalString ondertekende overdracht(en) geverifieerd, $failuresString met afwijking/fout. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ondertekende overdracht(en) aanwezig, maar de verificatie was in deze context niet beschikbaar.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Overdracht $id: verificatie mislukt ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'De integriteitscontrole kon niet worden uitgevoerd ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Daarnaast $countString schending(en) van vreemde sleutels (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check leverde geen resultaat op.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (letterlijk). PRAGMA foreign_key_check: geen schendingen. Schemaversie $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Herstel een back-up uit een intact bestand.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check meldde: $violations';
  }

  @override
  String get auditFilesClean => 'Geen verweesde en geen ontbrekende bestanden.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString database-item(s) zonder bestand (ontbrekend): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString verweesd(e) bestand(en) zonder database-item. ';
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

    return '$onDiskString bestand(en) in de mediamap, $referencedString gerefereerde paden, $thumbnailsString thumbnail(s) (afgeleid, zonder eigen verwijzing). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString indexregel(s) verwijzen naar records die niet meer bestaan (verouderde zoekresultaten mogelijk).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Het FTS5-commando „integrity-check“ meldde een fout.';

  @override
  String get auditFtsIntegrityOk =>
      'Het FTS5-commando „integrity-check“ is succesvol uitgevoerd (interne indexstructuur in orde).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Het FTS5-commando „integrity-check“ wordt niet ondersteund door de meegeleverde SQLite-versie — in plaats daarvan is de verwijzingsvergelijking hieronder gecontroleerd.';

  @override
  String get auditFtsMissing =>
      'De FTS5-tabel „search_index“ bestaat niet — de volledige-tekstzoekopdracht valt terug op de langzamere LIKE-zoekopdracht.';

  @override
  String get auditFtsNoDangling =>
      'Geen indexregels verwijzen naar verwijderde records.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Indexregels: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Alle $totalString bestanden met opgeslagen hash zijn gecontroleerd (geen steekproefbeperking nodig).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString bestand(en) komen NIET overeen met de opgeslagen hash of ontbreken: $list';
  }

  @override
  String get auditHashesNone =>
      'Geen bestanden met opgeslagen SHA-256 aanwezig — niets te controleren.';

  @override
  String get auditHashesOkSuffix => 'Alle gecontroleerde hashes komen overeen.';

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

    return 'Steekproef van $checkedString bestanden (van $totalString bestanden met opgeslagen hash; beperking tot $limitString om prestatieredenen, selectie in padvolgorde — de overige $restString bestanden maakten geen deel uit van de steekproef).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Offline-modus afdwingen“ staat AAN: de updatecontrole is volledig geblokkeerd, er vindt helemaal geen internettoegang plaats.';

  @override
  String get auditOfflineNotForced =>
      '„Offline-modus afdwingen“ staat UIT: het enige netwerkgebruik van de app blijft de optionele updatecontrole; alle functies werken offline.';

  @override
  String get auditPermBootPurpose =>
      'Herinneringen na het opnieuw opstarten van het apparaat opnieuw plannen.';

  @override
  String get auditPermCameraPurpose => 'QR-scan en foto\'s in de app.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString machtigingen zijn in het manifest gedeclareerd. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Alleen voor de updatecontrole (klein versiebestand).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Tijdens runtime niet afzonderlijk controleerbaar (geen mechanisme beschikbaar) — alleen gedeclareerd.';

  @override
  String get auditPermNotificationsPurpose =>
      'Lokale herinneringen aan deadlines.';

  @override
  String get auditPermRuntimeDenied => 'Runtimestatus: NIET verleend.';

  @override
  String get auditPermRuntimeGranted => 'Runtimestatus: verleend.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Runtimestatus kan hier niet worden opgevraagd.';

  @override
  String get auditPermRuntimeUnknown =>
      'Runtimestatus kan niet worden bepaald.';

  @override
  String get auditPermVibratePurpose => 'Trilling bij meldingen.';

  @override
  String get auditReasonHashDiffers => 'Hash wijkt af';

  @override
  String get auditReasonMissing => 'Bestand ontbreekt';

  @override
  String get auditReasonUnreadable => 'niet leesbaar';

  @override
  String get auditSourceDefectPhoto => 'Gebrekenfoto';

  @override
  String get auditSourceMeterPhoto => 'Meterfoto';

  @override
  String get auditSourceMoveCasePhoto => 'Retour-/schadefoto';

  @override
  String get auditSourceSignature => 'Opgeslagen handtekening (SVG)';

  @override
  String get auditSourceVaultDocument => 'Kluisdocument';

  @override
  String get auditTitleDbIntegrity => 'Database-integriteit';

  @override
  String get auditTitleFileHashes => 'Bestandshashes (SHA-256)';

  @override
  String get auditTitleFiles => 'Bestandsvergelijking';

  @override
  String get auditTitleFts => 'Zoekindex (FTS5)';

  @override
  String get auditTitleHashChain => 'Hashketen van ondertekende overdrachten';

  @override
  String get auditTitleOfflineMode => 'Offline-modus';

  @override
  String get auditTitlePermissions => 'Machtigingen';

  @override
  String get auditTitleUpdateCheck => 'Laatste updatecontrole';

  @override
  String get auditUpdateNotStored =>
      'Niet opgeslagen: de app slaat het tijdstip en resultaat van de updatecontrole momenteel niet permanent op — het resultaat is alleen tijdens de lopende sessie zichtbaar in de Instellingen („Controleren op updates“). Een eerder tijdstip kan daarom eerlijk gezegd niet worden weergegeven.';

  @override
  String get backup => 'Back-up';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Bevestig hieronder: wachtwoord kwijt = back-up kwijt.';

  @override
  String get backupContinue => 'Doorgaan';

  @override
  String get backupContinueWithout => 'Doorgaan zonder';

  @override
  String get backupCreateFull => 'Versleutelde volledige back-up maken';

  @override
  String get backupCreatePartial => 'Versleutelde gedeeltelijke back-up maken';

  @override
  String get backupEnterPasswordFirst => 'Voer eerst het back-upwachtwoord in.';

  @override
  String get backupExportCancelled =>
      'Back-up staat in de app-map (export geannuleerd).';

  @override
  String get backupFailed => 'Back-up mislukt';

  @override
  String get backupFreeSpaceNote =>
      'Controleer vóór het maken of er op de bestemming voldoende vrije ruimte is — de vrije ruimte kan vanuit de app niet betrouwbaar worden opgevraagd.';

  @override
  String get backupFromNewerVersion =>
      'Deze back-up is afkomstig van een nieuwere app-versie. Werk eerst de app bij — er is niets gewijzigd.';

  @override
  String get backupFullSelectionNote =>
      'Alle gebieden geselecteerd: er wordt een volledige back-up gemaakt.';

  @override
  String get backupLoadingOverview => 'Inventaris wordt gelezen …';

  @override
  String get backupLossCheckbox =>
      'Ik begrijp het: als ik het wachtwoord verlies, is de back-up definitief verloren.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor slaat niets op servers op. De versleutelde back-up is de enige beveiliging. Zonder wachtwoord kan niemand de back-up openen — ook de support niet. Wachtwoord kwijt = back-up kwijt.';

  @override
  String get backupNoCloudTitle => 'Geen cloudback-up';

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

    return '$area: $recordsString records, $mediaString mediabestanden ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Database: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Geschatte benodigde opslagruimte voor de selectie: $size (schatting)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Geschatte benodigde opslagruimte voor de selectie: $size (schatting, bovengrens — een gedeeltelijke back-up is meestal kleiner)';
  }

  @override
  String get backupOverviewLoadFailed => 'Overzicht kon niet worden geladen';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'App-versie $appVersion · Databaseschema $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'De gebieden $areas zijn uit de back-up overgenomen. Alle andere gebieden zijn ongewijzigd. De app hoeft niet opnieuw te worden gestart.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Gedeeltelijk herstel voltooid';

  @override
  String get backupPartialSelectionNote =>
      'Gedeeltelijke back-up: alleen de geselecteerde gebieden gaan in de back-up; bij herstel blijven alle andere gebieden ongewijzigd.';

  @override
  String get backupPasswordLabel => 'Back-upwachtwoord (min. 10 tekens)';

  @override
  String get backupPasswordRepeatLabel => 'Wachtwoord herhalen';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Wachtwoordsterkte: $strengthString van 4';
  }

  @override
  String get backupPasswordsMismatch => 'De wachtwoorden komen niet overeen.';

  @override
  String get backupPickFile => 'Back-upbestand kiezen en voorbeeld bekijken';

  @override
  String get backupRestoreAborted =>
      'Herstel geannuleerd — er is niets gewijzigd.';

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

    return 'Verhuizingen: $movesString, documenten: $documentsString, mediabestanden: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Je bestaande gegevens zijn niet vervangen.';

  @override
  String get backupRestoreDoneMessage =>
      'Sluit de app nu volledig af en start deze opnieuw, zodat de herstelde database wordt geopend.';

  @override
  String get backupRestoreDoneTitle => 'Herstel voltooid';

  @override
  String get backupRestoreFullNote =>
      'De huidige gegevens worden eerst in de app-map opgeslagen en daarna door de back-up vervangen. ';

  @override
  String get backupRestoreFullTitle => 'Back-up herstellen?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Gemaakt op $createdAt\nApp-versie $appVersion, schema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Opmerking: er wordt doorgegaan zonder veiligheidskopie.';

  @override
  String get backupRestoreOperation => 'Herstel';

  @override
  String get backupRestorePartialNote =>
      'Alleen de opgenomen gebieden worden vervangen; alle andere gegevens blijven ongewijzigd. ';

  @override
  String get backupRestorePartialTitle => 'Gedeeltelijke back-up herstellen?';

  @override
  String get backupRestorePasswordLabel => 'Wachtwoord van de back-up';

  @override
  String get backupRestoreSafetyOffer =>
      'Vooraf wordt een veiligheidsback-up van je huidige inventaris aangeboden.';

  @override
  String get backupRestoreScopeFull => 'Volledige back-up';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Omvang: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Gedeeltelijke back-up ($areas)';
  }

  @override
  String get backupRestoreSection => 'Back-up herstellen';

  @override
  String get backupSafetyCreated =>
      'Er is een veiligheidsback-up van de huidige inventaris in de app-map gemaakt.';

  @override
  String get backupSafetyPasswordLabel =>
      'Wachtwoord voor de veiligheidsback-up';

  @override
  String get backupSafetyText =>
      'Vóór het herstel kan de huidige inventaris als aparte volledige back-up (bestandsnaam met „sicherheit“) worden opgeslagen. Zo kan het herstel ongedaan worden gemaakt.';

  @override
  String get backupSafetyTitle => 'Veiligheidsback-up maken?';

  @override
  String get backupSaveAndContinue => 'Opslaan & doorgaan';

  @override
  String get backupSaved =>
      'Back-up opgeslagen. Bewaar bestand en wachtwoord apart en op een veilige plaats.';

  @override
  String get backupSelectAreaRequired => 'Selecteer minstens één gebied.';

  @override
  String get backupShared => 'Back-up is gedeeld.';

  @override
  String get backupSignatureNote =>
      'Opmerking over de ondertekening: de app zelf kan niet betrouwbaar herkennen of deze installatie een testversie of een regulier ondertekende versie is. Als deze installatie nog een testversie is, kan een later regulier ondertekende versie niet eenvoudig daaroverheen worden geïnstalleerd — maak dan eerst een back-up, verwijder de oude versie en herstel de back-up in de nieuwe versie.';

  @override
  String get backupStep1Overview => 'Stap 1: Overzicht';

  @override
  String get backupStep2Areas => 'Stap 2: Gebieden kiezen';

  @override
  String get backupStep3Password => 'Stap 3: Wachtwoord';

  @override
  String get backupStep4Create => 'Stap 4: Maken & exporteren';

  @override
  String get backupTitle => 'Back-up & herstel';

  @override
  String get backupUnderstood => 'Begrepen';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Wachtwoord onjuist of bestand beschadigd — er is niets gewijzigd.';

  @override
  String get boxAddItem => 'Voorwerp toevoegen';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString voorwerpen',
      one: '1 voorwerp',
    );
    return 'De doos wordt met $_temp0 definitief verwijderd. Het doosnummer wordt niet opnieuw gebruikt.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Doos $numberString verwijderen?';
  }

  @override
  String get boxDeleteTooltip => 'Doos verwijderen';

  @override
  String get boxHistoryEmpty => 'Nog geen statuswijzigingen geregistreerd.';

  @override
  String get boxHistoryError => 'Geschiedenis kon niet worden geladen.';

  @override
  String get boxHistoryLoading => 'Geschiedenis wordt geladen …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ wordt uit de doos verwijderd.';
  }

  @override
  String get boxItemDeleteTitle => 'Voorwerp verwijderen?';

  @override
  String get boxItemDeleteTooltip => 'Voorwerp verwijderen';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontage: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontage (optioneel)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nDeurbreedte: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Deurbreedte (cm, optioneel)';

  @override
  String get boxItemEditTitle => 'Voorwerp bewerken';

  @override
  String get boxItemEditTooltip => 'Voorwerp bewerken';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Geschatte waarde: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Statusgeschiedenis';

  @override
  String get boxItemNameLabel => 'Naam *';

  @override
  String get boxItemNotesLabel => 'Notitie';

  @override
  String get boxItemQuantityLabel => 'Aantal';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Aantal: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nTrappenhuis/toegang: $note';
  }

  @override
  String get boxItemStairsLabel => 'Trappenhuis / toegang (optioneel)';

  @override
  String get boxItemStatusDamaged => 'beschadigd';

  @override
  String get boxItemStatusMissing => 'ontbreekt';

  @override
  String get boxItemStatusPacked => 'ingepakt';

  @override
  String get boxItemStatusUnpacked => 'uitgepakt';

  @override
  String get boxItemValueLabel => 'Geschatte waarde (optioneel)';

  @override
  String get boxItemsEmpty => 'Nog geen voorwerpen in deze doos.';

  @override
  String get boxItemsTotalLabel => 'Som van geschatte waarden';

  @override
  String get boxLabelField => 'Etiket';

  @override
  String get boxNotFound => 'Doos niet gevonden.';

  @override
  String get boxNotesField => 'Notities';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Doos $numberString';
  }

  @override
  String get boxOpenFirst => 'Meteen openen';

  @override
  String get boxOpenFirstHint =>
      'Deze doos is op de bestemming als eerste nodig (badge in de dozenlijst).';

  @override
  String get boxRoomField => 'Bestemmingskamer';

  @override
  String get boxSaveButton => 'Doos opslaan';

  @override
  String get boxSavedMessage => 'Doos opgeslagen.';

  @override
  String get boxSectionItems => 'Voorwerpen';

  @override
  String get boxSegPacking => 'Inpakken';

  @override
  String get boxSegSealed => 'Dicht';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Uitgepakt';

  @override
  String get boxStatusHistoryTitle => 'Statusgeschiedenis van de doos';

  @override
  String get boxStatusPacking => 'wordt ingepakt';

  @override
  String get boxStatusSealed => 'verzegeld';

  @override
  String get boxStatusTransit => 'in transport';

  @override
  String get boxStatusUnpacked => 'uitgepakt';

  @override
  String boxTargetPrefix(String room) {
    return 'Bestemming: $room';
  }

  @override
  String get boxTitle => 'Doos';

  @override
  String get boxesAddLabel => 'Doos';

  @override
  String get boxesEmpty =>
      'Nog geen dozen. Maak de eerste doos aan — het nummer en de QR-code worden automatisch toegewezen.';

  @override
  String get boxesNoOpenFirst =>
      'Geen dozen gemarkeerd als meteen openen. De markering wordt in de doos ingesteld.';

  @override
  String get boxesOnlyOpenFirst => 'Alleen dozen die meteen geopend worden';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString van $totalString dozen';
  }

  @override
  String get boxesOpenFirstHint =>
      'Toon dozen die op de bestemming als eerste worden geopend';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString van $totalString dozen ingepakt';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Inpakpercentage per bestemmingskamer';

  @override
  String get boxesTitle => 'Dozen';

  @override
  String get cancel => 'Annuleren';

  @override
  String get cancelPkgCreateAction => 'Aanmaken';

  @override
  String get cancelPkgCreateTitle => 'Opzegpakket aanmaken';

  @override
  String get cancelPkgDeleteMessage =>
      'Het pakket wordt met zijn verzendbewijs verwijderd. Contract en opzegconcept blijven bewaard.';

  @override
  String get cancelPkgDeleteTitle => 'Opzegpakket verwijderen?';

  @override
  String get cancelPkgDraftDeleted => 'Concept is verwijderd';

  @override
  String get cancelPkgEditTitle => 'Opzegpakket bewerken';

  @override
  String get cancelPkgEmpty => 'Nog geen opzegpakket voor dit contract.';

  @override
  String get cancelPkgFab => 'Pakket';

  @override
  String cancelPkgForTitle(String title) {
    return 'Voor: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Naar het sjablonengebied';

  @override
  String get cancelPkgIntro =>
      'De app verzendt niets. Het pakket documenteert alleen je eigen verzending van de opzegging — concept, verzendwijze, datum en trackingnummer op één plek.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Opzegging: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Verzending: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Trackingnummer: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Opzegpakketten konden niet worden geladen';

  @override
  String get cancelPkgNewTemplateAction =>
      'Nieuwe opzegging in het sjablonengebied maken';

  @override
  String get cancelPkgNoDraft =>
      'Nog geen opzegconcept aanwezig. Maak eerst een opzegging in het sjablonengebied — het pakket kan ook zonder concept worden aangemaakt en later worden gekoppeld.';

  @override
  String get cancelPkgNoSendNote =>
      'De app verzendt de opzegging niet — het pakket documenteert alleen je eigen verzending.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (ander sjabloon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Verzenddatum';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' op $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Verzendwijze';

  @override
  String get cancelPkgSentViaNone => 'Nog niet verzonden';

  @override
  String get cancelPkgSentViaPersonal => 'Persoonlijk overhandigd';

  @override
  String get cancelPkgSentViaPortal => 'Online portaal';

  @override
  String get cancelPkgSentViaPost => 'Post';

  @override
  String get cancelPkgStatusAcknowledged => 'Bevestigd';

  @override
  String get cancelPkgStatusCancelled => 'Geannuleerd';

  @override
  String get cancelPkgStatusDraft => 'Concept';

  @override
  String get cancelPkgStatusSent => 'Verzonden';

  @override
  String get cancelPkgTemplateLabel => 'Opzegging (sjabloonconcept)';

  @override
  String get cancelPkgTitle => 'Opzegpakket';

  @override
  String get cancelPkgTrackingLabel =>
      'Trackingnummer (vrije tekst, optioneel)';

  @override
  String get cancelPkgWithoutDraft => 'Zonder concept';

  @override
  String get checklistAddTask => 'Taak';

  @override
  String get checklistCategoryAdmin => 'Instanties & inschrijving';

  @override
  String get checklistCategoryContracts => 'Contracten';

  @override
  String get checklistCategoryFinance => 'Financiën';

  @override
  String get checklistCategoryHome => 'Woning & inpakken';

  @override
  String get checklistCategoryOther => 'Overig';

  @override
  String get checklistCustomTaskTitle => 'Eigen taak';

  @override
  String get checklistDisclaimer =>
      'Deadlines (bijv. inschrijving) zijn gebruikelijke richtwaarden en verschillen per gemeente — controleer dit lokaal. Geen juridisch advies.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · te voldoen $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Geen taken aanwezig.';

  @override
  String get checklistFieldCategory => 'Categorie';

  @override
  String get checklistFieldDescription => 'Beschrijving';

  @override
  String get checklistFieldOffsetHelper =>
      'bijv. -14 = 14 dagen ervoor, 7 = erna';

  @override
  String get checklistFieldOffsetLabel =>
      'Dagen ten opzichte van de verhuisdag';

  @override
  String get checklistFieldTitle => 'Titel *';

  @override
  String get checklistNoMovingDay =>
      'Geen verhuisdag ingesteld — deadlines worden zonder datum weergegeven. Voer de verhuisdag in bij de verhuizing.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Offset $daysString dagen';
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

    return 'Voortgang: $doneString van $totalString';
  }

  @override
  String get checklistTitle => 'Checklist';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Fout';

  @override
  String get commonGenericError =>
      'Dat is helaas niet gelukt. Probeer het opnieuw.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation mislukt.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation mislukt: $detail';
  }

  @override
  String get commonRetry => 'Opnieuw proberen';

  @override
  String get commonShowFullText => 'Volledige tekst tonen';

  @override
  String get commonShowLess => 'Minder tonen';

  @override
  String commonSomethingWrong(String error) {
    return 'Er is iets misgegaan.\n$error';
  }

  @override
  String get composeAddPage => 'Pagina toevoegen';

  @override
  String get composeCreateAndSave => 'PDF maken en in de kluis opslaan';

  @override
  String get composeCreateFailed => 'Maken mislukt';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagina\'s',
      one: '1 pagina',
    );
    return 'PDF gemaakt en in de kluis opgeslagen ($_temp0, SHA-256: $hash). Deze kan via de documentenlijst in de viewer worden geopend.';
  }

  @override
  String get composeDeleteElement => 'Element verwijderen';

  @override
  String get composeDeletePage => 'Pagina verwijderen';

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
      other: '$countString elementen',
      one: '1 element',
    );
    return 'Pagina $pageString met $_temp0 wordt uit de compositie verwijderd.';
  }

  @override
  String get composeDeletePageTitle => 'Pagina verwijderen?';

  @override
  String get composeEditText => 'Tekst bewerken';

  @override
  String get composeElementsHeading =>
      'Elementen van de pagina (tekenvolgorde):';

  @override
  String get composeEnterTitle => 'Voer een titel in.';

  @override
  String get composeExportExtra => 'Gemaakte PDF aanvullend exporteren';

  @override
  String get composeExportExtraSaved => 'PDF aanvullend opgeslagen.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagina\'s',
      one: '1 pagina',
    );
    return 'vult ca. $_temp0 van dit formaat bij deze lettergrootte';
  }

  @override
  String get composeFormatLabel => 'Formaat:';

  @override
  String get composeFullTextExported =>
      'Er wordt altijd de volledige tekst geëxporteerd.';

  @override
  String get composeFullTextNote =>
      'Er wordt altijd de volledige tekst overgenomen en geëxporteerd — het veld toont bij lange tekst slechts een fragment.';

  @override
  String get composeLandscape => 'Liggend formaat';

  @override
  String get composeMoveUpDraw => 'Omhoog (eroverheen tekenen)';

  @override
  String get composeNewPdf => 'Nieuwe PDF';

  @override
  String get composeNoElements => 'Nog geen elementen — hierboven toevoegen.';

  @override
  String get composeOverflowWarning =>
      'Waarschuwing: het tekstblok loopt over de onderste paginarand heen. De export tekent het zoals ingevoerd — controleer positie of grootte.';

  @override
  String get composePageBack => 'Pagina naar achteren';

  @override
  String get composePageForward => 'Pagina naar voren';

  @override
  String get composePortrait => 'Staand formaat';

  @override
  String get composeRedo => 'Opnieuw uitvoeren';

  @override
  String get composeTextBlock => 'Tekstblok';

  @override
  String get composeTextMultilineLabel => 'Tekst (meerdere regels mogelijk)';

  @override
  String composeTextPreview(String preview) {
    return 'Tekst: $preview';
  }

  @override
  String get composeTitleInVault => 'Titel in de kluis';

  @override
  String get composeToggleVisibility =>
      'Tonen/verbergen (verborgen elementen worden niet geëxporteerd)';

  @override
  String get composeUndo => 'Ongedaan maken';

  @override
  String get composeWrapNote =>
      'De tekst wordt in het blok afgebroken. Bindend is de afbreking van het PDF-lettertype bij de export — het voorbeeld kan minimaal afwijken.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString afgebroken regels',
      one: '1 afgebroken regel',
    );
    return 'ca. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Kosten invoeren';

  @override
  String get costsAddItem => 'Post toevoegen';

  @override
  String get costsAddLabel => 'Kosten';

  @override
  String costsBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budget overschreden met $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (verschil: B − A)';
  }

  @override
  String get costsCompareLoading => 'Vergelijking wordt geladen …';

  @override
  String get costsCompareTitle => 'Scenario\'s vergelijken';

  @override
  String get costsCreate => 'Aanmaken';

  @override
  String get costsCreateScenario => 'Scenario aanmaken';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Het item „$title“ wordt verwijderd.';
  }

  @override
  String get costsDeleteEntryTitle => 'Item verwijderen?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Het scenario „$name“ wordt met alle posten verwijderd.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Scenario verwijderen?';

  @override
  String get costsDeleteScenarioTooltip => 'Scenario verwijderen';

  @override
  String get costsEmpty =>
      'Nog geen kosten vastgelegd. Voer hier verhuiskosten in — met bonfoto, indien aanwezig.';

  @override
  String get costsFieldAmount => 'Bedrag (uitgave)';

  @override
  String get costsFieldAmountPlain => 'Bedrag';

  @override
  String get costsFieldDate => 'Datum';

  @override
  String get costsFieldKind => 'Soort';

  @override
  String get costsFieldName => 'Naam *';

  @override
  String get costsFieldTitle => 'Omschrijving *';

  @override
  String costsIncome(String amount) {
    return 'Inkomsten: $amount';
  }

  @override
  String get costsInvalidAmount => 'Voer een geldig bedrag in.';

  @override
  String get costsItemDeleteTooltip => 'Post verwijderen';

  @override
  String get costsItemsError => 'Posten konden niet worden geladen.';

  @override
  String get costsLoading => 'Laden …';

  @override
  String get costsNoBudget =>
      'Geen budget ingesteld — voer een budget in bij de verhuizing om de voortgangsbalk te zien.';

  @override
  String get costsNoReceipt => 'Geen bonfoto';

  @override
  String get costsOnlyInA => 'alleen in A';

  @override
  String get costsOnlyInB => 'alleen in B';

  @override
  String get costsReceiptButton => 'Bon';

  @override
  String get costsReceiptPresent => 'Bonfoto aanwezig';

  @override
  String get costsScenarioA => 'Scenario A';

  @override
  String get costsScenarioAlternative => 'Alternatief scenario';

  @override
  String get costsScenarioB => 'Scenario B';

  @override
  String get costsScenarioEstimate => 'Kostenraming';

  @override
  String get costsScenarioInvoice => 'Factuur';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scenario\'s',
      one: '1 scenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Raming, factuur en alternatieven vergelijken';

  @override
  String get costsScenariosTitle => 'Kostenscenario\'s';

  @override
  String get costsSumLabel => 'Som';

  @override
  String get costsTitle => 'Kosten & budget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Totale uitgaven: $amount';
  }

  @override
  String get costsTotalLabel => 'Totaal';

  @override
  String get customRemindersBody =>
      'Lokale meldingen vóór de opzegdag of het einde van het contract. Leeg = geen eigen herinneringen.';

  @override
  String get customRemindersEmpty => 'Geen eigen herinneringen.';

  @override
  String get customRemindersTitle => 'Eigen herinneringen';

  @override
  String get dashboardActiveMove => 'Actieve verhuizing';

  @override
  String get dashboardBackupOld => 'Laatste back-up is meer dan 30 dagen oud';

  @override
  String get dashboardBackupWarning =>
      'Zonder back-up zijn je gegevens weg als je je apparaat kwijtraakt. Maak een versleutelde .utvault-back-up.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Opzeggen: $title';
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

    return 'Checklist: $doneString van $totalString voltooid';
  }

  @override
  String get dashboardLastHandover => 'Laatste overdracht';

  @override
  String dashboardMovingDay(String date) {
    return 'Verhuisdag: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Volgende deadlines';

  @override
  String get dashboardNoActiveMove => 'Geen actieve verhuizing';

  @override
  String get dashboardNoActiveMoveHint =>
      'Maak een verhuizing aan om dozen en de checklist te gebruiken.';

  @override
  String get dashboardNoBackupYet => 'Nog geen back-up gemaakt';

  @override
  String get dashboardNoDeadlines => 'Geen deadlines aanwezig.';

  @override
  String get dashboardNoHandover => 'Nog geen overdracht';

  @override
  String get dashboardSignedSuffix => ' · ondertekend';

  @override
  String get dashboardTagline =>
      'Alles op dit apparaat — geen account, geen netwerk.';

  @override
  String get dashboardVaultCardText =>
      'Documenten, abonnementen met kostenprognose en de noodkaart vind je in het tabblad Kluis.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'over $daysString dagen te voldoen';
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
      other: 'Deadline verstreken ($daysString dagen geleden)',
      one: 'Deadline verstreken (1 dag geleden)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'vandaag te voldoen';

  @override
  String get deadlineTomorrow => 'morgen te voldoen';

  @override
  String get defectsFirstRecorded => 'voor het eerst vastgelegd';

  @override
  String get defectsHeader => 'Gebreken in de loop van de tijd';

  @override
  String get defectsNoPhotos => 'Geen foto\'s';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vastleggingen',
      one: '1 vastlegging',
    );
    return '$_temp0, eerst $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Foto $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Kamerstaat: $condition · Ernst: $severity';
  }

  @override
  String get defectsRoomConditionsHeader =>
      'Kamerstaten in de loop van de tijd';

  @override
  String get defectsSeverityMajor => 'aanzienlijk';

  @override
  String get defectsSeverityMinor => 'gering';

  @override
  String get defectsTimelineEmpty =>
      'Geen gebreken in de overdrachten van deze woning.';

  @override
  String get defectsTimelineTitle => 'Gebrekentijdlijn';

  @override
  String get delete => 'Verwijderen';

  @override
  String get depositAdd => 'Borg';

  @override
  String get depositAmountLabel => 'Borgbedrag *';

  @override
  String get depositCreateTitle => 'Borg aanmaken';

  @override
  String get depositDeadlineKindReturn => 'Terugbetaling borg';

  @override
  String get depositDeadlineKindUtilities => 'Servicekostenafrekening';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'De hier ingevoerde deadlines zijn van jou afkomstig. De app herinnert er alleen aan — ze controleert geen rechtspositie en geeft geen juridisch advies.';

  @override
  String get depositDeadlinesOwnTitle => 'Deadlines zijn eigen opgaven';

  @override
  String depositDeleteMessage(String amount) {
    return 'Het borgitem van $amount wordt met zijn documentkoppelingen verwijderd. De gekoppelde documenten zelf blijven in de kluis bewaard.';
  }

  @override
  String get depositDeleteTitle => 'Borg verwijderen?';

  @override
  String get depositDeleted => 'Borg verwijderd.';

  @override
  String get depositEditTitle => 'Borg bewerken';

  @override
  String get depositEmpty =>
      'Nog geen borg vastgelegd.\nLeg het bedrag, de betaalstatus en je deadlines vast — de app herinnert je eraan.';

  @override
  String depositHandoverLine(String address) {
    return 'Overdracht: $address';
  }

  @override
  String get depositHint =>
      'Opmerking: deadlines zijn je eigen opgaven. De app herinnert er alleen aan en geeft geen juridisch advies.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Gekoppelde documenten: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Gekoppelde kluisdocumenten';

  @override
  String get depositMemoTitle => 'Memopost borg';

  @override
  String get depositNextDeadline => 'Volgende deadline';

  @override
  String get depositNoVaultDocs =>
      'Geen documenten in de kluis. Leg bijv. eerst het borgbewijs in de kluis aan.';

  @override
  String get depositNotSet => 'niet ingesteld';

  @override
  String get depositNotesLabel => 'Notities';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sinds $daysString dagen achterstallig',
      one: 'sinds 1 dag achterstallig',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Betaald bedrag (optioneel)';

  @override
  String depositPaymentLine(String status) {
    return 'Betaling: $status';
  }

  @override
  String get depositPaymentOpen => 'open';

  @override
  String get depositPaymentPaid => 'volledig betaald';

  @override
  String get depositPaymentPartial => 'gedeeltelijk betaald';

  @override
  String get depositPaymentStatusLabel => 'Betaalstatus';

  @override
  String get depositRemoveDeadline => 'Deadline verwijderen';

  @override
  String get depositReturnDueLabel => 'Deadline terugbetaling (eigen opgave)';

  @override
  String depositReturnDueLine(String date) {
    return 'Terugbetaling vóór: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Terugbetaling: $status';
  }

  @override
  String get depositReturnOpen => 'open';

  @override
  String get depositReturnPartial => 'gedeeltelijk terugbetaald';

  @override
  String get depositReturnReturned => 'volledig terugbetaald';

  @override
  String get depositReturnStatusLabel => 'Terugbetalingsstatus';

  @override
  String get depositReturnWithheld => 'ingehouden';

  @override
  String get depositReturnedAmountLabel => 'Terugbetaald bedrag (optioneel)';

  @override
  String get depositSaved => 'Borg opgeslagen.';

  @override
  String depositTileTitle(String amount) {
    return 'Borg: $amount';
  }

  @override
  String get depositTitle => 'Borgkluis';

  @override
  String get depositUtilitiesDueLabel =>
      'Deadline servicekostenafrekening (eigen opgave)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Servicekostenafrekening vóór: $date';
  }

  @override
  String get diffValueNo => 'Nee';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString regels',
      one: '1 regel',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'geselecteerd';

  @override
  String get diffValueYes => 'Ja';

  @override
  String get docAddTitle => 'Document toevoegen';

  @override
  String get docAddedLabel => 'Toegevoegd';

  @override
  String get docCategory => 'Categorie';

  @override
  String get docContractEndLabel => 'Einde contract / vervaldatum';

  @override
  String docDeleteMessage(String title) {
    return 'Het document „$title“ en zijn bestand worden uit de kluis verwijderd.';
  }

  @override
  String get docDeleteTitle => 'Document verwijderen?';

  @override
  String get docDocxSaved => 'Document opgeslagen.';

  @override
  String get docDocxTextLevelText =>
      'Gewijzigde tekst neemt de opmaak van het eerste alineasegment (run) over. Tabellen en afbeeldingen blijven ongewijzigd bewaard, maar zijn niet bewerkbaar. Vóór het opslaan controleert de app het resultaat door het opnieuw te lezen.';

  @override
  String get docDocxTextLevelTitle => 'Tekstniveau van het Word-document';

  @override
  String get docDocxViewSubtitle =>
      'De alinea\'s van het document worden weergegeven. Via „Tekst bewerken“ (potloodpictogram bovenaan) kunnen de alineateksten worden gewijzigd; tabellen en afbeeldingen blijven ongewijzigd bewaard, maar zijn niet bewerkbaar.';

  @override
  String get docDocxViewTitle => 'Tekstweergave van het Word-document';

  @override
  String get docEditImage => 'Afbeelding bewerken';

  @override
  String get docEditInEditorTooltip => 'Bewerken in de editor';

  @override
  String get docEditMetadataTooltip => 'Metagegevens bewerken';

  @override
  String get docEditText => 'Tekst bewerken';

  @override
  String get docEditWordText => 'Word-tekst bewerken';

  @override
  String get docEmptyDocument => '(Leeg document)';

  @override
  String get docEmptyParagraphHint =>
      'Lege alinea — hier kan tekst worden ingevoegd';

  @override
  String get docExportAsDocx => 'Exporteren als DOCX';

  @override
  String get docExportAsMarkdown => 'Exporteren als Markdown';

  @override
  String get docExportAsPdf => 'Exporteren als PDF';

  @override
  String get docExportCancelled => 'Export geannuleerd.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export opgeslagen: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Export wordt gedeeld: $fileName';
  }

  @override
  String get docExportTooltip => 'Exporteren';

  @override
  String get docFallbackTitle => 'Document';

  @override
  String get docFileLoadFailed => 'Bestand kon niet worden geladen';

  @override
  String get docFileReplaced => 'Bestand vervangen';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Bestand vervangen: $size';
  }

  @override
  String get docFileSaved => 'Bestand opgeslagen.';

  @override
  String get docGuaranteeHint =>
      'Opmerking: de garantiedatum is je eigen opgave/schatting. De app kent de juridische situatie van jouw individuele geval niet — dit is geen juridisch advies en geen gecontroleerde deadline.';

  @override
  String get docGuaranteeUntilLabel => 'Garantie eindigt op (eigen opgave)';

  @override
  String get docImageCannotShow => 'Afbeelding kan niet worden weergegeven';

  @override
  String get docImageFallbackTitle => 'Afbeelding';

  @override
  String get docImageMissing => 'Afbeelding ontbreekt in de app-map';

  @override
  String get docImageNotLoaded =>
      'Deze afbeelding wordt niet geladen (geen netwerkafbeeldingen in de app).';

  @override
  String get docImportAnyFile =>
      'Willekeurig bestand importeren (alleen opslaan/delen)';

  @override
  String get docImportFileLabel =>
      'Bestand importeren (PDF/afbeelding/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Het bestand is geen geldig UTF-8-tekstbestand en kan niet worden bewerkt.';

  @override
  String get docInvalidUtf8View =>
      'Het bestand is geen geldig UTF-8-tekstbestand en kan niet worden weergegeven.';

  @override
  String get docLinkCreateAction => 'Koppelen';

  @override
  String get docLinkCreateTitle => 'Koppeling aanmaken';

  @override
  String get docLinkDeleteMessage =>
      'De koppeling wordt verwijderd. De documenten zelf blijven in de kluis.';

  @override
  String get docLinkDeleteTitle => 'Koppeling verwijderen?';

  @override
  String get docLinkDeleteTooltip => 'Koppeling verwijderen';

  @override
  String get docLinkDeletedDocument => 'Verwijderd document';

  @override
  String get docLinkFab => 'Koppeling';

  @override
  String get docLinkKindLabel => 'Soort';

  @override
  String get docLinkLabelHint => 'bijv. addendum nr. 2';

  @override
  String get docLinkLabelOptional => 'Omschrijving (optioneel)';

  @override
  String get docLinkLoadFailed => 'Koppelingen konden niet worden geladen';

  @override
  String get docLinkNoSecondDocument =>
      'Er is nog geen tweede document in de kluis waarmee dit document gekoppeld zou kunnen worden.';

  @override
  String get docLinkRelationCancellation => 'Opzegging';

  @override
  String get docLinkRelationInvoice => 'Factuur';

  @override
  String get docLinkRelationRelated => 'Overige verwijzing';

  @override
  String get docLinkRelationSupplement => 'Addendum / aanvulling';

  @override
  String get docLinkTargetLabel => 'Verwijst naar document';

  @override
  String get docLinksEmpty =>
      'Nog geen koppelingen.\nKoppel dit document bijv. aan zijn addendum, de bijbehorende opzegging of een factuur.';

  @override
  String get docLinksIncoming => 'Wordt naar verwezen door';

  @override
  String get docLinksIntro =>
      'De stamboom toont welke documenten bij elkaar horen — bijv. contract, addendum, opzegging en factuur.';

  @override
  String get docLinksNotOpened =>
      'Links worden niet geopend — de app werkt volledig offline.';

  @override
  String get docLinksOutgoing => 'Verwijst naar';

  @override
  String get docLinksTitle => 'Contractstamboom';

  @override
  String get docLinksTooltip => 'Contractstamboom (koppelingen)';

  @override
  String get docLoadFailed => 'Document kon niet worden geladen';

  @override
  String get docMimeTypeLabel => 'Bestandstype';

  @override
  String get docModifiedLabel => 'Laatst gewijzigd';

  @override
  String get docNextPage => 'Volgende pagina';

  @override
  String get docNoChanges => 'Geen wijzigingen.';

  @override
  String get docNoPreviewSubtitle =>
      'Het bestand is in de kluis opgeslagen (met hash en grootte) en kan worden gedeeld of via het deelmenu in een andere app worden geopend.';

  @override
  String get docNoPreviewTitle => 'Voor dit bestandstype is er geen voorbeeld';

  @override
  String get docNotFound => 'Document niet gevonden.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Uiterlijk opzeggen op: $deadline (einde contract: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Vóór het einde van het contract, in de gekozen eenheid.';

  @override
  String get docNoticePeriodLabel => 'Opzegtermijn';

  @override
  String get docOcrHelper =>
      'Plak hier tekst uit het document, zodat de volledige-tekstzoekopdracht deze kan vinden. Automatische tekstherkenning (OCR) volgt in een latere versie — deze heeft een meegeleverd model nodig, omdat de app voor zulke functies geen internet gebruikt.';

  @override
  String get docOcrLabel => 'Herkende tekst (optioneel)';

  @override
  String get docOpenInRichEditorTooltip => 'Openen in de rich-text-editor';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pagina $pageString van $totalString';
  }

  @override
  String get docPageRenderFailed => 'Pagina kon niet worden gerenderd';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Alinea $indexString';
  }

  @override
  String get docPrevPage => 'Vorige pagina';

  @override
  String get docPreview => 'Voorbeeld';

  @override
  String get docRawText => 'Ruwe tekst';

  @override
  String get docReminderActivate => 'Herinnering activeren';

  @override
  String get docReminderSubtitle =>
      'Lokale melding vóór de deadline (standaard 14 en 3 dagen ervoor, te wijzigen in de Instellingen). Geldt met dezelfde aanlooptijden ook voor de garantiedatum en de garantietermijndatum.';

  @override
  String get docRichReadError =>
      'Het rich-text-document kon niet worden gelezen.';

  @override
  String get docShareOpenOtherApp => 'Delen / openen in andere app';

  @override
  String get docShow => 'Tonen';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Grootte';

  @override
  String get docStatusActive => 'Actief';

  @override
  String get docStatusArchived => 'Gearchiveerd';

  @override
  String get docStatusCancelled => 'Opgezegd';

  @override
  String get docStatusHelper =>
      'Opgezegde en gearchiveerde documenten activeren geen herinneringen meer.';

  @override
  String get docTableAddColumn => 'Kolom';

  @override
  String get docTableAddRow => 'Rij';

  @override
  String get docTableApply => 'Toepassen';

  @override
  String get docTableCellHint => 'Cel';

  @override
  String get docTableEditTitle => 'Tabel bewerken';

  @override
  String get docTableFirstRowHeader => 'Eerste rij is koprij';

  @override
  String get docTableHeaderHint => 'Kop';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Kolom $indexString verwijderen';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Rij $indexString verwijderen';
  }

  @override
  String get docTextHint => 'Tekst van het document';

  @override
  String get docTitleLabel => 'Titel *';

  @override
  String get docTitlePlain => 'Titel';

  @override
  String get docUnknown => 'onbekend';

  @override
  String get docWarrantyUntilLabel => 'Garantie eindigt op';

  @override
  String get done => 'Klaar';

  @override
  String get edit => 'Bewerken';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tekens',
      one: '1 teken',
    );
    return '$_temp0 · Er wordt altijd de volledige tekst overgenomen en geëxporteerd.';
  }

  @override
  String get editorConvertNote =>
      'De tekst wordt volledig overgenomen en als nieuw rich-text-document opgeslagen — het origineel blijft ongewijzigd.';

  @override
  String get editorDiscard => 'Verwerpen';

  @override
  String get editorDiscardBody =>
      'Het document is gewijzigd, maar niet opgeslagen.';

  @override
  String get editorDiscardTitle => 'Wijzigingen verwerpen?';

  @override
  String get editorEditDocument => 'Document bewerken';

  @override
  String get editorEditTable => 'Tabel bewerken';

  @override
  String get editorExportDocx => 'Exporteren als DOCX';

  @override
  String get editorExportMarkdown => 'Exporteren als Markdown';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Exporteren als PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Export opgeslagen: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Export wordt gedeeld: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exporteren';

  @override
  String get editorFontHuge => 'Zeer groot';

  @override
  String get editorFontLarge => 'Groot';

  @override
  String get editorFontMonospace => 'Vaste breedte';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Klein';

  @override
  String get editorImageMissing => 'Afbeelding ontbreekt in de app-map';

  @override
  String get editorImageNotDisplayable =>
      'Afbeelding kan niet worden weergegeven';

  @override
  String get editorImageUnreadable => 'Afbeelding kon niet worden gelezen';

  @override
  String get editorInsertImage => 'Afbeelding invoegen';

  @override
  String get editorInsertTable => 'Tabel invoegen';

  @override
  String get editorKeepEditing => 'Verder bewerken';

  @override
  String get editorLinksOffline =>
      'Links worden niet geopend — de app werkt volledig offline.';

  @override
  String get editorLoadFailed => 'Document kon niet worden geladen';

  @override
  String get editorNewDocument => 'Nieuw document';

  @override
  String get editorNotRichText =>
      'Dit document is geen rich-text-document of is verwijderd.';

  @override
  String get editorNotUtf8 =>
      'Het bestand is geen geldig UTF-8-tekstbestand en kan niet worden omgezet.';

  @override
  String get editorOpenInEditor => 'Openen in de editor';

  @override
  String get editorPlaceholder => 'Tekst schrijven …';

  @override
  String get editorSaved => 'Document opgeslagen.';

  @override
  String get editorSaving => 'Opslaan …';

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

    return 'Tabel $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabel kon niet worden gelezen';

  @override
  String get editorTitleLabel => 'Titel';

  @override
  String get emergencyAllergiesLabel => 'Allergieën / intoleranties';

  @override
  String get emergencyBloodTypeLabel => 'Bloedgroep';

  @override
  String get emergencyContact1Label => 'Noodcontact 1 (naam, telefoon)';

  @override
  String get emergencyContact2Label => 'Noodcontact 2 (naam, telefoon)';

  @override
  String get emergencyContactsOnlySubject => 'Noodkaart — alleen noodcontacten';

  @override
  String get emergencyContactsOnlyText =>
      'Maakt een verkorte kaart om te delen die uitsluitend de naam en de twee noodcontacten bevat — geen bloedgroep, geen medicatie, geen verzekeringsgegevens.';

  @override
  String get emergencyContactsOnlyTitle => 'Export: alleen noodcontacten';

  @override
  String get emergencyInsuranceLabel => 'Zorgverzekering';

  @override
  String get emergencyMedicationsLabel => 'Medicatie';

  @override
  String get emergencyNameLabel => 'Naam';

  @override
  String get emergencyNotesLabel => 'Overige opmerkingen';

  @override
  String get emergencyPdfPreviewTab => 'PDF-voorbeeld';

  @override
  String get emergencyPolicyNumberLabel => 'Verzekerdennummer';

  @override
  String get emergencySaved => 'Noodkaart opgeslagen.';

  @override
  String get emergencySensitiveText =>
      'De noodkaart bevat gezondheidsgegevens. Ze blijft op het apparaat — deel de PDF alleen bewust met vertrouwde personen.';

  @override
  String get emergencySensitiveTitle => 'Gevoelige gegevens';

  @override
  String get emergencyShareContactsOnly => 'Alleen noodcontacten als PDF delen';

  @override
  String get emergencySharePdfTooltip => 'PDF delen';

  @override
  String get emergencyTitle => 'Noodkaart';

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

    return 'De back-up is afkomstig van een nieuwere app-versie (schema $backupVersionString, ondersteund: $supportedVersionString). Werk eerst de app bij.';
  }

  @override
  String get errCropEmpty => 'Het bijsnijdgebied is leeg.';

  @override
  String get errDocxInvalidZip =>
      'Het bestand is geen geldige DOCX (ZIP defect).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Het bestand is geen geldige DOCX ($entry ontbreekt).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Alinea $indexString bestaat niet ($totalString alinea\'s).';
  }

  @override
  String get errDocxUnreadable => 'Het DOCX-document kon niet worden gelezen.';

  @override
  String get errDocxValidationCountChanged =>
      'Validatie mislukt: het aantal alinea\'s is gewijzigd.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validatie mislukt: alinea $indexString is niet correct geschreven.';
  }

  @override
  String get errElementOutsidePage =>
      'Een element bevindt zich buiten de pagina.';

  @override
  String get errElementSizeInvalid => 'Een element heeft geen geldige grootte.';

  @override
  String get errFontSizePositive => 'De lettergrootte moet groter zijn dan 0.';

  @override
  String get errHandoverNotSigned => 'Deze overdracht is niet ondertekend.';

  @override
  String get errImageAspectInvalid =>
      'De beeldverhouding van de afbeelding is ongeldig.';

  @override
  String get errImageUnreadable =>
      'De afbeelding kon niet worden gelezen (onbekend of defect formaat).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Integriteitscontrole mislukt: $countString foto(\'s) komen niet overeen met de opgeslagen hash. Het protocol wordt niet ondertekend.';
  }

  @override
  String get errLinkCycle =>
      'Deze koppeling zou een kring in de contractstamboom creëren en wordt daarom geweigerd.';

  @override
  String get errLinkDocumentsMissing =>
      'Beide documenten van de koppeling moeten in de kluis aanwezig zijn.';

  @override
  String get errLinkDuplicate => 'Deze koppeling bestaat al.';

  @override
  String get errLinkSelfReference =>
      'Een document kan niet naar zichzelf verwijzen.';

  @override
  String get errLinkUnknownRelation => 'Onbekend koppelingstype.';

  @override
  String get errMergeMinTwo => 'Voor samenvoegen zijn minstens 2 PDF\'s nodig.';

  @override
  String get errNoPagesToMerge => 'Geen pagina\'s om samen te voegen.';

  @override
  String get errNoRedactAreas => 'Geen zwartmaakgebieden opgegeven.';

  @override
  String get errPageSizeInvalid => 'Het paginaformaat is ongeldig.';

  @override
  String get errPasswordTooShort =>
      'Het wachtwoord moet minstens 10 tekens lang zijn.';

  @override
  String get errSelectArea => 'Selecteer minstens één gebied.';

  @override
  String get errSelectObjects => 'Selecteer minstens één object.';

  @override
  String get errSignatureNameRequired =>
      'Geef een naam op voor de handtekening.';

  @override
  String get errVaultAuth => 'Wachtwoord onjuist of bestand beschadigd.';

  @override
  String get errVaultChecksumMismatch =>
      'Controlesom van de back-upinhoud komt niet overeen.';

  @override
  String get errVaultContentDamaged => 'Back-upinhoud is beschadigd.';

  @override
  String get errVaultFileTooShort =>
      'Bestand is te kort voor een .utvault-back-up.';

  @override
  String get errVaultHeaderDamaged => 'Back-upheader is beschadigd.';

  @override
  String get errVaultInvalidFile => 'Geen geldig .utvault-bestand.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Onbekende formaatversie $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Onbekende KDF-methode: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Beroep & sollicitatie';

  @override
  String get galleryAreaHousing => 'Wonen & overdracht';

  @override
  String get galleryAreaLegal => 'Recht & volmachten';

  @override
  String get galleryAreaMoney => 'Geld & zaken';

  @override
  String get galleryAreaMoving => 'Verhuizing';

  @override
  String get galleryAreaOther => 'Overig';

  @override
  String get galleryAreaPrivate => 'Privé & feesten';

  @override
  String get galleryAreaTerminations => 'Opzeggingen';

  @override
  String get galleryAreaWork => 'Werk & organisatie';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ wordt verwijderd. Een PDF die al in de kluis is opgeslagen, blijft daar bewaard.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Document verwijderen?';

  @override
  String get galleryDeleteDocumentTooltip => 'Document verwijderen';

  @override
  String get galleryDeleteDraftTitle => 'Concept verwijderen?';

  @override
  String get galleryDeleteDraftTooltip => 'Concept verwijderen';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ wordt verwijderd. Opgeslagen concepten blijven bestaan, maar kunnen zonder het pakket niet meer worden geopend.';
  }

  @override
  String get galleryDeletePackageTitle => 'Pakket verwijderen?';

  @override
  String get galleryDeletePackageTooltip => 'Geïmporteerd pakket verwijderen';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ontwerpen',
      one: '1 ontwerp',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Ontwerp: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Document verwijderd.';

  @override
  String get galleryHtmlTemplate => 'HTML-sjabloon';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF in de kluis';

  @override
  String get galleryImportRejected => 'Import geweigerd';

  @override
  String galleryImportSuccess(String title) {
    return 'Sjabloon „$title“ geïmporteerd en gecontroleerd.';
  }

  @override
  String get galleryImportZip => 'Eigen sjablonenpakket importeren (ZIP)';

  @override
  String get galleryImportedPackage => 'Geïmporteerd pakket';

  @override
  String get galleryInVaultSuffix => ' · opgeslagen in de kluis';

  @override
  String get galleryIntro =>
      'Kies eerst een ontwerp, vul daarna het formulier in — de tekst is daarna vrij bewerkbaar. Alles blijft offline op dit apparaat. Items met HTML-badge zijn sjablonen van de lokale HTML-engine (formulier, direct bewerken en zwart-wit afdrukmodus).';

  @override
  String get galleryLoadError => 'Fout bij het laden';

  @override
  String get galleryLoadFailed => 'Sjablonen konden niet worden geladen';

  @override
  String get galleryMyDocuments => 'Mijn documenten';

  @override
  String get galleryMyHtmlDrafts => 'Mijn HTML-concepten';

  @override
  String get galleryNoDocuments =>
      'Nog geen documenten. Kies hierboven een sjabloon om het eerste te maken.';

  @override
  String get galleryTitle => 'Sjablonen & ontwerpen';

  @override
  String get handoverAddressLabel => 'Adres van de woning *';

  @override
  String get handoverAddressRequired => 'Voer een adres in';

  @override
  String get handoverClose => 'Sluiten';

  @override
  String get handoverCompareBanner =>
      'Het rapport vergelijkt kamers en gebreken van de intrek met dit vertrek en verrekent de reparatiekosten van nieuwe gebreken met de borg (boek, gebied Borg).';

  @override
  String get handoverCompareFailed => 'Vergelijking mislukt';

  @override
  String get handoverCompareNoMoveIn =>
      'Voor deze vertrekoverdracht is geen intrekoverdracht gevonden (zelfde verhuizing of zelfde adres). Leg eerst de intrekoverdracht vast.';

  @override
  String get handoverCompareSubtitle =>
      'Intrek met vertrek vergelijken, reparatiekosten met de borg verrekenen (PDF)';

  @override
  String get handoverCompareTitle => 'Vergelijking + borg';

  @override
  String get handoverDateLabel => 'Datum van de overdracht';

  @override
  String handoverDeleteMessage(String address) {
    return 'De overdracht „$address“ wordt met alle kamers, gebreken, foto\'s, meterstanden en sleutels definitief verwijderd. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get handoverDeleteTitle => 'Overdracht verwijderen?';

  @override
  String get handoverDepositSubtitle =>
      'Bedrag, betaal-/terugbetalingsstatus, eigen deadlines en gekoppelde documenten';

  @override
  String get handoverDeviationsText =>
      'Deze componenten komen niet meer overeen met de staat ten tijde van de ondertekening. Tik op een component om naar die plek te springen:';

  @override
  String get handoverDeviationsTitle => 'Afwijking gevonden';

  @override
  String get handoverEditTitle => 'Overdracht bewerken';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nWijzigingen zijn alleen als nieuwe versie mogelijk.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Type, aantal, opschrift, overgedragen ja/nee';

  @override
  String get handoverLandlordLabel => 'Verhuurder';

  @override
  String get handoverLandlordSubtitle =>
      'Eenzijdige bevestiging voor de inschrijving bij de gemeente, vooraf ingevuld met de protocolgegevens (PDF)';

  @override
  String get handoverLandlordTitle => 'Woonverklaring van de verhuurder';

  @override
  String get handoverLedgerSubtitle =>
      'Lokaal boek — geen account, geen IBAN nodig';

  @override
  String get handoverLedgerTitle => 'Borg & huur';

  @override
  String get handoverListEmpty =>
      'Nog geen overdracht.\nMaak je eerste overdracht aan — kamers, meters en sleutels worden stap voor stap vastgelegd.';

  @override
  String get handoverListTitle => 'Overdrachten';

  @override
  String get handoverLockedText =>
      'Deze overdracht kan niet meer worden gewijzigd. Maak voor correcties een nieuwe versie aan.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Aflezingen per meter over alle overdrachten, met verbruiksverschillen en grafiek';

  @override
  String get handoverMetersSubtitle =>
      'Elektriciteit, gas, water, verwarming — met plausibiliteitscontrole';

  @override
  String get handoverMoveIn => 'Intrek';

  @override
  String get handoverMoveOut => 'Vertrek';

  @override
  String get handoverNew => 'Overdracht';

  @override
  String get handoverNewTitle => 'Nieuwe overdracht';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopieert alle inhoud naar een nieuwe, bewerkbare overdracht; de oude versie blijft ongewijzigd bewaard.';

  @override
  String get handoverNewVersionTitle => 'Nieuwe versie aanmaken';

  @override
  String get handoverNoAddress => '(zonder adres)';

  @override
  String get handoverNoHandoverYet => 'Nog geen overdracht aanwezig.';

  @override
  String get handoverNoPreset => 'Geen preset — standaardkamers';

  @override
  String get handoverNotFound => 'Overdracht niet gevonden.';

  @override
  String get handoverNotesLabel => 'Opmerkingen';

  @override
  String get handoverOpenHtmlTemplate =>
      'Openen als HTML-sjabloon (met zwart-wit-export)';

  @override
  String get handoverOpenStatus => 'open';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Let op: $countString foto\'s komen niet overeen met de opgeslagen hash of ontbreken.',
      one:
          'Let op: 1 foto komt niet overeen met de opgeslagen hash of ontbreekt.',
    );
    return '$_temp0 Het protocol kan zo niet als ongewijzigd gelden.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Deze overdracht is ondertekend en vergrendeld. Het sjabloon maakt een nieuw document; het origineel blijft ongewijzigd.';

  @override
  String get handoverPdfRecheck => 'Opnieuw controleren';

  @override
  String get handoverPdfSubtitle =>
      'Maken, controleren en delen (met hashketen)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Overdrachtsprotocol – $address';
  }

  @override
  String get handoverPdfTitle => 'Protocol-PDF';

  @override
  String get handoverPdfUnsignedBanner =>
      'Deze overdracht is nog niet ondertekend. De PDF toont „niet ondertekend“ en geen hashketen.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Overdracht kiezen';

  @override
  String get handoverPresetCreate => 'Aanmaken';

  @override
  String get handoverPresetCreateTitle => 'Preset aanmaken';

  @override
  String handoverPresetCreated(String name) {
    return 'Preset „$name“ aangemaakt.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'De preset „$name“ wordt verwijderd. Reeds aangemaakte overdrachten blijven ongewijzigd.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Preset verwijderen?';

  @override
  String get handoverPresetEditTitle => 'Preset bewerken';

  @override
  String get handoverPresetFromHandover => 'Aanmaken vanuit overdracht';

  @override
  String get handoverPresetFromSubtitle =>
      'Kamers en meters van een overdracht overnemen';

  @override
  String get handoverPresetHelper =>
      'Vult kamers en meters van de nieuwe overdracht vooraf in';

  @override
  String get handoverPresetLabel => 'Woningpreset (optioneel)';

  @override
  String get handoverPresetManual => 'Handmatig aanmaken';

  @override
  String get handoverPresetManualSubtitle => 'Naam en kamers invoeren';

  @override
  String get handoverPresetMetersKept =>
      'Meters van de preset blijven behouden. Meters wijzig je het eenvoudigst via „Aanmaken vanuit overdracht“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meters',
      one: '1 meter',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Naam van de preset';

  @override
  String get handoverPresetNameRequired => 'Voer een naam in.';

  @override
  String get handoverPresetNameStarLabel => 'Naam *';

  @override
  String get handoverPresetNameTitle => 'Preset benoemen';

  @override
  String get handoverPresetRoomsHint => 'Keuken\nBadkamer\nGang';

  @override
  String get handoverPresetRoomsLabel => 'Kamers (één per regel)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kamers',
      one: '1 kamer',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Nog geen presets.\nMaak een preset aan of maak er een vanuit een bestaande overdracht — nieuwe overdrachten worden daarmee met één tik vooraf ingevuld.';

  @override
  String get handoverPresetsTitle => 'Woningpresets';

  @override
  String get handoverRoomsSubtitle =>
      'Kamer voor kamer controleren, gebreken met foto\'s vastleggen';

  @override
  String get handoverSaving => 'Opslaan …';

  @override
  String get handoverSignedLocked => 'Ondertekend en vergrendeld';

  @override
  String get handoverSignedStatus => 'ondertekend';

  @override
  String get handoverTenantLabel => 'Huurder';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Huurder: $tenant · Verhuurder: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Bewijsgeschiedenis van alle gebreken van deze woning over intrek en vertrek heen';

  @override
  String get handoverTitle => 'Overdracht';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Afwijking gevonden: de opgeslagen gegevens komen niet meer overeen met de protocolhash. Voor deze overdracht zijn er geen componenthashes beschikbaar (oude gegevens), daarom kan de plek niet nauwkeuriger worden bepaald.';

  @override
  String get handoverVerifyOperation => 'Controle';

  @override
  String get handoverVerifySubtitle =>
      'Hashketen en fotohashes opnieuw berekenen en vergelijken';

  @override
  String get handoverVerifySuccess =>
      'Controle geslaagd: de hashketen komt overeen.';

  @override
  String get handoverVerifyTitle => 'Protocol controleren';

  @override
  String get healthAuditFailedFallback =>
      'De audit kon niet worden uitgevoerd.';

  @override
  String get healthDeleteAction => 'Verwijderen …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString bestand(en) zonder database-item worden definitief verwijderd:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nDit kan niet ongedaan worden gemaakt.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… en $countString meer';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Somt de bestanden eerst op en verwijdert ze pas na je uitdrukkelijke bevestiging in het dialoogvenster.';

  @override
  String get healthDeleteOrphansTitle => 'Verweesde bestanden verwijderen?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Verweesde bestanden verwijderen ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Definitief verwijderen';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString verweesde bestanden verwijderd.',
      one: '1 verweesd bestand verwijderd.',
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

    return '$deletedString verwijderd, $failedString konden niet worden verwijderd.';
  }

  @override
  String get healthNoResult => 'Geen auditresultaat beschikbaar.';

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

    return '$okString OK · $warningsString waarschuwing(en) · $errorsString fouten. De audit is alleen-lezen en wijzigt niets.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Totaalresultaat: $label';
  }

  @override
  String get healthRepairNote =>
      'Alleen op jouw uitdrukkelijke actie — de audit zelf repareert en verwijdert niets.';

  @override
  String get healthRepairSection => 'Reparatieacties';

  @override
  String get healthRerunTooltip => 'Audit opnieuw uitvoeren';

  @override
  String get healthRescheduleAction => 'Opnieuw plannen';

  @override
  String get healthRescheduleFailedFallback =>
      'Herinneringen konden niet opnieuw worden gepland. Probeer het opnieuw.';

  @override
  String get healthRescheduleSubtitle =>
      'Plant alle herinneringen uit de huidige gegevensinventaris opnieuw (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Herinneringen zijn opnieuw gepland. Opmerking: fouten van de meldingenplug-in worden intern door de herinneringssynchronisatie geregistreerd en niet als uitzondering doorgegeven — een stille plug-infout kan hier daarom niet afzonderlijk worden weergegeven.';

  @override
  String get healthRescheduleTitle => 'Herinneringen opnieuw plannen';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Waarschuwing';

  @override
  String get healthTitle => 'Gezondheids- & beschermingsaudit';

  @override
  String get htmlAddRow => 'Rij toevoegen';

  @override
  String get htmlBack => 'Terug';

  @override
  String get htmlBlockDivider => 'Scheidingslijn';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Kop $levelString';
  }

  @override
  String get htmlBlockList => 'Lijst';

  @override
  String get htmlBlockNotEditable =>
      'Dit bloktype wordt in het formulier onderhouden en kan hier alleen worden verplaatst of verwijderd.';

  @override
  String get htmlBlockPageBreak => 'Pagina-einde';

  @override
  String get htmlBlockParagraph => 'Alinea';

  @override
  String get htmlBlockSignature => 'Handtekening';

  @override
  String get htmlBlockTable => 'Tabel';

  @override
  String get htmlBlocksStale =>
      'Het formulier is gewijzigd. De blokken hieronder zijn nog de oude staat.';

  @override
  String get htmlBwDescription =>
      'Strikt zwart-wit: tekst puur zwart, vlakken wit (tabelkoppen lichtgrijs), lijnen zwart — voor netjes afdrukken en met de hand invullen.';

  @override
  String get htmlBwMode => 'Zwart-wit (afdrukken)';

  @override
  String get htmlChangeKindChanged => 'gewijzigd';

  @override
  String get htmlChangeKindNew => 'nieuw';

  @override
  String get htmlChangeKindRemoved => 'verwijderd';

  @override
  String get htmlClose => 'Sluiten';

  @override
  String get htmlColorDescription =>
      'Kleurvoorbeeld zoals in het ontwerp van het sjabloon. Voor afdrukken op zwart-witprinters is de zwart-witmodus de moeite waard.';

  @override
  String get htmlColorMode => 'Kleur';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kolom $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Vul dit nog aan';

  @override
  String get htmlCreate => 'Maken';

  @override
  String get htmlDateFormatHint => 'DD.MM.JJJJ';

  @override
  String get htmlDeleteBlock => 'Blok verwijderen';

  @override
  String get htmlDeleteRow => 'Rij verwijderen';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Tekstblok $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Dit concept wijkt af van het lege sjabloon:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Wijzigingen ten opzichte van het sjabloon';

  @override
  String get htmlDirectHint =>
      'Tik op een blok om de tekst ervan te wijzigen. Koppen kunnen worden omgezet in alinea\'s en omgekeerd; blokken kunnen worden verplaatst, verwijderd en nieuw ingevoegd.';

  @override
  String get htmlDocumentTitleLabel => 'Titel van het document';

  @override
  String get htmlDraftNotFound => 'Dit concept is niet gevonden.';

  @override
  String get htmlDraftSaved => 'Concept opgeslagen.';

  @override
  String get htmlEditListTitle => 'Lijst bewerken';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Rij $numberString bewerken';
  }

  @override
  String get htmlEditTableTitle => 'Tabel bewerken';

  @override
  String get htmlEditTextTitle => 'Tekst bewerken';

  @override
  String get htmlExportAnyway => 'Toch exporteren';

  @override
  String get htmlInsertBlock => 'Blok invoegen';

  @override
  String get htmlKindLabel => 'Soort';

  @override
  String get htmlLegalHint =>
      'Formuleringshulp van deze app — geen juridisch advies. Termijnen en vormvereisten volgen uit contract en wet.';

  @override
  String get htmlListHint => 'Eén punt per regel';

  @override
  String htmlLoadFailed(String error) {
    return 'Het sjabloon kon niet worden geladen.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDF exporteren (SAF)';

  @override
  String get htmlMenuPortfolio => 'Sollicitatiedossier samenstellen';

  @override
  String get htmlMenuPreview => 'PDF-voorbeeld';

  @override
  String get htmlMenuShare => 'PDF delen';

  @override
  String get htmlMenuVault => 'PDF opslaan in de kluis';

  @override
  String get htmlModeDesign => 'Ontwerp & zwart-wit';

  @override
  String get htmlModeDirect => 'Direct';

  @override
  String get htmlModeForm => 'Formulier';

  @override
  String get htmlMoveDown => 'Naar beneden';

  @override
  String get htmlMoveUp => 'Naar boven';

  @override
  String get htmlNewHeading => 'Nieuwe kop';

  @override
  String get htmlNewParagraph => 'Nieuwe alinea';

  @override
  String get htmlNoRows => 'Nog geen rijen.';

  @override
  String get htmlNoSignatureHint =>
      'Geen opgeslagen handtekening — er wordt een lijn afgedrukt. Handtekeningen beheer je in de kluis.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Dit sjabloon is gewijzigd sinds dit concept voor het laatst werd opgeslagen$versions. Je concept blijft ongewijzigd — nieuwe of gewijzigde velden van het sjabloon zijn hier mogelijk niet zichtbaar. Opslaan reset deze opmerking.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (concept: versie $draftVersion, sjabloon: versie $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Datum kiezen';

  @override
  String get htmlPortfolioBuildTitle => 'Sollicitatiedossier samenstellen';

  @override
  String get htmlPortfolioBuilding => 'Wordt gemaakt …';

  @override
  String get htmlPortfolioCertificates => 'Getuigschriften uit de kluis';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Sollicitatiebrief (concept)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Voorblad (concept)';

  @override
  String get htmlPortfolioCreate => 'Dossier maken';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Het dossier staat in de kluis ($pagesString pagina\'s):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Sollicitatiedossier gemaakt';

  @override
  String get htmlPortfolioImage => 'Afbeelding';

  @override
  String get htmlPortfolioIntro =>
      'Volgorde: voorblad, sollicitatiebrief, dit cv, daarna de getuigschriften. Getuigschriften worden overgenomen als PDF-pagina\'s (tekst blijft behouden) of als afbeeldingspagina\'s — andere formaten (bijv. DOCX) kunnen niet worden ingebed en zijn niet beschikbaar voor selectie.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'De selectie kon niet worden geladen.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Geen PDF- of afbeeldingsdocumenten in de kluis.';

  @override
  String get htmlPortfolioNone => '— geen —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString pagina\'s',
      one: '• $label — 1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNiet overgenomen:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Het sjabloon „$id“ ontbreekt.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Sollicitatiedossier — $title';
  }

  @override
  String get htmlRegenerate => 'Opnieuw genereren';

  @override
  String get htmlRow => 'Rij';

  @override
  String get htmlSaveDraftTooltip => 'Concept opslaan';

  @override
  String get htmlSignatureHint =>
      'Kies een opgeslagen handtekening of druk een lijn af.';

  @override
  String get htmlSignatureLineOption => 'Lijn (zonder handtekeningafbeelding)';

  @override
  String get htmlStayHere => 'Hier blijven';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Kop: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Het sjabloon is niet gevonden.';

  @override
  String get htmlTemplateTitle => 'Sjabloon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Het sjabloon „$id“ is niet meer beschikbaar.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Opmerkingen over het sjabloon: $warnings';
  }

  @override
  String get htmlTextLabel => 'Tekst';

  @override
  String get htmlUnderstood => 'Begrepen';

  @override
  String get htmlVaultSavedText =>
      'De PDF staat nu in de kluis en kan daar met de PDF-gereedschappen verder worden bewerkt (samenvoegen, ondertekenen, pagina\'s beheren, zwart maken).';

  @override
  String get htmlVaultSavedTitle => 'Opgeslagen in de kluis';

  @override
  String get htmlViewInVault => 'Bekijken in de kluis';

  @override
  String get imageApplyCrop => 'Bijsnijden toepassen';

  @override
  String get imageClearStrokes => 'Streken wissen';

  @override
  String get imageCrop => 'Bijsnijden';

  @override
  String get imageDoneSave => 'Klaar — opslaan';

  @override
  String get imageDragHint => 'Trek het gebied met je vinger of de muis open.';

  @override
  String get imageDraw => 'Tekenen';

  @override
  String get imageDrawHint =>
      'Teken met je vinger of de muis op de afbeelding (rood).';

  @override
  String get imageEditTitle => 'Afbeelding bewerken';

  @override
  String get imageLoadFailed => 'Afbeelding kon niet worden geladen';

  @override
  String get imageNoChanges => 'Geen wijzigingen.';

  @override
  String get imageReplace => 'Vervangen';

  @override
  String get imageReplaced => 'Afbeelding vervangen.';

  @override
  String get imageRotate => 'Draaien';

  @override
  String get imageSaveAsNew => 'Opslaan als nieuw bestand';

  @override
  String get imageSaveBody =>
      'Opslaan als nieuw bestand maakt een nieuw document in de kluis aan en het origineel blijft ongewijzigd. Vervangen overschrijft het origineel onherroepelijk.';

  @override
  String get imageSaveTitle => 'Bewerkte afbeelding opslaan';

  @override
  String get imageSavedAsNew => 'Opgeslagen als nieuw document.';

  @override
  String get imageSaving => 'Opslaan …';

  @override
  String get imageStrokeLabel => 'Streek:';

  @override
  String get imageStrokeMedium => 'Middel';

  @override
  String get imageStrokeThick => 'Dik';

  @override
  String get imageStrokeThin => 'Dun';

  @override
  String imageTitleEdited(String title) {
    return '$title (bewerkt)';
  }

  @override
  String get inventoryCsvExported => 'CSV geëxporteerd.';

  @override
  String get inventoryCsvTooltip => 'Exporteren als CSV';

  @override
  String get inventoryExportCancelled => 'Export geannuleerd.';

  @override
  String get inventoryHtmlTooltip =>
      'Openen als HTML-sjabloon (inventaris & checklist, zwart-wit afdrukken)';

  @override
  String inventoryIntro(String title) {
    return 'Inventaris van „$title“ met geschatte waarden — voor de inboedel- of verhuisverzekering. De waarden zijn jouw schattingen, geen taxatie.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString voorwerpen',
      one: '1 voorwerp',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'laden …';

  @override
  String get inventoryNoBoxes => 'Geen dozen aanwezig.';

  @override
  String get inventoryOverview => 'Overzicht';

  @override
  String get inventoryPdfPreview => 'PDF-voorbeeld';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventaris & checklist – $title';
  }

  @override
  String get inventoryTitle => 'Verzekeringsinventaris';

  @override
  String get keysAdd => 'Sleutel';

  @override
  String get keysAddTitle => 'Sleutel toevoegen';

  @override
  String get keysAllHandedOver =>
      'Alle sleutels zijn als overgedragen gemarkeerd — er ontbreekt er geen voor nalevering.';

  @override
  String keysDeleteMessage(String type) {
    return 'Het item „$type“ wordt verwijderd.';
  }

  @override
  String get keysDeleteTitle => 'Sleutelitem verwijderen?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Sleutel-nalevering – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Ontbrekende (niet overgedragen) sleutels als nalevering documenteren (HTML-sjabloon, PDF)';

  @override
  String get keysDeliveryTitle => 'Nalevering documenteren';

  @override
  String get keysEmpty => 'Nog geen sleutels vastgelegd.';

  @override
  String get keysHandedOver => 'overgedragen';

  @override
  String get keysHandedOverLabel => 'Overgedragen';

  @override
  String get keysLabelLabel => 'Opschrift';

  @override
  String get keysNoLabel => 'zonder opschrift';

  @override
  String get keysNotHandedOver => 'niet overgedragen';

  @override
  String get keysQuantityLabel => 'Aantal';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Sleutelbewijs – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Vooraf ingevuld bewijs voor de overgedragen sleutels (HTML-sjabloon, PDF)';

  @override
  String get keysReceiptTitle => 'Sleutelbewijs maken';

  @override
  String get keysTitle => 'Sleutelregister';

  @override
  String get keysTypeLabel => 'Sleuteltype';

  @override
  String get labelsDecreaseStartTooltip => 'Startpositie verlagen';

  @override
  String get labelsIncreaseStartTooltip => 'Startpositie verhogen';

  @override
  String get labelsLayoutCompact => 'Compact (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Lay-out:';

  @override
  String get labelsLayoutLarge => 'Groot (2 × 4)';

  @override
  String get labelsLayoutList => 'Lijst A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString etiketten aan het begin van het eerste vel blijven vrij.',
      one: '1 etiket aan het begin van het eerste vel blijft vrij.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Restvel: afdrukken begint vanaf etiket';

  @override
  String get labelsListLayoutNote =>
      'In de lijstlay-out zijn er geen vaste etiketposities — de startpositie wordt daar niet toegepast.';

  @override
  String get labelsNewSheetNote =>
      'Nieuw vel: afdrukken begint bij het eerste etiket.';

  @override
  String get labelsNoneUnprinted =>
      'Geen niet-afgedrukte etiketten. Zet de schakelaar uit om alle etiketten opnieuw af te drukken.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString van $totalString dozen op het vel';
  }

  @override
  String get labelsOnlyUnprinted => 'Alleen nog niet afgedrukte etiketten';

  @override
  String get labelsShareButton => 'Delen';

  @override
  String get labelsShareSubject => 'QR-etiketten';

  @override
  String get labelsSheetSaved => 'Etikettenvel opgeslagen.';

  @override
  String get labelsSheetShared => 'Etikettenvel is gedeeld.';

  @override
  String get labelsTitle => 'QR-etikettenvel';

  @override
  String get landlordAddressLabel => 'Adres van de woning *';

  @override
  String landlordDocTitle(String address) {
    return 'Woonverklaring van de verhuurder $address';
  }

  @override
  String get landlordFillAll =>
      'Vul alle gegevens in — het voorbeeld verschijnt dan hier.';

  @override
  String get landlordLandlordLabel => 'Woonverstrekker / verhuurder *';

  @override
  String get landlordMoveInDateLabel => 'Datum van intrek';

  @override
  String get landlordSaveToVault => 'Opslaan in de kluis';

  @override
  String get landlordSavedToVault => 'PDF opgeslagen in de kluis.';

  @override
  String get landlordSaving => 'Wordt opgeslagen …';

  @override
  String get landlordTenantLabel => 'Intrekkende persoon (huurder) *';

  @override
  String get ledgerAdd => 'Item';

  @override
  String get ledgerAmountLabel => 'Bedrag';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Datum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Het item „$title“ wordt verwijderd.';
  }

  @override
  String get ledgerDeleteTitle => 'Item verwijderen?';

  @override
  String get ledgerDeposit => 'Borg';

  @override
  String get ledgerEmpty =>
      'Geen items. Leg borg en huurbetalingen hier vast — ze verschijnen in het overdrachtsprotocol.';

  @override
  String get ledgerEntryTitle => 'Boekitem';

  @override
  String get ledgerExpense => 'Uitgave';

  @override
  String get ledgerIncoming => 'Inkomst';

  @override
  String get ledgerInvalidAmount => 'Voer een geldig bedrag in.';

  @override
  String get ledgerLocalNote =>
      'Puur lokaal kasboek voor borg en huur. Er vindt geen betaling plaats en er is geen IBAN nodig.';

  @override
  String get ledgerNoteLabel => 'Notitie';

  @override
  String get ledgerRent => 'Huur';

  @override
  String get ledgerTitleLabel => 'Omschrijving *';

  @override
  String get legalBackupText =>
      'Back-ups zijn versleuteld met AES-256-GCM; de sleutel wordt via PBKDF2 (210.000 iteraties) uit je wachtwoord afgeleid. Er is geen wachtwoordherstel: wachtwoord kwijt = back-up kwijt.';

  @override
  String get legalBackupTitle => 'Back-up en wachtwoord';

  @override
  String get legalDeadlinesText =>
      'Alle deadlines (bijv. inschrijving bij de gemeente, opzegtermijnen, aanvraag voor het doorsturen van post) zijn vrijblijvende richtwaarden. Wettelijke termijnen kunnen per plaats, contract en individueel geval verschillen — controleer dit lokaal en in je contract. De app biedt geen juridisch advies.';

  @override
  String get legalDeadlinesTitle =>
      'Deadlines in checklist, documenten en abonnementen';

  @override
  String get legalDepositRentText =>
      'Het borg- en huurboek is een puur privé, lokaal overzicht. Er vindt geen betaling via de app plaats, er is geen IBAN nodig en er is geen betaaldienst geïntegreerd.';

  @override
  String get legalDepositRentTitle => 'Borg en huur';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKorte vorm (op elke protocol-PDF): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Overdrachtsprotocol en handtekeningen';

  @override
  String get legalHashChainText =>
      'Elk ondertekend protocol bevat een SHA-256-hashketen. Deze maakt latere wijzigingen in de vastgelegde gegevens herkenbaar (controle in de app mogelijk). Ze voorkomt wijzigingen niet en vervangt geen notariële of officiële procedures.';

  @override
  String get legalHashChainTitle => 'Hashketen';

  @override
  String get legalInventoryText =>
      'De in de inventaris vastgelegde waarden zijn schattingen van de gebruiker. Ze zijn geen taxatie en geen toezegging van een verzekeraar.';

  @override
  String get legalInventoryTitle => 'Verzekeringsinventaris en schattingen';

  @override
  String get legalPrivacyText =>
      'UmzugTresor verzamelt geen gegevens, beheert geen servers, integreert geen SDK\'s van derden en heeft geen toestemming voor internet of netwerkstatus. Alle gegevens blijven lokaal op het apparaat. Export vindt alleen plaats als je deze actief via het systeemvenster opslaat of deelt. Het volledige privacybeleid is bij het project gevoegd onder docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privacy';

  @override
  String get legalRedactionText =>
      'Het zwartmaken werkt op rasterbasis: de pagina wordt als afbeelding gerenderd, de gekozen gebieden worden als pixels zwart gemaakt en het resultaat is een nieuwe PDF zonder tekstlaag. De zwartgemaakte inhoud is niet in het resultaat opgenomen. Het origineel blijft ongewijzigd op het apparaat — controleer vóór het doorgeven altijd het resultaat en geef nooit per ongeluk het origineel door.';

  @override
  String get legalRedactionTitle => 'PDF zwart maken';

  @override
  String get legalRemindersText =>
      'Herinneringen worden lokaal met onnauwkeurige alarmen gepland (rond 09:00 uur). Afhankelijk van de fabrikant van het apparaat en de batterijoptimalisatie kunnen ze te laat aankomen. Stel voor kritieke deadlines ook een eigen wekker in.';

  @override
  String get legalRemindersTitle => 'Herinneringen';

  @override
  String get legalTitle => 'Juridisch & opmerkingen';

  @override
  String get metersAdd => 'Meter';

  @override
  String get metersAddTitle => 'Meterstand toevoegen';

  @override
  String get metersCheckTitle => 'Meterstand controleren';

  @override
  String get metersConfirmValue => 'Waarde klopt — opslaan';

  @override
  String get metersCourseEmpty =>
      'Nog geen meterstanden in de overdrachten van deze woning.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Startwaarde';

  @override
  String get metersCourseTitle => 'Meterverloop';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Totaal $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nieuwe stand *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'De nieuwe stand ($current) is LAGER dan de oude stand ($previous). Dit is ongebruikelijk en kan wijzen op een aflees- of invoerfout.\n\nAlleen opslaan als de waarde echt klopt (bijv. metervervanging). De bevestigde waarschuwing wordt in het protocol weergegeven.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'De meterstand voor $type wordt verwijderd.';
  }

  @override
  String get metersDeleteTitle => 'Meterstand verwijderen?';

  @override
  String get metersEditTitle => 'Meterstand bewerken';

  @override
  String get metersEmpty => 'Nog geen meterstanden vastgelegd.';

  @override
  String get metersInvalidReading => 'Voer een geldige nieuwe meterstand in.';

  @override
  String get metersNoPhoto => 'Geen foto';

  @override
  String get metersNumberLabel => 'Meternummer';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Oud: $old · Nieuw: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Foto';

  @override
  String get metersPhotoPresent => 'Foto aanwezig';

  @override
  String get metersPreviousLabel => 'Oude stand (optioneel)';

  @override
  String get metersTitle => 'Meterstanden';

  @override
  String get metersTypeElectricity => 'Elektriciteit';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Verwarming';

  @override
  String get metersTypeLabel => 'Metersoort';

  @override
  String get metersTypeOther => 'Overige';

  @override
  String get metersTypeWaterCold => 'Koud water';

  @override
  String get metersTypeWaterWarm => 'Warm water';

  @override
  String get metersUnitLabel => 'Eenheid';

  @override
  String get metersWarningLine => '⚠ Waarschuwing is bevestigd';

  @override
  String get moneyEnterAmount => 'Voer een bedrag in';

  @override
  String get moneyInvalidAmount => 'Geen geldig bedrag (bijv. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Bedrag mag niet negatief zijn';

  @override
  String get moreAboutText =>
      'Offline-first · geen account · geen reclame · geen tracking. Alle gegevens blijven op dit apparaat; de app gebruikt internet alleen voor de updatecontrole.';

  @override
  String get moreBackupSubtitle =>
      'Versleutelde .utvault-back-up maken of herstellen';

  @override
  String get moreLegalSubtitle =>
      'Aansprakelijkheidsopmerkingen, deadlines, privacy';

  @override
  String get moreSearchSubtitle => 'Alle modules doorzoeken (lokaal, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Ontwerp, herinneringen, foto-import';

  @override
  String get moreStorageSubtitle =>
      'Opslaggebruik en bestandscontrole bekijken';

  @override
  String get moreTemplatesSubtitle =>
      'Cv, opzeggingen, factuur en meer — ontwerp kiezen, invullen, als PDF opslaan';

  @override
  String get moreTemplatesTitle => 'Sjablonen & cv';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nBedrag: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Wijzigen';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'De zaak „$title“ wordt met haar foto-items definitief verwijderd.';
  }

  @override
  String get moveCaseDeleteTitle => 'Zaak verwijderen?';

  @override
  String get moveCaseDeleteTooltip => 'Zaak verwijderen';

  @override
  String get moveCaseFallbackTitle => 'Zaak';

  @override
  String get moveCaseLinkReceiptHint =>
      'Optioneel: factuur/aankoopbewijs koppelen';

  @override
  String get moveCaseNoLink => 'Geen koppeling';

  @override
  String get moveCaseNoReceiptLinked => 'Geen bewijs gekoppeld';

  @override
  String get moveCaseNotFound => 'Zaak niet gevonden.';

  @override
  String get moveCasePhotoImportFailed => 'Foto kon niet worden geïmporteerd';

  @override
  String get moveCasePhotoRemoveTooltip => 'Foto verwijderen';

  @override
  String get moveCasePhotosLoadFailed => 'Foto\'s konden niet worden geladen';

  @override
  String get moveCasePickReceiptTitle => 'Bewijs kiezen';

  @override
  String get moveCaseSectionPhotos => 'Foto\'s';

  @override
  String get moveCaseSectionReceipt => 'Aankoopbewijs uit de kluis';

  @override
  String get moveCaseStatusClosed => 'gesloten';

  @override
  String get moveCaseStatusInProgress => 'in behandeling';

  @override
  String get moveCaseStatusOpen => 'open';

  @override
  String get moveCaseStatusResolved => 'afgehandeld';

  @override
  String get moveCaseTypeDamage => 'Schade';

  @override
  String get moveCaseTypeReturn => 'Retour';

  @override
  String get moveCaseVaultError => 'Kluis kon niet worden geladen.';

  @override
  String get moveCaseVaultLoading => 'Kluis wordt geladen …';

  @override
  String get moveCasesAddLabel => 'Zaak';

  @override
  String get moveCasesCreate => 'Aanmaken';

  @override
  String get moveCasesCreateTitle => 'Zaak aanmaken';

  @override
  String get moveCasesEmpty =>
      'Nog geen zaken. Leg retouren en schade hier vast — met foto\'s en aankoopbewijs uit de kluis.';

  @override
  String get moveCasesFieldAmount => 'Bedrag (optioneel)';

  @override
  String get moveCasesFieldDescription => 'Beschrijving';

  @override
  String get moveCasesFieldTitle => 'Titel *';

  @override
  String get moveCasesTitle => 'Retouren & schade';

  @override
  String get moveDetailBoxesSubtitle =>
      'Dozen aanmaken, voorwerpen vastleggen, status bijhouden';

  @override
  String get moveDetailBoxesTitle => 'Dozen';

  @override
  String get moveDetailCasesSubtitle =>
      'Zaken met foto\'s, status en aankoopbewijs uit de kluis';

  @override
  String get moveDetailChecklistSubtitle =>
      'Duitse verhuischecklist met deadlines ten opzichte van de verhuisdag';

  @override
  String get moveDetailCostsSubtitle =>
      'Verhuiskosten met budgetvoortgangsbalk en bewijzen';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'De verhuizing „$title“ wordt met alle dozen, voorwerpen, checklistpunten en kosten definitief verwijderd.';
  }

  @override
  String get moveDetailDeleteTitle => 'Verhuizing verwijderen?';

  @override
  String get moveDetailFindSubtitle =>
      'Voorwerp zoeken — locatie, bestemmingskamer en status in één oogopslag';

  @override
  String get moveDetailFindTitle => 'Waar is …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Van: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Inventaris met geschatte waarden als PDF exporteren';

  @override
  String get moveDetailLabelsSubtitle => 'A4-vel met snijmarkeringen als PDF';

  @override
  String get moveDetailMovingDayOpen => 'Verhuisdag open';

  @override
  String get moveDetailScanSubtitle =>
      'Etiket scannen — de doos opent direct (offline)';

  @override
  String get moveDetailTitle => 'Verhuizing';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Doos $status';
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

    return ' · Deurbreedte $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Voer een zoekterm in — er wordt gezocht in dozen, voorwerpen en hun notities (ook deurbreedte, trappenhuis en demontage). Alles offline.';

  @override
  String get moveFindFieldLabel => 'Voorwerp, kamer of notitie zoeken';

  @override
  String get moveFindHintExample => 'bijv. boormachine, keuken, trappenhuis';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Locatie: ';

  @override
  String get moveFindNoRoom => 'geen bestemmingskamer';

  @override
  String moveFindNotFound(String query) {
    return 'Niets gevonden voor „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Bestemmingskamer $room';
  }

  @override
  String get moveFindSearchFailed =>
      'De zoekopdracht kon niet worden uitgevoerd.';

  @override
  String moveFindStairs(String note) {
    return '\nTrappenhuis/toegang: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Waar is …?';

  @override
  String get moveFormBudgetLabel => 'Budget (optioneel)';

  @override
  String get moveFormChecklistNote =>
      'Bij het aanmaken wordt de Duitse verhuischecklist met relatieve deadlines ten opzichte van de verhuisdag automatisch aangemaakt.';

  @override
  String get moveFormEditTitle => 'Verhuizing bewerken';

  @override
  String get moveFormInvalidAmount => 'Geen geldig bedrag';

  @override
  String get moveFormMovingDayLabel => 'Verhuisdag';

  @override
  String get moveFormMovingDayUnset =>
      'Nog niet ingesteld (checklistdeadlines hebben dit nodig)';

  @override
  String get moveFormNewAddress => 'Nieuw adres';

  @override
  String get moveFormNewTitle => 'Nieuwe verhuizing';

  @override
  String get moveFormOldAddress => 'Oud adres';

  @override
  String get moveFormSaving => 'Opslaan …';

  @override
  String get moveFormTitleLabel => 'Titel *';

  @override
  String get moveFormTitleRequired => 'Voer een titel in';

  @override
  String get moveListAddLabel => 'Verhuizing';

  @override
  String get moveListEmpty =>
      'Nog geen verhuizing.\nMaak een verhuizing aan — de Duitse verhuischecklist wordt automatisch met deadlines aangemaakt.';

  @override
  String get moveListTitle => 'Verhuizingen';

  @override
  String moveListToAddress(String address) {
    return 'Naar: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Verhuisdag: $date';
  }

  @override
  String get moveMovingDayOpen => 'Verhuisdag nog open';

  @override
  String get moveNotFound => 'Verhuizing niet gevonden.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Actief';

  @override
  String get moveStatusArchived => 'Gearchiveerd';

  @override
  String get moveStatusDone => 'Voltooid';

  @override
  String get moveStatusPlanning => 'In planning';

  @override
  String get navHandover => 'Overdracht';

  @override
  String get navMore => 'Meer';

  @override
  String get navMove => 'Verhuizing';

  @override
  String get navStart => 'Start';

  @override
  String get navVault => 'Kluis';

  @override
  String get notifyChannelDescription =>
      'Herinneringen aan opzeg- en vervaltermijnen (lokaal, zonder server).';

  @override
  String get notifyChannelName => 'Deadlineherinneringen';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Deadline: $title';
  }

  @override
  String get notifyDepositBody =>
      'De zelf ingestelde deadline voor de terugbetaling van de borg is bereikt — controleer de status.';

  @override
  String get notifyDepositTitle => 'Borg: terugbetaling verschuldigd';

  @override
  String get notifyExpiryBody =>
      'Contract/document verloopt binnenkort — controleer dit nu.';

  @override
  String get notifyGuaranteeBody =>
      'Het door jou ingevoerde einde van de garantieperiode nadert — eigen opgave, geen juridisch advies.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garantie (eigen opgave) eindigt: $title';
  }

  @override
  String get notifyNoticeBody =>
      'De laatste opzegdag nadert — controleer dit nu.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Uiterlijk opzeggen: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'De zelf ingestelde deadline voor de servicekostenafrekening is bereikt — controleer de status.';

  @override
  String get notifyUtilitiesTitle => 'Servicekostenafrekening: deadline';

  @override
  String get notifyWarrantyBody =>
      'De ingevoerde garantie eindigt binnenkort — controleer dit nu.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garantie verloopt: $title';
  }

  @override
  String get offlineNote =>
      'Alles blijft op je apparaat — internet alleen voor de updatecontrole, geen account, geen reclame.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dagen',
      one: '1 dag',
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
      other: '$valueString maanden',
      one: '1 maand',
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
      other: '$valueString weken',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor heeft geen account en geen cloud nodig. Alle functies draaien op dit apparaat en alle gegevens blijven hier. De app gebruikt internet alleen voor de updatecontrole — een klein versiebestand, zonder dat gegevens je apparaat verlaten.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Overdrachtsprotocollen met hashketen en handtekeningen, dozen met QR-etiketten en scanner, checklist met deadlines — plus de kluis voor documenten, abonnementen en de noodkaart.';

  @override
  String get onboardingPage2Title => 'Overdracht, verhuizing, kluis';

  @override
  String get onboardingPage3Text =>
      'Omdat er niets in een cloud staat, beveilig je je gegevens zelf: als versleuteld .utvault-bestand met je wachtwoord. Wachtwoord kwijt = back-up kwijt. Maak regelmatig een back-up via „Meer → Back-up“.';

  @override
  String get onboardingPage3Title => 'Back-up is jouw taak';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String get onboardingWelcome => 'Welkom';

  @override
  String get pdfApply => 'Toepassen';

  @override
  String get pdfBackgroundLabel => 'Achtergrond:';

  @override
  String get pdfBold => 'Vet';

  @override
  String get pdfColorBlack => 'Zwart';

  @override
  String get pdfColorBlue => 'Blauw';

  @override
  String get pdfColorChoose => 'Kleur kiezen';

  @override
  String get pdfColorFieldLabel => 'Kleur';

  @override
  String get pdfColorGreen => 'Groen';

  @override
  String get pdfColorGrey => 'Grijs';

  @override
  String get pdfColorLabel => 'Kleur:';

  @override
  String get pdfColorPicker => 'Kleurkiezer';

  @override
  String get pdfColorRed => 'Rood';

  @override
  String get pdfColorSampled => 'Kleur overgenomen van de pagina.';

  @override
  String get pdfColorWhite => 'Wit';

  @override
  String get pdfColorYellow => 'Geel';

  @override
  String get pdfContinueToPlacement => 'Doorgaan naar plaatsing';

  @override
  String get pdfCoverApplied =>
      'Gebied afgedekt (nieuw werkbestand). Nu kan tekst of een afbeelding op deze plek worden geplaatst of het resultaat worden geëxporteerd.';

  @override
  String get pdfCoverArea => 'Gebied afdekken';

  @override
  String get pdfCoverFailed => 'Afdekken mislukt';

  @override
  String get pdfCoverImageHere => 'Afbeelding hier plaatsen';

  @override
  String get pdfCoverInfoBody =>
      'De rechthoek wordt in kleur overgeschilderd. De inhoud eronder blijft in het bestand aanwezig en kopieerbaar — gebruik voor definitief verwijderen „Echt zwart maken“.';

  @override
  String get pdfCoverInfoTitle => 'Alleen visueel afdekken';

  @override
  String get pdfCoverPhotoHint =>
      'Opmerking: over foto\'s of patronen kan de afdekking zichtbaar zijn. Voor zulke plekken is „Zwart maken“ de schonere keuze.';

  @override
  String get pdfCoverPlaceTextTitle => 'Tekst op deze plek plaatsen';

  @override
  String get pdfCoverTextHere => 'Tekst hier plaatsen';

  @override
  String get pdfDragAreaHint =>
      'Trek het gebied met je vinger of de muis open:';

  @override
  String get pdfDuplicate => 'Dupliceren';

  @override
  String get pdfEditAddTextBlock => 'Tekstblok toevoegen';

  @override
  String get pdfEditAllHidden => 'Alle elementen zijn verborgen.';

  @override
  String get pdfEditApplyElements => 'Elementen op de pagina schrijven';

  @override
  String get pdfEditApplyFailed => 'Toepassen mislukt';

  @override
  String get pdfEditElementsHeading => 'Elementen (tekenvolgorde):';

  @override
  String get pdfEditElementsMode => 'Elementen';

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
      other: '$countString elementen',
      one: '1 element',
    );
    return '$_temp0 op pagina $pageString geschreven (nieuw bestand).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Het lettertype wordt zo goed mogelijk nagebootst. Het originele lettertype is slechts gedeeltelijk in het bestand aanwezig en kan niet exact opnieuw worden gebruikt.';

  @override
  String get pdfEditInfoBody =>
      '„Regel bewerken“: tik een tekstregel aan en vervang deze visueel — de oorspronkelijke tekst blijft in het bestand aanwezig en kan nog steeds worden gevonden en gekopieerd; definitief verwijderen kan alleen via „Zwart maken“. „Elementen“: plaats nieuwe tekst, afbeeldingen en handtekeningen op de pagina. De handtekening wordt als afbeelding ingevoegd — geen digitale (cryptografische) handtekening.';

  @override
  String get pdfEditInfoTitle => 'Twee manieren op één pagina';

  @override
  String get pdfEditLineMode => 'Regel bewerken';

  @override
  String get pdfEditLineReplaced =>
      'Regel vervangen (nieuw bestand). De oorspronkelijke tekst blijft in het bestand aanwezig en kopieerbaar.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tekstregels herkend — tik een regel aan.',
      one: '1 tekstregel herkend — tik een regel aan.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Langere vervangingstekst wordt niet automatisch afgebroken zoals in Word. Controleer na het vervangen of alles op de pagina past.';

  @override
  String get pdfEditNewLineText => 'Nieuwe regeltekst';

  @override
  String get pdfEditNoLineHere => 'Geen tekstregel op deze plek.';

  @override
  String get pdfEditNoTextLayer =>
      'Deze pagina heeft geen tekstlaag (scan) — regels bewerken is niet mogelijk, elementen wel.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Origineel: $fontName → opnieuw getekend als $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Pagina kon niet worden geladen';

  @override
  String get pdfEditReplaceAction => 'Vervangen';

  @override
  String get pdfEditReplaceLineTitle => 'Regel vervangen (visueel)';

  @override
  String get pdfEditShowLines => 'Herkende regels tonen';

  @override
  String get pdfEditTitle => 'Pagina bewerken';

  @override
  String get pdfEditToggleVisibility => 'Tonen/verbergen';

  @override
  String get pdfEditUnknownFont => 'onbekend lettertype';

  @override
  String get pdfEnterText => 'Voer een tekst in.';

  @override
  String get pdfExportCancelled => 'Export geannuleerd.';

  @override
  String get pdfExportCancelledShort => 'Geannuleerd.';

  @override
  String get pdfExportCurrent => 'Huidige staat exporteren';

  @override
  String get pdfExportCurrentSaved => 'Huidige staat opgeslagen.';

  @override
  String get pdfExportCurrentShared => 'Huidige staat is gedeeld.';

  @override
  String get pdfExportFileSaved => 'Bestand opgeslagen.';

  @override
  String get pdfExportFileShared => 'Bestand is gedeeld.';

  @override
  String get pdfExportNewPdfSaved => 'Nieuwe PDF opgeslagen.';

  @override
  String get pdfExportNewPdfShared => 'Nieuwe PDF is gedeeld.';

  @override
  String get pdfExportPdfSaved => 'PDF opgeslagen.';

  @override
  String get pdfExportPdfShared => 'PDF is gedeeld.';

  @override
  String get pdfExportRedactedSaved => 'Zwartgemaakte PDF opgeslagen.';

  @override
  String get pdfExportRedactedShared => 'Zwartgemaakte PDF is gedeeld.';

  @override
  String get pdfExportResult => 'Resultaat exporteren';

  @override
  String get pdfExportResultInAppFolder =>
      'Resultaat staat in de app-map (export geannuleerd).';

  @override
  String get pdfExportStampedSaved => 'Gestempelde PDF opgeslagen.';

  @override
  String get pdfExportStampedShared => 'Gestempelde PDF is gedeeld.';

  @override
  String get pdfEyedropper => 'Pipet';

  @override
  String get pdfImage => 'Afbeelding';

  @override
  String get pdfItalic => 'Cursief';

  @override
  String get pdfLine => 'Lijn';

  @override
  String get pdfLoadFailed => 'PDF kon niet worden gelezen';

  @override
  String get pdfLock => 'Vergrendelen';

  @override
  String get pdfMoveDown => 'Naar beneden';

  @override
  String get pdfMoveUp => 'Naar boven';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Pagina $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Annotaties';

  @override
  String get pdfObjectsEmptyBody =>
      'Deze PDF bevat geen annotaties en geen formuliervelden.';

  @override
  String get pdfObjectsEmptyTitle => 'Geen objecten aanwezig';

  @override
  String get pdfObjectsFormFields => 'Formuliervelden';

  @override
  String get pdfObjectsInfoBody =>
      'Verwijderde objecten zijn in het resultaat echt weg (geen overschilderen). Formuliervelden verschijnen niet aanvullend als annotaties — hun widgetannotatie wordt met het veld verwijderd.';

  @override
  String get pdfObjectsInfoTitle => 'Annotaties en formuliervelden';

  @override
  String get pdfObjectsLoadFailed => 'Objecten konden niet worden gelezen';

  @override
  String get pdfObjectsRemoveConfirm => 'Verwijderen';

  @override
  String get pdfObjectsRemoveFailed => 'Verwijderen mislukt';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objecten worden uit een nieuwe werkkopie verwijderd. Het origineel blijft ongewijzigd.',
      one:
          '1 object wordt uit een nieuwe werkkopie verwijderd. Het origineel blijft ongewijzigd.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Selectie verwijderen ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Objecten verwijderen?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objecten verwijderd (nieuw werkbestand). Exporteer het resultaat als alles klopt.',
      one:
          '1 object verwijderd (nieuw werkbestand). Exporteer het resultaat als alles klopt.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Objecten verwijderen';

  @override
  String get pdfObjectsUnnamed => '(zonder naam)';

  @override
  String get pdfPageColon => 'Pagina:';

  @override
  String get pdfPageLoadFailed => 'Pagina kon niet worden gerenderd';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Volgorde toepassen';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString pagina\'s worden uit de werkkopie verwijderd (origineel blijft ongewijzigd).',
      one:
          '1 pagina wordt uit de werkkopie verwijderd (origineel blijft ongewijzigd).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Selectie verwijderen';

  @override
  String get pdfPagesDeleteTitle => 'Pagina\'s verwijderen?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagina\'s verwijderd.',
      one: '1 pagina verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Pagina\'s verwijderen, sorteren, draaien en splitsen werkt structureel — de tekst van de pagina\'s blijft tekst. Bestaande tekst wijzigen kan niet. Het origineel blijft ongewijzigd; exporteer aan het einde het resultaat.';

  @override
  String get pdfPagesInfoTitle => 'Tekst blijft behouden';

  @override
  String get pdfPagesOrderApplied => 'Nieuwe volgorde overgenomen.';

  @override
  String get pdfPagesRotateFirst => 'Draaien (eerste selectie)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString 90° gedraaid.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagina\'s geselecteerd.',
      one: '1 pagina geselecteerd.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Splitsen bij selectie';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Bereik pagina $startString–$endString als apart bestand opgeslagen.';
  }

  @override
  String get pdfPagesSplitShared => 'Bereik is gedeeld.';

  @override
  String get pdfPagesTapToSelect => 'Tik pagina\'s aan om te selecteren.';

  @override
  String get pdfPagesTitle => 'Pagina\'s beheren';

  @override
  String get pdfPick => 'PDF selecteren';

  @override
  String pdfPickOther(String name) {
    return 'Andere PDF selecteren ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Afbeelding plaatsen';

  @override
  String get pdfPlaceTextTitle => 'Tekst plaatsen';

  @override
  String get pdfPlacementApply => 'Plaatsen en als nieuwe PDF exporteren';

  @override
  String get pdfPlacementFailed => 'Plaatsen mislukt';

  @override
  String get pdfPlacementHint =>
      'Sleep het element met je vinger, schaal het aan de hoekgreep rechtsonder. Het origineel blijft ongewijzigd — het resultaat is een nieuw bestand.';

  @override
  String get pdfPlacementUnknownElement => 'Onbekend element.';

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

    return 'Positie: $xString × $yString pt · Breedte: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Rechthoek in kleur afdekken, daarna tekst/afbeelding plaatsen';

  @override
  String get pdfProCreatePdf => 'PDF maken';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Lege pagina\'s samenstellen (tekst, afbeelding, vormen) en in de kluis opslaan';

  @override
  String get pdfProCurrentDate => 'Huidige datum';

  @override
  String get pdfProEnterStampText => 'Voer eerst een stempeltekst in.';

  @override
  String get pdfProFavorites => 'Favorieten';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Stempelfavorieten konden niet worden geladen';

  @override
  String get pdfProInfoBody =>
      'PDF Pro werkt structureel: bestaande tekst blijft behouden en kopieerbaar. Eerlijke grens: bestaande tekst kan alleen visueel worden vervangen (afdekken en opnieuw schrijven) — de originele tekst blijft daarbij in het bestand aanwezig; definitief verwijderen kan alleen via het zwart maken op rasterbasis. Het origineel blijft altijd ongewijzigd.';

  @override
  String get pdfProInfoTitle => 'Echt bewerken met tekstlaag';

  @override
  String get pdfProManagePagesSubtitle =>
      'Verwijderen, opnieuw sorteren, draaien, splitsen — met voorbeeld';

  @override
  String get pdfProManageSignatures => 'Opgeslagen handtekeningen beheren';

  @override
  String get pdfProManageSignaturesSubtitle =>
      'Aanmaken, bekijken, verwijderen';

  @override
  String get pdfProObjectsSubtitle =>
      'Annotaties en formuliervelden opsommen en verwijderen';

  @override
  String get pdfProPageEditor => 'Pagina bewerken (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Tik een regel aan en vervang deze — of plaats tekst, afbeeldingen en handtekeningen op de pagina';

  @override
  String get pdfProPageNumbers => 'Paginanummers („Pagina X van Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagina\'s',
      one: '1 pagina',
    );
    return 'Andere PDF selecteren ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Foto of afbeelding uit een bestand';

  @override
  String get pdfProPlaceSignature => 'Opgeslagen handtekening plaatsen';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Herbruikbare handtekening invoegen';

  @override
  String get pdfProPlaceStamp => 'Stempel plaatsen';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst in kader, rood of grijs';

  @override
  String get pdfProPlaceTextSubtitle => 'Vrije tekst met grootte en kleur';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Tekst zoeken, afdekken en opnieuw schrijven — originele tekst blijft in het bestand aanwezig';

  @override
  String get pdfProSaveFavorite => 'Opslaan als favoriet';

  @override
  String get pdfProStampAction => 'Stempelen';

  @override
  String get pdfProStampAllTitle => 'Op alle pagina\'s stempelen';

  @override
  String get pdfProStampPages => 'Paginanummers / datum stempelen';

  @override
  String get pdfProStampPagesSubtitle =>
      'Op alle pagina\'s, onderaan in het midden';

  @override
  String get pdfRectangle => 'Rechthoek';

  @override
  String get pdfReplaceAnyway => 'Toch vervangen';

  @override
  String get pdfReplaceApplyExport => 'Vervangen en als nieuwe PDF exporteren';

  @override
  String get pdfReplaceBgSampled =>
      'Achtergrondkleur overgenomen van de pagina.';

  @override
  String get pdfReplaceCaseSensitive => 'Hoofd-/kleine letters in acht nemen';

  @override
  String get pdfReplaceEnterQuery => 'Voer een zoektekst in.';

  @override
  String get pdfReplaceEnterReplacement => 'Voer een vervangingstekst in.';

  @override
  String get pdfReplaceFailed => 'Vervangen mislukt';

  @override
  String get pdfReplaceFontNote =>
      'Het lettertype wordt zo goed mogelijk nagebootst. Het originele lettertype is slechts gedeeltelijk in het bestand aanwezig en kan niet exact opnieuw worden gebruikt. Langere vervangingstekst wordt niet automatisch afgebroken zoals in Word — controleer na het vervangen of alles op de pagina past.';

  @override
  String get pdfReplaceFontSizePositive =>
      'De lettergrootte moet groter zijn dan 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString resultaten gevonden. Tik op een gemarkeerd resultaat om het te vervangen.',
      one:
          '1 resultaat gevonden. Tik op een gemarkeerd resultaat om het te vervangen.',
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
      other: '$countString resultaten op deze pagina',
      one: '1 resultaat op deze pagina',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'De nieuwe tekst wordt over de afgedekte plek geschreven. De oorspronkelijke tekst blijft in het bestand aanwezig en kan nog steeds worden gevonden en gekopieerd. Gebruik „Zwart maken“ om tekst definitief te verwijderen.';

  @override
  String get pdfReplaceInfoTitle => 'Visueel vervangen';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Geen resultaat voor „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Geen resultaat voor „$query“. Opmerking: pagina(\'s) $pages hebben geen tekstlaag (scan) — daar kan niet worden gezocht.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Pagina(\'s) $pages hebben geen tekstlaag (scan) en zijn niet doorzocht.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nDe vervanging blijft daardoor mogelijk herkenbaar in het document. Toch vervangen?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Vervanging valt mogelijk op';

  @override
  String get pdfReplaceReplacementLabel => 'Vervangingstekst';

  @override
  String get pdfReplaceSearchLabel => 'Zoektekst';

  @override
  String get pdfReplaceSelectHitFirst => 'Selecteer eerst een resultaat.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Geselecteerd: „$text“ (pagina $pageString';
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
  String get pdfReplaceTitle => 'Tekst vervangen (visueel)';

  @override
  String get pdfSaveSafTooltip => 'PDF opslaan (SAF)';

  @override
  String get pdfSaved => 'PDF opgeslagen.';

  @override
  String get pdfSearchButton => 'Zoeken';

  @override
  String get pdfSearchFailed => 'Zoeken mislukt';

  @override
  String pdfSelectedElement(String label) {
    return 'Geselecteerd: $label';
  }

  @override
  String get pdfShareTooltip => 'PDF delen';

  @override
  String get pdfShared => 'PDF is gedeeld.';

  @override
  String get pdfSignature => 'Handtekening';

  @override
  String get pdfSizePtLabel => 'Grootte (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Grootte: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Tik de pagina aan …';

  @override
  String get pdfText => 'Tekst';

  @override
  String get pdfTextColorLabel => 'Tekstkleur:';

  @override
  String get pdfToolsCompress => 'PDF comprimeren';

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

    return 'Het resultaat ($resultBytesString bytes) is niet kleiner dan het origineel ($originalBytesString bytes). Er is niets geëxporteerd — het origineel blijft het betere bestand.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Pagina\'s als afbeeldingen opnieuw coderen — eerlijk, met groottevergelijking';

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

    return 'Gecomprimeerd: $originalBytesString → $resultBytesString bytes.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Handtekening inbedden';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Opgeslagen of nieuwe handtekening vrij op de pagina plaatsen (geen gekwalificeerde handtekening)';

  @override
  String get pdfToolsHowBody =>
      'Pagina\'s worden op het apparaat als afbeeldingen verwerkt. Het resultaat is een nieuwe PDF zonder tekstlaag (pagina\'s zijn niet doorzoekbaar) en zonder de metagegevens van het origineel. Het origineel blijft altijd ongewijzigd.';

  @override
  String get pdfToolsHowTitle => 'Zo werken de gereedschappen';

  @override
  String get pdfToolsMerge => 'PDF\'s samenvoegen';

  @override
  String get pdfToolsMergeSubtitle =>
      'Meerdere PDF\'s in gekozen volgorde tot één PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Samengevoegd: $countString PDF\'s → nieuw bestand aangemaakt.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Tekst, stempels en afbeeldingen plaatsen, pagina\'s beheren — de tekstlaag blijft behouden';

  @override
  String get pdfToolsProcessing =>
      'Wordt verwerkt — grote PDF\'s hebben even tijd nodig.';

  @override
  String get pdfToolsRedact => 'Echt zwart maken (redactie)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Gebieden worden als pixels verwijderd — niet alleen overgeschilderd';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Handtekeningen eenmaal tekenen en zo vaak gebruiken als je wilt';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Selecteer minstens 2 PDF\'s.';

  @override
  String get pdfToolsTitle => 'PDF-gereedschappen';

  @override
  String get pdfUnlock => 'Ontgrendelen';

  @override
  String get redactApply => 'Toepassen';

  @override
  String get redactApplyExport => 'Zwart maken en als nieuwe PDF exporteren';

  @override
  String get redactConfirmLabel => 'Zwart maken';

  @override
  String get redactConfirmMessage =>
      'De gemarkeerde gebieden worden op een rasterkopie van de pagina permanent als pixels zwart gemaakt. Het resultaat is een nieuwe PDF zonder tekstlaag; het origineel blijft ongewijzigd. Controleer het resultaat vóór het doorgeven.';

  @override
  String get redactConfirmTitle => 'Echt zwart maken?';

  @override
  String get redactDeleteProfileTooltip => 'Profiel verwijderen';

  @override
  String get redactDragHint => 'Trek gebieden met je vinger of de muis open:';

  @override
  String get redactFailed => 'Zwart maken mislukt';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gebieden',
      one: '1 gebied',
    );
    return 'De huidige gebieden op deze pagina worden vervangen door de $_temp0 van het profiel. Profielen zijn pagina-onafhankelijk (relatieve coördinaten): op pagina\'s met een ander formaat liggen de gebieden relatief op dezelfde plek, maar dekken ze mogelijk andere inhoud af — controleer de markeringen vóór het zwart maken.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Profiel „$name“ toepassen?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profiel „$name“ is beschadigd';
  }

  @override
  String get redactProfileDeleteFailed => 'Profiel kon niet worden verwijderd';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Profiel „$name“ echt verwijderen?';
  }

  @override
  String get redactProfileDeleteTitle => 'Profiel verwijderen?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profiel „$name“ heeft geen gebieden.';
  }

  @override
  String get redactProfileNameLabel => 'Profielnaam (bijv. ID-kopie)';

  @override
  String get redactProfileSaveFailed => 'Profiel kon niet worden opgeslagen';

  @override
  String get redactProfileSaveTitle => 'Profiel opslaan';

  @override
  String redactProfileSaved(String name) {
    return 'Profiel „$name“ opgeslagen.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profielen konden niet worden geladen';

  @override
  String get redactProfilesNote =>
      'Profielen zijn pagina-onafhankelijk (relatieve coördinaten). Toepassen vervangt de gebieden van de momenteel gekozen pagina — altijd pas na bevestiging.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gebieden',
      one: '1 gebied',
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

    return 'Gebied $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Omschrijving gebied $indexString';
  }

  @override
  String get redactRemoveRegion => 'Gebied verwijderen';

  @override
  String get redactSaveRegionsAsProfile => 'Gebieden als profiel opslaan';

  @override
  String get redactSavedProfiles => 'Opgeslagen profielen';

  @override
  String get redactTitle => 'Echt zwart maken';

  @override
  String get redactVerifyButton =>
      'Zwartmaking controleren (verificatiecontrole)';

  @override
  String get redactVerifyCoveredTitle =>
      'In het origineel afgedekte begrippen:';

  @override
  String get redactVerifyFailed => 'Verificatiecontrole mislukt';

  @override
  String get redactVerifyImportant =>
      'Belangrijk: de controle onderzoekt de tekstlaag. Wat in de afbeelding zelf leesbaar zou blijven, kan deze niet zien — vergelijk de begrippenlijst hierboven met de resultaat afbeelding vóór je deze doorgeeft.';

  @override
  String get redactVerifyNoText =>
      'Onder de zwartgemaakte gebieden lag geen leesbare tekst (bijv. scan zonder tekstlaag) — de tekstcontrole kon geen begrippen controleren. Controleer de resultaat afbeelding zelf.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Slechts gedeeltelijk afgedekt — controleer dit in de resultaat afbeelding: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Alle afgedekte begrippen zijn in het resultaat niet meer te vinden.';

  @override
  String get redactVerifyRasterNote =>
      'Het resultaat is een rasterafbeelding zonder tekstlaag — begrippen zijn daar niet doorzoekbaar of kopieerbaar.';

  @override
  String get redactVerifyTitle => 'Verificatiecontrole van de zwartmaking';

  @override
  String redactVerifyWarning(String terms) {
    return 'Waarschuwing: deze begrippen zijn in het resultaat nog gevonden: $terms';
  }

  @override
  String get redactWhyBody =>
      'Eenvoudig overschilderen laat de tekst in de PDF achter — deze blijft kopieerbaar. Hier wordt de pagina als afbeelding gerenderd en worden de gebieden als pixels vervangen. Prijs: het resultaat is een afbeeldings-PDF zonder tekstlaag en is niet doorzoekbaar. Het origineel blijft altijd ongewijzigd.';

  @override
  String get redactWhyTitle => 'Waarom zwart maken op rasterbasis?';

  @override
  String get reminderAddButton => 'Herinnering toevoegen';

  @override
  String get reminderAnchorContractEnd => 'Einde contract';

  @override
  String get reminderAnchorFieldLabel => 'Referentiepunt';

  @override
  String get reminderAnchorNoticeDay => 'Opzegdag';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset vóór de $anchor → ankerdatum ontbreekt';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset van tevoren → herinnering op $date';
  }

  @override
  String get reminderValueFieldLabel => 'Waarde';

  @override
  String get reminderWholeNumberError =>
      'Voer een geheel getal van minstens 1 in.';

  @override
  String get roomsAdd => 'Kamer';

  @override
  String get roomsAddDefect => 'Gebrek toevoegen';

  @override
  String get roomsAddTitle => 'Kamer toevoegen';

  @override
  String get roomsConditionDefect => 'Gebreken';

  @override
  String get roomsConditionHeader => 'Staat';

  @override
  String roomsConditionLine(String condition) {
    return 'Staat: $condition';
  }

  @override
  String get roomsConditionOk => 'in orde';

  @override
  String get roomsConditionOpen => 'open';

  @override
  String get roomsConditionUninspected => 'niet gecontroleerd';

  @override
  String get roomsDefectCostHelper =>
      'Voor de borgafrekening bij vertrek; leeg = niet gekwantificeerd.';

  @override
  String get roomsDefectCostInvalid => 'Geen geldig bedrag (bijv. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Reparatiekosten (optioneel)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Het gebrek „$title“ wordt met alle foto\'s verwijderd.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Gebrek verwijderen?';

  @override
  String get roomsDefectDeleteTooltip => 'Gebrek verwijderen';

  @override
  String get roomsDefectDescLabel => 'Beschrijving';

  @override
  String get roomsDefectEditTitle => 'Gebrek bewerken';

  @override
  String get roomsDefectTitleLabel => 'Omschrijving *';

  @override
  String get roomsDefectsHeader => 'Gebreken';

  @override
  String get roomsDeleteRoom => 'Kamer verwijderen';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'De kamer „$name“ wordt met alle gebreken en foto\'s verwijderd.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Kamer verwijderen?';

  @override
  String get roomsEmpty => 'Geen kamers aanwezig.';

  @override
  String get roomsNameLabel => 'Kamernaam';

  @override
  String get roomsNoDefects => 'Geen gebreken in deze kamer.';

  @override
  String get roomsNotFound => 'Kamer niet gevonden.';

  @override
  String get roomsPhotoImportFailed => 'Foto kon niet worden geïmporteerd';

  @override
  String get roomsPhotosLoadFailed => 'Foto\'s konden niet worden geladen';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Reparatiekosten: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Reparatiekosten: niet gekwantificeerd';

  @override
  String get roomsRoom => 'Kamer';

  @override
  String get roomsTitle => 'Kamers & gebreken';

  @override
  String get save => 'Opslaan';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Deze doos is niet gevonden (doos $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Vreemde QR-code (wordt niet uitgevoerd):\n$code';
  }

  @override
  String get scanHint =>
      'Houd het etiket van een doos in het kader — de doos opent direct. Werkt volledig offline.';

  @override
  String get scanTitle => 'QR-code scannen';

  @override
  String get scanTorchTooltip => 'Zaklamp';

  @override
  String get search => 'Zoeken';

  @override
  String get searchBoxGone => 'Doos bestaat niet meer.';

  @override
  String get searchBoxItems => 'Inhoud van dozen';

  @override
  String get searchBoxes => 'Dozen';

  @override
  String get searchChecklist => 'Checklist';

  @override
  String get searchDocuments => 'Documenten';

  @override
  String get searchEmptyPrompt =>
      'Voer een zoekterm in om alle modules te doorzoeken.';

  @override
  String get searchEntryGone => 'Item bestaat niet meer.';

  @override
  String get searchFieldLabel => 'Zoeken';

  @override
  String get searchHandovers => 'Overdrachten';

  @override
  String get searchHintExample =>
      'bijv. keukenmachine, huurovereenkomst, adreswijziging …';

  @override
  String get searchLedger => 'Boekingen';

  @override
  String get searchLocalNote =>
      'Het zoeken gebeurt volledig op dit apparaat (FTS5-index). Er worden geen gegevens verzonden.';

  @override
  String get searchNoDetailPage =>
      'Voor dit resultaat is er geen detailpagina.';

  @override
  String searchNoResults(String query) {
    return 'Geen resultaten voor „$query“.';
  }

  @override
  String get searchOther => 'Overig';

  @override
  String get searchSubscriptions => 'Abonnementen & contracten';

  @override
  String get searchTaskGone => 'Taak bestaat niet meer.';

  @override
  String get searchTemplateDrafts => 'Sjabloonconcepten';

  @override
  String get seedItemBroadcastFee => 'Omroepbijdrage opnieuw registreren';

  @override
  String get seedItemCarInsurance =>
      'Auto opnieuw registreren (indien aanwezig), adres bij verzekeraars wijzigen';

  @override
  String get seedItemDefrostFridge =>
      'Koelkast ontdooien, diepvriesproducten opmaken';

  @override
  String get seedItemDepositReturn => 'Terugbetaling borg oude woning volgen';

  @override
  String get seedItemDepositReturnDesc =>
      'Documenteer dit in het borgboek van de overdracht.';

  @override
  String get seedItemHandoverProtocol =>
      'Overdrachtsprotocol oude en nieuwe woning met foto\'s + handtekening';

  @override
  String get seedItemInternet =>
      'Internet/telefoon overzetten of nieuw afsluiten';

  @override
  String get seedItemKeyHandoverDates =>
      'Afspraken voor sleuteloverdracht oud/nieuw maken';

  @override
  String get seedItemLeaseSigned =>
      'Huurovereenkomst nieuwe woning ondertekend, borg geregeld';

  @override
  String get seedItemMailForwarding =>
      'Aanvraag voor het doorsturen van post bij de post instellen';

  @override
  String get seedItemMeterPhotos => 'Meterstanden oude woning fotograferen';

  @override
  String get seedItemMeterPhotosDesc =>
      'Het beste direct vastleggen in de module Overdracht.';

  @override
  String get seedItemMovers =>
      'Verhuisbedrijf/transport boeken of helpers organiseren';

  @override
  String get seedItemMovingDay =>
      'Verhuisdag: dozen tellen, QR-scan bij in-/uitladen';

  @override
  String get seedItemNamePlates =>
      'Naamplaatjes deurbel/brievenbus, woning op gebreken controleren';

  @override
  String get seedItemNotifyAddress =>
      'Werkgever, zorgverzekeraar en bank over het nieuwe adres informeren';

  @override
  String get seedItemPackingSupplies =>
      'Dozen, verpakkingsmateriaal en etiketten aanschaffen; opruimen';

  @override
  String get seedItemRegistration => 'Inschrijving bij de gemeente';

  @override
  String get seedItemRegistrationDesc =>
      'Gebruikelijke termijn: 14 dagen na intrek — controleer dit lokaal.';

  @override
  String get seedItemStandingOrders =>
      'Doorlopende opdrachten en abonnementen op nieuw adres/kosten controleren';

  @override
  String get seedItemTerminateOld => 'Oude woning tijdig opzeggen';

  @override
  String get seedItemTerminateOldDesc =>
      'Controleer de termijn in je eigen huurovereenkomst.';

  @override
  String get seedItemUnpackInventory =>
      'Alle dozen uitgepakt? Inventaris exporteren voor de inboedelverzekering';

  @override
  String get seedItemUtilities =>
      'Elektriciteit/gas: afmelden oud, aanmelden nieuw';

  @override
  String get seedItemUtilitiesDesc =>
      'Noteer de meterstanden op de overdrachtsdag (module Overdracht).';

  @override
  String get seedKeyTypeBasement => 'Kelder';

  @override
  String get seedKeyTypeFlat => 'Woning';

  @override
  String get seedKeyTypeFrontDoor => 'Voordeur';

  @override
  String get seedKeyTypeGarage => 'Garage';

  @override
  String get seedKeyTypeMailbox => 'Brievenbus';

  @override
  String get seedKeyTypeOther => 'Overig';

  @override
  String get seedRoomBalcony => 'Balkon/terras';

  @override
  String get seedRoomBasement => 'Kelder';

  @override
  String get seedRoomBathroom => 'Badkamer';

  @override
  String get seedRoomBedroom => 'Slaapkamer';

  @override
  String get seedRoomGarage => 'Garage/parkeerplaats';

  @override
  String get seedRoomHallway => 'Gang';

  @override
  String get seedRoomKidsRoom => 'Kinderkamer';

  @override
  String get seedRoomKitchen => 'Keuken';

  @override
  String get seedRoomLivingRoom => 'Woonkamer';

  @override
  String get seedRoomOffice => 'Kantoor';

  @override
  String get seedRoomStorage => 'Berging';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Instellingen';

  @override
  String get settingsBackupReminderSubtitle =>
      'Melding als er nog nooit of sinds meer dan 30 dagen geen back-up is gemaakt.';

  @override
  String get settingsBackupReminderTitle =>
      'Back-upherinnering op het startscherm';

  @override
  String get settingsBrowserOpenFailed =>
      'De browser kon niet worden geopend — bezoek het adres hierboven handmatig.';

  @override
  String get settingsCheckUpdates => 'Controleren op updates';

  @override
  String get settingsCopyDiagnostics => 'Diagnosegegevens kopiëren';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopieert app-versie en apparaatgegevens naar het klembord. Er wordt niets automatisch verzonden.';

  @override
  String get settingsDiagnosticsCopied => 'Diagnosegegevens gekopieerd.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (build $buildString)\nSchemaversie: $schemaString\nPlatform: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Blokkeert de updatecontrole volledig: er vindt helemaal geen internettoegang plaats — ook niet bij „Controleren op updates“.';

  @override
  String get settingsForceOfflineTitle => 'Offline-modus afdwingen';

  @override
  String get settingsInstalledVersion => 'Geïnstalleerde versie';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageHint =>
      'Taal van de app-interface. „Systeemtaal“ neemt de taal van je apparaat over als deze wordt ondersteund, anders Engels.';

  @override
  String get settingsLanguageSystem => 'Systeemtaal';

  @override
  String get settingsOpenReleasePage => 'Releasepagina openen';

  @override
  String get settingsReminderLeadEmpty =>
      'Geef minstens één geldige aanlooptijd op.';

  @override
  String get settingsReminderLeadHelper =>
      'Bijv. „14,3“ = 14 en 3 dagen vóór de deadline. Er worden onnauwkeurige alarmen gebruikt (geen exacte wekker); herinneringen komen rond 09:00 uur.';

  @override
  String get settingsReminderLeadInvalid =>
      'Geef alleen hele getallen op, gescheiden door komma\'s — niet opgeslagen.';

  @override
  String get settingsReminderLeadLabel =>
      'Aanlooptijd herinnering (dagen, door komma\'s gescheiden)';

  @override
  String get settingsReminderLeadSaved => 'Aanlooptijd opgeslagen.';

  @override
  String get settingsSectionAppearance => 'Weergave';

  @override
  String get settingsSectionDiagnostics => 'Diagnose';

  @override
  String get settingsSectionPhotos => 'Foto\'s';

  @override
  String get settingsSectionReminders => 'Herinneringen';

  @override
  String get settingsSectionUpdates => 'Updates';

  @override
  String get settingsStripExifSubtitle =>
      'Verwijdert onder meer gps-locaties uit geïmporteerde foto\'s. Per foto te wijzigen in het importvenster.';

  @override
  String get settingsStripExifTitle =>
      'EXIF-gegevens bij import verwijderen (standaard)';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeSystem => 'Systeemstandaard';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versie $version is beschikbaar';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Versie $version is beschikbaar.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'De updatecontrole wordt geblokkeerd door de afgedwongen offline-modus.';

  @override
  String get settingsUpdateCheckFailed =>
      'Controle momenteel niet mogelijk (geen netwerk of server niet bereikbaar) — de app blijft offline normaal werken.';

  @override
  String get settingsUpdateInfoText =>
      'De app werkt volledig offline. Alleen de updatecontrole gebruikt internet: deze downloadt een klein versiebestand en vergelijkt de versie — er worden geen gegevens van je apparaat verzonden. Updates download je zelf via de releasepagina; de app installeert niets vanzelf.';

  @override
  String get settingsUpdateUpToDate => 'Je bent up-to-date.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (build $buildString)';
  }

  @override
  String get signAnyway => 'Toch ondertekenen';

  @override
  String get signBackToCheck => 'Terug naar de controle';

  @override
  String get signBothRequired =>
      'Beide handtekeningen zijn nodig (teken correct, tik niet alleen).';

  @override
  String get signChooseTitle => 'Handtekening kiezen';

  @override
  String get signClearSignature => 'Handtekening wissen';

  @override
  String get signConfirmMessage =>
      'Na het ondertekenen is het protocol vergrendeld en kan het niet meer worden gewijzigd. De hashketen wordt bevroren. Correcties zijn daarna alleen als nieuwe versie mogelijk.';

  @override
  String get signConfirmTitle => 'Overdracht ondertekenen?';

  @override
  String signCreatedOn(String date) {
    return 'Aangemaakt op $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'De handtekening „$name“ wordt met haar bestanden verwijderd. Reeds gemaakte PDF\'s blijven ongewijzigd.';
  }

  @override
  String get signDeleteTitle => 'Handtekening verwijderen?';

  @override
  String get signDeleteTooltip => 'Handtekening verwijderen';

  @override
  String get signDeleted => 'Handtekening verwijderd.';

  @override
  String get signDisclaimerShort =>
      'De handtekeningen zijn eenvoudige elektronische handtekeningen en geen gekwalificeerde elektronische handtekening volgens eIDAS. De hashketen maakt latere wijzigingen herkenbaar.';

  @override
  String get signDisclaimerTime =>
      'Opmerking: tijdsaanduidingen zijn afkomstig van de apparaatklok en zijn niet beveiligd tegen manipulatie. De handtekeningen zijn geen gekwalificeerde elektronische handtekening volgens eIDAS.';

  @override
  String get signDrawNew => 'Nieuw tekenen';

  @override
  String get signDrawNewEllipsis => 'Nieuw tekenen …';

  @override
  String get signDrawTitle => 'Handtekening tekenen';

  @override
  String get signEmptyOrTooShort => 'De handtekening is leeg of te kort.';

  @override
  String get signEmptyText =>
      'Nog geen handtekening opgeslagen.\nTeken een handtekening en gebruik deze zo vaak als je wilt om in PDF\'s in te bedden.';

  @override
  String get signFileMissing => 'Bestand ontbreekt!';

  @override
  String get signImageNote =>
      'De handtekening wordt als afbeelding ingevoegd. Dit is geen digitale (cryptografische) handtekening.';

  @override
  String get signIncompleteText =>
      'Deze punten ontbreken nog. Je kunt nu terug naar de controle of bewust toch ondertekenen.';

  @override
  String get signIncompleteTitle => 'Protocol is nog onvolledig';

  @override
  String get signInfoBody =>
      'Eenmaal tekenen, zo vaak als je wilt op PDF-pagina\'s plaatsen. Alleen de streektekening (transparant) wordt opgeslagen — dit is geen gekwalificeerde elektronische handtekening volgens eIDAS.';

  @override
  String get signInfoTitle => 'Waarvoor zijn opgeslagen handtekeningen?';

  @override
  String get signIntro =>
      'Beide partijen ondertekenen direct op het apparaat. Daarna wordt de hashketen berekend en de overdracht vergrendeld.';

  @override
  String signLandlordSignature(String name) {
    return 'Handtekening verhuurder ($name)';
  }

  @override
  String get signNameHint => 'bijv. Mijn naam';

  @override
  String get signNameLabel => 'Naam van de handtekening';

  @override
  String get signNameRequired => 'Geef een naam op voor de handtekening.';

  @override
  String get signNavSubtitleSigned => 'Handtekeningen en hashketen controleren';

  @override
  String get signNavSubtitleUnsigned =>
      'Huurder en verhuurder ondertekenen, hashketen bevriezen';

  @override
  String get signNoneYetLong =>
      'Nog geen opgeslagen handtekening — maak er eerst een aan onder „Opgeslagen handtekeningen“.';

  @override
  String get signNoneYetShort =>
      'Nog geen handtekening opgeslagen — maak er eerst een aan.';

  @override
  String get signNowButton => 'Nu ondertekenen en vergrendelen';

  @override
  String get signPadLabel => 'Handtekening';

  @override
  String get signPlaceTitle => 'Handtekening plaatsen';

  @override
  String get signRenderFailed => 'De handtekening kon niet worden gerenderd.';

  @override
  String get signSaved => 'Handtekening opgeslagen.';

  @override
  String get signSavedFile => 'Handtekening opgeslagen (SVG-bestand)';

  @override
  String get signSavedTitle => 'Opgeslagen handtekeningen';

  @override
  String get signSignedSubtitle => 'Deze overdracht is vergrendeld.';

  @override
  String get signSignedTitle => 'Ondertekend';

  @override
  String get signSigningButton => 'Wordt ondertekend …';

  @override
  String get signSuccess => 'Overdracht ondertekend en vergrendeld.';

  @override
  String signTenantSignature(String name) {
    return 'Handtekening huurder ($name)';
  }

  @override
  String get signTitle => 'Ondertekenen';

  @override
  String get signUndoStroke => 'Laatste streek ongedaan maken';

  @override
  String get signViewTitle => 'Handtekeningen bekijken';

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
      other: '$charsString tekens',
      one: '1 teken',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString woorden',
      one: '1 woord',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString regels',
      one: '1 regel',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 tekens';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ wordt definitief verwijderd.';
  }

  @override
  String get storageDeleteExportTitle => 'Export verwijderen?';

  @override
  String get storageDeleteExportTooltip => 'Export verwijderen';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ wordt definitief verwijderd. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get storageDeleteFileTitle => 'Bestand verwijderen?';

  @override
  String get storageDeleteFileTooltip => 'Bestand verwijderen';

  @override
  String get storageEmptyReport => 'Geen rapport beschikbaar.';

  @override
  String get storageExportsSection => 'Exports';

  @override
  String get storageHealthSubtitle =>
      'Uitgebreide controle: database, zoekindex, bestanden, hashketens, machtigingen, update- en offlinestatus. Alleen-lezen; reparaties alleen op uitdrukkelijke actie.';

  @override
  String get storageIntegrityError => 'Database-integriteit: FOUT';

  @override
  String get storageIntegrityNote =>
      'Gecontroleerd met PRAGMA integrity_check. Herstel bij fouten een back-up uit een intact bestand.';

  @override
  String get storageIntegrityOk => 'Database-integriteit: in orde';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mediabestanden',
      one: '1 mediabestand',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Geen exportbestanden aanwezig.';

  @override
  String get storageNoOrphans => 'Geen wezen gevonden.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bestanden zonder verwijzing',
      one: '1 bestand zonder verwijzing',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Deze bestanden worden door geen enkel item meer gebruikt. Verwijderen is definitief.';

  @override
  String get storageOrphansSection =>
      'Mediabestanden zonder verwijzing (wezen)';

  @override
  String get storageTitle => 'Opslag & integriteit';

  @override
  String storageTotalSize(String size) {
    return 'Totale grootte: $size';
  }

  @override
  String get subAddTitle => 'Abonnement toevoegen';

  @override
  String get subAmountLabel => 'Bedrag';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/maand)';
  }

  @override
  String get subBillingLabel => 'Facturering';

  @override
  String subCancelBySuffix(String date) {
    return '\nOpzeggen vóór: $date';
  }

  @override
  String get subCycleHalfyearly => 'halfjaarlijks';

  @override
  String get subCycleMonthly => 'maandelijks';

  @override
  String get subCycleQuarterly => 'per kwartaal';

  @override
  String get subCycleWeekly => 'wekelijks';

  @override
  String get subCycleYearly => 'jaarlijks';

  @override
  String get subDeadlinePassedSuffix => ' — deadline verstreken!';

  @override
  String subDeleteMessage(String title) {
    return 'Het abonnement „$title“ wordt verwijderd.';
  }

  @override
  String get subDeleteTitle => 'Abonnement verwijderen?';

  @override
  String get subEditTitle => 'Abonnement bewerken';

  @override
  String get subEmpty =>
      'Geen abonnementen of contracten vastgelegd.\nVoer je lopende contracten in om maand- en jaarkosten en opzegtermijnen in het oog te houden.';

  @override
  String get subFab => 'Abonnement';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Het abonnement „$title“ wordt als opgezegd gemarkeerd en telt niet meer mee voor de maandlasten.';
  }

  @override
  String get subMarkCancelledTitle => 'Markeren als opgezegd?';

  @override
  String get subMarkCancelledTooltip => 'Markeren als opgezegd';

  @override
  String get subMonthlyTotalTitle => 'Maandlasten van alle abonnementen';

  @override
  String get subNextRenewalLabel => 'Volgende verlenging / einde contract';

  @override
  String get subNotFound => 'Abonnement niet gevonden.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Uiterlijk opzeggen op: $deadline (verlenging: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Opzeggen vóór“ = verlenging minus opzegtermijn.';

  @override
  String subPerYear(String amount) {
    return 'per jaar: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Prognose: $monthly per maand · $yearly per jaar';
  }

  @override
  String get subProviderLabel => 'Aanbieder';

  @override
  String subRenewalSuffix(String date) {
    return '\nVerlenging: $date';
  }

  @override
  String get subTitle => 'Abonnementen & contracten';

  @override
  String get termAidCatAll => 'Alle';

  @override
  String get termAidCatBehoerde => 'Instanties & bewijsstukken';

  @override
  String get termAidCatGeld => 'Geld & borg';

  @override
  String get termAidCatUebergabe => 'Overdracht';

  @override
  String get termAidCatUmzug => 'Verhuizing & logistiek';

  @override
  String get termAidCatVertrag => 'Contract & opzegging';

  @override
  String get termAidDisclaimer =>
      'Korte oriëntatie voor het dagelijks leven — geen juridisch advies.';

  @override
  String get termAidEntrySubtitle =>
      'Duitse vakbegrippen vertaald en kort uitgelegd';

  @override
  String get termAidExplanationLabel => 'Uitleg in het Duits';

  @override
  String get termAidGermanLabel => 'Duits begrip';

  @override
  String get termAidIntro =>
      'Duitse vakbegrippen rond huren en verhuizen — vertaald en kort uitgelegd, zodat je brieven, contracten en documenten juist kunt indelen.';

  @override
  String get termAidNoResults => 'Geen begrip gevonden.';

  @override
  String get termAidSearchHint => 'Begrip zoeken …';

  @override
  String get termAidTitle => 'Begrippenhulp Duits';

  @override
  String tplAddEntry(String label) {
    return '$label: item toevoegen';
  }

  @override
  String get tplAddItem => 'Post toevoegen';

  @override
  String get tplAlignCenter => 'Gecentreerd';

  @override
  String get tplAlignLeft => 'Links';

  @override
  String get tplApply => 'Toepassen';

  @override
  String get tplChangeDesign => 'Ontwerp wijzigen';

  @override
  String get tplChoosePhoto => 'Foto selecteren';

  @override
  String get tplContinueToForm => 'Doorgaan naar het formulier';

  @override
  String get tplContinueToText => 'Doorgaan naar de tekst';

  @override
  String get tplCreatePdf => 'PDF maken';

  @override
  String get tplCustomRateHint => 'bijv. 8,5';

  @override
  String get tplCustomRateLabel => 'Eigen tarief (in procent)';

  @override
  String get tplDesignIntro =>
      'Kies eerst een ontwerp. Je kunt het later met dezelfde gegevens wijzigen.';

  @override
  String get tplDocumentGone => 'Dit document bestaat niet meer.';

  @override
  String get tplDocumentNotFound => 'Document niet gevonden';

  @override
  String get tplDocumentTextLabel => 'Documenttekst (vrij bewerkbaar)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Item $numberString';
  }

  @override
  String get tplExport => 'Exporteren';

  @override
  String get tplExportCancelled => 'Export geannuleerd.';

  @override
  String get tplFillAtLeastOneItem => 'Vul minstens één post in.';

  @override
  String tplFillField(String label) {
    return 'Vul „$label“ in.';
  }

  @override
  String get tplFullTextNote =>
      'Er wordt altijd de volledige tekst in de PDF overgenomen.';

  @override
  String get tplItemDescription => 'Beschrijving';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Post $numberString';
  }

  @override
  String get tplItemQuantity => 'Aantal';

  @override
  String get tplItemUnitPrice => 'Eenheidsprijs';

  @override
  String get tplItems => 'Posten';

  @override
  String get tplPdfSaved => 'PDF opgeslagen.';

  @override
  String get tplPdfSavedToVault => 'PDF opgeslagen in de kluis.';

  @override
  String get tplPdfShared => 'PDF is gedeeld.';

  @override
  String get tplPhotoTaken => 'Foto overgenomen.';

  @override
  String get tplRemoveEntry => 'Item verwijderen';

  @override
  String get tplRemoveItem => 'Post verwijderen';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Verplicht veld ontbreekt: $label';
  }

  @override
  String get tplReset => 'Resetten';

  @override
  String get tplSaveToVault => 'Opslaan in de kluis';

  @override
  String get tplSaveToVaultAgain => 'Opnieuw opslaan in de kluis';

  @override
  String get tplSavedInVaultBanner => 'Deze PDF is opgeslagen in de kluis.';

  @override
  String get tplShare => 'Delen';

  @override
  String get tplSmallBusinessNote => 'Kleine ondernemer (§ 19 UStG): geen btw.';

  @override
  String get tplStepDesign => 'Ontwerp';

  @override
  String get tplStepForm => 'Formulier';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Stap $stepString van $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Tekst';

  @override
  String tplTotalsGross(String gross) {
    return 'Totaal: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Netto $net · Btw $vat';
  }

  @override
  String get tplTypoAccentColor => 'Accent-/kopbandkleur';

  @override
  String get tplTypoBodyText => 'Doorlopende tekst';

  @override
  String get tplTypoBodyWeight => 'Gewicht tekst';

  @override
  String get tplTypoCustomColorLabel => 'Eigen kleur (hex, bijv. 37474F)';

  @override
  String get tplTypoDefault => 'Standaard';

  @override
  String tplTypoDesignNote(String name) {
    return 'Ontwerp: $name — wijzigingen worden met het concept opgeslagen.';
  }

  @override
  String get tplTypoFontFamily => 'Lettertypefamilie';

  @override
  String get tplTypoFontSizeTotal => 'Lettergrootte totaal';

  @override
  String get tplTypoHeaderAlign => 'Kopuitlijning';

  @override
  String get tplTypoHeadingLetterSpacing => 'Letterspatiëring koppen';

  @override
  String get tplTypoHeadingWeight => 'Gewicht koppen';

  @override
  String get tplTypoHeadings => 'Koppen';

  @override
  String get tplTypoLineSpacing => 'Regelafstand';

  @override
  String get tplTypoOverflowWarning =>
      'Opmerking: de gekozen grootte is zeer groot. Lange secties kunnen daardoor naar verdere pagina\'s vloeien of in vaste lay-outs (zijbalk/kopband) overlopen — het voorbeeld toont het resultaat ongewijzigd.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Tekstkleur';

  @override
  String get tplTypography => 'Typografie';

  @override
  String get tplWeightBold => 'Vet';

  @override
  String get tplWeightLight => 'Licht';

  @override
  String get tplWeightMedium => 'Middel';

  @override
  String get tplWeightRegular => 'Normaal';

  @override
  String get tplWeightThin => 'Dun';

  @override
  String get unitDays => 'Dagen';

  @override
  String get unitMonths => 'Maanden';

  @override
  String get unitWeeks => 'Weken';

  @override
  String get vaultCategoryContract => 'Contract';

  @override
  String get vaultCategoryIdCopy => 'ID/kopie';

  @override
  String get vaultCategoryInsurance => 'Verzekering';

  @override
  String get vaultCategoryInvoice => 'Factuur';

  @override
  String get vaultCategoryOther => 'Overig';

  @override
  String get vaultCategoryWarranty => 'Garantie';

  @override
  String get vaultCreateImportFile => 'Bestand importeren';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Bestaand bestand (PDF, afbeelding, tekst …) in de kluis plaatsen';

  @override
  String get vaultCreateNewTextDoc => 'Nieuw tekstdocument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Schrijven in de editor — met opmaak, tabellen en afbeeldingen, op elk moment opnieuw bewerkbaar';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · opzeggen vóór $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · eindigt $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · herinnering aan';

  @override
  String get vaultDocumentFab => 'Document';

  @override
  String get vaultEmergencyTileSubtitle => 'Noodgegevens als afdrukbare PDF';

  @override
  String get vaultEmptyCategory => 'Geen documenten in deze categorie.';

  @override
  String get vaultEmptyDocuments =>
      'Nog geen documenten in de kluis.\nDocumenten worden via bestandsselectie geïmporteerd en blijven op het apparaat.';

  @override
  String get vaultFilterAll => 'Alle';

  @override
  String get vaultNotes => 'Notities';

  @override
  String get vaultNotificationsNotAllowed =>
      'Meldingen zijn niet toegestaan — de deadline blijft zichtbaar in de app, maar er komt geen herinnering.';

  @override
  String get vaultPdfToolsTile => 'PDF-gereedschappen';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Samenvoegen, comprimeren, handtekening inbedden, echt zwart maken';

  @override
  String get vaultSaving => 'Opslaan …';

  @override
  String get vaultShare => 'Delen';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle => 'Maand-/jaarkosten en opzegtermijnen';

  @override
  String get vaultTitle => 'Kluis & deadlines';

  @override
  String get vaultTitleRequired => 'Voer een titel in';

  @override
  String get vaultUnitLabel => 'Eenheid';

  @override
  String get csvAddColumn => 'Kolom toevoegen';

  @override
  String get csvAddRow => 'Rij toevoegen';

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

    return 'Cel $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Kolom verwijderen';

  @override
  String get csvDeleteRow => 'Rij verwijderen';

  @override
  String get csvEditorTitle => 'Tabeleditor';

  @override
  String get csvExportCsv => 'Exporteren als CSV';

  @override
  String get csvExportPdf => 'Exporteren als PDF';

  @override
  String get csvFilterHint => 'Filter (rijen filteren)';

  @override
  String get csvFormulaHint =>
      'Opmerking: Inhoud die begint met =, +, - of @ wordt bij het exporteren als tekst geneutraliseerd.';

  @override
  String get csvFormulaWarning =>
      'Sommige cellen beginnen met =, +, - of @. Bij het opslaan en exporteren worden ze als tekst geneutraliseerd, zodat spreadsheetprogramma\'s ze niet als formules uitvoeren.';

  @override
  String get csvFormulaWarningTitle => 'Formulebeveiliging actief';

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

    return 'Scheidingsteken: $delimiter · Codering: $encoding · $rowsString rijen · $colsString kolommen';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Het voorbeeld is beperkt tot de eerste $countString rijen.';
  }

  @override
  String get csvSortAsc => 'Oplopend sorteren';

  @override
  String get csvSortDesc => 'Aflopend sorteren';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'De tabel heeft $cellsString cellen — de editor ondersteunt maximaal $maxString cellen.';
  }

  @override
  String get docEditRaw => 'Ruwe tekst bewerken';

  @override
  String get docFind => 'Zoeken';

  @override
  String get docFindHint => 'Zoektekst';

  @override
  String get docFindNext => 'Volgende';

  @override
  String get docFindPrevious => 'Vorige';

  @override
  String get docNoMatches => 'Geen overeenkomsten';

  @override
  String get docReplace => 'Vervangen';

  @override
  String get docReplaceAll => 'Alles vervangen';

  @override
  String get docReplaceHint => 'Vervanging';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString vervangingen uitgevoerd.';
  }

  @override
  String get docxStructExportDocx => 'Exporteren als DOCX';

  @override
  String get docxStructExportPdf => 'Exporteren als PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Kop $levelString';
  }

  @override
  String get docxStructHint =>
      'Tik op een blok om de tekst ervan te bewerken. Opmaak en afbeeldingen blijven behouden.';

  @override
  String get docxStructListItem => 'Lijstitem';

  @override
  String get docxStructParagraph => 'Alinea';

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

    return 'Tabel ($rowsString rijen, $colsString kolommen)';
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

    return 'Cel $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Structuureditor';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Het document heeft $paragraphsString alinea\'s — de structuureditor ondersteunt maximaal $maxString alinea\'s.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Het CSV-bestand bevat een niet-gesloten aanhalingsteken.';

  @override
  String get errTextOddUtf16Length =>
      'Het tekstbestand is beschadigd (oneven aantal bytes voor UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Een item in het archief is te groot.';

  @override
  String get errZipInvalid => 'Het archief is geen geldige ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Het archief heeft een verdachte compressieverhouding en is geweigerd.';

  @override
  String get errZipTooLarge => 'Het archief is in totaal te groot.';

  @override
  String get errZipTooManyEntries => 'Het archief bevat te veel items.';

  @override
  String get errZipUnsafeName =>
      'Het archief bevat een onveilige bestandsnaam en is geweigerd.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Codering: $encoding · Regeleinde: $lineEnding · Versie $versionString';
  }

  @override
  String get extDocImportedLabel => 'Geïmporteerd';

  @override
  String get extDocLegacyFormat =>
      'Dit oudere formaat (.doc/.odt) kan alleen worden opgeslagen en gedeeld. Om het te bewerken, converteer het eerst naar een modern formaat (bijv. DOCX).';

  @override
  String get extDocLegacyTitle => 'Ouder formaat — alleen weergeven';

  @override
  String get extDocOpenEditor => 'Openen in editor (codering blijft behouden)';

  @override
  String get extDocProvenanceTitle => 'Herkomst';

  @override
  String get extDocReadFailed => 'Het bestand kon niet worden gelezen.';

  @override
  String get extDocRedo => 'Opnieuw uitvoeren';

  @override
  String get extDocSaveBackFailed =>
      'Terug opslaan naar het origineel is mislukt — de kluiskopie is opgeslagen.';

  @override
  String get extDocSaveBackNoGrant =>
      'Geen schrijfrechten voor het origineel — de kluiskopie is opgeslagen.';

  @override
  String get extDocSaveToOriginal => 'Opslaan naar origineel';

  @override
  String get extDocSavedToOriginal =>
      'Opgeslagen in het origineel en de kluis.';

  @override
  String get extDocTooLarge => 'Het bestand is te groot om te openen.';

  @override
  String get extDocTooLargeForEditor =>
      'Het bestand is te groot voor de editor.';

  @override
  String get extDocUndo => 'Ongedaan maken';

  @override
  String get extDocUnsupported =>
      'Dit formaat kan alleen worden opgeslagen en gedeeld.';

  @override
  String get extDocVersionLabel => 'Versie';
}
