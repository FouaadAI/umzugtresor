// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get add => 'Dodaj';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Kod $countString primopredaja nema hash vrijednosti komponenti (stari podaci) — ondje vrijedi samo ukupni rezultat lanca.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Komponente koje odstupaju: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Primopredaja $label ($id): lanac se NE podudara.';
  }

  @override
  String get auditChainNone =>
      'Nema potpisanih primopredaja — nema se što provjeriti.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Sve $totalString potpisane primopredaje provjerene (hash lanca i, gdje postoje, hash vrijednosti komponenti se podudaraju).';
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

    return 'Provjereno $okString od $totalString potpisanih primopredaja, $failuresString s odstupanjem/pogreškom. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Postoji $countString potpisanih primopredaja, ali provjera u ovom kontekstu nije bila dostupna.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Primopredaja $id: provjera nije uspjela ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Provjera integriteta nije se mogla izvršiti ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Dodatno $countString kršenja stranih ključeva (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check nije dao rezultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (doslovno). PRAGMA foreign_key_check: nema kršenja. Verzija sheme $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Obnovi sigurnosnu kopiju iz ispravne datoteke.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check javio je: $violations';
  }

  @override
  String get auditFilesClean =>
      'Nema datoteka bez vlasnika ni datoteka koje nedostaju.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString unosa u bazi podataka bez datoteke (nedostaje): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString datoteka bez vlasnika bez unosa u bazi podataka. ';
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

    return '$onDiskString datoteka u medijskoj mapi, $referencedString referenciranih putanja, $thumbnailsString sličica (izvedene, bez vlastite reference). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString redaka indeksa upućuje na zapise koji više ne postoje (mogući zastarjeli rezultati pretraživanja).';
  }

  @override
  String get auditFtsIntegrityError =>
      'FTS5 naredba „integrity-check“ javila je pogrešku.';

  @override
  String get auditFtsIntegrityOk =>
      'FTS5 naredba „integrity-check“ uspješno je izvršena (unutarnja struktura indeksa u redu).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'FTS5 naredbu „integrity-check“ priložena verzija SQLitea ne podržava — umjesto toga provjerena je usklađenost referenci dolje.';

  @override
  String get auditFtsMissing =>
      'FTS5 tablica „search_index“ ne postoji — pretraživanje cijelog teksta vraća se na sporije LIKE pretraživanje.';

  @override
  String get auditFtsNoDangling =>
      'Nijedan redak indeksa ne upućuje na izbrisane zapise.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Redaka indeksa: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Provjerene su sve $totalString datoteke sa spremljenom hash vrijednošću (skraćivanje uzorkom nije bilo potrebno).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString datoteka NE podudara se sa spremljenom hash vrijednošću ili nedostaje: $list';
  }

  @override
  String get auditHashesNone =>
      'Nema datoteka sa spremljenim SHA-256 — nema se što provjeriti.';

  @override
  String get auditHashesOkSuffix =>
      'Sve provjerene hash vrijednosti se podudaraju.';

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

    return 'Uzorak od $checkedString datoteka (od $totalString datoteka sa spremljenom hash vrijednošću; ograničenje na $limitString radi performansi, odabir prema redoslijedu putanja — preostalih $restString datoteka nije bilo dio uzorka).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Prisili izvanmrežni način“ je UKLJUČENO: provjera ažuriranja potpuno je blokirana, nema nikakvog pristupa internetu.';

  @override
  String get auditOfflineNotForced =>
      '„Prisili izvanmrežni način“ je ISKLJUČENO: jedina mrežna uporaba aplikacije ostaje neobvezna provjera ažuriranja; sve funkcije rade izvanmrežno.';

  @override
  String get auditPermBootPurpose =>
      'Ponovno planiranje podsjetnika nakon ponovnog pokretanja uređaja.';

  @override
  String get auditPermCameraPurpose =>
      'QR skeniranje i fotografije u aplikaciji.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'U manifestu je deklarirano $countString dopuštenja. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Samo za provjeru ažuriranja (mala datoteka s verzijom).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Tijekom izvođenja nije pojedinačno provjerljivo (nema postojećeg mehanizma) — samo deklarirano.';

  @override
  String get auditPermNotificationsPurpose => 'Lokalni podsjetnici na rokove.';

  @override
  String get auditPermRuntimeDenied =>
      'Status tijekom izvođenja: NIJE odobreno.';

  @override
  String get auditPermRuntimeGranted => 'Status tijekom izvođenja: odobreno.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Status tijekom izvođenja ovdje se ne može upitati.';

  @override
  String get auditPermRuntimeUnknown =>
      'Status tijekom izvođenja nije moguće utvrditi.';

  @override
  String get auditPermVibratePurpose => 'Vibracija pri obavijestima.';

  @override
  String get auditReasonHashDiffers => 'Hash odstupa';

  @override
  String get auditReasonMissing => 'Datoteka nedostaje';

  @override
  String get auditReasonUnreadable => 'nije čitljivo';

  @override
  String get auditSourceDefectPhoto => 'Fotografija nedostatka';

  @override
  String get auditSourceMeterPhoto => 'Fotografija brojila';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografija povrata/oštećenja';

  @override
  String get auditSourceSignature => 'Spremljeni potpis (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument iz trezora';

  @override
  String get auditTitleDbIntegrity => 'Integritet baze podataka';

  @override
  String get auditTitleFileHashes => 'Hash vrijednosti datoteka (SHA-256)';

  @override
  String get auditTitleFiles => 'Usklađivanje datoteka';

  @override
  String get auditTitleFts => 'Indeks pretraživanja (FTS5)';

  @override
  String get auditTitleHashChain =>
      'Lanac hash vrijednosti potpisanih primopredaja';

  @override
  String get auditTitleOfflineMode => 'Izvanmrežni način';

  @override
  String get auditTitlePermissions => 'Dopuštenja';

  @override
  String get auditTitleUpdateCheck => 'Posljednja provjera ažuriranja';

  @override
  String get auditUpdateNotStored =>
      'Nije spremljeno: aplikacija trenutačno trajno ne pohranjuje vrijeme i rezultat provjere ažuriranja — rezultat je vidljiv samo tijekom trenutačne sesije u postavkama („Provjeri ažuriranja“). Starije se vrijeme stoga iskreno ne može prikazati.';

  @override
  String get backup => 'Sigurnosna kopija';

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
      'Potvrdi dolje: izgubljena lozinka = izgubljena sigurnosna kopija.';

  @override
  String get backupContinue => 'Nastavi';

  @override
  String get backupContinueWithout => 'Nastavi bez toga';

  @override
  String get backupCreateFull => 'Izradi šifriranu potpunu sigurnosnu kopiju';

  @override
  String get backupCreatePartial =>
      'Izradi šifriranu djelomičnu sigurnosnu kopiju';

  @override
  String get backupEnterPasswordFirst =>
      'Prvo unesi lozinku sigurnosne kopije.';

  @override
  String get backupExportCancelled =>
      'Sigurnosna kopija je u mapi aplikacije (izvoz prekinut).';

  @override
  String get backupFailed => 'Izrada sigurnosne kopije nije uspjela';

  @override
  String get backupFreeSpaceNote =>
      'Prije izrade provjeri ima li na odredištu dovoljno slobodnog prostora — slobodni se prostor iz aplikacije ne može pouzdano očitati.';

  @override
  String get backupFromNewerVersion =>
      'Ova sigurnosna kopija potječe iz novije verzije aplikacije. Prvo ažuriraj aplikaciju — ništa nije promijenjeno.';

  @override
  String get backupFullSelectionNote =>
      'Odabrana su sva područja: izradit će se potpuna sigurnosna kopija.';

  @override
  String get backupLoadingOverview => 'Učitava se inventar …';

  @override
  String get backupLossCheckbox =>
      'Znam: ako izgubim lozinku, sigurnosna je kopija zauvijek izgubljena.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor ne pohranjuje ništa na poslužiteljima. Šifrirana sigurnosna kopija jedina je zaštita. Bez lozinke sigurnosnu kopiju ne može otvoriti nitko — ni podrška. Izgubljena lozinka = izgubljena sigurnosna kopija.';

  @override
  String get backupNoCloudTitle => 'Nema sigurnosne kopije u oblaku';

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

    return '$area: $recordsString zapisa, $mediaString medijskih datoteka ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Baza podataka: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Procijenjeni potreban prostor za odabir: $size (procjena)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Procijenjeni potreban prostor za odabir: $size (procjena, gornja granica — djelomična je kopija obično manja)';
  }

  @override
  String get backupOverviewLoadFailed => 'Pregled se nije mogao učitati';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Verzija aplikacije $appVersion · Shema baze podataka $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Područja $areas preuzeta su iz sigurnosne kopije. Sva ostala područja ostaju nepromijenjena. Ponovno pokretanje aplikacije nije potrebno.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Djelomična obnova dovršena';

  @override
  String get backupPartialSelectionNote =>
      'Djelomična kopija: u kopiju ulaze samo odabrana područja; pri obnovi sva ostala područja ostaju nepromijenjena.';

  @override
  String get backupPasswordLabel =>
      'Lozinka sigurnosne kopije (min. 10 znakova)';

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
  String get backupPickFile => 'Odaberi datoteku kopije i pogledaj pregled';

  @override
  String get backupRestoreAborted =>
      'Obnova prekinuta — ništa nije promijenjeno.';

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

    return 'Selidbe: $movesString, dokumenti: $documentsString, medijske datoteke: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Dosadašnji podaci nisu zamijenjeni.';

  @override
  String get backupRestoreDoneMessage =>
      'Sada potpuno zatvori aplikaciju i ponovno je pokreni kako bi se otvorila obnovljena baza podataka.';

  @override
  String get backupRestoreDoneTitle => 'Obnova dovršena';

  @override
  String get backupRestoreFullNote =>
      'Trenutačni će se podaci prethodno spremiti u mapu aplikacije, a zatim zamijeniti sigurnosnom kopijom. ';

  @override
  String get backupRestoreFullTitle => 'Obnoviti sigurnosnu kopiju?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Izrađeno $createdAt\nVerzija aplikacije $appVersion, shema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Napomena: nastavlja se bez sigurnosne kopije trenutačnog stanja.';

  @override
  String get backupRestoreOperation => 'Obnova';

  @override
  String get backupRestorePartialNote =>
      'Zamijenit će se samo sadržana područja; svi ostali podaci ostaju nepromijenjeni. ';

  @override
  String get backupRestorePartialTitle => 'Obnoviti djelomičnu kopiju?';

  @override
  String get backupRestorePasswordLabel => 'Lozinka sigurnosne kopije';

  @override
  String get backupRestoreSafetyOffer =>
      'Prethodno se nudi sigurnosna kopija trenutačnog stanja.';

  @override
  String get backupRestoreScopeFull => 'Potpuna sigurnosna kopija';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Opseg: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Djelomična kopija ($areas)';
  }

  @override
  String get backupRestoreSection => 'Obnovi sigurnosnu kopiju';

  @override
  String get backupSafetyCreated =>
      'Sigurnosna kopija trenutačnog stanja izrađena je u mapi aplikacije.';

  @override
  String get backupSafetyPasswordLabel => 'Lozinka za sigurnosnu kopiju stanja';

  @override
  String get backupSafetyText =>
      'Prije obnove trenutačno se stanje može spremiti kao zasebna potpuna kopija (naziv datoteke sa „sicherheit“). Tako se obnova može poništiti.';

  @override
  String get backupSafetyTitle => 'Izraditi sigurnosnu kopiju stanja?';

  @override
  String get backupSaveAndContinue => 'Spremi i nastavi';

  @override
  String get backupSaved =>
      'Sigurnosna kopija spremljena. Datoteku i lozinku čuvaj odvojeno i na sigurnom mjestu.';

  @override
  String get backupSelectAreaRequired => 'Odaberi barem jedno područje.';

  @override
  String get backupShared => 'Sigurnosna kopija je podijeljena.';

  @override
  String get backupSignatureNote =>
      'Napomena o potpisu: je li ova instalacija testna verzija ili redovito potpisana verzija, aplikacija sama ne može pouzdano utvrditi. Ako je ova instalacija još testna verzija, kasnija redovito potpisana verzija ne može se jednostavno instalirati preko nje — tada prvo izradi sigurnosnu kopiju, deinstaliraj staru verziju i obnovi kopiju u novoj verziji.';

  @override
  String get backupStep1Overview => 'Korak 1: Pregled';

  @override
  String get backupStep2Areas => 'Korak 2: Odabir područja';

  @override
  String get backupStep3Password => 'Korak 3: Lozinka';

  @override
  String get backupStep4Create => 'Korak 4: Izrada i izvoz';

  @override
  String get backupTitle => 'Sigurnosna kopija i obnova';

  @override
  String get backupUnderstood => 'Razumijem';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Pogrešna lozinka ili oštećena datoteka — ništa nije promijenjeno.';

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
    return 'Kutija će se trajno izbrisati s $_temp0. Broj kutije neće se ponovno upotrijebiti.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Izbrisati kutiju $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Izbriši kutiju';

  @override
  String get boxHistoryEmpty => 'Još nisu zabilježene promjene statusa.';

  @override
  String get boxHistoryError => 'Povijest se nije mogla učitati.';

  @override
  String get boxHistoryLoading => 'Učitava se povijest …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ će se ukloniti iz kutije.';
  }

  @override
  String get boxItemDeleteTitle => 'Izbrisati predmet?';

  @override
  String get boxItemDeleteTooltip => 'Izbriši predmet';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontaža: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontaža (neobvezno)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nŠirina vrata: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Širina vrata (cm, neobvezno)';

  @override
  String get boxItemEditTitle => 'Uredi predmet';

  @override
  String get boxItemEditTooltip => 'Uredi predmet';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Procijenjena vrijednost: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Povijest statusa';

  @override
  String get boxItemNameLabel => 'Naziv *';

  @override
  String get boxItemNotesLabel => 'Bilješka';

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
    return '\nStubište/pristup: $note';
  }

  @override
  String get boxItemStairsLabel => 'Stubište / pristup (neobvezno)';

  @override
  String get boxItemStatusDamaged => 'oštećeno';

  @override
  String get boxItemStatusMissing => 'nedostaje';

  @override
  String get boxItemStatusPacked => 'zapakirano';

  @override
  String get boxItemStatusUnpacked => 'raspakirano';

  @override
  String get boxItemValueLabel => 'Procijenjena vrijednost (neobvezno)';

  @override
  String get boxItemsEmpty => 'U ovoj kutiji još nema predmeta.';

  @override
  String get boxItemsTotalLabel => 'Zbroj procijenjenih vrijednosti';

  @override
  String get boxLabelField => 'Naljepnica';

  @override
  String get boxNotFound => 'Kutija nije pronađena.';

  @override
  String get boxNotesField => 'Bilješke';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kutija $numberString';
  }

  @override
  String get boxOpenFirst => 'Otvori odmah';

  @override
  String get boxOpenFirstHint =>
      'Ova će kutija na odredištu trebati prva (oznaka na popisu kutija).';

  @override
  String get boxRoomField => 'Odredišna prostorija';

  @override
  String get boxSaveButton => 'Spremi kutiju';

  @override
  String get boxSavedMessage => 'Kutija spremljena.';

  @override
  String get boxSectionItems => 'Predmeti';

  @override
  String get boxSegPacking => 'Pakiranje';

  @override
  String get boxSegSealed => 'Zatvoreno';

  @override
  String get boxSegTransit => 'Prijevoz';

  @override
  String get boxSegUnpacked => 'Raspakirano';

  @override
  String get boxStatusHistoryTitle => 'Povijest statusa kutije';

  @override
  String get boxStatusPacking => 'pakira se';

  @override
  String get boxStatusSealed => 'zatvoreno';

  @override
  String get boxStatusTransit => 'u prijevozu';

  @override
  String get boxStatusUnpacked => 'raspakirano';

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
      'Još nema kutija. Izradi prvu kutiju — broj i QR kôd dodjeljuju se automatski.';

  @override
  String get boxesNoOpenFirst =>
      'Nijedna kutija nije označena za otvaranje odmah. Oznaka se postavlja u kutiji.';

  @override
  String get boxesOnlyOpenFirst => 'Samo kutije za otvaranje odmah';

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

    return 'Zapakirano $packedString od $totalString kutija';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Udio pakiranja po odredišnoj prostoriji';

  @override
  String get boxesTitle => 'Kutije';

  @override
  String get cancel => 'Odustani';

  @override
  String get cancelPkgCreateAction => 'Izradi';

  @override
  String get cancelPkgCreateTitle => 'Izradi paket otkaza';

  @override
  String get cancelPkgDeleteMessage =>
      'Paket će se izbrisati sa svojim dokazom o slanju. Ugovor i nacrt otkaza ostaju sačuvani.';

  @override
  String get cancelPkgDeleteTitle => 'Izbrisati paket otkaza?';

  @override
  String get cancelPkgDraftDeleted => 'Nacrt je izbrisan';

  @override
  String get cancelPkgEditTitle => 'Uredi paket otkaza';

  @override
  String get cancelPkgEmpty => 'Za ovaj ugovor još nema paketa otkaza.';

  @override
  String get cancelPkgFab => 'Paket';

  @override
  String cancelPkgForTitle(String title) {
    return 'Za: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Na područje predložaka';

  @override
  String get cancelPkgIntro =>
      'Aplikacija ništa ne šalje. Paket samo dokumentira tvoje vlastito slanje otkaza — nacrt, način slanja, datum i broj pošiljke na jednom mjestu.';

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
    return 'Broj pošiljke: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Paketi otkaza nisu se mogli učitati';

  @override
  String get cancelPkgNewTemplateAction =>
      'Izradi novi otkaz u području predložaka';

  @override
  String get cancelPkgNoDraft =>
      'Još nema nacrta otkaza. Prvo izradi otkaz u području predložaka — paket se može izraditi i bez nacrta i povezati kasnije.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikacija ne šalje otkaz — paket samo dokumentira tvoje vlastito slanje.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (drugi predložak)';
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
  String get cancelPkgSentViaNone => 'Još nije poslano';

  @override
  String get cancelPkgSentViaPersonal => 'Osobno predano';

  @override
  String get cancelPkgSentViaPortal => 'Mrežni portal';

  @override
  String get cancelPkgSentViaPost => 'Pošta';

  @override
  String get cancelPkgStatusAcknowledged => 'Potvrđeno';

  @override
  String get cancelPkgStatusCancelled => 'Prekinuto';

  @override
  String get cancelPkgStatusDraft => 'Nacrt';

  @override
  String get cancelPkgStatusSent => 'Poslano';

  @override
  String get cancelPkgTemplateLabel => 'Otkaz (nacrt predloška)';

  @override
  String get cancelPkgTitle => 'Paket otkaza';

  @override
  String get cancelPkgTrackingLabel =>
      'Broj pošiljke (slobodni tekst, neobvezno)';

  @override
  String get cancelPkgWithoutDraft => 'Bez nacrta';

  @override
  String get checklistAddTask => 'Zadatak';

  @override
  String get checklistCategoryAdmin => 'Upravna tijela i prijava';

  @override
  String get checklistCategoryContracts => 'Ugovori';

  @override
  String get checklistCategoryFinance => 'Financije';

  @override
  String get checklistCategoryHome => 'Stan i pakiranje';

  @override
  String get checklistCategoryOther => 'Ostalo';

  @override
  String get checklistCustomTaskTitle => 'Vlastiti zadatak';

  @override
  String get checklistDisclaimer =>
      'Rokovi (npr. prijava prebivališta) uobičajene su orijentacijske vrijednosti i razlikuju se ovisno o općini — provjeri lokalno. Nije pravni savjet.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · dospijeva $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nema zadataka.';

  @override
  String get checklistFieldCategory => 'Kategorija';

  @override
  String get checklistFieldDescription => 'Opis';

  @override
  String get checklistFieldOffsetHelper =>
      'npr. -14 = 14 dana prije, 7 = poslije';

  @override
  String get checklistFieldOffsetLabel => 'Dani u odnosu na dan selidbe';

  @override
  String get checklistFieldTitle => 'Naslov *';

  @override
  String get checklistNoMovingDay =>
      'Dan selidbe nije određen — rokovi se prikazuju bez datuma. Unesi dan selidbe u selidbi.';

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
  String get checklistTitle => 'Popis za provjeru';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Pogreška';

  @override
  String get commonGenericError => 'Nažalost, nije uspjelo. Pokušaj ponovno.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation nije uspjelo.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation nije uspjelo: $detail';
  }

  @override
  String get commonRetry => 'Pokušaj ponovno';

  @override
  String get commonShowFullText => 'Prikaži cijeli tekst';

  @override
  String get commonShowLess => 'Prikaži manje';

  @override
  String commonSomethingWrong(String error) {
    return 'Nešto je pošlo po zlu.\n$error';
  }

  @override
  String get composeAddPage => 'Dodaj stranicu';

  @override
  String get composeCreateAndSave => 'Izradi PDF i spremi u trezor';

  @override
  String get composeCreateFailed => 'Izrada nije uspjela';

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
    return 'PDF izrađen i spremljen u trezor ($_temp0, SHA-256: $hash). Može se otvoriti putem popisa dokumenata u pregledniku.';
  }

  @override
  String get composeDeleteElement => 'Izbriši element';

  @override
  String get composeDeletePage => 'Izbriši stranicu';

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
      other: '$countString elementima',
      few: '$countString elementima',
      one: '1 elementom',
    );
    return 'Stranica $pageString s $_temp0 uklonit će se iz kompozicije.';
  }

  @override
  String get composeDeletePageTitle => 'Izbrisati stranicu?';

  @override
  String get composeEditText => 'Uredi tekst';

  @override
  String get composeElementsHeading =>
      'Elementi stranice (redoslijed crtanja):';

  @override
  String get composeEnterTitle => 'Unesi naslov.';

  @override
  String get composeExportExtra => 'Izrađeni PDF dodatno izvezi';

  @override
  String get composeExportExtraSaved => 'PDF dodatno spremljen.';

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
    return 'ispunjava otprilike $_temp0 ovog formata pri ovoj veličini fonta';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Uvijek se izvozi cijeli tekst.';

  @override
  String get composeFullTextNote =>
      'Uvijek se preuzima i izvozi cijeli tekst — polje pri dugom tekstu prikazuje samo isječak.';

  @override
  String get composeLandscape => 'Položeno';

  @override
  String get composeMoveUpDraw => 'Gore (crtaj iznad)';

  @override
  String get composeNewPdf => 'Novi PDF';

  @override
  String get composeNoElements => 'Još nema elemenata — dodaj gore.';

  @override
  String get composeOverflowWarning =>
      'Upozorenje: blok teksta prelazi donji rub stranice. Izvoz ga crta kako je unesen — provjeri položaj ili veličinu.';

  @override
  String get composePageBack => 'Stranica unatrag';

  @override
  String get composePageForward => 'Stranica unaprijed';

  @override
  String get composePortrait => 'Uspravno';

  @override
  String get composeRedo => 'Ponovi';

  @override
  String get composeTextBlock => 'Blok teksta';

  @override
  String get composeTextMultilineLabel => 'Tekst (moguće više redaka)';

  @override
  String composeTextPreview(String preview) {
    return 'Tekst: $preview';
  }

  @override
  String get composeTitleInVault => 'Naslov u trezoru';

  @override
  String get composeToggleVisibility =>
      'Prikaži/sakrij (sakriveni se elementi ne izvoze)';

  @override
  String get composeUndo => 'Poništi';

  @override
  String get composeWrapNote =>
      'Tekst se u bloku prelomljuje. Obvezujući je prijelom PDF fonta pri izvozu — pregled može minimalno odstupati.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString prelomljenih redaka',
      few: '$countString prelomljena retka',
      one: '1 prelomljeni redak',
    );
    return 'otprilike $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Unesi trošak';

  @override
  String get costsAddItem => 'Dodaj stavku';

  @override
  String get costsAddLabel => 'Troškovi';

  @override
  String costsBudget(String amount) {
    return 'Proračun: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Proračun premašen za $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (razlika: B − A)';
  }

  @override
  String get costsCompareLoading => 'Učitava se usporedba …';

  @override
  String get costsCompareTitle => 'Usporedi scenarije';

  @override
  String get costsCreate => 'Izradi';

  @override
  String get costsCreateScenario => 'Izradi scenarij';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Unos „$title“ će se izbrisati.';
  }

  @override
  String get costsDeleteEntryTitle => 'Izbrisati unos?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scenarij „$name“ izbrisat će se sa svim stavkama.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Izbrisati scenarij?';

  @override
  String get costsDeleteScenarioTooltip => 'Izbriši scenarij';

  @override
  String get costsEmpty =>
      'Još nisu zabilježeni troškovi. Ovdje unesi troškove selidbe — s fotografijom računa, ako postoji.';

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
  String get costsInvalidAmount => 'Unesi valjani iznos.';

  @override
  String get costsItemDeleteTooltip => 'Izbriši stavku';

  @override
  String get costsItemsError => 'Stavke se ne mogu učitati.';

  @override
  String get costsLoading => 'Učitava se …';

  @override
  String get costsNoBudget =>
      'Proračun nije postavljen — unesi proračun u selidbi kako bi vidio traku napretka.';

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
  String get costsScenarioA => 'Scenarij A';

  @override
  String get costsScenarioAlternative => 'Alternativni scenarij';

  @override
  String get costsScenarioB => 'Scenarij B';

  @override
  String get costsScenarioEstimate => 'Troškovnik';

  @override
  String get costsScenarioInvoice => 'Račun';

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
      one: '1 scenarij',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Usporedi troškovnik, račun i alternative';

  @override
  String get costsScenariosTitle => 'Scenariji troškova';

  @override
  String get costsSumLabel => 'Zbroj';

  @override
  String get costsTitle => 'Troškovi i proračun';

  @override
  String costsTotalExpenses(String amount) {
    return 'Ukupni troškovi: $amount';
  }

  @override
  String get costsTotalLabel => 'Ukupno';

  @override
  String get customRemindersBody =>
      'Lokalne obavijesti prije dana otkaza ili kraja ugovora. Prazno = nema vlastitih podsjetnika.';

  @override
  String get customRemindersEmpty => 'Nema vlastitih podsjetnika.';

  @override
  String get customRemindersTitle => 'Vlastiti podsjetnici';

  @override
  String get dashboardActiveMove => 'Aktivna selidba';

  @override
  String get dashboardBackupOld =>
      'Posljednja sigurnosna kopija starija je od 30 dana';

  @override
  String get dashboardBackupWarning =>
      'Bez sigurnosne kopije tvoji su podaci izgubljeni ako izgubiš uređaj. Izradi šifriranu .utvault sigurnosnu kopiju.';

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

    return 'Popis za provjeru: dovršeno $doneString od $totalString';
  }

  @override
  String get dashboardLastHandover => 'Posljednja primopredaja';

  @override
  String dashboardMovingDay(String date) {
    return 'Dan selidbe: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Sljedeći rokovi';

  @override
  String get dashboardNoActiveMove => 'Nema aktivne selidbe';

  @override
  String get dashboardNoActiveMoveHint =>
      'Izradi selidbu kako bi mogao koristiti kutije i popis za provjeru.';

  @override
  String get dashboardNoBackupYet => 'Sigurnosna kopija još nije izrađena';

  @override
  String get dashboardNoDeadlines => 'Nema rokova.';

  @override
  String get dashboardNoHandover => 'Još nema primopredaje';

  @override
  String get dashboardSignedSuffix => ' · potpisano';

  @override
  String get dashboardTagline => 'Sve na ovom uređaju — bez računa, bez mreže.';

  @override
  String get dashboardVaultCardText =>
      'Dokumente, pretplate s procjenom troškova i karticu za hitne slučajeve pronaći ćeš u kartici Trezor.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'dospijeva za $daysString dana';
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
      other: 'Rok je prošao (prije $daysString dana)',
      few: 'Rok je prošao (prije $daysString dana)',
      one: 'Rok je prošao (prije 1 dan)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'dospijeva danas';

  @override
  String get deadlineTomorrow => 'dospijeva sutra';

  @override
  String get defectsFirstRecorded => 'prvi put zabilježeno';

  @override
  String get defectsHeader => 'Nedostaci tijekom vremena';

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
      other: '$countString zabilješki',
      few: '$countString zabilješke',
      one: '1 zabilješka',
    );
    return '$_temp0, prvi put $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografija $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stanje prostorije: $condition · Ozbiljnost: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stanja prostorija tijekom vremena';

  @override
  String get defectsSeverityMajor => 'znatno';

  @override
  String get defectsSeverityMinor => 'malo';

  @override
  String get defectsTimelineEmpty =>
      'Nema nedostataka u primopredajama ovog stana.';

  @override
  String get defectsTimelineTitle => 'Vremenska crta nedostataka';

  @override
  String get delete => 'Izbriši';

  @override
  String get depositAdd => 'Jamčevina';

  @override
  String get depositAmountLabel => 'Iznos jamčevine *';

  @override
  String get depositCreateTitle => 'Izradi jamčevinu';

  @override
  String get depositDeadlineKindReturn => 'Povrat jamčevine';

  @override
  String get depositDeadlineKindUtilities => 'Obračun dodatnih troškova';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Rokovi uneseni ovdje potječu od tebe. Aplikacija samo podsjeća na njih — ne provjerava pravno stanje i ne pruža pravne savjete.';

  @override
  String get depositDeadlinesOwnTitle => 'Rokovi su vlastiti podaci';

  @override
  String depositDeleteMessage(String amount) {
    return 'Unos jamčevine od $amount izbrisat će se sa svojim poveznicama na dokumente. Sami povezani dokumenti ostat će u trezoru.';
  }

  @override
  String get depositDeleteTitle => 'Izbrisati jamčevinu?';

  @override
  String get depositDeleted => 'Jamčevina izbrisana.';

  @override
  String get depositEditTitle => 'Uredi jamčevinu';

  @override
  String get depositEmpty =>
      'Još nije zabilježena jamčevina.\nUnesi iznos, status plaćanja i svoje rokove — aplikacija će te podsjetiti.';

  @override
  String depositHandoverLine(String address) {
    return 'Primopredaja: $address';
  }

  @override
  String get depositHint =>
      'Napomena: rokovi su tvoji vlastiti podaci. Aplikacija samo podsjeća na njih i ne pruža pravne savjete.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Povezani dokumenti: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Povezani dokumenti iz trezora';

  @override
  String get depositMemoTitle => 'Bilješka o jamčevini';

  @override
  String get depositNextDeadline => 'Sljedeći rok';

  @override
  String get depositNoVaultDocs =>
      'Nema dokumenata u trezoru. Prvo u trezoru izradi npr. potvrdu o jamčevini.';

  @override
  String get depositNotSet => 'nije postavljeno';

  @override
  String get depositNotesLabel => 'Bilješke';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'u zakašnjenju već $daysString dana',
      few: 'u zakašnjenju već $daysString dana',
      one: 'u zakašnjenju već 1 dan',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Plaćeni iznos (neobvezno)';

  @override
  String depositPaymentLine(String status) {
    return 'Plaćanje: $status';
  }

  @override
  String get depositPaymentOpen => 'otvoreno';

  @override
  String get depositPaymentPaid => 'plaćeno u cijelosti';

  @override
  String get depositPaymentPartial => 'djelomično plaćeno';

  @override
  String get depositPaymentStatusLabel => 'Status plaćanja';

  @override
  String get depositRemoveDeadline => 'Ukloni rok';

  @override
  String get depositReturnDueLabel => 'Rok povrata (vlastiti podatak)';

  @override
  String depositReturnDueLine(String date) {
    return 'Povrat do: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Povrat: $status';
  }

  @override
  String get depositReturnOpen => 'otvoreno';

  @override
  String get depositReturnPartial => 'djelomično vraćeno';

  @override
  String get depositReturnReturned => 'vraćeno u cijelosti';

  @override
  String get depositReturnStatusLabel => 'Status povrata';

  @override
  String get depositReturnWithheld => 'zadržano';

  @override
  String get depositReturnedAmountLabel => 'Vraćeni iznos (neobvezno)';

  @override
  String get depositSaved => 'Jamčevina spremljena.';

  @override
  String depositTileTitle(String amount) {
    return 'Jamčevina: $amount';
  }

  @override
  String get depositTitle => 'Trezor jamčevine';

  @override
  String get depositUtilitiesDueLabel =>
      'Rok obračuna dodatnih troškova (vlastiti podatak)';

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
      other: '$countString redaka',
      few: '$countString retka',
      one: '1 redak',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'odabrano';

  @override
  String get diffValueYes => 'Da';

  @override
  String get docAddTitle => 'Dodaj dokument';

  @override
  String get docAddedLabel => 'Dodano';

  @override
  String get docCategory => 'Kategorija';

  @override
  String get docContractEndLabel => 'Kraj ugovora / datum isteka';

  @override
  String docDeleteMessage(String title) {
    return 'Dokument „$title“ i njegova datoteka izbrisat će se iz trezora.';
  }

  @override
  String get docDeleteTitle => 'Izbrisati dokument?';

  @override
  String get docDocxSaved => 'Dokument spremljen.';

  @override
  String get docDocxTextLevelText =>
      'Izmijenjeni tekst preuzima oblikovanje prvog odjeljka odlomka (Run). Tablice i slike ostaju nepromijenjene, ali se ne mogu uređivati. Prije spremanja aplikacija provjerava rezultat ponovnim čitanjem.';

  @override
  String get docDocxTextLevelTitle => 'Tekstni sloj Word dokumenta';

  @override
  String get docDocxViewSubtitle =>
      'Prikazani su odlomci dokumenta. Putem „Uredi tekst“ (ikona olovke gore) mogu se mijenjati tekstovi odlomaka; tablice i slike ostaju nepromijenjene, ali se ne mogu uređivati.';

  @override
  String get docDocxViewTitle => 'Tekstni prikaz Word dokumenta';

  @override
  String get docEditImage => 'Uredi sliku';

  @override
  String get docEditInEditorTooltip => 'Uredi u uređivaču';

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
      'Prazan odlomak — ovdje se može umetnuti tekst';

  @override
  String get docExportAsDocx => 'Izvezi kao DOCX';

  @override
  String get docExportAsMarkdown => 'Izvezi kao Markdown';

  @override
  String get docExportAsPdf => 'Izvezi kao PDF';

  @override
  String get docExportCancelled => 'Izvoz prekinut.';

  @override
  String get docExportOperation => 'Izvoz';

  @override
  String docExportSaved(String fileName) {
    return 'Izvoz spremljen: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Izvoz se dijeli: $fileName';
  }

  @override
  String get docExportTooltip => 'Izvezi';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Datoteka se nije mogla učitati';

  @override
  String get docFileReplaced => 'Datoteka zamijenjena';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Datoteka zamijenjena: $size';
  }

  @override
  String get docFileSaved => 'Datoteka spremljena.';

  @override
  String get docGuaranteeHint =>
      'Napomena: datum jamstva tvoj je vlastiti podatak/procjena. Aplikacija ne poznaje pravno stanje tvog pojedinačnog slučaja — ovo nije pravni savjet ni provjereni rok.';

  @override
  String get docGuaranteeUntilLabel => 'Jamstvo završava (vlastiti podatak)';

  @override
  String get docImageCannotShow => 'Slika se ne može prikazati';

  @override
  String get docImageFallbackTitle => 'Slika';

  @override
  String get docImageMissing => 'Slika nedostaje u mapi aplikacije';

  @override
  String get docImageNotLoaded =>
      'Ova se slika ne učitava (nema mrežnih slika u aplikaciji).';

  @override
  String get docImportAnyFile =>
      'Uvezi bilo koju datoteku (samo spremanje/dijeljenje)';

  @override
  String get docImportFileLabel => 'Uvezi datoteku (PDF/slika/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Datoteka nije valjana UTF-8 tekstna datoteka i ne može se uređivati.';

  @override
  String get docInvalidUtf8View =>
      'Datoteka nije valjana UTF-8 tekstna datoteka i ne može se prikazati.';

  @override
  String get docLinkCreateAction => 'Poveži';

  @override
  String get docLinkCreateTitle => 'Izradi poveznicu';

  @override
  String get docLinkDeleteMessage =>
      'Poveznica će se ukloniti. Sami dokumenti ostaju u trezoru.';

  @override
  String get docLinkDeleteTitle => 'Izbrisati poveznicu?';

  @override
  String get docLinkDeleteTooltip => 'Izbriši poveznicu';

  @override
  String get docLinkDeletedDocument => 'Izbrisani dokument';

  @override
  String get docLinkFab => 'Poveznica';

  @override
  String get docLinkKindLabel => 'Vrsta';

  @override
  String get docLinkLabelHint => 'npr. Dodatak br. 2';

  @override
  String get docLinkLabelOptional => 'Oznaka (neobvezno)';

  @override
  String get docLinkLoadFailed => 'Poveznice se nisu mogle učitati';

  @override
  String get docLinkNoSecondDocument =>
      'U trezoru još nema drugog dokumenta s kojim bi se ovaj dokument mogao povezati.';

  @override
  String get docLinkRelationCancellation => 'Otkaz';

  @override
  String get docLinkRelationInvoice => 'Račun';

  @override
  String get docLinkRelationRelated => 'Druga povezanost';

  @override
  String get docLinkRelationSupplement => 'Dodatak / dopuna';

  @override
  String get docLinkTargetLabel => 'Upućuje na dokument';

  @override
  String get docLinksEmpty =>
      'Još nema poveznica.\nPoveži ovaj dokument npr. s njegovim dodatkom, pripadajućim otkazom ili računom.';

  @override
  String get docLinksIncoming => 'Na njega upućuje';

  @override
  String get docLinksIntro =>
      'Obiteljsko stablo pokazuje koji dokumenti pripadaju zajedno — npr. ugovor, dodatak, otkaz i račun.';

  @override
  String get docLinksNotOpened =>
      'Poveznice se ne otvaraju — aplikacija radi potpuno izvanmrežno.';

  @override
  String get docLinksOutgoing => 'Upućuje na';

  @override
  String get docLinksTitle => 'Obiteljsko stablo ugovora';

  @override
  String get docLinksTooltip => 'Obiteljsko stablo ugovora (poveznice)';

  @override
  String get docLoadFailed => 'Dokument se nije mogao učitati';

  @override
  String get docMimeTypeLabel => 'Vrsta datoteke';

  @override
  String get docModifiedLabel => 'Zadnje izmijenjeno';

  @override
  String get docNextPage => 'Sljedeća stranica';

  @override
  String get docNoChanges => 'Nema izmjena.';

  @override
  String get docNoPreviewSubtitle =>
      'Datoteka je spremljena u trezoru (s hash vrijednošću i veličinom) i može se podijeliti ili otvoriti u drugoj aplikaciji putem izbornika za dijeljenje.';

  @override
  String get docNoPreviewTitle => 'Za ovu vrstu datoteke nema pregleda';

  @override
  String get docNotFound => 'Dokument nije pronađen.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Otkaz najkasnije: $deadline (kraj ugovora: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Prije kraja ugovora, u odabranoj jedinici.';

  @override
  String get docNoticePeriodLabel => 'Otkazni rok';

  @override
  String get docOcrHelper =>
      'Ovdje umetni tekst iz dokumenta kako bi ga pretraživanje cijelog teksta moglo pronaći. Automatsko prepoznavanje teksta (OCR) slijedi u kasnijoj verziji — treba mu priloženi model jer aplikacija za takve funkcije ne koristi internet.';

  @override
  String get docOcrLabel => 'Prepoznati tekst (neobvezno)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Otvori u uređivaču obogaćenog teksta';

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
  String get docPageRenderFailed => 'Stranica se nije mogla prikazati';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Odlomak $indexString';
  }

  @override
  String get docPrevPage => 'Prethodna stranica';

  @override
  String get docPreview => 'Pregled';

  @override
  String get docRawText => 'Sirovi tekst';

  @override
  String get docReminderActivate => 'Aktiviraj podsjetnik';

  @override
  String get docReminderSubtitle =>
      'Lokalna obavijest prije roka (zadano 14 i 3 dana prije, promjenjivo u postavkama). S istim vremenima unaprijed vrijedi i za datum jamstva.';

  @override
  String get docRichReadError =>
      'Dokument obogaćenog teksta nije se mogao pročitati.';

  @override
  String get docShareOpenOtherApp => 'Podijeli / otvori u drugoj aplikaciji';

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
      'Otkazani i arhivirani dokumenti više ne pokreću podsjetnike.';

  @override
  String get docTableAddColumn => 'Stupac';

  @override
  String get docTableAddRow => 'Redak';

  @override
  String get docTableApply => 'Primijeni';

  @override
  String get docTableCellHint => 'Ćelija';

  @override
  String get docTableEditTitle => 'Uredi tablicu';

  @override
  String get docTableFirstRowHeader => 'Prvi redak je zaglavlje';

  @override
  String get docTableHeaderHint => 'Zaglavlje';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni stupac $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ukloni redak $indexString';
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
  String get docWarrantyUntilLabel => 'Jamstvo završava';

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
    return '$_temp0 · Uvijek se preuzima i izvozi cijeli tekst.';
  }

  @override
  String get editorConvertNote =>
      'Tekst se preuzima u cijelosti i sprema kao novi dokument obogaćenog teksta — izvornik ostaje nepromijenjen.';

  @override
  String get editorDiscard => 'Odbaci';

  @override
  String get editorDiscardBody => 'Dokument je izmijenjen, ali nije spremljen.';

  @override
  String get editorDiscardTitle => 'Odbaciti izmjene?';

  @override
  String get editorEditDocument => 'Uredi dokument';

  @override
  String get editorEditTable => 'Uredi tablicu';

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
    return 'Izvoz spremljen: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Izvoz se dijeli: $fileName';
  }

  @override
  String get editorExportTooltip => 'Izvezi';

  @override
  String get editorFontHuge => 'Vrlo veliko';

  @override
  String get editorFontLarge => 'Veliko';

  @override
  String get editorFontMonospace => 'Fiksna širina';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Malo';

  @override
  String get editorImageMissing => 'Slika nedostaje u mapi aplikacije';

  @override
  String get editorImageNotDisplayable => 'Slika se ne može prikazati';

  @override
  String get editorImageUnreadable => 'Slika se nije mogla pročitati';

  @override
  String get editorInsertImage => 'Umetni sliku';

  @override
  String get editorInsertTable => 'Umetni tablicu';

  @override
  String get editorKeepEditing => 'Nastavi uređivati';

  @override
  String get editorLinksOffline =>
      'Poveznice se ne otvaraju — aplikacija radi potpuno izvanmrežno.';

  @override
  String get editorLoadFailed => 'Dokument se nije mogao učitati';

  @override
  String get editorNewDocument => 'Novi dokument';

  @override
  String get editorNotRichText =>
      'Ovaj dokument nije dokument obogaćenog teksta ili je izbrisan.';

  @override
  String get editorNotUtf8 =>
      'Datoteka nije valjana UTF-8 tekstna datoteka i ne može se pretvoriti.';

  @override
  String get editorOpenInEditor => 'Otvori u uređivaču';

  @override
  String get editorPlaceholder => 'Piši tekst …';

  @override
  String get editorSaved => 'Dokument spremljen.';

  @override
  String get editorSaving => 'Spremanje …';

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

    return 'Tablica $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tablica se nije mogla pročitati';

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
      'Stvara smanjenu karticu za dijeljenje koja sadrži samo ime i dva kontakta za hitne slučajeve — bez krvne grupe, lijekova i podataka o osiguranju.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Izvoz: samo kontakti za hitne slučajeve';

  @override
  String get emergencyInsuranceLabel => 'Zdravstveno osiguranje';

  @override
  String get emergencyMedicationsLabel => 'Lijekovi';

  @override
  String get emergencyNameLabel => 'Ime';

  @override
  String get emergencyNotesLabel => 'Dodatne napomene';

  @override
  String get emergencyPdfPreviewTab => 'Pregled PDF-a';

  @override
  String get emergencyPolicyNumberLabel => 'Broj osiguranika';

  @override
  String get emergencySaved => 'Kartica za hitne slučajeve spremljena.';

  @override
  String get emergencySensitiveText =>
      'Kartica za hitne slučajeve sadrži zdravstvene podatke. Ostaje na uređaju — PDF dijeli samo svjesno s osobama od povjerenja.';

  @override
  String get emergencySensitiveTitle => 'Osjetljivi podaci';

  @override
  String get emergencyShareContactsOnly =>
      'Podijeli samo kontakte za hitne slučajeve kao PDF';

  @override
  String get emergencySharePdfTooltip => 'Podijeli PDF';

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

    return 'Sigurnosna kopija potječe iz novije verzije aplikacije (shema $backupVersionString, podržano: $supportedVersionString). Prvo ažuriraj aplikaciju.';
  }

  @override
  String get errCropEmpty => 'Područje izrezivanja je prazno.';

  @override
  String get errDocxInvalidZip => 'Datoteka nije valjani DOCX (ZIP oštećen).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Datoteka nije valjani DOCX (nedostaje $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Odlomak $indexString ne postoji ($totalString odlomaka).';
  }

  @override
  String get errDocxUnreadable => 'DOCX dokument nije se mogao pročitati.';

  @override
  String get errDocxValidationCountChanged =>
      'Validacija nije uspjela: broj odlomaka se promijenio.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validacija nije uspjela: odlomak $indexString nije ispravno zapisan.';
  }

  @override
  String get errElementOutsidePage => 'Element se nalazi izvan stranice.';

  @override
  String get errElementSizeInvalid => 'Element nema valjanu veličinu.';

  @override
  String get errFontSizePositive => 'Veličina fonta mora biti veća od 0.';

  @override
  String get errHandoverNotSigned => 'Ova primopredaja nije potpisana.';

  @override
  String get errImageAspectInvalid => 'Omjer stranica slike nije valjan.';

  @override
  String get errImageUnreadable =>
      'Slika se nije mogla pročitati (nepoznat ili oštećen format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Provjera integriteta nije uspjela: $countString fotografija ne podudara se sa spremljenom hash vrijednošću. Zapisnik se neće potpisati.';
  }

  @override
  String get errLinkCycle =>
      'Ova bi poveznica stvorila krug u obiteljskom stablu ugovora i stoga se odbija.';

  @override
  String get errLinkDocumentsMissing =>
      'Oba dokumenta poveznice moraju postojati u trezoru.';

  @override
  String get errLinkDuplicate => 'Ova poveznica već postoji.';

  @override
  String get errLinkSelfReference =>
      'Dokument ne može upućivati na samoga sebe.';

  @override
  String get errLinkUnknownRelation => 'Nepoznata vrsta poveznice.';

  @override
  String get errMergeMinTwo => 'Za spajanje su potrebna najmanje 2 PDF-a.';

  @override
  String get errNoPagesToMerge => 'Nema stranica za spajanje.';

  @override
  String get errNoRedactAreas => 'Nisu navedena područja za zacrnjivanje.';

  @override
  String get errPageSizeInvalid => 'Veličina stranice nije valjana.';

  @override
  String get errPasswordTooShort => 'Lozinka mora imati najmanje 10 znakova.';

  @override
  String get errSelectArea => 'Odaberi barem jedno područje.';

  @override
  String get errSelectObjects => 'Odaberi barem jedan objekt.';

  @override
  String get errSignatureNameRequired => 'Unesi ime za potpis.';

  @override
  String get errVaultAuth => 'Pogrešna lozinka ili oštećena datoteka.';

  @override
  String get errVaultChecksumMismatch =>
      'Kontrolni zbroj sadržaja sigurnosne kopije ne podudara se.';

  @override
  String get errVaultContentDamaged => 'Sadržaj sigurnosne kopije je oštećen.';

  @override
  String get errVaultFileTooShort =>
      'Datoteka je prekratka za .utvault sigurnosnu kopiju.';

  @override
  String get errVaultHeaderDamaged =>
      'Zaglavlje sigurnosne kopije je oštećeno.';

  @override
  String get errVaultInvalidFile => 'Nije valjana .utvault datoteka.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Nepoznata verzija formata $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Nepoznati KDF postupak: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karijera i prijava za posao';

  @override
  String get galleryAreaHousing => 'Stanovanje i primopredaja';

  @override
  String get galleryAreaLegal => 'Pravo i punomoći';

  @override
  String get galleryAreaMoney => 'Novac i poslovanje';

  @override
  String get galleryAreaMoving => 'Selidba';

  @override
  String get galleryAreaOther => 'Ostalo';

  @override
  String get galleryAreaPrivate => 'Privatno i proslave';

  @override
  String get galleryAreaTerminations => 'Otkazi';

  @override
  String get galleryAreaWork => 'Posao i organizacija';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ će se izbrisati. PDF koji je već spremljen u trezoru ondje ostaje sačuvan.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Izbrisati dokument?';

  @override
  String get galleryDeleteDocumentTooltip => 'Izbriši dokument';

  @override
  String get galleryDeleteDraftTitle => 'Izbrisati nacrt?';

  @override
  String get galleryDeleteDraftTooltip => 'Izbriši nacrt';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ će se ukloniti. Spremljeni nacrti ostaju sačuvani, ali se bez paketa više ne mogu otvoriti.';
  }

  @override
  String get galleryDeletePackageTitle => 'Izbrisati paket?';

  @override
  String get galleryDeletePackageTooltip => 'Izbriši uvezeni paket';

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
  String get galleryDocumentDeleted => 'Dokument izbrisan.';

  @override
  String get galleryHtmlTemplate => 'HTML predložak';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF u trezoru';

  @override
  String get galleryImportRejected => 'Uvoz odbijen';

  @override
  String galleryImportSuccess(String title) {
    return 'Predložak „$title“ uvezen i provjeren.';
  }

  @override
  String get galleryImportZip => 'Uvezi vlastiti paket predložaka (ZIP)';

  @override
  String get galleryImportedPackage => 'Uvezeni paket';

  @override
  String get galleryInVaultSuffix => ' · spremljeno u trezoru';

  @override
  String get galleryIntro =>
      'Prvo odaberi dizajn, zatim ispuni obrazac — tekst se nakon toga može slobodno uređivati. Sve ostaje izvanmrežno na ovom uređaju. Unosi s HTML oznakom predlošci su lokalnog HTML pogona (obrazac, izravno uređivanje i crno-bijeli način ispisa).';

  @override
  String get galleryLoadError => 'Pogreška pri učitavanju';

  @override
  String get galleryLoadFailed => 'Predlošci se nisu mogli učitati';

  @override
  String get galleryMyDocuments => 'Moji dokumenti';

  @override
  String get galleryMyHtmlDrafts => 'Moji HTML nacrti';

  @override
  String get galleryNoDocuments =>
      'Još nema dokumenata. Odaberi predložak gore kako bi izradio prvi.';

  @override
  String get galleryTitle => 'Predlošci i dizajni';

  @override
  String get handoverAddressLabel => 'Adresa stana *';

  @override
  String get handoverAddressRequired => 'Unesi adresu';

  @override
  String get handoverClose => 'Zatvori';

  @override
  String get handoverCompareBanner =>
      'Izvješće uspoređuje prostorije i nedostatke useljenja s ovim iseljenjem i obračunava troškove popravka novih nedostataka prema jamčevini (knjiga, područje Jamčevina).';

  @override
  String get handoverCompareFailed => 'Usporedba nije uspjela';

  @override
  String get handoverCompareNoMoveIn =>
      'Za ovu primopredaju iseljenja nije pronađena primopredaja useljenja (ista selidba ili ista adresa). Prvo zabilježi primopredaju useljenja.';

  @override
  String get handoverCompareSubtitle =>
      'Usporedi useljenje i iseljenje, obračunaj troškove popravka prema jamčevini (PDF)';

  @override
  String get handoverCompareTitle => 'Usporedba i jamčevina';

  @override
  String get handoverDateLabel => 'Datum primopredaje';

  @override
  String handoverDeleteMessage(String address) {
    return 'Primopredaja „$address“ trajno će se izbrisati sa svim prostorijama, nedostacima, fotografijama, stanjima brojila i ključevima. To se ne može poništiti.';
  }

  @override
  String get handoverDeleteTitle => 'Izbrisati primopredaju?';

  @override
  String get handoverDepositSubtitle =>
      'Iznos, status plaćanja/povrata, vlastiti rokovi i povezani dokumenti';

  @override
  String get handoverDeviationsText =>
      'Ove se komponente više ne podudaraju sa stanjem pri potpisivanju. Dodirni komponentu kako bi skočio na to mjesto:';

  @override
  String get handoverDeviationsTitle => 'Pronađeno odstupanje';

  @override
  String get handoverEditTitle => 'Uredi primopredaju';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nIzmjene su moguće samo kao nova verzija.';
  }

  @override
  String get handoverKeysSubtitle => 'Vrsta, broj, oznaka, predano da/ne';

  @override
  String get handoverLandlordLabel => 'Najmodavac';

  @override
  String get handoverLandlordSubtitle =>
      'Jednostrana potvrda za prijavu prebivališta u upravnom tijelu, unaprijed ispunjena iz podataka zapisnika (PDF)';

  @override
  String get handoverLandlordTitle => 'Potvrda najmodavca o prebivalištu';

  @override
  String get handoverLedgerSubtitle =>
      'Lokalna knjiga — bez računa, IBAN nije potreban';

  @override
  String get handoverLedgerTitle => 'Jamčevina i najamnina';

  @override
  String get handoverListEmpty =>
      'Još nema primopredaje.\nIzradi svoju prvu primopredaju — prostorije, brojila i ključevi bilježe se korak po korak.';

  @override
  String get handoverListTitle => 'Primopredaje';

  @override
  String get handoverLockedText =>
      'Ova se primopredaja više ne može mijenjati. Za ispravke izradi novu verziju.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Očitanja po brojilu kroz sve primopredaje, s razlikama u potrošnji i krivuljom';

  @override
  String get handoverMetersSubtitle =>
      'Struja, plin, voda, grijanje — s provjerom uvjerljivosti';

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
      'Kopira sav sadržaj u novu, uređivu primopredaju; stara verzija ostaje nepromijenjena.';

  @override
  String get handoverNewVersionTitle => 'Izradi novu verziju';

  @override
  String get handoverNoAddress => '(bez adrese)';

  @override
  String get handoverNoHandoverYet => 'Još nema primopredaje.';

  @override
  String get handoverNoPreset =>
      'Nema unaprijed postavljenog skupa — standardne prostorije';

  @override
  String get handoverNotFound => 'Primopredaja nije pronađena.';

  @override
  String get handoverNotesLabel => 'Napomene';

  @override
  String get handoverOpenHtmlTemplate =>
      'Otvori kao HTML predložak (s crno-bijelim izvozom)';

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
          'Pozor: $countString fotografija ne podudara se sa spremljenom hash vrijednošću ili nedostaje.',
      few:
          'Pozor: $countString fotografije ne podudaraju se sa spremljenom hash vrijednošću ili nedostaju.',
      one:
          'Pozor: 1 fotografija ne podudara se sa spremljenom hash vrijednošću ili nedostaje.',
    );
    return '$_temp0 Zapisnik se stoga ne može smatrati nepromijenjenim.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ova je primopredaja potpisana i zaključana. Predložak stvara novi dokument; izvornik ostaje nepromijenjen.';

  @override
  String get handoverPdfRecheck => 'Provjeri ponovno';

  @override
  String get handoverPdfSubtitle =>
      'Izradi, provjeri i podijeli (s lancem hash vrijednosti)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Zapisnik o primopredaji – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF zapisnika';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ova primopredaja još nije potpisana. PDF prikazuje „nije potpisano“ i nema lanca hash vrijednosti.';

  @override
  String get handoverPresetAdd => 'Unaprijed postavljeni skup';

  @override
  String get handoverPresetChooseHandover => 'Odaberi primopredaju';

  @override
  String get handoverPresetCreate => 'Izradi';

  @override
  String get handoverPresetCreateTitle => 'Izradi unaprijed postavljeni skup';

  @override
  String handoverPresetCreated(String name) {
    return 'Unaprijed postavljeni skup „$name“ izrađen.';
  }

  @override
  String get handoverPresetDefaultName => 'Unaprijed postavljeni skup';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Unaprijed postavljeni skup „$name“ će se izbrisati. Već izrađene primopredaje ostaju nepromijenjene.';
  }

  @override
  String get handoverPresetDeleteTitle =>
      'Izbrisati unaprijed postavljeni skup?';

  @override
  String get handoverPresetEditTitle => 'Uredi unaprijed postavljeni skup';

  @override
  String get handoverPresetFromHandover => 'Izradi iz primopredaje';

  @override
  String get handoverPresetFromSubtitle =>
      'Preuzmi prostorije i brojila primopredaje';

  @override
  String get handoverPresetHelper =>
      'Unaprijed ispunjava prostorije i brojila nove primopredaje';

  @override
  String get handoverPresetLabel =>
      'Unaprijed postavljeni skup stana (neobvezno)';

  @override
  String get handoverPresetManual => 'Izradi ručno';

  @override
  String get handoverPresetManualSubtitle => 'Unesi naziv i prostorije';

  @override
  String get handoverPresetMetersKept =>
      'Brojila unaprijed postavljenog skupa ostaju sačuvana. Brojila najlakše mijenjaš putem „Izradi iz primopredaje“.';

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
    return 'Unaprijed postavljeni skup: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Naziv unaprijed postavljenog skupa';

  @override
  String get handoverPresetNameRequired => 'Unesi naziv.';

  @override
  String get handoverPresetNameStarLabel => 'Naziv *';

  @override
  String get handoverPresetNameTitle => 'Imenuj unaprijed postavljeni skup';

  @override
  String get handoverPresetRoomsHint => 'Kuhinja\nKupaonica\nHodnik';

  @override
  String get handoverPresetRoomsLabel => 'Prostorije (jedna po retku)';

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
      'Još nema unaprijed postavljenih skupova.\nIzradi jedan skup ili ga izradi iz postojeće primopredaje — nove se primopredaje njime unaprijed ispunjavaju jednim dodirom.';

  @override
  String get handoverPresetsTitle => 'Unaprijed postavljeni skupovi stana';

  @override
  String get handoverRoomsSubtitle =>
      'Provjeri prostoriju po prostoriju, zabilježi nedostatke s fotografijama';

  @override
  String get handoverSaving => 'Spremanje …';

  @override
  String get handoverSignedLocked => 'Potpisano i zaključano';

  @override
  String get handoverSignedStatus => 'potpisano';

  @override
  String get handoverTenantLabel => 'Najmoprimac';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Najmoprimac: $tenant · Najmodavac: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Dokazni tijek svih nedostataka ovog stana kroz useljenje i iseljenje';

  @override
  String get handoverTitle => 'Primopredaja';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Pronađeno odstupanje: spremljeni se podaci više ne podudaraju s hash vrijednošću zapisnika. Za ovu primopredaju nema hash vrijednosti komponenti (stari podaci), pa se mjesto ne može točnije odrediti.';

  @override
  String get handoverVerifyOperation => 'Provjera';

  @override
  String get handoverVerifySubtitle =>
      'Ponovno izračunaj i usporedi lanac hash vrijednosti i hash vrijednosti fotografija';

  @override
  String get handoverVerifySuccess =>
      'Provjera uspješna: lanac hash vrijednosti se podudara.';

  @override
  String get handoverVerifyTitle => 'Provjeri zapisnik';

  @override
  String get healthAuditFailedFallback => 'Revizija se nije mogla izvršiti.';

  @override
  String get healthDeleteAction => 'Izbriši …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString datoteka bez unosa u bazi podataka bit će trajno izbrisano:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nTo se ne može poništiti.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… i još $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Prvo navodi datoteke i briše ih tek nakon tvoje izričite potvrde u dijalogu.';

  @override
  String get healthDeleteOrphansTitle => 'Izbrisati datoteke bez vlasnika?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Izbrisati datoteke bez vlasnika ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Trajno izbriši';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString datoteka bez vlasnika izbrisano.',
      few: '$countString datoteke bez vlasnika izbrisane.',
      one: '1 datoteka bez vlasnika izbrisana.',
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

    return 'Izbrisano: $deletedString, nije se moglo izbrisati: $failedString.';
  }

  @override
  String get healthNoResult => 'Nema dostupnog rezultata revizije.';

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

    return '$okString OK · $warningsString upozorenja · $errorsString pogrešaka. Revizija je samo za čitanje i ništa ne mijenja.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Ukupni rezultat: $label';
  }

  @override
  String get healthRepairNote =>
      'Samo na tvoju izričitu radnju — sama revizija ništa ne popravlja i ne briše.';

  @override
  String get healthRepairSection => 'Radnje popravka';

  @override
  String get healthRerunTooltip => 'Ponovno pokreni reviziju';

  @override
  String get healthRescheduleAction => 'Ponovno isplaniraj';

  @override
  String get healthRescheduleFailedFallback =>
      'Podsjetnici se nisu mogli ponovno isplanirati. Pokušaj ponovno.';

  @override
  String get healthRescheduleSubtitle =>
      'Ponovno planira sve podsjetnike iz trenutačnog stanja podataka (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Podsjetnici su ponovno isplanirani. Napomena: pogreške dodatka za obavijesti sinkronizacija podsjetnika interno bilježi i ne prosljeđuje kao iznimke — tiha pogreška dodatka ovdje se stoga ne može pojedinačno prikazati.';

  @override
  String get healthRescheduleTitle => 'Ponovno isplaniraj podsjetnike';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Upozorenje';

  @override
  String get healthTitle => 'Revizija stanja i zaštite';

  @override
  String get htmlAddRow => 'Dodaj redak';

  @override
  String get htmlBack => 'Natrag';

  @override
  String get htmlBlockDivider => 'Razdjelna crta';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Naslov $levelString';
  }

  @override
  String get htmlBlockList => 'Popis';

  @override
  String get htmlBlockNotEditable =>
      'Ova se vrsta bloka održava u obrascu i ovdje se može samo pomicati ili brisati.';

  @override
  String get htmlBlockPageBreak => 'Prijelom stranice';

  @override
  String get htmlBlockParagraph => 'Odlomak';

  @override
  String get htmlBlockSignature => 'Potpis';

  @override
  String get htmlBlockTable => 'Tablica';

  @override
  String get htmlBlocksStale =>
      'Obrazac je izmijenjen. Blokovi dolje još su staro stanje.';

  @override
  String get htmlBwDescription =>
      'Strogo crno-bijelo: tekst čisto crn, površine bijele (zaglavlja tablica svijetlosiva), crte crne — za čist ispis i ručno ispunjavanje.';

  @override
  String get htmlBwMode => 'Crno-bijelo (ispis)';

  @override
  String get htmlChangeKindChanged => 'izmijenjeno';

  @override
  String get htmlChangeKindNew => 'novo';

  @override
  String get htmlChangeKindRemoved => 'uklonjeno';

  @override
  String get htmlClose => 'Zatvori';

  @override
  String get htmlColorDescription =>
      'Pregled u boji kao u dizajnu predloška. Za ispise na crno-bijelim pisačima isplati se crno-bijeli način.';

  @override
  String get htmlColorMode => 'Boja';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Stupac $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Dovrši još';

  @override
  String get htmlCreate => 'Izradi';

  @override
  String get htmlDateFormatHint => 'DD.MM.GGGG';

  @override
  String get htmlDeleteBlock => 'Izbriši blok';

  @override
  String get htmlDeleteRow => 'Izbriši redak';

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
    return 'Ovaj nacrt odstupa od praznog predloška:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Izmjene u odnosu na predložak';

  @override
  String get htmlDirectHint =>
      'Dodirni blok kako bi promijenio njegov tekst. Naslovi se mogu pretvoriti u odlomke i obrnuto; blokovi se mogu pomicati, brisati i ponovno umetati.';

  @override
  String get htmlDocumentTitleLabel => 'Naslov dokumenta';

  @override
  String get htmlDraftNotFound => 'Ovaj nacrt nije pronađen.';

  @override
  String get htmlDraftSaved => 'Nacrt spremljen.';

  @override
  String get htmlEditListTitle => 'Uredi popis';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Uredi redak $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Uredi tablicu';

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
      'Pomoć pri formuliranju ove aplikacije — nije pravni savjet. Rokovi i formalni zahtjevi proizlaze iz ugovora i zakona.';

  @override
  String get htmlListHint => 'Jedna stavka po retku';

  @override
  String htmlLoadFailed(String error) {
    return 'Predložak se nije mogao učitati.\n$error';
  }

  @override
  String get htmlMenuExport => 'Izvezi PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Izradi mapu za prijavu za posao';

  @override
  String get htmlMenuPreview => 'Pregled PDF-a';

  @override
  String get htmlMenuShare => 'Podijeli PDF';

  @override
  String get htmlMenuVault => 'Spremi PDF u trezor';

  @override
  String get htmlModeDesign => 'Dizajn i crno-bijelo';

  @override
  String get htmlModeDirect => 'Izravno';

  @override
  String get htmlModeForm => 'Obrazac';

  @override
  String get htmlMoveDown => 'Dolje';

  @override
  String get htmlMoveUp => 'Gore';

  @override
  String get htmlNewHeading => 'Novi naslov';

  @override
  String get htmlNewParagraph => 'Novi odlomak';

  @override
  String get htmlNoRows => 'Još nema redaka.';

  @override
  String get htmlNoSignatureHint =>
      'Nema spremljenog potpisa — ispisat će se crta. Potpisima upravljaš u trezoru.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ovaj je predložak izmijenjen od posljednjeg spremanja ovog nacrta$versions. Tvoj nacrt ostaje nepromijenjen — nova ili izmijenjena polja predloška ovdje možda nisu vidljiva. Spremanje poništava ovu napomenu.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (nacrt: verzija $draftVersion, predložak: verzija $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Odaberi datum';

  @override
  String get htmlPortfolioBuildTitle => 'Izradi mapu za prijavu za posao';

  @override
  String get htmlPortfolioBuilding => 'Izrada u tijeku …';

  @override
  String get htmlPortfolioCertificates => 'Svjedodžbe iz trezora';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Motivacijsko pismo (nacrt)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Naslovnica (nacrt)';

  @override
  String get htmlPortfolioCreate => 'Izradi mapu';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Mapa je u trezoru ($pagesString stranica):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Mapa za prijavu za posao izrađena';

  @override
  String get htmlPortfolioImage => 'Slika';

  @override
  String get htmlPortfolioIntro =>
      'Redoslijed: naslovnica, motivacijsko pismo, ovaj životopis, zatim svjedodžbe. Svjedodžbe se preuzimaju kao PDF stranice (tekst ostaje sačuvan) ili kao slikovne stranice — drugi se formati (npr. DOCX) ne mogu umetnuti i nisu dostupni za odabir.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Odabir se nije mogao učitati.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nema PDF ili slikovnih dokumenata u trezoru.';

  @override
  String get htmlPortfolioNone => '— nijedan —';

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
    return 'Nedostaje predložak „$id“.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Mapa za prijavu za posao — $title';
  }

  @override
  String get htmlRegenerate => 'Izradi ponovno';

  @override
  String get htmlRow => 'Redak';

  @override
  String get htmlSaveDraftTooltip => 'Spremi nacrt';

  @override
  String get htmlSignatureHint => 'Odaberi spremljeni potpis ili ispiši crtu.';

  @override
  String get htmlSignatureLineOption => 'Crta (bez slike potpisa)';

  @override
  String get htmlStayHere => 'Ostani ovdje';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Zaglavlje: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Predložak nije pronađen.';

  @override
  String get htmlTemplateTitle => 'Predložak';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Predložak „$id“ više nije dostupan.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Napomene o predlošku: $warnings';
  }

  @override
  String get htmlTextLabel => 'Tekst';

  @override
  String get htmlUnderstood => 'Razumijem';

  @override
  String get htmlVaultSavedText =>
      'PDF je sada u trezoru i ondje se može dalje obrađivati PDF alatima (spajanje, potpisivanje, upravljanje stranicama, zacrnjivanje).';

  @override
  String get htmlVaultSavedTitle => 'Spremljeno u trezor';

  @override
  String get htmlViewInVault => 'Pogledaj u trezoru';

  @override
  String get imageApplyCrop => 'Primijeni izrezivanje';

  @override
  String get imageClearStrokes => 'Izbriši poteze';

  @override
  String get imageCrop => 'Izreži';

  @override
  String get imageDoneSave => 'Gotovo — spremi';

  @override
  String get imageDragHint => 'Povuci područje prstom ili mišem.';

  @override
  String get imageDraw => 'Crtaj';

  @override
  String get imageDrawHint => 'Crtaj prstom ili mišem po slici (crveno).';

  @override
  String get imageEditTitle => 'Uredi sliku';

  @override
  String get imageLoadFailed => 'Slika se nije mogla učitati';

  @override
  String get imageNoChanges => 'Nema izmjena.';

  @override
  String get imageReplace => 'Zamijeni';

  @override
  String get imageReplaced => 'Slika zamijenjena.';

  @override
  String get imageRotate => 'Zakreni';

  @override
  String get imageSaveAsNew => 'Spremi kao novu datoteku';

  @override
  String get imageSaveBody =>
      'Spremanje kao nova datoteka stvara novi dokument u trezoru, a izvornik ostaje nepromijenjen. Zamjena nepovratno prepisuje izvornik.';

  @override
  String get imageSaveTitle => 'Spremi uređenu sliku';

  @override
  String get imageSavedAsNew => 'Spremljeno kao novi dokument.';

  @override
  String get imageSaving => 'Spremanje …';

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
  String get inventoryExportCancelled => 'Izvoz prekinut.';

  @override
  String get inventoryHtmlTooltip =>
      'Otvori kao HTML predložak (inventar i popis za provjeru, crno-bijeli ispis)';

  @override
  String inventoryIntro(String title) {
    return 'Inventar selidbe „$title“ s procijenjenim vrijednostima — za osiguranje kućanstva ili selidbe. Vrijednosti su tvoje procjene, a ne procjena vrijednosti.';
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
    return 'Inventar i popis za provjeru – $title';
  }

  @override
  String get inventoryTitle => 'Inventar za osiguranje';

  @override
  String get keysAdd => 'Ključ';

  @override
  String get keysAddTitle => 'Dodaj ključ';

  @override
  String get keysAllHandedOver =>
      'Svi su ključevi označeni kao predani — nijedan ne nedostaje za naknadnu dostavu.';

  @override
  String keysDeleteMessage(String type) {
    return 'Unos „$type“ će se izbrisati.';
  }

  @override
  String get keysDeleteTitle => 'Izbrisati unos ključa?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Naknadna dostava ključeva – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Dokumentiraj ključeve koji nedostaju (nisu predani) kao naknadnu dostavu (HTML predložak, PDF)';

  @override
  String get keysDeliveryTitle => 'Dokumentiraj naknadnu dostavu';

  @override
  String get keysEmpty => 'Još nisu zabilježeni ključevi.';

  @override
  String get keysHandedOver => 'predano';

  @override
  String get keysHandedOverLabel => 'Predano';

  @override
  String get keysLabelLabel => 'Oznaka';

  @override
  String get keysNoLabel => 'bez oznake';

  @override
  String get keysNotHandedOver => 'nije predano';

  @override
  String get keysQuantityLabel => 'Broj';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Potvrda o ključevima – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Unaprijed ispunjena potvrda o predanim ključevima (HTML predložak, PDF)';

  @override
  String get keysReceiptTitle => 'Izradi potvrdu o ključevima';

  @override
  String get keysTitle => 'Popis ključeva';

  @override
  String get keysTypeLabel => 'Vrsta ključa';

  @override
  String get labelsDecreaseStartTooltip => 'Smanji početni položaj';

  @override
  String get labelsIncreaseStartTooltip => 'Povećaj početni položaj';

  @override
  String get labelsLayoutCompact => 'Kompaktno (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Raspored:';

  @override
  String get labelsLayoutLarge => 'Veliko (2 × 4)';

  @override
  String get labelsLayoutList => 'Popis A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString naljepnica na početku prvog lista ostaje slobodno.',
      few: '$countString naljepnice na početku prvog lista ostaju slobodne.',
      one: '1 naljepnica na početku prvog lista ostaje slobodna.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Preostali list: ispis počinje od naljepnice';

  @override
  String get labelsListLayoutNote =>
      'U rasporedu popisa nema fiksnih mjesta za naljepnice — početni se položaj ondje ne primjenjuje.';

  @override
  String get labelsNewSheetNote =>
      'Novi list: ispis počinje od prve naljepnice.';

  @override
  String get labelsNoneUnprinted =>
      'Nema neispisanih naljepnica. Isključi prekidač kako bi ponovno ispisao sve naljepnice.';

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
  String get labelsOnlyUnprinted => 'Samo još neispisane naljepnice';

  @override
  String get labelsShareButton => 'Podijeli';

  @override
  String get labelsShareSubject => 'QR naljepnice';

  @override
  String get labelsSheetSaved => 'List s naljepnicama spremljen.';

  @override
  String get labelsSheetShared => 'List s naljepnicama je podijeljen.';

  @override
  String get labelsTitle => 'List QR naljepnica';

  @override
  String get landlordAddressLabel => 'Adresa stana *';

  @override
  String landlordDocTitle(String address) {
    return 'Potvrda najmodavca o prebivalištu $address';
  }

  @override
  String get landlordFillAll =>
      'Ispuni sve podatke — pregled će se tada pojaviti ovdje.';

  @override
  String get landlordLandlordLabel => 'Davatelj stana / najmodavac *';

  @override
  String get landlordMoveInDateLabel => 'Datum useljenja';

  @override
  String get landlordSaveToVault => 'Spremi u trezor';

  @override
  String get landlordSavedToVault => 'PDF spremljen u trezor.';

  @override
  String get landlordSaving => 'Spremanje …';

  @override
  String get landlordTenantLabel => 'Osoba koja se useljava (najmoprimac) *';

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
    return 'Unos „$title“ će se izbrisati.';
  }

  @override
  String get ledgerDeleteTitle => 'Izbrisati unos?';

  @override
  String get ledgerDeposit => 'Jamčevina';

  @override
  String get ledgerEmpty =>
      'Nema unosa. Ovdje zabilježi jamčevinu i plaćanja najamnine — pojavljuju se u zapisniku o primopredaji.';

  @override
  String get ledgerEntryTitle => 'Unos u knjigu';

  @override
  String get ledgerExpense => 'Trošak';

  @override
  String get ledgerIncoming => 'Prihod';

  @override
  String get ledgerInvalidAmount => 'Unesi valjani iznos.';

  @override
  String get ledgerLocalNote =>
      'Čisto lokalna blagajnička knjiga za jamčevinu i najamninu. Plaćanje se ne odvija i IBAN nije potreban.';

  @override
  String get ledgerNoteLabel => 'Bilješka';

  @override
  String get ledgerRent => 'Najamnina';

  @override
  String get ledgerTitleLabel => 'Opis *';

  @override
  String get legalBackupText =>
      'Sigurnosne kopije šifrirane su AES-256-GCM algoritmom; ključ se iz tvoje lozinke izvodi pomoću PBKDF2 (210.000 iteracija). Oporavak lozinke ne postoji: izgubljena lozinka = izgubljena sigurnosna kopija.';

  @override
  String get legalBackupTitle => 'Sigurnosna kopija i lozinka';

  @override
  String get legalDeadlinesText =>
      'Svi rokovi (npr. prijava prebivališta u upravnom tijelu, otkazni rokovi, zahtjev za prosljeđivanje pošte) neobvezujuće su orijentacijske vrijednosti. Zakonski rokovi mogu se razlikovati ovisno o mjestu, ugovoru i pojedinačnom slučaju — provjeri lokalno i u ugovoru. Aplikacija ne pruža pravne savjete.';

  @override
  String get legalDeadlinesTitle =>
      'Rokovi u popisu za provjeru, dokumentima i pretplatama';

  @override
  String get legalDepositRentText =>
      'Knjiga jamčevine i najamnine čisto je privatna, lokalna evidencija. Plaćanje se ne odvija putem aplikacije, IBAN nije potreban i nije uključen nijedan pružatelj platnih usluga.';

  @override
  String get legalDepositRentTitle => 'Jamčevina i najamnina';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKratki oblik (na svakom PDF-u zapisnika): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Zapisnik o primopredaji i potpisi';

  @override
  String get legalHashChainText =>
      'Svaki potpisani zapisnik sadrži SHA-256 lanac hash vrijednosti. On naknadne izmjene zabilježenih podataka čini prepoznatljivima (provjera je moguća u aplikaciji). Ne sprječava izmjene i ne zamjenjuje javnobilježničke ni upravne postupke.';

  @override
  String get legalHashChainTitle => 'Lanac hash vrijednosti';

  @override
  String get legalInventoryText =>
      'Vrijednosti zabilježene u inventaru procjene su korisnika. Nisu procjena vrijednosti ni obećanje osiguranja.';

  @override
  String get legalInventoryTitle =>
      'Inventar za osiguranje i procijenjene vrijednosti';

  @override
  String get legalPrivacyText =>
      'UmzugTresor ne prikuplja podatke, ne upravlja poslužiteljima, ne uključuje SDK-ove trećih strana i nema dopuštenje za internet ni mrežni status. Svi podaci ostaju lokalno na uređaju. Izvozi se odvijaju samo kada ih aktivno spremiš ili podijeliš putem dijaloga sustava. Cjelovita izjava o zaštiti privatnosti priložena je projektu pod docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Zaštita privatnosti';

  @override
  String get legalRedactionText =>
      'Zacrnjivanje radi na rasterskoj osnovi: stranica se prikazuje kao slika, odabrana se područja zacrnjuju kao pikseli, a rezultat je novi PDF bez sloja teksta. Zacrnjeni sadržaj nije sadržan u rezultatu. Izvornik ostaje nepromijenjen na uređaju — prije prosljeđivanja uvijek provjeri rezultat i nikada slučajno ne proslijedi izvornik.';

  @override
  String get legalRedactionTitle => 'Zacrnjivanje PDF-a';

  @override
  String get legalRemindersText =>
      'Podsjetnici se planiraju lokalno s nepreciznim alarmima (oko 09:00). Ovisno o proizvođaču uređaja i optimizaciji baterije, mogu stići sa zakašnjenjem. Za kritične rokove dodatno postavi vlastitu budilicu.';

  @override
  String get legalRemindersTitle => 'Podsjetnici';

  @override
  String get legalTitle => 'Pravne napomene i upute';

  @override
  String get metersAdd => 'Brojilo';

  @override
  String get metersAddTitle => 'Dodaj stanje brojila';

  @override
  String get metersCheckTitle => 'Provjeri stanje brojila';

  @override
  String get metersConfirmValue => 'Vrijednost je točna — spremi';

  @override
  String get metersCourseEmpty =>
      'Još nema stanja brojila u primopredajama ovog stana.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Početna vrijednost';

  @override
  String get metersCourseTitle => 'Tijek brojila';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Ukupno $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Novo stanje *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Novo stanje ($current) NIŽE je od starog stanja ($previous). To je neobično i može upućivati na pogrešku pri očitanju ili unosu.\n\nSpremi samo ako je vrijednost zaista točna (npr. zamjena brojila). Potvrđeno upozorenje navodi se u zapisniku.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Stanje brojila za $type će se izbrisati.';
  }

  @override
  String get metersDeleteTitle => 'Izbrisati stanje brojila?';

  @override
  String get metersEditTitle => 'Uredi stanje brojila';

  @override
  String get metersEmpty => 'Još nisu zabilježena stanja brojila.';

  @override
  String get metersInvalidReading => 'Unesi valjano novo stanje brojila.';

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
  String get metersPreviousLabel => 'Staro stanje (neobvezno)';

  @override
  String get metersTitle => 'Stanja brojila';

  @override
  String get metersTypeElectricity => 'Struja';

  @override
  String get metersTypeGas => 'Plin';

  @override
  String get metersTypeHeating => 'Grijanje';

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
  String get moneyInvalidAmount => 'Neispravan iznos (npr. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Iznos ne smije biti negativan';

  @override
  String get moreAboutText =>
      'Offline-first · bez računa · bez oglasa · bez praćenja. Svi podaci ostaju na ovom uređaju; aplikacija internet koristi samo za provjeru ažuriranja.';

  @override
  String get moreBackupSubtitle =>
      'Izradi ili učitaj šifriranu .utvault sigurnosnu kopiju';

  @override
  String get moreLegalSubtitle =>
      'Odricanja od odgovornosti, rokovi, zaštita privatnosti';

  @override
  String get moreSearchSubtitle => 'Pretraži sve module (lokalno, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Izgled, podsjetnici, uvoz fotografija';

  @override
  String get moreStorageSubtitle =>
      'Pogledaj potrošnju prostora i provjeru datoteka';

  @override
  String get moreTemplatesSubtitle =>
      'Životopis, otkazi, račun i više — odaberi dizajn, ispuni, spremi kao PDF';

  @override
  String get moreTemplatesTitle => 'Predlošci i životopis';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nIznos: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Promijeni';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Slučaj „$title“ trajno će se izbrisati sa svojim unosima fotografija.';
  }

  @override
  String get moveCaseDeleteTitle => 'Izbrisati slučaj?';

  @override
  String get moveCaseDeleteTooltip => 'Izbriši slučaj';

  @override
  String get moveCaseFallbackTitle => 'Slučaj';

  @override
  String get moveCaseLinkReceiptHint =>
      'Neobvezno: poveži račun/potvrdu o kupnji';

  @override
  String get moveCaseNoLink => 'Nema poveznice';

  @override
  String get moveCaseNoReceiptLinked => 'Nijedan račun nije povezan';

  @override
  String get moveCaseNotFound => 'Slučaj nije pronađen.';

  @override
  String get moveCasePhotoImportFailed => 'Fotografija se nije mogla uvesti';

  @override
  String get moveCasePhotoRemoveTooltip => 'Ukloni fotografiju';

  @override
  String get moveCasePhotosLoadFailed => 'Fotografije se nisu mogle učitati';

  @override
  String get moveCasePickReceiptTitle => 'Odaberi račun';

  @override
  String get moveCaseSectionPhotos => 'Fotografije';

  @override
  String get moveCaseSectionReceipt => 'Potvrda o kupnji iz trezora';

  @override
  String get moveCaseStatusClosed => 'zatvoreno';

  @override
  String get moveCaseStatusInProgress => 'u obradi';

  @override
  String get moveCaseStatusOpen => 'otvoreno';

  @override
  String get moveCaseStatusResolved => 'riješeno';

  @override
  String get moveCaseTypeDamage => 'Oštećenje';

  @override
  String get moveCaseTypeReturn => 'Povrat';

  @override
  String get moveCaseVaultError => 'Trezor se nije mogao učitati.';

  @override
  String get moveCaseVaultLoading => 'Učitava se trezor …';

  @override
  String get moveCasesAddLabel => 'Slučaj';

  @override
  String get moveCasesCreate => 'Izradi';

  @override
  String get moveCasesCreateTitle => 'Izradi slučaj';

  @override
  String get moveCasesEmpty =>
      'Još nema slučajeva. Ovdje zabilježi povrate i oštećenja — s fotografijama i potvrdom o kupnji iz trezora.';

  @override
  String get moveCasesFieldAmount => 'Iznos (neobvezno)';

  @override
  String get moveCasesFieldDescription => 'Opis';

  @override
  String get moveCasesFieldTitle => 'Naslov *';

  @override
  String get moveCasesTitle => 'Povrati i oštećenja';

  @override
  String get moveDetailBoxesSubtitle =>
      'Izrađuj kutije, bilježi predmete, održavaj status';

  @override
  String get moveDetailBoxesTitle => 'Kutije';

  @override
  String get moveDetailCasesSubtitle =>
      'Slučajevi s fotografijama, statusom i potvrdom o kupnji iz trezora';

  @override
  String get moveDetailChecklistSubtitle =>
      'Njemački popis za provjeru selidbe s rokovima do dana selidbe';

  @override
  String get moveDetailCostsSubtitle =>
      'Troškovi selidbe s trakom napretka proračuna i računima';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Selidba „$title“ trajno će se izbrisati sa svim kutijama, predmetima, stavkama popisa za provjeru i troškovima.';
  }

  @override
  String get moveDetailDeleteTitle => 'Izbrisati selidbu?';

  @override
  String get moveDetailFindSubtitle =>
      'Potraži predmet — lokacija, odredišna prostorija i status na prvi pogled';

  @override
  String get moveDetailFindTitle => 'Gdje je …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Od: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Izvezi inventar s procijenjenim vrijednostima kao PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'A4 list s oznakama za rezanje kao PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dan selidbe otvoren';

  @override
  String get moveDetailScanSubtitle =>
      'Skeniraj naljepnicu — kutija se otvara izravno (izvanmrežno)';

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
      'Unesi pojam za pretraživanje — pretražuje se u kutijama, predmetima i njihovim bilješkama (uključujući širinu vrata, stubište i demontažu). Sve izvanmrežno.';

  @override
  String get moveFindFieldLabel => 'Pretraži predmet, prostoriju ili bilješku';

  @override
  String get moveFindHintExample => 'npr. bušilica, kuhinja, stubište';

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
  String get moveFindSearchFailed => 'Pretraživanje se nije moglo izvršiti.';

  @override
  String moveFindStairs(String note) {
    return '\nStubište/pristup: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Gdje je …?';

  @override
  String get moveFormBudgetLabel => 'Proračun (neobvezno)';

  @override
  String get moveFormChecklistNote =>
      'Pri izradi se automatski izrađuje njemački popis za provjeru selidbe s relativnim rokovima do dana selidbe.';

  @override
  String get moveFormEditTitle => 'Uredi selidbu';

  @override
  String get moveFormInvalidAmount => 'Neispravan iznos';

  @override
  String get moveFormMovingDayLabel => 'Dan selidbe';

  @override
  String get moveFormMovingDayUnset =>
      'Još nije određen (rokovi popisa za provjeru trebaju ga)';

  @override
  String get moveFormNewAddress => 'Nova adresa';

  @override
  String get moveFormNewTitle => 'Nova selidba';

  @override
  String get moveFormOldAddress => 'Stara adresa';

  @override
  String get moveFormSaving => 'Spremanje …';

  @override
  String get moveFormTitleLabel => 'Naslov *';

  @override
  String get moveFormTitleRequired => 'Unesi naslov';

  @override
  String get moveListAddLabel => 'Selidba';

  @override
  String get moveListEmpty =>
      'Još nema selidbe.\nIzradi selidbu — njemački popis za provjeru selidbe automatski se izrađuje s rokovima.';

  @override
  String get moveListTitle => 'Selidbe';

  @override
  String moveListToAddress(String address) {
    return 'Za: $address';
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
  String get moveStatusDone => 'Dovršeno';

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
      'Podsjetnici na rokove za otkaz i istek (lokalno, bez poslužitelja).';

  @override
  String get notifyChannelName => 'Podsjetnici na rokove';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Rok: $title';
  }

  @override
  String get notifyDepositBody =>
      'Rok koji si sam odredio za povrat jamčevine je dosegnut — provjeri stanje.';

  @override
  String get notifyDepositTitle => 'Jamčevina: dospijeva povrat';

  @override
  String get notifyExpiryBody =>
      'Ugovor/dokument uskoro istječe — provjeri sada.';

  @override
  String get notifyGuaranteeBody =>
      'Kraj jamstva koji si unio se približava — vlastiti podatak, nije pravni savjet.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Jamstvo (vlastiti podatak) završava: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Posljednji dan za otkaz se približava — provjeri sada.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Otkaz najkasnije: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Rok koji si sam odredio za obračun dodatnih troškova je dosegnut — provjeri stanje.';

  @override
  String get notifyUtilitiesTitle => 'Obračun dodatnih troškova: rok';

  @override
  String get notifyWarrantyBody =>
      'Uneto jamstvo uskoro završava — provjeri sada.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Jamstvo istječe: $title';
  }

  @override
  String get offlineNote =>
      'Sve ostaje na tvom uređaju — internet samo za provjeru ažuriranja, bez računa, bez oglasa.';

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
      other: '$valueString mjeseci',
      few: '$valueString mjeseca',
      one: '1 mjesec',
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
      other: '$valueString tjedana',
      few: '$valueString tjedna',
      one: '1 tjedan',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor ne treba račun ni oblak. Sve funkcije rade na ovom uređaju i svi podaci ostaju ovdje. Aplikacija internet koristi samo za provjeru ažuriranja — malu datoteku s verzijom, bez da podaci napuštaju tvoj uređaj.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Zapisnici o primopredaji s lancem hash vrijednosti i potpisima, kutije s QR naljepnicama i skenerom, popis za provjeru s rokovima — plus trezor za dokumente, pretplate i karticu za hitne slučajeve.';

  @override
  String get onboardingPage2Title => 'Primopredaja, selidba, trezor';

  @override
  String get onboardingPage3Text =>
      'Budući da ništa nije u oblaku, svoje podatke osiguravaš sam: kao šifriranu .utvault datoteku sa svojom lozinkom. Izgubljena lozinka = izgubljena sigurnosna kopija. Redovito izrađuj sigurnosnu kopiju pod „Više → Sigurnosna kopija“.';

  @override
  String get onboardingPage3Title => 'Sigurnosna kopija tvoja je zadaća';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingStart => 'Kreni';

  @override
  String get onboardingWelcome => 'Dobro došao';

  @override
  String get pdfApply => 'Primijeni';

  @override
  String get pdfBackgroundLabel => 'Pozadina:';

  @override
  String get pdfBold => 'Podebljano';

  @override
  String get pdfColorBlack => 'Crna';

  @override
  String get pdfColorBlue => 'Plava';

  @override
  String get pdfColorChoose => 'Odaberi boju';

  @override
  String get pdfColorFieldLabel => 'Boja';

  @override
  String get pdfColorGreen => 'Zelena';

  @override
  String get pdfColorGrey => 'Siva';

  @override
  String get pdfColorLabel => 'Boja:';

  @override
  String get pdfColorPicker => 'Odabir boje';

  @override
  String get pdfColorRed => 'Crvena';

  @override
  String get pdfColorSampled => 'Boja preuzeta sa stranice.';

  @override
  String get pdfColorWhite => 'Bijela';

  @override
  String get pdfColorYellow => 'Žuta';

  @override
  String get pdfContinueToPlacement => 'Nastavi na postavljanje';

  @override
  String get pdfCoverApplied =>
      'Područje prekriveno (nova radna datoteka). Sada se na to mjesto može postaviti tekst ili slika ili se rezultat može izvesti.';

  @override
  String get pdfCoverArea => 'Prekrij područje';

  @override
  String get pdfCoverFailed => 'Prekrivanje nije uspjelo';

  @override
  String get pdfCoverImageHere => 'Postavi sliku ovdje';

  @override
  String get pdfCoverInfoBody =>
      'Pravokutnik će se prebojiti. Sadržaj ispod njega ostaje sadržan u datoteci i može se kopirati — za trajno uklanjanje koristi „Pravo zacrnjivanje“.';

  @override
  String get pdfCoverInfoTitle => 'Samo vizualno prekrivanje';

  @override
  String get pdfCoverPhotoHint =>
      'Napomena: preko fotografija ili uzoraka prekrivanje može biti vidljivo. Za takva je mjesta „Zacrnjivanje“ čišći izbor.';

  @override
  String get pdfCoverPlaceTextTitle => 'Postavi tekst na ovo mjesto';

  @override
  String get pdfCoverTextHere => 'Postavi tekst ovdje';

  @override
  String get pdfDragAreaHint => 'Povuci područje prstom ili mišem:';

  @override
  String get pdfDuplicate => 'Dupliciraj';

  @override
  String get pdfEditAddTextBlock => 'Dodaj blok teksta';

  @override
  String get pdfEditAllHidden => 'Svi su elementi sakriveni.';

  @override
  String get pdfEditApplyElements => 'Zapiši elemente na stranicu';

  @override
  String get pdfEditApplyFailed => 'Primjena nije uspjela';

  @override
  String get pdfEditElementsHeading => 'Elementi (redoslijed crtanja):';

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
      other: '$countString elemenata napisano je',
      few: '$countString elementa napisana su',
      one: '1 element napisan je',
    );
    return '$_temp0 na stranicu $pageString (nova datoteka).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Font se rekonstruira što sličnije. Izvorni je font u datoteci sadržan samo djelomično i ne može se točno ponovno upotrijebiti.';

  @override
  String get pdfEditInfoBody =>
      '„Uredi redak“: dodirni redak teksta i vizualno ga zamijeni — izvorni tekst ostaje sadržan u datoteci i dalje se može pronaći i kopirati; trajno uklanjanje moguće je samo putem „Zacrnjivanja“. „Elementi“: stavi novi tekst, slike i potpise na stranicu. Potpis se umeće kao slika — nije digitalni (kriptografski) potpis.';

  @override
  String get pdfEditInfoTitle => 'Dva načina na jednoj stranici';

  @override
  String get pdfEditLineMode => 'Uredi redak';

  @override
  String get pdfEditLineReplaced =>
      'Redak zamijenjen (nova datoteka). Izvorni tekst ostaje sadržan u datoteci i može se kopirati.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString redaka teksta prepoznato — dodirni redak.',
      few: '$countString retka teksta prepoznata — dodirni redak.',
      one: '1 redak teksta prepoznat — dodirni redak.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Duži zamjenski tekst ne prelomljuje se automatski kao u Wordu. Nakon zamjene provjeri stane li sve na stranicu.';

  @override
  String get pdfEditNewLineText => 'Novi tekst retka';

  @override
  String get pdfEditNoLineHere => 'Na ovom mjestu nema retka teksta.';

  @override
  String get pdfEditNoTextLayer =>
      'Ova stranica nema sloj teksta (sken) — uređivanje redaka nije moguće, elementi jesu.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Izvornik: $fontName → ponovno nacrtano kao $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Stranica se nije mogla učitati';

  @override
  String get pdfEditReplaceAction => 'Zamijeni';

  @override
  String get pdfEditReplaceLineTitle => 'Zamijeni redak (vizualno)';

  @override
  String get pdfEditShowLines => 'Prikaži prepoznate retke';

  @override
  String get pdfEditTitle => 'Uredi stranicu';

  @override
  String get pdfEditToggleVisibility => 'Prikaži/sakrij';

  @override
  String get pdfEditUnknownFont => 'nepoznati font';

  @override
  String get pdfEnterText => 'Unesi tekst.';

  @override
  String get pdfExportCancelled => 'Izvoz prekinut.';

  @override
  String get pdfExportCancelledShort => 'Prekinuto.';

  @override
  String get pdfExportCurrent => 'Izvezi trenutačno stanje';

  @override
  String get pdfExportCurrentSaved => 'Trenutačno stanje spremljeno.';

  @override
  String get pdfExportCurrentShared => 'Trenutačno stanje je podijeljeno.';

  @override
  String get pdfExportFileSaved => 'Datoteka spremljena.';

  @override
  String get pdfExportFileShared => 'Datoteka je podijeljena.';

  @override
  String get pdfExportNewPdfSaved => 'Novi PDF spremljen.';

  @override
  String get pdfExportNewPdfShared => 'Novi PDF je podijeljen.';

  @override
  String get pdfExportPdfSaved => 'PDF spremljen.';

  @override
  String get pdfExportPdfShared => 'PDF je podijeljen.';

  @override
  String get pdfExportRedactedSaved => 'Zacrnjeni PDF spremljen.';

  @override
  String get pdfExportRedactedShared => 'Zacrnjeni PDF je podijeljen.';

  @override
  String get pdfExportResult => 'Izvezi rezultat';

  @override
  String get pdfExportResultInAppFolder =>
      'Rezultat je u mapi aplikacije (izvoz prekinut).';

  @override
  String get pdfExportStampedSaved => 'PDF s pečatom spremljen.';

  @override
  String get pdfExportStampedShared => 'PDF s pečatom je podijeljen.';

  @override
  String get pdfEyedropper => 'Kapaljka';

  @override
  String get pdfImage => 'Slika';

  @override
  String get pdfItalic => 'Kurziv';

  @override
  String get pdfLine => 'Crta';

  @override
  String get pdfLoadFailed => 'PDF se nije mogao pročitati';

  @override
  String get pdfLock => 'Zaključaj';

  @override
  String get pdfMoveDown => 'Dolje';

  @override
  String get pdfMoveUp => 'Gore';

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
      'Ovaj PDF ne sadrži anotacije ni polja obrazaca.';

  @override
  String get pdfObjectsEmptyTitle => 'Nema objekata';

  @override
  String get pdfObjectsFormFields => 'Polja obrazaca';

  @override
  String get pdfObjectsInfoBody =>
      'Uklonjeni objekti u rezultatu zaista nestaju (bez prebojavanja). Polja obrazaca ne pojavljuju se dodatno kao anotacije — njihova se anotacija widgeta uklanja zajedno s poljem.';

  @override
  String get pdfObjectsInfoTitle => 'Anotacije i polja obrazaca';

  @override
  String get pdfObjectsLoadFailed => 'Objekti se nisu mogli pročitati';

  @override
  String get pdfObjectsRemoveConfirm => 'Ukloni';

  @override
  String get pdfObjectsRemoveFailed => 'Uklanjanje nije uspjelo';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objekata uklonit će se iz nove radne kopije. Izvornik ostaje nepromijenjen.',
      few:
          '$countString objekta uklonit će se iz nove radne kopije. Izvornik ostaje nepromijenjen.',
      one:
          '1 objekt uklonit će se iz nove radne kopije. Izvornik ostaje nepromijenjen.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ukloni odabir ($countString)';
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
          '$countString objekata uklonjeno (nova radna datoteka). Izvezi rezultat ako sve odgovara.',
      few:
          '$countString objekta uklonjena (nova radna datoteka). Izvezi rezultat ako sve odgovara.',
      one:
          '1 objekt uklonjen (nova radna datoteka). Izvezi rezultat ako sve odgovara.',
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
  String get pdfPageLoadFailed => 'Stranica se nije mogla prikazati';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Primijeni redoslijed';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString stranica uklonit će se iz radne kopije (izvornik ostaje nepromijenjen).',
      few:
          '$countString stranice uklonit će se iz radne kopije (izvornik ostaje nepromijenjen).',
      one:
          '1 stranica uklonit će se iz radne kopije (izvornik ostaje nepromijenjen).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Izbriši odabir';

  @override
  String get pdfPagesDeleteTitle => 'Izbrisati stranice?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica izbrisano.',
      few: '$countString stranice izbrisane.',
      one: '1 stranica izbrisana.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Brisanje, razvrstavanje, zakretanje i dijeljenje stranica radi strukturno — tekst stranica ostaje tekst. Postojeći se tekst ne može mijenjati. Izvornik ostaje nepromijenjen; na kraju izvezi rezultat.';

  @override
  String get pdfPagesInfoTitle => 'Tekst ostaje sačuvan';

  @override
  String get pdfPagesOrderApplied => 'Novi redoslijed preuzet.';

  @override
  String get pdfPagesRotateFirst => 'Zakreni (prvi odabir)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Stranica $pageString zakrenuta za 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stranica odabrano.',
      few: '$countString stranice odabrane.',
      one: '1 stranica odabrana.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Podijeli na odabiru';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Područje stranica $startString–$endString spremljeno kao zasebna datoteka.';
  }

  @override
  String get pdfPagesSplitShared => 'Područje je podijeljeno.';

  @override
  String get pdfPagesTapToSelect => 'Dodirni stranice za odabir.';

  @override
  String get pdfPagesTitle => 'Upravljaj stranicama';

  @override
  String get pdfPick => 'Odaberi PDF';

  @override
  String pdfPickOther(String name) {
    return 'Odaberi drugi PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Postavi sliku';

  @override
  String get pdfPlaceTextTitle => 'Postavi tekst';

  @override
  String get pdfPlacementApply => 'Postavi i izvezi kao novi PDF';

  @override
  String get pdfPlacementFailed => 'Postavljanje nije uspjelo';

  @override
  String get pdfPlacementHint =>
      'Povuci element prstom, mijenjaj veličinu na kutnoj ručki dolje desno. Izvornik ostaje nepromijenjen — rezultat je nova datoteka.';

  @override
  String get pdfPlacementUnknownElement => 'Nepoznati element.';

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
      'Prekrij pravokutnik bojom, zatim postavi tekst/sliku';

  @override
  String get pdfProCreatePdf => 'Izradi PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Komponiraj prazne stranice (tekst, slika, oblici) i spremi u trezor';

  @override
  String get pdfProCurrentDate => 'Trenutačni datum';

  @override
  String get pdfProEnterStampText => 'Prvo unesi tekst pečata.';

  @override
  String get pdfProFavorites => 'Favoriti';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Favoriti pečata nisu se mogli učitati';

  @override
  String get pdfProInfoBody =>
      'PDF Pro radi strukturno: postojeći tekst ostaje sačuvan i može se kopirati. Iskrena granica: postojeći se tekst može samo vizualno zamijeniti (prekriti i ponovno napisati) — izvorni tekst pritom ostaje sadržan u datoteci; trajno uklanjanje moguće je samo putem rasterskog zacrnjivanja. Izvornik uvijek ostaje nepromijenjen.';

  @override
  String get pdfProInfoTitle => 'Pravo uređivanje sa slojem teksta';

  @override
  String get pdfProManagePagesSubtitle =>
      'Brisanje, prerazvrstavanje, zakretanje, dijeljenje — s pregledom';

  @override
  String get pdfProManageSignatures => 'Upravljaj spremljenim potpisima';

  @override
  String get pdfProManageSignaturesSubtitle => 'Izradi, pogledaj, izbriši';

  @override
  String get pdfProObjectsSubtitle =>
      'Navedi i izbriši anotacije i polja obrazaca';

  @override
  String get pdfProPageEditor => 'Uredi stranicu (uređivač)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Dodirni redak i zamijeni ga — ili stavi tekst, slike i potpise na stranicu';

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
    return 'Odaberi drugi PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotografija ili slika iz datoteke';

  @override
  String get pdfProPlaceSignature => 'Postavi spremljeni potpis';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Umetni potpis za višekratnu uporabu';

  @override
  String get pdfProPlaceStamp => 'Postavi pečat';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst u okviru, crveni ili sivi';

  @override
  String get pdfProPlaceTextSubtitle => 'Slobodni tekst s veličinom i bojom';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Pretraži tekst, prekrij ga i ponovno napiši — izvorni tekst ostaje sadržan u datoteci';

  @override
  String get pdfProSaveFavorite => 'Spremi kao favorit';

  @override
  String get pdfProStampAction => 'Pečatiraj';

  @override
  String get pdfProStampAllTitle => 'Pečatiraj na sve stranice';

  @override
  String get pdfProStampPages => 'Pečatiraj brojeve stranica / datum';

  @override
  String get pdfProStampPagesSubtitle => 'Na sve stranice, dolje u sredini';

  @override
  String get pdfRectangle => 'Pravokutnik';

  @override
  String get pdfReplaceAnyway => 'Ipak zamijeni';

  @override
  String get pdfReplaceApplyExport => 'Zamijeni i izvezi kao novi PDF';

  @override
  String get pdfReplaceBgSampled => 'Boja pozadine preuzeta sa stranice.';

  @override
  String get pdfReplaceCaseSensitive => 'Razlikuj velika/mala slova';

  @override
  String get pdfReplaceEnterQuery => 'Unesi pojam za pretraživanje.';

  @override
  String get pdfReplaceEnterReplacement => 'Unesi zamjenski tekst.';

  @override
  String get pdfReplaceFailed => 'Zamjena nije uspjela';

  @override
  String get pdfReplaceFontNote =>
      'Font se rekonstruira što sličnije. Izvorni je font u datoteci sadržan samo djelomično i ne može se točno ponovno upotrijebiti. Duži zamjenski tekst ne prelomljuje se automatski kao u Wordu — nakon zamjene provjeri stane li sve na stranicu.';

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
          '$countString pogodaka pronađeno. Dodirni označeni pogodak kako bi ga zamijenio.',
      few:
          '$countString pogotka pronađena. Dodirni označeni pogodak kako bi ga zamijenio.',
      one: '1 pogodak pronađen. Dodirni označeni pogodak kako bi ga zamijenio.',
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
      'Novi se tekst piše preko prekrivenog mjesta. Izvorni tekst ostaje sadržan u datoteci i dalje se može pronaći i kopirati. Za trajno uklanjanje teksta koristi „Zacrnjivanje“.';

  @override
  String get pdfReplaceInfoTitle => 'Vizualna zamjena';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nema pogotka za „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nema pogotka za „$query“. Napomena: stranice $pages nemaju sloj teksta (sken) — ondje se ne može pretraživati.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Stranice $pages nemaju sloj teksta (sken) i nisu pretražene.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nZamjena zbog toga može ostati prepoznatljiva u dokumentu. Ipak zamijeniti?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Zamjena bi mogla biti uočljiva';

  @override
  String get pdfReplaceReplacementLabel => 'Zamjenski tekst';

  @override
  String get pdfReplaceSearchLabel => 'Pojam za pretraživanje';

  @override
  String get pdfReplaceSelectHitFirst => 'Prvo odaberi pogodak.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Odabrano: „$text“ (stranica $pageString';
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
  String get pdfReplaceTitle => 'Zamijeni tekst (vizualno)';

  @override
  String get pdfSaveSafTooltip => 'Spremi PDF (SAF)';

  @override
  String get pdfSaved => 'PDF spremljen.';

  @override
  String get pdfSearchButton => 'Pretraži';

  @override
  String get pdfSearchFailed => 'Pretraživanje nije uspjelo';

  @override
  String pdfSelectedElement(String label) {
    return 'Odabrano: $label';
  }

  @override
  String get pdfShareTooltip => 'Podijeli PDF';

  @override
  String get pdfShared => 'PDF je podijeljen.';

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
  String get pdfToolsCompress => 'Komprimiraj PDF';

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

    return 'Rezultat ($resultBytesString bajtova) nije manji od izvornika ($originalBytesString bajtova). Ništa nije izvezeno — izvornik ostaje bolja datoteka.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Ponovno kodiraj stranice kao slike — iskreno, s usporedbom veličine';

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

    return 'Komprimirano: $originalBytesString → $resultBytesString bajtova.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Umetni potpis';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Postavi spremljeni ili novi potpis slobodno na stranicu (nije kvalificirani potpis)';

  @override
  String get pdfToolsHowBody =>
      'Stranice se na uređaju obrađuju kao slike. Rezultat je novi PDF bez sloja teksta (stranice se ne mogu pretraživati) i bez metapodataka izvornika. Izvornik uvijek ostaje nepromijenjen.';

  @override
  String get pdfToolsHowTitle => 'Kako alati rade';

  @override
  String get pdfToolsMerge => 'Spoji PDF-ove';

  @override
  String get pdfToolsMergeSubtitle =>
      'Više PDF-ova u odabranom redoslijedu u jedan PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Spojeno: $countString PDF-ova → izrađena nova datoteka.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Postavljaj tekst, pečate i slike, upravljaj stranicama — sloj teksta ostaje sačuvan';

  @override
  String get pdfToolsProcessing =>
      'Obrada u tijeku — veliki PDF-ovi trebaju trenutak.';

  @override
  String get pdfToolsRedact => 'Pravo zacrnjivanje (redakcija)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Područja se uklanjaju kao pikseli — ne samo prebojavaju';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Potpise nacrtaj jednom i koristi ih koliko god puta želiš';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Odaberi najmanje 2 PDF-a.';

  @override
  String get pdfToolsTitle => 'PDF alati';

  @override
  String get pdfUnlock => 'Otključaj';

  @override
  String get redactApply => 'Primijeni';

  @override
  String get redactApplyExport => 'Zacrni i izvezi kao novi PDF';

  @override
  String get redactConfirmLabel => 'Zacrni';

  @override
  String get redactConfirmMessage =>
      'Označena će se područja na rasterskoj kopiji stranice trajno zacrniti kao pikseli. Rezultat je novi PDF bez sloja teksta; izvornik ostaje nepromijenjen. Provjeri rezultat prije prosljeđivanja.';

  @override
  String get redactConfirmTitle => 'Zaista zacrniti?';

  @override
  String get redactDeleteProfileTooltip => 'Izbriši profil';

  @override
  String get redactDragHint => 'Povuci područja prstom ili mišem:';

  @override
  String get redactFailed => 'Zacrnjivanje nije uspjelo';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString područjima',
      few: '$countString područjima',
      one: '1 područjem',
    );
    return 'Trenutačna područja na ovoj stranici zamijenit će se $_temp0 profila. Profili su neovisni o stranici (relativne koordinate): na stranicama drugog formata područja leže relativno jednako, ali možda prekrivaju drugi sadržaj — provjeri oznake prije zacrnjivanja.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Primijeniti profil „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name“ je oštećen';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil se nije mogao izbrisati';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Zaista izbrisati profil „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Izbrisati profil?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name“ nema područja.';
  }

  @override
  String get redactProfileNameLabel =>
      'Naziv profila (npr. kopija osobne iskaznice)';

  @override
  String get redactProfileSaveFailed => 'Profil se nije mogao spremiti';

  @override
  String get redactProfileSaveTitle => 'Spremi profil';

  @override
  String redactProfileSaved(String name) {
    return 'Profil „$name“ spremljen.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profili se nisu mogli učitati';

  @override
  String get redactProfilesNote =>
      'Profili su neovisni o stranici (relativne koordinate). Primjena zamjenjuje područja trenutačno odabrane stranice — uvijek tek nakon potvrde.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString područja',
      few: '$countString područja',
      one: '1 područje',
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

    return 'Područje $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Oznaka područja $indexString';
  }

  @override
  String get redactRemoveRegion => 'Ukloni područje';

  @override
  String get redactSaveRegionsAsProfile => 'Spremi područja kao profil';

  @override
  String get redactSavedProfiles => 'Spremljeni profili';

  @override
  String get redactTitle => 'Pravo zacrnjivanje';

  @override
  String get redactVerifyButton => 'Provjeri zacrnjivanje (kontrolna provjera)';

  @override
  String get redactVerifyCoveredTitle => 'Pojmovi prekriveni u izvorniku:';

  @override
  String get redactVerifyFailed => 'Kontrolna provjera nije uspjela';

  @override
  String get redactVerifyImportant =>
      'Važno: provjera pregledava sloj teksta. Što bi na samoj slici ostalo čitljivo, ne može vidjeti — usporedi popis pojmova gore sa slikom rezultata prije nego što ga proslijediš.';

  @override
  String get redactVerifyNoText =>
      'Ispod zacrnjenih područja nije bilo čitljivog teksta (npr. sken bez sloja teksta) — provjera teksta nije mogla provjeriti pojmove. Sam provjeri sliku rezultata.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Samo djelomično prekriveno — provjeri na slici rezultata: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Svi se prekriveni pojmovi u rezultatu više ne mogu pronaći.';

  @override
  String get redactVerifyRasterNote =>
      'Rezultat je rasterska slika bez sloja teksta — pojmovi se ondje ne mogu pretraživati ni kopirati.';

  @override
  String get redactVerifyTitle => 'Kontrolna provjera zacrnjivanja';

  @override
  String redactVerifyWarning(String terms) {
    return 'Upozorenje: ovi su pojmovi u rezultatu još pronađeni: $terms';
  }

  @override
  String get redactWhyBody =>
      'Jednostavno prebojavanje ostavlja tekst u PDF-u — on se i dalje može kopirati. Ovdje se stranica prikazuje kao slika i područja se zamjenjuju kao pikseli. Cijena: rezultat je slikovni PDF bez sloja teksta i ne može se pretraživati. Izvornik uvijek ostaje nepromijenjen.';

  @override
  String get redactWhyTitle => 'Zašto rastersko zacrnjivanje?';

  @override
  String get reminderAddButton => 'Dodaj podsjetnik';

  @override
  String get reminderAnchorContractEnd => 'Kraj ugovora';

  @override
  String get reminderAnchorFieldLabel => 'Referentna točka';

  @override
  String get reminderAnchorNoticeDay => 'Dan otkaza';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset prije datuma $anchor → nedostaje datum sidra';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset prije → podsjetnik na dan $date';
  }

  @override
  String get reminderValueFieldLabel => 'Vrijednost';

  @override
  String get reminderWholeNumberError => 'Unesi cijeli broj od 1 naviše.';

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
  String get roomsConditionUninspected => 'nije provjereno';

  @override
  String get roomsDefectCostHelper =>
      'Za obračun jamčevine pri iseljenju; prazno = nije izraženo iznosom.';

  @override
  String get roomsDefectCostInvalid => 'Neispravan iznos (npr. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Troškovi popravka (neobvezno)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Nedostatak „$title“ izbrisat će se sa svim fotografijama.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Izbrisati nedostatak?';

  @override
  String get roomsDefectDeleteTooltip => 'Izbriši nedostatak';

  @override
  String get roomsDefectDescLabel => 'Opis';

  @override
  String get roomsDefectEditTitle => 'Uredi nedostatak';

  @override
  String get roomsDefectTitleLabel => 'Opis *';

  @override
  String get roomsDefectsHeader => 'Nedostaci';

  @override
  String get roomsDeleteRoom => 'Izbriši prostoriju';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Prostorija „$name“ izbrisat će se sa svim nedostacima i fotografijama.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Izbrisati prostoriju?';

  @override
  String get roomsEmpty => 'Nema prostorija.';

  @override
  String get roomsNameLabel => 'Naziv prostorije';

  @override
  String get roomsNoDefects => 'Nema nedostataka u ovoj prostoriji.';

  @override
  String get roomsNotFound => 'Prostorija nije pronađena.';

  @override
  String get roomsPhotoImportFailed => 'Fotografija se nije mogla uvesti';

  @override
  String get roomsPhotosLoadFailed => 'Fotografije se nisu mogle učitati';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Troškovi popravka: $amount';
  }

  @override
  String get roomsRepairCostUnknown =>
      'Troškovi popravka: nisu izraženi iznosom';

  @override
  String get roomsRoom => 'Prostorija';

  @override
  String get roomsTitle => 'Prostorije i nedostaci';

  @override
  String get save => 'Spremi';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ova kutija nije pronađena (kutija $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Tuđi QR kôd (neće se izvršiti):\n$code';
  }

  @override
  String get scanHint =>
      'Drži naljepnicu kutije u okviru — kutija se otvara izravno. Radi potpuno izvanmrežno.';

  @override
  String get scanTitle => 'Skeniraj QR kôd';

  @override
  String get scanTorchTooltip => 'Svjetiljka';

  @override
  String get search => 'Pretraživanje';

  @override
  String get searchBoxGone => 'Kutija više ne postoji.';

  @override
  String get searchBoxItems => 'Sadržaj kutije';

  @override
  String get searchBoxes => 'Kutije';

  @override
  String get searchChecklist => 'Popis za provjeru';

  @override
  String get searchDocuments => 'Dokumenti';

  @override
  String get searchEmptyPrompt => 'Unesi pojam kako bi pretražio sve module.';

  @override
  String get searchEntryGone => 'Unos više ne postoji.';

  @override
  String get searchFieldLabel => 'Pretraži';

  @override
  String get searchHandovers => 'Primopredaje';

  @override
  String get searchHintExample =>
      'npr. kuhinjski aparat, ugovor o najmu, prijava prebivališta …';

  @override
  String get searchLedger => 'Knjiženja';

  @override
  String get searchLocalNote =>
      'Pretraživanje se u potpunosti odvija na ovom uređaju (FTS5 indeks). Podaci se ne šalju.';

  @override
  String get searchNoDetailPage =>
      'Za ovaj rezultat nema stranice s detaljima.';

  @override
  String searchNoResults(String query) {
    return 'Nema rezultata za „$query“.';
  }

  @override
  String get searchOther => 'Ostalo';

  @override
  String get searchSubscriptions => 'Pretplate i ugovori';

  @override
  String get searchTaskGone => 'Zadatak više ne postoji.';

  @override
  String get searchTemplateDrafts => 'Nacrti predložaka';

  @override
  String get seedItemBroadcastFee =>
      'Promijeni prijavu za pristojbu za radioteleviziju';

  @override
  String get seedItemCarInsurance =>
      'Promijeni registraciju vozila (ako ga imaš), promijeni adresu kod osiguranja';

  @override
  String get seedItemDefrostFridge => 'Odledi hladnjak, potroši smrznutu hranu';

  @override
  String get seedItemDepositReturn => 'Prati povrat jamčevine za stari stan';

  @override
  String get seedItemDepositReturnDesc =>
      'Dokumentiraj u knjizi jamčevine primopredaje.';

  @override
  String get seedItemHandoverProtocol =>
      'Zapisnik o primopredaji starog i novog stana s fotografijama i potpisom';

  @override
  String get seedItemInternet =>
      'Promijeni prijavu za internet/telefon ili sklopi novu';

  @override
  String get seedItemKeyHandoverDates =>
      'Dogovori termine primopredaje ključeva za stari/novi stan';

  @override
  String get seedItemLeaseSigned =>
      'Ugovor o najmu novog stana potpisan, jamčevina razjašnjena';

  @override
  String get seedItemMailForwarding =>
      'Postavi zahtjev za prosljeđivanje pošte kod pošte';

  @override
  String get seedItemMeterPhotos => 'Fotografiraj stanja brojila starog stana';

  @override
  String get seedItemMeterPhotosDesc =>
      'Najbolje izravno zabilježiti u modulu Primopredaja.';

  @override
  String get seedItemMovers =>
      'Rezerviraj tvrtku za selidbe/prijevoz ili organiziraj pomagače';

  @override
  String get seedItemMovingDay =>
      'Dan selidbe: prebroji kutije, QR skeniranje pri utovaru/istovaru';

  @override
  String get seedItemNamePlates =>
      'Pločice s imenom na zvonu/sandučiću, provjeri stan na nedostatke';

  @override
  String get seedItemNotifyAddress =>
      'Obavijesti poslodavca, zdravstveno osiguranje i banku o novoj adresi';

  @override
  String get seedItemPackingSupplies =>
      'Nabavi kutije, ambalažu i naljepnice; raspremi';

  @override
  String get seedItemRegistration => 'Prijava prebivališta u upravnom tijelu';

  @override
  String get seedItemRegistrationDesc =>
      'Uobičajeni rok: 14 dana nakon useljenja — provjeri lokalno.';

  @override
  String get seedItemStandingOrders =>
      'Provjeri trajne naloge i pretplate na novu adresu/troškove';

  @override
  String get seedItemTerminateOld => 'Otkaži stari stan na vrijeme';

  @override
  String get seedItemTerminateOldDesc =>
      'Provjeri rok u vlastitom ugovoru o najmu.';

  @override
  String get seedItemUnpackInventory =>
      'Sve kutije raspakirane? Izvezi inventar za osiguranje kućanstva';

  @override
  String get seedItemUtilities =>
      'Struja/plin: odjava za stari, prijava za novi stan';

  @override
  String get seedItemUtilitiesDesc =>
      'Zabilježi stanja brojila na dan primopredaje (modul Primopredaja).';

  @override
  String get seedKeyTypeBasement => 'Podrum';

  @override
  String get seedKeyTypeFlat => 'Stan';

  @override
  String get seedKeyTypeFrontDoor => 'Ulazna vrata zgrade';

  @override
  String get seedKeyTypeGarage => 'Garaža';

  @override
  String get seedKeyTypeMailbox => 'Poštanski sandučić';

  @override
  String get seedKeyTypeOther => 'Ostalo';

  @override
  String get seedRoomBalcony => 'Balkon/terasa';

  @override
  String get seedRoomBasement => 'Podrum';

  @override
  String get seedRoomBathroom => 'Kupaonica';

  @override
  String get seedRoomBedroom => 'Spavaća soba';

  @override
  String get seedRoomGarage => 'Garaža/parkirno mjesto';

  @override
  String get seedRoomHallway => 'Hodnik';

  @override
  String get seedRoomKidsRoom => 'Dječja soba';

  @override
  String get seedRoomKitchen => 'Kuhinja';

  @override
  String get seedRoomLivingRoom => 'Dnevni boravak';

  @override
  String get seedRoomOffice => 'Ured';

  @override
  String get seedRoomStorage => 'Ostava';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Postavke';

  @override
  String get settingsBackupReminderSubtitle =>
      'Napomena ako sigurnosna kopija nikada nije izrađena ili nije izrađena više od 30 dana.';

  @override
  String get settingsBackupReminderTitle =>
      'Podsjetnik na sigurnosnu kopiju na početnom zaslonu';

  @override
  String get settingsBrowserOpenFailed =>
      'Preglednik se nije mogao otvoriti — adresu gore unesi ručno.';

  @override
  String get settingsCheckUpdates => 'Provjeri ažuriranja';

  @override
  String get settingsCopyDiagnostics => 'Kopiraj dijagnostičke podatke';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopira verziju aplikacije i podatke o uređaju u međuspremnik. Ništa se ne šalje automatski.';

  @override
  String get settingsDiagnosticsCopied => 'Dijagnostički podaci kopirani.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVerzija sheme: $schemaString\nPlatforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Potpuno blokira provjeru ažuriranja: nema nikakvog pristupa internetu — ni pri „Provjeri ažuriranja“.';

  @override
  String get settingsForceOfflineTitle => 'Prisili izvanmrežni način';

  @override
  String get settingsInstalledVersion => 'Instalirana verzija';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageHint =>
      'Jezik sučelja aplikacije. „Jezik sustava“ preuzima jezik tvog uređaja ako je podržan, u suprotnom engleski.';

  @override
  String get settingsLanguageSystem => 'Jezik sustava';

  @override
  String get settingsOpenReleasePage => 'Otvori stranicu izdanja';

  @override
  String get settingsReminderLeadEmpty =>
      'Unesi barem jedno valjano vrijeme unaprijed.';

  @override
  String get settingsReminderLeadHelper =>
      'Npr. „14,3“ = 14 i 3 dana prije roka. Koriste se neprecizni alarmi (nije točna budilica), podsjetnici stižu oko 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Unesi samo cijele brojeve odvojene zarezom — nije spremljeno.';

  @override
  String get settingsReminderLeadLabel =>
      'Vrijeme podsjetnika unaprijed (dani, odvojeni zarezom)';

  @override
  String get settingsReminderLeadSaved => 'Vrijeme unaprijed spremljeno.';

  @override
  String get settingsSectionAppearance => 'Izgled';

  @override
  String get settingsSectionDiagnostics => 'Dijagnostika';

  @override
  String get settingsSectionPhotos => 'Fotografije';

  @override
  String get settingsSectionReminders => 'Podsjetnici';

  @override
  String get settingsSectionUpdates => 'Ažuriranja';

  @override
  String get settingsStripExifSubtitle =>
      'Uklanja, između ostalog, GPS položaje iz uvezenih fotografija. Može se promijeniti po fotografiji u dijalogu uvoza.';

  @override
  String get settingsStripExifTitle => 'Ukloni EXIF podatke pri uvozu (zadano)';

  @override
  String get settingsThemeDark => 'Tamno';

  @override
  String get settingsThemeLight => 'Svijetlo';

  @override
  String get settingsThemeSystem => 'Zadano sustava';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Dostupna je verzija $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Dostupna je verzija $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Provjera ažuriranja blokirana je prisilnim izvanmrežnim načinom.';

  @override
  String get settingsUpdateCheckFailed =>
      'Provjera trenutačno nije moguća (nema mreže ili poslužitelj nije dostupan) — aplikacija izvanmrežno normalno radi dalje.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikacija radi potpuno izvanmrežno. Samo provjera ažuriranja koristi internet: preuzima malu datoteku s verzijom i uspoređuje verziju — s tvog se uređaja ne šalju podaci. Ažuriranja preuzimaš sam putem stranice izdanja; aplikacija ništa ne instalira sama.';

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
  String get signBackToCheck => 'Natrag na provjeru';

  @override
  String get signBothRequired =>
      'Potrebna su oba potpisa (potpiši ispravno, ne samo dodirni).';

  @override
  String get signChooseTitle => 'Odaberi potpis';

  @override
  String get signClearSignature => 'Izbriši potpis';

  @override
  String get signConfirmMessage =>
      'Nakon potpisivanja zapisnik je zaključan i više se ne može mijenjati. Lanac hash vrijednosti se zamrzava. Ispravci su nakon toga mogući samo kao nova verzija.';

  @override
  String get signConfirmTitle => 'Potpisati primopredaju?';

  @override
  String signCreatedOn(String date) {
    return 'Izrađeno $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Potpis „$name“ izbrisat će se sa svojim datotekama. Već izrađeni PDF-ovi ostaju nepromijenjeni.';
  }

  @override
  String get signDeleteTitle => 'Izbrisati potpis?';

  @override
  String get signDeleteTooltip => 'Izbriši potpis';

  @override
  String get signDeleted => 'Potpis izbrisan.';

  @override
  String get signDisclaimerShort =>
      'Potpisi su jednostavni elektronički potpisi, a ne kvalificirani elektronički potpis prema eIDAS-u. Lanac hash vrijednosti čini naknadne izmjene prepoznatljivima.';

  @override
  String get signDisclaimerTime =>
      'Napomena: vremenski podaci potječu iz sata uređaja i nisu zaštićeni od krivotvorenja. Potpisi nisu kvalificirani elektronički potpis prema eIDAS-u.';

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
      'Još nema spremljenog potpisa.\nNacrtaj potpis i koristi ga koliko god puta želiš za umetanje u PDF-ove.';

  @override
  String get signFileMissing => 'Datoteka nedostaje!';

  @override
  String get signImageNote =>
      'Potpis se umeće kao slika. To nije digitalni (kriptografski) potpis.';

  @override
  String get signIncompleteText =>
      'Ove stavke još nedostaju. Sada se možeš vratiti na provjeru ili svjesno ipak potpisati.';

  @override
  String get signIncompleteTitle => 'Zapisnik je još nepotpun';

  @override
  String get signInfoBody =>
      'Nacrtaj jednom, postavljaj na PDF stranice koliko god puta želiš. Sprema se samo crtež poteza (prozirno) — to nije kvalificirani elektronički potpis prema eIDAS-u.';

  @override
  String get signInfoTitle => 'Čemu služe spremljeni potpisi?';

  @override
  String get signIntro =>
      'Obje strane potpisuju izravno na uređaju. Nakon toga izračunava se lanac hash vrijednosti i primopredaja se zaključava.';

  @override
  String signLandlordSignature(String name) {
    return 'Potpis najmodavca ($name)';
  }

  @override
  String get signNameHint => 'npr. Moje ime';

  @override
  String get signNameLabel => 'Naziv potpisa';

  @override
  String get signNameRequired => 'Unesi naziv za potpis.';

  @override
  String get signNavSubtitleSigned =>
      'Provjeri potpise i lanac hash vrijednosti';

  @override
  String get signNavSubtitleUnsigned =>
      'Najmoprimac i najmodavac potpisuju, lanac hash vrijednosti se zamrzava';

  @override
  String get signNoneYetLong =>
      'Još nema spremljenog potpisa — prvo izradi jedan pod „Spremljeni potpisi“.';

  @override
  String get signNoneYetShort =>
      'Još nema spremljenog potpisa — prvo izradi jedan.';

  @override
  String get signNowButton => 'Potpiši sada i zaključaj';

  @override
  String get signPadLabel => 'Potpis';

  @override
  String get signPlaceTitle => 'Postavi potpis';

  @override
  String get signRenderFailed => 'Potpis se nije mogao prikazati.';

  @override
  String get signSaved => 'Potpis spremljen.';

  @override
  String get signSavedFile => 'Potpis spremljen (SVG datoteka)';

  @override
  String get signSavedTitle => 'Spremljeni potpisi';

  @override
  String get signSignedSubtitle => 'Ova je primopredaja zaključana.';

  @override
  String get signSignedTitle => 'Potpisano';

  @override
  String get signSigningButton => 'Potpisivanje …';

  @override
  String get signSuccess => 'Primopredaja potpisana i zaključana.';

  @override
  String signTenantSignature(String name) {
    return 'Potpis najmoprimca ($name)';
  }

  @override
  String get signTitle => 'Potpisivanje';

  @override
  String get signUndoStroke => 'Poništi posljednji potez';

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
      other: '$wordsString riječi',
      few: '$wordsString riječi',
      one: '1 riječ',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString redaka',
      few: '$linesString retka',
      one: '1 redak',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 znakova';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ će se trajno izbrisati.';
  }

  @override
  String get storageDeleteExportTitle => 'Izbrisati izvoz?';

  @override
  String get storageDeleteExportTooltip => 'Izbriši izvoz';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ će se trajno izbrisati. To se ne može poništiti.';
  }

  @override
  String get storageDeleteFileTitle => 'Izbrisati datoteku?';

  @override
  String get storageDeleteFileTooltip => 'Izbriši datoteku';

  @override
  String get storageEmptyReport => 'Nema dostupnog izvješća.';

  @override
  String get storageExportsSection => 'Izvozi';

  @override
  String get storageHealthSubtitle =>
      'Proširena provjera: baza podataka, indeks pretraživanja, datoteke, lanci hash vrijednosti, dopuštenja, status ažuriranja i izvanmrežni status. Samo za čitanje; popravci samo na izričitu radnju.';

  @override
  String get storageIntegrityError => 'Integritet baze podataka: POGREŠKA';

  @override
  String get storageIntegrityNote =>
      'Provjereno pomoću PRAGMA integrity_check. Pri pogreškama obnovi sigurnosnu kopiju iz ispravne datoteke.';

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
      other: '$countString medijskih datoteka',
      few: '$countString medijske datoteke',
      one: '1 medijska datoteka',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nema datoteka izvoza.';

  @override
  String get storageNoOrphans => 'Nisu pronađene datoteke bez vlasnika.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString datoteka bez reference',
      few: '$countString datoteke bez reference',
      one: '1 datoteka bez reference',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ove datoteke nijedan unos više ne koristi. Brisanje je trajno.';

  @override
  String get storageOrphansSection =>
      'Medijske datoteke bez reference (bez vlasnika)';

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
    return '(≈ $amount/mjesečno)';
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
  String get subCycleMonthly => 'mjesečno';

  @override
  String get subCycleQuarterly => 'tromjesečno';

  @override
  String get subCycleWeekly => 'tjedno';

  @override
  String get subCycleYearly => 'godišnje';

  @override
  String get subDeadlinePassedSuffix => ' — rok je prošao!';

  @override
  String subDeleteMessage(String title) {
    return 'Pretplata „$title“ će se izbrisati.';
  }

  @override
  String get subDeleteTitle => 'Izbrisati pretplatu?';

  @override
  String get subEditTitle => 'Uredi pretplatu';

  @override
  String get subEmpty =>
      'Nisu zabilježene pretplate ni ugovori.\nUnesi svoje tekuće ugovore kako bi pratio mjesečne i godišnje troškove te otkazne rokove.';

  @override
  String get subFab => 'Pretplata';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Pretplata „$title“ označit će se kao otkazana i više se ne ubraja u mjesečno opterećenje.';
  }

  @override
  String get subMarkCancelledTitle => 'Označiti kao otkazano?';

  @override
  String get subMarkCancelledTooltip => 'Označi kao otkazano';

  @override
  String get subMonthlyTotalTitle => 'Mjesečno opterećenje svih pretplata';

  @override
  String get subNextRenewalLabel => 'Sljedeće produljenje / kraj ugovora';

  @override
  String get subNotFound => 'Pretplata nije pronađena.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Otkaz najkasnije: $deadline (produljenje: $renewal)';
  }

  @override
  String get subNoticePeriodHelper => '„Otkazati do“ = produljenje minus rok.';

  @override
  String subPerYear(String amount) {
    return 'godišnje: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Procjena: $monthly mjesečno · $yearly godišnje';
  }

  @override
  String get subProviderLabel => 'Pružatelj';

  @override
  String subRenewalSuffix(String date) {
    return '\nProduljenje: $date';
  }

  @override
  String get subTitle => 'Pretplate i ugovori';

  @override
  String get termAidCatAll => 'Svi';

  @override
  String get termAidCatBehoerde => 'Upravna tijela i potvrde';

  @override
  String get termAidCatGeld => 'Novac i jamčevina';

  @override
  String get termAidCatUebergabe => 'Primopredaja';

  @override
  String get termAidCatUmzug => 'Selidba i logistika';

  @override
  String get termAidCatVertrag => 'Ugovor i otkaz';

  @override
  String get termAidDisclaimer =>
      'Kratke smjernice za svakodnevicu — nije pravni savjet.';

  @override
  String get termAidEntrySubtitle =>
      'Njemački stručni pojmovi prevedeni i kratko objašnjeni';

  @override
  String get termAidExplanationLabel => 'Objašnjenje na njemačkom';

  @override
  String get termAidGermanLabel => 'Njemački pojam';

  @override
  String get termAidIntro =>
      'Njemački stručni pojmovi vezani uz najam i selidbu — prevedeni i kratko objašnjeni, kako bi mogao ispravno razvrstati pisma, ugovore i dokumente.';

  @override
  String get termAidNoResults => 'Pojam nije pronađen.';

  @override
  String get termAidSearchHint => 'Pretraži pojam …';

  @override
  String get termAidTitle => 'Pomoć s njemačkim pojmovima';

  @override
  String tplAddEntry(String label) {
    return '$label: dodaj unos';
  }

  @override
  String get tplAddItem => 'Dodaj stavku';

  @override
  String get tplAlignCenter => 'U sredini';

  @override
  String get tplAlignLeft => 'Lijevo';

  @override
  String get tplApply => 'Primijeni';

  @override
  String get tplChangeDesign => 'Promijeni dizajn';

  @override
  String get tplChoosePhoto => 'Odaberi fotografiju';

  @override
  String get tplContinueToForm => 'Nastavi na obrazac';

  @override
  String get tplContinueToText => 'Nastavi na tekst';

  @override
  String get tplCreatePdf => 'Izradi PDF';

  @override
  String get tplCustomRateHint => 'npr. 8,5';

  @override
  String get tplCustomRateLabel => 'Vlastita stopa (u postocima)';

  @override
  String get tplDesignIntro =>
      'Prvo odaberi dizajn. Kasnije ga možeš promijeniti s istim podacima.';

  @override
  String get tplDocumentGone => 'Ovaj dokument više ne postoji.';

  @override
  String get tplDocumentNotFound => 'Dokument nije pronađen';

  @override
  String get tplDocumentTextLabel => 'Tekst dokumenta (slobodno uređiv)';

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
  String get tplExportCancelled => 'Izvoz prekinut.';

  @override
  String get tplFillAtLeastOneItem => 'Ispuni barem jednu stavku.';

  @override
  String tplFillField(String label) {
    return 'Ispuni „$label“.';
  }

  @override
  String get tplFullTextNote => 'U PDF se uvijek preuzima cijeli tekst.';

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
  String get tplItemUnitPrice => 'Jedinična cijena';

  @override
  String get tplItems => 'Stavke';

  @override
  String get tplPdfSaved => 'PDF spremljen.';

  @override
  String get tplPdfSavedToVault => 'PDF spremljen u trezor.';

  @override
  String get tplPdfShared => 'PDF je podijeljen.';

  @override
  String get tplPhotoTaken => 'Fotografija preuzeta.';

  @override
  String get tplRemoveEntry => 'Ukloni unos';

  @override
  String get tplRemoveItem => 'Ukloni stavku';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Nedostaje obvezno polje: $label';
  }

  @override
  String get tplReset => 'Poništi';

  @override
  String get tplSaveToVault => 'Spremi u trezor';

  @override
  String get tplSaveToVaultAgain => 'Ponovno spremi u trezor';

  @override
  String get tplSavedInVaultBanner => 'Ovaj je PDF spremljen u trezoru.';

  @override
  String get tplShare => 'Podijeli';

  @override
  String get tplSmallBusinessNote => 'Mali poduzetnik (§ 19 UStG): bez PDV-a.';

  @override
  String get tplStepDesign => 'Dizajn';

  @override
  String get tplStepForm => 'Obrazac';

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
  String get tplTypoAccentColor => 'Boja naglaska / trake zaglavlja';

  @override
  String get tplTypoBodyText => 'Tekst odlomka';

  @override
  String get tplTypoBodyWeight => 'Debljina teksta';

  @override
  String get tplTypoCustomColorLabel => 'Vlastita boja (Hex, npr. 37474F)';

  @override
  String get tplTypoDefault => 'Standardno';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dizajn: $name — izmjene se spremaju s nacrtom.';
  }

  @override
  String get tplTypoFontFamily => 'Obitelj fontova';

  @override
  String get tplTypoFontSizeTotal => 'Ukupna veličina fonta';

  @override
  String get tplTypoHeaderAlign => 'Poravnanje zaglavlja';

  @override
  String get tplTypoHeadingLetterSpacing => 'Razmak slova naslova';

  @override
  String get tplTypoHeadingWeight => 'Debljina naslova';

  @override
  String get tplTypoHeadings => 'Naslovi';

  @override
  String get tplTypoLineSpacing => 'Prored';

  @override
  String get tplTypoOverflowWarning =>
      'Napomena: odabrana je veličina vrlo velika. Dugi odjeljci zbog toga mogu teći na daljnje stranice ili prelijevati u fiksnim rasporedima (bočna traka / traka zaglavlja) — pregled prikazuje rezultat nepromijenjen.';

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
  String get unitDays => 'Dani';

  @override
  String get unitMonths => 'Mjeseci';

  @override
  String get unitWeeks => 'Tjedni';

  @override
  String get vaultCategoryContract => 'Ugovor';

  @override
  String get vaultCategoryIdCopy => 'Osobna iskaznica/kopija';

  @override
  String get vaultCategoryInsurance => 'Osiguranje';

  @override
  String get vaultCategoryInvoice => 'Račun';

  @override
  String get vaultCategoryOther => 'Ostalo';

  @override
  String get vaultCategoryWarranty => 'Jamstvo';

  @override
  String get vaultCreateImportFile => 'Uvezi datoteku';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Stavi postojeću datoteku (PDF, slika, tekst …) u trezor';

  @override
  String get vaultCreateNewTextDoc => 'Novi tekstni dokument';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Piši u uređivaču — s oblikovanjem, tablicama i slikama, u svakom trenutku ponovno uređivo';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · otkazati do $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · završava $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · podsjetnik uključen';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Podaci za hitne slučajeve kao PDF za ispis';

  @override
  String get vaultEmptyCategory => 'Nema dokumenata u ovoj kategoriji.';

  @override
  String get vaultEmptyDocuments =>
      'Još nema dokumenata u trezoru.\nDokumenti se uvoze odabirom datoteke i ostaju na uređaju.';

  @override
  String get vaultFilterAll => 'Svi';

  @override
  String get vaultNotes => 'Bilješke';

  @override
  String get vaultNotificationsNotAllowed =>
      'Obavijesti nisu dopuštene — rok ostaje vidljiv u aplikaciji, ali podsjetnik ne stiže.';

  @override
  String get vaultPdfToolsTile => 'PDF alati';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Spajanje, komprimiranje, umetanje potpisa, pravo zacrnjivanje';

  @override
  String get vaultSaving => 'Spremanje …';

  @override
  String get vaultShare => 'Podijeli';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle =>
      'Mjesečni/godišnji troškovi i otkazni rokovi';

  @override
  String get vaultTitle => 'Trezor i rokovi';

  @override
  String get vaultTitleRequired => 'Unesi naslov';

  @override
  String get vaultUnitLabel => 'Jedinica';

  @override
  String get csvAddColumn => 'Dodaj stupac';

  @override
  String get csvAddRow => 'Dodaj redak';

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
  String get csvDeleteColumn => 'Izbriši stupac';

  @override
  String get csvDeleteRow => 'Izbriši redak';

  @override
  String get csvEditorTitle => 'Uređivač tablica';

  @override
  String get csvExportCsv => 'Izvezi kao CSV';

  @override
  String get csvExportPdf => 'Izvezi kao PDF';

  @override
  String get csvFilterHint => 'Filtar (filtriraj retke)';

  @override
  String get csvFormulaHint =>
      'Napomena: Sadržaj koji počinje s =, +, - ili @ neutralizira se kao tekst pri izvozu.';

  @override
  String get csvFormulaWarning =>
      'Neke ćelije počinju s =, +, - ili @. Pri spremanju i izvozu neutraliziraju se kao tekst kako ih programi za proračunske tablice ne bi izvršili kao formule.';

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

    return 'Razdjelnik: $delimiter · Kodiranje: $encoding · $rowsString redaka · $colsString stupaca';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pregled je ograničen na prvih $countString redaka.';
  }

  @override
  String get csvSortAsc => 'Sortiraj uzlazno';

  @override
  String get csvSortDesc => 'Sortiraj silazno';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tablica ima $cellsString ćelija — uređivač podržava najviše $maxString ćelija.';
  }

  @override
  String get docEditRaw => 'Uredi sirovi tekst';

  @override
  String get docFind => 'Pretraživanje';

  @override
  String get docFindHint => 'Tekst za pretraživanje';

  @override
  String get docFindNext => 'Sljedeće';

  @override
  String get docFindPrevious => 'Prethodno';

  @override
  String get docNoMatches => 'Nema podudaranja';

  @override
  String get docReplace => 'Zamijeni';

  @override
  String get docReplaceAll => 'Zamijeni sve';

  @override
  String get docReplaceHint => 'Zamjena';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Izvršeno je $countString zamjena.';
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
      'Dodirnite blok da biste uredili njegov tekst. Oblikovanje i slike ostaju sačuvani.';

  @override
  String get docxStructListItem => 'Stavka popisa';

  @override
  String get docxStructParagraph => 'Odlomak';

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

    return 'Tablica ($rowsString redaka, $colsString stupaca)';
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

    return 'Dokument ima $paragraphsString odlomaka — uređivač strukture podržava najviše $maxString odlomaka.';
  }

  @override
  String get errCsvUnclosedQuote => 'CSV datoteka sadrži nezatvoreni navodnik.';

  @override
  String get errTextOddUtf16Length =>
      'Tekstna datoteka je oštećena (neparan broj bajtova za UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Jedan unos u arhivi je prevelik.';

  @override
  String get errZipInvalid => 'Arhiva nije valjani ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Arhiva ima sumnjiv omjer kompresije i odbijena je.';

  @override
  String get errZipTooLarge => 'Arhiva je ukupno prevelika.';

  @override
  String get errZipTooManyEntries => 'Arhiva sadrži previše unosa.';

  @override
  String get errZipUnsafeName =>
      'Arhiva sadrži nesiguran naziv datoteke i odbijena je.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodiranje: $encoding · Završetak retka: $lineEnding · Verzija $versionString';
  }

  @override
  String get extDocImportedLabel => 'Uvezeno';

  @override
  String get extDocLegacyFormat =>
      'Ovaj stari format (.doc/.odt) može se samo pohraniti i dijeliti. Da biste ga uredili, prvo ga pretvorite u moderan format (npr. DOCX).';

  @override
  String get extDocLegacyTitle => 'Stari format — samo prikaz';

  @override
  String get extDocOpenEditor => 'Otvori u uređivaču (kodiranje se zadržava)';

  @override
  String get extDocProvenanceTitle => 'Podrijetlo';

  @override
  String get extDocReadFailed => 'Datoteka se nije mogla pročitati.';

  @override
  String get extDocRedo => 'Ponovi';

  @override
  String get extDocSaveBackFailed =>
      'Spremanje natrag u izvornik nije uspjelo — spremljena je kopija u trezoru.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nema dopuštenja za pisanje u izvornik — spremljena je kopija u trezoru.';

  @override
  String get extDocSaveToOriginal => 'Spremi u izvornik';

  @override
  String get extDocSavedToOriginal => 'Spremljeno u izvornik i u trezor.';

  @override
  String get extDocTooLarge => 'Datoteka je prevelika za otvaranje.';

  @override
  String get extDocTooLargeForEditor => 'Datoteka je prevelika za uređivač.';

  @override
  String get extDocUndo => 'Poništi';

  @override
  String get extDocUnsupported =>
      'Ovaj format može se samo pohraniti i dijeliti.';

  @override
  String get extDocVersionLabel => 'Verzija';
}
