// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get add => 'Додати';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Для передач без хешів компонентів (старі дані): $countString — там діє лише загальний результат ланцюжка.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Компоненти, що відхиляються: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Передача $label ($id): ланцюжок НЕ збігається.';
  }

  @override
  String get auditChainNone => 'Немає підписаних передач — нічого перевіряти.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Усі підписані передачі перевірено: $totalString (хеш ланцюжка та, за наявності, хеші компонентів збігаються).';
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

    return 'Перевірено $okString з $totalString підписаних передач, із відхиленням/помилкою: $failuresString. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Наявні підписані передачі: $countString, але перевірка в цьому контексті була недоступна.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Передача $id: перевірка не вдалася ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Не вдалося виконати перевірку цілісності ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Додатково порушень зовнішніх ключів: $countString (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check не дала результату.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (дослівно). PRAGMA foreign_key_check: порушень немає. Версія схеми $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Відновіть резервну копію з неушкодженого файлу.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check повідомила: $violations';
  }

  @override
  String get auditFilesClean => 'Немає осиротілих і відсутніх файлів.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Записів бази даних без файлу (відсутні): $countString: $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Осиротілих файлів без запису в базі даних: $countString.';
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

    return 'Файлів у папці медіа: $onDiskString, шляхів із посиланнями: $referencedString, мініатюр: $thumbnailsString (похідні, без власного посилання).';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Рядків індексу, що посилаються на записи, яких більше немає: $countString (можливі застарілі результати пошуку).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Команда FTS5 «integrity-check» повідомила про помилку.';

  @override
  String get auditFtsIntegrityOk =>
      'Команда FTS5 «integrity-check» виконалася успішно (внутрішня структура індексу в порядку).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Команда FTS5 «integrity-check» не підтримується вбудованою версією SQLite — натомість перевірено звірку посилань нижче.';

  @override
  String get auditFtsMissing =>
      'Таблиця FTS5 «search_index» не існує — повнотекстовий пошук повертається до повільнішого пошуку LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Жоден рядок індексу не посилається на видалені записи.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Рядків індексу: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Усі файли зі збереженим хешем перевірено: $totalString (скорочення вибірки не знадобилося).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Файлів, що НЕ збігаються зі збереженим хешем або відсутні: $countString: $list';
  }

  @override
  String get auditHashesNone =>
      'Немає файлів зі збереженим SHA-256 — нічого перевіряти.';

  @override
  String get auditHashesOkSuffix => 'Усі перевірені хеші збігаються.';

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

    return 'Вибірка з $checkedString файлів (із $totalString файлів зі збереженим хешем; обмеження до $limitString з міркувань продуктивності, вибір у порядку шляхів — решта файлів, $restString, не входила до вибірки).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«Примусовий офлайн-режим» УВІМКНЕНО: перевірку оновлень повністю заблоковано, жодного доступу до інтернету не відбувається.';

  @override
  String get auditOfflineNotForced =>
      '«Примусовий офлайн-режим» ВИМКНЕНО: єдине використання мережі застосунком залишається необов’язкова перевірка оновлень; усі функції працюють офлайн.';

  @override
  String get auditPermBootPurpose =>
      'Перепланувати нагадування після перезавантаження пристрою.';

  @override
  String get auditPermCameraPurpose => 'QR-сканування та фото в застосунку.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Дозволів, задекларованих у маніфесті: $countString.';
  }

  @override
  String get auditPermInternetPurpose =>
      'Лише для перевірки оновлень (невеликий файл версії).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Під час виконання не можна перевірити окремо (немає наявного механізму) — лише задекларовано.';

  @override
  String get auditPermNotificationsPurpose =>
      'Локальні нагадування про строки.';

  @override
  String get auditPermRuntimeDenied => 'Стан під час виконання: НЕ надано.';

  @override
  String get auditPermRuntimeGranted => 'Стан під час виконання: надано.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Стан під час виконання тут не можна запитати.';

  @override
  String get auditPermRuntimeUnknown =>
      'Стан під час виконання не можна визначити.';

  @override
  String get auditPermVibratePurpose => 'Вібрація під час сповіщень.';

  @override
  String get auditReasonHashDiffers => 'Хеш відрізняється';

  @override
  String get auditReasonMissing => 'Файл відсутній';

  @override
  String get auditReasonUnreadable => 'не читається';

  @override
  String get auditSourceDefectPhoto => 'Фото недоліку';

  @override
  String get auditSourceMeterPhoto => 'Фото лічильника';

  @override
  String get auditSourceMoveCasePhoto => 'Фото повернення/пошкодження';

  @override
  String get auditSourceSignature => 'Збережений підпис (SVG)';

  @override
  String get auditSourceVaultDocument => 'Документ сховища';

  @override
  String get auditTitleDbIntegrity => 'Цілісність бази даних';

  @override
  String get auditTitleFileHashes => 'Хеші файлів (SHA-256)';

  @override
  String get auditTitleFiles => 'Звірка файлів';

  @override
  String get auditTitleFts => 'Пошуковий індекс (FTS5)';

  @override
  String get auditTitleHashChain => 'Ланцюжок хешів підписаних передач';

  @override
  String get auditTitleOfflineMode => 'Офлайн-режим';

  @override
  String get auditTitlePermissions => 'Дозволи';

  @override
  String get auditTitleUpdateCheck => 'Остання перевірка оновлень';

  @override
  String get auditUpdateNotStored =>
      'Не збережено: застосунок наразі не зберігає час і результат перевірки оновлень постійно — результат видно лише під час поточного сеансу в налаштуваннях («Перевірити оновлення»). Тому раніший час чесно показати не можна.';

  @override
  String get backup => 'Резервна копія';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString запису',
      many: '$countString записів',
      few: '$countString записи',
      one: '1 запис',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Підтвердьте нижче: пароль втрачено = резервну копію втрачено.';

  @override
  String get backupContinue => 'Далі';

  @override
  String get backupContinueWithout => 'Продовжити без цього';

  @override
  String get backupCreateFull => 'Створити повну зашифровану резервну копію';

  @override
  String get backupCreatePartial =>
      'Створити часткову зашифровану резервну копію';

  @override
  String get backupEnterPasswordFirst =>
      'Спочатку введіть пароль резервної копії.';

  @override
  String get backupExportCancelled =>
      'Резервна копія залишилася в папці застосунку (експорт скасовано).';

  @override
  String get backupFailed => 'Не вдалося створити резервну копію';

  @override
  String get backupFreeSpaceNote =>
      'Перед створенням перевірте, чи достатньо вільного місця в місці призначення — застосунок не може надійно визначити обсяг вільного місця.';

  @override
  String get backupFromNewerVersion =>
      'Цю резервну копію створено в новішій версії застосунку. Спочатку оновіть застосунок — нічого не змінено.';

  @override
  String get backupFullSelectionNote =>
      'Вибрано всі розділи: буде створено повну резервну копію.';

  @override
  String get backupLoadingOverview => 'Завантаження огляду …';

  @override
  String get backupLossCheckbox =>
      'Я розумію: якщо я втрачу пароль, резервну копію буде остаточно втрачено.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor нічого не зберігає на серверах. Зашифрована резервна копія — єдиний захист. Без пароля резервну копію не відкриє ніхто — навіть підтримка. Пароль втрачено = резервну копію втрачено.';

  @override
  String get backupNoCloudTitle => 'Немає хмарної резервної копії';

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

    return '$area: записів: $recordsString, медіафайлів: $mediaString ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'База даних: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Орієнтовний потрібний обсяг для вибору: $size (оцінка)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Орієнтовний потрібний обсяг для вибору: $size (оцінка, верхня межа — часткова резервна копія зазвичай менша)';
  }

  @override
  String get backupOverviewLoadFailed => 'Не вдалося завантажити огляд';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Версія застосунку $appVersion · Схема бази даних $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Розділи $areas відновлено з резервної копії. Усі інші розділи залишилися без змін. Перезапуск застосунку не потрібен.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Часткове відновлення завершено';

  @override
  String get backupPartialSelectionNote =>
      'Часткова резервна копія: до копії потраплять лише вибрані розділи; під час відновлення всі інші розділи залишаться без змін.';

  @override
  String get backupPasswordLabel => 'Пароль резервної копії (мін. 10 символів)';

  @override
  String get backupPasswordRepeatLabel => 'Повторіть пароль';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Надійність пароля: $strengthString з 4';
  }

  @override
  String get backupPasswordsMismatch => 'Паролі не збігаються.';

  @override
  String get backupPickFile =>
      'Вибрати файл резервної копії та переглянути попередній перегляд';

  @override
  String get backupRestoreAborted =>
      'Відновлення перервано — нічого не змінено.';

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

    return 'Переїздів: $movesString, документів: $documentsString, медіафайлів: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Попередні дані не було замінено.';

  @override
  String get backupRestoreDoneMessage =>
      'Тепер повністю закрийте застосунок і запустіть його знову, щоб відкрилася відновлена база даних.';

  @override
  String get backupRestoreDoneTitle => 'Відновлення завершено';

  @override
  String get backupRestoreFullNote =>
      'Поточні дані спочатку буде збережено в папці застосунку, а потім замінено резервною копією.';

  @override
  String get backupRestoreFullTitle => 'Відновити резервну копію?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Створено $createdAt\nВерсія застосунку $appVersion, схема $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Примітка: продовження без безпекової копії.';

  @override
  String get backupRestoreOperation => 'Відновлення';

  @override
  String get backupRestorePartialNote =>
      'Буде замінено лише розділи, що містяться в копії; усі інші дані залишаться без змін.';

  @override
  String get backupRestorePartialTitle => 'Відновити часткову резервну копію?';

  @override
  String get backupRestorePasswordLabel => 'Пароль резервної копії';

  @override
  String get backupRestoreSafetyOffer =>
      'Перед цим буде запропоновано безпекову резервну копію поточних даних.';

  @override
  String get backupRestoreScopeFull => 'Повна резервна копія';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Обсяг: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Часткова резервна копія ($areas)';
  }

  @override
  String get backupRestoreSection => 'Відновити резервну копію';

  @override
  String get backupSafetyCreated =>
      'Безпекову резервну копію поточних даних створено в папці застосунку.';

  @override
  String get backupSafetyPasswordLabel =>
      'Пароль для безпекової резервної копії';

  @override
  String get backupSafetyText =>
      'Перед відновленням поточні дані можна зберегти як окрему повну резервну копію (ім’я файлу містить «sicherheit»). Так відновлення можна скасувати.';

  @override
  String get backupSafetyTitle => 'Створити безпекову резервну копію?';

  @override
  String get backupSaveAndContinue => 'Зберегти та продовжити';

  @override
  String get backupSaved =>
      'Резервну копію збережено. Зберігайте файл і пароль окремо та в безпечному місці.';

  @override
  String get backupSelectAreaRequired => 'Виберіть принаймні один розділ.';

  @override
  String get backupShared => 'Резервною копією поділилися.';

  @override
  String get backupSignatureNote =>
      'Примітка щодо підпису: застосунок сам не може надійно визначити, чи є ця інсталяція тестовою версією, чи версією зі звичайним підписом. Якщо ця інсталяція ще є тестовою версією, пізнішу версію зі звичайним підписом не можна просто встановити поверх неї — тоді спочатку створіть резервну копію, видаліть стару версію та відновіть резервну копію в новій версії.';

  @override
  String get backupStep1Overview => 'Крок 1: Огляд';

  @override
  String get backupStep2Areas => 'Крок 2: Вибір розділів';

  @override
  String get backupStep3Password => 'Крок 3: Пароль';

  @override
  String get backupStep4Create => 'Крок 4: Створення та експорт';

  @override
  String get backupTitle => 'Резервна копія та відновлення';

  @override
  String get backupUnderstood => 'Зрозуміло';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Неправильний пароль або пошкоджений файл — нічого не змінено.';

  @override
  String get boxAddItem => 'Додати предмет';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString предметом',
      many: '$countString предметами',
      few: '$countString предметами',
      one: '1 предметом',
    );
    return 'Коробку буде остаточно видалено разом із $_temp0. Номер коробки не буде використано повторно.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Видалити коробку $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Видалити коробку';

  @override
  String get boxHistoryEmpty => 'Змін стану ще не записано.';

  @override
  String get boxHistoryError => 'Не вдалося завантажити історію.';

  @override
  String get boxHistoryLoading => 'Завантаження історії …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» буде видалено з коробки.';
  }

  @override
  String get boxItemDeleteTitle => 'Видалити предмет?';

  @override
  String get boxItemDeleteTooltip => 'Видалити предмет';

  @override
  String boxItemDisassembly(String note) {
    return '\nРозбирання: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Розбирання (необов’язково)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nШирина дверей: $widthString см';
  }

  @override
  String get boxItemDoorWidthLabel => 'Ширина дверей (см, необов’язково)';

  @override
  String get boxItemEditTitle => 'Редагувати предмет';

  @override
  String get boxItemEditTooltip => 'Редагувати предмет';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Оцінка: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Історія станів';

  @override
  String get boxItemNameLabel => 'Назва *';

  @override
  String get boxItemNotesLabel => 'Примітка';

  @override
  String get boxItemQuantityLabel => 'Кількість';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Кількість: $quantityString · Стан: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nСходи/доступ: $note';
  }

  @override
  String get boxItemStairsLabel => 'Сходи / доступ (необов’язково)';

  @override
  String get boxItemStatusDamaged => 'пошкоджено';

  @override
  String get boxItemStatusMissing => 'відсутній';

  @override
  String get boxItemStatusPacked => 'запаковано';

  @override
  String get boxItemStatusUnpacked => 'розпаковано';

  @override
  String get boxItemValueLabel => 'Оцінка (необов’язково)';

  @override
  String get boxItemsEmpty => 'У цій коробці ще немає предметів.';

  @override
  String get boxItemsTotalLabel => 'Сума оцінок';

  @override
  String get boxLabelField => 'Етикетка';

  @override
  String get boxNotFound => 'Коробку не знайдено.';

  @override
  String get boxNotesField => 'Примітки';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Коробка $numberString';
  }

  @override
  String get boxOpenFirst => 'Відкрити першою';

  @override
  String get boxOpenFirstHint =>
      'Ця коробка знадобиться в місці призначення першою (позначка у списку коробок).';

  @override
  String get boxRoomField => 'Кімната призначення';

  @override
  String get boxSaveButton => 'Зберегти коробку';

  @override
  String get boxSavedMessage => 'Коробку збережено.';

  @override
  String get boxSectionItems => 'Предмети';

  @override
  String get boxSegPacking => 'Пакування';

  @override
  String get boxSegSealed => 'Закрито';

  @override
  String get boxSegTransit => 'Транспортування';

  @override
  String get boxSegUnpacked => 'Розпаковано';

  @override
  String get boxStatusHistoryTitle => 'Історія станів коробки';

  @override
  String get boxStatusPacking => 'пакується';

  @override
  String get boxStatusSealed => 'закрито';

  @override
  String get boxStatusTransit => 'у дорозі';

  @override
  String get boxStatusUnpacked => 'розпаковано';

  @override
  String boxTargetPrefix(String room) {
    return 'Призначення: $room';
  }

  @override
  String get boxTitle => 'Коробка';

  @override
  String get boxesAddLabel => 'Коробка';

  @override
  String get boxesEmpty =>
      'Коробок ще немає. Створіть першу коробку — номер і QR-код буде призначено автоматично.';

  @override
  String get boxesNoOpenFirst =>
      'Коробок «відкрити першою» не позначено. Позначка встановлюється в коробці.';

  @override
  String get boxesOnlyOpenFirst => 'Лише коробки «відкрити першою»';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString з $totalString коробок';
  }

  @override
  String get boxesOpenFirstHint =>
      'Показати коробки, які в місці призначення відкривають першими';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Запаковано $packedString з $totalString коробок';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Прогрес пакування за кімнатами призначення';

  @override
  String get boxesTitle => 'Коробки';

  @override
  String get cancel => 'Скасувати';

  @override
  String get cancelPkgCreateAction => 'Створити';

  @override
  String get cancelPkgCreateTitle => 'Створити пакет розірвання';

  @override
  String get cancelPkgDeleteMessage =>
      'Пакет із його підтвердженням надсилання буде видалено. Договір і чернетка розірвання залишаться.';

  @override
  String get cancelPkgDeleteTitle => 'Видалити пакет розірвання?';

  @override
  String get cancelPkgDraftDeleted => 'Чернетку видалено';

  @override
  String get cancelPkgEditTitle => 'Редагувати пакет розірвання';

  @override
  String get cancelPkgEmpty => 'Пакета розірвання для цього договору ще немає.';

  @override
  String get cancelPkgFab => 'Пакет';

  @override
  String cancelPkgForTitle(String title) {
    return 'До: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'До розділу шаблонів';

  @override
  String get cancelPkgIntro =>
      'Застосунок нічого не надсилає. Пакет документує лише ваше власне надсилання розірвання — чернетка, спосіб надсилання, дата та номер відстеження в одному місці.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Розірвання: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Надсилання: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Номер відстеження: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Не вдалося завантажити пакети розірвання';

  @override
  String get cancelPkgNewTemplateAction =>
      'Створити нове розірвання в розділі шаблонів';

  @override
  String get cancelPkgNoDraft =>
      'Чернетки розірвання ще немає. Спочатку створіть розірвання в розділі шаблонів — пакет можна створити й без чернетки та пов’язати пізніше.';

  @override
  String get cancelPkgNoSendNote =>
      'Застосунок не надсилає розірвання — пакет документує лише ваше власне надсилання.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (інший шаблон)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Дата надсилання';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Електронна пошта';

  @override
  String get cancelPkgSentViaLabel => 'Спосіб надсилання';

  @override
  String get cancelPkgSentViaNone => 'Ще не надіслано';

  @override
  String get cancelPkgSentViaPersonal => 'Передано особисто';

  @override
  String get cancelPkgSentViaPortal => 'Онлайн-портал';

  @override
  String get cancelPkgSentViaPost => 'Пошта';

  @override
  String get cancelPkgStatusAcknowledged => 'Підтверджено';

  @override
  String get cancelPkgStatusCancelled => 'Скасовано';

  @override
  String get cancelPkgStatusDraft => 'Чернетка';

  @override
  String get cancelPkgStatusSent => 'Надіслано';

  @override
  String get cancelPkgTemplateLabel => 'Розірвання (чернетка шаблону)';

  @override
  String get cancelPkgTitle => 'Пакет розірвання';

  @override
  String get cancelPkgTrackingLabel =>
      'Номер відстеження (вільний текст, необов’язково)';

  @override
  String get cancelPkgWithoutDraft => 'Без чернетки';

  @override
  String get checklistAddTask => 'Завдання';

  @override
  String get checklistCategoryAdmin => 'Органи влади та реєстрація';

  @override
  String get checklistCategoryContracts => 'Договори';

  @override
  String get checklistCategoryFinance => 'Фінанси';

  @override
  String get checklistCategoryHome => 'Житло та пакування';

  @override
  String get checklistCategoryOther => 'Інше';

  @override
  String get checklistCustomTaskTitle => 'Власне завдання';

  @override
  String get checklistDisclaimer =>
      'Строки (наприклад, перереєстрація) є звичайними орієнтовними значеннями й відрізняються залежно від громади — перевірте на місці. Не юридична консультація.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · строк $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Немає завдань.';

  @override
  String get checklistFieldCategory => 'Категорія';

  @override
  String get checklistFieldDescription => 'Опис';

  @override
  String get checklistFieldOffsetHelper =>
      'наприклад, -14 = за 14 днів, 7 = після';

  @override
  String get checklistFieldOffsetLabel => 'Дні відносно дня переїзду';

  @override
  String get checklistFieldTitle => 'Назва *';

  @override
  String get checklistNoMovingDay =>
      'День переїзду не встановлено — строки показано без дати. Внесіть день переїзду в переїзді.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Зсув $daysString дн.';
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

    return 'Прогрес: $doneString з $totalString';
  }

  @override
  String get checklistTitle => 'Контрольний список';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Помилка';

  @override
  String get commonGenericError => 'На жаль, не вдалося. Спробуйте ще раз.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation: не вдалося.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation: не вдалося: $detail';
  }

  @override
  String get commonRetry => 'Спробувати ще раз';

  @override
  String get commonShowFullText => 'Показати повний текст';

  @override
  String get commonShowLess => 'Показати менше';

  @override
  String commonSomethingWrong(String error) {
    return 'Щось пішло не так.\n$error';
  }

  @override
  String get composeAddPage => 'Додати сторінку';

  @override
  String get composeCreateAndSave => 'Створити PDF і зберегти у сховищі';

  @override
  String get composeCreateFailed => 'Створення не вдалося';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сторінки',
      many: '$countString сторінок',
      few: '$countString сторінки',
      one: '1 сторінка',
    );
    return 'PDF створено та збережено у сховищі ($_temp0, SHA-256: $hash). Його можна відкрити через список документів у переглядачі.';
  }

  @override
  String get composeDeleteElement => 'Видалити елемент';

  @override
  String get composeDeletePage => 'Видалити сторінку';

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
      other: '$countString елементом',
      many: '$countString елементами',
      few: '$countString елементами',
      one: '1 елементом',
    );
    return 'Сторінку $pageString із $_temp0 буде видалено з композиції.';
  }

  @override
  String get composeDeletePageTitle => 'Видалити сторінку?';

  @override
  String get composeEditText => 'Редагувати текст';

  @override
  String get composeElementsHeading => 'Елементи сторінки (порядок малювання):';

  @override
  String get composeEnterTitle => 'Введіть назву.';

  @override
  String get composeExportExtra => 'Додатково експортувати створений PDF';

  @override
  String get composeExportExtraSaved => 'PDF додатково збережено.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сторінки',
      many: '$countString сторінок',
      few: '$countString сторінки',
      one: '1 сторінку',
    );
    return 'заповнює приблизно $_temp0 цього формату за цього розміру шрифту';
  }

  @override
  String get composeFormatLabel => 'Формат:';

  @override
  String get composeFullTextExported => 'Завжди експортується повний текст.';

  @override
  String get composeFullTextNote =>
      'Завжди береться та експортується повний текст — поле за довгого тексту показує лише уривок.';

  @override
  String get composeLandscape => 'Альбомна орієнтація';

  @override
  String get composeMoveUpDraw => 'Вгору (малювати поверх)';

  @override
  String get composeNewPdf => 'Новий PDF';

  @override
  String get composeNoElements => 'Елементів ще немає — додайте вгорі.';

  @override
  String get composeOverflowWarning =>
      'Попередження: текстовий блок виходить за нижній край сторінки. Експорт малює його як введено — перевірте позицію або розмір.';

  @override
  String get composePageBack => 'Сторінку назад';

  @override
  String get composePageForward => 'Сторінку вперед';

  @override
  String get composePortrait => 'Книжкова орієнтація';

  @override
  String get composeRedo => 'Повторити';

  @override
  String get composeTextBlock => 'Текстовий блок';

  @override
  String get composeTextMultilineLabel => 'Текст (можливі кілька рядків)';

  @override
  String composeTextPreview(String preview) {
    return 'Текст: $preview';
  }

  @override
  String get composeTitleInVault => 'Назва у сховищі';

  @override
  String get composeToggleVisibility =>
      'Показати/приховати (приховані елементи не експортуються)';

  @override
  String get composeUndo => 'Скасувати';

  @override
  String get composeWrapNote =>
      'Текст переноситься в блоці. Обов’язковим є перенесення шрифтом PDF під час експорту — попередній перегляд може мінімально відрізнятися.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString перенесеного рядка',
      many: '$countString перенесених рядків',
      few: '$countString перенесені рядки',
      one: '1 перенесений рядок',
    );
    return 'прибл. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Внести витрати';

  @override
  String get costsAddItem => 'Додати позицію';

  @override
  String get costsAddLabel => 'Витрати';

  @override
  String costsBudget(String amount) {
    return 'Бюджет: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Бюджет перевищено на $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (різниця: B − A)';
  }

  @override
  String get costsCompareLoading => 'Завантаження порівняння …';

  @override
  String get costsCompareTitle => 'Порівняти сценарії';

  @override
  String get costsCreate => 'Створити';

  @override
  String get costsCreateScenario => 'Створити сценарій';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Запис «$title» буде видалено.';
  }

  @override
  String get costsDeleteEntryTitle => 'Видалити запис?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Сценарій «$name» буде видалено з усіма позиціями.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Видалити сценарій?';

  @override
  String get costsDeleteScenarioTooltip => 'Видалити сценарій';

  @override
  String get costsEmpty =>
      'Витрат ще не внесено. Вносьте витрати на переїзд тут — із фото чека, якщо є.';

  @override
  String get costsFieldAmount => 'Сума (витрата)';

  @override
  String get costsFieldAmountPlain => 'Сума';

  @override
  String get costsFieldDate => 'Дата';

  @override
  String get costsFieldKind => 'Тип';

  @override
  String get costsFieldName => 'Назва *';

  @override
  String get costsFieldTitle => 'Позначення *';

  @override
  String costsIncome(String amount) {
    return 'Надходження: $amount';
  }

  @override
  String get costsInvalidAmount => 'Введіть дійсну суму.';

  @override
  String get costsItemDeleteTooltip => 'Видалити позицію';

  @override
  String get costsItemsError => 'Не вдалося завантажити позиції.';

  @override
  String get costsLoading => 'Завантаження …';

  @override
  String get costsNoBudget =>
      'Бюджет не встановлено — внесіть бюджет у переїзді, щоб бачити смугу прогресу.';

  @override
  String get costsNoReceipt => 'Немає фото чека';

  @override
  String get costsOnlyInA => 'лише в A';

  @override
  String get costsOnlyInB => 'лише в B';

  @override
  String get costsReceiptButton => 'Чек';

  @override
  String get costsReceiptPresent => 'Фото чека є';

  @override
  String get costsScenarioA => 'Сценарій A';

  @override
  String get costsScenarioAlternative => 'Альтернативний сценарій';

  @override
  String get costsScenarioB => 'Сценарій B';

  @override
  String get costsScenarioEstimate => 'Кошторис';

  @override
  String get costsScenarioInvoice => 'Рахунок';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сценарію',
      many: '$countString сценаріїв',
      few: '$countString сценарії',
      one: '1 сценарій',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Порівнювати кошторис, рахунок та альтернативи';

  @override
  String get costsScenariosTitle => 'Сценарії витрат';

  @override
  String get costsSumLabel => 'Сума';

  @override
  String get costsTitle => 'Витрати та бюджет';

  @override
  String costsTotalExpenses(String amount) {
    return 'Витрати загалом: $amount';
  }

  @override
  String get costsTotalLabel => 'Загалом';

  @override
  String get customRemindersBody =>
      'Локальні сповіщення перед днем розірвання або закінченням договору. Порожньо = немає власних нагадувань.';

  @override
  String get customRemindersEmpty => 'Немає власних нагадувань.';

  @override
  String get customRemindersTitle => 'Власні нагадування';

  @override
  String get dashboardActiveMove => 'Активний переїзд';

  @override
  String get dashboardBackupOld =>
      'Останню резервну копію створено понад 30 днів тому';

  @override
  String get dashboardBackupWarning =>
      'Без резервної копії дані буде втрачено в разі втрати пристрою. Створіть зашифровану резервну копію .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Розірвати: $title';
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

    return 'Контрольний список: виконано $doneString з $totalString';
  }

  @override
  String get dashboardLastHandover => 'Остання передача';

  @override
  String dashboardMovingDay(String date) {
    return 'День переїзду: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Найближчі строки';

  @override
  String get dashboardNoActiveMove => 'Немає активного переїзду';

  @override
  String get dashboardNoActiveMoveHint =>
      'Створіть переїзд, щоб користуватися коробками та контрольним списком.';

  @override
  String get dashboardNoBackupYet => 'Резервну копію ще не створено';

  @override
  String get dashboardNoDeadlines => 'Немає строків.';

  @override
  String get dashboardNoHandover => 'Передачі ще не було';

  @override
  String get dashboardSignedSuffix => ' · підписано';

  @override
  String get dashboardTagline =>
      'Усе на цьому пристрої — без облікового запису, без мережі.';

  @override
  String get dashboardVaultCardText =>
      'Документи, підписки з прогнозом витрат і екстрену картку ви знайдете на вкладці сховища.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'спливає через $daysString дн.';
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
      other: 'Строк минув ($daysString дня тому)',
      many: 'Строк минув ($daysString днів тому)',
      few: 'Строк минув ($daysString дні тому)',
      one: 'Строк минув (1 день тому)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'строк спливає сьогодні';

  @override
  String get deadlineTomorrow => 'строк спливає завтра';

  @override
  String get defectsFirstRecorded => 'уперше зафіксовано';

  @override
  String get defectsHeader => 'Недоліки з часом';

  @override
  String get defectsNoPhotos => 'Немає фото';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фіксації',
      many: '$countString фіксацій',
      few: '$countString фіксації',
      one: '1 фіксація',
    );
    return '$_temp0, спочатку $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Фото $date · Хеш $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Стан кімнати: $condition · Тяжкість: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Стани кімнат з часом';

  @override
  String get defectsSeverityMajor => 'значна';

  @override
  String get defectsSeverityMinor => 'незначна';

  @override
  String get defectsTimelineEmpty => 'Немає недоліків у передачах цього житла.';

  @override
  String get defectsTimelineTitle => 'Хронологія недоліків';

  @override
  String get delete => 'Видалити';

  @override
  String get depositAdd => 'Застава';

  @override
  String get depositAmountLabel => 'Сума застави *';

  @override
  String get depositCreateTitle => 'Створити заставу';

  @override
  String get depositDeadlineKindReturn => 'Повернення застави';

  @override
  String get depositDeadlineKindUtilities => 'Перерахунок додаткових витрат';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Строки, внесені тут, походять від вас. Застосунок лише нагадує про них — він не перевіряє правову ситуацію й не надає юридичних консультацій.';

  @override
  String get depositDeadlinesOwnTitle => 'Строки є власними вказівками';

  @override
  String depositDeleteMessage(String amount) {
    return 'Запис застави на $amount буде видалено разом із його посиланнями на документи. Самі пов’язані документи залишаться у сховищі.';
  }

  @override
  String get depositDeleteTitle => 'Видалити заставу?';

  @override
  String get depositDeleted => 'Заставу видалено.';

  @override
  String get depositEditTitle => 'Редагувати заставу';

  @override
  String get depositEmpty =>
      'Заставу ще не внесено.\nВнесіть суму, стан оплати та свої строки — застосунок нагадає вам про них.';

  @override
  String depositHandoverLine(String address) {
    return 'Передача: $address';
  }

  @override
  String get depositHint =>
      'Примітка: строки є вашими власними вказівками. Застосунок лише нагадує про них і не надає юридичних консультацій.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Пов’язаних документів: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Пов’язані документи сховища';

  @override
  String get depositMemoTitle => 'Пам’ятка про заставу';

  @override
  String get depositNextDeadline => 'Наступний строк';

  @override
  String get depositNoVaultDocs =>
      'Немає документів у сховищі. Створіть, наприклад, квитанцію про заставу спочатку у сховищі.';

  @override
  String get depositNotSet => 'не встановлено';

  @override
  String get depositNotesLabel => 'Примітки';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'прострочено на $daysString дня',
      many: 'прострочено на $daysString днів',
      few: 'прострочено на $daysString дні',
      one: 'прострочено на 1 день',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Сплачена сума (необов’язково)';

  @override
  String depositPaymentLine(String status) {
    return 'Оплата: $status';
  }

  @override
  String get depositPaymentOpen => 'відкрито';

  @override
  String get depositPaymentPaid => 'сплачено повністю';

  @override
  String get depositPaymentPartial => 'сплачено частково';

  @override
  String get depositPaymentStatusLabel => 'Стан оплати';

  @override
  String get depositRemoveDeadline => 'Видалити строк';

  @override
  String get depositReturnDueLabel => 'Строк повернення (власна вказівка)';

  @override
  String depositReturnDueLine(String date) {
    return 'Повернення до: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Повернення: $status';
  }

  @override
  String get depositReturnOpen => 'відкрито';

  @override
  String get depositReturnPartial => 'повернено частково';

  @override
  String get depositReturnReturned => 'повернено повністю';

  @override
  String get depositReturnStatusLabel => 'Стан повернення';

  @override
  String get depositReturnWithheld => 'утримано';

  @override
  String get depositReturnedAmountLabel => 'Повернена сума (необов’язково)';

  @override
  String get depositSaved => 'Заставу збережено.';

  @override
  String depositTileTitle(String amount) {
    return 'Застава: $amount';
  }

  @override
  String get depositTitle => 'Сховище застави';

  @override
  String get depositUtilitiesDueLabel =>
      'Строк перерахунку додаткових витрат (власна вказівка)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Перерахунок додаткових витрат до: $date';
  }

  @override
  String get diffValueNo => 'Ні';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString рядка',
      many: '$countString рядків',
      few: '$countString рядки',
      one: '1 рядок',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'вибрано';

  @override
  String get diffValueYes => 'Так';

  @override
  String get docAddTitle => 'Додати документ';

  @override
  String get docAddedLabel => 'Додано';

  @override
  String get docCategory => 'Категорія';

  @override
  String get docContractEndLabel => 'Закінчення договору / дата закінчення';

  @override
  String docDeleteMessage(String title) {
    return 'Документ «$title» і його файл буде видалено зі сховища.';
  }

  @override
  String get docDeleteTitle => 'Видалити документ?';

  @override
  String get docDocxSaved => 'Документ збережено.';

  @override
  String get docDocxTextLevelText =>
      'Змінений текст бере форматування першого фрагмента абзацу (Run). Таблиці та зображення залишаються без змін, але їх не можна редагувати. Перед збереженням застосунок перевіряє результат повторним читанням.';

  @override
  String get docDocxTextLevelTitle => 'Текстовий рівень документа Word';

  @override
  String get docDocxViewSubtitle =>
      'Показано абзаци документа. Через «Редагувати текст» (значок олівця вгорі) можна змінювати тексти абзаців; таблиці та зображення залишаються без змін, але їх не можна редагувати.';

  @override
  String get docDocxViewTitle => 'Текстовий перегляд документа Word';

  @override
  String get docEditImage => 'Редагувати зображення';

  @override
  String get docEditInEditorTooltip => 'Редагувати в редакторі';

  @override
  String get docEditMetadataTooltip => 'Редагувати метадані';

  @override
  String get docEditText => 'Редагувати текст';

  @override
  String get docEditWordText => 'Редагувати текст Word';

  @override
  String get docEmptyDocument => '(Порожній документ)';

  @override
  String get docEmptyParagraphHint =>
      'Порожній абзац — тут можна вставити текст';

  @override
  String get docExportAsDocx => 'Експортувати як DOCX';

  @override
  String get docExportAsMarkdown => 'Експортувати як Markdown';

  @override
  String get docExportAsPdf => 'Експортувати як PDF';

  @override
  String get docExportCancelled => 'Експорт скасовано.';

  @override
  String get docExportOperation => 'Експорт';

  @override
  String docExportSaved(String fileName) {
    return 'Експорт збережено: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Експорт надсилається: $fileName';
  }

  @override
  String get docExportTooltip => 'Експортувати';

  @override
  String get docFallbackTitle => 'Документ';

  @override
  String get docFileLoadFailed => 'Не вдалося завантажити файл';

  @override
  String get docFileReplaced => 'Файл замінено';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Файл замінено: $size';
  }

  @override
  String get docFileSaved => 'Файл збережено.';

  @override
  String get docGuaranteeHint =>
      'Примітка: дата гарантії є вашою власною вказівкою/оцінкою. Застосунок не знає правової ситуації вашого конкретного випадку — це не юридична консультація й не перевірений строк.';

  @override
  String get docGuaranteeUntilLabel =>
      'Гарантія закінчується (власна вказівка)';

  @override
  String get docImageCannotShow => 'Зображення не можна показати';

  @override
  String get docImageFallbackTitle => 'Зображення';

  @override
  String get docImageMissing => 'Зображення відсутнє в папці застосунку';

  @override
  String get docImageNotLoaded =>
      'Це зображення не завантажується (у застосунку немає мережевих зображень).';

  @override
  String get docImportAnyFile =>
      'Імпортувати будь-який файл (лише зберегти/поділитися)';

  @override
  String get docImportFileLabel =>
      'Імпортувати файл (PDF/зображення/текст/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Файл не є дійсним текстовим файлом UTF-8 і не може редагуватися.';

  @override
  String get docInvalidUtf8View =>
      'Файл не є дійсним текстовим файлом UTF-8 і не може відображатися.';

  @override
  String get docLinkCreateAction => 'Пов’язати';

  @override
  String get docLinkCreateTitle => 'Створити посилання';

  @override
  String get docLinkDeleteMessage =>
      'Посилання буде видалено. Самі документи залишаться у сховищі.';

  @override
  String get docLinkDeleteTitle => 'Видалити посилання?';

  @override
  String get docLinkDeleteTooltip => 'Видалити посилання';

  @override
  String get docLinkDeletedDocument => 'Видалений документ';

  @override
  String get docLinkFab => 'Посилання';

  @override
  String get docLinkKindLabel => 'Тип';

  @override
  String get docLinkLabelHint => 'наприклад, доповнення № 2';

  @override
  String get docLinkLabelOptional => 'Позначення (необов’язково)';

  @override
  String get docLinkLoadFailed => 'Не вдалося завантажити посилання';

  @override
  String get docLinkNoSecondDocument =>
      'У сховищі ще немає другого документа, з яким можна було б пов’язати цей документ.';

  @override
  String get docLinkRelationCancellation => 'Розірвання';

  @override
  String get docLinkRelationInvoice => 'Рахунок';

  @override
  String get docLinkRelationRelated => 'Інший зв’язок';

  @override
  String get docLinkRelationSupplement => 'Доповнення / додаток';

  @override
  String get docLinkTargetLabel => 'Посилається на документ';

  @override
  String get docLinksEmpty =>
      'Посилань ще немає.\nПов’яжіть цей документ, наприклад, із його доповненням, відповідним розірванням або рахунком.';

  @override
  String get docLinksIncoming => 'Посилаються з';

  @override
  String get docLinksIntro =>
      'Дерево показує, які документи пов’язані — наприклад, договір, доповнення, розірвання та рахунок.';

  @override
  String get docLinksNotOpened =>
      'Посилання не відкриваються — застосунок працює повністю офлайн.';

  @override
  String get docLinksOutgoing => 'Посилається на';

  @override
  String get docLinksTitle => 'Дерево договорів';

  @override
  String get docLinksTooltip => 'Дерево договорів (посилання)';

  @override
  String get docLoadFailed => 'Не вдалося завантажити документ';

  @override
  String get docMimeTypeLabel => 'Тип файлу';

  @override
  String get docModifiedLabel => 'Востаннє змінено';

  @override
  String get docNextPage => 'Наступна сторінка';

  @override
  String get docNoChanges => 'Немає змін.';

  @override
  String get docNoPreviewSubtitle =>
      'Файл зберігається у сховищі (з хешем і розміром) і ним можна поділитися або відкрити його через меню надсилання в іншому застосунку.';

  @override
  String get docNoPreviewTitle =>
      'Для цього типу файлу немає попереднього перегляду';

  @override
  String get docNotFound => 'Документ не знайдено.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Розірвати найпізніше: $deadline (закінчення договору: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Перед закінченням договору, у вибраній одиниці.';

  @override
  String get docNoticePeriodLabel => 'Строк попередження про розірвання';

  @override
  String get docOcrHelper =>
      'Вставте текст із документа сюди, щоб повнотекстовий пошук його знаходив. Автоматичне розпізнавання тексту (OCR) з’явиться в пізнішій версії — воно потребує вбудованої моделі, оскільки застосунок не використовує інтернет для таких функцій.';

  @override
  String get docOcrLabel => 'Розпізнаний текст (необов’язково)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Відкрити в редакторі форматованого тексту';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Сторінка $pageString з $totalString';
  }

  @override
  String get docPageRenderFailed => 'Не вдалося відобразити сторінку';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Абзац $indexString';
  }

  @override
  String get docPrevPage => 'Попередня сторінка';

  @override
  String get docPreview => 'Попередній перегляд';

  @override
  String get docRawText => 'Необроблений текст';

  @override
  String get docReminderActivate => 'Увімкнути нагадування';

  @override
  String get docReminderSubtitle =>
      'Локальне сповіщення перед строком (за замовчуванням за 14 і 3 дні, можна змінити в налаштуваннях). З тими самими завчасними часами діє також для дати гарантії.';

  @override
  String get docRichReadError =>
      'Не вдалося прочитати документ форматованого тексту.';

  @override
  String get docShareOpenOtherApp =>
      'Поділитися / відкрити в іншому застосунку';

  @override
  String get docShow => 'Показати';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Розмір';

  @override
  String get docStatusActive => 'Активний';

  @override
  String get docStatusArchived => 'Архівовано';

  @override
  String get docStatusCancelled => 'Розірвано';

  @override
  String get docStatusHelper =>
      'Розірвані та архівовані документи більше не викликають нагадувань.';

  @override
  String get docTableAddColumn => 'Стовпець';

  @override
  String get docTableAddRow => 'Рядок';

  @override
  String get docTableApply => 'Застосувати';

  @override
  String get docTableCellHint => 'Комірка';

  @override
  String get docTableEditTitle => 'Редагувати таблицю';

  @override
  String get docTableFirstRowHeader => 'Перший рядок є заголовком';

  @override
  String get docTableHeaderHint => 'Заголовок';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Видалити стовпець $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Видалити рядок $indexString';
  }

  @override
  String get docTextHint => 'Текст документа';

  @override
  String get docTitleLabel => 'Назва *';

  @override
  String get docTitlePlain => 'Назва';

  @override
  String get docUnknown => 'невідомо';

  @override
  String get docWarrantyUntilLabel => 'Гарантія закінчується';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Редагувати';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString символа',
      many: '$countString символів',
      few: '$countString символи',
      one: '1 символ',
    );
    return '$_temp0 · Завжди береться та експортується повний текст.';
  }

  @override
  String get editorConvertNote =>
      'Текст береться повністю й зберігається як новий документ форматованого тексту — оригінал залишається без змін.';

  @override
  String get editorDiscard => 'Відхилити';

  @override
  String get editorDiscardBody => 'Документ було змінено, але не збережено.';

  @override
  String get editorDiscardTitle => 'Відхилити зміни?';

  @override
  String get editorEditDocument => 'Редагувати документ';

  @override
  String get editorEditTable => 'Редагувати таблицю';

  @override
  String get editorExportDocx => 'Експортувати як DOCX';

  @override
  String get editorExportMarkdown => 'Експортувати як Markdown';

  @override
  String get editorExportOp => 'Експорт';

  @override
  String get editorExportPdf => 'Експортувати як PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Експорт збережено: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Експорт надсилається: $fileName';
  }

  @override
  String get editorExportTooltip => 'Експортувати';

  @override
  String get editorFontHuge => 'Дуже великий';

  @override
  String get editorFontLarge => 'Великий';

  @override
  String get editorFontMonospace => 'Моноширинний';

  @override
  String get editorFontSerif => 'Із засічками';

  @override
  String get editorFontSmall => 'Малий';

  @override
  String get editorImageMissing => 'Зображення відсутнє в папці застосунку';

  @override
  String get editorImageNotDisplayable => 'Зображення не можна показати';

  @override
  String get editorImageUnreadable => 'Не вдалося прочитати зображення';

  @override
  String get editorInsertImage => 'Вставити зображення';

  @override
  String get editorInsertTable => 'Вставити таблицю';

  @override
  String get editorKeepEditing => 'Продовжити редагування';

  @override
  String get editorLinksOffline =>
      'Посилання не відкриваються — застосунок працює повністю офлайн.';

  @override
  String get editorLoadFailed => 'Не вдалося завантажити документ';

  @override
  String get editorNewDocument => 'Новий документ';

  @override
  String get editorNotRichText =>
      'Цей документ не є документом форматованого тексту або його видалено.';

  @override
  String get editorNotUtf8 =>
      'Файл не є дійсним текстовим файлом UTF-8 і не може бути перетворений.';

  @override
  String get editorOpenInEditor => 'Відкрити в редакторі';

  @override
  String get editorPlaceholder => 'Писати текст …';

  @override
  String get editorSaved => 'Документ збережено.';

  @override
  String get editorSaving => 'Збереження …';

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

    return 'Таблиця $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Не вдалося прочитати таблицю';

  @override
  String get editorTitleLabel => 'Назва';

  @override
  String get emergencyAllergiesLabel => 'Алергії / непереносимість';

  @override
  String get emergencyBloodTypeLabel => 'Група крові';

  @override
  String get emergencyContact1Label => 'Екстрений контакт 1 (ім’я, телефон)';

  @override
  String get emergencyContact2Label => 'Екстрений контакт 2 (ім’я, телефон)';

  @override
  String get emergencyContactsOnlySubject =>
      'Екстрена картка — лише екстрені контакти';

  @override
  String get emergencyContactsOnlyText =>
      'Створює зменшену картку для надсилання, яка містить лише ім’я та два екстрені контакти — без групи крові, без ліків, без даних страхування.';

  @override
  String get emergencyContactsOnlyTitle => 'Експорт: лише екстрені контакти';

  @override
  String get emergencyInsuranceLabel => 'Медичне страхування';

  @override
  String get emergencyMedicationsLabel => 'Ліки';

  @override
  String get emergencyNameLabel => 'Ім’я';

  @override
  String get emergencyNotesLabel => 'Додаткові примітки';

  @override
  String get emergencyPdfPreviewTab => 'Попередній перегляд PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Номер застрахованого';

  @override
  String get emergencySaved => 'Екстрену картку збережено.';

  @override
  String get emergencySensitiveText =>
      'Екстрена картка містить дані про здоров’я. Вона залишається на пристрої — діліться PDF лише свідомо з довіреними особами.';

  @override
  String get emergencySensitiveTitle => 'Чутливі дані';

  @override
  String get emergencyShareContactsOnly =>
      'Поділитися лише екстреними контактами як PDF';

  @override
  String get emergencySharePdfTooltip => 'Поділитися PDF';

  @override
  String get emergencyTitle => 'Екстрена картка';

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

    return 'Резервну копію створено в новішій версії застосунку (схема $backupVersionString, підтримується: $supportedVersionString). Спочатку оновіть застосунок.';
  }

  @override
  String get errCropEmpty => 'Область обрізання порожня.';

  @override
  String get errDocxInvalidZip => 'Файл не є дійсним DOCX (ZIP пошкоджено).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Файл не є дійсним DOCX (бракує $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Абзац $indexString не існує (абзаців: $totalString).';
  }

  @override
  String get errDocxUnreadable => 'Не вдалося прочитати документ DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Перевірка не вдалася: кількість абзаців змінилася.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Перевірка не вдалася: абзац $indexString записано неправильно.';
  }

  @override
  String get errElementOutsidePage => 'Елемент лежить поза сторінкою.';

  @override
  String get errElementSizeInvalid => 'Елемент не має дійсного розміру.';

  @override
  String get errFontSizePositive => 'Розмір шрифту має бути більшим за 0.';

  @override
  String get errHandoverNotSigned => 'Цю передачу не підписано.';

  @override
  String get errImageAspectInvalid =>
      'Співвідношення сторін зображення недійсне.';

  @override
  String get errImageUnreadable =>
      'Не вдалося прочитати зображення (невідомий або пошкоджений формат).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Перевірка цілісності не вдалася: фото, що не збігаються зі збереженим хешем: $countString. Акт не буде підписано.';
  }

  @override
  String get errLinkCycle =>
      'Це посилання створило б цикл у дереві договорів, тому його відхилено.';

  @override
  String get errLinkDocumentsMissing =>
      'Обидва документи посилання мають бути в сховищі.';

  @override
  String get errLinkDuplicate => 'Це посилання вже існує.';

  @override
  String get errLinkSelfReference => 'Документ не може посилатися сам на себе.';

  @override
  String get errLinkUnknownRelation => 'Невідомий тип посилання.';

  @override
  String get errMergeMinTwo => 'Для об’єднання потрібно принаймні 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Немає сторінок для об’єднання.';

  @override
  String get errNoRedactAreas => 'Не вказано областей зафарбовування.';

  @override
  String get errPageSizeInvalid => 'Розмір сторінки недійсний.';

  @override
  String get errPasswordTooShort => 'Пароль має містити принаймні 10 символів.';

  @override
  String get errSelectArea => 'Виберіть принаймні один розділ.';

  @override
  String get errSelectObjects => 'Виберіть принаймні один об’єкт.';

  @override
  String get errSignatureNameRequired => 'Вкажіть ім’я для підпису.';

  @override
  String get errVaultAuth => 'Неправильний пароль або пошкоджений файл.';

  @override
  String get errVaultChecksumMismatch =>
      'Контрольна сума вмісту резервної копії не збігається.';

  @override
  String get errVaultContentDamaged => 'Вміст резервної копії пошкоджено.';

  @override
  String get errVaultFileTooShort =>
      'Файл занадто короткий для резервної копії .utvault.';

  @override
  String get errVaultHeaderDamaged => 'Заголовок резервної копії пошкоджено.';

  @override
  String get errVaultInvalidFile => 'Недійсний файл .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Невідома версія формату $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Невідомий метод KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Кар’єра та заяви';

  @override
  String get galleryAreaHousing => 'Житло та передача';

  @override
  String get galleryAreaLegal => 'Право та довіреності';

  @override
  String get galleryAreaMoney => 'Гроші та бізнес';

  @override
  String get galleryAreaMoving => 'Переїзд';

  @override
  String get galleryAreaOther => 'Інше';

  @override
  String get galleryAreaPrivate => 'Приватне та свята';

  @override
  String get galleryAreaTerminations => 'Розірвання';

  @override
  String get galleryAreaWork => 'Робота та організація';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» буде видалено. PDF, уже збережений у сховищі, залишиться там.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Видалити документ?';

  @override
  String get galleryDeleteDocumentTooltip => 'Видалити документ';

  @override
  String get galleryDeleteDraftTitle => 'Видалити чернетку?';

  @override
  String get galleryDeleteDraftTooltip => 'Видалити чернетку';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» буде видалено. Збережені чернетки залишаться, але без пакета їх більше не можна буде відкрити.';
  }

  @override
  String get galleryDeletePackageTitle => 'Видалити пакет?';

  @override
  String get galleryDeletePackageTooltip => 'Видалити імпортований пакет';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дизайну',
      many: '$countString дизайнів',
      few: '$countString дизайни',
      one: '1 дизайн',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Дизайн: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Документ видалено.';

  @override
  String get galleryHtmlTemplate => 'HTML-шаблон';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF у сховищі';

  @override
  String get galleryImportRejected => 'Імпорт відхилено';

  @override
  String galleryImportSuccess(String title) {
    return 'Шаблон «$title» імпортовано та перевірено.';
  }

  @override
  String get galleryImportZip => 'Імпортувати власний пакет шаблонів (ZIP)';

  @override
  String get galleryImportedPackage => 'Імпортований пакет';

  @override
  String get galleryInVaultSuffix => ' · збережено у сховищі';

  @override
  String get galleryIntro =>
      'Спочатку виберіть дизайн, потім заповніть форму — після цього текст можна вільно редагувати. Усе залишається офлайн на цьому пристрої. Записи з позначкою HTML є шаблонами локального HTML-рушія (форма, пряме редагування та чорно-білий режим друку).';

  @override
  String get galleryLoadError => 'Помилка під час завантаження';

  @override
  String get galleryLoadFailed => 'Не вдалося завантажити шаблони';

  @override
  String get galleryMyDocuments => 'Мої документи';

  @override
  String get galleryMyHtmlDrafts => 'Мої HTML-чернетки';

  @override
  String get galleryNoDocuments =>
      'Документів ще немає. Виберіть шаблон угорі, щоб створити перший.';

  @override
  String get galleryTitle => 'Шаблони та дизайни';

  @override
  String get handoverAddressLabel => 'Адреса житла *';

  @override
  String get handoverAddressRequired => 'Введіть адресу';

  @override
  String get handoverClose => 'Закрити';

  @override
  String get handoverCompareBanner =>
      'Звіт порівнює кімнати та недоліки заселення з цим виселенням і зараховує витрати на ремонт нових недоліків проти застави (облік, розділ застави).';

  @override
  String get handoverCompareFailed => 'Порівняння не вдалося';

  @override
  String get handoverCompareNoMoveIn =>
      'Для цієї передачі виселення не знайдено передачі заселення (той самий переїзд або та сама адреса). Спочатку внесіть передачу заселення.';

  @override
  String get handoverCompareSubtitle =>
      'Порівняти заселення з виселенням, зарахувати витрати на ремонт проти застави (PDF)';

  @override
  String get handoverCompareTitle => 'Порівняння + застава';

  @override
  String get handoverDateLabel => 'Дата передачі';

  @override
  String handoverDeleteMessage(String address) {
    return 'Передачу «$address» буде остаточно видалено з усіма кімнатами, недоліками, фото, показниками лічильників і ключами. Це не можна скасувати.';
  }

  @override
  String get handoverDeleteTitle => 'Видалити передачу?';

  @override
  String get handoverDepositSubtitle =>
      'Сума, стан оплати/повернення, власні строки та пов’язані документи';

  @override
  String get handoverDeviationsText =>
      'Ці компоненти більше не відповідають стану на момент підписання. Торкніться компонента, щоб перейти до місця:';

  @override
  String get handoverDeviationsTitle => 'Знайдено відхилення';

  @override
  String get handoverEditTitle => 'Редагувати передачу';

  @override
  String handoverHashChanges(String hash) {
    return 'Хеш: $hash\nЗміни можливі лише як нова версія.';
  }

  @override
  String get handoverKeysSubtitle => 'Тип, кількість, підпис, передано так/ні';

  @override
  String get handoverLandlordLabel => 'Орендодавець';

  @override
  String get handoverLandlordSubtitle =>
      'Одностороннє підтвердження для реєстрації в Bürgeramt, попередньо заповнене з даних акта (PDF)';

  @override
  String get handoverLandlordTitle =>
      'Підтвердження орендодавця про проживання';

  @override
  String get handoverLedgerSubtitle =>
      'Локальний облік — без облікового запису, IBAN не потрібен';

  @override
  String get handoverLedgerTitle => 'Застава та орендна плата';

  @override
  String get handoverListEmpty =>
      'Передачі ще немає.\nСтворіть свою першу передачу — кімнати, лічильники та ключі вносяться крок за кроком.';

  @override
  String get handoverListTitle => 'Передачі';

  @override
  String get handoverLockedText =>
      'Цю передачу більше не можна змінювати. Для виправлень створіть нову версію.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Показники кожного лічильника за всіма передачами, з різницями споживання та кривою';

  @override
  String get handoverMetersSubtitle =>
      'Електроенергія, газ, вода, опалення — з перевіркою правдоподібності';

  @override
  String get handoverMoveIn => 'Заселення';

  @override
  String get handoverMoveOut => 'Виселення';

  @override
  String get handoverNew => 'Передача';

  @override
  String get handoverNewTitle => 'Нова передача';

  @override
  String get handoverNewVersionSubtitle =>
      'Копіює весь вміст у нову передачу, яку можна редагувати; стара версія залишається без змін.';

  @override
  String get handoverNewVersionTitle => 'Створити нову версію';

  @override
  String get handoverNoAddress => '(без адреси)';

  @override
  String get handoverNoHandoverYet => 'Передачі ще немає.';

  @override
  String get handoverNoPreset => 'Без пресета — стандартні кімнати';

  @override
  String get handoverNotFound => 'Передачу не знайдено.';

  @override
  String get handoverNotesLabel => 'Примітки';

  @override
  String get handoverOpenHtmlTemplate =>
      'Відкрити як HTML-шаблон (із ч/б експортом)';

  @override
  String get handoverOpenStatus => 'відкрито';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Увага: $countString фото не збігається зі збереженим хешем або відсутнє.',
      many:
          'Увага: $countString фото не збігаються зі збереженим хешем або відсутні.',
      few:
          'Увага: $countString фото не збігаються зі збереженим хешем або відсутні.',
      one: 'Увага: 1 фото не збігається зі збереженим хешем або відсутнє.',
    );
    return '$_temp0 Акт так не може вважатися незмінним.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Цю передачу підписано та заблоковано. Шаблон створює новий документ; оригінал залишається без змін.';

  @override
  String get handoverPdfRecheck => 'Перевірити знову';

  @override
  String get handoverPdfSubtitle =>
      'Створити, перевірити та поділитися (з ланцюжком хешів)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Акт приймання-передачі – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF акта';

  @override
  String get handoverPdfUnsignedBanner =>
      'Цю передачу ще не підписано. PDF показує «не підписано» і не має ланцюжка хешів.';

  @override
  String get handoverPresetAdd => 'Пресет';

  @override
  String get handoverPresetChooseHandover => 'Вибрати передачу';

  @override
  String get handoverPresetCreate => 'Створити';

  @override
  String get handoverPresetCreateTitle => 'Створити пресет';

  @override
  String handoverPresetCreated(String name) {
    return 'Пресет «$name» створено.';
  }

  @override
  String get handoverPresetDefaultName => 'Пресет';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Пресет «$name» буде видалено. Уже створені передачі залишаться без змін.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Видалити пресет?';

  @override
  String get handoverPresetEditTitle => 'Редагувати пресет';

  @override
  String get handoverPresetFromHandover => 'Створити з передачі';

  @override
  String get handoverPresetFromSubtitle =>
      'Взяти кімнати та лічильники передачі';

  @override
  String get handoverPresetHelper =>
      'Попередньо заповнює кімнати та лічильники нової передачі';

  @override
  String get handoverPresetLabel => 'Пресет житла (необов’язково)';

  @override
  String get handoverPresetManual => 'Створити вручну';

  @override
  String get handoverPresetManualSubtitle => 'Ввести назву та кімнати';

  @override
  String get handoverPresetMetersKept =>
      'Лічильники пресета зберігаються. Лічильники найпростіше змінити через «Створити з передачі».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString лічильника',
      many: '$countString лічильників',
      few: '$countString лічильники',
      one: '1 лічильник',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Пресет: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Назва пресета';

  @override
  String get handoverPresetNameRequired => 'Введіть назву.';

  @override
  String get handoverPresetNameStarLabel => 'Назва *';

  @override
  String get handoverPresetNameTitle => 'Назвати пресет';

  @override
  String get handoverPresetRoomsHint => 'Кухня\nВанна кімната\nПередпокій';

  @override
  String get handoverPresetRoomsLabel => 'Кімнати (по одній у рядку)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString кімнати',
      many: '$countString кімнат',
      few: '$countString кімнати',
      one: '1 кімната',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Пресетів ще немає.\nСтворіть пресет або створіть його з наявної передачі — нові передачі будуть попередньо заповнюватися ним одним дотиком.';

  @override
  String get handoverPresetsTitle => 'Пресети житла';

  @override
  String get handoverRoomsSubtitle =>
      'Перевіряти кімнату за кімнатою, фіксувати недоліки з фото';

  @override
  String get handoverSaving => 'Збереження …';

  @override
  String get handoverSignedLocked => 'Підписано та заблоковано';

  @override
  String get handoverSignedStatus => 'підписано';

  @override
  String get handoverTenantLabel => 'Орендар';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Орендар: $tenant · Орендодавець: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Історія доказів усіх недоліків цього житла через заселення та виселення';

  @override
  String get handoverTitle => 'Передача';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Знайдено відхилення: збережені дані більше не відповідають хешу акта. Для цієї передачі немає хешів компонентів (старі дані), тому місце не можна визначити точніше.';

  @override
  String get handoverVerifyOperation => 'Перевірка';

  @override
  String get handoverVerifySubtitle =>
      'Перерахувати ланцюжок хешів і хеші фото та порівняти';

  @override
  String get handoverVerifySuccess =>
      'Перевірка успішна: ланцюжок хешів збігається.';

  @override
  String get handoverVerifyTitle => 'Перевірити акт';

  @override
  String get healthAuditFailedFallback => 'Не вдалося виконати аудит.';

  @override
  String get healthDeleteAction => 'Видалити …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Файлів без запису в базі даних, які буде остаточно видалено: $countString:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nЦе не можна скасувати.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… та ще $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Спочатку показує список файлів і видаляє лише після вашого явного підтвердження в діалозі.';

  @override
  String get healthDeleteOrphansTitle => 'Видалити осиротілі файли?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Видалити осиротілі файли ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Видалити остаточно';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалено $countString осиротілого файла.',
      many: 'Видалено $countString осиротілих файлів.',
      few: 'Видалено $countString осиротілі файли.',
      one: 'Видалено 1 осиротілий файл.',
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

    return 'Видалено: $deletedString, не вдалося видалити: $failedString.';
  }

  @override
  String get healthNoResult => 'Немає результату аудиту.';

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

    return '$okString OK · попереджень: $warningsString · помилок: $errorsString. Аудит лише читає дані й нічого не змінює.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Загальний результат: $label';
  }

  @override
  String get healthRepairNote =>
      'Лише за вашою явною дією — сам аудит нічого не виправляє й не видаляє.';

  @override
  String get healthRepairSection => 'Дії з виправлення';

  @override
  String get healthRerunTooltip => 'Виконати аудит знову';

  @override
  String get healthRescheduleAction => 'Перепланувати';

  @override
  String get healthRescheduleFailedFallback =>
      'Не вдалося перепланувати нагадування. Спробуйте ще раз.';

  @override
  String get healthRescheduleSubtitle =>
      'Планує всі нагадування заново з поточних даних (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Нагадування переплановано. Примітка: помилки плагіна сповіщень синхронізація нагадувань записує внутрішньо й не передає як винятки — тому окрему тиху помилку плагіна тут показати не можна.';

  @override
  String get healthRescheduleTitle => 'Перепланувати нагадування';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Попередження';

  @override
  String get healthTitle => 'Аудит стану та захисту';

  @override
  String get htmlAddRow => 'Додати рядок';

  @override
  String get htmlBack => 'Назад';

  @override
  String get htmlBlockDivider => 'Роздільна лінія';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Заголовок $levelString';
  }

  @override
  String get htmlBlockList => 'Список';

  @override
  String get htmlBlockNotEditable =>
      'Цей тип блоку підтримується у формі й тут його можна лише переміщувати або видаляти.';

  @override
  String get htmlBlockPageBreak => 'Розрив сторінки';

  @override
  String get htmlBlockParagraph => 'Абзац';

  @override
  String get htmlBlockSignature => 'Підпис';

  @override
  String get htmlBlockTable => 'Таблиця';

  @override
  String get htmlBlocksStale =>
      'Форму було змінено. Блоки нижче ще є старим станом.';

  @override
  String get htmlBwDescription =>
      'Строге чорно-біле: текст чисто чорний, поверхні білі (заголовки таблиць світло-сірі), лінії чорні — для чистого друку та заповнення від руки.';

  @override
  String get htmlBwMode => 'Чорно-білий (друк)';

  @override
  String get htmlChangeKindChanged => 'змінено';

  @override
  String get htmlChangeKindNew => 'новий';

  @override
  String get htmlChangeKindRemoved => 'видалено';

  @override
  String get htmlClose => 'Закрити';

  @override
  String get htmlColorDescription =>
      'Попередній перегляд кольорів, як у дизайні шаблону. Для друку на ч/б принтерах варто ввімкнути чорно-білий режим.';

  @override
  String get htmlColorMode => 'Колір';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Стовпець $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Заповніть до кінця';

  @override
  String get htmlCreate => 'Створити';

  @override
  String get htmlDateFormatHint => 'ДД.ММ.РРРР';

  @override
  String get htmlDeleteBlock => 'Видалити блок';

  @override
  String get htmlDeleteRow => 'Видалити рядок';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Текстовий блок $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ця чернетка відрізняється від порожнього шаблону:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Зміни порівняно з шаблоном';

  @override
  String get htmlDirectHint =>
      'Торкніться блоку, щоб змінити його текст. Заголовки можна перетворювати на абзаци й навпаки; блоки можна переміщувати, видаляти та вставляти нові.';

  @override
  String get htmlDocumentTitleLabel => 'Назва документа';

  @override
  String get htmlDraftNotFound => 'Цю чернетку не знайдено.';

  @override
  String get htmlDraftSaved => 'Чернетку збережено.';

  @override
  String get htmlEditListTitle => 'Редагувати список';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Редагувати рядок $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Редагувати таблицю';

  @override
  String get htmlEditTextTitle => 'Редагувати текст';

  @override
  String get htmlExportAnyway => 'Експортувати попри все';

  @override
  String get htmlInsertBlock => 'Вставити блок';

  @override
  String get htmlKindLabel => 'Тип';

  @override
  String get htmlLegalHint =>
      'Допомога з формулюваннями цього застосунку — не юридична консультація. Строки та вимоги до форми випливають із договору та закону.';

  @override
  String get htmlListHint => 'Один пункт у рядку';

  @override
  String htmlLoadFailed(String error) {
    return 'Не вдалося завантажити шаблон.\n$error';
  }

  @override
  String get htmlMenuExport => 'Експортувати PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Створити папку заяви';

  @override
  String get htmlMenuPreview => 'Попередній перегляд PDF';

  @override
  String get htmlMenuShare => 'Поділитися PDF';

  @override
  String get htmlMenuVault => 'Зберегти PDF у сховищі';

  @override
  String get htmlModeDesign => 'Дизайн та ч/б';

  @override
  String get htmlModeDirect => 'Безпосередньо';

  @override
  String get htmlModeForm => 'Форма';

  @override
  String get htmlMoveDown => 'Вниз';

  @override
  String get htmlMoveUp => 'Вгору';

  @override
  String get htmlNewHeading => 'Новий заголовок';

  @override
  String get htmlNewParagraph => 'Новий абзац';

  @override
  String get htmlNoRows => 'Рядків ще немає.';

  @override
  String get htmlNoSignatureHint =>
      'Немає збереженого підпису — буде надруковано лінію. Підписами ви керуєте у сховищі.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Цей шаблон було змінено від останнього збереження цієї чернетки$versions. Ваша чернетка залишається без змін — нові або змінені поля шаблону тут можуть бути не видимі. Збереження скидає цю підказку.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (чернетка: версія $draftVersion, шаблон: версія $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Вибрати дату';

  @override
  String get htmlPortfolioBuildTitle => 'Створити папку заяви';

  @override
  String get htmlPortfolioBuilding => 'Створення …';

  @override
  String get htmlPortfolioCertificates => 'Свідоцтва зі сховища';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Супровідний лист (чернетка)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Титульна сторінка (чернетка)';

  @override
  String get htmlPortfolioCreate => 'Створити папку';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Папка лежить у сховищі (сторінок: $pagesString):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Папку заяви створено';

  @override
  String get htmlPortfolioImage => 'Зображення';

  @override
  String get htmlPortfolioIntro =>
      'Порядок: титульна сторінка, супровідний лист, це резюме, потім свідоцтва. Свідоцтва беруться як сторінки PDF (текст зберігається) або як сторінки зображень — інші формати (наприклад, DOCX) не можна вбудувати й вони недоступні для вибору.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Не вдалося завантажити вибір.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Немає PDF- або документів-зображень у сховищі.';

  @override
  String get htmlPortfolioNone => '— жодного —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString сторінки',
      many: '• $label — $countString сторінок',
      few: '• $label — $countString сторінки',
      one: '• $label — 1 сторінка',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nНе взято:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Шаблон «$id» відсутній.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Папка заяви — $title';
  }

  @override
  String get htmlRegenerate => 'Створити заново';

  @override
  String get htmlRow => 'Рядок';

  @override
  String get htmlSaveDraftTooltip => 'Зберегти чернетку';

  @override
  String get htmlSignatureHint =>
      'Вибрати збережений підпис або надрукувати лінію.';

  @override
  String get htmlSignatureLineOption => 'Лінія (без зображення підпису)';

  @override
  String get htmlStayHere => 'Залишитися тут';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Заголовок: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Шаблон не знайдено.';

  @override
  String get htmlTemplateTitle => 'Шаблон';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Шаблон «$id» більше недоступний.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Примітки до шаблону: $warnings';
  }

  @override
  String get htmlTextLabel => 'Текст';

  @override
  String get htmlUnderstood => 'Зрозуміло';

  @override
  String get htmlVaultSavedText =>
      'PDF тепер лежить у сховищі й там його можна далі обробляти інструментами PDF (об’єднувати, підписувати, керувати сторінками, зафарбовувати).';

  @override
  String get htmlVaultSavedTitle => 'Збережено у сховищі';

  @override
  String get htmlViewInVault => 'Переглянути у сховищі';

  @override
  String get imageApplyCrop => 'Застосувати обрізання';

  @override
  String get imageClearStrokes => 'Видалити штрихи';

  @override
  String get imageCrop => 'Обрізати';

  @override
  String get imageDoneSave => 'Готово — зберегти';

  @override
  String get imageDragHint => 'Виділіть область пальцем або мишею.';

  @override
  String get imageDraw => 'Малювати';

  @override
  String get imageDrawHint =>
      'Малюйте пальцем або мишею на зображенні (червоним).';

  @override
  String get imageEditTitle => 'Редагувати зображення';

  @override
  String get imageLoadFailed => 'Не вдалося завантажити зображення';

  @override
  String get imageNoChanges => 'Немає змін.';

  @override
  String get imageReplace => 'Замінити';

  @override
  String get imageReplaced => 'Зображення замінено.';

  @override
  String get imageRotate => 'Повернути';

  @override
  String get imageSaveAsNew => 'Зберегти як новий файл';

  @override
  String get imageSaveBody =>
      'Збереження як новий файл створює новий документ у сховищі, а оригінал залишається без змін. Заміна перезаписує оригінал безповоротно.';

  @override
  String get imageSaveTitle => 'Зберегти відредаговане зображення';

  @override
  String get imageSavedAsNew => 'Збережено як новий документ.';

  @override
  String get imageSaving => 'Збереження …';

  @override
  String get imageStrokeLabel => 'Штрих:';

  @override
  String get imageStrokeMedium => 'Середній';

  @override
  String get imageStrokeThick => 'Товстий';

  @override
  String get imageStrokeThin => 'Тонкий';

  @override
  String imageTitleEdited(String title) {
    return '$title (відредаговано)';
  }

  @override
  String get inventoryCsvExported => 'CSV експортовано.';

  @override
  String get inventoryCsvTooltip => 'Експортувати як CSV';

  @override
  String get inventoryExportCancelled => 'Експорт скасовано.';

  @override
  String get inventoryHtmlTooltip =>
      'Відкрити як HTML-шаблон (інвентар та контрольний список, ч/б друк)';

  @override
  String inventoryIntro(String title) {
    return 'Інвентар «$title» з оцінками — для страхування домашнього майна або переїзду. Значення є вашими оцінками, а не оцінюванням.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString предмета',
      many: '$countString предметів',
      few: '$countString предмети',
      one: '1 предмет',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'завантаження …';

  @override
  String get inventoryNoBoxes => 'Немає коробок.';

  @override
  String get inventoryOverview => 'Огляд';

  @override
  String get inventoryPdfPreview => 'Попередній перегляд PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Інвентар та контрольний список – $title';
  }

  @override
  String get inventoryTitle => 'Страховий інвентар';

  @override
  String get keysAdd => 'Ключ';

  @override
  String get keysAddTitle => 'Додати ключ';

  @override
  String get keysAllHandedOver =>
      'Усі ключі позначено як передані — жодного не бракує для додаткової передачі.';

  @override
  String keysDeleteMessage(String type) {
    return 'Запис «$type» буде видалено.';
  }

  @override
  String get keysDeleteTitle => 'Видалити запис ключа?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Додаткова передача ключів – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Документувати відсутні (не передані) ключі як додаткову передачу (HTML-шаблон, PDF)';

  @override
  String get keysDeliveryTitle => 'Документувати додаткову передачу';

  @override
  String get keysEmpty => 'Ключів ще не внесено.';

  @override
  String get keysHandedOver => 'передано';

  @override
  String get keysHandedOverLabel => 'Передано';

  @override
  String get keysLabelLabel => 'Підпис';

  @override
  String get keysNoLabel => 'без підпису';

  @override
  String get keysNotHandedOver => 'не передано';

  @override
  String get keysQuantityLabel => 'Кількість';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Квитанція про ключі – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Попередньо заповнена квитанція про передані ключі (HTML-шаблон, PDF)';

  @override
  String get keysReceiptTitle => 'Створити квитанцію про ключі';

  @override
  String get keysTitle => 'Реєстр ключів';

  @override
  String get keysTypeLabel => 'Тип ключа';

  @override
  String get labelsDecreaseStartTooltip => 'Зменшити початкову позицію';

  @override
  String get labelsIncreaseStartTooltip => 'Збільшити початкову позицію';

  @override
  String get labelsLayoutCompact => 'Компактно (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Макет:';

  @override
  String get labelsLayoutLarge => 'Великий (2 × 4)';

  @override
  String get labelsLayoutList => 'Список A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString етикетки на початку першого аркуша залишається вільною.',
      many:
          '$countString етикеток на початку першого аркуша залишаються вільними.',
      few:
          '$countString етикетки на початку першого аркуша залишаються вільними.',
      one: '1 етикетка на початку першого аркуша залишається вільною.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Залишковий аркуш: друк починається з етикетки';

  @override
  String get labelsListLayoutNote =>
      'У макеті списку немає фіксованих місць етикеток — початкова позиція там не застосовується.';

  @override
  String get labelsNewSheetNote =>
      'Новий аркуш: друк починається з першої етикетки.';

  @override
  String get labelsNoneUnprinted =>
      'Немає недрукованих етикеток. Вимкніть перемикач, щоб надрукувати всі етикетки знову.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString з $totalString коробок на аркуші';
  }

  @override
  String get labelsOnlyUnprinted => 'Лише ще не надруковані етикетки';

  @override
  String get labelsShareButton => 'Поділитися';

  @override
  String get labelsShareSubject => 'QR-етикетки';

  @override
  String get labelsSheetSaved => 'Аркуш етикеток збережено.';

  @override
  String get labelsSheetShared => 'Аркушем етикеток поділилися.';

  @override
  String get labelsTitle => 'Аркуш QR-етикеток';

  @override
  String get landlordAddressLabel => 'Адреса житла *';

  @override
  String landlordDocTitle(String address) {
    return 'Підтвердження орендодавця про проживання $address';
  }

  @override
  String get landlordFillAll =>
      'Заповніть усі дані — попередній перегляд з’явиться тут.';

  @override
  String get landlordLandlordLabel => 'Орендодавець житла / орендодавець *';

  @override
  String get landlordMoveInDateLabel => 'Дата заселення';

  @override
  String get landlordSaveToVault => 'Зберегти у сховищі';

  @override
  String get landlordSavedToVault => 'PDF збережено у сховищі.';

  @override
  String get landlordSaving => 'Збереження …';

  @override
  String get landlordTenantLabel => 'Особа, що заселяється (орендар) *';

  @override
  String get ledgerAdd => 'Запис';

  @override
  String get ledgerAmountLabel => 'Сума';

  @override
  String get ledgerBalance => 'Сальдо';

  @override
  String get ledgerDateLabel => 'Дата';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Запис «$title» буде видалено.';
  }

  @override
  String get ledgerDeleteTitle => 'Видалити запис?';

  @override
  String get ledgerDeposit => 'Застава';

  @override
  String get ledgerEmpty =>
      'Немає записів. Фіксуйте заставу та платежі орендної плати тут — вони з’являться в акті приймання-передачі.';

  @override
  String get ledgerEntryTitle => 'Запис обліку';

  @override
  String get ledgerExpense => 'Витрата';

  @override
  String get ledgerIncoming => 'Надходження';

  @override
  String get ledgerInvalidAmount => 'Введіть дійсну суму.';

  @override
  String get ledgerLocalNote =>
      'Суто локальна касова книга для застави та орендної плати. Жодні платежі не здійснюються і IBAN не потрібен.';

  @override
  String get ledgerNoteLabel => 'Примітка';

  @override
  String get ledgerRent => 'Орендна плата';

  @override
  String get ledgerTitleLabel => 'Позначення *';

  @override
  String get legalBackupText =>
      'Резервні копії зашифровано за допомогою AES-256-GCM; ключ виводиться з вашого пароля за допомогою PBKDF2 (210 000 ітерацій). Відновлення пароля не існує: пароль втрачено = резервну копію втрачено.';

  @override
  String get legalBackupTitle => 'Резервна копія та пароль';

  @override
  String get legalDeadlinesText =>
      'Усі строки (наприклад, перереєстрація в Bürgeramt, строки попередження про розірвання, переадресація пошти) є необов’язковими орієнтовними значеннями. Законодавчі строки можуть відрізнятися залежно від місця, договору та конкретного випадку — перевіряйте на місці та в договорі. Застосунок не надає юридичних консультацій.';

  @override
  String get legalDeadlinesTitle =>
      'Строки в контрольному списку, документах і підписках';

  @override
  String get legalDepositRentText =>
      'Облік застави та орендної плати є суто приватним локальним записом. Жодні платежі через застосунок не здійснюються, IBAN не потрібен і жодну платіжну службу не підключено.';

  @override
  String get legalDepositRentTitle => 'Застава та орендна плата';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nКоротка форма (на кожному PDF акта): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Акт приймання-передачі та підписи';

  @override
  String get legalHashChainText =>
      'Кожен підписаний акт містить ланцюжок хешів SHA-256. Він робить помітними подальші зміни внесених даних (перевірка можлива в застосунку). Він не запобігає змінам і не замінює нотаріальні чи офіційні процедури.';

  @override
  String get legalHashChainTitle => 'Ланцюжок хешів';

  @override
  String get legalInventoryText =>
      'Значення, внесені до інвентаря, є оцінками користувача. Вони не є оцінюванням і не є зобов’язанням страхової компанії.';

  @override
  String get legalInventoryTitle => 'Страховий інвентар та оцінки';

  @override
  String get legalPrivacyText =>
      'UmzugTresor не збирає дані, не має серверів, не підключає сторонні SDK і не має дозволу на доступ до інтернету чи стану мережі. Усі дані залишаються локально на пристрої. Експорт відбувається лише тоді, коли ви активно зберігаєте або ділитеся через системний діалог. Повна політика конфіденційності є в проєкті за адресою docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Конфіденційність';

  @override
  String get legalRedactionText =>
      'Зафарбовування працює на растровій основі: сторінку відображається як зображення, вибрані області зафарбовуються як пікселі, а результатом є новий PDF без текстового шару. Зафарбований вміст не входить до результату. Оригінал залишається без змін на пристрої — завжди перевіряйте результат перед передачею і ніколи не передавайте оригінал помилково.';

  @override
  String get legalRedactionTitle => 'Зафарбовування в PDF';

  @override
  String get legalRemindersText =>
      'Нагадування плануються локально з неточними будильниками (приблизно о 09:00). Залежно від виробника пристрою та оптимізації батареї вони можуть надходити із запізненням. Для критичних строків додатково встановіть власний будильник.';

  @override
  String get legalRemindersTitle => 'Нагадування';

  @override
  String get legalTitle => 'Правова інформація та примітки';

  @override
  String get metersAdd => 'Лічильник';

  @override
  String get metersAddTitle => 'Додати показник лічильника';

  @override
  String get metersCheckTitle => 'Перевірити показник лічильника';

  @override
  String get metersConfirmValue => 'Значення правильне — зберегти';

  @override
  String get metersCourseEmpty =>
      'Показників лічильників у передачах цього житла ще немає.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Мін $min · Макс $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Початкове значення';

  @override
  String get metersCourseTitle => 'Динаміка лічильників';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Загалом $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Новий показник *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Новий показник ($current) є НИЖЧИМ за старий показник ($previous). Це незвично й може вказувати на помилку зчитування або введення.\n\nЗберігайте лише тоді, коли значення справді правильне (наприклад, заміна лічильника). Підтверджене попередження буде показано в акті.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Показник лічильника для $type буде видалено.';
  }

  @override
  String get metersDeleteTitle => 'Видалити показник лічильника?';

  @override
  String get metersEditTitle => 'Редагувати показник лічильника';

  @override
  String get metersEmpty => 'Показників лічильників ще не внесено.';

  @override
  String get metersInvalidReading =>
      'Введіть дійсний новий показник лічильника.';

  @override
  String get metersNoPhoto => 'Немає фото';

  @override
  String get metersNumberLabel => 'Номер лічильника';

  @override
  String metersNumberSuffix(String number) {
    return '№ $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Старий: $old · Новий: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Фото';

  @override
  String get metersPhotoPresent => 'Фото є';

  @override
  String get metersPreviousLabel => 'Старий показник (необов’язково)';

  @override
  String get metersTitle => 'Показники лічильників';

  @override
  String get metersTypeElectricity => 'Електроенергія';

  @override
  String get metersTypeGas => 'Газ';

  @override
  String get metersTypeHeating => 'Опалення';

  @override
  String get metersTypeLabel => 'Тип лічильника';

  @override
  String get metersTypeOther => 'Інший';

  @override
  String get metersTypeWaterCold => 'Холодна вода';

  @override
  String get metersTypeWaterWarm => 'Гаряча вода';

  @override
  String get metersUnitLabel => 'Одиниця';

  @override
  String get metersWarningLine => '⚠ Попередження підтверджено';

  @override
  String get moneyEnterAmount => 'Введіть суму';

  @override
  String get moneyInvalidAmount => 'Недійсна сума (наприклад, 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Сума не може бути від’ємною';

  @override
  String get moreAboutText =>
      'Спочатку офлайн · без облікового запису · без реклами · без відстеження. Усі дані залишаються на цьому пристрої; застосунок використовує інтернет лише для перевірки оновлень.';

  @override
  String get moreBackupSubtitle =>
      'Створити або відновити зашифровану резервну копію .utvault';

  @override
  String get moreLegalSubtitle =>
      'Примітки про відповідальність, строки, конфіденційність';

  @override
  String get moreSearchSubtitle => 'Шукати в усіх модулях (локально, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Оформлення, нагадування, імпорт фото';

  @override
  String get moreStorageSubtitle =>
      'Переглянути використання сховища та перевірку файлів';

  @override
  String get moreTemplatesSubtitle =>
      'Резюме, заяви про розірвання, рахунок і більше — виберіть оформлення, заповніть, збережіть як PDF';

  @override
  String get moreTemplatesTitle => 'Шаблони та резюме';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nСума: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Змінити';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Справу «$title» буде остаточно видалено разом із її записами фото.';
  }

  @override
  String get moveCaseDeleteTitle => 'Видалити справу?';

  @override
  String get moveCaseDeleteTooltip => 'Видалити справу';

  @override
  String get moveCaseFallbackTitle => 'Справа';

  @override
  String get moveCaseLinkReceiptHint =>
      'Необов’язково: пов’язати рахунок/чек про покупку';

  @override
  String get moveCaseNoLink => 'Без посилання';

  @override
  String get moveCaseNoReceiptLinked => 'Чек не пов’язано';

  @override
  String get moveCaseNotFound => 'Справу не знайдено.';

  @override
  String get moveCasePhotoImportFailed => 'Не вдалося імпортувати фото';

  @override
  String get moveCasePhotoRemoveTooltip => 'Видалити фото';

  @override
  String get moveCasePhotosLoadFailed => 'Не вдалося завантажити фото';

  @override
  String get moveCasePickReceiptTitle => 'Вибрати чек';

  @override
  String get moveCaseSectionPhotos => 'Фото';

  @override
  String get moveCaseSectionReceipt => 'Чек про покупку зі сховища';

  @override
  String get moveCaseStatusClosed => 'закрито';

  @override
  String get moveCaseStatusInProgress => 'в обробці';

  @override
  String get moveCaseStatusOpen => 'відкрито';

  @override
  String get moveCaseStatusResolved => 'вирішено';

  @override
  String get moveCaseTypeDamage => 'Пошкодження';

  @override
  String get moveCaseTypeReturn => 'Повернення';

  @override
  String get moveCaseVaultError => 'Не вдалося завантажити сховище.';

  @override
  String get moveCaseVaultLoading => 'Завантаження сховища …';

  @override
  String get moveCasesAddLabel => 'Справа';

  @override
  String get moveCasesCreate => 'Створити';

  @override
  String get moveCasesCreateTitle => 'Створити справу';

  @override
  String get moveCasesEmpty =>
      'Справ ще немає. Фіксуйте повернення та пошкодження тут — із фото та чеком про покупку зі сховища.';

  @override
  String get moveCasesFieldAmount => 'Сума (необов’язково)';

  @override
  String get moveCasesFieldDescription => 'Опис';

  @override
  String get moveCasesFieldTitle => 'Назва *';

  @override
  String get moveCasesTitle => 'Повернення та пошкодження';

  @override
  String get moveDetailBoxesSubtitle =>
      'Створювати коробки, вносити предмети, підтримувати стан';

  @override
  String get moveDetailBoxesTitle => 'Коробки';

  @override
  String get moveDetailCasesSubtitle =>
      'Справи з фото, станом і чеком про покупку зі сховища';

  @override
  String get moveDetailChecklistSubtitle =>
      'Німецький контрольний список переїзду зі строками до дня переїзду';

  @override
  String get moveDetailCostsSubtitle =>
      'Витрати на переїзд зі смугою прогресу бюджету та чеками';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Переїзд «$title» буде остаточно видалено з усіма коробками, предметами, пунктами контрольного списку та витратами.';
  }

  @override
  String get moveDetailDeleteTitle => 'Видалити переїзд?';

  @override
  String get moveDetailFindSubtitle =>
      'Шукати предмет — місцезнаходження, кімната призначення та стан з одного погляду';

  @override
  String get moveDetailFindTitle => 'Де є …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Звідки: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Експортувати інвентар з оцінками як PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Аркуш A4 з мітками обрізання як PDF';

  @override
  String get moveDetailMovingDayOpen => 'День переїзду відкритий';

  @override
  String get moveDetailScanSubtitle =>
      'Сканувати етикетку — коробка відкриється безпосередньо (офлайн)';

  @override
  String get moveDetailTitle => 'Переїзд';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Коробка $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nРозбирання: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Ширина дверей $widthString см';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Введіть пошуковий запит — пошук відбувається в коробках, предметах та їхніх примітках (також ширина дверей, сходи та розбирання). Усе офлайн.';

  @override
  String get moveFindFieldLabel => 'Шукати предмет, кімнату або примітку';

  @override
  String get moveFindHintExample => 'наприклад, дриль, кухня, сходи';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Місцезнаходження: ';

  @override
  String get moveFindNoRoom => 'немає кімнати призначення';

  @override
  String moveFindNotFound(String query) {
    return 'Нічого не знайдено для «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Кімната призначення $room';
  }

  @override
  String get moveFindSearchFailed => 'Не вдалося виконати пошук.';

  @override
  String moveFindStairs(String note) {
    return '\nСходи/доступ: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Стан: $status';
  }

  @override
  String get moveFindTitle => 'Де є …?';

  @override
  String get moveFormBudgetLabel => 'Бюджет (необов’язково)';

  @override
  String get moveFormChecklistNote =>
      'Під час створення німецький контрольний список переїзду з відносними строками до дня переїзду створюється автоматично.';

  @override
  String get moveFormEditTitle => 'Редагувати переїзд';

  @override
  String get moveFormInvalidAmount => 'Недійсна сума';

  @override
  String get moveFormMovingDayLabel => 'День переїзду';

  @override
  String get moveFormMovingDayUnset =>
      'Ще не встановлено (строки контрольного списку його потребують)';

  @override
  String get moveFormNewAddress => 'Нова адреса';

  @override
  String get moveFormNewTitle => 'Новий переїзд';

  @override
  String get moveFormOldAddress => 'Стара адреса';

  @override
  String get moveFormSaving => 'Збереження …';

  @override
  String get moveFormTitleLabel => 'Назва *';

  @override
  String get moveFormTitleRequired => 'Введіть назву';

  @override
  String get moveListAddLabel => 'Переїзд';

  @override
  String get moveListEmpty =>
      'Переїзду ще немає.\nСтворіть переїзд — німецький контрольний список переїзду буде створено автоматично зі строками.';

  @override
  String get moveListTitle => 'Переїзди';

  @override
  String moveListToAddress(String address) {
    return 'Куди: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'День переїзду: $date';
  }

  @override
  String get moveMovingDayOpen => 'День переїзду ще відкритий';

  @override
  String get moveNotFound => 'Переїзд не знайдено.';

  @override
  String get moveSectionStatus => 'Стан';

  @override
  String get moveStatusActive => 'Активний';

  @override
  String get moveStatusArchived => 'Архівовано';

  @override
  String get moveStatusDone => 'Завершено';

  @override
  String get moveStatusPlanning => 'Планується';

  @override
  String get navHandover => 'Передача';

  @override
  String get navMore => 'Ще';

  @override
  String get navMove => 'Переїзд';

  @override
  String get navStart => 'Головна';

  @override
  String get navVault => 'Сховище';

  @override
  String get notifyChannelDescription =>
      'Нагадування про строки розірвання та закінчення (локально, без сервера).';

  @override
  String get notifyChannelName => 'Нагадування про строки';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Строк: $title';
  }

  @override
  String get notifyDepositBody =>
      'Настав самостійно встановлений строк повернення застави — перевірте стан.';

  @override
  String get notifyDepositTitle => 'Застава: строк повернення настав';

  @override
  String get notifyExpiryBody =>
      'Договір/документ незабаром закінчується — перевірте зараз.';

  @override
  String get notifyGuaranteeBody =>
      'Наближається внесений вами кінець гарантії — власна вказівка, не юридична консультація.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Гарантія (власна вказівка) закінчується: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Наближається останній день розірвання — перевірте зараз.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Розірвати найпізніше: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Настав самостійно встановлений строк для перерахунку додаткових витрат — перевірте стан.';

  @override
  String get notifyUtilitiesTitle => 'Перерахунок додаткових витрат: строк';

  @override
  String get notifyWarrantyBody =>
      'Внесена гарантія незабаром закінчується — перевірте зараз.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Гарантія закінчується: $title';
  }

  @override
  String get offlineNote =>
      'Усе залишається на вашому пристрої — інтернет лише для перевірки оновлень, без облікового запису, без реклами.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString дня',
      many: '$valueString днів',
      few: '$valueString дні',
      one: '1 день',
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
      other: '$valueString місяця',
      many: '$valueString місяців',
      few: '$valueString місяці',
      one: '1 місяць',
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
      other: '$valueString тижня',
      many: '$valueString тижнів',
      few: '$valueString тижні',
      one: '1 тиждень',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor не потребує облікового запису та хмари. Усі функції працюють на цьому пристрої, і всі дані залишаються тут. Застосунок використовує інтернет лише для перевірки оновлень — невеликий файл версії, без передачі ваших даних з пристрою.';

  @override
  String get onboardingPage1Title => 'Спочатку офлайн';

  @override
  String get onboardingPage2Text =>
      'Акти приймання-передачі з ланцюжком хешів і підписами, коробки з QR-етикетками та сканером, контрольний список зі строками — плюс сховище для документів, підписок і екстрена картка.';

  @override
  String get onboardingPage2Title => 'Передача, переїзд, сховище';

  @override
  String get onboardingPage3Text =>
      'Оскільки нічого не лежить у хмарі, ви самі захищаєте свої дані: як зашифрований файл .utvault із вашим паролем. Пароль втрачено = резервну копію втрачено. Регулярно створюйте резервну копію в розділі «Ще → Резервна копія».';

  @override
  String get onboardingPage3Title => 'Резервна копія — ваше завдання';

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingStart => 'Почати';

  @override
  String get onboardingWelcome => 'Ласкаво просимо';

  @override
  String get pdfApply => 'Застосувати';

  @override
  String get pdfBackgroundLabel => 'Фон:';

  @override
  String get pdfBold => 'Жирний';

  @override
  String get pdfColorBlack => 'Чорний';

  @override
  String get pdfColorBlue => 'Синій';

  @override
  String get pdfColorChoose => 'Вибрати колір';

  @override
  String get pdfColorFieldLabel => 'Колір';

  @override
  String get pdfColorGreen => 'Зелений';

  @override
  String get pdfColorGrey => 'Сірий';

  @override
  String get pdfColorLabel => 'Колір:';

  @override
  String get pdfColorPicker => 'Палітра кольорів';

  @override
  String get pdfColorRed => 'Червоний';

  @override
  String get pdfColorSampled => 'Колір взято зі сторінки.';

  @override
  String get pdfColorWhite => 'Білий';

  @override
  String get pdfColorYellow => 'Жовтий';

  @override
  String get pdfContinueToPlacement => 'Далі до розміщення';

  @override
  String get pdfCoverApplied =>
      'Область закрито (новий робочий файл). Тепер можна розмістити текст або зображення на цьому місці або експортувати результат.';

  @override
  String get pdfCoverArea => 'Закрити область';

  @override
  String get pdfCoverFailed => 'Закриття не вдалося';

  @override
  String get pdfCoverImageHere => 'Розмістити зображення тут';

  @override
  String get pdfCoverInfoBody =>
      'Прямокутник буде зафарбовано кольором. Вміст під ним залишиться у файлі й його можна копіювати — для остаточного видалення використовуйте «Справді зафарбувати».';

  @override
  String get pdfCoverInfoTitle => 'Лише візуально закрити';

  @override
  String get pdfCoverPhotoHint =>
      'Примітка: на фото або візерунках закриття може бути помітним. Для таких місць «Зафарбувати» є чистішим вибором.';

  @override
  String get pdfCoverPlaceTextTitle => 'Розмістити текст на цьому місці';

  @override
  String get pdfCoverTextHere => 'Розмістити текст тут';

  @override
  String get pdfDragAreaHint => 'Виділіть область пальцем або мишею:';

  @override
  String get pdfDuplicate => 'Дублювати';

  @override
  String get pdfEditAddTextBlock => 'Додати текстовий блок';

  @override
  String get pdfEditAllHidden => 'Усі елементи приховано.';

  @override
  String get pdfEditApplyElements => 'Записати елементи на сторінку';

  @override
  String get pdfEditApplyFailed => 'Застосування не вдалося';

  @override
  String get pdfEditElementsHeading => 'Елементи (порядок малювання):';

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
      other: '$countString елемента записано',
      many: '$countString елементів записано',
      few: '$countString елементи записано',
      one: '1 елемент записано',
    );
    return '$_temp0 на сторінку $pageString (новий файл).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Шрифт відтворюється якомога схожіше. Оригінальний шрифт міститься у файлі лише частково й не може бути використаний точно.';

  @override
  String get pdfEditInfoBody =>
      '«Редагувати рядок»: торкніться текстового рядка та замініть його візуально — оригінальний текст залишиться у файлі й його й далі можна знаходити та копіювати; остаточне видалення можливе лише через «Зафарбувати». «Елементи»: розміщуйте новий текст, зображення та підписи на сторінці. Підпис вставляється як зображення — не цифровий (криптографічний) підпис.';

  @override
  String get pdfEditInfoTitle => 'Два способи на одній сторінці';

  @override
  String get pdfEditLineMode => 'Редагувати рядок';

  @override
  String get pdfEditLineReplaced =>
      'Рядок замінено (новий файл). Оригінальний текст залишиться у файлі й його можна копіювати.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розпізнано $countString текстового рядка — торкніться рядка.',
      many: 'Розпізнано $countString текстових рядків — торкніться рядка.',
      few: 'Розпізнано $countString текстові рядки — торкніться рядка.',
      one: 'Розпізнано 1 текстовий рядок — торкніться рядка.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Довший текст заміни не переноситься автоматично, як у Word. Після заміни перевірте, чи все вміщується на сторінці.';

  @override
  String get pdfEditNewLineText => 'Новий текст рядка';

  @override
  String get pdfEditNoLineHere => 'На цьому місці немає текстового рядка.';

  @override
  String get pdfEditNoTextLayer =>
      'Ця сторінка не має текстового шару (скан) — редагування рядків неможливе, елементи — можливі.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Оригінал: $fontName → намальовано заново як $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Не вдалося завантажити сторінку';

  @override
  String get pdfEditReplaceAction => 'Замінити';

  @override
  String get pdfEditReplaceLineTitle => 'Замінити рядок (візуально)';

  @override
  String get pdfEditShowLines => 'Показати розпізнані рядки';

  @override
  String get pdfEditTitle => 'Редагувати сторінку';

  @override
  String get pdfEditToggleVisibility => 'Показати/приховати';

  @override
  String get pdfEditUnknownFont => 'невідомий шрифт';

  @override
  String get pdfEnterText => 'Введіть текст.';

  @override
  String get pdfExportCancelled => 'Експорт скасовано.';

  @override
  String get pdfExportCancelledShort => 'Скасовано.';

  @override
  String get pdfExportCurrent => 'Експортувати поточний стан';

  @override
  String get pdfExportCurrentSaved => 'Поточний стан збережено.';

  @override
  String get pdfExportCurrentShared => 'Поточним станом поділилися.';

  @override
  String get pdfExportFileSaved => 'Файл збережено.';

  @override
  String get pdfExportFileShared => 'Файлом поділилися.';

  @override
  String get pdfExportNewPdfSaved => 'Новий PDF збережено.';

  @override
  String get pdfExportNewPdfShared => 'Новим PDF поділилися.';

  @override
  String get pdfExportPdfSaved => 'PDF збережено.';

  @override
  String get pdfExportPdfShared => 'PDF поділилися.';

  @override
  String get pdfExportRedactedSaved => 'Зафарбований PDF збережено.';

  @override
  String get pdfExportRedactedShared => 'Зафарбованим PDF поділилися.';

  @override
  String get pdfExportResult => 'Експортувати результат';

  @override
  String get pdfExportResultInAppFolder =>
      'Результат лежить у папці застосунку (експорт скасовано).';

  @override
  String get pdfExportStampedSaved => 'PDF зі штампом збережено.';

  @override
  String get pdfExportStampedShared => 'PDF зі штампом поділилися.';

  @override
  String get pdfEyedropper => 'Піпетка';

  @override
  String get pdfImage => 'Зображення';

  @override
  String get pdfItalic => 'Курсив';

  @override
  String get pdfLine => 'Лінія';

  @override
  String get pdfLoadFailed => 'Не вдалося прочитати PDF';

  @override
  String get pdfLock => 'Заблокувати';

  @override
  String get pdfMoveDown => 'Вниз';

  @override
  String get pdfMoveUp => 'Вгору';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Сторінка $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Анотації';

  @override
  String get pdfObjectsEmptyBody => 'Цей PDF не містить анотацій і полів форм.';

  @override
  String get pdfObjectsEmptyTitle => 'Немає об’єктів';

  @override
  String get pdfObjectsFormFields => 'Поля форм';

  @override
  String get pdfObjectsInfoBody =>
      'Видалені об’єкти справді зникають із результату (не зафарбовування). Поля форм не з’являються додатково як анотації — їхня анотація віджета видаляється разом із полем.';

  @override
  String get pdfObjectsInfoTitle => 'Анотації та поля форм';

  @override
  String get pdfObjectsLoadFailed => 'Не вдалося прочитати об’єкти';

  @override
  String get pdfObjectsRemoveConfirm => 'Видалити';

  @override
  String get pdfObjectsRemoveFailed => 'Видалення не вдалося';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString об’єкта буде видалено з нової робочої копії. Оригінал залишається без змін.',
      many:
          '$countString об’єктів буде видалено з нової робочої копії. Оригінал залишається без змін.',
      few:
          '$countString об’єкти буде видалено з нової робочої копії. Оригінал залишається без змін.',
      one:
          '1 об’єкт буде видалено з нової робочої копії. Оригінал залишається без змін.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Видалити вибір ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Видалити об’єкти?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString об’єкта видалено (новий робочий файл). Експортуйте результат, якщо все підходить.',
      many:
          '$countString об’єктів видалено (новий робочий файл). Експортуйте результат, якщо все підходить.',
      few:
          '$countString об’єкти видалено (новий робочий файл). Експортуйте результат, якщо все підходить.',
      one:
          '1 об’єкт видалено (новий робочий файл). Експортуйте результат, якщо все підходить.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Видалити об’єкти';

  @override
  String get pdfObjectsUnnamed => '(без назви)';

  @override
  String get pdfPageColon => 'Сторінка:';

  @override
  String get pdfPageLoadFailed => 'Не вдалося відобразити сторінку';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Сторінка $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Застосувати порядок';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString сторінки буде видалено з робочої копії (оригінал залишається без змін).',
      many:
          '$countString сторінок буде видалено з робочої копії (оригінал залишається без змін).',
      few:
          '$countString сторінки буде видалено з робочої копії (оригінал залишається без змін).',
      one:
          '1 сторінку буде видалено з робочої копії (оригінал залишається без змін).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Видалити вибір';

  @override
  String get pdfPagesDeleteTitle => 'Видалити сторінки?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сторінки видалено.',
      many: '$countString сторінок видалено.',
      few: '$countString сторінки видалено.',
      one: '1 сторінку видалено.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Видалення, сортування, повертання та розділення сторінок працює структурно — текст сторінок залишається текстом. Змінити наявний текст не можна. Оригінал залишається без змін; наприкінці експортуйте результат.';

  @override
  String get pdfPagesInfoTitle => 'Текст зберігається';

  @override
  String get pdfPagesOrderApplied => 'Новий порядок застосовано.';

  @override
  String get pdfPagesRotateFirst => 'Повернути (перший вибір)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Сторінку $pageString повернуто на 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано $countString сторінки.',
      many: 'Вибрано $countString сторінок.',
      few: 'Вибрано $countString сторінки.',
      one: 'Вибрано 1 сторінку.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Розділити за вибором';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Діапазон сторінок $startString–$endString збережено як окремий файл.';
  }

  @override
  String get pdfPagesSplitShared => 'Діапазоном поділилися.';

  @override
  String get pdfPagesTapToSelect => 'Торкайтеся сторінок, щоб вибрати.';

  @override
  String get pdfPagesTitle => 'Керувати сторінками';

  @override
  String get pdfPick => 'Вибрати PDF';

  @override
  String pdfPickOther(String name) {
    return 'Вибрати інший PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Розмістити зображення';

  @override
  String get pdfPlaceTextTitle => 'Розмістити текст';

  @override
  String get pdfPlacementApply => 'Розмістити та експортувати як новий PDF';

  @override
  String get pdfPlacementFailed => 'Розміщення не вдалося';

  @override
  String get pdfPlacementHint =>
      'Тягніть елемент пальцем, масштабуйте за кутову ручку внизу праворуч. Оригінал залишається без змін — результат є новим файлом.';

  @override
  String get pdfPlacementUnknownElement => 'Невідомий елемент.';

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

    return 'Позиція: $xString × $yString pt · Ширина: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Закрити прямокутник кольором, потім розмістити текст/зображення';

  @override
  String get pdfProCreatePdf => 'Створити PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Компонувати порожні сторінки (текст, зображення, фігури) та зберігати у сховищі';

  @override
  String get pdfProCurrentDate => 'Поточна дата';

  @override
  String get pdfProEnterStampText => 'Спочатку введіть текст штампа.';

  @override
  String get pdfProFavorites => 'Обране';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Не вдалося завантажити обране штампів';

  @override
  String get pdfProInfoBody =>
      'PDF Pro працює структурно: наявний текст зберігається й його можна копіювати. Чесна межа: наявний текст можна замінити лише візуально (закрити та написати заново) — оригінальний текст при цьому залишиться у файлі; остаточне видалення можливе лише через растрове зафарбовування. Оригінал завжди залишається без змін.';

  @override
  String get pdfProInfoTitle => 'Справжнє редагування з текстовим шаром';

  @override
  String get pdfProManagePagesSubtitle =>
      'Видаляти, пересортовувати, повертати, розділяти — з попереднім переглядом';

  @override
  String get pdfProManageSignatures => 'Керувати збереженими підписами';

  @override
  String get pdfProManageSignaturesSubtitle =>
      'Створювати, переглядати, видаляти';

  @override
  String get pdfProObjectsSubtitle =>
      'Показувати та видаляти анотації та поля форм';

  @override
  String get pdfProPageEditor => 'Редагувати сторінку (редактор)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Торкніться рядка та замініть — або розмістіть текст, зображення та підписи на сторінці';

  @override
  String get pdfProPageNumbers => 'Номери сторінок («Сторінка X з Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сторінки',
      many: '$countString сторінок',
      few: '$countString сторінки',
      one: '1 сторінка',
    );
    return 'Вибрати інший PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Фото або зображення з файлу';

  @override
  String get pdfProPlaceSignature => 'Розмістити збережений підпис';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Вставити підпис багаторазового використання';

  @override
  String get pdfProPlaceStamp => 'Розмістити штамп';

  @override
  String get pdfProPlaceStampSubtitle => 'Текст у рамці, червоний або сірий';

  @override
  String get pdfProPlaceTextSubtitle => 'Вільний текст із розміром і кольором';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Знайти текст, закрити та написати заново — оригінальний текст залишиться у файлі';

  @override
  String get pdfProSaveFavorite => 'Зберегти в обране';

  @override
  String get pdfProStampAction => 'Поставити штамп';

  @override
  String get pdfProStampAllTitle => 'Поставити штамп на всі сторінки';

  @override
  String get pdfProStampPages => 'Поставити штамп із номерами сторінок / датою';

  @override
  String get pdfProStampPagesSubtitle => 'На всі сторінки, внизу по центру';

  @override
  String get pdfRectangle => 'Прямокутник';

  @override
  String get pdfReplaceAnyway => 'Замінити попри все';

  @override
  String get pdfReplaceApplyExport => 'Замінити та експортувати як новий PDF';

  @override
  String get pdfReplaceBgSampled => 'Колір фону взято зі сторінки.';

  @override
  String get pdfReplaceCaseSensitive => 'Враховувати регістр';

  @override
  String get pdfReplaceEnterQuery => 'Введіть текст для пошуку.';

  @override
  String get pdfReplaceEnterReplacement => 'Введіть текст заміни.';

  @override
  String get pdfReplaceFailed => 'Заміна не вдалася';

  @override
  String get pdfReplaceFontNote =>
      'Шрифт відтворюється якомога схожіше. Оригінальний шрифт міститься у файлі лише частково й не може бути використаний точно. Довший текст заміни не переноситься автоматично, як у Word — після заміни перевірте, чи все вміщується на сторінці.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Розмір шрифту має бути більшим за 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Знайдено $countString збігу. Торкніться позначеного збігу, щоб замінити його.',
      many:
          'Знайдено $countString збігів. Торкніться позначеного збігу, щоб замінити його.',
      few:
          'Знайдено $countString збіги. Торкніться позначеного збігу, щоб замінити його.',
      one: 'Знайдено 1 збіг. Торкніться позначеного збігу, щоб замінити його.',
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
      other: '$countString збігу на цій сторінці',
      many: '$countString збігів на цій сторінці',
      few: '$countString збіги на цій сторінці',
      one: '1 збіг на цій сторінці',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Новий текст буде написано поверх закритого місця. Оригінальний текст залишиться у файлі й його й далі можна знаходити та копіювати. Щоб видалити текст остаточно, використовуйте «Зафарбувати».';

  @override
  String get pdfReplaceInfoTitle => 'Візуальна заміна';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Немає збігів для «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Немає збігів для «$query». Примітка: сторінки $pages не мають текстового шару (скан) — там шукати не можна.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Сторінки $pages не мають текстового шару (скан) і не були обшукані.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nТому заміна може бути помітною в документі. Замінити попри все?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Заміна може бути помітною';

  @override
  String get pdfReplaceReplacementLabel => 'Текст заміни';

  @override
  String get pdfReplaceSearchLabel => 'Текст для пошуку';

  @override
  String get pdfReplaceSelectHitFirst => 'Спочатку виберіть збіг.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Вибрано: «$text» (сторінка $pageString';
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
  String get pdfReplaceTitle => 'Замінити текст (візуально)';

  @override
  String get pdfSaveSafTooltip => 'Зберегти PDF (SAF)';

  @override
  String get pdfSaved => 'PDF збережено.';

  @override
  String get pdfSearchButton => 'Шукати';

  @override
  String get pdfSearchFailed => 'Пошук не вдався';

  @override
  String pdfSelectedElement(String label) {
    return 'Вибрано: $label';
  }

  @override
  String get pdfShareTooltip => 'Поділитися PDF';

  @override
  String get pdfShared => 'PDF поділилися.';

  @override
  String get pdfSignature => 'Підпис';

  @override
  String get pdfSizePtLabel => 'Розмір (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Розмір: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Торкніться сторінки …';

  @override
  String get pdfText => 'Текст';

  @override
  String get pdfTextColorLabel => 'Колір тексту:';

  @override
  String get pdfToolsCompress => 'Стиснути PDF';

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

    return 'Результат ($resultBytesString байтів) не менший за оригінал ($originalBytesString байтів). Нічого не експортовано — оригінал залишається кращим файлом.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Перекодувати сторінки як зображення — чесно з порівнянням розмірів';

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

    return 'Стиснуто: $originalBytesString → $resultBytesString байтів.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Вбудувати підпис';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Розмістити збережений або новий підпис вільно на сторінці (не кваліфікований підпис)';

  @override
  String get pdfToolsHowBody =>
      'Сторінки обробляються на пристрої як зображення. Результат є новим PDF без текстового шару (сторінки не можна шукати) і без метаданих оригіналу. Оригінал завжди залишається без змін.';

  @override
  String get pdfToolsHowTitle => 'Як працюють інструменти';

  @override
  String get pdfToolsMerge => 'Об’єднати PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Кілька PDF в один PDF у вибраному порядку';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Об’єднано: PDF: $countString → новий файл створено.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Розміщувати текст, штампи та зображення, керувати сторінками — текстовий шар зберігається';

  @override
  String get pdfToolsProcessing => 'Обробка — великі PDF потребують хвилини.';

  @override
  String get pdfToolsRedact => 'Справді зафарбувати (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Області видаляються як пікселі — не лише зафарбовуються';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Намалювати підписи один раз і використовувати як завгодно часто';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Виберіть принаймні 2 PDF.';

  @override
  String get pdfToolsTitle => 'Інструменти PDF';

  @override
  String get pdfUnlock => 'Розблокувати';

  @override
  String get redactApply => 'Застосувати';

  @override
  String get redactApplyExport => 'Зафарбувати та експортувати як новий PDF';

  @override
  String get redactConfirmLabel => 'Зафарбувати';

  @override
  String get redactConfirmMessage =>
      'Позначені області буде назавжди зафарбовано як пікселі на растровій копії сторінки. Результат є новим PDF без текстового шару; оригінал залишається без змін. Перевірте результат перед передачею.';

  @override
  String get redactConfirmTitle => 'Справді зафарбувати?';

  @override
  String get redactDeleteProfileTooltip => 'Видалити профіль';

  @override
  String get redactDragHint => 'Виділяйте області пальцем або мишею:';

  @override
  String get redactFailed => 'Зафарбовування не вдалося';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString області',
      many: '$countString областей',
      few: '$countString області',
      one: '1 область',
    );
    return 'Поточні області на цій сторінці буде замінено областями профілю: $_temp0. Профілі не залежать від сторінки (відносні координати): на сторінках іншого формату області лежать відносно однаково, але можуть закривати інший вміст — перевірте позначки перед зафарбовуванням.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Застосувати профіль «$name»?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Профіль «$name» пошкоджено';
  }

  @override
  String get redactProfileDeleteFailed => 'Не вдалося видалити профіль';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Справді видалити профіль «$name»?';
  }

  @override
  String get redactProfileDeleteTitle => 'Видалити профіль?';

  @override
  String redactProfileEmpty(String name) {
    return 'Профіль «$name» не має областей.';
  }

  @override
  String get redactProfileNameLabel =>
      'Назва профілю (наприклад, копія посвідчення)';

  @override
  String get redactProfileSaveFailed => 'Не вдалося зберегти профіль';

  @override
  String get redactProfileSaveTitle => 'Зберегти профіль';

  @override
  String redactProfileSaved(String name) {
    return 'Профіль «$name» збережено.';
  }

  @override
  String get redactProfilesLoadFailed => 'Не вдалося завантажити профілі';

  @override
  String get redactProfilesNote =>
      'Профілі не залежать від сторінки (відносні координати). Застосування замінює області поточно вибраної сторінки — завжди лише після підтвердження.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString області',
      many: '$countString областей',
      few: '$countString області',
      one: '1 область',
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

    return 'Область $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Позначення області $indexString';
  }

  @override
  String get redactRemoveRegion => 'Видалити область';

  @override
  String get redactSaveRegionsAsProfile => 'Зберегти області як профіль';

  @override
  String get redactSavedProfiles => 'Збережені профілі';

  @override
  String get redactTitle => 'Справді зафарбувати';

  @override
  String get redactVerifyButton => 'Перевірити зафарбовування (перевірка)';

  @override
  String get redactVerifyCoveredTitle => 'Терміни, закриті в оригіналі:';

  @override
  String get redactVerifyFailed => 'Перевірка не вдалася';

  @override
  String get redactVerifyImportant =>
      'Важливо: перевірка перевіряє текстовий шар. Те, що залишилося б читабельним на самому зображенні, вона не бачить — звірте список термінів угорі із зображенням результату, перш ніж передавати його.';

  @override
  String get redactVerifyNoText =>
      'Під зафарбованими областями не було читабельного тексту (наприклад, скан без текстового шару) — перевірка тексту не могла перевірити жодних термінів. Перевірте зображення результату самі.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Закрито лише частково — перевірте на зображенні результату: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Усі закриті терміни більше не можна знайти в результаті.';

  @override
  String get redactVerifyRasterNote =>
      'Результат є растровим зображенням без текстового шару — терміни там не можна шукати або копіювати.';

  @override
  String get redactVerifyTitle => 'Перевірка зафарбовування';

  @override
  String redactVerifyWarning(String terms) {
    return 'Попередження: ці терміни ще знайдено в результаті: $terms';
  }

  @override
  String get redactWhyBody =>
      'Просте зафарбовування залишає текст у PDF — його можна копіювати. Тут сторінку відображається як зображення, а області замінюються як пікселі. Ціна: результат є PDF-зображенням без текстового шару, який не можна шукати. Оригінал завжди залишається без змін.';

  @override
  String get redactWhyTitle => 'Чому растрове зафарбовування?';

  @override
  String get reminderAddButton => 'Додати нагадування';

  @override
  String get reminderAnchorContractEnd => 'Закінчення договору';

  @override
  String get reminderAnchorFieldLabel => 'Базова точка';

  @override
  String get reminderAnchorNoticeDay => 'День розірвання';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset до: $anchor → бракує базової дати';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset заздалегідь → нагадування $date';
  }

  @override
  String get reminderValueFieldLabel => 'Значення';

  @override
  String get reminderWholeNumberError => 'Введіть ціле число від 1.';

  @override
  String get roomsAdd => 'Кімната';

  @override
  String get roomsAddDefect => 'Додати недолік';

  @override
  String get roomsAddTitle => 'Додати кімнату';

  @override
  String get roomsConditionDefect => 'Недоліки';

  @override
  String get roomsConditionHeader => 'Стан';

  @override
  String roomsConditionLine(String condition) {
    return 'Стан: $condition';
  }

  @override
  String get roomsConditionOk => 'у порядку';

  @override
  String get roomsConditionOpen => 'відкрито';

  @override
  String get roomsConditionUninspected => 'не перевірено';

  @override
  String get roomsDefectCostHelper =>
      'Для розрахунку застави під час виселення; порожньо = не визначено.';

  @override
  String get roomsDefectCostInvalid => 'Недійсна сума (наприклад, 120,50)';

  @override
  String get roomsDefectCostLabel => 'Витрати на ремонт (необов’язково)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Недолік «$title» буде видалено з усіма фото.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Видалити недолік?';

  @override
  String get roomsDefectDeleteTooltip => 'Видалити недолік';

  @override
  String get roomsDefectDescLabel => 'Опис';

  @override
  String get roomsDefectEditTitle => 'Редагувати недолік';

  @override
  String get roomsDefectTitleLabel => 'Позначення *';

  @override
  String get roomsDefectsHeader => 'Недоліки';

  @override
  String get roomsDeleteRoom => 'Видалити кімнату';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Кімнату «$name» буде видалено з усіма недоліками та фото.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Видалити кімнату?';

  @override
  String get roomsEmpty => 'Немає кімнат.';

  @override
  String get roomsNameLabel => 'Назва кімнати';

  @override
  String get roomsNoDefects => 'У цій кімнаті немає недоліків.';

  @override
  String get roomsNotFound => 'Кімнату не знайдено.';

  @override
  String get roomsPhotoImportFailed => 'Не вдалося імпортувати фото';

  @override
  String get roomsPhotosLoadFailed => 'Не вдалося завантажити фото';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Витрати на ремонт: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Витрати на ремонт: не визначено';

  @override
  String get roomsRoom => 'Кімната';

  @override
  String get roomsTitle => 'Кімнати та недоліки';

  @override
  String get save => 'Зберегти';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Цю коробку не знайдено (коробка $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Сторонній QR-код (не буде виконано):\n$code';
  }

  @override
  String get scanHint =>
      'Тримайте етикетку коробки в рамці — коробка відкриється безпосередньо. Працює повністю офлайн.';

  @override
  String get scanTitle => 'Сканувати QR-код';

  @override
  String get scanTorchTooltip => 'Ліхтарик';

  @override
  String get search => 'Пошук';

  @override
  String get searchBoxGone => 'Коробки більше немає.';

  @override
  String get searchBoxItems => 'Вміст коробки';

  @override
  String get searchBoxes => 'Коробки';

  @override
  String get searchChecklist => 'Контрольний список';

  @override
  String get searchDocuments => 'Документи';

  @override
  String get searchEmptyPrompt =>
      'Введіть пошуковий запит, щоб шукати в усіх модулях.';

  @override
  String get searchEntryGone => 'Запису більше немає.';

  @override
  String get searchFieldLabel => 'Пошук';

  @override
  String get searchHandovers => 'Передачі';

  @override
  String get searchHintExample =>
      'наприклад, кухонний комбайн, договір оренди, перереєстрація …';

  @override
  String get searchLedger => 'Записи обліку';

  @override
  String get searchLocalNote =>
      'Пошук виконується повністю на цьому пристрої (індекс FTS5). Жодні дані не надсилаються.';

  @override
  String get searchNoDetailPage =>
      'Для цього результату немає сторінки деталей.';

  @override
  String searchNoResults(String query) {
    return 'Немає результатів для «$query».';
  }

  @override
  String get searchOther => 'Інше';

  @override
  String get searchSubscriptions => 'Підписки та договори';

  @override
  String get searchTaskGone => 'Завдання більше немає.';

  @override
  String get searchTemplateDrafts => 'Чернетки шаблонів';

  @override
  String get seedItemBroadcastFee =>
      'Перереєструвати внесок на радіо й телебачення';

  @override
  String get seedItemCarInsurance =>
      'Перереєструвати автомобіль (за наявності), змінити адресу в страхових компаніях';

  @override
  String get seedItemDefrostFridge =>
      'Розморозити холодильник, використати заморожені продукти';

  @override
  String get seedItemDepositReturn =>
      'Відстежувати повернення застави за старе житло';

  @override
  String get seedItemDepositReturnDesc =>
      'Задокументувати в обліку застави передачі.';

  @override
  String get seedItemHandoverProtocol =>
      'Акт приймання-передачі старого та нового житла з фото + підписом';

  @override
  String get seedItemInternet =>
      'Перереєструвати або укласти новий договір на інтернет/телефон';

  @override
  String get seedItemKeyHandoverDates =>
      'Узгодити дати передачі ключів старого/нового житла';

  @override
  String get seedItemLeaseSigned =>
      'Договір оренди нового житла підписано, заставу з’ясовано';

  @override
  String get seedItemMailForwarding =>
      'Налаштувати переадресацію пошти на пошті';

  @override
  String get seedItemMeterPhotos =>
      'Сфотографувати показники лічильників старого житла';

  @override
  String get seedItemMeterPhotosDesc =>
      'Найкраще вносити безпосередньо в модулі передачі.';

  @override
  String get seedItemMovers =>
      'Замовити транспортну компанію/транспорт або організувати помічників';

  @override
  String get seedItemMovingDay =>
      'День переїзду: порахувати коробки, QR-сканування під час завантаження/розвантаження';

  @override
  String get seedItemNamePlates =>
      'Таблички з прізвищем на дзвінку/поштовій скриньці, перевірити житло на недоліки';

  @override
  String get seedItemNotifyAddress =>
      'Повідомити роботодавця, медичну страхову касу, банк про нову адресу';

  @override
  String get seedItemPackingSupplies =>
      'Придбати коробки, пакування, етикетки; позбутися зайвого';

  @override
  String get seedItemRegistration => 'Перереєстрація в Bürgeramt';

  @override
  String get seedItemRegistrationDesc =>
      'Звичайний строк: 14 днів після заселення — перевірте на місці.';

  @override
  String get seedItemStandingOrders =>
      'Перевірити постійні доручення та підписки щодо нової адреси/витрат';

  @override
  String get seedItemTerminateOld => 'Вчасно розірвати договір на старе житло';

  @override
  String get seedItemTerminateOldDesc =>
      'Перевірте строк у власному договорі оренди.';

  @override
  String get seedItemUnpackInventory =>
      'Усі коробки розпаковано? Експортувати інвентар для страхування домашнього майна';

  @override
  String get seedItemUtilities =>
      'Електроенергія/газ: зняти з обліку старе, зареєструвати нове';

  @override
  String get seedItemUtilitiesDesc =>
      'Занотувати показники лічильників у день передачі (модуль передачі).';

  @override
  String get seedKeyTypeBasement => 'Підвал';

  @override
  String get seedKeyTypeFlat => 'Житло';

  @override
  String get seedKeyTypeFrontDoor => 'Вхідні двері';

  @override
  String get seedKeyTypeGarage => 'Гараж';

  @override
  String get seedKeyTypeMailbox => 'Поштова скринька';

  @override
  String get seedKeyTypeOther => 'Інші';

  @override
  String get seedRoomBalcony => 'Балкон/тераса';

  @override
  String get seedRoomBasement => 'Підвал';

  @override
  String get seedRoomBathroom => 'Ванна кімната';

  @override
  String get seedRoomBedroom => 'Спальня';

  @override
  String get seedRoomGarage => 'Гараж/паркувальне місце';

  @override
  String get seedRoomHallway => 'Передпокій';

  @override
  String get seedRoomKidsRoom => 'Дитяча кімната';

  @override
  String get seedRoomKitchen => 'Кухня';

  @override
  String get seedRoomLivingRoom => 'Вітальня';

  @override
  String get seedRoomOffice => 'Кабінет';

  @override
  String get seedRoomStorage => 'Комора';

  @override
  String get seedRoomWc => 'Туалет';

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsBackupReminderSubtitle =>
      'Підказка, якщо резервну копію ніколи не створювали або її не створювали понад 30 днів.';

  @override
  String get settingsBackupReminderTitle =>
      'Нагадування про резервну копію на головному екрані';

  @override
  String get settingsBrowserOpenFailed =>
      'Не вдалося відкрити браузер — відкрийте адресу вище вручну.';

  @override
  String get settingsCheckUpdates => 'Перевірити оновлення';

  @override
  String get settingsCopyDiagnostics => 'Копіювати діагностичну інформацію';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Копіює версію застосунку та інформацію про пристрій у буфер обміну. Нічого не надсилається автоматично.';

  @override
  String get settingsDiagnosticsCopied =>
      'Діагностичну інформацію скопійовано.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (збірка $buildString)\nВерсія схеми: $schemaString\nПлатформа: Android (офлайн)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Повністю блокує перевірку оновлень: жодного доступу до інтернету не відбувається — навіть під час «Перевірити оновлення».';

  @override
  String get settingsForceOfflineTitle => 'Примусовий офлайн-режим';

  @override
  String get settingsInstalledVersion => 'Встановлена версія';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageHint =>
      'Мова інтерфейсу застосунку. «Системна мова» використовує мову вашого пристрою, якщо її підтримано, інакше — англійську.';

  @override
  String get settingsLanguageSystem => 'Системна мова';

  @override
  String get settingsOpenReleasePage => 'Відкрити сторінку релізів';

  @override
  String get settingsReminderLeadEmpty =>
      'Вкажіть принаймні один дійсний час завчасного нагадування.';

  @override
  String get settingsReminderLeadHelper =>
      'Наприклад, «14,3» = за 14 і 3 дні до строку. Використовуються неточні будильники (не точний будильник), нагадування надходять приблизно о 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Вказуйте лише цілі числа, розділені комами, — не збережено.';

  @override
  String get settingsReminderLeadLabel =>
      'Завчасне нагадування (дні, розділені комами)';

  @override
  String get settingsReminderLeadSaved =>
      'Час завчасного нагадування збережено.';

  @override
  String get settingsSectionAppearance => 'Оформлення';

  @override
  String get settingsSectionDiagnostics => 'Діагностика';

  @override
  String get settingsSectionPhotos => 'Фото';

  @override
  String get settingsSectionReminders => 'Нагадування';

  @override
  String get settingsSectionUpdates => 'Оновлення';

  @override
  String get settingsStripExifSubtitle =>
      'Видаляє, зокрема, GPS-координати з імпортованих фото. Можна змінити для кожного фото в діалозі імпорту.';

  @override
  String get settingsStripExifTitle =>
      'Видаляти дані EXIF під час імпорту (за замовчуванням)';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeSystem => 'Системна за замовчуванням';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Доступна версія $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Доступна версія $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Перевірку оновлень заблоковано примусовим офлайн-режимом.';

  @override
  String get settingsUpdateCheckFailed =>
      'Перевірка зараз неможлива (немає мережі або сервер недоступний) — застосунок і далі нормально працює офлайн.';

  @override
  String get settingsUpdateInfoText =>
      'Застосунок працює повністю офлайн. Лише перевірка оновлень використовує інтернет: вона завантажує невеликий файл версії та порівнює версію — жодні дані з вашого пристрою не надсилаються. Оновлення ви завантажуєте самі зі сторінки релізів; застосунок нічого не встановлює самостійно.';

  @override
  String get settingsUpdateUpToDate => 'У вас найновіша версія.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (збірка $buildString)';
  }

  @override
  String get signAnyway => 'Підписати попри все';

  @override
  String get signBackToCheck => 'Назад до перевірки';

  @override
  String get signBothRequired =>
      'Потрібні обидва підписи (підписуйте правильно, а не просто торкайтеся).';

  @override
  String get signChooseTitle => 'Вибрати підпис';

  @override
  String get signClearSignature => 'Очистити підпис';

  @override
  String get signConfirmMessage =>
      'Після підписання акт буде заблоковано й більше не можна буде змінити. Ланцюжок хешів буде заморожено. Виправлення після цього можливі лише як нова версія.';

  @override
  String get signConfirmTitle => 'Підписати передачу?';

  @override
  String signCreatedOn(String date) {
    return 'Створено $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Підпис «$name» буде видалено з його файлами. Уже створені PDF залишаться без змін.';
  }

  @override
  String get signDeleteTitle => 'Видалити підпис?';

  @override
  String get signDeleteTooltip => 'Видалити підпис';

  @override
  String get signDeleted => 'Підпис видалено.';

  @override
  String get signDisclaimerShort =>
      'Підписи є простими електронними підписами, а не кваліфікованим електронним підписом відповідно до eIDAS. Ланцюжок хешів робить подальші зміни помітними.';

  @override
  String get signDisclaimerTime =>
      'Примітка: час походить від годинника пристрою й не захищений від підробки. Підписи не є кваліфікованим електронним підписом відповідно до eIDAS.';

  @override
  String get signDrawNew => 'Намалювати новий';

  @override
  String get signDrawNewEllipsis => 'Намалювати новий …';

  @override
  String get signDrawTitle => 'Намалювати підпис';

  @override
  String get signEmptyOrTooShort => 'Підпис порожній або занадто короткий.';

  @override
  String get signEmptyText =>
      'Збереженого підпису ще немає.\nНамалюйте підпис і використовуйте його як завгодно часто для вбудовування в PDF.';

  @override
  String get signFileMissing => 'Файл відсутній!';

  @override
  String get signImageNote =>
      'Підпис вставляється як зображення. Це не цифровий (криптографічний) підпис.';

  @override
  String get signIncompleteText =>
      'Цих пунктів ще бракує. Ви можете зараз повернутися до перевірки або свідомо підписати попри все.';

  @override
  String get signIncompleteTitle => 'Акт ще неповний';

  @override
  String get signInfoBody =>
      'Намалювати один раз, розміщувати на сторінках PDF як завгодно часто. Зберігається лише малюнок штрихів (прозорий) — це не кваліфікований електронний підпис відповідно до eIDAS.';

  @override
  String get signInfoTitle => 'Для чого збережені підписи?';

  @override
  String get signIntro =>
      'Обидві сторони підписують безпосередньо на пристрої. Після цього обчислюється ланцюжок хешів і передача блокується.';

  @override
  String signLandlordSignature(String name) {
    return 'Підпис орендодавця ($name)';
  }

  @override
  String get signNameHint => 'наприклад, моє ім’я';

  @override
  String get signNameLabel => 'Назва підпису';

  @override
  String get signNameRequired => 'Вкажіть ім’я для підпису.';

  @override
  String get signNavSubtitleSigned => 'Перевірити підписи та ланцюжок хешів';

  @override
  String get signNavSubtitleUnsigned =>
      'Орендар та орендодавець підписують, ланцюжок хешів заморожується';

  @override
  String get signNoneYetLong =>
      'Збереженого підпису ще немає — спочатку створіть один у розділі «Збережені підписи».';

  @override
  String get signNoneYetShort =>
      'Збереженого підпису ще немає — спочатку створіть один.';

  @override
  String get signNowButton => 'Підписати зараз і заблокувати';

  @override
  String get signPadLabel => 'Підпис';

  @override
  String get signPlaceTitle => 'Розмістити підпис';

  @override
  String get signRenderFailed => 'Не вдалося відобразити підпис.';

  @override
  String get signSaved => 'Підпис збережено.';

  @override
  String get signSavedFile => 'Підпис збережено (файл SVG)';

  @override
  String get signSavedTitle => 'Збережені підписи';

  @override
  String get signSignedSubtitle => 'Цю передачу заблоковано.';

  @override
  String get signSignedTitle => 'Підписано';

  @override
  String get signSigningButton => 'Підписання …';

  @override
  String get signSuccess => 'Передачу підписано та заблоковано.';

  @override
  String signTenantSignature(String name) {
    return 'Підпис орендаря ($name)';
  }

  @override
  String get signTitle => 'Підписати';

  @override
  String get signUndoStroke => 'Скасувати останній штрих';

  @override
  String get signViewTitle => 'Переглянути підписи';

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
      other: '$charsString символа',
      many: '$charsString символів',
      few: '$charsString символи',
      one: '1 символ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString слова',
      many: '$wordsString слів',
      few: '$wordsString слова',
      one: '1 слово',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString рядка',
      many: '$linesString рядків',
      few: '$linesString рядки',
      one: '1 рядок',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 символів';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» буде остаточно видалено.';
  }

  @override
  String get storageDeleteExportTitle => 'Видалити експорт?';

  @override
  String get storageDeleteExportTooltip => 'Видалити експорт';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» буде остаточно видалено. Це не можна скасувати.';
  }

  @override
  String get storageDeleteFileTitle => 'Видалити файл?';

  @override
  String get storageDeleteFileTooltip => 'Видалити файл';

  @override
  String get storageEmptyReport => 'Немає звіту.';

  @override
  String get storageExportsSection => 'Експорти';

  @override
  String get storageHealthSubtitle =>
      'Розширена перевірка: база даних, пошуковий індекс, файли, ланцюжки хешів, дозволи, стан оновлень та офлайн. Лише читання; виправлення тільки за явною дією.';

  @override
  String get storageIntegrityError => 'Цілісність бази даних: ПОМИЛКА';

  @override
  String get storageIntegrityNote =>
      'Перевірено за допомогою PRAGMA integrity_check. У разі помилок відновіть резервну копію з неушкодженого файлу.';

  @override
  String get storageIntegrityOk => 'Цілісність бази даних: у порядку';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString медіафайлу',
      many: '$countString медіафайлів',
      few: '$countString медіафайли',
      one: '1 медіафайл',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Немає файлів експорту.';

  @override
  String get storageNoOrphans => 'Осиротілих файлів не знайдено.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString файлу без посилань',
      many: '$countString файлів без посилань',
      few: '$countString файли без посилань',
      one: '1 файл без посилань',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ці файли більше не використовує жоден запис. Видалення є остаточним.';

  @override
  String get storageOrphansSection => 'Медіафайли без посилань (осиротілі)';

  @override
  String get storageTitle => 'Сховище та цілісність';

  @override
  String storageTotalSize(String size) {
    return 'Загальний розмір: $size';
  }

  @override
  String get subAddTitle => 'Додати підписку';

  @override
  String get subAmountLabel => 'Сума';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/місяць)';
  }

  @override
  String get subBillingLabel => 'Виставлення рахунку';

  @override
  String subCancelBySuffix(String date) {
    return '\nРозірвати до: $date';
  }

  @override
  String get subCycleHalfyearly => 'раз на пів року';

  @override
  String get subCycleMonthly => 'щомісяця';

  @override
  String get subCycleQuarterly => 'щокварталу';

  @override
  String get subCycleWeekly => 'щотижня';

  @override
  String get subCycleYearly => 'щороку';

  @override
  String get subDeadlinePassedSuffix => ' — строк минув!';

  @override
  String subDeleteMessage(String title) {
    return 'Підписку «$title» буде видалено.';
  }

  @override
  String get subDeleteTitle => 'Видалити підписку?';

  @override
  String get subEditTitle => 'Редагувати підписку';

  @override
  String get subEmpty =>
      'Підписок або договорів не внесено.\nВносьте свої чинні договори, щоб стежити за місячними та річними витратами й строками попередження про розірвання.';

  @override
  String get subFab => 'Підписка';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Підписку «$title» буде позначено як розірвану, і вона більше не враховуватиметься в місячному навантаженні.';
  }

  @override
  String get subMarkCancelledTitle => 'Позначити як розірвану?';

  @override
  String get subMarkCancelledTooltip => 'Позначити як розірвану';

  @override
  String get subMonthlyTotalTitle => 'Місячне навантаження всіх підписок';

  @override
  String get subNextRenewalLabel =>
      'Наступне продовження / закінчення договору';

  @override
  String get subNotFound => 'Підписку не знайдено.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Розірвати найпізніше: $deadline (продовження: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Розірвати до» = продовження мінус строк.';

  @override
  String subPerYear(String amount) {
    return 'на рік: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Прогноз: $monthly на місяць · $yearly на рік';
  }

  @override
  String get subProviderLabel => 'Постачальник';

  @override
  String subRenewalSuffix(String date) {
    return '\nПродовження: $date';
  }

  @override
  String get subTitle => 'Підписки та договори';

  @override
  String get termAidCatAll => 'Усі';

  @override
  String get termAidCatBehoerde => 'Органи влади та підтвердження';

  @override
  String get termAidCatGeld => 'Гроші та застава';

  @override
  String get termAidCatUebergabe => 'Передача';

  @override
  String get termAidCatUmzug => 'Переїзд та логістика';

  @override
  String get termAidCatVertrag => 'Договір та розірвання';

  @override
  String get termAidDisclaimer =>
      'Коротка орієнтація на щодень — не юридична консультація.';

  @override
  String get termAidEntrySubtitle =>
      'Німецькі фахові терміни перекладено та коротко пояснено';

  @override
  String get termAidExplanationLabel => 'Пояснення німецькою';

  @override
  String get termAidGermanLabel => 'Німецький термін';

  @override
  String get termAidIntro =>
      'Німецькі фахові терміни щодо оренди та переїзду — перекладено та коротко пояснено, щоб ви могли правильно зрозуміти листи, договори та документи.';

  @override
  String get termAidNoResults => 'Термін не знайдено.';

  @override
  String get termAidSearchHint => 'Шукати термін …';

  @override
  String get termAidTitle => 'Довідка з німецьких термінів';

  @override
  String tplAddEntry(String label) {
    return '$label: додати запис';
  }

  @override
  String get tplAddItem => 'Додати позицію';

  @override
  String get tplAlignCenter => 'По центру';

  @override
  String get tplAlignLeft => 'Ліворуч';

  @override
  String get tplApply => 'Застосувати';

  @override
  String get tplChangeDesign => 'Змінити дизайн';

  @override
  String get tplChoosePhoto => 'Вибрати фото';

  @override
  String get tplContinueToForm => 'Далі до форми';

  @override
  String get tplContinueToText => 'Далі до тексту';

  @override
  String get tplCreatePdf => 'Створити PDF';

  @override
  String get tplCustomRateHint => 'наприклад, 8,5';

  @override
  String get tplCustomRateLabel => 'Власна ставка (у відсотках)';

  @override
  String get tplDesignIntro =>
      'Спочатку виберіть дизайн. Пізніше його можна змінити з тими самими даними.';

  @override
  String get tplDocumentGone => 'Цей документ більше не існує.';

  @override
  String get tplDocumentNotFound => 'Документ не знайдено';

  @override
  String get tplDocumentTextLabel => 'Текст документа (вільно редагується)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Запис $numberString';
  }

  @override
  String get tplExport => 'Експортувати';

  @override
  String get tplExportCancelled => 'Експорт скасовано.';

  @override
  String get tplFillAtLeastOneItem => 'Заповніть принаймні одну позицію.';

  @override
  String tplFillField(String label) {
    return 'Заповніть «$label».';
  }

  @override
  String get tplFullTextNote => 'До PDF завжди береться повний текст.';

  @override
  String get tplItemDescription => 'Опис';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Позиція $numberString';
  }

  @override
  String get tplItemQuantity => 'Кількість';

  @override
  String get tplItemUnitPrice => 'Ціна за одиницю';

  @override
  String get tplItems => 'Позиції';

  @override
  String get tplPdfSaved => 'PDF збережено.';

  @override
  String get tplPdfSavedToVault => 'PDF збережено у сховищі.';

  @override
  String get tplPdfShared => 'PDF поділилися.';

  @override
  String get tplPhotoTaken => 'Фото взято.';

  @override
  String get tplRemoveEntry => 'Видалити запис';

  @override
  String get tplRemoveItem => 'Видалити позицію';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Бракує обов’язкового поля: $label';
  }

  @override
  String get tplReset => 'Скинути';

  @override
  String get tplSaveToVault => 'Зберегти у сховищі';

  @override
  String get tplSaveToVaultAgain => 'Зберегти у сховищі знову';

  @override
  String get tplSavedInVaultBanner => 'Цей PDF збережено у сховищі.';

  @override
  String get tplShare => 'Поділитися';

  @override
  String get tplSmallBusinessNote => 'Малий підприємець (§ 19 UStG): без ПДВ.';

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

    return 'Крок $stepString з $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Текст';

  @override
  String tplTotalsGross(String gross) {
    return 'Загалом: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Нетто $net · ПДВ $vat';
  }

  @override
  String get tplTypoAccentColor => 'Колір акценту/шапки';

  @override
  String get tplTypoBodyText => 'Основний текст';

  @override
  String get tplTypoBodyWeight => 'Товщина тексту';

  @override
  String get tplTypoCustomColorLabel =>
      'Власний колір (Hex, наприклад, 37474F)';

  @override
  String get tplTypoDefault => 'За замовчуванням';

  @override
  String tplTypoDesignNote(String name) {
    return 'Дизайн: $name — зміни зберігаються з чернеткою.';
  }

  @override
  String get tplTypoFontFamily => 'Сімейство шрифтів';

  @override
  String get tplTypoFontSizeTotal => 'Розмір шрифту загалом';

  @override
  String get tplTypoHeaderAlign => 'Вирівнювання шапки';

  @override
  String get tplTypoHeadingLetterSpacing => 'Міжлітерний інтервал заголовків';

  @override
  String get tplTypoHeadingWeight => 'Товщина заголовків';

  @override
  String get tplTypoHeadings => 'Заголовки';

  @override
  String get tplTypoLineSpacing => 'Міжрядковий інтервал';

  @override
  String get tplTypoOverflowWarning =>
      'Примітка: вибраний розмір дуже великий. Довгі розділи через це можуть перетікати на інші сторінки або переповнювати фіксовані макети (бічна панель/шапка) — попередній перегляд показує результат без змін.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Колір тексту';

  @override
  String get tplTypography => 'Типографіка';

  @override
  String get tplWeightBold => 'Жирний';

  @override
  String get tplWeightLight => 'Легкий';

  @override
  String get tplWeightMedium => 'Середній';

  @override
  String get tplWeightRegular => 'Звичайний';

  @override
  String get tplWeightThin => 'Тонкий';

  @override
  String get unitDays => 'дні';

  @override
  String get unitMonths => 'місяці';

  @override
  String get unitWeeks => 'тижні';

  @override
  String get vaultCategoryContract => 'Договір';

  @override
  String get vaultCategoryIdCopy => 'Посвідчення/копія';

  @override
  String get vaultCategoryInsurance => 'Страхування';

  @override
  String get vaultCategoryInvoice => 'Рахунок';

  @override
  String get vaultCategoryOther => 'Інше';

  @override
  String get vaultCategoryWarranty => 'Гарантія';

  @override
  String get vaultCreateImportFile => 'Імпортувати файл';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Покласти наявний файл (PDF, зображення, текст …) у сховище';

  @override
  String get vaultCreateNewTextDoc => 'Новий текстовий документ';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Писати в редакторі — з форматуванням, таблицями та зображеннями, можна редагувати будь-коли';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · розірвати до $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · закінчується $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · нагадування увімкнено';

  @override
  String get vaultDocumentFab => 'Документ';

  @override
  String get vaultEmergencyTileSubtitle => 'Екстрені дані як PDF для друку';

  @override
  String get vaultEmptyCategory => 'Немає документів у цій категорії.';

  @override
  String get vaultEmptyDocuments =>
      'Документів у сховищі ще немає.\nДокументи імпортуються через вибір файлу й залишаються на пристрої.';

  @override
  String get vaultFilterAll => 'Усі';

  @override
  String get vaultNotes => 'Примітки';

  @override
  String get vaultNotificationsNotAllowed =>
      'Сповіщення не дозволено — строк залишається видимим у застосунку, але нагадування не надійде.';

  @override
  String get vaultPdfToolsTile => 'Інструменти PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Об’єднати, стиснути, вбудувати підпис, справді зафарбувати';

  @override
  String get vaultSaving => 'Збереження …';

  @override
  String get vaultShare => 'Поділитися';

  @override
  String get vaultStatus => 'Стан';

  @override
  String get vaultSubsTileSubtitle =>
      'Місячні/річні витрати та строки попередження про розірвання';

  @override
  String get vaultTitle => 'Сховище та строки';

  @override
  String get vaultTitleRequired => 'Введіть назву';

  @override
  String get vaultUnitLabel => 'Одиниця';

  @override
  String get csvAddColumn => 'Додати стовпець';

  @override
  String get csvAddRow => 'Додати рядок';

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

    return 'Комірка $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Видалити стовпець';

  @override
  String get csvDeleteRow => 'Видалити рядок';

  @override
  String get csvEditorTitle => 'Редактор таблиць';

  @override
  String get csvExportCsv => 'Експортувати як CSV';

  @override
  String get csvExportPdf => 'Експортувати як PDF';

  @override
  String get csvFilterHint => 'Фільтр (фільтрувати рядки)';

  @override
  String get csvFormulaHint =>
      'Примітка: Вміст, що починається з =, +, - або @, під час експорту нейтралізується як текст.';

  @override
  String get csvFormulaWarning =>
      'Деякі комірки починаються з =, +, - або @. Під час збереження та експорту вони нейтралізуються як текст, щоб програми електронних таблиць не виконували їх як формули.';

  @override
  String get csvFormulaWarningTitle => 'Захист від формул активний';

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

    return 'Роздільник: $delimiter · Кодування: $encoding · $rowsString рядків · $colsString стовпців';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Попередній перегляд обмежено першими $countString рядками.';
  }

  @override
  String get csvSortAsc => 'Сортувати за зростанням';

  @override
  String get csvSortDesc => 'Сортувати за спаданням';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Таблиця має $cellsString комірок — редактор підтримує щонайбільше $maxString комірок.';
  }

  @override
  String get docEditRaw => 'Редагувати необроблений текст';

  @override
  String get docFind => 'Пошук';

  @override
  String get docFindHint => 'Текст для пошуку';

  @override
  String get docFindNext => 'Далі';

  @override
  String get docFindPrevious => 'Назад';

  @override
  String get docNoMatches => 'Немає збігів';

  @override
  String get docReplace => 'Замінити';

  @override
  String get docReplaceAll => 'Замінити все';

  @override
  String get docReplaceHint => 'Заміна';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Виконано $countString замін.';
  }

  @override
  String get docxStructExportDocx => 'Експортувати як DOCX';

  @override
  String get docxStructExportPdf => 'Експортувати як PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Заголовок $levelString';
  }

  @override
  String get docxStructHint =>
      'Торкніться блоку, щоб змінити його текст. Форматування та зображення зберігаються.';

  @override
  String get docxStructListItem => 'Елемент списку';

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

    return 'Таблиця ($rowsString рядків, $colsString стовпців)';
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

    return 'Комірка $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Редактор структури';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Документ має $paragraphsString абзаців — редактор структури підтримує щонайбільше $maxString абзаців.';
  }

  @override
  String get errCsvUnclosedQuote => 'Файл CSV містить незакриту лапку.';

  @override
  String get errTextOddUtf16Length =>
      'Текстовий файл пошкоджено (непарна кількість байтів для UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Один запис в архіві занадто великий.';

  @override
  String get errZipInvalid => 'Архів не є дійсним ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Архів має підозрілий коефіцієнт стиснення, і його було відхилено.';

  @override
  String get errZipTooLarge => 'Архів загалом занадто великий.';

  @override
  String get errZipTooManyEntries => 'Архів містить занадто багато записів.';

  @override
  String get errZipUnsafeName =>
      'Архів містить небезпечне ім\'я файлу, і його було відхилено.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Кодування: $encoding · Кінець рядка: $lineEnding · Версія $versionString';
  }

  @override
  String get extDocImportedLabel => 'Імпортовано';

  @override
  String get extDocLegacyFormat =>
      'Цей застарілий формат (.doc/.odt) можна лише зберігати та надсилати. Щоб змінити його, спочатку перетворіть його на сучасний формат (наприклад, DOCX).';

  @override
  String get extDocLegacyTitle => 'Застарілий формат — лише перегляд';

  @override
  String get extDocOpenEditor =>
      'Відкрити в редакторі (кодування зберігається)';

  @override
  String get extDocProvenanceTitle => 'Походження';

  @override
  String get extDocReadFailed => 'Не вдалося прочитати файл.';

  @override
  String get extDocRedo => 'Повторити';

  @override
  String get extDocSaveBackFailed =>
      'Збереження назад в оригінал не вдалося — збережено копію у сховищі.';

  @override
  String get extDocSaveBackNoGrant =>
      'Немає дозволу на запис в оригінал — збережено копію у сховищі.';

  @override
  String get extDocSaveToOriginal => 'Зберегти в оригінал';

  @override
  String get extDocSavedToOriginal => 'Збережено в оригінал і у сховище.';

  @override
  String get extDocTooLarge => 'Файл занадто великий для відкриття.';

  @override
  String get extDocTooLargeForEditor => 'Файл занадто великий для редактора.';

  @override
  String get extDocUndo => 'Скасувати';

  @override
  String get extDocUnsupported =>
      'Цей формат можна лише зберігати та надсилати.';

  @override
  String get extDocVersionLabel => 'Версія';
}
