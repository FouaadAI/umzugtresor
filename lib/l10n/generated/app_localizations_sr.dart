// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get add => 'Dodaj';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Kod $countString primopredaje(a) nema heševa komponenti (stari podaci) — tamo važi samo ukupan rezultat lanca.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Komponenta(e) koje odstupaju: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Primopredaja $label ($id): lanac se NE podudara.';
  }

  @override
  String get auditChainNone =>
      'Nema potpisanih primopredaja — nema šta da se proveri.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Svih $totalString potpisanih primopredaja je verifikovano (heš lanca i, gde postoje, heševi komponenti se podudaraju).';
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

    return 'Verifikovano $okString od $totalString potpisanih primopredaja, $failuresString sa odstupanjem/greškom. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Postoji $countString potpisanih primopredaja, ali verifikacija u ovom kontekstu nije bila dostupna.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Primopredaja $id: verifikacija nije uspela ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Provera integriteta nije mogla da se izvrši ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Dodatno $countString povreda stranih ključeva (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check nije dao rezultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (doslovno). PRAGMA foreign_key_check: nema povreda. Verzija šeme $versionString.';
  }

  @override
  String get auditDbRestoreHint => ' Vrati rezervnu kopiju iz ispravnog fajla.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check je prijavio: $violations';
  }

  @override
  String get auditFilesClean =>
      'Nema fajlova bez reference ni fajlova koji nedostaju.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString unos(a) u bazi podataka bez fajla (nedostaje): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) bez reference bez unosa u bazi podataka. ';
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

    return '$onDiskString fajl(ova) u medijskom folderu, $referencedString referenciranih putanja, $thumbnailsString sličica (izvedene, bez sopstvene reference). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString red(ova) indeksa upućuje na zapise koji više ne postoje (mogući zastareli pogoci pretrage).';
  }

  @override
  String get auditFtsIntegrityError =>
      'FTS5 komanda „integrity-check“ prijavila je grešku.';

  @override
  String get auditFtsIntegrityOk =>
      'FTS5 komanda „integrity-check“ uspešno je izvršena (interna struktura indeksa je u redu).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'FTS5 komandu „integrity-check“ ne podržava priložena verzija SQLite — umesto toga je provereno poređenje referenci ispod.';

  @override
  String get auditFtsMissing =>
      'FTS5 tabela „search_index“ ne postoji — pretraga celog teksta se vraća na sporiju LIKE pretragu.';

  @override
  String get auditFtsNoDangling =>
      'Nijedan red indeksa ne upućuje na obrisane zapise.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Redovi indeksa: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Svih $totalString fajlova sa sačuvanim hešom je provereno (nije bilo potrebno smanjenje uzorka).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) se NE podudara sa sačuvanim hešom ili nedostaje: $list';
  }

  @override
  String get auditHashesNone =>
      'Nema fajlova sa sačuvanim SHA-256 — nema šta da se proveri.';

  @override
  String get auditHashesOkSuffix => 'Svi provereni heševi se podudaraju.';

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

    return 'Uzorak od $checkedString fajlova (od $totalString fajlova sa sačuvanim hešom; ograničeno na $limitString iz razloga performansi, izbor po redosledu putanja — preostalih $restString fajlova nije bilo deo uzorka).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Prisili režim van mreže“ je UKLJUČENO: provera ažuriranja je potpuno blokirana, ne vrši se nikakav pristup internetu.';

  @override
  String get auditOfflineNotForced =>
      '„Prisili režim van mreže“ je ISKLJUČENO: jedina mrežna upotreba aplikacije ostaje opciona provera ažuriranja; sve funkcije rade van mreže.';

  @override
  String get auditPermBootPurpose =>
      'Ponovo planiraj podsetnike nakon ponovnog pokretanja uređaja.';

  @override
  String get auditPermCameraPurpose =>
      'QR skeniranje i fotografije u aplikaciji.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dozvola je deklarisano u manifestu. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Samo za proveru ažuriranja (mala datoteka verzije).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Ne može pojedinačno da se proveri tokom rada (nema dostupnog mehanizma) — samo deklarisano.';

  @override
  String get auditPermNotificationsPurpose => 'Lokalni podsetnici za rokove.';

  @override
  String get auditPermRuntimeDenied => 'Status tokom rada: NIJE odobreno.';

  @override
  String get auditPermRuntimeGranted => 'Status tokom rada: odobreno.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Status tokom rada ovde ne može da se upita.';

  @override
  String get auditPermRuntimeUnknown =>
      'Status tokom rada se ne može utvrditi.';

  @override
  String get auditPermVibratePurpose => 'Vibracija pri obaveštenjima.';

  @override
  String get auditReasonHashDiffers => 'Heš se razlikuje';

  @override
  String get auditReasonMissing => 'Fajl nedostaje';

  @override
  String get auditReasonUnreadable => 'nije čitljiv';

  @override
  String get auditSourceDefectPhoto => 'Fotografija nedostatka';

  @override
  String get auditSourceMeterPhoto => 'Fotografija brojila';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografija povrata/oštećenja';

  @override
  String get auditSourceSignature => 'Sačuvani potpis (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument trezora';

  @override
  String get auditTitleDbIntegrity => 'Integritet baze podataka';

  @override
  String get auditTitleFileHashes => 'Heševi fajlova (SHA-256)';

  @override
  String get auditTitleFiles => 'Poređenje fajlova';

  @override
  String get auditTitleFts => 'Indeks pretrage (FTS5)';

  @override
  String get auditTitleHashChain => 'Lanac heševa potpisanih primopredaja';

  @override
  String get auditTitleOfflineMode => 'Režim van mreže';

  @override
  String get auditTitlePermissions => 'Dozvole';

  @override
  String get auditTitleUpdateCheck => 'Poslednja provera ažuriranja';

  @override
  String get auditUpdateNotStored =>
      'Nije sačuvano: aplikacija trenutno ne čuva trajno vreme i rezultat provere ažuriranja — rezultat je vidljiv samo tokom tekuće sesije u Podešavanjima („Proveri ažuriranja“). Ranije vreme se zato pošteno ne može prikazati.';

  @override
  String get backup => 'Rezervna kopija';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zapisa',
      few: '$countString zapisa',
      one: '1 zapis',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Potvrdi ispod: izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get backupContinue => 'Nastavi';

  @override
  String get backupContinueWithout => 'Nastavi bez toga';

  @override
  String get backupCreateFull => 'Napravi šifrovanu punu rezervnu kopiju';

  @override
  String get backupCreatePartial =>
      'Napravi šifrovanu delimičnu rezervnu kopiju';

  @override
  String get backupEnterPasswordFirst => 'Prvo unesi lozinku rezervne kopije.';

  @override
  String get backupExportCancelled =>
      'Rezervna kopija je u folderu aplikacije (izvoz otkazan).';

  @override
  String get backupFailed => 'Izrada rezervne kopije nije uspela';

  @override
  String get backupFreeSpaceNote =>
      'Pre izrade proveri da na odredištu ima dovoljno slobodnog prostora — slobodan prostor se iz aplikacije ne može pouzdano proveriti.';

  @override
  String get backupFromNewerVersion =>
      'Ova rezervna kopija potiče iz novije verzije aplikacije. Prvo ažuriraj aplikaciju — ništa nije promenjeno.';

  @override
  String get backupFullSelectionNote =>
      'Izabrane su sve oblasti: napraviće se puna rezervna kopija.';

  @override
  String get backupLoadingOverview => 'Učitava se pregled stanja …';

  @override
  String get backupLossCheckbox =>
      'Znam: ako izgubim lozinku, rezervna kopija je zauvek izgubljena.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor ništa ne čuva na serverima. Šifrovana rezervna kopija je jedina zaštita. Bez lozinke niko ne može da otvori rezervnu kopiju — ni podrška. Izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get backupNoCloudTitle => 'Nema rezervne kopije u oblaku';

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

    return '$area: $recordsString zapisa, $mediaString medijskih fajlova ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Baza podataka: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Procenjeni potreban prostor za izbor: $size (procena)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Procenjeni potreban prostor za izbor: $size (procena, gornja granica — delimična rezervna kopija je obično manja)';
  }

  @override
  String get backupOverviewLoadFailed => 'Pregled nije mogao da se učita';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Verzija aplikacije $appVersion · Šema baze podataka $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Oblasti $areas su preuzete iz rezervne kopije. Sve ostale oblasti su nepromenjene. Ponovno pokretanje aplikacije nije potrebno.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Delimično vraćanje završeno';

  @override
  String get backupPartialSelectionNote =>
      'Delimična rezervna kopija: samo izabrane oblasti ulaze u rezervnu kopiju; pri vraćanju sve ostale oblasti ostaju nepromenjene.';

  @override
  String get backupPasswordLabel => 'Lozinka rezervne kopije (min. 10 znakova)';

  @override
  String get backupPasswordRepeatLabel => 'Ponovi lozinku';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Jačina lozinke: $strengthString od 4';
  }

  @override
  String get backupPasswordsMismatch => 'Lozinke se ne podudaraju.';

  @override
  String get backupPickFile =>
      'Izaberi fajl rezervne kopije i pogledaj pregled';

  @override
  String get backupRestoreAborted =>
      'Vraćanje otkazano — ništa nije promenjeno.';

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

    return 'Selidbe: $movesString, Dokumenti: $documentsString, Medijski fajlovi: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Dosadašnji podaci nisu zamenjeni.';

  @override
  String get backupRestoreDoneMessage =>
      'Sada potpuno zatvori aplikaciju i ponovo je pokreni da bi se otvorila vraćena baza podataka.';

  @override
  String get backupRestoreDoneTitle => 'Vraćanje završeno';

  @override
  String get backupRestoreFullNote =>
      'Aktuelni podaci se pre toga čuvaju u folderu aplikacije, a zatim zamenjuju rezervnom kopijom. ';

  @override
  String get backupRestoreFullTitle => 'Vratiti rezervnu kopiju?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Napravljeno $createdAt\nVerzija aplikacije $appVersion, šema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Napomena: nastavlja se bez sigurnosne kopije.';

  @override
  String get backupRestoreOperation => 'Vraćanje';

  @override
  String get backupRestorePartialNote =>
      'Zamenjuju se samo sadržane oblasti; svi ostali podaci ostaju nepromenjeni. ';

  @override
  String get backupRestorePartialTitle => 'Vratiti delimičnu rezervnu kopiju?';

  @override
  String get backupRestorePasswordLabel => 'Lozinka rezervne kopije';

  @override
  String get backupRestoreSafetyOffer =>
      'Pre toga se nudi sigurnosna rezervna kopija aktuelnog stanja.';

  @override
  String get backupRestoreScopeFull => 'Puna rezervna kopija';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Obim: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Delimična rezervna kopija ($areas)';
  }

  @override
  String get backupRestoreSection => 'Vrati rezervnu kopiju';

  @override
  String get backupSafetyCreated =>
      'Sigurnosna rezervna kopija aktuelnog stanja napravljena je u folderu aplikacije.';

  @override
  String get backupSafetyPasswordLabel =>
      'Lozinka za sigurnosnu rezervnu kopiju';

  @override
  String get backupSafetyText =>
      'Pre vraćanja aktuelno stanje može da se sačuva kao posebna puna rezervna kopija (naziv fajla sa „sicherheit“). Tako se vraćanje može poništiti.';

  @override
  String get backupSafetyTitle => 'Napraviti sigurnosnu rezervnu kopiju?';

  @override
  String get backupSaveAndContinue => 'Sačuvaj i nastavi';

  @override
  String get backupSaved =>
      'Rezervna kopija sačuvana. Čuvaj fajl i lozinku odvojeno i na sigurnom mestu.';

  @override
  String get backupSelectAreaRequired => 'Izaberi bar jednu oblast.';

  @override
  String get backupShared => 'Rezervna kopija je podeljena.';

  @override
  String get backupSignatureNote =>
      'Napomena o potpisu: aplikacija sama ne može pouzdano da utvrdi da li je ova instalacija test verzija ili redovno potpisana verzija. Ako je ova instalacija još test verzija, kasnija redovno potpisana verzija ne može jednostavno da se instalira preko nje — u tom slučaju prvo napravi rezervnu kopiju, deinstaliraj staru verziju i vrati rezervnu kopiju u novoj verziji.';

  @override
  String get backupStep1Overview => 'Korak 1: Pregled';

  @override
  String get backupStep2Areas => 'Korak 2: Izbor oblasti';

  @override
  String get backupStep3Password => 'Korak 3: Lozinka';

  @override
  String get backupStep4Create => 'Korak 4: Izrada i izvoz';

  @override
  String get backupTitle => 'Rezervna kopija i vraćanje';

  @override
  String get backupUnderstood => 'Razumem';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Pogrešna lozinka ili oštećen fajl — ništa nije promenjeno.';

  @override
  String get boxAddItem => 'Dodaj predmet';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString predmeta',
      few: '$countString predmeta',
      one: '1 predmetom',
    );
    return 'Kutija će biti trajno obrisana sa $_temp0. Broj kutije se neće ponovo koristiti.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Obrisati kutiju $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Obriši kutiju';

  @override
  String get boxHistoryEmpty => 'Još nisu zabeležene promene statusa.';

  @override
  String get boxHistoryError => 'Istorija nije mogla da se učita.';

  @override
  String get boxHistoryLoading => 'Istorija se učitava …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ će biti uklonjen iz kutije.';
  }

  @override
  String get boxItemDeleteTitle => 'Obrisati predmet?';

  @override
  String get boxItemDeleteTooltip => 'Obriši predmet';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontaža: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontaža (opciono)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nŠirina vrata: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Širina vrata (cm, opciono)';

  @override
  String get boxItemEditTitle => 'Uredi predmet';

  @override
  String get boxItemEditTooltip => 'Uredi predmet';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Procenjena vrednost: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Istorija statusa';

  @override
  String get boxItemNameLabel => 'Naziv *';

  @override
  String get boxItemNotesLabel => 'Beleška';

  @override
  String get boxItemQuantityLabel => 'Količina';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Količina: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nStepenište/pristup: $note';
  }

  @override
  String get boxItemStairsLabel => 'Stepenište / pristup (opciono)';

  @override
  String get boxItemStatusDamaged => 'oštećeno';

  @override
  String get boxItemStatusMissing => 'nedostaje';

  @override
  String get boxItemStatusPacked => 'spakovano';

  @override
  String get boxItemStatusUnpacked => 'raspakovano';

  @override
  String get boxItemValueLabel => 'Procenjena vrednost (opciono)';

  @override
  String get boxItemsEmpty => 'Još nema predmeta u ovoj kutiji.';

  @override
  String get boxItemsTotalLabel => 'Zbir procenjenih vrednosti';

  @override
  String get boxLabelField => 'Nalepnica';

  @override
  String get boxNotFound => 'Kutija nije pronađena.';

  @override
  String get boxNotesField => 'Beleške';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kutija $numberString';
  }

  @override
  String get boxOpenFirst => 'Otvori prvo';

  @override
  String get boxOpenFirstHint =>
      'Ova kutija je na odredištu potrebna prva (oznaka u listi kutija).';

  @override
  String get boxRoomField => 'Odredišna prostorija';

  @override
  String get boxSaveButton => 'Sačuvaj kutiju';

  @override
  String get boxSavedMessage => 'Kutija sačuvana.';

  @override
  String get boxSectionItems => 'Predmeti';

  @override
  String get boxSegPacking => 'Pakovanje';

  @override
  String get boxSegSealed => 'Zatvoreno';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Raspakovano';

  @override
  String get boxStatusHistoryTitle => 'Istorija statusa kutije';

  @override
  String get boxStatusPacking => 'pakuje se';

  @override
  String get boxStatusSealed => 'zatvoreno';

  @override
  String get boxStatusTransit => 'u transportu';

  @override
  String get boxStatusUnpacked => 'raspakovano';

  @override
  String boxTargetPrefix(String room) {
    return 'Odredište: $room';
  }

  @override
  String get boxTitle => 'Kutija';

  @override
  String get boxesAddLabel => 'Kutija';

  @override
  String get boxesEmpty =>
      'Još nema kutija. Napravi prvu kutiju — broj i QR kod se dodeljuju automatski.';

  @override
  String get boxesNoOpenFirst =>
      'Nijedna kutija nije označena za prvo otvaranje. Oznaka se postavlja u kutiji.';

  @override
  String get boxesOnlyOpenFirst => 'Samo kutije za prvo otvaranje';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString od $totalString kutija';
  }

  @override
  String get boxesOpenFirstHint =>
      'Prikaži kutije koje se na odredištu otvaraju prve';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Spakovano $packedString od $totalString kutija';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Stopa pakovanja po odredišnoj prostoriji';

  @override
  String get boxesTitle => 'Kutije';

  @override
  String get cancel => 'Otkaži';

  @override
  String get cancelPkgCreateAction => 'Napravi';

  @override
  String get cancelPkgCreateTitle => 'Napravi paket otkaza';

  @override
  String get cancelPkgDeleteMessage =>
      'Paket će biti obrisan sa dokazom o slanju. Ugovor i nacrt otkaza ostaju sačuvani.';

  @override
  String get cancelPkgDeleteTitle => 'Obrisati paket otkaza?';

  @override
  String get cancelPkgDraftDeleted => 'Nacrt je obrisan';

  @override
  String get cancelPkgEditTitle => 'Uredi paket otkaza';

  @override
  String get cancelPkgEmpty => 'Još nema paketa otkaza za ovaj ugovor.';

  @override
  String get cancelPkgFab => 'Paket';

  @override
  String cancelPkgForTitle(String title) {
    return 'Za: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Idi u Šablone';

  @override
  String get cancelPkgIntro =>
      'Aplikacija ništa ne šalje. Paket samo dokumentuje tvoje sopstveno slanje otkaza — nacrt, način slanja, datum i broj za praćenje na jednom mestu.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Otkaz: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Slanje: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Broj za praćenje: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Paketi otkaza nisu mogli da se učitaju';

  @override
  String get cancelPkgNewTemplateAction => 'Napravi novi otkaz u Šablonima';

  @override
  String get cancelPkgNoDraft =>
      'Još nema nacrta otkaza. Prvo napravi otkaz u Šablonima — paket se može napraviti i bez nacrta i kasnije povezati.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikacija ne šalje otkaz — paket samo dokumentuje tvoje sopstveno slanje.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (drugi šablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Datum slanja';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' dana $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-pošta';

  @override
  String get cancelPkgSentViaLabel => 'Način slanja';

  @override
  String get cancelPkgSentViaNone => 'Još nije poslato';

  @override
  String get cancelPkgSentViaPersonal => 'Predato lično';

  @override
  String get cancelPkgSentViaPortal => 'Onlajn portal';

  @override
  String get cancelPkgSentViaPost => 'Pošta';

  @override
  String get cancelPkgStatusAcknowledged => 'Potvrđeno';

  @override
  String get cancelPkgStatusCancelled => 'Otkazano';

  @override
  String get cancelPkgStatusDraft => 'Nacrt';

  @override
  String get cancelPkgStatusSent => 'Poslato';

  @override
  String get cancelPkgTemplateLabel => 'Otkaz (nacrt šablona)';

  @override
  String get cancelPkgTitle => 'Paket otkaza';

  @override
  String get cancelPkgTrackingLabel =>
      'Broj za praćenje (slobodan tekst, opciono)';

  @override
  String get cancelPkgWithoutDraft => 'Bez nacrta';

  @override
  String get checklistAddTask => 'Zadatak';

  @override
  String get checklistCategoryAdmin => 'Institucije i prijava';

  @override
  String get checklistCategoryContracts => 'Ugovori';

  @override
  String get checklistCategoryFinance => 'Finansije';

  @override
  String get checklistCategoryHome => 'Stan i pakovanje';

  @override
  String get checklistCategoryOther => 'Ostalo';

  @override
  String get checklistCustomTaskTitle => 'Sopstveni zadatak';

  @override
  String get checklistDisclaimer =>
      'Rokovi (npr. prijava adrese) su uobičajene orijentacione vrednosti i razlikuju se po opštini — proveri lokalno. Nije pravni savet.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · dospeva $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nema zadataka.';

  @override
  String get checklistFieldCategory => 'Kategorija';

  @override
  String get checklistFieldDescription => 'Opis';

  @override
  String get checklistFieldOffsetHelper =>
      'npr. -14 = 14 dana ranije, 7 = kasnije';

  @override
  String get checklistFieldOffsetLabel => 'Dani u odnosu na dan selidbe';

  @override
  String get checklistFieldTitle => 'Naslov *';

  @override
  String get checklistNoMovingDay =>
      'Dan selidbe nije postavljen — rokovi se prikazuju bez datuma. Unesi dan selidbe u selidbi.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Pomak $daysString dana';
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

    return 'Napredak: $doneString od $totalString';
  }

  @override
  String get checklistTitle => 'Kontrolna lista';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Greška';

  @override
  String get commonGenericError => 'Nažalost, to nije uspelo. Pokušaj ponovo.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation nije uspelo.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation nije uspelo: $detail';
  }

  @override
  String get commonRetry => 'Pokušaj ponovo';

  @override
  String get commonShowFullText => 'Prikaži ceo tekst';

  @override
  String get commonShowLess => 'Prikaži manje';

  @override
  String commonSomethingWrong(String error) {
    return 'Nešto je pošlo po zlu.\n$error';
  }

  @override
  String get composeAddPage => 'Dodaj stranicu';

  @override
  String get composeCreateAndSave => 'Napravi PDF i sačuvaj u trezoru';

  @override
  String get composeCreateFailed => 'Izrada nije uspela';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranica',
    );
    return 'PDF napravljen i sačuvan u trezoru ($_temp0, SHA-256: $hash). Može da se otvori preko liste dokumenata u pregledaču.';
  }

  @override
  String get composeDeleteElement => 'Obriši element';

  @override
  String get composeDeletePage => 'Obriši stranicu';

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
      other: '$countString elemenata',
      few: '$countString elementa',
      one: '1 elementom',
    );
    return 'Stranica $pageString sa $_temp0 biće uklonjena iz kompozicije.';
  }

  @override
  String get composeDeletePageTitle => 'Obrisati stranicu?';

  @override
  String get composeEditText => 'Uredi tekst';

  @override
  String get composeElementsHeading => 'Elementi stranice (redosled crtanja):';

  @override
  String get composeEnterTitle => 'Unesi naslov.';

  @override
  String get composeExportExtra => 'Dodatno izvezi napravljeni PDF';

  @override
  String get composeExportExtraSaved => 'PDF dodatno sačuvan.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranicu',
    );
    return 'ispunjava oko $_temp0 ovog formata pri ovoj veličini fonta';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Uvek se izvozi kompletan tekst.';

  @override
  String get composeFullTextNote =>
      'Uvek se preuzima i izvozi kompletan tekst — polje pri dugom tekstu prikazuje samo odlomak.';

  @override
  String get composeLandscape => 'Položeno';

  @override
  String get composeMoveUpDraw => 'Pomeri nagore (crtaj preko)';

  @override
  String get composeNewPdf => 'Novi PDF';

  @override
  String get composeNoElements => 'Još nema elemenata — dodaj iznad.';

  @override
  String get composeOverflowWarning =>
      'Upozorenje: blok teksta prelazi preko donje ivice stranice. Izvoz ga crta kako je unet — proveri položaj ili veličinu.';

  @override
  String get composePageBack => 'Stranica unazad';

  @override
  String get composePageForward => 'Stranica unapred';

  @override
  String get composePortrait => 'Uspravno';

  @override
  String get composeRedo => 'Ponovi';

  @override
  String get composeTextBlock => 'Blok teksta';

  @override
  String get composeTextMultilineLabel => 'Tekst (moguće više redova)';

  @override
  String composeTextPreview(String preview) {
    return 'Tekst: $preview';
  }

  @override
  String get composeTitleInVault => 'Naslov u trezoru';

  @override
  String get composeToggleVisibility =>
      'Prikaži/sakrij (sakriveni elementi se ne izvoze)';

  @override
  String get composeUndo => 'Poništi';

  @override
  String get composeWrapNote =>
      'Tekst se preloma u bloku. Merodavan je prelom PDF fonta pri izvozu — pregled može minimalno da odstupa.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString prelomljenih redova',
      few: '$countString prelomljena reda',
      one: '1 prelomljen red',
    );
    return 'oko $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Unesi trošak';

  @override
  String get costsAddItem => 'Dodaj stavku';

  @override
  String get costsAddLabel => 'Trošak';

  @override
  String costsBudget(String amount) {
    return 'Budžet: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budžet je prekoračen za $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Razlika: B − A)';
  }

  @override
  String get costsCompareLoading => 'Poređenje se učitava …';

  @override
  String get costsCompareTitle => 'Uporedi scenarije';

  @override
  String get costsCreate => 'Napravi';

  @override
  String get costsCreateScenario => 'Napravi scenario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Stavka „$title“ će biti obrisana.';
  }

  @override
  String get costsDeleteEntryTitle => 'Obrisati stavku?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scenario „$name“ će biti obrisan sa svim stavkama.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Obrisati scenario?';

  @override
  String get costsDeleteScenarioTooltip => 'Obriši scenario';

  @override
  String get costsEmpty =>
      'Još nema zabeleženih troškova. Ovde unesi troškove selidbe — sa fotografijom računa, ako postoji.';

  @override
  String get costsFieldAmount => 'Iznos (trošak)';

  @override
  String get costsFieldAmountPlain => 'Iznos';

  @override
  String get costsFieldDate => 'Datum';

  @override
  String get costsFieldKind => 'Vrsta';

  @override
  String get costsFieldName => 'Naziv *';

  @override
  String get costsFieldTitle => 'Opis *';

  @override
  String costsIncome(String amount) {
    return 'Prihodi: $amount';
  }

  @override
  String get costsInvalidAmount => 'Unesi važeći iznos.';

  @override
  String get costsItemDeleteTooltip => 'Obriši stavku';

  @override
  String get costsItemsError => 'Stavke nisu mogle da se učitaju.';

  @override
  String get costsLoading => 'Učitava se …';

  @override
  String get costsNoBudget =>
      'Budžet nije postavljen — unesi budžet u selidbi da vidiš traku napretka.';

  @override
  String get costsNoReceipt => 'Nema fotografije računa';

  @override
  String get costsOnlyInA => 'samo u A';

  @override
  String get costsOnlyInB => 'samo u B';

  @override
  String get costsReceiptButton => 'Račun';

  @override
  String get costsReceiptPresent => 'Fotografija računa postoji';

  @override
  String get costsScenarioA => 'Scenario A';

  @override
  String get costsScenarioAlternative => 'Alternativni scenario';

  @override
  String get costsScenarioB => 'Scenario B';

  @override
  String get costsScenarioEstimate => 'Predračun troškova';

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
      other: '$countString scenarija',
      few: '$countString scenarija',
      one: '1 scenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Uporedi predračun, fakturu i alternative';

  @override
  String get costsScenariosTitle => 'Scenariji troškova';

  @override
  String get costsSumLabel => 'Zbir';

  @override
  String get costsTitle => 'Troškovi i budžet';

  @override
  String costsTotalExpenses(String amount) {
    return 'Ukupni troškovi: $amount';
  }

  @override
  String get costsTotalLabel => 'Ukupno';

  @override
  String get customRemindersBody =>
      'Lokalna obaveštenja pre dana otkaza ili kraja ugovora. Prazno = nema sopstvenih podsetnika.';

  @override
  String get customRemindersEmpty => 'Nema sopstvenih podsetnika.';

  @override
  String get customRemindersTitle => 'Sopstveni podsetnici';

  @override
  String get dashboardActiveMove => 'Aktivna selidba';

  @override
  String get dashboardBackupOld =>
      'Poslednja rezervna kopija je starija od 30 dana';

  @override
  String get dashboardBackupWarning =>
      'Bez rezervne kopije tvoji podaci nestaju ako izgubiš uređaj. Napravi šifrovanu .utvault rezervnu kopiju.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Otkazati: $title';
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

    return 'Kontrolna lista: završeno $doneString od $totalString';
  }

  @override
  String get dashboardLastHandover => 'Poslednja primopredaja';

  @override
  String dashboardMovingDay(String date) {
    return 'Dan selidbe: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Sledeći rokovi';

  @override
  String get dashboardNoActiveMove => 'Nema aktivne selidbe';

  @override
  String get dashboardNoActiveMoveHint =>
      'Napravi selidbu da koristiš kutije i kontrolnu listu.';

  @override
  String get dashboardNoBackupYet => 'Još nema napravljene rezervne kopije';

  @override
  String get dashboardNoDeadlines => 'Nema rokova.';

  @override
  String get dashboardNoHandover => 'Još nema primopredaje';

  @override
  String get dashboardSignedSuffix => ' · potpisano';

  @override
  String get dashboardTagline => 'Sve na ovom uređaju — bez naloga, bez mreže.';

  @override
  String get dashboardVaultCardText =>
      'Dokumente, pretplate sa projekcijom troškova i karticu za hitne slučajeve pronaći ćeš u kartici Trezor.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'dospeva za $daysString dana';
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
      other: 'Rok je istekao (pre $daysString dana)',
      few: 'Rok je istekao (pre $daysString dana)',
      one: 'Rok je istekao (pre 1 dan)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'dospeva danas';

  @override
  String get deadlineTomorrow => 'dospeva sutra';

  @override
  String get defectsFirstRecorded => 'prvi put zabeleženo';

  @override
  String get defectsHeader => 'Nedostaci tokom vremena';

  @override
  String get defectsNoPhotos => 'Nema fotografija';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zapisa',
      few: '$countString zapisa',
      one: '1 zapis',
    );
    return '$_temp0, prvi put $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografija $date · Heš $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stanje prostorije: $condition · Ozbiljnost: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stanja prostorija tokom vremena';

  @override
  String get defectsSeverityMajor => 'značajno';

  @override
  String get defectsSeverityMinor => 'manje';

  @override
  String get defectsTimelineEmpty =>
      'Nema nedostataka u primopredajama ovog stana.';

  @override
  String get defectsTimelineTitle => 'Vremenska linija nedostataka';

  @override
  String get delete => 'Obriši';

  @override
  String get depositAdd => 'Kaucija';

  @override
  String get depositAmountLabel => 'Iznos kaucije *';

  @override
  String get depositCreateTitle => 'Napravi kauciju';

  @override
  String get depositDeadlineKindReturn => 'Povraćaj kaucije';

  @override
  String get depositDeadlineKindUtilities => 'Obračun dodatnih troškova';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Rokovi ovde uneti potiču od tebe. Aplikacija samo podseća na njih — ne proverava pravnu situaciju i ne daje pravne savete.';

  @override
  String get depositDeadlinesOwnTitle => 'Rokovi su sopstveni unosi';

  @override
  String depositDeleteMessage(String amount) {
    return 'Unos kaucije od $amount biće obrisan sa svojim vezama dokumenata. Sami povezani dokumenti ostaju u trezoru.';
  }

  @override
  String get depositDeleteTitle => 'Obrisati kauciju?';

  @override
  String get depositDeleted => 'Kaucija obrisana.';

  @override
  String get depositEditTitle => 'Uredi kauciju';

  @override
  String get depositEmpty =>
      'Još nema zabeležene kaucije.\nUnesi iznos, status plaćanja i svoje rokove — aplikacija će te podsetiti.';

  @override
  String depositHandoverLine(String address) {
    return 'Primopredaja: $address';
  }

  @override
  String get depositHint =>
      'Napomena: rokovi su tvoji sopstveni unosi. Aplikacija samo podseća na njih i ne daje pravne savete.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Povezani dokumenti: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Povezani dokumenti trezora';

  @override
  String get depositMemoTitle => 'Beleška o kauciji';

  @override
  String get depositNextDeadline => 'Sledeći rok';

  @override
  String get depositNoVaultDocs =>
      'Nema dokumenata u trezoru. Prvo u trezoru napravi npr. potvrdu o kauciji.';

  @override
  String get depositNotSet => 'nije postavljeno';

  @override
  String get depositNotesLabel => 'Beleške';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'u zakašnjenju $daysString dana',
      few: 'u zakašnjenju $daysString dana',
      one: 'u zakašnjenju 1 dan',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Plaćeni iznos (opciono)';

  @override
  String depositPaymentLine(String status) {
    return 'Plaćanje: $status';
  }

  @override
  String get depositPaymentOpen => 'otvoreno';

  @override
  String get depositPaymentPaid => 'plaćeno u celosti';

  @override
  String get depositPaymentPartial => 'delimično plaćeno';

  @override
  String get depositPaymentStatusLabel => 'Status plaćanja';

  @override
  String get depositRemoveDeadline => 'Ukloni rok';

  @override
  String get depositReturnDueLabel => 'Rok za povraćaj (sopstveni unos)';

  @override
  String depositReturnDueLine(String date) {
    return 'Povraćaj do: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Povraćaj: $status';
  }

  @override
  String get depositReturnOpen => 'otvoreno';

  @override
  String get depositReturnPartial => 'delimično vraćeno';

  @override
  String get depositReturnReturned => 'vraćeno u celosti';

  @override
  String get depositReturnStatusLabel => 'Status povraćaja';

  @override
  String get depositReturnWithheld => 'zadržano';

  @override
  String get depositReturnedAmountLabel => 'Vraćeni iznos (opciono)';

  @override
  String get depositSaved => 'Kaucija sačuvana.';

  @override
  String depositTileTitle(String amount) {
    return 'Kaucija: $amount';
  }

  @override
  String get depositTitle => 'Sef za kauciju';

  @override
  String get depositUtilitiesDueLabel =>
      'Rok za obračun dodatnih troškova (sopstveni unos)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Obračun dodatnih troškova do: $date';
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
      other: '$countString redova',
      few: '$countString reda',
      one: '1 red',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'izabrano';

  @override
  String get diffValueYes => 'Da';

  @override
  String get docAddTitle => 'Dodaj dokument';

  @override
  String get docAddedLabel => 'Dodato';

  @override
  String get docCategory => 'Kategorija';

  @override
  String get docContractEndLabel => 'Kraj ugovora / datum isteka';

  @override
  String docDeleteMessage(String title) {
    return 'Dokument „$title“ i njegov fajl biće obrisani iz trezora.';
  }

  @override
  String get docDeleteTitle => 'Obrisati dokument?';

  @override
  String get docDocxSaved => 'Dokument sačuvan.';

  @override
  String get docDocxTextLevelText =>
      'Izmenjeni tekst preuzima formatiranje prvog segmenta pasusa (Run). Tabele i slike ostaju nepromenjene, ali se ne mogu uređivati. Pre čuvanja aplikacija proverava rezultat ponovnim čitanjem.';

  @override
  String get docDocxTextLevelTitle => 'Nivo teksta Word dokumenta';

  @override
  String get docDocxViewSubtitle =>
      'Prikazani su pasusi dokumenta. Preko „Uredi tekst“ (ikona olovke na vrhu) tekstovi pasusa mogu da se menjaju; tabele i slike ostaju nepromenjene, ali se ne mogu uređivati.';

  @override
  String get docDocxViewTitle => 'Tekstualni prikaz Word dokumenta';

  @override
  String get docEditImage => 'Uredi sliku';

  @override
  String get docEditInEditorTooltip => 'Uredi u editoru';

  @override
  String get docEditMetadataTooltip => 'Uredi metapodatke';

  @override
  String get docEditText => 'Uredi tekst';

  @override
  String get docEditWordText => 'Uredi Word tekst';

  @override
  String get docEmptyDocument => '(Prazan dokument)';

  @override
  String get docEmptyParagraphHint =>
      'Prazan pasus — ovde se može umetnuti tekst';

  @override
  String get docExportAsDocx => 'Izvezi kao DOCX';

  @override
  String get docExportAsMarkdown => 'Izvezi kao Markdown';

  @override
  String get docExportAsPdf => 'Izvezi kao PDF';

  @override
  String get docExportCancelled => 'Izvoz otkazan.';

  @override
  String get docExportOperation => 'Izvoz';

  @override
  String docExportSaved(String fileName) {
    return 'Izvoz sačuvan: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Izvoz će biti podeljen: $fileName';
  }

  @override
  String get docExportTooltip => 'Izvezi';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Fajl nije mogao da se učita';

  @override
  String get docFileReplaced => 'Fajl zamenjen';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Fajl zamenjen: $size';
  }

  @override
  String get docFileSaved => 'Fajl sačuvan.';

  @override
  String get docGuaranteeHint =>
      'Napomena: datum garancije je tvoj sopstveni unos/procene. Aplikacija ne poznaje pravnu situaciju tvog pojedinačnog slučaja — ovo nije pravni savet niti provereni rok.';

  @override
  String get docGuaranteeUntilLabel => 'Garancija se završava (sopstveni unos)';

  @override
  String get docImageCannotShow => 'Slika ne može da se prikaže';

  @override
  String get docImageFallbackTitle => 'Slika';

  @override
  String get docImageMissing => 'Slika nedostaje u folderu aplikacije';

  @override
  String get docImageNotLoaded =>
      'Ova slika se ne učitava (nema mrežnih slika u aplikaciji).';

  @override
  String get docImportAnyFile => 'Uvezi bilo koji fajl (samo čuvanje/deljenje)';

  @override
  String get docImportFileLabel => 'Uvezi fajl (PDF/slika/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se uređuje.';

  @override
  String get docInvalidUtf8View =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se prikaže.';

  @override
  String get docLinkCreateAction => 'Poveži';

  @override
  String get docLinkCreateTitle => 'Napravi vezu';

  @override
  String get docLinkDeleteMessage =>
      'Veza će biti uklonjena. Sami dokumenti ostaju u trezoru.';

  @override
  String get docLinkDeleteTitle => 'Obrisati vezu?';

  @override
  String get docLinkDeleteTooltip => 'Obriši vezu';

  @override
  String get docLinkDeletedDocument => 'Obrisani dokument';

  @override
  String get docLinkFab => 'Veza';

  @override
  String get docLinkKindLabel => 'Vrsta';

  @override
  String get docLinkLabelHint => 'npr. Aneks br. 2';

  @override
  String get docLinkLabelOptional => 'Oznaka (opciono)';

  @override
  String get docLinkLoadFailed => 'Veze nisu mogle da se učitaju';

  @override
  String get docLinkNoSecondDocument =>
      'Još nema drugog dokumenta u trezoru sa kojim bi se ovaj dokument mogao povezati.';

  @override
  String get docLinkRelationCancellation => 'Otkaz';

  @override
  String get docLinkRelationInvoice => 'Faktura';

  @override
  String get docLinkRelationRelated => 'Druga referenca';

  @override
  String get docLinkRelationSupplement => 'Aneks / dopuna';

  @override
  String get docLinkTargetLabel => 'Upućuje na dokument';

  @override
  String get docLinksEmpty =>
      'Još nema veza.\nPoveži ovaj dokument npr. sa njegovim aneksom, pripadajućim otkazom ili fakturom.';

  @override
  String get docLinksIncoming => 'Upućuje na njega';

  @override
  String get docLinksIntro =>
      'Porodično stablo pokazuje koji dokumenti pripadaju zajedno — npr. ugovor, aneks, otkaz i faktura.';

  @override
  String get docLinksNotOpened =>
      'Veze se ne otvaraju — aplikacija radi u potpunosti van mreže.';

  @override
  String get docLinksOutgoing => 'Upućuje na';

  @override
  String get docLinksTitle => 'Porodično stablo ugovora';

  @override
  String get docLinksTooltip => 'Porodično stablo ugovora (veze)';

  @override
  String get docLoadFailed => 'Dokument nije mogao da se učita';

  @override
  String get docMimeTypeLabel => 'Vrsta fajla';

  @override
  String get docModifiedLabel => 'Poslednja izmena';

  @override
  String get docNextPage => 'Sledeća stranica';

  @override
  String get docNoChanges => 'Nema izmena.';

  @override
  String get docNoPreviewSubtitle =>
      'Fajl je sačuvan u trezoru (sa hešom i veličinom) i može da se podeli ili otvori u drugoj aplikaciji preko menija za deljenje.';

  @override
  String get docNoPreviewTitle => 'Za ovu vrstu fajla nema pregleda';

  @override
  String get docNotFound => 'Dokument nije pronađen.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Otkazati najkasnije: $deadline (kraj ugovora: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Pre kraja ugovora, u izabranoj jedinici.';

  @override
  String get docNoticePeriodLabel => 'Otkazni rok';

  @override
  String get docOcrHelper =>
      'Ovde nalepi tekst iz dokumenta da bi ga pretraga celog teksta pronašla. Automatsko prepoznavanje teksta (OCR) dolazi u kasnijoj verziji — potreban mu je priloženi model, jer aplikacija za takve funkcije ne koristi internet.';

  @override
  String get docOcrLabel => 'Prepoznati tekst (opciono)';

  @override
  String get docOpenInRichEditorTooltip => 'Otvori u editoru obogaćenog teksta';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Stranica $pageString od $totalString';
  }

  @override
  String get docPageRenderFailed => 'Stranica nije mogla da se renderuje';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Pasus $indexString';
  }

  @override
  String get docPrevPage => 'Prethodna stranica';

  @override
  String get docPreview => 'Pregled';

  @override
  String get docRawText => 'Sirovi tekst';

  @override
  String get docReminderActivate => 'Aktiviraj podsetnik';

  @override
  String get docReminderSubtitle =>
      'Lokalno obaveštenje pre roka (podrazumevano 14 i 3 dana ranije, može da se promeni u Podešavanjima). Važi sa istim vremenima najave i za datum garancije.';

  @override
  String get docRichReadError =>
      'Dokument obogaćenog teksta nije mogao da se pročita.';

  @override
  String get docShareOpenOtherApp => 'Podeli / otvori u drugoj aplikaciji';

  @override
  String get docShow => 'Prikaži';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Veličina';

  @override
  String get docStatusActive => 'Aktivno';

  @override
  String get docStatusArchived => 'Arhivirano';

  @override
  String get docStatusCancelled => 'Otkazano';

  @override
  String get docStatusHelper =>
      'Otkazani i arhivirani dokumenti više ne pokreću podsetnike.';

  @override
  String get docTableAddColumn => 'Kolona';

  @override
  String get docTableAddRow => 'Red';

  @override
  String get docTableApply => 'Primeni';

  @override
  String get docTableCellHint => 'Ćelija';

  @override
  String get docTableEditTitle => 'Uredi tabelu';

  @override
  String get docTableFirstRowHeader => 'Prvi red je red zaglavlja';

  @override
  String get docTableHeaderHint => 'Zaglavlje';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni kolonu $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni red $indexString';
  }

  @override
  String get docTextHint => 'Tekst dokumenta';

  @override
  String get docTitleLabel => 'Naslov *';

  @override
  String get docTitlePlain => 'Naslov';

  @override
  String get docUnknown => 'nepoznato';

  @override
  String get docWarrantyUntilLabel => 'Garancija se završava';

  @override
  String get done => 'Gotovo';

  @override
  String get edit => 'Uredi';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString znakova',
      few: '$countString znaka',
      one: '1 znak',
    );
    return '$_temp0 · Uvek se preuzima i izvozi kompletan tekst.';
  }

  @override
  String get editorConvertNote =>
      'Tekst se preuzima u celosti i čuva kao novi dokument obogaćenog teksta — original ostaje nepromenjen.';

  @override
  String get editorDiscard => 'Odbaci';

  @override
  String get editorDiscardBody => 'Dokument je izmenjen, ali nije sačuvan.';

  @override
  String get editorDiscardTitle => 'Odbaciti izmene?';

  @override
  String get editorEditDocument => 'Uredi dokument';

  @override
  String get editorEditTable => 'Uredi tabelu';

  @override
  String get editorExportDocx => 'Izvezi kao DOCX';

  @override
  String get editorExportMarkdown => 'Izvezi kao Markdown';

  @override
  String get editorExportOp => 'Izvoz';

  @override
  String get editorExportPdf => 'Izvezi kao PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Izvoz sačuvan: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Izvoz će biti podeljen: $fileName';
  }

  @override
  String get editorExportTooltip => 'Izvezi';

  @override
  String get editorFontHuge => 'Veoma veliko';

  @override
  String get editorFontLarge => 'Veliko';

  @override
  String get editorFontMonospace => 'Fiksna širina';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Malo';

  @override
  String get editorImageMissing => 'Slika nedostaje u folderu aplikacije';

  @override
  String get editorImageNotDisplayable => 'Slika ne može da se prikaže';

  @override
  String get editorImageUnreadable => 'Slika nije mogla da se pročita';

  @override
  String get editorInsertImage => 'Umetni sliku';

  @override
  String get editorInsertTable => 'Umetni tabelu';

  @override
  String get editorKeepEditing => 'Nastavi sa uređivanjem';

  @override
  String get editorLinksOffline =>
      'Veze se ne otvaraju — aplikacija radi u potpunosti van mreže.';

  @override
  String get editorLoadFailed => 'Dokument nije mogao da se učita';

  @override
  String get editorNewDocument => 'Novi dokument';

  @override
  String get editorNotRichText =>
      'Ovaj dokument nije dokument obogaćenog teksta ili je obrisan.';

  @override
  String get editorNotUtf8 =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se konvertuje.';

  @override
  String get editorOpenInEditor => 'Otvori u editoru';

  @override
  String get editorPlaceholder => 'Piši tekst …';

  @override
  String get editorSaved => 'Dokument sačuvan.';

  @override
  String get editorSaving => 'Čuva se …';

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

    return 'Tabela $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabela nije mogla da se pročita';

  @override
  String get editorTitleLabel => 'Naslov';

  @override
  String get emergencyAllergiesLabel => 'Alergije / netolerancije';

  @override
  String get emergencyBloodTypeLabel => 'Krvna grupa';

  @override
  String get emergencyContact1Label =>
      'Kontakt za hitne slučajeve 1 (ime, telefon)';

  @override
  String get emergencyContact2Label =>
      'Kontakt za hitne slučajeve 2 (ime, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Kartica za hitne slučajeve — samo kontakti za hitne slučajeve';

  @override
  String get emergencyContactsOnlyText =>
      'Stvara smanjenu karticu za deljenje koja sadrži samo ime i dva kontakta za hitne slučajeve — bez krvne grupe, bez lekova, bez podataka o osiguranju.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Izvoz: samo kontakti za hitne slučajeve';

  @override
  String get emergencyInsuranceLabel => 'Zdravstveno osiguranje';

  @override
  String get emergencyMedicationsLabel => 'Lekovi';

  @override
  String get emergencyNameLabel => 'Ime';

  @override
  String get emergencyNotesLabel => 'Dodatne napomene';

  @override
  String get emergencyPdfPreviewTab => 'Pregled PDF-a';

  @override
  String get emergencyPolicyNumberLabel => 'Broj osiguranika';

  @override
  String get emergencySaved => 'Kartica za hitne slučajeve sačuvana.';

  @override
  String get emergencySensitiveText =>
      'Kartica za hitne slučajeve sadrži zdravstvene podatke. Ostaje na uređaju — PDF deli samo svesno sa osobama od poverenja.';

  @override
  String get emergencySensitiveTitle => 'Osetljivi podaci';

  @override
  String get emergencyShareContactsOnly =>
      'Podeli samo kontakte za hitne slučajeve kao PDF';

  @override
  String get emergencySharePdfTooltip => 'Podeli PDF';

  @override
  String get emergencyTitle => 'Kartica za hitne slučajeve';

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

    return 'Rezervna kopija potiče iz novije verzije aplikacije (šema $backupVersionString, podržano: $supportedVersionString). Prvo ažuriraj aplikaciju.';
  }

  @override
  String get errCropEmpty => 'Oblast isecanja je prazna.';

  @override
  String get errDocxInvalidZip => 'Fajl nije važeći DOCX (ZIP oštećen).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Fajl nije važeći DOCX (nedostaje $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pasus $indexString ne postoji ($totalString pasusa).';
  }

  @override
  String get errDocxUnreadable => 'DOCX dokument nije mogao da se pročita.';

  @override
  String get errDocxValidationCountChanged =>
      'Validacija nije uspela: broj pasusa se promenio.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validacija nije uspela: pasus $indexString nije pravilno zapisan.';
  }

  @override
  String get errElementOutsidePage => 'Jedan element je izvan stranice.';

  @override
  String get errElementSizeInvalid => 'Jedan element nema važeću veličinu.';

  @override
  String get errFontSizePositive => 'Veličina fonta mora biti veća od 0.';

  @override
  String get errHandoverNotSigned => 'Ova primopredaja nije potpisana.';

  @override
  String get errImageAspectInvalid => 'Odnos stranica slike je nevažeći.';

  @override
  String get errImageUnreadable =>
      'Slika nije mogla da se pročita (nepoznat ili oštećen format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Provera integriteta nije uspela: $countString fotografija(e) se ne podudara sa sačuvanim hešom. Zapisnik neće biti potpisan.';
  }

  @override
  String get errLinkCycle =>
      'Ova veza bi stvorila krug u porodičnom stablu ugovora i zato se odbija.';

  @override
  String get errLinkDocumentsMissing =>
      'Oba dokumenta veze moraju biti prisutna u trezoru.';

  @override
  String get errLinkDuplicate => 'Ova veza već postoji.';

  @override
  String get errLinkSelfReference => 'Dokument ne može da upućuje sam na sebe.';

  @override
  String get errLinkUnknownRelation => 'Nepoznata vrsta veze.';

  @override
  String get errMergeMinTwo => 'Za spajanje su potrebna najmanje 2 PDF-a.';

  @override
  String get errNoPagesToMerge => 'Nema stranica za spajanje.';

  @override
  String get errNoRedactAreas => 'Nisu navedene oblasti za zacrnjivanje.';

  @override
  String get errPageSizeInvalid => 'Veličina stranice je nevažeća.';

  @override
  String get errPasswordTooShort => 'Lozinka mora imati najmanje 10 znakova.';

  @override
  String get errSelectArea => 'Izaberi bar jednu oblast.';

  @override
  String get errSelectObjects => 'Izaberi bar jedan objekat.';

  @override
  String get errSignatureNameRequired => 'Unesi ime za potpis.';

  @override
  String get errVaultAuth => 'Pogrešna lozinka ili oštećen fajl.';

  @override
  String get errVaultChecksumMismatch =>
      'Kontrolni zbir sadržaja rezervne kopije se ne podudara.';

  @override
  String get errVaultContentDamaged => 'Sadržaj rezervne kopije je oštećen.';

  @override
  String get errVaultFileTooShort =>
      'Fajl je prekratak za .utvault rezervnu kopiju.';

  @override
  String get errVaultHeaderDamaged => 'Zaglavlje rezervne kopije je oštećeno.';

  @override
  String get errVaultInvalidFile => 'Nije važeći .utvault fajl.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Nepoznata verzija formata $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Nepoznat KDF postupak: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karijera i prijave';

  @override
  String get galleryAreaHousing => 'Stanovanje i primopredaja';

  @override
  String get galleryAreaLegal => 'Pravo i punomoćja';

  @override
  String get galleryAreaMoney => 'Novac i posao';

  @override
  String get galleryAreaMoving => 'Selidba';

  @override
  String get galleryAreaOther => 'Ostalo';

  @override
  String get galleryAreaPrivate => 'Privatno i proslave';

  @override
  String get galleryAreaTerminations => 'Otkazi';

  @override
  String get galleryAreaWork => 'Rad i organizacija';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ će biti obrisan. PDF koji je već sačuvan u trezoru tamo ostaje.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Obrisati dokument?';

  @override
  String get galleryDeleteDocumentTooltip => 'Obriši dokument';

  @override
  String get galleryDeleteDraftTitle => 'Obrisati nacrt?';

  @override
  String get galleryDeleteDraftTooltip => 'Obriši nacrt';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ će biti uklonjen. Sačuvani nacrti ostaju, ali se bez paketa više ne mogu otvoriti.';
  }

  @override
  String get galleryDeletePackageTitle => 'Obrisati paket?';

  @override
  String get galleryDeletePackageTooltip => 'Obriši uvezeni paket';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dizajna',
      few: '$countString dizajna',
      one: '1 dizajn',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Dizajn: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokument obrisan.';

  @override
  String get galleryHtmlTemplate => 'HTML šablon';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF u trezoru';

  @override
  String get galleryImportRejected => 'Uvoz odbijen';

  @override
  String galleryImportSuccess(String title) {
    return 'Šablon „$title“ uvezen i proveren.';
  }

  @override
  String get galleryImportZip => 'Uvezi sopstveni paket šablona (ZIP)';

  @override
  String get galleryImportedPackage => 'Uvezeni paket';

  @override
  String get galleryInVaultSuffix => ' · sačuvano u trezoru';

  @override
  String get galleryIntro =>
      'Prvo izaberi dizajn, zatim popuni formular — tekst se nakon toga može slobodno uređivati. Sve ostaje van mreže na ovom uređaju. Stavke sa HTML oznakom su šabloni lokalnog HTML mehanizma (formular, direktno uređivanje i crno-beli režim štampe).';

  @override
  String get galleryLoadError => 'Greška pri učitavanju';

  @override
  String get galleryLoadFailed => 'Šabloni nisu mogli da se učitaju';

  @override
  String get galleryMyDocuments => 'Moji dokumenti';

  @override
  String get galleryMyHtmlDrafts => 'Moji HTML nacrti';

  @override
  String get galleryNoDocuments =>
      'Još nema dokumenata. Izaberi šablon iznad da napraviš prvi.';

  @override
  String get galleryTitle => 'Šabloni i dizajni';

  @override
  String get handoverAddressLabel => 'Adresa stana *';

  @override
  String get handoverAddressRequired => 'Unesi adresu';

  @override
  String get handoverClose => 'Zatvori';

  @override
  String get handoverCompareBanner =>
      'Izveštaj poredi prostorije i nedostatke useljenja sa ovim iseljenjem i obračunava troškove popravke novih nedostataka prema kauciji (knjiga, oblast Kaucija).';

  @override
  String get handoverCompareFailed => 'Poređenje nije uspelo';

  @override
  String get handoverCompareNoMoveIn =>
      'Za ovu primopredaju iseljenja nije pronađena primopredaja useljenja (ista selidba ili ista adresa). Prvo zabeleži primopredaju useljenja.';

  @override
  String get handoverCompareSubtitle =>
      'Uporedi useljenje sa iseljenjem, obračunaj troškove popravke prema kauciji (PDF)';

  @override
  String get handoverCompareTitle => 'Poređenje + kaucija';

  @override
  String get handoverDateLabel => 'Datum primopredaje';

  @override
  String handoverDeleteMessage(String address) {
    return 'Primopredaja „$address“ biće trajno obrisana sa svim prostorijama, nedostacima, fotografijama, stanjima brojila i ključevima. Ovo se ne može poništiti.';
  }

  @override
  String get handoverDeleteTitle => 'Obrisati primopredaju?';

  @override
  String get handoverDepositSubtitle =>
      'Iznos, status plaćanja/povraćaja, sopstveni rokovi i povezani dokumenti';

  @override
  String get handoverDeviationsText =>
      'Ove komponente se više ne podudaraju sa stanjem u trenutku potpisivanja. Dodirni komponentu da skočiš na to mesto:';

  @override
  String get handoverDeviationsTitle => 'Pronađeno odstupanje';

  @override
  String get handoverEditTitle => 'Uredi primopredaju';

  @override
  String handoverHashChanges(String hash) {
    return 'Heš: $hash\nIzmene su moguće samo kao nova verzija.';
  }

  @override
  String get handoverKeysSubtitle => 'Vrsta, broj, oznaka, predato da/ne';

  @override
  String get handoverLandlordLabel => 'Stanodavac';

  @override
  String get handoverLandlordSubtitle =>
      'Jednostrana potvrda za prijavu kod matične službe, unapred popunjena iz podataka zapisnika (PDF)';

  @override
  String get handoverLandlordTitle => 'Potvrda stanodavca o prebivalištu';

  @override
  String get handoverLedgerSubtitle =>
      'Lokalna knjiga — bez naloga, bez potrebe za IBAN-om';

  @override
  String get handoverLedgerTitle => 'Kaucija i zakupnina';

  @override
  String get handoverListEmpty =>
      'Još nema primopredaje.\nNapravi svoju prvu primopredaju — prostorije, brojila i ključevi beleže se korak po korak.';

  @override
  String get handoverListTitle => 'Primopredaje';

  @override
  String get handoverLockedText =>
      'Ova primopredaja više ne može da se menja. Za ispravke napravi novu verziju.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Očitavanja po brojilu kroz sve primopredaje, sa razlikama potrošnje i grafikom';

  @override
  String get handoverMetersSubtitle =>
      'Struja, gas, voda, grejanje — sa proverom verodostojnosti';

  @override
  String get handoverMoveIn => 'Useljenje';

  @override
  String get handoverMoveOut => 'Iseljenje';

  @override
  String get handoverNew => 'Primopredaja';

  @override
  String get handoverNewTitle => 'Nova primopredaja';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopira sav sadržaj u novu, izmenjivu primopredaju; stara verzija ostaje nepromenjena.';

  @override
  String get handoverNewVersionTitle => 'Napravi novu verziju';

  @override
  String get handoverNoAddress => '(bez adrese)';

  @override
  String get handoverNoHandoverYet => 'Još nema primopredaje.';

  @override
  String get handoverNoPreset =>
      'Bez unapred podešenog — standardne prostorije';

  @override
  String get handoverNotFound => 'Primopredaja nije pronađena.';

  @override
  String get handoverNotesLabel => 'Napomene';

  @override
  String get handoverOpenHtmlTemplate =>
      'Otvori kao HTML šablon (sa crno-belim izvozom)';

  @override
  String get handoverOpenStatus => 'otvoreno';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Upozorenje: $countString fotografija se ne podudara sa sačuvanim hešom ili nedostaje.',
      few:
          'Upozorenje: $countString fotografije se ne podudaraju sa sačuvanim hešom ili nedostaju.',
      one:
          'Upozorenje: 1 fotografija se ne podudara sa sačuvanim hešom ili nedostaje.',
    );
    return '$_temp0 Zapisnik se u ovom stanju ne može smatrati nepromenjenim.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ova primopredaja je potpisana i zaključana. Šablon stvara novi dokument; original ostaje nepromenjen.';

  @override
  String get handoverPdfRecheck => 'Ponovo proveri';

  @override
  String get handoverPdfSubtitle =>
      'Napravi, proveri i podeli (sa lancem heševa)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Zapisnik o primopredaji – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF zapisnika';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ova primopredaja još nije potpisana. PDF prikazuje „nije potpisano“ i nema lanca heševa.';

  @override
  String get handoverPresetAdd => 'Unapred podešeno';

  @override
  String get handoverPresetChooseHandover => 'Izaberi primopredaju';

  @override
  String get handoverPresetCreate => 'Napravi';

  @override
  String get handoverPresetCreateTitle => 'Napravi unapred podešeno';

  @override
  String handoverPresetCreated(String name) {
    return 'Unapred podešeno „$name“ napravljeno.';
  }

  @override
  String get handoverPresetDefaultName => 'Unapred podešeno';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Unapred podešeno „$name“ biće obrisano. Već napravljene primopredaje ostaju nepromenjene.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Obrisati unapred podešeno?';

  @override
  String get handoverPresetEditTitle => 'Uredi unapred podešeno';

  @override
  String get handoverPresetFromHandover => 'Napravi iz primopredaje';

  @override
  String get handoverPresetFromSubtitle =>
      'Preuzmi prostorije i brojila iz primopredaje';

  @override
  String get handoverPresetHelper =>
      'Unapred popunjava prostorije i brojila nove primopredaje';

  @override
  String get handoverPresetLabel => 'Unapred podešeno za stan (opciono)';

  @override
  String get handoverPresetManual => 'Napravi ručno';

  @override
  String get handoverPresetManualSubtitle => 'Unesi naziv i prostorije';

  @override
  String get handoverPresetMetersKept =>
      'Brojila iz unapred podešenog se zadržavaju. Brojila najlakše menjaš preko „Napravi iz primopredaje“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString brojila',
      few: '$countString brojila',
      one: '1 brojilo',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Unapred podešeno: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Naziv unapred podešenog';

  @override
  String get handoverPresetNameRequired => 'Unesi naziv.';

  @override
  String get handoverPresetNameStarLabel => 'Naziv *';

  @override
  String get handoverPresetNameTitle => 'Imenuj unapred podešeno';

  @override
  String get handoverPresetRoomsHint => 'Kuhinja\nKupatilo\nHodnik';

  @override
  String get handoverPresetRoomsLabel => 'Prostorije (jedna po redu)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString prostorija',
      few: '$countString prostorije',
      one: '1 prostorija',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Još nema unapred podešenih.\nNapravi jedno ili ga napravi iz postojeće primopredaje — nove primopredaje se tada unapred popunjavaju jednim dodirom.';

  @override
  String get handoverPresetsTitle => 'Unapred podešena za stanove';

  @override
  String get handoverRoomsSubtitle =>
      'Proveri prostoriju po prostoriju, zabeleži nedostatke sa fotografijama';

  @override
  String get handoverSaving => 'Čuva se …';

  @override
  String get handoverSignedLocked => 'Potpisano i zaključano';

  @override
  String get handoverSignedStatus => 'potpisano';

  @override
  String get handoverTenantLabel => 'Stanar';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Stanar: $tenant · Stanodavac: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Istorija dokaza svih nedostataka ovog stana kroz useljenje i iseljenje';

  @override
  String get handoverTitle => 'Primopredaja';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Pronađeno odstupanje: sačuvani podaci se više ne podudaraju sa hešom zapisnika. Za ovu primopredaju nema heševa komponenti (stari podaci), pa se mesto ne može preciznije odrediti.';

  @override
  String get handoverVerifyOperation => 'Provera';

  @override
  String get handoverVerifySubtitle =>
      'Ponovo izračunaj i uporedi lanac heševa i heševe fotografija';

  @override
  String get handoverVerifySuccess =>
      'Provera uspešna: lanac heševa se podudara.';

  @override
  String get handoverVerifyTitle => 'Proveri zapisnik';

  @override
  String get healthAuditFailedFallback => 'Provera nije mogla da se izvrši.';

  @override
  String get healthDeleteAction => 'Obriši …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) bez unosa u bazi podataka biće trajno obrisano:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nOvo se ne može poništiti.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… i još $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Prvo navodi fajlove i briše ih tek nakon tvoje izričite potvrde u dijalogu.';

  @override
  String get healthDeleteOrphansTitle => 'Obrisati fajlove bez reference?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Obrisati fajlove bez reference ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Trajno obriši';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano je $countString fajlova bez reference.',
      few: 'Obrisana su $countString fajla bez reference.',
      one: 'Obrisan je 1 fajl bez reference.',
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

    return 'Obrisano: $deletedString, nije moglo da se obriše: $failedString.';
  }

  @override
  String get healthNoResult => 'Nema dostupnog rezultata provere.';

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

    return '$okString OK · $warningsString upozorenje(a) · $errorsString greške. Provera je samo za čitanje i ništa ne menja.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Ukupan rezultat: $label';
  }

  @override
  String get healthRepairNote =>
      'Samo na tvoju izričitu akciju — sama provera ništa ne popravlja i ne briše.';

  @override
  String get healthRepairSection => 'Akcije popravke';

  @override
  String get healthRerunTooltip => 'Ponovo pokreni proveru';

  @override
  String get healthRescheduleAction => 'Ponovo planiraj';

  @override
  String get healthRescheduleFailedFallback =>
      'Podsetnici nisu mogli ponovo da se planiraju. Pokušaj ponovo.';

  @override
  String get healthRescheduleSubtitle =>
      'Ponovo planira sve podsetnike iz aktuelnog stanja podataka (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Podsetnici su ponovo planirani. Napomena: greške dodatka za obaveštenja sinhronizacija podsetnika interno evidentira i ne prosleđuje ih kao izuzetke — tiha greška dodatka ovde se zato ne može pojedinačno prikazati.';

  @override
  String get healthRescheduleTitle => 'Ponovo planiraj podsetnike';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Upozorenje';

  @override
  String get healthTitle => 'Provera zdravlja i zaštite';

  @override
  String get htmlAddRow => 'Dodaj red';

  @override
  String get htmlBack => 'Nazad';

  @override
  String get htmlBlockDivider => 'Linija razdvajanja';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Naslov $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Ova vrsta bloka se održava u formularu i ovde se može samo pomerati ili brisati.';

  @override
  String get htmlBlockPageBreak => 'Prelom stranice';

  @override
  String get htmlBlockParagraph => 'Pasus';

  @override
  String get htmlBlockSignature => 'Potpis';

  @override
  String get htmlBlockTable => 'Tabela';

  @override
  String get htmlBlocksStale =>
      'Formular je izmenjen. Blokovi ispod su još staro stanje.';

  @override
  String get htmlBwDescription =>
      'Strogo crno-belo: tekst čisto crn, površine bele (zaglavlja tabela svetlosiva), linije crne — za čistu štampu i ručno popunjavanje.';

  @override
  String get htmlBwMode => 'Crno-belo (štampa)';

  @override
  String get htmlChangeKindChanged => 'izmenjeno';

  @override
  String get htmlChangeKindNew => 'novo';

  @override
  String get htmlChangeKindRemoved => 'uklonjeno';

  @override
  String get htmlClose => 'Zatvori';

  @override
  String get htmlColorDescription =>
      'Pregled u boji kao u dizajnu šablona. Za štampu na crno-belim štampačima isplati se crno-beli režim.';

  @override
  String get htmlColorMode => 'Boja';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kolona $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Dopuni još';

  @override
  String get htmlCreate => 'Napravi';

  @override
  String get htmlDateFormatHint => 'DD.MM.GGGG';

  @override
  String get htmlDeleteBlock => 'Obriši blok';

  @override
  String get htmlDeleteRow => 'Obriši red';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Blok teksta $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ovaj nacrt odstupa od praznog šablona:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Izmene u odnosu na šablon';

  @override
  String get htmlDirectHint =>
      'Dodirni blok da promeniš njegov tekst. Naslovi se mogu pretvoriti u pasuse i obrnuto; blokovi se mogu pomerati, brisati i ponovo umetati.';

  @override
  String get htmlDocumentTitleLabel => 'Naslov dokumenta';

  @override
  String get htmlDraftNotFound => 'Ovaj nacrt nije pronađen.';

  @override
  String get htmlDraftSaved => 'Nacrt sačuvan.';

  @override
  String get htmlEditListTitle => 'Uredi listu';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Uredi red $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Uredi tabelu';

  @override
  String get htmlEditTextTitle => 'Uredi tekst';

  @override
  String get htmlExportAnyway => 'Ipak izvezi';

  @override
  String get htmlInsertBlock => 'Umetni blok';

  @override
  String get htmlKindLabel => 'Vrsta';

  @override
  String get htmlLegalHint =>
      'Pomoć u formulisanju ove aplikacije — nije pravni savet. Rokovi i formalni zahtevi proizilaze iz ugovora i zakona.';

  @override
  String get htmlListHint => 'Jedna stavka po redu';

  @override
  String htmlLoadFailed(String error) {
    return 'Šablon nije mogao da se učita.\n$error';
  }

  @override
  String get htmlMenuExport => 'Izvezi PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Napravi fasciklu za prijavu';

  @override
  String get htmlMenuPreview => 'Pregled PDF-a';

  @override
  String get htmlMenuShare => 'Podeli PDF';

  @override
  String get htmlMenuVault => 'Sačuvaj PDF u trezoru';

  @override
  String get htmlModeDesign => 'Dizajn i crno-belo';

  @override
  String get htmlModeDirect => 'Direktno';

  @override
  String get htmlModeForm => 'Formular';

  @override
  String get htmlMoveDown => 'Pomeri nadole';

  @override
  String get htmlMoveUp => 'Pomeri nagore';

  @override
  String get htmlNewHeading => 'Novi naslov';

  @override
  String get htmlNewParagraph => 'Novi pasus';

  @override
  String get htmlNoRows => 'Još nema redova.';

  @override
  String get htmlNoSignatureHint =>
      'Nema sačuvanog potpisa — odštampaće se linija. Potpisima upravljaš u trezoru.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ovaj šablon je izmenjen od poslednjeg čuvanja ovog nacrta$versions. Tvoj nacrt ostaje nepromenjen — nova ili izmenjena polja šablona ovde možda nisu vidljiva. Čuvanje resetuje ovu napomenu.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (nacrt: verzija $draftVersion, šablon: verzija $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Izaberi datum';

  @override
  String get htmlPortfolioBuildTitle => 'Napravi fasciklu za prijavu';

  @override
  String get htmlPortfolioBuilding => 'Stvara se …';

  @override
  String get htmlPortfolioCertificates => 'Svedočanstva iz trezora';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Propratno pismo (nacrt)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Naslovna strana (nacrt)';

  @override
  String get htmlPortfolioCreate => 'Napravi fasciklu';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Fascikla je u trezoru ($pagesString stranica):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Fascikla za prijavu napravljena';

  @override
  String get htmlPortfolioImage => 'Slika';

  @override
  String get htmlPortfolioIntro =>
      'Redosled: naslovna strana, propratno pismo, ova biografija, zatim svedočanstva. Svedočanstva se preuzimaju kao PDF stranice (tekst ostaje sačuvan) ili kao stranice slika — drugi formati (npr. DOCX) ne mogu da se ugrade i nisu dostupni za izbor.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Izbor nije mogao da se učita.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nema PDF ili slikovnih dokumenata u trezoru.';

  @override
  String get htmlPortfolioNone => '— nijedno —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString stranica',
      few: '• $label — $countString stranice',
      one: '• $label — 1 stranica',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNije preuzeto:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Šablon „$id“ nedostaje.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Fascikla za prijavu — $title';
  }

  @override
  String get htmlRegenerate => 'Ponovo generiši';

  @override
  String get htmlRow => 'Red';

  @override
  String get htmlSaveDraftTooltip => 'Sačuvaj nacrt';

  @override
  String get htmlSignatureHint =>
      'Izaberi sačuvani potpis ili odštampaj liniju.';

  @override
  String get htmlSignatureLineOption => 'Linija (bez slike potpisa)';

  @override
  String get htmlStayHere => 'Ostani ovde';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Zaglavlje: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Šablon nije pronađen.';

  @override
  String get htmlTemplateTitle => 'Šablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Šablon „$id“ više nije dostupan.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Napomene o šablonu: $warnings';
  }

  @override
  String get htmlTextLabel => 'Tekst';

  @override
  String get htmlUnderstood => 'Razumem';

  @override
  String get htmlVaultSavedText =>
      'PDF je sada u trezoru i tamo se može dalje uređivati PDF alatima (spajanje, potpisivanje, upravljanje stranicama, zacrnjivanje).';

  @override
  String get htmlVaultSavedTitle => 'Sačuvano u trezoru';

  @override
  String get htmlViewInVault => 'Pogledaj u trezoru';

  @override
  String get imageApplyCrop => 'Primeni isecanje';

  @override
  String get imageClearStrokes => 'Obriši poteze';

  @override
  String get imageCrop => 'Iseci';

  @override
  String get imageDoneSave => 'Gotovo — sačuvaj';

  @override
  String get imageDragHint => 'Povuci oblast prstom ili mišem.';

  @override
  String get imageDraw => 'Crtaj';

  @override
  String get imageDrawHint => 'Crtaj prstom ili mišem po slici (crveno).';

  @override
  String get imageEditTitle => 'Uredi sliku';

  @override
  String get imageLoadFailed => 'Slika nije mogla da se učita';

  @override
  String get imageNoChanges => 'Nema izmena.';

  @override
  String get imageReplace => 'Zameni';

  @override
  String get imageReplaced => 'Slika zamenjena.';

  @override
  String get imageRotate => 'Rotiraj';

  @override
  String get imageSaveAsNew => 'Sačuvaj kao novi fajl';

  @override
  String get imageSaveBody =>
      'Čuvanje kao novi fajl stvara novi dokument u trezoru, a original ostaje nepromenjen. Zamena nepovratno prepisuje original.';

  @override
  String get imageSaveTitle => 'Sačuvaj uređenu sliku';

  @override
  String get imageSavedAsNew => 'Sačuvano kao novi dokument.';

  @override
  String get imageSaving => 'Čuva se …';

  @override
  String get imageStrokeLabel => 'Potez:';

  @override
  String get imageStrokeMedium => 'Srednje';

  @override
  String get imageStrokeThick => 'Debelo';

  @override
  String get imageStrokeThin => 'Tanko';

  @override
  String imageTitleEdited(String title) {
    return '$title (uređeno)';
  }

  @override
  String get inventoryCsvExported => 'CSV izvezen.';

  @override
  String get inventoryCsvTooltip => 'Izvezi kao CSV';

  @override
  String get inventoryExportCancelled => 'Izvoz otkazan.';

  @override
  String get inventoryHtmlTooltip =>
      'Otvori kao HTML šablon (inventar i kontrolna lista, crno-bela štampa)';

  @override
  String inventoryIntro(String title) {
    return 'Inventar od „$title“ sa procenjenim vrednostima — za osiguranje domaćinstva ili selidbe. Vrednosti su tvoje procene, nisu procena vrednosti.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString predmeta',
      few: '$countString predmeta',
      one: '1 predmet',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'učitava se …';

  @override
  String get inventoryNoBoxes => 'Nema kutija.';

  @override
  String get inventoryOverview => 'Pregled';

  @override
  String get inventoryPdfPreview => 'Pregled PDF-a';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventar i kontrolna lista – $title';
  }

  @override
  String get inventoryTitle => 'Inventar za osiguranje';

  @override
  String get keysAdd => 'Ključ';

  @override
  String get keysAddTitle => 'Dodaj ključ';

  @override
  String get keysAllHandedOver =>
      'Svi ključevi su označeni kao predati — nijedan ne nedostaje za naknadnu isporuku.';

  @override
  String keysDeleteMessage(String type) {
    return 'Unos „$type“ biće obrisan.';
  }

  @override
  String get keysDeleteTitle => 'Obrisati unos ključa?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Naknadna isporuka ključeva – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Dokumentuj nedostajuće (nepredate) ključeve kao naknadnu isporuku (HTML šablon, PDF)';

  @override
  String get keysDeliveryTitle => 'Dokumentuj naknadnu isporuku';

  @override
  String get keysEmpty => 'Još nema zabeleženih ključeva.';

  @override
  String get keysHandedOver => 'predato';

  @override
  String get keysHandedOverLabel => 'Predato';

  @override
  String get keysLabelLabel => 'Oznaka';

  @override
  String get keysNoLabel => 'bez oznake';

  @override
  String get keysNotHandedOver => 'nije predato';

  @override
  String get keysQuantityLabel => 'Broj';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Potvrda o ključevima – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Unapred popunjena potvrda o predatim ključevima (HTML šablon, PDF)';

  @override
  String get keysReceiptTitle => 'Napravi potvrdu o ključevima';

  @override
  String get keysTitle => 'Evidencija ključeva';

  @override
  String get keysTypeLabel => 'Vrsta ključa';

  @override
  String get labelsDecreaseStartTooltip => 'Smanji početnu poziciju';

  @override
  String get labelsIncreaseStartTooltip => 'Povećaj početnu poziciju';

  @override
  String get labelsLayoutCompact => 'Kompaktno (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Raspored:';

  @override
  String get labelsLayoutLarge => 'Veliko (2 × 4)';

  @override
  String get labelsLayoutList => 'Lista A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nalepnica na početku prvog lista ostaje slobodno.',
      few: '$countString nalepnice na početku prvog lista ostaju slobodne.',
      one: '1 nalepnica na početku prvog lista ostaje slobodna.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Preostali list: štampa počinje od nalepnice';

  @override
  String get labelsListLayoutNote =>
      'U rasporedu liste nema fiksnih mesta za nalepnice — početna pozicija se tamo ne primenjuje.';

  @override
  String get labelsNewSheetNote =>
      'Novi list: štampa počinje od prve nalepnice.';

  @override
  String get labelsNoneUnprinted =>
      'Nema neodštampanih nalepnica. Isključi prekidač da ponovo odštampaš sve nalepnice.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString od $totalString kutija na listu';
  }

  @override
  String get labelsOnlyUnprinted => 'Samo još neodštampane nalepnice';

  @override
  String get labelsShareButton => 'Podeli';

  @override
  String get labelsShareSubject => 'QR nalepnice';

  @override
  String get labelsSheetSaved => 'List sa nalepnicama sačuvan.';

  @override
  String get labelsSheetShared => 'List sa nalepnicama je podeljen.';

  @override
  String get labelsTitle => 'List sa QR nalepnicama';

  @override
  String get landlordAddressLabel => 'Adresa stana *';

  @override
  String landlordDocTitle(String address) {
    return 'Potvrda stanodavca o prebivalištu $address';
  }

  @override
  String get landlordFillAll =>
      'Popuni sve podatke — pregled će se tada pojaviti ovde.';

  @override
  String get landlordLandlordLabel => 'Stanodavac / davalac stana *';

  @override
  String get landlordMoveInDateLabel => 'Datum useljenja';

  @override
  String get landlordSaveToVault => 'Sačuvaj u trezoru';

  @override
  String get landlordSavedToVault => 'PDF sačuvan u trezoru.';

  @override
  String get landlordSaving => 'Čuva se …';

  @override
  String get landlordTenantLabel => 'Osoba koja se useljava (stanar) *';

  @override
  String get ledgerAdd => 'Unos';

  @override
  String get ledgerAmountLabel => 'Iznos';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Datum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Unos „$title“ biće obrisan.';
  }

  @override
  String get ledgerDeleteTitle => 'Obrisati unos?';

  @override
  String get ledgerDeposit => 'Kaucija';

  @override
  String get ledgerEmpty =>
      'Nema unosa. Ovde zabeleži kauciju i plaćanja zakupnine — pojavljuju se u zapisniku o primopredaji.';

  @override
  String get ledgerEntryTitle => 'Unos u knjigu';

  @override
  String get ledgerExpense => 'Trošak';

  @override
  String get ledgerIncoming => 'Prihod';

  @override
  String get ledgerInvalidAmount => 'Unesi važeći iznos.';

  @override
  String get ledgerLocalNote =>
      'Isključivo lokalna knjiga za kauciju i zakupninu. Plaćanje se ne vrši i IBAN nije potreban.';

  @override
  String get ledgerNoteLabel => 'Beleška';

  @override
  String get ledgerRent => 'Zakupnina';

  @override
  String get ledgerTitleLabel => 'Opis *';

  @override
  String get legalBackupText =>
      'Rezervne kopije su šifrovane AES-256-GCM algoritmom; ključ se iz tvoje lozinke izvodi pomoću PBKDF2 (210.000 iteracija). Oporavak lozinke ne postoji: izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get legalBackupTitle => 'Rezervna kopija i lozinka';

  @override
  String get legalDeadlinesText =>
      'Svi rokovi (npr. prijava adrese kod matične službe, otkazni rokovi, zahtev za prosleđivanje pošte) su neobavezujuće orijentacione vrednosti. Zakonski rokovi mogu da se razlikuju u zavisnosti od mesta, ugovora i pojedinačnog slučaja — proveri lokalno i u ugovoru. Aplikacija ne pruža pravne savete.';

  @override
  String get legalDeadlinesTitle =>
      'Rokovi u kontrolnoj listi, dokumentima i pretplatama';

  @override
  String get legalDepositRentText =>
      'Knjiga kaucije i zakupnine je isključivo privatna, lokalna evidencija. Plaćanje se ne vrši preko aplikacije, IBAN nije potreban i nije uključen nijedan platni servis.';

  @override
  String get legalDepositRentTitle => 'Kaucija i zakupnina';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKratka forma (na svakom PDF-u zapisnika): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Zapisnik o primopredaji i potpisi';

  @override
  String get legalHashChainText =>
      'Svaki potpisani zapisnik sadrži SHA-256 lanac heševa. On čini naknadne izmene zabeleženih podataka uočljivim (provera je moguća u aplikaciji). Ne sprečava izmene i ne zamenjuje notarske ili službene postupke.';

  @override
  String get legalHashChainTitle => 'Lanac heševa';

  @override
  String get legalInventoryText =>
      'Vrednosti zabeležene u inventaru su procene korisnika. Nisu procena vrednosti niti obećanje osiguravača.';

  @override
  String get legalInventoryTitle => 'Inventar za osiguranje i procene';

  @override
  String get legalPrivacyText =>
      'UmzugTresor ne prikuplja podatke, ne upravlja serverima, ne uključuje SDK-jeve trećih strana i nema dozvolu za internet ili status mreže. Svi podaci ostaju lokalno na uređaju. Izvozi se vrše samo kada ih aktivno sačuvaš ili podeliš preko sistemskog dijaloga. Potpuna politika privatnosti priložena je projektu pod docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privatnost';

  @override
  String get legalRedactionText =>
      'Zacrnjivanje radi na rasterskoj osnovi: stranica se renderuje kao slika, izabrane oblasti se zacrne kao pikseli, a rezultat je novi PDF bez sloja teksta. Zacrnjeni sadržaj nije sadržan u rezultatu. Original ostaje nepromenjen na uređaju — pre prosleđivanja uvek proveri rezultat i nikada slučajno ne prosledi original.';

  @override
  String get legalRedactionTitle => 'Zacrnjivanje PDF-a';

  @override
  String get legalRemindersText =>
      'Podsetnici se planiraju lokalno sa nepreciznim alarmima (oko 09:00). U zavisnosti od proizvođača uređaja i optimizacije baterije mogu da stignu sa zakašnjenjem. Za kritične rokove dodatno podesi sopstveni alarm.';

  @override
  String get legalRemindersTitle => 'Podsetnici';

  @override
  String get legalTitle => 'Pravne napomene i obaveštenja';

  @override
  String get metersAdd => 'Brojilo';

  @override
  String get metersAddTitle => 'Dodaj stanje brojila';

  @override
  String get metersCheckTitle => 'Proveri stanje brojila';

  @override
  String get metersConfirmValue => 'Vrednost je tačna — sačuvaj';

  @override
  String get metersCourseEmpty =>
      'Još nema stanja brojila u primopredajama ovog stana.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Početna vrednost';

  @override
  String get metersCourseTitle => 'Tok brojila';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Ukupno $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Novo stanje *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Novo stanje ($current) je NIŽE od starog stanja ($previous). To je neobično i može ukazivati na grešku pri očitavanju ili unosu.\n\nSačuvaj samo ako je vrednost zaista tačna (npr. zamena brojila). Potvrđeno upozorenje se prikazuje u zapisniku.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Stanje brojila za $type biće obrisano.';
  }

  @override
  String get metersDeleteTitle => 'Obrisati stanje brojila?';

  @override
  String get metersEditTitle => 'Uredi stanje brojila';

  @override
  String get metersEmpty => 'Još nema zabeleženih stanja brojila.';

  @override
  String get metersInvalidReading => 'Unesi važeće novo stanje brojila.';

  @override
  String get metersNoPhoto => 'Nema fotografije';

  @override
  String get metersNumberLabel => 'Broj brojila';

  @override
  String metersNumberSuffix(String number) {
    return 'Br. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Staro: $old · Novo: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotografija';

  @override
  String get metersPhotoPresent => 'Fotografija postoji';

  @override
  String get metersPreviousLabel => 'Staro stanje (opciono)';

  @override
  String get metersTitle => 'Stanja brojila';

  @override
  String get metersTypeElectricity => 'Struja';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Grejanje';

  @override
  String get metersTypeLabel => 'Vrsta brojila';

  @override
  String get metersTypeOther => 'Ostalo';

  @override
  String get metersTypeWaterCold => 'Hladna voda';

  @override
  String get metersTypeWaterWarm => 'Topla voda';

  @override
  String get metersUnitLabel => 'Jedinica';

  @override
  String get metersWarningLine => '⚠ Upozorenje je potvrđeno';

  @override
  String get moneyEnterAmount => 'Unesi iznos';

  @override
  String get moneyInvalidAmount => 'Nevažeći iznos (npr. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Iznos ne sme biti negativan';

  @override
  String get moreAboutText =>
      'Prvo van mreže · bez naloga · bez reklama · bez praćenja. Svi podaci ostaju na ovom uređaju; aplikacija internet koristi samo za proveru ažuriranja.';

  @override
  String get moreBackupSubtitle =>
      'Napravi ili vrati šifrovanu .utvault rezervnu kopiju';

  @override
  String get moreLegalSubtitle => 'Napomene o odgovornosti, rokovi, privatnost';

  @override
  String get moreSearchSubtitle => 'Pretraži sve module (lokalno, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Dizajn, podsetnici, uvoz fotografija';

  @override
  String get moreStorageSubtitle =>
      'Pogledaj potrošnju prostora i proveru fajlova';

  @override
  String get moreTemplatesSubtitle =>
      'Biografija, otkazi, faktura i još mnogo toga — izaberi dizajn, popuni, sačuvaj kao PDF';

  @override
  String get moreTemplatesTitle => 'Šabloni i biografija';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nIznos: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Promeni';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Slučaj „$title“ će biti trajno obrisan sa svojim unosima fotografija.';
  }

  @override
  String get moveCaseDeleteTitle => 'Obrisati slučaj?';

  @override
  String get moveCaseDeleteTooltip => 'Obriši slučaj';

  @override
  String get moveCaseFallbackTitle => 'Slučaj';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opciono: poveži fakturu/račun o kupovini';

  @override
  String get moveCaseNoLink => 'Nema veze';

  @override
  String get moveCaseNoReceiptLinked => 'Nijedan račun nije povezan';

  @override
  String get moveCaseNotFound => 'Slučaj nije pronađen.';

  @override
  String get moveCasePhotoImportFailed => 'Fotografija nije mogla da se uveze';

  @override
  String get moveCasePhotoRemoveTooltip => 'Ukloni fotografiju';

  @override
  String get moveCasePhotosLoadFailed => 'Fotografije nisu mogle da se učitaju';

  @override
  String get moveCasePickReceiptTitle => 'Izaberi račun';

  @override
  String get moveCaseSectionPhotos => 'Fotografije';

  @override
  String get moveCaseSectionReceipt => 'Račun o kupovini iz trezora';

  @override
  String get moveCaseStatusClosed => 'zatvoreno';

  @override
  String get moveCaseStatusInProgress => 'u obradi';

  @override
  String get moveCaseStatusOpen => 'otvoreno';

  @override
  String get moveCaseStatusResolved => 'rešeno';

  @override
  String get moveCaseTypeDamage => 'Oštećenje';

  @override
  String get moveCaseTypeReturn => 'Povrat';

  @override
  String get moveCaseVaultError => 'Trezor nije mogao da se učita.';

  @override
  String get moveCaseVaultLoading => 'Trezor se učitava …';

  @override
  String get moveCasesAddLabel => 'Slučaj';

  @override
  String get moveCasesCreate => 'Napravi';

  @override
  String get moveCasesCreateTitle => 'Napravi slučaj';

  @override
  String get moveCasesEmpty =>
      'Još nema slučajeva. Ovde zabeleži povrate i oštećenja — sa fotografijama i računom o kupovini iz trezora.';

  @override
  String get moveCasesFieldAmount => 'Iznos (opciono)';

  @override
  String get moveCasesFieldDescription => 'Opis';

  @override
  String get moveCasesFieldTitle => 'Naslov *';

  @override
  String get moveCasesTitle => 'Povrati i oštećenja';

  @override
  String get moveDetailBoxesSubtitle =>
      'Napravi kutije, zabeleži predmete, održavaj status';

  @override
  String get moveDetailBoxesTitle => 'Kutije';

  @override
  String get moveDetailCasesSubtitle =>
      'Slučajevi sa fotografijama, statusom i računom o kupovini iz trezora';

  @override
  String get moveDetailChecklistSubtitle =>
      'Nemačka kontrolna lista za selidbu sa rokovima u odnosu na dan selidbe';

  @override
  String get moveDetailCostsSubtitle =>
      'Troškovi selidbe sa trakom napretka budžeta i računima';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Selidba „$title“ će biti trajno obrisana sa svim kutijama, predmetima, stavkama kontrolne liste i troškovima.';
  }

  @override
  String get moveDetailDeleteTitle => 'Obrisati selidbu?';

  @override
  String get moveDetailFindSubtitle =>
      'Traži predmet — lokacija, odredišna prostorija i status na prvi pogled';

  @override
  String get moveDetailFindTitle => 'Gde je …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Od: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Izvezi inventar sa procenjenim vrednostima kao PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'A4 list sa oznakama za sečenje kao PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dan selidbe otvoren';

  @override
  String get moveDetailScanSubtitle =>
      'Skeniraj nalepnicu — kutija se otvara direktno (van mreže)';

  @override
  String get moveDetailTitle => 'Selidba';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Kutija $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontaža: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Širina vrata $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Unesi pojam za pretragu — pretražuje se u kutijama, predmetima i njihovim beleškama (uključujući širinu vrata, stepenište i demontažu). Sve van mreže.';

  @override
  String get moveFindFieldLabel => 'Traži predmet, prostoriju ili belešku';

  @override
  String get moveFindHintExample => 'npr. bušilica, kuhinja, stepenište';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Lokacija: ';

  @override
  String get moveFindNoRoom => 'nema odredišne prostorije';

  @override
  String moveFindNotFound(String query) {
    return 'Ništa nije pronađeno za „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Odredišna prostorija $room';
  }

  @override
  String get moveFindSearchFailed => 'Pretraga nije mogla da se izvrši.';

  @override
  String moveFindStairs(String note) {
    return '\nStepenište/pristup: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Gde je …?';

  @override
  String get moveFormBudgetLabel => 'Budžet (opciono)';

  @override
  String get moveFormChecklistNote =>
      'Pri izradi se nemačka kontrolna lista za selidbu sa relativnim rokovima u odnosu na dan selidbe automatski kreira.';

  @override
  String get moveFormEditTitle => 'Uredi selidbu';

  @override
  String get moveFormInvalidAmount => 'Nevažeći iznos';

  @override
  String get moveFormMovingDayLabel => 'Dan selidbe';

  @override
  String get moveFormMovingDayUnset =>
      'Još nije postavljeno (rokovi kontrolne liste ga zahtevaju)';

  @override
  String get moveFormNewAddress => 'Nova adresa';

  @override
  String get moveFormNewTitle => 'Nova selidba';

  @override
  String get moveFormOldAddress => 'Stara adresa';

  @override
  String get moveFormSaving => 'Čuva se …';

  @override
  String get moveFormTitleLabel => 'Naslov *';

  @override
  String get moveFormTitleRequired => 'Unesi naslov';

  @override
  String get moveListAddLabel => 'Selidba';

  @override
  String get moveListEmpty =>
      'Još nema selidbe.\nNapravi selidbu — nemačka kontrolna lista za selidbu automatski se kreira sa rokovima.';

  @override
  String get moveListTitle => 'Selidbe';

  @override
  String moveListToAddress(String address) {
    return 'Ka: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Dan selidbe: $date';
  }

  @override
  String get moveMovingDayOpen => 'Dan selidbe još otvoren';

  @override
  String get moveNotFound => 'Selidba nije pronađena.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Aktivno';

  @override
  String get moveStatusArchived => 'Arhivirano';

  @override
  String get moveStatusDone => 'Završeno';

  @override
  String get moveStatusPlanning => 'U planiranju';

  @override
  String get navHandover => 'Primopredaja';

  @override
  String get navMore => 'Više';

  @override
  String get navMove => 'Selidba';

  @override
  String get navStart => 'Početna';

  @override
  String get navVault => 'Trezor';

  @override
  String get notifyChannelDescription =>
      'Podsetnici za otkazne i rokove isteka (lokalno, bez servera).';

  @override
  String get notifyChannelName => 'Podsetnici za rokove';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Rok: $title';
  }

  @override
  String get notifyDepositBody =>
      'Rok za povraćaj kaucije koji si samostalno postavio je stigao — proveri stanje.';

  @override
  String get notifyDepositTitle => 'Kaucija: povraćaj dospeva';

  @override
  String get notifyExpiryBody =>
      'Ugovor/dokument uskoro ističe — proveri sada.';

  @override
  String get notifyGuaranteeBody =>
      'Kraj garancije koji si uneo se približava — tvoj sopstveni unos, nije pravni savet.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garancija (sopstveni unos) se završava: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Poslednji dan za otkaz se približava — proveri sada.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Otkazati najkasnije: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Rok za obračun dodatnih troškova koji si samostalno postavio je stigao — proveri stanje.';

  @override
  String get notifyUtilitiesTitle => 'Obračun dodatnih troškova: rok';

  @override
  String get notifyWarrantyBody =>
      'Uneta garancija uskoro se završava — proveri sada.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garancija ističe: $title';
  }

  @override
  String get offlineNote =>
      'Sve ostaje na tvom uređaju — internet samo za proveru ažuriranja, bez naloga, bez reklama.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dana',
      few: '$valueString dana',
      one: '1 dan',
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
      other: '$valueString meseci',
      few: '$valueString meseca',
      one: '1 mesec',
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
      other: '$valueString nedelja',
      few: '$valueString nedelje',
      one: '1 nedelja',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingPage1Text =>
      'UmzugTresoru nije potreban nalog ni oblak. Sve funkcije rade na ovom uređaju i svi podaci ovde ostaju. Aplikacija internet koristi samo za proveru ažuriranja — malu datoteku verzije, bez ikakvih podataka koji napuštaju tvoj uređaj.';

  @override
  String get onboardingPage1Title => 'Prvo van mreže';

  @override
  String get onboardingPage2Text =>
      'Zapisnici o primopredaji sa lancem heševa i potpisima, kutije sa QR nalepnicama i skenerom, kontrolna lista sa rokovima — plus trezor za dokumente, pretplate i karticu za hitne slučajeve.';

  @override
  String get onboardingPage2Title => 'Primopredaja, selidba, trezor';

  @override
  String get onboardingPage3Text =>
      'Pošto ništa nije u oblaku, svoje podatke obezbeđuješ samostalno: kao šifrovani .utvault fajl sa svojom lozinkom. Izgubljena lozinka = izgubljena rezervna kopija. Redovno pravi rezervnu kopiju pod „Više → Rezervna kopija“.';

  @override
  String get onboardingPage3Title => 'Rezervna kopija je tvoja obaveza';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingStart => 'Počni';

  @override
  String get onboardingWelcome => 'Dobro došli';

  @override
  String get pdfApply => 'Primeni';

  @override
  String get pdfBackgroundLabel => 'Pozadina:';

  @override
  String get pdfBold => 'Podebljano';

  @override
  String get pdfColorBlack => 'Crna';

  @override
  String get pdfColorBlue => 'Plava';

  @override
  String get pdfColorChoose => 'Izaberi boju';

  @override
  String get pdfColorFieldLabel => 'Boja';

  @override
  String get pdfColorGreen => 'Zelena';

  @override
  String get pdfColorGrey => 'Siva';

  @override
  String get pdfColorLabel => 'Boja:';

  @override
  String get pdfColorPicker => 'Birač boja';

  @override
  String get pdfColorRed => 'Crvena';

  @override
  String get pdfColorSampled => 'Boja preuzeta sa stranice.';

  @override
  String get pdfColorWhite => 'Bela';

  @override
  String get pdfColorYellow => 'Žuta';

  @override
  String get pdfContinueToPlacement => 'Nastavi na postavljanje';

  @override
  String get pdfCoverApplied =>
      'Oblast pokrivena (novi radni fajl). Sada se na ovo mesto može postaviti tekst ili slika, ili se rezultat može izvesti.';

  @override
  String get pdfCoverArea => 'Pokrij oblast';

  @override
  String get pdfCoverFailed => 'Pokrivanje nije uspelo';

  @override
  String get pdfCoverImageHere => 'Postavi sliku ovde';

  @override
  String get pdfCoverInfoBody =>
      'Pravougaonik se prebojava bojom. Sadržaj ispod ostaje sadržan u fajlu i može da se kopira — za trajno uklanjanje koristi „Zaista zacrni“.';

  @override
  String get pdfCoverInfoTitle => 'Samo vizuelno pokrij';

  @override
  String get pdfCoverPhotoHint =>
      'Napomena: preko fotografija ili šara pokrivanje može biti vidljivo. Za takva mesta je „Zacrnjivanje“ čistiji izbor.';

  @override
  String get pdfCoverPlaceTextTitle => 'Postavi tekst na ovo mesto';

  @override
  String get pdfCoverTextHere => 'Postavi tekst ovde';

  @override
  String get pdfDragAreaHint => 'Povuci oblast prstom ili mišem:';

  @override
  String get pdfDuplicate => 'Dupliraj';

  @override
  String get pdfEditAddTextBlock => 'Dodaj blok teksta';

  @override
  String get pdfEditAllHidden => 'Svi elementi su sakriveni.';

  @override
  String get pdfEditApplyElements => 'Upiši elemente na stranicu';

  @override
  String get pdfEditApplyFailed => 'Primena nije uspela';

  @override
  String get pdfEditElementsHeading => 'Elementi (redosled crtanja):';

  @override
  String get pdfEditElementsMode => 'Elementi';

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
      other: '$countString elemenata',
      few: '$countString elementa',
      one: '1 element',
    );
    return '$_temp0 upisano na stranicu $pageString (novi fajl).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Font se rekonstruiše što je moguće sličnije. Originalni font je u fajlu sadržan samo delimično i ne može se tačno ponovo koristiti.';

  @override
  String get pdfEditInfoBody =>
      '„Uredi red“: dodirni red teksta i vizuelno ga zameni — originalni tekst ostaje sadržan u fajlu i i dalje se može pronaći i kopirati; trajno uklanjanje je moguće samo preko „Zacrnjivanje“. „Elementi“: postavi novi tekst, slike i potpise na stranicu. Potpis se umeće kao slika — nije digitalni (kriptografski) potpis.';

  @override
  String get pdfEditInfoTitle => 'Dva načina na jednoj stranici';

  @override
  String get pdfEditLineMode => 'Uredi red';

  @override
  String get pdfEditLineReplaced =>
      'Red zamenjen (novi fajl). Originalni tekst ostaje sadržan u fajlu i može da se kopira.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pronađeno je $countString redova teksta — dodirni red.',
      few: 'Pronađena su $countString reda teksta — dodirni red.',
      one: 'Pronađen je 1 red teksta — dodirni red.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Duži zamenski tekst se ne preloma automatski kao u Wordu. Nakon zamene proveri da li sve staje na stranicu.';

  @override
  String get pdfEditNewLineText => 'Novi tekst reda';

  @override
  String get pdfEditNoLineHere => 'Nema reda teksta na ovom mestu.';

  @override
  String get pdfEditNoTextLayer =>
      'Ova stranica nema sloj teksta (sken) — uređivanje redova nije moguće, elementi jesu.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → ponovo nacrtano kao $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Stranica nije mogla da se učita';

  @override
  String get pdfEditReplaceAction => 'Zameni';

  @override
  String get pdfEditReplaceLineTitle => 'Zameni red (vizuelno)';

  @override
  String get pdfEditShowLines => 'Prikaži pronađene redove';

  @override
  String get pdfEditTitle => 'Uredi stranicu';

  @override
  String get pdfEditToggleVisibility => 'Prikaži/sakrij';

  @override
  String get pdfEditUnknownFont => 'nepoznat font';

  @override
  String get pdfEnterText => 'Unesi tekst.';

  @override
  String get pdfExportCancelled => 'Izvoz otkazan.';

  @override
  String get pdfExportCancelledShort => 'Otkazano.';

  @override
  String get pdfExportCurrent => 'Izvezi aktuelno stanje';

  @override
  String get pdfExportCurrentSaved => 'Aktuelno stanje sačuvano.';

  @override
  String get pdfExportCurrentShared => 'Aktuelno stanje je podeljeno.';

  @override
  String get pdfExportFileSaved => 'Fajl sačuvan.';

  @override
  String get pdfExportFileShared => 'Fajl je podeljen.';

  @override
  String get pdfExportNewPdfSaved => 'Novi PDF sačuvan.';

  @override
  String get pdfExportNewPdfShared => 'Novi PDF je podeljen.';

  @override
  String get pdfExportPdfSaved => 'PDF sačuvan.';

  @override
  String get pdfExportPdfShared => 'PDF je podeljen.';

  @override
  String get pdfExportRedactedSaved => 'Zacrnjeni PDF sačuvan.';

  @override
  String get pdfExportRedactedShared => 'Zacrnjeni PDF je podeljen.';

  @override
  String get pdfExportResult => 'Izvezi rezultat';

  @override
  String get pdfExportResultInAppFolder =>
      'Rezultat je u folderu aplikacije (izvoz otkazan).';

  @override
  String get pdfExportStampedSaved => 'PDF sa pečatom sačuvan.';

  @override
  String get pdfExportStampedShared => 'PDF sa pečatom je podeljen.';

  @override
  String get pdfEyedropper => 'Pipeta';

  @override
  String get pdfImage => 'Slika';

  @override
  String get pdfItalic => 'Kurziv';

  @override
  String get pdfLine => 'Linija';

  @override
  String get pdfLoadFailed => 'PDF nije mogao da se pročita';

  @override
  String get pdfLock => 'Zaključaj';

  @override
  String get pdfMoveDown => 'Pomeri nadole';

  @override
  String get pdfMoveUp => 'Pomeri nagore';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Stranica $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotacije';

  @override
  String get pdfObjectsEmptyBody =>
      'Ovaj PDF ne sadrži anotacije ni polja formulara.';

  @override
  String get pdfObjectsEmptyTitle => 'Nema dostupnih objekata';

  @override
  String get pdfObjectsFormFields => 'Polja formulara';

  @override
  String get pdfObjectsInfoBody =>
      'Uklonjeni objekti su u rezultatu zaista nestali (bez prebojavanja). Polja formulara se ne pojavljuju dodatno kao anotacije — njihova vidžet anotacija se uklanja zajedno sa poljem.';

  @override
  String get pdfObjectsInfoTitle => 'Anotacije i polja formulara';

  @override
  String get pdfObjectsLoadFailed => 'Objekti nisu mogli da se pročitaju';

  @override
  String get pdfObjectsRemoveConfirm => 'Ukloni';

  @override
  String get pdfObjectsRemoveFailed => 'Uklanjanje nije uspelo';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objekata biće uklonjeno iz nove radne kopije. Original ostaje nepromenjen.',
      few:
          '$countString objekta biće uklonjena iz nove radne kopije. Original ostaje nepromenjen.',
      one:
          '1 objekat biće uklonjen iz nove radne kopije. Original ostaje nepromenjen.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ukloni izbor ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Ukloniti objekte?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Uklonjeno je $countString objekata (novi radni fajl). Izvezi rezultat ako sve odgovara.',
      few:
          'Uklonjena su $countString objekta (novi radni fajl). Izvezi rezultat ako sve odgovara.',
      one:
          'Uklonjen je 1 objekat (novi radni fajl). Izvezi rezultat ako sve odgovara.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Ukloni objekte';

  @override
  String get pdfObjectsUnnamed => '(bez naziva)';

  @override
  String get pdfPageColon => 'Stranica:';

  @override
  String get pdfPageLoadFailed => 'Stranica nije mogla da se renderuje';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Primeni redosled';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString stranica biće uklonjeno iz radne kopije (original ostaje nepromenjen).',
      few:
          '$countString stranice biće uklonjene iz radne kopije (original ostaje nepromenjen).',
      one:
          '1 stranica biće uklonjena iz radne kopije (original ostaje nepromenjen).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Obriši izbor';

  @override
  String get pdfPagesDeleteTitle => 'Obrisati stranice?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano je $countString stranica.',
      few: 'Obrisane su $countString stranice.',
      one: 'Obrisana je 1 stranica.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Brisanje, sortiranje, rotiranje i deljenje stranica radi strukturno — tekst stranica ostaje tekst. Menjanje postojećeg teksta nije moguće. Original ostaje nepromenjen; na kraju izvezi rezultat.';

  @override
  String get pdfPagesInfoTitle => 'Tekst ostaje sačuvan';

  @override
  String get pdfPagesOrderApplied => 'Novi redosled preuzet.';

  @override
  String get pdfPagesRotateFirst => 'Rotiraj (prvi izbor)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString rotirana za 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izabrano je $countString stranica.',
      few: 'Izabrane su $countString stranice.',
      one: 'Izabrana je 1 stranica.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Podeli na izboru';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Opseg stranica $startString–$endString sačuvan kao poseban fajl.';
  }

  @override
  String get pdfPagesSplitShared => 'Opseg je podeljen.';

  @override
  String get pdfPagesTapToSelect => 'Dodirni stranice za izbor.';

  @override
  String get pdfPagesTitle => 'Upravljaj stranicama';

  @override
  String get pdfPick => 'Izaberi PDF';

  @override
  String pdfPickOther(String name) {
    return 'Izaberi drugi PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Postavi sliku';

  @override
  String get pdfPlaceTextTitle => 'Postavi tekst';

  @override
  String get pdfPlacementApply => 'Postavi i izvezi kao novi PDF';

  @override
  String get pdfPlacementFailed => 'Postavljanje nije uspelo';

  @override
  String get pdfPlacementHint =>
      'Povuci element prstom, skaliraj ga na ugaonoj ručki dole desno. Original ostaje nepromenjen — rezultat je novi fajl.';

  @override
  String get pdfPlacementUnknownElement => 'Nepoznat element.';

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

    return 'Položaj: $xString × $yString pt · Širina: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Pokrij pravougaonik bojom, zatim postavi tekst/sliku';

  @override
  String get pdfProCreatePdf => 'Napravi PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Komponuj prazne stranice (tekst, slika, oblici) i sačuvaj u trezoru';

  @override
  String get pdfProCurrentDate => 'Aktuelni datum';

  @override
  String get pdfProEnterStampText => 'Prvo unesi tekst pečata.';

  @override
  String get pdfProFavorites => 'Omiljeno';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Omiljeni pečati nisu mogli da se učitaju';

  @override
  String get pdfProInfoBody =>
      'PDF Pro radi strukturno: postojeći tekst ostaje sačuvan i može da se kopira. Pošteno ograničenje: postojeći tekst može samo vizuelno da se zameni (pokrije i ponovo napiše) — originalni tekst pri tome ostaje sadržan u fajlu; trajno uklanjanje je moguće samo preko rasterskog zacrnjivanja. Original uvek ostaje nepromenjen.';

  @override
  String get pdfProInfoTitle => 'Pravo uređivanje sa slojem teksta';

  @override
  String get pdfProManagePagesSubtitle =>
      'Brisanje, preslaganje, rotiranje, deljenje — sa pregledom';

  @override
  String get pdfProManageSignatures => 'Upravljaj sačuvanim potpisima';

  @override
  String get pdfProManageSignaturesSubtitle => 'Napravi, pogledaj, obriši';

  @override
  String get pdfProObjectsSubtitle =>
      'Navedi i obriši anotacije i polja formulara';

  @override
  String get pdfProPageEditor => 'Uredi stranicu (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Dodirni red i zameni ga — ili postavi tekst, slike i potpise na stranicu';

  @override
  String get pdfProPageNumbers => 'Brojevi stranica („Stranica X od Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranica',
    );
    return 'Izaberi drugi PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotografija ili slika iz fajla';

  @override
  String get pdfProPlaceSignature => 'Postavi sačuvani potpis';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Umetni potpis koji se može ponovo koristiti';

  @override
  String get pdfProPlaceStamp => 'Postavi pečat';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst u okviru, crven ili siv';

  @override
  String get pdfProPlaceTextSubtitle => 'Slobodan tekst sa veličinom i bojom';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Traži tekst, pokrij ga i ponovo napiši — originalni tekst ostaje sadržan u fajlu';

  @override
  String get pdfProSaveFavorite => 'Sačuvaj kao omiljeno';

  @override
  String get pdfProStampAction => 'Pečatiraj';

  @override
  String get pdfProStampAllTitle => 'Pečatiraj na sve stranice';

  @override
  String get pdfProStampPages => 'Pečatiraj brojeve stranica / datum';

  @override
  String get pdfProStampPagesSubtitle => 'Na sve stranice, dole na sredini';

  @override
  String get pdfRectangle => 'Pravougaonik';

  @override
  String get pdfReplaceAnyway => 'Ipak zameni';

  @override
  String get pdfReplaceApplyExport => 'Zameni i izvezi kao novi PDF';

  @override
  String get pdfReplaceBgSampled => 'Boja pozadine preuzeta sa stranice.';

  @override
  String get pdfReplaceCaseSensitive => 'Razlikuj velika/mala slova';

  @override
  String get pdfReplaceEnterQuery => 'Unesi tekst za pretragu.';

  @override
  String get pdfReplaceEnterReplacement => 'Unesi zamenski tekst.';

  @override
  String get pdfReplaceFailed => 'Zamena nije uspela';

  @override
  String get pdfReplaceFontNote =>
      'Font se rekonstruiše što je moguće sličnije. Originalni font je u fajlu sadržan samo delimično i ne može se tačno ponovo koristiti. Duži zamenski tekst se ne preloma automatski kao u Wordu — nakon zamene proveri da li sve staje na stranicu.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Veličina fonta mora biti veća od 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pronađeno je $countString pogodaka. Dodirni označeni pogodak da ga zameniš.',
      few:
          'Pronađena su $countString pogotka. Dodirni označeni pogodak da ga zameniš.',
      one: 'Pronađen je 1 pogodak. Dodirni označeni pogodak da ga zameniš.',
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
      other: '$countString pogodaka na ovoj stranici',
      few: '$countString pogotka na ovoj stranici',
      one: '1 pogodak na ovoj stranici',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Novi tekst se piše preko pokrivenog mesta. Originalni tekst ostaje sadržan u fajlu i i dalje se može pronaći i kopirati. Za trajno uklanjanje teksta koristi „Zacrnjivanje“.';

  @override
  String get pdfReplaceInfoTitle => 'Vizuelna zamena';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nema pogotka za „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nema pogotka za „$query“. Napomena: stranica(e) $pages nemaju sloj teksta (sken) — tamo se ne može pretraživati.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Stranica(e) $pages nemaju sloj teksta (sken) i nisu pretražene.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nZamena zbog toga može ostati uočljiva u dokumentu. Ipak zameniti?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Zamena može biti uočljiva';

  @override
  String get pdfReplaceReplacementLabel => 'Zamenski tekst';

  @override
  String get pdfReplaceSearchLabel => 'Tekst za pretragu';

  @override
  String get pdfReplaceSelectHitFirst => 'Prvo izaberi pogodak.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Izabrano: „$text“ (stranica $pageString';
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
  String get pdfReplaceTitle => 'Zameni tekst (vizuelno)';

  @override
  String get pdfSaveSafTooltip => 'Sačuvaj PDF (SAF)';

  @override
  String get pdfSaved => 'PDF sačuvan.';

  @override
  String get pdfSearchButton => 'Traži';

  @override
  String get pdfSearchFailed => 'Pretraga nije uspela';

  @override
  String pdfSelectedElement(String label) {
    return 'Izabrano: $label';
  }

  @override
  String get pdfShareTooltip => 'Podeli PDF';

  @override
  String get pdfShared => 'PDF je podeljen.';

  @override
  String get pdfSignature => 'Potpis';

  @override
  String get pdfSizePtLabel => 'Veličina (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Veličina: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Dodirni stranicu …';

  @override
  String get pdfText => 'Tekst';

  @override
  String get pdfTextColorLabel => 'Boja teksta:';

  @override
  String get pdfToolsCompress => 'Kompresuj PDF';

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

    return 'Rezultat ($resultBytesString bajtova) nije manji od originala ($originalBytesString bajtova). Ništa nije izvezeno — original ostaje bolji fajl.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Ponovo kodiraj stranice kao slike — pošteno, sa poređenjem veličina';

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

    return 'Kompresovano: $originalBytesString → $resultBytesString bajtova.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Ugradi potpis';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Postavi sačuvani ili novi potpis slobodno na stranicu (nije kvalifikovani potpis)';

  @override
  String get pdfToolsHowBody =>
      'Stranice se na uređaju obrađuju kao slike. Rezultat je novi PDF bez sloja teksta (stranice se ne mogu pretraživati) i bez metapodataka originala. Original uvek ostaje nepromenjen.';

  @override
  String get pdfToolsHowTitle => 'Kako alati rade';

  @override
  String get pdfToolsMerge => 'Spoji PDF-ove';

  @override
  String get pdfToolsMergeSubtitle =>
      'Više PDF-ova u jedan PDF u izabranom redosledu';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Spojeno: $countString PDF-ova → novi fajl napravljen.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Postavi tekst, pečate i slike, upravljaj stranicama — sloj teksta ostaje sačuvan';

  @override
  String get pdfToolsProcessing =>
      'Obrađuje se — velikim PDF-ovima treba trenutak.';

  @override
  String get pdfToolsRedact => 'Zaista zacrni (redakcija)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Oblasti se uklanjaju kao pikseli — ne samo prebojavaju';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Nacrtaj potpise jednom i koristi ih koliko god često želiš';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Izaberi najmanje 2 PDF-a.';

  @override
  String get pdfToolsTitle => 'PDF alati';

  @override
  String get pdfUnlock => 'Otključaj';

  @override
  String get redactApply => 'Primeni';

  @override
  String get redactApplyExport => 'Zacrni i izvezi kao novi PDF';

  @override
  String get redactConfirmLabel => 'Zacrni';

  @override
  String get redactConfirmMessage =>
      'Označene oblasti biće trajno zacrnjene kao pikseli na rasterskoj kopiji stranice. Rezultat je novi PDF bez sloja teksta; original ostaje nepromenjen. Proveri rezultat pre prosleđivanja.';

  @override
  String get redactConfirmTitle => 'Zaista zacrniti?';

  @override
  String get redactDeleteProfileTooltip => 'Obriši profil';

  @override
  String get redactDragHint => 'Povuci oblasti prstom ili mišem:';

  @override
  String get redactFailed => 'Zacrnjivanje nije uspelo';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblasti',
      few: '$countString oblasti',
      one: '1 oblašću',
    );
    return 'Aktuelne oblasti na ovoj stranici biće zamenjene sa $_temp0 profila. Profili su nezavisni od stranice (relativne koordinate): na stranicama drugog formata oblasti su relativno na istom mestu, ali mogu pokrivati drugi sadržaj — proveri oznake pre zacrnjivanja.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Primeniti profil „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name“ je oštećen';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil nije mogao da se obriše';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Zaista obrisati profil „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Obrisati profil?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name“ nema oblasti.';
  }

  @override
  String get redactProfileNameLabel =>
      'Naziv profila (npr. kopija lične karte)';

  @override
  String get redactProfileSaveFailed => 'Profil nije mogao da se sačuva';

  @override
  String get redactProfileSaveTitle => 'Sačuvaj profil';

  @override
  String redactProfileSaved(String name) {
    return 'Profil „$name“ sačuvan.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profili nisu mogli da se učitaju';

  @override
  String get redactProfilesNote =>
      'Profili su nezavisni od stranice (relativne koordinate). Primena zamenjuje oblasti trenutno izabrane stranice — uvek tek nakon potvrde.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblasti',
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

    return 'Oznaka oblasti $indexString';
  }

  @override
  String get redactRemoveRegion => 'Ukloni oblast';

  @override
  String get redactSaveRegionsAsProfile => 'Sačuvaj oblasti kao profil';

  @override
  String get redactSavedProfiles => 'Sačuvani profili';

  @override
  String get redactTitle => 'Zaista zacrni';

  @override
  String get redactVerifyButton => 'Proveri zacrnjivanje (provera)';

  @override
  String get redactVerifyCoveredTitle => 'Pojmovi pokriveni u originalu:';

  @override
  String get redactVerifyFailed => 'Provera nije uspela';

  @override
  String get redactVerifyImportant =>
      'Važno: provera ispituje sloj teksta. Ono što bi na samoj slici ostalo čitljivo, ona ne može da vidi — uporedi listu pojmova iznad sa slikom rezultata pre nego što ga proslediš.';

  @override
  String get redactVerifyNoText =>
      'Ispod zacrnjenih oblasti nije bilo čitljivog teksta (npr. sken bez sloja teksta) — provera teksta nije mogla da proveri pojmove. Samostalno kontroliši sliku rezultata.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Samo delimično pokriveno — proveri na slici rezultata: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Svi pokriveni pojmovi se u rezultatu više ne mogu pronaći.';

  @override
  String get redactVerifyRasterNote =>
      'Rezultat je rasterska slika bez sloja teksta — pojmovi se tamo ne mogu pretraživati ni kopirati.';

  @override
  String get redactVerifyTitle => 'Provera zacrnjivanja';

  @override
  String redactVerifyWarning(String terms) {
    return 'Upozorenje: ovi pojmovi su u rezultatu još pronađeni: $terms';
  }

  @override
  String get redactWhyBody =>
      'Jednostavno prebojavanje ostavlja tekst u PDF-u — on ostaje kopirljiv. Ovde se stranica renderuje kao slika i oblasti se zamenjuju kao pikseli. Cena: rezultat je slikovni PDF bez sloja teksta i ne može se pretraživati. Original uvek ostaje nepromenjen.';

  @override
  String get redactWhyTitle => 'Zašto rastersko zacrnjivanje?';

  @override
  String get reminderAddButton => 'Dodaj podsetnik';

  @override
  String get reminderAnchorContractEnd => 'Kraj ugovora';

  @override
  String get reminderAnchorFieldLabel => 'Referentna tačka';

  @override
  String get reminderAnchorNoticeDay => 'Dan otkaza';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset pre $anchor → nedostaje referentni datum';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset unapred → podsetnik na dan $date';
  }

  @override
  String get reminderValueFieldLabel => 'Vrednost';

  @override
  String get reminderWholeNumberError => 'Unesi ceo broj od najmanje 1.';

  @override
  String get roomsAdd => 'Prostorija';

  @override
  String get roomsAddDefect => 'Dodaj nedostatak';

  @override
  String get roomsAddTitle => 'Dodaj prostoriju';

  @override
  String get roomsConditionDefect => 'Nedostaci';

  @override
  String get roomsConditionHeader => 'Stanje';

  @override
  String roomsConditionLine(String condition) {
    return 'Stanje: $condition';
  }

  @override
  String get roomsConditionOk => 'u redu';

  @override
  String get roomsConditionOpen => 'otvoreno';

  @override
  String get roomsConditionUninspected => 'nije provereno';

  @override
  String get roomsDefectCostHelper =>
      'Za obračun kaucije pri iseljenju; prazno = nije kvantifikovano.';

  @override
  String get roomsDefectCostInvalid => 'Nevažeći iznos (npr. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Troškovi popravke (opciono)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Nedostatak „$title“ biće obrisan sa svim fotografijama.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Obrisati nedostatak?';

  @override
  String get roomsDefectDeleteTooltip => 'Obriši nedostatak';

  @override
  String get roomsDefectDescLabel => 'Opis';

  @override
  String get roomsDefectEditTitle => 'Uredi nedostatak';

  @override
  String get roomsDefectTitleLabel => 'Opis *';

  @override
  String get roomsDefectsHeader => 'Nedostaci';

  @override
  String get roomsDeleteRoom => 'Obriši prostoriju';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Prostorija „$name“ biće obrisana sa svim nedostacima i fotografijama.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Obrisati prostoriju?';

  @override
  String get roomsEmpty => 'Nema prostorija.';

  @override
  String get roomsNameLabel => 'Naziv prostorije';

  @override
  String get roomsNoDefects => 'Nema nedostataka u ovoj prostoriji.';

  @override
  String get roomsNotFound => 'Prostorija nije pronađena.';

  @override
  String get roomsPhotoImportFailed => 'Fotografija nije mogla da se uveze';

  @override
  String get roomsPhotosLoadFailed => 'Fotografije nisu mogle da se učitaju';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Troškovi popravke: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Troškovi popravke: nisu kvantifikovani';

  @override
  String get roomsRoom => 'Prostorija';

  @override
  String get roomsTitle => 'Prostorije i nedostaci';

  @override
  String get save => 'Sačuvaj';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ova kutija nije pronađena (kutija $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Strani QR kod (neće se izvršiti):\n$code';
  }

  @override
  String get scanHint =>
      'Drži nalepnicu kutije u okviru — kutija se otvara direktno. Radi u potpunosti van mreže.';

  @override
  String get scanTitle => 'Skeniraj QR kod';

  @override
  String get scanTorchTooltip => 'Baterijska lampa';

  @override
  String get search => 'Pretraga';

  @override
  String get searchBoxGone => 'Kutija više ne postoji.';

  @override
  String get searchBoxItems => 'Sadržaj kutije';

  @override
  String get searchBoxes => 'Kutije';

  @override
  String get searchChecklist => 'Kontrolna lista';

  @override
  String get searchDocuments => 'Dokumenti';

  @override
  String get searchEmptyPrompt => 'Unesi pojam za pretragu svih modula.';

  @override
  String get searchEntryGone => 'Stavka više ne postoji.';

  @override
  String get searchFieldLabel => 'Pretraga';

  @override
  String get searchHandovers => 'Primopredaje';

  @override
  String get searchHintExample =>
      'npr. kuhinjski aparat, ugovor o zakupu, prijava adrese …';

  @override
  String get searchLedger => 'Knjiženja';

  @override
  String get searchLocalNote =>
      'Pretraga radi u potpunosti na ovom uređaju (FTS5 indeks). Nikakvi podaci se ne šalju.';

  @override
  String get searchNoDetailPage =>
      'Za ovaj pogodak ne postoji stranica sa detaljima.';

  @override
  String searchNoResults(String query) {
    return 'Nema pogodaka za „$query“.';
  }

  @override
  String get searchOther => 'Ostalo';

  @override
  String get searchSubscriptions => 'Pretplate i ugovori';

  @override
  String get searchTaskGone => 'Zadatak više ne postoji.';

  @override
  String get searchTemplateDrafts => 'Nacrti šablona';

  @override
  String get seedItemBroadcastFee =>
      'Prijavi promenu adrese za pretplatu za javni servis';

  @override
  String get seedItemCarInsurance =>
      'Prijavi promenu vozila (ako ga imaš), promeni adresu kod osiguravača';

  @override
  String get seedItemDefrostFridge =>
      'Odledi frižider, potroši zamrznutu hranu';

  @override
  String get seedItemDepositReturn => 'Prati povraćaj kaucije za stari stan';

  @override
  String get seedItemDepositReturnDesc =>
      'Dokumentuj u knjizi kaucije primopredaje.';

  @override
  String get seedItemHandoverProtocol =>
      'Zapisnik o primopredaji starog i novog stana sa fotografijama i potpisom';

  @override
  String get seedItemInternet =>
      'Prenesi internet/telefon ili sklopi novi ugovor';

  @override
  String get seedItemKeyHandoverDates =>
      'Dogovori termine primopredaje ključeva za stari/novi stan';

  @override
  String get seedItemLeaseSigned =>
      'Ugovor o zakupu novog stana potpisan, kaucija razjašnjena';

  @override
  String get seedItemMailForwarding =>
      'Podesi zahtev za prosleđivanje pošte kod pošte';

  @override
  String get seedItemMeterPhotos => 'Fotografiši stanja brojila u starom stanu';

  @override
  String get seedItemMeterPhotosDesc =>
      'Najbolje zabeležiti direktno u modulu Primopredaja.';

  @override
  String get seedItemMovers =>
      'Rezerviši firmu za selidbe/prevoz ili organizuj pomagače';

  @override
  String get seedItemMovingDay =>
      'Dan selidbe: prebroj kutije, QR skeniranje pri utovaru/istovaru';

  @override
  String get seedItemNamePlates =>
      'Pločice sa imenom na zvonu/poštanskom sandučetu, proveri stan na nedostatke';

  @override
  String get seedItemNotifyAddress =>
      'Obavesti poslodavca, zdravstveno osiguranje i banku o novoj adresi';

  @override
  String get seedItemPackingSupplies =>
      'Nabavi kutije, materijal za pakovanje i nalepnice; reši se suvišnih stvari';

  @override
  String get seedItemRegistration => 'Prijava adrese kod matične službe';

  @override
  String get seedItemRegistrationDesc =>
      'Uobičajeni rok: 14 dana nakon useljenja — proveri lokalno.';

  @override
  String get seedItemStandingOrders =>
      'Proveri trajne naloge i pretplate za novu adresu/troškove';

  @override
  String get seedItemTerminateOld => 'Otkaži stari stan u roku';

  @override
  String get seedItemTerminateOldDesc =>
      'Proveri rok u sopstvenom ugovoru o zakupu.';

  @override
  String get seedItemUnpackInventory =>
      'Sve kutije raspakovane? Izvezi inventar za osiguranje domaćinstva';

  @override
  String get seedItemUtilities => 'Struja/gas: odjava starog, prijava novog';

  @override
  String get seedItemUtilitiesDesc =>
      'Zabeleži stanja brojila na dan primopredaje (modul Primopredaja).';

  @override
  String get seedKeyTypeBasement => 'Podrum';

  @override
  String get seedKeyTypeFlat => 'Stan';

  @override
  String get seedKeyTypeFrontDoor => 'Ulazna vrata';

  @override
  String get seedKeyTypeGarage => 'Garaža';

  @override
  String get seedKeyTypeMailbox => 'Poštansko sanduče';

  @override
  String get seedKeyTypeOther => 'Ostalo';

  @override
  String get seedRoomBalcony => 'Balkon/terasa';

  @override
  String get seedRoomBasement => 'Podrum';

  @override
  String get seedRoomBathroom => 'Kupatilo';

  @override
  String get seedRoomBedroom => 'Spavaća soba';

  @override
  String get seedRoomGarage => 'Garaža/parking mesto';

  @override
  String get seedRoomHallway => 'Hodnik';

  @override
  String get seedRoomKidsRoom => 'Dečija soba';

  @override
  String get seedRoomKitchen => 'Kuhinja';

  @override
  String get seedRoomLivingRoom => 'Dnevna soba';

  @override
  String get seedRoomOffice => 'Kancelarija';

  @override
  String get seedRoomStorage => 'Ostava';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Podešavanja';

  @override
  String get settingsBackupReminderSubtitle =>
      'Napomena ako rezervna kopija nikada nije napravljena ili nije napravljena više od 30 dana.';

  @override
  String get settingsBackupReminderTitle =>
      'Podsetnik za rezervnu kopiju na početnom ekranu';

  @override
  String get settingsBrowserOpenFailed =>
      'Pregledač nije mogao da se otvori — adresu iznad otvori ručno.';

  @override
  String get settingsCheckUpdates => 'Proveri ažuriranja';

  @override
  String get settingsCopyDiagnostics => 'Kopiraj dijagnostičke informacije';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopira verziju aplikacije i informacije o uređaju u privremenu memoriju. Ništa se ne šalje automatski.';

  @override
  String get settingsDiagnosticsCopied => 'Dijagnostičke informacije kopirane.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVerzija šeme: $schemaString\nPlatforma: Android (van mreže)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Potpuno blokira proveru ažuriranja: ne vrši se nikakav pristup internetu — ni pri „Proveri ažuriranja“.';

  @override
  String get settingsForceOfflineTitle => 'Prisili režim van mreže';

  @override
  String get settingsInstalledVersion => 'Instalirana verzija';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageHint =>
      'Jezik interfejsa aplikacije. „Sistemski jezik“ preuzima jezik tvog uređaja ako je podržan, inače engleski.';

  @override
  String get settingsLanguageSystem => 'Sistemski jezik';

  @override
  String get settingsOpenReleasePage => 'Otvori stranicu izdanja';

  @override
  String get settingsReminderLeadEmpty =>
      'Unesi bar jedno važeće vreme najave.';

  @override
  String get settingsReminderLeadHelper =>
      'Npr. „14,3“ = 14 i 3 dana pre roka. Koriste se neprecizni alarmi (bez tačnog alarma), podsetnici stižu oko 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Unesi samo cele brojeve, odvojene zarezima — nije sačuvano.';

  @override
  String get settingsReminderLeadLabel =>
      'Vreme najave podsetnika (dani, odvojeni zarezima)';

  @override
  String get settingsReminderLeadSaved => 'Vreme najave sačuvano.';

  @override
  String get settingsSectionAppearance => 'Izgled';

  @override
  String get settingsSectionDiagnostics => 'Dijagnostika';

  @override
  String get settingsSectionPhotos => 'Fotografije';

  @override
  String get settingsSectionReminders => 'Podsetnici';

  @override
  String get settingsSectionUpdates => 'Ažuriranja';

  @override
  String get settingsStripExifSubtitle =>
      'Uklanja, između ostalog, GPS lokacije iz uvezenih fotografija. Može da se promeni po fotografiji u dijalogu za uvoz.';

  @override
  String get settingsStripExifTitle =>
      'Ukloni EXIF podatke pri uvozu (podrazumevano)';

  @override
  String get settingsThemeDark => 'Tamno';

  @override
  String get settingsThemeLight => 'Svetlo';

  @override
  String get settingsThemeSystem => 'Sistemski podrazumevano';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Verzija $version je dostupna';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Verzija $version je dostupna.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Provera ažuriranja je blokirana prisilnim režimom van mreže.';

  @override
  String get settingsUpdateCheckFailed =>
      'Provera trenutno nije moguća (nema mreže ili server nije dostupan) — aplikacija nastavlja normalno da radi van mreže.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikacija radi u potpunosti van mreže. Samo provera ažuriranja koristi internet: preuzima malu datoteku verzije i poredi verziju — nikakvi podaci sa tvog uređaja se ne šalju. Ažuriranja preuzimaš samostalno preko stranice izdanja; aplikacija ništa ne instalira sama.';

  @override
  String get settingsUpdateUpToDate => 'Imaš najnoviju verziju.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Ipak potpiši';

  @override
  String get signBackToCheck => 'Nazad na proveru';

  @override
  String get signBothRequired =>
      'Potrebna su oba potpisa (potpiši pravilno, ne samo dodirni).';

  @override
  String get signChooseTitle => 'Izaberi potpis';

  @override
  String get signClearSignature => 'Obriši potpis';

  @override
  String get signConfirmMessage =>
      'Nakon potpisivanja zapisnik je zaključan i više se ne može menjati. Lanac heševa se zamrzava. Ispravke su nakon toga moguće samo kao nova verzija.';

  @override
  String get signConfirmTitle => 'Potpisati primopredaju?';

  @override
  String signCreatedOn(String date) {
    return 'Napravljeno $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Potpis „$name“ biće obrisan sa svojim fajlovima. Već napravljeni PDF-ovi ostaju nepromenjeni.';
  }

  @override
  String get signDeleteTitle => 'Obrisati potpis?';

  @override
  String get signDeleteTooltip => 'Obriši potpis';

  @override
  String get signDeleted => 'Potpis obrisan.';

  @override
  String get signDisclaimerShort =>
      'Potpisi su jednostavni elektronski potpisi, a ne kvalifikovani elektronski potpis prema eIDAS-u. Lanac heševa čini naknadne izmene uočljivim.';

  @override
  String get signDisclaimerTime =>
      'Napomena: vremena potiču od sata uređaja i nisu zaštićena od falsifikovanja. Potpisi nisu kvalifikovani elektronski potpis prema eIDAS-u.';

  @override
  String get signDrawNew => 'Nacrtaj novi';

  @override
  String get signDrawNewEllipsis => 'Nacrtaj novi …';

  @override
  String get signDrawTitle => 'Nacrtaj potpis';

  @override
  String get signEmptyOrTooShort => 'Potpis je prazan ili prekratak.';

  @override
  String get signEmptyText =>
      'Još nema sačuvanog potpisa.\nNacrtaj potpis i koristi ga koliko god često želiš za ugrađivanje u PDF-ove.';

  @override
  String get signFileMissing => 'Fajl nedostaje!';

  @override
  String get signImageNote =>
      'Potpis se umeće kao slika. Ovo nije digitalni (kriptografski) potpis.';

  @override
  String get signIncompleteText =>
      'Ove stavke još nedostaju. Sada se možeš vratiti na proveru ili svesno ipak potpisati.';

  @override
  String get signIncompleteTitle => 'Zapisnik je još nepotpun';

  @override
  String get signInfoBody =>
      'Nacrtaj jednom, postavljaj na PDF stranice koliko god često želiš. Čuva se samo crtež poteza (proziran) — ovo nije kvalifikovani elektronski potpis prema eIDAS-u.';

  @override
  String get signInfoTitle => 'Čemu služe sačuvani potpisi?';

  @override
  String get signIntro =>
      'Obe strane potpisuju direktno na uređaju. Nakon toga se izračunava lanac heševa i primopredaja se zaključava.';

  @override
  String signLandlordSignature(String name) {
    return 'Potpis stanodavca ($name)';
  }

  @override
  String get signNameHint => 'npr. Moje ime';

  @override
  String get signNameLabel => 'Naziv potpisa';

  @override
  String get signNameRequired => 'Unesi naziv za potpis.';

  @override
  String get signNavSubtitleSigned => 'Proveri potpise i lanac heševa';

  @override
  String get signNavSubtitleUnsigned =>
      'Stanar i stanodavac potpisuju, lanac heševa se zamrzava';

  @override
  String get signNoneYetLong =>
      'Još nema sačuvanog potpisa — prvo napravi jedan pod „Sačuvani potpisi“.';

  @override
  String get signNoneYetShort =>
      'Još nema sačuvanog potpisa — prvo napravi jedan.';

  @override
  String get signNowButton => 'Potpiši sada i zaključaj';

  @override
  String get signPadLabel => 'Potpis';

  @override
  String get signPlaceTitle => 'Postavi potpis';

  @override
  String get signRenderFailed => 'Potpis nije mogao da se renderuje.';

  @override
  String get signSaved => 'Potpis sačuvan.';

  @override
  String get signSavedFile => 'Potpis sačuvan (SVG fajl)';

  @override
  String get signSavedTitle => 'Sačuvani potpisi';

  @override
  String get signSignedSubtitle => 'Ova primopredaja je zaključana.';

  @override
  String get signSignedTitle => 'Potpisano';

  @override
  String get signSigningButton => 'Potpisuje se …';

  @override
  String get signSuccess => 'Primopredaja potpisana i zaključana.';

  @override
  String signTenantSignature(String name) {
    return 'Potpis stanara ($name)';
  }

  @override
  String get signTitle => 'Potpiši';

  @override
  String get signUndoStroke => 'Poništi poslednji potez';

  @override
  String get signViewTitle => 'Pogledaj potpise';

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
      other: '$charsString znakova',
      few: '$charsString znaka',
      one: '1 znak',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString reči',
      few: '$wordsString reči',
      one: '1 reč',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString redova',
      few: '$linesString reda',
      one: '1 red',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 znakova';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ će biti trajno obrisan.';
  }

  @override
  String get storageDeleteExportTitle => 'Obrisati izvoz?';

  @override
  String get storageDeleteExportTooltip => 'Obriši izvoz';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ će biti trajno obrisan. Ovo se ne može poništiti.';
  }

  @override
  String get storageDeleteFileTitle => 'Obrisati fajl?';

  @override
  String get storageDeleteFileTooltip => 'Obriši fajl';

  @override
  String get storageEmptyReport => 'Nema dostupnog izveštaja.';

  @override
  String get storageExportsSection => 'Izvozi';

  @override
  String get storageHealthSubtitle =>
      'Proširena provera: baza podataka, indeks pretrage, fajlovi, lanci heševa, dozvole, stanje ažuriranja i van mreže. Samo za čitanje; popravke samo na izričitu akciju.';

  @override
  String get storageIntegrityError => 'Integritet baze podataka: GREŠKA';

  @override
  String get storageIntegrityNote =>
      'Provereno pomoću PRAGMA integrity_check. U slučaju grešaka vrati rezervnu kopiju iz ispravnog fajla.';

  @override
  String get storageIntegrityOk => 'Integritet baze podataka: u redu';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString medijskih fajlova',
      few: '$countString medijska fajla',
      one: '1 medijski fajl',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nema fajlova za izvoz.';

  @override
  String get storageNoOrphans => 'Nisu pronađeni fajlovi bez reference.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fajlova bez reference',
      few: '$countString fajla bez reference',
      one: '1 fajl bez reference',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ove fajlove više ne koristi nijedna stavka. Brisanje je trajno.';

  @override
  String get storageOrphansSection =>
      'Medijski fajlovi bez reference (siročad)';

  @override
  String get storageTitle => 'Prostor i integritet';

  @override
  String storageTotalSize(String size) {
    return 'Ukupna veličina: $size';
  }

  @override
  String get subAddTitle => 'Dodaj pretplatu';

  @override
  String get subAmountLabel => 'Iznos';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mesec)';
  }

  @override
  String get subBillingLabel => 'Obračun';

  @override
  String subCancelBySuffix(String date) {
    return '\nOtkazati do: $date';
  }

  @override
  String get subCycleHalfyearly => 'polugodišnje';

  @override
  String get subCycleMonthly => 'mesečno';

  @override
  String get subCycleQuarterly => 'tromesečno';

  @override
  String get subCycleWeekly => 'nedeljno';

  @override
  String get subCycleYearly => 'godišnje';

  @override
  String get subDeadlinePassedSuffix => ' — rok je istekao!';

  @override
  String subDeleteMessage(String title) {
    return 'Pretplata „$title“ biće obrisana.';
  }

  @override
  String get subDeleteTitle => 'Obrisati pretplatu?';

  @override
  String get subEditTitle => 'Uredi pretplatu';

  @override
  String get subEmpty =>
      'Nema zabeleženih pretplata ili ugovora.\nUnesi svoje tekuće ugovore da pratiš mesečne i godišnje troškove i otkazne rokove.';

  @override
  String get subFab => 'Pretplata';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Pretplata „$title“ biće označena kao otkazana i više se ne računa u mesečno opterećenje.';
  }

  @override
  String get subMarkCancelledTitle => 'Označiti kao otkazano?';

  @override
  String get subMarkCancelledTooltip => 'Označi kao otkazano';

  @override
  String get subMonthlyTotalTitle => 'Mesečno opterećenje svih pretplata';

  @override
  String get subNextRenewalLabel => 'Sledeće produženje / kraj ugovora';

  @override
  String get subNotFound => 'Pretplata nije pronađena.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Otkazati najkasnije: $deadline (produženje: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Otkazati do“ = produženje minus otkazni rok.';

  @override
  String subPerYear(String amount) {
    return 'godišnje: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projekcija: $monthly mesečno · $yearly godišnje';
  }

  @override
  String get subProviderLabel => 'Pružalac';

  @override
  String subRenewalSuffix(String date) {
    return '\nProduženje: $date';
  }

  @override
  String get subTitle => 'Pretplate i ugovori';

  @override
  String get termAidCatAll => 'Sve';

  @override
  String get termAidCatBehoerde => 'Institucije i dokazi';

  @override
  String get termAidCatGeld => 'Novac i kaucija';

  @override
  String get termAidCatUebergabe => 'Primopredaja';

  @override
  String get termAidCatUmzug => 'Selidba i logistika';

  @override
  String get termAidCatVertrag => 'Ugovor i otkaz';

  @override
  String get termAidDisclaimer =>
      'Kratka orijentacija za svakodnevicu — nije pravni savet.';

  @override
  String get termAidEntrySubtitle =>
      'Nemački stručni pojmovi prevedeni i ukratko objašnjeni';

  @override
  String get termAidExplanationLabel => 'Objašnjenje na nemačkom';

  @override
  String get termAidGermanLabel => 'Nemački pojam';

  @override
  String get termAidIntro =>
      'Nemački stručni pojmovi u vezi sa zakupom i selidbom — prevedeni i ukratko objašnjeni, da bi pravilno razvrstao pisma, ugovore i dokumente.';

  @override
  String get termAidNoResults => 'Pojam nije pronađen.';

  @override
  String get termAidSearchHint => 'Traži pojam …';

  @override
  String get termAidTitle => 'Pomoć za nemačke pojmove';

  @override
  String tplAddEntry(String label) {
    return '$label: Dodaj unos';
  }

  @override
  String get tplAddItem => 'Dodaj stavku';

  @override
  String get tplAlignCenter => 'Centrirano';

  @override
  String get tplAlignLeft => 'Levo';

  @override
  String get tplApply => 'Primeni';

  @override
  String get tplChangeDesign => 'Promeni dizajn';

  @override
  String get tplChoosePhoto => 'Izaberi fotografiju';

  @override
  String get tplContinueToForm => 'Nastavi na formular';

  @override
  String get tplContinueToText => 'Nastavi na tekst';

  @override
  String get tplCreatePdf => 'Napravi PDF';

  @override
  String get tplCustomRateHint => 'npr. 8,5';

  @override
  String get tplCustomRateLabel => 'Sopstvena stopa (u procentima)';

  @override
  String get tplDesignIntro =>
      'Prvo izaberi dizajn. Kasnije ga možeš promeniti sa istim podacima.';

  @override
  String get tplDocumentGone => 'Ovaj dokument više ne postoji.';

  @override
  String get tplDocumentNotFound => 'Dokument nije pronađen';

  @override
  String get tplDocumentTextLabel => 'Tekst dokumenta (slobodno izmenjiv)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Unos $numberString';
  }

  @override
  String get tplExport => 'Izvezi';

  @override
  String get tplExportCancelled => 'Izvoz otkazan.';

  @override
  String get tplFillAtLeastOneItem => 'Popuni bar jednu stavku.';

  @override
  String tplFillField(String label) {
    return 'Popuni „$label“.';
  }

  @override
  String get tplFullTextNote => 'Kompletan tekst se uvek preuzima u PDF.';

  @override
  String get tplItemDescription => 'Opis';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Stavka $numberString';
  }

  @override
  String get tplItemQuantity => 'Količina';

  @override
  String get tplItemUnitPrice => 'Jedinična cena';

  @override
  String get tplItems => 'Stavke';

  @override
  String get tplPdfSaved => 'PDF sačuvan.';

  @override
  String get tplPdfSavedToVault => 'PDF sačuvan u trezoru.';

  @override
  String get tplPdfShared => 'PDF je podeljen.';

  @override
  String get tplPhotoTaken => 'Fotografija preuzeta.';

  @override
  String get tplRemoveEntry => 'Ukloni unos';

  @override
  String get tplRemoveItem => 'Ukloni stavku';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Nedostaje obavezno polje: $label';
  }

  @override
  String get tplReset => 'Resetuj';

  @override
  String get tplSaveToVault => 'Sačuvaj u trezoru';

  @override
  String get tplSaveToVaultAgain => 'Ponovo sačuvaj u trezoru';

  @override
  String get tplSavedInVaultBanner => 'Ovaj PDF je sačuvan u trezoru.';

  @override
  String get tplShare => 'Podeli';

  @override
  String get tplSmallBusinessNote => 'Mali preduzetnik (§ 19 UStG): bez PDV-a.';

  @override
  String get tplStepDesign => 'Dizajn';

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

    return 'Korak $stepString od $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Tekst';

  @override
  String tplTotalsGross(String gross) {
    return 'Ukupno: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Neto $net · PDV $vat';
  }

  @override
  String get tplTypoAccentColor => 'Boja akcenta/traka zaglavlja';

  @override
  String get tplTypoBodyText => 'Tekst tela';

  @override
  String get tplTypoBodyWeight => 'Težina teksta tela';

  @override
  String get tplTypoCustomColorLabel => 'Sopstvena boja (Hex, npr. 37474F)';

  @override
  String get tplTypoDefault => 'Podrazumevano';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dizajn: $name — izmene se čuvaju sa nacrtom.';
  }

  @override
  String get tplTypoFontFamily => 'Porodica fontova';

  @override
  String get tplTypoFontSizeTotal => 'Ukupna veličina fonta';

  @override
  String get tplTypoHeaderAlign => 'Poravnanje zaglavlja';

  @override
  String get tplTypoHeadingLetterSpacing => 'Razmak slova naslova';

  @override
  String get tplTypoHeadingWeight => 'Težina naslova';

  @override
  String get tplTypoHeadings => 'Naslovi';

  @override
  String get tplTypoLineSpacing => 'Razmak redova';

  @override
  String get tplTypoOverflowWarning =>
      'Napomena: izabrana veličina je veoma velika. Dugi odeljci zbog toga mogu preći na dodatne stranice ili se preliti u fiksnim rasporedima (bočna traka/traka zaglavlja) — pregled prikazuje rezultat nepromenjen.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Boja teksta';

  @override
  String get tplTypography => 'Tipografija';

  @override
  String get tplWeightBold => 'Podebljano';

  @override
  String get tplWeightLight => 'Lagano';

  @override
  String get tplWeightMedium => 'Srednje';

  @override
  String get tplWeightRegular => 'Normalno';

  @override
  String get tplWeightThin => 'Tanko';

  @override
  String get unitDays => 'Dana';

  @override
  String get unitMonths => 'Meseci';

  @override
  String get unitWeeks => 'Nedelja';

  @override
  String get vaultCategoryContract => 'Ugovor';

  @override
  String get vaultCategoryIdCopy => 'Lična karta/kopija';

  @override
  String get vaultCategoryInsurance => 'Osiguranje';

  @override
  String get vaultCategoryInvoice => 'Faktura';

  @override
  String get vaultCategoryOther => 'Ostalo';

  @override
  String get vaultCategoryWarranty => 'Garancija';

  @override
  String get vaultCreateImportFile => 'Uvezi fajl';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Stavi postojeći fajl (PDF, slika, tekst …) u trezor';

  @override
  String get vaultCreateNewTextDoc => 'Novi tekstualni dokument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Piši u editoru — sa formatiranjem, tabelama i slikama, u svakom trenutku ponovo izmenjivo';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · otkazati do $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · završava se $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · podsetnik uključen';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Podaci za hitne slučajeve kao PDF za štampu';

  @override
  String get vaultEmptyCategory => 'Nema dokumenata u ovoj kategoriji.';

  @override
  String get vaultEmptyDocuments =>
      'Još nema dokumenata u trezoru.\nDokumenti se uvoze izborom fajla i ostaju na uređaju.';

  @override
  String get vaultFilterAll => 'Sve';

  @override
  String get vaultNotes => 'Beleške';

  @override
  String get vaultNotificationsNotAllowed =>
      'Obaveštenja nisu dozvoljena — rok ostaje vidljiv u aplikaciji, ali podsetnik neće stići.';

  @override
  String get vaultPdfToolsTile => 'PDF alati';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Spoji, kompresuj, ugradi potpis, zaista zacrni';

  @override
  String get vaultSaving => 'Čuva se …';

  @override
  String get vaultShare => 'Podeli';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle =>
      'Mesečni/godišnji troškovi i otkazni rokovi';

  @override
  String get vaultTitle => 'Trezor i rokovi';

  @override
  String get vaultTitleRequired => 'Unesi naslov';

  @override
  String get vaultUnitLabel => 'Jedinica';

  @override
  String get csvAddColumn => 'Dodaj kolonu';

  @override
  String get csvAddRow => 'Dodaj red';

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

    return 'Ćelija $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Izbriši kolonu';

  @override
  String get csvDeleteRow => 'Izbriši red';

  @override
  String get csvEditorTitle => 'Uređivač tabela';

  @override
  String get csvExportCsv => 'Izvezi kao CSV';

  @override
  String get csvExportPdf => 'Izvezi kao PDF';

  @override
  String get csvFilterHint => 'Filter (filtriraj redove)';

  @override
  String get csvFormulaHint =>
      'Napomena: Sadržaj koji počinje sa =, +, - ili @ neutrališe se kao tekst pri izvozu.';

  @override
  String get csvFormulaWarning =>
      'Neke ćelije počinju sa =, +, - ili @. Prilikom čuvanja i izvoza neutrališu se kao tekst kako ih programi za tabele ne bi izvršili kao formule.';

  @override
  String get csvFormulaWarningTitle => 'Zaštita od formula je aktivna';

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

    return 'Razdelnik: $delimiter · Kodiranje: $encoding · $rowsString redova · $colsString kolona';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pregled je ograničen na prvih $countString redova.';
  }

  @override
  String get csvSortAsc => 'Sortiraj rastuće';

  @override
  String get csvSortDesc => 'Sortiraj opadajuće';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabela ima $cellsString ćelija — uređivač podržava najviše $maxString ćelija.';
  }

  @override
  String get docEditRaw => 'Uredi sirovi tekst';

  @override
  String get docFind => 'Pretraga';

  @override
  String get docFindHint => 'Tekst za pretragu';

  @override
  String get docFindNext => 'Sledeće';

  @override
  String get docFindPrevious => 'Prethodno';

  @override
  String get docNoMatches => 'Nema podudaranja';

  @override
  String get docReplace => 'Zameni';

  @override
  String get docReplaceAll => 'Zameni sve';

  @override
  String get docReplaceHint => 'Zamena';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Izvršeno je $countString zamena.';
  }

  @override
  String get docxStructExportDocx => 'Izvezi kao DOCX';

  @override
  String get docxStructExportPdf => 'Izvezi kao PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Naslov $levelString';
  }

  @override
  String get docxStructHint =>
      'Dodirnite blok da biste izmenili njegov tekst. Formatiranje i slike se čuvaju.';

  @override
  String get docxStructListItem => 'Stavka liste';

  @override
  String get docxStructParagraph => 'Pasus';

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

    return 'Tabela ($rowsString redova, $colsString kolona)';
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

    return 'Ćelija $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Uređivač strukture';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Dokument ima $paragraphsString pasusa — uređivač strukture podržava najviše $maxString pasusa.';
  }

  @override
  String get errCsvUnclosedQuote => 'CSV fajl sadrži nezatvoren navodnik.';

  @override
  String get errTextOddUtf16Length =>
      'Tekstualni fajl je oštećen (neparan broj bajtova za UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Jedan unos u arhivi je prevelik.';

  @override
  String get errZipInvalid => 'Arhiva nije važeći ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Arhiva ima sumnjiv odnos kompresije i odbijena je.';

  @override
  String get errZipTooLarge => 'Arhiva je ukupno prevelika.';

  @override
  String get errZipTooManyEntries => 'Arhiva sadrži previše unosa.';

  @override
  String get errZipUnsafeName =>
      'Arhiva sadrži nebezbedan naziv fajla i odbijena je.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodiranje: $encoding · Kraj reda: $lineEnding · Verzija $versionString';
  }

  @override
  String get extDocImportedLabel => 'Uvezeno';

  @override
  String get extDocLegacyFormat =>
      'Ovaj stari format (.doc/.odt) može samo da se sačuva i deli. Da biste ga izmenili, prvo ga pretvorite u moderan format (npr. DOCX).';

  @override
  String get extDocLegacyTitle => 'Stari format — samo prikaz';

  @override
  String get extDocOpenEditor => 'Otvori u uređivaču (kodiranje se zadržava)';

  @override
  String get extDocProvenanceTitle => 'Poreklo';

  @override
  String get extDocReadFailed => 'Fajl nije mogao da se pročita.';

  @override
  String get extDocRedo => 'Ponovi';

  @override
  String get extDocSaveBackFailed =>
      'Čuvanje nazad u original nije uspelo — sačuvana je kopija u trezoru.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nema dozvole za upis u original — sačuvana je kopija u trezoru.';

  @override
  String get extDocSaveToOriginal => 'Sačuvaj u original';

  @override
  String get extDocSavedToOriginal => 'Sačuvano u original i u trezor.';

  @override
  String get extDocTooLarge => 'Fajl je prevelik za otvaranje.';

  @override
  String get extDocTooLargeForEditor => 'Fajl je prevelik za uređivač.';

  @override
  String get extDocUndo => 'Poništi';

  @override
  String get extDocUnsupported => 'Ovaj format može samo da se sačuva i deli.';

  @override
  String get extDocVersionLabel => 'Verzija';
}

