// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get add => 'Hozzáadás';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' $countString átadásnál nem állnak rendelkezésre komponens-hashek (régi állomány) — ott csak a lánc összeredménye érvényes.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Eltérő komponens(ek): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return '$label átadás ($id): a lánc NEM egyezik.';
  }

  @override
  String get auditChainNone =>
      'Nincsenek aláírt átadások — nincs mit ellenőrizni.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Mind a(z) $totalString aláírt átadás ellenőrizve (a lánc-hash és, ahol van, a komponens-hashek egyeznek).';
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

    return '$okString / $totalString aláírt átadás ellenőrizve, $failuresString eltéréssel/hibával. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString aláírt átadás van, de az ellenőrzés ebben a környezetben nem volt elérhető.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return '$id átadás: az ellenőrzés sikertelen ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Az integritás-ellenőrzést nem sikerült végrehajtani ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Továbbá $countString idegenkulcs-sértés (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'A PRAGMA integrity_check nem adott eredményt.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok\" (szó szerint). PRAGMA foreign_key_check: nincs sértés. Sémaverzió $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Kérlek, állíts vissza egy biztonsági mentést egy ép fájlból.';

  @override
  String auditDbViolations(String violations) {
    return 'A PRAGMA integrity_check ezt jelentette: $violations';
  }

  @override
  String get auditFilesClean => 'Nincsenek árva és nincsenek hiányzó fájlok.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString adatbázisbejegyzés fájl nélkül (hiányzik): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString árva fájl adatbázisbejegyzés nélkül. ';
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

    return '$onDiskString fájl a médiamappában, $referencedString hivatkozott útvonal, $thumbnailsString bélyegkép (származtatott, saját hivatkozás nélkül). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString indexsor olyan rekordokra hivatkozik, amelyek már nem léteznek (elavult keresési találatok lehetségesek).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Az FTS5 „integrity-check\" parancsa hibát jelentett.';

  @override
  String get auditFtsIntegrityOk =>
      'Az FTS5 „integrity-check\" parancsa sikeresen lefutott (a belső indexstruktúra rendben).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Az FTS5 „integrity-check\" parancsát a mellékelt SQLite-verzió nem támogatja — helyette az alábbi hivatkozás-egyeztetés került ellenőrzésre.';

  @override
  String get auditFtsMissing =>
      'Az FTS5 „search_index\" tábla nem létezik — a teljes szöveges keresés a lassabb LIKE-keresésre esik vissza.';

  @override
  String get auditFtsNoDangling =>
      'Egyetlen indexsor sem hivatkozik törölt rekordokra.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Indexsorok: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Minden tárolt hash-sel rendelkező fájl ($totalString) ellenőrizve lett (mintavételi rövidítésre nem volt szükség).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fájl NEM egyezik a tárolt hash-sel, vagy hiányzik: $list';
  }

  @override
  String get auditHashesNone =>
      'Nincsenek tárolt SHA-256 hash-sel rendelkező fájlok — nincs mit ellenőrizni.';

  @override
  String get auditHashesOkSuffix => 'Minden ellenőrzött hash egyezik.';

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

    return '$checkedString fájlból álló minta (a tárolt hash-sel rendelkező $totalString fájlból; teljesítményokokból $limitString értékre korlátozva, útvonal-sorrendben választva — a további $restString fájl nem volt része a mintának).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      'Az „Offline mód kényszerítése\" BE van kapcsolva: a frissítés ellenőrzése teljesen le van tiltva, semmilyen internet-hozzáférés nem történik.';

  @override
  String get auditOfflineNotForced =>
      'Az „Offline mód kényszerítése\" KI van kapcsolva: az alkalmazás egyetlen hálózati használata az opcionális frissítés-ellenőrzés marad; minden funkció offline működik.';

  @override
  String get auditPermBootPurpose =>
      'Emlékeztetők újratervezése a készülék újraindítása után.';

  @override
  String get auditPermCameraPurpose =>
      'QR-beolvasás és fotók az alkalmazásban.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString engedély van deklarálva a manifestben. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Csak a frissítés ellenőrzéséhez (kis verziófájl).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Futás közben egyenként nem ellenőrizhető (nincs meglévő mechanizmus) — csak deklarálva.';

  @override
  String get auditPermNotificationsPurpose => 'Helyi emlékeztetők határidőkre.';

  @override
  String get auditPermRuntimeDenied => 'Futásidejű állapot: NEM engedélyezett.';

  @override
  String get auditPermRuntimeGranted => 'Futásidejű állapot: engedélyezett.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'A futásidejű állapot itt nem kérdezhető le.';

  @override
  String get auditPermRuntimeUnknown =>
      'A futásidejű állapot nem állapítható meg.';

  @override
  String get auditPermVibratePurpose => 'Rezgés értesítéseknél.';

  @override
  String get auditReasonHashDiffers => 'A hash eltér';

  @override
  String get auditReasonMissing => 'A fájl hiányzik';

  @override
  String get auditReasonUnreadable => 'nem olvasható';

  @override
  String get auditSourceDefectPhoto => 'Hibafotó';

  @override
  String get auditSourceMeterPhoto => 'Mérőóra-fotó';

  @override
  String get auditSourceMoveCasePhoto => 'Visszaküldési/kárfotó';

  @override
  String get auditSourceSignature => 'Tárolt aláírás (SVG)';

  @override
  String get auditSourceVaultDocument => 'Széf-dokumentum';

  @override
  String get auditTitleDbIntegrity => 'Adatbázis-integritás';

  @override
  String get auditTitleFileHashes => 'Fájl-hashek (SHA-256)';

  @override
  String get auditTitleFiles => 'Fájlegyeztetés';

  @override
  String get auditTitleFts => 'Keresőindex (FTS5)';

  @override
  String get auditTitleHashChain => 'Aláírt átadások hash-lánca';

  @override
  String get auditTitleOfflineMode => 'Offline mód';

  @override
  String get auditTitlePermissions => 'Engedélyek';

  @override
  String get auditTitleUpdateCheck => 'Utolsó frissítés-ellenőrzés';

  @override
  String get auditUpdateNotStored =>
      'Nincs tárolva: az alkalmazás jelenleg nem tárolja tartósan a frissítés-ellenőrzés időpontját és eredményét — az eredmény csak a futó munkamenet alatt látható a beállításokban („Frissítések keresése\"). Egy korábbi időpont ezért őszintén nem jeleníthető meg.';

  @override
  String get backup => 'Biztonsági mentés';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rekord',
      one: '1 rekord',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Kérlek, erősítsd meg lent: elveszett jelszó = elveszett biztonsági mentés.';

  @override
  String get backupContinue => 'Tovább';

  @override
  String get backupContinueWithout => 'Folytatás e nélkül';

  @override
  String get backupCreateFull =>
      'Titkosított teljes biztonsági mentés létrehozása';

  @override
  String get backupCreatePartial =>
      'Titkosított részleges biztonsági mentés létrehozása';

  @override
  String get backupEnterPasswordFirst =>
      'Kérlek, először add meg a biztonsági mentés jelszavát.';

  @override
  String get backupExportCancelled =>
      'A biztonsági mentés az alkalmazás mappájában található (az export megszakadt).';

  @override
  String get backupFailed => 'A biztonsági mentés sikertelen';

  @override
  String get backupFreeSpaceNote =>
      'Kérlek, létrehozás előtt ellenőrizd, hogy a célhelyen elegendő szabad hely van — a szabad hely az alkalmazásból nem kérdezhető le megbízhatóan.';

  @override
  String get backupFromNewerVersion =>
      'Ez a biztonsági mentés az alkalmazás újabb verziójából származik. Kérlek, először frissítsd az alkalmazást — semmi nem változott.';

  @override
  String get backupFullSelectionNote =>
      'Minden terület kiválasztva: teljes biztonsági mentés készül.';

  @override
  String get backupLoadingOverview => 'Állomány beolvasása …';

  @override
  String get backupLossCheckbox =>
      'Tudom: ha elveszítem a jelszót, a biztonsági mentés végleg elveszik.';

  @override
  String get backupNoCloudText =>
      'Az UmzugTresor semmit nem tárol szervereken. A titkosított biztonsági mentés az egyetlen védelem. Jelszó nélkül senki nem tudja megnyitni a mentést — a támogatás sem. Elveszett jelszó = elveszett biztonsági mentés.';

  @override
  String get backupNoCloudTitle => 'Nincs felhőalapú mentés';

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

    return '$area: $recordsString rekord, $mediaString médiafájl ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Adatbázis: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Becsült tárhelyigény a kiválasztáshoz: $size (becslés)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Becsült tárhelyigény a kiválasztáshoz: $size (becslés, felső határ — a részleges mentés általában kisebb)';
  }

  @override
  String get backupOverviewLoadFailed =>
      'Az áttekintést nem sikerült betölteni';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Alkalmazásverzió $appVersion · Adatbázisséma $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'A következő területek lettek átvéve a biztonsági mentésből: $areas. Minden más terület változatlan maradt. Az alkalmazás újraindítása nem szükséges.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Részleges visszaállítás kész';

  @override
  String get backupPartialSelectionNote =>
      'Részleges mentés: csak a kiválasztott területek kerülnek a mentésbe; visszaállításkor minden más terület változatlan marad.';

  @override
  String get backupPasswordLabel => 'Mentési jelszó (min. 10 karakter)';

  @override
  String get backupPasswordRepeatLabel => 'Jelszó megismétlése';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Jelszóerősség: $strengthString / 4';
  }

  @override
  String get backupPasswordsMismatch => 'A jelszavak nem egyeznek.';

  @override
  String get backupPickFile =>
      'Mentési fájl kiválasztása és előnézet megtekintése';

  @override
  String get backupRestoreAborted =>
      'A visszaállítás megszakadt — semmi nem változott.';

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

    return 'Költözések: $movesString, Dokumentumok: $documentsString, Médiafájlok: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'A meglévő adatok nem lettek felülírva.';

  @override
  String get backupRestoreDoneMessage =>
      'Kérlek, zárd be teljesen az alkalmazást, és indítsd újra, hogy a visszaállított adatbázis megnyíljon.';

  @override
  String get backupRestoreDoneTitle => 'Visszaállítás kész';

  @override
  String get backupRestoreFullNote =>
      'A jelenlegi adatok előbb az alkalmazás mappájába kerülnek mentésre, majd a biztonsági mentés felülírja őket. ';

  @override
  String get backupRestoreFullTitle => 'Visszaállítod a biztonsági mentést?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Létrehozva: $createdAt\nAlkalmazásverzió $appVersion, Séma $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Megjegyzés: biztonsági másolat nélkül folytatódik.';

  @override
  String get backupRestoreOperation => 'Visszaállítás';

  @override
  String get backupRestorePartialNote =>
      'Csak a benne lévő területek kerülnek felülírásra; minden más adat változatlan marad. ';

  @override
  String get backupRestorePartialTitle => 'Visszaállítod a részleges mentést?';

  @override
  String get backupRestorePasswordLabel => 'A biztonsági mentés jelszava';

  @override
  String get backupRestoreSafetyOffer =>
      'Előbb felajánljuk a jelenlegi állomány biztonsági mentését.';

  @override
  String get backupRestoreScopeFull => 'Teljes biztonsági mentés';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Terjedelem: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Részleges mentés ($areas)';
  }

  @override
  String get backupRestoreSection => 'Biztonsági mentés visszaállítása';

  @override
  String get backupSafetyCreated =>
      'A jelenlegi állomány biztonsági mentése elkészült az alkalmazás mappájában.';

  @override
  String get backupSafetyPasswordLabel => 'A biztonsági mentés jelszava';

  @override
  String get backupSafetyText =>
      'Visszaállítás előtt a jelenlegi állomány külön teljes mentésként menthető (a fájlnévben „sicherheit“ szerepel). Így a visszaállítás visszavonható.';

  @override
  String get backupSafetyTitle => 'Biztonsági mentés létrehozása?';

  @override
  String get backupSaveAndContinue => 'Mentés és folytatás';

  @override
  String get backupSaved =>
      'Biztonsági mentés elmentve. A fájlt és a jelszót külön, biztonságos helyen tárold.';

  @override
  String get backupSelectAreaRequired =>
      'Kérlek, válassz ki legalább egy területet.';

  @override
  String get backupShared => 'A biztonsági mentés megosztva.';

  @override
  String get backupSignatureNote =>
      'Megjegyzés az aláíráshoz: az alkalmazás maga nem tudja megbízhatóan felismerni, hogy ez a telepítés tesztverzió-e vagy szabályosan aláírt verzió. Ha ez a telepítés még tesztverzió, egy később szabályosan aláírt verzió nem telepíthető egyszerűen fölé — ilyenkor előbb készíts biztonsági mentést, távolítsd el a régi verziót, és állítsd vissza a mentést az új verzióban.';

  @override
  String get backupStep1Overview => '1. lépés: Áttekintés';

  @override
  String get backupStep2Areas => '2. lépés: Területek kiválasztása';

  @override
  String get backupStep3Password => '3. lépés: Jelszó';

  @override
  String get backupStep4Create => '4. lépés: Létrehozás és exportálás';

  @override
  String get backupTitle => 'Biztonsági mentés és visszaállítás';

  @override
  String get backupUnderstood => 'Értem';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Hibás jelszó vagy sérült fájl — semmi nem változott.';

  @override
  String get boxAddItem => 'Tárgy hozzáadása';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tárggyal',
      one: '1 tárggyal',
    );
    return 'A doboz $_temp0 végleg törlésre kerül. A dobozszám nem kerül újra felhasználásra.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Törlöd a(z) $numberString. dobozt?';
  }

  @override
  String get boxDeleteTooltip => 'Doboz törlése';

  @override
  String get boxHistoryEmpty => 'Még nincsenek naplózott állapotváltozások.';

  @override
  String get boxHistoryError => 'Az előzményeket nem sikerült betölteni.';

  @override
  String get boxHistoryLoading => 'Előzmények betöltése …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ eltávolításra kerül a dobozból.';
  }

  @override
  String get boxItemDeleteTitle => 'Törlöd a tárgyat?';

  @override
  String get boxItemDeleteTooltip => 'Tárgy törlése';

  @override
  String boxItemDisassembly(String note) {
    return '\nSzétszerelés: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Szétszerelés (opcionális)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nAjtószélesség: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Ajtószélesség (cm, opcionális)';

  @override
  String get boxItemEditTitle => 'Tárgy szerkesztése';

  @override
  String get boxItemEditTooltip => 'Tárgy szerkesztése';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Becsült érték: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Állapotelőzmények';

  @override
  String get boxItemNameLabel => 'Név *';

  @override
  String get boxItemNotesLabel => 'Megjegyzés';

  @override
  String get boxItemQuantityLabel => 'Mennyiség';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Mennyiség: $quantityString · Állapot: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nLépcsőház/bejárat: $note';
  }

  @override
  String get boxItemStairsLabel => 'Lépcsőház / bejárat (opcionális)';

  @override
  String get boxItemStatusDamaged => 'sérült';

  @override
  String get boxItemStatusMissing => 'hiányzik';

  @override
  String get boxItemStatusPacked => 'becsomagolva';

  @override
  String get boxItemStatusUnpacked => 'kicsomagolva';

  @override
  String get boxItemValueLabel => 'Becsült érték (opcionális)';

  @override
  String get boxItemsEmpty => 'Még nincsenek tárgyak ebben a dobozban.';

  @override
  String get boxItemsTotalLabel => 'Becsült értékek összege';

  @override
  String get boxLabelField => 'Címke';

  @override
  String get boxNotFound => 'A doboz nem található.';

  @override
  String get boxNotesField => 'Megjegyzések';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. doboz';
  }

  @override
  String get boxOpenFirst => 'Azonnal kinyitni';

  @override
  String get boxOpenFirstHint =>
      'Erre a dobozra a célhelyen lesz először szükség (jelvény a dobozlistában).';

  @override
  String get boxRoomField => 'Célhelyiség';

  @override
  String get boxSaveButton => 'Doboz mentése';

  @override
  String get boxSavedMessage => 'Doboz elmentve.';

  @override
  String get boxSectionItems => 'Tárgyak';

  @override
  String get boxSegPacking => 'Csomagolás';

  @override
  String get boxSegSealed => 'Lezárva';

  @override
  String get boxSegTransit => 'Szállítás';

  @override
  String get boxSegUnpacked => 'Kicsomagolva';

  @override
  String get boxStatusHistoryTitle => 'A doboz állapotelőzményei';

  @override
  String get boxStatusPacking => 'csomagolás alatt';

  @override
  String get boxStatusSealed => 'lezárva';

  @override
  String get boxStatusTransit => 'szállítás alatt';

  @override
  String get boxStatusUnpacked => 'kicsomagolva';

  @override
  String boxTargetPrefix(String room) {
    return 'Cél: $room';
  }

  @override
  String get boxTitle => 'Doboz';

  @override
  String get boxesAddLabel => 'Doboz';

  @override
  String get boxesEmpty =>
      'Még nincsenek dobozok. Hozd létre az első dobozt — a szám és a QR-kód automatikusan kiosztásra kerül.';

  @override
  String get boxesNoOpenFirst =>
      'Nincsenek „azonnal kinyitni“ dobozok megjelölve. A jelölés a dobozban állítható be.';

  @override
  String get boxesOnlyOpenFirst => 'Csak az azonnal kinyitandó dobozok';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString / $totalString doboz';
  }

  @override
  String get boxesOpenFirstHint =>
      'A célhelyen először kinyitandó dobozok megjelenítése';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString / $totalString doboz becsomagolva';
  }

  @override
  String get boxesPackingProgressTitle => 'Csomagolási arány célhelyiségenként';

  @override
  String get boxesTitle => 'Dobozok';

  @override
  String get cancel => 'Mégse';

  @override
  String get cancelPkgCreateAction => 'Létrehozás';

  @override
  String get cancelPkgCreateTitle => 'Felmondási csomag létrehozása';

  @override
  String get cancelPkgDeleteMessage =>
      'A csomag a küldési igazolásával együtt törlésre kerül. A szerződés és a felmondási piszkozat megmarad.';

  @override
  String get cancelPkgDeleteTitle => 'Törlöd a felmondási csomagot?';

  @override
  String get cancelPkgDraftDeleted => 'A piszkozat törölve lett';

  @override
  String get cancelPkgEditTitle => 'Felmondási csomag szerkesztése';

  @override
  String get cancelPkgEmpty =>
      'Még nincs felmondási csomag ehhez a szerződéshez.';

  @override
  String get cancelPkgFab => 'Csomag';

  @override
  String cancelPkgForTitle(String title) {
    return 'Ehhez: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'A sablonok területre';

  @override
  String get cancelPkgIntro =>
      'Az alkalmazás nem küld el semmit. A csomag csak a saját felmondás-küldésedet dokumentálja — piszkozat, küldési mód, dátum és küldeményszám egy helyen.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Felmondás: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Küldés: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Küldeményszám: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'A felmondási csomagokat nem sikerült betölteni';

  @override
  String get cancelPkgNewTemplateAction =>
      'Új felmondás létrehozása a sablonok területen';

  @override
  String get cancelPkgNoDraft =>
      'Még nincs felmondási piszkozat. Hozz létre előbb egy felmondást a sablonok területen — a csomag piszkozat nélkül is létrehozható, és később csatolható.';

  @override
  String get cancelPkgNoSendNote =>
      'Az alkalmazás nem küldi el a felmondást — a csomag csak a saját küldésedet dokumentálja.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (másik sablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Küldés dátuma';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' ekkor: $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Küldési mód';

  @override
  String get cancelPkgSentViaNone => 'Még nem elküldve';

  @override
  String get cancelPkgSentViaPersonal => 'Személyesen átadva';

  @override
  String get cancelPkgSentViaPortal => 'Online portál';

  @override
  String get cancelPkgSentViaPost => 'Posta';

  @override
  String get cancelPkgStatusAcknowledged => 'Visszaigazolva';

  @override
  String get cancelPkgStatusCancelled => 'Megszakítva';

  @override
  String get cancelPkgStatusDraft => 'Piszkozat';

  @override
  String get cancelPkgStatusSent => 'Elküldve';

  @override
  String get cancelPkgTemplateLabel => 'Felmondás (sablonpiszkozat)';

  @override
  String get cancelPkgTitle => 'Felmondási csomag';

  @override
  String get cancelPkgTrackingLabel =>
      'Küldeményszám (szabad szöveg, opcionális)';

  @override
  String get cancelPkgWithoutDraft => 'Piszkozat nélkül';

  @override
  String get checklistAddTask => 'Feladat';

  @override
  String get checklistCategoryAdmin => 'Hatóságok és bejelentés';

  @override
  String get checklistCategoryContracts => 'Szerződések';

  @override
  String get checklistCategoryFinance => 'Pénzügyek';

  @override
  String get checklistCategoryHome => 'Lakás és csomagolás';

  @override
  String get checklistCategoryOther => 'Egyéb';

  @override
  String get checklistCustomTaskTitle => 'Saját feladat';

  @override
  String get checklistDisclaimer =>
      'A határidők (pl. lakcímbejelentés) szokásos tájékoztató értékek, és településenként eltérnek — kérlek, ellenőrizd helyben. Nem jogi tanácsadás.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · esedékes: $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nincsenek feladatok.';

  @override
  String get checklistFieldCategory => 'Kategória';

  @override
  String get checklistFieldDescription => 'Leírás';

  @override
  String get checklistFieldOffsetHelper =>
      'pl. -14 = 14 nappal előtte, 7 = utána';

  @override
  String get checklistFieldOffsetLabel => 'Napok a költözés napjához képest';

  @override
  String get checklistFieldTitle => 'Cím *';

  @override
  String get checklistNoMovingDay =>
      'Nincs költözési nap megadva — a határidők dátum nélkül jelennek meg. Add meg a költözés napját a költözésben.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Eltolás: $daysString nap';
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

    return 'Haladás: $doneString / $totalString';
  }

  @override
  String get checklistTitle => 'Ellenőrzőlista';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Hiba';

  @override
  String get commonGenericError =>
      'Ez sajnos nem sikerült. Kérlek, próbáld újra.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation sikertelen.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation sikertelen: $detail';
  }

  @override
  String get commonRetry => 'Újrapróbálás';

  @override
  String get commonShowFullText => 'Teljes szöveg megjelenítése';

  @override
  String get commonShowLess => 'Kevesebb megjelenítése';

  @override
  String commonSomethingWrong(String error) {
    return 'Valami hiba történt.\n$error';
  }

  @override
  String get composeAddPage => 'Oldal hozzáadása';

  @override
  String get composeCreateAndSave => 'PDF létrehozása és mentése a széfbe';

  @override
  String get composeCreateFailed => 'A létrehozás sikertelen';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oldal',
      one: '1 oldal',
    );
    return 'A PDF létrehozva és a széfbe mentve ($_temp0, SHA-256: $hash). A dokumentumlistából a megtekintőben megnyitható.';
  }

  @override
  String get composeDeleteElement => 'Elem törlése';

  @override
  String get composeDeletePage => 'Oldal törlése';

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
      other: '$countString elemmel',
      one: '1 elemmel',
    );
    return 'A(z) $pageString. oldal $_temp0 eltávolításra kerül a kompozícióból.';
  }

  @override
  String get composeDeletePageTitle => 'Törlöd az oldalt?';

  @override
  String get composeEditText => 'Szöveg szerkesztése';

  @override
  String get composeElementsHeading => 'Az oldal elemei (rajzolási sorrend):';

  @override
  String get composeEnterTitle => 'Kérlek, adj meg egy címet.';

  @override
  String get composeExportExtra => 'A létrehozott PDF további exportálása';

  @override
  String get composeExportExtraSaved => 'A PDF további példányban elmentve.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oldalt',
      one: '1 oldalt',
    );
    return 'ebben a formátumban és betűméretben kb. $_temp0 tölt ki';
  }

  @override
  String get composeFormatLabel => 'Formátum:';

  @override
  String get composeFullTextExported =>
      'Mindig a teljes szöveg kerül exportálásra.';

  @override
  String get composeFullTextNote =>
      'Mindig a teljes szöveg kerül átvételre és exportálásra — a mező hosszú szövegnél csak részletet mutat.';

  @override
  String get composeLandscape => 'Fekvő formátum';

  @override
  String get composeMoveUpDraw => 'Feljebb (fölé rajzolás)';

  @override
  String get composeNewPdf => 'Új PDF';

  @override
  String get composeNoElements => 'Még nincsenek elemek — adj hozzá fent.';

  @override
  String get composeOverflowWarning =>
      'Figyelmeztetés: a szövegblokk túlnyúlik az oldal alsó szélén. Az export úgy rajzolja, ahogy megadtad — kérlek, ellenőrizd a pozíciót vagy a méretet.';

  @override
  String get composePageBack => 'Oldal hátra';

  @override
  String get composePageForward => 'Oldal előre';

  @override
  String get composePortrait => 'Álló formátum';

  @override
  String get composeRedo => 'Újra';

  @override
  String get composeTextBlock => 'Szövegblokk';

  @override
  String get composeTextMultilineLabel => 'Szöveg (többsoros is lehet)';

  @override
  String composeTextPreview(String preview) {
    return 'Szöveg: $preview';
  }

  @override
  String get composeTitleInVault => 'Cím a széfben';

  @override
  String get composeToggleVisibility =>
      'Megjelenítés/elrejtés (a rejtett elemek nem kerülnek exportálásra)';

  @override
  String get composeUndo => 'Visszavonás';

  @override
  String get composeWrapNote =>
      'A szöveg a blokkban törik. Mérvadó a PDF-betűtípus tördelése exportáláskor — az előnézet minimálisan eltérhet.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tört sor',
      one: '1 tört sor',
    );
    return 'kb. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Költség rögzítése';

  @override
  String get costsAddItem => 'Tétel hozzáadása';

  @override
  String get costsAddLabel => 'Költségek';

  @override
  String costsBudget(String amount) {
    return 'Költségkeret: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'A költségkeret túllépve ennyivel: $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Különbség: B − A)';
  }

  @override
  String get costsCompareLoading => 'Összehasonlítás betöltése …';

  @override
  String get costsCompareTitle => 'Forgatókönyvek összevetése';

  @override
  String get costsCreate => 'Létrehozás';

  @override
  String get costsCreateScenario => 'Forgatókönyv létrehozása';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'A(z) „$title“ bejegyzés törlésre kerül.';
  }

  @override
  String get costsDeleteEntryTitle => 'Törlöd a bejegyzést?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'A(z) „$name“ forgatókönyv az összes tételével együtt törlésre kerül.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Törlöd a forgatókönyvet?';

  @override
  String get costsDeleteScenarioTooltip => 'Forgatókönyv törlése';

  @override
  String get costsEmpty =>
      'Még nincsenek rögzített költségek. Ide írd be a költözési költségeket — bizonylatfotóval, ha van.';

  @override
  String get costsFieldAmount => 'Összeg (kiadás)';

  @override
  String get costsFieldAmountPlain => 'Összeg';

  @override
  String get costsFieldDate => 'Dátum';

  @override
  String get costsFieldKind => 'Típus';

  @override
  String get costsFieldName => 'Név *';

  @override
  String get costsFieldTitle => 'Megnevezés *';

  @override
  String costsIncome(String amount) {
    return 'Bevételek: $amount';
  }

  @override
  String get costsInvalidAmount => 'Kérlek, adj meg érvényes összeget.';

  @override
  String get costsItemDeleteTooltip => 'Tétel törlése';

  @override
  String get costsItemsError => 'A tételek nem tölthetők be.';

  @override
  String get costsLoading => 'Betöltés …';

  @override
  String get costsNoBudget =>
      'Nincs költségkeret beállítva — adj meg egy költségkeretet a költözésben a haladási sáv megtekintéséhez.';

  @override
  String get costsNoReceipt => 'Nincs bizonylatfotó';

  @override
  String get costsOnlyInA => 'csak A-ban';

  @override
  String get costsOnlyInB => 'csak B-ben';

  @override
  String get costsReceiptButton => 'Bizonylat';

  @override
  String get costsReceiptPresent => 'Van bizonylatfotó';

  @override
  String get costsScenarioA => 'A forgatókönyv';

  @override
  String get costsScenarioAlternative => 'Alternatív forgatókönyv';

  @override
  String get costsScenarioB => 'B forgatókönyv';

  @override
  String get costsScenarioEstimate => 'Költségbecslés';

  @override
  String get costsScenarioInvoice => 'Számla';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString forgatókönyv',
      one: '1 forgatókönyv',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Becslés, számla és alternatívák összehasonlítása';

  @override
  String get costsScenariosTitle => 'Költség-forgatókönyvek';

  @override
  String get costsSumLabel => 'Összeg';

  @override
  String get costsTitle => 'Költségek és költségkeret';

  @override
  String costsTotalExpenses(String amount) {
    return 'Összes kiadás: $amount';
  }

  @override
  String get costsTotalLabel => 'Összesen';

  @override
  String get customRemindersBody =>
      'Helyi értesítések a felmondás napja vagy a szerződés vége előtt. Üres = nincsenek saját emlékeztetők.';

  @override
  String get customRemindersEmpty => 'Nincsenek saját emlékeztetők.';

  @override
  String get customRemindersTitle => 'Saját emlékeztetők';

  @override
  String get dashboardActiveMove => 'Aktív költözés';

  @override
  String get dashboardBackupOld =>
      'Az utolsó biztonsági mentés 30 napnál régebbi';

  @override
  String get dashboardBackupWarning =>
      'Biztonsági mentés nélkül az adataid elvesznek, ha a készüléked elvész. Készíts titkosított .utvault mentést.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Felmondás: $title';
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

    return 'Ellenőrzőlista: $doneString / $totalString kész';
  }

  @override
  String get dashboardLastHandover => 'Utolsó átadás';

  @override
  String dashboardMovingDay(String date) {
    return 'Költözés napja: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Következő határidők';

  @override
  String get dashboardNoActiveMove => 'Nincs aktív költözés';

  @override
  String get dashboardNoActiveMoveHint =>
      'Hozz létre egy költözést a dobozok és az ellenőrzőlista használatához.';

  @override
  String get dashboardNoBackupYet => 'Még nem készült biztonsági mentés';

  @override
  String get dashboardNoDeadlines => 'Nincsenek határidők.';

  @override
  String get dashboardNoHandover => 'Még nem volt átadás';

  @override
  String get dashboardSignedSuffix => ' · aláírva';

  @override
  String get dashboardTagline =>
      'Minden ezen a készüléken — fiók nélkül, hálózat nélkül.';

  @override
  String get dashboardVaultCardText =>
      'A dokumentumokat, az előfizetéseket költség-előrejelzéssel és a vészhelyzeti kártyát a Széf lapon találod.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return '$daysString nap múlva esedékes';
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
      other: 'Határidő lejárt ($daysString napja)',
      one: 'Határidő lejárt (1 napja)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'ma esedékes';

  @override
  String get deadlineTomorrow => 'holnap esedékes';

  @override
  String get defectsFirstRecorded => 'először rögzítve';

  @override
  String get defectsHeader => 'Hibák időbeli alakulása';

  @override
  String get defectsNoPhotos => 'Nincsenek fotók';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rögzítés',
      one: '1 rögzítés',
    );
    return '$_temp0, először: $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotó $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Helyiség állapota: $condition · Súlyosság: $severity';
  }

  @override
  String get defectsRoomConditionsHeader =>
      'Helyiségállapotok időbeli alakulása';

  @override
  String get defectsSeverityMajor => 'jelentős';

  @override
  String get defectsSeverityMinor => 'csekély';

  @override
  String get defectsTimelineEmpty => 'Nincsenek hibák e lakás átadásainál.';

  @override
  String get defectsTimelineTitle => 'Hibák idővonala';

  @override
  String get delete => 'Törlés';

  @override
  String get depositAdd => 'Kaució';

  @override
  String get depositAmountLabel => 'Kaució összege *';

  @override
  String get depositCreateTitle => 'Kaució létrehozása';

  @override
  String get depositDeadlineKindReturn => 'Kaució visszafizetése';

  @override
  String get depositDeadlineKindUtilities => 'Mellékköltség-elszámolás';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Az itt megadott határidők tőled származnak. Az alkalmazás csak emlékeztet rájuk — nem vizsgál jogi helyzetet, és nem nyújt jogi tanácsadást.';

  @override
  String get depositDeadlinesOwnTitle => 'A határidők saját megadások';

  @override
  String depositDeleteMessage(String amount) {
    return 'A(z) $amount összegű kaucióbejegyzés a dokumentum-hivatkozásaival együtt törlésre kerül. Maguk a hivatkozott dokumentumok a széfben maradnak.';
  }

  @override
  String get depositDeleteTitle => 'Törlöd a kauciót?';

  @override
  String get depositDeleted => 'Kaució törölve.';

  @override
  String get depositEditTitle => 'Kaució szerkesztése';

  @override
  String get depositEmpty =>
      'Még nincs rögzített kaució.\nAdd meg az összeget, a fizetési állapotot és a saját határidőidet — az alkalmazás emlékeztet rájuk.';

  @override
  String depositHandoverLine(String address) {
    return 'Átadás: $address';
  }

  @override
  String get depositHint =>
      'Megjegyzés: a határidők a te saját megadásaid. Az alkalmazás csak emlékeztet rájuk, és nem nyújt jogi tanácsadást.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Csatolt dokumentumok: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Csatolt széf-dokumentumok';

  @override
  String get depositMemoTitle => 'Kaució emlékeztető tétel';

  @override
  String get depositNextDeadline => 'Következő határidő';

  @override
  String get depositNoVaultDocs =>
      'Nincsenek dokumentumok a széfben. Hozd létre például előbb a kauciós nyugtát a széfben.';

  @override
  String get depositNotSet => 'nincs beállítva';

  @override
  String get depositNotesLabel => 'Megjegyzések';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString napja lejárt',
      one: '1 napja lejárt',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Befizetett összeg (opcionális)';

  @override
  String depositPaymentLine(String status) {
    return 'Fizetés: $status';
  }

  @override
  String get depositPaymentOpen => 'nyitott';

  @override
  String get depositPaymentPaid => 'teljesen befizetve';

  @override
  String get depositPaymentPartial => 'részben befizetve';

  @override
  String get depositPaymentStatusLabel => 'Fizetési állapot';

  @override
  String get depositRemoveDeadline => 'Határidő eltávolítása';

  @override
  String get depositReturnDueLabel => 'Visszafizetési határidő (saját megadás)';

  @override
  String depositReturnDueLine(String date) {
    return 'Visszafizetés eddig: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Visszafizetés: $status';
  }

  @override
  String get depositReturnOpen => 'nyitott';

  @override
  String get depositReturnPartial => 'részben visszafizetve';

  @override
  String get depositReturnReturned => 'teljesen visszafizetve';

  @override
  String get depositReturnStatusLabel => 'Visszafizetési állapot';

  @override
  String get depositReturnWithheld => 'visszatartva';

  @override
  String get depositReturnedAmountLabel => 'Visszafizetett összeg (opcionális)';

  @override
  String get depositSaved => 'Kaució elmentve.';

  @override
  String depositTileTitle(String amount) {
    return 'Kaució: $amount';
  }

  @override
  String get depositTitle => 'Kaució-széf';

  @override
  String get depositUtilitiesDueLabel =>
      'Mellékköltség-elszámolás határideje (saját megadás)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Mellékköltség-elszámolás eddig: $date';
  }

  @override
  String get diffValueNo => 'Nem';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sor',
      one: '1 sor',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'kiválasztva';

  @override
  String get diffValueYes => 'Igen';

  @override
  String get docAddTitle => 'Dokumentum hozzáadása';

  @override
  String get docAddedLabel => 'Hozzáadva';

  @override
  String get docCategory => 'Kategória';

  @override
  String get docContractEndLabel => 'Szerződés vége / lejárati dátum';

  @override
  String docDeleteMessage(String title) {
    return 'A(z) „$title“ dokumentum és a fájlja törlésre kerül a széfből.';
  }

  @override
  String get docDeleteTitle => 'Törlöd a dokumentumot?';

  @override
  String get docDocxSaved => 'Dokumentum elmentve.';

  @override
  String get docDocxTextLevelText =>
      'A módosított szöveg az első bekezdésszakasz (Run) formázását veszi át. A táblázatok és képek változatlanul megmaradnak, de nem szerkeszthetők. Mentés előtt az alkalmazás újraolvasással ellenőrzi az eredményt.';

  @override
  String get docDocxTextLevelTitle => 'A Word-dokumentum szövegrétege';

  @override
  String get docDocxViewSubtitle =>
      'A dokumentum bekezdései jelennek meg. A „Szöveg szerkesztése“ (ceruza ikon fent) segítségével a bekezdések szövege módosítható; a táblázatok és képek változatlanul megmaradnak, de nem szerkeszthetők.';

  @override
  String get docDocxViewTitle => 'A Word-dokumentum szövegnézete';

  @override
  String get docEditImage => 'Kép szerkesztése';

  @override
  String get docEditInEditorTooltip => 'Szerkesztés a szerkesztőben';

  @override
  String get docEditMetadataTooltip => 'Metaadatok szerkesztése';

  @override
  String get docEditText => 'Szöveg szerkesztése';

  @override
  String get docEditWordText => 'Word-szöveg szerkesztése';

  @override
  String get docEmptyDocument => '(Üres dokumentum)';

  @override
  String get docEmptyParagraphHint => 'Üres bekezdés — ide szöveg szúrható be';

  @override
  String get docExportAsDocx => 'Exportálás DOCX-ként';

  @override
  String get docExportAsMarkdown => 'Exportálás Markdownként';

  @override
  String get docExportAsPdf => 'Exportálás PDF-ként';

  @override
  String get docExportCancelled => 'Az export megszakadt.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export elmentve: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Export megosztása: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportálás';

  @override
  String get docFallbackTitle => 'Dokumentum';

  @override
  String get docFileLoadFailed => 'A fájlt nem sikerült betölteni';

  @override
  String get docFileReplaced => 'Fájl lecserélve';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Fájl lecserélve: $size';
  }

  @override
  String get docFileSaved => 'Fájl elmentve.';

  @override
  String get docGuaranteeHint =>
      'Megjegyzés: a jótállás dátuma a te saját megadásod/becslésed. Az alkalmazás nem ismeri az egyedi eseted jogi helyzetét — ez nem jogi tanácsadás és nem ellenőrzött határidő.';

  @override
  String get docGuaranteeUntilLabel => 'A jótállás vége (saját megadás)';

  @override
  String get docImageCannotShow => 'A kép nem jeleníthető meg';

  @override
  String get docImageFallbackTitle => 'Kép';

  @override
  String get docImageMissing => 'A kép hiányzik az alkalmazás mappájából';

  @override
  String get docImageNotLoaded =>
      'Ez a kép nem töltődik be (az alkalmazásban nincsenek hálózati képek).';

  @override
  String get docImportAnyFile =>
      'Tetszőleges fájl importálása (csak mentés/megosztás)';

  @override
  String get docImportFileLabel => 'Fájl importálása (PDF/kép/szöveg/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'A fájl nem érvényes UTF-8 szövegfájl, és nem szerkeszthető.';

  @override
  String get docInvalidUtf8View =>
      'A fájl nem érvényes UTF-8 szövegfájl, és nem jeleníthető meg.';

  @override
  String get docLinkCreateAction => 'Csatolás';

  @override
  String get docLinkCreateTitle => 'Hivatkozás létrehozása';

  @override
  String get docLinkDeleteMessage =>
      'A hivatkozás eltávolításra kerül. Maguk a dokumentumok a széfben maradnak.';

  @override
  String get docLinkDeleteTitle => 'Törlöd a hivatkozást?';

  @override
  String get docLinkDeleteTooltip => 'Hivatkozás törlése';

  @override
  String get docLinkDeletedDocument => 'Törölt dokumentum';

  @override
  String get docLinkFab => 'Hivatkozás';

  @override
  String get docLinkKindLabel => 'Típus';

  @override
  String get docLinkLabelHint => 'pl. 2. sz. kiegészítés';

  @override
  String get docLinkLabelOptional => 'Megnevezés (opcionális)';

  @override
  String get docLinkLoadFailed => 'A hivatkozásokat nem sikerült betölteni';

  @override
  String get docLinkNoSecondDocument =>
      'Még nincs második dokumentum a széfben, amelyhez ez a dokumentum csatolható lenne.';

  @override
  String get docLinkRelationCancellation => 'Felmondás';

  @override
  String get docLinkRelationInvoice => 'Számla';

  @override
  String get docLinkRelationRelated => 'Egyéb vonatkozás';

  @override
  String get docLinkRelationSupplement => 'Kiegészítés / pótlás';

  @override
  String get docLinkTargetLabel => 'Erre a dokumentumra hivatkozik';

  @override
  String get docLinksEmpty =>
      'Még nincsenek hivatkozások.\nCsatold ezt a dokumentumot például a kiegészítéséhez, a hozzá tartozó felmondáshoz vagy egy számlához.';

  @override
  String get docLinksIncoming => 'Rá hivatkozik';

  @override
  String get docLinksIntro =>
      'A családfa megmutatja, mely dokumentumok tartoznak össze — pl. szerződés, kiegészítés, felmondás és számla.';

  @override
  String get docLinksNotOpened =>
      'A hivatkozások nem nyílnak meg — az alkalmazás teljesen offline működik.';

  @override
  String get docLinksOutgoing => 'Erre hivatkozik';

  @override
  String get docLinksTitle => 'Szerződés-családfa';

  @override
  String get docLinksTooltip => 'Szerződés-családfa (hivatkozások)';

  @override
  String get docLoadFailed => 'A dokumentumot nem sikerült betölteni';

  @override
  String get docMimeTypeLabel => 'Fájltípus';

  @override
  String get docModifiedLabel => 'Utoljára módosítva';

  @override
  String get docNextPage => 'Következő oldal';

  @override
  String get docNoChanges => 'Nincsenek változások.';

  @override
  String get docNoPreviewSubtitle =>
      'A fájl a széfben van tárolva (hash-sel és mérettel), és megosztható, illetve a megosztási menün keresztül másik alkalmazásban megnyitható.';

  @override
  String get docNoPreviewTitle => 'Ehhez a fájltípushoz nincs előnézet';

  @override
  String get docNotFound => 'A dokumentum nem található.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Felmondás legkésőbb: $deadline (szerződés vége: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'A szerződés vége előtt, a választott egységben.';

  @override
  String get docNoticePeriodLabel => 'Felmondási idő';

  @override
  String get docOcrHelper =>
      'Illeszd be ide a dokumentum szövegét, hogy a teljes szöveges keresés megtalálja. Az automatikus szövegfelismerés (OCR) egy későbbi verzióban érkezik — mellékelt modellre van szüksége, mert az alkalmazás ilyen funkciókhoz nem használ internetet.';

  @override
  String get docOcrLabel => 'Felismerett szöveg (opcionális)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Megnyitás a Rich-Text szerkesztőben';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$pageString. oldal / $totalString';
  }

  @override
  String get docPageRenderFailed => 'Az oldalt nem sikerült megjeleníteni';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. bekezdés';
  }

  @override
  String get docPrevPage => 'Előző oldal';

  @override
  String get docPreview => 'Előnézet';

  @override
  String get docRawText => 'Nyers szöveg';

  @override
  String get docReminderActivate => 'Emlékeztető aktiválása';

  @override
  String get docReminderSubtitle =>
      'Helyi értesítés a határidő előtt (alapértelmezett: 14 és 3 nappal előtte, a beállításokban módosítható). Ugyanezekkel az előfutásokkal érvényes a garancia- és a jótállási dátumra is.';

  @override
  String get docRichReadError =>
      'A Rich-Text dokumentumot nem sikerült beolvasni.';

  @override
  String get docShareOpenOtherApp =>
      'Megosztás / megnyitás másik alkalmazásban';

  @override
  String get docShow => 'Megjelenítés';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Méret';

  @override
  String get docStatusActive => 'Aktív';

  @override
  String get docStatusArchived => 'Archiválva';

  @override
  String get docStatusCancelled => 'Felmondva';

  @override
  String get docStatusHelper =>
      'A felmondott és archivált dokumentumok már nem váltanak ki emlékeztetőket.';

  @override
  String get docTableAddColumn => 'Oszlop';

  @override
  String get docTableAddRow => 'Sor';

  @override
  String get docTableApply => 'Alkalmazás';

  @override
  String get docTableCellHint => 'Cella';

  @override
  String get docTableEditTitle => 'Táblázat szerkesztése';

  @override
  String get docTableFirstRowHeader => 'Az első sor fejlécsor';

  @override
  String get docTableHeaderHint => 'Fejléc';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. oszlop eltávolítása';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. sor eltávolítása';
  }

  @override
  String get docTextHint => 'A dokumentum szövege';

  @override
  String get docTitleLabel => 'Cím *';

  @override
  String get docTitlePlain => 'Cím';

  @override
  String get docUnknown => 'ismeretlen';

  @override
  String get docWarrantyUntilLabel => 'A garancia vége';

  @override
  String get done => 'Kész';

  @override
  String get edit => 'Szerkesztés';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString karakter',
      one: '1 karakter',
    );
    return '$_temp0 · Mindig a teljes szöveg kerül átvételre és exportálásra.';
  }

  @override
  String get editorConvertNote =>
      'A szöveg teljes egészében átvételre kerül, és új Rich-Text dokumentumként mentődik — az eredeti változatlan marad.';

  @override
  String get editorDiscard => 'Elvetés';

  @override
  String get editorDiscardBody =>
      'A dokumentum módosult, de nem lett elmentve.';

  @override
  String get editorDiscardTitle => 'Elveted a módosításokat?';

  @override
  String get editorEditDocument => 'Dokumentum szerkesztése';

  @override
  String get editorEditTable => 'Táblázat szerkesztése';

  @override
  String get editorExportDocx => 'Exportálás DOCX-ként';

  @override
  String get editorExportMarkdown => 'Exportálás Markdownként';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Exportálás PDF-ként';

  @override
  String editorExportSaved(String fileName) {
    return 'Export elmentve: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Export megosztása: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportálás';

  @override
  String get editorFontHuge => 'Nagyon nagy';

  @override
  String get editorFontLarge => 'Nagy';

  @override
  String get editorFontMonospace => 'Fix szélességű';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Kicsi';

  @override
  String get editorImageMissing => 'A kép hiányzik az alkalmazás mappájából';

  @override
  String get editorImageNotDisplayable => 'A kép nem jeleníthető meg';

  @override
  String get editorImageUnreadable => 'A képet nem sikerült beolvasni';

  @override
  String get editorInsertImage => 'Kép beszúrása';

  @override
  String get editorInsertTable => 'Táblázat beszúrása';

  @override
  String get editorKeepEditing => 'Szerkesztés folytatása';

  @override
  String get editorLinksOffline =>
      'A hivatkozások nem nyílnak meg — az alkalmazás teljesen offline működik.';

  @override
  String get editorLoadFailed => 'A dokumentumot nem sikerült betölteni';

  @override
  String get editorNewDocument => 'Új dokumentum';

  @override
  String get editorNotRichText =>
      'Ez a dokumentum nem Rich-Text dokumentum, vagy törölve lett.';

  @override
  String get editorNotUtf8 =>
      'A fájl nem érvényes UTF-8 szövegfájl, és nem alakítható át.';

  @override
  String get editorOpenInEditor => 'Megnyitás a szerkesztőben';

  @override
  String get editorPlaceholder => 'Szöveg írása …';

  @override
  String get editorSaved => 'Dokumentum elmentve.';

  @override
  String get editorSaving => 'Mentés …';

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

    return 'Táblázat $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'A táblázatot nem sikerült beolvasni';

  @override
  String get editorTitleLabel => 'Cím';

  @override
  String get emergencyAllergiesLabel => 'Allergiák / intoleranciák';

  @override
  String get emergencyBloodTypeLabel => 'Vércsoport';

  @override
  String get emergencyContact1Label =>
      '1. vészhelyzeti kapcsolattartó (név, telefon)';

  @override
  String get emergencyContact2Label =>
      '2. vészhelyzeti kapcsolattartó (név, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Vészhelyzeti kártya — Csak vészhelyzeti kapcsolattartók';

  @override
  String get emergencyContactsOnlyText =>
      'Csökkentett tartalmú kártyát hoz létre megosztáshoz, amely kizárólag a nevet és a két vészhelyzeti kapcsolattartót tartalmazza — nincs vércsoport, nincsenek gyógyszerek, nincsenek biztosítási adatok.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Export: Csak vészhelyzeti kapcsolattartók';

  @override
  String get emergencyInsuranceLabel => 'Egészségbiztosítás';

  @override
  String get emergencyMedicationsLabel => 'Gyógyszerek';

  @override
  String get emergencyNameLabel => 'Név';

  @override
  String get emergencyNotesLabel => 'További megjegyzések';

  @override
  String get emergencyPdfPreviewTab => 'PDF-előnézet';

  @override
  String get emergencyPolicyNumberLabel => 'Biztosítási szám';

  @override
  String get emergencySaved => 'Vészhelyzeti kártya elmentve.';

  @override
  String get emergencySensitiveText =>
      'A vészhelyzeti kártya egészségügyi adatokat tartalmaz. A készüléken marad — a PDF-et csak tudatosan, megbízható személyekkel oszd meg.';

  @override
  String get emergencySensitiveTitle => 'Érzékeny adatok';

  @override
  String get emergencyShareContactsOnly =>
      'Csak a vészhelyzeti kapcsolattartók megosztása PDF-ként';

  @override
  String get emergencySharePdfTooltip => 'PDF megosztása';

  @override
  String get emergencyTitle => 'Vészhelyzeti kártya';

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

    return 'A biztonsági mentés az alkalmazás újabb verziójából származik (séma $backupVersionString, támogatott: $supportedVersionString). Kérlek, először frissítsd az alkalmazást.';
  }

  @override
  String get errCropEmpty => 'A vágási terület üres.';

  @override
  String get errDocxInvalidZip => 'A fájl nem érvényes DOCX (a ZIP sérült).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'A fájl nem érvényes DOCX ($entry hiányzik).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'A(z) $indexString. bekezdés nem létezik ($totalString bekezdés).';
  }

  @override
  String get errDocxUnreadable => 'A DOCX-dokumentumot nem sikerült beolvasni.';

  @override
  String get errDocxValidationCountChanged =>
      'Érvényesítés sikertelen: a bekezdések száma megváltozott.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Érvényesítés sikertelen: a(z) $indexString. bekezdés nem lett helyesen megírva.';
  }

  @override
  String get errElementOutsidePage => 'Egy elem az oldalon kívül található.';

  @override
  String get errElementSizeInvalid => 'Egy elemnek nincs érvényes mérete.';

  @override
  String get errFontSizePositive =>
      'A betűméretnek 0-nál nagyobbnak kell lennie.';

  @override
  String get errHandoverNotSigned => 'Ez az átadás nincs aláírva.';

  @override
  String get errImageAspectInvalid => 'A kép oldalaránya érvénytelen.';

  @override
  String get errImageUnreadable =>
      'A képet nem sikerült beolvasni (ismeretlen vagy sérült formátum).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Integritás-ellenőrzés sikertelen: $countString fotó nem egyezik a tárolt hash-sel. A jegyzőkönyv nem kerül aláírásra.';
  }

  @override
  String get errLinkCycle =>
      'Ez a hivatkozás kört hozna létre a szerződés családfájában, ezért elutasításra kerül.';

  @override
  String get errLinkDocumentsMissing =>
      'A hivatkozás mindkét dokumentumának a széfben kell lennie.';

  @override
  String get errLinkDuplicate => 'Ez a hivatkozás már létezik.';

  @override
  String get errLinkSelfReference => 'Egy dokumentum nem hivatkozhat önmagára.';

  @override
  String get errLinkUnknownRelation => 'Ismeretlen hivatkozástípus.';

  @override
  String get errMergeMinTwo => 'Az egyesítéshez legalább 2 PDF szükséges.';

  @override
  String get errNoPagesToMerge => 'Nincsenek egyesítendő oldalak.';

  @override
  String get errNoRedactAreas => 'Nincsenek megadva kitakarási területek.';

  @override
  String get errPageSizeInvalid => 'Az oldalméret érvénytelen.';

  @override
  String get errPasswordTooShort =>
      'A jelszónak legalább 10 karakter hosszúnak kell lennie.';

  @override
  String get errSelectArea => 'Kérlek, válassz ki legalább egy területet.';

  @override
  String get errSelectObjects => 'Kérlek, válassz ki legalább egy objektumot.';

  @override
  String get errSignatureNameRequired =>
      'Kérlek, adj meg egy nevet az aláíráshoz.';

  @override
  String get errVaultAuth => 'Hibás jelszó vagy sérült fájl.';

  @override
  String get errVaultChecksumMismatch =>
      'A mentés tartalmának ellenőrző összege nem egyezik.';

  @override
  String get errVaultContentDamaged => 'A mentés tartalma sérült.';

  @override
  String get errVaultFileTooShort => 'A fájl túl rövid egy .utvault mentéshez.';

  @override
  String get errVaultHeaderDamaged => 'A mentés fejléce sérült.';

  @override
  String get errVaultInvalidFile => 'Nem érvényes .utvault fájl.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Ismeretlen formátumverzió: $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Ismeretlen KDF-eljárás: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karrier és pályázat';

  @override
  String get galleryAreaHousing => 'Lakhatás és átadás';

  @override
  String get galleryAreaLegal => 'Jog és meghatalmazások';

  @override
  String get galleryAreaMoney => 'Pénz és üzlet';

  @override
  String get galleryAreaMoving => 'Költözés';

  @override
  String get galleryAreaOther => 'Egyéb';

  @override
  String get galleryAreaPrivate => 'Magánélet és ünnepek';

  @override
  String get galleryAreaTerminations => 'Felmondások';

  @override
  String get galleryAreaWork => 'Munka és szervezés';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ törlésre kerül. A széfben már elmentett PDF ott megmarad.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Törlöd a dokumentumot?';

  @override
  String get galleryDeleteDocumentTooltip => 'Dokumentum törlése';

  @override
  String get galleryDeleteDraftTitle => 'Törlöd a piszkozatot?';

  @override
  String get galleryDeleteDraftTooltip => 'Piszkozat törlése';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ eltávolításra kerül. A mentett piszkozatok megmaradnak, de a csomag nélkül már nem nyithatók meg.';
  }

  @override
  String get galleryDeletePackageTitle => 'Törlöd a csomagot?';

  @override
  String get galleryDeletePackageTooltip => 'Importált csomag törlése';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dizájn',
      one: '1 dizájn',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Dizájn: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokumentum törölve.';

  @override
  String get galleryHtmlTemplate => 'HTML-sablon';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF a széfben';

  @override
  String get galleryImportRejected => 'Az import elutasítva';

  @override
  String galleryImportSuccess(String title) {
    return 'A(z) „$title“ sablon importálva és ellenőrizve.';
  }

  @override
  String get galleryImportZip => 'Saját sabloncsomag importálása (ZIP)';

  @override
  String get galleryImportedPackage => 'Importált csomag';

  @override
  String get galleryInVaultSuffix => ' · a széfben elmentve';

  @override
  String get galleryIntro =>
      'Előbb válassz dizájnt, majd töltsd ki az űrlapot — a szöveg utána szabadon szerkeszthető. Minden offline, ezen a készüléken marad. A HTML-jelvényes bejegyzések a helyi HTML-motor sablonjai (űrlap, közvetlen szerkesztés és fekete-fehér nyomtatási mód).';

  @override
  String get galleryLoadError => 'Hiba a betöltéskor';

  @override
  String get galleryLoadFailed => 'A sablonokat nem sikerült betölteni';

  @override
  String get galleryMyDocuments => 'Saját dokumentumaim';

  @override
  String get galleryMyHtmlDrafts => 'Saját HTML-piszkozataim';

  @override
  String get galleryNoDocuments =>
      'Még nincsenek dokumentumok. Válassz fent egy sablont az első létrehozásához.';

  @override
  String get galleryTitle => 'Sablonok és dizájnok';

  @override
  String get handoverAddressLabel => 'A lakás címe *';

  @override
  String get handoverAddressRequired => 'Kérlek, add meg a címet';

  @override
  String get handoverClose => 'Bezárás';

  @override
  String get handoverCompareBanner =>
      'A jelentés összehasonlítja a beköltözés helyiségeit és hibáit ezzel a kiköltözéssel, és az új hibák javítási költségeit beszámítja a kaucióba (nyilvántartás, Kaució terület).';

  @override
  String get handoverCompareFailed => 'Az összehasonlítás sikertelen';

  @override
  String get handoverCompareNoMoveIn =>
      'Ehhez a kiköltözési átadáshoz nem található beköltözési átadás (ugyanaz a költözés vagy ugyanaz a cím). Kérlek, rögzítsd előbb a beköltözési átadást.';

  @override
  String get handoverCompareSubtitle =>
      'Beköltözés és kiköltözés összehasonlítása, javítási költségek beszámítása a kaucióba (PDF)';

  @override
  String get handoverCompareTitle => 'Összehasonlítás + kaució';

  @override
  String get handoverDateLabel => 'Az átadás dátuma';

  @override
  String handoverDeleteMessage(String address) {
    return 'A(z) „$address“ átadás az összes helyiségével, hibájával, fotójával, mérőóra-állásával és kulcsával együtt végleg törlésre kerül. Ez nem vonható vissza.';
  }

  @override
  String get handoverDeleteTitle => 'Törlöd az átadást?';

  @override
  String get handoverDepositSubtitle =>
      'Összeg, fizetési/visszafizetési állapot, saját határidők és csatolt dokumentumok';

  @override
  String get handoverDeviationsText =>
      'Ezek a komponensek már nem egyeznek az aláíráskori állapottal. Koppints egy komponensre az adott helyre ugráshoz:';

  @override
  String get handoverDeviationsTitle => 'Eltérés található';

  @override
  String get handoverEditTitle => 'Átadás szerkesztése';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nMódosítások csak új verzióként lehetségesek.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Típus, darabszám, felirat, átadva igen/nem';

  @override
  String get handoverLandlordLabel => 'Bérbeadó';

  @override
  String get handoverLandlordSubtitle =>
      'Egyoldalú igazolás a kormányablaknál történő bejelentkezéshez, a jegyzőkönyv adataiból előre kitöltve (PDF)';

  @override
  String get handoverLandlordTitle => 'Bérbeadói lakcímigazolás';

  @override
  String get handoverLedgerSubtitle =>
      'Helyi nyilvántartás — nincs fiók, nincs szükség IBAN-ra';

  @override
  String get handoverLedgerTitle => 'Kaució és bérleti díj';

  @override
  String get handoverListEmpty =>
      'Még nincs átadás.\nHozd létre az első átadásodat — a helyiségek, mérőórák és kulcsok lépésről lépésre kerülnek rögzítésre.';

  @override
  String get handoverListTitle => 'Átadások';

  @override
  String get handoverLockedText =>
      'Ez az átadás már nem módosítható. Javításokhoz kérlek, hozz létre új verziót.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Leolvasások mérőóránként az összes átadásban, fogyasztási különbségekkel és görbével';

  @override
  String get handoverMetersSubtitle =>
      'Áram, gáz, víz, fűtés — plauzibilitás-ellenőrzéssel';

  @override
  String get handoverMoveIn => 'Beköltözés';

  @override
  String get handoverMoveOut => 'Kiköltözés';

  @override
  String get handoverNew => 'Átadás';

  @override
  String get handoverNewTitle => 'Új átadás';

  @override
  String get handoverNewVersionSubtitle =>
      'Az összes tartalmat egy új, szerkeszthető átadásba másolja; a régi verzió változatlanul megmarad.';

  @override
  String get handoverNewVersionTitle => 'Új verzió létrehozása';

  @override
  String get handoverNoAddress => '(cím nélkül)';

  @override
  String get handoverNoHandoverYet => 'Még nincs átadás.';

  @override
  String get handoverNoPreset => 'Nincs sablon — alapértelmezett helyiségek';

  @override
  String get handoverNotFound => 'Az átadás nem található.';

  @override
  String get handoverNotesLabel => 'Megjegyzések';

  @override
  String get handoverOpenHtmlTemplate =>
      'Megnyitás HTML-sablonként (fekete-fehér exporttal)';

  @override
  String get handoverOpenStatus => 'nyitott';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Figyelem: $countString fotó nem egyezik a tárolt hash-sel, vagy hiányzik.',
      one: 'Figyelem: 1 fotó nem egyezik a tárolt hash-sel, vagy hiányzik.',
    );
    return '$_temp0 A jegyzőkönyv így nem tekinthető változatlannak.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ez az átadás alá van írva és le van zárva. A sablon új dokumentumot hoz létre; az eredeti változatlan marad.';

  @override
  String get handoverPdfRecheck => 'Újraellenőrzés';

  @override
  String get handoverPdfSubtitle =>
      'Létrehozás, ellenőrzés és megosztás (hash-lánccal)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Átadás-átvételi jegyzőkönyv – $address';
  }

  @override
  String get handoverPdfTitle => 'Jegyzőkönyv-PDF';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ez az átadás még nincs aláírva. A PDF „nincs aláírva“ feliratot és hash-lánc nélküli állapotot mutat.';

  @override
  String get handoverPresetAdd => 'Sablon';

  @override
  String get handoverPresetChooseHandover => 'Átadás kiválasztása';

  @override
  String get handoverPresetCreate => 'Létrehozás';

  @override
  String get handoverPresetCreateTitle => 'Sablon létrehozása';

  @override
  String handoverPresetCreated(String name) {
    return 'A(z) „$name“ sablon létrehozva.';
  }

  @override
  String get handoverPresetDefaultName => 'Sablon';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'A(z) „$name“ sablon törlésre kerül. A már létrehozott átadások változatlanok maradnak.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Törlöd a sablont?';

  @override
  String get handoverPresetEditTitle => 'Sablon szerkesztése';

  @override
  String get handoverPresetFromHandover => 'Létrehozás átadásból';

  @override
  String get handoverPresetFromSubtitle =>
      'Egy átadás helyiségeinek és mérőóráinak átvétele';

  @override
  String get handoverPresetHelper =>
      'Előre kitölti az új átadás helyiségeit és mérőóráit';

  @override
  String get handoverPresetLabel => 'Lakássablon (opcionális)';

  @override
  String get handoverPresetManual => 'Kézi létrehozás';

  @override
  String get handoverPresetManualSubtitle => 'Név és helyiségek megadása';

  @override
  String get handoverPresetMetersKept =>
      'A sablon mérőórái megmaradnak. A mérőórákat a legegyszerűbben az „Létrehozás átadásból“ módon módosíthatod.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mérőóra',
      one: '1 mérőóra',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Sablon: $address';
  }

  @override
  String get handoverPresetNameLabel => 'A sablon neve';

  @override
  String get handoverPresetNameRequired => 'Kérlek, adj meg egy nevet.';

  @override
  String get handoverPresetNameStarLabel => 'Név *';

  @override
  String get handoverPresetNameTitle => 'Sablon elnevezése';

  @override
  String get handoverPresetRoomsHint => 'Konyha\nFürdőszoba\nElőszoba';

  @override
  String get handoverPresetRoomsLabel => 'Helyiségek (soronként egy)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString helyiség',
      one: '1 helyiség',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Még nincsenek sablonok.\nHozz létre egy sablont, vagy készíts egyet egy meglévő átadásból — az új átadások egy koppintással előre kitöltődnek vele.';

  @override
  String get handoverPresetsTitle => 'Lakássablonok';

  @override
  String get handoverRoomsSubtitle =>
      'Helyiségről helyiségre ellenőrzés, hibák rögzítése fotókkal';

  @override
  String get handoverSaving => 'Mentés …';

  @override
  String get handoverSignedLocked => 'Aláírva és lezárva';

  @override
  String get handoverSignedStatus => 'aláírva';

  @override
  String get handoverTenantLabel => 'Bérlő';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Bérlő: $tenant · Bérbeadó: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'E lakás összes hibájának bizonyíték-idővonala a be- és kiköltözésen át';

  @override
  String get handoverTitle => 'Átadás';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Eltérés található: a tárolt adatok már nem egyeznek a jegyzőkönyv hash-ével. Ehhez az átadáshoz nem állnak rendelkezésre komponens-hashek (régi állomány), ezért a hely nem határozható meg pontosabban.';

  @override
  String get handoverVerifyOperation => 'Ellenőrzés';

  @override
  String get handoverVerifySubtitle =>
      'Hash-lánc és fotó-hashek újraszámítása és összehasonlítása';

  @override
  String get handoverVerifySuccess =>
      'Ellenőrzés sikeres: a hash-lánc egyezik.';

  @override
  String get handoverVerifyTitle => 'Jegyzőkönyv ellenőrzése';

  @override
  String get healthAuditFailedFallback =>
      'Az auditot nem sikerült végrehajtani.';

  @override
  String get healthDeleteAction => 'Törlés …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString adatbázisbejegyzés nélküli fájl végleg törlésre kerül:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nEz nem vonható vissza.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… és további $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Előbb listázza a fájlokat, és csak a párbeszédablakban adott kifejezett megerősítésed után töröl.';

  @override
  String get healthDeleteOrphansTitle => 'Törlöd az árva fájlokat?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Árva fájlok törlése ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Végleges törlés';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString árva fájl törölve.',
      one: '1 árva fájl törölve.',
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

    return '$deletedString törölve, $failedString fájlt nem sikerült törölni.';
  }

  @override
  String get healthNoResult => 'Nincs elérhető auditeredmény.';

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

    return '$okString OK · $warningsString figyelmeztetés · $errorsString hiba. Az audit csak olvas, semmit nem módosít.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Összeredmény: $label';
  }

  @override
  String get healthRepairNote =>
      'Csak a te kifejezett műveletedre — az audit maga semmit nem javít és nem töröl.';

  @override
  String get healthRepairSection => 'Javítási műveletek';

  @override
  String get healthRerunTooltip => 'Audit újrafuttatása';

  @override
  String get healthRescheduleAction => 'Újratervezés';

  @override
  String get healthRescheduleFailedFallback =>
      'Az emlékeztetőket nem sikerült újratervezni. Kérlek, próbáld újra.';

  @override
  String get healthRescheduleSubtitle =>
      'Az összes emlékeztetőt újratervezi a jelenlegi adatállomány alapján (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Az emlékeztetők újratervezve. Megjegyzés: az értesítési bővítmény hibáit az emlékeztető-szinkronizálás belsőleg naplózza, és nem adja tovább kivételként — egy csendes bővítményhiba ezért itt nem mutatható ki egyenként.';

  @override
  String get healthRescheduleTitle => 'Emlékeztetők újratervezése';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Figyelmeztetés';

  @override
  String get healthTitle => 'Egészség- és védelmi audit';

  @override
  String get htmlAddRow => 'Sor hozzáadása';

  @override
  String get htmlBack => 'Vissza';

  @override
  String get htmlBlockDivider => 'Elválasztó vonal';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return '$levelString. szintű címsor';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Ez a blokktípus az űrlapon kerül karbantartásra, és itt csak áthelyezhető vagy törölhető.';

  @override
  String get htmlBlockPageBreak => 'Oldaltörés';

  @override
  String get htmlBlockParagraph => 'Bekezdés';

  @override
  String get htmlBlockSignature => 'Aláírás';

  @override
  String get htmlBlockTable => 'Táblázat';

  @override
  String get htmlBlocksStale =>
      'Az űrlap megváltozott. Az alábbi blokkok még a régi állapotot mutatják.';

  @override
  String get htmlBwDescription =>
      'Szigorú fekete-fehér: a szöveg tiszta fekete, a felületek fehérek (a táblázatfejlécek világosszürkék), a vonalak feketék — tiszta nyomtatáshoz és kézi kitöltéshez.';

  @override
  String get htmlBwMode => 'Fekete-fehér (nyomtatás)';

  @override
  String get htmlChangeKindChanged => 'megváltozott';

  @override
  String get htmlChangeKindNew => 'új';

  @override
  String get htmlChangeKindRemoved => 'eltávolítva';

  @override
  String get htmlClose => 'Bezárás';

  @override
  String get htmlColorDescription =>
      'Színes előnézet, mint a sablon dizájnjában. Fekete-fehér nyomtatókra történő nyomtatáshoz érdemes a fekete-fehér módot használni.';

  @override
  String get htmlColorMode => 'Szín';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. oszlop';
  }

  @override
  String get htmlCompleteTitle => 'Kérlek, egészítsd még ki';

  @override
  String get htmlCreate => 'Létrehozás';

  @override
  String get htmlDateFormatHint => 'NN.HH.ÉÉÉÉ';

  @override
  String get htmlDeleteBlock => 'Blokk törlése';

  @override
  String get htmlDeleteRow => 'Sor törlése';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Szövegblokk $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ez a piszkozat eltér az üres sablontól:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Változások a sablonhoz képest';

  @override
  String get htmlDirectHint =>
      'Koppints egy blokkra a szövegének módosításához. A címsorok bekezdésekké alakíthatók és fordítva; a blokkok áthelyezhetők, törölhetők és újra beszúrhatók.';

  @override
  String get htmlDocumentTitleLabel => 'A dokumentum címe';

  @override
  String get htmlDraftNotFound => 'Ez a piszkozat nem található.';

  @override
  String get htmlDraftSaved => 'Piszkozat elmentve.';

  @override
  String get htmlEditListTitle => 'Lista szerkesztése';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. sor szerkesztése';
  }

  @override
  String get htmlEditTableTitle => 'Táblázat szerkesztése';

  @override
  String get htmlEditTextTitle => 'Szöveg szerkesztése';

  @override
  String get htmlExportAnyway => 'Mégis exportálás';

  @override
  String get htmlInsertBlock => 'Blokk beszúrása';

  @override
  String get htmlKindLabel => 'Típus';

  @override
  String get htmlLegalHint =>
      'Az alkalmazás megfogalmazási segítsége — nem jogi tanácsadás. A határidők és formai előírások a szerződésből és a törvényből következnek.';

  @override
  String get htmlListHint => 'Soronként egy pont';

  @override
  String htmlLoadFailed(String error) {
    return 'A sablont nem sikerült betölteni.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDF exportálása (SAF)';

  @override
  String get htmlMenuPortfolio => 'Pályázati mappa összeállítása';

  @override
  String get htmlMenuPreview => 'PDF-előnézet';

  @override
  String get htmlMenuShare => 'PDF megosztása';

  @override
  String get htmlMenuVault => 'PDF mentése a széfbe';

  @override
  String get htmlModeDesign => 'Dizájn és fekete-fehér';

  @override
  String get htmlModeDirect => 'Közvetlen';

  @override
  String get htmlModeForm => 'Űrlap';

  @override
  String get htmlMoveDown => 'Lefelé';

  @override
  String get htmlMoveUp => 'Felfelé';

  @override
  String get htmlNewHeading => 'Új címsor';

  @override
  String get htmlNewParagraph => 'Új bekezdés';

  @override
  String get htmlNoRows => 'Még nincsenek sorok.';

  @override
  String get htmlNoSignatureHint =>
      'Nincs tárolt aláírás — vonal kerül nyomtatásra. Az aláírásokat a széfben kezeled.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ez a sablon a piszkozat utolsó mentése óta megváltozott$versions. A piszkozatod változatlan marad — a sablon új vagy módosított mezői itt esetleg nem láthatók. A mentés visszaállítja ezt a megjegyzést.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (Piszkozat: $draftVersion verzió, Sablon: $templateVersion verzió)';
  }

  @override
  String get htmlPickDateTooltip => 'Dátum választása';

  @override
  String get htmlPortfolioBuildTitle => 'Pályázati mappa összeállítása';

  @override
  String get htmlPortfolioBuilding => 'Létrehozás folyamatban …';

  @override
  String get htmlPortfolioCertificates => 'Bizonyítványok a széfből';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Kísérőlevél (piszkozat)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Fedőlap (piszkozat)';

  @override
  String get htmlPortfolioCreate => 'Mappa létrehozása';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'A mappa a széfben található ($pagesString oldal):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Pályázati mappa létrehozva';

  @override
  String get htmlPortfolioImage => 'Kép';

  @override
  String get htmlPortfolioIntro =>
      'Sorrend: fedőlap, kísérőlevél, ez az önéletrajz, majd a bizonyítványok. A bizonyítványok PDF-oldalként (a szöveg megmarad) vagy képoldalként kerülnek átvételre — más formátumok (pl. DOCX) nem ágyazhatók be, és nem választhatók.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'A kiválasztást nem sikerült betölteni.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nincsenek PDF- vagy képdokumentumok a széfben.';

  @override
  String get htmlPortfolioNone => '— egyik sem —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString oldal',
      one: '• $label — 1 oldal',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNem átvéve:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'A(z) „$id“ sablon hiányzik.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Pályázati mappa — $title';
  }

  @override
  String get htmlRegenerate => 'Újragenerálás';

  @override
  String get htmlRow => 'Sor';

  @override
  String get htmlSaveDraftTooltip => 'Piszkozat mentése';

  @override
  String get htmlSignatureHint =>
      'Válassz tárolt aláírást, vagy nyomtass vonalat.';

  @override
  String get htmlSignatureLineOption => 'Vonal (aláíráskép nélkül)';

  @override
  String get htmlStayHere => 'Itt maradás';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Fejléc: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'A sablon nem található.';

  @override
  String get htmlTemplateTitle => 'Sablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'A(z) „$id“ sablon már nem érhető el.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Megjegyzések a sablonhoz: $warnings';
  }

  @override
  String get htmlTextLabel => 'Szöveg';

  @override
  String get htmlUnderstood => 'Értem';

  @override
  String get htmlVaultSavedText =>
      'A PDF most a széfben van, és ott a PDF-eszközökkel tovább szerkeszthető (egyesítés, aláírás, oldalak kezelése, kitakarás).';

  @override
  String get htmlVaultSavedTitle => 'A széfben elmentve';

  @override
  String get htmlViewInVault => 'Megtekintés a széfben';

  @override
  String get imageApplyCrop => 'Vágás alkalmazása';

  @override
  String get imageClearStrokes => 'Vonások törlése';

  @override
  String get imageCrop => 'Vágás';

  @override
  String get imageDoneSave => 'Kész — mentés';

  @override
  String get imageDragHint =>
      'Húzz ki egy területet az ujjaddal vagy az egérrel.';

  @override
  String get imageDraw => 'Rajzolás';

  @override
  String get imageDrawHint =>
      'Rajzolj az ujjaddal vagy az egérrel a képre (piros).';

  @override
  String get imageEditTitle => 'Kép szerkesztése';

  @override
  String get imageLoadFailed => 'A képet nem sikerült betölteni';

  @override
  String get imageNoChanges => 'Nincsenek változások.';

  @override
  String get imageReplace => 'Csere';

  @override
  String get imageReplaced => 'Kép lecserélve.';

  @override
  String get imageRotate => 'Forgatás';

  @override
  String get imageSaveAsNew => 'Mentés új fájlként';

  @override
  String get imageSaveBody =>
      'Az új fájlként mentés új dokumentumot hoz létre a széfben, és az eredeti változatlan marad. A csere visszavonhatatlanul felülírja az eredetit.';

  @override
  String get imageSaveTitle => 'Szerkesztett kép mentése';

  @override
  String get imageSavedAsNew => 'Új dokumentumként elmentve.';

  @override
  String get imageSaving => 'Mentés …';

  @override
  String get imageStrokeLabel => 'Vonás:';

  @override
  String get imageStrokeMedium => 'Közepes';

  @override
  String get imageStrokeThick => 'Vastag';

  @override
  String get imageStrokeThin => 'Vékony';

  @override
  String imageTitleEdited(String title) {
    return '$title (szerkesztve)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportálva.';

  @override
  String get inventoryCsvTooltip => 'Exportálás CSV-ként';

  @override
  String get inventoryExportCancelled => 'Az export megszakadt.';

  @override
  String get inventoryHtmlTooltip =>
      'Megnyitás HTML-sablonként (leltár és ellenőrzőlista, fekete-fehér nyomtatás)';

  @override
  String inventoryIntro(String title) {
    return 'A(z) „$title“ leltára becsült értékekkel — a lakás- vagy költözési biztosításhoz. Az értékek a te becsléseid, nem értékbecslés.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tárgy',
      one: '1 tárgy',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'betöltés …';

  @override
  String get inventoryNoBoxes => 'Nincsenek dobozok.';

  @override
  String get inventoryOverview => 'Áttekintés';

  @override
  String get inventoryPdfPreview => 'PDF-előnézet';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Leltár és ellenőrzőlista – $title';
  }

  @override
  String get inventoryTitle => 'Biztosítási leltár';

  @override
  String get keysAdd => 'Kulcs';

  @override
  String get keysAddTitle => 'Kulcs hozzáadása';

  @override
  String get keysAllHandedOver =>
      'Minden kulcs átadottnak van jelölve — egyik sem hiányzik utánszállításhoz.';

  @override
  String keysDeleteMessage(String type) {
    return 'A(z) „$type“ bejegyzés törlésre kerül.';
  }

  @override
  String get keysDeleteTitle => 'Törlöd a kulcsbejegyzést?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Kulcs-utánszállítás – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Hiányzó (át nem adott) kulcsok dokumentálása utánszállításként (HTML-sablon, PDF)';

  @override
  String get keysDeliveryTitle => 'Utánszállítás dokumentálása';

  @override
  String get keysEmpty => 'Még nincsenek rögzített kulcsok.';

  @override
  String get keysHandedOver => 'átadva';

  @override
  String get keysHandedOverLabel => 'Átadva';

  @override
  String get keysLabelLabel => 'Felirat';

  @override
  String get keysNoLabel => 'felirat nélkül';

  @override
  String get keysNotHandedOver => 'nincs átadva';

  @override
  String get keysQuantityLabel => 'Darabszám';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Kulcsnyugta – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Előre kitöltött nyugta az átadott kulcsokról (HTML-sablon, PDF)';

  @override
  String get keysReceiptTitle => 'Kulcsnyugta létrehozása';

  @override
  String get keysTitle => 'Kulcsnyilvántartás';

  @override
  String get keysTypeLabel => 'Kulcstípus';

  @override
  String get labelsDecreaseStartTooltip => 'Kezdőpozíció csökkentése';

  @override
  String get labelsIncreaseStartTooltip => 'Kezdőpozíció növelése';

  @override
  String get labelsLayoutCompact => 'Kompakt (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Elrendezés:';

  @override
  String get labelsLayoutLarge => 'Nagy (2 × 4)';

  @override
  String get labelsLayoutList => 'A4-es lista';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az első ív elején $countString címke szabadon marad.',
      one: 'Az első ív elején 1 címke szabadon marad.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Maradék ív: a nyomtatás ettől a címkétől kezdődik';

  @override
  String get labelsListLayoutNote =>
      'A listaelrendezésben nincsenek rögzített címkehelyek — a kezdőpozíció ott nem érvényesül.';

  @override
  String get labelsNewSheetNote =>
      'Új ív: a nyomtatás az első címkénél kezdődik.';

  @override
  String get labelsNoneUnprinted =>
      'Nincsenek nyomtatatlan címkék. Kapcsold ki a kapcsolót az összes címke újranyomtatásához.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString / $totalString doboz az íven';
  }

  @override
  String get labelsOnlyUnprinted => 'Csak a még nem nyomtatott címkék';

  @override
  String get labelsShareButton => 'Megosztás';

  @override
  String get labelsShareSubject => 'QR-címkék';

  @override
  String get labelsSheetSaved => 'Címkeív elmentve.';

  @override
  String get labelsSheetShared => 'A címkeív megosztva.';

  @override
  String get labelsTitle => 'QR-címkeív';

  @override
  String get landlordAddressLabel => 'A lakás címe *';

  @override
  String landlordDocTitle(String address) {
    return 'Bérbeadói lakcímigazolás $address';
  }

  @override
  String get landlordFillAll =>
      'Kérlek, tölts ki minden adatot — az előnézet akkor itt jelenik meg.';

  @override
  String get landlordLandlordLabel => 'Lakást biztosító / bérbeadó *';

  @override
  String get landlordMoveInDateLabel => 'A beköltözés dátuma';

  @override
  String get landlordSaveToVault => 'Mentés a széfbe';

  @override
  String get landlordSavedToVault => 'PDF elmentve a széfbe.';

  @override
  String get landlordSaving => 'Mentés folyamatban …';

  @override
  String get landlordTenantLabel => 'Beköltöző személy (bérlő) *';

  @override
  String get ledgerAdd => 'Bejegyzés';

  @override
  String get ledgerAmountLabel => 'Összeg';

  @override
  String get ledgerBalance => 'Egyenleg';

  @override
  String get ledgerDateLabel => 'Dátum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'A(z) „$title“ bejegyzés törlésre kerül.';
  }

  @override
  String get ledgerDeleteTitle => 'Törlöd a bejegyzést?';

  @override
  String get ledgerDeposit => 'Kaució';

  @override
  String get ledgerEmpty =>
      'Nincsenek bejegyzések. A kauciót és a bérleti díj fizetéseit itt rögzítsd — megjelennek az átadás-átvételi jegyzőkönyvben.';

  @override
  String get ledgerEntryTitle => 'Nyilvántartási bejegyzés';

  @override
  String get ledgerExpense => 'Kiadás';

  @override
  String get ledgerIncoming => 'Bevétel';

  @override
  String get ledgerInvalidAmount => 'Kérlek, adj meg érvényes összeget.';

  @override
  String get ledgerLocalNote =>
      'Tisztán helyi pénztárkönyv kaucióhoz és bérleti díjhoz. Nem történik fizetés, és nincs szükség IBAN-ra.';

  @override
  String get ledgerNoteLabel => 'Megjegyzés';

  @override
  String get ledgerRent => 'Bérleti díj';

  @override
  String get ledgerTitleLabel => 'Megnevezés *';

  @override
  String get legalBackupText =>
      'A biztonsági mentések AES-256-GCM titkosítással készülnek; a kulcs a jelszavadból PBKDF2 segítségével (210 000 iteráció) származik. Jelszó-helyreállítás nincs: elveszett jelszó = elveszett biztonsági mentés.';

  @override
  String get legalBackupTitle => 'Biztonsági mentés és jelszó';

  @override
  String get legalDeadlinesText =>
      'Minden határidő (pl. lakcímbejelentés a kormányablaknál, felmondási idők, postai utánküldési kérelem) nem kötelező érvényű tájékoztató érték. A törvényi határidők helytől, szerződéstől és egyedi esettől függően eltérhetnek — ellenőrizd helyben és a szerződésben. Az alkalmazás nem nyújt jogi tanácsadást.';

  @override
  String get legalDeadlinesTitle =>
      'Határidők az ellenőrzőlistában, dokumentumokban és előfizetésekben';

  @override
  String get legalDepositRentText =>
      'A kaució- és bérletinyilvántartás tisztán magánjellegű, helyi feljegyzés. Az alkalmazáson keresztül nem történik fizetés, IBAN nem szükséges, és fizetési szolgáltatás sincs beépítve.';

  @override
  String get legalDepositRentTitle => 'Kaució és bérleti díj';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nRövid forma (minden jegyzőkönyv-PDF-en): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Átadás-átvételi jegyzőkönyv és aláírások';

  @override
  String get legalHashChainText =>
      'Minden aláírt jegyzőkönyv SHA-256 hash-láncot tartalmaz. Ez felismerhetővé teszi a rögzített adatok utólagos módosításait (az alkalmazásban ellenőrizhető). A módosításokat nem akadályozza meg, és nem helyettesíti a közjegyzői vagy hatósági eljárásokat.';

  @override
  String get legalHashChainTitle => 'Hash-lánc';

  @override
  String get legalInventoryText =>
      'A leltárban rögzített értékek a felhasználó becslései. Nem minősülnek értékbecslésnek és nem jelentenek biztosítói ígéretet.';

  @override
  String get legalInventoryTitle => 'Biztosítási leltár és becsült értékek';

  @override
  String get legalPrivacyText =>
      'Az UmzugTresor nem gyűjt adatokat, nem üzemeltet szervereket, nem épít be harmadik féltől származó SDK-kat, és nincs engedélye internetre vagy hálózati állapotra. Minden adat helyben, a készüléken marad. Export csak akkor történik, ha azt a rendszerpárbeszédben aktívan elmented vagy megosztod. A teljes adatvédelmi tájékoztató a projektben a docs/privacy-policy.html alatt található.';

  @override
  String get legalPrivacyTitle => 'Adatvédelem';

  @override
  String get legalRedactionText =>
      'A kitakarás raszteres alapon működik: az oldal képként kerül megjelenítésre, a kiválasztott területek pixelként feketednek ki, az eredmény pedig egy új, szövegréteg nélküli PDF. A kitakart tartalom nem szerepel az eredményben. Az eredeti változatlanul a készüléken marad — továbbadás előtt mindig ellenőrizd az eredményt, és soha ne add tovább véletlenül az eredetit.';

  @override
  String get legalRedactionTitle => 'PDF-kitakarás';

  @override
  String get legalRemindersText =>
      'Az emlékeztetők helyben, pontatlan riasztásokkal kerülnek ütemezésre (kb. 09:00 órára). A készülék gyártójától és az akkumulátor-optimalizálástól függően késhetnek. Kritikus határidőkhöz állíts be saját ébresztőt is.';

  @override
  String get legalRemindersTitle => 'Emlékeztetők';

  @override
  String get legalTitle => 'Jogi tudnivalók és megjegyzések';

  @override
  String get metersAdd => 'Mérőóra';

  @override
  String get metersAddTitle => 'Mérőóra-állás hozzáadása';

  @override
  String get metersCheckTitle => 'Mérőóra-állás ellenőrzése';

  @override
  String get metersConfirmValue => 'Az érték helyes — mentés';

  @override
  String get metersCourseEmpty =>
      'Még nincsenek mérőóra-állások e lakás átadásainál.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Kezdő érték';

  @override
  String get metersCourseTitle => 'Mérőóra-alakulás';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Összesen $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Új állás *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Az új állás ($current) ALACSONYABB, mint a régi állás ($previous). Ez szokatlan, és leolvasási vagy beviteli hibára utalhat.\n\nCsak akkor mentsd, ha az érték valóban helyes (pl. mérőóracsere). A megerősített figyelmeztetés megjelenik a jegyzőkönyvben.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'A(z) $type mérőóra-állása törlésre kerül.';
  }

  @override
  String get metersDeleteTitle => 'Törlöd a mérőóra-állást?';

  @override
  String get metersEditTitle => 'Mérőóra-állás szerkesztése';

  @override
  String get metersEmpty => 'Még nincsenek rögzített mérőóra-állások.';

  @override
  String get metersInvalidReading =>
      'Kérlek, adj meg érvényes új mérőóra-állást.';

  @override
  String get metersNoPhoto => 'Nincs fotó';

  @override
  String get metersNumberLabel => 'Mérőóraszám';

  @override
  String metersNumberSuffix(String number) {
    return 'Sz. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Régi: $old · Új: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotó';

  @override
  String get metersPhotoPresent => 'Van fotó';

  @override
  String get metersPreviousLabel => 'Régi állás (opcionális)';

  @override
  String get metersTitle => 'Mérőóra-állások';

  @override
  String get metersTypeElectricity => 'Áram';

  @override
  String get metersTypeGas => 'Gáz';

  @override
  String get metersTypeHeating => 'Fűtés';

  @override
  String get metersTypeLabel => 'Mérőóra típusa';

  @override
  String get metersTypeOther => 'Egyéb';

  @override
  String get metersTypeWaterCold => 'Hideg víz';

  @override
  String get metersTypeWaterWarm => 'Meleg víz';

  @override
  String get metersUnitLabel => 'Mértékegység';

  @override
  String get metersWarningLine => '⚠ A figyelmeztetés megerősítve';

  @override
  String get moneyEnterAmount => 'Kérlek, adj meg egy összeget';

  @override
  String get moneyInvalidAmount => 'Érvénytelen összeg (pl. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Az összeg nem lehet negatív';

  @override
  String get moreAboutText =>
      'Offline-first · nincs fiók · nincsenek hirdetések · nincs követés. Minden adat ezen a készüléken marad; az alkalmazás az internetet csak a frissítés ellenőrzéséhez használja.';

  @override
  String get moreBackupSubtitle =>
      'Titkosított .utvault mentés létrehozása vagy visszaállítása';

  @override
  String get moreLegalSubtitle =>
      'Felelősségi megjegyzések, határidők, adatvédelem';

  @override
  String get moreSearchSubtitle => 'Keresés az összes modulban (helyi, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Megjelenés, emlékeztetők, fotóimportálás';

  @override
  String get moreStorageSubtitle =>
      'Tárhelyhasználat és fájlellenőrzés megtekintése';

  @override
  String get moreTemplatesSubtitle =>
      'Önéletrajz, felmondások, számla és egyebek — válassz dizájnt, töltsd ki, mentsd PDF-ként';

  @override
  String get moreTemplatesTitle => 'Sablonok és önéletrajz';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nÖsszeg: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Módosítás';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'A(z) „$title“ ügy a fotóbejegyzéseivel együtt végleg törlésre kerül.';
  }

  @override
  String get moveCaseDeleteTitle => 'Törlöd az ügyet?';

  @override
  String get moveCaseDeleteTooltip => 'Ügy törlése';

  @override
  String get moveCaseFallbackTitle => 'Ügy';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opcionális: számla/vásárlási bizonylat csatolása';

  @override
  String get moveCaseNoLink => 'Nincs csatolás';

  @override
  String get moveCaseNoReceiptLinked => 'Nincs bizonylat csatolva';

  @override
  String get moveCaseNotFound => 'Az ügy nem található.';

  @override
  String get moveCasePhotoImportFailed => 'A fotót nem sikerült importálni';

  @override
  String get moveCasePhotoRemoveTooltip => 'Fotó eltávolítása';

  @override
  String get moveCasePhotosLoadFailed => 'A fotókat nem sikerült betölteni';

  @override
  String get moveCasePickReceiptTitle => 'Bizonylat kiválasztása';

  @override
  String get moveCaseSectionPhotos => 'Fotók';

  @override
  String get moveCaseSectionReceipt => 'Vásárlási bizonylat a széfből';

  @override
  String get moveCaseStatusClosed => 'lezárva';

  @override
  String get moveCaseStatusInProgress => 'folyamatban';

  @override
  String get moveCaseStatusOpen => 'nyitott';

  @override
  String get moveCaseStatusResolved => 'elintézve';

  @override
  String get moveCaseTypeDamage => 'Kár';

  @override
  String get moveCaseTypeReturn => 'Visszaküldés';

  @override
  String get moveCaseVaultError => 'A széfet nem sikerült betölteni.';

  @override
  String get moveCaseVaultLoading => 'Széf betöltése …';

  @override
  String get moveCasesAddLabel => 'Ügy';

  @override
  String get moveCasesCreate => 'Létrehozás';

  @override
  String get moveCasesCreateTitle => 'Ügy létrehozása';

  @override
  String get moveCasesEmpty =>
      'Még nincsenek ügyek. A visszaküldéseket és károkat itt rögzítsd — fotókkal és a széfből származó vásárlási bizonylattal.';

  @override
  String get moveCasesFieldAmount => 'Összeg (opcionális)';

  @override
  String get moveCasesFieldDescription => 'Leírás';

  @override
  String get moveCasesFieldTitle => 'Cím *';

  @override
  String get moveCasesTitle => 'Visszaküldések és károk';

  @override
  String get moveDetailBoxesSubtitle =>
      'Dobozok létrehozása, tárgyak rögzítése, állapot karbantartása';

  @override
  String get moveDetailBoxesTitle => 'Dobozok';

  @override
  String get moveDetailCasesSubtitle =>
      'Ügyek fotókkal, állapottal és a széfből származó vásárlási bizonylattal';

  @override
  String get moveDetailChecklistSubtitle =>
      'Német költözési ellenőrzőlista a költözés napjához viszonyított határidőkkel';

  @override
  String get moveDetailCostsSubtitle =>
      'Költözési költségek költségkeret-haladási sávval és bizonylatokkal';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'A(z) „$title“ költözés az összes dobozával, tárgyával, ellenőrzőlista-pontjával és költségével együtt végleg törlésre kerül.';
  }

  @override
  String get moveDetailDeleteTitle => 'Törlöd a költözést?';

  @override
  String get moveDetailFindSubtitle =>
      'Tárgy keresése — hely, célhelyiség és állapot egy pillantásra';

  @override
  String get moveDetailFindTitle => 'Hol van …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Honnan: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Leltár becsült értékekkel PDF-ként exportálva';

  @override
  String get moveDetailLabelsSubtitle => 'A4-es ív vágójelekkel PDF-ként';

  @override
  String get moveDetailMovingDayOpen => 'Költözés napja nyitott';

  @override
  String get moveDetailScanSubtitle =>
      'Címke beolvasása — a doboz közvetlenül megnyílik (offline)';

  @override
  String get moveDetailTitle => 'Költözés';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Doboz $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nSzétszerelés: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Ajtószélesség $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Adj meg egy keresőszót — a keresés dobozokban, tárgyakban és azok megjegyzéseiben történik (az ajtószélességet, lépcsőházat és szétszerelést is beleértve). Minden offline.';

  @override
  String get moveFindFieldLabel => 'Tárgy, helyiség vagy megjegyzés keresése';

  @override
  String get moveFindHintExample => 'pl. fúrógép, konyha, lépcsőház';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Hely: ';

  @override
  String get moveFindNoRoom => 'nincs célhelyiség';

  @override
  String moveFindNotFound(String query) {
    return 'Nincs találat erre: „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Célhelyiség: $room';
  }

  @override
  String get moveFindSearchFailed => 'A keresést nem sikerült végrehajtani.';

  @override
  String moveFindStairs(String note) {
    return '\nLépcsőház/bejárat: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Állapot: $status';
  }

  @override
  String get moveFindTitle => 'Hol van …?';

  @override
  String get moveFormBudgetLabel => 'Költségkeret (opcionális)';

  @override
  String get moveFormChecklistNote =>
      'Létrehozáskor a német költözési ellenőrzőlista a költözés napjához viszonyított relatív határidőkkel automatikusan elkészül.';

  @override
  String get moveFormEditTitle => 'Költözés szerkesztése';

  @override
  String get moveFormInvalidAmount => 'Érvénytelen összeg';

  @override
  String get moveFormMovingDayLabel => 'Költözés napja';

  @override
  String get moveFormMovingDayUnset =>
      'Még nincs megadva (az ellenőrzőlista határidőihez szükséges)';

  @override
  String get moveFormNewAddress => 'Új cím';

  @override
  String get moveFormNewTitle => 'Új költözés';

  @override
  String get moveFormOldAddress => 'Régi cím';

  @override
  String get moveFormSaving => 'Mentés …';

  @override
  String get moveFormTitleLabel => 'Cím *';

  @override
  String get moveFormTitleRequired => 'Kérlek, adj meg egy címet';

  @override
  String get moveListAddLabel => 'Költözés';

  @override
  String get moveListEmpty =>
      'Még nincs költözés.\nHozz létre egy költözést — a német költözési ellenőrzőlista automatikusan elkészül határidőkkel.';

  @override
  String get moveListTitle => 'Költözések';

  @override
  String moveListToAddress(String address) {
    return 'Hová: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Költözés napja: $date';
  }

  @override
  String get moveMovingDayOpen => 'A költözés napja még nyitott';

  @override
  String get moveNotFound => 'A költözés nem található.';

  @override
  String get moveSectionStatus => 'Állapot';

  @override
  String get moveStatusActive => 'Aktív';

  @override
  String get moveStatusArchived => 'Archiválva';

  @override
  String get moveStatusDone => 'Befejezve';

  @override
  String get moveStatusPlanning => 'Tervezés alatt';

  @override
  String get navHandover => 'Átadás';

  @override
  String get navMore => 'Továbbiak';

  @override
  String get navMove => 'Költözés';

  @override
  String get navStart => 'Kezdőlap';

  @override
  String get navVault => 'Széf';

  @override
  String get notifyChannelDescription =>
      'Emlékeztetők felmondási és lejárati határidőkre (helyben, szerver nélkül).';

  @override
  String get notifyChannelName => 'Határidő-emlékeztetők';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Határidő: $title';
  }

  @override
  String get notifyDepositBody =>
      'A kaució visszafizetésére saját magad által beállított határidő elérkezett — ellenőrizd az állapotot.';

  @override
  String get notifyDepositTitle => 'Kaució: visszafizetés esedékes';

  @override
  String get notifyExpiryBody =>
      'Egy szerződés/dokumentum hamarosan lejár — ellenőrizd most.';

  @override
  String get notifyGuaranteeBody =>
      'A bejegyzett jótállás vége közeledik — saját megadás, nem jogi tanácsadás.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Jótállás (saját megadás) lejár: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Az utolsó felmondási nap közeledik — ellenőrizd most.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Felmondás legkésőbb: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'A mellékköltség-elszámolásra saját magad által beállított határidő elérkezett — ellenőrizd az állapotot.';

  @override
  String get notifyUtilitiesTitle => 'Mellékköltség-elszámolás: határidő';

  @override
  String get notifyWarrantyBody =>
      'A bejegyzett garancia hamarosan lejár — ellenőrizd most.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garancia lejár: $title';
  }

  @override
  String get offlineNote =>
      'Minden a készülékeden marad — internet csak a frissítés ellenőrzéséhez, nincs fiók, nincsenek hirdetések.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString nap',
      one: '1 nap',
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
      other: '$valueString hónap',
      one: '1 hónap',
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
      other: '$valueString hét',
      one: '1 hét',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Tovább';

  @override
  String get onboardingPage1Text =>
      'Az UmzugTresorhoz nem kell fiók és felhő. Minden funkció ezen a készüléken fut, és minden adat itt marad. Az alkalmazás az internetet csak a frissítés ellenőrzéséhez használja — egy kis verziófájlhoz, anélkül hogy adat hagyná el a készülékedet.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Átadás-átvételi jegyzőkönyvek hash-lánccal és aláírásokkal, dobozok QR-címkékkel és szkennerrel, ellenőrzőlista határidőkkel — plusz a Széf dokumentumokhoz, előfizetésekhez és a vészhelyzeti kártyához.';

  @override
  String get onboardingPage2Title => 'Átadás, költözés, széf';

  @override
  String get onboardingPage3Text =>
      'Mivel semmi sincs felhőben, az adataidat te magad biztosítod: titkosított .utvault fájlként a jelszavaddal. Elveszett jelszó = elveszett biztonsági mentés. Készíts rendszeresen mentést a „Továbbiak → Biztonsági mentés“ alatt.';

  @override
  String get onboardingPage3Title => 'A biztonsági mentés a te feladatod';

  @override
  String get onboardingSkip => 'Kihagyás';

  @override
  String get onboardingStart => 'Kezdjük';

  @override
  String get onboardingWelcome => 'Üdvözlünk';

  @override
  String get pdfApply => 'Alkalmazás';

  @override
  String get pdfBackgroundLabel => 'Háttér:';

  @override
  String get pdfBold => 'Félkövér';

  @override
  String get pdfColorBlack => 'Fekete';

  @override
  String get pdfColorBlue => 'Kék';

  @override
  String get pdfColorChoose => 'Szín választása';

  @override
  String get pdfColorFieldLabel => 'Szín';

  @override
  String get pdfColorGreen => 'Zöld';

  @override
  String get pdfColorGrey => 'Szürke';

  @override
  String get pdfColorLabel => 'Szín:';

  @override
  String get pdfColorPicker => 'Színválasztó';

  @override
  String get pdfColorRed => 'Piros';

  @override
  String get pdfColorSampled => 'A szín az oldalról átvéve.';

  @override
  String get pdfColorWhite => 'Fehér';

  @override
  String get pdfColorYellow => 'Sárga';

  @override
  String get pdfContinueToPlacement => 'Tovább az elhelyezéshez';

  @override
  String get pdfCoverApplied =>
      'A terület lefedve (új munkafájl). Most szöveg vagy kép helyezhető el ezen a helyen, vagy az eredmény exportálható.';

  @override
  String get pdfCoverArea => 'Terület lefedése';

  @override
  String get pdfCoverFailed => 'A lefedés sikertelen';

  @override
  String get pdfCoverImageHere => 'Kép elhelyezése ide';

  @override
  String get pdfCoverInfoBody =>
      'A téglalap színesen átfestésre kerül. Az alatta lévő tartalom a fájlban megmarad és másolható — a végleges eltávolításhoz kérlek, használd a „Valódi kitakarást“.';

  @override
  String get pdfCoverInfoTitle => 'Csak vizuális lefedés';

  @override
  String get pdfCoverPhotoHint =>
      'Megjegyzés: fotókon vagy mintákon a lefedés látható lehet. Ilyen helyekre a „Kitakarás“ a tisztább választás.';

  @override
  String get pdfCoverPlaceTextTitle => 'Szöveg elhelyezése erre a helyre';

  @override
  String get pdfCoverTextHere => 'Szöveg elhelyezése ide';

  @override
  String get pdfDragAreaHint =>
      'Húzz ki egy területet az ujjaddal vagy az egérrel:';

  @override
  String get pdfDuplicate => 'Duplikálás';

  @override
  String get pdfEditAddTextBlock => 'Szövegblokk hozzáadása';

  @override
  String get pdfEditAllHidden => 'Minden elem rejtett.';

  @override
  String get pdfEditApplyElements => 'Elemek írása az oldalra';

  @override
  String get pdfEditApplyFailed => 'Az alkalmazás sikertelen';

  @override
  String get pdfEditElementsHeading => 'Elemek (rajzolási sorrend):';

  @override
  String get pdfEditElementsMode => 'Elemek';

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
      other: '$countString elem',
      one: '1 elem',
    );
    return '$_temp0 a(z) $pageString. oldalra írva (új fájl).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'A betűtípus a lehető leghasonlóbban kerül újraalkotásra. Az eredeti betűtípus csak részben található meg a fájlban, és nem használható fel pontosan.';

  @override
  String get pdfEditInfoBody =>
      '„Sor szerkesztése“: koppints egy szövegsorra, és cseréld le vizuálisan — az eredeti szöveg a fájlban megmarad, és továbbra is megtalálható és másolható; végleges eltávolítás csak a „Kitakarással“ lehetséges. „Elemek“: új szöveg, képek és aláírások elhelyezése az oldalon. Az aláírás képként kerül beszúrásra — nem digitális (kriptográfiai) aláírás.';

  @override
  String get pdfEditInfoTitle => 'Két út egy oldalon';

  @override
  String get pdfEditLineMode => 'Sor szerkesztése';

  @override
  String get pdfEditLineReplaced =>
      'Sor lecserélve (új fájl). Az eredeti szöveg a fájlban megmarad és másolható.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString szövegsor felismerve — koppints egy sorra.',
      one: '1 szövegsor felismerve — koppints egy sorra.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'A hosszabb helyettesítő szöveg nem törik automatikusan úgy, mint a Wordben. Csere után ellenőrizd, hogy minden elfér-e az oldalon.';

  @override
  String get pdfEditNewLineText => 'Új sorszöveg';

  @override
  String get pdfEditNoLineHere => 'Nincs szövegsor ezen a helyen.';

  @override
  String get pdfEditNoTextLayer =>
      'Ennek az oldalnak nincs szövegrétege (szkennelés) — sorszerkesztés nem lehetséges, elemek igen.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Eredeti: $fontName → újrarajzolva mint $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Az oldalt nem sikerült betölteni';

  @override
  String get pdfEditReplaceAction => 'Csere';

  @override
  String get pdfEditReplaceLineTitle => 'Sor cseréje (vizuálisan)';

  @override
  String get pdfEditShowLines => 'Felismerett sorok megjelenítése';

  @override
  String get pdfEditTitle => 'Oldal szerkesztése';

  @override
  String get pdfEditToggleVisibility => 'Megjelenítés/elrejtés';

  @override
  String get pdfEditUnknownFont => 'ismeretlen betűtípus';

  @override
  String get pdfEnterText => 'Kérlek, adj meg egy szöveget.';

  @override
  String get pdfExportCancelled => 'Az export megszakadt.';

  @override
  String get pdfExportCancelledShort => 'Megszakítva.';

  @override
  String get pdfExportCurrent => 'Jelenlegi állapot exportálása';

  @override
  String get pdfExportCurrentSaved => 'A jelenlegi állapot elmentve.';

  @override
  String get pdfExportCurrentShared => 'A jelenlegi állapot megosztva.';

  @override
  String get pdfExportFileSaved => 'Fájl elmentve.';

  @override
  String get pdfExportFileShared => 'A fájl megosztva.';

  @override
  String get pdfExportNewPdfSaved => 'Új PDF elmentve.';

  @override
  String get pdfExportNewPdfShared => 'Az új PDF megosztva.';

  @override
  String get pdfExportPdfSaved => 'PDF elmentve.';

  @override
  String get pdfExportPdfShared => 'A PDF megosztva.';

  @override
  String get pdfExportRedactedSaved => 'Kitakart PDF elmentve.';

  @override
  String get pdfExportRedactedShared => 'A kitakart PDF megosztva.';

  @override
  String get pdfExportResult => 'Eredmény exportálása';

  @override
  String get pdfExportResultInAppFolder =>
      'Az eredmény az alkalmazás mappájában található (az export megszakadt).';

  @override
  String get pdfExportStampedSaved => 'Bélyegzett PDF elmentve.';

  @override
  String get pdfExportStampedShared => 'A bélyegzett PDF megosztva.';

  @override
  String get pdfEyedropper => 'Pipetta';

  @override
  String get pdfImage => 'Kép';

  @override
  String get pdfItalic => 'Dőlt';

  @override
  String get pdfLine => 'Vonal';

  @override
  String get pdfLoadFailed => 'A PDF-et nem sikerült beolvasni';

  @override
  String get pdfLock => 'Lezárás';

  @override
  String get pdfMoveDown => 'Lefelé';

  @override
  String get pdfMoveUp => 'Felfelé';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · $pageString. oldal';
  }

  @override
  String get pdfObjectsAnnotations => 'Annotációk';

  @override
  String get pdfObjectsEmptyBody =>
      'Ez a PDF nem tartalmaz annotációkat és űrlapmezőket.';

  @override
  String get pdfObjectsEmptyTitle => 'Nincsenek objektumok';

  @override
  String get pdfObjectsFormFields => 'Űrlapmezők';

  @override
  String get pdfObjectsInfoBody =>
      'Az eltávolított objektumok az eredményben valóban eltűnnek (nem átfestés). Az űrlapmezők nem jelennek meg külön annotációként — a widget-annotációjuk a mezővel együtt eltávolításra kerül.';

  @override
  String get pdfObjectsInfoTitle => 'Annotációk és űrlapmezők';

  @override
  String get pdfObjectsLoadFailed => 'Az objektumokat nem sikerült beolvasni';

  @override
  String get pdfObjectsRemoveConfirm => 'Eltávolítás';

  @override
  String get pdfObjectsRemoveFailed => 'Az eltávolítás sikertelen';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objektum kerül eltávolításra egy új munkamásolatból. Az eredeti változatlan marad.',
      one:
          '1 objektum kerül eltávolításra egy új munkamásolatból. Az eredeti változatlan marad.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kijelölés eltávolítása ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Eltávolítod az objektumokat?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objektum eltávolítva (új munkafájl). Exportáld az eredményt, ha minden rendben.',
      one:
          '1 objektum eltávolítva (új munkafájl). Exportáld az eredményt, ha minden rendben.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Objektumok eltávolítása';

  @override
  String get pdfObjectsUnnamed => '(név nélkül)';

  @override
  String get pdfPageColon => 'Oldal:';

  @override
  String get pdfPageLoadFailed => 'Az oldalt nem sikerült megjeleníteni';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$pageString. oldal';
  }

  @override
  String get pdfPagesApplyOrder => 'Sorrend alkalmazása';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString oldal kerül eltávolításra a munkamásolatból (az eredeti változatlan marad).',
      one:
          '1 oldal kerül eltávolításra a munkamásolatból (az eredeti változatlan marad).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Kijelölés törlése';

  @override
  String get pdfPagesDeleteTitle => 'Törlöd az oldalakat?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oldal törölve.',
      one: '1 oldal törölve.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Az oldalak törlése, rendezése, forgatása és felosztása szerkezetileg működik — az oldalak szövege szöveg marad. Meglévő szöveg módosítása nem lehetséges. Az eredeti változatlan marad; a végén exportáld az eredményt.';

  @override
  String get pdfPagesInfoTitle => 'A szöveg megmarad';

  @override
  String get pdfPagesOrderApplied => 'Az új sorrend átvéve.';

  @override
  String get pdfPagesRotateFirst => 'Forgatás (első kijelölés)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'A(z) $pageString. oldal 90°-kal elforgatva.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oldal kiválasztva.',
      one: '1 oldal kiválasztva.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Felosztás a kijelölésnél';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'A(z) $startString–$endString. oldal tartománya külön fájlként elmentve.';
  }

  @override
  String get pdfPagesSplitShared => 'A tartomány megosztva.';

  @override
  String get pdfPagesTapToSelect => 'Koppints az oldalakra a kiválasztáshoz.';

  @override
  String get pdfPagesTitle => 'Oldalak kezelése';

  @override
  String get pdfPick => 'PDF kiválasztása';

  @override
  String pdfPickOther(String name) {
    return 'Másik PDF kiválasztása ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Kép elhelyezése';

  @override
  String get pdfPlaceTextTitle => 'Szöveg elhelyezése';

  @override
  String get pdfPlacementApply => 'Elhelyezés és exportálás új PDF-ként';

  @override
  String get pdfPlacementFailed => 'Az elhelyezés sikertelen';

  @override
  String get pdfPlacementHint =>
      'Húzd az elemet az ujjaddal, méretezd a jobb alsó sarokfogantyúval. Az eredeti változatlan marad — az eredmény új fájl.';

  @override
  String get pdfPlacementUnknownElement => 'Ismeretlen elem.';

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

    return 'Pozíció: $xString × $yString pt · Szélesség: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Téglalap színes lefedése, utána szöveg/kép elhelyezése';

  @override
  String get pdfProCreatePdf => 'PDF létrehozása';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Üres oldalak komponálása (szöveg, kép, alakzatok) és mentés a széfbe';

  @override
  String get pdfProCurrentDate => 'Aktuális dátum';

  @override
  String get pdfProEnterStampText =>
      'Kérlek, adj meg előbb egy bélyegszöveget.';

  @override
  String get pdfProFavorites => 'Kedvencek';

  @override
  String get pdfProFavoritesLoadFailed =>
      'A bélyeg-kedvenceket nem sikerült betölteni';

  @override
  String get pdfProInfoBody =>
      'A PDF Pro szerkezetileg működik: a meglévő szöveg megmarad és másolható. Őszinte korlát: a meglévő szöveg csak vizuálisan cserélhető (lefedés és újraírás) — az eredeti szöveg ilyenkor a fájlban marad; végleges eltávolítás csak a raszteres kitakarással lehetséges. Az eredeti mindig változatlan marad.';

  @override
  String get pdfProInfoTitle => 'Valódi szerkesztés szövegréteggel';

  @override
  String get pdfProManagePagesSubtitle =>
      'Törlés, átrendezés, forgatás, felosztás — előnézettel';

  @override
  String get pdfProManageSignatures => 'Tárolt aláírások kezelése';

  @override
  String get pdfProManageSignaturesSubtitle =>
      'Létrehozás, megtekintés, törlés';

  @override
  String get pdfProObjectsSubtitle =>
      'Annotációk és űrlapmezők listázása és törlése';

  @override
  String get pdfProPageEditor => 'Oldal szerkesztése (szerkesztő)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Sor megérintése és cseréje — vagy szöveg, képek és aláírások elhelyezése az oldalon';

  @override
  String get pdfProPageNumbers => 'Oldalszámok („X. oldal az Y-ból“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oldal',
      one: '1 oldal',
    );
    return 'Másik PDF kiválasztása ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotó vagy kép fájlból';

  @override
  String get pdfProPlaceSignature => 'Tárolt aláírás elhelyezése';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Újrafelhasználható aláírás beszúrása';

  @override
  String get pdfProPlaceStamp => 'Bélyeg elhelyezése';

  @override
  String get pdfProPlaceStampSubtitle =>
      'Szöveg keretben, pirosan vagy szürkén';

  @override
  String get pdfProPlaceTextSubtitle => 'Szabad szöveg mérettel és színnel';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Szöveg keresése, lefedése és újraírása — az eredeti szöveg a fájlban marad';

  @override
  String get pdfProSaveFavorite => 'Mentés kedvencként';

  @override
  String get pdfProStampAction => 'Bélyegzés';

  @override
  String get pdfProStampAllTitle => 'Bélyegzés minden oldalra';

  @override
  String get pdfProStampPages => 'Oldalszámok / dátum bélyegzése';

  @override
  String get pdfProStampPagesSubtitle => 'Minden oldalra, alul középen';

  @override
  String get pdfRectangle => 'Téglalap';

  @override
  String get pdfReplaceAnyway => 'Mégis csere';

  @override
  String get pdfReplaceApplyExport => 'Csere és exportálás új PDF-ként';

  @override
  String get pdfReplaceBgSampled => 'A háttérszín az oldalról átvéve.';

  @override
  String get pdfReplaceCaseSensitive => 'Kis- és nagybetűk megkülönböztetése';

  @override
  String get pdfReplaceEnterQuery => 'Kérlek, adj meg egy keresőszöveget.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Kérlek, adj meg egy helyettesítő szöveget.';

  @override
  String get pdfReplaceFailed => 'A csere sikertelen';

  @override
  String get pdfReplaceFontNote =>
      'A betűtípus a lehető leghasonlóbban kerül újraalkotásra. Az eredeti betűtípus csak részben található meg a fájlban, és nem használható fel pontosan. A hosszabb helyettesítő szöveg nem törik automatikusan úgy, mint a Wordben — csere után ellenőrizd, hogy minden elfér-e az oldalon.';

  @override
  String get pdfReplaceFontSizePositive =>
      'A betűméretnek 0-nál nagyobbnak kell lennie.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString találat. Koppints egy megjelölt találatra a cseréhez.',
      one: '1 találat. Koppints egy megjelölt találatra a cseréhez.',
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
      other: '$countString találat ezen az oldalon',
      one: '1 találat ezen az oldalon',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Az új szöveg a lefedett helyre kerül. Az eredeti szöveg a fájlban megmarad, és továbbra is megtalálható és másolható. A szöveg végleges eltávolításához használd a „Kitakarást“.';

  @override
  String get pdfReplaceInfoTitle => 'Vizuális csere';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nincs találat erre: „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nincs találat erre: „$query“. Megjegyzés: a(z) $pages. oldal(ak)nak nincs szövegrétege (szkennelés) — ott nem lehet keresni.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' A(z) $pages. oldal(ak)nak nincs szövegrétege (szkennelés), és nem kerültek átkutatásra.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nA csere ezáltal felismerhető marad a dokumentumban. Mégis cseréled?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'A csere esetleg feltűnő lesz';

  @override
  String get pdfReplaceReplacementLabel => 'Helyettesítő szöveg';

  @override
  String get pdfReplaceSearchLabel => 'Keresőszöveg';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Kérlek, válassz ki előbb egy találatot.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Kiválasztva: „$text“ ($pageString. oldal';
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
  String get pdfReplaceTitle => 'Szöveg cseréje (vizuálisan)';

  @override
  String get pdfSaveSafTooltip => 'PDF mentése (SAF)';

  @override
  String get pdfSaved => 'PDF elmentve.';

  @override
  String get pdfSearchButton => 'Keresés';

  @override
  String get pdfSearchFailed => 'A keresés sikertelen';

  @override
  String pdfSelectedElement(String label) {
    return 'Kiválasztva: $label';
  }

  @override
  String get pdfShareTooltip => 'PDF megosztása';

  @override
  String get pdfShared => 'A PDF megosztva.';

  @override
  String get pdfSignature => 'Aláírás';

  @override
  String get pdfSizePtLabel => 'Méret (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Méret: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Koppints az oldalra …';

  @override
  String get pdfText => 'Szöveg';

  @override
  String get pdfTextColorLabel => 'Szövegszín:';

  @override
  String get pdfToolsCompress => 'PDF tömörítése';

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

    return 'Az eredmény ($resultBytesString bájt) nem kisebb, mint az eredeti ($originalBytesString bájt). Semmi nem került exportálásra — az eredeti marad a jobb fájl.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Oldalak újrakódolása képként — őszintén, méret-összehasonlítással';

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

    return 'Tömörítve: $originalBytesString → $resultBytesString bájt.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Aláírás beágyazása';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Tárolt vagy új aláírás szabad elhelyezése az oldalon (nem minősített aláírás)';

  @override
  String get pdfToolsHowBody =>
      'Az oldalak a készüléken képként kerülnek feldolgozásra. Az eredmény egy új PDF szövegréteg nélkül (az oldalak nem kereshetők) és az eredeti metaadatai nélkül. Az eredeti mindig változatlan marad.';

  @override
  String get pdfToolsHowTitle => 'Így működnek az eszközök';

  @override
  String get pdfToolsMerge => 'PDF-ek egyesítése';

  @override
  String get pdfToolsMergeSubtitle =>
      'Több PDF egy PDF-be, a választott sorrendben';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Egyesítve: $countString PDF → új fájl létrehozva.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Szöveg, bélyegek és képek elhelyezése, oldalak kezelése — a szövegréteg megmarad';

  @override
  String get pdfToolsProcessing =>
      'Feldolgozás folyamatban — a nagy PDF-eknek kell egy pillanat.';

  @override
  String get pdfToolsRedact => 'Valódi kitakarás (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'A területek pixelként kerülnek eltávolításra — nem csak átfestésre';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Aláírások egyszeri megrajzolása és tetszőleges gyakoriságú használata';

  @override
  String get pdfToolsSelectAtLeastTwo =>
      'Kérlek, válassz ki legalább 2 PDF-et.';

  @override
  String get pdfToolsTitle => 'PDF-eszközök';

  @override
  String get pdfUnlock => 'Feloldás';

  @override
  String get redactApply => 'Alkalmazás';

  @override
  String get redactApplyExport => 'Kitakarás és exportálás új PDF-ként';

  @override
  String get redactConfirmLabel => 'Kitakarás';

  @override
  String get redactConfirmMessage =>
      'A megjelölt területek az oldal raszteres másolatán tartósan, pixelként feketednek ki. Az eredmény egy új PDF szövegréteg nélkül; az eredeti változatlan marad. Továbbadás előtt ellenőrizd az eredményt.';

  @override
  String get redactConfirmTitle => 'Valóban kitakarod?';

  @override
  String get redactDeleteProfileTooltip => 'Profil törlése';

  @override
  String get redactDragHint =>
      'Húzz ki területeket az ujjaddal vagy az egérrel:';

  @override
  String get redactFailed => 'A kitakarás sikertelen';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString területe',
      one: '1 területe',
    );
    return 'Az aktuális oldal jelenlegi területeit a profil $_temp0 váltja fel. A profilok oldalfüggetlenek (relatív koordináták): más formátumú oldalakon a területek relatíve azonos helyen vannak, de esetleg más tartalmat fednek — kitakarás előtt ellenőrizd a jelöléseket.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Alkalmazod a(z) „$name“ profilt?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'A(z) „$name“ profil sérült';
  }

  @override
  String get redactProfileDeleteFailed => 'A profilt nem sikerült törölni';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Valóban törlöd a(z) „$name“ profilt?';
  }

  @override
  String get redactProfileDeleteTitle => 'Törlöd a profilt?';

  @override
  String redactProfileEmpty(String name) {
    return 'A(z) „$name“ profilnak nincsenek területei.';
  }

  @override
  String get redactProfileNameLabel =>
      'Profilnév (pl. személyiigazolvány-másolat)';

  @override
  String get redactProfileSaveFailed => 'A profilt nem sikerült menteni';

  @override
  String get redactProfileSaveTitle => 'Profil mentése';

  @override
  String redactProfileSaved(String name) {
    return 'A(z) „$name“ profil elmentve.';
  }

  @override
  String get redactProfilesLoadFailed => 'A profilokat nem sikerült betölteni';

  @override
  String get redactProfilesNote =>
      'A profilok oldalfüggetlenek (relatív koordináták). Az alkalmazás felváltja az aktuálisan kiválasztott oldal területeit — mindig csak megerősítés után.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString terület',
      one: '1 terület',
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

    return '$indexString. terület';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'A(z) $indexString. terület megnevezése';
  }

  @override
  String get redactRemoveRegion => 'Terület eltávolítása';

  @override
  String get redactSaveRegionsAsProfile => 'Területek mentése profilként';

  @override
  String get redactSavedProfiles => 'Mentett profilok';

  @override
  String get redactTitle => 'Valódi kitakarás';

  @override
  String get redactVerifyButton => 'Kitakarás ellenőrzése (ellenőrző teszt)';

  @override
  String get redactVerifyCoveredTitle => 'Az eredetiben lefedett fogalmak:';

  @override
  String get redactVerifyFailed => 'Az ellenőrző teszt sikertelen';

  @override
  String get redactVerifyImportant =>
      'Fontos: a teszt a szövegréteget ellenőrzi. Amit magán a képen olvasható maradna, azt nem látja — továbbadás előtt vesd össze a fenti fogalomlistát az eredményképpel.';

  @override
  String get redactVerifyNoText =>
      'A kitakart területek alatt nem volt olvasható szöveg (pl. szkennelés szövegréteg nélkül) — a szövegteszt nem tudott fogalmakat ellenőrizni. Ellenőrizd magad az eredményképet.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Csak részben lefedve — kérlek, ellenőrizd az eredményképen: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Minden lefedett fogalom már nem található meg az eredményben.';

  @override
  String get redactVerifyRasterNote =>
      'Az eredmény egy raszteres kép szövegréteg nélkül — a fogalmak ott nem kereshetők és nem másolhatók.';

  @override
  String get redactVerifyTitle => 'A kitakarás ellenőrző tesztje';

  @override
  String redactVerifyWarning(String terms) {
    return 'Figyelmeztetés: ezek a fogalmak még megtalálhatók az eredményben: $terms';
  }

  @override
  String get redactWhyBody =>
      'Az egyszerű átfestés a szöveget a PDF-ben hagyja — másolható marad. Itt az oldal képként kerül megjelenítésre, és a területek pixelként kerülnek kicserélésre. Ár: az eredmény egy kép-PDF szövegréteg nélkül, és nem kereshető. Az eredeti mindig változatlan marad.';

  @override
  String get redactWhyTitle => 'Miért raszteres kitakarás?';

  @override
  String get reminderAddButton => 'Emlékeztető hozzáadása';

  @override
  String get reminderAnchorContractEnd => 'Szerződés vége';

  @override
  String get reminderAnchorFieldLabel => 'Hivatkozási pont';

  @override
  String get reminderAnchorNoticeDay => 'Felmondás napja';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset nappal $anchor előtt → hiányzik a hivatkozási dátum';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset nappal előtte → emlékeztető: $date';
  }

  @override
  String get reminderValueFieldLabel => 'Érték';

  @override
  String get reminderWholeNumberError =>
      'Kérlek, adj meg egy egész számot 1-től.';

  @override
  String get roomsAdd => 'Helyiség';

  @override
  String get roomsAddDefect => 'Hiba hozzáadása';

  @override
  String get roomsAddTitle => 'Helyiség hozzáadása';

  @override
  String get roomsConditionDefect => 'Hibák';

  @override
  String get roomsConditionHeader => 'Állapot';

  @override
  String roomsConditionLine(String condition) {
    return 'Állapot: $condition';
  }

  @override
  String get roomsConditionOk => 'rendben';

  @override
  String get roomsConditionOpen => 'nyitott';

  @override
  String get roomsConditionUninspected => 'nincs ellenőrizve';

  @override
  String get roomsDefectCostHelper =>
      'A kiköltözéskori kaucióelszámoláshoz; üres = nincs számszerűsítve.';

  @override
  String get roomsDefectCostInvalid => 'Érvénytelen összeg (pl. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Javítási költség (opcionális)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'A(z) „$title“ hiba az összes fotójával együtt törlésre kerül.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Törlöd a hibát?';

  @override
  String get roomsDefectDeleteTooltip => 'Hiba törlése';

  @override
  String get roomsDefectDescLabel => 'Leírás';

  @override
  String get roomsDefectEditTitle => 'Hiba szerkesztése';

  @override
  String get roomsDefectTitleLabel => 'Megnevezés *';

  @override
  String get roomsDefectsHeader => 'Hibák';

  @override
  String get roomsDeleteRoom => 'Helyiség törlése';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'A(z) „$name“ helyiség az összes hibájával és fotójával együtt törlésre kerül.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Törlöd a helyiséget?';

  @override
  String get roomsEmpty => 'Nincsenek helyiségek.';

  @override
  String get roomsNameLabel => 'Helyiség neve';

  @override
  String get roomsNoDefects => 'Nincsenek hibák ebben a helyiségben.';

  @override
  String get roomsNotFound => 'A helyiség nem található.';

  @override
  String get roomsPhotoImportFailed => 'A fotót nem sikerült importálni';

  @override
  String get roomsPhotosLoadFailed => 'A fotókat nem sikerült betölteni';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Javítási költség: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Javítási költség: nincs számszerűsítve';

  @override
  String get roomsRoom => 'Helyiség';

  @override
  String get roomsTitle => 'Helyiségek és hibák';

  @override
  String get save => 'Mentés';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ez a doboz nem található ($boxNumberString. doboz).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Idegen QR-kód (nem kerül végrehajtásra):\n$code';
  }

  @override
  String get scanHint =>
      'Tartsd egy doboz címkéjét a keretbe — a doboz közvetlenül megnyílik. Teljesen offline működik.';

  @override
  String get scanTitle => 'QR-kód beolvasása';

  @override
  String get scanTorchTooltip => 'Zseblámpa';

  @override
  String get search => 'Keresés';

  @override
  String get searchBoxGone => 'A doboz már nem létezik.';

  @override
  String get searchBoxItems => 'Doboz tartalma';

  @override
  String get searchBoxes => 'Dobozok';

  @override
  String get searchChecklist => 'Ellenőrzőlista';

  @override
  String get searchDocuments => 'Dokumentumok';

  @override
  String get searchEmptyPrompt =>
      'Adj meg egy keresőszót az összes modul átkutatásához.';

  @override
  String get searchEntryGone => 'A bejegyzés már nem létezik.';

  @override
  String get searchFieldLabel => 'Keresés';

  @override
  String get searchHandovers => 'Átadások';

  @override
  String get searchHintExample =>
      'pl. konyhai robotgép, bérleti szerződés, lakcímbejelentés …';

  @override
  String get searchLedger => 'Könyvelési tételek';

  @override
  String get searchLocalNote =>
      'A keresés teljes egészében ezen a készüléken fut (FTS5-index). Semmilyen adat nem kerül elküldésre.';

  @override
  String get searchNoDetailPage => 'Ehhez a találathoz nincs részletes oldal.';

  @override
  String searchNoResults(String query) {
    return 'Nincs találat erre: „$query“.';
  }

  @override
  String get searchOther => 'Egyéb';

  @override
  String get searchSubscriptions => 'Előfizetések és szerződések';

  @override
  String get searchTaskGone => 'A feladat már nem létezik.';

  @override
  String get searchTemplateDrafts => 'Sablonpiszkozatok';

  @override
  String get seedItemBroadcastFee => 'Műsorszolgáltatási díj átjelentése';

  @override
  String get seedItemCarInsurance =>
      'Autó átjelentése (ha van), biztosításoknál cím módosítása';

  @override
  String get seedItemDefrostFridge =>
      'Hűtő leolvasztása, fagyasztott élelmiszerek elfogyasztása';

  @override
  String get seedItemDepositReturn =>
      'Régi lakás kaució-visszafizetésének nyomon követése';

  @override
  String get seedItemDepositReturnDesc =>
      'Dokumentáld az átadás kauciónyilvántartásában.';

  @override
  String get seedItemHandoverProtocol =>
      'Átadás-átvételi jegyzőkönyv a régi és az új lakáshoz fotókkal és aláírással';

  @override
  String get seedItemInternet =>
      'Internet/telefon átjelentése vagy új szerződés kötése';

  @override
  String get seedItemKeyHandoverDates =>
      'Kulcsátadási időpontok egyeztetése régi/új';

  @override
  String get seedItemLeaseSigned =>
      'Új lakás bérleti szerződése aláírva, kaució tisztázva';

  @override
  String get seedItemMailForwarding =>
      'Postai utánküldési kérelem beállítása a postán';

  @override
  String get seedItemMeterPhotos => 'Régi lakás mérőóra-állásainak lefotózása';

  @override
  String get seedItemMeterPhotosDesc =>
      'A legjobb közvetlenül az Átadás modulban rögzíteni.';

  @override
  String get seedItemMovers =>
      'Költöztető cég/szállítás lefoglalása vagy segítők szervezése';

  @override
  String get seedItemMovingDay =>
      'Költözés napja: dobozok számolása, QR-beolvasás be- és kipakoláskor';

  @override
  String get seedItemNamePlates =>
      'Névtáblák a csengőre/postaládára, lakás ellenőrzése hibákra';

  @override
  String get seedItemNotifyAddress =>
      'Munkáltató, egészségbiztosító, bank tájékoztatása az új címről';

  @override
  String get seedItemPackingSupplies =>
      'Dobozok, csomagolóanyag, címkék beszerzése; selejtezés';

  @override
  String get seedItemRegistration => 'Lakcímbejelentés a kormányablaknál';

  @override
  String get seedItemRegistrationDesc =>
      'Szokásos határidő: a beköltözés után 14 nap — kérlek, ellenőrizd helyben.';

  @override
  String get seedItemStandingOrders =>
      'Állandó megbízások és előfizetések ellenőrzése új cím/költségek szempontjából';

  @override
  String get seedItemTerminateOld =>
      'Régi lakás határidőben történő felmondása';

  @override
  String get seedItemTerminateOldDesc =>
      'Ellenőrizd a határidőt a saját bérleti szerződésedben.';

  @override
  String get seedItemUnpackInventory =>
      'Minden doboz kipakolva? Leltár exportálása a lakásbiztosításhoz';

  @override
  String get seedItemUtilities => 'Áram/gáz: régi kijelentése, új bejelentése';

  @override
  String get seedItemUtilitiesDesc =>
      'Az átadás napján jegyezd fel a mérőóra-állásokat (Átadás modul).';

  @override
  String get seedKeyTypeBasement => 'Pince';

  @override
  String get seedKeyTypeFlat => 'Lakás';

  @override
  String get seedKeyTypeFrontDoor => 'Bejárati ajtó';

  @override
  String get seedKeyTypeGarage => 'Garázs';

  @override
  String get seedKeyTypeMailbox => 'Postaláda';

  @override
  String get seedKeyTypeOther => 'Egyéb';

  @override
  String get seedRoomBalcony => 'Erkély/terasz';

  @override
  String get seedRoomBasement => 'Pince';

  @override
  String get seedRoomBathroom => 'Fürdőszoba';

  @override
  String get seedRoomBedroom => 'Hálószoba';

  @override
  String get seedRoomGarage => 'Garázs/beálló';

  @override
  String get seedRoomHallway => 'Előszoba';

  @override
  String get seedRoomKidsRoom => 'Gyerekszoba';

  @override
  String get seedRoomKitchen => 'Konyha';

  @override
  String get seedRoomLivingRoom => 'Nappali';

  @override
  String get seedRoomOffice => 'Iroda';

  @override
  String get seedRoomStorage => 'Tárolóhelyiség';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Beállítások';

  @override
  String get settingsBackupReminderSubtitle =>
      'Figyelmeztetés, ha még soha vagy több mint 30 napja nem készült biztonsági mentés.';

  @override
  String get settingsBackupReminderTitle =>
      'Mentési emlékeztető a kezdőképernyőn';

  @override
  String get settingsBrowserOpenFailed =>
      'A böngészőt nem sikerült megnyitni — kérlek, nyisd meg kézzel a fenti címet.';

  @override
  String get settingsCheckUpdates => 'Frissítések keresése';

  @override
  String get settingsCopyDiagnostics => 'Diagnosztikai adatok másolása';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Az alkalmazás verzióját és a készülék adatait a vágólapra másolja. Semmi nem kerül automatikusan elküldésre.';

  @override
  String get settingsDiagnosticsCopied => 'Diagnosztikai adatok másolva.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nSémaverzió: $schemaString\nPlatform: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Teljesen letiltja a frissítés ellenőrzését: semmilyen internet-hozzáférés nem történik — a „Frissítések keresése“ esetén sem.';

  @override
  String get settingsForceOfflineTitle => 'Offline mód kényszerítése';

  @override
  String get settingsInstalledVersion => 'Telepített verzió';

  @override
  String get settingsLanguage => 'Nyelv';

  @override
  String get settingsLanguageHint =>
      'Az alkalmazás felületének nyelve. A „Rendszernyelv“ a készüléked nyelvét veszi át, ha támogatott, egyébként az angolt.';

  @override
  String get settingsLanguageSystem => 'Rendszernyelv';

  @override
  String get settingsOpenReleasePage => 'Kiadási oldal megnyitása';

  @override
  String get settingsReminderLeadEmpty =>
      'Kérlek, adj meg legalább egy érvényes előfutási időt.';

  @override
  String get settingsReminderLeadHelper =>
      'Pl. „14,3“ = 14 és 3 nappal a határidő előtt. Pontatlan riasztások használatosak (nem pontos ébresztő), az emlékeztetők kb. 09:00 órakor érkeznek.';

  @override
  String get settingsReminderLeadInvalid =>
      'Kérlek, csak egész számokat adj meg vesszővel elválasztva — nem mentve.';

  @override
  String get settingsReminderLeadLabel =>
      'Emlékeztető előfutás (nap, vesszővel elválasztva)';

  @override
  String get settingsReminderLeadSaved => 'Előfutás mentve.';

  @override
  String get settingsSectionAppearance => 'Megjelenés';

  @override
  String get settingsSectionDiagnostics => 'Diagnosztika';

  @override
  String get settingsSectionPhotos => 'Fotók';

  @override
  String get settingsSectionReminders => 'Emlékeztetők';

  @override
  String get settingsSectionUpdates => 'Frissítések';

  @override
  String get settingsStripExifSubtitle =>
      'Eltávolítja többek között a GPS-pozíciókat az importált fotókból. Fotónként módosítható az importálási párbeszédben.';

  @override
  String get settingsStripExifTitle =>
      'EXIF-adatok eltávolítása importáláskor (alapértelmezett)';

  @override
  String get settingsThemeDark => 'Sötét';

  @override
  String get settingsThemeLight => 'Világos';

  @override
  String get settingsThemeSystem => 'Rendszer alapértelmezett';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Elérhető a(z) $version verzió';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Elérhető a(z) $version verzió.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'A frissítés ellenőrzését a kényszerített offline mód letiltja.';

  @override
  String get settingsUpdateCheckFailed =>
      'Az ellenőrzés most nem lehetséges (nincs hálózat vagy a szerver nem érhető el) — az alkalmazás offline módban normálisan működik tovább.';

  @override
  String get settingsUpdateInfoText =>
      'Az alkalmazás teljesen offline működik. Csak a frissítés ellenőrzése használja az internetet: letölt egy kis verziófájlt és összehasonlítja a verziót — a készülékedről semmilyen adat nem kerül elküldésre. A frissítéseket te magad töltöd le a kiadási oldalról; az alkalmazás semmit nem telepít magától.';

  @override
  String get settingsUpdateUpToDate => 'Naprakész vagy.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Mégis aláírás';

  @override
  String get signBackToCheck => 'Vissza az ellenőrzéshez';

  @override
  String get signBothRequired =>
      'Mindkét aláírás szükséges (kérlek, valóban írj alá, ne csak koppints).';

  @override
  String get signChooseTitle => 'Aláírás választása';

  @override
  String get signClearSignature => 'Aláírás törlése';

  @override
  String get signConfirmMessage =>
      'Aláírás után a jegyzőkönyv lezáródik, és már nem módosítható. A hash-lánc befagyasztásra kerül. Javítások ezután csak új verzióként lehetségesek.';

  @override
  String get signConfirmTitle => 'Aláírod az átadást?';

  @override
  String signCreatedOn(String date) {
    return 'Létrehozva: $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'A(z) „$name“ aláírás a fájljaival együtt törlésre kerül. A már létrehozott PDF-ek változatlanok maradnak.';
  }

  @override
  String get signDeleteTitle => 'Törlöd az aláírást?';

  @override
  String get signDeleteTooltip => 'Aláírás törlése';

  @override
  String get signDeleted => 'Aláírás törölve.';

  @override
  String get signDisclaimerShort =>
      'Az aláírások egyszerű elektronikus aláírások, és nem minősülnek az eIDAS szerinti minősített elektronikus aláírásnak. A hash-lánc felismerhetővé teszi az utólagos módosításokat.';

  @override
  String get signDisclaimerTime =>
      'Megjegyzés: az időadatok a készülék órájából származnak, és nem hamisításbiztosak. Az aláírások nem minősülnek az eIDAS szerinti minősített elektronikus aláírásnak.';

  @override
  String get signDrawNew => 'Új rajzolása';

  @override
  String get signDrawNewEllipsis => 'Új rajzolása …';

  @override
  String get signDrawTitle => 'Aláírás rajzolása';

  @override
  String get signEmptyOrTooShort => 'Az aláírás üres vagy túl rövid.';

  @override
  String get signEmptyText =>
      'Még nincs tárolt aláírás.\nRajzolj egy aláírást, és használd tetszőleges gyakorisággal PDF-ekbe ágyazáshoz.';

  @override
  String get signFileMissing => 'A fájl hiányzik!';

  @override
  String get signImageNote =>
      'Az aláírás képként kerül beszúrásra. Ez nem digitális (kriptográfiai) aláírás.';

  @override
  String get signIncompleteText =>
      'Ezek a pontok még hiányoznak. Most visszatérhetsz az ellenőrzéshez, vagy tudatosan mégis aláírhatsz.';

  @override
  String get signIncompleteTitle => 'A jegyzőkönyv még hiányos';

  @override
  String get signInfoBody =>
      'Egyszer megrajzolod, és tetszőleges gyakorisággal elhelyezed PDF-oldalakon. Csak a vonásrajz tárolódik (átlátszóan) — ez nem az eIDAS szerinti minősített elektronikus aláírás.';

  @override
  String get signInfoTitle => 'Mire valók a tárolt aláírások?';

  @override
  String get signIntro =>
      'Mindkét fél közvetlenül a készüléken ír alá. Ezután kiszámításra kerül a hash-lánc, és az átadás lezáródik.';

  @override
  String signLandlordSignature(String name) {
    return 'A bérbeadó aláírása ($name)';
  }

  @override
  String get signNameHint => 'pl. A nevem';

  @override
  String get signNameLabel => 'Az aláírás neve';

  @override
  String get signNameRequired => 'Kérlek, adj meg egy nevet az aláíráshoz.';

  @override
  String get signNavSubtitleSigned => 'Aláírások és hash-lánc ellenőrzése';

  @override
  String get signNavSubtitleUnsigned =>
      'Bérlő és bérbeadó aláír, hash-lánc befagyasztása';

  @override
  String get signNoneYetLong =>
      'Még nincs tárolt aláírás — hozz létre előbb egyet a „Tárolt aláírások“ alatt.';

  @override
  String get signNoneYetShort =>
      'Még nincs tárolt aláírás — hozz létre előbb egyet.';

  @override
  String get signNowButton => 'Aláírás és lezárás most';

  @override
  String get signPadLabel => 'Aláírás';

  @override
  String get signPlaceTitle => 'Aláírás elhelyezése';

  @override
  String get signRenderFailed => 'Az aláírást nem sikerült megjeleníteni.';

  @override
  String get signSaved => 'Aláírás elmentve.';

  @override
  String get signSavedFile => 'Aláírás elmentve (SVG-fájl)';

  @override
  String get signSavedTitle => 'Tárolt aláírások';

  @override
  String get signSignedSubtitle => 'Ez az átadás le van zárva.';

  @override
  String get signSignedTitle => 'Aláírva';

  @override
  String get signSigningButton => 'Aláírás folyamatban …';

  @override
  String get signSuccess => 'Átadás aláírva és lezárva.';

  @override
  String signTenantSignature(String name) {
    return 'A bérlő aláírása ($name)';
  }

  @override
  String get signTitle => 'Aláírás';

  @override
  String get signUndoStroke => 'Utolsó vonás visszavonása';

  @override
  String get signViewTitle => 'Aláírások megtekintése';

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
      other: '$charsString karakter',
      one: '1 karakter',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString szó',
      one: '1 szó',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString sor',
      one: '1 sor',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 karakter';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ végleg törlésre kerül.';
  }

  @override
  String get storageDeleteExportTitle => 'Törlöd az exportot?';

  @override
  String get storageDeleteExportTooltip => 'Export törlése';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ végleg törlésre kerül. Ez nem vonható vissza.';
  }

  @override
  String get storageDeleteFileTitle => 'Törlöd a fájlt?';

  @override
  String get storageDeleteFileTooltip => 'Fájl törlése';

  @override
  String get storageEmptyReport => 'Nincs elérhető jelentés.';

  @override
  String get storageExportsSection => 'Exportok';

  @override
  String get storageHealthSubtitle =>
      'Kiterjesztett ellenőrzés: adatbázis, keresőindex, fájlok, hash-láncok, engedélyek, frissítési és offline állapot. Csak olvas; javítás csak kifejezett műveletre.';

  @override
  String get storageIntegrityError => 'Adatbázis-integritás: HIBA';

  @override
  String get storageIntegrityNote =>
      'PRAGMA integrity_check segítségével ellenőrizve. Hiba esetén kérlek, állíts vissza egy biztonsági mentést egy ép fájlból.';

  @override
  String get storageIntegrityOk => 'Adatbázis-integritás: rendben';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString médiafájl',
      one: '1 médiafájl',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nincsenek exportfájlok.';

  @override
  String get storageNoOrphans => 'Nem találhatók árvák.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hivatkozás nélküli fájl',
      one: '1 hivatkozás nélküli fájl',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ezeket a fájlokat már egyetlen bejegyzés sem használja. A törlés végleges.';

  @override
  String get storageOrphansSection => 'Hivatkozás nélküli médiafájlok (árvák)';

  @override
  String get storageTitle => 'Tárhely és integritás';

  @override
  String storageTotalSize(String size) {
    return 'Teljes méret: $size';
  }

  @override
  String get subAddTitle => 'Előfizetés hozzáadása';

  @override
  String get subAmountLabel => 'Összeg';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/hónap)';
  }

  @override
  String get subBillingLabel => 'Számlázás';

  @override
  String subCancelBySuffix(String date) {
    return '\nFelmondás eddig: $date';
  }

  @override
  String get subCycleHalfyearly => 'félévente';

  @override
  String get subCycleMonthly => 'havonta';

  @override
  String get subCycleQuarterly => 'negyedévente';

  @override
  String get subCycleWeekly => 'hetente';

  @override
  String get subCycleYearly => 'évente';

  @override
  String get subDeadlinePassedSuffix => ' — A határidő lejárt!';

  @override
  String subDeleteMessage(String title) {
    return 'A(z) „$title“ előfizetés törlésre kerül.';
  }

  @override
  String get subDeleteTitle => 'Törlöd az előfizetést?';

  @override
  String get subEditTitle => 'Előfizetés szerkesztése';

  @override
  String get subEmpty =>
      'Nincsenek rögzített előfizetések vagy szerződések.\nAdd meg a folyamatban lévő szerződéseidet, hogy szemmel tarthasd a havi és éves költségeket, valamint a felmondási időket.';

  @override
  String get subFab => 'Előfizetés';

  @override
  String subMarkCancelledMessage(String title) {
    return 'A(z) „$title“ előfizetés felmondottként kerül megjelölésre, és már nem számít bele a havi terhelésbe.';
  }

  @override
  String get subMarkCancelledTitle => 'Megjelölöd felmondottként?';

  @override
  String get subMarkCancelledTooltip => 'Megjelölés felmondottként';

  @override
  String get subMonthlyTotalTitle => 'Az összes előfizetés havi terhelése';

  @override
  String get subNextRenewalLabel =>
      'Következő meghosszabbítás / szerződés vége';

  @override
  String get subNotFound => 'Az előfizetés nem található.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Felmondás legkésőbb: $deadline (meghosszabbítás: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Felmondás eddig“ = meghosszabbítás mínusz felmondási idő.';

  @override
  String subPerYear(String amount) {
    return 'évente: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Előrejelzés: $monthly havonta · $yearly évente';
  }

  @override
  String get subProviderLabel => 'Szolgáltató';

  @override
  String subRenewalSuffix(String date) {
    return '\nMeghosszabbítás: $date';
  }

  @override
  String get subTitle => 'Előfizetések és szerződések';

  @override
  String get termAidCatAll => 'Összes';

  @override
  String get termAidCatBehoerde => 'Hatóságok és igazolások';

  @override
  String get termAidCatGeld => 'Pénz és kaució';

  @override
  String get termAidCatUebergabe => 'Átadás';

  @override
  String get termAidCatUmzug => 'Költözés és logisztika';

  @override
  String get termAidCatVertrag => 'Szerződés és felmondás';

  @override
  String get termAidDisclaimer =>
      'Rövid tájékozódás a mindennapokhoz — nem jogi tanácsadás.';

  @override
  String get termAidEntrySubtitle =>
      'Német szakkifejezések lefordítva és röviden elmagyarázva';

  @override
  String get termAidExplanationLabel => 'Magyarázat németül';

  @override
  String get termAidGermanLabel => 'Német kifejezés';

  @override
  String get termAidIntro =>
      'Német szakkifejezések a bérlés és a költözés témakörében — lefordítva és röviden elmagyarázva, hogy a leveleket, szerződéseket és dokumentumokat helyesen tudd besorolni.';

  @override
  String get termAidNoResults => 'Nem található ilyen kifejezés.';

  @override
  String get termAidSearchHint => 'Kifejezés keresése …';

  @override
  String get termAidTitle => 'Német fogalommagyarázat';

  @override
  String tplAddEntry(String label) {
    return '$label: bejegyzés hozzáadása';
  }

  @override
  String get tplAddItem => 'Tétel hozzáadása';

  @override
  String get tplAlignCenter => 'Középre';

  @override
  String get tplAlignLeft => 'Balra';

  @override
  String get tplApply => 'Alkalmazás';

  @override
  String get tplChangeDesign => 'Dizájn váltása';

  @override
  String get tplChoosePhoto => 'Fotó választása';

  @override
  String get tplContinueToForm => 'Tovább az űrlaphoz';

  @override
  String get tplContinueToText => 'Tovább a szöveghez';

  @override
  String get tplCreatePdf => 'PDF létrehozása';

  @override
  String get tplCustomRateHint => 'pl. 8,5';

  @override
  String get tplCustomRateLabel => 'Saját kulcs (százalékban)';

  @override
  String get tplDesignIntro =>
      'Előbb válassz dizájnt. Később ugyanazokkal az adatokkal válthatod.';

  @override
  String get tplDocumentGone => 'Ez a dokumentum már nem létezik.';

  @override
  String get tplDocumentNotFound => 'A dokumentum nem található';

  @override
  String get tplDocumentTextLabel =>
      'Dokumentumszöveg (szabadon szerkeszthető)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. bejegyzés';
  }

  @override
  String get tplExport => 'Exportálás';

  @override
  String get tplExportCancelled => 'Az export megszakadt.';

  @override
  String get tplFillAtLeastOneItem => 'Kérlek, tölts ki legalább egy tételt.';

  @override
  String tplFillField(String label) {
    return 'Kérlek, töltsd ki: „$label“.';
  }

  @override
  String get tplFullTextNote =>
      'Mindig a teljes szöveg kerül átvételre a PDF-be.';

  @override
  String get tplItemDescription => 'Leírás';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. tétel';
  }

  @override
  String get tplItemQuantity => 'Mennyiség';

  @override
  String get tplItemUnitPrice => 'Egységár';

  @override
  String get tplItems => 'Tételek';

  @override
  String get tplPdfSaved => 'PDF elmentve.';

  @override
  String get tplPdfSavedToVault => 'PDF elmentve a széfbe.';

  @override
  String get tplPdfShared => 'A PDF megosztva.';

  @override
  String get tplPhotoTaken => 'Fotó átvéve.';

  @override
  String get tplRemoveEntry => 'Bejegyzés eltávolítása';

  @override
  String get tplRemoveItem => 'Tétel eltávolítása';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Kötelező mező hiányzik: $label';
  }

  @override
  String get tplReset => 'Visszaállítás';

  @override
  String get tplSaveToVault => 'Mentés a széfbe';

  @override
  String get tplSaveToVaultAgain => 'Újbóli mentés a széfbe';

  @override
  String get tplSavedInVaultBanner => 'Ez a PDF a széfben van elmentve.';

  @override
  String get tplShare => 'Megosztás';

  @override
  String get tplSmallBusinessNote => 'Kisvállalkozó (§ 19 UStG): nincs ÁFA.';

  @override
  String get tplStepDesign => 'Dizájn';

  @override
  String get tplStepForm => 'Űrlap';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$stepString. lépés / $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Szöveg';

  @override
  String tplTotalsGross(String gross) {
    return 'Összesen: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Nettó $net · ÁFA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Kiemelő/fejlécsáv színe';

  @override
  String get tplTypoBodyText => 'Törzsszöveg';

  @override
  String get tplTypoBodyWeight => 'Szöveg súlya';

  @override
  String get tplTypoCustomColorLabel => 'Saját szín (Hex, pl. 37474F)';

  @override
  String get tplTypoDefault => 'Alapértelmezett';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dizájn: $name — a módosítások a piszkozattal együtt mentődnek.';
  }

  @override
  String get tplTypoFontFamily => 'Betűcsalád';

  @override
  String get tplTypoFontSizeTotal => 'Teljes betűméret';

  @override
  String get tplTypoHeaderAlign => 'Fejléc igazítása';

  @override
  String get tplTypoHeadingLetterSpacing => 'Címsorok betűköze';

  @override
  String get tplTypoHeadingWeight => 'Címsorok súlya';

  @override
  String get tplTypoHeadings => 'Címsorok';

  @override
  String get tplTypoLineSpacing => 'Sorköz';

  @override
  String get tplTypoOverflowWarning =>
      'Megjegyzés: a választott méret nagyon nagy. A hosszú szakaszok emiatt további oldalakra folyhatnak, vagy rögzített elrendezésekben (oldalsáv/fejlécsáv) túlcsordulhatnak — az előnézet változatlanul mutatja az eredményt.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Szövegszín';

  @override
  String get tplTypography => 'Tipográfia';

  @override
  String get tplWeightBold => 'Félkövér';

  @override
  String get tplWeightLight => 'Vékony';

  @override
  String get tplWeightMedium => 'Közepes';

  @override
  String get tplWeightRegular => 'Normál';

  @override
  String get tplWeightThin => 'Extra vékony';

  @override
  String get unitDays => 'nap';

  @override
  String get unitMonths => 'hónap';

  @override
  String get unitWeeks => 'hét';

  @override
  String get vaultCategoryContract => 'Szerződés';

  @override
  String get vaultCategoryIdCopy => 'Személyi igazolvány/másolat';

  @override
  String get vaultCategoryInsurance => 'Biztosítás';

  @override
  String get vaultCategoryInvoice => 'Számla';

  @override
  String get vaultCategoryOther => 'Egyéb';

  @override
  String get vaultCategoryWarranty => 'Garancia';

  @override
  String get vaultCreateImportFile => 'Fájl importálása';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Meglévő fájl (PDF, kép, szöveg …) elhelyezése a széfben';

  @override
  String get vaultCreateNewTextDoc => 'Új szöveges dokumentum';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Írás a szerkesztőben — formázással, táblázatokkal és képekkel, bármikor újra szerkeszthető';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · felmondás eddig: $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · vége: $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · emlékeztető bekapcsolva';

  @override
  String get vaultDocumentFab => 'Dokumentum';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Vészhelyzeti adatok nyomtatható PDF-ként';

  @override
  String get vaultEmptyCategory =>
      'Nincsenek dokumentumok ebben a kategóriában.';

  @override
  String get vaultEmptyDocuments =>
      'Még nincsenek dokumentumok a széfben.\nA dokumentumok fájlválasztással kerülnek importálásra, és a készüléken maradnak.';

  @override
  String get vaultFilterAll => 'Összes';

  @override
  String get vaultNotes => 'Megjegyzések';

  @override
  String get vaultNotificationsNotAllowed =>
      'Az értesítések nem engedélyezettek — a határidő látható marad az alkalmazásban, de nem érkezik emlékeztető.';

  @override
  String get vaultPdfToolsTile => 'PDF-eszközök';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Egyesítés, tömörítés, aláírás beágyazása, valódi kitakarás';

  @override
  String get vaultSaving => 'Mentés …';

  @override
  String get vaultShare => 'Megosztás';

  @override
  String get vaultStatus => 'Állapot';

  @override
  String get vaultSubsTileSubtitle => 'Havi/éves költségek és felmondási idők';

  @override
  String get vaultTitle => 'Széf és határidők';

  @override
  String get vaultTitleRequired => 'Kérlek, adj meg egy címet';

  @override
  String get vaultUnitLabel => 'Egység';

  @override
  String get csvAddColumn => 'Oszlop hozzáadása';

  @override
  String get csvAddRow => 'Sor hozzáadása';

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

    return 'Cella $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Oszlop törlése';

  @override
  String get csvDeleteRow => 'Sor törlése';

  @override
  String get csvEditorTitle => 'Táblázatszerkesztő';

  @override
  String get csvExportCsv => 'Exportálás CSV-ként';

  @override
  String get csvExportPdf => 'Exportálás PDF-ként';

  @override
  String get csvFilterHint => 'Szűrő (sorok szűrése)';

  @override
  String get csvFormulaHint =>
      'Megjegyzés: A =, +, - vagy @ jellel kezdődő tartalom exportáláskor szövegként semlegesítődik.';

  @override
  String get csvFormulaWarning =>
      'Néhány cella =, +, - vagy @ jellel kezdődik. Mentéskor és exportáláskor szövegként semlegesítődnek, hogy a táblázatkezelő programok ne hajtsák végre őket képletként.';

  @override
  String get csvFormulaWarningTitle => 'Képletvédelem aktív';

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

    return 'Elválasztó: $delimiter · Kódolás: $encoding · $rowsString sor · $colsString oszlop';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Az előnézet az első $countString sorra korlátozódik.';
  }

  @override
  String get csvSortAsc => 'Növekvő rendezés';

  @override
  String get csvSortDesc => 'Csökkenő rendezés';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'A táblázat $cellsString cellát tartalmaz — a szerkesztő legfeljebb $maxString cellát támogat.';
  }

  @override
  String get docEditRaw => 'Nyers szöveg szerkesztése';

  @override
  String get docFind => 'Keresés';

  @override
  String get docFindHint => 'Keresendő szöveg';

  @override
  String get docFindNext => 'Következő';

  @override
  String get docFindPrevious => 'Előző';

  @override
  String get docNoMatches => 'Nincs találat';

  @override
  String get docReplace => 'Csere';

  @override
  String get docReplaceAll => 'Összes cseréje';

  @override
  String get docReplaceHint => 'Helyettesítő szöveg';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString csere történt.';
  }

  @override
  String get docxStructExportDocx => 'Exportálás DOCX-ként';

  @override
  String get docxStructExportPdf => 'Exportálás PDF-ként';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return '$levelString. szintű címsor';
  }

  @override
  String get docxStructHint =>
      'Érintsen meg egy blokkot a szövegének szerkesztéséhez. A formázás és a képek megmaradnak.';

  @override
  String get docxStructListItem => 'Listaelem';

  @override
  String get docxStructParagraph => 'Bekezdés';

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

    return 'Táblázat ($rowsString sor, $colsString oszlop)';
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

    return 'Cella $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Struktúraszerkesztő';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'A dokumentum $paragraphsString bekezdést tartalmaz — a struktúraszerkesztő legfeljebb $maxString bekezdést támogat.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'A CSV-fájl lezáratlan idézőjelet tartalmaz.';

  @override
  String get errTextOddUtf16Length =>
      'A szövegfájl sérült (páratlan bájtszám az UTF-16-hoz).';

  @override
  String get errZipEntryTooLarge => 'Az archívum egyik bejegyzése túl nagy.';

  @override
  String get errZipInvalid => 'Az archívum nem érvényes ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Az archívum tömörítési aránya gyanús, ezért elutasításra került.';

  @override
  String get errZipTooLarge => 'Az archívum összességében túl nagy.';

  @override
  String get errZipTooManyEntries =>
      'Az archívum túl sok bejegyzést tartalmaz.';

  @override
  String get errZipUnsafeName =>
      'Az archívum nem biztonságos fájlnevet tartalmaz, és elutasításra került.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kódolás: $encoding · Sorvég: $lineEnding · Verzió $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importálva';

  @override
  String get extDocLegacyFormat =>
      'Ez a régi formátum (.doc/.odt) csak tárolható és megosztható. A szerkesztéshez először alakítsa át modern formátumra (pl. DOCX).';

  @override
  String get extDocLegacyTitle => 'Régi formátum — csak megtekintés';

  @override
  String get extDocOpenEditor =>
      'Megnyitás a szerkesztőben (a kódolás megmarad)';

  @override
  String get extDocProvenanceTitle => 'Származás';

  @override
  String get extDocReadFailed => 'A fájlt nem sikerült beolvasni.';

  @override
  String get extDocRedo => 'Újra';

  @override
  String get extDocSaveBackFailed =>
      'Az eredetibe történő mentés sikertelen — a széfben lévő másolat lett elmentve.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nincs írási engedély az eredetihez — a széfben lévő másolat lett elmentve.';

  @override
  String get extDocSaveToOriginal => 'Mentés az eredetibe';

  @override
  String get extDocSavedToOriginal => 'Mentve az eredetibe és a széfbe.';

  @override
  String get extDocTooLarge => 'A fájl túl nagy a megnyitáshoz.';

  @override
  String get extDocTooLargeForEditor => 'A fájl túl nagy a szerkesztő számára.';

  @override
  String get extDocUndo => 'Visszavonás';

  @override
  String get extDocUnsupported =>
      'Ez a formátum csak tárolható és megosztható.';

  @override
  String get extDocVersionLabel => 'Verzió';
}
