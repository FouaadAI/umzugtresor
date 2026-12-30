// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get add => 'Přidat';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' U $countString předání nejsou k dispozici hashe komponent (starší data) — tam platí pouze celkový výsledek řetězce.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Odlišné komponenty: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Předání $label ($id): řetězec se NESHODUJE.';
  }

  @override
  String get auditChainNone =>
      'Neexistují žádná podepsaná předání — není co kontrolovat.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Všech $totalString podepsaných předání bylo ověřeno (hash řetězce a, kde jsou k dispozici, hashe komponent se shodují).';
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

    return 'Ověřeno $okString z $totalString podepsaných předání, $failuresString s odchylkou/chybou. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Existuje $countString podepsaných předání, ale ověření nebylo v tomto kontextu k dispozici.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Předání $id: ověření se nezdařilo ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Kontrolu integrity se nepodařilo provést ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Navíc $countString porušení cizích klíčů (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check nevrátilo žádný výsledek.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (doslovně). PRAGMA foreign_key_check: žádná porušení. Verze schématu $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Obnovte prosím zálohu z nepoškozeného souboru.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check hlásilo: $violations';
  }

  @override
  String get auditFilesClean => 'Žádné osiřelé a žádné chybějící soubory.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString záznamů v databázi bez souboru (chybí): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString osiřelých souborů bez záznamu v databázi. ';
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

    return '$onDiskString souborů ve složce médií, $referencedString odkazovaných cest, $thumbnailsString miniatur (odvozených, bez vlastního odkazu).';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString řádků indexu odkazuje na záznamy, které již neexistují (jsou možné zastaralé výsledky vyhledávání).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Příkaz FTS5 „integrity-check“ hlásil chybu.';

  @override
  String get auditFtsIntegrityOk =>
      'Příkaz FTS5 „integrity-check“ proběhl úspěšně (vnitřní struktura indexu je v pořádku).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Příkaz FTS5 „integrity-check“ není podporován přibalenou verzí SQLite — místo toho byla zkontrolována shoda odkazů níže.';

  @override
  String get auditFtsMissing =>
      'Tabulka FTS5 „search_index“ neexistuje — fulltextové vyhledávání se vrací k pomalejšímu vyhledávání LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Žádné řádky indexu neodkazují na smazané záznamy.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Řádky indexu: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Všech $totalString souborů s uloženým hashem bylo zkontrolováno (nebylo nutné žádné vzorkové omezení).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString souborů se NESHODUJE s uloženým hashem nebo chybí: $list';
  }

  @override
  String get auditHashesNone =>
      'Žádné soubory s uloženým SHA-256 — není co kontrolovat.';

  @override
  String get auditHashesOkSuffix => 'Všechny zkontrolované hashe se shodují.';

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

    return 'Vzorek $checkedString souborů (z $totalString souborů s uloženým hashem; omezení na $limitString z důvodů výkonu, výběr v pořadí cest — zbývajících $restString souborů nebylo součástí vzorku).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Vynutit offline režim“ je ZAPNUTO: kontrola aktualizací je zcela blokována, nedochází k žádnému přístupu k internetu.';

  @override
  String get auditOfflineNotForced =>
      '„Vynutit offline režim“ je VYPNUTO: jediným síťovým použitím aplikace zůstává volitelná kontrola aktualizací; všechny funkce pracují offline.';

  @override
  String get auditPermBootPurpose =>
      'Znovu naplánovat připomínky po restartu zařízení.';

  @override
  String get auditPermCameraPurpose => 'Skenování QR a fotografie v aplikaci.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'V manifestu je deklarováno $countString oprávnění. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Pouze pro kontrolu aktualizací (malý soubor s verzí).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Za běhu nelze jednotlivě zkontrolovat (neexistuje mechanismus) — pouze deklarováno.';

  @override
  String get auditPermNotificationsPurpose => 'Místní připomínky lhůt.';

  @override
  String get auditPermRuntimeDenied => 'Stav za běhu: NEUDĚLENO.';

  @override
  String get auditPermRuntimeGranted => 'Stav za běhu: uděleno.';

  @override
  String get auditPermRuntimeNotQueryable => 'Stav za běhu zde nelze zjistit.';

  @override
  String get auditPermRuntimeUnknown => 'Stav za běhu nelze určit.';

  @override
  String get auditPermVibratePurpose => 'Vibrace u oznámení.';

  @override
  String get auditReasonHashDiffers => 'Hash se liší';

  @override
  String get auditReasonMissing => 'Soubor chybí';

  @override
  String get auditReasonUnreadable => 'nelze přečíst';

  @override
  String get auditSourceDefectPhoto => 'Fotografie vady';

  @override
  String get auditSourceMeterPhoto => 'Fotografie měřiče';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografie vrácení/poškození';

  @override
  String get auditSourceSignature => 'Uložený podpis (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument z trezoru';

  @override
  String get auditTitleDbIntegrity => 'Integrita databáze';

  @override
  String get auditTitleFileHashes => 'Hashe souborů (SHA-256)';

  @override
  String get auditTitleFiles => 'Porovnání souborů';

  @override
  String get auditTitleFts => 'Vyhledávací index (FTS5)';

  @override
  String get auditTitleHashChain => 'Hashový řetězec podepsaných předání';

  @override
  String get auditTitleOfflineMode => 'Offline režim';

  @override
  String get auditTitlePermissions => 'Oprávnění';

  @override
  String get auditTitleUpdateCheck => 'Poslední kontrola aktualizací';

  @override
  String get auditUpdateNotStored =>
      'Neuloženo: aplikace zatím trvale neukládá čas a výsledek kontroly aktualizací — výsledek je viditelný pouze během probíhající relace v nastavení („Vyhledat aktualizace“). Starší čas proto nelze poctivě zobrazit.';

  @override
  String get backup => 'Záloha';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString záznamů',
      few: '$countString záznamy',
      one: '1 záznam',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Potvrďte prosím níže: ztracené heslo = ztracená záloha.';

  @override
  String get backupContinue => 'Pokračovat';

  @override
  String get backupContinueWithout => 'Pokračovat bez toho';

  @override
  String get backupCreateFull => 'Vytvořit šifrovanou úplnou zálohu';

  @override
  String get backupCreatePartial => 'Vytvořit šifrovanou částečnou zálohu';

  @override
  String get backupEnterPasswordFirst => 'Nejprve prosím zadejte heslo zálohy.';

  @override
  String get backupExportCancelled =>
      'Záloha je ve složce aplikace (export zrušen).';

  @override
  String get backupFailed => 'Záloha se nezdařila';

  @override
  String get backupFreeSpaceNote =>
      'Před vytvořením prosím zkontrolujte, zda je v cílovém místě dostatek volného místa — volné místo nelze z aplikace spolehlivě zjistit.';

  @override
  String get backupFromNewerVersion =>
      'Tato záloha pochází z novější verze aplikace. Nejprve prosím aktualizujte aplikaci — nic nebylo změněno.';

  @override
  String get backupFullSelectionNote =>
      'Vybrány všechny oblasti: bude vytvořena úplná záloha.';

  @override
  String get backupLoadingOverview => 'Načítá se inventář …';

  @override
  String get backupLossCheckbox =>
      'Rozumím: pokud ztratím heslo, záloha bude definitivně ztracena.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor neukládá nic na servery. Šifrovaná záloha je jediným zabezpečením. Bez hesla zálohu nikdo neotevře — ani podpora. Ztracené heslo = ztracená záloha.';

  @override
  String get backupNoCloudTitle => 'Žádná cloudová záloha';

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

    return '$area: $recordsString záznamů, $mediaString mediálních souborů ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Databáze: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Odhadovaná potřebná kapacita pro výběr: $size (odhad)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Odhadovaná potřebná kapacita pro výběr: $size (odhad, horní hranice — částečná záloha je obvykle menší)';
  }

  @override
  String get backupOverviewLoadFailed => 'Přehled se nepodařilo načíst';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Verze aplikace $appVersion · schéma databáze $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Oblasti $areas byly převzaty ze zálohy. Všechny ostatní oblasti zůstaly beze změny. Restart aplikace není nutný.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Částečné obnovení dokončeno';

  @override
  String get backupPartialSelectionNote =>
      'Částečná záloha: do zálohy se dostanou pouze vybrané oblasti; při obnovení zůstanou všechny ostatní oblasti beze změny.';

  @override
  String get backupPasswordLabel => 'Heslo zálohy (min. 10 znaků)';

  @override
  String get backupPasswordRepeatLabel => 'Zopakovat heslo';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Síla hesla: $strengthString ze 4';
  }

  @override
  String get backupPasswordsMismatch => 'Hesla se neshodují.';

  @override
  String get backupPickFile => 'Vybrat soubor zálohy a zobrazit náhled';

  @override
  String get backupRestoreAborted => 'Obnovení zrušeno — nic nebylo změněno.';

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

    return 'Stěhování: $movesString, dokumenty: $documentsString, mediální soubory: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Dosavadní data nebyla nahrazena.';

  @override
  String get backupRestoreDoneMessage =>
      'Nyní prosím aplikaci úplně ukončete a znovu spusťte, aby se otevřela obnovená databáze.';

  @override
  String get backupRestoreDoneTitle => 'Obnovení dokončeno';

  @override
  String get backupRestoreFullNote =>
      'Aktuální data budou nejprve zálohována do složky aplikace a poté nahrazena zálohou. ';

  @override
  String get backupRestoreFullTitle => 'Obnovit zálohu?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Vytvořeno dne $createdAt\nVerze aplikace $appVersion, schéma $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Poznámka: pokračuje se bez bezpečnostní kopie.';

  @override
  String get backupRestoreOperation => 'Obnovení';

  @override
  String get backupRestorePartialNote =>
      'Nahrazeny budou pouze obsažené oblasti; všechna ostatní data zůstanou beze změny. ';

  @override
  String get backupRestorePartialTitle => 'Obnovit částečnou zálohu?';

  @override
  String get backupRestorePasswordLabel => 'Heslo zálohy';

  @override
  String get backupRestoreSafetyOffer =>
      'Předem bude nabídnuta bezpečnostní záloha aktuálního stavu.';

  @override
  String get backupRestoreScopeFull => 'Úplná záloha';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Rozsah: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Částečná záloha ($areas)';
  }

  @override
  String get backupRestoreSection => 'Obnovit zálohu';

  @override
  String get backupSafetyCreated =>
      'Bezpečnostní záloha aktuálního stavu byla vytvořena ve složce aplikace.';

  @override
  String get backupSafetyPasswordLabel => 'Heslo pro bezpečnostní zálohu';

  @override
  String get backupSafetyText =>
      'Před obnovením lze aktuální stav uložit jako vlastní úplnou zálohu (název souboru obsahuje „sicherheit“). Obnovení tak lze vrátit zpět.';

  @override
  String get backupSafetyTitle => 'Vytvořit bezpečnostní zálohu?';

  @override
  String get backupSaveAndContinue => 'Uložit a pokračovat';

  @override
  String get backupSaved =>
      'Záloha uložena. Soubor a heslo uchovávejte odděleně a bezpečně.';

  @override
  String get backupSelectAreaRequired => 'Vyberte prosím alespoň jednu oblast.';

  @override
  String get backupShared => 'Záloha byla sdílena.';

  @override
  String get backupSignatureNote =>
      'Poznámka k podpisu: zda je tato instalace testovací verze nebo řádně podepsaná verze, aplikace sama spolehlivě nepozná. Pokud je tato instalace ještě testovací verze, nelze pozdější řádně podepsanou verzi jednoduše nainstalovat přes ni — v takovém případě nejprve vytvořte zálohu, starou verzi odinstalujte a zálohu obnovte v nové verzi.';

  @override
  String get backupStep1Overview => 'Krok 1: Přehled';

  @override
  String get backupStep2Areas => 'Krok 2: Vybrat oblasti';

  @override
  String get backupStep3Password => 'Krok 3: Heslo';

  @override
  String get backupStep4Create => 'Krok 4: Vytvořit a exportovat';

  @override
  String get backupTitle => 'Záloha a obnovení';

  @override
  String get backupUnderstood => 'Rozumím';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Nesprávné heslo nebo poškozený soubor — nic nebylo změněno.';

  @override
  String get boxAddItem => 'Přidat předmět';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString předměty',
      few: '$countString předměty',
      one: '1 předmětem',
    );
    return 'Krabice bude definitivně smazána spolu s $_temp0. Číslo krabice nebude znovu použito.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Smazat krabici $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Smazat krabici';

  @override
  String get boxHistoryEmpty => 'Zatím nebyly zaznamenány žádné změny stavu.';

  @override
  String get boxHistoryError => 'Historii se nepodařilo načíst.';

  @override
  String get boxHistoryLoading => 'Načítá se historie …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ bude odstraněn z krabice.';
  }

  @override
  String get boxItemDeleteTitle => 'Smazat předmět?';

  @override
  String get boxItemDeleteTooltip => 'Smazat předmět';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontáž: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontáž (volitelné)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nŠířka dveří: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Šířka dveří (cm, volitelné)';

  @override
  String get boxItemEditTitle => 'Upravit předmět';

  @override
  String get boxItemEditTooltip => 'Upravit předmět';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Odhadovaná hodnota: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Historie stavů';

  @override
  String get boxItemNameLabel => 'Název *';

  @override
  String get boxItemNotesLabel => 'Poznámka';

  @override
  String get boxItemQuantityLabel => 'Množství';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Množství: $quantityString · Stav: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nSchodiště/přístup: $note';
  }

  @override
  String get boxItemStairsLabel => 'Schodiště / přístup (volitelné)';

  @override
  String get boxItemStatusDamaged => 'poškozený';

  @override
  String get boxItemStatusMissing => 'chybí';

  @override
  String get boxItemStatusPacked => 'zabalený';

  @override
  String get boxItemStatusUnpacked => 'vybalený';

  @override
  String get boxItemValueLabel => 'Odhadovaná hodnota (volitelné)';

  @override
  String get boxItemsEmpty => 'V této krabici zatím nejsou žádné předměty.';

  @override
  String get boxItemsTotalLabel => 'Součet odhadovaných hodnot';

  @override
  String get boxLabelField => 'Štítek';

  @override
  String get boxNotFound => 'Krabice nebyla nalezena.';

  @override
  String get boxNotesField => 'Poznámky';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Krabice $numberString';
  }

  @override
  String get boxOpenFirst => 'Otevřít jako první';

  @override
  String get boxOpenFirstHint =>
      'Tato krabice bude v cíli potřeba jako první (odznak v seznamu krabic).';

  @override
  String get boxRoomField => 'Cílová místnost';

  @override
  String get boxSaveButton => 'Uložit krabici';

  @override
  String get boxSavedMessage => 'Krabice uložena.';

  @override
  String get boxSectionItems => 'Předměty';

  @override
  String get boxSegPacking => 'Balení';

  @override
  String get boxSegSealed => 'Uzavřená';

  @override
  String get boxSegTransit => 'Přeprava';

  @override
  String get boxSegUnpacked => 'Vybalená';

  @override
  String get boxStatusHistoryTitle => 'Historie stavů krabice';

  @override
  String get boxStatusPacking => 'balí se';

  @override
  String get boxStatusSealed => 'uzavřená';

  @override
  String get boxStatusTransit => 'v přepravě';

  @override
  String get boxStatusUnpacked => 'vybalená';

  @override
  String boxTargetPrefix(String room) {
    return 'Cíl: $room';
  }

  @override
  String get boxTitle => 'Krabice';

  @override
  String get boxesAddLabel => 'Krabice';

  @override
  String get boxesEmpty =>
      'Zatím žádné krabice. Vytvořte první krabici — číslo a QR kód budou přiděleny automaticky.';

  @override
  String get boxesNoOpenFirst =>
      'Nejsou označeny žádné krabice k otevření jako první. Označení se nastavuje v krabici.';

  @override
  String get boxesOnlyOpenFirst => 'Pouze krabice k otevření jako první';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString z $totalString krabic';
  }

  @override
  String get boxesOpenFirstHint =>
      'Zobrazit krabice, které se v cíli otevřou jako první';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Zabaleno $packedString z $totalString krabic';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Podíl zabalení podle cílové místnosti';

  @override
  String get boxesTitle => 'Krabice';

  @override
  String get cancel => 'Zrušit';

  @override
  String get cancelPkgCreateAction => 'Vytvořit';

  @override
  String get cancelPkgCreateTitle => 'Vytvořit balíček výpovědi';

  @override
  String get cancelPkgDeleteMessage =>
      'Balíček bude smazán spolu se svým dokladem o odeslání. Smlouva a koncept výpovědi zůstanou zachovány.';

  @override
  String get cancelPkgDeleteTitle => 'Smazat balíček výpovědi?';

  @override
  String get cancelPkgDraftDeleted => 'Koncept byl smazán';

  @override
  String get cancelPkgEditTitle => 'Upravit balíček výpovědi';

  @override
  String get cancelPkgEmpty => 'K této smlouvě zatím žádný balíček výpovědi.';

  @override
  String get cancelPkgFab => 'Balíček';

  @override
  String cancelPkgForTitle(String title) {
    return 'Ke smlouvě: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Do oblasti šablon';

  @override
  String get cancelPkgIntro =>
      'Aplikace nic neodesílá. Balíček pouze dokumentuje vaše vlastní odeslání výpovědi — koncept, způsob odeslání, datum a číslo zásilky na jednom místě.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Výpověď: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Odeslání: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Číslo zásilky: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Balíčky výpovědí se nepodařilo načíst';

  @override
  String get cancelPkgNewTemplateAction =>
      'Vytvořit novou výpověď v oblasti šablon';

  @override
  String get cancelPkgNoDraft =>
      'Zatím není k dispozici žádný koncept výpovědi. Nejprve vytvořte výpověď v oblasti šablon — balíček lze vytvořit i bez konceptu a propojit později.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikace výpověď neodesílá — balíček pouze dokumentuje vaše vlastní odeslání.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (jiná šablona)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Datum odeslání';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' dne $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Způsob odeslání';

  @override
  String get cancelPkgSentViaNone => 'Zatím neodesláno';

  @override
  String get cancelPkgSentViaPersonal => 'Předáno osobně';

  @override
  String get cancelPkgSentViaPortal => 'Online portál';

  @override
  String get cancelPkgSentViaPost => 'Pošta';

  @override
  String get cancelPkgStatusAcknowledged => 'Potvrzeno';

  @override
  String get cancelPkgStatusCancelled => 'Zrušeno';

  @override
  String get cancelPkgStatusDraft => 'Koncept';

  @override
  String get cancelPkgStatusSent => 'Odesláno';

  @override
  String get cancelPkgTemplateLabel => 'Výpověď (koncept šablony)';

  @override
  String get cancelPkgTitle => 'Balíček výpovědi';

  @override
  String get cancelPkgTrackingLabel => 'Číslo zásilky (volný text, volitelné)';

  @override
  String get cancelPkgWithoutDraft => 'Bez konceptu';

  @override
  String get checklistAddTask => 'Úkol';

  @override
  String get checklistCategoryAdmin => 'Úřady a přihlášení';

  @override
  String get checklistCategoryContracts => 'Smlouvy';

  @override
  String get checklistCategoryFinance => 'Finance';

  @override
  String get checklistCategoryHome => 'Byt a balení';

  @override
  String get checklistCategoryOther => 'Ostatní';

  @override
  String get checklistCustomTaskTitle => 'Vlastní úkol';

  @override
  String get checklistDisclaimer =>
      'Lhůty (např. přihlášení adresy) jsou obvyklé orientační hodnoty a liší se podle obce — ověřte prosím místně. Nejde o právní poradenství.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · splatné $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nejsou k dispozici žádné úkoly.';

  @override
  String get checklistFieldCategory => 'Kategorie';

  @override
  String get checklistFieldDescription => 'Popis';

  @override
  String get checklistFieldOffsetHelper =>
      'např. -14 = 14 dní předem, 7 = poté';

  @override
  String get checklistFieldOffsetLabel => 'Dny vzhledem ke dni stěhování';

  @override
  String get checklistFieldTitle => 'Název *';

  @override
  String get checklistNoMovingDay =>
      'Není stanoven den stěhování — lhůty se zobrazují bez data. Zadejte den stěhování do stěhování.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Posun $daysString dní';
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

    return 'Postup: $doneString z $totalString';
  }

  @override
  String get checklistTitle => 'Kontrolní seznam';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Chyba';

  @override
  String get commonGenericError =>
      'Bohužel se to nepodařilo. Zkuste to prosím znovu.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation se nezdařilo.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation se nezdařilo: $detail';
  }

  @override
  String get commonRetry => 'Zkusit znovu';

  @override
  String get commonShowFullText => 'Zobrazit celý text';

  @override
  String get commonShowLess => 'Zobrazit méně';

  @override
  String commonSomethingWrong(String error) {
    return 'Něco se pokazilo.\n$error';
  }

  @override
  String get composeAddPage => 'Přidat stránku';

  @override
  String get composeCreateAndSave => 'Vytvořit PDF a uložit do trezoru';

  @override
  String get composeCreateFailed => 'Vytvoření se nezdařilo';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stránek',
      few: '$countString stránky',
      one: '1 stránka',
    );
    return 'PDF vytvořeno a uloženo do trezoru ($_temp0, SHA-256: $hash). Lze jej otevřít přes seznam dokumentů v prohlížeči.';
  }

  @override
  String get composeDeleteElement => 'Smazat prvek';

  @override
  String get composeDeletePage => 'Smazat stránku';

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
      other: '$countString prvky',
      few: '$countString prvky',
      one: '1 prvkem',
    );
    return 'Stránka $pageString s $_temp0 bude odstraněna z kompozice.';
  }

  @override
  String get composeDeletePageTitle => 'Smazat stránku?';

  @override
  String get composeEditText => 'Upravit text';

  @override
  String get composeElementsHeading => 'Prvky stránky (pořadí kreslení):';

  @override
  String get composeEnterTitle => 'Zadejte prosím název.';

  @override
  String get composeExportExtra => 'Vytvořené PDF dodatečně exportovat';

  @override
  String get composeExportExtraSaved => 'PDF dodatečně uloženo.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stránek',
      few: '$countString stránky',
      one: '1 stránku',
    );
    return 'zaplňuje cca $_temp0 tohoto formátu při této velikosti písma';
  }

  @override
  String get composeFormatLabel => 'Formát:';

  @override
  String get composeFullTextExported => 'Vždy se exportuje úplný text.';

  @override
  String get composeFullTextNote =>
      'Vždy se převezme a exportuje úplný text — pole zobrazuje u dlouhého textu pouze výřez.';

  @override
  String get composeLandscape => 'Na šířku';

  @override
  String get composeMoveUpDraw => 'Nahoru (kreslit nad tím)';

  @override
  String get composeNewPdf => 'Nové PDF';

  @override
  String get composeNoElements => 'Zatím žádné prvky — přidejte je výše.';

  @override
  String get composeOverflowWarning =>
      'Varování: textový blok přesahuje přes dolní okraj stránky. Export jej nakreslí tak, jak byl zadán — zkontrolujte prosím polohu nebo velikost.';

  @override
  String get composePageBack => 'Stránka dozadu';

  @override
  String get composePageForward => 'Stránka dopředu';

  @override
  String get composePortrait => 'Na výšku';

  @override
  String get composeRedo => 'Znovu';

  @override
  String get composeTextBlock => 'Textový blok';

  @override
  String get composeTextMultilineLabel => 'Text (možný víceřádkový)';

  @override
  String composeTextPreview(String preview) {
    return 'Text: $preview';
  }

  @override
  String get composeTitleInVault => 'Název v trezoru';

  @override
  String get composeToggleVisibility =>
      'Zobrazit/skrýt (skryté prvky se neexportují)';

  @override
  String get composeUndo => 'Zpět';

  @override
  String get composeWrapNote =>
      'Text se v bloku zalamuje. Závazné je zalomení písma PDF při exportu — náhled se může minimálně lišit.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zalomených řádků',
      few: '$countString zalomené řádky',
      one: '1 zalomený řádek',
    );
    return 'cca $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Zapsat náklady';

  @override
  String get costsAddItem => 'Přidat položku';

  @override
  String get costsAddLabel => 'Náklady';

  @override
  String costsBudget(String amount) {
    return 'Rozpočet: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Rozpočet překročen o $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (rozdíl: B − A)';
  }

  @override
  String get costsCompareLoading => 'Načítá se porovnání …';

  @override
  String get costsCompareTitle => 'Porovnat scénáře';

  @override
  String get costsCreate => 'Vytvořit';

  @override
  String get costsCreateScenario => 'Vytvořit scénář';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Záznam „$title“ bude smazán.';
  }

  @override
  String get costsDeleteEntryTitle => 'Smazat záznam?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scénář „$name“ bude smazán se všemi položkami.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Smazat scénář?';

  @override
  String get costsDeleteScenarioTooltip => 'Smazat scénář';

  @override
  String get costsEmpty =>
      'Zatím nebyly zaznamenány žádné náklady. Zapisujte zde náklady na stěhování — s fotografií dokladu, pokud je k dispozici.';

  @override
  String get costsFieldAmount => 'Částka (výdaj)';

  @override
  String get costsFieldAmountPlain => 'Částka';

  @override
  String get costsFieldDate => 'Datum';

  @override
  String get costsFieldKind => 'Druh';

  @override
  String get costsFieldName => 'Název *';

  @override
  String get costsFieldTitle => 'Označení *';

  @override
  String costsIncome(String amount) {
    return 'Příjmy: $amount';
  }

  @override
  String get costsInvalidAmount => 'Zadejte prosím platnou částku.';

  @override
  String get costsItemDeleteTooltip => 'Smazat položku';

  @override
  String get costsItemsError => 'Položky se nepodařilo načíst.';

  @override
  String get costsLoading => 'Načítá se …';

  @override
  String get costsNoBudget =>
      'Není nastaven žádný rozpočet — zadejte rozpočet do stěhování, abyste viděli pruh postupu.';

  @override
  String get costsNoReceipt => 'Žádná fotografie dokladu';

  @override
  String get costsOnlyInA => 'pouze v A';

  @override
  String get costsOnlyInB => 'pouze v B';

  @override
  String get costsReceiptButton => 'Doklad';

  @override
  String get costsReceiptPresent => 'Fotografie dokladu je k dispozici';

  @override
  String get costsScenarioA => 'Scénář A';

  @override
  String get costsScenarioAlternative => 'Alternativní scénář';

  @override
  String get costsScenarioB => 'Scénář B';

  @override
  String get costsScenarioEstimate => 'Rozpočet nákladů';

  @override
  String get costsScenarioInvoice => 'Faktura';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scénářů',
      few: '$countString scénáře',
      one: '1 scénář',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Porovnat rozpočet, fakturu a alternativy';

  @override
  String get costsScenariosTitle => 'Scénáře nákladů';

  @override
  String get costsSumLabel => 'Součet';

  @override
  String get costsTitle => 'Náklady a rozpočet';

  @override
  String costsTotalExpenses(String amount) {
    return 'Výdaje celkem: $amount';
  }

  @override
  String get costsTotalLabel => 'Celkem';

  @override
  String get customRemindersBody =>
      'Místní oznámení před dnem výpovědi nebo koncem smlouvy. Prázdné = žádné vlastní připomínky.';

  @override
  String get customRemindersEmpty => 'Žádné vlastní připomínky.';

  @override
  String get customRemindersTitle => 'Vlastní připomínky';

  @override
  String get dashboardActiveMove => 'Aktivní stěhování';

  @override
  String get dashboardBackupOld => 'Poslední záloha je starší než 30 dní';

  @override
  String get dashboardBackupWarning =>
      'Bez zálohy přijdete při ztrátě zařízení o svá data. Vytvořte šifrovanou zálohu .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Vypovědět: $title';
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

    return 'Kontrolní seznam: splněno $doneString z $totalString';
  }

  @override
  String get dashboardLastHandover => 'Poslední předání';

  @override
  String dashboardMovingDay(String date) {
    return 'Den stěhování: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Nejbližší lhůty';

  @override
  String get dashboardNoActiveMove => 'Žádné aktivní stěhování';

  @override
  String get dashboardNoActiveMoveHint =>
      'Vytvořte stěhování, abyste mohli používat krabice a kontrolní seznam.';

  @override
  String get dashboardNoBackupYet => 'Zatím nebyla vytvořena žádná záloha';

  @override
  String get dashboardNoDeadlines => 'Žádné lhůty nejsou k dispozici.';

  @override
  String get dashboardNoHandover => 'Zatím žádné předání';

  @override
  String get dashboardSignedSuffix => ' · podepsáno';

  @override
  String get dashboardTagline => 'Vše v tomto zařízení — bez účtu, bez sítě.';

  @override
  String get dashboardVaultCardText =>
      'Dokumenty, předplatná s propočtem nákladů a nouzovou kartu najdete na kartě Trezor.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'splatné za $daysString dní';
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
      other: 'Lhůta uplynula (před $daysString dny)',
      few: 'Lhůta uplynula (před $daysString dny)',
      one: 'Lhůta uplynula (před 1 dnem)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'splatné dnes';

  @override
  String get deadlineTomorrow => 'splatné zítra';

  @override
  String get defectsFirstRecorded => 'poprvé zaznamenáno';

  @override
  String get defectsHeader => 'Vady v průběhu času';

  @override
  String get defectsNoPhotos => 'Žádné fotografie';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString záznamů',
      few: '$countString záznamy',
      one: '1 záznam',
    );
    return '$_temp0, poprvé $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografie $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stav místnosti: $condition · Závažnost: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stavy místností v průběhu času';

  @override
  String get defectsSeverityMajor => 'závažná';

  @override
  String get defectsSeverityMinor => 'drobná';

  @override
  String get defectsTimelineEmpty =>
      'V předáních tohoto bytu nejsou žádné vady.';

  @override
  String get defectsTimelineTitle => 'Časová osa vad';

  @override
  String get delete => 'Smazat';

  @override
  String get depositAdd => 'Kauce';

  @override
  String get depositAmountLabel => 'Výše kauce *';

  @override
  String get depositCreateTitle => 'Vytvořit kauci';

  @override
  String get depositDeadlineKindReturn => 'Vrácení kauce';

  @override
  String get depositDeadlineKindUtilities => 'Vyúčtování vedlejších nákladů';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Lhůty zadané zde pocházejí od vás. Aplikace na ně pouze upozorňuje — nekontroluje právní stav a neposkytuje právní poradenství.';

  @override
  String get depositDeadlinesOwnTitle => 'Lhůty jsou vlastní údaje';

  @override
  String depositDeleteMessage(String amount) {
    return 'Záznam kauce ve výši $amount bude smazán spolu se svými propojeními na dokumenty. Samotné propojené dokumenty v trezoru zůstanou zachovány.';
  }

  @override
  String get depositDeleteTitle => 'Smazat kauci?';

  @override
  String get depositDeleted => 'Kauce smazána.';

  @override
  String get depositEditTitle => 'Upravit kauci';

  @override
  String get depositEmpty =>
      'Zatím nebyla zaznamenána žádná kauce.\nZadejte částku, stav platby a své lhůty — aplikace vám je připomene.';

  @override
  String depositHandoverLine(String address) {
    return 'Předání: $address';
  }

  @override
  String get depositHint =>
      'Poznámka: lhůty jsou vaše vlastní údaje. Aplikace na ně pouze upozorňuje a neposkytuje právní poradenství.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Propojené dokumenty: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Propojené dokumenty z trezoru';

  @override
  String get depositMemoTitle => 'Poznámka ke kauci';

  @override
  String get depositNextDeadline => 'Další lhůta';

  @override
  String get depositNoVaultDocs =>
      'V trezoru nejsou žádné dokumenty. Nejprve v trezoru vytvořte například potvrzení o kauci.';

  @override
  String get depositNotSet => 'nenastaveno';

  @override
  String get depositNotesLabel => 'Poznámky';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'po splatnosti $daysString dní',
      few: 'po splatnosti $daysString dny',
      one: 'po splatnosti 1 den',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Zaplacená částka (volitelné)';

  @override
  String depositPaymentLine(String status) {
    return 'Platba: $status';
  }

  @override
  String get depositPaymentOpen => 'otevřená';

  @override
  String get depositPaymentPaid => 'zcela zaplacena';

  @override
  String get depositPaymentPartial => 'částečně zaplacena';

  @override
  String get depositPaymentStatusLabel => 'Stav platby';

  @override
  String get depositRemoveDeadline => 'Odstranit lhůtu';

  @override
  String get depositReturnDueLabel => 'Lhůta vrácení (vlastní údaj)';

  @override
  String depositReturnDueLine(String date) {
    return 'Vrácení do: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Vrácení: $status';
  }

  @override
  String get depositReturnOpen => 'otevřené';

  @override
  String get depositReturnPartial => 'částečně vrácena';

  @override
  String get depositReturnReturned => 'zcela vrácena';

  @override
  String get depositReturnStatusLabel => 'Stav vrácení';

  @override
  String get depositReturnWithheld => 'zadržena';

  @override
  String get depositReturnedAmountLabel => 'Vrácená částka (volitelné)';

  @override
  String get depositSaved => 'Kauce uložena.';

  @override
  String depositTileTitle(String amount) {
    return 'Kauce: $amount';
  }

  @override
  String get depositTitle => 'Trezor kauce';

  @override
  String get depositUtilitiesDueLabel =>
      'Lhůta vyúčtování vedlejších nákladů (vlastní údaj)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Vyúčtování vedlejších nákladů do: $date';
  }

  @override
  String get diffValueNo => 'Ne';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString řádků',
      few: '$countString řádky',
      one: '1 řádek',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'vybráno';

  @override
  String get diffValueYes => 'Ano';

  @override
  String get docAddTitle => 'Přidat dokument';

  @override
  String get docAddedLabel => 'Přidáno';

  @override
  String get docCategory => 'Kategorie';

  @override
  String get docContractEndLabel => 'Konec smlouvy / datum vypršení';

  @override
  String docDeleteMessage(String title) {
    return 'Dokument „$title“ a jeho soubor budou z trezoru smazány.';
  }

  @override
  String get docDeleteTitle => 'Smazat dokument?';

  @override
  String get docDocxSaved => 'Dokument uložen.';

  @override
  String get docDocxTextLevelText =>
      'Změněný text převezme formátování prvního úseku odstavce (Run). Tabulky a obrázky zůstanou beze změny zachovány, ale nelze je upravovat. Před uložením aplikace výsledek zkontroluje opětovným přečtením.';

  @override
  String get docDocxTextLevelTitle => 'Textová vrstva dokumentu Word';

  @override
  String get docDocxViewSubtitle =>
      'Zobrazeny jsou odstavce dokumentu. Přes „Upravit text“ (ikona tužky nahoře) lze měnit texty odstavců; tabulky a obrázky zůstanou beze změny zachovány, ale nelze je upravovat.';

  @override
  String get docDocxViewTitle => 'Textové zobrazení dokumentu Word';

  @override
  String get docEditImage => 'Upravit obrázek';

  @override
  String get docEditInEditorTooltip => 'Upravit v editoru';

  @override
  String get docEditMetadataTooltip => 'Upravit metadata';

  @override
  String get docEditText => 'Upravit text';

  @override
  String get docEditWordText => 'Upravit text Wordu';

  @override
  String get docEmptyDocument => '(Prázdný dokument)';

  @override
  String get docEmptyParagraphHint => 'Prázdný odstavec — sem lze vložit text';

  @override
  String get docExportAsDocx => 'Exportovat jako DOCX';

  @override
  String get docExportAsMarkdown => 'Exportovat jako Markdown';

  @override
  String get docExportAsPdf => 'Exportovat jako PDF';

  @override
  String get docExportCancelled => 'Export zrušen.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export uložen: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Export bude sdílen: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportovat';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Soubor se nepodařilo načíst';

  @override
  String get docFileReplaced => 'Soubor nahrazen';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Soubor nahrazen: $size';
  }

  @override
  String get docFileSaved => 'Soubor uložen.';

  @override
  String get docGuaranteeHint =>
      'Poznámka: datum záruky je váš vlastní údaj/odhad. Aplikace nezná právní stav vašeho konkrétního případu — nejde o právní poradenství ani o ověřenou lhůtu.';

  @override
  String get docGuaranteeUntilLabel => 'Záruka končí dne (vlastní údaj)';

  @override
  String get docImageCannotShow => 'Obrázek nelze zobrazit';

  @override
  String get docImageFallbackTitle => 'Obrázek';

  @override
  String get docImageMissing => 'Obrázek chybí ve složce aplikace';

  @override
  String get docImageNotLoaded =>
      'Tento obrázek se nenačte (v aplikaci nejsou žádné síťové obrázky).';

  @override
  String get docImportAnyFile =>
      'Importovat libovolný soubor (pouze uložit/sdílet)';

  @override
  String get docImportFileLabel => 'Importovat soubor (PDF/obrázek/text/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Soubor není platný textový soubor UTF-8 a nelze jej upravovat.';

  @override
  String get docInvalidUtf8View =>
      'Soubor není platný textový soubor UTF-8 a nelze jej zobrazit.';

  @override
  String get docLinkCreateAction => 'Propojit';

  @override
  String get docLinkCreateTitle => 'Vytvořit propojení';

  @override
  String get docLinkDeleteMessage =>
      'Propojení bude odstraněno. Samotné dokumenty v trezoru zůstanou.';

  @override
  String get docLinkDeleteTitle => 'Smazat propojení?';

  @override
  String get docLinkDeleteTooltip => 'Smazat propojení';

  @override
  String get docLinkDeletedDocument => 'Smazaný dokument';

  @override
  String get docLinkFab => 'Propojení';

  @override
  String get docLinkKindLabel => 'Druh';

  @override
  String get docLinkLabelHint => 'např. Dodatek č. 2';

  @override
  String get docLinkLabelOptional => 'Označení (volitelné)';

  @override
  String get docLinkLoadFailed => 'Propojení se nepodařilo načíst';

  @override
  String get docLinkNoSecondDocument =>
      'V trezoru zatím není žádný druhý dokument, se kterým by bylo možné tento dokument propojit.';

  @override
  String get docLinkRelationCancellation => 'Výpověď';

  @override
  String get docLinkRelationInvoice => 'Faktura';

  @override
  String get docLinkRelationRelated => 'Jiná souvislost';

  @override
  String get docLinkRelationSupplement => 'Dodatek / doplnění';

  @override
  String get docLinkTargetLabel => 'Odkazuje na dokument';

  @override
  String get docLinksEmpty =>
      'Zatím žádná propojení.\nPropojte tento dokument například s jeho dodatkem, příslušnou výpovědí nebo fakturou.';

  @override
  String get docLinksIncoming => 'Odkazuje na něj';

  @override
  String get docLinksIntro =>
      'Rodokmen ukazuje, které dokumenty spolu souvisejí — např. smlouva, dodatek, výpověď a faktura.';

  @override
  String get docLinksNotOpened =>
      'Odkazy se neotevírají — aplikace pracuje zcela offline.';

  @override
  String get docLinksOutgoing => 'Odkazuje na';

  @override
  String get docLinksTitle => 'Rodokmen smluv';

  @override
  String get docLinksTooltip => 'Rodokmen smluv (propojení)';

  @override
  String get docLoadFailed => 'Dokument se nepodařilo načíst';

  @override
  String get docMimeTypeLabel => 'Typ souboru';

  @override
  String get docModifiedLabel => 'Naposledy změněno';

  @override
  String get docNextPage => 'Další stránka';

  @override
  String get docNoChanges => 'Žádné změny.';

  @override
  String get docNoPreviewSubtitle =>
      'Soubor je uložen v trezoru (s hashem a velikostí) a lze jej sdílet, resp. otevřít v jiné aplikaci přes nabídku sdílení.';

  @override
  String get docNoPreviewTitle => 'Pro tento typ souboru není náhled';

  @override
  String get docNotFound => 'Dokument nebyl nalezen.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Výpověď nejpozději dne: $deadline (konec smlouvy: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Před koncem smlouvy, ve zvolené jednotce.';

  @override
  String get docNoticePeriodLabel => 'Výpovědní lhůta';

  @override
  String get docOcrHelper =>
      'Vložte sem text z dokumentu, aby jej fulltextové vyhledávání našlo. Automatické rozpoznávání textu (OCR) bude následovat v pozdější verzi — potřebuje přibalený model, protože aplikace pro takové funkce nepoužívá internet.';

  @override
  String get docOcrLabel => 'Rozpoznaný text (volitelné)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Otevřít v editoru formátovaného textu';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Stránka $pageString z $totalString';
  }

  @override
  String get docPageRenderFailed => 'Stránku se nepodařilo vykreslit';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Odstavec $indexString';
  }

  @override
  String get docPrevPage => 'Předchozí stránka';

  @override
  String get docPreview => 'Náhled';

  @override
  String get docRawText => 'Surový text';

  @override
  String get docReminderActivate => 'Aktivovat připomínku';

  @override
  String get docReminderSubtitle =>
      'Místní oznámení před lhůtou (výchozí 14 a 3 dny předem, lze změnit v nastavení). Se stejnými předstihy platí i pro datum záruky.';

  @override
  String get docRichReadError =>
      'Dokument formátovaného textu se nepodařilo přečíst.';

  @override
  String get docShareOpenOtherApp => 'Sdílet / otevřít v jiné aplikaci';

  @override
  String get docShow => 'Zobrazit';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Velikost';

  @override
  String get docStatusActive => 'Aktivní';

  @override
  String get docStatusArchived => 'Archivováno';

  @override
  String get docStatusCancelled => 'Vypovězeno';

  @override
  String get docStatusHelper =>
      'Vypovězené a archivované dokumenty již nespouštějí připomínky.';

  @override
  String get docTableAddColumn => 'Sloupec';

  @override
  String get docTableAddRow => 'Řádek';

  @override
  String get docTableApply => 'Převzít';

  @override
  String get docTableCellHint => 'Buňka';

  @override
  String get docTableEditTitle => 'Upravit tabulku';

  @override
  String get docTableFirstRowHeader => 'První řádek je záhlaví';

  @override
  String get docTableHeaderHint => 'Záhlaví';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Odstranit sloupec $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Odstranit řádek $indexString';
  }

  @override
  String get docTextHint => 'Text dokumentu';

  @override
  String get docTitleLabel => 'Název *';

  @override
  String get docTitlePlain => 'Název';

  @override
  String get docUnknown => 'neznámé';

  @override
  String get docWarrantyUntilLabel => 'Záruka končí dne';

  @override
  String get done => 'Hotovo';

  @override
  String get edit => 'Upravit';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString znaků',
      few: '$countString znaky',
      one: '1 znak',
    );
    return '$_temp0 · Vždy se převezme a exportuje úplný text.';
  }

  @override
  String get editorConvertNote =>
      'Text se zcela převezme a uloží jako nový dokument formátovaného textu — originál zůstane beze změny.';

  @override
  String get editorDiscard => 'Zahodit';

  @override
  String get editorDiscardBody => 'Dokument byl změněn, ale nebyl uložen.';

  @override
  String get editorDiscardTitle => 'Zahodit změny?';

  @override
  String get editorEditDocument => 'Upravit dokument';

  @override
  String get editorEditTable => 'Upravit tabulku';

  @override
  String get editorExportDocx => 'Exportovat jako DOCX';

  @override
  String get editorExportMarkdown => 'Exportovat jako Markdown';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Exportovat jako PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Export uložen: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Export bude sdílen: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportovat';

  @override
  String get editorFontHuge => 'Velmi velké';

  @override
  String get editorFontLarge => 'Velké';

  @override
  String get editorFontMonospace => 'Pevná šířka';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Malé';

  @override
  String get editorImageMissing => 'Obrázek chybí ve složce aplikace';

  @override
  String get editorImageNotDisplayable => 'Obrázek nelze zobrazit';

  @override
  String get editorImageUnreadable => 'Obrázek se nepodařilo přečíst';

  @override
  String get editorInsertImage => 'Vložit obrázek';

  @override
  String get editorInsertTable => 'Vložit tabulku';

  @override
  String get editorKeepEditing => 'Pokračovat v úpravách';

  @override
  String get editorLinksOffline =>
      'Odkazy se neotevírají — aplikace pracuje zcela offline.';

  @override
  String get editorLoadFailed => 'Dokument se nepodařilo načíst';

  @override
  String get editorNewDocument => 'Nový dokument';

  @override
  String get editorNotRichText =>
      'Tento dokument není dokument formátovaného textu nebo byl smazán.';

  @override
  String get editorNotUtf8 =>
      'Soubor není platný textový soubor UTF-8 a nelze jej převést.';

  @override
  String get editorOpenInEditor => 'Otevřít v editoru';

  @override
  String get editorPlaceholder => 'Pište text …';

  @override
  String get editorSaved => 'Dokument uložen.';

  @override
  String get editorSaving => 'Ukládá se …';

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

    return 'Tabulka $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabulku se nepodařilo přečíst';

  @override
  String get editorTitleLabel => 'Název';

  @override
  String get emergencyAllergiesLabel => 'Alergie / nesnášenlivosti';

  @override
  String get emergencyBloodTypeLabel => 'Krevní skupina';

  @override
  String get emergencyContact1Label => 'Nouzový kontakt 1 (jméno, telefon)';

  @override
  String get emergencyContact2Label => 'Nouzový kontakt 2 (jméno, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Nouzová karta — pouze nouzové kontakty';

  @override
  String get emergencyContactsOnlyText =>
      'Vytvoří zmenšenou kartu ke sdílení, která obsahuje pouze jméno a oba nouzové kontakty — žádnou krevní skupinu, žádné léky, žádné údaje o pojištění.';

  @override
  String get emergencyContactsOnlyTitle => 'Export: pouze nouzové kontakty';

  @override
  String get emergencyInsuranceLabel => 'Zdravotní pojištění';

  @override
  String get emergencyMedicationsLabel => 'Léky';

  @override
  String get emergencyNameLabel => 'Jméno';

  @override
  String get emergencyNotesLabel => 'Další poznámky';

  @override
  String get emergencyPdfPreviewTab => 'Náhled PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Číslo pojištěnce';

  @override
  String get emergencySaved => 'Nouzová karta uložena.';

  @override
  String get emergencySensitiveText =>
      'Nouzová karta obsahuje zdravotní údaje. Zůstává v zařízení — PDF sdílejte pouze vědomě s důvěryhodnými osobami.';

  @override
  String get emergencySensitiveTitle => 'Citlivá data';

  @override
  String get emergencyShareContactsOnly =>
      'Sdílet pouze nouzové kontakty jako PDF';

  @override
  String get emergencySharePdfTooltip => 'Sdílet PDF';

  @override
  String get emergencyTitle => 'Nouzová karta';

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

    return 'Záloha pochází z novější verze aplikace (schéma $backupVersionString, podporováno: $supportedVersionString). Nejprve prosím aktualizujte aplikaci.';
  }

  @override
  String get errCropEmpty => 'Oblast ořezu je prázdná.';

  @override
  String get errDocxInvalidZip => 'Soubor není platný DOCX (poškozený ZIP).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Soubor není platný DOCX (chybí $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Odstavec $indexString neexistuje ($totalString odstavců).';
  }

  @override
  String get errDocxUnreadable => 'Dokument DOCX se nepodařilo přečíst.';

  @override
  String get errDocxValidationCountChanged =>
      'Ověření se nezdařilo: počet odstavců se změnil.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ověření se nezdařilo: odstavec $indexString nebyl správně zapsán.';
  }

  @override
  String get errElementOutsidePage => 'Prvek se nachází mimo stránku.';

  @override
  String get errElementSizeInvalid => 'Prvek nemá platnou velikost.';

  @override
  String get errFontSizePositive => 'Velikost písma musí být větší než 0.';

  @override
  String get errHandoverNotSigned => 'Toto předání není podepsáno.';

  @override
  String get errImageAspectInvalid => 'Poměr stran obrázku je neplatný.';

  @override
  String get errImageUnreadable =>
      'Obrázek se nepodařilo přečíst (neznámý nebo poškozený formát).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kontrola integrity se nezdařila: $countString fotografií neodpovídá uloženému hashi. Protokol nebude podepsán.';
  }

  @override
  String get errLinkCycle =>
      'Toto propojení by vytvořilo kruh v rodokmenu smluv, a proto je zamítnuto.';

  @override
  String get errLinkDocumentsMissing =>
      'Oba dokumenty propojení musí být v trezoru.';

  @override
  String get errLinkDuplicate => 'Toto propojení již existuje.';

  @override
  String get errLinkSelfReference => 'Dokument nemůže odkazovat sám na sebe.';

  @override
  String get errLinkUnknownRelation => 'Neznámý typ propojení.';

  @override
  String get errMergeMinTwo => 'Ke sloučení jsou potřeba alespoň 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Žádné stránky ke sloučení.';

  @override
  String get errNoRedactAreas => 'Nebyly zadány žádné oblasti pro začernění.';

  @override
  String get errPageSizeInvalid => 'Velikost stránky je neplatná.';

  @override
  String get errPasswordTooShort => 'Heslo musí mít alespoň 10 znaků.';

  @override
  String get errSelectArea => 'Vyberte prosím alespoň jednu oblast.';

  @override
  String get errSelectObjects => 'Vyberte prosím alespoň jeden objekt.';

  @override
  String get errSignatureNameRequired => 'Zadejte prosím jméno pro podpis.';

  @override
  String get errVaultAuth => 'Nesprávné heslo nebo poškozený soubor.';

  @override
  String get errVaultChecksumMismatch =>
      'Kontrolní součet obsahu zálohy se neshoduje.';

  @override
  String get errVaultContentDamaged => 'Obsah zálohy je poškozen.';

  @override
  String get errVaultFileTooShort =>
      'Soubor je pro zálohu .utvault příliš krátký.';

  @override
  String get errVaultHeaderDamaged => 'Hlavička zálohy je poškozena.';

  @override
  String get errVaultInvalidFile => 'Neplatný soubor .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Neznámá verze formátu $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Neznámá metoda KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Kariéra a žádosti o práci';

  @override
  String get galleryAreaHousing => 'Bydlení a předání';

  @override
  String get galleryAreaLegal => 'Právo a plné moci';

  @override
  String get galleryAreaMoney => 'Peníze a podnikání';

  @override
  String get galleryAreaMoving => 'Stěhování';

  @override
  String get galleryAreaOther => 'Ostatní';

  @override
  String get galleryAreaPrivate => 'Soukromé a oslavy';

  @override
  String get galleryAreaTerminations => 'Výpovědi';

  @override
  String get galleryAreaWork => 'Práce a organizace';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ bude smazán. PDF již uložené v trezoru tam zůstane zachováno.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Smazat dokument?';

  @override
  String get galleryDeleteDocumentTooltip => 'Smazat dokument';

  @override
  String get galleryDeleteDraftTitle => 'Smazat koncept?';

  @override
  String get galleryDeleteDraftTooltip => 'Smazat koncept';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ bude odstraněn. Uložené koncepty zůstanou zachovány, ale bez balíčku je již nelze otevřít.';
  }

  @override
  String get galleryDeletePackageTitle => 'Smazat balíček?';

  @override
  String get galleryDeletePackageTooltip => 'Smazat importovaný balíček';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString designů',
      few: '$countString designy',
      one: '1 design',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Design: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokument smazán.';

  @override
  String get galleryHtmlTemplate => 'Šablona HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF v trezoru';

  @override
  String get galleryImportRejected => 'Import zamítnut';

  @override
  String galleryImportSuccess(String title) {
    return 'Šablona „$title“ importována a zkontrolována.';
  }

  @override
  String get galleryImportZip => 'Importovat vlastní balíček šablon (ZIP)';

  @override
  String get galleryImportedPackage => 'Importovaný balíček';

  @override
  String get galleryInVaultSuffix => ' · uloženo v trezoru';

  @override
  String get galleryIntro =>
      'Nejprve vyberte design, poté vyplňte formulář — text je poté volně upravitelný. Vše zůstává offline v tomto zařízení. Položky s odznakem HTML jsou šablony místního enginu HTML (formulář, přímé úpravy a černobílý režim tisku).';

  @override
  String get galleryLoadError => 'Chyba při načítání';

  @override
  String get galleryLoadFailed => 'Šablony se nepodařilo načíst';

  @override
  String get galleryMyDocuments => 'Mé dokumenty';

  @override
  String get galleryMyHtmlDrafts => 'Mé koncepty HTML';

  @override
  String get galleryNoDocuments =>
      'Zatím žádné dokumenty. Vyberte výše šablonu a vytvořte první.';

  @override
  String get galleryTitle => 'Šablony a designy';

  @override
  String get handoverAddressLabel => 'Adresa bytu *';

  @override
  String get handoverAddressRequired => 'Zadejte prosím adresu';

  @override
  String get handoverClose => 'Zavřít';

  @override
  String get handoverCompareBanner =>
      'Zpráva porovnává místnosti a vady při nastěhování s tímto vystěhováním a započítává náklady na opravu nových vad proti kauci (evidence, oblast Kauce).';

  @override
  String get handoverCompareFailed => 'Porovnání se nezdařilo';

  @override
  String get handoverCompareNoMoveIn =>
      'K tomuto předání při vystěhování nebylo nalezeno žádné předání při nastěhování (stejné stěhování nebo stejná adresa). Nejprve prosím zaznamenejte předání při nastěhování.';

  @override
  String get handoverCompareSubtitle =>
      'Porovnat nastěhování s vystěhováním, započítat náklady na opravu proti kauci (PDF)';

  @override
  String get handoverCompareTitle => 'Porovnání + kauce';

  @override
  String get handoverDateLabel => 'Datum předání';

  @override
  String handoverDeleteMessage(String address) {
    return 'Předání „$address“ bude definitivně smazáno se všemi místnostmi, vadami, fotografiemi, stavy měřičů a klíči. Tuto akci nelze vrátit zpět.';
  }

  @override
  String get handoverDeleteTitle => 'Smazat předání?';

  @override
  String get handoverDepositSubtitle =>
      'Částka, stav platby/vrácení, vlastní lhůty a propojené dokumenty';

  @override
  String get handoverDeviationsText =>
      'Tyto komponenty již neodpovídají stavu při podpisu. Klepnutím na komponentu přejdete na dané místo:';

  @override
  String get handoverDeviationsTitle => 'Nalezena odchylka';

  @override
  String get handoverEditTitle => 'Upravit předání';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nZměny jsou možné pouze jako nová verze.';
  }

  @override
  String get handoverKeysSubtitle => 'Typ, počet, označení, předáno ano/ne';

  @override
  String get handoverLandlordLabel => 'Pronajímatel';

  @override
  String get handoverLandlordSubtitle =>
      'Jednostranné potvrzení pro přihlášení na občanském úřadě, předvyplněné z údajů protokolu (PDF)';

  @override
  String get handoverLandlordTitle => 'Potvrzení pronajímatele o bydlení';

  @override
  String get handoverLedgerSubtitle =>
      'Místní evidence — žádný účet, není potřeba IBAN';

  @override
  String get handoverLedgerTitle => 'Kauce a nájem';

  @override
  String get handoverListEmpty =>
      'Zatím žádné předání.\nVytvořte své první předání — místnosti, měřiče a klíče se zaznamenávají krok za krokem.';

  @override
  String get handoverListTitle => 'Předání';

  @override
  String get handoverLockedText =>
      'Toto předání již nelze měnit. Pro opravy prosím vytvořte novou verzi.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Odečty jednotlivých měřičů ve všech předáních, s rozdíly spotřeby a křivkou';

  @override
  String get handoverMetersSubtitle =>
      'Elektřina, plyn, voda, topení — s kontrolou věrohodnosti';

  @override
  String get handoverMoveIn => 'Nastěhování';

  @override
  String get handoverMoveOut => 'Vystěhování';

  @override
  String get handoverNew => 'Předání';

  @override
  String get handoverNewTitle => 'Nové předání';

  @override
  String get handoverNewVersionSubtitle =>
      'Zkopíruje veškerý obsah do nového, upravitelného předání; stará verze zůstane beze změny zachována.';

  @override
  String get handoverNewVersionTitle => 'Vytvořit novou verzi';

  @override
  String get handoverNoAddress => '(bez adresy)';

  @override
  String get handoverNoHandoverYet => 'Zatím není k dispozici žádné předání.';

  @override
  String get handoverNoPreset => 'Žádná předvolba — standardní místnosti';

  @override
  String get handoverNotFound => 'Předání nebylo nalezeno.';

  @override
  String get handoverNotesLabel => 'Poznámky';

  @override
  String get handoverOpenHtmlTemplate =>
      'Otevřít jako šablonu HTML (s černobílým exportem)';

  @override
  String get handoverOpenStatus => 'otevřené';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pozor: $countString fotografií neodpovídá uloženému hashi nebo chybí.',
      few:
          'Pozor: $countString fotografie neodpovídají uloženému hashi nebo chybí.',
      one: 'Pozor: 1 fotografie neodpovídá uloženému hashi nebo chybí.',
    );
    return '$_temp0 Protokol tak nelze považovat za nezměněný.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Toto předání je podepsáno a uzamčeno. Šablona vytvoří nový dokument; originál zůstane beze změny.';

  @override
  String get handoverPdfRecheck => 'Zkontrolovat znovu';

  @override
  String get handoverPdfSubtitle =>
      'Vytvořit, zkontrolovat a sdílet (s hashovým řetězcem)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Předávací protokol – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF protokolu';

  @override
  String get handoverPdfUnsignedBanner =>
      'Toto předání zatím není podepsáno. PDF zobrazuje „nepodepsáno“ a žádný hashový řetězec.';

  @override
  String get handoverPresetAdd => 'Předvolba';

  @override
  String get handoverPresetChooseHandover => 'Vybrat předání';

  @override
  String get handoverPresetCreate => 'Vytvořit';

  @override
  String get handoverPresetCreateTitle => 'Vytvořit předvolbu';

  @override
  String handoverPresetCreated(String name) {
    return 'Předvolba „$name“ vytvořena.';
  }

  @override
  String get handoverPresetDefaultName => 'Předvolba';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Předvolba „$name“ bude smazána. Již vytvořená předání zůstanou beze změny.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Smazat předvolbu?';

  @override
  String get handoverPresetEditTitle => 'Upravit předvolbu';

  @override
  String get handoverPresetFromHandover => 'Vytvořit z předání';

  @override
  String get handoverPresetFromSubtitle =>
      'Převzít místnosti a měřiče z předání';

  @override
  String get handoverPresetHelper =>
      'Předvyplní místnosti a měřiče nového předání';

  @override
  String get handoverPresetLabel => 'Předvolba bytu (volitelné)';

  @override
  String get handoverPresetManual => 'Vytvořit ručně';

  @override
  String get handoverPresetManualSubtitle => 'Zadat název a místnosti';

  @override
  String get handoverPresetMetersKept =>
      'Měřiče předvolby zůstanou zachovány. Měřiče nejsnáze změníte přes „Vytvořit z předání“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString měřičů',
      few: '$countString měřiče',
      one: '1 měřič',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Předvolba: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Název předvolby';

  @override
  String get handoverPresetNameRequired => 'Zadejte prosím název.';

  @override
  String get handoverPresetNameStarLabel => 'Název *';

  @override
  String get handoverPresetNameTitle => 'Pojmenovat předvolbu';

  @override
  String get handoverPresetRoomsHint => 'Kuchyň\nKoupelna\nChodba';

  @override
  String get handoverPresetRoomsLabel => 'Místnosti (jedna na řádek)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString místností',
      few: '$countString místnosti',
      one: '1 místnost',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Zatím žádné předvolby.\nVytvořte předvolbu nebo ji vytvořte z existujícího předání — nová předání se jí předvyplní jedním klepnutím.';

  @override
  String get handoverPresetsTitle => 'Předvolby bytů';

  @override
  String get handoverRoomsSubtitle =>
      'Kontrolovat místnost po místnosti, zaznamenávat vady s fotografiemi';

  @override
  String get handoverSaving => 'Ukládá se …';

  @override
  String get handoverSignedLocked => 'Podepsáno a uzamčeno';

  @override
  String get handoverSignedStatus => 'podepsáno';

  @override
  String get handoverTenantLabel => 'Nájemce';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Nájemce: $tenant · Pronajímatel: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Důkazní průběh všech vad tohoto bytu při nastěhování i vystěhování';

  @override
  String get handoverTitle => 'Předání';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Nalezena odchylka: uložená data již neodpovídají hashi protokolu. Pro toto předání nejsou k dispozici hashe komponent (starší data), proto nelze místo určit přesněji.';

  @override
  String get handoverVerifyOperation => 'Kontrola';

  @override
  String get handoverVerifySubtitle =>
      'Znovu vypočítat a porovnat hashový řetězec a hashe fotografií';

  @override
  String get handoverVerifySuccess =>
      'Kontrola úspěšná: hashový řetězec se shoduje.';

  @override
  String get handoverVerifyTitle => 'Zkontrolovat protokol';

  @override
  String get healthAuditFailedFallback => 'Audit se nepodařilo provést.';

  @override
  String get healthDeleteAction => 'Smazat …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString souborů bez záznamu v databázi bude definitivně smazáno:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nTuto akci nelze vrátit zpět.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… a dalších $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Soubory nejprve uvede v seznamu a smaže je až po vašem výslovném potvrzení v dialogu.';

  @override
  String get healthDeleteOrphansTitle => 'Smazat osiřelé soubory?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Smazat osiřelé soubory ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Smazat definitivně';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osiřelých souborů smazáno.',
      few: '$countString osiřelé soubory smazány.',
      one: '1 osiřelý soubor smazán.',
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

    return '$deletedString smazáno, $failedString se nepodařilo smazat.';
  }

  @override
  String get healthNoResult => 'Není k dispozici žádný výsledek auditu.';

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

    return '$okString OK · $warningsString varování · $errorsString chyb. Audit je čistě čtecí a nic nemění.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Celkový výsledek: $label';
  }

  @override
  String get healthRepairNote =>
      'Pouze na vaši výslovnou akci — audit sám nic neopravuje ani nemaže.';

  @override
  String get healthRepairSection => 'Akce oprav';

  @override
  String get healthRerunTooltip => 'Spustit audit znovu';

  @override
  String get healthRescheduleAction => 'Naplánovat znovu';

  @override
  String get healthRescheduleFailedFallback =>
      'Připomínky se nepodařilo znovu naplánovat. Zkuste to prosím znovu.';

  @override
  String get healthRescheduleSubtitle =>
      'Znovu naplánuje všechny připomínky z aktuálního stavu dat (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Připomínky byly znovu naplánovány. Poznámka: chyby pluginu oznámení jsou synchronizací připomínek interně protokolovány a nepředávají se jako výjimky — tichou chybu pluginu zde proto nelze jednotlivě vykázat.';

  @override
  String get healthRescheduleTitle => 'Znovu naplánovat připomínky';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Varování';

  @override
  String get healthTitle => 'Audit stavu a ochrany';

  @override
  String get htmlAddRow => 'Přidat řádek';

  @override
  String get htmlBack => 'Zpět';

  @override
  String get htmlBlockDivider => 'Oddělovací čára';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Nadpis $levelString';
  }

  @override
  String get htmlBlockList => 'Seznam';

  @override
  String get htmlBlockNotEditable =>
      'Tento typ bloku se spravuje ve formuláři a zde jej lze pouze přesunout nebo smazat.';

  @override
  String get htmlBlockPageBreak => 'Zalomení stránky';

  @override
  String get htmlBlockParagraph => 'Odstavec';

  @override
  String get htmlBlockSignature => 'Podpis';

  @override
  String get htmlBlockTable => 'Tabulka';

  @override
  String get htmlBlocksStale =>
      'Formulář byl změněn. Bloky níže jsou ještě ve starém stavu.';

  @override
  String get htmlBwDescription =>
      'Přísně černobílé: text čistě černý, plochy bílé (záhlaví tabulek světle šedé), čáry černé — pro čistý výtisk a ruční vyplnění.';

  @override
  String get htmlBwMode => 'Černobílé (tisk)';

  @override
  String get htmlChangeKindChanged => 'změněno';

  @override
  String get htmlChangeKindNew => 'nové';

  @override
  String get htmlChangeKindRemoved => 'odstraněno';

  @override
  String get htmlClose => 'Zavřít';

  @override
  String get htmlColorDescription =>
      'Barevný náhled jako v designu šablony. Pro výtisky na černobílých tiskárnách se vyplatí černobílý režim.';

  @override
  String get htmlColorMode => 'Barva';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Sloupec $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Doplňte prosím ještě';

  @override
  String get htmlCreate => 'Vytvořit';

  @override
  String get htmlDateFormatHint => 'DD.MM.RRRR';

  @override
  String get htmlDeleteBlock => 'Smazat blok';

  @override
  String get htmlDeleteRow => 'Smazat řádek';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Textový blok $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Tento koncept se liší od prázdné šablony:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Změny oproti šabloně';

  @override
  String get htmlDirectHint =>
      'Klepnutím na blok změníte jeho text. Nadpisy lze převést na odstavce a naopak; bloky lze přesouvat, mazat a nově vkládat.';

  @override
  String get htmlDocumentTitleLabel => 'Název dokumentu';

  @override
  String get htmlDraftNotFound => 'Tento koncept nebyl nalezen.';

  @override
  String get htmlDraftSaved => 'Koncept uložen.';

  @override
  String get htmlEditListTitle => 'Upravit seznam';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Upravit řádek $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Upravit tabulku';

  @override
  String get htmlEditTextTitle => 'Upravit text';

  @override
  String get htmlExportAnyway => 'Přesto exportovat';

  @override
  String get htmlInsertBlock => 'Vložit blok';

  @override
  String get htmlKindLabel => 'Druh';

  @override
  String get htmlLegalHint =>
      'Pomoc s formulacemi této aplikace — nejde o právní poradenství. Lhůty a formální požadavky vyplývají ze smlouvy a zákona.';

  @override
  String get htmlListHint => 'Jeden bod na řádek';

  @override
  String htmlLoadFailed(String error) {
    return 'Šablonu se nepodařilo načíst.\n$error';
  }

  @override
  String get htmlMenuExport => 'Exportovat PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Sestavit složku žádosti o práci';

  @override
  String get htmlMenuPreview => 'Náhled PDF';

  @override
  String get htmlMenuShare => 'Sdílet PDF';

  @override
  String get htmlMenuVault => 'Uložit PDF do trezoru';

  @override
  String get htmlModeDesign => 'Design a černobílé';

  @override
  String get htmlModeDirect => 'Přímo';

  @override
  String get htmlModeForm => 'Formulář';

  @override
  String get htmlMoveDown => 'Dolů';

  @override
  String get htmlMoveUp => 'Nahoru';

  @override
  String get htmlNewHeading => 'Nový nadpis';

  @override
  String get htmlNewParagraph => 'Nový odstavec';

  @override
  String get htmlNoRows => 'Zatím žádné řádky.';

  @override
  String get htmlNoSignatureHint =>
      'Žádný uložený podpis — vytiskne se čára. Podpisy spravujete v trezoru.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Tato šablona byla od posledního uložení tohoto konceptu změněna$versions. Váš koncept zůstane beze změny — nová nebo změněná pole šablony zde nemusí být viditelná. Uložení toto upozornění resetuje.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (koncept: verze $draftVersion, šablona: verze $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Vybrat datum';

  @override
  String get htmlPortfolioBuildTitle => 'Sestavit složku žádosti o práci';

  @override
  String get htmlPortfolioBuilding => 'Vytváří se …';

  @override
  String get htmlPortfolioCertificates => 'Vysvědčení z trezoru';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Motivační dopis (koncept)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Titulní list (koncept)';

  @override
  String get htmlPortfolioCreate => 'Vytvořit složku';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Složka je v trezoru ($pagesString stránek):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Složka žádosti o práci vytvořena';

  @override
  String get htmlPortfolioImage => 'Obrázek';

  @override
  String get htmlPortfolioIntro =>
      'Pořadí: titulní list, motivační dopis, tento životopis, poté vysvědčení. Vysvědčení se přebírají jako stránky PDF (text zůstane zachován) nebo jako obrázkové stránky — jiné formáty (např. DOCX) nelze vložit a nejsou na výběr.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Výběr se nepodařilo načíst.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'V trezoru nejsou žádné dokumenty PDF ani obrázky.';

  @override
  String get htmlPortfolioNone => '— žádné —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString stránek',
      few: '• $label — $countString stránky',
      one: '• $label — 1 stránka',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNepřevzato:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Šablona „$id“ chybí.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Složka žádosti o práci — $title';
  }

  @override
  String get htmlRegenerate => 'Vygenerovat znovu';

  @override
  String get htmlRow => 'Řádek';

  @override
  String get htmlSaveDraftTooltip => 'Uložit koncept';

  @override
  String get htmlSignatureHint => 'Vybrat uložený podpis nebo vytisknout čáru.';

  @override
  String get htmlSignatureLineOption => 'Čára (bez obrázku podpisu)';

  @override
  String get htmlStayHere => 'Zůstat zde';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Záhlaví: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Šablona nebyla nalezena.';

  @override
  String get htmlTemplateTitle => 'Šablona';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Šablona „$id“ již není k dispozici.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Upozornění k šabloně: $warnings';
  }

  @override
  String get htmlTextLabel => 'Text';

  @override
  String get htmlUnderstood => 'Rozumím';

  @override
  String get htmlVaultSavedText =>
      'PDF je nyní v trezoru a lze jej tam dále upravovat nástroji PDF (sloučit, podepsat, spravovat stránky, začernit).';

  @override
  String get htmlVaultSavedTitle => 'Uloženo v trezoru';

  @override
  String get htmlViewInVault => 'Zobrazit v trezoru';

  @override
  String get imageApplyCrop => 'Použít ořez';

  @override
  String get imageClearStrokes => 'Vymazat tahy';

  @override
  String get imageCrop => 'Oříznout';

  @override
  String get imageDoneSave => 'Hotovo — uložit';

  @override
  String get imageDragHint => 'Vytáhněte oblast prstem nebo myší.';

  @override
  String get imageDraw => 'Kreslit';

  @override
  String get imageDrawHint => 'Kreslete prstem nebo myší na obrázek (červeně).';

  @override
  String get imageEditTitle => 'Upravit obrázek';

  @override
  String get imageLoadFailed => 'Obrázek se nepodařilo načíst';

  @override
  String get imageNoChanges => 'Žádné změny.';

  @override
  String get imageReplace => 'Nahradit';

  @override
  String get imageReplaced => 'Obrázek nahrazen.';

  @override
  String get imageRotate => 'Otočit';

  @override
  String get imageSaveAsNew => 'Uložit jako nový soubor';

  @override
  String get imageSaveBody =>
      'Uložit jako nový soubor vytvoří nový dokument v trezoru a originál zůstane beze změny. Nahrazení originál nevratně přepíše.';

  @override
  String get imageSaveTitle => 'Uložit upravený obrázek';

  @override
  String get imageSavedAsNew => 'Uloženo jako nový dokument.';

  @override
  String get imageSaving => 'Ukládá se …';

  @override
  String get imageStrokeLabel => 'Tah:';

  @override
  String get imageStrokeMedium => 'Střední';

  @override
  String get imageStrokeThick => 'Silný';

  @override
  String get imageStrokeThin => 'Tenký';

  @override
  String imageTitleEdited(String title) {
    return '$title (upraveno)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportováno.';

  @override
  String get inventoryCsvTooltip => 'Exportovat jako CSV';

  @override
  String get inventoryExportCancelled => 'Export zrušen.';

  @override
  String get inventoryHtmlTooltip =>
      'Otevřít jako šablonu HTML (inventář a kontrolní seznam, černobílý tisk)';

  @override
  String inventoryIntro(String title) {
    return 'Inventář stěhování „$title“ s odhadovanými hodnotami — pro pojištění domácnosti nebo stěhování. Hodnoty jsou vaše odhady, nikoli ocenění.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString předmětů',
      few: '$countString předměty',
      one: '1 předmět',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'načítá se …';

  @override
  String get inventoryNoBoxes => 'Nejsou k dispozici žádné krabice.';

  @override
  String get inventoryOverview => 'Přehled';

  @override
  String get inventoryPdfPreview => 'Náhled PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventář a kontrolní seznam – $title';
  }

  @override
  String get inventoryTitle => 'Pojišťovací inventář';

  @override
  String get keysAdd => 'Klíč';

  @override
  String get keysAddTitle => 'Přidat klíč';

  @override
  String get keysAllHandedOver =>
      'Všechny klíče jsou označeny jako předané — žádný nechybí k dodatečnému dodání.';

  @override
  String keysDeleteMessage(String type) {
    return 'Záznam „$type“ bude smazán.';
  }

  @override
  String get keysDeleteTitle => 'Smazat záznam klíče?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Dodatečné dodání klíčů – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Zdokumentovat chybějící (nepředané) klíče jako dodatečné dodání (šablona HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Zdokumentovat dodatečné dodání';

  @override
  String get keysEmpty => 'Zatím nebyly zaznamenány žádné klíče.';

  @override
  String get keysHandedOver => 'předáno';

  @override
  String get keysHandedOverLabel => 'Předáno';

  @override
  String get keysLabelLabel => 'Označení';

  @override
  String get keysNoLabel => 'bez označení';

  @override
  String get keysNotHandedOver => 'nepředáno';

  @override
  String get keysQuantityLabel => 'Počet';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Potvrzení o předání klíčů – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Předvyplněné potvrzení o předaných klíčích (šablona HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Vytvořit potvrzení o předání klíčů';

  @override
  String get keysTitle => 'Seznam klíčů';

  @override
  String get keysTypeLabel => 'Typ klíče';

  @override
  String get labelsDecreaseStartTooltip => 'Snížit počáteční pozici';

  @override
  String get labelsIncreaseStartTooltip => 'Zvýšit počáteční pozici';

  @override
  String get labelsLayoutCompact => 'Kompaktní (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Rozvržení:';

  @override
  String get labelsLayoutLarge => 'Velké (2 × 4)';

  @override
  String get labelsLayoutList => 'Seznam A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString štítků na začátku prvního archu zůstane volných.',
      few: '$countString štítky na začátku prvního archu zůstanou volné.',
      one: '1 štítek na začátku prvního archu zůstane volný.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Zbytkový arch: tisk začíná od štítku';

  @override
  String get labelsListLayoutNote =>
      'V rozvržení seznamu nejsou pevné pozice štítků — počáteční pozice se tam nepoužije.';

  @override
  String get labelsNewSheetNote => 'Nový arch: tisk začíná u prvního štítku.';

  @override
  String get labelsNoneUnprinted =>
      'Žádné nevytisknuté štítky. Vypněte přepínač, abyste vytiskli všechny štítky znovu.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString z $totalString krabic na archu';
  }

  @override
  String get labelsOnlyUnprinted => 'Pouze dosud nevytisknuté štítky';

  @override
  String get labelsShareButton => 'Sdílet';

  @override
  String get labelsShareSubject => 'QR štítky';

  @override
  String get labelsSheetSaved => 'Arch štítků uložen.';

  @override
  String get labelsSheetShared => 'Arch štítků byl sdílen.';

  @override
  String get labelsTitle => 'Arch QR štítků';

  @override
  String get landlordAddressLabel => 'Adresa bytu *';

  @override
  String landlordDocTitle(String address) {
    return 'Potvrzení pronajímatele o bydlení $address';
  }

  @override
  String get landlordFillAll =>
      'Vyplňte prosím všechny údaje — náhled se pak zobrazí zde.';

  @override
  String get landlordLandlordLabel => 'Poskytovatel bydlení / pronajímatel *';

  @override
  String get landlordMoveInDateLabel => 'Datum nastěhování';

  @override
  String get landlordSaveToVault => 'Uložit do trezoru';

  @override
  String get landlordSavedToVault => 'PDF uloženo do trezoru.';

  @override
  String get landlordSaving => 'Ukládá se …';

  @override
  String get landlordTenantLabel => 'Osoba, která se stěhuje (nájemce) *';

  @override
  String get ledgerAdd => 'Záznam';

  @override
  String get ledgerAmountLabel => 'Částka';

  @override
  String get ledgerBalance => 'Zůstatek';

  @override
  String get ledgerDateLabel => 'Datum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Záznam „$title“ bude smazán.';
  }

  @override
  String get ledgerDeleteTitle => 'Smazat záznam?';

  @override
  String get ledgerDeposit => 'Kauce';

  @override
  String get ledgerEmpty =>
      'Žádné záznamy. Zaznamenávejte zde kauci a platby nájmu — objeví se v předávacím protokolu.';

  @override
  String get ledgerEntryTitle => 'Záznam evidence';

  @override
  String get ledgerExpense => 'Výdaj';

  @override
  String get ledgerIncoming => 'Příjem';

  @override
  String get ledgerInvalidAmount => 'Zadejte prosím platnou částku.';

  @override
  String get ledgerLocalNote =>
      'Čistě místní pokladní kniha pro kauci a nájem. Neprobíhá žádná platba a není potřeba IBAN.';

  @override
  String get ledgerNoteLabel => 'Poznámka';

  @override
  String get ledgerRent => 'Nájem';

  @override
  String get ledgerTitleLabel => 'Označení *';

  @override
  String get legalBackupText =>
      'Zálohy jsou šifrovány pomocí AES-256-GCM; klíč je odvozen z vašeho hesla pomocí PBKDF2 (210 000 iterací). Obnovení hesla neexistuje: ztracené heslo = ztracená záloha.';

  @override
  String get legalBackupTitle => 'Záloha a heslo';

  @override
  String get legalDeadlinesText =>
      'Všechny lhůty (např. přihlášení adresy na občanském úřadě, výpovědní lhůty, žádost o přeposílání pošty) jsou nezávazné orientační hodnoty. Zákonné lhůty se mohou lišit podle místa, smlouvy a konkrétního případu — ověřte místně a ve smlouvě. Aplikace neposkytuje právní poradenství.';

  @override
  String get legalDeadlinesTitle =>
      'Lhůty v kontrolním seznamu, dokumentech a předplatných';

  @override
  String get legalDepositRentText =>
      'Evidence kauce a nájmu je čistě soukromý, místní záznam. Prostřednictvím aplikace neprobíhá žádná platba, není potřeba IBAN a není zapojena žádná platební služba.';

  @override
  String get legalDepositRentTitle => 'Kauce a nájem';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nZkrácená forma (na každém PDF protokolu): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Předávací protokol a podpisy';

  @override
  String get legalHashChainText =>
      'Každý podepsaný protokol obsahuje hashový řetězec SHA-256. Díky němu jsou dodatečné změny zaznamenaných dat rozpoznatelné (kontrolu lze provést v aplikaci). Změnám nezabraňuje a nenahrazuje notářské ani úřední postupy.';

  @override
  String get legalHashChainTitle => 'Hashový řetězec';

  @override
  String get legalInventoryText =>
      'Hodnoty zaznamenané v inventáři jsou odhady uživatele. Nejsou oceněním ani příslibem pojišťovny.';

  @override
  String get legalInventoryTitle => 'Pojišťovací inventář a odhadované hodnoty';

  @override
  String get legalPrivacyText =>
      'UmzugTresor neshromažďuje žádná data, neprovozuje žádné servery, nezapojuje žádná SDK třetích stran a nemá oprávnění pro internet ani stav sítě. Všechna data zůstávají místně v zařízení. Exporty probíhají pouze tehdy, když je aktivně uložíte nebo sdílíte prostřednictvím systémového dialogu. Úplné zásady ochrany osobních údajů jsou součástí projektu v souboru docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Ochrana osobních údajů';

  @override
  String get legalRedactionText =>
      'Začernění pracuje na rastrovém základě: stránka je vykreslena jako obrázek, vybrané oblasti jsou začerněny jako pixely a výsledkem je nové PDF bez textové vrstvy. Začerněný obsah ve výsledku není obsažen. Originál zůstává v zařízení beze změny — před předáním vždy zkontrolujte výsledek a nikdy omylem nepředávejte originál.';

  @override
  String get legalRedactionTitle => 'Začernění PDF';

  @override
  String get legalRemindersText =>
      'Připomínky jsou plánovány místně s nepřesnými alarmy (kolem 09:00). Podle výrobce zařízení a optimalizace baterie mohou dorazit se zpožděním. Pro kritické lhůty si navíc nastavte vlastní budík.';

  @override
  String get legalRemindersTitle => 'Připomínky';

  @override
  String get legalTitle => 'Právní informace a upozornění';

  @override
  String get metersAdd => 'Měřič';

  @override
  String get metersAddTitle => 'Přidat stav měřiče';

  @override
  String get metersCheckTitle => 'Zkontrolovat stav měřiče';

  @override
  String get metersConfirmValue => 'Hodnota souhlasí — uložit';

  @override
  String get metersCourseEmpty =>
      'V předáních tohoto bytu zatím nejsou žádné stavy měřičů.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Počáteční hodnota';

  @override
  String get metersCourseTitle => 'Průběh měřiče';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Celkem $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nový stav *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Nový stav ($current) je NIŽŠÍ než starý stav ($previous). To je neobvyklé a může naznačovat chybu odečtu nebo zadání.\n\nUložte pouze tehdy, pokud hodnota skutečně souhlasí (např. výměna měřiče). Potvrzené varování bude uvedeno v protokolu.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Stav měřiče pro $type bude smazán.';
  }

  @override
  String get metersDeleteTitle => 'Smazat stav měřiče?';

  @override
  String get metersEditTitle => 'Upravit stav měřiče';

  @override
  String get metersEmpty => 'Zatím nebyly zaznamenány žádné stavy měřičů.';

  @override
  String get metersInvalidReading => 'Zadejte prosím platný nový stav měřiče.';

  @override
  String get metersNoPhoto => 'Žádná fotografie';

  @override
  String get metersNumberLabel => 'Číslo měřiče';

  @override
  String metersNumberSuffix(String number) {
    return 'č. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Starý: $old · Nový: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotografie';

  @override
  String get metersPhotoPresent => 'Fotografie je k dispozici';

  @override
  String get metersPreviousLabel => 'Starý stav (volitelné)';

  @override
  String get metersTitle => 'Stavy měřičů';

  @override
  String get metersTypeElectricity => 'Elektřina';

  @override
  String get metersTypeGas => 'Plyn';

  @override
  String get metersTypeHeating => 'Topení';

  @override
  String get metersTypeLabel => 'Druh měřiče';

  @override
  String get metersTypeOther => 'Jiný';

  @override
  String get metersTypeWaterCold => 'Studená voda';

  @override
  String get metersTypeWaterWarm => 'Teplá voda';

  @override
  String get metersUnitLabel => 'Jednotka';

  @override
  String get metersWarningLine => '⚠ Varování bylo potvrzeno';

  @override
  String get moneyEnterAmount => 'Zadejte prosím částku';

  @override
  String get moneyInvalidAmount => 'Neplatná částka (např. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Částka nesmí být záporná';

  @override
  String get moreAboutText =>
      'Offline-first · žádný účet · žádná reklama · žádné sledování. Všechna data zůstávají v tomto zařízení; internet aplikace používá pouze ke kontrole aktualizací.';

  @override
  String get moreBackupSubtitle =>
      'Vytvořit šifrovanou zálohu .utvault nebo ji načíst';

  @override
  String get moreLegalSubtitle =>
      'Upozornění k odpovědnosti, lhůty, ochrana osobních údajů';

  @override
  String get moreSearchSubtitle => 'Prohledat všechny moduly (místně, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Vzhled, připomínky, import fotografií';

  @override
  String get moreStorageSubtitle =>
      'Zobrazit využití úložiště a kontrolu souborů';

  @override
  String get moreTemplatesSubtitle =>
      'Životopis, výpovědi, faktura a další — vybrat vzhled, vyplnit, uložit jako PDF';

  @override
  String get moreTemplatesTitle => 'Šablony a životopis';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nČástka: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Změnit';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Případ „$title“ bude definitivně smazán spolu se svými fotografickými záznamy.';
  }

  @override
  String get moveCaseDeleteTitle => 'Smazat případ?';

  @override
  String get moveCaseDeleteTooltip => 'Smazat případ';

  @override
  String get moveCaseFallbackTitle => 'Případ';

  @override
  String get moveCaseLinkReceiptHint =>
      'Volitelné: propojit fakturu/nákupní doklad';

  @override
  String get moveCaseNoLink => 'Žádné propojení';

  @override
  String get moveCaseNoReceiptLinked => 'Není propojen žádný doklad';

  @override
  String get moveCaseNotFound => 'Případ nebyl nalezen.';

  @override
  String get moveCasePhotoImportFailed => 'Fotografii se nepodařilo importovat';

  @override
  String get moveCasePhotoRemoveTooltip => 'Odstranit fotografii';

  @override
  String get moveCasePhotosLoadFailed => 'Fotografie se nepodařilo načíst';

  @override
  String get moveCasePickReceiptTitle => 'Vybrat doklad';

  @override
  String get moveCaseSectionPhotos => 'Fotografie';

  @override
  String get moveCaseSectionReceipt => 'Nákupní doklad z trezoru';

  @override
  String get moveCaseStatusClosed => 'uzavřený';

  @override
  String get moveCaseStatusInProgress => 'zpracovává se';

  @override
  String get moveCaseStatusOpen => 'otevřený';

  @override
  String get moveCaseStatusResolved => 'vyřízený';

  @override
  String get moveCaseTypeDamage => 'Škoda';

  @override
  String get moveCaseTypeReturn => 'Vrácení zboží';

  @override
  String get moveCaseVaultError => 'Trezor se nepodařilo načíst.';

  @override
  String get moveCaseVaultLoading => 'Načítá se trezor …';

  @override
  String get moveCasesAddLabel => 'Případ';

  @override
  String get moveCasesCreate => 'Vytvořit';

  @override
  String get moveCasesCreateTitle => 'Vytvořit případ';

  @override
  String get moveCasesEmpty =>
      'Zatím žádné případy. Zaznamenávejte zde vrácení zboží a škody — s fotografiemi a nákupním dokladem z trezoru.';

  @override
  String get moveCasesFieldAmount => 'Částka (volitelné)';

  @override
  String get moveCasesFieldDescription => 'Popis';

  @override
  String get moveCasesFieldTitle => 'Název *';

  @override
  String get moveCasesTitle => 'Vrácení zboží a škody';

  @override
  String get moveDetailBoxesSubtitle =>
      'Vytvářet krabice, zaznamenávat předměty, spravovat stav';

  @override
  String get moveDetailBoxesTitle => 'Krabice';

  @override
  String get moveDetailCasesSubtitle =>
      'Případy s fotografiemi, stavem a nákupním dokladem z trezoru';

  @override
  String get moveDetailChecklistSubtitle =>
      'Německý kontrolní seznam stěhování se lhůtami ke dni stěhování';

  @override
  String get moveDetailCostsSubtitle =>
      'Náklady na stěhování s pruhem postupu rozpočtu a doklady';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Stěhování „$title“ bude definitivně smazáno se všemi krabicemi, předměty, položkami kontrolního seznamu a náklady.';
  }

  @override
  String get moveDetailDeleteTitle => 'Smazat stěhování?';

  @override
  String get moveDetailFindSubtitle =>
      'Hledat předmět — umístění, cílová místnost a stav na první pohled';

  @override
  String get moveDetailFindTitle => 'Kde je …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Odkud: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Exportovat inventář s odhadovanými hodnotami jako PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'Arch A4 se značkami pro řezání jako PDF';

  @override
  String get moveDetailMovingDayOpen => 'Den stěhování otevřený';

  @override
  String get moveDetailScanSubtitle =>
      'Naskenovat štítek — krabice se otevře přímo (offline)';

  @override
  String get moveDetailTitle => 'Stěhování';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Krabice $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontáž: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Šířka dveří $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Zadejte hledaný výraz — hledá se v krabicích, předmětech a jejich poznámkách (také šířka dveří, schodiště a demontáž). Vše offline.';

  @override
  String get moveFindFieldLabel => 'Hledat předmět, místnost nebo poznámku';

  @override
  String get moveFindHintExample => 'např. vrtačka, kuchyň, schodiště';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Umístění: ';

  @override
  String get moveFindNoRoom => 'žádná cílová místnost';

  @override
  String moveFindNotFound(String query) {
    return 'Nic nebylo nalezeno pro „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Cílová místnost $room';
  }

  @override
  String get moveFindSearchFailed => 'Vyhledávání se nepodařilo provést.';

  @override
  String moveFindStairs(String note) {
    return '\nSchodiště/přístup: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Stav: $status';
  }

  @override
  String get moveFindTitle => 'Kde je …?';

  @override
  String get moveFormBudgetLabel => 'Rozpočet (volitelné)';

  @override
  String get moveFormChecklistNote =>
      'Při vytvoření bude automaticky vytvořen německý kontrolní seznam stěhování s relativními lhůtami ke dni stěhování.';

  @override
  String get moveFormEditTitle => 'Upravit stěhování';

  @override
  String get moveFormInvalidAmount => 'Neplatná částka';

  @override
  String get moveFormMovingDayLabel => 'Den stěhování';

  @override
  String get moveFormMovingDayUnset =>
      'Zatím nestanoveno (lhůty kontrolního seznamu ho potřebují)';

  @override
  String get moveFormNewAddress => 'Nová adresa';

  @override
  String get moveFormNewTitle => 'Nové stěhování';

  @override
  String get moveFormOldAddress => 'Stará adresa';

  @override
  String get moveFormSaving => 'Ukládá se …';

  @override
  String get moveFormTitleLabel => 'Název *';

  @override
  String get moveFormTitleRequired => 'Zadejte prosím název';

  @override
  String get moveListAddLabel => 'Stěhování';

  @override
  String get moveListEmpty =>
      'Zatím žádné stěhování.\nVytvořte stěhování — německý kontrolní seznam stěhování bude automaticky vytvořen se lhůtami.';

  @override
  String get moveListTitle => 'Stěhování';

  @override
  String moveListToAddress(String address) {
    return 'Kam: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Den stěhování: $date';
  }

  @override
  String get moveMovingDayOpen => 'Den stěhování zatím otevřený';

  @override
  String get moveNotFound => 'Stěhování nebylo nalezeno.';

  @override
  String get moveSectionStatus => 'Stav';

  @override
  String get moveStatusActive => 'Aktivní';

  @override
  String get moveStatusArchived => 'Archivováno';

  @override
  String get moveStatusDone => 'Dokončeno';

  @override
  String get moveStatusPlanning => 'V plánování';

  @override
  String get navHandover => 'Předání';

  @override
  String get navMore => 'Více';

  @override
  String get navMove => 'Stěhování';

  @override
  String get navStart => 'Domů';

  @override
  String get navVault => 'Trezor';

  @override
  String get notifyChannelDescription =>
      'Připomínky výpovědních a expiračních lhůt (místně, bez serveru).';

  @override
  String get notifyChannelName => 'Připomínky lhůt';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Lhůta: $title';
  }

  @override
  String get notifyDepositBody =>
      'Vámi nastavená lhůta pro vrácení kauce nastala — zkontrolujte stav.';

  @override
  String get notifyDepositTitle => 'Kauce: vrácení je splatné';

  @override
  String get notifyExpiryBody =>
      'Smlouva/dokument brzy vyprší — zkontrolujte nyní.';

  @override
  String get notifyGuaranteeBody =>
      'Vámi zadaný konec záruky se blíží — vlastní údaj, nejde o právní poradenství.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Záruka (vlastní údaj) končí: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Poslední den pro výpověď se blíží — zkontrolujte nyní.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Výpověď nejpozději: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Vámi nastavená lhůta pro vyúčtování vedlejších nákladů nastala — zkontrolujte stav.';

  @override
  String get notifyUtilitiesTitle => 'Vyúčtování vedlejších nákladů: lhůta';

  @override
  String get notifyWarrantyBody =>
      'Zadaná záruka brzy končí — zkontrolujte nyní.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Záruka vyprší: $title';
  }

  @override
  String get offlineNote =>
      'Vše zůstává ve vašem zařízení — internet slouží jen ke kontrole aktualizací, žádný účet, žádná reklama.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dní',
      few: '$valueString dny',
      one: '1 den',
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
      other: '$valueString měsíců',
      few: '$valueString měsíce',
      one: '1 měsíc',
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
      other: '$valueString týdnů',
      few: '$valueString týdny',
      one: '1 týden',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Další';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor nepotřebuje žádný účet ani cloud. Všechny funkce běží v tomto zařízení a všechna data zde zůstávají. Internet aplikace používá pouze ke kontrole aktualizací — malý soubor s verzí, aniž by data opustila vaše zařízení.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Předávací protokoly s hashovým řetězcem a podpisy, krabice s QR štítky a skenerem, kontrolní seznam se lhůtami — plus trezor pro dokumenty, předplatná a nouzovou kartu.';

  @override
  String get onboardingPage2Title => 'Předání, stěhování, trezor';

  @override
  String get onboardingPage3Text =>
      'Protože nic není v cloudu, zálohujete svá data sami: jako šifrovaný soubor .utvault s vaším heslem. Ztracené heslo = ztracená záloha. Zálohu vytvářejte pravidelně v části „Více → Záloha“.';

  @override
  String get onboardingPage3Title => 'Záloha je váš úkol';

  @override
  String get onboardingSkip => 'Přeskočit';

  @override
  String get onboardingStart => 'Začít';

  @override
  String get onboardingWelcome => 'Vítejte';

  @override
  String get pdfApply => 'Převzít';

  @override
  String get pdfBackgroundLabel => 'Pozadí:';

  @override
  String get pdfBold => 'Tučné';

  @override
  String get pdfColorBlack => 'Černá';

  @override
  String get pdfColorBlue => 'Modrá';

  @override
  String get pdfColorChoose => 'Vybrat barvu';

  @override
  String get pdfColorFieldLabel => 'Barva';

  @override
  String get pdfColorGreen => 'Zelená';

  @override
  String get pdfColorGrey => 'Šedá';

  @override
  String get pdfColorLabel => 'Barva:';

  @override
  String get pdfColorPicker => 'Výběr barvy';

  @override
  String get pdfColorRed => 'Červená';

  @override
  String get pdfColorSampled => 'Barva převzata ze stránky.';

  @override
  String get pdfColorWhite => 'Bílá';

  @override
  String get pdfColorYellow => 'Žlutá';

  @override
  String get pdfContinueToPlacement => 'Pokračovat k umístění';

  @override
  String get pdfCoverApplied =>
      'Oblast zakryta (nový pracovní soubor). Nyní lze na toto místo umístit text nebo obrázek, nebo výsledek exportovat.';

  @override
  String get pdfCoverArea => 'Zakrýt oblast';

  @override
  String get pdfCoverFailed => 'Zakrytí se nezdařilo';

  @override
  String get pdfCoverImageHere => 'Umístit obrázek sem';

  @override
  String get pdfCoverInfoBody =>
      'Obdélník bude barevně přemalován. Obsah pod ním zůstane v souboru obsažen a kopírovatelný — pro definitivní odstranění prosím použijte „Skutečně začernit“.';

  @override
  String get pdfCoverInfoTitle => 'Zakrýt pouze vizuálně';

  @override
  String get pdfCoverPhotoHint =>
      'Poznámka: přes fotografie nebo vzory může být zakrytí viditelné. Pro taková místa je „Začernit“ čistší volbou.';

  @override
  String get pdfCoverPlaceTextTitle => 'Umístit text na toto místo';

  @override
  String get pdfCoverTextHere => 'Umístit text sem';

  @override
  String get pdfDragAreaHint => 'Vytáhněte oblast prstem nebo myší:';

  @override
  String get pdfDuplicate => 'Duplikovat';

  @override
  String get pdfEditAddTextBlock => 'Přidat textový blok';

  @override
  String get pdfEditAllHidden => 'Všechny prvky jsou skryté.';

  @override
  String get pdfEditApplyElements => 'Zapsat prvky na stránku';

  @override
  String get pdfEditApplyFailed => 'Použití se nezdařilo';

  @override
  String get pdfEditElementsHeading => 'Prvky (pořadí kreslení):';

  @override
  String get pdfEditElementsMode => 'Prvky';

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
      other: '$countString prvků zapsáno',
      few: '$countString prvky zapsány',
      one: '1 prvek zapsán',
    );
    return '$_temp0 na stránku $pageString (nový soubor).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Písmo bude napodobeno co nejpodobněji. Původní písmo je v souboru obsaženo pouze částečně a nelze je přesně znovu použít.';

  @override
  String get pdfEditInfoBody =>
      '„Upravit řádek“: klepněte na řádek textu a vizuálně jej nahraďte — původní text zůstane v souboru obsažen a lze jej nadále najít a kopírovat; definitivní odstranění je možné pouze přes „Začernit“. „Prvky“: umístěte na stránku nový text, obrázky a podpisy. Podpis se vkládá jako obrázek — nejde o digitální (kryptografický) podpis.';

  @override
  String get pdfEditInfoTitle => 'Dvě cesty na jedné stránce';

  @override
  String get pdfEditLineMode => 'Upravit řádek';

  @override
  String get pdfEditLineReplaced =>
      'Řádek nahrazen (nový soubor). Původní text zůstane v souboru obsažen a kopírovatelný.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString řádků textu rozpoznáno — klepněte na řádek.',
      few: '$countString řádky textu rozpoznány — klepněte na řádek.',
      one: '1 řádek textu rozpoznán — klepněte na řádek.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Delší náhradní text se nezalamuje automaticky jako ve Wordu. Po nahrazení zkontrolujte, zda se vše vejde na stránku.';

  @override
  String get pdfEditNewLineText => 'Nový text řádku';

  @override
  String get pdfEditNoLineHere => 'Na tomto místě není žádný řádek textu.';

  @override
  String get pdfEditNoTextLayer =>
      'Tato stránka nemá textovou vrstvu (sken) — úprava řádků není možná, prvky ano.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Originál: $fontName → nově nakresleno jako $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Stránku se nepodařilo načíst';

  @override
  String get pdfEditReplaceAction => 'Nahradit';

  @override
  String get pdfEditReplaceLineTitle => 'Nahradit řádek (vizuálně)';

  @override
  String get pdfEditShowLines => 'Zobrazit rozpoznané řádky';

  @override
  String get pdfEditTitle => 'Upravit stránku';

  @override
  String get pdfEditToggleVisibility => 'Zobrazit/skrýt';

  @override
  String get pdfEditUnknownFont => 'neznámé písmo';

  @override
  String get pdfEnterText => 'Zadejte prosím text.';

  @override
  String get pdfExportCancelled => 'Export zrušen.';

  @override
  String get pdfExportCancelledShort => 'Zrušeno.';

  @override
  String get pdfExportCurrent => 'Exportovat aktuální stav';

  @override
  String get pdfExportCurrentSaved => 'Aktuální stav uložen.';

  @override
  String get pdfExportCurrentShared => 'Aktuální stav byl sdílen.';

  @override
  String get pdfExportFileSaved => 'Soubor uložen.';

  @override
  String get pdfExportFileShared => 'Soubor byl sdílen.';

  @override
  String get pdfExportNewPdfSaved => 'Nové PDF uloženo.';

  @override
  String get pdfExportNewPdfShared => 'Nové PDF bylo sdíleno.';

  @override
  String get pdfExportPdfSaved => 'PDF uloženo.';

  @override
  String get pdfExportPdfShared => 'PDF bylo sdíleno.';

  @override
  String get pdfExportRedactedSaved => 'Začerněné PDF uloženo.';

  @override
  String get pdfExportRedactedShared => 'Začerněné PDF bylo sdíleno.';

  @override
  String get pdfExportResult => 'Exportovat výsledek';

  @override
  String get pdfExportResultInAppFolder =>
      'Výsledek je ve složce aplikace (export zrušen).';

  @override
  String get pdfExportStampedSaved => 'Orazítkované PDF uloženo.';

  @override
  String get pdfExportStampedShared => 'Orazítkované PDF bylo sdíleno.';

  @override
  String get pdfEyedropper => 'Kapátko';

  @override
  String get pdfImage => 'Obrázek';

  @override
  String get pdfItalic => 'Kurzíva';

  @override
  String get pdfLine => 'Čára';

  @override
  String get pdfLoadFailed => 'PDF se nepodařilo přečíst';

  @override
  String get pdfLock => 'Uzamknout';

  @override
  String get pdfMoveDown => 'Dolů';

  @override
  String get pdfMoveUp => 'Nahoru';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · stránka $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotace';

  @override
  String get pdfObjectsEmptyBody =>
      'Toto PDF neobsahuje žádné anotace ani formulářová pole.';

  @override
  String get pdfObjectsEmptyTitle => 'Neexistují žádné objekty';

  @override
  String get pdfObjectsFormFields => 'Formulářová pole';

  @override
  String get pdfObjectsInfoBody =>
      'Odstraněné objekty jsou ve výsledku skutečně pryč (žádné přemalování). Formulářová pole se nezobrazují dodatečně jako anotace — jejich widgetová anotace se odstraní spolu s polem.';

  @override
  String get pdfObjectsInfoTitle => 'Anotace a formulářová pole';

  @override
  String get pdfObjectsLoadFailed => 'Objekty se nepodařilo přečíst';

  @override
  String get pdfObjectsRemoveConfirm => 'Odstranit';

  @override
  String get pdfObjectsRemoveFailed => 'Odstranění se nezdařilo';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objektů bude odstraněno z nové pracovní kopie. Originál zůstane beze změny.',
      few:
          '$countString objekty budou odstraněny z nové pracovní kopie. Originál zůstane beze změny.',
      one:
          '1 objekt bude odstraněn z nové pracovní kopie. Originál zůstane beze změny.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Odstranit výběr ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Odstranit objekty?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objektů odstraněno (nový pracovní soubor). Exportujte výsledek, pokud vše souhlasí.',
      few:
          '$countString objekty odstraněny (nový pracovní soubor). Exportujte výsledek, pokud vše souhlasí.',
      one:
          '1 objekt odstraněn (nový pracovní soubor). Exportujte výsledek, pokud vše souhlasí.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Odstranit objekty';

  @override
  String get pdfObjectsUnnamed => '(bez názvu)';

  @override
  String get pdfPageColon => 'Stránka:';

  @override
  String get pdfPageLoadFailed => 'Stránku se nepodařilo vykreslit';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stránka $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Použít pořadí';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString stránek bude odstraněno z pracovní kopie (originál zůstane beze změny).',
      few:
          '$countString stránky budou odstraněny z pracovní kopie (originál zůstane beze změny).',
      one:
          '1 stránka bude odstraněna z pracovní kopie (originál zůstane beze změny).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Smazat výběr';

  @override
  String get pdfPagesDeleteTitle => 'Smazat stránky?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stránek smazáno.',
      few: '$countString stránky smazány.',
      one: '1 stránka smazána.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Mazání, řazení, otáčení a dělení stránek pracuje strukturálně — text stránek zůstane textem. Existující text měnit nelze. Originál zůstane beze změny; na konci výsledek exportujte.';

  @override
  String get pdfPagesInfoTitle => 'Text zůstane zachován';

  @override
  String get pdfPagesOrderApplied => 'Nové pořadí převzato.';

  @override
  String get pdfPagesRotateFirst => 'Otočit (první výběr)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stránka $pageString otočena o 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stránek vybráno.',
      few: '$countString stránky vybrány.',
      one: '1 stránka vybrána.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Rozdělit u výběru';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Rozsah stránek $startString–$endString uložen jako vlastní soubor.';
  }

  @override
  String get pdfPagesSplitShared => 'Rozsah byl sdílen.';

  @override
  String get pdfPagesTapToSelect => 'Klepnutím vyberte stránky.';

  @override
  String get pdfPagesTitle => 'Spravovat stránky';

  @override
  String get pdfPick => 'Vybrat PDF';

  @override
  String pdfPickOther(String name) {
    return 'Vybrat jiné PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Umístit obrázek';

  @override
  String get pdfPlaceTextTitle => 'Umístit text';

  @override
  String get pdfPlacementApply => 'Umístit a exportovat jako nové PDF';

  @override
  String get pdfPlacementFailed => 'Umístění se nezdařilo';

  @override
  String get pdfPlacementHint =>
      'Přetáhněte prvek prstem, škálujte úchytem v pravém dolním rohu. Originál zůstane beze změny — výsledkem je nový soubor.';

  @override
  String get pdfPlacementUnknownElement => 'Neznámý prvek.';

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

    return 'Poloha: $xString × $yString pt · Šířka: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Barevně zakrýt obdélník, poté umístit text/obrázek';

  @override
  String get pdfProCreatePdf => 'Vytvořit PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Komponovat prázdné stránky (text, obrázek, tvary) a uložit do trezoru';

  @override
  String get pdfProCurrentDate => 'Aktuální datum';

  @override
  String get pdfProEnterStampText => 'Nejprve prosím zadejte text razítka.';

  @override
  String get pdfProFavorites => 'Oblíbené';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Oblíbená razítka se nepodařilo načíst';

  @override
  String get pdfProInfoBody =>
      'PDF Pro pracuje strukturálně: existující text zůstane zachován a kopírovatelný. Poctivá hranice: existující text lze pouze vizuálně nahradit (zakrýt a přepsat) — původní text při tom zůstane v souboru obsažen; definitivní odstranění je možné pouze přes rastrové začernění. Originál zůstane vždy beze změny.';

  @override
  String get pdfProInfoTitle => 'Skutečné úpravy s textovou vrstvou';

  @override
  String get pdfProManagePagesSubtitle =>
      'Mazat, přeřazovat, otáčet, dělit — s náhledem';

  @override
  String get pdfProManageSignatures => 'Spravovat uložené podpisy';

  @override
  String get pdfProManageSignaturesSubtitle => 'Vytvářet, prohlížet, mazat';

  @override
  String get pdfProObjectsSubtitle =>
      'Vypsat a smazat anotace a formulářová pole';

  @override
  String get pdfProPageEditor => 'Upravit stránku (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Klepnout na řádek a nahradit jej — nebo umístit na stránku text, obrázky a podpisy';

  @override
  String get pdfProPageNumbers => 'Čísla stránek („Stránka X z Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stránek',
      few: '$countString stránky',
      one: '1 stránka',
    );
    return 'Vybrat jiné PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotografie nebo obrázek ze souboru';

  @override
  String get pdfProPlaceSignature => 'Umístit uložený podpis';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Vložit opakovaně použitelný podpis';

  @override
  String get pdfProPlaceStamp => 'Umístit razítko';

  @override
  String get pdfProPlaceStampSubtitle => 'Text v rámečku, červeně nebo šedě';

  @override
  String get pdfProPlaceTextSubtitle => 'Volný text s velikostí a barvou';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Najít text, zakrýt a přepsat — původní text zůstane v souboru obsažen';

  @override
  String get pdfProSaveFavorite => 'Uložit jako oblíbené';

  @override
  String get pdfProStampAction => 'Razítkovat';

  @override
  String get pdfProStampAllTitle => 'Razítkovat na všechny stránky';

  @override
  String get pdfProStampPages => 'Razítkovat čísla stránek / datum';

  @override
  String get pdfProStampPagesSubtitle => 'Na všechny stránky, dole uprostřed';

  @override
  String get pdfRectangle => 'Obdélník';

  @override
  String get pdfReplaceAnyway => 'Přesto nahradit';

  @override
  String get pdfReplaceApplyExport => 'Nahradit a exportovat jako nové PDF';

  @override
  String get pdfReplaceBgSampled => 'Barva pozadí převzata ze stránky.';

  @override
  String get pdfReplaceCaseSensitive => 'Rozlišovat velikost písmen';

  @override
  String get pdfReplaceEnterQuery => 'Zadejte prosím hledaný text.';

  @override
  String get pdfReplaceEnterReplacement => 'Zadejte prosím náhradní text.';

  @override
  String get pdfReplaceFailed => 'Nahrazení se nezdařilo';

  @override
  String get pdfReplaceFontNote =>
      'Písmo bude napodobeno co nejpodobněji. Původní písmo je v souboru obsaženo pouze částečně a nelze je přesně znovu použít. Delší náhradní text se nezalamuje automaticky jako ve Wordu — po nahrazení zkontrolujte, zda se vše vejde na stránku.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Velikost písma musí být větší než 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString výsledků nalezeno. Klepnutím na označený výsledek jej nahradíte.',
      few:
          '$countString výsledky nalezeny. Klepnutím na označený výsledek jej nahradíte.',
      one: '1 výsledek nalezen. Klepnutím na označený výsledek jej nahradíte.',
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
      other: '$countString výsledků na této stránce',
      few: '$countString výsledky na této stránce',
      one: '1 výsledek na této stránce',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Nový text bude zapsán přes zakryté místo. Původní text zůstane v souboru obsažen a lze jej nadále najít a kopírovat. Pro definitivní odstranění textu použijte „Začernit“.';

  @override
  String get pdfReplaceInfoTitle => 'Vizuální nahrazení';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Žádný výsledek pro „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Žádný výsledek pro „$query“. Poznámka: stránky $pages nemají textovou vrstvu (sken) — tam nelze hledat.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Stránky $pages nemají textovou vrstvu (sken) a nebyly prohledány.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nNáhrada tím zůstane v dokumentu rozpoznatelná. Přesto nahradit?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Náhrada může být nápadná';

  @override
  String get pdfReplaceReplacementLabel => 'Náhradní text';

  @override
  String get pdfReplaceSearchLabel => 'Hledaný text';

  @override
  String get pdfReplaceSelectHitFirst => 'Nejprve prosím vyberte výsledek.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Vybráno: „$text“ (stránka $pageString';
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
  String get pdfReplaceTitle => 'Nahradit text (vizuálně)';

  @override
  String get pdfSaveSafTooltip => 'Uložit PDF (SAF)';

  @override
  String get pdfSaved => 'PDF uloženo.';

  @override
  String get pdfSearchButton => 'Hledat';

  @override
  String get pdfSearchFailed => 'Vyhledávání se nezdařilo';

  @override
  String pdfSelectedElement(String label) {
    return 'Vybráno: $label';
  }

  @override
  String get pdfShareTooltip => 'Sdílet PDF';

  @override
  String get pdfShared => 'PDF bylo sdíleno.';

  @override
  String get pdfSignature => 'Podpis';

  @override
  String get pdfSizePtLabel => 'Velikost (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Velikost: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Klepněte na stránku …';

  @override
  String get pdfText => 'Text';

  @override
  String get pdfTextColorLabel => 'Barva textu:';

  @override
  String get pdfToolsCompress => 'Komprimovat PDF';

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

    return 'Výsledek ($resultBytesString bajtů) není menší než originál ($originalBytesString bajtů). Nic nebylo exportováno — originál zůstává lepším souborem.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Znovu zakódovat stránky jako obrázky — poctivě s porovnáním velikostí';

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

    return 'Komprimováno: $originalBytesString → $resultBytesString bajtů.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Vložit podpis';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Umístit uložený nebo nový podpis volně na stránku (nejde o kvalifikovaný podpis)';

  @override
  String get pdfToolsHowBody =>
      'Stránky se v zařízení zpracovávají jako obrázky. Výsledkem je nové PDF bez textové vrstvy (stránky nelze prohledávat) a bez metadat originálu. Originál zůstane vždy beze změny.';

  @override
  String get pdfToolsHowTitle => 'Takto pracují nástroje';

  @override
  String get pdfToolsMerge => 'Sloučit PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Několik PDF ve zvoleném pořadí do jednoho PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sloučeno: $countString PDF → vytvořen nový soubor.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Umísťovat text, razítka a obrázky, spravovat stránky — textová vrstva zůstane zachována';

  @override
  String get pdfToolsProcessing =>
      'Zpracovává se — velká PDF potřebují chvíli.';

  @override
  String get pdfToolsRedact => 'Skutečně začernit (redakce)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Oblasti se odstraňují jako pixely — ne pouze přemalováním';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Podpisy jednou nakreslit a používat libovolně často';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Vyberte prosím alespoň 2 PDF.';

  @override
  String get pdfToolsTitle => 'Nástroje PDF';

  @override
  String get pdfUnlock => 'Odemknout';

  @override
  String get redactApply => 'Použít';

  @override
  String get redactApplyExport => 'Začernit a exportovat jako nové PDF';

  @override
  String get redactConfirmLabel => 'Začernit';

  @override
  String get redactConfirmMessage =>
      'Označené oblasti budou na rastrové kopii stránky trvale začerněny jako pixely. Výsledkem je nové PDF bez textové vrstvy; originál zůstane beze změny. Před předáním výsledek zkontrolujte.';

  @override
  String get redactConfirmTitle => 'Skutečně začernit?';

  @override
  String get redactDeleteProfileTooltip => 'Smazat profil';

  @override
  String get redactDragHint => 'Vytáhněte oblasti prstem nebo myší:';

  @override
  String get redactFailed => 'Začernění se nezdařilo';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblastmi',
      few: '$countString oblastmi',
      one: '1 oblastí',
    );
    return 'Aktuální oblasti na této stránce budou nahrazeny $_temp0 profilu. Profily jsou nezávislé na stránce (relativní souřadnice): na stránkách jiného formátu leží oblasti relativně stejně, ale mohou zakrývat jiný obsah — před začerněním označení zkontrolujte.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Použít profil „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name“ je poškozen';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil se nepodařilo smazat';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Skutečně smazat profil „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Smazat profil?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name“ nemá žádné oblasti.';
  }

  @override
  String get redactProfileNameLabel =>
      'Název profilu (např. kopie dokladu totožnosti)';

  @override
  String get redactProfileSaveFailed => 'Profil se nepodařilo uložit';

  @override
  String get redactProfileSaveTitle => 'Uložit profil';

  @override
  String redactProfileSaved(String name) {
    return 'Profil „$name“ uložen.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profily se nepodařilo načíst';

  @override
  String get redactProfilesNote =>
      'Profily jsou nezávislé na stránce (relativní souřadnice). Použití nahradí oblasti aktuálně zvolené stránky — vždy až po potvrzení.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblastí',
      few: '$countString oblasti',
      one: '1 oblast',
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

    return 'Oblast $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Označení oblasti $indexString';
  }

  @override
  String get redactRemoveRegion => 'Odstranit oblast';

  @override
  String get redactSaveRegionsAsProfile => 'Uložit oblasti jako profil';

  @override
  String get redactSavedProfiles => 'Uložené profily';

  @override
  String get redactTitle => 'Skutečně začernit';

  @override
  String get redactVerifyButton => 'Zkontrolovat začernění (kontrolní test)';

  @override
  String get redactVerifyCoveredTitle => 'Pojmy zakryté v originálu:';

  @override
  String get redactVerifyFailed => 'Kontrolní test se nezdařil';

  @override
  String get redactVerifyImportant =>
      'Důležité: test kontroluje textovou vrstvu. Co by na samotném obrázku zůstalo čitelné, vidět nemůže — před předáním porovnejte seznam pojmů výše s obrázkem výsledku.';

  @override
  String get redactVerifyNoText =>
      'Pod začerněnými oblastmi nebyl žádný čitelný text (např. sken bez textové vrstvy) — textový test nemohl zkontrolovat žádné pojmy. Obrázek výsledku zkontrolujte sami.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Zakryto pouze částečně — zkontrolujte prosím v obrázku výsledku: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Všechny zakryté pojmy již ve výsledku nelze najít.';

  @override
  String get redactVerifyRasterNote =>
      'Výsledek je rastrový obrázek bez textové vrstvy — pojmy tam nelze prohledávat ani kopírovat.';

  @override
  String get redactVerifyTitle => 'Kontrolní test začernění';

  @override
  String redactVerifyWarning(String terms) {
    return 'Varování: tyto pojmy byly ve výsledku ještě nalezeny: $terms';
  }

  @override
  String get redactWhyBody =>
      'Jednoduché přemalování nechá text v PDF — zůstane kopírovatelný. Zde se stránka vykreslí jako obrázek a oblasti se nahradí jako pixely. Cena: výsledkem je obrázkové PDF bez textové vrstvy, které nelze prohledávat. Originál zůstane vždy beze změny.';

  @override
  String get redactWhyTitle => 'Proč rastrové začernění?';

  @override
  String get reminderAddButton => 'Přidat připomínku';

  @override
  String get reminderAnchorContractEnd => 'Konec smlouvy';

  @override
  String get reminderAnchorFieldLabel => 'Referenční bod';

  @override
  String get reminderAnchorNoticeDay => 'Den výpovědi';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset před: $anchor → chybí kotevní datum';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset předem → připomínka dne $date';
  }

  @override
  String get reminderValueFieldLabel => 'Hodnota';

  @override
  String get reminderWholeNumberError => 'Zadejte prosím celé číslo od 1.';

  @override
  String get roomsAdd => 'Místnost';

  @override
  String get roomsAddDefect => 'Přidat vadu';

  @override
  String get roomsAddTitle => 'Přidat místnost';

  @override
  String get roomsConditionDefect => 'Vady';

  @override
  String get roomsConditionHeader => 'Stav';

  @override
  String roomsConditionLine(String condition) {
    return 'Stav: $condition';
  }

  @override
  String get roomsConditionOk => 'v pořádku';

  @override
  String get roomsConditionOpen => 'otevřený';

  @override
  String get roomsConditionUninspected => 'nekontrolováno';

  @override
  String get roomsDefectCostHelper =>
      'Pro vyúčtování kauce při vystěhování; prázdné = nevyčísleno.';

  @override
  String get roomsDefectCostInvalid => 'Neplatná částka (např. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Náklady na opravu (volitelné)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Vada „$title“ bude smazána se všemi fotografiemi.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Smazat vadu?';

  @override
  String get roomsDefectDeleteTooltip => 'Smazat vadu';

  @override
  String get roomsDefectDescLabel => 'Popis';

  @override
  String get roomsDefectEditTitle => 'Upravit vadu';

  @override
  String get roomsDefectTitleLabel => 'Označení *';

  @override
  String get roomsDefectsHeader => 'Vady';

  @override
  String get roomsDeleteRoom => 'Smazat místnost';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Místnost „$name“ bude smazána se všemi vadami a fotografiemi.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Smazat místnost?';

  @override
  String get roomsEmpty => 'Nejsou k dispozici žádné místnosti.';

  @override
  String get roomsNameLabel => 'Název místnosti';

  @override
  String get roomsNoDefects => 'V této místnosti nejsou žádné vady.';

  @override
  String get roomsNotFound => 'Místnost nebyla nalezena.';

  @override
  String get roomsPhotoImportFailed => 'Fotografii se nepodařilo importovat';

  @override
  String get roomsPhotosLoadFailed => 'Fotografie se nepodařilo načíst';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Náklady na opravu: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Náklady na opravu: nevyčísleny';

  @override
  String get roomsRoom => 'Místnost';

  @override
  String get roomsTitle => 'Místnosti a vady';

  @override
  String get save => 'Uložit';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Tato krabice nebyla nalezena (krabice $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Cizí QR kód (nebude proveden):\n$code';
  }

  @override
  String get scanHint =>
      'Podržte štítek krabice v rámečku — krabice se otevře přímo. Funguje zcela offline.';

  @override
  String get scanTitle => 'Skenovat QR kód';

  @override
  String get scanTorchTooltip => 'Svítilna';

  @override
  String get search => 'Hledat';

  @override
  String get searchBoxGone => 'Krabice již neexistuje.';

  @override
  String get searchBoxItems => 'Obsah krabic';

  @override
  String get searchBoxes => 'Krabice';

  @override
  String get searchChecklist => 'Kontrolní seznam';

  @override
  String get searchDocuments => 'Dokumenty';

  @override
  String get searchEmptyPrompt =>
      'Zadejte hledaný výraz pro prohledání všech modulů.';

  @override
  String get searchEntryGone => 'Položka již neexistuje.';

  @override
  String get searchFieldLabel => 'Hledat';

  @override
  String get searchHandovers => 'Předání';

  @override
  String get searchHintExample =>
      'např. kuchyňský robot, nájemní smlouva, přihlášení adresy …';

  @override
  String get searchLedger => 'Zápisy';

  @override
  String get searchLocalNote =>
      'Vyhledávání probíhá výhradně v tomto zařízení (index FTS5). Žádná data se neodesílají.';

  @override
  String get searchNoDetailPage =>
      'Pro tento výsledek neexistuje stránka s podrobnostmi.';

  @override
  String searchNoResults(String query) {
    return 'Žádné výsledky pro „$query“.';
  }

  @override
  String get searchOther => 'Ostatní';

  @override
  String get searchSubscriptions => 'Předplatná a smlouvy';

  @override
  String get searchTaskGone => 'Úkol již neexistuje.';

  @override
  String get searchTemplateDrafts => 'Koncepty šablon';

  @override
  String get seedItemBroadcastFee => 'Přehlásit rozhlasový poplatek';

  @override
  String get seedItemCarInsurance =>
      'Přehlásit auto (pokud ho máte), změnit adresu u pojištění';

  @override
  String get seedItemDefrostFridge =>
      'Odmrazit lednici, spotřebovat mražené potraviny';

  @override
  String get seedItemDepositReturn => 'Sledovat vrácení kauce za starý byt';

  @override
  String get seedItemDepositReturnDesc =>
      'Zdokumentovat v evidenci kauce u předání.';

  @override
  String get seedItemHandoverProtocol =>
      'Předávací protokol starého a nového bytu s fotografiemi a podpisem';

  @override
  String get seedItemInternet =>
      'Přehlásit internet/telefon nebo uzavřít novou smlouvu';

  @override
  String get seedItemKeyHandoverDates =>
      'Dohodnout termíny předání klíčů starého/nového bytu';

  @override
  String get seedItemLeaseSigned =>
      'Nájemní smlouva na nový byt podepsána, kauce vyjasněna';

  @override
  String get seedItemMailForwarding =>
      'Zřídit u pošty žádost o přeposílání pošty';

  @override
  String get seedItemMeterPhotos =>
      'Vyfotografovat stavy měřičů ve starém bytě';

  @override
  String get seedItemMeterPhotosDesc =>
      'Nejlépe zaznamenat přímo v modulu Předání.';

  @override
  String get seedItemMovers =>
      'Objednat stěhovací firmu/dopravu nebo zorganizovat pomocníky';

  @override
  String get seedItemMovingDay =>
      'Den stěhování: počítat krabice, skenovat QR při nakládání/vykládání';

  @override
  String get seedItemNamePlates =>
      'Jmenovky na zvonek/schránku, zkontrolovat byt, zda nemá vady';

  @override
  String get seedItemNotifyAddress =>
      'Informovat zaměstnavatele, zdravotní pojišťovnu a banku o nové adrese';

  @override
  String get seedItemPackingSupplies =>
      'Pořídit krabice, balicí materiál a štítky; protřídit věci';

  @override
  String get seedItemRegistration => 'Přihlášení adresy na občanském úřadě';

  @override
  String get seedItemRegistrationDesc =>
      'Obvyklá lhůta: 14 dní po nastěhování — ověřte prosím místně.';

  @override
  String get seedItemStandingOrders =>
      'Zkontrolovat trvalé příkazy a předplatná z hlediska nové adresy/nákladů';

  @override
  String get seedItemTerminateOld => 'Vypovědět starý byt v řádné lhůtě';

  @override
  String get seedItemTerminateOldDesc =>
      'Zkontrolovat lhůtu ve vlastní nájemní smlouvě.';

  @override
  String get seedItemUnpackInventory =>
      'Všechny krabice vybaleny? Exportovat inventář pro pojištění domácnosti';

  @override
  String get seedItemUtilities =>
      'Elektřina/plyn: odhlásit staré, přihlásit nové';

  @override
  String get seedItemUtilitiesDesc =>
      'Poznamenat stavy měřičů v den předání (modul Předání).';

  @override
  String get seedKeyTypeBasement => 'Sklep';

  @override
  String get seedKeyTypeFlat => 'Byt';

  @override
  String get seedKeyTypeFrontDoor => 'Domovní dveře';

  @override
  String get seedKeyTypeGarage => 'Garáž';

  @override
  String get seedKeyTypeMailbox => 'Poštovní schránka';

  @override
  String get seedKeyTypeOther => 'Ostatní';

  @override
  String get seedRoomBalcony => 'Balkon/terasa';

  @override
  String get seedRoomBasement => 'Sklep';

  @override
  String get seedRoomBathroom => 'Koupelna';

  @override
  String get seedRoomBedroom => 'Ložnice';

  @override
  String get seedRoomGarage => 'Garáž/parkovací místo';

  @override
  String get seedRoomHallway => 'Chodba';

  @override
  String get seedRoomKidsRoom => 'Dětský pokoj';

  @override
  String get seedRoomKitchen => 'Kuchyň';

  @override
  String get seedRoomLivingRoom => 'Obývací pokoj';

  @override
  String get seedRoomOffice => 'Pracovna';

  @override
  String get seedRoomStorage => 'Komora';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Nastavení';

  @override
  String get settingsBackupReminderSubtitle =>
      'Upozornění, pokud záloha nebyla nikdy vytvořena nebo je starší než 30 dní.';

  @override
  String get settingsBackupReminderTitle =>
      'Připomínka zálohy na úvodní obrazovce';

  @override
  String get settingsBrowserOpenFailed =>
      'Prohlížeč se nepodařilo otevřít — adresu výše prosím otevřete ručně.';

  @override
  String get settingsCheckUpdates => 'Vyhledat aktualizace';

  @override
  String get settingsCopyDiagnostics => 'Kopírovat diagnostické informace';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Zkopíruje verzi aplikace a informace o zařízení do schránky. Nic se automaticky neodesílá.';

  @override
  String get settingsDiagnosticsCopied => 'Diagnostické informace zkopírovány.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVerze schématu: $schemaString\nPlatforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Zcela blokuje kontrolu aktualizací: nedochází k žádnému přístupu k internetu — ani při „Vyhledat aktualizace“.';

  @override
  String get settingsForceOfflineTitle => 'Vynutit offline režim';

  @override
  String get settingsInstalledVersion => 'Nainstalovaná verze';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageHint =>
      'Jazyk rozhraní aplikace. „Jazyk systému“ převezme jazyk vašeho zařízení, pokud je podporován, jinak angličtinu.';

  @override
  String get settingsLanguageSystem => 'Jazyk systému';

  @override
  String get settingsOpenReleasePage => 'Otevřít stránku vydání';

  @override
  String get settingsReminderLeadEmpty =>
      'Zadejte prosím alespoň jeden platný předstih.';

  @override
  String get settingsReminderLeadHelper =>
      'Např. „14,3“ = 14 a 3 dny před lhůtou. Používají se nepřesné alarmy (žádný přesný budík), připomínky přicházejí kolem 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Zadejte prosím pouze celá čísla oddělená čárkami — neuloženo.';

  @override
  String get settingsReminderLeadLabel =>
      'Předstih připomínky (dny, oddělené čárkami)';

  @override
  String get settingsReminderLeadSaved => 'Předstih uložen.';

  @override
  String get settingsSectionAppearance => 'Vzhled';

  @override
  String get settingsSectionDiagnostics => 'Diagnostika';

  @override
  String get settingsSectionPhotos => 'Fotografie';

  @override
  String get settingsSectionReminders => 'Připomínky';

  @override
  String get settingsSectionUpdates => 'Aktualizace';

  @override
  String get settingsStripExifSubtitle =>
      'Odstraňuje mimo jiné polohy GPS z importovaných fotografií. Lze změnit pro každou fotografii v dialogu importu.';

  @override
  String get settingsStripExifTitle =>
      'Odstraňovat data EXIF při importu (výchozí)';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsThemeLight => 'Světlý';

  @override
  String get settingsThemeSystem => 'Výchozí nastavení systému';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Je k dispozici verze $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Je k dispozici verze $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Kontrola aktualizací je blokována vynuceným offline režimem.';

  @override
  String get settingsUpdateCheckFailed =>
      'Kontrola momentálně není možná (žádná síť nebo server není dostupný) — aplikace offline normálně funguje dál.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikace pracuje zcela offline. Pouze kontrola aktualizací používá internet: stáhne malý soubor s verzí a porovná verzi — z vašeho zařízení se neodesílají žádná data. Aktualizace si stahujete sami ze stránky vydání; aplikace nic sama neinstaluje.';

  @override
  String get settingsUpdateUpToDate => 'Máte nejnovější verzi.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Přesto podepsat';

  @override
  String get signBackToCheck => 'Zpět ke kontrole';

  @override
  String get signBothRequired =>
      'Jsou potřeba oba podpisy (podepište prosím skutečně, nestačí jen klepnout).';

  @override
  String get signChooseTitle => 'Vybrat podpis';

  @override
  String get signClearSignature => 'Vymazat podpis';

  @override
  String get signConfirmMessage =>
      'Po podepsání bude protokol uzamčen a již jej nelze měnit. Hashový řetězec bude zmrazen. Opravy jsou poté možné pouze jako nová verze.';

  @override
  String get signConfirmTitle => 'Podepsat předání?';

  @override
  String signCreatedOn(String date) {
    return 'Vytvořeno dne $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Podpis „$name“ bude smazán spolu se svými soubory. Již vytvořená PDF zůstanou beze změny.';
  }

  @override
  String get signDeleteTitle => 'Smazat podpis?';

  @override
  String get signDeleteTooltip => 'Smazat podpis';

  @override
  String get signDeleted => 'Podpis smazán.';

  @override
  String get signDisclaimerShort =>
      'Podpisy jsou jednoduché elektronické podpisy, nikoli kvalifikovaný elektronický podpis podle eIDAS. Hashový řetězec činí dodatečné změny rozpoznatelnými.';

  @override
  String get signDisclaimerTime =>
      'Poznámka: časové údaje pocházejí z hodin zařízení a nejsou zabezpečeny proti padělání. Podpisy nejsou kvalifikovaným elektronickým podpisem podle eIDAS.';

  @override
  String get signDrawNew => 'Nakreslit nový';

  @override
  String get signDrawNewEllipsis => 'Nakreslit nový …';

  @override
  String get signDrawTitle => 'Nakreslit podpis';

  @override
  String get signEmptyOrTooShort => 'Podpis je prázdný nebo příliš krátký.';

  @override
  String get signEmptyText =>
      'Zatím není uložen žádný podpis.\nNakreslete podpis a používejte jej libovolně často k vkládání do PDF.';

  @override
  String get signFileMissing => 'Soubor chybí!';

  @override
  String get signImageNote =>
      'Podpis se vkládá jako obrázek. Nejde o digitální (kryptografický) podpis.';

  @override
  String get signIncompleteText =>
      'Tyto body zatím chybí. Můžete se nyní vrátit ke kontrole, nebo vědomě přesto podepsat.';

  @override
  String get signIncompleteTitle => 'Protokol je zatím neúplný';

  @override
  String get signInfoBody =>
      'Jednou nakreslit, libovolně často umísťovat na stránky PDF. Ukládá se pouze kresba tahů (průhledná) — nejde o kvalifikovaný elektronický podpis podle eIDAS.';

  @override
  String get signInfoTitle => 'K čemu jsou uložené podpisy?';

  @override
  String get signIntro =>
      'Obě strany podepisují přímo na zařízení. Poté bude vypočítán hashový řetězec a předání bude uzamčeno.';

  @override
  String signLandlordSignature(String name) {
    return 'Podpis pronajímatele ($name)';
  }

  @override
  String get signNameHint => 'např. Mé jméno';

  @override
  String get signNameLabel => 'Název podpisu';

  @override
  String get signNameRequired => 'Zadejte prosím jméno pro podpis.';

  @override
  String get signNavSubtitleSigned => 'Zkontrolovat podpisy a hashový řetězec';

  @override
  String get signNavSubtitleUnsigned =>
      'Nájemce a pronajímatel podepíší, hashový řetězec se zmrazí';

  @override
  String get signNoneYetLong =>
      'Zatím žádný uložený podpis — nejprve jej vytvořte v části „Uložené podpisy“.';

  @override
  String get signNoneYetShort =>
      'Zatím není uložen žádný podpis — nejprve jej vytvořte.';

  @override
  String get signNowButton => 'Nyní podepsat a uzamknout';

  @override
  String get signPadLabel => 'Podpis';

  @override
  String get signPlaceTitle => 'Umístit podpis';

  @override
  String get signRenderFailed => 'Podpis se nepodařilo vykreslit.';

  @override
  String get signSaved => 'Podpis uložen.';

  @override
  String get signSavedFile => 'Podpis uložen (soubor SVG)';

  @override
  String get signSavedTitle => 'Uložené podpisy';

  @override
  String get signSignedSubtitle => 'Toto předání je uzamčeno.';

  @override
  String get signSignedTitle => 'Podepsáno';

  @override
  String get signSigningButton => 'Podepisuje se …';

  @override
  String get signSuccess => 'Předání podepsáno a uzamčeno.';

  @override
  String signTenantSignature(String name) {
    return 'Podpis nájemce ($name)';
  }

  @override
  String get signTitle => 'Podepsat';

  @override
  String get signUndoStroke => 'Vrátit poslední tah';

  @override
  String get signViewTitle => 'Zobrazit podpisy';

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
      other: '$charsString znaků',
      few: '$charsString znaky',
      one: '1 znak',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString slov',
      few: '$wordsString slova',
      one: '1 slovo',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString řádků',
      few: '$linesString řádky',
      one: '1 řádek',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 znaků';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ bude definitivně smazán.';
  }

  @override
  String get storageDeleteExportTitle => 'Smazat export?';

  @override
  String get storageDeleteExportTooltip => 'Smazat export';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ bude definitivně smazán. Tuto akci nelze vrátit zpět.';
  }

  @override
  String get storageDeleteFileTitle => 'Smazat soubor?';

  @override
  String get storageDeleteFileTooltip => 'Smazat soubor';

  @override
  String get storageEmptyReport => 'Není k dispozici žádná zpráva.';

  @override
  String get storageExportsSection => 'Exporty';

  @override
  String get storageHealthSubtitle =>
      'Rozšířená kontrola: databáze, vyhledávací index, soubory, hashové řetězce, oprávnění, stav aktualizací a offline režimu. Čistě čtecí; opravy pouze na výslovnou akci.';

  @override
  String get storageIntegrityError => 'Integrita databáze: CHYBA';

  @override
  String get storageIntegrityNote =>
      'Zkontrolováno pomocí PRAGMA integrity_check. Při chybách prosím obnovte zálohu z nepoškozeného souboru.';

  @override
  String get storageIntegrityOk => 'Integrita databáze: v pořádku';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mediálních souborů',
      few: '$countString mediální soubory',
      one: '1 mediální soubor',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Neexistují žádné exportní soubory.';

  @override
  String get storageNoOrphans => 'Nebyli nalezeni žádní sirotci.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString souborů bez odkazu',
      few: '$countString soubory bez odkazu',
      one: '1 soubor bez odkazu',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Tyto soubory již žádný záznam nepoužívá. Smazání je definitivní.';

  @override
  String get storageOrphansSection => 'Mediální soubory bez odkazu (sirotci)';

  @override
  String get storageTitle => 'Úložiště a integrita';

  @override
  String storageTotalSize(String size) {
    return 'Celková velikost: $size';
  }

  @override
  String get subAddTitle => 'Přidat předplatné';

  @override
  String get subAmountLabel => 'Částka';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/měsíc)';
  }

  @override
  String get subBillingLabel => 'Vyúčtování';

  @override
  String subCancelBySuffix(String date) {
    return '\nVypovědět do: $date';
  }

  @override
  String get subCycleHalfyearly => 'pololetně';

  @override
  String get subCycleMonthly => 'měsíčně';

  @override
  String get subCycleQuarterly => 'čtvrtletně';

  @override
  String get subCycleWeekly => 'týdně';

  @override
  String get subCycleYearly => 'ročně';

  @override
  String get subDeadlinePassedSuffix => ' — lhůta uplynula!';

  @override
  String subDeleteMessage(String title) {
    return 'Předplatné „$title“ bude smazáno.';
  }

  @override
  String get subDeleteTitle => 'Smazat předplatné?';

  @override
  String get subEditTitle => 'Upravit předplatné';

  @override
  String get subEmpty =>
      'Nejsou zaznamenána žádná předplatná ani smlouvy.\nZadejte své běžící smlouvy, abyste měli přehled o měsíčních a ročních nákladech i výpovědních lhůtách.';

  @override
  String get subFab => 'Předplatné';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Předplatné „$title“ bude označeno jako vypovězené a již se nebude započítávat do měsíční zátěže.';
  }

  @override
  String get subMarkCancelledTitle => 'Označit jako vypovězené?';

  @override
  String get subMarkCancelledTooltip => 'Označit jako vypovězené';

  @override
  String get subMonthlyTotalTitle => 'Měsíční zátěž všech předplatných';

  @override
  String get subNextRenewalLabel => 'Další prodloužení / konec smlouvy';

  @override
  String get subNotFound => 'Předplatné nebylo nalezeno.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Výpověď nejpozději dne: $deadline (prodloužení: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Vypovědět do“ = prodloužení minus lhůta.';

  @override
  String subPerYear(String amount) {
    return 'ročně: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Propočet: $monthly měsíčně · $yearly ročně';
  }

  @override
  String get subProviderLabel => 'Poskytovatel';

  @override
  String subRenewalSuffix(String date) {
    return '\nProdloužení: $date';
  }

  @override
  String get subTitle => 'Předplatná a smlouvy';

  @override
  String get termAidCatAll => 'Vše';

  @override
  String get termAidCatBehoerde => 'Úřady a doklady';

  @override
  String get termAidCatGeld => 'Peníze a kauce';

  @override
  String get termAidCatUebergabe => 'Předání';

  @override
  String get termAidCatUmzug => 'Stěhování a logistika';

  @override
  String get termAidCatVertrag => 'Smlouva a výpověď';

  @override
  String get termAidDisclaimer =>
      'Krátká orientace pro každodenní život — nejde o právní poradenství.';

  @override
  String get termAidEntrySubtitle =>
      'Německé odborné pojmy přeložené a stručně vysvětlené';

  @override
  String get termAidExplanationLabel => 'Vysvětlení v němčině';

  @override
  String get termAidGermanLabel => 'Německý pojem';

  @override
  String get termAidIntro =>
      'Německé odborné pojmy týkající se nájmu a stěhování — přeložené a stručně vysvětlené, abyste mohli správně zařadit dopisy, smlouvy a dokumenty.';

  @override
  String get termAidNoResults => 'Nebyl nalezen žádný pojem.';

  @override
  String get termAidSearchHint => 'Hledat pojem …';

  @override
  String get termAidTitle => 'Pomocník s německými pojmy';

  @override
  String tplAddEntry(String label) {
    return '$label: přidat záznam';
  }

  @override
  String get tplAddItem => 'Přidat položku';

  @override
  String get tplAlignCenter => 'Na střed';

  @override
  String get tplAlignLeft => 'Vlevo';

  @override
  String get tplApply => 'Použít';

  @override
  String get tplChangeDesign => 'Změnit design';

  @override
  String get tplChoosePhoto => 'Vybrat fotografii';

  @override
  String get tplContinueToForm => 'Pokračovat k formuláři';

  @override
  String get tplContinueToText => 'Pokračovat k textu';

  @override
  String get tplCreatePdf => 'Vytvořit PDF';

  @override
  String get tplCustomRateHint => 'např. 8,5';

  @override
  String get tplCustomRateLabel => 'Vlastní sazba (v procentech)';

  @override
  String get tplDesignIntro =>
      'Nejprve vyberte design. Později jej můžete se stejnými daty změnit.';

  @override
  String get tplDocumentGone => 'Tento dokument již neexistuje.';

  @override
  String get tplDocumentNotFound => 'Dokument nebyl nalezen';

  @override
  String get tplDocumentTextLabel => 'Text dokumentu (volně upravitelný)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Záznam $numberString';
  }

  @override
  String get tplExport => 'Exportovat';

  @override
  String get tplExportCancelled => 'Export zrušen.';

  @override
  String get tplFillAtLeastOneItem => 'Vyplňte prosím alespoň jednu položku.';

  @override
  String tplFillField(String label) {
    return 'Vyplňte prosím „$label“.';
  }

  @override
  String get tplFullTextNote => 'Do PDF se vždy převezme úplný text.';

  @override
  String get tplItemDescription => 'Popis';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Položka $numberString';
  }

  @override
  String get tplItemQuantity => 'Množství';

  @override
  String get tplItemUnitPrice => 'Jednotková cena';

  @override
  String get tplItems => 'Položky';

  @override
  String get tplPdfSaved => 'PDF uloženo.';

  @override
  String get tplPdfSavedToVault => 'PDF uloženo do trezoru.';

  @override
  String get tplPdfShared => 'PDF bylo sdíleno.';

  @override
  String get tplPhotoTaken => 'Fotografie převzata.';

  @override
  String get tplRemoveEntry => 'Odstranit záznam';

  @override
  String get tplRemoveItem => 'Odstranit položku';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Chybí povinné pole: $label';
  }

  @override
  String get tplReset => 'Resetovat';

  @override
  String get tplSaveToVault => 'Uložit do trezoru';

  @override
  String get tplSaveToVaultAgain => 'Uložit znovu do trezoru';

  @override
  String get tplSavedInVaultBanner => 'Toto PDF je uloženo v trezoru.';

  @override
  String get tplShare => 'Sdílet';

  @override
  String get tplSmallBusinessNote => 'Drobný podnikatel (§ 19 UStG): bez DPH.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Formulář';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Krok $stepString z $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Text';

  @override
  String tplTotalsGross(String gross) {
    return 'Celkem: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Netto $net · DPH $vat';
  }

  @override
  String get tplTypoAccentColor => 'Barva akcentu / záhlaví';

  @override
  String get tplTypoBodyText => 'Běžný text';

  @override
  String get tplTypoBodyWeight => 'Tučnost textu';

  @override
  String get tplTypoCustomColorLabel => 'Vlastní barva (hex, např. 37474F)';

  @override
  String get tplTypoDefault => 'Standard';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — změny se ukládají s konceptem.';
  }

  @override
  String get tplTypoFontFamily => 'Rodina písma';

  @override
  String get tplTypoFontSizeTotal => 'Celková velikost písma';

  @override
  String get tplTypoHeaderAlign => 'Zarovnání záhlaví';

  @override
  String get tplTypoHeadingLetterSpacing => 'Prostrkání nadpisů';

  @override
  String get tplTypoHeadingWeight => 'Tučnost nadpisů';

  @override
  String get tplTypoHeadings => 'Nadpisy';

  @override
  String get tplTypoLineSpacing => 'Řádkování';

  @override
  String get tplTypoOverflowWarning =>
      'Poznámka: zvolená velikost je velmi velká. Dlouhé úseky proto mohou přetéct na další stránky nebo v pevných rozvrženích (postranní panel/záhlaví) přetéct — náhled zobrazuje výsledek beze změny.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Barva textu';

  @override
  String get tplTypography => 'Typografie';

  @override
  String get tplWeightBold => 'Tučné';

  @override
  String get tplWeightLight => 'Lehké';

  @override
  String get tplWeightMedium => 'Střední';

  @override
  String get tplWeightRegular => 'Normální';

  @override
  String get tplWeightThin => 'Tenké';

  @override
  String get unitDays => 'dny';

  @override
  String get unitMonths => 'měsíce';

  @override
  String get unitWeeks => 'týdny';

  @override
  String get vaultCategoryContract => 'Smlouva';

  @override
  String get vaultCategoryIdCopy => 'Doklad totožnosti/kopie';

  @override
  String get vaultCategoryInsurance => 'Pojištění';

  @override
  String get vaultCategoryInvoice => 'Faktura';

  @override
  String get vaultCategoryOther => 'Ostatní';

  @override
  String get vaultCategoryWarranty => 'Záruka';

  @override
  String get vaultCreateImportFile => 'Importovat soubor';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Vložit existující soubor (PDF, obrázek, text …) do trezoru';

  @override
  String get vaultCreateNewTextDoc => 'Nový textový dokument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Psát v editoru — s formátováním, tabulkami a obrázky, kdykoli znovu upravitelné';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · vypovědět do $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · končí $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · připomínka zapnuta';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle => 'Nouzové údaje jako tisknutelné PDF';

  @override
  String get vaultEmptyCategory => 'V této kategorii nejsou žádné dokumenty.';

  @override
  String get vaultEmptyDocuments =>
      'V trezoru zatím nejsou žádné dokumenty.\nDokumenty se importují výběrem souboru a zůstávají v zařízení.';

  @override
  String get vaultFilterAll => 'Vše';

  @override
  String get vaultNotes => 'Poznámky';

  @override
  String get vaultNotificationsNotAllowed =>
      'Oznámení nejsou povolena — lhůta zůstane viditelná v aplikaci, ale nepřijde žádná připomínka.';

  @override
  String get vaultPdfToolsTile => 'Nástroje PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Sloučit, komprimovat, vložit podpis, skutečně začernit';

  @override
  String get vaultSaving => 'Ukládá se …';

  @override
  String get vaultShare => 'Sdílet';

  @override
  String get vaultStatus => 'Stav';

  @override
  String get vaultSubsTileSubtitle => 'Měsíční/roční náklady a výpovědní lhůty';

  @override
  String get vaultTitle => 'Trezor a lhůty';

  @override
  String get vaultTitleRequired => 'Zadejte prosím název';

  @override
  String get vaultUnitLabel => 'Jednotka';

  @override
  String get csvAddColumn => 'Přidat sloupec';

  @override
  String get csvAddRow => 'Přidat řádek';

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

    return 'Buňka $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Odstranit sloupec';

  @override
  String get csvDeleteRow => 'Odstranit řádek';

  @override
  String get csvEditorTitle => 'Editor tabulek';

  @override
  String get csvExportCsv => 'Exportovat jako CSV';

  @override
  String get csvExportPdf => 'Exportovat jako PDF';

  @override
  String get csvFilterHint => 'Filtr (filtrovat řádky)';

  @override
  String get csvFormulaHint =>
      'Poznámka: Obsah začínající znaky =, +, - nebo @ je při exportu neutralizován jako text.';

  @override
  String get csvFormulaWarning =>
      'Některé buňky začínají znaky =, +, - nebo @. Při ukládání a exportu jsou neutralizovány jako text, aby je tabulkové programy nespouštěly jako vzorce.';

  @override
  String get csvFormulaWarningTitle => 'Ochrana před vzorci je aktivní';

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

    return 'Oddělovač: $delimiter · Kódování: $encoding · $rowsString řádků · $colsString sloupců';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Náhled je omezen na prvních $countString řádků.';
  }

  @override
  String get csvSortAsc => 'Seřadit vzestupně';

  @override
  String get csvSortDesc => 'Seřadit sestupně';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabulka má $cellsString buněk — editor podporuje nejvýše $maxString buněk.';
  }

  @override
  String get docEditRaw => 'Upravit surový text';

  @override
  String get docFind => 'Hledat';

  @override
  String get docFindHint => 'Hledaný text';

  @override
  String get docFindNext => 'Další';

  @override
  String get docFindPrevious => 'Předchozí';

  @override
  String get docNoMatches => 'Žádné shody';

  @override
  String get docReplace => 'Nahradit';

  @override
  String get docReplaceAll => 'Nahradit vše';

  @override
  String get docReplaceHint => 'Náhrada';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bylo provedeno $countString nahrazení.';
  }

  @override
  String get docxStructExportDocx => 'Exportovat jako DOCX';

  @override
  String get docxStructExportPdf => 'Exportovat jako PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Nadpis $levelString';
  }

  @override
  String get docxStructHint =>
      'Klepnutím na blok upravíte jeho text. Formátování a obrázky zůstanou zachovány.';

  @override
  String get docxStructListItem => 'Položka seznamu';

  @override
  String get docxStructParagraph => 'Odstavec';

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

    return 'Tabulka ($rowsString řádků, $colsString sloupců)';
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

    return 'Buňka $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Editor struktury';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Dokument má $paragraphsString odstavců — editor struktury podporuje nejvýše $maxString odstavců.';
  }

  @override
  String get errCsvUnclosedQuote => 'Soubor CSV obsahuje neuzavřenou uvozovku.';

  @override
  String get errTextOddUtf16Length =>
      'Textový soubor je poškozený (lichý počet bajtů pro UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Položka v archivu je příliš velká.';

  @override
  String get errZipInvalid => 'Archiv není platný ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Archiv má podezřelý kompresní poměr a byl odmítnut.';

  @override
  String get errZipTooLarge => 'Archiv je celkově příliš velký.';

  @override
  String get errZipTooManyEntries => 'Archiv obsahuje příliš mnoho položek.';

  @override
  String get errZipUnsafeName =>
      'Archiv obsahuje nebezpečný název souboru a byl odmítnut.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kódování: $encoding · Konec řádku: $lineEnding · Verze $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importováno';

  @override
  String get extDocLegacyFormat =>
      'Tento starší formát (.doc/.odt) lze pouze ukládat a sdílet. Chcete-li jej upravit, převeďte jej nejprve do moderního formátu (např. DOCX).';

  @override
  String get extDocLegacyTitle => 'Starší formát — pouze zobrazení';

  @override
  String get extDocOpenEditor =>
      'Otevřít v editoru (kódování zůstane zachováno)';

  @override
  String get extDocProvenanceTitle => 'Původ';

  @override
  String get extDocReadFailed => 'Soubor se nepodařilo přečíst.';

  @override
  String get extDocRedo => 'Znovu';

  @override
  String get extDocSaveBackFailed =>
      'Uložení zpět do originálu se nezdařilo — byla uložena kopie v trezoru.';

  @override
  String get extDocSaveBackNoGrant =>
      'Chybí oprávnění k zápisu do originálu — byla uložena kopie v trezoru.';

  @override
  String get extDocSaveToOriginal => 'Uložit do originálu';

  @override
  String get extDocSavedToOriginal => 'Uloženo do originálu i do trezoru.';

  @override
  String get extDocTooLarge => 'Soubor je příliš velký na otevření.';

  @override
  String get extDocTooLargeForEditor => 'Soubor je příliš velký pro editor.';

  @override
  String get extDocUndo => 'Zpět';

  @override
  String get extDocUnsupported => 'Tento formát lze pouze ukládat a sdílet.';

  @override
  String get extDocVersionLabel => 'Verze';
}