/// The translations for Serbian, using the Latin script (`sr_Latn`).
class AppLocalizationsSrLatn extends AppLocalizationsSr {
  AppLocalizationsSrLatn() : super('sr_Latn');

  @override
  String get add => 'Dodaj';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Kod $countString primopredaje(a) nema heševa komponenti (stari podaci) — tamo važi samo ukupan rezultat lanca.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Komponenta(e) koje odstupaju: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Primopredaja $label ($id): lanac se NE podudara.';
  }

  @override
  String get auditChainNone =>
      'Nema potpisanih primopredaja — nema šta da se proveri.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Svih $totalString potpisanih primopredaja je verifikovano (heš lanca i, gde postoje, heševi komponenti se podudaraju).';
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

    return 'Verifikovano $okString od $totalString potpisanih primopredaja, $failuresString sa odstupanjem/greškom. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Postoji $countString potpisanih primopredaja, ali verifikacija u ovom kontekstu nije bila dostupna.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Primopredaja $id: verifikacija nije uspela ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Provera integriteta nije mogla da se izvrši ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Dodatno $countString povreda stranih ključeva (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check nije dao rezultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (doslovno). PRAGMA foreign_key_check: nema povreda. Verzija šeme $versionString.';
  }

  @override
  String get auditDbRestoreHint => ' Vrati rezervnu kopiju iz ispravnog fajla.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check je prijavio: $violations';
  }

  @override
  String get auditFilesClean =>
      'Nema fajlova bez reference ni fajlova koji nedostaju.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString unos(a) u bazi podataka bez fajla (nedostaje): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) bez reference bez unosa u bazi podataka. ';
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

    return '$onDiskString fajl(ova) u medijskom folderu, $referencedString referenciranih putanja, $thumbnailsString sličica (izvedene, bez sopstvene reference). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString red(ova) indeksa upućuje na zapise koji više ne postoje (mogući zastareli pogoci pretrage).';
  }

  @override
  String get auditFtsIntegrityError =>
      'FTS5 komanda „integrity-check“ prijavila je grešku.';

  @override
  String get auditFtsIntegrityOk =>
      'FTS5 komanda „integrity-check“ uspešno je izvršena (interna struktura indeksa je u redu).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'FTS5 komandu „integrity-check“ ne podržava priložena verzija SQLite — umesto toga je provereno poređenje referenci ispod.';

  @override
  String get auditFtsMissing =>
      'FTS5 tabela „search_index“ ne postoji — pretraga celog teksta se vraća na sporiju LIKE pretragu.';

  @override
  String get auditFtsNoDangling =>
      'Nijedan red indeksa ne upućuje na obrisane zapise.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Redovi indeksa: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Svih $totalString fajlova sa sačuvanim hešom je provereno (nije bilo potrebno smanjenje uzorka).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) se NE podudara sa sačuvanim hešom ili nedostaje: $list';
  }

  @override
  String get auditHashesNone =>
      'Nema fajlova sa sačuvanim SHA-256 — nema šta da se proveri.';

  @override
  String get auditHashesOkSuffix => 'Svi provereni heševi se podudaraju.';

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

    return 'Uzorak od $checkedString fajlova (od $totalString fajlova sa sačuvanim hešom; ograničeno na $limitString iz razloga performansi, izbor po redosledu putanja — preostalih $restString fajlova nije bilo deo uzorka).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Prisili režim van mreže“ je UKLJUČENO: provera ažuriranja je potpuno blokirana, ne vrši se nikakav pristup internetu.';

  @override
  String get auditOfflineNotForced =>
      '„Prisili režim van mreže“ je ISKLJUČENO: jedina mrežna upotreba aplikacije ostaje opciona provera ažuriranja; sve funkcije rade van mreže.';

  @override
  String get auditPermBootPurpose =>
      'Ponovo planiraj podsetnike nakon ponovnog pokretanja uređaja.';

  @override
  String get auditPermCameraPurpose =>
      'QR skeniranje i fotografije u aplikaciji.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dozvola je deklarisano u manifestu. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Samo za proveru ažuriranja (mala datoteka verzije).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Ne može pojedinačno da se proveri tokom rada (nema dostupnog mehanizma) — samo deklarisano.';

  @override
  String get auditPermNotificationsPurpose => 'Lokalni podsetnici za rokove.';

  @override
  String get auditPermRuntimeDenied => 'Status tokom rada: NIJE odobreno.';

  @override
  String get auditPermRuntimeGranted => 'Status tokom rada: odobreno.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Status tokom rada ovde ne može da se upita.';

  @override
  String get auditPermRuntimeUnknown =>
      'Status tokom rada se ne može utvrditi.';

  @override
  String get auditPermVibratePurpose => 'Vibracija pri obaveštenjima.';

  @override
  String get auditReasonHashDiffers => 'Heš se razlikuje';

  @override
  String get auditReasonMissing => 'Fajl nedostaje';

  @override
  String get auditReasonUnreadable => 'nije čitljiv';

  @override
  String get auditSourceDefectPhoto => 'Fotografija nedostatka';

  @override
  String get auditSourceMeterPhoto => 'Fotografija brojila';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografija povrata/oštećenja';

  @override
  String get auditSourceSignature => 'Sačuvani potpis (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument trezora';

  @override
  String get auditTitleDbIntegrity => 'Integritet baze podataka';

  @override
  String get auditTitleFileHashes => 'Heševi fajlova (SHA-256)';

  @override
  String get auditTitleFiles => 'Poređenje fajlova';

  @override
  String get auditTitleFts => 'Indeks pretrage (FTS5)';

  @override
  String get auditTitleHashChain => 'Lanac heševa potpisanih primopredaja';

  @override
  String get auditTitleOfflineMode => 'Režim van mreže';

  @override
  String get auditTitlePermissions => 'Dozvole';

  @override
  String get auditTitleUpdateCheck => 'Poslednja provera ažuriranja';

  @override
  String get auditUpdateNotStored =>
      'Nije sačuvano: aplikacija trenutno ne čuva trajno vreme i rezultat provere ažuriranja — rezultat je vidljiv samo tokom tekuće sesije u Podešavanjima („Proveri ažuriranja“). Ranije vreme se zato pošteno ne može prikazati.';

  @override
  String get backup => 'Rezervna kopija';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zapisa',
      few: '$countString zapisa',
      one: '1 zapis',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Potvrdi ispod: izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get backupContinue => 'Nastavi';

  @override
  String get backupContinueWithout => 'Nastavi bez toga';

  @override
  String get backupCreateFull => 'Napravi šifrovanu punu rezervnu kopiju';

  @override
  String get backupCreatePartial =>
      'Napravi šifrovanu delimičnu rezervnu kopiju';

  @override
  String get backupEnterPasswordFirst => 'Prvo unesi lozinku rezervne kopije.';

  @override
  String get backupExportCancelled =>
      'Rezervna kopija je u folderu aplikacije (izvoz otkazan).';

  @override
  String get backupFailed => 'Izrada rezervne kopije nije uspela';

  @override
  String get backupFreeSpaceNote =>
      'Pre izrade proveri da na odredištu ima dovoljno slobodnog prostora — slobodan prostor se iz aplikacije ne može pouzdano proveriti.';

  @override
  String get backupFromNewerVersion =>
      'Ova rezervna kopija potiče iz novije verzije aplikacije. Prvo ažuriraj aplikaciju — ništa nije promenjeno.';

  @override
  String get backupFullSelectionNote =>
      'Izabrane su sve oblasti: napraviće se puna rezervna kopija.';

  @override
  String get backupLoadingOverview => 'Učitava se pregled stanja …';

  @override
  String get backupLossCheckbox =>
      'Znam: ako izgubim lozinku, rezervna kopija je zauvek izgubljena.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor ništa ne čuva na serverima. Šifrovana rezervna kopija je jedina zaštita. Bez lozinke niko ne može da otvori rezervnu kopiju — ni podrška. Izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get backupNoCloudTitle => 'Nema rezervne kopije u oblaku';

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

    return '$area: $recordsString zapisa, $mediaString medijskih fajlova ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Baza podataka: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Procenjeni potreban prostor za izbor: $size (procena)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Procenjeni potreban prostor za izbor: $size (procena, gornja granica — delimična rezervna kopija je obično manja)';
  }

  @override
  String get backupOverviewLoadFailed => 'Pregled nije mogao da se učita';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Verzija aplikacije $appVersion · Šema baze podataka $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Oblasti $areas su preuzete iz rezervne kopije. Sve ostale oblasti su nepromenjene. Ponovno pokretanje aplikacije nije potrebno.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Delimično vraćanje završeno';

  @override
  String get backupPartialSelectionNote =>
      'Delimična rezervna kopija: samo izabrane oblasti ulaze u rezervnu kopiju; pri vraćanju sve ostale oblasti ostaju nepromenjene.';

  @override
  String get backupPasswordLabel => 'Lozinka rezervne kopije (min. 10 znakova)';

  @override
  String get backupPasswordRepeatLabel => 'Ponovi lozinku';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Jačina lozinke: $strengthString od 4';
  }

  @override
  String get backupPasswordsMismatch => 'Lozinke se ne podudaraju.';

  @override
  String get backupPickFile =>
      'Izaberi fajl rezervne kopije i pogledaj pregled';

  @override
  String get backupRestoreAborted =>
      'Vraćanje otkazano — ništa nije promenjeno.';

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

    return 'Selidbe: $movesString, Dokumenti: $documentsString, Medijski fajlovi: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Dosadašnji podaci nisu zamenjeni.';

  @override
  String get backupRestoreDoneMessage =>
      'Sada potpuno zatvori aplikaciju i ponovo je pokreni da bi se otvorila vraćena baza podataka.';

  @override
  String get backupRestoreDoneTitle => 'Vraćanje završeno';

  @override
  String get backupRestoreFullNote =>
      'Aktuelni podaci se pre toga čuvaju u folderu aplikacije, a zatim zamenjuju rezervnom kopijom. ';

  @override
  String get backupRestoreFullTitle => 'Vratiti rezervnu kopiju?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Napravljeno $createdAt\nVerzija aplikacije $appVersion, šema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Napomena: nastavlja se bez sigurnosne kopije.';

  @override
  String get backupRestoreOperation => 'Vraćanje';

  @override
  String get backupRestorePartialNote =>
      'Zamenjuju se samo sadržane oblasti; svi ostali podaci ostaju nepromenjeni. ';

  @override
  String get backupRestorePartialTitle => 'Vratiti delimičnu rezervnu kopiju?';

  @override
  String get backupRestorePasswordLabel => 'Lozinka rezervne kopije';

  @override
  String get backupRestoreSafetyOffer =>
      'Pre toga se nudi sigurnosna rezervna kopija aktuelnog stanja.';

  @override
  String get backupRestoreScopeFull => 'Puna rezervna kopija';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Obim: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Delimična rezervna kopija ($areas)';
  }

  @override
  String get backupRestoreSection => 'Vrati rezervnu kopiju';

  @override
  String get backupSafetyCreated =>
      'Sigurnosna rezervna kopija aktuelnog stanja napravljena je u folderu aplikacije.';

  @override
  String get backupSafetyPasswordLabel =>
      'Lozinka za sigurnosnu rezervnu kopiju';

  @override
  String get backupSafetyText =>
      'Pre vraćanja aktuelno stanje može da se sačuva kao posebna puna rezervna kopija (naziv fajla sa „sicherheit“). Tako se vraćanje može poništiti.';

  @override
  String get backupSafetyTitle => 'Napraviti sigurnosnu rezervnu kopiju?';

  @override
  String get backupSaveAndContinue => 'Sačuvaj i nastavi';

  @override
  String get backupSaved =>
      'Rezervna kopija sačuvana. Čuvaj fajl i lozinku odvojeno i na sigurnom mestu.';

  @override
  String get backupSelectAreaRequired => 'Izaberi bar jednu oblast.';

  @override
  String get backupShared => 'Rezervna kopija je podeljena.';

  @override
  String get backupSignatureNote =>
      'Napomena o potpisu: aplikacija sama ne može pouzdano da utvrdi da li je ova instalacija test verzija ili redovno potpisana verzija. Ako je ova instalacija još test verzija, kasnija redovno potpisana verzija ne može jednostavno da se instalira preko nje — u tom slučaju prvo napravi rezervnu kopiju, deinstaliraj staru verziju i vrati rezervnu kopiju u novoj verziji.';

  @override
  String get backupStep1Overview => 'Korak 1: Pregled';

  @override
  String get backupStep2Areas => 'Korak 2: Izbor oblasti';

  @override
  String get backupStep3Password => 'Korak 3: Lozinka';

  @override
  String get backupStep4Create => 'Korak 4: Izrada i izvoz';

  @override
  String get backupTitle => 'Rezervna kopija i vraćanje';

  @override
  String get backupUnderstood => 'Razumem';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Pogrešna lozinka ili oštećen fajl — ništa nije promenjeno.';

  @override
  String get boxAddItem => 'Dodaj predmet';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString predmeta',
      few: '$countString predmeta',
      one: '1 predmetom',
    );
    return 'Kutija će biti trajno obrisana sa $_temp0. Broj kutije se neće ponovo koristiti.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Obrisati kutiju $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Obriši kutiju';

  @override
  String get boxHistoryEmpty => 'Još nisu zabeležene promene statusa.';

  @override
  String get boxHistoryError => 'Istorija nije mogla da se učita.';

  @override
  String get boxHistoryLoading => 'Istorija se učitava …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ će biti uklonjen iz kutije.';
  }

  @override
  String get boxItemDeleteTitle => 'Obrisati predmet?';

  @override
  String get boxItemDeleteTooltip => 'Obriši predmet';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontaža: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontaža (opciono)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nŠirina vrata: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Širina vrata (cm, opciono)';

  @override
  String get boxItemEditTitle => 'Uredi predmet';

  @override
  String get boxItemEditTooltip => 'Uredi predmet';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Procenjena vrednost: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Istorija statusa';

  @override
  String get boxItemNameLabel => 'Naziv *';

  @override
  String get boxItemNotesLabel => 'Beleška';

  @override
  String get boxItemQuantityLabel => 'Količina';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Količina: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nStepenište/pristup: $note';
  }

  @override
  String get boxItemStairsLabel => 'Stepenište / pristup (opciono)';

  @override
  String get boxItemStatusDamaged => 'oštećeno';

  @override
  String get boxItemStatusMissing => 'nedostaje';

  @override
  String get boxItemStatusPacked => 'spakovano';

  @override
  String get boxItemStatusUnpacked => 'raspakovano';

  @override
  String get boxItemValueLabel => 'Procenjena vrednost (opciono)';

  @override
  String get boxItemsEmpty => 'Još nema predmeta u ovoj kutiji.';

  @override
  String get boxItemsTotalLabel => 'Zbir procenjenih vrednosti';

  @override
  String get boxLabelField => 'Nalepnica';

  @override
  String get boxNotFound => 'Kutija nije pronađena.';

  @override
  String get boxNotesField => 'Beleške';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kutija $numberString';
  }

  @override
  String get boxOpenFirst => 'Otvori prvo';

  @override
  String get boxOpenFirstHint =>
      'Ova kutija je na odredištu potrebna prva (oznaka u listi kutija).';

  @override
  String get boxRoomField => 'Odredišna prostorija';

  @override
  String get boxSaveButton => 'Sačuvaj kutiju';

  @override
  String get boxSavedMessage => 'Kutija sačuvana.';

  @override
  String get boxSectionItems => 'Predmeti';

  @override
  String get boxSegPacking => 'Pakovanje';

  @override
  String get boxSegSealed => 'Zatvoreno';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Raspakovano';

  @override
  String get boxStatusHistoryTitle => 'Istorija statusa kutije';

  @override
  String get boxStatusPacking => 'pakuje se';

  @override
  String get boxStatusSealed => 'zatvoreno';

  @override
  String get boxStatusTransit => 'u transportu';

  @override
  String get boxStatusUnpacked => 'raspakovano';

  @override
  String boxTargetPrefix(String room) {
    return 'Odredište: $room';
  }

  @override
  String get boxTitle => 'Kutija';

  @override
  String get boxesAddLabel => 'Kutija';

  @override
  String get boxesEmpty =>
      'Još nema kutija. Napravi prvu kutiju — broj i QR kod se dodeljuju automatski.';

  @override
  String get boxesNoOpenFirst =>
      'Nijedna kutija nije označena za prvo otvaranje. Oznaka se postavlja u kutiji.';

  @override
  String get boxesOnlyOpenFirst => 'Samo kutije za prvo otvaranje';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString od $totalString kutija';
  }

  @override
  String get boxesOpenFirstHint =>
      'Prikaži kutije koje se na odredištu otvaraju prve';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Spakovano $packedString od $totalString kutija';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Stopa pakovanja po odredišnoj prostoriji';

  @override
  String get boxesTitle => 'Kutije';

  @override
  String get cancel => 'Otkaži';

  @override
  String get cancelPkgCreateAction => 'Napravi';

  @override
  String get cancelPkgCreateTitle => 'Napravi paket otkaza';

  @override
  String get cancelPkgDeleteMessage =>
      'Paket će biti obrisan sa dokazom o slanju. Ugovor i nacrt otkaza ostaju sačuvani.';

  @override
  String get cancelPkgDeleteTitle => 'Obrisati paket otkaza?';

  @override
  String get cancelPkgDraftDeleted => 'Nacrt je obrisan';

  @override
  String get cancelPkgEditTitle => 'Uredi paket otkaza';

  @override
  String get cancelPkgEmpty => 'Još nema paketa otkaza za ovaj ugovor.';

  @override
  String get cancelPkgFab => 'Paket';

  @override
  String cancelPkgForTitle(String title) {
    return 'Za: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Idi u Šablone';

  @override
  String get cancelPkgIntro =>
      'Aplikacija ništa ne šalje. Paket samo dokumentuje tvoje sopstveno slanje otkaza — nacrt, način slanja, datum i broj za praćenje na jednom mestu.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Otkaz: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Slanje: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Broj za praćenje: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Paketi otkaza nisu mogli da se učitaju';

  @override
  String get cancelPkgNewTemplateAction => 'Napravi novi otkaz u Šablonima';

  @override
  String get cancelPkgNoDraft =>
      'Još nema nacrta otkaza. Prvo napravi otkaz u Šablonima — paket se može napraviti i bez nacrta i kasnije povezati.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikacija ne šalje otkaz — paket samo dokumentuje tvoje sopstveno slanje.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (drugi šablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Datum slanja';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' dana $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-pošta';

  @override
  String get cancelPkgSentViaLabel => 'Način slanja';

  @override
  String get cancelPkgSentViaNone => 'Još nije poslato';

  @override
  String get cancelPkgSentViaPersonal => 'Predato lično';

  @override
  String get cancelPkgSentViaPortal => 'Onlajn portal';

  @override
  String get cancelPkgSentViaPost => 'Pošta';

  @override
  String get cancelPkgStatusAcknowledged => 'Potvrđeno';

  @override
  String get cancelPkgStatusCancelled => 'Otkazano';

  @override
  String get cancelPkgStatusDraft => 'Nacrt';

  @override
  String get cancelPkgStatusSent => 'Poslato';

  @override
  String get cancelPkgTemplateLabel => 'Otkaz (nacrt šablona)';

  @override
  String get cancelPkgTitle => 'Paket otkaza';

  @override
  String get cancelPkgTrackingLabel =>
      'Broj za praćenje (slobodan tekst, opciono)';

  @override
  String get cancelPkgWithoutDraft => 'Bez nacrta';

  @override
  String get checklistAddTask => 'Zadatak';

  @override
  String get checklistCategoryAdmin => 'Institucije i prijava';

  @override
  String get checklistCategoryContracts => 'Ugovori';

  @override
  String get checklistCategoryFinance => 'Finansije';

  @override
  String get checklistCategoryHome => 'Stan i pakovanje';

  @override
  String get checklistCategoryOther => 'Ostalo';

  @override
  String get checklistCustomTaskTitle => 'Sopstveni zadatak';

  @override
  String get checklistDisclaimer =>
      'Rokovi (npr. prijava adrese) su uobičajene orijentacione vrednosti i razlikuju se po opštini — proveri lokalno. Nije pravni savet.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · dospeva $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nema zadataka.';

  @override
  String get checklistFieldCategory => 'Kategorija';

  @override
  String get checklistFieldDescription => 'Opis';

  @override
  String get checklistFieldOffsetHelper =>
      'npr. -14 = 14 dana ranije, 7 = kasnije';

  @override
  String get checklistFieldOffsetLabel => 'Dani u odnosu na dan selidbe';

  @override
  String get checklistFieldTitle => 'Naslov *';

  @override
  String get checklistNoMovingDay =>
      'Dan selidbe nije postavljen — rokovi se prikazuju bez datuma. Unesi dan selidbe u selidbi.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Pomak $daysString dana';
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

    return 'Napredak: $doneString od $totalString';
  }

  @override
  String get checklistTitle => 'Kontrolna lista';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Greška';

  @override
  String get commonGenericError => 'Nažalost, to nije uspelo. Pokušaj ponovo.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation nije uspelo.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation nije uspelo: $detail';
  }

  @override
  String get commonRetry => 'Pokušaj ponovo';

  @override
  String get commonShowFullText => 'Prikaži ceo tekst';

  @override
  String get commonShowLess => 'Prikaži manje';

  @override
  String commonSomethingWrong(String error) {
    return 'Nešto je pošlo po zlu.\n$error';
  }

  @override
  String get composeAddPage => 'Dodaj stranicu';

  @override
  String get composeCreateAndSave => 'Napravi PDF i sačuvaj u trezoru';

  @override
  String get composeCreateFailed => 'Izrada nije uspela';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranica',
    );
    return 'PDF napravljen i sačuvan u trezoru ($_temp0, SHA-256: $hash). Može da se otvori preko liste dokumenata u pregledaču.';
  }

  @override
  String get composeDeleteElement => 'Obriši element';

  @override
  String get composeDeletePage => 'Obriši stranicu';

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
      other: '$countString elemenata',
      few: '$countString elementa',
      one: '1 elementom',
    );
    return 'Stranica $pageString sa $_temp0 biće uklonjena iz kompozicije.';
  }

  @override
  String get composeDeletePageTitle => 'Obrisati stranicu?';

  @override
  String get composeEditText => 'Uredi tekst';

  @override
  String get composeElementsHeading => 'Elementi stranice (redosled crtanja):';

  @override
  String get composeEnterTitle => 'Unesi naslov.';

  @override
  String get composeExportExtra => 'Dodatno izvezi napravljeni PDF';

  @override
  String get composeExportExtraSaved => 'PDF dodatno sačuvan.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranicu',
    );
    return 'ispunjava oko $_temp0 ovog formata pri ovoj veličini fonta';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Uvek se izvozi kompletan tekst.';

  @override
  String get composeFullTextNote =>
      'Uvek se preuzima i izvozi kompletan tekst — polje pri dugom tekstu prikazuje samo odlomak.';

  @override
  String get composeLandscape => 'Položeno';

  @override
  String get composeMoveUpDraw => 'Pomeri nagore (crtaj preko)';

  @override
  String get composeNewPdf => 'Novi PDF';

  @override
  String get composeNoElements => 'Još nema elemenata — dodaj iznad.';

  @override
  String get composeOverflowWarning =>
      'Upozorenje: blok teksta prelazi preko donje ivice stranice. Izvoz ga crta kako je unet — proveri položaj ili veličinu.';

  @override
  String get composePageBack => 'Stranica unazad';

  @override
  String get composePageForward => 'Stranica unapred';

  @override
  String get composePortrait => 'Uspravno';

  @override
  String get composeRedo => 'Ponovi';

  @override
  String get composeTextBlock => 'Blok teksta';

  @override
  String get composeTextMultilineLabel => 'Tekst (moguće više redova)';

  @override
  String composeTextPreview(String preview) {
    return 'Tekst: $preview';
  }

  @override
  String get composeTitleInVault => 'Naslov u trezoru';

  @override
  String get composeToggleVisibility =>
      'Prikaži/sakrij (sakriveni elementi se ne izvoze)';

  @override
  String get composeUndo => 'Poništi';

  @override
  String get composeWrapNote =>
      'Tekst se preloma u bloku. Merodavan je prelom PDF fonta pri izvozu — pregled može minimalno da odstupa.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString prelomljenih redova',
      few: '$countString prelomljena reda',
      one: '1 prelomljen red',
    );
    return 'oko $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Unesi trošak';

  @override
  String get costsAddItem => 'Dodaj stavku';

  @override
  String get costsAddLabel => 'Trošak';

  @override
  String costsBudget(String amount) {
    return 'Budžet: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budžet je prekoračen za $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Razlika: B − A)';
  }

  @override
  String get costsCompareLoading => 'Poređenje se učitava …';

  @override
  String get costsCompareTitle => 'Uporedi scenarije';

  @override
  String get costsCreate => 'Napravi';

  @override
  String get costsCreateScenario => 'Napravi scenario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Stavka „$title“ će biti obrisana.';
  }

  @override
  String get costsDeleteEntryTitle => 'Obrisati stavku?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scenario „$name“ će biti obrisan sa svim stavkama.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Obrisati scenario?';

  @override
  String get costsDeleteScenarioTooltip => 'Obriši scenario';

  @override
  String get costsEmpty =>
      'Još nema zabeleženih troškova. Ovde unesi troškove selidbe — sa fotografijom računa, ako postoji.';

  @override
  String get costsFieldAmount => 'Iznos (trošak)';

  @override
  String get costsFieldAmountPlain => 'Iznos';

  @override
  String get costsFieldDate => 'Datum';

  @override
  String get costsFieldKind => 'Vrsta';

  @override
  String get costsFieldName => 'Naziv *';

  @override
  String get costsFieldTitle => 'Opis *';

  @override
  String costsIncome(String amount) {
    return 'Prihodi: $amount';
  }

  @override
  String get costsInvalidAmount => 'Unesi važeći iznos.';

  @override
  String get costsItemDeleteTooltip => 'Obriši stavku';

  @override
  String get costsItemsError => 'Stavke nisu mogle da se učitaju.';

  @override
  String get costsLoading => 'Učitava se …';

  @override
  String get costsNoBudget =>
      'Budžet nije postavljen — unesi budžet u selidbi da vidiš traku napretka.';

  @override
  String get costsNoReceipt => 'Nema fotografije računa';

  @override
  String get costsOnlyInA => 'samo u A';

  @override
  String get costsOnlyInB => 'samo u B';

  @override
  String get costsReceiptButton => 'Račun';

  @override
  String get costsReceiptPresent => 'Fotografija računa postoji';

  @override
  String get costsScenarioA => 'Scenario A';

  @override
  String get costsScenarioAlternative => 'Alternativni scenario';

  @override
  String get costsScenarioB => 'Scenario B';

  @override
  String get costsScenarioEstimate => 'Predračun troškova';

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
      other: '$countString scenarija',
      few: '$countString scenarija',
      one: '1 scenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Uporedi predračun, fakturu i alternative';

  @override
  String get costsScenariosTitle => 'Scenariji troškova';

  @override
  String get costsSumLabel => 'Zbir';

  @override
  String get costsTitle => 'Troškovi i budžet';

  @override
  String costsTotalExpenses(String amount) {
    return 'Ukupni troškovi: $amount';
  }

  @override
  String get costsTotalLabel => 'Ukupno';

  @override
  String get customRemindersBody =>
      'Lokalna obaveštenja pre dana otkaza ili kraja ugovora. Prazno = nema sopstvenih podsetnika.';

  @override
  String get customRemindersEmpty => 'Nema sopstvenih podsetnika.';

  @override
  String get customRemindersTitle => 'Sopstveni podsetnici';

  @override
  String get dashboardActiveMove => 'Aktivna selidba';

  @override
  String get dashboardBackupOld =>
      'Poslednja rezervna kopija je starija od 30 dana';

  @override
  String get dashboardBackupWarning =>
      'Bez rezervne kopije tvoji podaci nestaju ako izgubiš uređaj. Napravi šifrovanu .utvault rezervnu kopiju.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Otkazati: $title';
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

    return 'Kontrolna lista: završeno $doneString od $totalString';
  }

  @override
  String get dashboardLastHandover => 'Poslednja primopredaja';

  @override
  String dashboardMovingDay(String date) {
    return 'Dan selidbe: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Sledeći rokovi';

  @override
  String get dashboardNoActiveMove => 'Nema aktivne selidbe';

  @override
  String get dashboardNoActiveMoveHint =>
      'Napravi selidbu da koristiš kutije i kontrolnu listu.';

  @override
  String get dashboardNoBackupYet => 'Još nema napravljene rezervne kopije';

  @override
  String get dashboardNoDeadlines => 'Nema rokova.';

  @override
  String get dashboardNoHandover => 'Još nema primopredaje';

  @override
  String get dashboardSignedSuffix => ' · potpisano';

  @override
  String get dashboardTagline => 'Sve na ovom uređaju — bez naloga, bez mreže.';

  @override
  String get dashboardVaultCardText =>
      'Dokumente, pretplate sa projekcijom troškova i karticu za hitne slučajeve pronaći ćeš u kartici Trezor.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'dospeva za $daysString dana';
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
      other: 'Rok je istekao (pre $daysString dana)',
      few: 'Rok je istekao (pre $daysString dana)',
      one: 'Rok je istekao (pre 1 dan)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'dospeva danas';

  @override
  String get deadlineTomorrow => 'dospeva sutra';

  @override
  String get defectsFirstRecorded => 'prvi put zabeleženo';

  @override
  String get defectsHeader => 'Nedostaci tokom vremena';

  @override
  String get defectsNoPhotos => 'Nema fotografija';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zapisa',
      few: '$countString zapisa',
      one: '1 zapis',
    );
    return '$_temp0, prvi put $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografija $date · Heš $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stanje prostorije: $condition · Ozbiljnost: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stanja prostorija tokom vremena';

  @override
  String get defectsSeverityMajor => 'značajno';

  @override
  String get defectsSeverityMinor => 'manje';

  @override
  String get defectsTimelineEmpty =>
      'Nema nedostataka u primopredajama ovog stana.';

  @override
  String get defectsTimelineTitle => 'Vremenska linija nedostataka';

  @override
  String get delete => 'Obriši';

  @override
  String get depositAdd => 'Kaucija';

  @override
  String get depositAmountLabel => 'Iznos kaucije *';

  @override
  String get depositCreateTitle => 'Napravi kauciju';

  @override
  String get depositDeadlineKindReturn => 'Povraćaj kaucije';

  @override
  String get depositDeadlineKindUtilities => 'Obračun dodatnih troškova';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Rokovi ovde uneti potiču od tebe. Aplikacija samo podseća na njih — ne proverava pravnu situaciju i ne daje pravne savete.';

  @override
  String get depositDeadlinesOwnTitle => 'Rokovi su sopstveni unosi';

  @override
  String depositDeleteMessage(String amount) {
    return 'Unos kaucije od $amount biće obrisan sa svojim vezama dokumenata. Sami povezani dokumenti ostaju u trezoru.';
  }

  @override
  String get depositDeleteTitle => 'Obrisati kauciju?';

  @override
  String get depositDeleted => 'Kaucija obrisana.';

  @override
  String get depositEditTitle => 'Uredi kauciju';

  @override
  String get depositEmpty =>
      'Još nema zabeležene kaucije.\nUnesi iznos, status plaćanja i svoje rokove — aplikacija će te podsetiti.';

  @override
  String depositHandoverLine(String address) {
    return 'Primopredaja: $address';
  }

  @override
  String get depositHint =>
      'Napomena: rokovi su tvoji sopstveni unosi. Aplikacija samo podseća na njih i ne daje pravne savete.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Povezani dokumenti: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Povezani dokumenti trezora';

  @override
  String get depositMemoTitle => 'Beleška o kauciji';

  @override
  String get depositNextDeadline => 'Sledeći rok';

  @override
  String get depositNoVaultDocs =>
      'Nema dokumenata u trezoru. Prvo u trezoru napravi npr. potvrdu o kauciji.';

  @override
  String get depositNotSet => 'nije postavljeno';

  @override
  String get depositNotesLabel => 'Beleške';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'u zakašnjenju $daysString dana',
      few: 'u zakašnjenju $daysString dana',
      one: 'u zakašnjenju 1 dan',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Plaćeni iznos (opciono)';

  @override
  String depositPaymentLine(String status) {
    return 'Plaćanje: $status';
  }

  @override
  String get depositPaymentOpen => 'otvoreno';

  @override
  String get depositPaymentPaid => 'plaćeno u celosti';

  @override
  String get depositPaymentPartial => 'delimično plaćeno';

  @override
  String get depositPaymentStatusLabel => 'Status plaćanja';

  @override
  String get depositRemoveDeadline => 'Ukloni rok';

  @override
  String get depositReturnDueLabel => 'Rok za povraćaj (sopstveni unos)';

  @override
  String depositReturnDueLine(String date) {
    return 'Povraćaj do: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Povraćaj: $status';
  }

  @override
  String get depositReturnOpen => 'otvoreno';

  @override
  String get depositReturnPartial => 'delimično vraćeno';

  @override
  String get depositReturnReturned => 'vraćeno u celosti';

  @override
  String get depositReturnStatusLabel => 'Status povraćaja';

  @override
  String get depositReturnWithheld => 'zadržano';

  @override
  String get depositReturnedAmountLabel => 'Vraćeni iznos (opciono)';

  @override
  String get depositSaved => 'Kaucija sačuvana.';

  @override
  String depositTileTitle(String amount) {
    return 'Kaucija: $amount';
  }

  @override
  String get depositTitle => 'Sef za kauciju';

  @override
  String get depositUtilitiesDueLabel =>
      'Rok za obračun dodatnih troškova (sopstveni unos)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Obračun dodatnih troškova do: $date';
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
      other: '$countString redova',
      few: '$countString reda',
      one: '1 red',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'izabrano';

  @override
  String get diffValueYes => 'Da';

  @override
  String get docAddTitle => 'Dodaj dokument';

  @override
  String get docAddedLabel => 'Dodato';

  @override
  String get docCategory => 'Kategorija';

  @override
  String get docContractEndLabel => 'Kraj ugovora / datum isteka';

  @override
  String docDeleteMessage(String title) {
    return 'Dokument „$title“ i njegov fajl biće obrisani iz trezora.';
  }

  @override
  String get docDeleteTitle => 'Obrisati dokument?';

  @override
  String get docDocxSaved => 'Dokument sačuvan.';

  @override
  String get docDocxTextLevelText =>
      'Izmenjeni tekst preuzima formatiranje prvog segmenta pasusa (Run). Tabele i slike ostaju nepromenjene, ali se ne mogu uređivati. Pre čuvanja aplikacija proverava rezultat ponovnim čitanjem.';

  @override
  String get docDocxTextLevelTitle => 'Nivo teksta Word dokumenta';

  @override
  String get docDocxViewSubtitle =>
      'Prikazani su pasusi dokumenta. Preko „Uredi tekst“ (ikona olovke na vrhu) tekstovi pasusa mogu da se menjaju; tabele i slike ostaju nepromenjene, ali se ne mogu uređivati.';

  @override
  String get docDocxViewTitle => 'Tekstualni prikaz Word dokumenta';

  @override
  String get docEditImage => 'Uredi sliku';

  @override
  String get docEditInEditorTooltip => 'Uredi u editoru';

  @override
  String get docEditMetadataTooltip => 'Uredi metapodatke';

  @override
  String get docEditText => 'Uredi tekst';

  @override
  String get docEditWordText => 'Uredi Word tekst';

  @override
  String get docEmptyDocument => '(Prazan dokument)';

  @override
  String get docEmptyParagraphHint =>
      'Prazan pasus — ovde se može umetnuti tekst';

  @override
  String get docExportAsDocx => 'Izvezi kao DOCX';

  @override
  String get docExportAsMarkdown => 'Izvezi kao Markdown';

  @override
  String get docExportAsPdf => 'Izvezi kao PDF';

  @override
  String get docExportCancelled => 'Izvoz otkazan.';

  @override
  String get docExportOperation => 'Izvoz';

  @override
  String docExportSaved(String fileName) {
    return 'Izvoz sačuvan: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Izvoz će biti podeljen: $fileName';
  }

  @override
  String get docExportTooltip => 'Izvezi';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Fajl nije mogao da se učita';

  @override
  String get docFileReplaced => 'Fajl zamenjen';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Fajl zamenjen: $size';
  }

  @override
  String get docFileSaved => 'Fajl sačuvan.';

  @override
  String get docGuaranteeHint =>
      'Napomena: datum garancije je tvoj sopstveni unos/procene. Aplikacija ne poznaje pravnu situaciju tvog pojedinačnog slučaja — ovo nije pravni savet niti provereni rok.';

  @override
  String get docGuaranteeUntilLabel => 'Garancija se završava (sopstveni unos)';

  @override
  String get docImageCannotShow => 'Slika ne može da se prikaže';

  @override
  String get docImageFallbackTitle => 'Slika';

  @override
  String get docImageMissing => 'Slika nedostaje u folderu aplikacije';

  @override
  String get docImageNotLoaded =>
      'Ova slika se ne učitava (nema mrežnih slika u aplikaciji).';

  @override
  String get docImportAnyFile => 'Uvezi bilo koji fajl (samo čuvanje/deljenje)';

  @override
  String get docImportFileLabel => 'Uvezi fajl (PDF/slika/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se uređuje.';

  @override
  String get docInvalidUtf8View =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se prikaže.';

  @override
  String get docLinkCreateAction => 'Poveži';

  @override
  String get docLinkCreateTitle => 'Napravi vezu';

  @override
  String get docLinkDeleteMessage =>
      'Veza će biti uklonjena. Sami dokumenti ostaju u trezoru.';

  @override
  String get docLinkDeleteTitle => 'Obrisati vezu?';

  @override
  String get docLinkDeleteTooltip => 'Obriši vezu';

  @override
  String get docLinkDeletedDocument => 'Obrisani dokument';

  @override
  String get docLinkFab => 'Veza';

  @override
  String get docLinkKindLabel => 'Vrsta';

  @override
  String get docLinkLabelHint => 'npr. Aneks br. 2';

  @override
  String get docLinkLabelOptional => 'Oznaka (opciono)';

  @override
  String get docLinkLoadFailed => 'Veze nisu mogle da se učitaju';

  @override
  String get docLinkNoSecondDocument =>
      'Još nema drugog dokumenta u trezoru sa kojim bi se ovaj dokument mogao povezati.';

  @override
  String get docLinkRelationCancellation => 'Otkaz';

  @override
  String get docLinkRelationInvoice => 'Faktura';

  @override
  String get docLinkRelationRelated => 'Druga referenca';

  @override
  String get docLinkRelationSupplement => 'Aneks / dopuna';

  @override
  String get docLinkTargetLabel => 'Upućuje na dokument';

  @override
  String get docLinksEmpty =>
      'Još nema veza.\nPoveži ovaj dokument npr. sa njegovim aneksom, pripadajućim otkazom ili fakturom.';

  @override
  String get docLinksIncoming => 'Upućuje na njega';

  @override
  String get docLinksIntro =>
      'Porodično stablo pokazuje koji dokumenti pripadaju zajedno — npr. ugovor, aneks, otkaz i faktura.';

  @override
  String get docLinksNotOpened =>
      'Veze se ne otvaraju — aplikacija radi u potpunosti van mreže.';

  @override
  String get docLinksOutgoing => 'Upućuje na';

  @override
  String get docLinksTitle => 'Porodično stablo ugovora';

  @override
  String get docLinksTooltip => 'Porodično stablo ugovora (veze)';

  @override
  String get docLoadFailed => 'Dokument nije mogao da se učita';

  @override
  String get docMimeTypeLabel => 'Vrsta fajla';

  @override
  String get docModifiedLabel => 'Poslednja izmena';

  @override
  String get docNextPage => 'Sledeća stranica';

  @override
  String get docNoChanges => 'Nema izmena.';

  @override
  String get docNoPreviewSubtitle =>
      'Fajl je sačuvan u trezoru (sa hešom i veličinom) i može da se podeli ili otvori u drugoj aplikaciji preko menija za deljenje.';

  @override
  String get docNoPreviewTitle => 'Za ovu vrstu fajla nema pregleda';

  @override
  String get docNotFound => 'Dokument nije pronađen.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Otkazati najkasnije: $deadline (kraj ugovora: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Pre kraja ugovora, u izabranoj jedinici.';

  @override
  String get docNoticePeriodLabel => 'Otkazni rok';

  @override
  String get docOcrHelper =>
      'Ovde nalepi tekst iz dokumenta da bi ga pretraga celog teksta pronašla. Automatsko prepoznavanje teksta (OCR) dolazi u kasnijoj verziji — potreban mu je priloženi model, jer aplikacija za takve funkcije ne koristi internet.';

  @override
  String get docOcrLabel => 'Prepoznati tekst (opciono)';

  @override
  String get docOpenInRichEditorTooltip => 'Otvori u editoru obogaćenog teksta';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Stranica $pageString od $totalString';
  }

  @override
  String get docPageRenderFailed => 'Stranica nije mogla da se renderuje';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Pasus $indexString';
  }

  @override
  String get docPrevPage => 'Prethodna stranica';

  @override
  String get docPreview => 'Pregled';

  @override
  String get docRawText => 'Sirovi tekst';

  @override
  String get docReminderActivate => 'Aktiviraj podsetnik';

  @override
  String get docReminderSubtitle =>
      'Lokalno obaveštenje pre roka (podrazumevano 14 i 3 dana ranije, može da se promeni u Podešavanjima). Važi sa istim vremenima najave i za datum garancije.';

  @override
  String get docRichReadError =>
      'Dokument obogaćenog teksta nije mogao da se pročita.';

  @override
  String get docShareOpenOtherApp => 'Podeli / otvori u drugoj aplikaciji';

  @override
  String get docShow => 'Prikaži';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Veličina';

  @override
  String get docStatusActive => 'Aktivno';

  @override
  String get docStatusArchived => 'Arhivirano';

  @override
  String get docStatusCancelled => 'Otkazano';

  @override
  String get docStatusHelper =>
      'Otkazani i arhivirani dokumenti više ne pokreću podsetnike.';

  @override
  String get docTableAddColumn => 'Kolona';

  @override
  String get docTableAddRow => 'Red';

  @override
  String get docTableApply => 'Primeni';

  @override
  String get docTableCellHint => 'Ćelija';

  @override
  String get docTableEditTitle => 'Uredi tabelu';

  @override
  String get docTableFirstRowHeader => 'Prvi red je red zaglavlja';

  @override
  String get docTableHeaderHint => 'Zaglavlje';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni kolonu $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni red $indexString';
  }

  @override
  String get docTextHint => 'Tekst dokumenta';

  @override
  String get docTitleLabel => 'Naslov *';

  @override
  String get docTitlePlain => 'Naslov';

  @override
  String get docUnknown => 'nepoznato';

  @override
  String get docWarrantyUntilLabel => 'Garancija se završava';

  @override
  String get done => 'Gotovo';

  @override
  String get edit => 'Uredi';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString znakova',
      few: '$countString znaka',
      one: '1 znak',
    );
    return '$_temp0 · Uvek se preuzima i izvozi kompletan tekst.';
  }

  @override
  String get editorConvertNote =>
      'Tekst se preuzima u celosti i čuva kao novi dokument obogaćenog teksta — original ostaje nepromenjen.';

  @override
  String get editorDiscard => 'Odbaci';

  @override
  String get editorDiscardBody => 'Dokument je izmenjen, ali nije sačuvan.';

  @override
  String get editorDiscardTitle => 'Odbaciti izmene?';

  @override
  String get editorEditDocument => 'Uredi dokument';

  @override
  String get editorEditTable => 'Uredi tabelu';

  @override
  String get editorExportDocx => 'Izvezi kao DOCX';

  @override
  String get editorExportMarkdown => 'Izvezi kao Markdown';

  @override
  String get editorExportOp => 'Izvoz';

  @override
  String get editorExportPdf => 'Izvezi kao PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Izvoz sačuvan: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Izvoz će biti podeljen: $fileName';
  }

  @override
  String get editorExportTooltip => 'Izvezi';

  @override
  String get editorFontHuge => 'Veoma veliko';

  @override
  String get editorFontLarge => 'Veliko';

  @override
  String get editorFontMonospace => 'Fiksna širina';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Malo';

  @override
  String get editorImageMissing => 'Slika nedostaje u folderu aplikacije';

  @override
  String get editorImageNotDisplayable => 'Slika ne može da se prikaže';

  @override
  String get editorImageUnreadable => 'Slika nije mogla da se pročita';

  @override
  String get editorInsertImage => 'Umetni sliku';

  @override
  String get editorInsertTable => 'Umetni tabelu';

  @override
  String get editorKeepEditing => 'Nastavi sa uređivanjem';

  @override
  String get editorLinksOffline =>
      'Veze se ne otvaraju — aplikacija radi u potpunosti van mreže.';

  @override
  String get editorLoadFailed => 'Dokument nije mogao da se učita';

  @override
  String get editorNewDocument => 'Novi dokument';

  @override
  String get editorNotRichText =>
      'Ovaj dokument nije dokument obogaćenog teksta ili je obrisan.';

  @override
  String get editorNotUtf8 =>
      'Fajl nije važeća UTF-8 tekstualna datoteka i ne može da se konvertuje.';

  @override
  String get editorOpenInEditor => 'Otvori u editoru';

  @override
  String get editorPlaceholder => 'Piši tekst …';

  @override
  String get editorSaved => 'Dokument sačuvan.';

  @override
  String get editorSaving => 'Čuva se …';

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

    return 'Tabela $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabela nije mogla da se pročita';

  @override
  String get editorTitleLabel => 'Naslov';

  @override
  String get emergencyAllergiesLabel => 'Alergije / netolerancije';

  @override
  String get emergencyBloodTypeLabel => 'Krvna grupa';

  @override
  String get emergencyContact1Label =>
      'Kontakt za hitne slučajeve 1 (ime, telefon)';

  @override
  String get emergencyContact2Label =>
      'Kontakt za hitne slučajeve 2 (ime, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Kartica za hitne slučajeve — samo kontakti za hitne slučajeve';

  @override
  String get emergencyContactsOnlyText =>
      'Stvara smanjenu karticu za deljenje koja sadrži samo ime i dva kontakta za hitne slučajeve — bez krvne grupe, bez lekova, bez podataka o osiguranju.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Izvoz: samo kontakti za hitne slučajeve';

  @override
  String get emergencyInsuranceLabel => 'Zdravstveno osiguranje';

  @override
  String get emergencyMedicationsLabel => 'Lekovi';

  @override
  String get emergencyNameLabel => 'Ime';

  @override
  String get emergencyNotesLabel => 'Dodatne napomene';

  @override
  String get emergencyPdfPreviewTab => 'Pregled PDF-a';

  @override
  String get emergencyPolicyNumberLabel => 'Broj osiguranika';

  @override
  String get emergencySaved => 'Kartica za hitne slučajeve sačuvana.';

  @override
  String get emergencySensitiveText =>
      'Kartica za hitne slučajeve sadrži zdravstvene podatke. Ostaje na uređaju — PDF deli samo svesno sa osobama od poverenja.';

  @override
  String get emergencySensitiveTitle => 'Osetljivi podaci';

  @override
  String get emergencyShareContactsOnly =>
      'Podeli samo kontakte za hitne slučajeve kao PDF';

  @override
  String get emergencySharePdfTooltip => 'Podeli PDF';

  @override
  String get emergencyTitle => 'Kartica za hitne slučajeve';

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

    return 'Rezervna kopija potiče iz novije verzije aplikacije (šema $backupVersionString, podržano: $supportedVersionString). Prvo ažuriraj aplikaciju.';
  }

  @override
  String get errCropEmpty => 'Oblast isecanja je prazna.';

  @override
  String get errDocxInvalidZip => 'Fajl nije važeći DOCX (ZIP oštećen).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Fajl nije važeći DOCX (nedostaje $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pasus $indexString ne postoji ($totalString pasusa).';
  }

  @override
  String get errDocxUnreadable => 'DOCX dokument nije mogao da se pročita.';

  @override
  String get errDocxValidationCountChanged =>
      'Validacija nije uspela: broj pasusa se promenio.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validacija nije uspela: pasus $indexString nije pravilno zapisan.';
  }

  @override
  String get errElementOutsidePage => 'Jedan element je izvan stranice.';

  @override
  String get errElementSizeInvalid => 'Jedan element nema važeću veličinu.';

  @override
  String get errFontSizePositive => 'Veličina fonta mora biti veća od 0.';

  @override
  String get errHandoverNotSigned => 'Ova primopredaja nije potpisana.';

  @override
  String get errImageAspectInvalid => 'Odnos stranica slike je nevažeći.';

  @override
  String get errImageUnreadable =>
      'Slika nije mogla da se pročita (nepoznat ili oštećen format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Provera integriteta nije uspela: $countString fotografija(e) se ne podudara sa sačuvanim hešom. Zapisnik neće biti potpisan.';
  }

  @override
  String get errLinkCycle =>
      'Ova veza bi stvorila krug u porodičnom stablu ugovora i zato se odbija.';

  @override
  String get errLinkDocumentsMissing =>
      'Oba dokumenta veze moraju biti prisutna u trezoru.';

  @override
  String get errLinkDuplicate => 'Ova veza već postoji.';

  @override
  String get errLinkSelfReference => 'Dokument ne može da upućuje sam na sebe.';

  @override
  String get errLinkUnknownRelation => 'Nepoznata vrsta veze.';

  @override
  String get errMergeMinTwo => 'Za spajanje su potrebna najmanje 2 PDF-a.';

  @override
  String get errNoPagesToMerge => 'Nema stranica za spajanje.';

  @override
  String get errNoRedactAreas => 'Nisu navedene oblasti za zacrnjivanje.';

  @override
  String get errPageSizeInvalid => 'Veličina stranice je nevažeća.';

  @override
  String get errPasswordTooShort => 'Lozinka mora imati najmanje 10 znakova.';

  @override
  String get errSelectArea => 'Izaberi bar jednu oblast.';

  @override
  String get errSelectObjects => 'Izaberi bar jedan objekat.';

  @override
  String get errSignatureNameRequired => 'Unesi ime za potpis.';

  @override
  String get errVaultAuth => 'Pogrešna lozinka ili oštećen fajl.';

  @override
  String get errVaultChecksumMismatch =>
      'Kontrolni zbir sadržaja rezervne kopije se ne podudara.';

  @override
  String get errVaultContentDamaged => 'Sadržaj rezervne kopije je oštećen.';

  @override
  String get errVaultFileTooShort =>
      'Fajl je prekratak za .utvault rezervnu kopiju.';

  @override
  String get errVaultHeaderDamaged => 'Zaglavlje rezervne kopije je oštećeno.';

  @override
  String get errVaultInvalidFile => 'Nije važeći .utvault fajl.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Nepoznata verzija formata $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Nepoznat KDF postupak: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karijera i prijave';

  @override
  String get galleryAreaHousing => 'Stanovanje i primopredaja';

  @override
  String get galleryAreaLegal => 'Pravo i punomoćja';

  @override
  String get galleryAreaMoney => 'Novac i posao';

  @override
  String get galleryAreaMoving => 'Selidba';

  @override
  String get galleryAreaOther => 'Ostalo';

  @override
  String get galleryAreaPrivate => 'Privatno i proslave';

  @override
  String get galleryAreaTerminations => 'Otkazi';

  @override
  String get galleryAreaWork => 'Rad i organizacija';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ će biti obrisan. PDF koji je već sačuvan u trezoru tamo ostaje.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Obrisati dokument?';

  @override
  String get galleryDeleteDocumentTooltip => 'Obriši dokument';

  @override
  String get galleryDeleteDraftTitle => 'Obrisati nacrt?';

  @override
  String get galleryDeleteDraftTooltip => 'Obriši nacrt';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ će biti uklonjen. Sačuvani nacrti ostaju, ali se bez paketa više ne mogu otvoriti.';
  }

  @override
  String get galleryDeletePackageTitle => 'Obrisati paket?';

  @override
  String get galleryDeletePackageTooltip => 'Obriši uvezeni paket';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dizajna',
      few: '$countString dizajna',
      one: '1 dizajn',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Dizajn: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokument obrisan.';

  @override
  String get galleryHtmlTemplate => 'HTML šablon';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF u trezoru';

  @override
  String get galleryImportRejected => 'Uvoz odbijen';

  @override
  String galleryImportSuccess(String title) {
    return 'Šablon „$title“ uvezen i proveren.';
  }

  @override
  String get galleryImportZip => 'Uvezi sopstveni paket šablona (ZIP)';

  @override
  String get galleryImportedPackage => 'Uvezeni paket';

  @override
  String get galleryInVaultSuffix => ' · sačuvano u trezoru';

  @override
  String get galleryIntro =>
      'Prvo izaberi dizajn, zatim popuni formular — tekst se nakon toga može slobodno uređivati. Sve ostaje van mreže na ovom uređaju. Stavke sa HTML oznakom su šabloni lokalnog HTML mehanizma (formular, direktno uređivanje i crno-beli režim štampe).';

  @override
  String get galleryLoadError => 'Greška pri učitavanju';

  @override
  String get galleryLoadFailed => 'Šabloni nisu mogli da se učitaju';

  @override
  String get galleryMyDocuments => 'Moji dokumenti';

  @override
  String get galleryMyHtmlDrafts => 'Moji HTML nacrti';

  @override
  String get galleryNoDocuments =>
      'Još nema dokumenata. Izaberi šablon iznad da napraviš prvi.';

  @override
  String get galleryTitle => 'Šabloni i dizajni';

  @override
  String get handoverAddressLabel => 'Adresa stana *';

  @override
  String get handoverAddressRequired => 'Unesi adresu';

  @override
  String get handoverClose => 'Zatvori';

  @override
  String get handoverCompareBanner =>
      'Izveštaj poredi prostorije i nedostatke useljenja sa ovim iseljenjem i obračunava troškove popravke novih nedostataka prema kauciji (knjiga, oblast Kaucija).';

  @override
  String get handoverCompareFailed => 'Poređenje nije uspelo';

  @override
  String get handoverCompareNoMoveIn =>
      'Za ovu primopredaju iseljenja nije pronađena primopredaja useljenja (ista selidba ili ista adresa). Prvo zabeleži primopredaju useljenja.';

  @override
  String get handoverCompareSubtitle =>
      'Uporedi useljenje sa iseljenjem, obračunaj troškove popravke prema kauciji (PDF)';

  @override
  String get handoverCompareTitle => 'Poređenje + kaucija';

  @override
  String get handoverDateLabel => 'Datum primopredaje';

  @override
  String handoverDeleteMessage(String address) {
    return 'Primopredaja „$address“ biće trajno obrisana sa svim prostorijama, nedostacima, fotografijama, stanjima brojila i ključevima. Ovo se ne može poništiti.';
  }

  @override
  String get handoverDeleteTitle => 'Obrisati primopredaju?';

  @override
  String get handoverDepositSubtitle =>
      'Iznos, status plaćanja/povraćaja, sopstveni rokovi i povezani dokumenti';

  @override
  String get handoverDeviationsText =>
      'Ove komponente se više ne podudaraju sa stanjem u trenutku potpisivanja. Dodirni komponentu da skočiš na to mesto:';

  @override
  String get handoverDeviationsTitle => 'Pronađeno odstupanje';

  @override
  String get handoverEditTitle => 'Uredi primopredaju';

  @override
  String handoverHashChanges(String hash) {
    return 'Heš: $hash\nIzmene su moguće samo kao nova verzija.';
  }

  @override
  String get handoverKeysSubtitle => 'Vrsta, broj, oznaka, predato da/ne';

  @override
  String get handoverLandlordLabel => 'Stanodavac';

  @override
  String get handoverLandlordSubtitle =>
      'Jednostrana potvrda za prijavu kod matične službe, unapred popunjena iz podataka zapisnika (PDF)';

  @override
  String get handoverLandlordTitle => 'Potvrda stanodavca o prebivalištu';

  @override
  String get handoverLedgerSubtitle =>
      'Lokalna knjiga — bez naloga, bez potrebe za IBAN-om';

  @override
  String get handoverLedgerTitle => 'Kaucija i zakupnina';

  @override
  String get handoverListEmpty =>
      'Još nema primopredaje.\nNapravi svoju prvu primopredaju — prostorije, brojila i ključevi beleže se korak po korak.';

  @override
  String get handoverListTitle => 'Primopredaje';

  @override
  String get handoverLockedText =>
      'Ova primopredaja više ne može da se menja. Za ispravke napravi novu verziju.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Očitavanja po brojilu kroz sve primopredaje, sa razlikama potrošnje i grafikom';

  @override
  String get handoverMetersSubtitle =>
      'Struja, gas, voda, grejanje — sa proverom verodostojnosti';

  @override
  String get handoverMoveIn => 'Useljenje';

  @override
  String get handoverMoveOut => 'Iseljenje';

  @override
  String get handoverNew => 'Primopredaja';

  @override
  String get handoverNewTitle => 'Nova primopredaja';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopira sav sadržaj u novu, izmenjivu primopredaju; stara verzija ostaje nepromenjena.';

  @override
  String get handoverNewVersionTitle => 'Napravi novu verziju';

  @override
  String get handoverNoAddress => '(bez adrese)';

  @override
  String get handoverNoHandoverYet => 'Još nema primopredaje.';

  @override
  String get handoverNoPreset =>
      'Bez unapred podešenog — standardne prostorije';

  @override
  String get handoverNotFound => 'Primopredaja nije pronađena.';

  @override
  String get handoverNotesLabel => 'Napomene';

  @override
  String get handoverOpenHtmlTemplate =>
      'Otvori kao HTML šablon (sa crno-belim izvozom)';

  @override
  String get handoverOpenStatus => 'otvoreno';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Upozorenje: $countString fotografija se ne podudara sa sačuvanim hešom ili nedostaje.',
      few:
          'Upozorenje: $countString fotografije se ne podudaraju sa sačuvanim hešom ili nedostaju.',
      one:
          'Upozorenje: 1 fotografija se ne podudara sa sačuvanim hešom ili nedostaje.',
    );
    return '$_temp0 Zapisnik se u ovom stanju ne može smatrati nepromenjenim.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ova primopredaja je potpisana i zaključana. Šablon stvara novi dokument; original ostaje nepromenjen.';

  @override
  String get handoverPdfRecheck => 'Ponovo proveri';

  @override
  String get handoverPdfSubtitle =>
      'Napravi, proveri i podeli (sa lancem heševa)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Zapisnik o primopredaji – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF zapisnika';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ova primopredaja još nije potpisana. PDF prikazuje „nije potpisano“ i nema lanca heševa.';

  @override
  String get handoverPresetAdd => 'Unapred podešeno';

  @override
  String get handoverPresetChooseHandover => 'Izaberi primopredaju';

  @override
  String get handoverPresetCreate => 'Napravi';

  @override
  String get handoverPresetCreateTitle => 'Napravi unapred podešeno';

  @override
  String handoverPresetCreated(String name) {
    return 'Unapred podešeno „$name“ napravljeno.';
  }

  @override
  String get handoverPresetDefaultName => 'Unapred podešeno';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Unapred podešeno „$name“ biće obrisano. Već napravljene primopredaje ostaju nepromenjene.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Obrisati unapred podešeno?';

  @override
  String get handoverPresetEditTitle => 'Uredi unapred podešeno';

  @override
  String get handoverPresetFromHandover => 'Napravi iz primopredaje';

  @override
  String get handoverPresetFromSubtitle =>
      'Preuzmi prostorije i brojila iz primopredaje';

  @override
  String get handoverPresetHelper =>
      'Unapred popunjava prostorije i brojila nove primopredaje';

  @override
  String get handoverPresetLabel => 'Unapred podešeno za stan (opciono)';

  @override
  String get handoverPresetManual => 'Napravi ručno';

  @override
  String get handoverPresetManualSubtitle => 'Unesi naziv i prostorije';

  @override
  String get handoverPresetMetersKept =>
      'Brojila iz unapred podešenog se zadržavaju. Brojila najlakše menjaš preko „Napravi iz primopredaje“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString brojila',
      few: '$countString brojila',
      one: '1 brojilo',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Unapred podešeno: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Naziv unapred podešenog';

  @override
  String get handoverPresetNameRequired => 'Unesi naziv.';

  @override
  String get handoverPresetNameStarLabel => 'Naziv *';

  @override
  String get handoverPresetNameTitle => 'Imenuj unapred podešeno';

  @override
  String get handoverPresetRoomsHint => 'Kuhinja\nKupatilo\nHodnik';

  @override
  String get handoverPresetRoomsLabel => 'Prostorije (jedna po redu)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString prostorija',
      few: '$countString prostorije',
      one: '1 prostorija',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Još nema unapred podešenih.\nNapravi jedno ili ga napravi iz postojeće primopredaje — nove primopredaje se tada unapred popunjavaju jednim dodirom.';

  @override
  String get handoverPresetsTitle => 'Unapred podešena za stanove';

  @override
  String get handoverRoomsSubtitle =>
      'Proveri prostoriju po prostoriju, zabeleži nedostatke sa fotografijama';

  @override
  String get handoverSaving => 'Čuva se …';

  @override
  String get handoverSignedLocked => 'Potpisano i zaključano';

  @override
  String get handoverSignedStatus => 'potpisano';

  @override
  String get handoverTenantLabel => 'Stanar';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Stanar: $tenant · Stanodavac: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Istorija dokaza svih nedostataka ovog stana kroz useljenje i iseljenje';

  @override
  String get handoverTitle => 'Primopredaja';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Pronađeno odstupanje: sačuvani podaci se više ne podudaraju sa hešom zapisnika. Za ovu primopredaju nema heševa komponenti (stari podaci), pa se mesto ne može preciznije odrediti.';

  @override
  String get handoverVerifyOperation => 'Provera';

  @override
  String get handoverVerifySubtitle =>
      'Ponovo izračunaj i uporedi lanac heševa i heševe fotografija';

  @override
  String get handoverVerifySuccess =>
      'Provera uspešna: lanac heševa se podudara.';

  @override
  String get handoverVerifyTitle => 'Proveri zapisnik';

  @override
  String get healthAuditFailedFallback => 'Provera nije mogla da se izvrši.';

  @override
  String get healthDeleteAction => 'Obriši …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fajl(ova) bez unosa u bazi podataka biće trajno obrisano:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nOvo se ne može poništiti.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… i još $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Prvo navodi fajlove i briše ih tek nakon tvoje izričite potvrde u dijalogu.';

  @override
  String get healthDeleteOrphansTitle => 'Obrisati fajlove bez reference?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Obrisati fajlove bez reference ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Trajno obriši';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano je $countString fajlova bez reference.',
      few: 'Obrisana su $countString fajla bez reference.',
      one: 'Obrisan je 1 fajl bez reference.',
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

    return 'Obrisano: $deletedString, nije moglo da se obriše: $failedString.';
  }

  @override
  String get healthNoResult => 'Nema dostupnog rezultata provere.';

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

    return '$okString OK · $warningsString upozorenje(a) · $errorsString greške. Provera je samo za čitanje i ništa ne menja.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Ukupan rezultat: $label';
  }

  @override
  String get healthRepairNote =>
      'Samo na tvoju izričitu akciju — sama provera ništa ne popravlja i ne briše.';

  @override
  String get healthRepairSection => 'Akcije popravke';

  @override
  String get healthRerunTooltip => 'Ponovo pokreni proveru';

  @override
  String get healthRescheduleAction => 'Ponovo planiraj';

  @override
  String get healthRescheduleFailedFallback =>
      'Podsetnici nisu mogli ponovo da se planiraju. Pokušaj ponovo.';

  @override
  String get healthRescheduleSubtitle =>
      'Ponovo planira sve podsetnike iz aktuelnog stanja podataka (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Podsetnici su ponovo planirani. Napomena: greške dodatka za obaveštenja sinhronizacija podsetnika interno evidentira i ne prosleđuje ih kao izuzetke — tiha greška dodatka ovde se zato ne može pojedinačno prikazati.';

  @override
  String get healthRescheduleTitle => 'Ponovo planiraj podsetnike';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Upozorenje';

  @override
  String get healthTitle => 'Provera zdravlja i zaštite';

  @override
  String get htmlAddRow => 'Dodaj red';

  @override
  String get htmlBack => 'Nazad';

  @override
  String get htmlBlockDivider => 'Linija razdvajanja';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Naslov $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Ova vrsta bloka se održava u formularu i ovde se može samo pomerati ili brisati.';

  @override
  String get htmlBlockPageBreak => 'Prelom stranice';

  @override
  String get htmlBlockParagraph => 'Pasus';

  @override
  String get htmlBlockSignature => 'Potpis';

  @override
  String get htmlBlockTable => 'Tabela';

  @override
  String get htmlBlocksStale =>
      'Formular je izmenjen. Blokovi ispod su još staro stanje.';

  @override
  String get htmlBwDescription =>
      'Strogo crno-belo: tekst čisto crn, površine bele (zaglavlja tabela svetlosiva), linije crne — za čistu štampu i ručno popunjavanje.';

  @override
  String get htmlBwMode => 'Crno-belo (štampa)';

  @override
  String get htmlChangeKindChanged => 'izmenjeno';

  @override
  String get htmlChangeKindNew => 'novo';

  @override
  String get htmlChangeKindRemoved => 'uklonjeno';

  @override
  String get htmlClose => 'Zatvori';

  @override
  String get htmlColorDescription =>
      'Pregled u boji kao u dizajnu šablona. Za štampu na crno-belim štampačima isplati se crno-beli režim.';

  @override
  String get htmlColorMode => 'Boja';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kolona $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Dopuni još';

  @override
  String get htmlCreate => 'Napravi';

  @override
  String get htmlDateFormatHint => 'DD.MM.GGGG';

  @override
  String get htmlDeleteBlock => 'Obriši blok';

  @override
  String get htmlDeleteRow => 'Obriši red';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Blok teksta $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ovaj nacrt odstupa od praznog šablona:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Izmene u odnosu na šablon';

  @override
  String get htmlDirectHint =>
      'Dodirni blok da promeniš njegov tekst. Naslovi se mogu pretvoriti u pasuse i obrnuto; blokovi se mogu pomerati, brisati i ponovo umetati.';

  @override
  String get htmlDocumentTitleLabel => 'Naslov dokumenta';

  @override
  String get htmlDraftNotFound => 'Ovaj nacrt nije pronađen.';

  @override
  String get htmlDraftSaved => 'Nacrt sačuvan.';

  @override
  String get htmlEditListTitle => 'Uredi listu';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Uredi red $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Uredi tabelu';

  @override
  String get htmlEditTextTitle => 'Uredi tekst';

  @override
  String get htmlExportAnyway => 'Ipak izvezi';

  @override
  String get htmlInsertBlock => 'Umetni blok';

  @override
  String get htmlKindLabel => 'Vrsta';

  @override
  String get htmlLegalHint =>
      'Pomoć u formulisanju ove aplikacije — nije pravni savet. Rokovi i formalni zahtevi proizilaze iz ugovora i zakona.';

  @override
  String get htmlListHint => 'Jedna stavka po redu';

  @override
  String htmlLoadFailed(String error) {
    return 'Šablon nije mogao da se učita.\n$error';
  }

  @override
  String get htmlMenuExport => 'Izvezi PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Napravi fasciklu za prijavu';

  @override
  String get htmlMenuPreview => 'Pregled PDF-a';

  @override
  String get htmlMenuShare => 'Podeli PDF';

  @override
  String get htmlMenuVault => 'Sačuvaj PDF u trezoru';

  @override
  String get htmlModeDesign => 'Dizajn i crno-belo';

  @override
  String get htmlModeDirect => 'Direktno';

  @override
  String get htmlModeForm => 'Formular';

  @override
  String get htmlMoveDown => 'Pomeri nadole';

  @override
  String get htmlMoveUp => 'Pomeri nagore';

  @override
  String get htmlNewHeading => 'Novi naslov';

  @override
  String get htmlNewParagraph => 'Novi pasus';

  @override
  String get htmlNoRows => 'Još nema redova.';

  @override
  String get htmlNoSignatureHint =>
      'Nema sačuvanog potpisa — odštampaće se linija. Potpisima upravljaš u trezoru.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ovaj šablon je izmenjen od poslednjeg čuvanja ovog nacrta$versions. Tvoj nacrt ostaje nepromenjen — nova ili izmenjena polja šablona ovde možda nisu vidljiva. Čuvanje resetuje ovu napomenu.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (nacrt: verzija $draftVersion, šablon: verzija $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Izaberi datum';

  @override
  String get htmlPortfolioBuildTitle => 'Napravi fasciklu za prijavu';

  @override
  String get htmlPortfolioBuilding => 'Stvara se …';

  @override
  String get htmlPortfolioCertificates => 'Svedočanstva iz trezora';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Propratno pismo (nacrt)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Naslovna strana (nacrt)';

  @override
  String get htmlPortfolioCreate => 'Napravi fasciklu';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Fascikla je u trezoru ($pagesString stranica):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Fascikla za prijavu napravljena';

  @override
  String get htmlPortfolioImage => 'Slika';

  @override
  String get htmlPortfolioIntro =>
      'Redosled: naslovna strana, propratno pismo, ova biografija, zatim svedočanstva. Svedočanstva se preuzimaju kao PDF stranice (tekst ostaje sačuvan) ili kao stranice slika — drugi formati (npr. DOCX) ne mogu da se ugrade i nisu dostupni za izbor.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Izbor nije mogao da se učita.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nema PDF ili slikovnih dokumenata u trezoru.';

  @override
  String get htmlPortfolioNone => '— nijedno —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString stranica',
      few: '• $label — $countString stranice',
      one: '• $label — 1 stranica',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNije preuzeto:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Šablon „$id“ nedostaje.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Fascikla za prijavu — $title';
  }

  @override
  String get htmlRegenerate => 'Ponovo generiši';

  @override
  String get htmlRow => 'Red';

  @override
  String get htmlSaveDraftTooltip => 'Sačuvaj nacrt';

  @override
  String get htmlSignatureHint =>
      'Izaberi sačuvani potpis ili odštampaj liniju.';

  @override
  String get htmlSignatureLineOption => 'Linija (bez slike potpisa)';

  @override
  String get htmlStayHere => 'Ostani ovde';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Zaglavlje: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Šablon nije pronađen.';

  @override
  String get htmlTemplateTitle => 'Šablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Šablon „$id“ više nije dostupan.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Napomene o šablonu: $warnings';
  }

  @override
  String get htmlTextLabel => 'Tekst';

  @override
  String get htmlUnderstood => 'Razumem';

  @override
  String get htmlVaultSavedText =>
      'PDF je sada u trezoru i tamo se može dalje uređivati PDF alatima (spajanje, potpisivanje, upravljanje stranicama, zacrnjivanje).';

  @override
  String get htmlVaultSavedTitle => 'Sačuvano u trezoru';

  @override
  String get htmlViewInVault => 'Pogledaj u trezoru';

  @override
  String get imageApplyCrop => 'Primeni isecanje';

  @override
  String get imageClearStrokes => 'Obriši poteze';

  @override
  String get imageCrop => 'Iseci';

  @override
  String get imageDoneSave => 'Gotovo — sačuvaj';

  @override
  String get imageDragHint => 'Povuci oblast prstom ili mišem.';

  @override
  String get imageDraw => 'Crtaj';

  @override
  String get imageDrawHint => 'Crtaj prstom ili mišem po slici (crveno).';

  @override
  String get imageEditTitle => 'Uredi sliku';

  @override
  String get imageLoadFailed => 'Slika nije mogla da se učita';

  @override
  String get imageNoChanges => 'Nema izmena.';

  @override
  String get imageReplace => 'Zameni';

  @override
  String get imageReplaced => 'Slika zamenjena.';

  @override
  String get imageRotate => 'Rotiraj';

  @override
  String get imageSaveAsNew => 'Sačuvaj kao novi fajl';

  @override
  String get imageSaveBody =>
      'Čuvanje kao novi fajl stvara novi dokument u trezoru, a original ostaje nepromenjen. Zamena nepovratno prepisuje original.';

  @override
  String get imageSaveTitle => 'Sačuvaj uređenu sliku';

  @override
  String get imageSavedAsNew => 'Sačuvano kao novi dokument.';

  @override
  String get imageSaving => 'Čuva se …';

  @override
  String get imageStrokeLabel => 'Potez:';

  @override
  String get imageStrokeMedium => 'Srednje';

  @override
  String get imageStrokeThick => 'Debelo';

  @override
  String get imageStrokeThin => 'Tanko';

  @override
  String imageTitleEdited(String title) {
    return '$title (uređeno)';
  }

  @override
  String get inventoryCsvExported => 'CSV izvezen.';

  @override
  String get inventoryCsvTooltip => 'Izvezi kao CSV';

  @override
  String get inventoryExportCancelled => 'Izvoz otkazan.';

  @override
  String get inventoryHtmlTooltip =>
      'Otvori kao HTML šablon (inventar i kontrolna lista, crno-bela štampa)';

  @override
  String inventoryIntro(String title) {
    return 'Inventar od „$title“ sa procenjenim vrednostima — za osiguranje domaćinstva ili selidbe. Vrednosti su tvoje procene, nisu procena vrednosti.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString predmeta',
      few: '$countString predmeta',
      one: '1 predmet',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'učitava se …';

  @override
  String get inventoryNoBoxes => 'Nema kutija.';

  @override
  String get inventoryOverview => 'Pregled';

  @override
  String get inventoryPdfPreview => 'Pregled PDF-a';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventar i kontrolna lista – $title';
  }

  @override
  String get inventoryTitle => 'Inventar za osiguranje';

  @override
  String get keysAdd => 'Ključ';

  @override
  String get keysAddTitle => 'Dodaj ključ';

  @override
  String get keysAllHandedOver =>
      'Svi ključevi su označeni kao predati — nijedan ne nedostaje za naknadnu isporuku.';

  @override
  String keysDeleteMessage(String type) {
    return 'Unos „$type“ biće obrisan.';
  }

  @override
  String get keysDeleteTitle => 'Obrisati unos ključa?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Naknadna isporuka ključeva – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Dokumentuj nedostajuće (nepredate) ključeve kao naknadnu isporuku (HTML šablon, PDF)';

  @override
  String get keysDeliveryTitle => 'Dokumentuj naknadnu isporuku';

  @override
  String get keysEmpty => 'Još nema zabeleženih ključeva.';

  @override
  String get keysHandedOver => 'predato';

  @override
  String get keysHandedOverLabel => 'Predato';

  @override
  String get keysLabelLabel => 'Oznaka';

  @override
  String get keysNoLabel => 'bez oznake';

  @override
  String get keysNotHandedOver => 'nije predato';

  @override
  String get keysQuantityLabel => 'Broj';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Potvrda o ključevima – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Unapred popunjena potvrda o predatim ključevima (HTML šablon, PDF)';

  @override
  String get keysReceiptTitle => 'Napravi potvrdu o ključevima';

  @override
  String get keysTitle => 'Evidencija ključeva';

  @override
  String get keysTypeLabel => 'Vrsta ključa';

  @override
  String get labelsDecreaseStartTooltip => 'Smanji početnu poziciju';

  @override
  String get labelsIncreaseStartTooltip => 'Povećaj početnu poziciju';

  @override
  String get labelsLayoutCompact => 'Kompaktno (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Raspored:';

  @override
  String get labelsLayoutLarge => 'Veliko (2 × 4)';

  @override
  String get labelsLayoutList => 'Lista A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nalepnica na početku prvog lista ostaje slobodno.',
      few: '$countString nalepnice na početku prvog lista ostaju slobodne.',
      one: '1 nalepnica na početku prvog lista ostaje slobodna.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Preostali list: štampa počinje od nalepnice';

  @override
  String get labelsListLayoutNote =>
      'U rasporedu liste nema fiksnih mesta za nalepnice — početna pozicija se tamo ne primenjuje.';

  @override
  String get labelsNewSheetNote =>
      'Novi list: štampa počinje od prve nalepnice.';

  @override
  String get labelsNoneUnprinted =>
      'Nema neodštampanih nalepnica. Isključi prekidač da ponovo odštampaš sve nalepnice.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString od $totalString kutija na listu';
  }

  @override
  String get labelsOnlyUnprinted => 'Samo još neodštampane nalepnice';

  @override
  String get labelsShareButton => 'Podeli';

  @override
  String get labelsShareSubject => 'QR nalepnice';

  @override
  String get labelsSheetSaved => 'List sa nalepnicama sačuvan.';

  @override
  String get labelsSheetShared => 'List sa nalepnicama je podeljen.';

  @override
  String get labelsTitle => 'List sa QR nalepnicama';

  @override
  String get landlordAddressLabel => 'Adresa stana *';

  @override
  String landlordDocTitle(String address) {
    return 'Potvrda stanodavca o prebivalištu $address';
  }

  @override
  String get landlordFillAll =>
      'Popuni sve podatke — pregled će se tada pojaviti ovde.';

  @override
  String get landlordLandlordLabel => 'Stanodavac / davalac stana *';

  @override
  String get landlordMoveInDateLabel => 'Datum useljenja';

  @override
  String get landlordSaveToVault => 'Sačuvaj u trezoru';

  @override
  String get landlordSavedToVault => 'PDF sačuvan u trezoru.';

  @override
  String get landlordSaving => 'Čuva se …';

  @override
  String get landlordTenantLabel => 'Osoba koja se useljava (stanar) *';

  @override
  String get ledgerAdd => 'Unos';

  @override
  String get ledgerAmountLabel => 'Iznos';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Datum';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Unos „$title“ biće obrisan.';
  }

  @override
  String get ledgerDeleteTitle => 'Obrisati unos?';

  @override
  String get ledgerDeposit => 'Kaucija';

  @override
  String get ledgerEmpty =>
      'Nema unosa. Ovde zabeleži kauciju i plaćanja zakupnine — pojavljuju se u zapisniku o primopredaji.';

  @override
  String get ledgerEntryTitle => 'Unos u knjigu';

  @override
  String get ledgerExpense => 'Trošak';

  @override
  String get ledgerIncoming => 'Prihod';

  @override
  String get ledgerInvalidAmount => 'Unesi važeći iznos.';

  @override
  String get ledgerLocalNote =>
      'Isključivo lokalna knjiga za kauciju i zakupninu. Plaćanje se ne vrši i IBAN nije potreban.';

  @override
  String get ledgerNoteLabel => 'Beleška';

  @override
  String get ledgerRent => 'Zakupnina';

  @override
  String get ledgerTitleLabel => 'Opis *';

  @override
  String get legalBackupText =>
      'Rezervne kopije su šifrovane AES-256-GCM algoritmom; ključ se iz tvoje lozinke izvodi pomoću PBKDF2 (210.000 iteracija). Oporavak lozinke ne postoji: izgubljena lozinka = izgubljena rezervna kopija.';

  @override
  String get legalBackupTitle => 'Rezervna kopija i lozinka';

  @override
  String get legalDeadlinesText =>
      'Svi rokovi (npr. prijava adrese kod matične službe, otkazni rokovi, zahtev za prosleđivanje pošte) su neobavezujuće orijentacione vrednosti. Zakonski rokovi mogu da se razlikuju u zavisnosti od mesta, ugovora i pojedinačnog slučaja — proveri lokalno i u ugovoru. Aplikacija ne pruža pravne savete.';

  @override
  String get legalDeadlinesTitle =>
      'Rokovi u kontrolnoj listi, dokumentima i pretplatama';

  @override
  String get legalDepositRentText =>
      'Knjiga kaucije i zakupnine je isključivo privatna, lokalna evidencija. Plaćanje se ne vrši preko aplikacije, IBAN nije potreban i nije uključen nijedan platni servis.';

  @override
  String get legalDepositRentTitle => 'Kaucija i zakupnina';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKratka forma (na svakom PDF-u zapisnika): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Zapisnik o primopredaji i potpisi';

  @override
  String get legalHashChainText =>
      'Svaki potpisani zapisnik sadrži SHA-256 lanac heševa. On čini naknadne izmene zabeleženih podataka uočljivim (provera je moguća u aplikaciji). Ne sprečava izmene i ne zamenjuje notarske ili službene postupke.';

  @override
  String get legalHashChainTitle => 'Lanac heševa';

  @override
  String get legalInventoryText =>
      'Vrednosti zabeležene u inventaru su procene korisnika. Nisu procena vrednosti niti obećanje osiguravača.';

  @override
  String get legalInventoryTitle => 'Inventar za osiguranje i procene';

  @override
  String get legalPrivacyText =>
      'UmzugTresor ne prikuplja podatke, ne upravlja serverima, ne uključuje SDK-jeve trećih strana i nema dozvolu za internet ili status mreže. Svi podaci ostaju lokalno na uređaju. Izvozi se vrše samo kada ih aktivno sačuvaš ili podeliš preko sistemskog dijaloga. Potpuna politika privatnosti priložena je projektu pod docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privatnost';

  @override
  String get legalRedactionText =>
      'Zacrnjivanje radi na rasterskoj osnovi: stranica se renderuje kao slika, izabrane oblasti se zacrne kao pikseli, a rezultat je novi PDF bez sloja teksta. Zacrnjeni sadržaj nije sadržan u rezultatu. Original ostaje nepromenjen na uređaju — pre prosleđivanja uvek proveri rezultat i nikada slučajno ne prosledi original.';

  @override
  String get legalRedactionTitle => 'Zacrnjivanje PDF-a';

  @override
  String get legalRemindersText =>
      'Podsetnici se planiraju lokalno sa nepreciznim alarmima (oko 09:00). U zavisnosti od proizvođača uređaja i optimizacije baterije mogu da stignu sa zakašnjenjem. Za kritične rokove dodatno podesi sopstveni alarm.';

  @override
  String get legalRemindersTitle => 'Podsetnici';

  @override
  String get legalTitle => 'Pravne napomene i obaveštenja';

  @override
  String get metersAdd => 'Brojilo';

  @override
  String get metersAddTitle => 'Dodaj stanje brojila';

  @override
  String get metersCheckTitle => 'Proveri stanje brojila';

  @override
  String get metersConfirmValue => 'Vrednost je tačna — sačuvaj';

  @override
  String get metersCourseEmpty =>
      'Još nema stanja brojila u primopredajama ovog stana.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Početna vrednost';

  @override
  String get metersCourseTitle => 'Tok brojila';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Ukupno $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Novo stanje *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Novo stanje ($current) je NIŽE od starog stanja ($previous). To je neobično i može ukazivati na grešku pri očitavanju ili unosu.\n\nSačuvaj samo ako je vrednost zaista tačna (npr. zamena brojila). Potvrđeno upozorenje se prikazuje u zapisniku.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Stanje brojila za $type biće obrisano.';
  }

  @override
  String get metersDeleteTitle => 'Obrisati stanje brojila?';

  @override
  String get metersEditTitle => 'Uredi stanje brojila';

  @override
  String get metersEmpty => 'Još nema zabeleženih stanja brojila.';

  @override
  String get metersInvalidReading => 'Unesi važeće novo stanje brojila.';

  @override
  String get metersNoPhoto => 'Nema fotografije';

  @override
  String get metersNumberLabel => 'Broj brojila';

  @override
  String metersNumberSuffix(String number) {
    return 'Br. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Staro: $old · Novo: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotografija';

  @override
  String get metersPhotoPresent => 'Fotografija postoji';

  @override
  String get metersPreviousLabel => 'Staro stanje (opciono)';

  @override
  String get metersTitle => 'Stanja brojila';

  @override
  String get metersTypeElectricity => 'Struja';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Grejanje';

  @override
  String get metersTypeLabel => 'Vrsta brojila';

  @override
  String get metersTypeOther => 'Ostalo';

  @override
  String get metersTypeWaterCold => 'Hladna voda';

  @override
  String get metersTypeWaterWarm => 'Topla voda';

  @override
  String get metersUnitLabel => 'Jedinica';

  @override
  String get metersWarningLine => '⚠ Upozorenje je potvrđeno';

  @override
  String get moneyEnterAmount => 'Unesi iznos';

  @override
  String get moneyInvalidAmount => 'Nevažeći iznos (npr. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Iznos ne sme biti negativan';

  @override
  String get moreAboutText =>
      'Prvo van mreže · bez naloga · bez reklama · bez praćenja. Svi podaci ostaju na ovom uređaju; aplikacija internet koristi samo za proveru ažuriranja.';

  @override
  String get moreBackupSubtitle =>
      'Napravi ili vrati šifrovanu .utvault rezervnu kopiju';

  @override
  String get moreLegalSubtitle => 'Napomene o odgovornosti, rokovi, privatnost';

  @override
  String get moreSearchSubtitle => 'Pretraži sve module (lokalno, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Dizajn, podsetnici, uvoz fotografija';

  @override
  String get moreStorageSubtitle =>
      'Pogledaj potrošnju prostora i proveru fajlova';

  @override
  String get moreTemplatesSubtitle =>
      'Biografija, otkazi, faktura i još mnogo toga — izaberi dizajn, popuni, sačuvaj kao PDF';

  @override
  String get moreTemplatesTitle => 'Šabloni i biografija';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nIznos: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Promeni';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Slučaj „$title“ će biti trajno obrisan sa svojim unosima fotografija.';
  }

  @override
  String get moveCaseDeleteTitle => 'Obrisati slučaj?';

  @override
  String get moveCaseDeleteTooltip => 'Obriši slučaj';

  @override
  String get moveCaseFallbackTitle => 'Slučaj';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opciono: poveži fakturu/račun o kupovini';

  @override
  String get moveCaseNoLink => 'Nema veze';

  @override
  String get moveCaseNoReceiptLinked => 'Nijedan račun nije povezan';

  @override
  String get moveCaseNotFound => 'Slučaj nije pronađen.';

  @override
  String get moveCasePhotoImportFailed => 'Fotografija nije mogla da se uveze';

  @override
  String get moveCasePhotoRemoveTooltip => 'Ukloni fotografiju';

  @override
  String get moveCasePhotosLoadFailed => 'Fotografije nisu mogle da se učitaju';

  @override
  String get moveCasePickReceiptTitle => 'Izaberi račun';

  @override
  String get moveCaseSectionPhotos => 'Fotografije';

  @override
  String get moveCaseSectionReceipt => 'Račun o kupovini iz trezora';

  @override
  String get moveCaseStatusClosed => 'zatvoreno';

  @override
  String get moveCaseStatusInProgress => 'u obradi';

  @override
  String get moveCaseStatusOpen => 'otvoreno';

  @override
  String get moveCaseStatusResolved => 'rešeno';

  @override
  String get moveCaseTypeDamage => 'Oštećenje';

  @override
  String get moveCaseTypeReturn => 'Povrat';

  @override
  String get moveCaseVaultError => 'Trezor nije mogao da se učita.';

  @override
  String get moveCaseVaultLoading => 'Trezor se učitava …';

  @override
  String get moveCasesAddLabel => 'Slučaj';

  @override
  String get moveCasesCreate => 'Napravi';

  @override
  String get moveCasesCreateTitle => 'Napravi slučaj';

  @override
  String get moveCasesEmpty =>
      'Još nema slučajeva. Ovde zabeleži povrate i oštećenja — sa fotografijama i računom o kupovini iz trezora.';

  @override
  String get moveCasesFieldAmount => 'Iznos (opciono)';

  @override
  String get moveCasesFieldDescription => 'Opis';

  @override
  String get moveCasesFieldTitle => 'Naslov *';

  @override
  String get moveCasesTitle => 'Povrati i oštećenja';

  @override
  String get moveDetailBoxesSubtitle =>
      'Napravi kutije, zabeleži predmete, održavaj status';

  @override
  String get moveDetailBoxesTitle => 'Kutije';

  @override
  String get moveDetailCasesSubtitle =>
      'Slučajevi sa fotografijama, statusom i računom o kupovini iz trezora';

  @override
  String get moveDetailChecklistSubtitle =>
      'Nemačka kontrolna lista za selidbu sa rokovima u odnosu na dan selidbe';

  @override
  String get moveDetailCostsSubtitle =>
      'Troškovi selidbe sa trakom napretka budžeta i računima';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Selidba „$title“ će biti trajno obrisana sa svim kutijama, predmetima, stavkama kontrolne liste i troškovima.';
  }

  @override
  String get moveDetailDeleteTitle => 'Obrisati selidbu?';

  @override
  String get moveDetailFindSubtitle =>
      'Traži predmet — lokacija, odredišna prostorija i status na prvi pogled';

  @override
  String get moveDetailFindTitle => 'Gde je …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Od: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Izvezi inventar sa procenjenim vrednostima kao PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'A4 list sa oznakama za sečenje kao PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dan selidbe otvoren';

  @override
  String get moveDetailScanSubtitle =>
      'Skeniraj nalepnicu — kutija se otvara direktno (van mreže)';

  @override
  String get moveDetailTitle => 'Selidba';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Kutija $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontaža: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Širina vrata $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Unesi pojam za pretragu — pretražuje se u kutijama, predmetima i njihovim beleškama (uključujući širinu vrata, stepenište i demontažu). Sve van mreže.';

  @override
  String get moveFindFieldLabel => 'Traži predmet, prostoriju ili belešku';

  @override
  String get moveFindHintExample => 'npr. bušilica, kuhinja, stepenište';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Lokacija: ';

  @override
  String get moveFindNoRoom => 'nema odredišne prostorije';

  @override
  String moveFindNotFound(String query) {
    return 'Ništa nije pronađeno za „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Odredišna prostorija $room';
  }

  @override
  String get moveFindSearchFailed => 'Pretraga nije mogla da se izvrši.';

  @override
  String moveFindStairs(String note) {
    return '\nStepenište/pristup: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Gde je …?';

  @override
  String get moveFormBudgetLabel => 'Budžet (opciono)';

  @override
  String get moveFormChecklistNote =>
      'Pri izradi se nemačka kontrolna lista za selidbu sa relativnim rokovima u odnosu na dan selidbe automatski kreira.';

  @override
  String get moveFormEditTitle => 'Uredi selidbu';

  @override
  String get moveFormInvalidAmount => 'Nevažeći iznos';

  @override
  String get moveFormMovingDayLabel => 'Dan selidbe';

  @override
  String get moveFormMovingDayUnset =>
      'Još nije postavljeno (rokovi kontrolne liste ga zahtevaju)';

  @override
  String get moveFormNewAddress => 'Nova adresa';

  @override
  String get moveFormNewTitle => 'Nova selidba';

  @override
  String get moveFormOldAddress => 'Stara adresa';

  @override
  String get moveFormSaving => 'Čuva se …';

  @override
  String get moveFormTitleLabel => 'Naslov *';

  @override
  String get moveFormTitleRequired => 'Unesi naslov';

  @override
  String get moveListAddLabel => 'Selidba';

  @override
  String get moveListEmpty =>
      'Još nema selidbe.\nNapravi selidbu — nemačka kontrolna lista za selidbu automatski se kreira sa rokovima.';

  @override
  String get moveListTitle => 'Selidbe';

  @override
  String moveListToAddress(String address) {
    return 'Ka: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Dan selidbe: $date';
  }

  @override
  String get moveMovingDayOpen => 'Dan selidbe još otvoren';

  @override
  String get moveNotFound => 'Selidba nije pronađena.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Aktivno';

  @override
  String get moveStatusArchived => 'Arhivirano';

  @override
  String get moveStatusDone => 'Završeno';

  @override
  String get moveStatusPlanning => 'U planiranju';

  @override
  String get navHandover => 'Primopredaja';

  @override
  String get navMore => 'Više';

  @override
  String get navMove => 'Selidba';

  @override
  String get navStart => 'Početna';

  @override
  String get navVault => 'Trezor';

  @override
  String get notifyChannelDescription =>
      'Podsetnici za otkazne i rokove isteka (lokalno, bez servera).';

  @override
  String get notifyChannelName => 'Podsetnici za rokove';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Rok: $title';
  }

  @override
  String get notifyDepositBody =>
      'Rok za povraćaj kaucije koji si samostalno postavio je stigao — proveri stanje.';

  @override
  String get notifyDepositTitle => 'Kaucija: povraćaj dospeva';

  @override
  String get notifyExpiryBody =>
      'Ugovor/dokument uskoro ističe — proveri sada.';

  @override
  String get notifyGuaranteeBody =>
      'Kraj garancije koji si uneo se približava — tvoj sopstveni unos, nije pravni savet.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garancija (sopstveni unos) se završava: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Poslednji dan za otkaz se približava — proveri sada.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Otkazati najkasnije: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Rok za obračun dodatnih troškova koji si samostalno postavio je stigao — proveri stanje.';

  @override
  String get notifyUtilitiesTitle => 'Obračun dodatnih troškova: rok';

  @override
  String get notifyWarrantyBody =>
      'Uneta garancija uskoro se završava — proveri sada.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garancija ističe: $title';
  }

  @override
  String get offlineNote =>
      'Sve ostaje na tvom uređaju — internet samo za proveru ažuriranja, bez naloga, bez reklama.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dana',
      few: '$valueString dana',
      one: '1 dan',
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
      other: '$valueString meseci',
      few: '$valueString meseca',
      one: '1 mesec',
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
      other: '$valueString nedelja',
      few: '$valueString nedelje',
      one: '1 nedelja',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingPage1Text =>
      'UmzugTresoru nije potreban nalog ni oblak. Sve funkcije rade na ovom uređaju i svi podaci ovde ostaju. Aplikacija internet koristi samo za proveru ažuriranja — malu datoteku verzije, bez ikakvih podataka koji napuštaju tvoj uređaj.';

  @override
  String get onboardingPage1Title => 'Prvo van mreže';

  @override
  String get onboardingPage2Text =>
      'Zapisnici o primopredaji sa lancem heševa i potpisima, kutije sa QR nalepnicama i skenerom, kontrolna lista sa rokovima — plus trezor za dokumente, pretplate i karticu za hitne slučajeve.';

  @override
  String get onboardingPage2Title => 'Primopredaja, selidba, trezor';

  @override
  String get onboardingPage3Text =>
      'Pošto ništa nije u oblaku, svoje podatke obezbeđuješ samostalno: kao šifrovani .utvault fajl sa svojom lozinkom. Izgubljena lozinka = izgubljena rezervna kopija. Redovno pravi rezervnu kopiju pod „Više → Rezervna kopija“.';

  @override
  String get onboardingPage3Title => 'Rezervna kopija je tvoja obaveza';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingStart => 'Počni';

  @override
  String get onboardingWelcome => 'Dobro došli';

  @override
  String get pdfApply => 'Primeni';

  @override
  String get pdfBackgroundLabel => 'Pozadina:';

  @override
  String get pdfBold => 'Podebljano';

  @override
  String get pdfColorBlack => 'Crna';

  @override
  String get pdfColorBlue => 'Plava';

  @override
  String get pdfColorChoose => 'Izaberi boju';

  @override
  String get pdfColorFieldLabel => 'Boja';

  @override
  String get pdfColorGreen => 'Zelena';

  @override
  String get pdfColorGrey => 'Siva';

  @override
  String get pdfColorLabel => 'Boja:';

  @override
  String get pdfColorPicker => 'Birač boja';

  @override
  String get pdfColorRed => 'Crvena';

  @override
  String get pdfColorSampled => 'Boja preuzeta sa stranice.';

  @override
  String get pdfColorWhite => 'Bela';

  @override
  String get pdfColorYellow => 'Žuta';

  @override
  String get pdfContinueToPlacement => 'Nastavi na postavljanje';

  @override
  String get pdfCoverApplied =>
      'Oblast pokrivena (novi radni fajl). Sada se na ovo mesto može postaviti tekst ili slika, ili se rezultat može izvesti.';

  @override
  String get pdfCoverArea => 'Pokrij oblast';

  @override
  String get pdfCoverFailed => 'Pokrivanje nije uspelo';

  @override
  String get pdfCoverImageHere => 'Postavi sliku ovde';

  @override
  String get pdfCoverInfoBody =>
      'Pravougaonik se prebojava bojom. Sadržaj ispod ostaje sadržan u fajlu i može da se kopira — za trajno uklanjanje koristi „Zaista zacrni“.';

  @override
  String get pdfCoverInfoTitle => 'Samo vizuelno pokrij';

  @override
  String get pdfCoverPhotoHint =>
      'Napomena: preko fotografija ili šara pokrivanje može biti vidljivo. Za takva mesta je „Zacrnjivanje“ čistiji izbor.';

  @override
  String get pdfCoverPlaceTextTitle => 'Postavi tekst na ovo mesto';

  @override
  String get pdfCoverTextHere => 'Postavi tekst ovde';

  @override
  String get pdfDragAreaHint => 'Povuci oblast prstom ili mišem:';

  @override
  String get pdfDuplicate => 'Dupliraj';

  @override
  String get pdfEditAddTextBlock => 'Dodaj blok teksta';

  @override
  String get pdfEditAllHidden => 'Svi elementi su sakriveni.';

  @override
  String get pdfEditApplyElements => 'Upiši elemente na stranicu';

  @override
  String get pdfEditApplyFailed => 'Primena nije uspela';

  @override
  String get pdfEditElementsHeading => 'Elementi (redosled crtanja):';

  @override
  String get pdfEditElementsMode => 'Elementi';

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
      other: '$countString elemenata',
      few: '$countString elementa',
      one: '1 element',
    );
    return '$_temp0 upisano na stranicu $pageString (novi fajl).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Font se rekonstruiše što je moguće sličnije. Originalni font je u fajlu sadržan samo delimično i ne može se tačno ponovo koristiti.';

  @override
  String get pdfEditInfoBody =>
      '„Uredi red“: dodirni red teksta i vizuelno ga zameni — originalni tekst ostaje sadržan u fajlu i i dalje se može pronaći i kopirati; trajno uklanjanje je moguće samo preko „Zacrnjivanje“. „Elementi“: postavi novi tekst, slike i potpise na stranicu. Potpis se umeće kao slika — nije digitalni (kriptografski) potpis.';

  @override
  String get pdfEditInfoTitle => 'Dva načina na jednoj stranici';

  @override
  String get pdfEditLineMode => 'Uredi red';

  @override
  String get pdfEditLineReplaced =>
      'Red zamenjen (novi fajl). Originalni tekst ostaje sadržan u fajlu i može da se kopira.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pronađeno je $countString redova teksta — dodirni red.',
      few: 'Pronađena su $countString reda teksta — dodirni red.',
      one: 'Pronađen je 1 red teksta — dodirni red.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Duži zamenski tekst se ne preloma automatski kao u Wordu. Nakon zamene proveri da li sve staje na stranicu.';

  @override
  String get pdfEditNewLineText => 'Novi tekst reda';

  @override
  String get pdfEditNoLineHere => 'Nema reda teksta na ovom mestu.';

  @override
  String get pdfEditNoTextLayer =>
      'Ova stranica nema sloj teksta (sken) — uređivanje redova nije moguće, elementi jesu.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → ponovo nacrtano kao $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Stranica nije mogla da se učita';

  @override
  String get pdfEditReplaceAction => 'Zameni';

  @override
  String get pdfEditReplaceLineTitle => 'Zameni red (vizuelno)';

  @override
  String get pdfEditShowLines => 'Prikaži pronađene redove';

  @override
  String get pdfEditTitle => 'Uredi stranicu';

  @override
  String get pdfEditToggleVisibility => 'Prikaži/sakrij';

  @override
  String get pdfEditUnknownFont => 'nepoznat font';

  @override
  String get pdfEnterText => 'Unesi tekst.';

  @override
  String get pdfExportCancelled => 'Izvoz otkazan.';

  @override
  String get pdfExportCancelledShort => 'Otkazano.';

  @override
  String get pdfExportCurrent => 'Izvezi aktuelno stanje';

  @override
  String get pdfExportCurrentSaved => 'Aktuelno stanje sačuvano.';

  @override
  String get pdfExportCurrentShared => 'Aktuelno stanje je podeljeno.';

  @override
  String get pdfExportFileSaved => 'Fajl sačuvan.';

  @override
  String get pdfExportFileShared => 'Fajl je podeljen.';

  @override
  String get pdfExportNewPdfSaved => 'Novi PDF sačuvan.';

  @override
  String get pdfExportNewPdfShared => 'Novi PDF je podeljen.';

  @override
  String get pdfExportPdfSaved => 'PDF sačuvan.';

  @override
  String get pdfExportPdfShared => 'PDF je podeljen.';

  @override
  String get pdfExportRedactedSaved => 'Zacrnjeni PDF sačuvan.';

  @override
  String get pdfExportRedactedShared => 'Zacrnjeni PDF je podeljen.';

  @override
  String get pdfExportResult => 'Izvezi rezultat';

  @override
  String get pdfExportResultInAppFolder =>
      'Rezultat je u folderu aplikacije (izvoz otkazan).';

  @override
  String get pdfExportStampedSaved => 'PDF sa pečatom sačuvan.';

  @override
  String get pdfExportStampedShared => 'PDF sa pečatom je podeljen.';

  @override
  String get pdfEyedropper => 'Pipeta';

  @override
  String get pdfImage => 'Slika';

  @override
  String get pdfItalic => 'Kurziv';

  @override
  String get pdfLine => 'Linija';

  @override
  String get pdfLoadFailed => 'PDF nije mogao da se pročita';

  @override
  String get pdfLock => 'Zaključaj';

  @override
  String get pdfMoveDown => 'Pomeri nadole';

  @override
  String get pdfMoveUp => 'Pomeri nagore';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Stranica $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotacije';

  @override
  String get pdfObjectsEmptyBody =>
      'Ovaj PDF ne sadrži anotacije ni polja formulara.';

  @override
  String get pdfObjectsEmptyTitle => 'Nema dostupnih objekata';

  @override
  String get pdfObjectsFormFields => 'Polja formulara';

  @override
  String get pdfObjectsInfoBody =>
      'Uklonjeni objekti su u rezultatu zaista nestali (bez prebojavanja). Polja formulara se ne pojavljuju dodatno kao anotacije — njihova vidžet anotacija se uklanja zajedno sa poljem.';

  @override
  String get pdfObjectsInfoTitle => 'Anotacije i polja formulara';

  @override
  String get pdfObjectsLoadFailed => 'Objekti nisu mogli da se pročitaju';

  @override
  String get pdfObjectsRemoveConfirm => 'Ukloni';

  @override
  String get pdfObjectsRemoveFailed => 'Uklanjanje nije uspelo';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objekata biće uklonjeno iz nove radne kopije. Original ostaje nepromenjen.',
      few:
          '$countString objekta biće uklonjena iz nove radne kopije. Original ostaje nepromenjen.',
      one:
          '1 objekat biće uklonjen iz nove radne kopije. Original ostaje nepromenjen.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ukloni izbor ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Ukloniti objekte?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Uklonjeno je $countString objekata (novi radni fajl). Izvezi rezultat ako sve odgovara.',
      few:
          'Uklonjena su $countString objekta (novi radni fajl). Izvezi rezultat ako sve odgovara.',
      one:
          'Uklonjen je 1 objekat (novi radni fajl). Izvezi rezultat ako sve odgovara.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Ukloni objekte';

  @override
  String get pdfObjectsUnnamed => '(bez naziva)';

  @override
  String get pdfPageColon => 'Stranica:';

  @override
  String get pdfPageLoadFailed => 'Stranica nije mogla da se renderuje';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Primeni redosled';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString stranica biće uklonjeno iz radne kopije (original ostaje nepromenjen).',
      few:
          '$countString stranice biće uklonjene iz radne kopije (original ostaje nepromenjen).',
      one:
          '1 stranica biće uklonjena iz radne kopije (original ostaje nepromenjen).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Obriši izbor';

  @override
  String get pdfPagesDeleteTitle => 'Obrisati stranice?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano je $countString stranica.',
      few: 'Obrisane su $countString stranice.',
      one: 'Obrisana je 1 stranica.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Brisanje, sortiranje, rotiranje i deljenje stranica radi strukturno — tekst stranica ostaje tekst. Menjanje postojećeg teksta nije moguće. Original ostaje nepromenjen; na kraju izvezi rezultat.';

  @override
  String get pdfPagesInfoTitle => 'Tekst ostaje sačuvan';

  @override
  String get pdfPagesOrderApplied => 'Novi redosled preuzet.';

  @override
  String get pdfPagesRotateFirst => 'Rotiraj (prvi izbor)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString rotirana za 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izabrano je $countString stranica.',
      few: 'Izabrane su $countString stranice.',
      one: 'Izabrana je 1 stranica.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Podeli na izboru';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Opseg stranica $startString–$endString sačuvan kao poseban fajl.';
  }

  @override
  String get pdfPagesSplitShared => 'Opseg je podeljen.';

  @override
  String get pdfPagesTapToSelect => 'Dodirni stranice za izbor.';

  @override
  String get pdfPagesTitle => 'Upravljaj stranicama';

  @override
  String get pdfPick => 'Izaberi PDF';

  @override
  String pdfPickOther(String name) {
    return 'Izaberi drugi PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Postavi sliku';

  @override
  String get pdfPlaceTextTitle => 'Postavi tekst';

  @override
  String get pdfPlacementApply => 'Postavi i izvezi kao novi PDF';

  @override
  String get pdfPlacementFailed => 'Postavljanje nije uspelo';

  @override
  String get pdfPlacementHint =>
      'Povuci element prstom, skaliraj ga na ugaonoj ručki dole desno. Original ostaje nepromenjen — rezultat je novi fajl.';

  @override
  String get pdfPlacementUnknownElement => 'Nepoznat element.';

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

    return 'Položaj: $xString × $yString pt · Širina: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Pokrij pravougaonik bojom, zatim postavi tekst/sliku';

  @override
  String get pdfProCreatePdf => 'Napravi PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Komponuj prazne stranice (tekst, slika, oblici) i sačuvaj u trezoru';

  @override
  String get pdfProCurrentDate => 'Aktuelni datum';

  @override
  String get pdfProEnterStampText => 'Prvo unesi tekst pečata.';

  @override
  String get pdfProFavorites => 'Omiljeno';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Omiljeni pečati nisu mogli da se učitaju';

  @override
  String get pdfProInfoBody =>
      'PDF Pro radi strukturno: postojeći tekst ostaje sačuvan i može da se kopira. Pošteno ograničenje: postojeći tekst može samo vizuelno da se zameni (pokrije i ponovo napiše) — originalni tekst pri tome ostaje sadržan u fajlu; trajno uklanjanje je moguće samo preko rasterskog zacrnjivanja. Original uvek ostaje nepromenjen.';

  @override
  String get pdfProInfoTitle => 'Pravo uređivanje sa slojem teksta';

  @override
  String get pdfProManagePagesSubtitle =>
      'Brisanje, preslaganje, rotiranje, deljenje — sa pregledom';

  @override
  String get pdfProManageSignatures => 'Upravljaj sačuvanim potpisima';

  @override
  String get pdfProManageSignaturesSubtitle => 'Napravi, pogledaj, obriši';

  @override
  String get pdfProObjectsSubtitle =>
      'Navedi i obriši anotacije i polja formulara';

  @override
  String get pdfProPageEditor => 'Uredi stranicu (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Dodirni red i zameni ga — ili postavi tekst, slike i potpise na stranicu';

  @override
  String get pdfProPageNumbers => 'Brojevi stranica („Stranica X od Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica',
      few: '$countString stranice',
      one: '1 stranica',
    );
    return 'Izaberi drugi PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotografija ili slika iz fajla';

  @override
  String get pdfProPlaceSignature => 'Postavi sačuvani potpis';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Umetni potpis koji se može ponovo koristiti';

  @override
  String get pdfProPlaceStamp => 'Postavi pečat';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst u okviru, crven ili siv';

  @override
  String get pdfProPlaceTextSubtitle => 'Slobodan tekst sa veličinom i bojom';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Traži tekst, pokrij ga i ponovo napiši — originalni tekst ostaje sadržan u fajlu';

  @override
  String get pdfProSaveFavorite => 'Sačuvaj kao omiljeno';

  @override
  String get pdfProStampAction => 'Pečatiraj';

  @override
  String get pdfProStampAllTitle => 'Pečatiraj na sve stranice';

  @override
  String get pdfProStampPages => 'Pečatiraj brojeve stranica / datum';

  @override
  String get pdfProStampPagesSubtitle => 'Na sve stranice, dole na sredini';

  @override
  String get pdfRectangle => 'Pravougaonik';

  @override
  String get pdfReplaceAnyway => 'Ipak zameni';

  @override
  String get pdfReplaceApplyExport => 'Zameni i izvezi kao novi PDF';

  @override
  String get pdfReplaceBgSampled => 'Boja pozadine preuzeta sa stranice.';

  @override
  String get pdfReplaceCaseSensitive => 'Razlikuj velika/mala slova';

  @override
  String get pdfReplaceEnterQuery => 'Unesi tekst za pretragu.';

  @override
  String get pdfReplaceEnterReplacement => 'Unesi zamenski tekst.';

  @override
  String get pdfReplaceFailed => 'Zamena nije uspela';

  @override
  String get pdfReplaceFontNote =>
      'Font se rekonstruiše što je moguće sličnije. Originalni font je u fajlu sadržan samo delimično i ne može se tačno ponovo koristiti. Duži zamenski tekst se ne preloma automatski kao u Wordu — nakon zamene proveri da li sve staje na stranicu.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Veličina fonta mora biti veća od 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pronađeno je $countString pogodaka. Dodirni označeni pogodak da ga zameniš.',
      few:
          'Pronađena su $countString pogotka. Dodirni označeni pogodak da ga zameniš.',
      one: 'Pronađen je 1 pogodak. Dodirni označeni pogodak da ga zameniš.',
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
      other: '$countString pogodaka na ovoj stranici',
      few: '$countString pogotka na ovoj stranici',
      one: '1 pogodak na ovoj stranici',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Novi tekst se piše preko pokrivenog mesta. Originalni tekst ostaje sadržan u fajlu i i dalje se može pronaći i kopirati. Za trajno uklanjanje teksta koristi „Zacrnjivanje“.';

  @override
  String get pdfReplaceInfoTitle => 'Vizuelna zamena';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nema pogotka za „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nema pogotka za „$query“. Napomena: stranica(e) $pages nemaju sloj teksta (sken) — tamo se ne može pretraživati.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Stranica(e) $pages nemaju sloj teksta (sken) i nisu pretražene.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nZamena zbog toga može ostati uočljiva u dokumentu. Ipak zameniti?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Zamena može biti uočljiva';

  @override
  String get pdfReplaceReplacementLabel => 'Zamenski tekst';

  @override
  String get pdfReplaceSearchLabel => 'Tekst za pretragu';

  @override
  String get pdfReplaceSelectHitFirst => 'Prvo izaberi pogodak.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Izabrano: „$text“ (stranica $pageString';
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
  String get pdfReplaceTitle => 'Zameni tekst (vizuelno)';

  @override
  String get pdfSaveSafTooltip => 'Sačuvaj PDF (SAF)';

  @override
  String get pdfSaved => 'PDF sačuvan.';

  @override
  String get pdfSearchButton => 'Traži';

  @override
  String get pdfSearchFailed => 'Pretraga nije uspela';

  @override
  String pdfSelectedElement(String label) {
    return 'Izabrano: $label';
  }

  @override
  String get pdfShareTooltip => 'Podeli PDF';

  @override
  String get pdfShared => 'PDF je podeljen.';

  @override
  String get pdfSignature => 'Potpis';

  @override
  String get pdfSizePtLabel => 'Veličina (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Veličina: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Dodirni stranicu …';

  @override
  String get pdfText => 'Tekst';

  @override
  String get pdfTextColorLabel => 'Boja teksta:';

  @override
  String get pdfToolsCompress => 'Kompresuj PDF';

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

    return 'Rezultat ($resultBytesString bajtova) nije manji od originala ($originalBytesString bajtova). Ništa nije izvezeno — original ostaje bolji fajl.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Ponovo kodiraj stranice kao slike — pošteno, sa poređenjem veličina';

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

    return 'Kompresovano: $originalBytesString → $resultBytesString bajtova.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Ugradi potpis';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Postavi sačuvani ili novi potpis slobodno na stranicu (nije kvalifikovani potpis)';

  @override
  String get pdfToolsHowBody =>
      'Stranice se na uređaju obrađuju kao slike. Rezultat je novi PDF bez sloja teksta (stranice se ne mogu pretraživati) i bez metapodataka originala. Original uvek ostaje nepromenjen.';

  @override
  String get pdfToolsHowTitle => 'Kako alati rade';

  @override
  String get pdfToolsMerge => 'Spoji PDF-ove';

  @override
  String get pdfToolsMergeSubtitle =>
      'Više PDF-ova u jedan PDF u izabranom redosledu';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Spojeno: $countString PDF-ova → novi fajl napravljen.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Postavi tekst, pečate i slike, upravljaj stranicama — sloj teksta ostaje sačuvan';

  @override
  String get pdfToolsProcessing =>
      'Obrađuje se — velikim PDF-ovima treba trenutak.';

  @override
  String get pdfToolsRedact => 'Zaista zacrni (redakcija)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Oblasti se uklanjaju kao pikseli — ne samo prebojavaju';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Nacrtaj potpise jednom i koristi ih koliko god često želiš';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Izaberi najmanje 2 PDF-a.';

  @override
  String get pdfToolsTitle => 'PDF alati';

  @override
  String get pdfUnlock => 'Otključaj';

  @override
  String get redactApply => 'Primeni';

  @override
  String get redactApplyExport => 'Zacrni i izvezi kao novi PDF';

  @override
  String get redactConfirmLabel => 'Zacrni';

  @override
  String get redactConfirmMessage =>
      'Označene oblasti biće trajno zacrnjene kao pikseli na rasterskoj kopiji stranice. Rezultat je novi PDF bez sloja teksta; original ostaje nepromenjen. Proveri rezultat pre prosleđivanja.';

  @override
  String get redactConfirmTitle => 'Zaista zacrniti?';

  @override
  String get redactDeleteProfileTooltip => 'Obriši profil';

  @override
  String get redactDragHint => 'Povuci oblasti prstom ili mišem:';

  @override
  String get redactFailed => 'Zacrnjivanje nije uspelo';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblasti',
      few: '$countString oblasti',
      one: '1 oblašću',
    );
    return 'Aktuelne oblasti na ovoj stranici biće zamenjene sa $_temp0 profila. Profili su nezavisni od stranice (relativne koordinate): na stranicama drugog formata oblasti su relativno na istom mestu, ali mogu pokrivati drugi sadržaj — proveri oznake pre zacrnjivanja.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Primeniti profil „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name“ je oštećen';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil nije mogao da se obriše';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Zaista obrisati profil „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Obrisati profil?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name“ nema oblasti.';
  }

  @override
  String get redactProfileNameLabel =>
      'Naziv profila (npr. kopija lične karte)';

  @override
  String get redactProfileSaveFailed => 'Profil nije mogao da se sačuva';

  @override
  String get redactProfileSaveTitle => 'Sačuvaj profil';

  @override
  String redactProfileSaved(String name) {
    return 'Profil „$name“ sačuvan.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profili nisu mogli da se učitaju';

  @override
  String get redactProfilesNote =>
      'Profili su nezavisni od stranice (relativne koordinate). Primena zamenjuje oblasti trenutno izabrane stranice — uvek tek nakon potvrde.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oblasti',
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

    return 'Oznaka oblasti $indexString';
  }

  @override
  String get redactRemoveRegion => 'Ukloni oblast';

  @override
  String get redactSaveRegionsAsProfile => 'Sačuvaj oblasti kao profil';

  @override
  String get redactSavedProfiles => 'Sačuvani profili';

  @override
  String get redactTitle => 'Zaista zacrni';

  @override
  String get redactVerifyButton => 'Proveri zacrnjivanje (provera)';

  @override
  String get redactVerifyCoveredTitle => 'Pojmovi pokriveni u originalu:';

  @override
  String get redactVerifyFailed => 'Provera nije uspela';

  @override
  String get redactVerifyImportant =>
      'Važno: provera ispituje sloj teksta. Ono što bi na samoj slici ostalo čitljivo, ona ne može da vidi — uporedi listu pojmova iznad sa slikom rezultata pre nego što ga proslediš.';

  @override
  String get redactVerifyNoText =>
      'Ispod zacrnjenih oblasti nije bilo čitljivog teksta (npr. sken bez sloja teksta) — provera teksta nije mogla da proveri pojmove. Samostalno kontroliši sliku rezultata.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Samo delimično pokriveno — proveri na slici rezultata: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Svi pokriveni pojmovi se u rezultatu više ne mogu pronaći.';

  @override
  String get redactVerifyRasterNote =>
      'Rezultat je rasterska slika bez sloja teksta — pojmovi se tamo ne mogu pretraživati ni kopirati.';

  @override
  String get redactVerifyTitle => 'Provera zacrnjivanja';

  @override
  String redactVerifyWarning(String terms) {
    return 'Upozorenje: ovi pojmovi su u rezultatu još pronađeni: $terms';
  }

  @override
  String get redactWhyBody =>
      'Jednostavno prebojavanje ostavlja tekst u PDF-u — on ostaje kopirljiv. Ovde se stranica renderuje kao slika i oblasti se zamenjuju kao pikseli. Cena: rezultat je slikovni PDF bez sloja teksta i ne može se pretraživati. Original uvek ostaje nepromenjen.';

  @override
  String get redactWhyTitle => 'Zašto rastersko zacrnjivanje?';

  @override
  String get reminderAddButton => 'Dodaj podsetnik';

  @override
  String get reminderAnchorContractEnd => 'Kraj ugovora';

  @override
  String get reminderAnchorFieldLabel => 'Referentna tačka';

  @override
  String get reminderAnchorNoticeDay => 'Dan otkaza';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset pre $anchor → nedostaje referentni datum';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset unapred → podsetnik na dan $date';
  }

  @override
  String get reminderValueFieldLabel => 'Vrednost';

  @override
  String get reminderWholeNumberError => 'Unesi ceo broj od najmanje 1.';

  @override
  String get roomsAdd => 'Prostorija';

  @override
  String get roomsAddDefect => 'Dodaj nedostatak';

  @override
  String get roomsAddTitle => 'Dodaj prostoriju';

  @override
  String get roomsConditionDefect => 'Nedostaci';

  @override
  String get roomsConditionHeader => 'Stanje';

  @override
  String roomsConditionLine(String condition) {
    return 'Stanje: $condition';
  }

  @override
  String get roomsConditionOk => 'u redu';

  @override
  String get roomsConditionOpen => 'otvoreno';

  @override
  String get roomsConditionUninspected => 'nije provereno';

  @override
  String get roomsDefectCostHelper =>
      'Za obračun kaucije pri iseljenju; prazno = nije kvantifikovano.';

  @override
  String get roomsDefectCostInvalid => 'Nevažeći iznos (npr. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Troškovi popravke (opciono)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Nedostatak „$title“ biće obrisan sa svim fotografijama.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Obrisati nedostatak?';

  @override
  String get roomsDefectDeleteTooltip => 'Obriši nedostatak';

  @override
  String get roomsDefectDescLabel => 'Opis';

  @override
  String get roomsDefectEditTitle => 'Uredi nedostatak';

  @override
  String get roomsDefectTitleLabel => 'Opis *';

  @override
  String get roomsDefectsHeader => 'Nedostaci';

  @override
  String get roomsDeleteRoom => 'Obriši prostoriju';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Prostorija „$name“ biće obrisana sa svim nedostacima i fotografijama.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Obrisati prostoriju?';

  @override
  String get roomsEmpty => 'Nema prostorija.';

  @override
  String get roomsNameLabel => 'Naziv prostorije';

  @override
  String get roomsNoDefects => 'Nema nedostataka u ovoj prostoriji.';

  @override
  String get roomsNotFound => 'Prostorija nije pronađena.';

  @override
  String get roomsPhotoImportFailed => 'Fotografija nije mogla da se uveze';

  @override
  String get roomsPhotosLoadFailed => 'Fotografije nisu mogle da se učitaju';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Troškovi popravke: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Troškovi popravke: nisu kvantifikovani';

  @override
  String get roomsRoom => 'Prostorija';

  @override
  String get roomsTitle => 'Prostorije i nedostaci';

  @override
  String get save => 'Sačuvaj';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ova kutija nije pronađena (kutija $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Strani QR kod (neće se izvršiti):\n$code';
  }

  @override
  String get scanHint =>
      'Drži nalepnicu kutije u okviru — kutija se otvara direktno. Radi u potpunosti van mreže.';

  @override
  String get scanTitle => 'Skeniraj QR kod';

  @override
  String get scanTorchTooltip => 'Baterijska lampa';

  @override
  String get search => 'Pretraga';

  @override
  String get searchBoxGone => 'Kutija više ne postoji.';

  @override
  String get searchBoxItems => 'Sadržaj kutije';

  @override
  String get searchBoxes => 'Kutije';

  @override
  String get searchChecklist => 'Kontrolna lista';

  @override
  String get searchDocuments => 'Dokumenti';

  @override
  String get searchEmptyPrompt => 'Unesi pojam za pretragu svih modula.';

  @override
  String get searchEntryGone => 'Stavka više ne postoji.';

  @override
  String get searchFieldLabel => 'Pretraga';

  @override
  String get searchHandovers => 'Primopredaje';

  @override
  String get searchHintExample =>
      'npr. kuhinjski aparat, ugovor o zakupu, prijava adrese …';

  @override
  String get searchLedger => 'Knjiženja';

  @override
  String get searchLocalNote =>
      'Pretraga radi u potpunosti na ovom uređaju (FTS5 indeks). Nikakvi podaci se ne šalju.';

  @override
  String get searchNoDetailPage =>
      'Za ovaj pogodak ne postoji stranica sa detaljima.';

  @override
  String searchNoResults(String query) {
    return 'Nema pogodaka za „$query“.';
  }

  @override
  String get searchOther => 'Ostalo';

  @override
  String get searchSubscriptions => 'Pretplate i ugovori';

  @override
  String get searchTaskGone => 'Zadatak više ne postoji.';

  @override
  String get searchTemplateDrafts => 'Nacrti šablona';

  @override
  String get seedItemBroadcastFee =>
      'Prijavi promenu adrese za pretplatu za javni servis';

  @override
  String get seedItemCarInsurance =>
      'Prijavi promenu vozila (ako ga imaš), promeni adresu kod osiguravača';

  @override
  String get seedItemDefrostFridge =>
      'Odledi frižider, potroši zamrznutu hranu';

  @override
  String get seedItemDepositReturn => 'Prati povraćaj kaucije za stari stan';

  @override
  String get seedItemDepositReturnDesc =>
      'Dokumentuj u knjizi kaucije primopredaje.';

  @override
  String get seedItemHandoverProtocol =>
      'Zapisnik o primopredaji starog i novog stana sa fotografijama i potpisom';

  @override
  String get seedItemInternet =>
      'Prenesi internet/telefon ili sklopi novi ugovor';

  @override
  String get seedItemKeyHandoverDates =>
      'Dogovori termine primopredaje ključeva za stari/novi stan';

  @override
  String get seedItemLeaseSigned =>
      'Ugovor o zakupu novog stana potpisan, kaucija razjašnjena';

  @override
  String get seedItemMailForwarding =>
      'Podesi zahtev za prosleđivanje pošte kod pošte';

  @override
  String get seedItemMeterPhotos => 'Fotografiši stanja brojila u starom stanu';

  @override
  String get seedItemMeterPhotosDesc =>
      'Najbolje zabeležiti direktno u modulu Primopredaja.';

  @override
  String get seedItemMovers =>
      'Rezerviši firmu za selidbe/prevoz ili organizuj pomagače';

  @override
  String get seedItemMovingDay =>
      'Dan selidbe: prebroj kutije, QR skeniranje pri utovaru/istovaru';

  @override
  String get seedItemNamePlates =>
      'Pločice sa imenom na zvonu/poštanskom sandučetu, proveri stan na nedostatke';

  @override
  String get seedItemNotifyAddress =>
      'Obavesti poslodavca, zdravstveno osiguranje i banku o novoj adresi';

  @override
  String get seedItemPackingSupplies =>
      'Nabavi kutije, materijal za pakovanje i nalepnice; reši se suvišnih stvari';

  @override
  String get seedItemRegistration => 'Prijava adrese kod matične službe';

  @override
  String get seedItemRegistrationDesc =>
      'Uobičajeni rok: 14 dana nakon useljenja — proveri lokalno.';

  @override
  String get seedItemStandingOrders =>
      'Proveri trajne naloge i pretplate za novu adresu/troškove';

  @override
  String get seedItemTerminateOld => 'Otkaži stari stan u roku';

  @override
  String get seedItemTerminateOldDesc =>
      'Proveri rok u sopstvenom ugovoru o zakupu.';

  @override
  String get seedItemUnpackInventory =>
      'Sve kutije raspakovane? Izvezi inventar za osiguranje domaćinstva';

  @override
  String get seedItemUtilities => 'Struja/gas: odjava starog, prijava novog';

  @override
  String get seedItemUtilitiesDesc =>
      'Zabeleži stanja brojila na dan primopredaje (modul Primopredaja).';

  @override
  String get seedKeyTypeBasement => 'Podrum';

  @override
  String get seedKeyTypeFlat => 'Stan';

  @override
  String get seedKeyTypeFrontDoor => 'Ulazna vrata';

  @override
  String get seedKeyTypeGarage => 'Garaža';

  @override
  String get seedKeyTypeMailbox => 'Poštansko sanduče';

  @override
  String get seedKeyTypeOther => 'Ostalo';

  @override
  String get seedRoomBalcony => 'Balkon/terasa';

  @override
  String get seedRoomBasement => 'Podrum';

  @override
  String get seedRoomBathroom => 'Kupatilo';

  @override
  String get seedRoomBedroom => 'Spavaća soba';

  @override
  String get seedRoomGarage => 'Garaža/parking mesto';

  @override
  String get seedRoomHallway => 'Hodnik';

  @override
  String get seedRoomKidsRoom => 'Dečija soba';

  @override
  String get seedRoomKitchen => 'Kuhinja';

  @override
  String get seedRoomLivingRoom => 'Dnevna soba';

  @override
  String get seedRoomOffice => 'Kancelarija';

  @override
  String get seedRoomStorage => 'Ostava';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Podešavanja';

  @override
  String get settingsBackupReminderSubtitle =>
      'Napomena ako rezervna kopija nikada nije napravljena ili nije napravljena više od 30 dana.';

  @override
  String get settingsBackupReminderTitle =>
      'Podsetnik za rezervnu kopiju na početnom ekranu';

  @override
  String get settingsBrowserOpenFailed =>
      'Pregledač nije mogao da se otvori — adresu iznad otvori ručno.';

  @override
  String get settingsCheckUpdates => 'Proveri ažuriranja';

  @override
  String get settingsCopyDiagnostics => 'Kopiraj dijagnostičke informacije';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopira verziju aplikacije i informacije o uređaju u privremenu memoriju. Ništa se ne šalje automatski.';

  @override
  String get settingsDiagnosticsCopied => 'Dijagnostičke informacije kopirane.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVerzija šeme: $schemaString\nPlatforma: Android (van mreže)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Potpuno blokira proveru ažuriranja: ne vrši se nikakav pristup internetu — ni pri „Proveri ažuriranja“.';

  @override
  String get settingsForceOfflineTitle => 'Prisili režim van mreže';

  @override
  String get settingsInstalledVersion => 'Instalirana verzija';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageHint =>
      'Jezik interfejsa aplikacije. „Sistemski jezik“ preuzima jezik tvog uređaja ako je podržan, inače engleski.';

  @override
  String get settingsLanguageSystem => 'Sistemski jezik';

  @override
  String get settingsOpenReleasePage => 'Otvori stranicu izdanja';

  @override
  String get settingsReminderLeadEmpty =>
      'Unesi bar jedno važeće vreme najave.';

  @override
  String get settingsReminderLeadHelper =>
      'Npr. „14,3“ = 14 i 3 dana pre roka. Koriste se neprecizni alarmi (bez tačnog alarma), podsetnici stižu oko 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Unesi samo cele brojeve, odvojene zarezima — nije sačuvano.';

  @override
  String get settingsReminderLeadLabel =>
      'Vreme najave podsetnika (dani, odvojeni zarezima)';

  @override
  String get settingsReminderLeadSaved => 'Vreme najave sačuvano.';

  @override
  String get settingsSectionAppearance => 'Izgled';

  @override
  String get settingsSectionDiagnostics => 'Dijagnostika';

  @override
  String get settingsSectionPhotos => 'Fotografije';

  @override
  String get settingsSectionReminders => 'Podsetnici';

  @override
  String get settingsSectionUpdates => 'Ažuriranja';

  @override
  String get settingsStripExifSubtitle =>
      'Uklanja, između ostalog, GPS lokacije iz uvezenih fotografija. Može da se promeni po fotografiji u dijalogu za uvoz.';

  @override
  String get settingsStripExifTitle =>
      'Ukloni EXIF podatke pri uvozu (podrazumevano)';

  @override
  String get settingsThemeDark => 'Tamno';

  @override
  String get settingsThemeLight => 'Svetlo';

  @override
  String get settingsThemeSystem => 'Sistemski podrazumevano';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Verzija $version je dostupna';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Verzija $version je dostupna.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Provera ažuriranja je blokirana prisilnim režimom van mreže.';

  @override
  String get settingsUpdateCheckFailed =>
      'Provera trenutno nije moguća (nema mreže ili server nije dostupan) — aplikacija nastavlja normalno da radi van mreže.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikacija radi u potpunosti van mreže. Samo provera ažuriranja koristi internet: preuzima malu datoteku verzije i poredi verziju — nikakvi podaci sa tvog uređaja se ne šalju. Ažuriranja preuzimaš samostalno preko stranice izdanja; aplikacija ništa ne instalira sama.';

  @override
  String get settingsUpdateUpToDate => 'Imaš najnoviju verziju.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Ipak potpiši';

  @override
  String get signBackToCheck => 'Nazad na proveru';

  @override
  String get signBothRequired =>
      'Potrebna su oba potpisa (potpiši pravilno, ne samo dodirni).';

  @override
  String get signChooseTitle => 'Izaberi potpis';

  @override
  String get signClearSignature => 'Obriši potpis';

  @override
  String get signConfirmMessage =>
      'Nakon potpisivanja zapisnik je zaključan i više se ne može menjati. Lanac heševa se zamrzava. Ispravke su nakon toga moguće samo kao nova verzija.';

  @override
  String get signConfirmTitle => 'Potpisati primopredaju?';

  @override
  String signCreatedOn(String date) {
    return 'Napravljeno $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Potpis „$name“ biće obrisan sa svojim fajlovima. Već napravljeni PDF-ovi ostaju nepromenjeni.';
  }

  @override
  String get signDeleteTitle => 'Obrisati potpis?';

  @override
  String get signDeleteTooltip => 'Obriši potpis';

  @override
  String get signDeleted => 'Potpis obrisan.';

  @override
  String get signDisclaimerShort =>
      'Potpisi su jednostavni elektronski potpisi, a ne kvalifikovani elektronski potpis prema eIDAS-u. Lanac heševa čini naknadne izmene uočljivim.';

  @override
  String get signDisclaimerTime =>
      'Napomena: vremena potiču od sata uređaja i nisu zaštićena od falsifikovanja. Potpisi nisu kvalifikovani elektronski potpis prema eIDAS-u.';

  @override
  String get signDrawNew => 'Nacrtaj novi';

  @override
  String get signDrawNewEllipsis => 'Nacrtaj novi …';

  @override
  String get signDrawTitle => 'Nacrtaj potpis';

  @override
  String get signEmptyOrTooShort => 'Potpis je prazan ili prekratak.';

  @override
  String get signEmptyText =>
      'Još nema sačuvanog potpisa.\nNacrtaj potpis i koristi ga koliko god često želiš za ugrađivanje u PDF-ove.';

  @override
  String get signFileMissing => 'Fajl nedostaje!';

  @override
  String get signImageNote =>
      'Potpis se umeće kao slika. Ovo nije digitalni (kriptografski) potpis.';

  @override
  String get signIncompleteText =>
      'Ove stavke još nedostaju. Sada se možeš vratiti na proveru ili svesno ipak potpisati.';

  @override
  String get signIncompleteTitle => 'Zapisnik je još nepotpun';

  @override
  String get signInfoBody =>
      'Nacrtaj jednom, postavljaj na PDF stranice koliko god često želiš. Čuva se samo crtež poteza (proziran) — ovo nije kvalifikovani elektronski potpis prema eIDAS-u.';

  @override
  String get signInfoTitle => 'Čemu služe sačuvani potpisi?';

  @override
  String get signIntro =>
      'Obe strane potpisuju direktno na uređaju. Nakon toga se izračunava lanac heševa i primopredaja se zaključava.';

  @override
  String signLandlordSignature(String name) {
    return 'Potpis stanodavca ($name)';
  }

  @override
  String get signNameHint => 'npr. Moje ime';

  @override
  String get signNameLabel => 'Naziv potpisa';

  @override
  String get signNameRequired => 'Unesi naziv za potpis.';

  @override
  String get signNavSubtitleSigned => 'Proveri potpise i lanac heševa';

  @override
  String get signNavSubtitleUnsigned =>
      'Stanar i stanodavac potpisuju, lanac heševa se zamrzava';

  @override
  String get signNoneYetLong =>
      'Još nema sačuvanog potpisa — prvo napravi jedan pod „Sačuvani potpisi“.';

  @override
  String get signNoneYetShort =>
      'Još nema sačuvanog potpisa — prvo napravi jedan.';

  @override
  String get signNowButton => 'Potpiši sada i zaključaj';

  @override
  String get signPadLabel => 'Potpis';

  @override
  String get signPlaceTitle => 'Postavi potpis';

  @override
  String get signRenderFailed => 'Potpis nije mogao da se renderuje.';

  @override
  String get signSaved => 'Potpis sačuvan.';

  @override
  String get signSavedFile => 'Potpis sačuvan (SVG fajl)';

  @override
  String get signSavedTitle => 'Sačuvani potpisi';

  @override
  String get signSignedSubtitle => 'Ova primopredaja je zaključana.';

  @override
  String get signSignedTitle => 'Potpisano';

  @override
  String get signSigningButton => 'Potpisuje se …';

  @override
  String get signSuccess => 'Primopredaja potpisana i zaključana.';

  @override
  String signTenantSignature(String name) {
    return 'Potpis stanara ($name)';
  }

  @override
  String get signTitle => 'Potpiši';

  @override
  String get signUndoStroke => 'Poništi poslednji potez';

  @override
  String get signViewTitle => 'Pogledaj potpise';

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
      other: '$charsString znakova',
      few: '$charsString znaka',
      one: '1 znak',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString reči',
      few: '$wordsString reči',
      one: '1 reč',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString redova',
      few: '$linesString reda',
      one: '1 red',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 znakova';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ će biti trajno obrisan.';
  }

  @override
  String get storageDeleteExportTitle => 'Obrisati izvoz?';

  @override
  String get storageDeleteExportTooltip => 'Obriši izvoz';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ će biti trajno obrisan. Ovo se ne može poništiti.';
  }

  @override
  String get storageDeleteFileTitle => 'Obrisati fajl?';

  @override
  String get storageDeleteFileTooltip => 'Obriši fajl';

  @override
  String get storageEmptyReport => 'Nema dostupnog izveštaja.';

  @override
  String get storageExportsSection => 'Izvozi';

  @override
  String get storageHealthSubtitle =>
      'Proširena provera: baza podataka, indeks pretrage, fajlovi, lanci heševa, dozvole, stanje ažuriranja i van mreže. Samo za čitanje; popravke samo na izričitu akciju.';

  @override
  String get storageIntegrityError => 'Integritet baze podataka: GREŠKA';

  @override
  String get storageIntegrityNote =>
      'Provereno pomoću PRAGMA integrity_check. U slučaju grešaka vrati rezervnu kopiju iz ispravnog fajla.';

  @override
  String get storageIntegrityOk => 'Integritet baze podataka: u redu';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString medijskih fajlova',
      few: '$countString medijska fajla',
      one: '1 medijski fajl',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nema fajlova za izvoz.';

  @override
  String get storageNoOrphans => 'Nisu pronađeni fajlovi bez reference.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fajlova bez reference',
      few: '$countString fajla bez reference',
      one: '1 fajl bez reference',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ove fajlove više ne koristi nijedna stavka. Brisanje je trajno.';

  @override
  String get storageOrphansSection =>
      'Medijski fajlovi bez reference (siročad)';

  @override
  String get storageTitle => 'Prostor i integritet';

  @override
  String storageTotalSize(String size) {
    return 'Ukupna veličina: $size';
  }

  @override
  String get subAddTitle => 'Dodaj pretplatu';

  @override
  String get subAmountLabel => 'Iznos';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mesec)';
  }

  @override
  String get subBillingLabel => 'Obračun';

  @override
  String subCancelBySuffix(String date) {
    return '\nOtkazati do: $date';
  }

  @override
  String get subCycleHalfyearly => 'polugodišnje';

  @override
  String get subCycleMonthly => 'mesečno';

  @override
  String get subCycleQuarterly => 'tromesečno';

  @override
  String get subCycleWeekly => 'nedeljno';

  @override
  String get subCycleYearly => 'godišnje';

  @override
  String get subDeadlinePassedSuffix => ' — rok je istekao!';

  @override
  String subDeleteMessage(String title) {
    return 'Pretplata „$title“ biće obrisana.';
  }

  @override
  String get subDeleteTitle => 'Obrisati pretplatu?';

  @override
  String get subEditTitle => 'Uredi pretplatu';

  @override
  String get subEmpty =>
      'Nema zabeleženih pretplata ili ugovora.\nUnesi svoje tekuće ugovore da pratiš mesečne i godišnje troškove i otkazne rokove.';

  @override
  String get subFab => 'Pretplata';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Pretplata „$title“ biće označena kao otkazana i više se ne računa u mesečno opterećenje.';
  }

  @override
  String get subMarkCancelledTitle => 'Označiti kao otkazano?';

  @override
  String get subMarkCancelledTooltip => 'Označi kao otkazano';

  @override
  String get subMonthlyTotalTitle => 'Mesečno opterećenje svih pretplata';

  @override
  String get subNextRenewalLabel => 'Sledeće produženje / kraj ugovora';

  @override
  String get subNotFound => 'Pretplata nije pronađena.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Otkazati najkasnije: $deadline (produženje: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Otkazati do“ = produženje minus otkazni rok.';

  @override
  String subPerYear(String amount) {
    return 'godišnje: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projekcija: $monthly mesečno · $yearly godišnje';
  }

  @override
  String get subProviderLabel => 'Pružalac';

  @override
  String subRenewalSuffix(String date) {
    return '\nProduženje: $date';
  }

  @override
  String get subTitle => 'Pretplate i ugovori';

  @override
  String get termAidCatAll => 'Sve';

  @override
  String get termAidCatBehoerde => 'Institucije i dokazi';

  @override
  String get termAidCatGeld => 'Novac i kaucija';

  @override
  String get termAidCatUebergabe => 'Primopredaja';

  @override
  String get termAidCatUmzug => 'Selidba i logistika';

  @override
  String get termAidCatVertrag => 'Ugovor i otkaz';

  @override
  String get termAidDisclaimer =>
      'Kratka orijentacija za svakodnevicu — nije pravni savet.';

  @override
  String get termAidEntrySubtitle =>
      'Nemački stručni pojmovi prevedeni i ukratko objašnjeni';

  @override
  String get termAidExplanationLabel => 'Objašnjenje na nemačkom';

  @override
  String get termAidGermanLabel => 'Nemački pojam';

  @override
  String get termAidIntro =>
      'Nemački stručni pojmovi u vezi sa zakupom i selidbom — prevedeni i ukratko objašnjeni, da bi pravilno razvrstao pisma, ugovore i dokumente.';

  @override
  String get termAidNoResults => 'Pojam nije pronađen.';

  @override
  String get termAidSearchHint => 'Traži pojam …';

  @override
  String get termAidTitle => 'Pomoć za nemačke pojmove';

  @override
  String tplAddEntry(String label) {
    return '$label: Dodaj unos';
  }

  @override
  String get tplAddItem => 'Dodaj stavku';

  @override
  String get tplAlignCenter => 'Centrirano';

  @override
  String get tplAlignLeft => 'Levo';

  @override
  String get tplApply => 'Primeni';

  @override
  String get tplChangeDesign => 'Promeni dizajn';

  @override
  String get tplChoosePhoto => 'Izaberi fotografiju';

  @override
  String get tplContinueToForm => 'Nastavi na formular';

  @override
  String get tplContinueToText => 'Nastavi na tekst';

  @override
  String get tplCreatePdf => 'Napravi PDF';

  @override
  String get tplCustomRateHint => 'npr. 8,5';

  @override
  String get tplCustomRateLabel => 'Sopstvena stopa (u procentima)';

  @override
  String get tplDesignIntro =>
      'Prvo izaberi dizajn. Kasnije ga možeš promeniti sa istim podacima.';

  @override
  String get tplDocumentGone => 'Ovaj dokument više ne postoji.';

  @override
  String get tplDocumentNotFound => 'Dokument nije pronađen';

  @override
  String get tplDocumentTextLabel => 'Tekst dokumenta (slobodno izmenjiv)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Unos $numberString';
  }

  @override
  String get tplExport => 'Izvezi';

  @override
  String get tplExportCancelled => 'Izvoz otkazan.';

  @override
  String get tplFillAtLeastOneItem => 'Popuni bar jednu stavku.';

  @override
  String tplFillField(String label) {
    return 'Popuni „$label“.';
  }

  @override
  String get tplFullTextNote => 'Kompletan tekst se uvek preuzima u PDF.';

  @override
  String get tplItemDescription => 'Opis';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Stavka $numberString';
  }

  @override
  String get tplItemQuantity => 'Količina';

  @override
  String get tplItemUnitPrice => 'Jedinična cena';

  @override
  String get tplItems => 'Stavke';

  @override
  String get tplPdfSaved => 'PDF sačuvan.';

  @override
  String get tplPdfSavedToVault => 'PDF sačuvan u trezoru.';

  @override
  String get tplPdfShared => 'PDF je podeljen.';

  @override
  String get tplPhotoTaken => 'Fotografija preuzeta.';

  @override
  String get tplRemoveEntry => 'Ukloni unos';

  @override
  String get tplRemoveItem => 'Ukloni stavku';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Nedostaje obavezno polje: $label';
  }

  @override
  String get tplReset => 'Resetuj';

  @override
  String get tplSaveToVault => 'Sačuvaj u trezoru';

  @override
  String get tplSaveToVaultAgain => 'Ponovo sačuvaj u trezoru';

  @override
  String get tplSavedInVaultBanner => 'Ovaj PDF je sačuvan u trezoru.';

  @override
  String get tplShare => 'Podeli';

  @override
  String get tplSmallBusinessNote => 'Mali preduzetnik (§ 19 UStG): bez PDV-a.';

  @override
  String get tplStepDesign => 'Dizajn';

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

    return 'Korak $stepString od $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Tekst';

  @override
  String tplTotalsGross(String gross) {
    return 'Ukupno: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Neto $net · PDV $vat';
  }

  @override
  String get tplTypoAccentColor => 'Boja akcenta/traka zaglavlja';

  @override
  String get tplTypoBodyText => 'Tekst tela';

  @override
  String get tplTypoBodyWeight => 'Težina teksta tela';

  @override
  String get tplTypoCustomColorLabel => 'Sopstvena boja (Hex, npr. 37474F)';

  @override
  String get tplTypoDefault => 'Podrazumevano';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dizajn: $name — izmene se čuvaju sa nacrtom.';
  }

  @override
  String get tplTypoFontFamily => 'Porodica fontova';

  @override
  String get tplTypoFontSizeTotal => 'Ukupna veličina fonta';

  @override
  String get tplTypoHeaderAlign => 'Poravnanje zaglavlja';

  @override
  String get tplTypoHeadingLetterSpacing => 'Razmak slova naslova';

  @override
  String get tplTypoHeadingWeight => 'Težina naslova';

  @override
  String get tplTypoHeadings => 'Naslovi';

  @override
  String get tplTypoLineSpacing => 'Razmak redova';

  @override
  String get tplTypoOverflowWarning =>
      'Napomena: izabrana veličina je veoma velika. Dugi odeljci zbog toga mogu preći na dodatne stranice ili se preliti u fiksnim rasporedima (bočna traka/traka zaglavlja) — pregled prikazuje rezultat nepromenjen.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Boja teksta';

  @override
  String get tplTypography => 'Tipografija';

  @override
  String get tplWeightBold => 'Podebljano';

  @override
  String get tplWeightLight => 'Lagano';

  @override
  String get tplWeightMedium => 'Srednje';

  @override
  String get tplWeightRegular => 'Normalno';

  @override
  String get tplWeightThin => 'Tanko';

  @override
  String get unitDays => 'Dana';

  @override
  String get unitMonths => 'Meseci';

  @override
  String get unitWeeks => 'Nedelja';

  @override
  String get vaultCategoryContract => 'Ugovor';

  @override
  String get vaultCategoryIdCopy => 'Lična karta/kopija';

  @override
  String get vaultCategoryInsurance => 'Osiguranje';

  @override
  String get vaultCategoryInvoice => 'Faktura';

  @override
  String get vaultCategoryOther => 'Ostalo';

  @override
  String get vaultCategoryWarranty => 'Garancija';

  @override
  String get vaultCreateImportFile => 'Uvezi fajl';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Stavi postojeći fajl (PDF, slika, tekst …) u trezor';

  @override
  String get vaultCreateNewTextDoc => 'Novi tekstualni dokument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Piši u editoru — sa formatiranjem, tabelama i slikama, u svakom trenutku ponovo izmenjivo';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · otkazati do $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · završava se $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · podsetnik uključen';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Podaci za hitne slučajeve kao PDF za štampu';

  @override
  String get vaultEmptyCategory => 'Nema dokumenata u ovoj kategoriji.';

  @override
  String get vaultEmptyDocuments =>
      'Još nema dokumenata u trezoru.\nDokumenti se uvoze izborom fajla i ostaju na uređaju.';

  @override
  String get vaultFilterAll => 'Sve';

  @override
  String get vaultNotes => 'Beleške';

  @override
  String get vaultNotificationsNotAllowed =>
      'Obaveštenja nisu dozvoljena — rok ostaje vidljiv u aplikaciji, ali podsetnik neće stići.';

  @override
  String get vaultPdfToolsTile => 'PDF alati';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Spoji, kompresuj, ugradi potpis, zaista zacrni';

  @override
  String get vaultSaving => 'Čuva se …';

  @override
  String get vaultShare => 'Podeli';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle =>
      'Mesečni/godišnji troškovi i otkazni rokovi';

  @override
  String get vaultTitle => 'Trezor i rokovi';

  @override
  String get vaultTitleRequired => 'Unesi naslov';

  @override
  String get vaultUnitLabel => 'Jedinica';

  @override
  String get csvAddColumn => 'Dodaj kolonu';

  @override
  String get csvAddRow => 'Dodaj red';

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

    return 'Ćelija $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Izbriši kolonu';

  @override
  String get csvDeleteRow => 'Izbriši red';

  @override
  String get csvEditorTitle => 'Uređivač tabela';

  @override
  String get csvExportCsv => 'Izvezi kao CSV';

  @override
  String get csvExportPdf => 'Izvezi kao PDF';

  @override
  String get csvFilterHint => 'Filter (filtriraj redove)';

  @override
  String get csvFormulaHint =>
      'Napomena: Sadržaj koji počinje sa =, +, - ili @ neutrališe se kao tekst pri izvozu.';

  @override
  String get csvFormulaWarning =>
      'Neke ćelije počinju sa =, +, - ili @. Prilikom čuvanja i izvoza neutrališu se kao tekst kako ih programi za tabele ne bi izvršili kao formule.';

  @override
  String get csvFormulaWarningTitle => 'Zaštita od formula je aktivna';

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

    return 'Razdelnik: $delimiter · Kodiranje: $encoding · $rowsString redova · $colsString kolona';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pregled je ograničen na prvih $countString redova.';
  }

  @override
  String get csvSortAsc => 'Sortiraj rastuće';

  @override
  String get csvSortDesc => 'Sortiraj opadajuće';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabela ima $cellsString ćelija — uređivač podržava najviše $maxString ćelija.';
  }

  @override
  String get docEditRaw => 'Uredi sirovi tekst';

  @override
  String get docFind => 'Pretraga';

  @override
  String get docFindHint => 'Tekst za pretragu';

  @override
  String get docFindNext => 'Sledeće';

  @override
  String get docFindPrevious => 'Prethodno';

  @override
  String get docNoMatches => 'Nema podudaranja';

  @override
  String get docReplace => 'Zameni';

  @override
  String get docReplaceAll => 'Zameni sve';

  @override
  String get docReplaceHint => 'Zamena';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Izvršeno je $countString zamena.';
  }

  @override
  String get docxStructExportDocx => 'Izvezi kao DOCX';

  @override
  String get docxStructExportPdf => 'Izvezi kao PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Naslov $levelString';
  }

  @override
  String get docxStructHint =>
      'Dodirnite blok da biste izmenili njegov tekst. Formatiranje i slike se čuvaju.';

  @override
  String get docxStructListItem => 'Stavka liste';

  @override
  String get docxStructParagraph => 'Pasus';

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

    return 'Tabela ($rowsString redova, $colsString kolona)';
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

    return 'Ćelija $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Uređivač strukture';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Dokument ima $paragraphsString pasusa — uređivač strukture podržava najviše $maxString pasusa.';
  }

  @override
  String get errCsvUnclosedQuote => 'CSV fajl sadrži nezatvoren navodnik.';

  @override
  String get errTextOddUtf16Length =>
      'Tekstualni fajl je oštećen (neparan broj bajtova za UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Jedan unos u arhivi je prevelik.';

  @override
  String get errZipInvalid => 'Arhiva nije važeći ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Arhiva ima sumnjiv odnos kompresije i odbijena je.';

  @override
  String get errZipTooLarge => 'Arhiva je ukupno prevelika.';

  @override
  String get errZipTooManyEntries => 'Arhiva sadrži previše unosa.';

  @override
  String get errZipUnsafeName =>
      'Arhiva sadrži nebezbedan naziv fajla i odbijena je.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodiranje: $encoding · Kraj reda: $lineEnding · Verzija $versionString';
  }

  @override
  String get extDocImportedLabel => 'Uvezeno';

  @override
  String get extDocLegacyFormat =>
      'Ovaj stari format (.doc/.odt) može samo da se sačuva i deli. Da biste ga izmenili, prvo ga pretvorite u moderan format (npr. DOCX).';

  @override
  String get extDocLegacyTitle => 'Stari format — samo prikaz';

  @override
  String get extDocOpenEditor => 'Otvori u uređivaču (kodiranje se zadržava)';

  @override
  String get extDocProvenanceTitle => 'Poreklo';

  @override
  String get extDocReadFailed => 'Fajl nije mogao da se pročita.';

  @override
  String get extDocRedo => 'Ponovi';

  @override
  String get extDocSaveBackFailed =>
      'Čuvanje nazad u original nije uspelo — sačuvana je kopija u trezoru.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nema dozvole za upis u original — sačuvana je kopija u trezoru.';

  @override
  String get extDocSaveToOriginal => 'Sačuvaj u original';

  @override
  String get extDocSavedToOriginal => 'Sačuvano u original i u trezor.';

  @override
  String get extDocTooLarge => 'Fajl je prevelik za otvaranje.';

  @override
  String get extDocTooLargeForEditor => 'Fajl je prevelik za uređivač.';

  @override
  String get extDocUndo => 'Poništi';

  @override
  String get extDocUnsupported => 'Ovaj format može samo da se sačuva i deli.';

  @override
  String get extDocVersionLabel => 'Verzija';
}
