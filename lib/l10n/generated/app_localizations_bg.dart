// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get add => 'Добавяне';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' За $countString предаване(я) няма налични хешове на компоненти (стари данни) — там важи само общият резултат на веригата.';
  }

  @override
  String auditChainDeviating(String list) {
    return 'Отклоняване на компонента(а): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Предаването $label ($id): веригата не съвпада.';
  }

  @override
  String get auditChainNone =>
      'Няма подписани разпращания, които да проверите.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Всички $totalString подписани предавания са проверени (хешът на веригата и, където има такива, хешовете на компонентите съвпадат).';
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

    return '$okString от $totalString подписани предавания са проверени, $failuresString с отклонение/грешка. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString подписано предаване(а) на разположение, но проверката не е била налична в този контекст.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Предаване на $id: проверката не е успешна ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Проверката на целостта не може да бъде извършена ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Освен това $countString нарушение(я) на външен ключ (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'Проверката на целостта на PRAGMA не върна резултат.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA почтеност проверка: Няма нарушения. Шама версия $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      'Моля, върнете резервно копие от непокътнат файл.';

  @override
  String auditDbViolations(String violations) {
    return 'Докладвана проверка на целостта на PRAGMA: $violations';
  }

  @override
  String get auditFilesClean => 'Няма осиротели и липсващи файлове.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString запис/вписване в базата данни без файл (липсващ): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString сиракиран файл(а) без запис в базата данни.';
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

    return '$onDiskString файл(а) в медийната папка, $referencedString реферирани пътища, $thumbnailsString миниатюра(и) (производни, без собствена препратка).';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ред(а) от индекса се отнасят до записи, които вече не съществуват (възможни са остарели резултати от търсене).';
  }

  @override
  String get auditFtsIntegrityError => 'Командата на FTS5 е докладвала грешка.';

  @override
  String get auditFtsIntegrityOk =>
      'Командата „integrity-check“ на FTS5 завърши успешно (вътрешната структура на индекса е OK).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Командата FTS5 не се поддържа от версията на SQLite, вместо това бе проверено референтното сравнение по-долу.';

  @override
  String get auditFtsMissing =>
      'Таблицата FTS5 не съществува. Търсенето на пълен текст се връща към по-бавното търсене на продукти.';

  @override
  String get auditFtsNoDangling =>
      'Не редове индекс се отнасят до изтрити записи.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Редове на индекса: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Всички $totalString файлове със съхранен хеш са проверени (не е необходимо намаляване на пробите).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString файл(а) НЕ съответстват на записания хеш или липсват: $list';
  }

  @override
  String get auditHashesNone =>
      'Няма файлове със съхранен SHA-256 на разположение, нищо за проверка.';

  @override
  String get auditHashesOkSuffix => 'Всичко е проверено.';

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

    return 'Проба от $checkedString файлове (на $totalString файлове със съхранен хеш; ограничена до $limitString поради причини за изпълнение, селекция в ред на пътя . . . останалите $restString файлове не са били част от пробата).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Принудителен офлайн режим“ е ВКЛЮЧЕН: проверката за актуализации е напълно блокирана; изобщо не се осъществява достъп до интернет.';

  @override
  String get auditOfflineNotForced =>
      '„Принудителен офлайн режим“ е ИЗКЛЮЧЕН: единственото използване на мрежата от приложението остава незадължителната проверка за актуализации; всички функции работят офлайн.';

  @override
  String get auditPermBootPurpose =>
      'Пренасрочване на напомнянията след рестартиране на устройството.';

  @override
  String get auditPermCameraPurpose => 'QR сканиране и снимки в приложението.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString разрешения са декларирани в манифеста.';
  }

  @override
  String get auditPermInternetPurpose =>
      'Само за проверка на актуализацията (малък файл версия).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Не може да се проверява индивидуално в работно време (не е наличен механизъм) само деклариран.';

  @override
  String get auditPermNotificationsPurpose =>
      'Местни напомняния за крайни срокове.';

  @override
  String get auditPermRuntimeDenied =>
      'Състояние на времето: НЕ е предоставено.';

  @override
  String get auditPermRuntimeGranted =>
      'Състояние на времето за излитане: дадено.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Тук не може да се търси време за бягане.';

  @override
  String get auditPermRuntimeUnknown =>
      'Не може да бъде определен статусът на времето за излитане.';

  @override
  String get auditPermVibratePurpose => 'Вибрация за уведомления.';

  @override
  String get auditReasonHashDiffers => 'Хешът се различава.';

  @override
  String get auditReasonMissing => 'Липсва файл';

  @override
  String get auditReasonUnreadable => 'Нечетимо';

  @override
  String get auditSourceDefectPhoto => 'Дефектна снимка';

  @override
  String get auditSourceMeterPhoto => 'Снимка на метрото';

  @override
  String get auditSourceMoveCasePhoto => 'Връщане/повреждане на снимката';

  @override
  String get auditSourceSignature => 'Скрит подпис (SVG)';

  @override
  String get auditSourceVaultDocument => 'Документ за заминаване';

  @override
  String get auditTitleDbIntegrity => 'Цялостна база данни';

  @override
  String get auditTitleFileHashes => 'Досиета (SHA-256)';

  @override
  String get auditTitleFiles => 'Сравнение на файловете';

  @override
  String get auditTitleFts => 'Индекс на търсене (FTS5)';

  @override
  String get auditTitleHashChain => 'Вериги от подписани доставки';

  @override
  String get auditTitleOfflineMode => 'Режим \"изключен\"';

  @override
  String get auditTitlePermissions => 'Разрешения';

  @override
  String get auditTitleUpdateCheck => 'Последна проверка за актуализация';

  @override
  String get auditUpdateNotStored =>
      'Не се съхранява: приложението в момента не съхранява постоянно времето и резултатът от проверката за актуализацията е видим само по време на текущата сесия в Настройките ( Следователно по-ранно време не може да бъде показано.';

  @override
  String get backup => 'Резервно копие';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString записи',
      one: '1 запис',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Моля потвърдете по-долу: изгубена парола = изгубено резервно копие.';

  @override
  String get backupContinue => 'Продължение';

  @override
  String get backupContinueWithout => 'Продължете без';

  @override
  String get backupCreateFull => 'Създаване на кодирано пълно архивиране';

  @override
  String get backupCreatePartial => 'Създаване на кодирано частично архивиране';

  @override
  String get backupEnterPasswordFirst =>
      'Моля, въведете първо резервната парола.';

  @override
  String get backupExportCancelled =>
      'Резервното копие е в папката на приложението (експортирането е отменено).';

  @override
  String get backupFailed => 'Грешка при архивиране';

  @override
  String get backupFreeSpaceNote =>
      'Преди да го създадете, проверете дали има достатъчно свободно място в местоназначението — свободното място не може да бъде надеждно проверено от приложението.';

  @override
  String get backupFromNewerVersion =>
      'Това резервно копие идва от по-нова версия на приложението. Моля, първо актуализирайте приложението — нищо не е променено.';

  @override
  String get backupFullSelectionNote =>
      'Всички избрани области: ще бъде създадено пълно резервно копие.';

  @override
  String get backupLoadingOverview => 'Четене на инвентара ...';

  @override
  String get backupLossCheckbox =>
      'Разбирам: ако загубя паролата, резервното копие е загубено завинаги.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor не съхранява нищо на сървъри. Шифрованото резервно копие е единствената защита. Без паролата никой не може да отвори резервното копие — дори поддръжката. Изгубена парола = изгубено резервно копие.';

  @override
  String get backupNoCloudTitle => 'Няма резервно копие в облака';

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

    return '$area: $recordsString записи, $mediaString медийни файлове ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'База данни: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Изчислено съхранение, необходимо за избора: $size (оценка)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Оценено необходимо място за избора: $size (оценка, горна граница — частичното резервно копие обикновено е по-малко)';
  }

  @override
  String get backupOverviewLoadFailed => 'Прегледът не може да бъде зареден';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Версия на приложението $appVersion · Схема на БД $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Областите $areas бяха възстановени от резервното копие. Всички останали области са непроменени. Не е необходимо рестартиране.';
  }

  @override
  String get backupPartialRestoreDoneTitle =>
      'Частично възстановяване завършено';

  @override
  String get backupPartialSelectionNote =>
      'Частично архивиране: само избраните области влизат в архива; при възстановяването всички останали области остават непроменени.';

  @override
  String get backupPasswordLabel => 'Резервна парола (мин. 10 символа)';

  @override
  String get backupPasswordRepeatLabel => 'Повторна парола';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Сила на паролата: $strengthString от 4';
  }

  @override
  String get backupPasswordsMismatch => 'Паролите не съвпадат.';

  @override
  String get backupPickFile => 'Изберете резервен файл и преглед';

  @override
  String get backupRestoreAborted =>
      'Възстановяването е отменено — нищо не е променено.';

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

    return 'Премествания: $movesString, Документи: $documentsString, Медийни файлове: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Вашите съществуващи данни не са били заменени.';

  @override
  String get backupRestoreDoneMessage =>
      'Моля, сега затворете приложението напълно и го рестартирайте, за да се отвори възстановената база данни.';

  @override
  String get backupRestoreDoneTitle => 'Възстановяването завършено';

  @override
  String get backupRestoreFullNote =>
      'Вашите текущи данни първо ще бъдат записани в папката на приложението и след това заменени с резервно копие.';

  @override
  String get backupRestoreFullTitle => 'Да се възстанови ли резервното копие?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Създадено на $createdAt\nВерсия на приложението $appVersion, схема $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Забележка: продължава без копие за безопасност.';

  @override
  String get backupRestoreOperation => 'Възстановяване';

  @override
  String get backupRestorePartialNote =>
      'Само включените области ще бъдат заменени; всички останали данни остават непроменени.';

  @override
  String get backupRestorePartialTitle =>
      'Да се възстанови ли частичното резервно копие?';

  @override
  String get backupRestorePasswordLabel => 'Парола за архивиране';

  @override
  String get backupRestoreSafetyOffer =>
      'Преди това, ще бъде предложено резервно копие на текущия инвентар.';

  @override
  String get backupRestoreScopeFull => 'Пълно архивиране';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Обхват: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Частично архивиране ($areas)';
  }

  @override
  String get backupRestoreSection => 'Възстановяване на резервно копие';

  @override
  String get backupSafetyCreated =>
      'В папката с приложенията е създадено резервно копие на текущия инвентар.';

  @override
  String get backupSafetyPasswordLabel =>
      'Парола за резервното копие за безопасност';

  @override
  String get backupSafetyText =>
      'Преди възстановяване текущите ви данни могат да бъдат записани като отделно пълно резервно копие (име на файл, съдържащо „sicherheit“). Така възстановяването може да бъде отменено.';

  @override
  String get backupSafetyTitle =>
      'Да се създаде ли резервно копие за безопасност?';

  @override
  String get backupSaveAndContinue => 'Запис и продължение';

  @override
  String get backupSaved =>
      'Резервното копие е записано. Съхранявайте файла и паролата отделно и на сигурно място.';

  @override
  String get backupSelectAreaRequired => 'Моля, изберете поне една област.';

  @override
  String get backupShared => 'Резервното копие беше споделено.';

  @override
  String get backupSignatureNote =>
      'Бележка за подписването: самото приложение не може надеждно да определи дали тази инсталация е тестова версия или редовно подписана версия. Ако тази инсталация все още е тестова версия, по-късна редовно подписана версия не може просто да се инсталира върху нея — в такъв случай първо създайте резервно копие, деинсталирайте старата версия и възстановете резервното копие в новата версия.';

  @override
  String get backupStep1Overview => 'Стъпка 1: Преглед';

  @override
  String get backupStep2Areas => 'Стъпка 2: Избор на области';

  @override
  String get backupStep3Password => 'Стъпка 3: Парола';

  @override
  String get backupStep4Create => 'Стъпка 4: Създаване и експортиране';

  @override
  String get backupTitle => 'Резервно копие и възстановяване';

  @override
  String get backupUnderstood => 'Разбрано.';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Грешна парола или повреден файл — нищо не е променено.';

  @override
  String get boxAddItem => 'Добавяне на елемент';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString позиции',
      one: '1 артикул',
    );
    return 'Кутията ще бъде изтрита завинаги с$_temp0Номерът на кутията няма да бъде използван повторно.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Изтриване на $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Изтриване на кашон';

  @override
  String get boxHistoryEmpty => 'Няма промени в статуса.';

  @override
  String get boxHistoryError => 'Историята не може да бъде заредена.';

  @override
  String get boxHistoryLoading => 'Зареждане на историята ...';

  @override
  String boxItemDeleteMessage(String name) {
    return '$name ще бъде премахнат от кутията.';
  }

  @override
  String get boxItemDeleteTitle => 'Изтриване на предмет?';

  @override
  String get boxItemDeleteTooltip => 'Изтриване на елемент';

  @override
  String boxItemDisassembly(String note) {
    return 'Разглобяване: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Разглобяване (по избор)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return 'Ширина на вратата: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Ширина на вратата (cm, по избор)';

  @override
  String get boxItemEditTitle => 'Редактиране на елемент';

  @override
  String get boxItemEditTooltip => 'Редактиране на елемент';

  @override
  String boxItemEstimatedValue(String value) {
    return '· Прогнозна стойност: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'История на състоянието';

  @override
  String get boxItemNameLabel => 'Име *';

  @override
  String get boxItemNotesLabel => 'Забележка';

  @override
  String get boxItemQuantityLabel => 'Количество';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Брой: $quantityString · Състояние: $status';
  }

  @override
  String boxItemStairs(String note) {
    return 'Стълбище/достъп: $note';
  }

  @override
  String get boxItemStairsLabel => 'Стълбище / достъп (по избор)';

  @override
  String get boxItemStatusDamaged => 'повреден';

  @override
  String get boxItemStatusMissing => 'липсва';

  @override
  String get boxItemStatusPacked => 'опакован';

  @override
  String get boxItemStatusUnpacked => 'разопакован';

  @override
  String get boxItemValueLabel => 'Прогнозна стойност (по избор)';

  @override
  String get boxItemsEmpty => 'Все още няма предмети в тази кутия.';

  @override
  String get boxItemsTotalLabel => 'Общо изчислени стойности';

  @override
  String get boxLabelField => 'Етикет';

  @override
  String get boxNotFound => 'Кутията не е намерена.';

  @override
  String get boxNotesField => 'Забележки';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Кашон $numberString';
  }

  @override
  String get boxOpenFirst => 'Първо отвори.';

  @override
  String get boxOpenFirstHint =>
      'Този кашон е необходим първи на местоназначението (значка в списъка с кашони).';

  @override
  String get boxRoomField => 'Стая на местоназначение';

  @override
  String get boxSaveButton => 'Запиши кашона';

  @override
  String get boxSavedMessage => 'Кашонът е записан.';

  @override
  String get boxSectionItems => 'Елементи';

  @override
  String get boxSegPacking => 'Опаковане';

  @override
  String get boxSegSealed => 'Запечатан';

  @override
  String get boxSegTransit => 'Транспорт';

  @override
  String get boxSegUnpacked => 'Разопакован';

  @override
  String get boxStatusHistoryTitle => 'История на състоянието на кутията';

  @override
  String get boxStatusPacking => 'се опакова';

  @override
  String get boxStatusSealed => 'Запечатан';

  @override
  String get boxStatusTransit => 'транзит';

  @override
  String get boxStatusUnpacked => 'разопакован';

  @override
  String boxTargetPrefix(String room) {
    return 'Местоназначение: $room';
  }

  @override
  String get boxTitle => 'Кашон';

  @override
  String get boxesAddLabel => 'Кашон';

  @override
  String get boxesEmpty =>
      'Още няма кутии. Създайте първата кутия . . Номерът и QR кодът се присвояват автоматично.';

  @override
  String get boxesNoOpenFirst =>
      'Няма маркирани кашони „отвори първо“. Маркировката се задава в кашона.';

  @override
  String get boxesOnlyOpenFirst => 'Само кашони „отвори първо“';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString на $totalString кутии';
  }

  @override
  String get boxesOpenFirstHint =>
      'Покажи кашоните, които се отварят първи на местоназначението';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString на $totalString кутии опаковани';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Степен на опаковане по стая на местоназначение';

  @override
  String get boxesTitle => 'Кутии';

  @override
  String get cancel => 'Отмяна';

  @override
  String get cancelPkgCreateAction => 'Създаване';

  @override
  String get cancelPkgCreateTitle => 'Създаване на пакет за прекратяване';

  @override
  String get cancelPkgDeleteMessage =>
      'Пакетът ще бъде заличен с доказателство за изпращане. Договор и прекратяване на проекта остават непокътнати.';

  @override
  String get cancelPkgDeleteTitle => 'Да се изтрие ли пакетът за прекратяване?';

  @override
  String get cancelPkgDraftDeleted => 'Проектът беше изтрит';

  @override
  String get cancelPkgEditTitle => 'Редактиране на пакет за прекратяване';

  @override
  String get cancelPkgEmpty =>
      'Все още няма пакет за прекратяване на договора.';

  @override
  String get cancelPkgFab => 'Пакет';

  @override
  String cancelPkgForTitle(String title) {
    return 'За: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Отиване към шаблони';

  @override
  String get cancelPkgIntro =>
      'Приложението не изпраща нищо. Пакетът само документира вашето собствено изпращане на прекратяване на проекта, метода на изпращане, дата и номер на проследяване на едно място.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Прекратяване: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Изпращане: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Номер за проследяване: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Пакетите за прекратяване не могат да бъдат заредени';

  @override
  String get cancelPkgNewTemplateAction =>
      'Създаване на ново прекратяване в шаблони';

  @override
  String get cancelPkgNoDraft =>
      'Все още не е наличен проект за прекратяване. Първо създайте прекратяване в Шаблони, пакетът също може да бъде създаден без проект и свързан по-късно.';

  @override
  String get cancelPkgNoSendNote =>
      'Приложението не изпраща прекратяването на пакета само документи, които са ваши.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (друг модел)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Дата на изпращане';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return 'на $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Имейл';

  @override
  String get cancelPkgSentViaLabel => 'Метод на изпращане';

  @override
  String get cancelPkgSentViaNone => 'Все още не е изпратено';

  @override
  String get cancelPkgSentViaPersonal => 'Предадено лично';

  @override
  String get cancelPkgSentViaPortal => 'Онлайн портал';

  @override
  String get cancelPkgSentViaPost => 'Поща';

  @override
  String get cancelPkgStatusAcknowledged => 'Потвърдено';

  @override
  String get cancelPkgStatusCancelled => 'Отменено';

  @override
  String get cancelPkgStatusDraft => 'Проект';

  @override
  String get cancelPkgStatusSent => 'Изпратено';

  @override
  String get cancelPkgTemplateLabel => 'Прекратяване (чернова от шаблон)';

  @override
  String get cancelPkgTitle => 'Пакет за прекратяване';

  @override
  String get cancelPkgTrackingLabel =>
      'Номер на проследяването (свободен текст, незадължителен)';

  @override
  String get cancelPkgWithoutDraft => 'Без чернова';

  @override
  String get checklistAddTask => 'Задача';

  @override
  String get checklistCategoryAdmin => 'Органи и регистрация';

  @override
  String get checklistCategoryContracts => 'Договори';

  @override
  String get checklistCategoryFinance => 'Финансиране';

  @override
  String get checklistCategoryHome => 'У дома & пакетиране';

  @override
  String get checklistCategoryOther => 'Други';

  @override
  String get checklistCustomTaskTitle => 'Потребителска задача';

  @override
  String get checklistDisclaimer =>
      'Краен срок (напр. регистрация на адрес) са обичайните стойности на пътеводителите и се различават по общинска проверка на място. Не е правен съвет.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · срок $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Няма налични задачи.';

  @override
  String get checklistFieldCategory => 'Категория';

  @override
  String get checklistFieldDescription => 'Описание';

  @override
  String get checklistFieldOffsetHelper =>
      'Например -14 = 14 дни преди, 7 = след';

  @override
  String get checklistFieldOffsetLabel => 'Дни спрямо ден на преместване';

  @override
  String get checklistFieldTitle => 'Заглавие *';

  @override
  String get checklistNoMovingDay =>
      'Не е зададен ден на преместване — крайните срокове се показват без дата. Въведете деня на преместване в преместването.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Изместване $daysString дни';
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

    return 'Напредък: $doneString на $totalString';
  }

  @override
  String get checklistTitle => 'Контролен списък';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Грешка';

  @override
  String get commonGenericError =>
      'За съжаление, това не проработи. Моля опитайте отново.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation се провали.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation не успя: $detail';
  }

  @override
  String get commonRetry => 'Опитай отново.';

  @override
  String get commonShowFullText => 'Показване на пълния текст';

  @override
  String get commonShowLess => 'Показване на по- малко';

  @override
  String commonSomethingWrong(String error) {
    return 'Нещо се обърка.\n$error';
  }

  @override
  String get composeAddPage => 'Добавяне на страница';

  @override
  String get composeCreateAndSave => 'Създаване на PDF и запис в трезора';

  @override
  String get composeCreateFailed => 'Грешка при създаване';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страници',
      one: '1 страница',
    );
    return 'PDF е създаден и записан в трезора ($_temp0, SHA-256: $hash. Тя може да бъде отворена чрез списъка с документи в екрана.';
  }

  @override
  String get composeDeleteElement => 'Изтриване на елемент';

  @override
  String get composeDeletePage => 'Изтриване на страница';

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
      other: '$countString елементи',
      one: '1 елемент',
    );
    return 'Страница $pageString с$_temp0ще бъде премахнат от състава.';
  }

  @override
  String get composeDeletePageTitle => 'Изтриване на страница?';

  @override
  String get composeEditText => 'Редактиране на текст';

  @override
  String get composeElementsHeading =>
      'Елементи на страницата (ред на изтегляне):';

  @override
  String get composeEnterTitle => 'Моля, въведете заглавие.';

  @override
  String get composeExportExtra => 'Допълнително експортиране създаден PDF';

  @override
  String get composeExportExtraSaved => 'PDF допълнително запазени.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страници',
      one: '1 страница',
    );
    return 'Запълва приблизително.$_temp0на този формат при този размер на шрифта';
  }

  @override
  String get composeFormatLabel => 'Формат:';

  @override
  String get composeFullTextExported => 'Пълният текст винаги се изнася.';

  @override
  String get composeFullTextNote =>
      'Пълният текст винаги се приема и изнася с дълъг текст, полето показва само откъс.';

  @override
  String get composeLandscape => 'Пейзаж';

  @override
  String get composeMoveUpDraw => 'Преместване нагоре';

  @override
  String get composeNewPdf => 'Нов PDF';

  @override
  String get composeNoElements =>
      'Все още няма елементи, които да добавят по-горе.';

  @override
  String get composeOverflowWarning =>
      'Внимание: текстовият блок се простира отвъд долния край на страницата. Експортът го изтегля като въведени  горно чекова позиция или размер.';

  @override
  String get composePageBack => 'Страница назад';

  @override
  String get composePageForward => 'Страница напред';

  @override
  String get composePortrait => 'Портрет';

  @override
  String get composeRedo => 'Възстановяване';

  @override
  String get composeTextBlock => 'Текстов блок';

  @override
  String get composeTextMultilineLabel => 'Текст (възможно е много линии)';

  @override
  String composeTextPreview(String preview) {
    return 'Текст: $preview';
  }

  @override
  String get composeTitleInVault => 'Заглавие в трезора';

  @override
  String get composeToggleVisibility =>
      'Показване/скриване (скритите елементи не се изнасят)';

  @override
  String get composeUndo => 'Отмяна';

  @override
  String get composeWrapNote =>
      'Текстът е увит в блока. Опаковането на PDF шрифта при износ е невалидно. Превюто може леко да се различава.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString увити линии',
      one: '1 обвита линия',
    );
    return 'Приблизително$_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Въведете разходите';

  @override
  String get costsAddItem => 'Добавяне на елемент';

  @override
  String get costsAddLabel => 'Разходи';

  @override
  String costsBudget(String amount) {
    return 'Бюджет: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Бюджет, надхвърлян от $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (разлика: B- A)';
  }

  @override
  String get costsCompareLoading => 'Зареждане на сравнението …';

  @override
  String get costsCompareTitle => 'Сравнение на сценариите';

  @override
  String get costsCreate => 'Създаване';

  @override
  String get costsCreateScenario => 'Създаване на сценарий';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Записът „$title“ ще бъде изтрит.';
  }

  @override
  String get costsDeleteEntryTitle => 'Изтриване на запис?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Сценарият „$name“ ще бъде изтрит с всички позиции.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Изтриване на сценарий?';

  @override
  String get costsDeleteScenarioTooltip => 'Изтриване на сценарий';

  @override
  String get costsEmpty =>
      'Все още няма записани разходи. Въведете движещите се разходи тук с разписка снимка, ако има такава.';

  @override
  String get costsFieldAmount => 'Размер (разходи)';

  @override
  String get costsFieldAmountPlain => 'Сума';

  @override
  String get costsFieldDate => 'Дата';

  @override
  String get costsFieldKind => 'Тип';

  @override
  String get costsFieldName => 'Име *';

  @override
  String get costsFieldTitle => 'Описание *';

  @override
  String costsIncome(String amount) {
    return 'Доход: $amount';
  }

  @override
  String get costsInvalidAmount => 'Моля, въведете валидна сума.';

  @override
  String get costsItemDeleteTooltip => 'Изтриване на елемент';

  @override
  String get costsItemsError => 'Позициите не можаха да бъдат заредени.';

  @override
  String get costsLoading => 'Зареждане ...';

  @override
  String get costsNoBudget =>
      'Не е зададен бюджет — въведете бюджет в преместването, за да видите лентата за напредък.';

  @override
  String get costsNoReceipt => 'Няма квитанция.';

  @override
  String get costsOnlyInA => 'само в А';

  @override
  String get costsOnlyInB => 'само в Б';

  @override
  String get costsReceiptButton => 'Разписка';

  @override
  String get costsReceiptPresent => 'Има снимка на разписката';

  @override
  String get costsScenarioA => 'Сценарий А';

  @override
  String get costsScenarioAlternative => 'Алтернативен сценарий';

  @override
  String get costsScenarioB => 'Сценарий Б';

  @override
  String get costsScenarioEstimate => 'Оценка на разходите';

  @override
  String get costsScenarioInvoice => 'Фактура';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сценария',
      one: '1 сценарий',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Сравнете оценка, фактура и алтернативи';

  @override
  String get costsScenariosTitle => 'Сценарии за разходи';

  @override
  String get costsSumLabel => 'Общо';

  @override
  String get costsTitle => 'Разходи и бюджет';

  @override
  String costsTotalExpenses(String amount) {
    return 'Общо разходи: $amount';
  }

  @override
  String get costsTotalLabel => 'Общо';

  @override
  String get customRemindersBody =>
      'Местни уведомления преди датата на прекратяване или края на договора. Празни = няма потребителски напомняния.';

  @override
  String get customRemindersEmpty => 'Без напомняния по поръчка.';

  @override
  String get customRemindersTitle => 'Потребителски напомняния';

  @override
  String get dashboardActiveMove => 'Активно преместване';

  @override
  String get dashboardBackupOld =>
      'Последното резервно копие е на повече от 30 дни.';

  @override
  String get dashboardBackupWarning =>
      'Без резервно копие данните ви ще бъдат загубени, ако загубите устройството си. Създаване на кодирано .utvault архивиране.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Прекратяване: $title';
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

    return 'Контролен списък: завършени $doneString от $totalString';
  }

  @override
  String get dashboardLastHandover => 'Последно предаване';

  @override
  String dashboardMovingDay(String date) {
    return 'Ден на преместване: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Следващи срокове';

  @override
  String get dashboardNoActiveMove => 'Няма активно преместване';

  @override
  String get dashboardNoActiveMoveHint =>
      'Създайте преместване, за да използвате кашони и контролния списък.';

  @override
  String get dashboardNoBackupYet => 'Все още не е създадено резервно копие';

  @override
  String get dashboardNoDeadlines => 'Без крайни срокове.';

  @override
  String get dashboardNoHandover => 'Все още няма предаване.';

  @override
  String get dashboardSignedSuffix => '· подписано';

  @override
  String get dashboardTagline =>
      'Всичко на това устройство — без акаунт, без мрежа.';

  @override
  String get dashboardVaultCardText =>
      'Документи, абонаменти с прогнози за разходите и картата за спешни случаи ще намерите в раздела „Трезор“.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'срок след $daysString дни';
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
      other: 'Краен срок премина ($daysString преди дни)',
      one: 'Крайният срок изтече преди 1 ден.',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'срок днес';

  @override
  String get deadlineTomorrow => 'срок утре';

  @override
  String get defectsFirstRecorded => 'първи запис';

  @override
  String get defectsHeader => 'Дефекти с времето';

  @override
  String get defectsNoPhotos => 'Няма снимки.';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString записи',
      one: '1 запис',
    );
    return '$_temp0, първи $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Снимка $date · Хеш $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Състояние на стаята: $condition · Тежест: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Състояние на стаите във времето';

  @override
  String get defectsSeverityMajor => 'сериозен';

  @override
  String get defectsSeverityMinor => 'незначителен';

  @override
  String get defectsTimelineEmpty =>
      'Няма дефекти в предаването на апартамента.';

  @override
  String get defectsTimelineTitle => 'Хронология на дефектите';

  @override
  String get delete => 'Изтриване';

  @override
  String get depositAdd => 'Депозит';

  @override
  String get depositAmountLabel => 'Сума на депозита *';

  @override
  String get depositCreateTitle => 'Създаване на депозит';

  @override
  String get depositDeadlineKindReturn => 'Връщане на депозита';

  @override
  String get depositDeadlineKindUtilities =>
      'Равносметка за допълнителни разходи';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Сроковете, въведени тук, идват от теб. Приложението само ви напомня за тях  го не проверява никаква правна позиция и дава никакъв правен съвет.';

  @override
  String get depositDeadlinesOwnTitle =>
      'Краен срок са вашите собствени записи';

  @override
  String depositDeleteMessage(String amount) {
    return 'Входът за депозит за $amount ще бъде изтрит със своите линкове за документи. Самите свързани документи остават в трезора.';
  }

  @override
  String get depositDeleteTitle => 'Изтриване на депозит?';

  @override
  String get depositDeleted => 'Депозитът е изтрит.';

  @override
  String get depositEditTitle => 'Редактиране на депозит';

  @override
  String get depositEmpty =>
      'Все още няма записан депозит.\nВъведете сумата, състоянието на плащане и крайните си срокове — приложението ще ви напомни.';

  @override
  String depositHandoverLine(String address) {
    return 'Предаване: $address';
  }

  @override
  String get depositHint =>
      'Забележка: крайните срокове са ваши собствени записи. Приложението само ви напомня за тях и не дава правни съвети.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Свързани документи: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Свързани документи на трезора';

  @override
  String get depositMemoTitle => 'Депозитна бележка';

  @override
  String get depositNextDeadline => 'Следващ срок';

  @override
  String get depositNoVaultDocs =>
      'Няма документи в трезора. Първо създайте напр. депозитната разписка в трезора.';

  @override
  String get depositNotSet => 'Не е зададен';

  @override
  String get depositNotesLabel => 'Забележки';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Просрочено от $daysString дни',
      one: 'Просрочено с 1 ден',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Платена сума (по избор)';

  @override
  String depositPaymentLine(String status) {
    return 'Плащане: $status';
  }

  @override
  String get depositPaymentOpen => 'отворен';

  @override
  String get depositPaymentPaid => 'платен изцяло';

  @override
  String get depositPaymentPartial => 'частично платен';

  @override
  String get depositPaymentStatusLabel => 'Статус на плащане';

  @override
  String get depositRemoveDeadline => 'Премахване на крайния срок';

  @override
  String get depositReturnDueLabel => 'Краен срок за връщане (собствен запис)';

  @override
  String depositReturnDueLine(String date) {
    return 'Възстановяване по $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Възстановяване: $status';
  }

  @override
  String get depositReturnOpen => 'отворен';

  @override
  String get depositReturnPartial => 'частично върнат';

  @override
  String get depositReturnReturned => 'върнат изцяло';

  @override
  String get depositReturnStatusLabel => 'Състояние на възстановяване';

  @override
  String get depositReturnWithheld => 'задържан';

  @override
  String get depositReturnedAmountLabel => 'Погасена сума (по избор)';

  @override
  String get depositSaved => 'Депозитът е записан.';

  @override
  String depositTileTitle(String amount) {
    return 'Депозит: $amount';
  }

  @override
  String get depositTitle => 'Депозит';

  @override
  String get depositUtilitiesDueLabel =>
      'Краен срок за равносметката за допълнителни разходи (собствен запис)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Равносметка за допълнителни разходи до: $date';
  }

  @override
  String get diffValueNo => 'Не.';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Редове $countString',
      one: '1 ред',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'избран';

  @override
  String get diffValueYes => 'Да.';

  @override
  String get docAddTitle => 'Добавяне на документ';

  @override
  String get docAddedLabel => 'Добавяне';

  @override
  String get docCategory => 'Категория';

  @override
  String get docContractEndLabel => 'Краен/краен срок на договора';

  @override
  String docDeleteMessage(String title) {
    return 'Документът „$title“ и неговият файл ще бъдат изтрити от трезора.';
  }

  @override
  String get docDeleteTitle => 'Изтриване на документ?';

  @override
  String get docDocxSaved => 'Документът е записан.';

  @override
  String get docDocxTextLevelText =>
      'Промененият текст приема форматирането на първия абзац (run). Таблиците и изображенията остават непроменени, но не могат да се редактират. Преди записване приложението проверява резултата, като го прочита отново.';

  @override
  String get docDocxTextLevelTitle => 'Текстово ниво на документа Word';

  @override
  String get docDocxViewSubtitle =>
      'Показани са параграфите от документа. Чрез редактиране на текст (икона от молив в горната част) може да се промени параграфът текстове; таблици и изображения остават непроменени, но не могат да бъдат редактирани.';

  @override
  String get docDocxViewTitle => 'Текстов изглед на документа Word';

  @override
  String get docEditImage => 'Редактиране на изображение';

  @override
  String get docEditInEditorTooltip => 'Редактиране в редактор';

  @override
  String get docEditMetadataTooltip => 'Редактиране на метаданни';

  @override
  String get docEditText => 'Редактиране на текст';

  @override
  String get docEditWordText => 'Редактиране на текст';

  @override
  String get docEmptyDocument => '(Празен документ)';

  @override
  String get docEmptyParagraphHint =>
      'Тук може да се вмъкне текст на празен параграф.';

  @override
  String get docExportAsDocx => 'Експортиране като DOCX';

  @override
  String get docExportAsMarkdown => 'Експортиране като Markdown';

  @override
  String get docExportAsPdf => 'Експортиране като PDF';

  @override
  String get docExportCancelled => 'Експортирането е отменено.';

  @override
  String get docExportOperation => 'Експортиране';

  @override
  String docExportSaved(String fileName) {
    return 'Експортиране: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Експортиране ще бъде споделено: $fileName';
  }

  @override
  String get docExportTooltip => 'Експортиране';

  @override
  String get docFallbackTitle => 'Документ';

  @override
  String get docFileLoadFailed => 'Файлът не може да бъде зареден';

  @override
  String get docFileReplaced => 'Файлът е заменен';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Файлът е заменен: $size';
  }

  @override
  String get docFileSaved => 'Файлът е записан.';

  @override
  String get docGuaranteeHint =>
      'Забележка: датата на гаранцията е вашият собствен вход / оценка. Приложението не знае правното положение във вашия индивидуален случай  го прави не правен съвет и не е проверен срок.';

  @override
  String get docGuaranteeUntilLabel =>
      'Гаранцията приключва на (собствено влизане)';

  @override
  String get docImageCannotShow => 'Изображението не може да бъде показвано';

  @override
  String get docImageFallbackTitle => 'Изображение';

  @override
  String get docImageMissing => 'Липсващо изображение в папката с приложения';

  @override
  String get docImageNotLoaded =>
      'Това изображение не е заредено (няма мрежови изображения в приложението).';

  @override
  String get docImportAnyFile =>
      'Импортирайте всеки файл (само за съхранение/споделяне)';

  @override
  String get docImportFileLabel => 'Импортиране на файл (PDF/image/text/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Файлът не е валиден текстов файл UTF-8 и не може да бъде редактиран.';

  @override
  String get docInvalidUtf8View =>
      'Файлът не е валиден текстов файл UTF-8 и не може да бъде показан.';

  @override
  String get docLinkCreateAction => 'Връзка';

  @override
  String get docLinkCreateTitle => 'Създаване на връзка';

  @override
  String get docLinkDeleteMessage =>
      'Връзката ще бъде премахната. Самите документи остават в трезора.';

  @override
  String get docLinkDeleteTitle => 'Изтриване на линк?';

  @override
  String get docLinkDeleteTooltip => 'Изтриване на линк';

  @override
  String get docLinkDeletedDocument => 'Заличен документ';

  @override
  String get docLinkFab => 'Връзка';

  @override
  String get docLinkKindLabel => 'Тип';

  @override
  String get docLinkLabelHint => 'напр. допълнение No 2';

  @override
  String get docLinkLabelOptional => 'Етикет (по избор)';

  @override
  String get docLinkLoadFailed => 'Връзките не могат да бъдат заредени';

  @override
  String get docLinkNoSecondDocument =>
      'В трезора все още няма втори документ, с който този документ да бъде свързан.';

  @override
  String get docLinkRelationCancellation => 'Прекратяване';

  @override
  String get docLinkRelationInvoice => 'Фактура';

  @override
  String get docLinkRelationRelated => 'Друго позоваване';

  @override
  String get docLinkRelationSupplement => 'Допълнение / Добавяне';

  @override
  String get docLinkTargetLabel => 'Относно документа';

  @override
  String get docLinksEmpty =>
      'Все още няма връзки.\nСвържете този документ, например със своята добавка, свързаното с него прекратяване или фактура.';

  @override
  String get docLinksIncoming => 'е посочено от';

  @override
  String get docLinksIntro =>
      'Семейното дърво показва кои документи принадлежат заедно, например договор, допълнение, прекратяване и фактура.';

  @override
  String get docLinksNotOpened =>
      'Връзките не са отворени. Приложението работи изцяло офлайн.';

  @override
  String get docLinksOutgoing => 'Отнася се до';

  @override
  String get docLinksTitle => 'Семейно дърво по договор';

  @override
  String get docLinksTooltip => 'Договорно семейно дърво (връзки)';

  @override
  String get docLoadFailed => 'Документът не може да бъде зареден';

  @override
  String get docMimeTypeLabel => 'Тип файл';

  @override
  String get docModifiedLabel => 'Последна промяна';

  @override
  String get docNextPage => 'Следваща страница';

  @override
  String get docNoChanges => 'Няма промени.';

  @override
  String get docNoPreviewSubtitle =>
      'Файлът се съхранява в трезора (с хеш и размер) и може да се споделя или отваря в друго приложение чрез менюто за споделяне.';

  @override
  String get docNoPreviewTitle => 'Няма преглед за този тип файлове';

  @override
  String get docNotFound => 'Документът не е открит.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Прекратете до: $deadline (край на договора: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Преди края на договора, в избраната единица.';

  @override
  String get docNoticePeriodLabel => 'Срок на предизвестие';

  @override
  String get docOcrHelper =>
      'Поставяне на текст от документа тук, така че пълно текстово търсене да го намери. Автоматичното разпознаване на текст (OCR) ще последва в по-късна версия - тя се нуждае от пакетиран модел, защото приложението не използва интернет за такива функции.';

  @override
  String get docOcrLabel => 'Разпознат текст (по избор)';

  @override
  String get docOpenInRichEditorTooltip => 'Отваряне в богат текстов редактор';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Страница $pageString на $totalString';
  }

  @override
  String get docPageRenderFailed => 'Страницата не можа да бъде изобразена.';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Абзац $indexString';
  }

  @override
  String get docPrevPage => 'Предишна страница';

  @override
  String get docPreview => 'Преглед';

  @override
  String get docRawText => 'Суров текст';

  @override
  String get docReminderActivate => 'Активиране на напомнянето';

  @override
  String get docReminderSubtitle =>
      'Местното уведомление преди крайния срок (по подразбиране 14 и 3 дни преди това може да бъде променено в Настройките). Прилага се със същите срокове на изпълнение и към датата на гаранцията и датата на гаранцията.';

  @override
  String get docRichReadError =>
      'Богатият текстов документ не може да бъде прочетен.';

  @override
  String get docShareOpenOtherApp => 'Споделяне / отваряне в друго приложение';

  @override
  String get docShow => 'Показване';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Размер';

  @override
  String get docStatusActive => 'Активно';

  @override
  String get docStatusArchived => 'Архивиране';

  @override
  String get docStatusCancelled => 'Прекратен';

  @override
  String get docStatusHelper =>
      'Прекратените и архивираните документи вече не задействат напомняния.';

  @override
  String get docTableAddColumn => 'Колона';

  @override
  String get docTableAddRow => 'Ред';

  @override
  String get docTableApply => 'Прилагане';

  @override
  String get docTableCellHint => 'Клетка';

  @override
  String get docTableEditTitle => 'Редактиране на таблица';

  @override
  String get docTableFirstRowHeader => 'Първи ред е заглавен ред';

  @override
  String get docTableHeaderHint => 'Заглавна част';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Премахване на колона $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Премахване на ред $indexString';
  }

  @override
  String get docTextHint => 'Текст на документа';

  @override
  String get docTitleLabel => 'Заглавие *';

  @override
  String get docTitlePlain => 'Заглавие';

  @override
  String get docUnknown => 'неизвестно';

  @override
  String get docWarrantyUntilLabel => 'Гаранцията свършва.';

  @override
  String get done => 'Готово.';

  @override
  String get edit => 'Редактиране';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString символи',
      one: '1 знак',
    );
    return '$_temp0· Пълният текст винаги се приема и изнася.';
  }

  @override
  String get editorConvertNote =>
      'Текстът се приема изцяло и се запазва като нов богат текстов документ.';

  @override
  String get editorDiscard => 'Изхвърляне';

  @override
  String get editorDiscardBody => 'Документът е променен, но не е записан.';

  @override
  String get editorDiscardTitle => 'Изхвърляне на промените?';

  @override
  String get editorEditDocument => 'Редактиране на документ';

  @override
  String get editorEditTable => 'Редактиране на таблица';

  @override
  String get editorExportDocx => 'Експортиране като DOCX';

  @override
  String get editorExportMarkdown => 'Експортиране като марка';

  @override
  String get editorExportOp => 'Експортиране';

  @override
  String get editorExportPdf => 'Експортиране като PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Експортиране: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Експортиране ще бъде споделено: $fileName';
  }

  @override
  String get editorExportTooltip => 'Експортиране';

  @override
  String get editorFontHuge => 'Много голям';

  @override
  String get editorFontLarge => 'Големи';

  @override
  String get editorFontMonospace => 'Монопространство';

  @override
  String get editorFontSerif => 'Серифен';

  @override
  String get editorFontSmall => 'Малък';

  @override
  String get editorImageMissing =>
      'Липсващо изображение в папката с приложения';

  @override
  String get editorImageNotDisplayable =>
      'Изображението не може да бъде показвано';

  @override
  String get editorImageUnreadable => 'Изображението не може да бъде прочетено';

  @override
  String get editorInsertImage => 'Вмъкване на изображение';

  @override
  String get editorInsertTable => 'Вмъкване на таблица';

  @override
  String get editorKeepEditing => 'Продължаване на редактирането';

  @override
  String get editorLinksOffline =>
      'Връзките не са отворени. Приложението работи изцяло офлайн.';

  @override
  String get editorLoadFailed => 'Документът не може да бъде зареден';

  @override
  String get editorNewDocument => 'Нов документ';

  @override
  String get editorNotRichText =>
      'Настоящият документ не е богат текстов документ или е изтрит.';

  @override
  String get editorNotUtf8 =>
      'Файлът не е валиден текстов файл UTF-8 и не може да бъде преобразуван.';

  @override
  String get editorOpenInEditor => 'Отваряне в редактор';

  @override
  String get editorPlaceholder => 'Запис на текст ...';

  @override
  String get editorSaved => 'Документът е записан.';

  @override
  String get editorSaving => 'Спасяване...';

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

    return 'Таблица $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Таблицата не може да бъде прочетена';

  @override
  String get editorTitleLabel => 'Заглавие';

  @override
  String get emergencyAllergiesLabel => 'Алергии / непоносимости';

  @override
  String get emergencyBloodTypeLabel => 'Кръвна група';

  @override
  String get emergencyContact1Label =>
      'Контакт за спешни случаи 1 (име, телефон)';

  @override
  String get emergencyContact2Label =>
      'Контакт за спешни случаи 2 (име, телефон)';

  @override
  String get emergencyContactsOnlySubject =>
      'Карта за спешни случаи — само контакти за спешни случаи';

  @override
  String get emergencyContactsOnlyText =>
      'Създава намалена карта за споделяне, която съдържа само името и двата спешни контакта - няма кръвна група, няма лекарства, няма застрахователни данни.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Експортиране: само контакти за спешни случаи';

  @override
  String get emergencyInsuranceLabel => 'Здравно застраховане';

  @override
  String get emergencyMedicationsLabel => 'Лекарства';

  @override
  String get emergencyNameLabel => 'Име';

  @override
  String get emergencyNotesLabel => 'Допълнителни бележки';

  @override
  String get emergencyPdfPreviewTab => 'Преглед на PDF';

  @override
  String get emergencyPolicyNumberLabel =>
      'Номер на лицето, за което се предоставя информация';

  @override
  String get emergencySaved => 'Спешна карта запазена.';

  @override
  String get emergencySensitiveText =>
      'Картата за спешни случаи съдържа здравни данни. Тя остава на устройството само споделя PDF умишлено с доверени хора.';

  @override
  String get emergencySensitiveTitle => 'Чувствителни данни';

  @override
  String get emergencyShareContactsOnly =>
      'Споделяне само на контактите за спешни случаи като PDF';

  @override
  String get emergencySharePdfTooltip => 'Споделяне на PDF';

  @override
  String get emergencyTitle => 'Спешна карта';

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

    return 'Резервното копие идва от по-нова версия на приложението (schema $backupVersionString, подкрепена: $supportedVersionString). Моля, първо актуализирайте приложението.';
  }

  @override
  String get errCropEmpty => 'Земеделската площ е празна.';

  @override
  String get errDocxInvalidZip => 'Файлът не е валиден DOCX (ZIP дефект).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Файлът не е валиден DOCX (липсва $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Параграф $indexString не съществува (точки $totalString).';
  }

  @override
  String get errDocxUnreadable => 'DOCX документът не можа да бъде прочетен.';

  @override
  String get errDocxValidationCountChanged =>
      'Неуспешно утвърждаване: броят на параграфите се е променил.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Грешка при валидиране: параграф $indexString не е написан правилно.';
  }

  @override
  String get errElementOutsidePage => 'Елемент лежи извън страницата.';

  @override
  String get errElementSizeInvalid => 'Елементът няма валиден размер.';

  @override
  String get errFontSizePositive =>
      'Размерът на шрифта трябва да е по-голям от 0.';

  @override
  String get errHandoverNotSigned => 'Това предаване не е подписано.';

  @override
  String get errImageAspectInvalid =>
      'Съотношението на изображението е невалидно.';

  @override
  String get errImageUnreadable =>
      'Изображението не може да бъде прочетено (неизвестен или дефектен формат).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Проверката за цялост не успя: $countString снимка(и) не съответстват на записания хеш. Протоколът няма да бъде подписан.';
  }

  @override
  String get errLinkCycle =>
      'Тази връзка ще създаде цикъл в семейното дърво на договора и следователно ще бъде отхвърлена.';

  @override
  String get errLinkDocumentsMissing =>
      'И двата документа на връзката трябва да присъстват в трезора.';

  @override
  String get errLinkDuplicate => 'Тази връзка вече съществува.';

  @override
  String get errLinkSelfReference =>
      'Документът не може да се отнася до себе си.';

  @override
  String get errLinkUnknownRelation => 'Неизвестен тип връзка.';

  @override
  String get errMergeMinTwo => 'За сливане са необходими поне 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Няма страници за сливане.';

  @override
  String get errNoRedactAreas => 'Не са посочени зони за повторно действие.';

  @override
  String get errPageSizeInvalid => 'Размерът на страницата е невалиден.';

  @override
  String get errPasswordTooShort => 'Паролата трябва да е дълга поне 10 знака.';

  @override
  String get errSelectArea => 'Моля, изберете поне една област.';

  @override
  String get errSelectObjects => 'Моля, изберете поне един обект.';

  @override
  String get errSignatureNameRequired => 'Моля въведете име за подписа.';

  @override
  String get errVaultAuth => 'Грешна парола или повреден файл.';

  @override
  String get errVaultChecksumMismatch =>
      'Проверката на резервното съдържание не съвпада.';

  @override
  String get errVaultContentDamaged => 'Съдържанието на архива е повредено.';

  @override
  String get errVaultFileTooShort =>
      'Файлът е твърде кратък за резервно копие.';

  @override
  String get errVaultHeaderDamaged => 'Резервното копие е повредено.';

  @override
  String get errVaultInvalidFile => 'Не е валиден .utvault файл.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Непознат формат версия $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Неизвестен метод на KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Кариера и кандидатури';

  @override
  String get galleryAreaHousing => 'Жилище и предаване';

  @override
  String get galleryAreaLegal => 'Право и пълномощни';

  @override
  String get galleryAreaMoney => 'Пари и бизнес';

  @override
  String get galleryAreaMoving => 'Преместване';

  @override
  String get galleryAreaOther => 'Други';

  @override
  String get galleryAreaPrivate => 'Лично и тържества';

  @override
  String get galleryAreaTerminations => 'Прекратявания';

  @override
  String get galleryAreaWork => 'Работа и организация';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ ще бъде изтрит. PDF, който вече е записан в трезора, ще остане там.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Изтриване на документ?';

  @override
  String get galleryDeleteDocumentTooltip => 'Изтриване на документ';

  @override
  String get galleryDeleteDraftTitle => 'Изтриване на черновата?';

  @override
  String get galleryDeleteDraftTooltip => 'Изтриване на чернова';

  @override
  String galleryDeletePackageMessage(String title) {
    return '$title ще бъде премахнат. Запазените чернови остават непокътнати, но вече не могат да се отварят без пакета.';
  }

  @override
  String get galleryDeletePackageTitle => 'Изтриване на пакет?';

  @override
  String get galleryDeletePackageTooltip => 'Изтриване на внесен пакет';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дизайни',
      one: '1 дизайн',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Дизайн: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Документът е изтрит.';

  @override
  String get galleryHtmlTemplate => 'HTML шаблон';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF в трезора';

  @override
  String get galleryImportRejected => 'Отхвърлен внос';

  @override
  String galleryImportSuccess(String title) {
    return 'Шаблонът „$title“ е импортиран и проверен.';
  }

  @override
  String get galleryImportZip => 'Импортиране на собствен пакет шаблон (ZIP)';

  @override
  String get galleryImportedPackage => 'Импортиран пакет';

  @override
  String get galleryInVaultSuffix => ' · записано в трезора';

  @override
  String get galleryIntro =>
      'Първо изберете дизайн, след това попълнете формуляра — текстът може да се редактира свободно след това.';

  @override
  String get galleryLoadError => 'Грешка при зареждане';

  @override
  String get galleryLoadFailed => 'Шаблоните не могат да бъдат заредени';

  @override
  String get galleryMyDocuments => 'Моите документи';

  @override
  String get galleryMyHtmlDrafts => 'Моите HTML проекти';

  @override
  String get galleryNoDocuments =>
      'Все още няма документи. Изберете шаблон по- горе, за да създадете първия.';

  @override
  String get galleryTitle => 'Шаблони и дизайни';

  @override
  String get handoverAddressLabel => 'Адрес на апартамента *';

  @override
  String get handoverAddressRequired => 'Моля въведете адрес';

  @override
  String get handoverClose => 'Затваряне';

  @override
  String get handoverCompareBanner =>
      'Докладът сравнява помещенията и дефектите от преместването с това преместване и компенсира разходите за ремонт на нови дефекти срещу депозита за сигурност (лидер, зона за депозиране).';

  @override
  String get handoverCompareFailed => 'Неуспешно сравнение';

  @override
  String get handoverCompareNoMoveIn =>
      'Не е намерено предаване за това предаване (същия ход или същия адрес). Моля, запишете първо преместването.';

  @override
  String get handoverCompareSubtitle =>
      'Сравнете нанасянето с изнасянето, приспаднете разходите за ремонт от депозита';

  @override
  String get handoverCompareTitle => 'Сравнение + депозит';

  @override
  String get handoverDateLabel => 'Дата на предаването';

  @override
  String handoverDeleteMessage(String address) {
    return 'Преносът на $address ще бъде постоянно изтрит с всички стаи, дефекти, снимки, четения и ключове. Това не може да бъде отменено.';
  }

  @override
  String get handoverDeleteTitle => 'Изтриване на предаването?';

  @override
  String get handoverDepositSubtitle =>
      'Сума, статус на плащане/плащане, ваши собствени срокове и свързани документи';

  @override
  String get handoverDeviationsText =>
      'Тези компоненти вече не съответстват на държавата по време на подписването. Докоснете компонент, за да скочите до тази точка:';

  @override
  String get handoverDeviationsTitle => 'Открито отклонение';

  @override
  String get handoverEditTitle => 'Редактиране на предаването';

  @override
  String handoverHashChanges(String hash) {
    return 'Хеш: $hash Промени са възможни само като нова версия.';
  }

  @override
  String get handoverKeysSubtitle => 'Тип, номер, етикетиране, предадено да/не';

  @override
  String get handoverLandlordLabel => 'Наемодател';

  @override
  String get handoverLandlordSubtitle =>
      'Едностранно потвърждение за регистрация в офиса на гражданите, предварително попълнени от данните за доклада (PDF)';

  @override
  String get handoverLandlordTitle => 'Потвърждение за адрес от наемодателя';

  @override
  String get handoverLedgerSubtitle =>
      'Местна счетоводна книга не се изисква сметка, IBAN';

  @override
  String get handoverLedgerTitle => 'Депозит и наем';

  @override
  String get handoverListEmpty =>
      'Все още няма предаване.\nСъздайте първата си трансферна стая, метри и ключове се записват стъпка по стъпка.';

  @override
  String get handoverListTitle => 'Предавания';

  @override
  String get handoverLockedText =>
      'Това предаване вече не може да бъде променено. За корекции, моля създайте нова версия.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Четения на метър във всички предавания, с разлики в потреблението и графика';

  @override
  String get handoverMetersSubtitle =>
      'Електричество, газ, вода, отопление с проверка за достоверност';

  @override
  String get handoverMoveIn => 'Нанасяне';

  @override
  String get handoverMoveOut => 'Изнасяне';

  @override
  String get handoverNew => 'Предаване';

  @override
  String get handoverNewTitle => 'Ново предаване';

  @override
  String get handoverNewVersionSubtitle =>
      'Копира цялото съдържание в ново, редактируемо предаване; старата версия остава непроменена.';

  @override
  String get handoverNewVersionTitle => 'Създаване на нова версия';

  @override
  String get handoverNoAddress => '(няма адрес)';

  @override
  String get handoverNoHandoverYet => 'Все още няма предаване.';

  @override
  String get handoverNoPreset => 'Няма предварително зададени стандартни стаи';

  @override
  String get handoverNotFound => 'Предаването не е намерено.';

  @override
  String get handoverNotesLabel => 'Забележки';

  @override
  String get handoverOpenHtmlTemplate =>
      'Отваряне като HTML шаблон (с износ B/W)';

  @override
  String get handoverOpenStatus => 'отворен';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Внимание: $countString снимки не съответстват на съхранявания хеш или липсват.',
      one: 'Внимание: 1 снимка не съответства на съхраняваната хеш или липсва.',
    );
    return '$_temp0Докладът не може да се разглежда като непроменен в това състояние.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Това предаване е подписано и заключено. Образецът създава нов документ; оригиналът остава непроменен.';

  @override
  String get handoverPdfRecheck => 'Проверете отново';

  @override
  String get handoverPdfSubtitle =>
      'Създаване, проверка и споделяне (с хеш верига)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Протокол за предаване – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF на протокола';

  @override
  String get handoverPdfUnsignedBanner =>
      'Това предаване все още не е подписано. PDF показва, че не е подписан и няма верига от хеш.';

  @override
  String get handoverPresetAdd => 'Предварителна настройка';

  @override
  String get handoverPresetChooseHandover => 'Избор на предаване';

  @override
  String get handoverPresetCreate => 'Създаване';

  @override
  String get handoverPresetCreateTitle =>
      'Създаване на предварителна настройка';

  @override
  String handoverPresetCreated(String name) {
    return 'Предварителната настройка „$name“ е създадена.';
  }

  @override
  String get handoverPresetDefaultName => 'Предварителна настройка';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Предварителната настройка „$name“ ще бъде изтрита. Вече създадените предавания остават непроменени.';
  }

  @override
  String get handoverPresetDeleteTitle =>
      'Да се изтрие ли предварителната настройка?';

  @override
  String get handoverPresetEditTitle =>
      'Редактиране на предварителна настройка';

  @override
  String get handoverPresetFromHandover => 'Създаване от предаване';

  @override
  String get handoverPresetFromSubtitle =>
      'Поемете стаи и измервателни уреди от предаване';

  @override
  String get handoverPresetHelper =>
      'Предварително попълва стаи и метри от новото предаване';

  @override
  String get handoverPresetLabel =>
      'Предварителна настройка за жилището (по избор)';

  @override
  String get handoverPresetManual => 'Създаване ръчно';

  @override
  String get handoverPresetManualSubtitle => 'Въведете име и стаи';

  @override
  String get handoverPresetMetersKept =>
      'Измервателните уреди от предварителната настройка се запазват. Най-лесният начин да ги промените е чрез „Създай от предаване“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString метра',
      one: '1 метър',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Предварителна настройка: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Име на предварителната настройка';

  @override
  String get handoverPresetNameRequired => 'Моля въведете име.';

  @override
  String get handoverPresetNameStarLabel => 'Име *';

  @override
  String get handoverPresetNameTitle => 'Име на предварителната настройка';

  @override
  String get handoverPresetRoomsHint => 'Кухня\nБаня\nКоридор';

  @override
  String get handoverPresetRoomsLabel => 'Стаи (по една на линия)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString стаи',
      one: '1 стая',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Все още няма настройки.\nСъздайте предварително настройка или създаване на такава от съществуващо предаване . .';

  @override
  String get handoverPresetsTitle => 'Предварителни настройки за жилище';

  @override
  String get handoverRoomsSubtitle =>
      'Проверявайте стая по стая, записвайте дефекти със снимки';

  @override
  String get handoverSaving => 'Записване …';

  @override
  String get handoverSignedLocked => 'Подписано и заключено';

  @override
  String get handoverSignedStatus => 'подписано';

  @override
  String get handoverTenantLabel => 'Наемател';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Наемател: $tenant · Наемодател: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'История на доказателствата за всички дефекти в това жилище при нанасяне и изнасяне';

  @override
  String get handoverTitle => 'Предаване';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Открито отклонение: съхраняваните данни вече не съответстват на хеша. Не са налични компоненти хешове за това предаване (лигиозни данни), така че точката не може да бъде определена по-точно.';

  @override
  String get handoverVerifyOperation => 'Проверка';

  @override
  String get handoverVerifySubtitle =>
      'Преизчислете и сравнете хеш-веригата и хешовете на снимките';

  @override
  String get handoverVerifySuccess =>
      'Проверката е успешна: хеш-веригата съвпада.';

  @override
  String get handoverVerifyTitle => 'Проверка на доклада';

  @override
  String get healthAuditFailedFallback => 'Одитът не може да бъде извършен.';

  @override
  String get healthDeleteAction => 'Изтриване ...';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString файл(а) без влизане в базата данни ще бъде постоянно изтрито:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      'Това не може да бъде отменено.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '... и $countString повече';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Изброява файловете първи и изтрива само след изрично потвърждение в диалога.';

  @override
  String get healthDeleteOrphansTitle =>
      'Да се изтрият ли файловете без препратка?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Изтриване на файлове без препратка ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Изтриване завинаги';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изтрити са $countString файла без препратка.',
      one: 'Изтрит е 1 файл без препратка.',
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

    return '$deletedString изтрито, $failedString не може да бъде изтрито.';
  }

  @override
  String get healthNoResult => 'Не е налице одитен резултат.';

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

    return '$okString OK · $warningsString предупреждение(а) · $errorsString грешки. Одитът е само за четене и не променя нищо.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Общ резултат: $label';
  }

  @override
  String get healthRepairNote =>
      'Само при ваше изрично действие — самият одит не поправя и не изтрива нищо.';

  @override
  String get healthRepairSection => 'Действия за ремонт';

  @override
  String get healthRerunTooltip => 'Провеждане на одит отново';

  @override
  String get healthRescheduleAction => 'Пренасрочване';

  @override
  String get healthRescheduleFailedFallback =>
      'Напомнянето не може да бъде отложено. Моля опитайте отново.';

  @override
  String get healthRescheduleSubtitle =>
      'Пренасрочва всички напомняния от текущите данни (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Напомнянията бяха пренасрочени. Забележка: грешките от приставката за известия се записват вътрешно от синхронизацията на напомнянията и не се предават като изключения — затова тиха грешка на приставката не може да бъде показана поотделно тук.';

  @override
  String get healthRescheduleTitle => 'Пренасрочени напомняния';

  @override
  String get healthStatusOk => 'Добре.';

  @override
  String get healthStatusWarning => 'Предупреждение';

  @override
  String get healthTitle => 'Проверка на състоянието и защитата';

  @override
  String get htmlAddRow => 'Добавяне на ред';

  @override
  String get htmlBack => 'Назад';

  @override
  String get htmlBlockDivider => 'Разделителна линия';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Заглавие $levelString';
  }

  @override
  String get htmlBlockList => 'Списък';

  @override
  String get htmlBlockNotEditable =>
      'Този тип блок се поддържа във формата и може да се премества или заличава само тук.';

  @override
  String get htmlBlockPageBreak => 'Прекъсване на страницата';

  @override
  String get htmlBlockParagraph => 'Абзац';

  @override
  String get htmlBlockSignature => 'Подпис';

  @override
  String get htmlBlockTable => 'Таблица';

  @override
  String get htmlBlocksStale =>
      'Формулярът е променен. Блоковете по-долу все още са в старото състояние.';

  @override
  String get htmlBwDescription =>
      'Стриктно черно и бяло: текст чисто черно, райони бяло (таблетни заглавни части светло сиво), линии черно  гофрирано за чист печат и попълване на ръка.';

  @override
  String get htmlBwMode => 'Черно и бяло (печат)';

  @override
  String get htmlChangeKindChanged => 'промяна';

  @override
  String get htmlChangeKindNew => 'нов';

  @override
  String get htmlChangeKindRemoved => 'отстранени';

  @override
  String get htmlClose => 'Затваряне';

  @override
  String get htmlColorDescription =>
      'Преглед на цветовете като в дизайна на шаблона. За разпечатки на принтери B/W, черно-бял режим си заслужава.';

  @override
  String get htmlColorMode => 'Цвят';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Колона $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Моля, попълнете';

  @override
  String get htmlCreate => 'Създаване';

  @override
  String get htmlDateFormatHint => 'DD.MM.YYYY';

  @override
  String get htmlDeleteBlock => 'Изтриване на блок';

  @override
  String get htmlDeleteRow => 'Изтриване на ред';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Текстов блок $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Този проект се различава от празния образец:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Промени в сравнение с образеца';

  @override
  String get htmlDirectHint =>
      'Докоснете блок, за да промените текста му. Заглавието може да бъде конвертирано в параграфи и обратно; блоковете могат да бъдат премествани, изтривани и поставяни наново.';

  @override
  String get htmlDocumentTitleLabel => 'Наименование на документа';

  @override
  String get htmlDraftNotFound => 'Този проект не беше открит.';

  @override
  String get htmlDraftSaved => 'Черновата е записана.';

  @override
  String get htmlEditListTitle => 'Редактиране на списък';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Редактиране на ред $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Редактиране на таблица';

  @override
  String get htmlEditTextTitle => 'Редактиране на текст';

  @override
  String get htmlExportAnyway => 'Експортиране така или иначе';

  @override
  String get htmlInsertBlock => 'Вмъкване на блок';

  @override
  String get htmlKindLabel => 'Тип';

  @override
  String get htmlLegalHint =>
      'Помощ за формулиране от това приложение — не е правен съвет. Проверете крайните срокове и формалните изисквания.';

  @override
  String get htmlListHint => 'По една точка на ред';

  @override
  String htmlLoadFailed(String error) {
    return 'Шаблонът не може да бъде зареден.\n$error';
  }

  @override
  String get htmlMenuExport => 'Експортиране на PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Създаване на портфолио за кандидатстване';

  @override
  String get htmlMenuPreview => 'Преглед на PDF';

  @override
  String get htmlMenuShare => 'Споделяне на PDF';

  @override
  String get htmlMenuVault => 'Запис на PDF в трезора';

  @override
  String get htmlModeDesign => 'Дизайн & B/W';

  @override
  String get htmlModeDirect => 'Директно';

  @override
  String get htmlModeForm => 'Форма';

  @override
  String get htmlMoveDown => 'Преместване надолу';

  @override
  String get htmlMoveUp => 'Преместване нагоре';

  @override
  String get htmlNewHeading => 'Ново заглавие';

  @override
  String get htmlNewParagraph => 'Нов параграф';

  @override
  String get htmlNoRows => 'Още няма редове.';

  @override
  String get htmlNoSignatureHint =>
      'Няма запазен подпис — ще се отпечата линия. Подписите управлявате в трезора.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Този шаблон е променен, откакто тази чернова е записана последно$versions. Черновата ви остава непроменена — нови или променени полета на шаблона може да не се виждат тук. Записването нулира тази бележка.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return '(проект: версия $draftVersion, шаблон: версия $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Избор на дата';

  @override
  String get htmlPortfolioBuildTitle => 'Изграждане на портфейл от приложения';

  @override
  String get htmlPortfolioBuilding => 'Създаване ...';

  @override
  String get htmlPortfolioCertificates => 'Сертификати от трезора';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Мотивационно писмо (чернова)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Заглавна страница (чернова)';

  @override
  String get htmlPortfolioCreate => 'Създаване на портфейл';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Портфолиото е в трезора ($pagesString страници):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle =>
      'Портфолиото за кандидатстване е създадено';

  @override
  String get htmlPortfolioImage => 'Изображение';

  @override
  String get htmlPortfolioIntro =>
      'Поръчка: покривен лист, мотивационно писмо, тази автобиография, след това сертификатите. Сертификатите се приемат като PDF страници (текстът се запазва) или като картинки .. . . други формати (напр. DOCX) не могат да бъдат вградени и не са достъпни за избор.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Изборът не може да бъде зареден.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Няма PDF или картинки в трезора.';

  @override
  String get htmlPortfolioNone => '— няма —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString страници',
      one: '• $label — 1 страница',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '  Не е прието: $lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Шаблонът $id... липсва.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Портфолио за кандидатстване — $title';
  }

  @override
  String get htmlRegenerate => 'Регенериране';

  @override
  String get htmlRow => 'Ред';

  @override
  String get htmlSaveDraftTooltip => 'Запиши черновата';

  @override
  String get htmlSignatureHint =>
      'Изберете запазен подпис или отпечатайте линия.';

  @override
  String get htmlSignatureLineOption => 'Линия (без изображение на подписа)';

  @override
  String get htmlStayHere => 'Остани тук';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Заглавна част: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Шаблонът не е намерен.';

  @override
  String get htmlTemplateTitle => 'Шаблон';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Шаблонът „$id“ вече не е наличен.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Бележки по шаблона: $warnings';
  }

  @override
  String get htmlTextLabel => 'Текст';

  @override
  String get htmlUnderstood => 'Разбрано.';

  @override
  String get htmlVaultSavedText =>
      'PDF сега е в трезора и може да бъде редактиран още там с PDF инструментите (сливане, подписване, управление на страници, редактиране).';

  @override
  String get htmlVaultSavedTitle => 'Записано в трезора';

  @override
  String get htmlViewInVault => 'Преглед в трезора';

  @override
  String get imageApplyCrop => 'Прилагане на култури';

  @override
  String get imageClearStrokes => 'Ясни удари';

  @override
  String get imageCrop => 'Житно стопанство';

  @override
  String get imageDoneSave => 'Задължена, спестете';

  @override
  String get imageDragHint => 'Нарисувайте областта с пръста си или мишката.';

  @override
  String get imageDraw => 'Изчертаване';

  @override
  String get imageDrawHint =>
      'Нарисувайте изображението с пръст или мишка (червен).';

  @override
  String get imageEditTitle => 'Редактиране на изображение';

  @override
  String get imageLoadFailed => 'Изображението не може да бъде заредено';

  @override
  String get imageNoChanges => 'Няма промени.';

  @override
  String get imageReplace => 'Замяна';

  @override
  String get imageReplaced => 'Изображението е заменено.';

  @override
  String get imageRotate => 'Завъртане';

  @override
  String get imageSaveAsNew => 'Запис като нов файл';

  @override
  String get imageSaveBody =>
      'Записът като нов файл създава нов документ в трезора и оригиналът остава непроменен. Заместването презаписва оригинала безвъзвратно.';

  @override
  String get imageSaveTitle => 'Запис на редактирано изображение';

  @override
  String get imageSavedAsNew => 'Записан като нов документ.';

  @override
  String get imageSaving => 'Спасяване...';

  @override
  String get imageStrokeLabel => 'Удар:';

  @override
  String get imageStrokeMedium => 'Среден';

  @override
  String get imageStrokeThick => 'Дебел';

  @override
  String get imageStrokeThin => 'Тънки';

  @override
  String imageTitleEdited(String title) {
    return '$title (изменено)';
  }

  @override
  String get inventoryCsvExported => 'CSV е експортиран.';

  @override
  String get inventoryCsvTooltip => 'Експортиране като CSV';

  @override
  String get inventoryExportCancelled => 'Експортирането е отменено.';

  @override
  String get inventoryHtmlTooltip =>
      'Отваряне като HTML шаблон (инвентаризация и списък, B/W печат)';

  @override
  String inventoryIntro(String title) {
    return 'Опис на „$title“ с прогнозни стойности — за застраховка на домашно имущество или за преместване';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString позиции',
      one: '1 артикул',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'Зареждане …';

  @override
  String get inventoryNoBoxes => 'Няма свободни кутии.';

  @override
  String get inventoryOverview => 'Преглед';

  @override
  String get inventoryPdfPreview => 'Преглед на PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Инвентаризация и контролен списък $title';
  }

  @override
  String get inventoryTitle => 'Застрахователен опис';

  @override
  String get keysAdd => 'Ключ';

  @override
  String get keysAddTitle => 'Добавяне на ключ';

  @override
  String get keysAllHandedOver =>
      'Всички ключове са маркирани като предадени — никой не липсва за последващо предаване.';

  @override
  String keysDeleteMessage(String type) {
    return 'Записът „$type“ ще бъде изтрит.';
  }

  @override
  String get keysDeleteTitle => 'Изтриване на ключ?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Последващо предаване на ключове – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Липсващ документ (не предаден) ключове като последваща доставка (HTML шаблон, PDF)';

  @override
  String get keysDeliveryTitle => 'Документ за последваща доставка';

  @override
  String get keysEmpty => 'Още няма записани ключове.';

  @override
  String get keysHandedOver => 'Предаден';

  @override
  String get keysHandedOverLabel => 'Предадени';

  @override
  String get keysLabelLabel => 'Етикетиране';

  @override
  String get keysNoLabel => 'без етикетиране';

  @override
  String get keysNotHandedOver => 'не се предава';

  @override
  String get keysQuantityLabel => 'Брой';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Разписка за ключове – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Предварително попълнена разписка за предадените ключове (HTML шаблон, PDF)';

  @override
  String get keysReceiptTitle => 'Създаване на ключова разписка';

  @override
  String get keysTitle => 'Списък на ключовете';

  @override
  String get keysTypeLabel => 'Вид ключ';

  @override
  String get labelsDecreaseStartTooltip => 'Намаляване на началната позиция';

  @override
  String get labelsIncreaseStartTooltip => 'Увеличаване на началната позиция';

  @override
  String get labelsLayoutCompact => 'Компактен (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Подредба:';

  @override
  String get labelsLayoutLarge => 'Големи (2 × 4)';

  @override
  String get labelsLayoutList => 'Списък A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString етикети в началото на първия лист остават безплатни.',
      one: '1 етикет в началото на първия лист остава свободен.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Останал лист: печатът започва от етикета';

  @override
  String get labelsListLayoutNote =>
      'В оформлението като списък няма фиксирани позиции на етикетите — началната позиция не се прилага.';

  @override
  String get labelsNewSheetNote =>
      'Нов лист: печатът започва от първия етикет.';

  @override
  String get labelsNoneUnprinted =>
      'Няма непечатани етикети. Изключете бутона, за да отпечатате отново всички етикети.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString на $totalString кутии на листа';
  }

  @override
  String get labelsOnlyUnprinted =>
      'Само етикети, които все още не са отпечатани';

  @override
  String get labelsShareButton => 'Споделяне';

  @override
  String get labelsShareSubject => 'Етикети QR';

  @override
  String get labelsSheetSaved => 'Листът с етикети е записан.';

  @override
  String get labelsSheetShared => 'Листът с етикети беше споделен.';

  @override
  String get labelsTitle => 'Лист с QR етикети';

  @override
  String get landlordAddressLabel => 'Адрес на апартамента *';

  @override
  String landlordDocTitle(String address) {
    return 'Потвърждение за адрес от наемодателя $address';
  }

  @override
  String get landlordFillAll =>
      'Моля, попълнете всички детайли, след това ще се появи преглед тук.';

  @override
  String get landlordLandlordLabel =>
      'Наемодател / лице, предоставящо жилището *';

  @override
  String get landlordMoveInDateLabel => 'Дата на нанасяне';

  @override
  String get landlordSaveToVault => 'Запис в трезора';

  @override
  String get landlordSavedToVault => 'PDF-то е записано в трезора.';

  @override
  String get landlordSaving => 'Записване …';

  @override
  String get landlordTenantLabel => 'Лице, което се нанася (наемател) *';

  @override
  String get ledgerAdd => 'Запис';

  @override
  String get ledgerAmountLabel => 'Сума';

  @override
  String get ledgerBalance => 'Баланс';

  @override
  String get ledgerDateLabel => 'Дата';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Записът „$title“ ще бъде изтрит.';
  }

  @override
  String get ledgerDeleteTitle => 'Изтриване на запис?';

  @override
  String get ledgerDeposit => 'Депозит';

  @override
  String get ledgerEmpty =>
      'Няма записи. Запис на депозит за сигурност и плащания за наем тук  го показват в доклада за предаване.';

  @override
  String get ledgerEntryTitle => 'Запис в книгата';

  @override
  String get ledgerExpense => 'Разход';

  @override
  String get ledgerIncoming => 'Приходи';

  @override
  String get ledgerInvalidAmount => 'Моля, въведете валидна сума.';

  @override
  String get ledgerLocalNote =>
      'Чиста местна счетоводна книга за депозит и наем. Не се извършва плащане и не се изисква IBAN.';

  @override
  String get ledgerNoteLabel => 'Забележка';

  @override
  String get ledgerRent => 'Наем';

  @override
  String get ledgerTitleLabel => 'Описание *';

  @override
  String get legalBackupText =>
      'Резервните копия се шифроват с AES-256-GCM; ключът се извлича от паролата ви с PBKDF2 (210 000 итерации). Няма възстановяване на паролата: изгубена парола = изгубено резервно копие.';

  @override
  String get legalBackupTitle => 'Резервно копие и парола';

  @override
  String get legalDeadlinesText =>
      'Всички крайни срокове (напр. адресна регистрация в службата за граждани, срокове на предизвестие, заявка за пренасочване на поща) са необвързващи ориентировъчни стойности. Законовите срокове могат да се различават според мястото, договора и конкретния случай — проверете на място и в договора си. Приложението не предоставя правни съвети.';

  @override
  String get legalDeadlinesTitle =>
      'Срокове в списъка, документите и абонаментите';

  @override
  String get legalDepositRentText =>
      'Сметките за депозит и наем са чисто частен, местен рекорд. Не се извършва плащане чрез приложението, не се изисква IBAN и не се интегрира платежна услуга.';

  @override
  String get legalDepositRentTitle => 'Депозит и наем';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nКратка форма (на всеки доклад PDF): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Доклад за предаване и подписи';

  @override
  String get legalHashChainText =>
      'Всеки подписан доклад съдържа верига от хеш SHA-256. Тя прави последващи промени в записаните данни, които се откриват (проверка е възможна в приложението). Тя не предотвратява промените и не заменя нотариалните или официалните процедури.';

  @override
  String get legalHashChainTitle => 'Хеш-верига';

  @override
  String get legalInventoryText =>
      'Стойностите, записани в инвентара, са оценките на потребителя. Те не са оценка и не са обещание от застраховател.';

  @override
  String get legalInventoryTitle => 'Застрахователен опис и оценки';

  @override
  String get legalPrivacyText =>
      'UmzugTresor не събира никакви данни, не управлява сървъри, не интегрира SDK на трети страни и няма разрешение за интернет или състояние на мрежата. Всички данни остават локално на устройството. Експортиране се извършва само когато вие активно записвате или споделяте чрез системния диалог. Пълната политика за поверителност е включена в проекта под docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Поверителност';

  @override
  String get legalRedactionText =>
      'Заличаването работи на растерна основа: страницата се изобразява като изображение, избраните области се зачерняват като пиксели и резултатът е нов PDF без текстов слой. Заличеното съдържание не се включва в резултата. Оригиналът остава непроменен на устройството — винаги проверявайте резултата, преди да го предадете, и никога не предавайте по погрешка оригинала.';

  @override
  String get legalRedactionTitle => 'Заличаване в PDF';

  @override
  String get legalRemindersText =>
      'Напомнянията са планирани локално с неточно аларми (прибл. 09:00). В зависимост от производителя на устройството и оптимизирането на акумулатора, те могат да пристигнат късно. За критични срокове, също така настройте своя собствена аларма.';

  @override
  String get legalRemindersTitle => 'Напомняния';

  @override
  String get legalTitle => 'Правни & бележки';

  @override
  String get metersAdd => 'Измервателен уред';

  @override
  String get metersAddTitle => 'Добавяне на показание';

  @override
  String get metersCheckTitle =>
      'Проверка на показанията на измервателния уред';

  @override
  String get metersConfirmValue => 'Стойността е вярна — запиши';

  @override
  String get metersCourseEmpty =>
      'Все още няма показания в предаванията за това жилище.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Начална стойност';

  @override
  String get metersCourseTitle => 'История на измервателния уред';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Общо $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Ново показание *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Новото четене ($current) е по-ниско от старото ($previous). Това е необичайно и може да означава грешка при четене или въвеждане.\n\nЗапаметяване само ако стойността е наистина правилна (напр. замяна на метър). Потвърденото предупреждение е показано в доклада.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Показанието на измервателния уред за $type ще бъде изтрито.';
  }

  @override
  String get metersDeleteTitle => 'Да се изтрие ли показанието?';

  @override
  String get metersEditTitle => 'Редактиране на показанието';

  @override
  String get metersEmpty => 'Все още няма записани показания.';

  @override
  String get metersInvalidReading =>
      'Моля, въведете валидно ново показание на измервателния уред.';

  @override
  String get metersNoPhoto => 'Няма снимка.';

  @override
  String get metersNumberLabel => 'Номер на измервателния уред';

  @override
  String metersNumberSuffix(String number) {
    return '№ $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Старо: $old · Ново: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Снимка';

  @override
  String get metersPhotoPresent => 'Налични снимки';

  @override
  String get metersPreviousLabel => 'Старо показание (по избор)';

  @override
  String get metersTitle => 'Показания на измервателните уреди';

  @override
  String get metersTypeElectricity => 'Електричество';

  @override
  String get metersTypeGas => 'Газ';

  @override
  String get metersTypeHeating => 'Отопление';

  @override
  String get metersTypeLabel => 'Вид на измервателния уред';

  @override
  String get metersTypeOther => 'Други';

  @override
  String get metersTypeWaterCold => 'Студена вода';

  @override
  String get metersTypeWaterWarm => 'Топла вода';

  @override
  String get metersUnitLabel => 'Единица';

  @override
  String get metersWarningLine => 'Предупреждението е потвърдено.';

  @override
  String get moneyEnterAmount => 'Моля, въведете сума';

  @override
  String get moneyInvalidAmount => 'Невалидна сума (напр. 12.50)';

  @override
  String get moneyNegativeNotAllowed => 'Сумата не трябва да бъде отрицателна';

  @override
  String get moreAboutText =>
      'Първо офлайн · без акаунт · без реклама · без проследяване. Всички данни остават на това устройство; приложението използва интернет само за проверката за актуализации.';

  @override
  String get moreBackupSubtitle =>
      'Създаване или възстановяване на шифровано резервно копие .utvault';

  @override
  String get moreLegalSubtitle => 'Правна информация, срокове, поверителност';

  @override
  String get moreSearchSubtitle => 'Търсене на всички модули (местни, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Дизайн, напомняния, фото внос';

  @override
  String get moreStorageSubtitle =>
      'Преглед на използването на съхранение и проверките на файловете';

  @override
  String get moreTemplatesSubtitle =>
      'Автобиография, прекратявания, фактура и още — изберете дизайн, попълнете, запишете като PDF';

  @override
  String get moreTemplatesTitle => 'Шаблони и автобиография';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return 'Сума: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Промяна';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Случаят $title ще бъде изтрит завинаги със своите снимки.';
  }

  @override
  String get moveCaseDeleteTitle => 'Да се изтрие ли случаят?';

  @override
  String get moveCaseDeleteTooltip => 'Изтриване на случай';

  @override
  String get moveCaseFallbackTitle => 'Случай';

  @override
  String get moveCaseLinkReceiptHint => 'По избор: фактура/разписка за покупка';

  @override
  String get moveCaseNoLink => 'Няма връзка';

  @override
  String get moveCaseNoReceiptLinked => 'Няма свързана разписка';

  @override
  String get moveCaseNotFound => 'Случаят не е намерен.';

  @override
  String get moveCasePhotoImportFailed => 'Снимката не може да бъде внесена';

  @override
  String get moveCasePhotoRemoveTooltip => 'Премахване на снимка';

  @override
  String get moveCasePhotosLoadFailed => 'Снимките не могат да бъдат заредени';

  @override
  String get moveCasePickReceiptTitle => 'Избор на разписка';

  @override
  String get moveCaseSectionPhotos => 'Снимки';

  @override
  String get moveCaseSectionReceipt => 'Разписка за покупка от трезора';

  @override
  String get moveCaseStatusClosed => 'затворено';

  @override
  String get moveCaseStatusInProgress => 'в процес';

  @override
  String get moveCaseStatusOpen => 'отворен';

  @override
  String get moveCaseStatusResolved => 'разрешен';

  @override
  String get moveCaseTypeDamage => 'Повреда';

  @override
  String get moveCaseTypeReturn => 'Връщане';

  @override
  String get moveCaseVaultError => 'Трезорът не може да бъде зареден.';

  @override
  String get moveCaseVaultLoading => 'Зареждане на трезора...';

  @override
  String get moveCasesAddLabel => 'Случай';

  @override
  String get moveCasesCreate => 'Създаване';

  @override
  String get moveCasesCreateTitle => 'Създаване на случай';

  @override
  String get moveCasesEmpty =>
      'Все още няма случаи. Записи за връщане и щети тук с снимки и разписка за покупка от трезора.';

  @override
  String get moveCasesFieldAmount => 'Сума (по избор)';

  @override
  String get moveCasesFieldDescription => 'Описание';

  @override
  String get moveCasesFieldTitle => 'Заглавие *';

  @override
  String get moveCasesTitle => 'Връщания и повреди';

  @override
  String get moveDetailBoxesSubtitle =>
      'Създавайте кашони, записвайте предмети, поддържайте статуса';

  @override
  String get moveDetailBoxesTitle => 'Кутии';

  @override
  String get moveDetailCasesSubtitle =>
      'Случаи със снимки, статус и разписка за покупка от трезора';

  @override
  String get moveDetailChecklistSubtitle =>
      'Немски списък за преместване с крайни срокове спрямо ден за преместване';

  @override
  String get moveDetailCostsSubtitle =>
      'Разходи за преместване с бюджетен прогрес и постъпления';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Преместването на $title ще бъде постоянно изтрито с всички кашони, елементи, контролни точки и разходи.';
  }

  @override
  String get moveDetailDeleteTitle => 'Да се изтрие ли преместването?';

  @override
  String get moveDetailFindSubtitle =>
      'Търсете предмет — местоположение, стая на местоназначение и статус с един поглед';

  @override
  String get moveDetailFindTitle => 'Къде е...?';

  @override
  String moveDetailFromAddress(String address) {
    return 'От: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Експортна инвентаризация с прогнозни стойности като PDF';

  @override
  String get moveDetailLabelsSubtitle => 'A4 лист с резки като PDF';

  @override
  String get moveDetailMovingDayOpen => 'Ден за преместване отворен';

  @override
  String get moveDetailScanSubtitle =>
      'Сканиране на етикета  го отваря директно (офлайн)';

  @override
  String get moveDetailTitle => 'Преместване';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Кашон $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return 'Разглобяване: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '· Ширина на вратата $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Въведете термин за търсене  го търси в кутии, предмети и техните бележки (включително ширина на вратата, стълбище и разглобяване). Всичко е изключено.';

  @override
  String get moveFindFieldLabel => 'Търсене на предмет, стая или бележка';

  @override
  String get moveFindHintExample => 'например бормашина, кухня, стълбище';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Местоположение:';

  @override
  String get moveFindNoRoom => 'няма помещение за местоназначение';

  @override
  String moveFindNotFound(String query) {
    return 'Нищо не е намерено за $query.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Дестинационна стая $room';
  }

  @override
  String get moveFindSearchFailed => 'Търсенето не може да бъде извършено.';

  @override
  String moveFindStairs(String note) {
    return 'Стълбище/достъп: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Състояние: $status';
  }

  @override
  String get moveFindTitle => 'Къде е...?';

  @override
  String get moveFormBudgetLabel => 'Бюджет (по избор)';

  @override
  String get moveFormChecklistNote =>
      'При създаването на немския списък за преместване с относителни срокове за преместване на деня автоматично се създава.';

  @override
  String get moveFormEditTitle => 'Редактиране на преместване';

  @override
  String get moveFormInvalidAmount => 'Невалидна сума';

  @override
  String get moveFormMovingDayLabel => 'Ден за преместване';

  @override
  String get moveFormMovingDayUnset =>
      'Все още не са зададени (сроковете за проверка се нуждаят от тях)';

  @override
  String get moveFormNewAddress => 'Нов адрес';

  @override
  String get moveFormNewTitle => 'Ново преместване';

  @override
  String get moveFormOldAddress => 'Стар адрес';

  @override
  String get moveFormSaving => 'Записване …';

  @override
  String get moveFormTitleLabel => 'Заглавие *';

  @override
  String get moveFormTitleRequired => 'Моля въведете заглавие';

  @override
  String get moveListAddLabel => 'Преместване';

  @override
  String get moveListEmpty =>
      'Все още няма преместване. Създайте преместване — немският контролен списък за преместване ще бъде създаден автоматично с крайните срокове.';

  @override
  String get moveListTitle => 'Премествания';

  @override
  String moveListToAddress(String address) {
    return 'До: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Ден на преместване: $date';
  }

  @override
  String get moveMovingDayOpen => 'Денят за преместване все още е отворен.';

  @override
  String get moveNotFound => 'Преместването не е намерено.';

  @override
  String get moveSectionStatus => 'Състояние';

  @override
  String get moveStatusActive => 'Активно';

  @override
  String get moveStatusArchived => 'Архивиране';

  @override
  String get moveStatusDone => 'Завършено';

  @override
  String get moveStatusPlanning => 'При планиране';

  @override
  String get navHandover => 'Предаване';

  @override
  String get navMore => 'Още';

  @override
  String get navMove => 'Преместване';

  @override
  String get navStart => 'Начало';

  @override
  String get navVault => 'Трезор';

  @override
  String get notifyChannelDescription =>
      'Напомняния за срокове за прекратяване и изтичане (местни, без сървър).';

  @override
  String get notifyChannelName => 'Срок за напомняне';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Краен срок: $title';
  }

  @override
  String get notifyDepositBody =>
      'Крайният срок за погасяване на депозита по гаранцията е достигнат. Проверете статуса.';

  @override
  String get notifyDepositTitle => 'Депозит по ценна книга: дължимо погасяване';

  @override
  String get notifyExpiryBody =>
      'Договорът/документът изтича скоро. Проверете сега.';

  @override
  String get notifyGuaranteeBody =>
      'Гаранцията, която сте въвели, наближава своя собствен вход, а не правен съвет.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Гаранция (вашият собствен вход) завършва: $title';
  }

  @override
  String get notifyNoticeBody => 'Последният ден за прекратяване наближава.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Прекратете по: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Крайният срок за декларацията за заплащане на услугата е достигнат ..проверете статуса.';

  @override
  String get notifyUtilitiesTitle =>
      'Декларация за такса за обслужване: краен срок';

  @override
  String get notifyWarrantyBody =>
      'Гаранцията влезе в края скоро ..проверете сега.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Срокът на гаранцията изтича: $title';
  }

  @override
  String get offlineNote =>
      'Всичко остава на вашето устройство — интернет само за проверката за актуализации, без акаунт, без реклама.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString дни',
      one: '1 ден',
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
      other: '$valueString месеца',
      one: '1 месец',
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
      other: '$valueString седмици',
      one: '1 седмица',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Следваща';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor не се нуждае от акаунт и облак. Всички функции работят на това устройство и всички данни остават тук. Приложението използва интернет само за проверката за актуализации — малък файл с версията, без никакви данни да напускат устройството ви.';

  @override
  String get onboardingPage1Title => 'Първо офлайн';

  @override
  String get onboardingPage2Text =>
      'Протоколи за предаване с хеш-верига и подписи, кашони с QR етикети и скенер, контролен списък с крайни срокове — плюс трезорът за документи, абонаменти и картата за спешни случаи.';

  @override
  String get onboardingPage2Title => 'Предаване, преместване, трезор';

  @override
  String get onboardingPage3Text =>
      'Тъй като нищо не се съхранява в облак, вие сами архивирате данните си: като шифрован файл .utvault с парола.';

  @override
  String get onboardingPage3Title => 'Резервното копие е ваша отговорност';

  @override
  String get onboardingSkip => 'Пропускане';

  @override
  String get onboardingStart => 'Започвай.';

  @override
  String get onboardingWelcome => 'Добре дошли.';

  @override
  String get pdfApply => 'Прилагане';

  @override
  String get pdfBackgroundLabel => 'Фон:';

  @override
  String get pdfBold => 'Смело';

  @override
  String get pdfColorBlack => 'Черен';

  @override
  String get pdfColorBlue => 'Син';

  @override
  String get pdfColorChoose => 'Избор на цвят';

  @override
  String get pdfColorFieldLabel => 'Цвят';

  @override
  String get pdfColorGreen => 'Зелен';

  @override
  String get pdfColorGrey => 'Сиво';

  @override
  String get pdfColorLabel => 'Цвят:';

  @override
  String get pdfColorPicker => 'Избор на цветове';

  @override
  String get pdfColorRed => 'Червено';

  @override
  String get pdfColorSampled => 'Цветът от страницата.';

  @override
  String get pdfColorWhite => 'Бял';

  @override
  String get pdfColorYellow => 'Жълто';

  @override
  String get pdfContinueToPlacement => 'Продължаване на поставянето';

  @override
  String get pdfCoverApplied =>
      'Обхванат район (нов работен файл). Текст или изображение вече могат да бъдат поставени в тази точка, или резултатът се изнася.';

  @override
  String get pdfCoverArea => 'Корица';

  @override
  String get pdfCoverFailed => 'Неуспешно покриване';

  @override
  String get pdfCoverImageHere => 'Поставете изображението тук';

  @override
  String get pdfCoverInfoBody =>
      'Правоъгълникът е боядисан в цвят. Съдържанието отдолу остава във файла и може да бъде матирано, за да го премахнете за постоянно, моля използвайте  го наистина редактиране.';

  @override
  String get pdfCoverInfoTitle => 'Покритие само визуално';

  @override
  String get pdfCoverPhotoHint =>
      'Забележка: върху снимки или шарки покриването може да се вижда. За такива места „Заличаване“ е по-чистият избор.';

  @override
  String get pdfCoverPlaceTextTitle => 'Поставете текст в този момент';

  @override
  String get pdfCoverTextHere => 'Поставете текста тук';

  @override
  String get pdfDragAreaHint => 'Нарисувайте областта с пръста си или мишката:';

  @override
  String get pdfDuplicate => 'Дублиране';

  @override
  String get pdfEditAddTextBlock => 'Добавяне на текстов блок';

  @override
  String get pdfEditAllHidden => 'Всички елементи са скрити.';

  @override
  String get pdfEditApplyElements => 'Запис на елементи върху страницата';

  @override
  String get pdfEditApplyFailed => 'Грешка при прилагане';

  @override
  String get pdfEditElementsHeading => 'Елементи (ред на изтегляне):';

  @override
  String get pdfEditElementsMode => 'Елементи';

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
      other: '$countString елементи',
      one: '1 елемент',
    );
    return '$_temp0Написано на страница $pageString (нов файл).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Шрифтът се пресъздава възможно най-отблизо. Оригиналният шрифт се съдържа само частично във файла и не може да бъде използван точно.';

  @override
  String get pdfEditInfoBody =>
      'год.: докоснете текстовата линия и я заменете неофициално, оригиналният текст остава във файла и все още може да бъде намерен и копиран; перманентното отстраняване е възможно само чрез Redact.  поставете нов текст, изображения и подписи на страницата. Подписът се вмъква като образ, а не като цифров (криптографски) подпис.';

  @override
  String get pdfEditInfoTitle => 'Два начина на една страница';

  @override
  String get pdfEditLineMode => 'Редактиране на ред';

  @override
  String get pdfEditLineReplaced =>
      'Редът е заменен (нов файл). Оригиналният текст остава във файла и може да бъде копиран.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString текстови линии засечени, докоснете линия.',
      one: '1 текстова линия засечена  почукайте на линия.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'По-дългият заместващ текст не е автоматично увит като в Word. След замяна, проверете дали всичко пасва на страницата.';

  @override
  String get pdfEditNewLineText => 'Нов текст на реда';

  @override
  String get pdfEditNoLineHere => 'Няма текстова линия в този момент.';

  @override
  String get pdfEditNoTextLayer =>
      'Тази страница няма текстов слой (сканиране) Редакция не е възможно, елементи са.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Оригинал: $fontName → прерисуван като $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Страницата не може да бъде заредена';

  @override
  String get pdfEditReplaceAction => 'Замяна';

  @override
  String get pdfEditReplaceLineTitle => 'Замяна на линия (визуално)';

  @override
  String get pdfEditShowLines => 'Показване на откритите линии';

  @override
  String get pdfEditTitle => 'Редактиране на страница';

  @override
  String get pdfEditToggleVisibility => 'Показване/скриване';

  @override
  String get pdfEditUnknownFont => 'неизвестен шрифт';

  @override
  String get pdfEnterText => 'Моля, въведете съобщение.';

  @override
  String get pdfExportCancelled => 'Експортирането е отменено.';

  @override
  String get pdfExportCancelledShort => 'Отменено.';

  @override
  String get pdfExportCurrent => 'Експортиране на текущо състояние';

  @override
  String get pdfExportCurrentSaved => 'Сегашното състояние спасено.';

  @override
  String get pdfExportCurrentShared => 'Сегашното състояние беше споделено.';

  @override
  String get pdfExportFileSaved => 'Файлът е записан.';

  @override
  String get pdfExportFileShared => 'Файлът беше споделен.';

  @override
  String get pdfExportNewPdfSaved => 'Нов PDF записан.';

  @override
  String get pdfExportNewPdfShared => 'Споделен е нов PDF.';

  @override
  String get pdfExportPdfSaved => 'PDF записани.';

  @override
  String get pdfExportPdfShared => 'PDF беше споделена.';

  @override
  String get pdfExportRedactedSaved => 'Редактираният PDF е записан.';

  @override
  String get pdfExportRedactedShared => 'Редактираната PDF е споделена.';

  @override
  String get pdfExportResult => 'Резултат от износа';

  @override
  String get pdfExportResultInAppFolder =>
      'Резултатът е в папката с приложения (износът е отменен).';

  @override
  String get pdfExportStampedSaved => 'Записан PDF.';

  @override
  String get pdfExportStampedShared => 'Печатната PDF е споделена.';

  @override
  String get pdfEyedropper => 'Капкомер';

  @override
  String get pdfImage => 'Изображение';

  @override
  String get pdfItalic => 'Италиански';

  @override
  String get pdfLine => 'Ред';

  @override
  String get pdfLoadFailed => 'PDF не може да бъде прочетен';

  @override
  String get pdfLock => 'Заключване';

  @override
  String get pdfMoveDown => 'Преместване надолу';

  @override
  String get pdfMoveUp => 'Преместване нагоре';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Страница $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Анотация';

  @override
  String get pdfObjectsEmptyBody =>
      'Този PDF не съдържа анотация и полета с форма.';

  @override
  String get pdfObjectsEmptyTitle => 'Няма налични обекти';

  @override
  String get pdfObjectsFormFields => 'Поле на форма';

  @override
  String get pdfObjectsInfoBody =>
      'Премахнатите обекти наистина са изчезнали в резултат (няма картина). Форма полета също не се появяват, тъй като ...';

  @override
  String get pdfObjectsInfoTitle => 'Анотация и форма на полета';

  @override
  String get pdfObjectsLoadFailed => 'Обектите не могат да бъдат прочетени';

  @override
  String get pdfObjectsRemoveConfirm => 'Премахване';

  @override
  String get pdfObjectsRemoveFailed => 'Премахването е неуспешно';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString обекти ще бъдат премахнати от ново работно копие. Оригиналът остава непроменен.',
      one:
          '1 обект ще бъде премахнат от ново работно копие. Оригиналът остава непроменен.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Премахване на селекцията ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Премахване на обекти?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString обекти отстранени (нов работен файл). Експортирайте резултата, ако всичко пасне.',
      one:
          '1 обект отстранени (нов работен файл). Експортирайте резултата, ако всичко пасне.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Премахване на обекти';

  @override
  String get pdfObjectsUnnamed => '(без име)';

  @override
  String get pdfPageColon => 'Страница:';

  @override
  String get pdfPageLoadFailed => 'Страницата не може да бъде предадена';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Страница $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Прилагане на заповед';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString страниците ще бъдат премахнати от работното копие (първоначалното остава непроменено).',
      one:
          '1 страница ще бъде премахната от работния екземпляр (първоначалното остава непроменено).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Изтриване на избор';

  @override
  String get pdfPagesDeleteTitle => 'Изтриване на страници?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страници изтрити.',
      one: '1 страница изтрита.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Изтриването, сортирането, въртенето и разделянето на страниците работи структурно. Текстът на страниците остава текст. Промяната на съществуващия текст не е възможна. Оригиналът остава непроменен; крайният резултат се изнася.';

  @override
  String get pdfPagesInfoTitle => 'Текстът е запазен';

  @override
  String get pdfPagesOrderApplied => 'Заявена е нова заповед.';

  @override
  String get pdfPagesRotateFirst => 'Завъртане (първи избор)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Страница $pageString завърта от 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Избрани са $countString страници.',
      one: '1 страница избрана.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Разделяне при избор';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Диапазонът от страници $startString–$endString е записан като отделен файл.';
  }

  @override
  String get pdfPagesSplitShared => 'Разстоянието беше споделено.';

  @override
  String get pdfPagesTapToSelect => 'Докоснете страниците за избор.';

  @override
  String get pdfPagesTitle => 'Управление на страниците';

  @override
  String get pdfPick => 'Избор на PDF';

  @override
  String pdfPickOther(String name) {
    return 'Изберете друг PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Място';

  @override
  String get pdfPlaceTextTitle => 'Текст на мястото';

  @override
  String get pdfPlacementApply => 'Място и износ като нов PDF';

  @override
  String get pdfPlacementFailed => 'Грешка при поставяне';

  @override
  String get pdfPlacementHint =>
      'Плъзнете елемента с пръст, качете го в ъгъла на дръжка в долния десен ъгъл. Оригиналът остава непроменен. Резултатът е нов файл.';

  @override
  String get pdfPlacementUnknownElement => 'Непознат елемент.';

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

    return 'Позиция: $xString × $yString pt · Ширина: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Облицовка правоъгълник в цвят, след това поставете текст / изображение';

  @override
  String get pdfProCreatePdf => 'Създаване на PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Композирайте празни страници (текст, изображение, форми) и запишете в трезора';

  @override
  String get pdfProCurrentDate => 'Текущ срок';

  @override
  String get pdfProEnterStampText => 'Моля, въведете първо печатен текст.';

  @override
  String get pdfProFavorites => 'Любими';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Любимите марки не могат да бъдат заредени';

  @override
  String get pdfProInfoBody =>
      'PDF Pro работи структурно: съществуващият текст е запазен и може да бъде копиран. Честна граница: съществуващият текст може да бъде заменен само визуално (покриване и пренаписване) . . . . оригиналният текст остава във файла в този случай; постоянно отстраняване е възможно само чрез рестартиране. Оригиналът винаги остава непроменен.';

  @override
  String get pdfProInfoTitle => 'Реално редактиране с текстов слой';

  @override
  String get pdfProManagePagesSubtitle =>
      'Изтриване, редуване, завъртане, разделяне с преглед';

  @override
  String get pdfProManageSignatures => 'Управление на съхранените подписи';

  @override
  String get pdfProManageSignaturesSubtitle => 'Създаване, преглед, изтриване';

  @override
  String get pdfProObjectsSubtitle => 'Списък и изтриване на анотации и полета';

  @override
  String get pdfProPageEditor => 'Редактиране на страница (редактор)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Докоснете ред и го заменете или поставете текст, изображения и подписи върху страницата';

  @override
  String get pdfProPageNumbers => 'Номер на страница (...)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страници',
      one: '1 страница',
    );
    return 'Изберете друг PDF ($name,$_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Снимка или изображение от файл';

  @override
  String get pdfProPlaceSignature => 'Място на съхранен подпис';

  @override
  String get pdfProPlaceSignatureSubtitle => 'Вмъкване на нов подпис';

  @override
  String get pdfProPlaceStamp => 'Печат';

  @override
  String get pdfProPlaceStampSubtitle => 'Текст в рамка, червен или сив';

  @override
  String get pdfProPlaceTextSubtitle => 'Свободен текст с размер и цвят';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Търсене на текст, да го покрие и пренапишете оригинален текст остава във файла';

  @override
  String get pdfProSaveFavorite => 'Запис като любим';

  @override
  String get pdfProStampAction => 'Печат';

  @override
  String get pdfProStampAllTitle => 'Печат на всички страници';

  @override
  String get pdfProStampPages => 'Печатни номера / дата';

  @override
  String get pdfProStampPagesSubtitle => 'На всички страници, долу в центъра';

  @override
  String get pdfRectangle => 'Правоъгълник';

  @override
  String get pdfReplaceAnyway => 'Замяна все пак';

  @override
  String get pdfReplaceApplyExport => 'Замяна и експортиране като нов PDF';

  @override
  String get pdfReplaceBgSampled =>
      'Фонов цвят, от който е взета проба от страницата.';

  @override
  String get pdfReplaceCaseSensitive => 'Чувствителен към казуси';

  @override
  String get pdfReplaceEnterQuery => 'Моля, въведете текст за търсене.';

  @override
  String get pdfReplaceEnterReplacement => 'Моля, въведете заместващ текст.';

  @override
  String get pdfReplaceFailed => 'Грешка при заместване';

  @override
  String get pdfReplaceFontNote =>
      'Шрифтът се пресъздава възможно най-отблизо. Оригиналният шрифт се съдържа само частично във файла и не може да бъде използван точно. По-дълга замяна текст не е автоматично увит като в Word  го замени, проверете дали всичко пасва на страницата.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Размерът на шрифта трябва да е по-голям от 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Намерени са $countString съвпадения. Докоснете маркирано съвпадение, за да го замените.',
      one:
          'Намерено е 1 съвпадение. Докоснете маркирано съвпадение, за да го замените.',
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
      other: '$countString съвпадения на тази страница',
      one: '1 съвпадение на тази страница',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Новият текст е написан върху покритата точка. Оригиналният текст остава във файла и все още може да бъде намерен и копиран. За да премахнете текста за постоянно, използвайте  го.';

  @override
  String get pdfReplaceInfoTitle => 'Визуална подмяна';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Няма съвпадение за $query.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Няма съвпадение за $query. Забележка: страница(и) $pages нямат текстов слой (сканиране) и не бяха претърсени.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return 'Страницата(а) $pages няма текстов слой (сканиране) и не е била претърсвана.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nСледователно замяната може да бъде забележимо в документа. Да се сменим?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Замяната може да бъде забележима';

  @override
  String get pdfReplaceReplacementLabel => 'Заместващ текст';

  @override
  String get pdfReplaceSearchLabel => 'Търсене на текст';

  @override
  String get pdfReplaceSelectHitFirst => 'Моля, изберете мач първо.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Избран:  по проекта $text. (страница $pageString';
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
  String get pdfReplaceTitle => 'Замяна на текст (визуално)';

  @override
  String get pdfSaveSafTooltip => 'Запис на PDF (SAF)';

  @override
  String get pdfSaved => 'PDF записани.';

  @override
  String get pdfSearchButton => 'Търсене';

  @override
  String get pdfSearchFailed => 'Търсенето е неуспешно';

  @override
  String pdfSelectedElement(String label) {
    return 'Избран: $label';
  }

  @override
  String get pdfShareTooltip => 'Споделяне на PDF';

  @override
  String get pdfShared => 'PDF беше споделена.';

  @override
  String get pdfSignature => 'Подпис';

  @override
  String get pdfSizePtLabel => 'Размер (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Размер: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Докоснете страницата ...';

  @override
  String get pdfText => 'Текст';

  @override
  String get pdfTextColorLabel => 'Цвят на текста:';

  @override
  String get pdfToolsCompress => 'Компрес PDF';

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

    return 'Резултатът ($resultBytesString байтове) не е по-малък от оригиналния ($originalBytesString байтове). Нищо не е било изнесено, оригиналът остава по-добрият файл.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Прекомпресиране на страниците като изображения — честно, със сравнение на размера';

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

    return 'Компресирани: $originalBytesString → $resultBytesString байтове.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Вграждане на подпис';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Поставете съхранен или нов подпис свободно на страницата (не квалифициран подпис)';

  @override
  String get pdfToolsHowBody =>
      'Страниците се обработват на устройството като изображения. Резултатът е нов PDF без текстов слой (страниците не могат да бъдат търсени) и без метаданните на оригинала. Оригиналът винаги остава непроменен.';

  @override
  String get pdfToolsHowTitle => 'Как работят инструментите';

  @override
  String get pdfToolsMerge => 'Сливане на PDF';

  @override
  String get pdfToolsMergeSubtitle => 'Множество PDF в един PDF в избрания ред';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Обединено: $countString PDF файла → създаден е нов файл.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Поставете текст, печати и изображения, управлявайте страниците, които са запазени';

  @override
  String get pdfToolsProcessing => 'Големите PDF-та отнемат малко време.';

  @override
  String get pdfToolsRedact => 'Наистина редактиране (редактиране)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Площите се отстраняват като пикселите не са боядисани върху';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Начертайте подписите веднъж и ги използвайте толкова често, колкото искате.';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Моля, изберете поне 2 PDF.';

  @override
  String get pdfToolsTitle => 'Инструменти за PDF';

  @override
  String get pdfUnlock => 'Отключване';

  @override
  String get redactApply => 'Прилагане';

  @override
  String get redactApplyExport => 'Редактирайте и експортирайте като нов PDF';

  @override
  String get redactConfirmLabel => 'Редакт';

  @override
  String get redactConfirmMessage =>
      'Маркираните зони ще бъдат постоянно затъмнени като пиксели върху копие на страницата. Резултатът е нов PDF без текстов слой; оригиналът остава непроменен. Проверете резултата преди да го предадете.';

  @override
  String get redactConfirmTitle => 'Наистина ли?';

  @override
  String get redactDeleteProfileTooltip => 'Изтриване на профил';

  @override
  String get redactDragHint => 'Показване на зони с пръста или мишката:';

  @override
  String get redactFailed => 'Редакцията се провали';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString зони',
      one: '1 област',
    );
    return 'Настоящите области на тази страница ще бъдат заменени от$_temp0на профила. Профилите са зависими от страниците (относителни координати): на страници с различен формат, площите са относително на едно и също място, но могат да обхващат различно съдържание, проверете маркировките, преди да редактирате.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Кандидатствай профил $name.';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Профилът „$name“ е повреден';
  }

  @override
  String get redactProfileDeleteFailed => 'Профилът не може да бъде изтрит';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Наистина ли ще изтриеш профилът на $name.';
  }

  @override
  String get redactProfileDeleteTitle => 'Изтриване на профил?';

  @override
  String redactProfileEmpty(String name) {
    return 'Профилът $name.';
  }

  @override
  String get redactProfileNameLabel => 'Име на профила (напр. ID копие)';

  @override
  String get redactProfileSaveFailed => 'Профилът не може да бъде записан';

  @override
  String get redactProfileSaveTitle => 'Запис на профила';

  @override
  String redactProfileSaved(String name) {
    return 'Профилът „$name“ е записан.';
  }

  @override
  String get redactProfilesLoadFailed => 'Профилите не могат да бъдат заредени';

  @override
  String get redactProfilesNote =>
      'Профилите са зависими от страницата (относителни координати). Прилагане замества областите на текущо избраната страница  го винаги само след потвърждение.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString зони',
      one: '1 област',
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

    return 'Зона $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Етикет за зона $indexString';
  }

  @override
  String get redactRemoveRegion => 'Премахване на област';

  @override
  String get redactSaveRegionsAsProfile => 'Запис на области като профил';

  @override
  String get redactSavedProfiles => 'Запис на профили';

  @override
  String get redactTitle => 'Наистина ли?';

  @override
  String get redactVerifyButton => 'Проверка на редактирането (проверка)';

  @override
  String get redactVerifyCoveredTitle => 'Условия, обхванати в оригинала:';

  @override
  String get redactVerifyFailed => 'Проверката е неуспешна';

  @override
  String get redactVerifyImportant =>
      'Важно: проверката разглежда текстовия слой. Тя не може да види какво ще остане четим в самото изображение  го сравни със списъка на термините по-горе с резултата изображение, преди да го предаде.';

  @override
  String get redactVerifyNoText =>
      'Не е имало четим текст под редактираните области (напр. сканиране без текстов слой) Проверете самия резултат.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Само частично покрити  горно чек в изображението на резултата: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Всички обхванати термини вече не могат да бъдат намерени в резултата.';

  @override
  String get redactVerifyRasterNote =>
      'Резултатът е растер изображение без текстово покритие  горнище .';

  @override
  String get redactVerifyTitle => 'Проверка за повторно действие';

  @override
  String redactVerifyWarning(String terms) {
    return 'Предупреждение: тези термини все още са намерени в резултата: $terms';
  }

  @override
  String get redactWhyBody =>
      'Проста живопис над оставя текста в PDF . Тук страницата е преведена като изображение и областите се заменят като пиксели. Цена: резултатът е изображение PDF без текстов слой и не може да се търси. Оригиналът винаги остава непроменен.';

  @override
  String get redactWhyTitle => 'Защо да се повтаря?';

  @override
  String get reminderAddButton => 'Добавяне на напомняне';

  @override
  String get reminderAnchorContractEnd => 'Край на договора';

  @override
  String get reminderAnchorFieldLabel => 'Базова точка';

  @override
  String get reminderAnchorNoticeDay => 'Ден на прекратяване';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset преди $anchor → липсва базовата дата';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset преди → напомняне за $date';
  }

  @override
  String get reminderValueFieldLabel => 'Стойност';

  @override
  String get reminderWholeNumberError => 'Моля, въведете цял брой поне 1.';

  @override
  String get roomsAdd => 'Стая';

  @override
  String get roomsAddDefect => 'Добавяне на дефект';

  @override
  String get roomsAddTitle => 'Добавяне на стая';

  @override
  String get roomsConditionDefect => 'Дефекти';

  @override
  String get roomsConditionHeader => 'Състояние';

  @override
  String roomsConditionLine(String condition) {
    return 'Състояние: $condition';
  }

  @override
  String get roomsConditionOk => 'в ред';

  @override
  String get roomsConditionOpen => 'отворен';

  @override
  String get roomsConditionUninspected => 'не е проверено';

  @override
  String get roomsDefectCostHelper =>
      'За равносметката за депозита при изнасяне; празно = не е количествено определено.';

  @override
  String get roomsDefectCostInvalid => 'Невалидна сума (напр. 120.50)';

  @override
  String get roomsDefectCostLabel => 'Разходи за ремонт (по избор)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Дефектът $title ще бъде изтрит с всички снимки.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Да изтрия дефекта?';

  @override
  String get roomsDefectDeleteTooltip => 'Изтриване на дефект';

  @override
  String get roomsDefectDescLabel => 'Описание';

  @override
  String get roomsDefectEditTitle => 'Редактиране на дефект';

  @override
  String get roomsDefectTitleLabel => 'Описание *';

  @override
  String get roomsDefectsHeader => 'Дефекти';

  @override
  String get roomsDeleteRoom => 'Изтриване на стая';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Стаята „$name“ ще бъде изтрита с всички дефекти и снимки.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Изтрий стаята?';

  @override
  String get roomsEmpty => 'Няма налични стаи.';

  @override
  String get roomsNameLabel => 'Име на стаята';

  @override
  String get roomsNoDefects => 'Няма дефекти в тази стая.';

  @override
  String get roomsNotFound => 'Стаята не е намерена.';

  @override
  String get roomsPhotoImportFailed => 'Снимката не може да бъде внесена';

  @override
  String get roomsPhotosLoadFailed => 'Снимките не могат да бъдат заредени';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Разходи за ремонт: $amount';
  }

  @override
  String get roomsRepairCostUnknown =>
      'Разходи за ремонт: не са количествено определени';

  @override
  String get roomsRoom => 'Стая';

  @override
  String get roomsTitle => 'Стаи и дефекти';

  @override
  String get save => 'Запис';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Този кашон не е намерен (кашон $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Чужд QR код (няма да бъде изпълнен): $code';
  }

  @override
  String get scanHint =>
      'Дръжте етикет кутия в рамката  го отваря директно. Работи напълно офлайн.';

  @override
  String get scanTitle => 'Сканиране на QR код';

  @override
  String get scanTorchTooltip => 'Фенерче';

  @override
  String get search => 'Търсене';

  @override
  String get searchBoxGone => 'Кутията вече не съществува.';

  @override
  String get searchBoxItems => 'Съдържание на кутията';

  @override
  String get searchBoxes => 'Кутии';

  @override
  String get searchChecklist => 'Контролен списък';

  @override
  String get searchDocuments => 'Документи';

  @override
  String get searchEmptyPrompt =>
      'Въведете термин за търсене, за да търсите всички модули.';

  @override
  String get searchEntryGone => 'Записът вече не съществува.';

  @override
  String get searchFieldLabel => 'Търсене';

  @override
  String get searchHandovers => 'Предавания';

  @override
  String get searchHintExample =>
      'напр. кухненски робот, договор за наем, адресна регистрация …';

  @override
  String get searchLedger => 'Вписвания';

  @override
  String get searchLocalNote =>
      'Търсенето работи изцяло на това устройство (индекс FTS5). Няма изпратени данни.';

  @override
  String get searchNoDetailPage => 'Няма подробна страница за този резултат.';

  @override
  String searchNoResults(String query) {
    return 'Няма резултати за $query.';
  }

  @override
  String get searchOther => 'Други';

  @override
  String get searchSubscriptions => 'Абонаменти и договори';

  @override
  String get searchTaskGone => 'Задачата вече не съществува.';

  @override
  String get searchTemplateDrafts => 'Проекти на шаблони';

  @override
  String get seedItemBroadcastFee =>
      'Пререгистрирайте таксата за радио и телевизия';

  @override
  String get seedItemCarInsurance =>
      'Пререгистрирайте автомобила (ако има такъв), променете адреса при застрахователите';

  @override
  String get seedItemDefrostFridge =>
      'Размразете хладилника, изразходвайте замразените храни';

  @override
  String get seedItemDepositReturn =>
      'Проследете връщането на депозита за старото жилище';

  @override
  String get seedItemDepositReturnDesc =>
      'Документирайте в книгата за депозита на предаването.';

  @override
  String get seedItemHandoverProtocol =>
      'Приемо-предавателен протокол за старото и новото жилище със снимки + подпис';

  @override
  String get seedItemInternet =>
      'Преместване или създаване на нов интернет/телефон';

  @override
  String get seedItemKeyHandoverDates =>
      'Уговорете часове за предаване на ключовете — старо/ново жилище';

  @override
  String get seedItemLeaseSigned =>
      'Договор за наем за нов апартамент, подписан, пояснение на депозита';

  @override
  String get seedItemMailForwarding =>
      'Настройте заявка за пренасочване на поща в пощенската служба';

  @override
  String get seedItemMeterPhotos =>
      'Снимайте показанията на измервателните уреди в старото жилище';

  @override
  String get seedItemMeterPhotosDesc =>
      'Най-добре записан директно в модула за предаване.';

  @override
  String get seedItemMovers =>
      'Ангажирайте фирма за преместване/транспорт или организирайте помощници';

  @override
  String get seedItemMovingDay =>
      'Ден на преместване: пребройте кашоните, QR сканиране при товарене/разтоварване';

  @override
  String get seedItemNamePlates =>
      'Табелки с име на звънеца/пощенската кутия, проверете жилището за дефекти';

  @override
  String get seedItemNotifyAddress =>
      'Информирайте работодателя, здравния осигурител, банката на нов адрес';

  @override
  String get seedItemPackingSupplies =>
      'Набавете кашони, опаковъчен материал, етикети; разчистете';

  @override
  String get seedItemRegistration =>
      'Регистрирайте адреса в службата за граждани';

  @override
  String get seedItemRegistrationDesc =>
      'Обичаен краен срок: 14 дни след нанасянето — моля, проверете на място.';

  @override
  String get seedItemStandingOrders =>
      'Проверка на постоянни поръчки и абонаменти за нови адреси/разходи';

  @override
  String get seedItemTerminateOld =>
      'Прекратете навреме договора за старото жилище';

  @override
  String get seedItemTerminateOldDesc =>
      'Провери крайния срок в договора за наем.';

  @override
  String get seedItemUnpackInventory =>
      'Всички кутии ли са разопаковани? Експортна инвентаризация за застраховка за домашно съдържание';

  @override
  String get seedItemUtilities =>
      'Електричество/газ: стар дерегистратор, нов регистър';

  @override
  String get seedItemUtilitiesDesc =>
      'Отбележете показанията на измервателните уреди в деня на предаването (модул „Предаване“).';

  @override
  String get seedKeyTypeBasement => 'Мазе';

  @override
  String get seedKeyTypeFlat => 'Плоско';

  @override
  String get seedKeyTypeFrontDoor => 'Входната врата';

  @override
  String get seedKeyTypeGarage => 'Гараж';

  @override
  String get seedKeyTypeMailbox => 'Пощенска кутия';

  @override
  String get seedKeyTypeOther => 'Други';

  @override
  String get seedRoomBalcony => 'Балкон/тераса';

  @override
  String get seedRoomBasement => 'Мазе';

  @override
  String get seedRoomBathroom => 'Баня';

  @override
  String get seedRoomBedroom => 'Спалня';

  @override
  String get seedRoomGarage => 'Гараж/паркинг';

  @override
  String get seedRoomHallway => 'Коридор';

  @override
  String get seedRoomKidsRoom => 'Детска стая';

  @override
  String get seedRoomKitchen => 'Кухня';

  @override
  String get seedRoomLivingRoom => 'Дневна';

  @override
  String get seedRoomOffice => 'Служба';

  @override
  String get seedRoomStorage => 'Складово помещение';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsBackupReminderSubtitle =>
      'Бележка, ако никога не е създавано резервно копие или не е създавано повече от 30 дни.';

  @override
  String get settingsBackupReminderTitle =>
      'Напомняне за резервно копие на началния екран';

  @override
  String get settingsBrowserOpenFailed => 'Браузърът не може да бъде отворен.';

  @override
  String get settingsCheckUpdates => 'Проверка за актуализации';

  @override
  String get settingsCopyDiagnostics => 'Копиране на диагностична информация';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Копия версия на приложението и информация за устройството в системния буфер. Нищо не се изпраща автоматично.';

  @override
  String get settingsDiagnosticsCopied => 'Диагностична информация копирана.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (компилация $buildString)\nВерсия на схемата: $schemaString\nПлатформа: Android (офлайн)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Блокира проверката за актуализации напълно: изобщо не се осъществява достъп до интернет — дори за „Проверка за актуализации“.';

  @override
  String get settingsForceOfflineTitle => 'Принудителен офлайн режим';

  @override
  String get settingsInstalledVersion => 'Инсталирана версия';

  @override
  String get settingsLanguage => 'Език';

  @override
  String get settingsLanguageHint =>
      'Език на интерфейса на приложението. „Език на системата“ използва езика на устройството ви, ако се поддържа, в противен случай английски.';

  @override
  String get settingsLanguageSystem => 'Език на системата';

  @override
  String get settingsOpenReleasePage => 'Отвори страницата на изданието';

  @override
  String get settingsReminderLeadEmpty =>
      'Моля, въведете поне едно валидно време.';

  @override
  String get settingsReminderLeadHelper =>
      'Например - 14,3 = 14 и 3 дни преди крайния срок. Използват се неточни аларми (без точни аларми); напомняния пристигат при приблизително. 09:00 часа.';

  @override
  String get settingsReminderLeadInvalid =>
      'Моля, въведете само цели числа, разделени от запетаята не са записани.';

  @override
  String get settingsReminderLeadLabel =>
      'Време преди напомняне (дни, разделени със запетая)';

  @override
  String get settingsReminderLeadSaved => 'Времето е записано.';

  @override
  String get settingsSectionAppearance => 'Външен вид';

  @override
  String get settingsSectionDiagnostics => 'Диагностика';

  @override
  String get settingsSectionPhotos => 'Снимки';

  @override
  String get settingsSectionReminders => 'Напомняния';

  @override
  String get settingsSectionUpdates => 'Обновяване';

  @override
  String get settingsStripExifSubtitle =>
      'Премахва GPS местата, наред с други неща, от вносни снимки. Може да се променя на снимка в диалога за внос.';

  @override
  String get settingsStripExifTitle =>
      'Премахване на данните EXIF за вноса (по подразбиране)';

  @override
  String get settingsThemeDark => 'Тъмно';

  @override
  String get settingsThemeLight => 'Светла';

  @override
  String get settingsThemeSystem => 'Система по подразбиране';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Версия $version е достъпна';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Версия $version е достъпна.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Проверката на актуализацията е блокирана от офлайн режим.';

  @override
  String get settingsUpdateCheckFailed =>
      'Проверката в момента не е възможна (няма мрежа или сървърът е недостъпен) — приложението продължава да работи нормално офлайн.';

  @override
  String get settingsUpdateInfoText =>
      'Приложението работи изцяло офлайн. Само проверката за актуализации използва интернет: тя изтегля малък файл с версията и сравнява версията — не се изпращат данни от устройството ви. Актуализациите изтегляте сами чрез страницата на изданието; приложението не инсталира нищо само.';

  @override
  String get settingsUpdateUpToDate => 'Вече си в течение.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (изграден $buildString)';
  }

  @override
  String get signAnyway => 'Подпиши така или иначе.';

  @override
  String get signBackToCheck => 'Обратно към проверката';

  @override
  String get signBothRequired =>
      'Необходими са и двата подписа (моля подпишете правилно, не само докоснете).';

  @override
  String get signChooseTitle => 'Избор на подпис';

  @override
  String get signClearSignature => 'Изчистване на подписа';

  @override
  String get signConfirmMessage =>
      'След подписването докладът е заключен и вече не може да се променя. Веригата е замръзнала. Тогава корекции са възможни само като нова версия.';

  @override
  String get signConfirmTitle => 'Да се подпише ли предаването?';

  @override
  String signCreatedOn(String date) {
    return 'Създаден на $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Подписът „$name“ ще бъде изтрит заедно с файловете му. Вече създадените PDF файлове остават непроменени.';
  }

  @override
  String get signDeleteTitle => 'Изтриване на подпис?';

  @override
  String get signDeleteTooltip => 'Изтриване на подпис';

  @override
  String get signDeleted => 'Подписът е изтрит.';

  @override
  String get signDisclaimerShort =>
      'Подписите са обикновени електронни подписи, а не квалифициран електронен подпис по eIDAS. Хеш-веригата прави последващите промени откриваеми.';

  @override
  String get signDisclaimerTime =>
      'Забележка: времената идват от часовника на устройството и не са обезопасени. Подписите не са квалифициран електронен подпис по eIDAS.';

  @override
  String get signDrawNew => 'Показване на нов';

  @override
  String get signDrawNewEllipsis => 'Нарисувай нов...';

  @override
  String get signDrawTitle => 'Показване на подписа';

  @override
  String get signEmptyOrTooShort => 'Подписът е празен или твърде кратък.';

  @override
  String get signEmptyText =>
      'Все още няма запис.\nНачертайте подпис и го използвайте толкова често, колкото искате за вграждане в PDFs.';

  @override
  String get signFileMissing => 'Файлът липсва!';

  @override
  String get signImageNote =>
      'Подписът се вмъква като изображение. Това не е цифров (криптографски) подпис.';

  @override
  String get signIncompleteText =>
      'Тези точки все още липсват. Сега можете да се върнете към проверката или да подпишете умишлено въпреки това.';

  @override
  String get signIncompleteTitle => 'Докладът е все още непълен';

  @override
  String get signInfoBody =>
      'Нарисувайте веднъж и поставяйте върху PDF страници колкото често искате. Запазва се само рисунката на щриха (прозрачна) — това не е квалифициран електронен подпис по eIDAS.';

  @override
  String get signInfoTitle => 'За какво се съхраняват подписите?';

  @override
  String get signIntro =>
      'И двете страни подписват директно на устройството. След това хеш веригата се изчислява и предаването е заключено.';

  @override
  String signLandlordSignature(String name) {
    return 'Подпис на наемодателя ($name)';
  }

  @override
  String get signNameHint => 'напр. името ми';

  @override
  String get signNameLabel => 'Име на подписа';

  @override
  String get signNameRequired => 'Моля въведете име за подписа.';

  @override
  String get signNavSubtitleSigned => 'Проверка на подписите и хешовата верига';

  @override
  String get signNavSubtitleUnsigned =>
      'Наемателят и наемодателят подписват, хеш-веригата се замразява';

  @override
  String get signNoneYetLong =>
      'Не съхраняван подпис все още  го създавате първи под  почерк.';

  @override
  String get signNoneYetShort =>
      'Не е записан подпис все още  го създадете първо.';

  @override
  String get signNowButton => 'Подпиши сега и заключи.';

  @override
  String get signPadLabel => 'Подпис';

  @override
  String get signPlaceTitle => 'Подпис на мястото';

  @override
  String get signRenderFailed => 'Подписът не може да бъде предаден.';

  @override
  String get signSaved => 'Подписът е записан.';

  @override
  String get signSavedFile => 'Запис на подпис (SVG файл)';

  @override
  String get signSavedTitle => 'Съхранявани подписи';

  @override
  String get signSignedSubtitle => 'Това предаване е заключено.';

  @override
  String get signSignedTitle => 'Подписано';

  @override
  String get signSigningButton => 'Подпис...';

  @override
  String get signSuccess => 'Подписано и заключено.';

  @override
  String signTenantSignature(String name) {
    return 'Подпис на наемателя ($name)';
  }

  @override
  String get signTitle => 'Подписване';

  @override
  String get signUndoStroke => 'Отмяна на последния щрих';

  @override
  String get signViewTitle => 'Преглед на подписите';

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
      other: '$charsString знака',
      one: '1 знак',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString думи',
      one: '1 дума',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString реда',
      one: '1 ред',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 знака';

  @override
  String storageDeleteExportMessage(String name) {
    return '$name ще бъдат изтрити завинаги.';
  }

  @override
  String get storageDeleteExportTitle => 'Изтриване на експорта?';

  @override
  String get storageDeleteExportTooltip => 'Изтриване на експорта';

  @override
  String storageDeleteFileMessage(String path) {
    return '$path ще бъдат изтрити завинаги. Това не може да бъде отменено.';
  }

  @override
  String get storageDeleteFileTitle => 'Изтриване на файл?';

  @override
  String get storageDeleteFileTooltip => 'Изтриване на файл';

  @override
  String get storageEmptyReport => 'Няма доклад.';

  @override
  String get storageExportsSection => 'Експорти';

  @override
  String get storageHealthSubtitle =>
      'Разширена проверка: база данни, индекс на търсене, файлове, хаш вериги, разрешения, актуализация и офлайн статус. Само за четене; ремонт само на изрично действие.';

  @override
  String get storageIntegrityError => 'Цялост на базата данни: ГРЕШКА';

  @override
  String get storageIntegrityNote =>
      'Проверено с PRAGMA integrity_check. Ако има грешки, възстановете резервно копие от непокътнат файл.';

  @override
  String get storageIntegrityOk => 'Цялост на базата данни: OK';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString медийни файлове',
      one: '1 медиен файл',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Няма налични файлове за износ.';

  @override
  String get storageNoOrphans => 'Не са намерени файлове без препратка.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString файлове без справка',
      one: '1 файл без справка',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Тези файлове вече не се използват от никой запис. Изтриването е постоянно.';

  @override
  String get storageOrphansSection =>
      'Медийни файлове без препратка (без собственик)';

  @override
  String get storageTitle => 'Съхранение и цялост';

  @override
  String storageTotalSize(String size) {
    return 'Общ размер: $size';
  }

  @override
  String get subAddTitle => 'Добавяне на абонамент';

  @override
  String get subAmountLabel => 'Сума';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/месец)';
  }

  @override
  String get subBillingLabel => 'Сметки';

  @override
  String subCancelBySuffix(String date) {
    return 'Прекратете по: $date';
  }

  @override
  String get subCycleHalfyearly => 'полугодие';

  @override
  String get subCycleMonthly => 'месечно';

  @override
  String get subCycleQuarterly => 'тримесечие';

  @override
  String get subCycleWeekly => 'седмично';

  @override
  String get subCycleYearly => 'Годишно';

  @override
  String get subDeadlinePassedSuffix => ' — срокът е изтекъл!';

  @override
  String subDeleteMessage(String title) {
    return 'Абонаментът „$title“ ще бъде изтрит.';
  }

  @override
  String get subDeleteTitle => 'Изтриване на абонамент?';

  @override
  String get subEditTitle => 'Редактиране на абонамент';

  @override
  String get subEmpty =>
      'Няма записани абонаменти или договори.\nВъведете текущите си договори, за да държите под око месечните и годишните разходи и сроковете за предизвестие.';

  @override
  String get subFab => 'Абонамент';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Абонаментът $title ще бъде отбелязан като прекратен и вече няма да се брои за месечна тежест.';
  }

  @override
  String get subMarkCancelledTitle => 'Марк като прекратен?';

  @override
  String get subMarkCancelledTooltip => 'Маркиране като прекратено';

  @override
  String get subMonthlyTotalTitle => 'Месечна тежест на всички абонаменти';

  @override
  String get subNextRenewalLabel => 'Следващо подновяване / край на договора';

  @override
  String get subNotFound => 'Абонаментът не е намерен.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Терминирайте от: $deadline (подновяване: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '= подновяване минус период на предизвестие.';

  @override
  String subPerYear(String amount) {
    return 'година: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Проекция: $monthly на месец · $yearly на година';
  }

  @override
  String get subProviderLabel => 'Доставчик';

  @override
  String subRenewalSuffix(String date) {
    return 'Подновяване: $date';
  }

  @override
  String get subTitle => 'Абонаменти и договори';

  @override
  String get termAidCatAll => 'Всички';

  @override
  String get termAidCatBehoerde => 'Органи и доказателства';

  @override
  String get termAidCatGeld => 'Пари и депозит';

  @override
  String get termAidCatUebergabe => 'Предаване';

  @override
  String get termAidCatUmzug => 'Преместване & логистика';

  @override
  String get termAidCatVertrag => 'Договор и прекратяване';

  @override
  String get termAidDisclaimer =>
      'Кратки насоки за ежедневието не правни съвети.';

  @override
  String get termAidEntrySubtitle =>
      'Немски технически термини, преведени и обяснени накратко';

  @override
  String get termAidExplanationLabel => 'Обяснение на немски език';

  @override
  String get termAidGermanLabel => 'Немски термин';

  @override
  String get termAidIntro =>
      'Немски специализирани термини, свързани с наемане и преместване — преведени и обяснени накратко, за да можете правилно да разбирате писма, договори и документи.';

  @override
  String get termAidNoResults => 'Не е открит термин.';

  @override
  String get termAidSearchHint => 'Търсене на термин ...';

  @override
  String get termAidTitle => 'Помощник за немски термини';

  @override
  String tplAddEntry(String label) {
    return '$label: Добави запис';
  }

  @override
  String get tplAddItem => 'Добавяне на елемент';

  @override
  String get tplAlignCenter => 'Центрирано';

  @override
  String get tplAlignLeft => 'Ляво';

  @override
  String get tplApply => 'Прилагане';

  @override
  String get tplChangeDesign => 'Промяна на дизайна';

  @override
  String get tplChoosePhoto => 'Избор на снимка';

  @override
  String get tplContinueToForm => 'Напред към формуляра';

  @override
  String get tplContinueToText => 'Продължение на текста';

  @override
  String get tplCreatePdf => 'Създаване на PDF';

  @override
  String get tplCustomRateHint => 'напр. 8.5';

  @override
  String get tplCustomRateLabel => 'Потребителска ставка (в проценти)';

  @override
  String get tplDesignIntro =>
      'Първо избери дизайн. Можете да го промените по-късно със същите данни.';

  @override
  String get tplDocumentGone => 'Този документ вече не съществува.';

  @override
  String get tplDocumentNotFound => 'Документът не е намерен';

  @override
  String get tplDocumentTextLabel =>
      'Текст на документа (свободно редактируем)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Вписване $numberString';
  }

  @override
  String get tplExport => 'Експортиране';

  @override
  String get tplExportCancelled => 'Експортирането е отменено.';

  @override
  String get tplFillAtLeastOneItem => 'Моля, попълнете поне един артикул.';

  @override
  String tplFillField(String label) {
    return 'Моля, попълнете тук $label.';
  }

  @override
  String get tplFullTextNote => 'Пълният текст винаги се приема в PDF.';

  @override
  String get tplItemDescription => 'Описание';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Позиция $numberString';
  }

  @override
  String get tplItemQuantity => 'Количество';

  @override
  String get tplItemUnitPrice => 'Единична цена';

  @override
  String get tplItems => 'Елементи';

  @override
  String get tplPdfSaved => 'PDF записани.';

  @override
  String get tplPdfSavedToVault => 'PDF-то е записано в трезора.';

  @override
  String get tplPdfShared => 'PDF беше споделена.';

  @override
  String get tplPhotoTaken => 'Снимката е приета.';

  @override
  String get tplRemoveEntry => 'Премахване на запис';

  @override
  String get tplRemoveItem => 'Премахване на елемент';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Липсва необходимото поле: $label';
  }

  @override
  String get tplReset => 'Нулиране';

  @override
  String get tplSaveToVault => 'Запис в трезора';

  @override
  String get tplSaveToVaultAgain => 'Запис в трезора отново';

  @override
  String get tplSavedInVaultBanner => 'Този PDF е записан в трезора.';

  @override
  String get tplShare => 'Споделяне';

  @override
  String get tplSmallBusinessNote => 'Малък бизнес (§ 19 UStG): без ДДС.';

  @override
  String get tplStepDesign => 'Дизайн';

  @override
  String get tplStepForm => 'Форма';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Стъпка $stepString на $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Текст';

  @override
  String tplTotalsGross(String gross) {
    return 'Общо: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Нето $net · ДДС $vat';
  }

  @override
  String get tplTypoAccentColor => 'Цвят на лентата на акцента/главата';

  @override
  String get tplTypoBodyText => 'Текст на тялото';

  @override
  String get tplTypoBodyWeight => 'Дебелина на основния текст';

  @override
  String get tplTypoCustomColorLabel =>
      'Потребителски цвят (хекс, напр. 37474F)';

  @override
  String get tplTypoDefault => 'По подразбиране';

  @override
  String tplTypoDesignNote(String name) {
    return 'Дизайн: $name - промените се запазват с проекта.';
  }

  @override
  String get tplTypoFontFamily => 'Семейство шрифтове';

  @override
  String get tplTypoFontSizeTotal => 'Общ размер на шрифта';

  @override
  String get tplTypoHeaderAlign => 'Подравняване на заглавната част';

  @override
  String get tplTypoHeadingLetterSpacing => 'Разстояние между буквите';

  @override
  String get tplTypoHeadingWeight => 'Дебелина на заглавията';

  @override
  String get tplTypoHeadings => 'Заглавия';

  @override
  String get tplTypoLineSpacing => 'Разстояние между редовете';

  @override
  String get tplTypoOverflowWarning =>
      'Забележка: избраният размер е много голям. Поради това дългите секции могат да се влеят върху други страници или да преливат в фиксирани оформления (странична лента/header лента) . .';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Цвят на текста';

  @override
  String get tplTypography => 'Типография';

  @override
  String get tplWeightBold => 'Удебелен';

  @override
  String get tplWeightLight => 'Лек';

  @override
  String get tplWeightMedium => 'Среден';

  @override
  String get tplWeightRegular => 'Нормално';

  @override
  String get tplWeightThin => 'Тънък';

  @override
  String get unitDays => 'Дни';

  @override
  String get unitMonths => 'Месеци';

  @override
  String get unitWeeks => 'Седмици';

  @override
  String get vaultCategoryContract => 'Договор';

  @override
  String get vaultCategoryIdCopy => 'Копие от ID/карта';

  @override
  String get vaultCategoryInsurance => 'Застраховка';

  @override
  String get vaultCategoryInvoice => 'Фактура';

  @override
  String get vaultCategoryOther => 'Други';

  @override
  String get vaultCategoryWarranty => 'Гаранция';

  @override
  String get vaultCreateImportFile => 'Импортиране на файл';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Поставете съществуващ файл (PDF, изображение, текст ...) в трезора';

  @override
  String get vaultCreateNewTextDoc => 'Нов текстов документ';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Напишете в редактора с форматиране, таблици и изображения, редактиране отново по всяко време';

  @override
  String vaultDocCancelBySuffix(String date) {
    return '· прекратяване по $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return '· завършва $date';
  }

  @override
  String get vaultDocReminderOnSuffix => '· напомняне за';

  @override
  String get vaultDocumentFab => 'Документ';

  @override
  String get vaultEmergencyTileSubtitle => 'Аварийни данни за печат PDF';

  @override
  String get vaultEmptyCategory => 'Няма документи в тази категория.';

  @override
  String get vaultEmptyDocuments =>
      'Все още няма документи в трезора.\nДокументите се внасят чрез избор на файлове и остават на устройството.';

  @override
  String get vaultFilterAll => 'Всички';

  @override
  String get vaultNotes => 'Забележки';

  @override
  String get vaultNotificationsNotAllowed =>
      'Нотификациите не са позволени. Крайният срок остава видим в приложението, но няма да пристигне напомняне.';

  @override
  String get vaultPdfToolsTile => 'Инструменти за PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Сливане, компресиране, вграждане на подпис, наистина редактиране';

  @override
  String get vaultSaving => 'Спасяване...';

  @override
  String get vaultShare => 'Дял';

  @override
  String get vaultStatus => 'Състояние';

  @override
  String get vaultSubsTileSubtitle =>
      'Месечни/годишни разходи и срокове за предизвестие';

  @override
  String get vaultTitle => 'Трезор и крайни срокове';

  @override
  String get vaultTitleRequired => 'Моля въведете заглавие';

  @override
  String get vaultUnitLabel => 'Единица';

  @override
  String get csvAddColumn => 'Добавяне на колона';

  @override
  String get csvAddRow => 'Добавяне на ред';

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

    return 'Клетка $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Изтриване на колона';

  @override
  String get csvDeleteRow => 'Изтриване на ред';

  @override
  String get csvEditorTitle => 'Редактор на таблици';

  @override
  String get csvExportCsv => 'Експортиране като CSV';

  @override
  String get csvExportPdf => 'Експортиране като PDF';

  @override
  String get csvFilterHint => 'Филтър (филтриране на редове)';

  @override
  String get csvFormulaHint =>
      'Забележка: Съдържание, започващо с =, +, - или @, се неутрализира като текст при експортиране.';

  @override
  String get csvFormulaWarning =>
      'Някои клетки започват с =, +, - или @. При записване и експортиране те се неутрализират като текст, така че програмите за електронни таблици да не ги изпълняват като формули.';

  @override
  String get csvFormulaWarningTitle => 'Защитата от формули е активна';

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

    return 'Разделител: $delimiter · Кодиране: $encoding · $rowsString реда · $colsString колони';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Визуализацията е ограничена до първите $countString реда.';
  }

  @override
  String get csvSortAsc => 'Сортиране във възходящ ред';

  @override
  String get csvSortDesc => 'Сортиране в низходящ ред';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Таблицата има $cellsString клетки — редакторът поддържа най-много $maxString клетки.';
  }

  @override
  String get docEditRaw => 'Редактиране на суров текст';

  @override
  String get docFind => 'Търсене';

  @override
  String get docFindHint => 'Текст за търсене';

  @override
  String get docFindNext => 'Следващ';

  @override
  String get docFindPrevious => 'Предишен';

  @override
  String get docNoMatches => 'Няма съвпадения';

  @override
  String get docReplace => 'Замяна';

  @override
  String get docReplaceAll => 'Замяна на всички';

  @override
  String get docReplaceHint => 'Заместване';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Извършени са $countString замени.';
  }

  @override
  String get docxStructExportDocx => 'Експортиране като DOCX';

  @override
  String get docxStructExportPdf => 'Експортиране като PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Заглавие $levelString';
  }

  @override
  String get docxStructHint =>
      'Докоснете блок, за да редактирате текста му. Форматирането и изображенията се запазват.';

  @override
  String get docxStructListItem => 'Елемент от списък';

  @override
  String get docxStructParagraph => 'Абзац';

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

    return 'Таблица ($rowsString реда, $colsString колони)';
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

    return 'Клетка $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Редактор на структура';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Документът има $paragraphsString абзаца — редакторът на структура поддържа най-много $maxString абзаца.';
  }

  @override
  String get errCsvUnclosedQuote => 'Файлът CSV съдържа незатворена кавичка.';

  @override
  String get errTextOddUtf16Length =>
      'Текстовият файл е повреден (нечетен брой байтове за UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Един запис в архива е твърде голям.';

  @override
  String get errZipInvalid => 'Архивът не е валиден ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Архивът има подозрително съотношение на компресия и беше отхвърлен.';

  @override
  String get errZipTooLarge => 'Архивът е твърде голям като цяло.';

  @override
  String get errZipTooManyEntries => 'Архивът съдържа твърде много записи.';

  @override
  String get errZipUnsafeName =>
      'Архивът съдържа небезопасно име на файл и беше отхвърлен.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Кодиране: $encoding · Край на ред: $lineEnding · Версия $versionString';
  }

  @override
  String get extDocImportedLabel => 'Импортиран';

  @override
  String get extDocLegacyFormat =>
      'Този стар формат (.doc/.odt) може само да се съхранява и споделя. За да го редактирате, първо го преобразувайте в модерен формат (напр. DOCX).';

  @override
  String get extDocLegacyTitle => 'Стар формат — само преглед';

  @override
  String get extDocOpenEditor => 'Отваряне в редактора (кодирането се запазва)';

  @override
  String get extDocProvenanceTitle => 'Произход';

  @override
  String get extDocReadFailed => 'Файлът не можа да бъде прочетен.';

  @override
  String get extDocRedo => 'Възстановяване';

  @override
  String get extDocSaveBackFailed =>
      'Запазването обратно в оригинала не бе успешно — копието в трезора беше запазено.';

  @override
  String get extDocSaveBackNoGrant =>
      'Няма разрешение за запис в оригинала — копието в трезора беше запазено.';

  @override
  String get extDocSaveToOriginal => 'Запазване в оригинала';

  @override
  String get extDocSavedToOriginal => 'Запазено в оригинала и в трезора.';

  @override
  String get extDocTooLarge => 'Файлът е твърде голям за отваряне.';

  @override
  String get extDocTooLargeForEditor => 'Файлът е твърде голям за редактора.';

  @override
  String get extDocUndo => 'Отмяна';

  @override
  String get extDocUnsupported =>
      'Този формат може само да се съхранява и споделя.';

  @override
  String get extDocVersionLabel => 'Версия';
}
