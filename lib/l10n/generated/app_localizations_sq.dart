// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get add => 'Shto';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Për $countString dorëzim(e), nuk ka hash-e përbërësish (të dhëna të vjetra) — aty vlen vetëm rezultati i përgjithshëm i zinxhirit.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Përbërës(i) që devijon(jnë): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Dorëzimi $label ($id): zinxhiri NUK përputhet.';
  }

  @override
  String get auditChainNone =>
      'Nuk ka dorëzime të nënshkruara — asgjë për të kontrolluar.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Të gjitha $totalString dorëzimet e nënshkruara u verifikuan (hash-i i zinxhirit dhe, ku ka, hash-et e përbërësve përputhen).';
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

    return '$okString nga $totalString dorëzime të nënshkruara u verifikuan, $failuresString me devijim/gabim. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dorëzim(e) të nënshkruara janë të disponueshme, por verifikimi nuk ishte i disponueshëm në këtë kontekst.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Dorëzimi $id: verifikimi dështoi ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Kontrolli i integritetit nuk mund të kryhej ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Për më tepër $countString shkelje të çelësave të huaj (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check nuk dha asnjë rezultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: “ok” (fjalë për fjalë). PRAGMA foreign_key_check: asnjë shkelje. Versioni i skemës $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Rikthe një kopje rezervë nga një skedar i paprekur.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check raportoi: $violations';
  }

  @override
  String get auditFilesClean =>
      'Nuk ka skedarë jetimë dhe as skedarë që mungojnë.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString regjistrim(e) të bazës së të dhënave pa skedar (që mungojnë): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString skedar(ë) jetimë pa regjistrim në bazën e të dhënave. ';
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

    return '$onDiskString skedar(ë) në dosjen e medias, $referencedString shtigje të referuara, $thumbnailsString miniaturë(a) (të nxjerra, pa referencë të vetën). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString rresht(a) indeksi i referohen regjistrimeve që nuk ekzistojnë më (rezultate të vjetruara kërkimi janë të mundshme).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Komanda FTS5 “integrity-check” raportoi një gabim.';

  @override
  String get auditFtsIntegrityOk =>
      'Komanda FTS5 “integrity-check” u ekzekutua me sukses (struktura e brendshme e indeksit në rregull).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Komanda FTS5 “integrity-check” nuk mbështetet nga versioni i përfshirë i SQLite — në vend të saj u kontrollua krahasimi i referencave më poshtë.';

  @override
  String get auditFtsMissing =>
      'Tabela FTS5 “search_index” nuk ekziston — kërkimi me tekst të plotë kthehet te kërkimi më i ngadaltë LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Asnjë rresht indeksi nuk i referohet regjistrimeve të fshira.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Rreshta indeksi: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Të gjitha $totalString skedarët me hash të ruajtur u kontrolluan (nuk nevojitej reduktim me mostër).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString skedar(ë) NUK përputhen me hash-in e ruajtur ose mungojnë: $list';
  }

  @override
  String get auditHashesNone =>
      'Nuk ka skedarë me SHA-256 të ruajtur — asgjë për të kontrolluar.';

  @override
  String get auditHashesOkSuffix =>
      'Të gjitha hash-et e kontrolluara përputhen.';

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

    return 'Mostër prej $checkedString skedarësh (nga $totalString skedarë me hash të ruajtur; e kufizuar në $limitString për arsye performance, përzgjedhja sipas rendit të shtegut — $restString skedarët e mbetur nuk ishin pjesë e mostrës).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '“Detyro modalitetin offline” është AKTIV: kontrolli i përditësimeve është plotësisht i bllokuar, nuk ndodh asnjë akses në internet.';

  @override
  String get auditOfflineNotForced =>
      '“Detyro modalitetin offline” është JOAKTIV: përdorimi i vetëm i rrjetit nga aplikacioni mbetet kontrolli opsional i përditësimeve; të gjitha funksionet punojnë offline.';

  @override
  String get auditPermBootPurpose =>
      'Riplanifiko kujtesat pas rinisjes së pajisjes.';

  @override
  String get auditPermCameraPurpose => 'Skanimi QR dhe fotot në aplikacion.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString leje janë deklaruar në manifest. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Vetëm për kontrollin e përditësimeve (skedar i vogël versioni).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Nuk mund të kontrollohet veçmas gjatë ekzekutimit (nuk ka mekanizëm të disponueshëm) — vetëm e deklaruar.';

  @override
  String get auditPermNotificationsPurpose => 'Kujtesa lokale për afatet.';

  @override
  String get auditPermRuntimeDenied =>
      'Statusi gjatë ekzekutimit: NUK është dhënë.';

  @override
  String get auditPermRuntimeGranted =>
      'Statusi gjatë ekzekutimit: është dhënë.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Statusi gjatë ekzekutimit nuk mund të pyetet këtu.';

  @override
  String get auditPermRuntimeUnknown =>
      'Statusi gjatë ekzekutimit nuk mund të përcaktohet.';

  @override
  String get auditPermVibratePurpose => 'Dridhje te njoftimet.';

  @override
  String get auditReasonHashDiffers => 'Hash-i devijon';

  @override
  String get auditReasonMissing => 'Skedari mungon';

  @override
  String get auditReasonUnreadable => 'i palexueshëm';

  @override
  String get auditSourceDefectPhoto => 'Foto defekti';

  @override
  String get auditSourceMeterPhoto => 'Foto matësi';

  @override
  String get auditSourceMoveCasePhoto => 'Foto kthimi/dëmtimi';

  @override
  String get auditSourceSignature => 'Nënshkrimi i ruajtur (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument i kasafortës';

  @override
  String get auditTitleDbIntegrity => 'Integriteti i bazës së të dhënave';

  @override
  String get auditTitleFileHashes => 'Hash-et e skedarëve (SHA-256)';

  @override
  String get auditTitleFiles => 'Krahasimi i skedarëve';

  @override
  String get auditTitleFts => 'Indeksi i kërkimit (FTS5)';

  @override
  String get auditTitleHashChain => 'Zinxhiri hash i dorëzimeve të nënshkruara';

  @override
  String get auditTitleOfflineMode => 'Modaliteti offline';

  @override
  String get auditTitlePermissions => 'Lejet';

  @override
  String get auditTitleUpdateCheck => 'Kontrolli i fundit i përditësimeve';

  @override
  String get auditUpdateNotStored =>
      'Nuk është ruajtur: aplikacioni aktualisht nuk e ruan përgjithmonë kohën dhe rezultatin e kontrollit të përditësimeve — rezultati është i dukshëm vetëm gjatë seancës aktuale te Cilësimet (“Kontrollo për përditësime”). Prandaj një kohë më e hershme nuk mund të shfaqet me ndershmëri.';

  @override
  String get backup => 'Kopje rezervë';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString regjistrime',
      one: '1 regjistrim',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Konfirmo më poshtë: fjalëkalimi i humbur = kopja rezervë e humbur.';

  @override
  String get backupContinue => 'Vazhdo';

  @override
  String get backupContinueWithout => 'Vazhdo pa të';

  @override
  String get backupCreateFull => 'Krijo kopje rezervë të plotë të enkriptuar';

  @override
  String get backupCreatePartial =>
      'Krijo kopje rezervë të pjesshme të enkriptuar';

  @override
  String get backupEnterPasswordFirst =>
      'Shkruaj fillimisht fjalëkalimin e kopjes rezervë.';

  @override
  String get backupExportCancelled =>
      'Kopja rezervë ndodhet në dosjen e aplikacionit (eksporti u anulua).';

  @override
  String get backupFailed => 'Kopja rezervë dështoi';

  @override
  String get backupFreeSpaceNote =>
      'Para krijimit, kontrollo që në destinacion të ketë mjaftueshëm hapësirë të lirë — hapësira e lirë nuk mund të pyetet me besueshmëri nga brenda aplikacionit.';

  @override
  String get backupFromNewerVersion =>
      'Kjo kopje rezervë vjen nga një version më i ri i aplikacionit. Përditëso fillimisht aplikacionin — asgjë nuk është ndryshuar.';

  @override
  String get backupFullSelectionNote =>
      'U zgjodhën të gjitha zonat: do të krijohet një kopje rezervë e plotë.';

  @override
  String get backupLoadingOverview => 'Po lexohet inventari …';

  @override
  String get backupLossCheckbox =>
      'E kuptoj: nëse humbas fjalëkalimin, kopja rezervë humbet përfundimisht.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor nuk ruan asgjë në serverë. Kopja rezervë e enkriptuar është e vetmja mbrojtje. Pa fjalëkalimin, askush nuk mund ta hapë kopjen rezervë — as mbështetja. Fjalëkalimi i humbur = kopja rezervë e humbur.';

  @override
  String get backupNoCloudTitle => 'Pa kopje rezervë në re';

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

    return '$area: $recordsString regjistrime, $mediaString skedarë media ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Baza e të dhënave: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Hapësira e vlerësuar e nevojshme për përzgjedhjen: $size (vlerësim)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Hapësira e vlerësuar e nevojshme për përzgjedhjen: $size (vlerësim, kufi i sipërm — një kopje rezervë e pjesshme zakonisht është më e vogël)';
  }

  @override
  String get backupOverviewLoadFailed => 'Përmbledhja nuk mund të ngarkohej';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versioni i aplikacionit $appVersion · Skema e bazës së të dhënave $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Zonat $areas u rikthyen nga kopja rezervë. Të gjitha zonat e tjera janë të pandryshuara. Nuk ka nevojë të rinisësh aplikacionin.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Rikthimi i pjesshëm përfundoi';

  @override
  String get backupPartialSelectionNote =>
      'Kopje rezervë e pjesshme: vetëm zonat e zgjedhura futen në kopjen rezervë; gjatë rikthimit, të gjitha zonat e tjera mbeten të pandryshuara.';

  @override
  String get backupPasswordLabel =>
      'Fjalëkalimi i kopjes rezervë (min. 10 karaktere)';

  @override
  String get backupPasswordRepeatLabel => 'Përsërit fjalëkalimin';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Fuqia e fjalëkalimit: $strengthString nga 4';
  }

  @override
  String get backupPasswordsMismatch => 'Fjalëkalimet nuk përputhen.';

  @override
  String get backupPickFile =>
      'Zgjidh skedarin e kopjes rezervë dhe shiko parapamjen';

  @override
  String get backupRestoreAborted =>
      'Rikthimi u anulua — asgjë nuk është ndryshuar.';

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

    return 'Shpërngulje: $movesString, Dokumente: $documentsString, Skedarë media: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Të dhënat e tua ekzistuese nuk u zëvendësuan.';

  @override
  String get backupRestoreDoneMessage =>
      'Mbyll tani aplikacionin plotësisht dhe rinise atë, që baza e të dhënave e rikthyer të hapet.';

  @override
  String get backupRestoreDoneTitle => 'Rikthimi përfundoi';

  @override
  String get backupRestoreFullNote =>
      'Të dhënat e tua aktuale do të ruhen fillimisht në dosjen e aplikacionit dhe pastaj do të zëvendësohen nga kopja rezervë. ';

  @override
  String get backupRestoreFullTitle => 'Të rikthehet kopja rezervë?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Krijuar më $createdAt\nVersioni i aplikacionit $appVersion, Skema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Shënim: po vazhdohet pa një kopje sigurie.';

  @override
  String get backupRestoreOperation => 'Rikthimi';

  @override
  String get backupRestorePartialNote =>
      'Vetëm zonat e përfshira do të zëvendësohen; të gjitha të dhënat e tjera mbeten të pandryshuara. ';

  @override
  String get backupRestorePartialTitle =>
      'Të rikthehet kopja rezervë e pjesshme?';

  @override
  String get backupRestorePasswordLabel => 'Fjalëkalimi i kopjes rezervë';

  @override
  String get backupRestoreSafetyOffer =>
      'Më parë, do të ofrohet një kopje rezervë sigurie e inventarit tënd aktual.';

  @override
  String get backupRestoreScopeFull => 'Kopje rezervë e plotë';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Fusha: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Kopje rezervë e pjesshme ($areas)';
  }

  @override
  String get backupRestoreSection => 'Rikthe kopjen rezervë';

  @override
  String get backupSafetyCreated =>
      'Një kopje rezervë sigurie e inventarit tënd aktual u krijua në dosjen e aplikacionit.';

  @override
  String get backupSafetyPasswordLabel =>
      'Fjalëkalimi për kopjen rezervë të sigurisë';

  @override
  String get backupSafetyText =>
      'Para rikthimit, inventari yt aktual mund të ruhet si një kopje rezervë e plotë më vete (emri i skedarit përmban “sicherheit”). Kjo lejon zhbërjen e rikthimit.';

  @override
  String get backupSafetyTitle => 'Të krijohet kopje rezervë sigurie?';

  @override
  String get backupSaveAndContinue => 'Ruaj & vazhdo';

  @override
  String get backupSaved =>
      'Kopja rezervë u ruajt. Mbaje skedarin dhe fjalëkalimin veçmas dhe në një vend të sigurt.';

  @override
  String get backupSelectAreaRequired => 'Zgjidh të paktën një zonë.';

  @override
  String get backupShared => 'Kopja rezervë u nda.';

  @override
  String get backupSignatureNote =>
      'Shënim për nënshkrimin: vetë aplikacioni nuk mund të dallojë me besueshmëri nëse ky instalim është një version prove apo një version i nënshkruar rregullisht. Nëse ky instalim është ende një version prove, një version i mëvonshëm i nënshkruar rregullisht nuk mund të instalohet thjesht mbi të — në atë rast, krijo fillimisht një kopje rezervë, çinstalo versionin e vjetër dhe rikthe kopjen rezervë në versionin e ri.';

  @override
  String get backupStep1Overview => 'Hapi 1: Përmbledhja';

  @override
  String get backupStep2Areas => 'Hapi 2: Zgjidh zonat';

  @override
  String get backupStep3Password => 'Hapi 3: Fjalëkalimi';

  @override
  String get backupStep4Create => 'Hapi 4: Krijo & eksporto';

  @override
  String get backupTitle => 'Kopja rezervë & Rikthimi';

  @override
  String get backupUnderstood => 'E kuptova';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Fjalëkalim i gabuar ose skedar i dëmtuar — asgjë nuk është ndryshuar.';

  @override
  String get boxAddItem => 'Shto send';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sende',
      one: '1 send',
    );
    return 'Kutia do të fshihet përfundimisht me $_temp0. Numri i kutisë nuk do të ripërdoret.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Të fshihet kutia $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Fshi kutinë';

  @override
  String get boxHistoryEmpty => 'Ende nuk janë regjistruar ndryshime statusi.';

  @override
  String get boxHistoryError => 'Historiku nuk mund të ngarkohej.';

  @override
  String get boxHistoryLoading => 'Po ngarkohet historiku …';

  @override
  String boxItemDeleteMessage(String name) {
    return '“$name” do të hiqet nga kutia.';
  }

  @override
  String get boxItemDeleteTitle => 'Të fshihet sendi?';

  @override
  String get boxItemDeleteTooltip => 'Fshi sendin';

  @override
  String boxItemDisassembly(String note) {
    return '\nÇmontimi: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Çmontimi (opsional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nGjerësia e derës: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Gjerësia e derës (cm, opsionale)';

  @override
  String get boxItemEditTitle => 'Ndrysho sendin';

  @override
  String get boxItemEditTooltip => 'Ndrysho sendin';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Vlera e vlerësuar: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Historiku i statusit';

  @override
  String get boxItemNameLabel => 'Emri *';

  @override
  String get boxItemNotesLabel => 'Shënim';

  @override
  String get boxItemQuantityLabel => 'Sasia';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Sasia: $quantityString · Statusi: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nShkallët/qasja: $note';
  }

  @override
  String get boxItemStairsLabel => 'Shkallët / qasja (opsionale)';

  @override
  String get boxItemStatusDamaged => 'i dëmtuar';

  @override
  String get boxItemStatusMissing => 'mungon';

  @override
  String get boxItemStatusPacked => 'i paketuar';

  @override
  String get boxItemStatusUnpacked => 'i shpaketuar';

  @override
  String get boxItemValueLabel => 'Vlera e vlerësuar (opsionale)';

  @override
  String get boxItemsEmpty => 'Ende nuk ka sende në këtë kuti.';

  @override
  String get boxItemsTotalLabel => 'Shuma e vlerave të vlerësuara';

  @override
  String get boxLabelField => 'Etiketa';

  @override
  String get boxNotFound => 'Kutia nuk u gjet.';

  @override
  String get boxNotesField => 'Shënimet';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kutia $numberString';
  }

  @override
  String get boxOpenFirst => 'Hape e para';

  @override
  String get boxOpenFirstHint =>
      'Kjo kuti nevojitet e para në destinacion (shenjë në listën e kutive).';

  @override
  String get boxRoomField => 'Dhoma e destinacionit';

  @override
  String get boxSaveButton => 'Ruaj kutinë';

  @override
  String get boxSavedMessage => 'Kutia u ruajt.';

  @override
  String get boxSectionItems => 'Sendet';

  @override
  String get boxSegPacking => 'Paketimi';

  @override
  String get boxSegSealed => 'E mbyllur';

  @override
  String get boxSegTransit => 'Transporti';

  @override
  String get boxSegUnpacked => 'E shpaketuar';

  @override
  String get boxStatusHistoryTitle => 'Historiku i statusit të kutisë';

  @override
  String get boxStatusPacking => 'po paketohet';

  @override
  String get boxStatusSealed => 'e mbyllur';

  @override
  String get boxStatusTransit => 'në transport';

  @override
  String get boxStatusUnpacked => 'e shpaketuar';

  @override
  String boxTargetPrefix(String room) {
    return 'Destinacioni: $room';
  }

  @override
  String get boxTitle => 'Kutia';

  @override
  String get boxesAddLabel => 'Kuti';

  @override
  String get boxesEmpty =>
      'Ende nuk ka kuti. Krijo kutinë e parë — numri dhe kodi QR caktohen automatikisht.';

  @override
  String get boxesNoOpenFirst =>
      'Nuk janë shënuar kuti për hapje të parë. Shenja vendoset në kuti.';

  @override
  String get boxesOnlyOpenFirst => 'Vetëm kutitë për hapje të parë';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString nga $totalString kuti';
  }

  @override
  String get boxesOpenFirstHint =>
      'Shfaq kutitë që hapen të parat në destinacion';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString nga $totalString kuti të paketuara';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Shkalla e paketimit për dhomë destinacioni';

  @override
  String get boxesTitle => 'Kutitë';

  @override
  String get cancel => 'Anulo';

  @override
  String get cancelPkgCreateAction => 'Krijo';

  @override
  String get cancelPkgCreateTitle => 'Krijo paketën e ndërprerjes së kontratës';

  @override
  String get cancelPkgDeleteMessage =>
      'Paketa do të fshihet me provën e saj të dërgimit. Kontrata dhe drafti i ndërprerjes mbeten të paprekura.';

  @override
  String get cancelPkgDeleteTitle =>
      'Të fshihet paketa e ndërprerjes së kontratës?';

  @override
  String get cancelPkgDraftDeleted => 'Drafti u fshi';

  @override
  String get cancelPkgEditTitle => 'Ndrysho paketën e ndërprerjes së kontratës';

  @override
  String get cancelPkgEmpty =>
      'Ende nuk ka paketë ndërprerjeje për këtë kontratë.';

  @override
  String get cancelPkgFab => 'Paketa';

  @override
  String cancelPkgForTitle(String title) {
    return 'Për: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Shko te Shabllonet';

  @override
  String get cancelPkgIntro =>
      'Aplikacioni nuk dërgon asgjë. Paketa dokumenton vetëm dërgimin tënd të ndërprerjes së kontratës — draftin, mënyrën e dërgimit, datën dhe numrin e ndjekjes në një vend.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Ndërprerja e kontratës: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Dërgimi: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Numri i ndjekjes: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Paketat e ndërprerjes së kontratës nuk mund të ngarkoheshin';

  @override
  String get cancelPkgNewTemplateAction =>
      'Krijo ndërprerje të re kontrate te Shabllonet';

  @override
  String get cancelPkgNoDraft =>
      'Ende nuk ka draft ndërprerjeje. Krijo fillimisht një ndërprerje kontrate te Shabllonet — paketa mund të krijohet edhe pa draft dhe të lidhet më vonë.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikacioni nuk e dërgon ndërprerjen e kontratës — paketa dokumenton vetëm dërgimin tënd.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (shabllon tjetër)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Data e dërgimit';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' më $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Email';

  @override
  String get cancelPkgSentViaLabel => 'Mënyra e dërgimit';

  @override
  String get cancelPkgSentViaNone => 'Ende e padërguar';

  @override
  String get cancelPkgSentViaPersonal => 'E dorëzuar personalisht';

  @override
  String get cancelPkgSentViaPortal => 'Portali online';

  @override
  String get cancelPkgSentViaPost => 'Posta';

  @override
  String get cancelPkgStatusAcknowledged => 'E konfirmuar';

  @override
  String get cancelPkgStatusCancelled => 'E anuluar';

  @override
  String get cancelPkgStatusDraft => 'Draft';

  @override
  String get cancelPkgStatusSent => 'E dërguar';

  @override
  String get cancelPkgTemplateLabel =>
      'Ndërprerja e kontratës (draft shablloni)';

  @override
  String get cancelPkgTitle => 'Paketa e ndërprerjes së kontratës';

  @override
  String get cancelPkgTrackingLabel =>
      'Numri i ndjekjes (tekst i lirë, opsional)';

  @override
  String get cancelPkgWithoutDraft => 'Pa draft';

  @override
  String get checklistAddTask => 'Detyrë';

  @override
  String get checklistCategoryAdmin => 'Autoritetet & Regjistrimi';

  @override
  String get checklistCategoryContracts => 'Kontratat';

  @override
  String get checklistCategoryFinance => 'Financat';

  @override
  String get checklistCategoryHome => 'Banesa & Paketimi';

  @override
  String get checklistCategoryOther => 'Të tjera';

  @override
  String get checklistCustomTaskTitle => 'Detyrë e personalizuar';

  @override
  String get checklistDisclaimer =>
      'Afatet (p.sh. regjistrimi i adresës) janë vlera orientuese të zakonshme dhe ndryshojnë sipas bashkisë — kontrolloji në vend. Jo këshillë ligjore.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · skadon $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nuk ka detyra.';

  @override
  String get checklistFieldCategory => 'Kategoria';

  @override
  String get checklistFieldDescription => 'Përshkrimi';

  @override
  String get checklistFieldOffsetHelper =>
      'p.sh. -14 = 14 ditë më parë, 7 = më pas';

  @override
  String get checklistFieldOffsetLabel =>
      'Ditë në raport me ditën e shpërnguljes';

  @override
  String get checklistFieldTitle => 'Titulli *';

  @override
  String get checklistNoMovingDay =>
      'Nuk është caktuar dita e shpërnguljes — afatet shfaqen pa datë. Shkruaj ditën e shpërnguljes te shpërngulja.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Zhvendosje $daysString ditë';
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

    return 'Përparimi: $doneString nga $totalString';
  }

  @override
  String get checklistTitle => 'Lista e kontrollit';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Gabim';

  @override
  String get commonGenericError =>
      'Fatkeqësisht, kjo nuk funksionoi. Provo përsëri.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation dështoi.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation dështoi: $detail';
  }

  @override
  String get commonRetry => 'Provo përsëri';

  @override
  String get commonShowFullText => 'Shfaq tekstin e plotë';

  @override
  String get commonShowLess => 'Shfaq më pak';

  @override
  String commonSomethingWrong(String error) {
    return 'Diçka shkoi keq.\n$error';
  }

  @override
  String get composeAddPage => 'Shto faqe';

  @override
  String get composeCreateAndSave => 'Krijo PDF dhe ruaje në kasafortë';

  @override
  String get composeCreateFailed => 'Krijimi dështoi';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString faqe',
      one: '1 faqe',
    );
    return 'PDF-ja u krijua dhe u ruajt në kasafortë ($_temp0, SHA-256: $hash). Ajo mund të hapet përmes listës së dokumenteve në shikues.';
  }

  @override
  String get composeDeleteElement => 'Fshi elementin';

  @override
  String get composeDeletePage => 'Fshi faqen';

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
      other: '$countString elementë',
      one: '1 element',
    );
    return 'Faqja $pageString me $_temp0 do të hiqet nga kompozimi.';
  }

  @override
  String get composeDeletePageTitle => 'Të fshihet faqja?';

  @override
  String get composeEditText => 'Ndrysho tekstin';

  @override
  String get composeElementsHeading => 'Elementet në faqe (rendi i vizatimit):';

  @override
  String get composeEnterTitle => 'Shkruaj një titull.';

  @override
  String get composeExportExtra => 'Eksporto shtesë PDF-në e krijuar';

  @override
  String get composeExportExtraSaved => 'PDF-ja u ruajt shtesë.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString faqe',
      one: '1 faqe',
    );
    return 'mbush afërsisht $_temp0 të këtij formati me këtë madhësi shkronjash';
  }

  @override
  String get composeFormatLabel => 'Formati:';

  @override
  String get composeFullTextExported => 'Eksportohet gjithmonë teksti i plotë.';

  @override
  String get composeFullTextNote =>
      'Merret dhe eksportohet gjithmonë teksti i plotë — me tekst të gjatë, fusha tregon vetëm një fragment.';

  @override
  String get composeLandscape => 'Horizontal';

  @override
  String get composeMoveUpDraw => 'Lëviz lart (vizato sipër)';

  @override
  String get composeNewPdf => 'PDF e re';

  @override
  String get composeNoElements => 'Ende nuk ka elemente — shto më sipër.';

  @override
  String get composeOverflowWarning =>
      'Paralajmërim: blloku i tekstit kalon përtej skajit të poshtëm të faqes. Eksporti e vizaton siç është shkruar — kontrollo pozicionin ose madhësinë.';

  @override
  String get composePageBack => 'Faqja prapa';

  @override
  String get composePageForward => 'Faqja përpara';

  @override
  String get composePortrait => 'Vertikal';

  @override
  String get composeRedo => 'Ribëj';

  @override
  String get composeTextBlock => 'Bllok teksti';

  @override
  String get composeTextMultilineLabel => 'Teksti (mund të jetë shumë rreshta)';

  @override
  String composeTextPreview(String preview) {
    return 'Teksti: $preview';
  }

  @override
  String get composeTitleInVault => 'Titulli në kasafortë';

  @override
  String get composeToggleVisibility =>
      'Shfaq/fshih (elementet e fshehura nuk eksportohen)';

  @override
  String get composeUndo => 'Zhbëj';

  @override
  String get composeWrapNote =>
      'Teksti mbështillet në bllok. Mbështjellja e shkronjave të PDF-së gjatë eksportit është autoritative — parapamja mund të ndryshojë pak.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rreshta të mbështjellë',
      one: '1 rresht i mbështjellë',
    );
    return 'afërsisht $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Shkruaj koston';

  @override
  String get costsAddItem => 'Shto pozicion';

  @override
  String get costsAddLabel => 'Kosto';

  @override
  String costsBudget(String amount) {
    return 'Buxheti: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Buxheti u tejkalua me $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Diferenca: B − A)';
  }

  @override
  String get costsCompareLoading => 'Po ngarkohet krahasimi …';

  @override
  String get costsCompareTitle => 'Krahaso skenarët';

  @override
  String get costsCreate => 'Krijo';

  @override
  String get costsCreateScenario => 'Krijo skenar';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Regjistrimi “$title” do të fshihet.';
  }

  @override
  String get costsDeleteEntryTitle => 'Të fshihet regjistrimi?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Skenari “$name” do të fshihet me të gjitha pozicionet.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Të fshihet skenari?';

  @override
  String get costsDeleteScenarioTooltip => 'Fshi skenarin';

  @override
  String get costsEmpty =>
      'Ende nuk janë regjistruar kosto. Shkruaj këtu kostot e shpërnguljes — me foto të faturës, nëse ka.';

  @override
  String get costsFieldAmount => 'Shuma (shpenzim)';

  @override
  String get costsFieldAmountPlain => 'Shuma';

  @override
  String get costsFieldDate => 'Data';

  @override
  String get costsFieldKind => 'Lloji';

  @override
  String get costsFieldName => 'Emri *';

  @override
  String get costsFieldTitle => 'Përshkrimi *';

  @override
  String costsIncome(String amount) {
    return 'Të ardhurat: $amount';
  }

  @override
  String get costsInvalidAmount => 'Shkruaj një shumë të vlefshme.';

  @override
  String get costsItemDeleteTooltip => 'Fshi pozicionin';

  @override
  String get costsItemsError => 'Pozicionet nuk mund të ngarkoheshin.';

  @override
  String get costsLoading => 'Po ngarkohet …';

  @override
  String get costsNoBudget =>
      'Nuk është caktuar buxhet — shkruaj një buxhet te shpërngulja për të parë shiritin e përparimit.';

  @override
  String get costsNoReceipt => 'Pa foto fature';

  @override
  String get costsOnlyInA => 'vetëm në A';

  @override
  String get costsOnlyInB => 'vetëm në B';

  @override
  String get costsReceiptButton => 'Fatura';

  @override
  String get costsReceiptPresent => 'Fotoja e faturës është e disponueshme';

  @override
  String get costsScenarioA => 'Skenari A';

  @override
  String get costsScenarioAlternative => 'Skenar alternativ';

  @override
  String get costsScenarioB => 'Skenari B';

  @override
  String get costsScenarioEstimate => 'Parallogaritja e kostos';

  @override
  String get costsScenarioInvoice => 'Fatura';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skenarë',
      one: '1 skenar',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Krahaso parallogaritjen, faturën dhe alternativat';

  @override
  String get costsScenariosTitle => 'Skenarët e kostove';

  @override
  String get costsSumLabel => 'Shuma';

  @override
  String get costsTitle => 'Kostot & Buxheti';

  @override
  String costsTotalExpenses(String amount) {
    return 'Shpenzimet gjithsej: $amount';
  }

  @override
  String get costsTotalLabel => 'Gjithsej';

  @override
  String get customRemindersBody =>
      'Njoftime lokale para ditës së ndërprerjes së kontratës ose fundit të kontratës. Bosh = pa kujtesa të personalizuara.';

  @override
  String get customRemindersEmpty => 'Nuk ka kujtesa të personalizuara.';

  @override
  String get customRemindersTitle => 'Kujtesa të personalizuara';

  @override
  String get dashboardActiveMove => 'Shpërngulje aktive';

  @override
  String get dashboardBackupOld =>
      'Kopja e fundit rezervë është më e vjetër se 30 ditë';

  @override
  String get dashboardBackupWarning =>
      'Pa një kopje rezervë, të dhënat e tua do të humbasin nëse humbet pajisjen. Krijo një kopje rezervë të enkriptuar .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Ndërpre: $title';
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

    return 'Lista e kontrollit: $doneString nga $totalString të përfunduara';
  }

  @override
  String get dashboardLastHandover => 'Dorëzimi i fundit';

  @override
  String dashboardMovingDay(String date) {
    return 'Dita e shpërnguljes: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Afatet e ardhshme';

  @override
  String get dashboardNoActiveMove => 'Nuk ka shpërngulje aktive';

  @override
  String get dashboardNoActiveMoveHint =>
      'Krijo një shpërngulje për të përdorur kutitë dhe listën e kontrollit.';

  @override
  String get dashboardNoBackupYet => 'Ende nuk është krijuar kopje rezervë';

  @override
  String get dashboardNoDeadlines => 'Nuk ka afate.';

  @override
  String get dashboardNoHandover => 'Ende nuk ka dorëzim';

  @override
  String get dashboardSignedSuffix => ' · e nënshkruar';

  @override
  String get dashboardTagline =>
      'Gjithçka në këtë pajisje — pa llogari, pa rrjet.';

  @override
  String get dashboardVaultCardText =>
      'Dokumentet, abonimet me parashikimin e kostove dhe kartën e urgjencës i gjen te skeda Kasaforta.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'skadon për $daysString ditë';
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
      other: 'Afati ka kaluar (para $daysString ditësh)',
      one: 'Afati ka kaluar (para 1 dite)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'skadon sot';

  @override
  String get deadlineTomorrow => 'skadon nesër';

  @override
  String get defectsFirstRecorded => 'regjistruar për herë të parë';

  @override
  String get defectsHeader => 'Defektet me kalimin e kohës';

  @override
  String get defectsNoPhotos => 'Pa foto';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString regjistrime',
      one: '1 regjistrim',
    );
    return '$_temp0, së pari $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Foto $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Gjendja e dhomës: $condition · Ashpërsia: $severity';
  }

  @override
  String get defectsRoomConditionsHeader =>
      'Gjendjet e dhomave me kalimin e kohës';

  @override
  String get defectsSeverityMajor => 'e madhe';

  @override
  String get defectsSeverityMinor => 'e vogël';

  @override
  String get defectsTimelineEmpty =>
      'Nuk ka defekte në dorëzimet e kësaj banese.';

  @override
  String get defectsTimelineTitle => 'Kronologjia e defekteve';

  @override
  String get delete => 'Fshi';

  @override
  String get depositAdd => 'Depozitë';

  @override
  String get depositAmountLabel => 'Shuma e depozitës *';

  @override
  String get depositCreateTitle => 'Krijo depozitë';

  @override
  String get depositDeadlineKindReturn => 'Kthimi i depozitës';

  @override
  String get depositDeadlineKindUtilities => 'Faturimi i shpenzimeve shtesë';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Afatet e shkruara këtu vijnë nga ti. Aplikacioni vetëm të kujton për to — ai nuk kontrollon asnjë gjendje ligjore dhe nuk jep këshilla ligjore.';

  @override
  String get depositDeadlinesOwnTitle => 'Afatet janë shënimet e tua';

  @override
  String depositDeleteMessage(String amount) {
    return 'Regjistrimi i depozitës prej $amount do të fshihet me lidhjet e tij të dokumenteve. Vetë dokumentet e lidhura mbeten në kasafortë.';
  }

  @override
  String get depositDeleteTitle => 'Të fshihet depozita?';

  @override
  String get depositDeleted => 'Depozita u fshi.';

  @override
  String get depositEditTitle => 'Ndrysho depozitën';

  @override
  String get depositEmpty =>
      'Ende nuk është regjistruar depozitë.\nKrijo shumën, statusin e pagesës dhe afatet e tua — aplikacioni do të të kujtojë.';

  @override
  String depositHandoverLine(String address) {
    return 'Dorëzimi: $address';
  }

  @override
  String get depositHint =>
      'Shënim: afatet janë shënimet e tua. Aplikacioni vetëm të kujton për to dhe nuk jep këshilla ligjore.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dokumente të lidhura: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Dokumente të lidhura të kasafortës';

  @override
  String get depositMemoTitle => 'Shënim për depozitën';

  @override
  String get depositNextDeadline => 'Afati tjetër';

  @override
  String get depositNoVaultDocs =>
      'Nuk ka dokumente në kasafortë. Krijo fillimisht, p.sh., faturën e depozitës në kasafortë.';

  @override
  String get depositNotSet => 'e pacaktuar';

  @override
  String get depositNotesLabel => 'Shënimet';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'me $daysString ditë vonesë',
      one: 'me 1 ditë vonesë',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Shuma e paguar (opsionale)';

  @override
  String depositPaymentLine(String status) {
    return 'Pagesa: $status';
  }

  @override
  String get depositPaymentOpen => 'e hapur';

  @override
  String get depositPaymentPaid => 'e paguar plotësisht';

  @override
  String get depositPaymentPartial => 'e paguar pjesërisht';

  @override
  String get depositPaymentStatusLabel => 'Statusi i pagesës';

  @override
  String get depositRemoveDeadline => 'Hiq afatin';

  @override
  String get depositReturnDueLabel => 'Afati i kthimit (shënim yt)';

  @override
  String depositReturnDueLine(String date) {
    return 'Kthimi deri më: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Kthimi: $status';
  }

  @override
  String get depositReturnOpen => 'i hapur';

  @override
  String get depositReturnPartial => 'i kthyer pjesërisht';

  @override
  String get depositReturnReturned => 'i kthyer plotësisht';

  @override
  String get depositReturnStatusLabel => 'Statusi i kthimit';

  @override
  String get depositReturnWithheld => 'i mbajtur';

  @override
  String get depositReturnedAmountLabel => 'Shuma e kthyer (opsionale)';

  @override
  String get depositSaved => 'Depozita u ruajt.';

  @override
  String depositTileTitle(String amount) {
    return 'Depozita: $amount';
  }

  @override
  String get depositTitle => 'Kasaforta e Depozitës';

  @override
  String get depositUtilitiesDueLabel =>
      'Afati i faturimit të shpenzimeve shtesë (shënim yt)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Faturimi i shpenzimeve shtesë deri më: $date';
  }

  @override
  String get diffValueNo => 'Jo';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rreshta',
      one: '1 rresht',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'e zgjedhur';

  @override
  String get diffValueYes => 'Po';

  @override
  String get docAddTitle => 'Shto dokument';

  @override
  String get docAddedLabel => 'E shtuar';

  @override
  String get docCategory => 'Kategoria';

  @override
  String get docContractEndLabel => 'Fundi i kontratës / data e skadimit';

  @override
  String docDeleteMessage(String title) {
    return 'Dokumenti “$title” dhe skedari i tij do të fshihen nga kasaforta.';
  }

  @override
  String get docDeleteTitle => 'Të fshihet dokumenti?';

  @override
  String get docDocxSaved => 'Dokumenti u ruajt.';

  @override
  String get docDocxTextLevelText =>
      'Teksti i ndryshuar merr formatimin e seksionit të parë të paragrafit (run). Tabelat dhe imazhet mbeten të pandryshuara, por nuk janë të ndryshueshme. Para ruajtjes, aplikacioni e kontrollon rezultatin duke e lexuar përsëri.';

  @override
  String get docDocxTextLevelTitle => 'Niveli i tekstit të dokumentit Word';

  @override
  String get docDocxViewSubtitle =>
      'Shfaqen paragrafët e dokumentit. Përmes “Ndrysho tekstin” (ikona e lapsit në krye) mund të ndryshohen tekstet e paragrafëve; tabelat dhe imazhet mbeten të pandryshuara, por nuk janë të ndryshueshme.';

  @override
  String get docDocxViewTitle => 'Pamja e tekstit të dokumentit Word';

  @override
  String get docEditImage => 'Ndrysho imazhin';

  @override
  String get docEditInEditorTooltip => 'Ndrysho në editor';

  @override
  String get docEditMetadataTooltip => 'Ndrysho metadatat';

  @override
  String get docEditText => 'Ndrysho tekstin';

  @override
  String get docEditWordText => 'Ndrysho tekstin Word';

  @override
  String get docEmptyDocument => '(Dokument bosh)';

  @override
  String get docEmptyParagraphHint =>
      'Paragraf bosh — këtu mund të futet tekst';

  @override
  String get docExportAsDocx => 'Eksporto si DOCX';

  @override
  String get docExportAsMarkdown => 'Eksporto si Markdown';

  @override
  String get docExportAsPdf => 'Eksporto si PDF';

  @override
  String get docExportCancelled => 'Eksporti u anulua.';

  @override
  String get docExportOperation => 'Eksporti';

  @override
  String docExportSaved(String fileName) {
    return 'Eksporti u ruajt: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Eksporti do të ndahet: $fileName';
  }

  @override
  String get docExportTooltip => 'Eksporto';

  @override
  String get docFallbackTitle => 'Dokumenti';

  @override
  String get docFileLoadFailed => 'Skedari nuk mund të ngarkohej';

  @override
  String get docFileReplaced => 'Skedari u zëvendësua';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Skedari u zëvendësua: $size';
  }

  @override
  String get docFileSaved => 'Skedari u ruajt.';

  @override
  String get docGuaranteeHint =>
      'Shënim: data e garancisë është shënimi/vlerësimi yt. Aplikacioni nuk e njeh gjendjen ligjore të rastit tënd individual — kjo nuk është këshillë ligjore dhe as afat i verifikuar.';

  @override
  String get docGuaranteeUntilLabel => 'Garancia përfundon më (shënim yt)';

  @override
  String get docImageCannotShow => 'Imazhi nuk mund të shfaqet';

  @override
  String get docImageFallbackTitle => 'Imazhi';

  @override
  String get docImageMissing => 'Imazhi mungon në dosjen e aplikacionit';

  @override
  String get docImageNotLoaded =>
      'Ky imazh nuk ngarkohet (pa imazhe rrjeti në aplikacion).';

  @override
  String get docImportAnyFile => 'Importo çdo skedar (vetëm ruaj/ndaj)';

  @override
  String get docImportFileLabel => 'Importo skedar (PDF/imazh/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Skedari nuk është një skedar teksti i vlefshëm UTF-8 dhe nuk mund të ndryshohet.';

  @override
  String get docInvalidUtf8View =>
      'Skedari nuk është një skedar teksti i vlefshëm UTF-8 dhe nuk mund të shfaqet.';

  @override
  String get docLinkCreateAction => 'Lidh';

  @override
  String get docLinkCreateTitle => 'Krijo lidhje';

  @override
  String get docLinkDeleteMessage =>
      'Lidhja do të hiqet. Vetë dokumentet mbeten në kasafortë.';

  @override
  String get docLinkDeleteTitle => 'Të fshihet lidhja?';

  @override
  String get docLinkDeleteTooltip => 'Fshi lidhjen';

  @override
  String get docLinkDeletedDocument => 'Dokument i fshirë';

  @override
  String get docLinkFab => 'Lidhja';

  @override
  String get docLinkKindLabel => 'Lloji';

  @override
  String get docLinkLabelHint => 'p.sh. Shtesa nr. 2';

  @override
  String get docLinkLabelOptional => 'Etiketa (opsionale)';

  @override
  String get docLinkLoadFailed => 'Lidhjet nuk mund të ngarkoheshin';

  @override
  String get docLinkNoSecondDocument =>
      'Ende nuk ka një dokument të dytë në kasafortë me të cilin mund të lidhej ky dokument.';

  @override
  String get docLinkRelationCancellation => 'Ndërprerja e kontratës';

  @override
  String get docLinkRelationInvoice => 'Fatura';

  @override
  String get docLinkRelationRelated => 'Referencë tjetër';

  @override
  String get docLinkRelationSupplement => 'Shtesë / plotësim';

  @override
  String get docLinkTargetLabel => 'I referohet dokumentit';

  @override
  String get docLinksEmpty =>
      'Ende nuk ka lidhje.\nLidhe këtë dokument, p.sh., me shtesën e tij, ndërprerjen përkatëse të kontratës ose një faturë.';

  @override
  String get docLinksIncoming => 'Referohet nga';

  @override
  String get docLinksIntro =>
      'Pema familjare tregon se cilat dokumente lidhen me njëra-tjetrën — p.sh. kontrata, shtesa, ndërprerja e kontratës dhe fatura.';

  @override
  String get docLinksNotOpened =>
      'Lidhjet nuk hapen — aplikacioni punon plotësisht offline.';

  @override
  String get docLinksOutgoing => 'I referohet';

  @override
  String get docLinksTitle => 'Pema familjare e kontratave';

  @override
  String get docLinksTooltip => 'Pema familjare e kontratave (lidhjet)';

  @override
  String get docLoadFailed => 'Dokumenti nuk mund të ngarkohej';

  @override
  String get docMimeTypeLabel => 'Lloji i skedarit';

  @override
  String get docModifiedLabel => 'Ndryshuar së fundmi';

  @override
  String get docNextPage => 'Faqja tjetër';

  @override
  String get docNoChanges => 'Pa ndryshime.';

  @override
  String get docNoPreviewSubtitle =>
      'Skedari është i ruajtur në kasafortë (me hash dhe madhësi) dhe mund të ndahet ose të hapet në një aplikacion tjetër përmes menysë së ndarjes.';

  @override
  String get docNoPreviewTitle => 'Për këtë lloj skedari nuk ka parapamje';

  @override
  String get docNotFound => 'Dokumenti nuk u gjet.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Ndërpre kontratën më së voni më: $deadline (fundi i kontratës: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Para fundit të kontratës, në njësinë e zgjedhur.';

  @override
  String get docNoticePeriodLabel => 'Afati i njoftimit për ndërprerje';

  @override
  String get docOcrHelper =>
      'Ngjit këtu tekstin nga dokumenti, që kërkimi me tekst të plotë ta gjejë. Njohja automatike e tekstit (OCR) do të vijë në një version të mëvonshëm — ajo ka nevojë për një model të përfshirë, sepse aplikacioni nuk përdor internet për funksione të tilla.';

  @override
  String get docOcrLabel => 'Teksti i njohur (opsional)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Hape në editorin e tekstit të pasur';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Faqja $pageString nga $totalString';
  }

  @override
  String get docPageRenderFailed => 'Faqja nuk mund të paraqitej';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragrafi $indexString';
  }

  @override
  String get docPrevPage => 'Faqja e mëparshme';

  @override
  String get docPreview => 'Parapamja';

  @override
  String get docRawText => 'Teksti i papërpunuar';

  @override
  String get docReminderActivate => 'Aktivizo kujtesën';

  @override
  String get docReminderSubtitle =>
      'Njoftim lokal para afatit (parazgjedhje 14 dhe 3 ditë më parë, mund të ndryshohet te Cilësimet). Vlen me të njëjtat kohë paraprake edhe për datën e garancisë dhe datën e garancisë ligjore.';

  @override
  String get docRichReadError =>
      'Dokumenti i tekstit të pasur nuk mund të lexohej.';

  @override
  String get docShareOpenOtherApp => 'Ndaj / hap në aplikacion tjetër';

  @override
  String get docShow => 'Shfaq';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Madhësia';

  @override
  String get docStatusActive => 'Aktiv';

  @override
  String get docStatusArchived => 'I arkivuar';

  @override
  String get docStatusCancelled => 'I ndërprerë';

  @override
  String get docStatusHelper =>
      'Dokumentet e ndërprera dhe të arkivuara nuk shkaktojnë më kujtesa.';

  @override
  String get docTableAddColumn => 'Kolonë';

  @override
  String get docTableAddRow => 'Rresht';

  @override
  String get docTableApply => 'Zbato';

  @override
  String get docTableCellHint => 'Qelizë';

  @override
  String get docTableEditTitle => 'Ndrysho tabelën';

  @override
  String get docTableFirstRowHeader => 'Rreshti i parë është rreshti i kreut';

  @override
  String get docTableHeaderHint => 'Kreu';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Hiq kolonën $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Hiq rreshtin $indexString';
  }

  @override
  String get docTextHint => 'Teksti i dokumentit';

  @override
  String get docTitleLabel => 'Titulli *';

  @override
  String get docTitlePlain => 'Titulli';

  @override
  String get docUnknown => 'i panjohur';

  @override
  String get docWarrantyUntilLabel => 'Garancia përfundon më';

  @override
  String get done => 'U krye';

  @override
  String get edit => 'Ndrysho';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString karaktere',
      one: '1 karakter',
    );
    return '$_temp0 · Merret dhe eksportohet gjithmonë teksti i plotë.';
  }

  @override
  String get editorConvertNote =>
      'Teksti merret plotësisht dhe ruhet si një dokument i ri teksti të pasur — origjinali mbetet i pandryshuar.';

  @override
  String get editorDiscard => 'Hidhe poshtë';

  @override
  String get editorDiscardBody => 'Dokumenti u ndryshua, por nuk u ruajt.';

  @override
  String get editorDiscardTitle => 'Të hidhen poshtë ndryshimet?';

  @override
  String get editorEditDocument => 'Ndrysho dokumentin';

  @override
  String get editorEditTable => 'Ndrysho tabelën';

  @override
  String get editorExportDocx => 'Eksporto si DOCX';

  @override
  String get editorExportMarkdown => 'Eksporto si Markdown';

  @override
  String get editorExportOp => 'Eksporti';

  @override
  String get editorExportPdf => 'Eksporto si PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Eksporti u ruajt: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Eksporti do të ndahet: $fileName';
  }

  @override
  String get editorExportTooltip => 'Eksporto';

  @override
  String get editorFontHuge => 'Shumë e madhe';

  @override
  String get editorFontLarge => 'E madhe';

  @override
  String get editorFontMonospace => 'Me gjerësi fikse';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'E vogël';

  @override
  String get editorImageMissing => 'Imazhi mungon në dosjen e aplikacionit';

  @override
  String get editorImageNotDisplayable => 'Imazhi nuk mund të shfaqet';

  @override
  String get editorImageUnreadable => 'Imazhi nuk mund të lexohej';

  @override
  String get editorInsertImage => 'Fut imazh';

  @override
  String get editorInsertTable => 'Fut tabelë';

  @override
  String get editorKeepEditing => 'Vazhdo ndryshimin';

  @override
  String get editorLinksOffline =>
      'Lidhjet nuk hapen — aplikacioni punon plotësisht offline.';

  @override
  String get editorLoadFailed => 'Dokumenti nuk mund të ngarkohej';

  @override
  String get editorNewDocument => 'Dokument i ri';

  @override
  String get editorNotRichText =>
      'Ky dokument nuk është dokument teksti të pasur ose është fshirë.';

  @override
  String get editorNotUtf8 =>
      'Skedari nuk është një skedar teksti i vlefshëm UTF-8 dhe nuk mund të konvertohet.';

  @override
  String get editorOpenInEditor => 'Hape në editor';

  @override
  String get editorPlaceholder => 'Shkruaj tekst …';

  @override
  String get editorSaved => 'Dokumenti u ruajt.';

  @override
  String get editorSaving => 'Po ruhet …';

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
  String get editorTableUnreadable => 'Tabela nuk mund të lexohej';

  @override
  String get editorTitleLabel => 'Titulli';

  @override
  String get emergencyAllergiesLabel => 'Alergjitë / intolerancat';

  @override
  String get emergencyBloodTypeLabel => 'Grupi i gjakut';

  @override
  String get emergencyContact1Label =>
      'Kontakti i urgjencës 1 (emri, telefoni)';

  @override
  String get emergencyContact2Label =>
      'Kontakti i urgjencës 2 (emri, telefoni)';

  @override
  String get emergencyContactsOnlySubject =>
      'Karta e urgjencës — vetëm kontaktet e urgjencës';

  @override
  String get emergencyContactsOnlyText =>
      'Krijon një kartë të reduktuar për ndarje, që përmban vetëm emrin dhe dy kontaktet e urgjencës — pa grup gjaku, pa ilaçe, pa të dhëna sigurimi.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Eksporti: vetëm kontaktet e urgjencës';

  @override
  String get emergencyInsuranceLabel => 'Sigurimi shëndetësor';

  @override
  String get emergencyMedicationsLabel => 'Ilaçet';

  @override
  String get emergencyNameLabel => 'Emri';

  @override
  String get emergencyNotesLabel => 'Shënime të tjera';

  @override
  String get emergencyPdfPreviewTab => 'Parapamja PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Numri i të siguruarit';

  @override
  String get emergencySaved => 'Karta e urgjencës u ruajt.';

  @override
  String get emergencySensitiveText =>
      'Karta e urgjencës përmban të dhëna shëndetësore. Ajo mbetet në pajisje — ndaj PDF-në vetëm me vetëdije me persona të besuar.';

  @override
  String get emergencySensitiveTitle => 'Të dhëna të ndjeshme';

  @override
  String get emergencyShareContactsOnly =>
      'Ndaj vetëm kontaktet e urgjencës si PDF';

  @override
  String get emergencySharePdfTooltip => 'Ndaj PDF-në';

  @override
  String get emergencyTitle => 'Karta e urgjencës';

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

    return 'Kopja rezervë vjen nga një version më i ri i aplikacionit (skema $backupVersionString, e mbështetur: $supportedVersionString). Përditëso fillimisht aplikacionin.';
  }

  @override
  String get errCropEmpty => 'Zona e prerjes është bosh.';

  @override
  String get errDocxInvalidZip =>
      'Skedari nuk është një DOCX i vlefshëm (ZIP i dëmtuar).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Skedari nuk është një DOCX i vlefshëm (mungon $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paragrafi $indexString nuk ekziston ($totalString paragrafë).';
  }

  @override
  String get errDocxUnreadable => 'Dokumenti DOCX nuk mund të lexohej.';

  @override
  String get errDocxValidationCountChanged =>
      'Validimi dështoi: numri i paragrafëve ka ndryshuar.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validimi dështoi: paragrafi $indexString nuk u shkrua saktë.';
  }

  @override
  String get errElementOutsidePage => 'Një element ndodhet jashtë faqes.';

  @override
  String get errElementSizeInvalid => 'Një element nuk ka madhësi të vlefshme.';

  @override
  String get errFontSizePositive =>
      'Madhësia e shkronjave duhet të jetë më e madhe se 0.';

  @override
  String get errHandoverNotSigned => 'Ky dorëzim nuk është i nënshkruar.';

  @override
  String get errImageAspectInvalid =>
      'Raporti i pamjes së imazhit është i pavlefshëm.';

  @override
  String get errImageUnreadable =>
      'Imazhi nuk mund të lexohej (format i panjohur ose i dëmtuar).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kontrolli i integritetit dështoi: $countString foto nuk përputhen me hash-in e ruajtur. Procesverbali nuk do të nënshkruhet.';
  }

  @override
  String get errLinkCycle =>
      'Kjo lidhje do të krijonte një rreth në pemën familjare të kontratave dhe prandaj refuzohet.';

  @override
  String get errLinkDocumentsMissing =>
      'Të dy dokumentet e lidhjes duhet të jenë të pranishme në kasafortë.';

  @override
  String get errLinkDuplicate => 'Kjo lidhje ekziston tashmë.';

  @override
  String get errLinkSelfReference =>
      'Një dokument nuk mund t\'i referohet vetes.';

  @override
  String get errLinkUnknownRelation => 'Lloj i panjohur lidhjeje.';

  @override
  String get errMergeMinTwo => 'Për bashkimin nevojiten të paktën 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Nuk ka faqe për bashkim.';

  @override
  String get errNoRedactAreas => 'Nuk janë specifikuar zona errësimi.';

  @override
  String get errPageSizeInvalid => 'Madhësia e faqes është e pavlefshme.';

  @override
  String get errPasswordTooShort =>
      'Fjalëkalimi duhet të jetë të paktën 10 karaktere i gjatë.';

  @override
  String get errSelectArea => 'Zgjidh të paktën një zonë.';

  @override
  String get errSelectObjects => 'Zgjidh të paktën një objekt.';

  @override
  String get errSignatureNameRequired => 'Shkruaj një emër për nënshkrimin.';

  @override
  String get errVaultAuth => 'Fjalëkalim i gabuar ose skedar i dëmtuar.';

  @override
  String get errVaultChecksumMismatch =>
      'Shuma e kontrollit e përmbajtjes së kopjes rezervë nuk përputhet.';

  @override
  String get errVaultContentDamaged =>
      'Përmbajtja e kopjes rezervë është e dëmtuar.';

  @override
  String get errVaultFileTooShort =>
      'Skedari është shumë i shkurtër për një kopje rezervë .utvault.';

  @override
  String get errVaultHeaderDamaged => 'Kreu i kopjes rezervë është i dëmtuar.';

  @override
  String get errVaultInvalidFile => 'Nuk është një skedar i vlefshëm .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Version i panjohur formati $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Metodë e panjohur KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karriera & Aplikimet';

  @override
  String get galleryAreaHousing => 'Banimi & Dorëzimi';

  @override
  String get galleryAreaLegal => 'E drejta & Prokura';

  @override
  String get galleryAreaMoney => 'Paratë & Biznesi';

  @override
  String get galleryAreaMoving => 'Shpërngulja';

  @override
  String get galleryAreaOther => 'Të tjera';

  @override
  String get galleryAreaPrivate => 'Privat & Festime';

  @override
  String get galleryAreaTerminations => 'Ndërprerjet e kontratave';

  @override
  String get galleryAreaWork => 'Puna & Organizimi';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '“$title” do të fshihet. Një PDF e ruajtur tashmë në kasafortë do të mbetet aty.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Të fshihet dokumenti?';

  @override
  String get galleryDeleteDocumentTooltip => 'Fshi dokumentin';

  @override
  String get galleryDeleteDraftTitle => 'Të fshihet drafti?';

  @override
  String get galleryDeleteDraftTooltip => 'Fshi draftin';

  @override
  String galleryDeletePackageMessage(String title) {
    return '“$title” do të hiqet. Draftet e ruajtura mbeten të paprekura, por nuk mund të hapen më pa paketën.';
  }

  @override
  String get galleryDeletePackageTitle => 'Të fshihet paketa?';

  @override
  String get galleryDeletePackageTooltip => 'Fshi paketën e importuar';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dizajne',
      one: '1 dizajn',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Dizajni: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Dokumenti u fshi.';

  @override
  String get galleryHtmlTemplate => 'Shabllon HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF në kasafortë';

  @override
  String get galleryImportRejected => 'Importi u refuzua';

  @override
  String galleryImportSuccess(String title) {
    return 'Shablloni “$title” u importua dhe u kontrollua.';
  }

  @override
  String get galleryImportZip => 'Importo paketën tënde të shablloneve (ZIP)';

  @override
  String get galleryImportedPackage => 'Paketa e importuar';

  @override
  String get galleryInVaultSuffix => ' · e ruajtur në kasafortë';

  @override
  String get galleryIntro =>
      'Zgjidh fillimisht një dizajn, pastaj plotëso formularin — teksti mund të ndryshohet lirisht më pas. Gjithçka mbetet offline në këtë pajisje. Regjistrimet me shenjë HTML janë shabllone të motorit lokal HTML (formular, ndryshim i drejtpërdrejtë dhe modalitet printimi bardh e zi).';

  @override
  String get galleryLoadError => 'Gabim gjatë ngarkimit';

  @override
  String get galleryLoadFailed => 'Shabllonet nuk mund të ngarkoheshin';

  @override
  String get galleryMyDocuments => 'Dokumentet e mia';

  @override
  String get galleryMyHtmlDrafts => 'Draftet e mia HTML';

  @override
  String get galleryNoDocuments =>
      'Ende nuk ka dokumente. Zgjidh një shabllon më sipër për të krijuar të parin.';

  @override
  String get galleryTitle => 'Shabllonet & Dizajnet';

  @override
  String get handoverAddressLabel => 'Adresa e banesës *';

  @override
  String get handoverAddressRequired => 'Shkruaj adresën';

  @override
  String get handoverClose => 'Mbyll';

  @override
  String get handoverCompareBanner =>
      'Raporti krahason dhomat dhe defektet e hyrjes me këtë dalje dhe kompenson kostot e riparimit të defekteve të reja kundrejt depozitës (regjistri, zona Depozita).';

  @override
  String get handoverCompareFailed => 'Krahasimi dështoi';

  @override
  String get handoverCompareNoMoveIn =>
      'Për këtë dorëzim daljeje nuk u gjet dorëzim hyrjeje (e njëjta shpërngulje ose e njëjta adresë). Regjistro fillimisht dorëzimin e hyrjes.';

  @override
  String get handoverCompareSubtitle =>
      'Krahaso hyrjen me daljen, kompenso kostot e riparimit kundrejt depozitës (PDF)';

  @override
  String get handoverCompareTitle => 'Krahasimi + Depozita';

  @override
  String get handoverDateLabel => 'Data e dorëzimit';

  @override
  String handoverDeleteMessage(String address) {
    return 'Dorëzimi “$address” do të fshihet përfundimisht me të gjitha dhomat, defektet, fotot, leximet e matësve dhe çelësat. Kjo nuk mund të zhbëhet.';
  }

  @override
  String get handoverDeleteTitle => 'Të fshihet dorëzimi?';

  @override
  String get handoverDepositSubtitle =>
      'Shuma, statusi i pagesës/kthimit, afatet e tua dhe dokumentet e lidhura';

  @override
  String get handoverDeviationsText =>
      'Këta përbërës nuk përputhen më me gjendjen në kohën e nënshkrimit. Prek një përbërës për të kaluar te ajo pikë:';

  @override
  String get handoverDeviationsTitle => 'U gjet devijim';

  @override
  String get handoverEditTitle => 'Ndrysho dorëzimin';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nNdryshimet janë të mundshme vetëm si version i ri.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Lloji, numri, etiketimi, e dorëzuar po/jo';

  @override
  String get handoverLandlordLabel => 'Qiradhënësi';

  @override
  String get handoverLandlordSubtitle =>
      'Konfirmim i njëanshëm për regjistrimin në zyrën e qytetarëve, i parambushur nga të dhënat e procesverbalit (PDF)';

  @override
  String get handoverLandlordTitle => 'Vërtetim banimi nga qiradhënësi';

  @override
  String get handoverLedgerSubtitle =>
      'Regjistër lokal — pa llogari, pa nevojë për IBAN';

  @override
  String get handoverLedgerTitle => 'Depozita & Qiraja';

  @override
  String get handoverListEmpty =>
      'Ende nuk ka dorëzim.\nKrijo dorëzimin tënd të parë — dhomat, matësit dhe çelësat regjistrohen hap pas hapi.';

  @override
  String get handoverListTitle => 'Dorëzimet';

  @override
  String get handoverLockedText =>
      'Ky dorëzim nuk mund të ndryshohet më. Për korrigjime, krijo një version të ri.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Lexime për çdo matës në të gjitha dorëzimet, me diferenca konsumi dhe grafik';

  @override
  String get handoverMetersSubtitle =>
      'Energjia elektrike, gazi, uji, ngrohja — me kontroll besueshmërie';

  @override
  String get handoverMoveIn => 'Hyrja në banesë';

  @override
  String get handoverMoveOut => 'Dalja nga banesa';

  @override
  String get handoverNew => 'Dorëzim';

  @override
  String get handoverNewTitle => 'Dorëzim i ri';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopjon gjithë përmbajtjen në një dorëzim të ri, të ndryshueshëm; versioni i vjetër mbetet i pandryshuar.';

  @override
  String get handoverNewVersionTitle => 'Krijo version të ri';

  @override
  String get handoverNoAddress => '(pa adresë)';

  @override
  String get handoverNoHandoverYet => 'Ende nuk ka dorëzim.';

  @override
  String get handoverNoPreset => 'Pa paravendosje — dhoma standarde';

  @override
  String get handoverNotFound => 'Dorëzimi nuk u gjet.';

  @override
  String get handoverNotesLabel => 'Shënime';

  @override
  String get handoverOpenHtmlTemplate =>
      'Hape si shabllon HTML (me eksport bardh e zi)';

  @override
  String get handoverOpenStatus => 'i hapur';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kujdes: $countString foto nuk përputhen me hash-in e ruajtur ose mungojnë.',
      one: 'Kujdes: 1 foto nuk përputhet me hash-in e ruajtur ose mungon.',
    );
    return '$_temp0 Procesverbali nuk mund të konsiderohet i pandryshuar në këtë gjendje.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ky dorëzim është i nënshkruar dhe i kyçur. Shablloni krijon një dokument të ri; origjinali mbetet i pandryshuar.';

  @override
  String get handoverPdfRecheck => 'Kontrollo përsëri';

  @override
  String get handoverPdfSubtitle =>
      'Krijo, kontrollo dhe ndaj (me zinxhir hash)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Procesverbali i dorëzimit – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF e procesverbalit';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ky dorëzim nuk është nënshkruar ende. PDF-ja tregon “e panënshkruar” dhe asnjë zinxhir hash.';

  @override
  String get handoverPresetAdd => 'Paravendosje';

  @override
  String get handoverPresetChooseHandover => 'Zgjidh dorëzimin';

  @override
  String get handoverPresetCreate => 'Krijo';

  @override
  String get handoverPresetCreateTitle => 'Krijo paravendosje';

  @override
  String handoverPresetCreated(String name) {
    return 'Paravendosja “$name” u krijua.';
  }

  @override
  String get handoverPresetDefaultName => 'Paravendosje';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Paravendosja “$name” do të fshihet. Dorëzimet e krijuara tashmë mbeten të pandryshuara.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Të fshihet paravendosja?';

  @override
  String get handoverPresetEditTitle => 'Ndrysho paravendosjen';

  @override
  String get handoverPresetFromHandover => 'Krijo nga një dorëzim';

  @override
  String get handoverPresetFromSubtitle =>
      'Merr dhomat dhe matësit nga një dorëzim';

  @override
  String get handoverPresetHelper =>
      'Parambush dhomat dhe matësit e dorëzimit të ri';

  @override
  String get handoverPresetLabel => 'Paravendosja e banesës (opsionale)';

  @override
  String get handoverPresetManual => 'Krijo manualisht';

  @override
  String get handoverPresetManualSubtitle => 'Shkruaj emrin dhe dhomat';

  @override
  String get handoverPresetMetersKept =>
      'Matësit e paravendosjes ruhen. Mënyra më e lehtë për të ndryshuar matësit është përmes “Krijo nga një dorëzim”.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString matës',
      one: '1 matës',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Paravendosja: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Emri i paravendosjes';

  @override
  String get handoverPresetNameRequired => 'Shkruaj një emër.';

  @override
  String get handoverPresetNameStarLabel => 'Emri *';

  @override
  String get handoverPresetNameTitle => 'Emërto paravendosjen';

  @override
  String get handoverPresetRoomsHint => 'Kuzhina\nBanjoja\nKorridori';

  @override
  String get handoverPresetRoomsLabel => 'Dhomat (një për rresht)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dhoma',
      one: '1 dhomë',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Ende nuk ka paravendosje.\nKrijo një paravendosje ose krijoje nga një dorëzim ekzistues — dorëzimet e reja do të parambushen me një prekje.';

  @override
  String get handoverPresetsTitle => 'Paravendosjet e banesës';

  @override
  String get handoverRoomsSubtitle =>
      'Kontrollo dhomë pas dhome, regjistro defektet me foto';

  @override
  String get handoverSaving => 'Po ruhet …';

  @override
  String get handoverSignedLocked => 'E nënshkruar dhe e kyçur';

  @override
  String get handoverSignedStatus => 'e nënshkruar';

  @override
  String get handoverTenantLabel => 'Qiramarrësi';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Qiramarrësi: $tenant · Qiradhënësi: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Historiku i provave të të gjitha defekteve të kësaj banese gjatë hyrjes dhe daljes';

  @override
  String get handoverTitle => 'Dorëzimi';

  @override
  String get handoverVerifyMismatchLegacy =>
      'U gjet devijim: të dhënat e ruajtura nuk përputhen më me hash-in e procesverbalit. Për këtë dorëzim nuk ka hash-e përbërësish (të dhëna të vjetra), prandaj pika nuk mund të përcaktohet më saktësisht.';

  @override
  String get handoverVerifyOperation => 'Kontrolli';

  @override
  String get handoverVerifySubtitle =>
      'Rillogarit dhe krahaso zinxhirin hash dhe hash-et e fotove';

  @override
  String get handoverVerifySuccess =>
      'Kontrolli ishte i suksesshëm: zinxhiri hash përputhet.';

  @override
  String get handoverVerifyTitle => 'Kontrollo procesverbalin';

  @override
  String get healthAuditFailedFallback => 'Kontrolli nuk mund të kryhej.';

  @override
  String get healthDeleteAction => 'Fshi …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString skedar(ë) pa regjistrim në bazën e të dhënave do të fshihen përfundimisht:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nKjo nuk mund të zhbëhet.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… dhe $countString të tjerë';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'I liston skedarët më parë dhe i fshin vetëm pas konfirmimit tënd të qartë në dialog.';

  @override
  String get healthDeleteOrphansTitle => 'Të fshihen skedarët jetimë?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Fshi skedarët jetimë ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Fshi përfundimisht';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skedarë jetimë u fshinë.',
      one: '1 skedar jetim u fshi.',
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

    return '$deletedString u fshinë, $failedString nuk mund të fshiheshin.';
  }

  @override
  String get healthNoResult => 'Nuk ka rezultat kontrolli.';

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

    return '$okString OK · $warningsString paralajmërim(e) · $errorsString gabime. Kontrolli është vetëm për lexim dhe nuk ndryshon asgjë.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Rezultati i përgjithshëm: $label';
  }

  @override
  String get healthRepairNote =>
      'Vetëm me veprimin tënd të qartë — vetë kontrolli nuk riparon dhe nuk fshin asgjë.';

  @override
  String get healthRepairSection => 'Veprimet e riparimit';

  @override
  String get healthRerunTooltip => 'Kryej kontrollin përsëri';

  @override
  String get healthRescheduleAction => 'Riplanifiko';

  @override
  String get healthRescheduleFailedFallback =>
      'Kujtesat nuk mund të riplanifikoheshin. Provo përsëri.';

  @override
  String get healthRescheduleSubtitle =>
      'Riplanifikon të gjitha kujtesat nga inventari aktual i të dhënave (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Kujtesat u riplanifikuan. Shënim: gabimet e shtojcës së njoftimeve regjistrohen brenda nga sinkronizimi i kujtesave dhe nuk përcillen si përjashtime — prandaj një gabim i heshtur i shtojcës nuk mund të shfaqet veçmas këtu.';

  @override
  String get healthRescheduleTitle => 'Riplanifiko kujtesat';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Paralajmërim';

  @override
  String get healthTitle => 'Kontrolli i Shëndetit & Mbrojtjes';

  @override
  String get htmlAddRow => 'Shto rresht';

  @override
  String get htmlBack => 'Prapa';

  @override
  String get htmlBlockDivider => 'Vijë ndarëse';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titulli $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Ky lloj blloku mirëmbahet në formular dhe këtu mund vetëm të lëvizet ose të fshihet.';

  @override
  String get htmlBlockPageBreak => 'Ndërprerje faqeje';

  @override
  String get htmlBlockParagraph => 'Paragraf';

  @override
  String get htmlBlockSignature => 'Nënshkrimi';

  @override
  String get htmlBlockTable => 'Tabela';

  @override
  String get htmlBlocksStale =>
      'Formulari është ndryshuar. Blloqet më poshtë janë ende gjendja e vjetër.';

  @override
  String get htmlBwDescription =>
      'Bardh e zi strikte: teksti i zi i pastër, sipërfaqet të bardha (kokat e tabelave gri e çelët), vijat të zeza — për printim të pastër dhe plotësim me dorë.';

  @override
  String get htmlBwMode => 'Bardh e zi (printim)';

  @override
  String get htmlChangeKindChanged => 'e ndryshuar';

  @override
  String get htmlChangeKindNew => 'e re';

  @override
  String get htmlChangeKindRemoved => 'e hequr';

  @override
  String get htmlClose => 'Mbyll';

  @override
  String get htmlColorDescription =>
      'Parapamje me ngjyra si në dizajnin e shabllonit. Për printime në printerë bardh e zi, ia vlen modaliteti bardh e zi.';

  @override
  String get htmlColorMode => 'Ngjyra';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kolona $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Plotësoje ende';

  @override
  String get htmlCreate => 'Krijo';

  @override
  String get htmlDateFormatHint => 'DD.MM.VVVV';

  @override
  String get htmlDeleteBlock => 'Fshi bllokun';

  @override
  String get htmlDeleteRow => 'Fshi rreshtin';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bllok teksti $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ky draft ndryshon nga shablloni bosh:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Ndryshimet krahasuar me shabllonin';

  @override
  String get htmlDirectHint =>
      'Prek një bllok për të ndryshuar tekstin e tij. Titujt mund të shndërrohen në paragrafë dhe anasjelltas; blloqet mund të lëvizen, të fshihen dhe të futen të reja.';

  @override
  String get htmlDocumentTitleLabel => 'Titulli i dokumentit';

  @override
  String get htmlDraftNotFound => 'Ky draft nuk u gjet.';

  @override
  String get htmlDraftSaved => 'Drafti u ruajt.';

  @override
  String get htmlEditListTitle => 'Ndrysho listën';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Ndrysho rreshtin $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Ndrysho tabelën';

  @override
  String get htmlEditTextTitle => 'Ndrysho tekstin';

  @override
  String get htmlExportAnyway => 'Eksporto gjithsesi';

  @override
  String get htmlInsertBlock => 'Fut bllok';

  @override
  String get htmlKindLabel => 'Lloji';

  @override
  String get htmlLegalHint =>
      'Ndihmë formulimi nga ky aplikacion — jo këshillë ligjore. Afatet dhe kërkesat formale rrjedhin nga kontrata dhe ligji.';

  @override
  String get htmlListHint => 'Një pikë për rresht';

  @override
  String htmlLoadFailed(String error) {
    return 'Shablloni nuk mund të ngarkohej.\n$error';
  }

  @override
  String get htmlMenuExport => 'Eksporto PDF-në (SAF)';

  @override
  String get htmlMenuPortfolio => 'Ndërto dosjen e aplikimit';

  @override
  String get htmlMenuPreview => 'Parapamja PDF';

  @override
  String get htmlMenuShare => 'Ndaj PDF-në';

  @override
  String get htmlMenuVault => 'Ruaj PDF-në në kasafortë';

  @override
  String get htmlModeDesign => 'Dizajni & Bardh e zi';

  @override
  String get htmlModeDirect => 'Drejtpërdrejt';

  @override
  String get htmlModeForm => 'Formulari';

  @override
  String get htmlMoveDown => 'Lëviz poshtë';

  @override
  String get htmlMoveUp => 'Lëviz lart';

  @override
  String get htmlNewHeading => 'Titull i ri';

  @override
  String get htmlNewParagraph => 'Paragraf i ri';

  @override
  String get htmlNoRows => 'Ende nuk ka rreshta.';

  @override
  String get htmlNoSignatureHint =>
      'Nuk ka nënshkrim të ruajtur — do të printohet një vijë. Nënshkrimet i menaxhon në kasafortë.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ky shabllon është ndryshuar që nga ruajtja e fundit e këtij drafti$versions. Drafti yt mbetet i pandryshuar — fushat e reja ose të ndryshuara të shabllonit mund të mos jenë të dukshme këtu. Ruajtja e rivendos këtë shënim.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (drafti: versioni $draftVersion, shablloni: versioni $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Zgjidh datën';

  @override
  String get htmlPortfolioBuildTitle => 'Ndërto dosjen e aplikimit';

  @override
  String get htmlPortfolioBuilding => 'Po krijohet …';

  @override
  String get htmlPortfolioCertificates => 'Certifikatat nga kasaforta';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Letra shoqëruese (draft)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Faqja e kopertinës (draft)';

  @override
  String get htmlPortfolioCreate => 'Krijo dosjen';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Dosja ndodhet në kasafortë ($pagesString faqe):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dosja e aplikimit u krijua';

  @override
  String get htmlPortfolioImage => 'Imazhi';

  @override
  String get htmlPortfolioIntro =>
      'Rendi: faqja e kopertinës, letra shoqëruese, kjo CV, pastaj certifikatat. Certifikatat merren si faqe PDF (teksti ruhet) ose si faqe imazhi — formatet e tjera (p.sh. DOCX) nuk mund të futen dhe nuk janë të disponueshme për zgjedhje.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Përzgjedhja nuk mund të ngarkohej.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nuk ka dokumente PDF ose imazhi në kasafortë.';

  @override
  String get htmlPortfolioNone => '— asnjë —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString faqe',
      one: '• $label — 1 faqe',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNuk u morën:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Mungon shablloni “$id”.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dosja e aplikimit — $title';
  }

  @override
  String get htmlRegenerate => 'Rigjenero';

  @override
  String get htmlRow => 'Rreshti';

  @override
  String get htmlSaveDraftTooltip => 'Ruaj draftin';

  @override
  String get htmlSignatureHint =>
      'Zgjidh një nënshkrim të ruajtur ose printo një vijë.';

  @override
  String get htmlSignatureLineOption => 'Vijë (pa imazh nënshkrimi)';

  @override
  String get htmlStayHere => 'Qëndro këtu';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Kreu: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Shablloni nuk u gjet.';

  @override
  String get htmlTemplateTitle => 'Shablloni';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Shablloni “$id” nuk është më i disponueshëm.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Shënime për shabllonin: $warnings';
  }

  @override
  String get htmlTextLabel => 'Teksti';

  @override
  String get htmlUnderstood => 'E kuptova';

  @override
  String get htmlVaultSavedText =>
      'PDF-ja ndodhet tani në kasafortë dhe mund të ndryshohet më tej aty me mjetet PDF (bashko, nënshkruaj, menaxho faqet, errëso).';

  @override
  String get htmlVaultSavedTitle => 'U ruajt në kasafortë';

  @override
  String get htmlViewInVault => 'Shiko në kasafortë';

  @override
  String get imageApplyCrop => 'Zbato prerjen';

  @override
  String get imageClearStrokes => 'Pastro vijat';

  @override
  String get imageCrop => 'Prit';

  @override
  String get imageDoneSave => 'U krye — ruaj';

  @override
  String get imageDragHint => 'Tërhiq zonën me gisht ose me miun.';

  @override
  String get imageDraw => 'Vizato';

  @override
  String get imageDrawHint => 'Vizato mbi imazh me gisht ose me miun (e kuqe).';

  @override
  String get imageEditTitle => 'Ndrysho imazhin';

  @override
  String get imageLoadFailed => 'Imazhi nuk mund të ngarkohej';

  @override
  String get imageNoChanges => 'Pa ndryshime.';

  @override
  String get imageReplace => 'Zëvendëso';

  @override
  String get imageReplaced => 'Imazhi u zëvendësua.';

  @override
  String get imageRotate => 'Rrotullo';

  @override
  String get imageSaveAsNew => 'Ruaj si skedar të ri';

  @override
  String get imageSaveBody =>
      'Ruajtja si skedar i ri krijon një dokument të ri në kasafortë dhe origjinali mbetet i pandryshuar. Zëvendësimi e mbishkruan origjinalin në mënyrë të pakthyeshme.';

  @override
  String get imageSaveTitle => 'Ruaj imazhin e ndryshuar';

  @override
  String get imageSavedAsNew => 'U ruajt si dokument i ri.';

  @override
  String get imageSaving => 'Po ruhet …';

  @override
  String get imageStrokeLabel => 'Vija:';

  @override
  String get imageStrokeMedium => 'Mesatare';

  @override
  String get imageStrokeThick => 'E trashë';

  @override
  String get imageStrokeThin => 'E hollë';

  @override
  String imageTitleEdited(String title) {
    return '$title (e ndryshuar)';
  }

  @override
  String get inventoryCsvExported => 'CSV u eksportua.';

  @override
  String get inventoryCsvTooltip => 'Eksporto si CSV';

  @override
  String get inventoryExportCancelled => 'Eksporti u anulua.';

  @override
  String get inventoryHtmlTooltip =>
      'Hape si shabllon HTML (inventari & lista e kontrollit, printim bardh e zi)';

  @override
  String inventoryIntro(String title) {
    return 'Inventari i “$title” me vlera të vlerësuara — për sigurimin e sendeve shtëpiake ose të shpërnguljes. Vlerat janë vlerësimet e tua, jo një vlerësim zyrtar.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sende',
      one: '1 send',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'po ngarkohet …';

  @override
  String get inventoryNoBoxes => 'Nuk ka kuti.';

  @override
  String get inventoryOverview => 'Përmbledhja';

  @override
  String get inventoryPdfPreview => 'Parapamja PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventari & Lista e kontrollit – $title';
  }

  @override
  String get inventoryTitle => 'Inventari i sigurimit';

  @override
  String get keysAdd => 'Çelës';

  @override
  String get keysAddTitle => 'Shto çelës';

  @override
  String get keysAllHandedOver =>
      'Të gjithë çelësat janë shënuar si të dorëzuar — asnjë nuk mungon për dorëzim të mëvonshëm.';

  @override
  String keysDeleteMessage(String type) {
    return 'Regjistrimi “$type” do të fshihet.';
  }

  @override
  String get keysDeleteTitle => 'Të fshihet regjistrimi i çelësit?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Dorëzimi i mëvonshëm i çelësave – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Dokumento çelësat që mungojnë (të padorëzuar) si dorëzim të mëvonshëm (shabllon HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Dokumento dorëzimin e mëvonshëm';

  @override
  String get keysEmpty => 'Ende nuk janë regjistruar çelësa.';

  @override
  String get keysHandedOver => 'i dorëzuar';

  @override
  String get keysHandedOverLabel => 'I dorëzuar';

  @override
  String get keysLabelLabel => 'Etiketimi';

  @override
  String get keysNoLabel => 'pa etiketim';

  @override
  String get keysNotHandedOver => 'i padorëzuar';

  @override
  String get keysQuantityLabel => 'Numri';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Faturë çelësash – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Faturë e parambushur për çelësat e dorëzuar (shabllon HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Krijo faturë çelësash';

  @override
  String get keysTitle => 'Regjistri i çelësave';

  @override
  String get keysTypeLabel => 'Lloji i çelësit';

  @override
  String get labelsDecreaseStartTooltip => 'Zvogëlo pozicionin fillestar';

  @override
  String get labelsIncreaseStartTooltip => 'Rrit pozicionin fillestar';

  @override
  String get labelsLayoutCompact => 'Kompakt (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Paraqitja:';

  @override
  String get labelsLayoutLarge => 'E madhe (2 × 4)';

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
      other: '$countString etiketa në fillim të fletës së parë mbeten të lira.',
      one: '1 etiketë në fillim të fletës së parë mbetet e lirë.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Fleta e mbetur: printimi fillon nga etiketa';

  @override
  String get labelsListLayoutNote =>
      'Në paraqitjen e listës nuk ka vende fikse etiketash — pozicioni fillestar nuk zbatohet aty.';

  @override
  String get labelsNewSheetNote =>
      'Fletë e re: printimi fillon te etiketa e parë.';

  @override
  String get labelsNoneUnprinted =>
      'Nuk ka etiketa të paprintuara. Çaktivizo çelësin për të printuar përsëri të gjitha etiketat.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString nga $totalString kuti në fletë';
  }

  @override
  String get labelsOnlyUnprinted => 'Vetëm etiketat ende të paprintuara';

  @override
  String get labelsShareButton => 'Ndaj';

  @override
  String get labelsShareSubject => 'Etiketat QR';

  @override
  String get labelsSheetSaved => 'Fleta e etiketave u ruajt.';

  @override
  String get labelsSheetShared => 'Fleta e etiketave u nda.';

  @override
  String get labelsTitle => 'Fleta e etiketave QR';

  @override
  String get landlordAddressLabel => 'Adresa e banesës *';

  @override
  String landlordDocTitle(String address) {
    return 'Vërtetim banimi nga qiradhënësi $address';
  }

  @override
  String get landlordFillAll =>
      'Plotëso të gjitha të dhënat — parapamja do të shfaqet këtu.';

  @override
  String get landlordLandlordLabel =>
      'Qiradhënësi / personi që ofron banesën *';

  @override
  String get landlordMoveInDateLabel => 'Data e hyrjes';

  @override
  String get landlordSaveToVault => 'Ruaj në kasafortë';

  @override
  String get landlordSavedToVault => 'PDF-ja u ruajt në kasafortë.';

  @override
  String get landlordSaving => 'Po ruhet …';

  @override
  String get landlordTenantLabel => 'Personi që hyn (qiramarrësi) *';

  @override
  String get ledgerAdd => 'Regjistrim';

  @override
  String get ledgerAmountLabel => 'Shuma';

  @override
  String get ledgerBalance => 'Bilanci';

  @override
  String get ledgerDateLabel => 'Data';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Regjistrimi “$title” do të fshihet.';
  }

  @override
  String get ledgerDeleteTitle => 'Të fshihet regjistrimi?';

  @override
  String get ledgerDeposit => 'Depozita';

  @override
  String get ledgerEmpty =>
      'Nuk ka regjistrime. Regjistro këtu depozitën dhe pagesat e qirasë — ato shfaqen në procesverbalin e dorëzimit.';

  @override
  String get ledgerEntryTitle => 'Regjistrim në regjistër';

  @override
  String get ledgerExpense => 'Shpenzim';

  @override
  String get ledgerIncoming => 'Hyrje';

  @override
  String get ledgerInvalidAmount => 'Shkruaj një shumë të vlefshme.';

  @override
  String get ledgerLocalNote =>
      'Regjistër thjesht lokal për depozitën dhe qiranë. Nuk kryhet asnjë pagesë dhe nuk nevojitet IBAN.';

  @override
  String get ledgerNoteLabel => 'Shënim';

  @override
  String get ledgerRent => 'Qiraja';

  @override
  String get ledgerTitleLabel => 'Përshkrimi *';

  @override
  String get legalBackupText =>
      'Kopjet rezervë janë të enkriptuara me AES-256-GCM; çelësi nxirret nga fjalëkalimi yt me PBKDF2 (210.000 përsëritje). Nuk ka rikuperim të fjalëkalimit: fjalëkalimi i humbur = kopja rezervë e humbur.';

  @override
  String get legalBackupTitle => 'Kopja rezervë dhe fjalëkalimi';

  @override
  String get legalDeadlinesText =>
      'Të gjitha afatet (p.sh. regjistrimi i adresës në zyrën e qytetarëve, afatet e njoftimit për ndërprerje, kërkesa për ridrejtimin e postës) janë vlera orientuese jodetyruese. Afatet ligjore mund të ndryshojnë në varësi të vendit, kontratës dhe rastit individual — kontrolloji në vend dhe në kontratën tënde. Aplikacioni nuk ofron këshilla ligjore.';

  @override
  String get legalDeadlinesTitle =>
      'Afatet në listën e kontrollit, dokumentet dhe abonimet';

  @override
  String get legalDepositRentText =>
      'Regjistri i depozitës dhe i qirasë është një shënim thjesht privat, lokal. Nuk kryhet asnjë pagesë përmes aplikacionit, nuk nevojitet IBAN dhe nuk është i integruar asnjë shërbim pagese.';

  @override
  String get legalDepositRentTitle => 'Depozita dhe qiraja';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma e shkurtër (në çdo PDF të procesverbalit): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Procesverbali i dorëzimit dhe nënshkrimet';

  @override
  String get legalHashChainText =>
      'Çdo procesverbal i nënshkruar përmban një zinxhir hash SHA-256. Ai i bën të dallueshme ndryshimet e mëvonshme në të dhënat e regjistruara (verifikimi është i mundur në aplikacion). Ai nuk i pengon ndryshimet dhe nuk zëvendëson procedurat noteriale ose zyrtare.';

  @override
  String get legalHashChainTitle => 'Zinxhiri hash';

  @override
  String get legalInventoryText =>
      'Vlerat e regjistruara në inventar janë vlerësime të përdoruesit. Ato nuk janë një vlerësim zyrtar dhe as një premtim nga një sigurues.';

  @override
  String get legalInventoryTitle => 'Inventari i sigurimit dhe vlerësimet';

  @override
  String get legalPrivacyText =>
      'UmzugTresor nuk mbledh të dhëna, nuk operon serverë, nuk integron SDK të palëve të treta dhe nuk ka leje për internet ose statusin e rrjetit. Të gjitha të dhënat mbeten lokalisht në pajisje. Eksportet kryhen vetëm kur i ruan ose i ndan aktivisht përmes dialogut të sistemit. Deklarata e plotë e privatësisë është e përfshirë në projekt te docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privatësia';

  @override
  String get legalRedactionText =>
      'Errësimi punon mbi bazë rasteri: faqja paraqitet si imazh, zonat e zgjedhura errësohen si pikselë dhe rezultati është një PDF e re pa shtresë teksti. Përmbajtja e errësuar nuk përfshihet në rezultat. Origjinali mbetet i pandryshuar në pajisje — kontrollo gjithmonë rezultatin para se ta përcjellësh dhe mos përcill kurrë aksidentalisht origjinalin.';

  @override
  String get legalRedactionTitle => 'Errësimi i PDF-së';

  @override
  String get legalRemindersText =>
      'Kujtesat planifikohen lokalisht me alarme jo të sakta (rreth orës 09:00). Në varësi të prodhuesit të pajisjes dhe optimizimit të baterisë, ato mund të mbërrijnë me vonesë. Për afatet kritike, vendosi gjithashtu një alarm tëndin.';

  @override
  String get legalRemindersTitle => 'Kujtesat';

  @override
  String get legalTitle => 'Informacion ligjor & Shënime';

  @override
  String get metersAdd => 'Matës';

  @override
  String get metersAddTitle => 'Shto lexim matësi';

  @override
  String get metersCheckTitle => 'Kontrollo leximin e matësit';

  @override
  String get metersConfirmValue => 'Vlera është e saktë — ruaj';

  @override
  String get metersCourseEmpty =>
      'Ende nuk ka lexime matësish në dorëzimet e kësaj banese.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Vlera fillestare';

  @override
  String get metersCourseTitle => 'Historiku i matësit';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Gjithsej $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Leximi i ri *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Leximi i ri ($current) është MË I ULËT se leximi i vjetër ($previous). Kjo është e pazakontë dhe mund të tregojë një gabim leximi ose shkrimi.\n\nRuaje vetëm nëse vlera është vërtet e saktë (p.sh. ndërrim matësi). Paralajmërimi i konfirmuar shfaqet në procesverbal.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Leximi i matësit për $type do të fshihet.';
  }

  @override
  String get metersDeleteTitle => 'Të fshihet leximi i matësit?';

  @override
  String get metersEditTitle => 'Ndrysho leximin e matësit';

  @override
  String get metersEmpty => 'Ende nuk janë regjistruar lexime matësish.';

  @override
  String get metersInvalidReading =>
      'Shkruaj një lexim të ri të vlefshëm matësi.';

  @override
  String get metersNoPhoto => 'Pa foto';

  @override
  String get metersNumberLabel => 'Numri i matësit';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'I vjetër: $old · I ri: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Foto';

  @override
  String get metersPhotoPresent => 'Fotoja është e disponueshme';

  @override
  String get metersPreviousLabel => 'Leximi i vjetër (opsional)';

  @override
  String get metersTitle => 'Leximet e matësve';

  @override
  String get metersTypeElectricity => 'Energjia elektrike';

  @override
  String get metersTypeGas => 'Gazi';

  @override
  String get metersTypeHeating => 'Ngrohja';

  @override
  String get metersTypeLabel => 'Lloji i matësit';

  @override
  String get metersTypeOther => 'Tjetër';

  @override
  String get metersTypeWaterCold => 'Uji i ftohtë';

  @override
  String get metersTypeWaterWarm => 'Uji i ngrohtë';

  @override
  String get metersUnitLabel => 'Njësia';

  @override
  String get metersWarningLine => '⚠ Paralajmërimi u konfirmua';

  @override
  String get moneyEnterAmount => 'Shkruaj një shumë';

  @override
  String get moneyInvalidAmount => 'Shumë e pavlefshme (p.sh. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Shuma nuk duhet të jetë negative';

  @override
  String get moreAboutText =>
      'Offline-first · pa llogari · pa reklama · pa gjurmim. Të gjitha të dhënat mbeten në këtë pajisje; aplikacioni e përdor internetin vetëm për kontrollin e përditësimeve.';

  @override
  String get moreBackupSubtitle =>
      'Krijo ose rikthe një kopje rezervë të enkriptuar .utvault';

  @override
  String get moreLegalSubtitle => 'Shënime përgjegjësie, afate, privatësi';

  @override
  String get moreSearchSubtitle =>
      'Kërko në të gjitha modulet (lokalisht, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Pamja, kujtesat, importimi i fotove';

  @override
  String get moreStorageSubtitle =>
      'Shiko përdorimin e hapësirës dhe kontrollet e skedarëve';

  @override
  String get moreTemplatesSubtitle =>
      'CV, ndërprerje kontratash, faturë dhe më shumë — zgjidh një dizajn, plotësoje, ruaje si PDF';

  @override
  String get moreTemplatesTitle => 'Shabllonet & CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nShuma: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Ndrysho';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Rasti “$title” do të fshihet përfundimisht me regjistrimet e tij të fotove.';
  }

  @override
  String get moveCaseDeleteTitle => 'Të fshihet rasti?';

  @override
  String get moveCaseDeleteTooltip => 'Fshi rastin';

  @override
  String get moveCaseFallbackTitle => 'Rasti';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opsionale: lidh faturën/faturën e blerjes';

  @override
  String get moveCaseNoLink => 'Pa lidhje';

  @override
  String get moveCaseNoReceiptLinked => 'Nuk është lidhur faturë';

  @override
  String get moveCaseNotFound => 'Rasti nuk u gjet.';

  @override
  String get moveCasePhotoImportFailed => 'Fotoja nuk mund të importohej';

  @override
  String get moveCasePhotoRemoveTooltip => 'Hiq foton';

  @override
  String get moveCasePhotosLoadFailed => 'Fotot nuk mund të ngarkoheshin';

  @override
  String get moveCasePickReceiptTitle => 'Zgjidh faturën';

  @override
  String get moveCaseSectionPhotos => 'Fotot';

  @override
  String get moveCaseSectionReceipt => 'Fatura e blerjes nga kasaforta';

  @override
  String get moveCaseStatusClosed => 'i mbyllur';

  @override
  String get moveCaseStatusInProgress => 'në përpunim';

  @override
  String get moveCaseStatusOpen => 'i hapur';

  @override
  String get moveCaseStatusResolved => 'i zgjidhur';

  @override
  String get moveCaseTypeDamage => 'Dëmtimi';

  @override
  String get moveCaseTypeReturn => 'Kthimi';

  @override
  String get moveCaseVaultError => 'Kasaforta nuk mund të ngarkohej.';

  @override
  String get moveCaseVaultLoading => 'Po ngarkohet kasaforta …';

  @override
  String get moveCasesAddLabel => 'Rast';

  @override
  String get moveCasesCreate => 'Krijo';

  @override
  String get moveCasesCreateTitle => 'Krijo rast';

  @override
  String get moveCasesEmpty =>
      'Ende nuk ka raste. Regjistro këtu kthimet dhe dëmtimet — me foto dhe faturën e blerjes nga kasaforta.';

  @override
  String get moveCasesFieldAmount => 'Shuma (opsionale)';

  @override
  String get moveCasesFieldDescription => 'Përshkrimi';

  @override
  String get moveCasesFieldTitle => 'Titulli *';

  @override
  String get moveCasesTitle => 'Kthimet & Dëmtimet';

  @override
  String get moveDetailBoxesSubtitle =>
      'Krijo kuti, regjistro sende, mbaj statusin';

  @override
  String get moveDetailBoxesTitle => 'Kutitë';

  @override
  String get moveDetailCasesSubtitle =>
      'Raste me foto, status dhe faturën e blerjes nga kasaforta';

  @override
  String get moveDetailChecklistSubtitle =>
      'Lista gjermane e kontrollit të shpërnguljes me afate në raport me ditën e shpërnguljes';

  @override
  String get moveDetailCostsSubtitle =>
      'Kostot e shpërnguljes me shiritin e përparimit të buxhetit dhe faturat';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Shpërngulja “$title” do të fshihet përfundimisht me të gjitha kutitë, sendet, pikat e listës së kontrollit dhe kostot.';
  }

  @override
  String get moveDetailDeleteTitle => 'Të fshihet shpërngulja?';

  @override
  String get moveDetailFindSubtitle =>
      'Kërko një send — vendndodhja, dhoma e destinacionit dhe statusi me një shikim';

  @override
  String get moveDetailFindTitle => 'Ku është …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Nga: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Eksporto inventarin me vlera të vlerësuara si PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Fletë A4 me shenja prerjeje si PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dita e shpërnguljes e hapur';

  @override
  String get moveDetailScanSubtitle =>
      'Skano etiketën — kutia hapet drejtpërdrejt (offline)';

  @override
  String get moveDetailTitle => 'Shpërngulja';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Kutia $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nÇmontimi: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Gjerësia e derës $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Shkruaj një term kërkimi — kërkohet në kuti, sende dhe shënimet e tyre (përfshirë gjerësinë e derës, shkallët dhe çmontimin). Gjithçka offline.';

  @override
  String get moveFindFieldLabel => 'Kërko send, dhomë ose shënim';

  @override
  String get moveFindHintExample => 'p.sh. trapano, kuzhina, shkallët';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Vendndodhja: ';

  @override
  String get moveFindNoRoom => 'pa dhomë destinacioni';

  @override
  String moveFindNotFound(String query) {
    return 'Nuk u gjet asgjë për “$query”.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Dhoma e destinacionit $room';
  }

  @override
  String get moveFindSearchFailed => 'Kërkimi nuk mund të kryhej.';

  @override
  String moveFindStairs(String note) {
    return '\nShkallët/qasja: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Statusi: $status';
  }

  @override
  String get moveFindTitle => 'Ku është …?';

  @override
  String get moveFormBudgetLabel => 'Buxheti (opsional)';

  @override
  String get moveFormChecklistNote =>
      'Gjatë krijimit, lista gjermane e kontrollit të shpërnguljes me afate relative ndaj ditës së shpërnguljes krijohet automatikisht.';

  @override
  String get moveFormEditTitle => 'Ndrysho shpërnguljen';

  @override
  String get moveFormInvalidAmount => 'Shumë e pavlefshme';

  @override
  String get moveFormMovingDayLabel => 'Dita e shpërnguljes';

  @override
  String get moveFormMovingDayUnset =>
      'Ende e pacaktuar (afatet e listës së kontrollit e nevojiten)';

  @override
  String get moveFormNewAddress => 'Adresa e re';

  @override
  String get moveFormNewTitle => 'Shpërngulje e re';

  @override
  String get moveFormOldAddress => 'Adresa e vjetër';

  @override
  String get moveFormSaving => 'Po ruhet …';

  @override
  String get moveFormTitleLabel => 'Titulli *';

  @override
  String get moveFormTitleRequired => 'Shkruaj një titull';

  @override
  String get moveListAddLabel => 'Shpërngulje';

  @override
  String get moveListEmpty =>
      'Ende nuk ka shpërngulje.\nKrijo një shpërngulje — lista gjermane e kontrollit të shpërnguljes do të krijohet automatikisht me afate.';

  @override
  String get moveListTitle => 'Shpërnguljet';

  @override
  String moveListToAddress(String address) {
    return 'Për në: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Dita e shpërnguljes: $date';
  }

  @override
  String get moveMovingDayOpen => 'Dita e shpërnguljes ende e hapur';

  @override
  String get moveNotFound => 'Shpërngulja nuk u gjet.';

  @override
  String get moveSectionStatus => 'Statusi';

  @override
  String get moveStatusActive => 'Aktive';

  @override
  String get moveStatusArchived => 'E arkivuar';

  @override
  String get moveStatusDone => 'E përfunduar';

  @override
  String get moveStatusPlanning => 'Në planifikim';

  @override
  String get navHandover => 'Dorëzimi';

  @override
  String get navMore => 'Më shumë';

  @override
  String get navMove => 'Shpërngulja';

  @override
  String get navStart => 'Fillimi';

  @override
  String get navVault => 'Kasaforta';

  @override
  String get notifyChannelDescription =>
      'Kujtesa për afatet e ndërprerjes dhe të skadimit (lokalisht, pa server).';

  @override
  String get notifyChannelName => 'Kujtesat e afateve';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Afati: $title';
  }

  @override
  String get notifyDepositBody =>
      'Afati i vetëvendosur për kthimin e depozitës është arritur — kontrollo statusin.';

  @override
  String get notifyDepositTitle => 'Depozita: kthimi skadon';

  @override
  String get notifyExpiryBody =>
      'Kontrata/dokumenti do të skadojë së shpejti — kontrolloje tani.';

  @override
  String get notifyGuaranteeBody =>
      'Fundi i garancisë që ke shkruar po afron — shënim yt, jo këshillë ligjore.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garancia (shënim yt) përfundon: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Dita e fundit për ndërprerjen e kontratës po afron — kontrolloje tani.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Ndërpre kontratën deri më: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Afati i vetëvendosur për faturimin e shpenzimeve shtesë është arritur — kontrollo statusin.';

  @override
  String get notifyUtilitiesTitle => 'Faturimi i shpenzimeve shtesë: afati';

  @override
  String get notifyWarrantyBody =>
      'Garancia e shkruar përfundon së shpejti — kontrolloje tani.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garancia skadon: $title';
  }

  @override
  String get offlineNote =>
      'Gjithçka mbetet në pajisjen tënde — interneti vetëm për kontrollin e përditësimeve, pa llogari, pa reklama.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString ditë',
      one: '1 ditë',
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
      other: '$valueString muaj',
      one: '1 muaj',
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
      other: '$valueString javë',
      one: '1 javë',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Tjetra';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor nuk ka nevojë për llogari dhe as për re. Të gjitha funksionet funksionojnë në këtë pajisje dhe të gjitha të dhënat mbeten këtu. Aplikacioni e përdor internetin vetëm për kontrollin e përditësimeve — një skedar i vogël versioni, pa dalë asnjë e dhënë nga pajisja jote.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Procesverbale dorëzimi me zinxhir hash dhe nënshkrime, kuti me etiketa QR dhe skaner, listë kontrolli me afate — plus kasafortën për dokumentet, abonimet dhe kartën e urgjencës.';

  @override
  String get onboardingPage2Title => 'Dorëzimi, Shpërngulja, Kasaforta';

  @override
  String get onboardingPage3Text =>
      'Meqë asgjë nuk ruhet në re, të dhënat e tua i siguron vetë: si një skedar i enkriptuar .utvault me fjalëkalimin tënd. Fjalëkalimi i humbur = kopja rezervë e humbur. Krijo rregullisht një kopje rezervë te “Më shumë → Kopja rezervë”.';

  @override
  String get onboardingPage3Title => 'Kopja rezervë është detyra jote';

  @override
  String get onboardingSkip => 'Kapërce';

  @override
  String get onboardingStart => 'Fillo';

  @override
  String get onboardingWelcome => 'Mirë se erdhe';

  @override
  String get pdfApply => 'Zbato';

  @override
  String get pdfBackgroundLabel => 'Sfondi:';

  @override
  String get pdfBold => 'E trashë';

  @override
  String get pdfColorBlack => 'E zezë';

  @override
  String get pdfColorBlue => 'Blu';

  @override
  String get pdfColorChoose => 'Zgjidh ngjyrën';

  @override
  String get pdfColorFieldLabel => 'Ngjyra';

  @override
  String get pdfColorGreen => 'E gjelbër';

  @override
  String get pdfColorGrey => 'Gri';

  @override
  String get pdfColorLabel => 'Ngjyra:';

  @override
  String get pdfColorPicker => 'Zgjedhësi i ngjyrave';

  @override
  String get pdfColorRed => 'E kuqe';

  @override
  String get pdfColorSampled => 'Ngjyra u mor nga faqja.';

  @override
  String get pdfColorWhite => 'E bardhë';

  @override
  String get pdfColorYellow => 'E verdhë';

  @override
  String get pdfContinueToPlacement => 'Vazhdo te vendosja';

  @override
  String get pdfCoverApplied =>
      'Zona u mbulua (skedar i ri pune). Tani mund të vendoset tekst ose imazh në këtë pikë, ose rezultati mund të eksportohet.';

  @override
  String get pdfCoverArea => 'Mbulo zonën';

  @override
  String get pdfCoverFailed => 'Mbulimi dështoi';

  @override
  String get pdfCoverImageHere => 'Vendos imazhin këtu';

  @override
  String get pdfCoverInfoBody =>
      'Drejtkëndëshi lyhet me ngjyrë. Përmbajtja poshtë tij mbetet në skedar dhe mund të kopjohet — për ta hequr përfundimisht, përdor “Errëso vërtet”.';

  @override
  String get pdfCoverInfoTitle => 'Mbulo vetëm vizualisht';

  @override
  String get pdfCoverPhotoHint =>
      'Shënim: mbi foto ose modele, mbulimi mund të jetë i dukshëm. Për vende të tilla, “Errësimi” është zgjedhja më e pastër.';

  @override
  String get pdfCoverPlaceTextTitle => 'Vendos tekst në këtë pikë';

  @override
  String get pdfCoverTextHere => 'Vendos tekstin këtu';

  @override
  String get pdfDragAreaHint => 'Tërhiq zonën me gisht ose me miun:';

  @override
  String get pdfDuplicate => 'Dyfisho';

  @override
  String get pdfEditAddTextBlock => 'Shto bllok teksti';

  @override
  String get pdfEditAllHidden => 'Të gjithë elementet janë të fshehur.';

  @override
  String get pdfEditApplyElements => 'Shkruaj elementet në faqe';

  @override
  String get pdfEditApplyFailed => 'Zbatimi dështoi';

  @override
  String get pdfEditElementsHeading => 'Elementet (rendi i vizatimit):';

  @override
  String get pdfEditElementsMode => 'Elementet';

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
      other: '$countString elementë',
      one: '1 element',
    );
    return '$_temp0 u shkruan në faqen $pageString (skedar i ri).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Shkronjat rikrijohen sa më ngjashëm të jetë e mundur. Shkronjat origjinale janë të përfshira vetëm pjesërisht në skedar dhe nuk mund të ripërdoren saktësisht.';

  @override
  String get pdfEditInfoBody =>
      '“Ndrysho rreshtin”: prek një rresht teksti dhe zëvendësoje vizualisht — teksti origjinal mbetet në skedar dhe mund të gjendet e kopjohet ende; heqja përfundimtare është e mundur vetëm përmes “Errëso”. “Elementet”: vendos tekst, imazhe dhe nënshkrime të reja në faqe. Nënshkrimi futet si imazh — jo një nënshkrim dixhital (kriptografik).';

  @override
  String get pdfEditInfoTitle => 'Dy mënyra në një faqe';

  @override
  String get pdfEditLineMode => 'Ndrysho rreshtin';

  @override
  String get pdfEditLineReplaced =>
      'Rreshti u zëvendësua (skedar i ri). Teksti origjinal mbetet në skedar dhe mund të kopjohet.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rreshta teksti u zbuluan — prek një rresht.',
      one: '1 rresht teksti u zbulua — prek një rresht.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Teksti zëvendësues më i gjatë nuk mbështillet automatikisht si në Word. Pas zëvendësimit, kontrollo që gjithçka të nxërë në faqe.';

  @override
  String get pdfEditNewLineText => 'Teksti i ri i rreshtit';

  @override
  String get pdfEditNoLineHere => 'Nuk ka rresht teksti në këtë pikë.';

  @override
  String get pdfEditNoTextLayer =>
      'Kjo faqe nuk ka shtresë teksti (skanim) — ndryshimi i rreshtave nuk është i mundur, elementet po.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Origjinali: $fontName → i vizatuar përsëri si $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Faqja nuk mund të ngarkohej';

  @override
  String get pdfEditReplaceAction => 'Zëvendëso';

  @override
  String get pdfEditReplaceLineTitle => 'Zëvendëso rreshtin (vizualisht)';

  @override
  String get pdfEditShowLines => 'Shfaq rreshtat e zbuluar';

  @override
  String get pdfEditTitle => 'Ndrysho faqen';

  @override
  String get pdfEditToggleVisibility => 'Shfaq/fshih';

  @override
  String get pdfEditUnknownFont => 'shkronja të panjohura';

  @override
  String get pdfEnterText => 'Shkruaj një tekst.';

  @override
  String get pdfExportCancelled => 'Eksporti u anulua.';

  @override
  String get pdfExportCancelledShort => 'U anulua.';

  @override
  String get pdfExportCurrent => 'Eksporto gjendjen aktuale';

  @override
  String get pdfExportCurrentSaved => 'Gjendja aktuale u ruajt.';

  @override
  String get pdfExportCurrentShared => 'Gjendja aktuale u nda.';

  @override
  String get pdfExportFileSaved => 'Skedari u ruajt.';

  @override
  String get pdfExportFileShared => 'Skedari u nda.';

  @override
  String get pdfExportNewPdfSaved => 'PDF-ja e re u ruajt.';

  @override
  String get pdfExportNewPdfShared => 'PDF-ja e re u nda.';

  @override
  String get pdfExportPdfSaved => 'PDF-ja u ruajt.';

  @override
  String get pdfExportPdfShared => 'PDF-ja u nda.';

  @override
  String get pdfExportRedactedSaved => 'PDF-ja e errësuar u ruajt.';

  @override
  String get pdfExportRedactedShared => 'PDF-ja e errësuar u nda.';

  @override
  String get pdfExportResult => 'Eksporto rezultatin';

  @override
  String get pdfExportResultInAppFolder =>
      'Rezultati ndodhet në dosjen e aplikacionit (eksporti u anulua).';

  @override
  String get pdfExportStampedSaved => 'PDF-ja e vulosur u ruajt.';

  @override
  String get pdfExportStampedShared => 'PDF-ja e vulosur u nda.';

  @override
  String get pdfEyedropper => 'Pipeta';

  @override
  String get pdfImage => 'Imazhi';

  @override
  String get pdfItalic => 'Kursive';

  @override
  String get pdfLine => 'Vija';

  @override
  String get pdfLoadFailed => 'PDF-ja nuk mund të lexohej';

  @override
  String get pdfLock => 'Kyç';

  @override
  String get pdfMoveDown => 'Lëviz poshtë';

  @override
  String get pdfMoveUp => 'Lëviz lart';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Faqja $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Shënimet';

  @override
  String get pdfObjectsEmptyBody =>
      'Kjo PDF nuk përmban shënime dhe as fusha formulari.';

  @override
  String get pdfObjectsEmptyTitle => 'Nuk ka objekte';

  @override
  String get pdfObjectsFormFields => 'Fushat e formularit';

  @override
  String get pdfObjectsInfoBody =>
      'Objektet e hequra janë vërtet të hequra në rezultat (pa lyerje sipër). Fushat e formularit nuk shfaqen gjithashtu si shënime — shënimi i tyre widget hiqet me fushën.';

  @override
  String get pdfObjectsInfoTitle => 'Shënimet dhe fushat e formularit';

  @override
  String get pdfObjectsLoadFailed => 'Objektet nuk mund të lexoheshin';

  @override
  String get pdfObjectsRemoveConfirm => 'Hiq';

  @override
  String get pdfObjectsRemoveFailed => 'Heqja dështoi';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objekte do të hiqen nga një kopje e re pune. Origjinali mbetet i pandryshuar.',
      one:
          '1 objekt do të hiqet nga një kopje e re pune. Origjinali mbetet i pandryshuar.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hiq përzgjedhjen ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Të hiqen objektet?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objekte u hoqën (skedar i ri pune). Eksporto rezultatin nëse gjithçka përshtatet.',
      one:
          '1 objekt u hoq (skedar i ri pune). Eksporto rezultatin nëse gjithçka përshtatet.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Hiq objektet';

  @override
  String get pdfObjectsUnnamed => '(pa emër)';

  @override
  String get pdfPageColon => 'Faqja:';

  @override
  String get pdfPageLoadFailed => 'Faqja nuk mund të paraqitej';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Faqja $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Zbato rendin';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString faqe do të hiqen nga kopja e punës (origjinali mbetet i pandryshuar).',
      one:
          '1 faqe do të hiqet nga kopja e punës (origjinali mbetet i pandryshuar).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Fshi përzgjedhjen';

  @override
  String get pdfPagesDeleteTitle => 'Të fshihen faqet?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString faqe u fshinë.',
      one: '1 faqe u fshi.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Fshirja, renditja, rrotullimi dhe ndarja e faqeve punon strukturisht — teksti i faqeve mbetet tekst. Ndryshimi i tekstit ekzistues nuk është i mundur. Origjinali mbetet i pandryshuar; eksporto rezultatin në fund.';

  @override
  String get pdfPagesInfoTitle => 'Teksti ruhet';

  @override
  String get pdfPagesOrderApplied => 'Rendi i ri u zbatua.';

  @override
  String get pdfPagesRotateFirst => 'Rrotullo (përzgjedhja e parë)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Faqja $pageString u rrotullua me 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString faqe të zgjedhura.',
      one: '1 faqe e zgjedhur.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Ndaj te përzgjedhja';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Shtrirja e faqeve $startString–$endString u ruajt si skedar më vete.';
  }

  @override
  String get pdfPagesSplitShared => 'Shtrirja u nda.';

  @override
  String get pdfPagesTapToSelect => 'Prek faqet për t\'i zgjedhur.';

  @override
  String get pdfPagesTitle => 'Menaxho faqet';

  @override
  String get pdfPick => 'Zgjidh PDF-në';

  @override
  String pdfPickOther(String name) {
    return 'Zgjidh PDF tjetër ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Vendos imazhin';

  @override
  String get pdfPlaceTextTitle => 'Vendos tekstin';

  @override
  String get pdfPlacementApply => 'Vendos dhe eksporto si PDF të re';

  @override
  String get pdfPlacementFailed => 'Vendosja dështoi';

  @override
  String get pdfPlacementHint =>
      'Tërhiq elementin me gisht, ndrysho madhësinë te doreza e këndit poshtë djathtas. Origjinali mbetet i pandryshuar — rezultati është një skedar i ri.';

  @override
  String get pdfPlacementUnknownElement => 'Element i panjohur.';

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

    return 'Pozicioni: $xString × $yString pt · Gjerësia: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Mbulo drejtkëndëshin me ngjyrë, pastaj vendos tekst/imazh';

  @override
  String get pdfProCreatePdf => 'Krijo PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Kompozo faqe bosh (tekst, imazh, forma) dhe ruaji në kasafortë';

  @override
  String get pdfProCurrentDate => 'Data aktuale';

  @override
  String get pdfProEnterStampText => 'Shkruaj fillimisht një tekst vule.';

  @override
  String get pdfProFavorites => 'Të preferuarat';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Të preferuarat e vulave nuk mund të ngarkoheshin';

  @override
  String get pdfProInfoBody =>
      'PDF Pro punon strukturisht: teksti ekzistues ruhet dhe mund të kopjohet. Kufi i ndershëm: teksti ekzistues mund të zëvendësohet vetëm vizualisht (mbulo dhe rishkruaj) — teksti origjinal mbetet në skedar në atë rast; heqja përfundimtare është e mundur vetëm përmes errësimit raster. Origjinali mbetet gjithmonë i pandryshuar.';

  @override
  String get pdfProInfoTitle => 'Ndryshim i vërtetë me shtresë teksti';

  @override
  String get pdfProManagePagesSubtitle =>
      'Fshi, rirendit, rrotullo, ndaj — me parapamje';

  @override
  String get pdfProManageSignatures => 'Menaxho nënshkrimet e ruajtura';

  @override
  String get pdfProManageSignaturesSubtitle => 'Krijo, shiko, fshi';

  @override
  String get pdfProObjectsSubtitle =>
      'Listo dhe fshi shënimet dhe fushat e formularit';

  @override
  String get pdfProPageEditor => 'Ndrysho faqen (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Prek një rresht dhe zëvendësoje — ose vendos tekst, imazhe dhe nënshkrime në faqe';

  @override
  String get pdfProPageNumbers => 'Numrat e faqeve (“Faqja X nga Y”)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString faqe',
      one: '1 faqe',
    );
    return 'Zgjidh PDF tjetër ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Foto ose imazh nga një skedar';

  @override
  String get pdfProPlaceSignature => 'Vendos nënshkrimin e ruajtur';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Fut një nënshkrim të ripërdorshëm';

  @override
  String get pdfProPlaceStamp => 'Vendos vulën';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst në kornizë, i kuq ose gri';

  @override
  String get pdfProPlaceTextSubtitle => 'Tekst i lirë me madhësi dhe ngjyrë';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Kërko tekst, mbuloje dhe rishkruaje — teksti origjinal mbetet në skedar';

  @override
  String get pdfProSaveFavorite => 'Ruaj si të preferuar';

  @override
  String get pdfProStampAction => 'Vulos';

  @override
  String get pdfProStampAllTitle => 'Vulos në të gjitha faqet';

  @override
  String get pdfProStampPages => 'Vulos numrat e faqeve / datën';

  @override
  String get pdfProStampPagesSubtitle => 'Në të gjitha faqet, poshtë në mes';

  @override
  String get pdfRectangle => 'Drejtkëndësh';

  @override
  String get pdfReplaceAnyway => 'Zëvendëso gjithsesi';

  @override
  String get pdfReplaceApplyExport => 'Zëvendëso dhe eksporto si PDF të re';

  @override
  String get pdfReplaceBgSampled => 'Ngjyra e sfondit u mor nga faqja.';

  @override
  String get pdfReplaceCaseSensitive => 'Ndaj shkronjat e mëdha/të vogla';

  @override
  String get pdfReplaceEnterQuery => 'Shkruaj një tekst kërkimi.';

  @override
  String get pdfReplaceEnterReplacement => 'Shkruaj një tekst zëvendësues.';

  @override
  String get pdfReplaceFailed => 'Zëvendësimi dështoi';

  @override
  String get pdfReplaceFontNote =>
      'Shkronjat rikrijohen sa më ngjashëm të jetë e mundur. Shkronjat origjinale janë të përfshira vetëm pjesërisht në skedar dhe nuk mund të ripërdoren saktësisht. Teksti zëvendësues më i gjatë nuk mbështillet automatikisht si në Word — pas zëvendësimit, kontrollo që gjithçka të nxërë në faqe.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Madhësia e shkronjave duhet të jetë më e madhe se 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'U gjetën $countString përputhje. Prek një përputhje të theksuar për ta zëvendësuar.',
      one:
          'U gjet 1 përputhje. Prek një përputhje të theksuar për ta zëvendësuar.',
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
      other: '$countString përputhje në këtë faqe',
      one: '1 përputhje në këtë faqe',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Teksti i ri shkruhet mbi pikën e mbuluar. Teksti origjinal mbetet në skedar dhe mund të gjendet e kopjohet ende. Për ta hequr tekstin përfundimisht, përdor “Errëso”.';

  @override
  String get pdfReplaceInfoTitle => 'Zëvendësimi vizual';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nuk ka përputhje për “$query”.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nuk ka përputhje për “$query”. Shënim: faqja(et) $pages nuk kanë shtresë teksti (skanim) — aty nuk mund të kërkohet.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Faqja(et) $pages nuk kanë shtresë teksti (skanim) dhe nuk u kërkuan.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nPrandaj zëvendësimi mund të jetë i dukshëm në dokument. Të zëvendësohet gjithsesi?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Zëvendësimi mund të bie në sy';

  @override
  String get pdfReplaceReplacementLabel => 'Teksti zëvendësues';

  @override
  String get pdfReplaceSearchLabel => 'Teksti i kërkimit';

  @override
  String get pdfReplaceSelectHitFirst => 'Zgjidh fillimisht një përputhje.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'E zgjedhur: “$text” (faqja $pageString';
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
  String get pdfReplaceTitle => 'Zëvendëso tekstin (vizualisht)';

  @override
  String get pdfSaveSafTooltip => 'Ruaj PDF-në (SAF)';

  @override
  String get pdfSaved => 'PDF-ja u ruajt.';

  @override
  String get pdfSearchButton => 'Kërko';

  @override
  String get pdfSearchFailed => 'Kërkimi dështoi';

  @override
  String pdfSelectedElement(String label) {
    return 'E zgjedhur: $label';
  }

  @override
  String get pdfShareTooltip => 'Ndaj PDF-në';

  @override
  String get pdfShared => 'PDF-ja u nda.';

  @override
  String get pdfSignature => 'Nënshkrimi';

  @override
  String get pdfSizePtLabel => 'Madhësia (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Madhësia: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Prek faqen …';

  @override
  String get pdfText => 'Teksti';

  @override
  String get pdfTextColorLabel => 'Ngjyra e tekstit:';

  @override
  String get pdfToolsCompress => 'Kompreso PDF-në';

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

    return 'Rezultati ($resultBytesString bajt) nuk është më i vogël se origjinali ($originalBytesString bajt). Asgjë nuk u eksportua — origjinali mbetet skedari më i mirë.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Rikodo faqet si imazhe — me ndershmëri, me krahasim madhësish';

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

    return 'E kompresuar: $originalBytesString → $resultBytesString bajt.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Fut nënshkrimin';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Vendos lirisht në faqe një nënshkrim të ruajtur ose të ri (jo nënshkrim i kualifikuar)';

  @override
  String get pdfToolsHowBody =>
      'Faqet përpunohen në pajisje si imazhe. Rezultati është një PDF e re pa shtresë teksti (faqet nuk janë të kërkueshme) dhe pa metadatat e origjinalit. Origjinali mbetet gjithmonë i pandryshuar.';

  @override
  String get pdfToolsHowTitle => 'Si punojnë mjetet';

  @override
  String get pdfToolsMerge => 'Bashko PDF-të';

  @override
  String get pdfToolsMergeSubtitle =>
      'Disa PDF në një PDF të vetme në rendin e zgjedhur';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'U bashkuan: $countString PDF → u krijua skedar i ri.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Vendos tekst, vula dhe imazhe, menaxho faqet — shtresa e tekstit ruhet';

  @override
  String get pdfToolsProcessing =>
      'Po përpunohet — PDF-të e mëdha kërkojnë një moment.';

  @override
  String get pdfToolsRedact => 'Errëso vërtet (redaktim)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Zonat hiqen si pikselë — jo thjesht të lyera sipër';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Vizato nënshkrimet një herë dhe përdorini sa herë të duash';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Zgjidh të paktën 2 PDF.';

  @override
  String get pdfToolsTitle => 'Mjetet PDF';

  @override
  String get pdfUnlock => 'Zhblloko';

  @override
  String get redactApply => 'Zbato';

  @override
  String get redactApplyExport => 'Errëso dhe eksporto si PDF të re';

  @override
  String get redactConfirmLabel => 'Errëso';

  @override
  String get redactConfirmMessage =>
      'Zonat e shënuara do të errësohen përgjithmonë si pikselë në një kopje raster të faqes. Rezultati është një PDF e re pa shtresë teksti; origjinali mbetet i pandryshuar. Kontrollo rezultatin para se ta përcjellësh.';

  @override
  String get redactConfirmTitle => 'Të errësohet vërtet?';

  @override
  String get redactDeleteProfileTooltip => 'Fshi profilin';

  @override
  String get redactDragHint => 'Tërhiq zonat me gisht ose me miun:';

  @override
  String get redactFailed => 'Errësimi dështoi';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zona',
      one: '1 zonë',
    );
    return 'Zonat aktuale në këtë faqe do të zëvendësohen nga $_temp0 të profilit. Profilet janë të pavarura nga faqja (koordinata relative): në faqe me format tjetër, zonat janë relativisht në të njëjtin vend, por mund të mbulojnë përmbajtje tjetër — kontrollo shenjat para errësimit.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Të zbatohet profili “$name”?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profili “$name” është i dëmtuar';
  }

  @override
  String get redactProfileDeleteFailed => 'Profili nuk mund të fshihej';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Të fshihet vërtet profili “$name”?';
  }

  @override
  String get redactProfileDeleteTitle => 'Të fshihet profili?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profili “$name” nuk ka zona.';
  }

  @override
  String get redactProfileNameLabel =>
      'Emri i profilit (p.sh. kopje dokumenti identifikimi)';

  @override
  String get redactProfileSaveFailed => 'Profili nuk mund të ruhej';

  @override
  String get redactProfileSaveTitle => 'Ruaj profilin';

  @override
  String redactProfileSaved(String name) {
    return 'Profili “$name” u ruajt.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profilet nuk mund të ngarkoheshin';

  @override
  String get redactProfilesNote =>
      'Profilet janë të pavarura nga faqja (koordinata relative). Zbatimi zëvendëson zonat e faqes së zgjedhur aktualisht — gjithmonë vetëm pas konfirmimit.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zona',
      one: '1 zonë',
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

    return 'Zona $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Etiketa për zonën $indexString';
  }

  @override
  String get redactRemoveRegion => 'Hiq zonën';

  @override
  String get redactSaveRegionsAsProfile => 'Ruaj zonat si profil';

  @override
  String get redactSavedProfiles => 'Profilet e ruajtura';

  @override
  String get redactTitle => 'Errëso vërtet';

  @override
  String get redactVerifyButton => 'Kontrollo errësimin (kontroll verifikimi)';

  @override
  String get redactVerifyCoveredTitle => 'Termat e mbuluar në origjinal:';

  @override
  String get redactVerifyFailed => 'Kontrolli i verifikimit dështoi';

  @override
  String get redactVerifyImportant =>
      'E rëndësishme: kontrolli shqyrton shtresën e tekstit. Ai nuk mund të shohë çfarë do të mbetej e lexueshme në vetë imazhin — krahaso listën e termave më sipër me imazhin e rezultatit para se ta përcjellësh.';

  @override
  String get redactVerifyNoText =>
      'Nën zonat e errësuara nuk kishte tekst të lexueshëm (p.sh. skanim pa shtresë teksti) — kontrolli i tekstit nuk mund të kontrollonte asnjë term. Kontrollo vetë imazhin e rezultatit.';

  @override
  String redactVerifyPartial(String terms) {
    return 'E mbuluar vetëm pjesërisht — kontrolloje në imazhin e rezultatit: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Të gjithë termat e mbuluar nuk gjenden më në rezultat.';

  @override
  String get redactVerifyRasterNote =>
      'Rezultati është një imazh raster pa shtresë teksti — termat aty nuk janë të kërkueshëm ose të kopjueshëm.';

  @override
  String get redactVerifyTitle => 'Kontrolli i verifikimit të errësimit';

  @override
  String redactVerifyWarning(String terms) {
    return 'Paralajmërim: këta terma u gjetën ende në rezultat: $terms';
  }

  @override
  String get redactWhyBody =>
      'Lyerja e thjeshtë sipër e lë tekstin në PDF — ai mbetet i kopjueshëm. Këtu faqja paraqitet si imazh dhe zonat zëvendësohen si pikselë. Çmimi: rezultati është një PDF imazhi pa shtresë teksti dhe jo e kërkueshme. Origjinali mbetet gjithmonë i pandryshuar.';

  @override
  String get redactWhyTitle => 'Pse errësimi raster?';

  @override
  String get reminderAddButton => 'Shto kujtesë';

  @override
  String get reminderAnchorContractEnd => 'Fundi i kontratës';

  @override
  String get reminderAnchorFieldLabel => 'Pika e referimit';

  @override
  String get reminderAnchorNoticeDay => 'Dita e ndërprerjes';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset para $anchor → mungon data e referimit';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset më parë → kujtesë më $date';
  }

  @override
  String get reminderValueFieldLabel => 'Vlera';

  @override
  String get reminderWholeNumberError =>
      'Shkruaj një numër të plotë të paktën 1.';

  @override
  String get roomsAdd => 'Dhomë';

  @override
  String get roomsAddDefect => 'Shto defekt';

  @override
  String get roomsAddTitle => 'Shto dhomë';

  @override
  String get roomsConditionDefect => 'Defekte';

  @override
  String get roomsConditionHeader => 'Gjendja';

  @override
  String roomsConditionLine(String condition) {
    return 'Gjendja: $condition';
  }

  @override
  String get roomsConditionOk => 'në rregull';

  @override
  String get roomsConditionOpen => 'e hapur';

  @override
  String get roomsConditionUninspected => 'e pakontrolluar';

  @override
  String get roomsDefectCostHelper =>
      'Për faturimin e depozitës gjatë daljes; bosh = e papërcaktuar në shumë.';

  @override
  String get roomsDefectCostInvalid => 'Shumë e pavlefshme (p.sh. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Kostot e riparimit (opsionale)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Defekti “$title” do të fshihet me të gjitha fotot.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Të fshihet defekti?';

  @override
  String get roomsDefectDeleteTooltip => 'Fshi defektin';

  @override
  String get roomsDefectDescLabel => 'Përshkrimi';

  @override
  String get roomsDefectEditTitle => 'Ndrysho defektin';

  @override
  String get roomsDefectTitleLabel => 'Përshkrimi *';

  @override
  String get roomsDefectsHeader => 'Defektet';

  @override
  String get roomsDeleteRoom => 'Fshi dhomën';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Dhoma “$name” do të fshihet me të gjitha defektet dhe fotot.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Të fshihet dhoma?';

  @override
  String get roomsEmpty => 'Nuk ka dhoma.';

  @override
  String get roomsNameLabel => 'Emri i dhomës';

  @override
  String get roomsNoDefects => 'Nuk ka defekte në këtë dhomë.';

  @override
  String get roomsNotFound => 'Dhoma nuk u gjet.';

  @override
  String get roomsPhotoImportFailed => 'Fotoja nuk mund të importohej';

  @override
  String get roomsPhotosLoadFailed => 'Fotot nuk mund të ngarkoheshin';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Kostot e riparimit: $amount';
  }

  @override
  String get roomsRepairCostUnknown =>
      'Kostot e riparimit: të papërcaktuara në shumë';

  @override
  String get roomsRoom => 'Dhoma';

  @override
  String get roomsTitle => 'Dhomat & Defektet';

  @override
  String get save => 'Ruaj';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Kjo kuti nuk u gjet (kutia $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Kod QR i huaj (nuk do të ekzekutohet):\n$code';
  }

  @override
  String get scanHint =>
      'Mbaje etiketën e një kutie në kornizë — kutia hapet drejtpërdrejt. Funksionon plotësisht offline.';

  @override
  String get scanTitle => 'Skano kodin QR';

  @override
  String get scanTorchTooltip => 'Elektriku';

  @override
  String get search => 'Kërko';

  @override
  String get searchBoxGone => 'Kutia nuk ekziston më.';

  @override
  String get searchBoxItems => 'Përmbajtja e kutive';

  @override
  String get searchBoxes => 'Kutitë';

  @override
  String get searchChecklist => 'Lista e kontrollit';

  @override
  String get searchDocuments => 'Dokumentet';

  @override
  String get searchEmptyPrompt =>
      'Shkruaj një term kërkimi për të kërkuar në të gjitha modulet.';

  @override
  String get searchEntryGone => 'Regjistrimi nuk ekziston më.';

  @override
  String get searchFieldLabel => 'Kërko';

  @override
  String get searchHandovers => 'Dorëzimet';

  @override
  String get searchHintExample =>
      'p.sh. procesor ushqimi, kontratë qiraje, regjistrim adrese …';

  @override
  String get searchLedger => 'Regjistrimet';

  @override
  String get searchLocalNote =>
      'Kërkimi kryhet plotësisht në këtë pajisje (indeksi FTS5). Nuk dërgohen të dhëna.';

  @override
  String get searchNoDetailPage => 'Për këtë rezultat nuk ka faqe detajesh.';

  @override
  String searchNoResults(String query) {
    return 'Nuk ka rezultate për “$query”.';
  }

  @override
  String get searchOther => 'Të tjera';

  @override
  String get searchSubscriptions => 'Abonimet & kontratat';

  @override
  String get searchTaskGone => 'Detyra nuk ekziston më.';

  @override
  String get searchTemplateDrafts => 'Draftet e shablloneve';

  @override
  String get seedItemBroadcastFee => 'Riregjistro tarifën e transmetimit';

  @override
  String get seedItemCarInsurance =>
      'Riregjistro makinën (nëse ka), ndrysho adresën te siguruesit';

  @override
  String get seedItemDefrostFridge =>
      'Shkri frigoriferin, konsumo ushqimet e ngrira';

  @override
  String get seedItemDepositReturn =>
      'Ndiq kthimin e depozitës për banesën e vjetër';

  @override
  String get seedItemDepositReturnDesc =>
      'Dokumentoje në regjistrin e depozitës të dorëzimit.';

  @override
  String get seedItemHandoverProtocol =>
      'Procesverbal dorëzimi për banesën e vjetër dhe të re me foto + nënshkrim';

  @override
  String get seedItemInternet =>
      'Transfero internetin/telefonin ose lidh kontratë të re';

  @override
  String get seedItemKeyHandoverDates =>
      'Cakto takimet e dorëzimit të çelësave për të vjetrën/të renë';

  @override
  String get seedItemLeaseSigned =>
      'Kontrata e qirasë për banesën e re u nënshkrua, depozita u sqarua';

  @override
  String get seedItemMailForwarding =>
      'Vendos kërkesën për ridrejtimin e postës te posta';

  @override
  String get seedItemMeterPhotos =>
      'Fotografo leximet e matësve në banesën e vjetër';

  @override
  String get seedItemMeterPhotosDesc =>
      'Më mirë të regjistrohen drejtpërdrejt në modulin e Dorëzimit.';

  @override
  String get seedItemMovers =>
      'Rezervo kompaninë e shpërnguljes/transportin ose organizo ndihmës';

  @override
  String get seedItemMovingDay =>
      'Dita e shpërnguljes: numëro kutitë, skanim QR gjatë ngarkimit/shkarkimit';

  @override
  String get seedItemNamePlates =>
      'Etiketa me emër te zilja/kutia postare, kontrollo banesën për defekte';

  @override
  String get seedItemNotifyAddress =>
      'Njofto punëdhënësin, siguruesin shëndetësor, bankën për adresën e re';

  @override
  String get seedItemPackingSupplies =>
      'Siguro kuti, materiale paketimi, etiketa; bëj pastrim nga gjërat e tepërta';

  @override
  String get seedItemRegistration =>
      'Regjistrimi i adresës në zyrën e qytetarëve';

  @override
  String get seedItemRegistrationDesc =>
      'Afati i zakonshëm: 14 ditë pas hyrjes — kontrolloje në vend.';

  @override
  String get seedItemStandingOrders =>
      'Kontrollo urdhërpagesat e përhershme dhe abonimet për adresën/kostot e reja';

  @override
  String get seedItemTerminateOld =>
      'Ndërpre kontratën e banesës së vjetër brenda afatit';

  @override
  String get seedItemTerminateOldDesc =>
      'Kontrollo afatin në kontratën tënde të qirasë.';

  @override
  String get seedItemUnpackInventory =>
      'Të gjitha kutitë u shpaketuan? Eksporto inventarin për sigurimin e sendeve shtëpiake';

  @override
  String get seedItemUtilities =>
      'Energjia elektrike/gazi: çregjistro të vjetrën, regjistro të renë';

  @override
  String get seedItemUtilitiesDesc =>
      'Shëno leximet e matësve në ditën e dorëzimit (moduli i Dorëzimit).';

  @override
  String get seedKeyTypeBasement => 'Bodrumi';

  @override
  String get seedKeyTypeFlat => 'Banesa';

  @override
  String get seedKeyTypeFrontDoor => 'Dera e hyrjes';

  @override
  String get seedKeyTypeGarage => 'Garazhi';

  @override
  String get seedKeyTypeMailbox => 'Kutia postare';

  @override
  String get seedKeyTypeOther => 'Të tjerë';

  @override
  String get seedRoomBalcony => 'Ballkoni/Taraca';

  @override
  String get seedRoomBasement => 'Bodrumi';

  @override
  String get seedRoomBathroom => 'Banjoja';

  @override
  String get seedRoomBedroom => 'Dhoma e gjumit';

  @override
  String get seedRoomGarage => 'Garazhi/Vendi i parkimit';

  @override
  String get seedRoomHallway => 'Korridori';

  @override
  String get seedRoomKidsRoom => 'Dhoma e fëmijëve';

  @override
  String get seedRoomKitchen => 'Kuzhina';

  @override
  String get seedRoomLivingRoom => 'Dhoma e ndenjjes';

  @override
  String get seedRoomOffice => 'Zyra';

  @override
  String get seedRoomStorage => 'Dhoma e depozitimit';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Cilësimet';

  @override
  String get settingsBackupReminderSubtitle =>
      'Shënim nëse nuk është krijuar kurrë kopje rezervë ose asnjë për më shumë se 30 ditë.';

  @override
  String get settingsBackupReminderTitle =>
      'Kujtesë për kopjen rezervë në ekranin kryesor';

  @override
  String get settingsBrowserOpenFailed =>
      'Shfletuesi nuk mund të hapej — vizito manualisht adresën më sipër.';

  @override
  String get settingsCheckUpdates => 'Kontrollo për përditësime';

  @override
  String get settingsCopyDiagnostics => 'Kopjo informacionin diagnostikues';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopjon versionin e aplikacionit dhe informacionin e pajisjes në kujtesën e përkohshme. Asgjë nuk dërgohet automatikisht.';

  @override
  String get settingsDiagnosticsCopied =>
      'Informacioni diagnostikues u kopjua.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersioni i skemës: $schemaString\nPlatforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Bllokon plotësisht kontrollin e përditësimeve: nuk ndodh asnjë akses në internet — as për “Kontrollo për përditësime”.';

  @override
  String get settingsForceOfflineTitle => 'Detyro modalitetin offline';

  @override
  String get settingsInstalledVersion => 'Versioni i instaluar';

  @override
  String get settingsLanguage => 'Gjuha';

  @override
  String get settingsLanguageHint =>
      'Gjuha e ndërfaqes së aplikacionit. “Gjuha e sistemit” përdor gjuhën e pajisjes tënde nëse mbështetet, përndryshe anglishten.';

  @override
  String get settingsLanguageSystem => 'Gjuha e sistemit';

  @override
  String get settingsOpenReleasePage => 'Hap faqen e versionit';

  @override
  String get settingsReminderLeadEmpty =>
      'Shkruaj të paktën një kohë paraprake të vlefshme.';

  @override
  String get settingsReminderLeadHelper =>
      'P.sh. “14,3” = 14 dhe 3 ditë para afatit. Përdoren alarme jo të sakta (jo alarm i saktë); kujtesat mbërrijnë rreth orës 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Shkruaj vetëm numra të plotë, të ndarë me presje — nuk u ruajt.';

  @override
  String get settingsReminderLeadLabel =>
      'Koha paraprake e kujtesës (ditë, të ndara me presje)';

  @override
  String get settingsReminderLeadSaved => 'Koha paraprake u ruajt.';

  @override
  String get settingsSectionAppearance => 'Pamja';

  @override
  String get settingsSectionDiagnostics => 'Diagnostikimi';

  @override
  String get settingsSectionPhotos => 'Fotot';

  @override
  String get settingsSectionReminders => 'Kujtesat';

  @override
  String get settingsSectionUpdates => 'Përditësimet';

  @override
  String get settingsStripExifSubtitle =>
      'Heq, ndër të tjera, vendndodhjet GPS nga fotot e importuara. Mund të ndryshohet për çdo foto në dialogun e importimit.';

  @override
  String get settingsStripExifTitle =>
      'Hiq të dhënat EXIF gjatë importimit (parazgjedhje)';

  @override
  String get settingsThemeDark => 'E errët';

  @override
  String get settingsThemeLight => 'E çelët';

  @override
  String get settingsThemeSystem => 'Parazgjedhja e sistemit';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versioni $version është i disponueshëm';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Versioni $version është i disponueshëm.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Kontrolli i përditësimeve është i bllokuar nga modaliteti i detyruar offline.';

  @override
  String get settingsUpdateCheckFailed =>
      'Kontrolli nuk është i mundur tani (pa rrjet ose serveri nuk arrihet) — aplikacioni vazhdon të funksionojë normalisht offline.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikacioni punon plotësisht offline. Vetëm kontrolli i përditësimeve përdor internetin: ai shkarkon një skedar të vogël versioni dhe krahason versionin — nuk dërgohen të dhëna nga pajisja jote. Përditësimet i shkarkon vetë përmes faqes së versionit; aplikacioni nuk instalon asgjë vetë.';

  @override
  String get settingsUpdateUpToDate => 'Je në versionin më të fundit.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Nënshkruaj gjithsesi';

  @override
  String get signBackToCheck => 'Kthehu te kontrolli';

  @override
  String get signBothRequired =>
      'Nevojiten të dy nënshkrimet (nënshkruaj siç duhet, jo vetëm me prekje).';

  @override
  String get signChooseTitle => 'Zgjidh nënshkrimin';

  @override
  String get signClearSignature => 'Pastro nënshkrimin';

  @override
  String get signConfirmMessage =>
      'Pas nënshkrimit, procesverbali kyçet dhe nuk mund të ndryshohet më. Zinxhiri hash ngrihet. Korrigjimet më pas janë të mundshme vetëm si version i ri.';

  @override
  String get signConfirmTitle => 'Të nënshkruhet dorëzimi?';

  @override
  String signCreatedOn(String date) {
    return 'Krijuar më $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Nënshkrimi “$name” do të fshihet me skedarët e tij. PDF-të e krijuara tashmë mbeten të pandryshuara.';
  }

  @override
  String get signDeleteTitle => 'Të fshihet nënshkrimi?';

  @override
  String get signDeleteTooltip => 'Fshi nënshkrimin';

  @override
  String get signDeleted => 'Nënshkrimi u fshi.';

  @override
  String get signDisclaimerShort =>
      'Nënshkrimet janë nënshkrime të thjeshta elektronike dhe jo një nënshkrim elektronik i kualifikuar sipas eIDAS. Zinxhiri hash i bën të dallueshme ndryshimet e mëvonshme.';

  @override
  String get signDisclaimerTime =>
      'Shënim: kohët vijnë nga ora e pajisjes dhe nuk janë të mbrojtura nga manipulimi. Nënshkrimet nuk janë nënshkrim elektronik i kualifikuar sipas eIDAS.';

  @override
  String get signDrawNew => 'Vizato të ri';

  @override
  String get signDrawNewEllipsis => 'Vizato të ri …';

  @override
  String get signDrawTitle => 'Vizato nënshkrimin';

  @override
  String get signEmptyOrTooShort =>
      'Nënshkrimi është bosh ose shumë i shkurtër.';

  @override
  String get signEmptyText =>
      'Ende nuk është ruajtur nënshkrim.\nVizato një nënshkrim dhe përdore sa herë të duash për ta futur në PDF.';

  @override
  String get signFileMissing => 'Skedari mungon!';

  @override
  String get signImageNote =>
      'Nënshkrimi futet si imazh. Ky nuk është një nënshkrim dixhital (kriptografik).';

  @override
  String get signIncompleteText =>
      'Këto pika mungojnë ende. Mund të kthehesh tani te kontrolli ose të nënshkruash gjithsesi me vetëdije.';

  @override
  String get signIncompleteTitle => 'Procesverbali është ende i paplotë';

  @override
  String get signInfoBody =>
      'Vizato një herë, vendos në faqet PDF sa herë të duash. Ruhet vetëm vizatimi me vija (transparent) — ky nuk është një nënshkrim elektronik i kualifikuar sipas eIDAS.';

  @override
  String get signInfoTitle => 'Për çfarë shërbejnë nënshkrimet e ruajtura?';

  @override
  String get signIntro =>
      'Të dy palët nënshkruajnë drejtpërdrejt në pajisje. Pastaj llogaritet zinxhiri hash dhe dorëzimi kyçet.';

  @override
  String signLandlordSignature(String name) {
    return 'Nënshkrimi i qiradhënësit ($name)';
  }

  @override
  String get signNameHint => 'p.sh. Emri im';

  @override
  String get signNameLabel => 'Emri i nënshkrimit';

  @override
  String get signNameRequired => 'Shkruaj një emër për nënshkrimin.';

  @override
  String get signNavSubtitleSigned =>
      'Kontrollo nënshkrimet dhe zinxhirin hash';

  @override
  String get signNavSubtitleUnsigned =>
      'Qiramarrësi dhe qiradhënësi nënshkruajnë, zinxhiri hash ngrihet';

  @override
  String get signNoneYetLong =>
      'Ende nuk ka nënshkrim të ruajtur — krijo fillimisht një te “Nënshkrimet e ruajtura”.';

  @override
  String get signNoneYetShort =>
      'Ende nuk është ruajtur nënshkrim — krijo fillimisht një.';

  @override
  String get signNowButton => 'Nënshkruaj tani dhe kyç';

  @override
  String get signPadLabel => 'Nënshkrimi';

  @override
  String get signPlaceTitle => 'Vendos nënshkrimin';

  @override
  String get signRenderFailed => 'Nënshkrimi nuk mund të paraqitej.';

  @override
  String get signSaved => 'Nënshkrimi u ruajt.';

  @override
  String get signSavedFile => 'Nënshkrimi u ruajt (skedar SVG)';

  @override
  String get signSavedTitle => 'Nënshkrimet e ruajtura';

  @override
  String get signSignedSubtitle => 'Ky dorëzim është i kyçur.';

  @override
  String get signSignedTitle => 'E nënshkruar';

  @override
  String get signSigningButton => 'Po nënshkruhet …';

  @override
  String get signSuccess => 'Dorëzimi u nënshkrua dhe u kyç.';

  @override
  String signTenantSignature(String name) {
    return 'Nënshkrimi i qiramarrësit ($name)';
  }

  @override
  String get signTitle => 'Nënshkruaj';

  @override
  String get signUndoStroke => 'Zhbëj vijën e fundit';

  @override
  String get signViewTitle => 'Shiko nënshkrimet';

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
      other: '$charsString karaktere',
      one: '1 karakter',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString fjalë',
      one: '1 fjalë',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString rreshta',
      one: '1 rresht',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 karaktere';

  @override
  String storageDeleteExportMessage(String name) {
    return '“$name” do të fshihet përfundimisht.';
  }

  @override
  String get storageDeleteExportTitle => 'Të fshihet eksporti?';

  @override
  String get storageDeleteExportTooltip => 'Fshi eksportin';

  @override
  String storageDeleteFileMessage(String path) {
    return '“$path” do të fshihet përfundimisht. Kjo nuk mund të zhbëhet.';
  }

  @override
  String get storageDeleteFileTitle => 'Të fshihet skedari?';

  @override
  String get storageDeleteFileTooltip => 'Fshi skedarin';

  @override
  String get storageEmptyReport => 'Nuk ka raport të disponueshëm.';

  @override
  String get storageExportsSection => 'Eksportet';

  @override
  String get storageHealthSubtitle =>
      'Kontroll i zgjeruar: baza e të dhënave, indeksi i kërkimit, skedarët, zinxhirët hash, lejet, statusi i përditësimeve dhe i modalitetit offline. Vetëm për lexim; riparimet vetëm me veprim të qartë.';

  @override
  String get storageIntegrityError =>
      'Integriteti i bazës së të dhënave: GABIM';

  @override
  String get storageIntegrityNote =>
      'Kontrolluar me PRAGMA integrity_check. Nëse ka gabime, rikthe një kopje rezervë nga një skedar i paprekur.';

  @override
  String get storageIntegrityOk =>
      'Integriteti i bazës së të dhënave: në rregull';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skedarë media',
      one: '1 skedar media',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nuk ka skedarë eksporti.';

  @override
  String get storageNoOrphans => 'Nuk u gjetën jetimë.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString skedarë pa referencë',
      one: '1 skedar pa referencë',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Këta skedarë nuk përdoren më nga asnjë regjistrim. Fshirja është përfundimtare.';

  @override
  String get storageOrphansSection => 'Skedarë media pa referencë (jetimë)';

  @override
  String get storageTitle => 'Hapësira & Integriteti';

  @override
  String storageTotalSize(String size) {
    return 'Madhësia gjithsej: $size';
  }

  @override
  String get subAddTitle => 'Shto abonim';

  @override
  String get subAmountLabel => 'Shuma';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/muaj)';
  }

  @override
  String get subBillingLabel => 'Faturimi';

  @override
  String subCancelBySuffix(String date) {
    return '\nNdërpre kontratën deri më: $date';
  }

  @override
  String get subCycleHalfyearly => 'çdo gjashtë muaj';

  @override
  String get subCycleMonthly => 'mujore';

  @override
  String get subCycleQuarterly => 'tremujore';

  @override
  String get subCycleWeekly => 'javore';

  @override
  String get subCycleYearly => 'vjetore';

  @override
  String get subDeadlinePassedSuffix => ' — afati ka kaluar!';

  @override
  String subDeleteMessage(String title) {
    return 'Abonimi “$title” do të fshihet.';
  }

  @override
  String get subDeleteTitle => 'Të fshihet abonimi?';

  @override
  String get subEditTitle => 'Ndrysho abonimin';

  @override
  String get subEmpty =>
      'Nuk janë regjistruar abonime ose kontrata.\nShkruaj kontratat e tua aktuale për të mbajtur nën vëzhgim kostot mujore dhe vjetore dhe afatet e njoftimit për ndërprerje.';

  @override
  String get subFab => 'Abonim';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Abonimi “$title” do të shënohet si i ndërprerë dhe nuk do të llogaritet më në barrën mujore.';
  }

  @override
  String get subMarkCancelledTitle => 'Të shënohet si e ndërprerë?';

  @override
  String get subMarkCancelledTooltip => 'Shëno si të ndërprerë';

  @override
  String get subMonthlyTotalTitle => 'Barra mujore e të gjitha abonimeve';

  @override
  String get subNextRenewalLabel => 'Rinovimi tjetër / fundi i kontratës';

  @override
  String get subNotFound => 'Abonimi nuk u gjet.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Ndërpre kontratën më së voni më: $deadline (rinovimi: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '“Ndërpre deri më” = rinovimi minus afati i njoftimit.';

  @override
  String subPerYear(String amount) {
    return 'në vit: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Parashikimi: $monthly në muaj · $yearly në vit';
  }

  @override
  String get subProviderLabel => 'Ofruesi';

  @override
  String subRenewalSuffix(String date) {
    return '\nRinovimi: $date';
  }

  @override
  String get subTitle => 'Abonimet & Kontratat';

  @override
  String get termAidCatAll => 'Të gjitha';

  @override
  String get termAidCatBehoerde => 'Autoritetet & Dëshmitë';

  @override
  String get termAidCatGeld => 'Paratë & Depozita';

  @override
  String get termAidCatUebergabe => 'Dorëzimi';

  @override
  String get termAidCatUmzug => 'Shpërngulja & Logjistika';

  @override
  String get termAidCatVertrag => 'Kontrata & Ndërprerja';

  @override
  String get termAidDisclaimer =>
      'Orientim i shkurtër për jetën e përditshme — jo këshillë ligjore.';

  @override
  String get termAidEntrySubtitle =>
      'Terma teknikë gjermanë të përkthyer dhe të shpjeguar shkurt';

  @override
  String get termAidExplanationLabel => 'Shpjegimi në gjermanisht';

  @override
  String get termAidGermanLabel => 'Termi gjerman';

  @override
  String get termAidIntro =>
      'Terma teknikë gjermanë rreth qirasë dhe shpërnguljes — të përkthyer dhe të shpjeguar shkurt, që të mund t\'i klasifikosh saktë letrat, kontratat dhe dokumentet.';

  @override
  String get termAidNoResults => 'Nuk u gjet asnjë term.';

  @override
  String get termAidSearchHint => 'Kërko një term …';

  @override
  String get termAidTitle => 'Ndihmë për termat gjermanë';

  @override
  String tplAddEntry(String label) {
    return '$label: Shto regjistrim';
  }

  @override
  String get tplAddItem => 'Shto pozicion';

  @override
  String get tplAlignCenter => 'Në mes';

  @override
  String get tplAlignLeft => 'Majtas';

  @override
  String get tplApply => 'Zbato';

  @override
  String get tplChangeDesign => 'Ndrysho dizajnin';

  @override
  String get tplChoosePhoto => 'Zgjidh foton';

  @override
  String get tplContinueToForm => 'Vazhdo te formulari';

  @override
  String get tplContinueToText => 'Vazhdo te teksti';

  @override
  String get tplCreatePdf => 'Krijo PDF';

  @override
  String get tplCustomRateHint => 'p.sh. 8,5';

  @override
  String get tplCustomRateLabel => 'Normë e personalizuar (në përqindje)';

  @override
  String get tplDesignIntro =>
      'Zgjidh fillimisht një dizajn. Mund ta ndryshosh më vonë me të njëjtat të dhëna.';

  @override
  String get tplDocumentGone => 'Ky dokument nuk ekziston më.';

  @override
  String get tplDocumentNotFound => 'Dokumenti nuk u gjet';

  @override
  String get tplDocumentTextLabel =>
      'Teksti i dokumentit (i ndryshueshëm lirisht)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Regjistrimi $numberString';
  }

  @override
  String get tplExport => 'Eksporto';

  @override
  String get tplExportCancelled => 'Eksporti u anulua.';

  @override
  String get tplFillAtLeastOneItem => 'Plotëso të paktën një pozicion.';

  @override
  String tplFillField(String label) {
    return 'Plotëso “$label”.';
  }

  @override
  String get tplFullTextNote => 'Teksti i plotë merret gjithmonë në PDF.';

  @override
  String get tplItemDescription => 'Përshkrimi';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Pozicioni $numberString';
  }

  @override
  String get tplItemQuantity => 'Sasia';

  @override
  String get tplItemUnitPrice => 'Çmimi për njësi';

  @override
  String get tplItems => 'Pozicionet';

  @override
  String get tplPdfSaved => 'PDF-ja u ruajt.';

  @override
  String get tplPdfSavedToVault => 'PDF-ja u ruajt në kasafortë.';

  @override
  String get tplPdfShared => 'PDF-ja u nda.';

  @override
  String get tplPhotoTaken => 'Fotoja u mor.';

  @override
  String get tplRemoveEntry => 'Hiq regjistrimin';

  @override
  String get tplRemoveItem => 'Hiq pozicionin';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Mungon fusha e detyrueshme: $label';
  }

  @override
  String get tplReset => 'Rivendos';

  @override
  String get tplSaveToVault => 'Ruaj në kasafortë';

  @override
  String get tplSaveToVaultAgain => 'Ruaj përsëri në kasafortë';

  @override
  String get tplSavedInVaultBanner => 'Kjo PDF është e ruajtur në kasafortë.';

  @override
  String get tplShare => 'Ndaj';

  @override
  String get tplSmallBusinessNote => 'Biznes i vogël (§ 19 UStG): pa TVSH.';

  @override
  String get tplStepDesign => 'Dizajni';

  @override
  String get tplStepForm => 'Formulari';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Hapi $stepString nga $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Teksti';

  @override
  String tplTotalsGross(String gross) {
    return 'Gjithsej: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Neto $net · TVSH $vat';
  }

  @override
  String get tplTypoAccentColor => 'Ngjyra e theksit/shiritit të kreut';

  @override
  String get tplTypoBodyText => 'Teksti kryesor';

  @override
  String get tplTypoBodyWeight => 'Pesha e tekstit kryesor';

  @override
  String get tplTypoCustomColorLabel =>
      'Ngjyrë e personalizuar (Hex, p.sh. 37474F)';

  @override
  String get tplTypoDefault => 'Standarde';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dizajni: $name — ndryshimet ruhen me draftin.';
  }

  @override
  String get tplTypoFontFamily => 'Familja e shkronjave';

  @override
  String get tplTypoFontSizeTotal => 'Madhësia e përgjithshme e shkronjave';

  @override
  String get tplTypoHeaderAlign => 'Rreshtimi i kreut';

  @override
  String get tplTypoHeadingLetterSpacing => 'Hapësira e shkronjave të titujve';

  @override
  String get tplTypoHeadingWeight => 'Pesha e titujve';

  @override
  String get tplTypoHeadings => 'Titujt';

  @override
  String get tplTypoLineSpacing => 'Hapësira e rreshtave';

  @override
  String get tplTypoOverflowWarning =>
      'Shënim: madhësia e zgjedhur është shumë e madhe. Seksionet e gjata mund të rrjedhin kështu në faqe të tjera ose të tejkalojnë në paraqitje fikse (shiriti anësor/shiriti i kreut) — parapamja e tregon rezultatin të pandryshuar.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Ngjyra e tekstit';

  @override
  String get tplTypography => 'Tipografia';

  @override
  String get tplWeightBold => 'E trashë';

  @override
  String get tplWeightLight => 'E lehtë';

  @override
  String get tplWeightMedium => 'Mesatare';

  @override
  String get tplWeightRegular => 'Normale';

  @override
  String get tplWeightThin => 'E hollë';

  @override
  String get unitDays => 'Ditë';

  @override
  String get unitMonths => 'Muaj';

  @override
  String get unitWeeks => 'Javë';

  @override
  String get vaultCategoryContract => 'Kontratë';

  @override
  String get vaultCategoryIdCopy => 'Kopje dokumenti identifikimi';

  @override
  String get vaultCategoryInsurance => 'Sigurim';

  @override
  String get vaultCategoryInvoice => 'Faturë';

  @override
  String get vaultCategoryOther => 'Të tjera';

  @override
  String get vaultCategoryWarranty => 'Garanci';

  @override
  String get vaultCreateImportFile => 'Importo skedar';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Vendos një skedar ekzistues (PDF, imazh, tekst …) në kasafortë';

  @override
  String get vaultCreateNewTextDoc => 'Dokument i ri teksti';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Shkruaj në editor — me formatim, tabela dhe imazhe, i ndryshueshëm përsëri në çdo kohë';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · ndërpre kontratën deri më $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · përfundon $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · kujtesa aktive';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Të dhënat e urgjencës si PDF e printueshme';

  @override
  String get vaultEmptyCategory => 'Nuk ka dokumente në këtë kategori.';

  @override
  String get vaultEmptyDocuments =>
      'Ende nuk ka dokumente në kasafortë.\nDokumentet importohen përmes përzgjedhjes së skedarit dhe mbeten në pajisje.';

  @override
  String get vaultFilterAll => 'Të gjitha';

  @override
  String get vaultNotes => 'Shënimet';

  @override
  String get vaultNotificationsNotAllowed =>
      'Njoftimet nuk lejohen — afati mbetet i dukshëm në aplikacion, por nuk do të vijë kujtesë.';

  @override
  String get vaultPdfToolsTile => 'Mjetet PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Bashko, kompreso, fut nënshkrimin, errëso vërtet';

  @override
  String get vaultSaving => 'Po ruhet …';

  @override
  String get vaultShare => 'Ndaj';

  @override
  String get vaultStatus => 'Statusi';

  @override
  String get vaultSubsTileSubtitle =>
      'Kostot mujore/vjetore dhe afatet e njoftimit për ndërprerje';

  @override
  String get vaultTitle => 'Kasaforta & Afatet';

  @override
  String get vaultTitleRequired => 'Shkruaj një titull';

  @override
  String get vaultUnitLabel => 'Njësia';

  @override
  String get csvAddColumn => 'Shto kolonë';

  @override
  String get csvAddRow => 'Shto rresht';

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

    return 'Qeliza $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Fshi kolonën';

  @override
  String get csvDeleteRow => 'Fshi rreshtin';

  @override
  String get csvEditorTitle => 'Redaktori i tabelave';

  @override
  String get csvExportCsv => 'Eksporto si CSV';

  @override
  String get csvExportPdf => 'Eksporto si PDF';

  @override
  String get csvFilterHint => 'Filtri (filtro rreshtat)';

  @override
  String get csvFormulaHint =>
      'Shënim: Përmbajtja që fillon me =, +, - ose @ neutralizohet si tekst gjatë eksportit.';

  @override
  String get csvFormulaWarning =>
      'Disa qeliza fillojnë me =, +, - ose @. Gjatë ruajtjes dhe eksportit, ato neutralizohen si tekst në mënyrë që programet e fletëllogaritjeve të mos i ekzekutojnë si formula.';

  @override
  String get csvFormulaWarningTitle => 'Mbrojtja e formulave është aktive';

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

    return 'Ndarësi: $delimiter · Kodimi: $encoding · $rowsString rreshta · $colsString kolona';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Parapamja është e kufizuar në $countString rreshtat e parë.';
  }

  @override
  String get csvSortAsc => 'Rendit në rritje';

  @override
  String get csvSortDesc => 'Rendit në zbritje';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabela ka $cellsString qeliza — redaktori mbështet më së shumti $maxString qeliza.';
  }

  @override
  String get docEditRaw => 'Redakto tekstin e papërpunuar';

  @override
  String get docFind => 'Kërko';

  @override
  String get docFindHint => 'Teksti i kërkimit';

  @override
  String get docFindNext => 'Tjetri';

  @override
  String get docFindPrevious => 'I mëparshmi';

  @override
  String get docNoMatches => 'Asnjë përputhje';

  @override
  String get docReplace => 'Zëvendëso';

  @override
  String get docReplaceAll => 'Zëvendëso të gjitha';

  @override
  String get docReplaceHint => 'Zëvendësimi';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'U kryen $countString zëvendësime.';
  }

  @override
  String get docxStructExportDocx => 'Eksporto si DOCX';

  @override
  String get docxStructExportPdf => 'Eksporto si PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titulli $levelString';
  }

  @override
  String get docxStructHint =>
      'Prekni një bllok për të redaktuar tekstin e tij. Formatimi dhe imazhet ruhen.';

  @override
  String get docxStructListItem => 'Element liste';

  @override
  String get docxStructParagraph => 'Paragraf';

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

    return 'Tabela ($rowsString rreshta, $colsString kolona)';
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

    return 'Qeliza $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Redaktori i strukturës';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Dokumenti ka $paragraphsString paragrafë — redaktori i strukturës mbështet më së shumti $maxString paragrafë.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Skedari CSV përmban një thonjëz të pambyllur.';

  @override
  String get errTextOddUtf16Length =>
      'Skedari i tekstit është i dëmtuar (numër tek bajtësh për UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Një hyrje në arkiv është shumë e madhe.';

  @override
  String get errZipInvalid => 'Arkivi nuk është një ZIP i vlefshëm.';

  @override
  String get errZipSuspiciousRatio =>
      'Arkivi ka një raport kompresimi të dyshimtë dhe u refuzua.';

  @override
  String get errZipTooLarge => 'Arkivi është shumë i madh në total.';

  @override
  String get errZipTooManyEntries => 'Arkivi përmban shumë hyrje.';

  @override
  String get errZipUnsafeName =>
      'Arkivi përmban një emër skedari të pasigurt dhe u refuzua.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodimi: $encoding · Fundi i rreshtit: $lineEnding · Versioni $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importuar';

  @override
  String get extDocLegacyFormat =>
      'Ky format i vjetër (.doc/.odt) mund të ruhet dhe të ndahet vetëm. Për ta redaktuar, fillimisht konvertojeni në një format modern (p.sh. DOCX).';

  @override
  String get extDocLegacyTitle => 'Format i vjetër — vetëm shikim';

  @override
  String get extDocOpenEditor => 'Hap në redaktor (kodimi ruhet)';

  @override
  String get extDocProvenanceTitle => 'Origjina';

  @override
  String get extDocReadFailed => 'Skedari nuk mund të lexohej.';

  @override
  String get extDocRedo => 'Ribëj';

  @override
  String get extDocSaveBackFailed =>
      'Ruajtja mbrapsht në origjinal dështoi — kopja në kasafortë u ruajt.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nuk ka leje shkrimi për origjinalin — kopja në kasafortë u ruajt.';

  @override
  String get extDocSaveToOriginal => 'Ruaj në origjinal';

  @override
  String get extDocSavedToOriginal => 'U ruajt në origjinal dhe në kasafortë.';

  @override
  String get extDocTooLarge => 'Skedari është shumë i madh për t\'u hapur.';

  @override
  String get extDocTooLargeForEditor =>
      'Skedari është shumë i madh për redaktorin.';

  @override
  String get extDocUndo => 'Zhbëj';

  @override
  String get extDocUnsupported =>
      'Ky format mund të ruhet dhe të ndahet vetëm.';

  @override
  String get extDocVersionLabel => 'Versioni';
}
