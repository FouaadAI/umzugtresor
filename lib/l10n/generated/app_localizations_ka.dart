// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get add => 'დამატება';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' $countString გადაცემისთვის კომპონენტების ჰეშები არ არის (ძველი მონაცემები) — იქ მხოლოდ ჯაჭვის საერთო შედეგი მოქმედებს.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' გადახრილი კომპონენტი(ები): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'გადაცემა $label ($id): ჯაჭვი არ ემთხვევა.';
  }

  @override
  String get auditChainNone =>
      'ხელმოწერილი გადაცემები არ არის — შესამოწმებელი არაფერია.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ყველა $totalString ხელმოწერილი გადაცემა დამოწმდა (ჯაჭვის ჰეში და, სადაც არსებობს, კომპონენტების ჰეშები ემთხვევა).';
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

    return '$okString / $totalString ხელმოწერილი გადაცემა დამოწმდა, $failuresString გადახრით/შეცდომით. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ხელმოწერილი გადაცემა არსებობს, მაგრამ დამოწმება ამ კონტექსტში მიუწვდომელი იყო.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'გადაცემა $id: დამოწმება ვერ მოხდა ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'მთლიანობის შემოწმება ვერ შესრულდა ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' დამატებით $countString უცხო გასაღების დარღვევა (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check-მა შედეგი არ დააბრუნა.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (სიტყვასიტყვით). PRAGMA foreign_key_check: დარღვევები არ არის. სქემის ვერსია $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' გთხოვთ, აღადგინოთ სარეზერვო ასლი დაუზიანებელი ფაილიდან.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check-მა განაცხადა: $violations';
  }

  @override
  String get auditFilesClean => 'ობოლი და დაკარგული ფაილები არ არის.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString მონაცემთა ბაზის ჩანაწერი ფაილის გარეშე (დაკარგული): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ობოლი ფაილი მონაცემთა ბაზის ჩანაწერის გარეშე. ';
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

    return '$onDiskString ფაილი მედია საქაღალდეში, $referencedString მითითებული გზა, $thumbnailsString მინიატურა (წარმოებული, საკუთარი მითითების გარეშე). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ინდექსის სტრიქონი მიუთითებს ჩანაწერებზე, რომლებიც აღარ არსებობს (შესაძლებელია მოძველებული ძიების შედეგები).';
  }

  @override
  String get auditFtsIntegrityError =>
      'FTS5 ბრძანებამ „integrity-check“ შეცდომა განაცხადა.';

  @override
  String get auditFtsIntegrityOk =>
      'FTS5 ბრძანება „integrity-check“ წარმატებით შესრულდა (ინდექსის შიდა სტრუქტურა წესრიგშია).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'FTS5 ბრძანებას „integrity-check“ თანდართული SQLite ვერსია არ უჭერს მხარს — მის ნაცვლად ქვემოთ მითითებების შედარება შემოწმდა.';

  @override
  String get auditFtsMissing =>
      'FTS5 ცხრილი „search_index“ არ არსებობს — სრული ტექსტის ძიება უფრო ნელ LIKE ძიებაზე გადადის.';

  @override
  String get auditFtsNoDangling =>
      'არცერთი ინდექსის სტრიქონი არ მიუთითებს წაშლილ ჩანაწერებზე.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ინდექსის სტრიქონები: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'შენახული ჰეშის მქონე ყველა $totalString ფაილი შემოწმდა (ნიმუშის შემცირება საჭირო არ იყო).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ფაილი არ ემთხვევა შენახულ ჰეშს ან დაკარგულია: $list';
  }

  @override
  String get auditHashesNone =>
      'შენახული SHA-256-ის მქონე ფაილები არ არის — შესამოწმებელი არაფერია.';

  @override
  String get auditHashesOkSuffix => 'ყველა შემოწმებული ჰეში ემთხვევა.';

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

    return '$checkedString ფაილის ნიმუში ($totalString ფაილიდან შენახული ჰეშით; შეზღუდვა $limitString-მდე წარმადობის მიზეზით, არჩევა გზის რიგით — დანარჩენი $restString ფაილი ნიმუშის ნაწილი არ იყო).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„ოფლაინ რეჟიმის იძულება“ ჩართულია: განახლების შემოწმება სრულად დაბლოკილია, ინტერნეტზე წვდომა საერთოდ არ ხდება.';

  @override
  String get auditOfflineNotForced =>
      '„ოფლაინ რეჟიმის იძულება“ გამორთულია: აპის ერთადერთ ქსელურ გამოყენებად რჩება არჩევითი განახლების შემოწმება; ყველა ფუნქცია ოფლაინში მუშაობს.';

  @override
  String get auditPermBootPurpose =>
      'შეხსენებების ხელახლა დაგეგმვა მოწყობილობის გადატვირთვის შემდეგ.';

  @override
  String get auditPermCameraPurpose => 'QR სკანირება და ფოტოები აპში.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'მანიფესტში $countString ნებართვაა გამოცხადებული. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'მხოლოდ განახლების შემოწმებისთვის (პატარა ვერსიის ფაილი).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'გაშვებისას ცალკე ვერ შემოწმდება (მექანიზმი არ არსებობს) — მხოლოდ გამოცხადებულია.';

  @override
  String get auditPermNotificationsPurpose =>
      'ადგილობრივი შეხსენებები ვადების შესახებ.';

  @override
  String get auditPermRuntimeDenied => 'გაშვების სტატუსი: არ არის გაცემული.';

  @override
  String get auditPermRuntimeGranted => 'გაშვების სტატუსი: გაცემულია.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'გაშვების სტატუსი აქ ვერ მოითხოვება.';

  @override
  String get auditPermRuntimeUnknown => 'გაშვების სტატუსი ვერ დადგინდა.';

  @override
  String get auditPermVibratePurpose => 'ვიბრაცია შეტყობინებების დროს.';

  @override
  String get auditReasonHashDiffers => 'ჰეში განსხვავდება';

  @override
  String get auditReasonMissing => 'ფაილი დაკარგულია';

  @override
  String get auditReasonUnreadable => 'წაკითხვა შეუძლებელია';

  @override
  String get auditSourceDefectPhoto => 'დეფექტის ფოტო';

  @override
  String get auditSourceMeterPhoto => 'მრიცხველის ფოტო';

  @override
  String get auditSourceMoveCasePhoto => 'დაბრუნების/დაზიანების ფოტო';

  @override
  String get auditSourceSignature => 'შენახული ხელმოწერა (SVG)';

  @override
  String get auditSourceVaultDocument => 'სეიფის დოკუმენტი';

  @override
  String get auditTitleDbIntegrity => 'მონაცემთა ბაზის მთლიანობა';

  @override
  String get auditTitleFileHashes => 'ფაილების ჰეშები (SHA-256)';

  @override
  String get auditTitleFiles => 'ფაილების შედარება';

  @override
  String get auditTitleFts => 'საძიებო ინდექსი (FTS5)';

  @override
  String get auditTitleHashChain => 'ხელმოწერილი გადაცემების ჰეშ-ჯაჭვი';

  @override
  String get auditTitleOfflineMode => 'ოფლაინ რეჟიმი';

  @override
  String get auditTitlePermissions => 'ნებართვები';

  @override
  String get auditTitleUpdateCheck => 'განახლების ბოლო შემოწმება';

  @override
  String get auditUpdateNotStored =>
      'არ ინახება: აპი განახლების შემოწმების დროსა და შედეგს ამჟამად მუდმივად არ ინახავს — შედეგი მხოლოდ მიმდინარე სესიის დროს პარამეტრებშია ხილული („განახლებების ძიება“). ამიტომ უფრო ადრეული დრო პატიოსნად ვერ გამოჩნდება.';

  @override
  String get backup => 'სარეზერვო ასლი';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ჩანაწერი',
      one: '1 ჩანაწერი',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'გთხოვთ, ქვემოთ დაადასტუროთ: დაკარგული პაროლი = დაკარგული სარეზერვო ასლი.';

  @override
  String get backupContinue => 'გაგრძელება';

  @override
  String get backupContinueWithout => 'გარეშე გაგრძელება';

  @override
  String get backupCreateFull => 'დაშიფრული სრული სარეზერვო ასლის შექმნა';

  @override
  String get backupCreatePartial =>
      'დაშიფრული ნაწილობრივი სარეზერვო ასლის შექმნა';

  @override
  String get backupEnterPasswordFirst =>
      'გთხოვთ, ჯერ შეიყვანოთ სარეზერვო ასლის პაროლი.';

  @override
  String get backupExportCancelled =>
      'სარეზერვო ასლი აპის საქაღალდეშია (ექსპორტი გაუქმდა).';

  @override
  String get backupFailed => 'სარეზერვო ასლი ვერ შეიქმნა';

  @override
  String get backupFreeSpaceNote =>
      'შექმნამდე გთხოვთ შეამოწმოთ, რომ დანიშნულების ადგილას საკმარისი თავისუფალი ადგილია — თავისუფალი ადგილის საიმედოდ შემოწმება აპიდან ვერ ხდება.';

  @override
  String get backupFromNewerVersion =>
      'ეს სარეზერვო ასლი აპის უფრო ახალი ვერსიიდანაა. გთხოვთ, ჯერ განაახლოთ აპი — არაფერი შეცვლილა.';

  @override
  String get backupFullSelectionNote =>
      'ყველა სფერო არჩეულია: შეიქმნება სრული სარეზერვო ასლი.';

  @override
  String get backupLoadingOverview => 'მონაცემები იკითხება …';

  @override
  String get backupLossCheckbox =>
      'მესმის: თუ პაროლს დავკარგავ, სარეზერვო ასლი საბოლოოდ დაიკარგება.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor არაფერს ინახავს სერვერებზე. დაშიფრული სარეზერვო ასლი ერთადერთი დაცვაა. პაროლის გარეშე სარეზერვო ასლს ვერავინ გახსნის — მხარდაჭერაც კი ვერა. დაკარგული პაროლი = დაკარგული სარეზერვო ასლი.';

  @override
  String get backupNoCloudTitle => 'ღრუბლოვანი სარეზერვო ასლი არ არის';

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

    return '$area: $recordsString ჩანაწერი, $mediaString მედიაფაილი ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'მონაცემთა ბაზა: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'არჩევანისთვის საჭირო სავარაუდო ადგილი: $size (შეფასება)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'არჩევანისთვის საჭირო სავარაუდო ადგილი: $size (შეფასება, ზედა ზღვარი — ნაწილობრივი ასლი ჩვეულებრივ უფრო პატარაა)';
  }

  @override
  String get backupOverviewLoadFailed => 'მიმოხილვა ვერ ჩაიტვირთა';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'აპის ვერსია $appVersion · მონაცემთა ბაზის სქემა $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'სფეროები $areas აღდგა სარეზერვო ასლიდან. ყველა სხვა სფერო უცვლელია. აპის გადატვირთვა საჭირო არ არის.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'ნაწილობრივი აღდგენა დასრულდა';

  @override
  String get backupPartialSelectionNote =>
      'ნაწილობრივი ასლი: ასლში მხოლოდ არჩეული სფეროები ხვდება; აღდგენისას ყველა სხვა სფერო უცვლელი რჩება.';

  @override
  String get backupPasswordLabel => 'სარეზერვო ასლის პაროლი (მინ. 10 სიმბოლო)';

  @override
  String get backupPasswordRepeatLabel => 'გაიმეორეთ პაროლი';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'პაროლის სიძლიერე: $strengthString / 4';
  }

  @override
  String get backupPasswordsMismatch => 'პაროლები არ ემთხვევა.';

  @override
  String get backupPickFile =>
      'აირჩიეთ სარეზერვო ფაილი და ნახეთ წინასწარი ხედი';

  @override
  String get backupRestoreAborted => 'აღდგენა გაუქმდა — არაფერი შეცვლილა.';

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

    return 'გადასვლები: $movesString, დოკუმენტები: $documentsString, მედიაფაილები: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'თქვენი არსებული მონაცემები არ ჩანაცვლებულა.';

  @override
  String get backupRestoreDoneMessage =>
      'გთხოვთ, ახლა სრულად დახუროთ აპი და ხელახლა გაუშვათ, რომ აღდგენილი მონაცემთა ბაზა გაიხსნას.';

  @override
  String get backupRestoreDoneTitle => 'აღდგენა დასრულდა';

  @override
  String get backupRestoreFullNote =>
      'მიმდინარე მონაცემები ჯერ აპის საქაღალდეში შეინახება და შემდეგ სარეზერვო ასლით ჩანაცვლდება. ';

  @override
  String get backupRestoreFullTitle => 'აღვადგინოთ სარეზერვო ასლი?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'შექმნილია $createdAt / აპის ვერსია $appVersion, სქემა $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'შენიშვნა: გაგრძელება უსაფრთხოების ასლის გარეშე ხდება.';

  @override
  String get backupRestoreOperation => 'აღდგენა';

  @override
  String get backupRestorePartialNote =>
      'ჩანაცვლდება მხოლოდ შემავალი სფეროები; ყველა სხვა მონაცემი უცვლელი რჩება. ';

  @override
  String get backupRestorePartialTitle =>
      'აღვადგინოთ ნაწილობრივი სარეზერვო ასლი?';

  @override
  String get backupRestorePasswordLabel => 'სარეზერვო ასლის პაროლი';

  @override
  String get backupRestoreSafetyOffer =>
      'მანამდე შემოთავაზებული იქნება მიმდინარე მონაცემების უსაფრთხოების ასლი.';

  @override
  String get backupRestoreScopeFull => 'სრული სარეზერვო ასლი';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'მოცულობა: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'ნაწილობრივი სარეზერვო ასლი ($areas)';
  }

  @override
  String get backupRestoreSection => 'სარეზერვო ასლის აღდგენა';

  @override
  String get backupSafetyCreated =>
      'მიმდინარე მონაცემების უსაფრთხოების ასლი შეიქმნა აპის საქაღალდეში.';

  @override
  String get backupSafetyPasswordLabel => 'უსაფრთხოების ასლის პაროლი';

  @override
  String get backupSafetyText =>
      'აღდგენამდე მიმდინარე მონაცემები შეიძლება ცალკე სრულ სარეზერვო ასლად შეინახოს (ფაილის სახელი შეიცავს „sicherheit“-ს). ეს აღდგენის გაუქმების საშუალებას იძლევა.';

  @override
  String get backupSafetyTitle => 'შევქმნათ უსაფრთხოების ასლი?';

  @override
  String get backupSaveAndContinue => 'შენახვა და გაგრძელება';

  @override
  String get backupSaved =>
      'სარეზერვო ასლი შენახულია. ფაილი და პაროლი ცალ-ცალკე და უსაფრთხოდ შეინახეთ.';

  @override
  String get backupSelectAreaRequired => 'გთხოვთ, აირჩიოთ მინიმუმ ერთი სფერო.';

  @override
  String get backupShared => 'სარეზერვო ასლი გაზიარდა.';

  @override
  String get backupSignatureNote =>
      'შენიშვნა ხელმოწერაზე: აპი თავად საიმედოდ ვერ ადგენს, ეს ინსტალაცია სატესტო ვერსიაა თუ ჩვეულებრივად ხელმოწერილი. თუ ეს ინსტალაცია ჯერ კიდევ სატესტო ვერსიაა, მოგვიანებით ჩვეულებრივად ხელმოწერილი ვერსია მასზე პირდაპირ ვერ დაყენდება — ასეთ შემთხვევაში ჯერ შექმენით სარეზერვო ასლი, წაშალეთ ძველი ვერსია და ასლი ახალ ვერსიაში აღადგინეთ.';

  @override
  String get backupStep1Overview => 'ნაბიჯი 1: მიმოხილვა';

  @override
  String get backupStep2Areas => 'ნაბიჯი 2: სფეროების არჩევა';

  @override
  String get backupStep3Password => 'ნაბიჯი 3: პაროლი';

  @override
  String get backupStep4Create => 'ნაბიჯი 4: შექმნა და ექსპორტი';

  @override
  String get backupTitle => 'სარეზერვო ასლი და აღდგენა';

  @override
  String get backupUnderstood => 'გასაგებია';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'პაროლი არასწორია ან ფაილი დაზიანებულია — არაფერი შეცვლილა.';

  @override
  String get boxAddItem => 'ნივთის დამატება';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ნივთით',
      one: '1 ნივთით',
    );
    return 'ყუთი $_temp0 საბოლოოდ წაიშლება. ყუთის ნომერი ხელახლა არ გამოიყენება.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'წავშალოთ ყუთი $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'ყუთის წაშლა';

  @override
  String get boxHistoryEmpty => 'სტატუსის ცვლილებები ჯერ არ აღრიცხულა.';

  @override
  String get boxHistoryError => 'ისტორია ვერ ჩაიტვირთა.';

  @override
  String get boxHistoryLoading => 'ისტორია იტვირთება …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ ყუთიდან წაიშლება.';
  }

  @override
  String get boxItemDeleteTitle => 'წავშალოთ ნივთი?';

  @override
  String get boxItemDeleteTooltip => 'ნივთის წაშლა';

  @override
  String boxItemDisassembly(String note) {
    return '\nდემონტაჟი: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'დემონტაჟი (არჩევითი)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nკარის სიგანე: $widthString სმ';
  }

  @override
  String get boxItemDoorWidthLabel => 'კარის სიგანე (სმ, არჩევითი)';

  @override
  String get boxItemEditTitle => 'ნივთის რედაქტირება';

  @override
  String get boxItemEditTooltip => 'ნივთის რედაქტირება';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · სავარაუდო ღირებულება: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'სტატუსის ისტორია';

  @override
  String get boxItemNameLabel => 'სახელი *';

  @override
  String get boxItemNotesLabel => 'შენიშვნა';

  @override
  String get boxItemQuantityLabel => 'რაოდენობა';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'რაოდენობა: $quantityString · სტატუსი: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nკიბის უჯრედი/მისასვლელი: $note';
  }

  @override
  String get boxItemStairsLabel => 'კიბის უჯრედი / მისასვლელი (არჩევითი)';

  @override
  String get boxItemStatusDamaged => 'დაზიანებულია';

  @override
  String get boxItemStatusMissing => 'აკლია';

  @override
  String get boxItemStatusPacked => 'შეფუთულია';

  @override
  String get boxItemStatusUnpacked => 'ამოფუთულია';

  @override
  String get boxItemValueLabel => 'სავარაუდო ღირებულება (არჩევითი)';

  @override
  String get boxItemsEmpty => 'ამ ყუთში ნივთები ჯერ არ არის.';

  @override
  String get boxItemsTotalLabel => 'სავარაუდო ღირებულებების ჯამი';

  @override
  String get boxLabelField => 'ეტიკეტი';

  @override
  String get boxNotFound => 'ყუთი ვერ მოიძებნა.';

  @override
  String get boxNotesField => 'შენიშვნები';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'ყუთი $numberString';
  }

  @override
  String get boxOpenFirst => 'ჯერ გააღეთ';

  @override
  String get boxOpenFirstHint =>
      'ეს ყუთი დანიშნულების ადგილას პირველად არის საჭირო (ნიშანი ყუთების სიაში).';

  @override
  String get boxRoomField => 'დანიშნულების ოთახი';

  @override
  String get boxSaveButton => 'ყუთის შენახვა';

  @override
  String get boxSavedMessage => 'ყუთი შენახულია.';

  @override
  String get boxSectionItems => 'ნივთები';

  @override
  String get boxSegPacking => 'ფუთვა';

  @override
  String get boxSegSealed => 'დახურულია';

  @override
  String get boxSegTransit => 'ტრანსპორტი';

  @override
  String get boxSegUnpacked => 'ამოფუთულია';

  @override
  String get boxStatusHistoryTitle => 'ყუთის სტატუსის ისტორია';

  @override
  String get boxStatusPacking => 'იფუთება';

  @override
  String get boxStatusSealed => 'დალუქულია';

  @override
  String get boxStatusTransit => 'ტრანსპორტირებაშია';

  @override
  String get boxStatusUnpacked => 'ამოფუთულია';

  @override
  String boxTargetPrefix(String room) {
    return 'დანიშნულება: $room';
  }

  @override
  String get boxTitle => 'ყუთი';

  @override
  String get boxesAddLabel => 'ყუთი';

  @override
  String get boxesEmpty =>
      'ყუთები ჯერ არ არის. შექმენით პირველი ყუთი — ნომერი და QR კოდი ავტომატურად მიენიჭება.';

  @override
  String get boxesNoOpenFirst =>
      '„ჯერ გააღეთ“ ყუთები მონიშნული არ არის. მონიშვნა ყუთში დგება.';

  @override
  String get boxesOnlyOpenFirst => 'მხოლოდ „ჯერ გააღეთ“ ყუთები';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString / $totalString ყუთი';
  }

  @override
  String get boxesOpenFirstHint =>
      'ყუთების ჩვენება, რომლებიც დანიშნულების ადგილას პირველად იღება';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString / $totalString ყუთი შეფუთულია';
  }

  @override
  String get boxesPackingProgressTitle =>
      'შეფუთვის მაჩვენებელი დანიშნულების ოთახის მიხედვით';

  @override
  String get boxesTitle => 'ყუთები';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get cancelPkgCreateAction => 'შექმნა';

  @override
  String get cancelPkgCreateTitle => 'შეწყვეტის პაკეტის შექმნა';

  @override
  String get cancelPkgDeleteMessage =>
      'პაკეტი თავისი გაგზავნის მტკიცებულებით წაიშლება. ხელშეკრულება და შეწყვეტის მონახაზი შენარჩუნებულია.';

  @override
  String get cancelPkgDeleteTitle => 'წავშალოთ შეწყვეტის პაკეტი?';

  @override
  String get cancelPkgDraftDeleted => 'მონახაზი წაიშალა';

  @override
  String get cancelPkgEditTitle => 'შეწყვეტის პაკეტის რედაქტირება';

  @override
  String get cancelPkgEmpty =>
      'ამ ხელშეკრულებისთვის შეწყვეტის პაკეტი ჯერ არ არის.';

  @override
  String get cancelPkgFab => 'პაკეტი';

  @override
  String cancelPkgForTitle(String title) {
    return 'ვისთვის: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'შაბლონების სფეროში გადასვლა';

  @override
  String get cancelPkgIntro =>
      'აპი არაფერს აგზავნის. პაკეტი მხოლოდ შეწყვეტის თქვენს საკუთარ გაგზავნას აფიქსირებს — მონახაზი, გაგზავნის გზა, თარიღი და თრექინგის ნომერი ერთ ადგილას.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'შეწყვეტა: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'გაგზავნა: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'თრექინგის ნომერი: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'შეწყვეტის პაკეტები ვერ ჩაიტვირთა';

  @override
  String get cancelPkgNewTemplateAction =>
      'ახალი შეწყვეტის შექმნა შაბლონების სფეროში';

  @override
  String get cancelPkgNoDraft =>
      'შეწყვეტის მონახაზი ჯერ არ არის. ჯერ შაბლონების სფეროში შექმენით შეწყვეტა — პაკეტი მონახაზის გარეშეც შეიძლება შეიქმნას და მოგვიანებით მიებას.';

  @override
  String get cancelPkgNoSendNote =>
      'აპი შეწყვეტას არ აგზავნის — პაკეტი მხოლოდ თქვენს საკუთარ გაგზავნას აფიქსირებს.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (სხვა შაბლონი)';
  }

  @override
  String get cancelPkgSentDateLabel => 'გაგზავნის თარიღი';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' $date-ს';
  }

  @override
  String get cancelPkgSentViaEmail => 'ელფოსტა';

  @override
  String get cancelPkgSentViaLabel => 'გაგზავნის გზა';

  @override
  String get cancelPkgSentViaNone => 'ჯერ არ არის გაგზავნილი';

  @override
  String get cancelPkgSentViaPersonal => 'პირადად გადაეცა';

  @override
  String get cancelPkgSentViaPortal => 'ონლაინ პორტალი';

  @override
  String get cancelPkgSentViaPost => 'ფოსტა';

  @override
  String get cancelPkgStatusAcknowledged => 'დადასტურებულია';

  @override
  String get cancelPkgStatusCancelled => 'გაუქმებულია';

  @override
  String get cancelPkgStatusDraft => 'მონახაზი';

  @override
  String get cancelPkgStatusSent => 'გაგზავნილია';

  @override
  String get cancelPkgTemplateLabel => 'შეწყვეტა (შაბლონის მონახაზი)';

  @override
  String get cancelPkgTitle => 'შეწყვეტის პაკეტი';

  @override
  String get cancelPkgTrackingLabel =>
      'თრექინგის ნომერი (თავისუფალი ტექსტი, არჩევითი)';

  @override
  String get cancelPkgWithoutDraft => 'მონახაზის გარეშე';

  @override
  String get checklistAddTask => 'ამოცანა';

  @override
  String get checklistCategoryAdmin => 'უწყებები და რეგისტრაცია';

  @override
  String get checklistCategoryContracts => 'ხელშეკრულებები';

  @override
  String get checklistCategoryFinance => 'ფინანსები';

  @override
  String get checklistCategoryHome => 'ბინა და შეფუთვა';

  @override
  String get checklistCategoryOther => 'სხვა';

  @override
  String get checklistCustomTaskTitle => 'საკუთარი ამოცანა';

  @override
  String get checklistDisclaimer =>
      'ვადები (მაგ. მისამართის რეგისტრაცია) ჩვეულებრივი საორიენტაციო მნიშვნელობებია და მუნიციპალიტეტის მიხედვით განსხვავდება — გთხოვთ, ადგილობრივად შეამოწმოთ. არა იურიდიული რჩევა.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · ვადა $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'ამოცანები არ არის.';

  @override
  String get checklistFieldCategory => 'კატეგორია';

  @override
  String get checklistFieldDescription => 'აღწერა';

  @override
  String get checklistFieldOffsetHelper =>
      'მაგ. -14 = 14 დღით ადრე, 7 = შემდეგ';

  @override
  String get checklistFieldOffsetLabel =>
      'დღეები გადასვლის დღესთან მიმართებაში';

  @override
  String get checklistFieldTitle => 'სათაური *';

  @override
  String get checklistNoMovingDay =>
      'გადასვლის დღე დაყენებული არ არის — ვადები თარიღის გარეშე ჩანს. გადასვლის დღე გადასვლაში შეიყვანეთ.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · გადახრა $daysString დღე';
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

    return 'პროგრესი: $doneString / $totalString';
  }

  @override
  String get checklistTitle => 'საკონტროლო სია';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'შეცდომა';

  @override
  String get commonGenericError =>
      'სამწუხაროდ, არ გამოვიდა. გთხოვთ, სცადოთ ხელახლა.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation ვერ შესრულდა.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation ვერ შესრულდა: $detail';
  }

  @override
  String get commonRetry => 'ხელახლა ცდა';

  @override
  String get commonShowFullText => 'სრული ტექსტის ჩვენება';

  @override
  String get commonShowLess => 'ნაკლების ჩვენება';

  @override
  String commonSomethingWrong(String error) {
    return 'რაღაც შეცდომა მოხდა.\n$error';
  }

  @override
  String get composeAddPage => 'გვერდის დამატება';

  @override
  String get composeCreateAndSave => 'PDF-ის შექმნა და სეიფში შენახვა';

  @override
  String get composeCreateFailed => 'შექმნა ვერ მოხდა';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გვერდი',
      one: '1 გვერდი',
    );
    return 'PDF შეიქმნა და სეიფში შენახულია ($_temp0, SHA-256: $hash). მისი გახსნა დოკუმენტების სიიდან მნახველში შეიძლება.';
  }

  @override
  String get composeDeleteElement => 'ელემენტის წაშლა';

  @override
  String get composeDeletePage => 'გვერდის წაშლა';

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
      other: '$countString ელემენტით',
      one: '1 ელემენტით',
    );
    return 'გვერდი $pageString $_temp0 კომპოზიციიდან მოიშლება.';
  }

  @override
  String get composeDeletePageTitle => 'წავშალოთ გვერდი?';

  @override
  String get composeEditText => 'ტექსტის რედაქტირება';

  @override
  String get composeElementsHeading => 'გვერდის ელემენტები (ხატვის რიგი):';

  @override
  String get composeEnterTitle => 'გთხოვთ, შეიყვანოთ სათაური.';

  @override
  String get composeExportExtra => 'შექმნილი PDF-ის დამატებით ექსპორტი';

  @override
  String get composeExportExtraSaved => 'PDF დამატებით შენახულია.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გვერდს',
      one: '1 გვერდს',
    );
    return 'ამ შრიფტის ზომით ამ ფორმატის დაახლ. $_temp0 ავსებს';
  }

  @override
  String get composeFormatLabel => 'ფორმატი:';

  @override
  String get composeFullTextExported => 'ყოველთვის სრული ტექსტი ექსპორტირდება.';

  @override
  String get composeFullTextNote =>
      'ყოველთვის სრული ტექსტი მიიღება და ექსპორტირდება — გრძელი ტექსტის შემთხვევაში ველი მხოლოდ ნაწყვეტს აჩვენებს.';

  @override
  String get composeLandscape => 'ჰორიზონტალური ფორმატი';

  @override
  String get composeMoveUpDraw => 'ზემოთ (ზემოდან ხატვა)';

  @override
  String get composeNewPdf => 'ახალი PDF';

  @override
  String get composeNoElements => 'ელემენტები ჯერ არ არის — ზემოთ დაამატეთ.';

  @override
  String get composeOverflowWarning =>
      'გაფრთხილება: ტექსტური ბლოკი გვერდის ქვედა კიდეს სცილდება. ექსპორტი მას შეყვანილის სახით ხატავს — გთხოვთ, შეამოწმოთ პოზიცია ან ზომა.';

  @override
  String get composePageBack => 'გვერდი უკან';

  @override
  String get composePageForward => 'გვერდი წინ';

  @override
  String get composePortrait => 'ვერტიკალური ფორმატი';

  @override
  String get composeRedo => 'გამეორება';

  @override
  String get composeTextBlock => 'ტექსტური ბლოკი';

  @override
  String get composeTextMultilineLabel =>
      'ტექსტი (შესაძლებელია რამდენიმე სტრიქონი)';

  @override
  String composeTextPreview(String preview) {
    return 'ტექსტი: $preview';
  }

  @override
  String get composeTitleInVault => 'სათაური სეიფში';

  @override
  String get composeToggleVisibility =>
      'ჩვენება/დამალვა (დამალული ელემენტები არ ექსპორტირდება)';

  @override
  String get composeUndo => 'გაუქმება';

  @override
  String get composeWrapNote =>
      'ტექსტი ბლოკში გადადის. ექსპორტისას PDF შრიფტის გადასვლაა სავალდებულო — წინასწარი ხედი შეიძლება ოდნავ განსხვავდებოდეს.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გადასული სტრიქონი',
      one: '1 გადასული სტრიქონი',
    );
    return 'დაახლ. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'ხარჯის შეყვანა';

  @override
  String get costsAddItem => 'პოზიციის დამატება';

  @override
  String get costsAddLabel => 'ხარჯი';

  @override
  String costsBudget(String amount) {
    return 'ბიუჯეტი: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'ბიუჯეტი გადაჭარბებულია $amount-ით';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (სხვაობა: B − A)';
  }

  @override
  String get costsCompareLoading => 'შედარება იტვირთება …';

  @override
  String get costsCompareTitle => 'სცენარების შედარება';

  @override
  String get costsCreate => 'შექმნა';

  @override
  String get costsCreateScenario => 'სცენარის შექმნა';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'ჩანაწერი „$title“ წაიშლება.';
  }

  @override
  String get costsDeleteEntryTitle => 'წავშალოთ ჩანაწერი?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'სცენარი „$name“ ყველა პოზიციით წაიშლება.';
  }

  @override
  String get costsDeleteScenarioTitle => 'წავშალოთ სცენარი?';

  @override
  String get costsDeleteScenarioTooltip => 'სცენარის წაშლა';

  @override
  String get costsEmpty =>
      'ხარჯები ჯერ არ აღრიცხულა. გადასვლის ხარჯები აქ შეიყვანეთ — ქვითრის ფოტოთი, თუ გაქვთ.';

  @override
  String get costsFieldAmount => 'თანხა (ხარჯი)';

  @override
  String get costsFieldAmountPlain => 'თანხა';

  @override
  String get costsFieldDate => 'თარიღი';

  @override
  String get costsFieldKind => 'სახეობა';

  @override
  String get costsFieldName => 'სახელი *';

  @override
  String get costsFieldTitle => 'დასახელება *';

  @override
  String costsIncome(String amount) {
    return 'შემოსავლები: $amount';
  }

  @override
  String get costsInvalidAmount => 'გთხოვთ, შეიყვანოთ სწორი თანხა.';

  @override
  String get costsItemDeleteTooltip => 'პოზიციის წაშლა';

  @override
  String get costsItemsError => 'პოზიციები ვერ ჩაიტვირთა.';

  @override
  String get costsLoading => 'იტვირთება …';

  @override
  String get costsNoBudget =>
      'ბიუჯეტი დაყენებული არ არის — პროგრესის ზოლის სანახავად გადასვლაში ბიუჯეტი შეიყვანეთ.';

  @override
  String get costsNoReceipt => 'ქვითრის ფოტო არ არის';

  @override
  String get costsOnlyInA => 'მხოლოდ A-ში';

  @override
  String get costsOnlyInB => 'მხოლოდ B-ში';

  @override
  String get costsReceiptButton => 'ქვითარი';

  @override
  String get costsReceiptPresent => 'ქვითრის ფოტო არსებობს';

  @override
  String get costsScenarioA => 'სცენარი A';

  @override
  String get costsScenarioAlternative => 'ალტერნატიული სცენარი';

  @override
  String get costsScenarioB => 'სცენარი B';

  @override
  String get costsScenarioEstimate => 'ხარჯთაღრიცხვა';

  @override
  String get costsScenarioInvoice => 'ინვოისი';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString სცენარი',
      one: '1 სცენარი',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'ხარჯთაღრიცხვის, ინვოისისა და ალტერნატივების შედარება';

  @override
  String get costsScenariosTitle => 'ხარჯების სცენარები';

  @override
  String get costsSumLabel => 'ჯამი';

  @override
  String get costsTitle => 'ხარჯები და ბიუჯეტი';

  @override
  String costsTotalExpenses(String amount) {
    return 'სულ ხარჯები: $amount';
  }

  @override
  String get costsTotalLabel => 'სულ';

  @override
  String get customRemindersBody =>
      'ადგილობრივი შეტყობინებები შეწყვეტის დღემდე ან ხელშეკრულების დასრულებამდე. ცარიელი = საკუთარი შეხსენებები არ არის.';

  @override
  String get customRemindersEmpty => 'საკუთარი შეხსენებები არ არის.';

  @override
  String get customRemindersTitle => 'საკუთარი შეხსენებები';

  @override
  String get dashboardActiveMove => 'აქტიური გადასვლა';

  @override
  String get dashboardBackupOld => 'ბოლო სარეზერვო ასლი 30 დღეზე ძველია';

  @override
  String get dashboardBackupWarning =>
      'სარეზერვო ასლის გარეშე მონაცემებს დაკარგავთ, თუ მოწყობილობას დაკარგავთ. შექმენით დაშიფრული .utvault სარეზერვო ასლი.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'შეწყვეტა: $title';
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

    return 'საკონტროლო სია: $doneString / $totalString შესრულებულია';
  }

  @override
  String get dashboardLastHandover => 'ბოლო გადაცემა';

  @override
  String dashboardMovingDay(String date) {
    return 'გადასვლის დღე: $date';
  }

  @override
  String get dashboardNextDeadlines => 'მომდევნო ვადები';

  @override
  String get dashboardNoActiveMove => 'აქტიური გადასვლა არ არის';

  @override
  String get dashboardNoActiveMoveHint =>
      'შექმენით გადასვლა, რომ გამოიყენოთ ყუთები და საკონტროლო სია.';

  @override
  String get dashboardNoBackupYet => 'სარეზერვო ასლი ჯერ არ შექმნილა';

  @override
  String get dashboardNoDeadlines => 'ვადები არ არის.';

  @override
  String get dashboardNoHandover => 'გადაცემა ჯერ არ მომხდარა';

  @override
  String get dashboardSignedSuffix => ' · ხელმოწერილია';

  @override
  String get dashboardTagline =>
      'ყველაფერი ამ მოწყობილობაზე — ანგარიშის გარეშე, ქსელის გარეშე.';

  @override
  String get dashboardVaultCardText =>
      'დოკუმენტებს, გამოწერებს ხარჯების პროგნოზით და საგანგებო ბარათს ნახავთ სეიფის ჩანართში.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'ვადა $daysString დღეში';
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
      other: 'ვადა გავიდა ($daysString დღის წინ)',
      one: 'ვადა გავიდა (1 დღის წინ)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'ვადა დღესაა';

  @override
  String get deadlineTomorrow => 'ვადა ხვალაა';

  @override
  String get defectsFirstRecorded => 'პირველად აღირიცხა';

  @override
  String get defectsHeader => 'დეფექტები დროში';

  @override
  String get defectsNoPhotos => 'ფოტოები არ არის';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString აღრიცხვა',
      one: '1 აღრიცხვა',
    );
    return '$_temp0, პირველად $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'ფოტო $date · ჰეში $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'ოთახის მდგომარეობა: $condition · სიმძიმე: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'ოთახების მდგომარეობა დროში';

  @override
  String get defectsSeverityMajor => 'მნიშვნელოვანი';

  @override
  String get defectsSeverityMinor => 'მცირე';

  @override
  String get defectsTimelineEmpty => 'ამ ბინის გადაცემებში დეფექტები არ არის.';

  @override
  String get defectsTimelineTitle => 'დეფექტების ქრონოლოგია';

  @override
  String get delete => 'წაშლა';

  @override
  String get depositAdd => 'დეპოზიტი';

  @override
  String get depositAmountLabel => 'დეპოზიტის თანხა *';

  @override
  String get depositCreateTitle => 'დეპოზიტის შექმნა';

  @override
  String get depositDeadlineKindReturn => 'დეპოზიტის დაბრუნება';

  @override
  String get depositDeadlineKindUtilities =>
      'დამატებითი ხარჯების ანგარიშსწორება';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'აქ შეყვანილი ვადები თქვენგან მოდის. აპი მხოლოდ მათ გახსენებთ — ის სამართლებრივ მდგომარეობას არ ამოწმებს და იურიდიულ რჩევას არ იძლევა.';

  @override
  String get depositDeadlinesOwnTitle => 'ვადები თქვენი საკუთარი ჩანაწერებია';

  @override
  String depositDeleteMessage(String amount) {
    return 'დეპოზიტის ჩანაწერი $amount-ზე თავისი დოკუმენტების კავშირებით წაიშლება. თავად მიბმული დოკუმენტები სეიფში რჩება.';
  }

  @override
  String get depositDeleteTitle => 'წავშალოთ დეპოზიტი?';

  @override
  String get depositDeleted => 'დეპოზიტი წაიშალა.';

  @override
  String get depositEditTitle => 'დეპოზიტის რედაქტირება';

  @override
  String get depositEmpty =>
      'დეპოზიტი ჯერ არ აღრიცხულა.\nშექმენით თანხა, გადახდის სტატუსი და თქვენი ვადები — აპი მათ შეგახსენებთ.';

  @override
  String depositHandoverLine(String address) {
    return 'გადაცემა: $address';
  }

  @override
  String get depositHint =>
      'შენიშვნა: ვადები თქვენი საკუთარი ჩანაწერებია. აპი მხოლოდ მათ გახსენებთ და იურიდიულ რჩევას არ იძლევა.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'მიბმული დოკუმენტები: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'სეიფის მიბმული დოკუმენტები';

  @override
  String get depositMemoTitle => 'დეპოზიტის სამახსოვრო პუნქტი';

  @override
  String get depositNextDeadline => 'შემდეგი ვადა';

  @override
  String get depositNoVaultDocs =>
      'სეიფში დოკუმენტები არ არის. ჯერ სეიფში შექმენით, მაგ., დეპოზიტის ქვითარი.';

  @override
  String get depositNotSet => 'არ არის დაყენებული';

  @override
  String get depositNotesLabel => 'შენიშვნები';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString დღით ვადაგადაცილებულია',
      one: '1 დღით ვადაგადაცილებულია',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'გადახდილი თანხა (არჩევითი)';

  @override
  String depositPaymentLine(String status) {
    return 'გადახდა: $status';
  }

  @override
  String get depositPaymentOpen => 'ღიაა';

  @override
  String get depositPaymentPaid => 'სრულად გადახდილია';

  @override
  String get depositPaymentPartial => 'ნაწილობრივ გადახდილია';

  @override
  String get depositPaymentStatusLabel => 'გადახდის სტატუსი';

  @override
  String get depositRemoveDeadline => 'ვადის მოშორება';

  @override
  String get depositReturnDueLabel => 'დაბრუნების ვადა (საკუთარი ჩანაწერი)';

  @override
  String depositReturnDueLine(String date) {
    return 'დაბრუნება არაუგვიანეს: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'დაბრუნება: $status';
  }

  @override
  String get depositReturnOpen => 'ღიაა';

  @override
  String get depositReturnPartial => 'ნაწილობრივ დაბრუნებულია';

  @override
  String get depositReturnReturned => 'სრულად დაბრუნებულია';

  @override
  String get depositReturnStatusLabel => 'დაბრუნების სტატუსი';

  @override
  String get depositReturnWithheld => 'დაკავებულია';

  @override
  String get depositReturnedAmountLabel => 'დაბრუნებული თანხა (არჩევითი)';

  @override
  String get depositSaved => 'დეპოზიტი შენახულია.';

  @override
  String depositTileTitle(String amount) {
    return 'დეპოზიტი: $amount';
  }

  @override
  String get depositTitle => 'დეპოზიტის სეიფი';

  @override
  String get depositUtilitiesDueLabel =>
      'დამატებითი ხარჯების ანგარიშსწორების ვადა (საკუთარი ჩანაწერი)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'დამატებითი ხარჯების ანგარიშსწორება არაუგვიანეს: $date';
  }

  @override
  String get diffValueNo => 'არა';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString სტრიქონი',
      one: '1 სტრიქონი',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'არჩეულია';

  @override
  String get diffValueYes => 'დიახ';

  @override
  String get docAddTitle => 'დოკუმენტის დამატება';

  @override
  String get docAddedLabel => 'დამატებულია';

  @override
  String get docCategory => 'კატეგორია';

  @override
  String get docContractEndLabel =>
      'ხელშეკრულების დასრულება / ვადის გასვლის თარიღი';

  @override
  String docDeleteMessage(String title) {
    return 'დოკუმენტი „$title“ და მისი ფაილი სეიფიდან წაიშლება.';
  }

  @override
  String get docDeleteTitle => 'წავშალოთ დოკუმენტი?';

  @override
  String get docDocxSaved => 'დოკუმენტი შენახულია.';

  @override
  String get docDocxTextLevelText =>
      'შეცვლილი ტექსტი პირველი აბზაცის სექციის (Run) ფორმატირებას იღებს. ცხრილები და სურათები უცვლელი რჩება, მაგრამ რედაქტირებადი არ არის. შენახვამდე აპი შედეგს ხელახალი წაკითხვით ამოწმებს.';

  @override
  String get docDocxTextLevelTitle => 'Word დოკუმენტის ტექსტური დონე';

  @override
  String get docDocxViewSubtitle =>
      'დოკუმენტის აბზაცები ჩანს. „ტექსტის რედაქტირებით“ (ზემოთ ფანქრის ხატულა) აბზაცების ტექსტების შეცვლა შეიძლება; ცხრილები და სურათები უცვლელი რჩება, მაგრამ რედაქტირებადი არ არის.';

  @override
  String get docDocxViewTitle => 'Word დოკუმენტის ტექსტური ხედი';

  @override
  String get docEditImage => 'სურათის რედაქტირება';

  @override
  String get docEditInEditorTooltip => 'რედაქტორში რედაქტირება';

  @override
  String get docEditMetadataTooltip => 'მეტამონაცემების რედაქტირება';

  @override
  String get docEditText => 'ტექსტის რედაქტირება';

  @override
  String get docEditWordText => 'Word ტექსტის რედაქტირება';

  @override
  String get docEmptyDocument => '(ცარიელი დოკუმენტი)';

  @override
  String get docEmptyParagraphHint =>
      'ცარიელი აბზაცი — აქ ტექსტის ჩასმა შეიძლება';

  @override
  String get docExportAsDocx => 'DOCX-ად ექსპორტი';

  @override
  String get docExportAsMarkdown => 'Markdown-ად ექსპორტი';

  @override
  String get docExportAsPdf => 'PDF-ად ექსპორტი';

  @override
  String get docExportCancelled => 'ექსპორტი გაუქმდა.';

  @override
  String get docExportOperation => 'ექსპორტი';

  @override
  String docExportSaved(String fileName) {
    return 'ექსპორტი შენახულია: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'ექსპორტი გაზიარდება: $fileName';
  }

  @override
  String get docExportTooltip => 'ექსპორტი';

  @override
  String get docFallbackTitle => 'დოკუმენტი';

  @override
  String get docFileLoadFailed => 'ფაილი ვერ ჩაიტვირთა';

  @override
  String get docFileReplaced => 'ფაილი ჩანაცვლებულია';

  @override
  String docFileReplacedWithSize(String size) {
    return 'ფაილი ჩანაცვლებულია: $size';
  }

  @override
  String get docFileSaved => 'ფაილი შენახულია.';

  @override
  String get docGuaranteeHint =>
      'შენიშვნა: გარანტიის თარიღი თქვენი საკუთარი ჩანაწერი/შეფასებაა. აპმა თქვენი კონკრეტული შემთხვევის სამართლებრივი მდგომარეობა არ იცის — ეს არ არის იურიდიული რჩევა და არც შემოწმებული ბოლო ვადა.';

  @override
  String get docGuaranteeUntilLabel => 'გარანტია მთავრდება (საკუთარი ჩანაწერი)';

  @override
  String get docImageCannotShow => 'სურათის ჩვენება შეუძლებელია';

  @override
  String get docImageFallbackTitle => 'სურათი';

  @override
  String get docImageMissing => 'სურათი აპის საქაღალდეში აკლია';

  @override
  String get docImageNotLoaded =>
      'ეს სურათი არ იტვირთება (აპში ქსელური სურათები არ არის).';

  @override
  String get docImportAnyFile =>
      'ნებისმიერი ფაილის იმპორტი (მხოლოდ შენახვა/გაზიარება)';

  @override
  String get docImportFileLabel => 'ფაილის იმპორტი (PDF/სურათი/ტექსტი/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'ფაილი სწორი UTF-8 ტექსტური ფაილი არ არის და მისი რედაქტირება შეუძლებელია.';

  @override
  String get docInvalidUtf8View =>
      'ფაილი სწორი UTF-8 ტექსტური ფაილი არ არის და მისი ჩვენება შეუძლებელია.';

  @override
  String get docLinkCreateAction => 'მიბმა';

  @override
  String get docLinkCreateTitle => 'კავშირის შექმნა';

  @override
  String get docLinkDeleteMessage =>
      'კავშირი მოიშლება. თავად დოკუმენტები სეიფში რჩება.';

  @override
  String get docLinkDeleteTitle => 'წავშალოთ კავშირი?';

  @override
  String get docLinkDeleteTooltip => 'კავშირის წაშლა';

  @override
  String get docLinkDeletedDocument => 'წაშლილი დოკუმენტი';

  @override
  String get docLinkFab => 'კავშირი';

  @override
  String get docLinkKindLabel => 'სახეობა';

  @override
  String get docLinkLabelHint => 'მაგ. დანართი № 2';

  @override
  String get docLinkLabelOptional => 'დასახელება (არჩევითი)';

  @override
  String get docLinkLoadFailed => 'კავშირები ვერ ჩაიტვირთა';

  @override
  String get docLinkNoSecondDocument =>
      'სეიფში ჯერ მეორე დოკუმენტი არ არის, რომელთანაც ეს დოკუმენტი მიებას.';

  @override
  String get docLinkRelationCancellation => 'შეწყვეტა';

  @override
  String get docLinkRelationInvoice => 'ინვოისი';

  @override
  String get docLinkRelationRelated => 'სხვა მითითება';

  @override
  String get docLinkRelationSupplement => 'დანართი / დამატება';

  @override
  String get docLinkTargetLabel => 'მიუთითებს დოკუმენტზე';

  @override
  String get docLinksEmpty =>
      'კავშირები ჯერ არ არის.\nეს დოკუმენტი მიაბით, მაგ., მის დანართს, შესაბამის შეწყვეტას ან ინვოისს.';

  @override
  String get docLinksIncoming => 'მას მიუთითებს';

  @override
  String get docLinksIntro =>
      'საგვარეულო ხე აჩვენებს, რომელი დოკუმენტები ეკუთვნის ერთმანეთს — მაგ. ხელშეკრულება, დანართი, შეწყვეტა და ინვოისი.';

  @override
  String get docLinksNotOpened =>
      'ბმულები არ იხსნება — აპი სრულად ოფლაინში მუშაობს.';

  @override
  String get docLinksOutgoing => 'მიუთითებს';

  @override
  String get docLinksTitle => 'ხელშეკრულებების საგვარეულო ხე';

  @override
  String get docLinksTooltip => 'ხელშეკრულებების საგვარეულო ხე (კავშირები)';

  @override
  String get docLoadFailed => 'დოკუმენტი ვერ ჩაიტვირთა';

  @override
  String get docMimeTypeLabel => 'ფაილის სახეობა';

  @override
  String get docModifiedLabel => 'ბოლოს შეიცვალა';

  @override
  String get docNextPage => 'შემდეგი გვერდი';

  @override
  String get docNoChanges => 'ცვლილებები არ არის.';

  @override
  String get docNoPreviewSubtitle =>
      'ფაილი სეიფში ინახება (ჰეშითა და ზომით) და მისი გაზიარება ან გაზიარების მენიუდან სხვა აპში გახსნა შეიძლება.';

  @override
  String get docNoPreviewTitle =>
      'ამ ფაილის სახეობისთვის წინასწარი ხედი არ არის';

  @override
  String get docNotFound => 'დოკუმენტი ვერ მოიძებნა.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'შეწყვეტა არაუგვიანეს: $deadline (ხელშეკრულების დასრულება: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'ხელშეკრულების დასრულებამდე, არჩეულ ერთეულში.';

  @override
  String get docNoticePeriodLabel => 'შეწყვეტის ვადა';

  @override
  String get docOcrHelper =>
      'დოკუმენტიდან ტექსტი აქ ჩასვით, რომ სრული ტექსტის ძიებამ ის იპოვოს. ავტომატური ტექსტის ამოცნობა (OCR) მოგვიანებით ვერსიაში მოჰყვება — მას თანდართული მოდელი სჭირდება, რადგან აპი ასეთი ფუნქციებისთვის ინტერნეტს არ იყენებს.';

  @override
  String get docOcrLabel => 'ამოცნობილი ტექსტი (არჩევითი)';

  @override
  String get docOpenInRichEditorTooltip =>
      'გამდიდრებული ტექსტის რედაქტორში გახსნა';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'გვერდი $pageString / $totalString';
  }

  @override
  String get docPageRenderFailed => 'გვერდის გარდაქმნა ვერ მოხდა';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'აბზაცი $indexString';
  }

  @override
  String get docPrevPage => 'წინა გვერდი';

  @override
  String get docPreview => 'წინასწარი ხედი';

  @override
  String get docRawText => 'ნედლი ტექსტი';

  @override
  String get docReminderActivate => 'შეხსენების გააქტიურება';

  @override
  String get docReminderSubtitle =>
      'ადგილობრივი შეტყობინება ვადამდე (ნაგულისხმევად 14 და 3 დღით ადრე, პარამეტრებში შეიძლება შეიცვალოს). იგივე წინასწარი ვადებით მოქმედებს გარანტიისა და საგარანტიო თარიღზეც.';

  @override
  String get docRichReadError =>
      'გამდიდრებული ტექსტის დოკუმენტის წაკითხვა ვერ მოხდა.';

  @override
  String get docShareOpenOtherApp => 'გაზიარება / სხვა აპში გახსნა';

  @override
  String get docShow => 'ჩვენება';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'ზომა';

  @override
  String get docStatusActive => 'აქტიურია';

  @override
  String get docStatusArchived => 'არქივირებულია';

  @override
  String get docStatusCancelled => 'შეწყვეტილია';

  @override
  String get docStatusHelper =>
      'შეწყვეტილი და არქივირებული დოკუმენტები შეხსენებებს აღარ იწვევს.';

  @override
  String get docTableAddColumn => 'სვეტი';

  @override
  String get docTableAddRow => 'სტრიქონი';

  @override
  String get docTableApply => 'გამოყენება';

  @override
  String get docTableCellHint => 'უჯრა';

  @override
  String get docTableEditTitle => 'ცხრილის რედაქტირება';

  @override
  String get docTableFirstRowHeader => 'პირველი სტრიქონი სათაურის სტრიქონია';

  @override
  String get docTableHeaderHint => 'სათაური';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'სვეტი $indexString-ის მოშორება';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'სტრიქონი $indexString-ის მოშორება';
  }

  @override
  String get docTextHint => 'დოკუმენტის ტექსტი';

  @override
  String get docTitleLabel => 'სათაური *';

  @override
  String get docTitlePlain => 'სათაური';

  @override
  String get docUnknown => 'უცნობია';

  @override
  String get docWarrantyUntilLabel => 'გარანტია მთავრდება';

  @override
  String get done => 'მზადაა';

  @override
  String get edit => 'რედაქტირება';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString სიმბოლო',
      one: '1 სიმბოლო',
    );
    return '$_temp0 · ყოველთვის სრული ტექსტი მიიღება და ექსპორტირდება.';
  }

  @override
  String get editorConvertNote =>
      'ტექსტი სრულად მიიღება და ახალ გამდიდრებული ტექსტის დოკუმენტად ინახება — ორიგინალი უცვლელი რჩება.';

  @override
  String get editorDiscard => 'უარყოფა';

  @override
  String get editorDiscardBody => 'დოკუმენტი შეიცვალა, მაგრამ არ შენახულა.';

  @override
  String get editorDiscardTitle => 'უარვყოთ ცვლილებები?';

  @override
  String get editorEditDocument => 'დოკუმენტის რედაქტირება';

  @override
  String get editorEditTable => 'ცხრილის რედაქტირება';

  @override
  String get editorExportDocx => 'DOCX-ად ექსპორტი';

  @override
  String get editorExportMarkdown => 'Markdown-ად ექსპორტი';

  @override
  String get editorExportOp => 'ექსპორტი';

  @override
  String get editorExportPdf => 'PDF-ად ექსპორტი';

  @override
  String editorExportSaved(String fileName) {
    return 'ექსპორტი შენახულია: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'ექსპორტი გაზიარდება: $fileName';
  }

  @override
  String get editorExportTooltip => 'ექსპორტი';

  @override
  String get editorFontHuge => 'ძალიან დიდი';

  @override
  String get editorFontLarge => 'დიდი';

  @override
  String get editorFontMonospace => 'ფიქსირებული სიგანე';

  @override
  String get editorFontSerif => 'სერიფი';

  @override
  String get editorFontSmall => 'პატარა';

  @override
  String get editorImageMissing => 'სურათი აპის საქაღალდეში აკლია';

  @override
  String get editorImageNotDisplayable => 'სურათის ჩვენება შეუძლებელია';

  @override
  String get editorImageUnreadable => 'სურათის წაკითხვა ვერ მოხდა';

  @override
  String get editorInsertImage => 'სურათის ჩასმა';

  @override
  String get editorInsertTable => 'ცხრილის ჩასმა';

  @override
  String get editorKeepEditing => 'რედაქტირების გაგრძელება';

  @override
  String get editorLinksOffline =>
      'ბმულები არ იხსნება — აპი სრულად ოფლაინში მუშაობს.';

  @override
  String get editorLoadFailed => 'დოკუმენტი ვერ ჩაიტვირთა';

  @override
  String get editorNewDocument => 'ახალი დოკუმენტი';

  @override
  String get editorNotRichText =>
      'ეს დოკუმენტი გამდიდრებული ტექსტის დოკუმენტი არ არის ან წაშლილია.';

  @override
  String get editorNotUtf8 =>
      'ფაილი სწორი UTF-8 ტექსტური ფაილი არ არის და მისი გარდაქმნა შეუძლებელია.';

  @override
  String get editorOpenInEditor => 'რედაქტორში გახსნა';

  @override
  String get editorPlaceholder => 'ტექსტის წერა …';

  @override
  String get editorSaved => 'დოკუმენტი შენახულია.';

  @override
  String get editorSaving => 'ინახება …';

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

    return 'ცხრილი $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'ცხრილის წაკითხვა ვერ მოხდა';

  @override
  String get editorTitleLabel => 'სათაური';

  @override
  String get emergencyAllergiesLabel => 'ალერგიები / შეუთავსებლობები';

  @override
  String get emergencyBloodTypeLabel => 'სისხლის ჯგუფი';

  @override
  String get emergencyContact1Label =>
      'საგანგებო კონტაქტი 1 (სახელი, ტელეფონი)';

  @override
  String get emergencyContact2Label =>
      'საგანგებო კონტაქტი 2 (სახელი, ტელეფონი)';

  @override
  String get emergencyContactsOnlySubject =>
      'საგანგებო ბარათი — მხოლოდ საგანგებო კონტაქტები';

  @override
  String get emergencyContactsOnlyText =>
      'გასაზიარებლად შემცირებულ ბარათს ქმნის, რომელიც მხოლოდ სახელსა და ორ საგანგებო კონტაქტს შეიცავს — სისხლის ჯგუფის, მედიკამენტებისა და დაზღვევის მონაცემების გარეშე.';

  @override
  String get emergencyContactsOnlyTitle =>
      'ექსპორტი: მხოლოდ საგანგებო კონტაქტები';

  @override
  String get emergencyInsuranceLabel => 'ჯანმრთელობის დაზღვევა';

  @override
  String get emergencyMedicationsLabel => 'მედიკამენტები';

  @override
  String get emergencyNameLabel => 'სახელი';

  @override
  String get emergencyNotesLabel => 'დამატებითი შენიშვნები';

  @override
  String get emergencyPdfPreviewTab => 'PDF-ის წინასწარი ხედი';

  @override
  String get emergencyPolicyNumberLabel => 'დაზღვეულის ნომერი';

  @override
  String get emergencySaved => 'საგანგებო ბარათი შენახულია.';

  @override
  String get emergencySensitiveText =>
      'საგანგებო ბარათი ჯანმრთელობის მონაცემებს შეიცავს. ის მოწყობილობაზე რჩება — PDF მხოლოდ შეგნებულად გაუზიარეთ სანდო პირებს.';

  @override
  String get emergencySensitiveTitle => 'მგრძნობიარე მონაცემები';

  @override
  String get emergencyShareContactsOnly =>
      'მხოლოდ საგანგებო კონტაქტების PDF-ად გაზიარება';

  @override
  String get emergencySharePdfTooltip => 'PDF-ის გაზიარება';

  @override
  String get emergencyTitle => 'საგანგებო ბარათი';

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

    return 'სარეზერვო ასლი აპის უფრო ახალი ვერსიიდანაა (სქემა $backupVersionString, მხარდაჭერილია: $supportedVersionString). გთხოვთ, ჯერ განაახლოთ აპი.';
  }

  @override
  String get errCropEmpty => 'მოჭრის არე ცარიელია.';

  @override
  String get errDocxInvalidZip =>
      'ფაილი სწორი DOCX არ არის (ZIP დაზიანებულია).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'ფაილი სწორი DOCX არ არის ($entry აკლია).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'აბზაცი $indexString არ არსებობს ($totalString აბზაცი).';
  }

  @override
  String get errDocxUnreadable => 'DOCX დოკუმენტის წაკითხვა ვერ მოხდა.';

  @override
  String get errDocxValidationCountChanged =>
      'დამოწმება ვერ მოხდა: აბზაცების რაოდენობა შეიცვალა.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'დამოწმება ვერ მოხდა: აბზაცი $indexString სწორად არ ჩაიწერა.';
  }

  @override
  String get errElementOutsidePage => 'ელემენტი გვერდის გარეთაა.';

  @override
  String get errElementSizeInvalid => 'ელემენტს სწორი ზომა არ აქვს.';

  @override
  String get errFontSizePositive => 'შრიფტის ზომა 0-ზე მეტი უნდა იყოს.';

  @override
  String get errHandoverNotSigned => 'ეს გადაცემა ხელმოწერილი არ არის.';

  @override
  String get errImageAspectInvalid => 'სურათის ასპექტის თანაფარდობა არასწორია.';

  @override
  String get errImageUnreadable =>
      'სურათის წაკითხვა ვერ მოხდა (უცნობი ან დაზიანებული ფორმატი).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'მთლიანობის შემოწმება ვერ მოხდა: $countString ფოტო არ ემთხვევა შენახულ ჰეშს. ოქმი არ გაფორმდება ხელმოწერით.';
  }

  @override
  String get errLinkCycle =>
      'ეს კავშირი ხელშეკრულებების საგვარეულო ხეში წრეს შექმნიდა და ამიტომ უარყოფილია.';

  @override
  String get errLinkDocumentsMissing =>
      'კავშირის ორივე დოკუმენტი სეიფში უნდა იყოს.';

  @override
  String get errLinkDuplicate => 'ეს კავშირი უკვე არსებობს.';

  @override
  String get errLinkSelfReference => 'დოკუმენტი საკუთარ თავს ვერ მიუთითებს.';

  @override
  String get errLinkUnknownRelation => 'კავშირის უცნობი სახეობა.';

  @override
  String get errMergeMinTwo => 'გაერთიანებისთვის მინიმუმ 2 PDF არის საჭირო.';

  @override
  String get errNoPagesToMerge => 'გასაერთიანებელი გვერდები არ არის.';

  @override
  String get errNoRedactAreas => 'დაფარვის არეები მითითებული არ არის.';

  @override
  String get errPageSizeInvalid => 'გვერდის ზომა არასწორია.';

  @override
  String get errPasswordTooShort =>
      'პაროლი მინიმუმ 10 სიმბოლოს უნდა შეიცავდეს.';

  @override
  String get errSelectArea => 'გთხოვთ, აირჩიოთ მინიმუმ ერთი სფერო.';

  @override
  String get errSelectObjects => 'გთხოვთ, აირჩიოთ მინიმუმ ერთი ობიექტი.';

  @override
  String get errSignatureNameRequired =>
      'გთხოვთ, მიუთითოთ სახელი ხელმოწერისთვის.';

  @override
  String get errVaultAuth => 'პაროლი არასწორია ან ფაილი დაზიანებულია.';

  @override
  String get errVaultChecksumMismatch =>
      'სარეზერვო ასლის შინაარსის საკონტროლო ჯამი არ ემთხვევა.';

  @override
  String get errVaultContentDamaged => 'სარეზერვო ასლის შინაარსი დაზიანებულია.';

  @override
  String get errVaultFileTooShort =>
      'ფაილი ძალიან მოკლეა .utvault სარეზერვო ასლისთვის.';

  @override
  String get errVaultHeaderDamaged => 'სარეზერვო ასლის სათაური დაზიანებულია.';

  @override
  String get errVaultInvalidFile => 'სწორი .utvault ფაილი არ არის.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'ფორმატის უცნობი ვერსია $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'უცნობი KDF მეთოდი: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'კარიერა და განაცხადები';

  @override
  String get galleryAreaHousing => 'საცხოვრებელი და გადაცემა';

  @override
  String get galleryAreaLegal => 'სამართალი და მინდობილობები';

  @override
  String get galleryAreaMoney => 'ფული და ბიზნესი';

  @override
  String get galleryAreaMoving => 'გადასვლა';

  @override
  String get galleryAreaOther => 'სხვა';

  @override
  String get galleryAreaPrivate => 'პირადი და ზეიმები';

  @override
  String get galleryAreaTerminations => 'შეწყვეტები';

  @override
  String get galleryAreaWork => 'სამუშაო და ორგანიზაცია';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ წაიშლება. სეიფში უკვე შენახული PDF იქ რჩება.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'წავშალოთ დოკუმენტი?';

  @override
  String get galleryDeleteDocumentTooltip => 'დოკუმენტის წაშლა';

  @override
  String get galleryDeleteDraftTitle => 'წავშალოთ მონახაზი?';

  @override
  String get galleryDeleteDraftTooltip => 'მონახაზის წაშლა';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ მოიშლება. შენახული მონახაზები რჩება, მაგრამ პაკეტის გარეშე მათი გახსნა ვეღარ მოხდება.';
  }

  @override
  String get galleryDeletePackageTitle => 'წავშალოთ პაკეტი?';

  @override
  String get galleryDeletePackageTooltip => 'იმპორტირებული პაკეტის წაშლა';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString დიზაინი',
      one: '1 დიზაინი',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · დიზაინი: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'დოკუმენტი წაიშალა.';

  @override
  String get galleryHtmlTemplate => 'HTML შაბლონი';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF სეიფში';

  @override
  String get galleryImportRejected => 'იმპორტი უარყოფილია';

  @override
  String galleryImportSuccess(String title) {
    return 'შაბლონი „$title“ იმპორტირებულია და შემოწმებულია.';
  }

  @override
  String get galleryImportZip => 'საკუთარი შაბლონების პაკეტის იმპორტი (ZIP)';

  @override
  String get galleryImportedPackage => 'იმპორტირებული პაკეტი';

  @override
  String get galleryInVaultSuffix => ' · სეიფში შენახულია';

  @override
  String get galleryIntro =>
      'ჯერ აირჩიეთ დიზაინი, შემდეგ შეავსეთ ფორმა — ტექსტი შემდეგ თავისუფლად რედაქტირებადია. ყველაფერი ამ მოწყობილობაზე ოფლაინში რჩება. HTML ნიშნით მონიშნული ჩანაწერები ადგილობრივი HTML ძრავის შაბლონებია (ფორმა, პირდაპირი რედაქტირება და შავ-თეთრი ბეჭდვის რეჟიმი).';

  @override
  String get galleryLoadError => 'ჩატვირთვის შეცდომა';

  @override
  String get galleryLoadFailed => 'შაბლონები ვერ ჩაიტვირთა';

  @override
  String get galleryMyDocuments => 'ჩემი დოკუმენტები';

  @override
  String get galleryMyHtmlDrafts => 'ჩემი HTML მონახაზები';

  @override
  String get galleryNoDocuments =>
      'დოკუმენტები ჯერ არ არის. პირველის შესაქმნელად ზემოთ აირჩიეთ შაბლონი.';

  @override
  String get galleryTitle => 'შაბლონები და დიზაინები';

  @override
  String get handoverAddressLabel => 'ბინის მისამართი *';

  @override
  String get handoverAddressRequired => 'გთხოვთ, შეიყვანოთ მისამართი';

  @override
  String get handoverClose => 'დახურვა';

  @override
  String get handoverCompareBanner =>
      'ანგარიში შესახლების ოთახებსა და დეფექტებს ამ გასახლებას ადარებს და ახალი დეფექტების შეკეთების ხარჯებს დეპოზიტისგან აკლებს (აღრიცხვა, დეპოზიტის სფერო).';

  @override
  String get handoverCompareFailed => 'შედარება ვერ მოხდა';

  @override
  String get handoverCompareNoMoveIn =>
      'ამ გასახლების გადაცემისთვის შესახლების გადაცემა ვერ მოიძებნა (იგივე გადასვლა ან იგივე მისამართი). გთხოვთ, ჯერ შესახლების გადაცემა აღრიცხოთ.';

  @override
  String get handoverCompareSubtitle =>
      'შესახლების გასახლებასთან შედარება, შეკეთების ხარჯების დეპოზიტისგან გამოკლება (PDF)';

  @override
  String get handoverCompareTitle => 'შედარება + დეპოზიტი';

  @override
  String get handoverDateLabel => 'გადაცემის თარიღი';

  @override
  String handoverDeleteMessage(String address) {
    return 'გადაცემა „$address“ ყველა ოთახით, დეფექტით, ფოტოთი, მრიცხველის ჩვენებითა და გასაღებით საბოლოოდ წაიშლება. ამის გაუქმება შეუძლებელია.';
  }

  @override
  String get handoverDeleteTitle => 'წავშალოთ გადაცემა?';

  @override
  String get handoverDepositSubtitle =>
      'თანხა, გადახდის/დაბრუნების სტატუსი, თქვენი საკუთარი ვადები და მიბმული დოკუმენტები';

  @override
  String get handoverDeviationsText =>
      'ეს კომპონენტები ხელმოწერის დროინდელ მდგომარეობას აღარ ემთხვევა. ადგილზე გადასასვლელად კომპონენტს შეეხეთ:';

  @override
  String get handoverDeviationsTitle => 'გადახრა მოიძებნა';

  @override
  String get handoverEditTitle => 'გადაცემის რედაქტირება';

  @override
  String handoverHashChanges(String hash) {
    return 'ჰეში: $hash\nცვლილებები მხოლოდ ახალი ვერსიის სახით არის შესაძლებელი.';
  }

  @override
  String get handoverKeysSubtitle =>
      'სახეობა, რაოდენობა, წარწერა, გადაცემულია კი/არა';

  @override
  String get handoverLandlordLabel => 'გამქირავებელი';

  @override
  String get handoverLandlordSubtitle =>
      'ცალმხრივი დადასტურება მოქალაქეთა ოფისში რეგისტრაციისთვის, ოქმის მონაცემებით წინასწარ შევსებული (PDF)';

  @override
  String get handoverLandlordTitle =>
      'საცხოვრებლის დადასტურება გამქირავებლისგან';

  @override
  String get handoverLedgerSubtitle =>
      'ადგილობრივი აღრიცხვა — ანგარიში არ არის, IBAN არ არის საჭირო';

  @override
  String get handoverLedgerTitle => 'დეპოზიტი და ქირა';

  @override
  String get handoverListEmpty =>
      'გადაცემა ჯერ არ არის.\nშექმენით თქვენი პირველი გადაცემა — ოთახები, მრიცხველები და გასაღებები ეტაპობრივად აღირიცხება.';

  @override
  String get handoverListTitle => 'გადაცემები';

  @override
  String get handoverLockedText =>
      'ამ გადაცემის შეცვლა აღარ შეიძლება. შესწორებებისთვის გთხოვთ შექმნათ ახალი ვერსია.';

  @override
  String get handoverMeterCourseSubtitle =>
      'ჩვენებები თითო მრიცხველზე ყველა გადაცემაში, მოხმარების სხვაობებითა და მრუდით';

  @override
  String get handoverMetersSubtitle =>
      'ელექტროენერგია, გაზი, წყალი, გათბობა — დასაჯერებლობის შემოწმებით';

  @override
  String get handoverMoveIn => 'შესახლება';

  @override
  String get handoverMoveOut => 'გასახლება';

  @override
  String get handoverNew => 'გადაცემა';

  @override
  String get handoverNewTitle => 'ახალი გადაცემა';

  @override
  String get handoverNewVersionSubtitle =>
      'ყველა შინაარსს ახალ, რედაქტირებად გადაცემაში აკოპირებს; ძველი ვერსია უცვლელი რჩება.';

  @override
  String get handoverNewVersionTitle => 'ახალი ვერსიის შექმნა';

  @override
  String get handoverNoAddress => '(მისამართის გარეშე)';

  @override
  String get handoverNoHandoverYet => 'გადაცემა ჯერ არ არის.';

  @override
  String get handoverNoPreset => 'პრესეტი არ არის — სტანდარტული ოთახები';

  @override
  String get handoverNotFound => 'გადაცემა ვერ მოიძებნა.';

  @override
  String get handoverNotesLabel => 'შენიშვნები';

  @override
  String get handoverOpenHtmlTemplate => 'HTML შაბლონად გახსნა (შ/თ ექსპორტით)';

  @override
  String get handoverOpenStatus => 'ღიაა';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'გაფრთხილება: $countString ფოტო არ ემთხვევა შენახულ ჰეშს ან დაკარგულია.',
      one: 'გაფრთხილება: 1 ფოტო არ ემთხვევა შენახულ ჰეშს ან დაკარგულია.',
    );
    return '$_temp0 ოქმი ამ მდგომარეობაში უცვლელად ვერ ჩაითვლება.';
  }

  @override
  String get handoverPdfLockedNote =>
      'ეს გადაცემა ხელმოწერილია და დაბლოკილია. შაბლონი ახალ დოკუმენტს ქმნის; ორიგინალი უცვლელი რჩება.';

  @override
  String get handoverPdfRecheck => 'ხელახლა შემოწმება';

  @override
  String get handoverPdfSubtitle =>
      'შექმნა, შემოწმება და გაზიარება (ჰეშ-ჯაჭვით)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'მიღება-ჩაბარების ოქმი – $address';
  }

  @override
  String get handoverPdfTitle => 'ოქმის PDF';

  @override
  String get handoverPdfUnsignedBanner =>
      'ეს გადაცემა ჯერ ხელმოწერილი არ არის. PDF აჩვენებს „ხელმოწერილი არ არის“ და ჰეშ-ჯაჭვის გარეშეა.';

  @override
  String get handoverPresetAdd => 'პრესეტი';

  @override
  String get handoverPresetChooseHandover => 'გადაცემის არჩევა';

  @override
  String get handoverPresetCreate => 'შექმნა';

  @override
  String get handoverPresetCreateTitle => 'პრესეტის შექმნა';

  @override
  String handoverPresetCreated(String name) {
    return 'პრესეტი „$name“ შეიქმნა.';
  }

  @override
  String get handoverPresetDefaultName => 'პრესეტი';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'პრესეტი „$name“ წაიშლება. უკვე შექმნილი გადაცემები უცვლელი რჩება.';
  }

  @override
  String get handoverPresetDeleteTitle => 'წავშალოთ პრესეტი?';

  @override
  String get handoverPresetEditTitle => 'პრესეტის რედაქტირება';

  @override
  String get handoverPresetFromHandover => 'გადაცემიდან შექმნა';

  @override
  String get handoverPresetFromSubtitle =>
      'გადაცემის ოთახებისა და მრიცხველების გადმოღება';

  @override
  String get handoverPresetHelper =>
      'ახალი გადაცემის ოთახებსა და მრიცხველებს წინასწარ ავსებს';

  @override
  String get handoverPresetLabel => 'ბინის პრესეტი (არჩევითი)';

  @override
  String get handoverPresetManual => 'ხელით შექმნა';

  @override
  String get handoverPresetManualSubtitle => 'სახელისა და ოთახების შეყვანა';

  @override
  String get handoverPresetMetersKept =>
      'პრესეტის მრიცხველები შენარჩუნებულია. მრიცხველების შეცვლა ყველაზე მარტივად „გადაცემიდან შექმნით“ ხდება.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString მრიცხველი',
      one: '1 მრიცხველი',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'პრესეტი: $address';
  }

  @override
  String get handoverPresetNameLabel => 'პრესეტის სახელი';

  @override
  String get handoverPresetNameRequired => 'გთხოვთ, შეიყვანოთ სახელი.';

  @override
  String get handoverPresetNameStarLabel => 'სახელი *';

  @override
  String get handoverPresetNameTitle => 'პრესეტის დასახელება';

  @override
  String get handoverPresetRoomsHint => 'სამზარეულო / აბაზანა / დერეფანი';

  @override
  String get handoverPresetRoomsLabel => 'ოთახები (თითო სტრიქონზე ერთი)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ოთახი',
      one: '1 ოთახი',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'პრესეტები ჯერ არ არის.\nშექმენით პრესეტი ან შექმენით იგი არსებული გადაცემიდან — ახალი გადაცემები შემდეგ ერთი შეხებით წინასწარ შეივსება.';

  @override
  String get handoverPresetsTitle => 'ბინის პრესეტები';

  @override
  String get handoverRoomsSubtitle =>
      'ოთახი ოთახად შემოწმება, დეფექტების ფოტოებით აღრიცხვა';

  @override
  String get handoverSaving => 'ინახება …';

  @override
  String get handoverSignedLocked => 'ხელმოწერილია და დაბლოკილია';

  @override
  String get handoverSignedStatus => 'ხელმოწერილია';

  @override
  String get handoverTenantLabel => 'მოიჯარე';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'მოიჯარე: $tenant · გამქირავებელი: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'ამ ბინის ყველა დეფექტის მტკიცებულებების ისტორია შესახლებისა და გასახლების განმავლობაში';

  @override
  String get handoverTitle => 'გადაცემა';

  @override
  String get handoverVerifyMismatchLegacy =>
      'გადახრა მოიძებნა: შენახული მონაცემები ოქმის ჰეშს აღარ ემთხვევა. ამ გადაცემისთვის კომპონენტების ჰეშები არ არის (ძველი მონაცემები), ამიტომ ადგილის უფრო ზუსტად განსაზღვრა შეუძლებელია.';

  @override
  String get handoverVerifyOperation => 'შემოწმება';

  @override
  String get handoverVerifySubtitle =>
      'ჰეშ-ჯაჭვისა და ფოტოების ჰეშების ხელახლა გამოთვლა და შედარება';

  @override
  String get handoverVerifySuccess =>
      'შემოწმება წარმატებულია: ჰეშ-ჯაჭვი ემთხვევა.';

  @override
  String get handoverVerifyTitle => 'ოქმის შემოწმება';

  @override
  String get healthAuditFailedFallback => 'აუდიტი ვერ შესრულდა.';

  @override
  String get healthDeleteAction => 'წაშლა …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ფაილი მონაცემთა ბაზაში ჩანაწერის გარეშე საბოლოოდ წაიშლება:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nამის გაუქმება შეუძლებელია.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… და კიდევ $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'ფაილებს ჯერ ჩამოთვლის და მხოლოდ დიალოგში თქვენი აშკარა დადასტურების შემდეგ შლის.';

  @override
  String get healthDeleteOrphansTitle => 'წავშალოთ ობოლი ფაილები?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ობოლი ფაილების წაშლა ($countString)';
  }

  @override
  String get healthDeletePermanently => 'საბოლოოდ წაშლა';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ობოლი ფაილი წაიშალა.',
      one: '1 ობოლი ფაილი წაიშალა.',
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

    return '$deletedString წაიშალა, $failedString ვერ წაიშალა.';
  }

  @override
  String get healthNoResult => 'აუდიტის შედეგი არ არის.';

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

    return '$okString OK · $warningsString გაფრთხილება · $errorsString შეცდომა. აუდიტი მხოლოდ კითხულობს და არაფერს ცვლის.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'საერთო შედეგი: $label';
  }

  @override
  String get healthRepairNote =>
      'მხოლოდ თქვენი აშკარა ქმედებით — თავად აუდიტი არაფერს ასწორებს და არაფერს შლის.';

  @override
  String get healthRepairSection => 'შეკეთების ქმედებები';

  @override
  String get healthRerunTooltip => 'აუდიტის ხელახლა გაშვება';

  @override
  String get healthRescheduleAction => 'ხელახლა დაგეგმვა';

  @override
  String get healthRescheduleFailedFallback =>
      'შეხსენებები ვერ დაიგეგმა ხელახლა. გთხოვთ, სცადოთ ხელახლა.';

  @override
  String get healthRescheduleSubtitle =>
      'ყველა შეხსენებას მიმდინარე მონაცემებიდან ხელახლა გეგმავს (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'შეხსენებები ხელახლა დაიგეგმა. შენიშვნა: შეტყობინებების დანამატის შეცდომებს შეხსენებების სინქრონიზაცია შიგნით აღრიცხავს და გამონაკლისის სახით არ გადასცემს — ამიტომ ჩუმი დანამატის შეცდომა აქ ცალკე ვერ გამოჩნდება.';

  @override
  String get healthRescheduleTitle => 'შეხსენებების ხელახლა დაგეგმვა';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'გაფრთხილება';

  @override
  String get healthTitle => 'ჯანმრთელობისა და დაცვის აუდიტი';

  @override
  String get htmlAddRow => 'სტრიქონის დამატება';

  @override
  String get htmlBack => 'უკან';

  @override
  String get htmlBlockDivider => 'გამყოფი ხაზი';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'სათაური $levelString';
  }

  @override
  String get htmlBlockList => 'სია';

  @override
  String get htmlBlockNotEditable =>
      'ეს ბლოკის სახეობა ფორმაში ინახება და აქ მხოლოდ გადაადგილება ან წაშლა შეიძლება.';

  @override
  String get htmlBlockPageBreak => 'გვერდის გაწყვეტა';

  @override
  String get htmlBlockParagraph => 'აბზაცი';

  @override
  String get htmlBlockSignature => 'ხელმოწერა';

  @override
  String get htmlBlockTable => 'ცხრილი';

  @override
  String get htmlBlocksStale =>
      'ფორმა შეიცვალა. ქვემოთ მოცემული ბლოკები ჯერ კიდევ ძველი მდგომარეობაა.';

  @override
  String get htmlBwDescription =>
      'მკაცრი შავ-თეთრი: ტექსტი წმინდა შავი, არეები თეთრი (ცხრილის სათაურები ღია ნაცრისფერი), ხაზები შავი — სუფთა ბეჭდვისა და ხელით შევსებისთვის.';

  @override
  String get htmlBwMode => 'შავ-თეთრი (ბეჭდვა)';

  @override
  String get htmlChangeKindChanged => 'შეიცვალა';

  @override
  String get htmlChangeKindNew => 'ახალი';

  @override
  String get htmlChangeKindRemoved => 'მოიშალა';

  @override
  String get htmlClose => 'დახურვა';

  @override
  String get htmlColorDescription =>
      'ფერადი წინასწარი ხედი, როგორც შაბლონის დიზაინში. შ/თ პრინტერებზე ბეჭდვისთვის შავ-თეთრი რეჟიმი ღირს.';

  @override
  String get htmlColorMode => 'ფერი';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'სვეტი $numberString';
  }

  @override
  String get htmlCompleteTitle => 'გთხოვთ, კიდევ შეავსოთ';

  @override
  String get htmlCreate => 'შექმნა';

  @override
  String get htmlDateFormatHint => 'დდ.თთ.წწწწ';

  @override
  String get htmlDeleteBlock => 'ბლოკის წაშლა';

  @override
  String get htmlDeleteRow => 'სტრიქონის წაშლა';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• ტექსტური ბლოკი $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'ეს მონახაზი ცარიელი შაბლონისგან განსხვავდება:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'ცვლილებები შაბლონთან შედარებით';

  @override
  String get htmlDirectHint =>
      'ბლოკს შეეხეთ მისი ტექსტის შესაცვლელად. სათაურები აბზაცებად გარდაიქმნება და პირიქით; ბლოკების გადაადგილება, წაშლა და ახლად ჩასმა შეიძლება.';

  @override
  String get htmlDocumentTitleLabel => 'დოკუმენტის სათაური';

  @override
  String get htmlDraftNotFound => 'ეს მონახაზი ვერ მოიძებნა.';

  @override
  String get htmlDraftSaved => 'მონახაზი შენახულია.';

  @override
  String get htmlEditListTitle => 'სიის რედაქტირება';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'სტრიქონი $numberString-ის რედაქტირება';
  }

  @override
  String get htmlEditTableTitle => 'ცხრილის რედაქტირება';

  @override
  String get htmlEditTextTitle => 'ტექსტის რედაქტირება';

  @override
  String get htmlExportAnyway => 'მაინც ექსპორტი';

  @override
  String get htmlInsertBlock => 'ბლოკის ჩასმა';

  @override
  String get htmlKindLabel => 'სახეობა';

  @override
  String get htmlLegalHint =>
      'ამ აპის ფორმულირების დახმარება — არა იურიდიული რჩევა. ვადები და ფორმალური მოთხოვნები ხელშეკრულებიდან და კანონიდან გამომდინარეობს.';

  @override
  String get htmlListHint => 'ერთი პუნქტი სტრიქონზე';

  @override
  String htmlLoadFailed(String error) {
    return 'შაბლონის ჩატვირთვა ვერ მოხდა.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDF-ის ექსპორტი (SAF)';

  @override
  String get htmlMenuPortfolio => 'სააპლიკაციო საქაღალდის აგება';

  @override
  String get htmlMenuPreview => 'PDF-ის წინასწარი ხედი';

  @override
  String get htmlMenuShare => 'PDF-ის გაზიარება';

  @override
  String get htmlMenuVault => 'PDF-ის სეიფში შენახვა';

  @override
  String get htmlModeDesign => 'დიზაინი და შ/თ';

  @override
  String get htmlModeDirect => 'პირდაპირი';

  @override
  String get htmlModeForm => 'ფორმა';

  @override
  String get htmlMoveDown => 'ქვემოთ';

  @override
  String get htmlMoveUp => 'ზემოთ';

  @override
  String get htmlNewHeading => 'ახალი სათაური';

  @override
  String get htmlNewParagraph => 'ახალი აბზაცი';

  @override
  String get htmlNoRows => 'სტრიქონები ჯერ არ არის.';

  @override
  String get htmlNoSignatureHint =>
      'შენახული ხელმოწერა არ არის — ხაზი დაიბეჭდება. ხელმოწერებს სეიფში მართავთ.';

  @override
  String htmlPackageChanged(String versions) {
    return 'ეს შაბლონი ამ მონახაზის ბოლო შენახვის შემდეგ შეიცვალა$versions. თქვენი მონახაზი უცვლელი რჩება — შაბლონის ახალი ან შეცვლილი ველები აქ შეიძლება არ ჩანდეს. შენახვა ამ შენიშვნას აღადგენს.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (მონახაზი: ვერსია $draftVersion, შაბლონი: ვერსია $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'თარიღის არჩევა';

  @override
  String get htmlPortfolioBuildTitle => 'სააპლიკაციო საქაღალდის აგება';

  @override
  String get htmlPortfolioBuilding => 'იქმნება …';

  @override
  String get htmlPortfolioCertificates => 'სერტიფიკატები სეიფიდან';

  @override
  String get htmlPortfolioCoverLetterLabel => 'სამოტივაციო წერილი (მონახაზი)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'სათაური ფურცელი (მონახაზი)';

  @override
  String get htmlPortfolioCreate => 'საქაღალდის შექმნა';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'საქაღალდე სეიფშია ($pagesString გვერდი):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'სააპლიკაციო საქაღალდე შეიქმნა';

  @override
  String get htmlPortfolioImage => 'სურათი';

  @override
  String get htmlPortfolioIntro =>
      'რიგი: სათაური ფურცელი, სამოტივაციო წერილი, ეს რეზიუმე, შემდეგ სერტიფიკატები. სერტიფიკატები PDF გვერდებად (ტექსტი შენარჩუნებულია) ან სურათის გვერდებად მიიღება — სხვა ფორმატები (მაგ. DOCX) ვერ ჩაისმება და ასარჩევად არ არის.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'არჩევანის ჩატვირთვა ვერ მოხდა.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'სეიფში PDF ან სურათის დოკუმენტები არ არის.';

  @override
  String get htmlPortfolioNone => '— არცერთი —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString გვერდი',
      one: '• $label — 1 გვერდი',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nარ მიღებულა:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'შაბლონი „$id“ აკლია.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'სააპლიკაციო საქაღალდე — $title';
  }

  @override
  String get htmlRegenerate => 'ხელახლა გენერირება';

  @override
  String get htmlRow => 'სტრიქონი';

  @override
  String get htmlSaveDraftTooltip => 'მონახაზის შენახვა';

  @override
  String get htmlSignatureHint =>
      'აირჩიეთ შენახული ხელმოწერა ან დაბეჭდეთ ხაზი.';

  @override
  String get htmlSignatureLineOption => 'ხაზი (ხელმოწერის სურათის გარეშე)';

  @override
  String get htmlStayHere => 'აქ დარჩენა';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'სათაური: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'შაბლონი ვერ მოიძებნა.';

  @override
  String get htmlTemplateTitle => 'შაბლონი';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'შაბლონი „$id“ აღარ არის ხელმისაწვდომი.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'შენიშვნები შაბლონზე: $warnings';
  }

  @override
  String get htmlTextLabel => 'ტექსტი';

  @override
  String get htmlUnderstood => 'გასაგებია';

  @override
  String get htmlVaultSavedText =>
      'PDF ახლა სეიფშია და იქ PDF ინსტრუმენტებით შეიძლება დამუშავდეს (გაერთიანება, ხელმოწერა, გვერდების მართვა, დაფარვა).';

  @override
  String get htmlVaultSavedTitle => 'სეიფში შენახულია';

  @override
  String get htmlViewInVault => 'სეიფში ნახვა';

  @override
  String get imageApplyCrop => 'მოჭრის გამოყენება';

  @override
  String get imageClearStrokes => 'შტრიხების გასუფთავება';

  @override
  String get imageCrop => 'მოჭრა';

  @override
  String get imageDoneSave => 'მზადაა — შენახვა';

  @override
  String get imageDragHint => 'არე თითით ან მაუსით დახაზეთ.';

  @override
  String get imageDraw => 'ხატვა';

  @override
  String get imageDrawHint => 'სურათზე თითით ან მაუსით დახატეთ (წითლად).';

  @override
  String get imageEditTitle => 'სურათის რედაქტირება';

  @override
  String get imageLoadFailed => 'სურათი ვერ ჩაიტვირთა';

  @override
  String get imageNoChanges => 'ცვლილებები არ არის.';

  @override
  String get imageReplace => 'ჩანაცვლება';

  @override
  String get imageReplaced => 'სურათი ჩანაცვლებულია.';

  @override
  String get imageRotate => 'შეტრიალება';

  @override
  String get imageSaveAsNew => 'ახალ ფაილად შენახვა';

  @override
  String get imageSaveBody =>
      'ახალ ფაილად შენახვა სეიფში ახალ დოკუმენტს ქმნის და ორიგინალი უცვლელი რჩება. ჩანაცვლება ორიგინალს შეუქცევადად გადააწერს.';

  @override
  String get imageSaveTitle => 'რედაქტირებული სურათის შენახვა';

  @override
  String get imageSavedAsNew => 'ახალ დოკუმენტად შენახულია.';

  @override
  String get imageSaving => 'ინახება …';

  @override
  String get imageStrokeLabel => 'შტრიხი:';

  @override
  String get imageStrokeMedium => 'საშუალო';

  @override
  String get imageStrokeThick => 'სქელი';

  @override
  String get imageStrokeThin => 'თხელი';

  @override
  String imageTitleEdited(String title) {
    return '$title (რედაქტირებული)';
  }

  @override
  String get inventoryCsvExported => 'CSV ექსპორტირებულია.';

  @override
  String get inventoryCsvTooltip => 'CSV-ად ექსპორტი';

  @override
  String get inventoryExportCancelled => 'ექსპორტი გაუქმდა.';

  @override
  String get inventoryHtmlTooltip =>
      'HTML შაბლონად გახსნა (ინვენტარი და საკონტროლო სია, შ/თ ბეჭდვა)';

  @override
  String inventoryIntro(String title) {
    return '„$title“-ს ინვენტარი სავარაუდო ღირებულებებით — საყოფაცხოვრებო ან გადასვლის დაზღვევისთვის. ღირებულებები თქვენი შეფასებებია, არა შეფასება.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ნივთი',
      one: '1 ნივთი',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'იტვირთება …';

  @override
  String get inventoryNoBoxes => 'ყუთები არ არის.';

  @override
  String get inventoryOverview => 'მიმოხილვა';

  @override
  String get inventoryPdfPreview => 'PDF-ის წინასწარი ხედი';

  @override
  String inventoryTemplateTitle(String title) {
    return 'ინვენტარი და საკონტროლო სია – $title';
  }

  @override
  String get inventoryTitle => 'დაზღვევის ინვენტარი';

  @override
  String get keysAdd => 'გასაღები';

  @override
  String get keysAddTitle => 'გასაღების დამატება';

  @override
  String get keysAllHandedOver =>
      'ყველა გასაღები გადაცემულად არის მონიშნული — მიწოდებისთვის არცერთი არ აკლია.';

  @override
  String keysDeleteMessage(String type) {
    return 'ჩანაწერი „$type“ წაიშლება.';
  }

  @override
  String get keysDeleteTitle => 'წავშალოთ გასაღების ჩანაწერი?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'გასაღების შემდგომი მიწოდება – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'დაკარგული (გადაუცემელი) გასაღებების დაფიქსირება შემდგომ მიწოდებად (HTML შაბლონი, PDF)';

  @override
  String get keysDeliveryTitle => 'შემდგომი მიწოდების დაფიქსირება';

  @override
  String get keysEmpty => 'გასაღებები ჯერ არ აღრიცხულა.';

  @override
  String get keysHandedOver => 'გადაცემულია';

  @override
  String get keysHandedOverLabel => 'გადაცემულია';

  @override
  String get keysLabelLabel => 'წარწერა';

  @override
  String get keysNoLabel => 'წარწერის გარეშე';

  @override
  String get keysNotHandedOver => 'არ არის გადაცემული';

  @override
  String get keysQuantityLabel => 'რაოდენობა';

  @override
  String keysReceiptDocTitle(String address) {
    return 'გასაღების ქვითარი – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'წინასწარ შევსებული ქვითარი გადაცემული გასაღებებისთვის (HTML შაბლონი, PDF)';

  @override
  String get keysReceiptTitle => 'გასაღების ქვითრის შექმნა';

  @override
  String get keysTitle => 'გასაღებების სია';

  @override
  String get keysTypeLabel => 'გასაღების სახეობა';

  @override
  String get labelsDecreaseStartTooltip => 'საწყისი პოზიციის შემცირება';

  @override
  String get labelsIncreaseStartTooltip => 'საწყისი პოზიციის გაზრდა';

  @override
  String get labelsLayoutCompact => 'კომპაქტური (3 × 7)';

  @override
  String get labelsLayoutLabel => 'განლაგება:';

  @override
  String get labelsLayoutLarge => 'დიდი (2 × 4)';

  @override
  String get labelsLayoutList => 'სია A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'პირველი ფურცლის დასაწყისში $countString ეტიკეტი თავისუფალი რჩება.',
      one: 'პირველი ფურცლის დასაწყისში 1 ეტიკეტი თავისუფალი რჩება.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'ნარჩენი ფურცელი: ბეჭდვა იწყება ეტიკეტიდან';

  @override
  String get labelsListLayoutNote =>
      'სიის განლაგებაში ეტიკეტების ფიქსირებული ადგილები არ არის — საწყისი პოზიცია იქ არ გამოიყენება.';

  @override
  String get labelsNewSheetNote =>
      'ახალი ფურცელი: ბეჭდვა პირველი ეტიკეტიდან იწყება.';

  @override
  String get labelsNoneUnprinted =>
      'დაუბეჭდავი ეტიკეტები არ არის. ყველა ეტიკეტის ხელახლა დასაბეჭდად გადამრთველი გამორთეთ.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString / $totalString ყუთი ფურცელზე';
  }

  @override
  String get labelsOnlyUnprinted => 'მხოლოდ ჯერ დაუბეჭდავი ეტიკეტები';

  @override
  String get labelsShareButton => 'გაზიარება';

  @override
  String get labelsShareSubject => 'QR ეტიკეტები';

  @override
  String get labelsSheetSaved => 'ეტიკეტების ფურცელი შენახულია.';

  @override
  String get labelsSheetShared => 'ეტიკეტების ფურცელი გაზიარდა.';

  @override
  String get labelsTitle => 'QR ეტიკეტების ფურცელი';

  @override
  String get landlordAddressLabel => 'ბინის მისამართი *';

  @override
  String landlordDocTitle(String address) {
    return 'საცხოვრებლის დადასტურება გამქირავებლისგან $address';
  }

  @override
  String get landlordFillAll =>
      'გთხოვთ, შეავსოთ ყველა მონაცემი — წინასწარი ხედი შემდეგ აქ გამოჩნდება.';

  @override
  String get landlordLandlordLabel => 'საცხოვრებლის გამცემი / გამქირავებელი *';

  @override
  String get landlordMoveInDateLabel => 'შესახლების თარიღი';

  @override
  String get landlordSaveToVault => 'სეიფში შენახვა';

  @override
  String get landlordSavedToVault => 'PDF სეიფში შენახულია.';

  @override
  String get landlordSaving => 'ინახება …';

  @override
  String get landlordTenantLabel => 'შესახლებული პირი (მოიჯარე) *';

  @override
  String get ledgerAdd => 'ჩანაწერი';

  @override
  String get ledgerAmountLabel => 'თანხა';

  @override
  String get ledgerBalance => 'ბალანსი';

  @override
  String get ledgerDateLabel => 'თარიღი';

  @override
  String ledgerDeleteMessage(String title) {
    return 'ჩანაწერი „$title“ წაიშლება.';
  }

  @override
  String get ledgerDeleteTitle => 'წავშალოთ ჩანაწერი?';

  @override
  String get ledgerDeposit => 'დეპოზიტი';

  @override
  String get ledgerEmpty =>
      'ჩანაწერები არ არის. დეპოზიტი და ქირის გადახდები აქ დააფიქსირეთ — ისინი მიღება-ჩაბარების ოქმში ჩანს.';

  @override
  String get ledgerEntryTitle => 'აღრიცხვის ჩანაწერი';

  @override
  String get ledgerExpense => 'ხარჯი';

  @override
  String get ledgerIncoming => 'შემოსავალი';

  @override
  String get ledgerInvalidAmount => 'გთხოვთ, შეიყვანოთ სწორი თანხა.';

  @override
  String get ledgerLocalNote =>
      'წმინდა ადგილობრივი სალაროს წიგნი დეპოზიტისა და ქირისთვის. გადახდა არ ხდება და IBAN არ არის საჭირო.';

  @override
  String get ledgerNoteLabel => 'შენიშვნა';

  @override
  String get ledgerRent => 'ქირა';

  @override
  String get ledgerTitleLabel => 'დასახელება *';

  @override
  String get legalBackupText =>
      'სარეზერვო ასლები დაშიფრულია AES-256-GCM-ით; გასაღები თქვენი პაროლიდან PBKDF2-ით (210 000 იტერაცია) მიიღება. პაროლის აღდგენა არ არსებობს: დაკარგული პაროლი = დაკარგული სარეზერვო ასლი.';

  @override
  String get legalBackupTitle => 'სარეზერვო ასლი და პაროლი';

  @override
  String get legalDeadlinesText =>
      'ყველა ვადა (მაგ. მოქალაქეთა ოფისში მისამართის რეგისტრაცია, შეწყვეტის ვადები, ფოსტის გადამისამართების განაცხადი) არასავალდებულო საორიენტაციო მნიშვნელობებია. კანონიერი ვადები შეიძლება განსხვავდებოდეს ადგილის, ხელშეკრულებისა და კონკრეტული შემთხვევის მიხედვით — შეამოწმეთ ადგილობრივად და ხელშეკრულებაში. აპი იურიდიულ რჩევას არ იძლევა.';

  @override
  String get legalDeadlinesTitle =>
      'ვადები საკონტროლო სიაში, დოკუმენტებსა და გამოწერებში';

  @override
  String get legalDepositRentText =>
      'დეპოზიტისა და ქირის აღრიცხვა წმინდა პირადი, ადგილობრივი ჩანაწერია. აპის საშუალებით გადახდა არ ხდება, IBAN არ არის საჭირო და გადახდის სერვისი არ არის ჩართული.';

  @override
  String get legalDepositRentTitle => 'დეპოზიტი და ქირა';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nმოკლე ვერსია (ყველა ოქმის PDF-ზე): $shortText';
  }

  @override
  String get legalHandoverTitle => 'მიღება-ჩაბარების ოქმი და ხელმოწერები';

  @override
  String get legalHashChainText =>
      'ყველა ხელმოწერილი ოქმი შეიცავს SHA-256 ჰეშ-ჯაჭვს. ის აღრიცხულ მონაცემებში შემდგომ ცვლილებებს ხილულს ხდის (შემოწმება აპში შესაძლებელია). ის ცვლილებებს არ უშლის ხელს და სანოტარო ან ოფიციალურ პროცედურებს არ ცვლის.';

  @override
  String get legalHashChainTitle => 'ჰეშ-ჯაჭვი';

  @override
  String get legalInventoryText =>
      'ინვენტარში აღრიცხული მნიშვნელობები მომხმარებლის შეფასებებია. ისინი არც შეფასებაა და არც მზღვეველის დაპირება.';

  @override
  String get legalInventoryTitle => 'დაზღვევის ინვენტარი და შეფასებები';

  @override
  String get legalPrivacyText =>
      'UmzugTresor არ აგროვებს მონაცემებს, არ მართავს სერვერებს, არ აერთიანებს მესამე მხარის SDK-ებს და არ აქვს ინტერნეტის ან ქსელის სტატუსის ნებართვა. ყველა მონაცემი მოწყობილობაზე რჩება. ექსპორტი მხოლოდ მაშინ ხდება, როცა მათ სისტემური დიალოგით აქტიურად ინახავთ ან აზიარებთ. კონფიდენციალურობის სრული პოლიტიკა პროექტშია docs/privacy-policy.html-ში.';

  @override
  String get legalPrivacyTitle => 'კონფიდენციალურობა';

  @override
  String get legalRedactionText =>
      'დაფარვა რასტრულად მუშაობს: გვერდი სურათად გარდაიქმნება, არჩეული ადგილები პიქსელებად შავდება და შედეგი ახალი PDF-ია ტექსტური ფენის გარეშე. დაფარული შინაარსი შედეგში არ არის. ორიგინალი მოწყობილობაზე უცვლელი რჩება — გადაცემამდე ყოველთვის შეამოწმეთ შედეგი და ორიგინალი შემთხვევით არასდროს გადასცეთ.';

  @override
  String get legalRedactionTitle => 'PDF-ის დაფარვა';

  @override
  String get legalRemindersText =>
      'შეხსენებები ადგილობრივად არაზუსტი მაღვიძარებით იგეგმება (დაახლ. 09:00 საათზე). მოწყობილობის მწარმოებლისა და ბატარეის ოპტიმიზაციის მიხედვით ისინი შეიძლება დაგვიანდეს. კრიტიკული ვადებისთვის დამატებით საკუთარი მაღვიძარა დააყენეთ.';

  @override
  String get legalRemindersTitle => 'შეხსენებები';

  @override
  String get legalTitle => 'იურიდიული და შენიშვნები';

  @override
  String get metersAdd => 'მრიცხველი';

  @override
  String get metersAddTitle => 'მრიცხველის ჩვენების დამატება';

  @override
  String get metersCheckTitle => 'მრიცხველის ჩვენების შემოწმება';

  @override
  String get metersConfirmValue => 'მნიშვნელობა სწორია — შენახვა';

  @override
  String get metersCourseEmpty =>
      'ამ ბინის გადაცემებში მრიცხველების ჩვენებები ჯერ არ არის.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'მინ $min · მაქს $max $unit';
  }

  @override
  String get metersCourseStartValue => 'საწყისი მნიშვნელობა';

  @override
  String get metersCourseTitle => 'მრიცხველების ისტორია';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'სულ $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'ახალი ჩვენება *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'ახალი ჩვენება ($current) ძველ ჩვენებაზე ($previous) ნაკლებია. ეს უჩვეულოა და შეიძლება წაკითხვის ან შეყვანის შეცდომაზე მიუთითებდეს.\n\nშეინახეთ მხოლოდ მაშინ, თუ მნიშვნელობა ნამდვილად სწორია (მაგ. მრიცხველის შეცვლა). დადასტურებული გაფრთხილება ოქმში ჩანს.';
  }

  @override
  String metersDeleteMessage(String type) {
    return '$type-ს მრიცხველის ჩვენება წაიშლება.';
  }

  @override
  String get metersDeleteTitle => 'წავშალოთ მრიცხველის ჩვენება?';

  @override
  String get metersEditTitle => 'მრიცხველის ჩვენების რედაქტირება';

  @override
  String get metersEmpty => 'მრიცხველების ჩვენებები ჯერ არ აღრიცხულა.';

  @override
  String get metersInvalidReading =>
      'გთხოვთ, შეიყვანოთ სწორი ახალი მრიცხველის ჩვენება.';

  @override
  String get metersNoPhoto => 'ფოტო არ არის';

  @override
  String get metersNumberLabel => 'მრიცხველის ნომერი';

  @override
  String metersNumberSuffix(String number) {
    return '№ $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'ძველი: $old · ახალი: $current $unit';
  }

  @override
  String get metersPhotoButton => 'ფოტო';

  @override
  String get metersPhotoPresent => 'ფოტო არსებობს';

  @override
  String get metersPreviousLabel => 'ძველი ჩვენება (არჩევითი)';

  @override
  String get metersTitle => 'მრიცხველების ჩვენებები';

  @override
  String get metersTypeElectricity => 'ელექტროენერგია';

  @override
  String get metersTypeGas => 'გაზი';

  @override
  String get metersTypeHeating => 'გათბობა';

  @override
  String get metersTypeLabel => 'მრიცხველის სახეობა';

  @override
  String get metersTypeOther => 'სხვა';

  @override
  String get metersTypeWaterCold => 'ცივი წყალი';

  @override
  String get metersTypeWaterWarm => 'ცხელი წყალი';

  @override
  String get metersUnitLabel => 'ერთეული';

  @override
  String get metersWarningLine => '⚠ გაფრთხილება დადასტურდა';

  @override
  String get moneyEnterAmount => 'გთხოვთ, შეიყვანოთ თანხა';

  @override
  String get moneyInvalidAmount => 'თანხა არასწორია (მაგ. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'თანხა უარყოფითი არ უნდა იყოს';

  @override
  String get moreAboutText =>
      'პირველ რიგში ოფლაინ · ანგარიშის გარეშე · რეკლამის გარეშე · თვალთვალის გარეშე. ყველა მონაცემი ამ მოწყობილობაზე რჩება; ინტერნეტს აპი მხოლოდ განახლების შესამოწმებლად იყენებს.';

  @override
  String get moreBackupSubtitle =>
      'დაშიფრული .utvault სარეზერვო ასლის შექმნა ან აღდგენა';

  @override
  String get moreLegalSubtitle =>
      'პასუხისმგებლობის შენიშვნები, ვადები, კონფიდენციალურობა';

  @override
  String get moreSearchSubtitle => 'ყველა მოდულის ძიება (ადგილობრივად, FTS5)';

  @override
  String get moreSettingsSubtitle => 'დიზაინი, შეხსენებები, ფოტოების იმპორტი';

  @override
  String get moreStorageSubtitle =>
      'მეხსიერების გამოყენებისა და ფაილების შემოწმების ნახვა';

  @override
  String get moreTemplatesSubtitle =>
      'რეზიუმე, შეწყვეტები, ინვოისი და სხვა — აირჩიეთ დიზაინი, შეავსეთ, შეინახეთ PDF-ად';

  @override
  String get moreTemplatesTitle => 'შაბლონები და რეზიუმე';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nთანხა: $amount';
  }

  @override
  String get moveCaseChangeButton => 'შეცვლა';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'საქმე „$title“ თავისი ფოტო ჩანაწერებით საბოლოოდ წაიშლება.';
  }

  @override
  String get moveCaseDeleteTitle => 'წავშალოთ საქმე?';

  @override
  String get moveCaseDeleteTooltip => 'საქმის წაშლა';

  @override
  String get moveCaseFallbackTitle => 'საქმე';

  @override
  String get moveCaseLinkReceiptHint =>
      'არჩევითი: ინვოისის/შესყიდვის ქვითრის მიბმა';

  @override
  String get moveCaseNoLink => 'კავშირი არ არის';

  @override
  String get moveCaseNoReceiptLinked => 'ქვითარი მიბმული არ არის';

  @override
  String get moveCaseNotFound => 'საქმე ვერ მოიძებნა.';

  @override
  String get moveCasePhotoImportFailed => 'ფოტოს იმპორტი ვერ მოხდა';

  @override
  String get moveCasePhotoRemoveTooltip => 'ფოტოს მოშორება';

  @override
  String get moveCasePhotosLoadFailed => 'ფოტოები ვერ ჩაიტვირთა';

  @override
  String get moveCasePickReceiptTitle => 'ქვითრის არჩევა';

  @override
  String get moveCaseSectionPhotos => 'ფოტოები';

  @override
  String get moveCaseSectionReceipt => 'შესყიდვის ქვითარი სეიფიდან';

  @override
  String get moveCaseStatusClosed => 'დახურულია';

  @override
  String get moveCaseStatusInProgress => 'მუშავდება';

  @override
  String get moveCaseStatusOpen => 'ღიაა';

  @override
  String get moveCaseStatusResolved => 'გადაწყვეტილია';

  @override
  String get moveCaseTypeDamage => 'დაზიანება';

  @override
  String get moveCaseTypeReturn => 'დაბრუნება';

  @override
  String get moveCaseVaultError => 'სეიფი ვერ ჩაიტვირთა.';

  @override
  String get moveCaseVaultLoading => 'სეიფი იტვირთება …';

  @override
  String get moveCasesAddLabel => 'საქმე';

  @override
  String get moveCasesCreate => 'შექმნა';

  @override
  String get moveCasesCreateTitle => 'საქმის შექმნა';

  @override
  String get moveCasesEmpty =>
      'საქმეები ჯერ არ არის. დაბრუნებები და დაზიანებები აქ დააფიქსირეთ — ფოტოებით და სეიფიდან შესყიდვის ქვითრით.';

  @override
  String get moveCasesFieldAmount => 'თანხა (არჩევითი)';

  @override
  String get moveCasesFieldDescription => 'აღწერა';

  @override
  String get moveCasesFieldTitle => 'სათაური *';

  @override
  String get moveCasesTitle => 'დაბრუნებები და დაზიანებები';

  @override
  String get moveDetailBoxesSubtitle =>
      'ყუთების შექმნა, ნივთების აღრიცხვა, სტატუსის მართვა';

  @override
  String get moveDetailBoxesTitle => 'ყუთები';

  @override
  String get moveDetailCasesSubtitle =>
      'საქმეები ფოტოებით, სტატუსით და სეიფიდან შესყიდვის ქვითრით';

  @override
  String get moveDetailChecklistSubtitle =>
      'გერმანული გადასვლის საკონტროლო სია ვადებით გადასვლის დღესთან მიმართებაში';

  @override
  String get moveDetailCostsSubtitle =>
      'გადასვლის ხარჯები ბიუჯეტის პროგრესის ზოლითა და ქვითრებით';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'გადასვლა „$title“ ყველა ყუთით, ნივთით, საკონტროლო სიის პუნქტითა და ხარჯით საბოლოოდ წაიშლება.';
  }

  @override
  String get moveDetailDeleteTitle => 'წავშალოთ გადასვლა?';

  @override
  String get moveDetailFindSubtitle =>
      'ნივთის ძიება — მდებარეობა, დანიშნულების ოთახი და სტატუსი ერთი შეხედვით';

  @override
  String get moveDetailFindTitle => 'სად არის …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'საიდან: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'ინვენტარის ექსპორტი სავარაუდო ღირებულებებით PDF-ად';

  @override
  String get moveDetailLabelsSubtitle => 'A4 ფურცელი საჭრელი ნიშნებით PDF-ად';

  @override
  String get moveDetailMovingDayOpen => 'გადასვლის დღე ღიაა';

  @override
  String get moveDetailScanSubtitle =>
      'ეტიკეტის სკანირება — ყუთი პირდაპირ იხსნება (ოფლაინ)';

  @override
  String get moveDetailTitle => 'გადასვლა';

  @override
  String moveFindBoxStatus(String status) {
    return ' · ყუთი $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nდემონტაჟი: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · კარის სიგანე $widthString სმ';
  }

  @override
  String get moveFindEmptyPrompt =>
      'შეიყვანეთ საძიებო სიტყვა — ძიება ხდება ყუთებში, ნივთებსა და მათ შენიშვნებში (კარის სიგანის, კიბის უჯრედისა და დემონტაჟის ჩათვლით). ყველაფერი ოფლაინში.';

  @override
  String get moveFindFieldLabel => 'ნივთის, ოთახის ან შენიშვნის ძიება';

  @override
  String get moveFindHintExample => 'მაგ. ბურღი, სამზარეულო, კიბის უჯრედი';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'მდებარეობა: ';

  @override
  String get moveFindNoRoom => 'დანიშნულების ოთახი არ არის';

  @override
  String moveFindNotFound(String query) {
    return '„$query“-სთვის არაფერი მოიძებნა.';
  }

  @override
  String moveFindRoom(String room) {
    return 'დანიშნულების ოთახი $room';
  }

  @override
  String get moveFindSearchFailed => 'ძიება ვერ შესრულდა.';

  @override
  String moveFindStairs(String note) {
    return '\nკიბის უჯრედი/მისასვლელი: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'სტატუსი: $status';
  }

  @override
  String get moveFindTitle => 'სად არის …?';

  @override
  String get moveFormBudgetLabel => 'ბიუჯეტი (არჩევითი)';

  @override
  String get moveFormChecklistNote =>
      'შექმნისას გერმანული გადასვლის საკონტროლო სია გადასვლის დღესთან მიმართებითი ვადებით ავტომატურად იქმნება.';

  @override
  String get moveFormEditTitle => 'გადასვლის რედაქტირება';

  @override
  String get moveFormInvalidAmount => 'თანხა არასწორია';

  @override
  String get moveFormMovingDayLabel => 'გადასვლის დღე';

  @override
  String get moveFormMovingDayUnset =>
      'ჯერ არ არის დაყენებული (საკონტროლო სიის ვადებს ის სჭირდება)';

  @override
  String get moveFormNewAddress => 'ახალი მისამართი';

  @override
  String get moveFormNewTitle => 'ახალი გადასვლა';

  @override
  String get moveFormOldAddress => 'ძველი მისამართი';

  @override
  String get moveFormSaving => 'ინახება …';

  @override
  String get moveFormTitleLabel => 'სათაური *';

  @override
  String get moveFormTitleRequired => 'გთხოვთ, შეიყვანოთ სათაური';

  @override
  String get moveListAddLabel => 'გადასვლა';

  @override
  String get moveListEmpty =>
      'გადასვლა ჯერ არ არის.\nშექმენით გადასვლა — გერმანული გადასვლის საკონტროლო სია ვადებით ავტომატურად შეიქმნება.';

  @override
  String get moveListTitle => 'გადასვლები';

  @override
  String moveListToAddress(String address) {
    return 'საით: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'გადასვლის დღე: $date';
  }

  @override
  String get moveMovingDayOpen => 'გადასვლის დღე ჯერ ღიაა';

  @override
  String get moveNotFound => 'გადასვლა ვერ მოიძებნა.';

  @override
  String get moveSectionStatus => 'სტატუსი';

  @override
  String get moveStatusActive => 'აქტიურია';

  @override
  String get moveStatusArchived => 'არქივირებულია';

  @override
  String get moveStatusDone => 'დასრულებულია';

  @override
  String get moveStatusPlanning => 'იგეგმება';

  @override
  String get navHandover => 'გადაცემა';

  @override
  String get navMore => 'მეტი';

  @override
  String get navMove => 'გადასვლა';

  @override
  String get navStart => 'მთავარი';

  @override
  String get navVault => 'სეიფი';

  @override
  String get notifyChannelDescription =>
      'შეხსენებები შეწყვეტისა და ვადის გასვლის შესახებ (ადგილობრივად, სერვერის გარეშე).';

  @override
  String get notifyChannelName => 'ვადების შეხსენებები';

  @override
  String notifyDeadlineTitle(String title) {
    return 'ვადა: $title';
  }

  @override
  String get notifyDepositBody =>
      'დეპოზიტის დაბრუნებისთვის თავად დაყენებული ვადა დადგა — შეამოწმეთ მდგომარეობა.';

  @override
  String get notifyDepositTitle => 'დეპოზიტი: დაბრუნება ვადაშია';

  @override
  String get notifyExpiryBody =>
      'ხელშეკრულება/დოკუმენტი მალე იწურება — ახლა შეამოწმეთ.';

  @override
  String get notifyGuaranteeBody =>
      'თქვენ მიერ შეყვანილი გარანტიის დასრულება ახლოვდება — საკუთარი ჩანაწერი, არა იურიდიული რჩევა.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'გარანტია (საკუთარი ჩანაწერი) მთავრდება: $title';
  }

  @override
  String get notifyNoticeBody =>
      'შეწყვეტის ბოლო დღე ახლოვდება — ახლა შეამოწმეთ.';

  @override
  String notifyNoticeTitle(String title) {
    return 'შეწყვეტა არაუგვიანეს: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'დამატებითი ხარჯების ანგარიშსწორებისთვის თავად დაყენებული ვადა დადგა — შეამოწმეთ მდგომარეობა.';

  @override
  String get notifyUtilitiesTitle => 'დამატებითი ხარჯების ანგარიშსწორება: ვადა';

  @override
  String get notifyWarrantyBody =>
      'შეყვანილი გარანტია მალე მთავრდება — ახლა შეამოწმეთ.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'გარანტია იწურება: $title';
  }

  @override
  String get offlineNote =>
      'ყველაფერი თქვენს მოწყობილობაზე რჩება — ინტერნეტი მხოლოდ განახლების შესამოწმებლად, ანგარიშის გარეშე, რეკლამის გარეშე.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString დღე',
      one: '1 დღე',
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
      other: '$valueString თვე',
      one: '1 თვე',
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
      other: '$valueString კვირა',
      one: '1 კვირა',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'შემდეგი';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor-ს ანგარიში და ღრუბელი არ სჭირდება. ყველა ფუნქცია ამ მოწყობილობაზე მუშაობს და ყველა მონაცემი აქ რჩება. ინტერნეტს აპი მხოლოდ განახლების შესამოწმებლად იყენებს — პატარა ვერსიის ფაილი, ისე რომ მონაცემები თქვენს მოწყობილობას არ ტოვებს.';

  @override
  String get onboardingPage1Title => 'პირველ რიგში ოფლაინ';

  @override
  String get onboardingPage2Text =>
      'მიღება-ჩაბარების ოქმები ჰეშ-ჯაჭვითა და ხელმოწერებით, ყუთები QR ეტიკეტებითა და სკანერით, საკონტროლო სია ვადებით — პლუს სეიფი დოკუმენტებისთვის, გამოწერებისთვის და საგანგებო ბარათისთვის.';

  @override
  String get onboardingPage2Title => 'გადაცემა, გადასვლა, სეიფი';

  @override
  String get onboardingPage3Text =>
      'რადგან არაფერი ღრუბელში არ ინახება, მონაცემებს თავად იცავთ: დაშიფრული .utvault ფაილით თქვენი პაროლით. დაკარგული პაროლი = დაკარგული სარეზერვო ასლი. სარეზერვო ასლი რეგულარულად შექმენით „მეტი → სარეზერვო ასლი“-ში.';

  @override
  String get onboardingPage3Title => 'სარეზერვო ასლი თქვენი საქმეა';

  @override
  String get onboardingSkip => 'გამოტოვება';

  @override
  String get onboardingStart => 'დაწყება';

  @override
  String get onboardingWelcome => 'კეთილი იყოს თქვენი მობრძანება';

  @override
  String get pdfApply => 'გამოყენება';

  @override
  String get pdfBackgroundLabel => 'ფონი:';

  @override
  String get pdfBold => 'მსხვილი';

  @override
  String get pdfColorBlack => 'შავი';

  @override
  String get pdfColorBlue => 'ლურჯი';

  @override
  String get pdfColorChoose => 'ფერის არჩევა';

  @override
  String get pdfColorFieldLabel => 'ფერი';

  @override
  String get pdfColorGreen => 'მწვანე';

  @override
  String get pdfColorGrey => 'ნაცრისფერი';

  @override
  String get pdfColorLabel => 'ფერი:';

  @override
  String get pdfColorPicker => 'ფერის ამრჩევი';

  @override
  String get pdfColorRed => 'წითელი';

  @override
  String get pdfColorSampled => 'ფერი გვერდიდან აიღება.';

  @override
  String get pdfColorWhite => 'თეთრი';

  @override
  String get pdfColorYellow => 'ყვითელი';

  @override
  String get pdfContinueToPlacement => 'განთავსებაზე გაგრძელება';

  @override
  String get pdfCoverApplied =>
      'არე დაფარულია (ახალი სამუშაო ფაილი). ახლა ამ ადგილას ტექსტის ან სურათის განთავსება ან შედეგის ექსპორტი შეიძლება.';

  @override
  String get pdfCoverArea => 'არის დაფარვა';

  @override
  String get pdfCoverFailed => 'დაფარვა ვერ მოხდა';

  @override
  String get pdfCoverImageHere => 'სურათის აქ განთავსება';

  @override
  String get pdfCoverInfoBody =>
      'მართკუთხედი ფერადად იფარება. მის ქვეშ არსებული შინაარსი ფაილში რჩება და კოპირებადია — საბოლოოდ მოსაშორებლად გთხოვთ გამოიყენოთ „ნამდვილი დაფარვა“.';

  @override
  String get pdfCoverInfoTitle => 'მხოლოდ ვიზუალურად დაფარვა';

  @override
  String get pdfCoverPhotoHint =>
      'შენიშვნა: ფოტოებზე ან ნიმუშებზე დაფარვა შეიძლება ხილული იყოს. ასეთი ადგილებისთვის „დაფარვა“ უფრო სუფთა არჩევანია.';

  @override
  String get pdfCoverPlaceTextTitle => 'ტექსტის ამ ადგილას განთავსება';

  @override
  String get pdfCoverTextHere => 'ტექსტის აქ განთავსება';

  @override
  String get pdfDragAreaHint => 'არე თითით ან მაუსით დახაზეთ:';

  @override
  String get pdfDuplicate => 'დუბლირება';

  @override
  String get pdfEditAddTextBlock => 'ტექსტური ბლოკის დამატება';

  @override
  String get pdfEditAllHidden => 'ყველა ელემენტი დამალულია.';

  @override
  String get pdfEditApplyElements => 'ელემენტების გვერდზე ჩაწერა';

  @override
  String get pdfEditApplyFailed => 'გამოყენება ვერ მოხდა';

  @override
  String get pdfEditElementsHeading => 'ელემენტები (ხატვის რიგი):';

  @override
  String get pdfEditElementsMode => 'ელემენტები';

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
      other: '$countString ელემენტი',
      one: '1 ელემენტი',
    );
    return '$_temp0 გვერდზე $pageString ჩაიწერა (ახალი ფაილი).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'შრიფტი მაქსიმალურად მსგავსად აღიქმება. ორიგინალური შრიფტი ფაილში მხოლოდ ნაწილობრივ არის და ზუსტად ვერ გამოიყენება.';

  @override
  String get pdfEditInfoBody =>
      '„სტრიქონის რედაქტირება“: ტექსტურ სტრიქონს შეეხეთ და ვიზუალურად ჩაანაცვლეთ — ორიგინალური ტექსტი ფაილში რჩება და მისი პოვნა და კოპირება კვლავ შეიძლება; საბოლოო მოშორება მხოლოდ „დაფარვით“ ხდება. „ელემენტები“: გვერდზე ახალი ტექსტის, სურათებისა და ხელმოწერების განთავსება. ხელმოწერა სურათად ჩაისმება — არა ციფრული (კრიპტოგრაფიული) ხელმოწერა.';

  @override
  String get pdfEditInfoTitle => 'ორი გზა ერთ გვერდზე';

  @override
  String get pdfEditLineMode => 'სტრიქონის რედაქტირება';

  @override
  String get pdfEditLineReplaced =>
      'სტრიქონი ჩანაცვლებულია (ახალი ფაილი). ორიგინალური ტექსტი ფაილში რჩება და კოპირებადია.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ტექსტური სტრიქონი ამოიცნო — სტრიქონს შეეხეთ.',
      one: '1 ტექსტური სტრიქონი ამოიცნო — სტრიქონს შეეხეთ.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'უფრო გრძელი შემცვლელი ტექსტი ავტომატურად არ გადადის, როგორც Word-ში. ჩანაცვლების შემდეგ შეამოწმეთ, ყველაფერი გვერდზე ეტევა თუ არა.';

  @override
  String get pdfEditNewLineText => 'ახალი სტრიქონის ტექსტი';

  @override
  String get pdfEditNoLineHere => 'ამ ადგილას ტექსტური სტრიქონი არ არის.';

  @override
  String get pdfEditNoTextLayer =>
      'ამ გვერდს ტექსტური ფენა არ აქვს (სკანირება) — სტრიქონების რედაქტირება შეუძლებელია, ელემენტები კი შეიძლება.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'ორიგინალი: $fontName → ხელახლა დახატულია როგორც $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'გვერდი ვერ ჩაიტვირთა';

  @override
  String get pdfEditReplaceAction => 'ჩანაცვლება';

  @override
  String get pdfEditReplaceLineTitle => 'სტრიქონის ჩანაცვლება (ვიზუალურად)';

  @override
  String get pdfEditShowLines => 'ამოცნობილი სტრიქონების ჩვენება';

  @override
  String get pdfEditTitle => 'გვერდის რედაქტირება';

  @override
  String get pdfEditToggleVisibility => 'ჩვენება/დამალვა';

  @override
  String get pdfEditUnknownFont => 'უცნობი შრიფტი';

  @override
  String get pdfEnterText => 'გთხოვთ, შეიყვანოთ ტექსტი.';

  @override
  String get pdfExportCancelled => 'ექსპორტი გაუქმდა.';

  @override
  String get pdfExportCancelledShort => 'გაუქმდა.';

  @override
  String get pdfExportCurrent => 'მიმდინარე მდგომარეობის ექსპორტი';

  @override
  String get pdfExportCurrentSaved => 'მიმდინარე მდგომარეობა შენახულია.';

  @override
  String get pdfExportCurrentShared => 'მიმდინარე მდგომარეობა გაზიარდა.';

  @override
  String get pdfExportFileSaved => 'ფაილი შენახულია.';

  @override
  String get pdfExportFileShared => 'ფაილი გაზიარდა.';

  @override
  String get pdfExportNewPdfSaved => 'ახალი PDF შენახულია.';

  @override
  String get pdfExportNewPdfShared => 'ახალი PDF გაზიარდა.';

  @override
  String get pdfExportPdfSaved => 'PDF შენახულია.';

  @override
  String get pdfExportPdfShared => 'PDF გაზიარდა.';

  @override
  String get pdfExportRedactedSaved => 'დაფარული PDF შენახულია.';

  @override
  String get pdfExportRedactedShared => 'დაფარული PDF გაზიარდა.';

  @override
  String get pdfExportResult => 'შედეგის ექსპორტი';

  @override
  String get pdfExportResultInAppFolder =>
      'შედეგი აპის საქაღალდეშია (ექსპორტი გაუქმდა).';

  @override
  String get pdfExportStampedSaved => 'დაბეჭდილი PDF შენახულია.';

  @override
  String get pdfExportStampedShared => 'დაბეჭდილი PDF გაზიარდა.';

  @override
  String get pdfEyedropper => 'პიპეტი';

  @override
  String get pdfImage => 'სურათი';

  @override
  String get pdfItalic => 'კურსივი';

  @override
  String get pdfLine => 'ხაზი';

  @override
  String get pdfLoadFailed => 'PDF-ის წაკითხვა ვერ მოხდა';

  @override
  String get pdfLock => 'დაბლოკვა';

  @override
  String get pdfMoveDown => 'ქვემოთ';

  @override
  String get pdfMoveUp => 'ზემოთ';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · გვერდი $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'ანოტაციები';

  @override
  String get pdfObjectsEmptyBody =>
      'ეს PDF ანოტაციებსა და ფორმის ველებს არ შეიცავს.';

  @override
  String get pdfObjectsEmptyTitle => 'ობიექტები არ არის';

  @override
  String get pdfObjectsFormFields => 'ფორმის ველები';

  @override
  String get pdfObjectsInfoBody =>
      'მოშორებული ობიექტები შედეგში ნამდვილად ქრება (გადაფარვის გარეშე). ფორმის ველები დამატებით ანოტაციებად არ ჩანს — მათი ვიჯეტის ანოტაცია ველთან ერთად იშლება.';

  @override
  String get pdfObjectsInfoTitle => 'ანოტაციები და ფორმის ველები';

  @override
  String get pdfObjectsLoadFailed => 'ობიექტების წაკითხვა ვერ მოხდა';

  @override
  String get pdfObjectsRemoveConfirm => 'მოშორება';

  @override
  String get pdfObjectsRemoveFailed => 'მოშორება ვერ მოხდა';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString ობიექტი ახალი სამუშაო ასლიდან მოიშლება. ორიგინალი უცვლელი რჩება.',
      one: '1 ობიექტი ახალი სამუშაო ასლიდან მოიშლება. ორიგინალი უცვლელი რჩება.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'არჩევანის მოშორება ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'მოვაშოროთ ობიექტები?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString ობიექტი მოიშალა (ახალი სამუშაო ფაილი). თუ ყველაფერი სწორია, შედეგის ექსპორტი გააკეთეთ.',
      one:
          '1 ობიექტი მოიშალა (ახალი სამუშაო ფაილი). თუ ყველაფერი სწორია, შედეგის ექსპორტი გააკეთეთ.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'ობიექტების მოშორება';

  @override
  String get pdfObjectsUnnamed => '(სახელის გარეშე)';

  @override
  String get pdfPageColon => 'გვერდი:';

  @override
  String get pdfPageLoadFailed => 'გვერდის გარდაქმნა ვერ მოხდა';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'გვერდი $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'რიგის გამოყენება';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString გვერდი სამუშაო ასლიდან მოიშლება (ორიგინალი უცვლელი რჩება).',
      one: '1 გვერდი სამუშაო ასლიდან მოიშლება (ორიგინალი უცვლელი რჩება).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'არჩევანის წაშლა';

  @override
  String get pdfPagesDeleteTitle => 'წავშალოთ გვერდები?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გვერდი წაიშალა.',
      one: '1 გვერდი წაიშალა.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'გვერდების წაშლა, დალაგება, შეტრიალება და გაყოფა სტრუქტურულად მუშაობს — გვერდების ტექსტი ტექსტად რჩება. არსებული ტექსტის შეცვლა შეუძლებელია. ორიგინალი უცვლელი რჩება; ბოლოს შედეგის ექსპორტი გააკეთეთ.';

  @override
  String get pdfPagesInfoTitle => 'ტექსტი შენარჩუნებულია';

  @override
  String get pdfPagesOrderApplied => 'ახალი რიგი მიღებულია.';

  @override
  String get pdfPagesRotateFirst => 'შეტრიალება (პირველი არჩევანი)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'გვერდი $pageString 90°-ით შეტრიალდა.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გვერდი არჩეულია.',
      one: '1 გვერდი არჩეულია.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'არჩევანთან გაყოფა';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'დიაპაზონი გვერდი $startString–$endString ცალკე ფაილად შენახულია.';
  }

  @override
  String get pdfPagesSplitShared => 'დიაპაზონი გაზიარდა.';

  @override
  String get pdfPagesTapToSelect => 'გვერდებს შეეხეთ ასარჩევად.';

  @override
  String get pdfPagesTitle => 'გვერდების მართვა';

  @override
  String get pdfPick => 'PDF-ის არჩევა';

  @override
  String pdfPickOther(String name) {
    return 'სხვა PDF-ის არჩევა ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'სურათის განთავსება';

  @override
  String get pdfPlaceTextTitle => 'ტექსტის განთავსება';

  @override
  String get pdfPlacementApply => 'განთავსება და ახალ PDF-ად ექსპორტი';

  @override
  String get pdfPlacementFailed => 'განთავსება ვერ მოხდა';

  @override
  String get pdfPlacementHint =>
      'ელემენტი თითით გადაავლეთ, ქვედა მარჯვენა კუთხის სახელურით გაადიდეთ. ორიგინალი უცვლელი რჩება — შედეგი ახალი ფაილია.';

  @override
  String get pdfPlacementUnknownElement => 'უცნობი ელემენტი.';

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

    return 'პოზიცია: $xString × $yString პტ · სიგანე: $widthString პტ';
  }

  @override
  String get pdfProCoverSubtitle =>
      'მართკუთხედის ფერადად დაფარვა, შემდეგ ტექსტის/სურათის განთავსება';

  @override
  String get pdfProCreatePdf => 'PDF-ის შექმნა';

  @override
  String get pdfProCreatePdfSubtitle =>
      'ცარიელი გვერდების შედგენა (ტექსტი, სურათი, ფორმები) და სეიფში შენახვა';

  @override
  String get pdfProCurrentDate => 'მიმდინარე თარიღი';

  @override
  String get pdfProEnterStampText => 'გთხოვთ, ჯერ შეიყვანოთ ბეჭდის ტექსტი.';

  @override
  String get pdfProFavorites => 'რჩეულები';

  @override
  String get pdfProFavoritesLoadFailed => 'ბეჭდის რჩეულები ვერ ჩაიტვირთა';

  @override
  String get pdfProInfoBody =>
      'PDF Pro სტრუქტურულად მუშაობს: არსებული ტექსტი შენარჩუნებულია და კოპირებადია. პატიოსანი ზღვარი: არსებული ტექსტი მხოლოდ ვიზუალურად შეიძლება ჩანაცვლდეს (დაფარვა და ხელახლა წერა) — ორიგინალური ტექსტი ამ შემთხვევაში ფაილში რჩება; საბოლოო მოშორება მხოლოდ რასტრული დაფარვით ხდება. ორიგინალი ყოველთვის უცვლელი რჩება.';

  @override
  String get pdfProInfoTitle => 'ნამდვილი რედაქტირება ტექსტური ფენით';

  @override
  String get pdfProManagePagesSubtitle =>
      'წაშლა, გადალაგება, შეტრიალება, გაყოფა — წინასწარი ხედით';

  @override
  String get pdfProManageSignatures => 'შენახული ხელმოწერების მართვა';

  @override
  String get pdfProManageSignaturesSubtitle => 'შექმნა, ნახვა, წაშლა';

  @override
  String get pdfProObjectsSubtitle =>
      'ანოტაციებისა და ფორმის ველების ჩამოთვლა და წაშლა';

  @override
  String get pdfProPageEditor => 'გვერდის რედაქტირება (რედაქტორი)';

  @override
  String get pdfProPageEditorSubtitle =>
      'სტრიქონს შეეხეთ და ჩაანაცვლეთ — ან გვერდზე ტექსტი, სურათები და ხელმოწერები განათავსეთ';

  @override
  String get pdfProPageNumbers => 'გვერდების ნომრები („გვერდი X / Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString გვერდი',
      one: '1 გვერდი',
    );
    return 'სხვა PDF-ის არჩევა ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'ფოტო ან სურათი ფაილიდან';

  @override
  String get pdfProPlaceSignature => 'შენახული ხელმოწერის განთავსება';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'ხელახლა გამოყენებადი ხელმოწერის ჩასმა';

  @override
  String get pdfProPlaceStamp => 'ბეჭდის განთავსება';

  @override
  String get pdfProPlaceStampSubtitle => 'ტექსტი ჩარჩოში, წითელი ან ნაცრისფერი';

  @override
  String get pdfProPlaceTextSubtitle => 'თავისუფალი ტექსტი ზომითა და ფერით';

  @override
  String get pdfProReplaceTextSubtitle =>
      'ტექსტის ძიება, დაფარვა და ხელახლა წერა — ორიგინალური ტექსტი ფაილში რჩება';

  @override
  String get pdfProSaveFavorite => 'რჩეულად შენახვა';

  @override
  String get pdfProStampAction => 'დაბეჭდვა';

  @override
  String get pdfProStampAllTitle => 'ყველა გვერდზე დაბეჭდვა';

  @override
  String get pdfProStampPages => 'გვერდების ნომრების / თარიღის დაბეჭდვა';

  @override
  String get pdfProStampPagesSubtitle => 'ყველა გვერდზე, ქვემოთ შუაში';

  @override
  String get pdfRectangle => 'მართკუთხედი';

  @override
  String get pdfReplaceAnyway => 'მაინც ჩანაცვლება';

  @override
  String get pdfReplaceApplyExport => 'ჩანაცვლება და ახალ PDF-ად ექსპორტი';

  @override
  String get pdfReplaceBgSampled => 'ფონის ფერი გვერდიდან აიღება.';

  @override
  String get pdfReplaceCaseSensitive => 'რეგისტრის გათვალისწინება';

  @override
  String get pdfReplaceEnterQuery => 'გთხოვთ, შეიყვანოთ საძიებო ტექსტი.';

  @override
  String get pdfReplaceEnterReplacement =>
      'გთხოვთ, შეიყვანოთ შემცვლელი ტექსტი.';

  @override
  String get pdfReplaceFailed => 'ჩანაცვლება ვერ მოხდა';

  @override
  String get pdfReplaceFontNote =>
      'შრიფტი მაქსიმალურად მსგავსად აღიქმება. ორიგინალური შრიფტი ფაილში მხოლოდ ნაწილობრივ არის და ზუსტად ვერ გამოიყენება. უფრო გრძელი შემცვლელი ტექსტი ავტომატურად არ გადადის, როგორც Word-ში — ჩანაცვლების შემდეგ შეამოწმეთ, ყველაფერი გვერდზე ეტევა თუ არა.';

  @override
  String get pdfReplaceFontSizePositive => 'შრიფტის ზომა 0-ზე მეტი უნდა იყოს.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString შესატყვისი მოიძებნა. მონიშნულ შესატყვისს შეეხეთ მის ჩასანაცვლებლად.',
      one:
          '1 შესატყვისი მოიძებნა. მონიშნულ შესატყვისს შეეხეთ მის ჩასანაცვლებლად.',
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
      other: '$countString შესატყვისი ამ გვერდზე',
      one: '1 შესატყვისი ამ გვერდზე',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'ახალი ტექსტი დაფარულ ადგილზე იწერება. ორიგინალური ტექსტი ფაილში რჩება და მისი პოვნა და კოპირება კვლავ შეიძლება. ტექსტის საბოლოოდ მოსაშორებლად გამოიყენეთ „დაფარვა“.';

  @override
  String get pdfReplaceInfoTitle => 'ვიზუალური ჩანაცვლება';

  @override
  String pdfReplaceNoHit(String query) {
    return 'შესატყვისი არ არის „$query“-სთვის.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'შესატყვისი არ არის „$query“-სთვის. შენიშვნა: გვერდ(ებ)ს $pages ტექსტური ფენა არ აქვს (სკანირება) — იქ ძიება შეუძლებელია.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' გვერდ(ებ)ს $pages ტექსტური ფენა არ აქვს (სკანირება) და არ მოიძია.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nჩანაცვლება ამით შეიძლება დოკუმენტში შესამჩნევი იყოს. მაინც ჩავანაცვლოთ?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'ჩანაცვლება შეიძლება შესამჩნევი იყოს';

  @override
  String get pdfReplaceReplacementLabel => 'შემცვლელი ტექსტი';

  @override
  String get pdfReplaceSearchLabel => 'საძიებო ტექსტი';

  @override
  String get pdfReplaceSelectHitFirst => 'გთხოვთ, ჯერ აირჩიოთ შესატყვისი.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'არჩეულია: „$text“ (გვერდი $pageString';
  }

  @override
  String pdfReplaceSelectedFont(String name) {
    return ', $name';
  }

  @override
  String pdfReplaceSelectedSize(String size) {
    return ', $size პტ';
  }

  @override
  String get pdfReplaceTitle => 'ტექსტის ჩანაცვლება (ვიზუალურად)';

  @override
  String get pdfSaveSafTooltip => 'PDF-ის შენახვა (SAF)';

  @override
  String get pdfSaved => 'PDF შენახულია.';

  @override
  String get pdfSearchButton => 'ძიება';

  @override
  String get pdfSearchFailed => 'ძიება ვერ მოხდა';

  @override
  String pdfSelectedElement(String label) {
    return 'არჩეულია: $label';
  }

  @override
  String get pdfShareTooltip => 'PDF-ის გაზიარება';

  @override
  String get pdfShared => 'PDF გაზიარდა.';

  @override
  String get pdfSignature => 'ხელმოწერა';

  @override
  String get pdfSizePtLabel => 'ზომა (პტ)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'ზომა: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'გვერდს შეეხეთ …';

  @override
  String get pdfText => 'ტექსტი';

  @override
  String get pdfTextColorLabel => 'ტექსტის ფერი:';

  @override
  String get pdfToolsCompress => 'PDF-ის შეკუმშვა';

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

    return 'შედეგი ($resultBytesString ბაიტი) ორიგინალზე ($originalBytesString ბაიტი) პატარა არ არის. არაფერი ექსპორტირებულა — ორიგინალი უკეთესი ფაილი რჩება.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'გვერდების სურათებად ხელახლა კოდირება — პატიოსნად, ზომების შედარებით';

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

    return 'შეკუმშულია: $originalBytesString → $resultBytesString ბაიტი.';
  }

  @override
  String get pdfToolsEmbedSignature => 'ხელმოწერის ჩასმა';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'შენახული ან ახალი ხელმოწერის თავისუფლად განთავსება გვერდზე (არა კვალიფიციური ხელმოწერა)';

  @override
  String get pdfToolsHowBody =>
      'გვერდები მოწყობილობაზე სურათებად მუშავდება. შედეგი ახალი PDF-ია ტექსტური ფენის გარეშე (გვერდები საძიებო არ არის) და ორიგინალის მეტამონაცემების გარეშე. ორიგინალი ყოველთვის უცვლელი რჩება.';

  @override
  String get pdfToolsHowTitle => 'როგორ მუშაობს ინსტრუმენტები';

  @override
  String get pdfToolsMerge => 'PDF-ების გაერთიანება';

  @override
  String get pdfToolsMergeSubtitle => 'რამდენიმე PDF არჩეული რიგით ერთ PDF-ად';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'გაერთიანებულია: $countString PDF → ახალი ფაილი შეიქმნა.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'ტექსტის, ბეჭდებისა და სურათების განთავსება, გვერდების მართვა — ტექსტური ფენა შენარჩუნებულია';

  @override
  String get pdfToolsProcessing =>
      'მუშავდება — დიდი PDF-ები ცოტა ხანს მოითხოვს.';

  @override
  String get pdfToolsRedact => 'ნამდვილი დაფარვა (რედაქცია)';

  @override
  String get pdfToolsRedactSubtitle =>
      'არეები პიქსელებად იშლება — არა უბრალოდ იფარება';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'ხელმოწერები ერთხელ დახატეთ და რამდენჯერაც გინდათ გამოიყენეთ';

  @override
  String get pdfToolsSelectAtLeastTwo => 'გთხოვთ, აირჩიოთ მინიმუმ 2 PDF.';

  @override
  String get pdfToolsTitle => 'PDF ინსტრუმენტები';

  @override
  String get pdfUnlock => 'განბლოკვა';

  @override
  String get redactApply => 'გამოყენება';

  @override
  String get redactApplyExport => 'დაფარვა და ახალ PDF-ად ექსპორტი';

  @override
  String get redactConfirmLabel => 'დაფარვა';

  @override
  String get redactConfirmMessage =>
      'მონიშნული არეები გვერდის რასტრულ ასლზე პიქსელებად მუდმივად დაფარდება. შედეგი ახალი PDF-ია ტექსტური ფენის გარეშე; ორიგინალი უცვლელი რჩება. გადაცემამდე შედეგი შეამოწმეთ.';

  @override
  String get redactConfirmTitle => 'ნამდვილად დავფაროთ?';

  @override
  String get redactDeleteProfileTooltip => 'პროფილის წაშლა';

  @override
  String get redactDragHint => 'არეები თითით ან მაუსით დახაზეთ:';

  @override
  String get redactFailed => 'დაფარვა ვერ მოხდა';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString არით',
      one: '1 არით',
    );
    return 'ამ გვერდზე არსებული არეები პროფილის $_temp0 ჩანაცვლდება. პროფილები გვერდისგან დამოუკიდებელია (შედარებითი კოორდინატები): სხვა ფორმატის გვერდებზე არეები შედარებით ერთსა და იმავე ადგილასაა, მაგრამ შეიძლება სხვა შინაარსს ფარავდეს — დაფარვამდე მონიშვნები შეამოწმეთ.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'გამოვიყენოთ პროფილი „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'პროფილი „$name“ დაზიანებულია';
  }

  @override
  String get redactProfileDeleteFailed => 'პროფილის წაშლა ვერ მოხდა';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'ნამდვილად წავშალოთ პროფილი „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'წავშალოთ პროფილი?';

  @override
  String redactProfileEmpty(String name) {
    return 'პროფილს „$name“ არეები არ აქვს.';
  }

  @override
  String get redactProfileNameLabel => 'პროფილის სახელი (მაგ. პირადობის ასლი)';

  @override
  String get redactProfileSaveFailed => 'პროფილის შენახვა ვერ მოხდა';

  @override
  String get redactProfileSaveTitle => 'პროფილის შენახვა';

  @override
  String redactProfileSaved(String name) {
    return 'პროფილი „$name“ შენახულია.';
  }

  @override
  String get redactProfilesLoadFailed => 'პროფილები ვერ ჩაიტვირთა';

  @override
  String get redactProfilesNote =>
      'პროფილები გვერდისგან დამოუკიდებელია (შედარებითი კოორდინატები). გამოყენება ამჟამად არჩეული გვერდის არეებს ცვლის — ყოველთვის მხოლოდ დადასტურების შემდეგ.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString არე',
      one: '1 არე',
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

    return 'არე $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'არის $indexString დასახელება';
  }

  @override
  String get redactRemoveRegion => 'არის მოშორება';

  @override
  String get redactSaveRegionsAsProfile => 'არეების პროფილად შენახვა';

  @override
  String get redactSavedProfiles => 'შენახული პროფილები';

  @override
  String get redactTitle => 'ნამდვილი დაფარვა';

  @override
  String get redactVerifyButton => 'დაფარვის შემოწმება (საკონტროლო შემოწმება)';

  @override
  String get redactVerifyCoveredTitle => 'ორიგინალში დაფარული ტერმინები:';

  @override
  String get redactVerifyFailed => 'საკონტროლო შემოწმება ვერ მოხდა';

  @override
  String get redactVerifyImportant =>
      'მნიშვნელოვანია: შემოწმება ტექსტურ ფენას ამოწმებს. ის ვერ ხედავს, რა დარჩებოდა თავად სურათში წასაკითხი — ზემოთ მოცემული ტერმინების სია შედეგის სურათს შეადარეთ, სანამ მას გადასცემდეთ.';

  @override
  String get redactVerifyNoText =>
      'დაფარული არეების ქვეშ წასაკითხი ტექსტი არ იყო (მაგ. სკანირება ტექსტური ფენის გარეშე) — ტექსტის შემოწმებამ ტერმინები ვერ შეამოწმა. შედეგის სურათი თავად შეამოწმეთ.';

  @override
  String redactVerifyPartial(String terms) {
    return 'მხოლოდ ნაწილობრივ დაფარულია — გთხოვთ, შედეგის სურათში შეამოწმოთ: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'ყველა დაფარული ტერმინი შედეგში ვეღარ მოიძებნება.';

  @override
  String get redactVerifyRasterNote =>
      'შედეგი რასტრული სურათია ტექსტური ფენის გარეშე — ტერმინები იქ საძიებო ან კოპირებადი არ არის.';

  @override
  String get redactVerifyTitle => 'დაფარვის საკონტროლო შემოწმება';

  @override
  String redactVerifyWarning(String terms) {
    return 'გაფრთხილება: ეს ტერმინები შედეგში კვლავ მოიძებნა: $terms';
  }

  @override
  String get redactWhyBody =>
      'უბრალო გადაფარვა ტექსტს PDF-ში ტოვებს — ის კოპირებადი რჩება. აქ გვერდი სურათად გარდაიქმნება და არეები პიქსელებად ცვლის. ფასი: შედეგი სურათის PDF-ია ტექსტური ფენის გარეშე და საძიებო არ არის. ორიგინალი ყოველთვის უცვლელი რჩება.';

  @override
  String get redactWhyTitle => 'რატომ რასტრული დაფარვა?';

  @override
  String get reminderAddButton => 'შეხსენების დამატება';

  @override
  String get reminderAnchorContractEnd => 'ხელშეკრულების დასრულება';

  @override
  String get reminderAnchorFieldLabel => 'საყრდენი წერტილი';

  @override
  String get reminderAnchorNoticeDay => 'შეწყვეტის დღე';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset $anchor-მდე → საყრდენი თარიღი აკლია';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset ადრე → შეხსენება $date-ს';
  }

  @override
  String get reminderValueFieldLabel => 'მნიშვნელობა';

  @override
  String get reminderWholeNumberError =>
      'გთხოვთ, შეიყვანოთ მთელი რიცხვი მინიმუმ 1.';

  @override
  String get roomsAdd => 'ოთახი';

  @override
  String get roomsAddDefect => 'დეფექტის დამატება';

  @override
  String get roomsAddTitle => 'ოთახის დამატება';

  @override
  String get roomsConditionDefect => 'დეფექტები';

  @override
  String get roomsConditionHeader => 'მდგომარეობა';

  @override
  String roomsConditionLine(String condition) {
    return 'მდგომარეობა: $condition';
  }

  @override
  String get roomsConditionOk => 'წესრიგშია';

  @override
  String get roomsConditionOpen => 'ღიაა';

  @override
  String get roomsConditionUninspected => 'არ არის შემოწმებული';

  @override
  String get roomsDefectCostHelper =>
      'გასახლებისას დეპოზიტის ანგარიშსწორებისთვის; ცარიელი = არ არის შეფასებული.';

  @override
  String get roomsDefectCostInvalid => 'თანხა არასწორია (მაგ. 120,50)';

  @override
  String get roomsDefectCostLabel => 'შეკეთების ხარჯები (არჩევითი)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'დეფექტი „$title“ ყველა ფოტოთი წაიშლება.';
  }

  @override
  String get roomsDefectDeleteTitle => 'წავშალოთ დეფექტი?';

  @override
  String get roomsDefectDeleteTooltip => 'დეფექტის წაშლა';

  @override
  String get roomsDefectDescLabel => 'აღწერა';

  @override
  String get roomsDefectEditTitle => 'დეფექტის რედაქტირება';

  @override
  String get roomsDefectTitleLabel => 'დასახელება *';

  @override
  String get roomsDefectsHeader => 'დეფექტები';

  @override
  String get roomsDeleteRoom => 'ოთახის წაშლა';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'ოთახი „$name“ ყველა დეფექტითა და ფოტოთი წაიშლება.';
  }

  @override
  String get roomsDeleteRoomTitle => 'წავშალოთ ოთახი?';

  @override
  String get roomsEmpty => 'ოთახები არ არის.';

  @override
  String get roomsNameLabel => 'ოთახის სახელი';

  @override
  String get roomsNoDefects => 'ამ ოთახში დეფექტები არ არის.';

  @override
  String get roomsNotFound => 'ოთახი ვერ მოიძებნა.';

  @override
  String get roomsPhotoImportFailed => 'ფოტოს იმპორტი ვერ მოხდა';

  @override
  String get roomsPhotosLoadFailed => 'ფოტოები ვერ ჩაიტვირთა';

  @override
  String roomsRepairCostLine(String amount) {
    return 'შეკეთების ხარჯები: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'შეკეთების ხარჯები: არ არის შეფასებული';

  @override
  String get roomsRoom => 'ოთახი';

  @override
  String get roomsTitle => 'ოთახები და დეფექტები';

  @override
  String get save => 'შენახვა';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'ეს ყუთი ვერ მოიძებნა (ყუთი $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'უცხო QR კოდი (არ შესრულდება):\n$code';
  }

  @override
  String get scanHint =>
      'ყუთის ეტიკეტი ჩარჩოში მოათავსეთ — ყუთი პირდაპირ გაიხსნება. სრულად ოფლაინში მუშაობს.';

  @override
  String get scanTitle => 'QR კოდის სკანირება';

  @override
  String get scanTorchTooltip => 'ფანარი';

  @override
  String get search => 'ძიება';

  @override
  String get searchBoxGone => 'ყუთი აღარ არსებობს.';

  @override
  String get searchBoxItems => 'ყუთის შიგთავსი';

  @override
  String get searchBoxes => 'ყუთები';

  @override
  String get searchChecklist => 'საკონტროლო სია';

  @override
  String get searchDocuments => 'დოკუმენტები';

  @override
  String get searchEmptyPrompt =>
      'შეიყვანეთ საძიებო სიტყვა ყველა მოდულის მოსაძიებლად.';

  @override
  String get searchEntryGone => 'ჩანაწერი აღარ არსებობს.';

  @override
  String get searchFieldLabel => 'ძიება';

  @override
  String get searchHandovers => 'გადაცემები';

  @override
  String get searchHintExample =>
      'მაგ. სამზარეულოს კომბაინი, იჯარის ხელშეკრულება, მისამართის რეგისტრაცია …';

  @override
  String get searchLedger => 'ჩანაწერები';

  @override
  String get searchLocalNote =>
      'ძიება მთლიანად ამ მოწყობილობაზე მუშაობს (FTS5 ინდექსი). მონაცემები არ იგზავნება.';

  @override
  String get searchNoDetailPage => 'ამ შედეგისთვის დეტალების გვერდი არ არის.';

  @override
  String searchNoResults(String query) {
    return 'შედეგი არ არის „$query“-სთვის.';
  }

  @override
  String get searchOther => 'სხვა';

  @override
  String get searchSubscriptions => 'გამოწერები და ხელშეკრულებები';

  @override
  String get searchTaskGone => 'ამოცანა აღარ არსებობს.';

  @override
  String get searchTemplateDrafts => 'შაბლონების მონახაზები';

  @override
  String get seedItemBroadcastFee =>
      'მაუწყებლობის საფასურის ხელახალი რეგისტრაცია';

  @override
  String get seedItemCarInsurance =>
      'ავტომობილის ხელახალი რეგისტრაცია (თუ გაქვთ), მისამართის შეცვლა მზღვეველებთან';

  @override
  String get seedItemDefrostFridge =>
      'მაცივრის გალღობა, გაყინული საკვების გამოყენება';

  @override
  String get seedItemDepositReturn =>
      'ძველი ბინის დეპოზიტის დაბრუნების თვალყურის დევნება';

  @override
  String get seedItemDepositReturnDesc =>
      'დააფიქსირეთ გადაცემის დეპოზიტის აღრიცხვაში.';

  @override
  String get seedItemHandoverProtocol =>
      'ძველი და ახალი ბინის მიღება-ჩაბარების ოქმი ფოტოებით + ხელმოწერით';

  @override
  String get seedItemInternet =>
      'ინტერნეტის/ტელეფონის გადატანა ან ახლად დადება';

  @override
  String get seedItemKeyHandoverDates =>
      'გასაღების გადაცემის ვადების შეთანხმება ძველ/ახალზე';

  @override
  String get seedItemLeaseSigned =>
      'ახალი ბინის იჯარის ხელშეკრულება ხელმოწერილია, დეპოზიტი გარკვეულია';

  @override
  String get seedItemMailForwarding =>
      'ფოსტის გადამისამართების განაცხადის დაყენება ფოსტაში';

  @override
  String get seedItemMeterPhotos =>
      'ძველ ბინაში მრიცხველების ჩვენებების ფოტოგრაფირება';

  @override
  String get seedItemMeterPhotosDesc =>
      'საუკეთესოა პირდაპირ გადაცემის მოდულში აღრიცხვა.';

  @override
  String get seedItemMovers =>
      'გადამზიდი კომპანიის/ტრანსპორტის დაჯავშნა ან დამხმარეების ორგანიზება';

  @override
  String get seedItemMovingDay =>
      'გადასვლის დღე: ყუთების დათვლა, QR სკანირება ჩატვირთვა/გადმოტვირთვისას';

  @override
  String get seedItemNamePlates =>
      'სახელის ფირფიტები ზარსა/საფოსტო ყუთზე, ბინის შემოწმება დეფექტებზე';

  @override
  String get seedItemNotifyAddress =>
      'დამსაქმებლის, ჯანმრთელობის მზღვეველისა და ბანკის ინფორმირება ახალი მისამართის შესახებ';

  @override
  String get seedItemPackingSupplies =>
      'ყუთების, შესაფუთი მასალისა და ეტიკეტების შეძენა; ზედმეტის მოშორება';

  @override
  String get seedItemRegistration => 'მისამართის რეგისტრაცია მოქალაქეთა ოფისში';

  @override
  String get seedItemRegistrationDesc =>
      'ჩვეულებრივი ვადა: შესახლებიდან 14 დღე — გთხოვთ, ადგილობრივად შეამოწმოთ.';

  @override
  String get seedItemStandingOrders =>
      'მუდმივი დავალებებისა და გამოწერების შემოწმება ახალი მისამართისთვის/ხარჯებისთვის';

  @override
  String get seedItemTerminateOld => 'ძველი ბინის დროულად შეწყვეტა';

  @override
  String get seedItemTerminateOldDesc =>
      'ვადა საკუთარ იჯარის ხელშეკრულებაში შეამოწმეთ.';

  @override
  String get seedItemUnpackInventory =>
      'ყველა ყუთი ამოლაგებულია? ინვენტარის ექსპორტი საყოფაცხოვრებო დაზღვევისთვის';

  @override
  String get seedItemUtilities =>
      'ელექტროენერგია/გაზი: ძველის გაუქმება, ახლის რეგისტრაცია';

  @override
  String get seedItemUtilitiesDesc =>
      'მრიცხველების ჩვენებები გადაცემის დღეს ჩაინიშნეთ (გადაცემის მოდული).';

  @override
  String get seedKeyTypeBasement => 'სარდაფი';

  @override
  String get seedKeyTypeFlat => 'ბინა';

  @override
  String get seedKeyTypeFrontDoor => 'შესასვლელი კარი';

  @override
  String get seedKeyTypeGarage => 'ავტოფარეხი';

  @override
  String get seedKeyTypeMailbox => 'საფოსტო ყუთი';

  @override
  String get seedKeyTypeOther => 'სხვა';

  @override
  String get seedRoomBalcony => 'აივანი/ტერასა';

  @override
  String get seedRoomBasement => 'სარდაფი';

  @override
  String get seedRoomBathroom => 'აბაზანა';

  @override
  String get seedRoomBedroom => 'საძინებელი';

  @override
  String get seedRoomGarage => 'ავტოფარეხი/სადგომი ადგილი';

  @override
  String get seedRoomHallway => 'დერეფანი';

  @override
  String get seedRoomKidsRoom => 'საბავშვო ოთახი';

  @override
  String get seedRoomKitchen => 'სამზარეულო';

  @override
  String get seedRoomLivingRoom => 'მისაღები ოთახი';

  @override
  String get seedRoomOffice => 'კაბინეტი';

  @override
  String get seedRoomStorage => 'საკუჭნაო';

  @override
  String get seedRoomWc => 'საპირფარეშო';

  @override
  String get settings => 'პარამეტრები';

  @override
  String get settingsBackupReminderSubtitle =>
      'შენიშვნა, თუ სარეზერვო ასლი არასდროს შექმნილა ან 30 დღეზე მეტია არ შექმნილა.';

  @override
  String get settingsBackupReminderTitle =>
      'სარეზერვო ასლის შეხსენება მთავარ ეკრანზე';

  @override
  String get settingsBrowserOpenFailed =>
      'ბრაუზერი ვერ გაიხსნა — გთხოვთ, ზემოთ მოცემული მისამართი ხელით გახსნათ.';

  @override
  String get settingsCheckUpdates => 'განახლებების ძიება';

  @override
  String get settingsCopyDiagnostics => 'დიაგნოსტიკის ინფორმაციის კოპირება';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'აპის ვერსიასა და მოწყობილობის ინფორმაციას ბუფერში აკოპირებს. ავტომატურად არაფერი იგზავნება.';

  @override
  String get settingsDiagnosticsCopied => 'დიაგნოსტიკის ინფორმაცია დაკოპირდა.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (აწყობა $buildString) / სქემის ვერსია: $schemaString / პლატფორმა: Android (ოფლაინ)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'განახლების შემოწმებას სრულად ბლოკავს: ინტერნეტზე წვდომა საერთოდ არ ხდება — „განახლებების ძიების“ დროსაც კი არა.';

  @override
  String get settingsForceOfflineTitle => 'ოფლაინ რეჟიმის იძულება';

  @override
  String get settingsInstalledVersion => 'დაინსტალირებული ვერსია';

  @override
  String get settingsLanguage => 'ენა';

  @override
  String get settingsLanguageHint =>
      'აპის ინტერფეისის ენა. „სისტემური ენა“ თქვენი მოწყობილობის ენას იყენებს, თუ ის მხარდაჭერილია, წინააღმდეგ შემთხვევაში ინგლისურს.';

  @override
  String get settingsLanguageSystem => 'სისტემური ენა';

  @override
  String get settingsOpenReleasePage => 'გამოშვების გვერდის გახსნა';

  @override
  String get settingsReminderLeadEmpty =>
      'გთხოვთ, მიუთითოთ მინიმუმ ერთი სწორი წინასწარი ვადა.';

  @override
  String get settingsReminderLeadHelper =>
      'მაგ. „14,3“ = ვადამდე 14 და 3 დღით ადრე. გამოიყენება არაზუსტი მაღვიძარები (არა ზუსტი მაღვიძარა); შეხსენებები დაახლ. 09:00 საათზე მოდის.';

  @override
  String get settingsReminderLeadInvalid =>
      'გთხოვთ, მიუთითოთ მხოლოდ მთელი რიცხვები, მძიმით გამოყოფილი — არ შენახულა.';

  @override
  String get settingsReminderLeadLabel =>
      'შეხსენების წინასწარი ვადა (დღეები, მძიმით გამოყოფილი)';

  @override
  String get settingsReminderLeadSaved => 'წინასწარი ვადა შენახულია.';

  @override
  String get settingsSectionAppearance => 'გარეგნობა';

  @override
  String get settingsSectionDiagnostics => 'დიაგნოსტიკა';

  @override
  String get settingsSectionPhotos => 'ფოტოები';

  @override
  String get settingsSectionReminders => 'შეხსენებები';

  @override
  String get settingsSectionUpdates => 'განახლებები';

  @override
  String get settingsStripExifSubtitle =>
      'იმპორტირებული ფოტოებიდან, სხვათა შორის, GPS მდებარეობებს შლის. იმპორტის დიალოგში თითო ფოტოზე შეიძლება შეიცვალოს.';

  @override
  String get settingsStripExifTitle =>
      'EXIF მონაცემების წაშლა იმპორტისას (ნაგულისხმევი)';

  @override
  String get settingsThemeDark => 'მუქი';

  @override
  String get settingsThemeLight => 'ღია';

  @override
  String get settingsThemeSystem => 'სისტემური ნაგულისხმევი';

  @override
  String settingsUpdateAvailable(String version) {
    return 'ვერსია $version ხელმისაწვდომია';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'ვერსია $version ხელმისაწვდომია.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'განახლების შემოწმება იძულებითი ოფლაინ რეჟიმით დაბლოკილია.';

  @override
  String get settingsUpdateCheckFailed =>
      'შემოწმება ამჟამად შეუძლებელია (ქსელი არ არის ან სერვერი მიუწვდომელია) — აპი ოფლაინში ჩვეულებრივად აგრძელებს მუშაობას.';

  @override
  String get settingsUpdateInfoText =>
      'აპი სრულად ოფლაინში მუშაობს. ინტერნეტს მხოლოდ განახლების შემოწმება იყენებს: ის პატარა ვერსიის ფაილს ტვირთავს და ვერსიას ადარებს — თქვენი მოწყობილობიდან მონაცემები არ იგზავნება. განახლებებს თავად ტვირთავთ გამოშვების გვერდიდან; აპი თავად არაფერს აყენებს.';

  @override
  String get settingsUpdateUpToDate => 'თქვენ უახლესი ვერსია გაქვთ.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (აწყობა $buildString)';
  }

  @override
  String get signAnyway => 'მაინც ხელმოწერა';

  @override
  String get signBackToCheck => 'შემოწმებაზე დაბრუნება';

  @override
  String get signBothRequired =>
      'ორივე ხელმოწერაა საჭირო (გთხოვთ, სწორად მოაწეროთ ხელი, არა უბრალოდ შეეხოთ).';

  @override
  String get signChooseTitle => 'ხელმოწერის არჩევა';

  @override
  String get signClearSignature => 'ხელმოწერის გასუფთავება';

  @override
  String get signConfirmMessage =>
      'ხელმოწერის შემდეგ ოქმი იბლოკება და მისი შეცვლა აღარ შეიძლება. ჰეშ-ჯაჭვი იყინება. შესწორებები შემდეგ მხოლოდ ახალი ვერსიის სახით არის შესაძლებელი.';

  @override
  String get signConfirmTitle => 'მოვაწეროთ ხელი გადაცემას?';

  @override
  String signCreatedOn(String date) {
    return 'შექმნილია $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'ხელმოწერა „$name“ თავისი ფაილებით წაიშლება. უკვე შექმნილი PDF-ები უცვლელი რჩება.';
  }

  @override
  String get signDeleteTitle => 'წავშალოთ ხელმოწერა?';

  @override
  String get signDeleteTooltip => 'ხელმოწერის წაშლა';

  @override
  String get signDeleted => 'ხელმოწერა წაიშალა.';

  @override
  String get signDisclaimerShort =>
      'ხელმოწერები მარტივი ელექტრონული ხელმოწერებია და არა კვალიფიციური ელექტრონული ხელმოწერა eIDAS-ის მიხედვით. ჰეშ-ჯაჭვი შემდგომ ცვლილებებს ხილულს ხდის.';

  @override
  String get signDisclaimerTime =>
      'შენიშვნა: დროის მითითებები მოწყობილობის საათიდან მოდის და გაყალბებისგან დაცული არ არის. ხელმოწერები არ არის კვალიფიციური ელექტრონული ხელმოწერა eIDAS-ის მიხედვით.';

  @override
  String get signDrawNew => 'ახლად ხატვა';

  @override
  String get signDrawNewEllipsis => 'ახლად ხატვა …';

  @override
  String get signDrawTitle => 'ხელმოწერის ხატვა';

  @override
  String get signEmptyOrTooShort => 'ხელმოწერა ცარიელია ან ძალიან მოკლეა.';

  @override
  String get signEmptyText =>
      'შენახული ხელმოწერა ჯერ არ არის.\nდახატეთ ხელმოწერა და რამდენჯერაც გინდათ გამოიყენეთ PDF-ებში ჩასასმელად.';

  @override
  String get signFileMissing => 'ფაილი აკლია!';

  @override
  String get signImageNote =>
      'ხელმოწერა სურათად ჩაისმება. ეს არ არის ციფრული (კრიპტოგრაფიული) ხელმოწერა.';

  @override
  String get signIncompleteText =>
      'ეს პუნქტები ჯერ კიდევ აკლია. შეგიძლიათ ახლა შემოწმებაზე დაბრუნდეთ ან შეგნებულად მაინც მოაწეროთ ხელი.';

  @override
  String get signIncompleteTitle => 'ოქმი ჯერ არასრულია';

  @override
  String get signInfoBody =>
      'ერთხელ დახატეთ, PDF გვერდებზე რამდენჯერაც გინდათ განათავსეთ. ინახება მხოლოდ შტრიხის ნახატი (გამჭვირვალე) — ეს არ არის კვალიფიციური ელექტრონული ხელმოწერა eIDAS-ის მიხედვით.';

  @override
  String get signInfoTitle => 'რისთვის არის შენახული ხელმოწერები?';

  @override
  String get signIntro =>
      'ორივე მხარე ხელს პირდაპირ მოწყობილობაზე აწერს. შემდეგ ჰეშ-ჯაჭვი გამოითვლება და გადაცემა იბლოკება.';

  @override
  String signLandlordSignature(String name) {
    return 'გამქირავებლის ხელმოწერა ($name)';
  }

  @override
  String get signNameHint => 'მაგ. ჩემი სახელი';

  @override
  String get signNameLabel => 'ხელმოწერის სახელი';

  @override
  String get signNameRequired => 'გთხოვთ, მიუთითოთ სახელი ხელმოწერისთვის.';

  @override
  String get signNavSubtitleSigned => 'ხელმოწერებისა და ჰეშ-ჯაჭვის შემოწმება';

  @override
  String get signNavSubtitleUnsigned =>
      'მოიჯარე და გამქირავებელი აწერენ ხელს, ჰეშ-ჯაჭვი იყინება';

  @override
  String get signNoneYetLong =>
      'შენახული ხელმოწერა ჯერ არ არის — ჯერ შექმენით იგი „შენახულ ხელმოწერებში“.';

  @override
  String get signNoneYetShort =>
      'ხელმოწერა ჯერ არ არის შენახული — ჯერ შექმენით იგი.';

  @override
  String get signNowButton => 'ახლა ხელმოწერა და დაბლოკვა';

  @override
  String get signPadLabel => 'ხელმოწერა';

  @override
  String get signPlaceTitle => 'ხელმოწერის განთავსება';

  @override
  String get signRenderFailed => 'ხელმოწერის გარდაქმნა ვერ მოხდა.';

  @override
  String get signSaved => 'ხელმოწერა შენახულია.';

  @override
  String get signSavedFile => 'ხელმოწერა შენახულია (SVG ფაილი)';

  @override
  String get signSavedTitle => 'შენახული ხელმოწერები';

  @override
  String get signSignedSubtitle => 'ეს გადაცემა დაბლოკილია.';

  @override
  String get signSignedTitle => 'ხელმოწერილია';

  @override
  String get signSigningButton => 'ხელმოწერა მიმდინარეობს …';

  @override
  String get signSuccess => 'გადაცემა ხელმოწერილია და დაბლოკილია.';

  @override
  String signTenantSignature(String name) {
    return 'მოიჯარის ხელმოწერა ($name)';
  }

  @override
  String get signTitle => 'ხელმოწერა';

  @override
  String get signUndoStroke => 'ბოლო შტრიხის გაუქმება';

  @override
  String get signViewTitle => 'ხელმოწერების ნახვა';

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
      other: '$charsString სიმბოლო',
      one: '1 სიმბოლო',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString სიტყვა',
      one: '1 სიტყვა',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString სტრიქონი',
      one: '1 სტრიქონი',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 სიმბოლო';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ საბოლოოდ წაიშლება.';
  }

  @override
  String get storageDeleteExportTitle => 'წავშალოთ ექსპორტი?';

  @override
  String get storageDeleteExportTooltip => 'ექსპორტის წაშლა';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ საბოლოოდ წაიშლება. ამის გაუქმება შეუძლებელია.';
  }

  @override
  String get storageDeleteFileTitle => 'წავშალოთ ფაილი?';

  @override
  String get storageDeleteFileTooltip => 'ფაილის წაშლა';

  @override
  String get storageEmptyReport => 'ანგარიში არ არის.';

  @override
  String get storageExportsSection => 'ექსპორტები';

  @override
  String get storageHealthSubtitle =>
      'გაფართოებული შემოწმება: მონაცემთა ბაზა, საძიებო ინდექსი, ფაილები, ჰეშ-ჯაჭვები, ნებართვები, განახლებისა და ოფლაინის მდგომარეობა. მხოლოდ კითხულობს; შეკეთება მხოლოდ აშკარა ქმედებით.';

  @override
  String get storageIntegrityError => 'მონაცემთა ბაზის მთლიანობა: შეცდომა';

  @override
  String get storageIntegrityNote =>
      'შემოწმდა PRAGMA integrity_check-ით. შეცდომების შემთხვევაში გთხოვთ აღადგინოთ სარეზერვო ასლი დაუზიანებელი ფაილიდან.';

  @override
  String get storageIntegrityOk => 'მონაცემთა ბაზის მთლიანობა: წესრიგშია';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString მედიაფაილი',
      one: '1 მედიაფაილი',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'ექსპორტის ფაილები არ არის.';

  @override
  String get storageNoOrphans => 'ობოლები არ მოიძებნა.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ფაილი მითითების გარეშე',
      one: '1 ფაილი მითითების გარეშე',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'ამ ფაილებს არცერთი ჩანაწერი აღარ იყენებს. წაშლა საბოლოოა.';

  @override
  String get storageOrphansSection => 'მედიაფაილები მითითების გარეშე (ობოლები)';

  @override
  String get storageTitle => 'მეხსიერება და მთლიანობა';

  @override
  String storageTotalSize(String size) {
    return 'საერთო ზომა: $size';
  }

  @override
  String get subAddTitle => 'გამოწერის დამატება';

  @override
  String get subAmountLabel => 'თანხა';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/თვეში)';
  }

  @override
  String get subBillingLabel => 'ანგარიშსწორება';

  @override
  String subCancelBySuffix(String date) {
    return '\nშეწყვეტა არაუგვიანეს: $date';
  }

  @override
  String get subCycleHalfyearly => 'ნახევარწლიურად';

  @override
  String get subCycleMonthly => 'ყოველთვიურად';

  @override
  String get subCycleQuarterly => 'კვარტალურად';

  @override
  String get subCycleWeekly => 'ყოველკვირეულად';

  @override
  String get subCycleYearly => 'ყოველწლიურად';

  @override
  String get subDeadlinePassedSuffix => ' — ვადა გავიდა!';

  @override
  String subDeleteMessage(String title) {
    return 'გამოწერა „$title“ წაიშლება.';
  }

  @override
  String get subDeleteTitle => 'წავშალოთ გამოწერა?';

  @override
  String get subEditTitle => 'გამოწერის რედაქტირება';

  @override
  String get subEmpty =>
      'გამოწერები ან ხელშეკრულებები აღრიცხული არ არის.\nშეიყვანეთ თქვენი მიმდინარე ხელშეკრულებები, რომ თვიური და წლიური ხარჯები და შეწყვეტის ვადები თვალში გქონდეთ.';

  @override
  String get subFab => 'გამოწერა';

  @override
  String subMarkCancelledMessage(String title) {
    return 'გამოწერა „$title“ შეწყვეტილად მოინიშნება და თვიურ ტვირთში აღარ ჩაითვლება.';
  }

  @override
  String get subMarkCancelledTitle => 'მოვნიშნოთ შეწყვეტილად?';

  @override
  String get subMarkCancelledTooltip => 'შეწყვეტილად მონიშვნა';

  @override
  String get subMonthlyTotalTitle => 'ყველა გამოწერის თვიური ტვირთი';

  @override
  String get subNextRenewalLabel =>
      'შემდეგი განახლება / ხელშეკრულების დასრულება';

  @override
  String get subNotFound => 'გამოწერა ვერ მოიძებნა.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'შეწყვეტა არაუგვიანეს: $deadline (განახლება: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„შეწყვეტა არაუგვიანეს“ = განახლება მინუს შეწყვეტის ვადა.';

  @override
  String subPerYear(String amount) {
    return 'წელიწადში: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'პროგნოზი: $monthly თვეში · $yearly წელიწადში';
  }

  @override
  String get subProviderLabel => 'პროვაიდერი';

  @override
  String subRenewalSuffix(String date) {
    return '\nგანახლება: $date';
  }

  @override
  String get subTitle => 'გამოწერები და ხელშეკრულებები';

  @override
  String get termAidCatAll => 'ყველა';

  @override
  String get termAidCatBehoerde => 'უწყებები და მტკიცებულებები';

  @override
  String get termAidCatGeld => 'ფული და დეპოზიტი';

  @override
  String get termAidCatUebergabe => 'გადაცემა';

  @override
  String get termAidCatUmzug => 'გადასვლა და ლოჯისტიკა';

  @override
  String get termAidCatVertrag => 'ხელშეკრულება და შეწყვეტა';

  @override
  String get termAidDisclaimer =>
      'მოკლე ორიენტირი ყოველდღიურ ცხოვრებაში — არა იურიდიული რჩევა.';

  @override
  String get termAidEntrySubtitle =>
      'გერმანული სპეციალური ტერმინები თარგმნილი და მოკლედ ახსნილი';

  @override
  String get termAidExplanationLabel => 'ახსნა გერმანულად';

  @override
  String get termAidGermanLabel => 'გერმანული ტერმინი';

  @override
  String get termAidIntro =>
      'გერმანული სპეციალური ტერმინები ქირასა და გადასვლაზე — თარგმნილი და მოკლედ ახსნილი, რათა წერილები, ხელშეკრულებები და დოკუმენტები სწორად მიაკუთვნოთ.';

  @override
  String get termAidNoResults => 'ტერმინი ვერ მოიძებნა.';

  @override
  String get termAidSearchHint => 'ტერმინის ძიება …';

  @override
  String get termAidTitle => 'გერმანული ტერმინების დახმარება';

  @override
  String tplAddEntry(String label) {
    return '$label: ჩანაწერის დამატება';
  }

  @override
  String get tplAddItem => 'პოზიციის დამატება';

  @override
  String get tplAlignCenter => 'ცენტრში';

  @override
  String get tplAlignLeft => 'მარცხნივ';

  @override
  String get tplApply => 'გამოყენება';

  @override
  String get tplChangeDesign => 'დიზაინის შეცვლა';

  @override
  String get tplChoosePhoto => 'ფოტოს არჩევა';

  @override
  String get tplContinueToForm => 'ფორმაზე გაგრძელება';

  @override
  String get tplContinueToText => 'ტექსტზე გაგრძელება';

  @override
  String get tplCreatePdf => 'PDF-ის შექმნა';

  @override
  String get tplCustomRateHint => 'მაგ. 8,5';

  @override
  String get tplCustomRateLabel => 'საკუთარი განაკვეთი (პროცენტში)';

  @override
  String get tplDesignIntro =>
      'ჯერ აირჩიეთ დიზაინი. მოგვიანებით მისი შეცვლა იგივე მონაცემებით შეგიძლიათ.';

  @override
  String get tplDocumentGone => 'ეს დოკუმენტი აღარ არსებობს.';

  @override
  String get tplDocumentNotFound => 'დოკუმენტი ვერ მოიძებნა';

  @override
  String get tplDocumentTextLabel =>
      'დოკუმენტის ტექსტი (თავისუფლად რედაქტირებადი)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'ჩანაწერი $numberString';
  }

  @override
  String get tplExport => 'ექსპორტი';

  @override
  String get tplExportCancelled => 'ექსპორტი გაუქმდა.';

  @override
  String get tplFillAtLeastOneItem => 'გთხოვთ, შეავსოთ მინიმუმ ერთი პოზიცია.';

  @override
  String tplFillField(String label) {
    return 'გთხოვთ, შეავსოთ „$label“.';
  }

  @override
  String get tplFullTextNote => 'ყოველთვის სრული ტექსტი მიიღება PDF-ში.';

  @override
  String get tplItemDescription => 'აღწერა';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'პოზიცია $numberString';
  }

  @override
  String get tplItemQuantity => 'რაოდენობა';

  @override
  String get tplItemUnitPrice => 'ერთეულის ფასი';

  @override
  String get tplItems => 'პოზიციები';

  @override
  String get tplPdfSaved => 'PDF შენახულია.';

  @override
  String get tplPdfSavedToVault => 'PDF სეიფში შენახულია.';

  @override
  String get tplPdfShared => 'PDF გაზიარდა.';

  @override
  String get tplPhotoTaken => 'ფოტო მიღებულია.';

  @override
  String get tplRemoveEntry => 'ჩანაწერის მოშორება';

  @override
  String get tplRemoveItem => 'პოზიციის მოშორება';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'სავალდებულო ველი აკლია: $label';
  }

  @override
  String get tplReset => 'განულება';

  @override
  String get tplSaveToVault => 'სეიფში შენახვა';

  @override
  String get tplSaveToVaultAgain => 'სეიფში ხელახლა შენახვა';

  @override
  String get tplSavedInVaultBanner => 'ეს PDF სეიფშია შენახული.';

  @override
  String get tplShare => 'გაზიარება';

  @override
  String get tplSmallBusinessNote => 'მცირე ბიზნესი (§ 19 UStG): დღგ არ არის.';

  @override
  String get tplStepDesign => 'დიზაინი';

  @override
  String get tplStepForm => 'ფორმა';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ნაბიჯი $stepString / $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'ტექსტი';

  @override
  String tplTotalsGross(String gross) {
    return 'სულ: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'წმინდა $net · დღგ $vat';
  }

  @override
  String get tplTypoAccentColor => 'აქცენტის/სათაურის ზოლის ფერი';

  @override
  String get tplTypoBodyText => 'ძირითადი ტექსტი';

  @override
  String get tplTypoBodyWeight => 'ტექსტის სისქე';

  @override
  String get tplTypoCustomColorLabel => 'საკუთარი ფერი (Hex, მაგ. 37474F)';

  @override
  String get tplTypoDefault => 'ნაგულისხმევი';

  @override
  String tplTypoDesignNote(String name) {
    return 'დიზაინი: $name — ცვლილებები მონახაზთან ერთად ინახება.';
  }

  @override
  String get tplTypoFontFamily => 'შრიფტის ოჯახი';

  @override
  String get tplTypoFontSizeTotal => 'შრიფტის საერთო ზომა';

  @override
  String get tplTypoHeaderAlign => 'სათაურის გასწორება';

  @override
  String get tplTypoHeadingLetterSpacing => 'სათაურების ასოების დაშორება';

  @override
  String get tplTypoHeadingWeight => 'სათაურების სისქე';

  @override
  String get tplTypoHeadings => 'სათაურები';

  @override
  String get tplTypoLineSpacing => 'სტრიქონების დაშორება';

  @override
  String get tplTypoOverflowWarning =>
      'შენიშვნა: არჩეული ზომა ძალიან დიდია. გრძელი სექციები ამით შეიძლება შემდგომ გვერდებზე გადავიდეს ან ფიქსირებულ განლაგებებში (გვერდითი ზოლი/სათაურის ზოლი) გადაიჭარბოს — წინასწარი ხედი შედეგს უცვლელად აჩვენებს.';

  @override
  String tplTypoPtValue(String value) {
    return '$value პტ';
  }

  @override
  String get tplTypoTextColor => 'ტექსტის ფერი';

  @override
  String get tplTypography => 'ტიპოგრაფია';

  @override
  String get tplWeightBold => 'მსხვილი';

  @override
  String get tplWeightLight => 'ღია';

  @override
  String get tplWeightMedium => 'საშუალო';

  @override
  String get tplWeightRegular => 'ჩვეულებრივი';

  @override
  String get tplWeightThin => 'თხელი';

  @override
  String get unitDays => 'დღე';

  @override
  String get unitMonths => 'თვე';

  @override
  String get unitWeeks => 'კვირა';

  @override
  String get vaultCategoryContract => 'ხელშეკრულება';

  @override
  String get vaultCategoryIdCopy => 'პირადობა/ასლი';

  @override
  String get vaultCategoryInsurance => 'დაზღვევა';

  @override
  String get vaultCategoryInvoice => 'ინვოისი';

  @override
  String get vaultCategoryOther => 'სხვა';

  @override
  String get vaultCategoryWarranty => 'გარანტია';

  @override
  String get vaultCreateImportFile => 'ფაილის იმპორტი';

  @override
  String get vaultCreateImportFileSubtitle =>
      'არსებული ფაილი (PDF, სურათი, ტექსტი …) სეიფში ჩადეთ';

  @override
  String get vaultCreateNewTextDoc => 'ახალი ტექსტური დოკუმენტი';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'რედაქტორში წერეთ — ფორმატირებით, ცხრილებითა და სურათებით, ნებისმიერ დროს ხელახლა რედაქტირებადი';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · შეწყვეტა არაუგვიანეს $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · მთავრდება $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · შეხსენება ჩართულია';

  @override
  String get vaultDocumentFab => 'დოკუმენტი';

  @override
  String get vaultEmergencyTileSubtitle =>
      'საგანგებო მონაცემები დასაბეჭდი PDF-ის სახით';

  @override
  String get vaultEmptyCategory => 'ამ კატეგორიაში დოკუმენტები არ არის.';

  @override
  String get vaultEmptyDocuments =>
      'სეიფში დოკუმენტები ჯერ არ არის.\nდოკუმენტები ფაილის არჩევით იმპორტირდება და მოწყობილობაზე რჩება.';

  @override
  String get vaultFilterAll => 'ყველა';

  @override
  String get vaultNotes => 'შენიშვნები';

  @override
  String get vaultNotificationsNotAllowed =>
      'შეტყობინებები დაშვებული არ არის — ვადა აპში ხილული რჩება, მაგრამ შეხსენება არ მოვა.';

  @override
  String get vaultPdfToolsTile => 'PDF ინსტრუმენტები';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'გაერთიანება, შეკუმშვა, ხელმოწერის ჩასმა, ნამდვილი დაფარვა';

  @override
  String get vaultSaving => 'ინახება …';

  @override
  String get vaultShare => 'გაზიარება';

  @override
  String get vaultStatus => 'სტატუსი';

  @override
  String get vaultSubsTileSubtitle =>
      'თვიური/წლიური ხარჯები და შეწყვეტის ვადები';

  @override
  String get vaultTitle => 'სეიფი და ვადები';

  @override
  String get vaultTitleRequired => 'გთხოვთ, შეიყვანოთ სათაური';

  @override
  String get vaultUnitLabel => 'ერთეული';

  @override
  String get csvAddColumn => 'სვეტის დამატება';

  @override
  String get csvAddRow => 'სტრიქონის დამატება';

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

    return 'უჯრა $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'სვეტის წაშლა';

  @override
  String get csvDeleteRow => 'სტრიქონის წაშლა';

  @override
  String get csvEditorTitle => 'ცხრილის რედაქტორი';

  @override
  String get csvExportCsv => 'CSV-ად ექსპორტი';

  @override
  String get csvExportPdf => 'PDF-ად ექსპორტი';

  @override
  String get csvFilterHint => 'ფილტრი (სტრიქონების გაფილტვრა)';

  @override
  String get csvFormulaHint =>
      'შენიშვნა: შიგთავსი, რომელიც იწყება =, +, - ან @-ით, ექსპორტისას ტექსტად ნეიტრალიზდება.';

  @override
  String get csvFormulaWarning =>
      'ზოგიერთი უჯრა იწყება =, +, - ან @-ით. შენახვისა და ექსპორტისას ისინი ტექსტად ნეიტრალიზდება, რათა ცხრილების პროგრამებმა ისინი ფორმულებად არ შეასრულონ.';

  @override
  String get csvFormulaWarningTitle => 'ფორმულების დაცვა აქტიურია';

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

    return 'გამყოფი: $delimiter · კოდირება: $encoding · $rowsString სტრიქონი · $colsString სვეტი';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'წინასწარი ნახვა შეზღუდულია პირველი $countString სტრიქონით.';
  }

  @override
  String get csvSortAsc => 'დახარისხება ზრდადობით';

  @override
  String get csvSortDesc => 'დახარისხება კლებადობით';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'ცხრილს აქვს $cellsString უჯრა — რედაქტორი მხარს უჭერს მაქსიმუმ $maxString უჯრას.';
  }

  @override
  String get docEditRaw => 'ნედლი ტექსტის რედაქტირება';

  @override
  String get docFind => 'ძიება';

  @override
  String get docFindHint => 'საძიებო ტექსტი';

  @override
  String get docFindNext => 'შემდეგი';

  @override
  String get docFindPrevious => 'წინა';

  @override
  String get docNoMatches => 'შესაბამისობა არ მოიძებნა';

  @override
  String get docReplace => 'ჩანაცვლება';

  @override
  String get docReplaceAll => 'ყველას ჩანაცვლება';

  @override
  String get docReplaceHint => 'ჩანაცვლება';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'შესრულდა $countString ჩანაცვლება.';
  }

  @override
  String get docxStructExportDocx => 'DOCX-ად ექსპორტი';

  @override
  String get docxStructExportPdf => 'PDF-ად ექსპორტი';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'სათაური $levelString';
  }

  @override
  String get docxStructHint =>
      'შეეხეთ ბლოკს მისი ტექსტის რედაქტირებისთვის. ფორმატირება და სურათები შენარჩუნდება.';

  @override
  String get docxStructListItem => 'სიის ელემენტი';

  @override
  String get docxStructParagraph => 'აბზაცი';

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

    return 'ცხრილი ($rowsString სტრიქონი, $colsString სვეტი)';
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

    return 'უჯრა $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'სტრუქტურის რედაქტორი';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'დოკუმენტს აქვს $paragraphsString აბზაცი — სტრუქტურის რედაქტორი მხარს უჭერს მაქსიმუმ $maxString აბზაცს.';
  }

  @override
  String get errCsvUnclosedQuote => 'CSV ფაილი შეიცავს დაუხურავ ბრჭყალს.';

  @override
  String get errTextOddUtf16Length =>
      'ტექსტური ფაილი დაზიანებულია (ბაიტების კენტი რაოდენობა UTF-16-ისთვის).';

  @override
  String get errZipEntryTooLarge => 'არქივის ერთი ჩანაწერი ძალიან დიდია.';

  @override
  String get errZipInvalid => 'არქივი არ არის სწორი ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'არქივს აქვს საეჭვო შეკუმშვის კოეფიციენტი და უარყოფილია.';

  @override
  String get errZipTooLarge => 'არქივი საერთოდ ძალიან დიდია.';

  @override
  String get errZipTooManyEntries => 'არქივი შეიცავს ძალიან ბევრ ჩანაწერს.';

  @override
  String get errZipUnsafeName =>
      'არქივი შეიცავს ფაილის სახიფათო სახელს და უარყოფილია.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'კოდირება: $encoding · სტრიქონის დასასრული: $lineEnding · ვერსია $versionString';
  }

  @override
  String get extDocImportedLabel => 'იმპორტირებული';

  @override
  String get extDocLegacyFormat =>
      'ეს მოძველებული ფორმატი (.doc/.odt) მხოლოდ შენახვა და გაზიარება შეიძლება. მის რედაქტირებისთვის ჯერ გადაიყვანეთ თანამედროვე ფორმატში (მაგ. DOCX).';

  @override
  String get extDocLegacyTitle => 'მოძველებული ფორმატი — მხოლოდ ნახვა';

  @override
  String get extDocOpenEditor => 'რედაქტორში გახსნა (კოდირება შენარჩუნდება)';

  @override
  String get extDocProvenanceTitle => 'წარმოშობა';

  @override
  String get extDocReadFailed => 'ფაილის წაკითხვა ვერ მოხერხდა.';

  @override
  String get extDocRedo => 'გამეორება';

  @override
  String get extDocSaveBackFailed =>
      'ორიგინალში დაბრუნებით შენახვა ვერ მოხერხდა — სეიფის ასლი შენახულია.';

  @override
  String get extDocSaveBackNoGrant =>
      'ორიგინალზე ჩაწერის ნებართვა არ არის — სეიფის ასლი შენახულია.';

  @override
  String get extDocSaveToOriginal => 'ორიგინალში შენახვა';

  @override
  String get extDocSavedToOriginal => 'შენახულია ორიგინალსა და სეიფში.';

  @override
  String get extDocTooLarge => 'ფაილი ძალიან დიდია გასახსნელად.';

  @override
  String get extDocTooLargeForEditor => 'ფაილი ძალიან დიდია რედაქტორისთვის.';

  @override
  String get extDocUndo => 'გაუქმება';

  @override
  String get extDocUnsupported =>
      'ეს ფორმატი მხოლოდ შენახვა და გაზიარება შეიძლება.';

  @override
  String get extDocVersionLabel => 'ვერსია';
}
