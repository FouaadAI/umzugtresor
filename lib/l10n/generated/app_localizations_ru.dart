// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get add => 'Добавить';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Для $countString передач нет хэшей компонентов (старые данные) — там действует только общий результат цепочки.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Отличающиеся компоненты: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Передача $label ($id): цепочка НЕ совпадает.';
  }

  @override
  String get auditChainNone => 'Подписанных передач нет — проверять нечего.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Все подписанные передачи ($totalString) проверены (хэш цепочки и, где есть, хэши компонентов совпадают).';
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

    return 'Проверено $okString из $totalString подписанных передач, $failuresString с расхождением/ошибкой. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Есть подписанные передачи ($countString), но проверка в этом контексте была недоступна.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Передача $id: проверка не удалась ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Не удалось выполнить проверку целостности ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Дополнительно $countString нарушений внешних ключей (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check не дал результата.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (дословно). PRAGMA foreign_key_check: нарушений нет. Версия схемы $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Восстанови резервную копию из неповреждённого файла.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check сообщил: $violations';
  }

  @override
  String get auditFilesClean => 'Осиротевших и отсутствующих файлов нет.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString записей базы данных без файла (отсутствуют): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString осиротевших файлов без записи в базе данных. ';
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

    return '$onDiskString файлов в папке медиа, $referencedString указанных путей, $thumbnailsString миниатюр (производные, без собственной ссылки). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString строк индекса ссылаются на записи, которых больше нет (возможны устаревшие результаты поиска).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Команда FTS5 «integrity-check» сообщила об ошибке.';

  @override
  String get auditFtsIntegrityOk =>
      'Команда FTS5 «integrity-check» выполнена успешно (внутренняя структура индекса в порядке).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Команда FTS5 «integrity-check» не поддерживается включённой версией SQLite — вместо неё выполнена сверка ссылок ниже.';

  @override
  String get auditFtsMissing =>
      'Таблица FTS5 «search_index» не существует — полнотекстовый поиск возвращается к более медленному поиску LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Ни одна строка индекса не ссылается на удалённые записи.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Строк индекса: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Все файлы с сохранённым хэшем ($totalString) проверены (выборочное сокращение не потребовалось).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString файлов НЕ совпадают с сохранённым хэшем или отсутствуют: $list';
  }

  @override
  String get auditHashesNone =>
      'Файлов с сохранённым SHA-256 нет — проверять нечего.';

  @override
  String get auditHashesOkSuffix => 'Все проверенные хэши совпадают.';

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

    return 'Выборка из $checkedString файлов (из $totalString файлов с сохранённым хэшем; ограничение до $limitString по причинам производительности, выбор в порядке путей — остальные $restString файлов в выборку не вошли).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«Принудительный офлайн-режим» ВКЛ: проверка обновлений полностью заблокирована, доступа к интернету не происходит вообще.';

  @override
  String get auditOfflineNotForced =>
      '«Принудительный офлайн-режим» ВЫКЛ: единственное использование сети приложением остаётся необязательная проверка обновлений; все функции работают офлайн.';

  @override
  String get auditPermBootPurpose =>
      'Заново планировать напоминания после перезагрузки устройства.';

  @override
  String get auditPermCameraPurpose => 'QR-сканирование и фото в приложении.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'В манифесте заявлено разрешений: $countString. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Только для проверки обновлений (небольшой файл версии).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Во время выполнения отдельно проверить нельзя (нет механизма) — только заявлено.';

  @override
  String get auditPermNotificationsPurpose => 'Локальные напоминания о сроках.';

  @override
  String get auditPermRuntimeDenied =>
      'Состояние во время выполнения: НЕ предоставлено.';

  @override
  String get auditPermRuntimeGranted =>
      'Состояние во время выполнения: предоставлено.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Состояние во время выполнения здесь запросить нельзя.';

  @override
  String get auditPermRuntimeUnknown =>
      'Состояние во время выполнения определить нельзя.';

  @override
  String get auditPermVibratePurpose => 'Вибрация при уведомлениях.';

  @override
  String get auditReasonHashDiffers => 'Хэш отличается';

  @override
  String get auditReasonMissing => 'Файл отсутствует';

  @override
  String get auditReasonUnreadable => 'не читается';

  @override
  String get auditSourceDefectPhoto => 'Фото недостатка';

  @override
  String get auditSourceMeterPhoto => 'Фото счётчика';

  @override
  String get auditSourceMoveCasePhoto => 'Фото возврата/повреждения';

  @override
  String get auditSourceSignature => 'Сохранённая подпись (SVG)';

  @override
  String get auditSourceVaultDocument => 'Документ хранилища';

  @override
  String get auditTitleDbIntegrity => 'Целостность базы данных';

  @override
  String get auditTitleFileHashes => 'Хэши файлов (SHA-256)';

  @override
  String get auditTitleFiles => 'Сверка файлов';

  @override
  String get auditTitleFts => 'Поисковый индекс (FTS5)';

  @override
  String get auditTitleHashChain => 'Цепочка хэшей подписанных передач';

  @override
  String get auditTitleOfflineMode => 'Офлайн-режим';

  @override
  String get auditTitlePermissions => 'Разрешения';

  @override
  String get auditTitleUpdateCheck => 'Последняя проверка обновлений';

  @override
  String get auditUpdateNotStored =>
      'Не сохранено: приложение в настоящее время не сохраняет время и результат проверки обновлений постоянно — результат виден только во время текущего сеанса в настройках («Проверить обновления»). Поэтому более раннее время честно показать нельзя.';

  @override
  String get backup => 'Резервная копия';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString записи',
      many: '$countString записей',
      few: '$countString записи',
      one: '$countString запись',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Подтверди ниже: потерян пароль = потеряна резервная копия.';

  @override
  String get backupContinue => 'Далее';

  @override
  String get backupContinueWithout => 'Продолжить без этого';

  @override
  String get backupCreateFull => 'Создать зашифрованную полную резервную копию';

  @override
  String get backupCreatePartial =>
      'Создать зашифрованную частичную резервную копию';

  @override
  String get backupEnterPasswordFirst =>
      'Сначала введи пароль резервной копии.';

  @override
  String get backupExportCancelled =>
      'Резервная копия находится в папке приложения (экспорт отменён).';

  @override
  String get backupFailed => 'Не удалось создать резервную копию';

  @override
  String get backupFreeSpaceNote =>
      'Перед созданием проверь, что в месте назначения достаточно свободного места, — приложение не может надёжно запросить объём свободного места.';

  @override
  String get backupFromNewerVersion =>
      'Эта резервная копия создана в более новой версии приложения. Сначала обнови приложение — ничего не было изменено.';

  @override
  String get backupFullSelectionNote =>
      'Выбраны все области: будет создана полная резервная копия.';

  @override
  String get backupLoadingOverview => 'Чтение данных …';

  @override
  String get backupLossCheckbox =>
      'Я понимаю: если я потеряю пароль, резервная копия будет окончательно потеряна.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor ничего не хранит на серверах. Зашифрованная резервная копия — единственная защита. Без пароля копию не сможет открыть никто, даже служба поддержки. Потерян пароль = потеряна резервная копия.';

  @override
  String get backupNoCloudTitle => 'Нет облачной резервной копии';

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

    return '$area: $recordsString записей, $mediaString медиафайлов ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'База данных: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Оценочный объём для выбранного: $size (оценка)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Оценочный объём для выбранного: $size (оценка, верхняя граница — частичная копия обычно меньше)';
  }

  @override
  String get backupOverviewLoadFailed => 'Не удалось загрузить обзор';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Версия приложения $appVersion · схема базы данных $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Области $areas были восстановлены из резервной копии. Все остальные области не изменились. Перезапуск приложения не требуется.';
  }

  @override
  String get backupPartialRestoreDoneTitle =>
      'Частичное восстановление завершено';

  @override
  String get backupPartialSelectionNote =>
      'Частичная копия: в копию попадут только выбранные области; при восстановлении все остальные области останутся без изменений.';

  @override
  String get backupPasswordLabel => 'Пароль резервной копии (мин. 10 символов)';

  @override
  String get backupPasswordRepeatLabel => 'Повтори пароль';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Надёжность пароля: $strengthString из 4';
  }

  @override
  String get backupPasswordsMismatch => 'Пароли не совпадают.';

  @override
  String get backupPickFile =>
      'Выбрать файл резервной копии и посмотреть предпросмотр';

  @override
  String get backupRestoreAborted =>
      'Восстановление отменено — ничего не было изменено.';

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

    return 'Переезды: $movesString, документы: $documentsString, медиафайлы: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Прежние данные не были заменены.';

  @override
  String get backupRestoreDoneMessage =>
      'Теперь полностью закрой приложение и запусти его снова, чтобы открылась восстановленная база данных.';

  @override
  String get backupRestoreDoneTitle => 'Восстановление завершено';

  @override
  String get backupRestoreFullNote =>
      'Текущие данные будут предварительно сохранены в папке приложения, а затем заменены резервной копией. ';

  @override
  String get backupRestoreFullTitle => 'Восстановить резервную копию?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Создано: $createdAt\nВерсия приложения $appVersion, схема $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Примечание: продолжение без страховочной копии.';

  @override
  String get backupRestoreOperation => 'Восстановление';

  @override
  String get backupRestorePartialNote =>
      'Будут заменены только содержащиеся области; все остальные данные останутся без изменений. ';

  @override
  String get backupRestorePartialTitle =>
      'Восстановить частичную резервную копию?';

  @override
  String get backupRestorePasswordLabel => 'Пароль резервной копии';

  @override
  String get backupRestoreSafetyOffer =>
      'Перед этим будет предложена страховочная копия текущего состояния.';

  @override
  String get backupRestoreScopeFull => 'Полная резервная копия';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Объём: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Частичная резервная копия ($areas)';
  }

  @override
  String get backupRestoreSection => 'Восстановить резервную копию';

  @override
  String get backupSafetyCreated =>
      'Страховочная копия текущего состояния создана в папке приложения.';

  @override
  String get backupSafetyPasswordLabel => 'Пароль для страховочной копии';

  @override
  String get backupSafetyText =>
      'Перед восстановлением текущее состояние можно сохранить как отдельную полную резервную копию (имя файла со словом «sicherheit»). Так восстановление можно будет отменить.';

  @override
  String get backupSafetyTitle => 'Создать страховочную копию?';

  @override
  String get backupSaveAndContinue => 'Сохранить и продолжить';

  @override
  String get backupSaved =>
      'Резервная копия сохранена. Храни файл и пароль отдельно и в надёжном месте.';

  @override
  String get backupSelectAreaRequired => 'Выбери хотя бы одну область.';

  @override
  String get backupShared => 'Резервная копия отправлена.';

  @override
  String get backupSignatureNote =>
      'Примечание о подписи: является ли эта установка тестовой версией или версией с обычной подписью, само приложение надёжно определить не может. Если эта установка ещё является тестовой версией, позже вышедшую версию с обычной подписью нельзя будет просто установить поверх неё — тогда сначала создай резервную копию, удали старую версию и восстанови копию в новой версии.';

  @override
  String get backupStep1Overview => 'Шаг 1: обзор';

  @override
  String get backupStep2Areas => 'Шаг 2: выбор областей';

  @override
  String get backupStep3Password => 'Шаг 3: пароль';

  @override
  String get backupStep4Create => 'Шаг 4: создание и экспорт';

  @override
  String get backupTitle => 'Резервная копия и восстановление';

  @override
  String get backupUnderstood => 'Понятно';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Неверный пароль или повреждённый файл — ничего не было изменено.';

  @override
  String get boxAddItem => 'Добавить предмет';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString предмета',
      many: '$countString предметов',
      few: '$countString предмета',
      one: '$countString предмет',
    );
    return 'Коробка будет окончательно удалена вместе с предметами: $_temp0. Номер коробки не будет использоваться повторно.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Удалить коробку $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Удалить коробку';

  @override
  String get boxHistoryEmpty => 'Изменений статуса ещё не записано.';

  @override
  String get boxHistoryError => 'Не удалось загрузить историю.';

  @override
  String get boxHistoryLoading => 'Загрузка истории …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» будет удалён из коробки.';
  }

  @override
  String get boxItemDeleteTitle => 'Удалить предмет?';

  @override
  String get boxItemDeleteTooltip => 'Удалить предмет';

  @override
  String boxItemDisassembly(String note) {
    return '\nРазборка: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Разборка (необязательно)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nШирина двери: $widthString см';
  }

  @override
  String get boxItemDoorWidthLabel => 'Ширина двери (см, необязательно)';

  @override
  String get boxItemEditTitle => 'Изменить предмет';

  @override
  String get boxItemEditTooltip => 'Изменить предмет';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · оценка: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'История статуса';

  @override
  String get boxItemNameLabel => 'Название *';

  @override
  String get boxItemNotesLabel => 'Заметка';

  @override
  String get boxItemQuantityLabel => 'Количество';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Количество: $quantityString · статус: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nЛестничная клетка/доступ: $note';
  }

  @override
  String get boxItemStairsLabel => 'Лестничная клетка / доступ (необязательно)';

  @override
  String get boxItemStatusDamaged => 'повреждён';

  @override
  String get boxItemStatusMissing => 'отсутствует';

  @override
  String get boxItemStatusPacked => 'упакован';

  @override
  String get boxItemStatusUnpacked => 'распакован';

  @override
  String get boxItemValueLabel => 'Оценочная стоимость (необязательно)';

  @override
  String get boxItemsEmpty => 'В этой коробке ещё нет предметов.';

  @override
  String get boxItemsTotalLabel => 'Сумма оценок';

  @override
  String get boxLabelField => 'Этикетка';

  @override
  String get boxNotFound => 'Коробка не найдена.';

  @override
  String get boxNotesField => 'Заметки';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Коробка $numberString';
  }

  @override
  String get boxOpenFirst => 'Открыть первой';

  @override
  String get boxOpenFirstHint =>
      'Эта коробка понадобится в месте назначения первой (значок в списке коробок).';

  @override
  String get boxRoomField => 'Комната назначения';

  @override
  String get boxSaveButton => 'Сохранить коробку';

  @override
  String get boxSavedMessage => 'Коробка сохранена.';

  @override
  String get boxSectionItems => 'Предметы';

  @override
  String get boxSegPacking => 'Упаковка';

  @override
  String get boxSegSealed => 'Закрыта';

  @override
  String get boxSegTransit => 'Транспорт';

  @override
  String get boxSegUnpacked => 'Распакована';

  @override
  String get boxStatusHistoryTitle => 'История статуса коробки';

  @override
  String get boxStatusPacking => 'упаковывается';

  @override
  String get boxStatusSealed => 'закрыта';

  @override
  String get boxStatusTransit => 'в транспорте';

  @override
  String get boxStatusUnpacked => 'распакована';

  @override
  String boxTargetPrefix(String room) {
    return 'Назначение: $room';
  }

  @override
  String get boxTitle => 'Коробка';

  @override
  String get boxesAddLabel => 'Коробка';

  @override
  String get boxesEmpty =>
      'Коробок ещё нет. Создай первую коробку — номер и QR-код будут присвоены автоматически.';

  @override
  String get boxesNoOpenFirst =>
      'Коробок с пометкой «открыть первой» нет. Пометка ставится в коробке.';

  @override
  String get boxesOnlyOpenFirst => 'Только коробки «открыть первой»';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString из $totalString коробок';
  }

  @override
  String get boxesOpenFirstHint =>
      'Показать коробки, которые в месте назначения открываются первыми';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Упаковано $packedString из $totalString коробок';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Доля упакованного по комнатам назначения';

  @override
  String get boxesTitle => 'Коробки';

  @override
  String get cancel => 'Отмена';

  @override
  String get cancelPkgCreateAction => 'Создать';

  @override
  String get cancelPkgCreateTitle => 'Создать пакет расторжения';

  @override
  String get cancelPkgDeleteMessage =>
      'Пакет будет удалён вместе с подтверждением отправки. Договор и черновик расторжения сохранятся.';

  @override
  String get cancelPkgDeleteTitle => 'Удалить пакет расторжения?';

  @override
  String get cancelPkgDraftDeleted => 'Черновик был удалён';

  @override
  String get cancelPkgEditTitle => 'Изменить пакет расторжения';

  @override
  String get cancelPkgEmpty => 'Для этого договора пакета расторжения ещё нет.';

  @override
  String get cancelPkgFab => 'Пакет';

  @override
  String cancelPkgForTitle(String title) {
    return 'К: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'К разделу шаблонов';

  @override
  String get cancelPkgIntro =>
      'Приложение ничего не отправляет. Пакет только документирует твою собственную отправку заявления о расторжении — черновик, способ отправки, дата и номер отправления в одном месте.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Расторжение: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Отправка: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Номер отправления: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Не удалось загрузить пакеты расторжения';

  @override
  String get cancelPkgNewTemplateAction =>
      'Создать новое заявление о расторжении в разделе шаблонов';

  @override
  String get cancelPkgNoDraft =>
      'Черновика расторжения ещё нет. Сначала создай заявление о расторжении в разделе шаблонов — пакет можно создать и без черновика и связать позже.';

  @override
  String get cancelPkgNoSendNote =>
      'Приложение не отправляет заявление о расторжении — пакет только документирует твою собственную отправку.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (другой шаблон)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Дата отправки';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' от $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Электронная почта';

  @override
  String get cancelPkgSentViaLabel => 'Способ отправки';

  @override
  String get cancelPkgSentViaNone => 'Ещё не отправлено';

  @override
  String get cancelPkgSentViaPersonal => 'Передано лично';

  @override
  String get cancelPkgSentViaPortal => 'Онлайн-портал';

  @override
  String get cancelPkgSentViaPost => 'Почта';

  @override
  String get cancelPkgStatusAcknowledged => 'Подтверждено';

  @override
  String get cancelPkgStatusCancelled => 'Отменено';

  @override
  String get cancelPkgStatusDraft => 'Черновик';

  @override
  String get cancelPkgStatusSent => 'Отправлено';

  @override
  String get cancelPkgTemplateLabel => 'Расторжение (черновик шаблона)';

  @override
  String get cancelPkgTitle => 'Пакет расторжения';

  @override
  String get cancelPkgTrackingLabel =>
      'Номер отправления (свободный текст, необязательно)';

  @override
  String get cancelPkgWithoutDraft => 'Без черновика';

  @override
  String get checklistAddTask => 'Задача';

  @override
  String get checklistCategoryAdmin => 'Органы власти и регистрация';

  @override
  String get checklistCategoryContracts => 'Договоры';

  @override
  String get checklistCategoryFinance => 'Финансы';

  @override
  String get checklistCategoryHome => 'Жильё и упаковка';

  @override
  String get checklistCategoryOther => 'Прочее';

  @override
  String get checklistCustomTaskTitle => 'Собственная задача';

  @override
  String get checklistDisclaimer =>
      'Сроки (например, перерегистрация) являются обычными ориентировочными значениями и различаются в зависимости от муниципалитета — проверь по месту. Не юридическая консультация.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · срок $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Задач нет.';

  @override
  String get checklistFieldCategory => 'Категория';

  @override
  String get checklistFieldDescription => 'Описание';

  @override
  String get checklistFieldOffsetHelper =>
      'например, -14 = за 14 дней, 7 = после';

  @override
  String get checklistFieldOffsetLabel => 'Дни относительно дня переезда';

  @override
  String get checklistFieldTitle => 'Заголовок *';

  @override
  String get checklistNoMovingDay =>
      'День переезда не установлен — сроки показываются без даты. Внеси день переезда в переезд.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · смещение $daysString дн.';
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

    return 'Прогресс: $doneString из $totalString';
  }

  @override
  String get checklistTitle => 'Чек-лист';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Ошибка';

  @override
  String get commonGenericError =>
      'К сожалению, не получилось. Пожалуйста, попробуй ещё раз.';

  @override
  String commonOperationFailed(String operation) {
    return 'Не удалось: $operation.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return 'Не удалось: $operation: $detail';
  }

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonShowFullText => 'Показать полный текст';

  @override
  String get commonShowLess => 'Показать меньше';

  @override
  String commonSomethingWrong(String error) {
    return 'Что-то пошло не так.\n$error';
  }

  @override
  String get composeAddPage => 'Добавить страницу';

  @override
  String get composeCreateAndSave => 'Создать PDF и сохранить в хранилище';

  @override
  String get composeCreateFailed => 'Создание не удалось';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страницы',
      many: '$countString страниц',
      few: '$countString страницы',
      one: '$countString страница',
    );
    return 'PDF создан и сохранён в хранилище ($_temp0, SHA-256: $hash). Его можно открыть через список документов в просмотрщике.';
  }

  @override
  String get composeDeleteElement => 'Удалить элемент';

  @override
  String get composeDeletePage => 'Удалить страницу';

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
      other: '$countString элемента',
      many: '$countString элементов',
      few: '$countString элемента',
      one: '$countString элемент',
    );
    return 'Страница $pageString с элементами: $_temp0 будет удалена из композиции.';
  }

  @override
  String get composeDeletePageTitle => 'Удалить страницу?';

  @override
  String get composeEditText => 'Изменить текст';

  @override
  String get composeElementsHeading => 'Элементы страницы (порядок рисования):';

  @override
  String get composeEnterTitle => 'Введи заголовок.';

  @override
  String get composeExportExtra => 'Дополнительно экспортировать созданный PDF';

  @override
  String get composeExportExtraSaved => 'PDF дополнительно сохранён.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страницы',
      many: '$countString страниц',
      few: '$countString страницы',
      one: '$countString страницу',
    );
    return 'заполняет примерно $_temp0 этого формата при этом размере шрифта';
  }

  @override
  String get composeFormatLabel => 'Формат:';

  @override
  String get composeFullTextExported => 'Всегда экспортируется полный текст.';

  @override
  String get composeFullTextNote =>
      'Всегда берётся и экспортируется полный текст — при длинном тексте поле показывает только фрагмент.';

  @override
  String get composeLandscape => 'Альбомная';

  @override
  String get composeMoveUpDraw => 'Вверх (рисовать поверх)';

  @override
  String get composeNewPdf => 'Новый PDF';

  @override
  String get composeNoElements => 'Элементов ещё нет — добавь сверху.';

  @override
  String get composeOverflowWarning =>
      'Предупреждение: текстовый блок выходит за нижний край страницы. Экспорт нарисует его как введено — проверь позицию или размер.';

  @override
  String get composePageBack => 'Страницу назад';

  @override
  String get composePageForward => 'Страницу вперёд';

  @override
  String get composePortrait => 'Книжная';

  @override
  String get composeRedo => 'Повторить';

  @override
  String get composeTextBlock => 'Текстовый блок';

  @override
  String get composeTextMultilineLabel => 'Текст (возможны несколько строк)';

  @override
  String composeTextPreview(String preview) {
    return 'Текст: $preview';
  }

  @override
  String get composeTitleInVault => 'Заголовок в хранилище';

  @override
  String get composeToggleVisibility =>
      'Показать/скрыть (скрытые элементы не экспортируются)';

  @override
  String get composeUndo => 'Отменить';

  @override
  String get composeWrapNote =>
      'Текст переносится внутри блока. Обязательным является перенос шрифта PDF при экспорте — предпросмотр может минимально отличаться.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString перенесённые строки',
      many: '$countString перенесённых строк',
      few: '$countString перенесённые строки',
      one: '$countString перенесённая строка',
    );
    return 'примерно $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Внести расходы';

  @override
  String get costsAddItem => 'Добавить позицию';

  @override
  String get costsAddLabel => 'Расходы';

  @override
  String costsBudget(String amount) {
    return 'Бюджет: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Бюджет превышен на $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (разница: B − A)';
  }

  @override
  String get costsCompareLoading => 'Загрузка сравнения …';

  @override
  String get costsCompareTitle => 'Сопоставить сценарии';

  @override
  String get costsCreate => 'Создать';

  @override
  String get costsCreateScenario => 'Создать сценарий';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Запись «$title» будет удалена.';
  }

  @override
  String get costsDeleteEntryTitle => 'Удалить запись?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Сценарий «$name» будет удалён со всеми позициями.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Удалить сценарий?';

  @override
  String get costsDeleteScenarioTooltip => 'Удалить сценарий';

  @override
  String get costsEmpty =>
      'Расходы ещё не внесены. Вноси сюда расходы на переезд — с фото чека, если есть.';

  @override
  String get costsFieldAmount => 'Сумма (расход)';

  @override
  String get costsFieldAmountPlain => 'Сумма';

  @override
  String get costsFieldDate => 'Дата';

  @override
  String get costsFieldKind => 'Тип';

  @override
  String get costsFieldName => 'Название *';

  @override
  String get costsFieldTitle => 'Обозначение *';

  @override
  String costsIncome(String amount) {
    return 'Поступления: $amount';
  }

  @override
  String get costsInvalidAmount => 'Введи допустимую сумму.';

  @override
  String get costsItemDeleteTooltip => 'Удалить позицию';

  @override
  String get costsItemsError => 'Не удалось загрузить позиции.';

  @override
  String get costsLoading => 'Загрузка …';

  @override
  String get costsNoBudget =>
      'Бюджет не установлен — внеси бюджет в переезд, чтобы видеть полосу прогресса.';

  @override
  String get costsNoReceipt => 'Нет фото чека';

  @override
  String get costsOnlyInA => 'только в A';

  @override
  String get costsOnlyInB => 'только в B';

  @override
  String get costsReceiptButton => 'Чек';

  @override
  String get costsReceiptPresent => 'Фото чека есть';

  @override
  String get costsScenarioA => 'Сценарий A';

  @override
  String get costsScenarioAlternative => 'Альтернативный сценарий';

  @override
  String get costsScenarioB => 'Сценарий B';

  @override
  String get costsScenarioEstimate => 'Смета расходов';

  @override
  String get costsScenarioInvoice => 'Счёт';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сценария',
      many: '$countString сценариев',
      few: '$countString сценария',
      one: '$countString сценарий',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Сравнивать смету, счёт и альтернативы';

  @override
  String get costsScenariosTitle => 'Сценарии расходов';

  @override
  String get costsSumLabel => 'Сумма';

  @override
  String get costsTitle => 'Расходы и бюджет';

  @override
  String costsTotalExpenses(String amount) {
    return 'Расходы всего: $amount';
  }

  @override
  String get costsTotalLabel => 'Итого';

  @override
  String get customRemindersBody =>
      'Локальные уведомления перед днём расторжения или окончанием договора. Пусто = нет собственных напоминаний.';

  @override
  String get customRemindersEmpty => 'Собственных напоминаний нет.';

  @override
  String get customRemindersTitle => 'Собственные напоминания';

  @override
  String get dashboardActiveMove => 'Активный переезд';

  @override
  String get dashboardBackupOld => 'Последней резервной копии больше 30 дней';

  @override
  String get dashboardBackupWarning =>
      'Без резервной копии твои данные при потере устройства пропадут. Создай зашифрованную резервную копию .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Расторгнуть: $title';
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

    return 'Чек-лист: выполнено $doneString из $totalString';
  }

  @override
  String get dashboardLastHandover => 'Последняя передача';

  @override
  String dashboardMovingDay(String date) {
    return 'День переезда: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Ближайшие сроки';

  @override
  String get dashboardNoActiveMove => 'Нет активного переезда';

  @override
  String get dashboardNoActiveMoveHint =>
      'Создай переезд, чтобы использовать коробки и чек-лист.';

  @override
  String get dashboardNoBackupYet => 'Резервная копия ещё не создана';

  @override
  String get dashboardNoDeadlines => 'Сроки отсутствуют.';

  @override
  String get dashboardNoHandover => 'Передачи ещё не было';

  @override
  String get dashboardSignedSuffix => ' · подписано';

  @override
  String get dashboardTagline =>
      'Всё на этом устройстве — без аккаунта, без сети.';

  @override
  String get dashboardVaultCardText =>
      'Документы, подписки с прогнозом расходов и карточку экстренной помощи ты найдёшь на вкладке «Хранилище».';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'срок через $daysString дн.';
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
      other: 'Срок истёк ($daysString дня назад)',
      many: 'Срок истёк ($daysString дней назад)',
      few: 'Срок истёк ($daysString дня назад)',
      one: 'Срок истёк (1 день назад)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'срок сегодня';

  @override
  String get deadlineTomorrow => 'срок завтра';

  @override
  String get defectsFirstRecorded => 'зафиксировано впервые';

  @override
  String get defectsHeader => 'Недостатки во времени';

  @override
  String get defectsNoPhotos => 'Нет фото';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фиксации',
      many: '$countString фиксаций',
      few: '$countString фиксации',
      one: '$countString фиксация',
    );
    return '$_temp0, впервые $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Фото $date · хэш $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Состояние комнаты: $condition · тяжесть: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Состояния комнат во времени';

  @override
  String get defectsSeverityMajor => 'значительная';

  @override
  String get defectsSeverityMinor => 'незначительная';

  @override
  String get defectsTimelineEmpty =>
      'В передачах этой квартиры недостатков нет.';

  @override
  String get defectsTimelineTitle => 'Хронология недостатков';

  @override
  String get delete => 'Удалить';

  @override
  String get depositAdd => 'Залог';

  @override
  String get depositAmountLabel => 'Сумма залога *';

  @override
  String get depositCreateTitle => 'Создать залог';

  @override
  String get depositDeadlineKindReturn => 'Возврат залога';

  @override
  String get depositDeadlineKindUtilities => 'Расчёт дополнительных расходов';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Внесённые здесь сроки указаны тобой. Приложение только напоминает о них — оно не проверяет правовую ситуацию и не даёт юридических консультаций.';

  @override
  String get depositDeadlinesOwnTitle => 'Сроки являются собственными данными';

  @override
  String depositDeleteMessage(String amount) {
    return 'Запись о залоге на сумму $amount будет удалена вместе со связями с документами. Сами связанные документы останутся в хранилище.';
  }

  @override
  String get depositDeleteTitle => 'Удалить залог?';

  @override
  String get depositDeleted => 'Залог удалён.';

  @override
  String get depositEditTitle => 'Изменить залог';

  @override
  String get depositEmpty =>
      'Залог ещё не внесён.\nУкажи сумму, состояние оплаты и свои сроки — приложение напомнит тебе о них.';

  @override
  String depositHandoverLine(String address) {
    return 'Передача: $address';
  }

  @override
  String get depositHint =>
      'Примечание: сроки являются твоими собственными данными. Приложение только напоминает о них и не даёт юридических консультаций.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Связанные документы: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Связанные документы хранилища';

  @override
  String get depositMemoTitle => 'Заметка о залоге';

  @override
  String get depositNextDeadline => 'Следующий срок';

  @override
  String get depositNoVaultDocs =>
      'В хранилище нет документов. Сначала создай в хранилище, например, квитанцию о залоге.';

  @override
  String get depositNotSet => 'не установлено';

  @override
  String get depositNotesLabel => 'Заметки';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'просрочено на $daysString дня',
      many: 'просрочено на $daysString дней',
      few: 'просрочено на $daysString дня',
      one: 'просрочено на 1 день',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Оплаченная сумма (необязательно)';

  @override
  String depositPaymentLine(String status) {
    return 'Оплата: $status';
  }

  @override
  String get depositPaymentOpen => 'открыта';

  @override
  String get depositPaymentPaid => 'оплачено полностью';

  @override
  String get depositPaymentPartial => 'оплачено частично';

  @override
  String get depositPaymentStatusLabel => 'Статус оплаты';

  @override
  String get depositRemoveDeadline => 'Убрать срок';

  @override
  String get depositReturnDueLabel => 'Срок возврата (собственная запись)';

  @override
  String depositReturnDueLine(String date) {
    return 'Возврат до: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Возврат: $status';
  }

  @override
  String get depositReturnOpen => 'открыт';

  @override
  String get depositReturnPartial => 'возвращено частично';

  @override
  String get depositReturnReturned => 'возвращено полностью';

  @override
  String get depositReturnStatusLabel => 'Статус возврата';

  @override
  String get depositReturnWithheld => 'удержано';

  @override
  String get depositReturnedAmountLabel => 'Возвращённая сумма (необязательно)';

  @override
  String get depositSaved => 'Залог сохранён.';

  @override
  String depositTileTitle(String amount) {
    return 'Залог: $amount';
  }

  @override
  String get depositTitle => 'Сейф залога';

  @override
  String get depositUtilitiesDueLabel =>
      'Срок расчёта дополнительных расходов (собственная запись)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Расчёт дополнительных расходов до: $date';
  }

  @override
  String get diffValueNo => 'Нет';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString строки',
      many: '$countString строк',
      few: '$countString строки',
      one: '$countString строка',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'выбрано';

  @override
  String get diffValueYes => 'Да';

  @override
  String get docAddTitle => 'Добавить документ';

  @override
  String get docAddedLabel => 'Добавлено';

  @override
  String get docCategory => 'Категория';

  @override
  String get docContractEndLabel => 'Окончание договора / дата истечения';

  @override
  String docDeleteMessage(String title) {
    return 'Документ «$title» и его файл будут удалены из хранилища.';
  }

  @override
  String get docDeleteTitle => 'Удалить документ?';

  @override
  String get docDocxSaved => 'Документ сохранён.';

  @override
  String get docDocxTextLevelText =>
      'Изменённый текст принимает форматирование первого участка абзаца (Run). Таблицы и изображения сохраняются без изменений, но их нельзя редактировать. Перед сохранением приложение проверяет результат повторным чтением.';

  @override
  String get docDocxTextLevelTitle => 'Текстовый уровень документа Word';

  @override
  String get docDocxViewSubtitle =>
      'Показаны абзацы документа. Через «Изменить текст» (значок карандаша вверху) можно менять тексты абзацев; таблицы и изображения сохраняются без изменений, но их нельзя редактировать.';

  @override
  String get docDocxViewTitle => 'Текстовый просмотр документа Word';

  @override
  String get docEditImage => 'Изменить изображение';

  @override
  String get docEditInEditorTooltip => 'Изменить в редакторе';

  @override
  String get docEditMetadataTooltip => 'Изменить метаданные';

  @override
  String get docEditText => 'Изменить текст';

  @override
  String get docEditWordText => 'Изменить текст Word';

  @override
  String get docEmptyDocument => '(Пустой документ)';

  @override
  String get docEmptyParagraphHint =>
      'Пустой абзац — сюда можно вставить текст';

  @override
  String get docExportAsDocx => 'Экспортировать как DOCX';

  @override
  String get docExportAsMarkdown => 'Экспортировать как Markdown';

  @override
  String get docExportAsPdf => 'Экспортировать как PDF';

  @override
  String get docExportCancelled => 'Экспорт отменён.';

  @override
  String get docExportOperation => 'Экспорт';

  @override
  String docExportSaved(String fileName) {
    return 'Экспорт сохранён: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Экспорт отправляется: $fileName';
  }

  @override
  String get docExportTooltip => 'Экспортировать';

  @override
  String get docFallbackTitle => 'Документ';

  @override
  String get docFileLoadFailed => 'Не удалось загрузить файл';

  @override
  String get docFileReplaced => 'Файл заменён';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Файл заменён: $size';
  }

  @override
  String get docFileSaved => 'Файл сохранён.';

  @override
  String get docGuaranteeHint =>
      'Примечание: дата гарантии является твоей собственной записью/оценкой. Приложение не знает правовой ситуации твоего конкретного случая — это не юридическая консультация и не проверенный срок.';

  @override
  String get docGuaranteeUntilLabel =>
      'Гарантия заканчивается (собственная запись)';

  @override
  String get docImageCannotShow => 'Изображение нельзя показать';

  @override
  String get docImageFallbackTitle => 'Изображение';

  @override
  String get docImageMissing => 'Изображение отсутствует в папке приложения';

  @override
  String get docImageNotLoaded =>
      'Это изображение не загружается (в приложении нет сетевых изображений).';

  @override
  String get docImportAnyFile =>
      'Импортировать любой файл (только сохранение/отправка)';

  @override
  String get docImportFileLabel =>
      'Импортировать файл (PDF/изображение/текст/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Файл не является допустимым текстовым файлом UTF-8 и не может быть изменён.';

  @override
  String get docInvalidUtf8View =>
      'Файл не является допустимым текстовым файлом UTF-8 и не может быть показан.';

  @override
  String get docLinkCreateAction => 'Связать';

  @override
  String get docLinkCreateTitle => 'Создать связь';

  @override
  String get docLinkDeleteMessage =>
      'Связь будет удалена. Сами документы останутся в хранилище.';

  @override
  String get docLinkDeleteTitle => 'Удалить связь?';

  @override
  String get docLinkDeleteTooltip => 'Удалить связь';

  @override
  String get docLinkDeletedDocument => 'Удалённый документ';

  @override
  String get docLinkFab => 'Связь';

  @override
  String get docLinkKindLabel => 'Тип';

  @override
  String get docLinkLabelHint => 'например, дополнительное соглашение № 2';

  @override
  String get docLinkLabelOptional => 'Обозначение (необязательно)';

  @override
  String get docLinkLoadFailed => 'Не удалось загрузить связи';

  @override
  String get docLinkNoSecondDocument =>
      'В хранилище ещё нет второго документа, с которым можно было бы связать этот документ.';

  @override
  String get docLinkRelationCancellation => 'Расторжение';

  @override
  String get docLinkRelationInvoice => 'Счёт';

  @override
  String get docLinkRelationRelated => 'Другая связь';

  @override
  String get docLinkRelationSupplement =>
      'Дополнительное соглашение / дополнение';

  @override
  String get docLinkTargetLabel => 'Ссылается на документ';

  @override
  String get docLinksEmpty =>
      'Связей ещё нет.\nСвяжи этот документ, например, с его дополнительным соглашением, соответствующим расторжением или счётом.';

  @override
  String get docLinksIncoming => 'На него ссылаются';

  @override
  String get docLinksIntro =>
      'Дерево договоров показывает, какие документы связаны — например, договор, дополнительное соглашение, расторжение и счёт.';

  @override
  String get docLinksNotOpened =>
      'Ссылки не открываются — приложение работает полностью офлайн.';

  @override
  String get docLinksOutgoing => 'Ссылается на';

  @override
  String get docLinksTitle => 'Дерево договоров';

  @override
  String get docLinksTooltip => 'Дерево договоров (связи)';

  @override
  String get docLoadFailed => 'Не удалось загрузить документ';

  @override
  String get docMimeTypeLabel => 'Тип файла';

  @override
  String get docModifiedLabel => 'Последнее изменение';

  @override
  String get docNextPage => 'Следующая страница';

  @override
  String get docNoChanges => 'Нет изменений.';

  @override
  String get docNoPreviewSubtitle =>
      'Файл сохранён в хранилище (с хэшем и размером) и может быть отправлен или открыт в другом приложении через меню отправки.';

  @override
  String get docNoPreviewTitle => 'Для этого типа файла нет предпросмотра';

  @override
  String get docNotFound => 'Документ не найден.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Расторгнуть не позднее: $deadline (окончание договора: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'До окончания договора, в выбранной единице.';

  @override
  String get docNoticePeriodLabel => 'Срок уведомления о расторжении';

  @override
  String get docOcrHelper =>
      'Вставь сюда текст из документа, чтобы полнотекстовый поиск мог его найти. Автоматическое распознавание текста (OCR) появится в более поздней версии — для него нужна поставляемая модель, поскольку приложение для таких функций не использует интернет.';

  @override
  String get docOcrLabel => 'Распознанный текст (необязательно)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Открыть в редакторе форматированного текста';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Страница $pageString из $totalString';
  }

  @override
  String get docPageRenderFailed => 'Не удалось отрисовать страницу';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Абзац $indexString';
  }

  @override
  String get docPrevPage => 'Предыдущая страница';

  @override
  String get docPreview => 'Предпросмотр';

  @override
  String get docRawText => 'Исходный текст';

  @override
  String get docReminderActivate => 'Включить напоминание';

  @override
  String get docReminderSubtitle =>
      'Локальное уведомление перед сроком (по умолчанию за 14 и 3 дня, можно изменить в настройках). С теми же упреждениями действует также для даты гарантии.';

  @override
  String get docRichReadError =>
      'Не удалось прочитать документ форматированного текста.';

  @override
  String get docShareOpenOtherApp => 'Поделиться / открыть в другом приложении';

  @override
  String get docShow => 'Показать';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Размер';

  @override
  String get docStatusActive => 'Активен';

  @override
  String get docStatusArchived => 'В архиве';

  @override
  String get docStatusCancelled => 'Расторгнут';

  @override
  String get docStatusHelper =>
      'Расторгнутые и архивные документы больше не вызывают напоминаний.';

  @override
  String get docTableAddColumn => 'Столбец';

  @override
  String get docTableAddRow => 'Строка';

  @override
  String get docTableApply => 'Применить';

  @override
  String get docTableCellHint => 'Ячейка';

  @override
  String get docTableEditTitle => 'Изменить таблицу';

  @override
  String get docTableFirstRowHeader => 'Первая строка — заголовок';

  @override
  String get docTableHeaderHint => 'Заголовок';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Убрать столбец $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Убрать строку $indexString';
  }

  @override
  String get docTextHint => 'Текст документа';

  @override
  String get docTitleLabel => 'Заголовок *';

  @override
  String get docTitlePlain => 'Заголовок';

  @override
  String get docUnknown => 'неизвестно';

  @override
  String get docWarrantyUntilLabel => 'Гарантия заканчивается';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Изменить';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString символа',
      many: '$countString символов',
      few: '$countString символа',
      one: '$countString символ',
    );
    return '$_temp0 · Всегда берётся и экспортируется полный текст.';
  }

  @override
  String get editorConvertNote =>
      'Текст берётся полностью и сохраняется как новый документ форматированного текста — оригинал остаётся без изменений.';

  @override
  String get editorDiscard => 'Отбросить';

  @override
  String get editorDiscardBody => 'Документ был изменён, но не сохранён.';

  @override
  String get editorDiscardTitle => 'Отбросить изменения?';

  @override
  String get editorEditDocument => 'Изменить документ';

  @override
  String get editorEditTable => 'Изменить таблицу';

  @override
  String get editorExportDocx => 'Экспортировать как DOCX';

  @override
  String get editorExportMarkdown => 'Экспортировать как Markdown';

  @override
  String get editorExportOp => 'Экспорт';

  @override
  String get editorExportPdf => 'Экспортировать как PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Экспорт сохранён: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Экспорт отправляется: $fileName';
  }

  @override
  String get editorExportTooltip => 'Экспортировать';

  @override
  String get editorFontHuge => 'Очень крупный';

  @override
  String get editorFontLarge => 'Крупный';

  @override
  String get editorFontMonospace => 'Моноширинный';

  @override
  String get editorFontSerif => 'С засечками';

  @override
  String get editorFontSmall => 'Мелкий';

  @override
  String get editorImageMissing => 'Изображение отсутствует в папке приложения';

  @override
  String get editorImageNotDisplayable => 'Изображение нельзя показать';

  @override
  String get editorImageUnreadable => 'Не удалось прочитать изображение';

  @override
  String get editorInsertImage => 'Вставить изображение';

  @override
  String get editorInsertTable => 'Вставить таблицу';

  @override
  String get editorKeepEditing => 'Продолжить редактирование';

  @override
  String get editorLinksOffline =>
      'Ссылки не открываются — приложение работает полностью офлайн.';

  @override
  String get editorLoadFailed => 'Не удалось загрузить документ';

  @override
  String get editorNewDocument => 'Новый документ';

  @override
  String get editorNotRichText =>
      'Этот документ не является документом форматированного текста или был удалён.';

  @override
  String get editorNotUtf8 =>
      'Файл не является допустимым текстовым файлом UTF-8 и не может быть преобразован.';

  @override
  String get editorOpenInEditor => 'Открыть в редакторе';

  @override
  String get editorPlaceholder => 'Писать текст …';

  @override
  String get editorSaved => 'Документ сохранён.';

  @override
  String get editorSaving => 'Сохранение …';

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
  String get editorTableUnreadable => 'Не удалось прочитать таблицу';

  @override
  String get editorTitleLabel => 'Заголовок';

  @override
  String get emergencyAllergiesLabel => 'Аллергии / непереносимости';

  @override
  String get emergencyBloodTypeLabel => 'Группа крови';

  @override
  String get emergencyContact1Label => 'Экстренный контакт 1 (имя, телефон)';

  @override
  String get emergencyContact2Label => 'Экстренный контакт 2 (имя, телефон)';

  @override
  String get emergencyContactsOnlySubject =>
      'Карточка экстренной помощи — только экстренные контакты';

  @override
  String get emergencyContactsOnlyText =>
      'Создаёт сокращённую карточку для отправки, содержащую только имя и два экстренных контакта — без группы крови, лекарств и данных страхования.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Экспорт: только экстренные контакты';

  @override
  String get emergencyInsuranceLabel => 'Медицинское страхование';

  @override
  String get emergencyMedicationsLabel => 'Лекарства';

  @override
  String get emergencyNameLabel => 'Имя';

  @override
  String get emergencyNotesLabel => 'Дополнительные примечания';

  @override
  String get emergencyPdfPreviewTab => 'Предпросмотр PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Номер застрахованного';

  @override
  String get emergencySaved => 'Карточка экстренной помощи сохранена.';

  @override
  String get emergencySensitiveText =>
      'Карточка экстренной помощи содержит данные о здоровье. Она остаётся на устройстве — отправляй PDF осознанно только доверенным лицам.';

  @override
  String get emergencySensitiveTitle => 'Чувствительные данные';

  @override
  String get emergencyShareContactsOnly =>
      'Поделиться только экстренными контактами как PDF';

  @override
  String get emergencySharePdfTooltip => 'Поделиться PDF';

  @override
  String get emergencyTitle => 'Карточка экстренной помощи';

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

    return 'Резервная копия создана в более новой версии приложения (схема $backupVersionString, поддерживается: $supportedVersionString). Сначала обнови приложение.';
  }

  @override
  String get errCropEmpty => 'Область обрезки пуста.';

  @override
  String get errDocxInvalidZip =>
      'Файл не является допустимым DOCX (повреждён ZIP).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Файл не является допустимым DOCX (отсутствует $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Абзац $indexString не существует (всего абзацев: $totalString).';
  }

  @override
  String get errDocxUnreadable => 'Не удалось прочитать документ DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Проверка не удалась: количество абзацев изменилось.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Проверка не удалась: абзац $indexString был записан некорректно.';
  }

  @override
  String get errElementOutsidePage =>
      'Элемент находится за пределами страницы.';

  @override
  String get errElementSizeInvalid => 'У элемента нет допустимого размера.';

  @override
  String get errFontSizePositive => 'Размер шрифта должен быть больше 0.';

  @override
  String get errHandoverNotSigned => 'Эта передача не подписана.';

  @override
  String get errImageAspectInvalid =>
      'Соотношение сторон изображения недопустимо.';

  @override
  String get errImageUnreadable =>
      'Не удалось прочитать изображение (неизвестный или повреждённый формат).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Проверка целостности не удалась: $countString фото не совпадают с сохранённым хэшем. Акт не будет подписан.';
  }

  @override
  String get errLinkCycle =>
      'Эта связь создала бы цикл в дереве договоров и поэтому отклоняется.';

  @override
  String get errLinkDocumentsMissing =>
      'Оба документа связи должны находиться в хранилище.';

  @override
  String get errLinkDuplicate => 'Такая связь уже существует.';

  @override
  String get errLinkSelfReference => 'Документ не может ссылаться сам на себя.';

  @override
  String get errLinkUnknownRelation => 'Неизвестный тип связи.';

  @override
  String get errMergeMinTwo => 'Для объединения нужно не менее 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Нет страниц для объединения.';

  @override
  String get errNoRedactAreas => 'Не указаны области зачернения.';

  @override
  String get errPageSizeInvalid => 'Размер страницы недопустим.';

  @override
  String get errPasswordTooShort =>
      'Пароль должен содержать не менее 10 символов.';

  @override
  String get errSelectArea => 'Выбери хотя бы одну область.';

  @override
  String get errSelectObjects => 'Выбери хотя бы один объект.';

  @override
  String get errSignatureNameRequired => 'Укажи имя для подписи.';

  @override
  String get errVaultAuth => 'Неверный пароль или повреждённый файл.';

  @override
  String get errVaultChecksumMismatch =>
      'Контрольная сумма содержимого резервной копии не совпадает.';

  @override
  String get errVaultContentDamaged => 'Содержимое резервной копии повреждено.';

  @override
  String get errVaultFileTooShort =>
      'Файл слишком короткий для резервной копии .utvault.';

  @override
  String get errVaultHeaderDamaged => 'Заголовок резервной копии повреждён.';

  @override
  String get errVaultInvalidFile => 'Недопустимый файл .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Неизвестная версия формата $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Неизвестный метод KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Карьера и заявления о приёме на работу';

  @override
  String get galleryAreaHousing => 'Жильё и передача';

  @override
  String get galleryAreaLegal => 'Право и доверенности';

  @override
  String get galleryAreaMoney => 'Деньги и бизнес';

  @override
  String get galleryAreaMoving => 'Переезд';

  @override
  String get galleryAreaOther => 'Прочее';

  @override
  String get galleryAreaPrivate => 'Личное и праздники';

  @override
  String get galleryAreaTerminations => 'Расторжения';

  @override
  String get galleryAreaWork => 'Работа и организация';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» будет удалён. Уже сохранённый в хранилище PDF там сохранится.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Удалить документ?';

  @override
  String get galleryDeleteDocumentTooltip => 'Удалить документ';

  @override
  String get galleryDeleteDraftTitle => 'Удалить черновик?';

  @override
  String get galleryDeleteDraftTooltip => 'Удалить черновик';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» будет удалён. Сохранённые черновики останутся, но без пакета их больше нельзя будет открыть.';
  }

  @override
  String get galleryDeletePackageTitle => 'Удалить пакет?';

  @override
  String get galleryDeletePackageTooltip => 'Удалить импортированный пакет';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дизайна',
      many: '$countString дизайнов',
      few: '$countString дизайна',
      one: '$countString дизайн',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · дизайн: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Документ удалён.';

  @override
  String get galleryHtmlTemplate => 'HTML-шаблон';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF в хранилище';

  @override
  String get galleryImportRejected => 'Импорт отклонён';

  @override
  String galleryImportSuccess(String title) {
    return 'Шаблон «$title» импортирован и проверен.';
  }

  @override
  String get galleryImportZip =>
      'Импортировать собственный пакет шаблонов (ZIP)';

  @override
  String get galleryImportedPackage => 'Импортированный пакет';

  @override
  String get galleryInVaultSuffix => ' · сохранено в хранилище';

  @override
  String get galleryIntro =>
      'Сначала выбери дизайн, затем заполни форму — после этого текст можно свободно редактировать. Всё остаётся офлайн на этом устройстве. Записи со значком HTML являются шаблонами локального HTML-движка (форма, прямое редактирование и режим чёрно-белой печати).';

  @override
  String get galleryLoadError => 'Ошибка при загрузке';

  @override
  String get galleryLoadFailed => 'Не удалось загрузить шаблоны';

  @override
  String get galleryMyDocuments => 'Мои документы';

  @override
  String get galleryMyHtmlDrafts => 'Мои HTML-черновики';

  @override
  String get galleryNoDocuments =>
      'Документов ещё нет. Выбери выше шаблон, чтобы создать первый.';

  @override
  String get galleryTitle => 'Шаблоны и дизайны';

  @override
  String get handoverAddressLabel => 'Адрес квартиры *';

  @override
  String get handoverAddressRequired => 'Введи адрес';

  @override
  String get handoverClose => 'Закрыть';

  @override
  String get handoverCompareBanner =>
      'Отчёт сравнивает комнаты и недостатки при въезде с этим выездом и засчитывает расходы на ремонт новых недостатков против залога (учёт, область «Залог»).';

  @override
  String get handoverCompareFailed => 'Сравнение не удалось';

  @override
  String get handoverCompareNoMoveIn =>
      'Для этой передачи при выезде не найдена передача при въезде (тот же переезд или тот же адрес). Сначала внеси передачу при въезде.';

  @override
  String get handoverCompareSubtitle =>
      'Сравнить въезд с выездом, засчитать расходы на ремонт против залога (PDF)';

  @override
  String get handoverCompareTitle => 'Сравнение + залог';

  @override
  String get handoverDateLabel => 'Дата передачи';

  @override
  String handoverDeleteMessage(String address) {
    return 'Передача «$address» будет окончательно удалена со всеми комнатами, недостатками, фото, показаниями счётчиков и ключами. Это действие нельзя отменить.';
  }

  @override
  String get handoverDeleteTitle => 'Удалить передачу?';

  @override
  String get handoverDepositSubtitle =>
      'Сумма, состояние оплаты/возврата, собственные сроки и связанные документы';

  @override
  String get handoverDeviationsText =>
      'Эти компоненты больше не соответствуют состоянию на момент подписи. Нажми на компонент, чтобы перейти к месту:';

  @override
  String get handoverDeviationsTitle => 'Найдено расхождение';

  @override
  String get handoverEditTitle => 'Изменить передачу';

  @override
  String handoverHashChanges(String hash) {
    return 'Хэш: $hash\nИзменения возможны только как новая версия.';
  }

  @override
  String get handoverKeysSubtitle => 'Тип, количество, надпись, передан да/нет';

  @override
  String get handoverLandlordLabel => 'Арендодатель';

  @override
  String get handoverLandlordSubtitle =>
      'Одностороннее подтверждение для регистрации в Bürgeramt, предварительно заполненное из данных акта (PDF)';

  @override
  String get handoverLandlordTitle => 'Подтверждение арендодателя о проживании';

  @override
  String get handoverLedgerSubtitle =>
      'Локальный учёт — без аккаунта, IBAN не нужен';

  @override
  String get handoverLedgerTitle => 'Залог и аренда';

  @override
  String get handoverListEmpty =>
      'Передач ещё нет.\nСоздай первую передачу — комнаты, счётчики и ключи будут вноситься шаг за шагом.';

  @override
  String get handoverListTitle => 'Передачи';

  @override
  String get handoverLockedText =>
      'Эту передачу больше нельзя изменить. Для исправлений создай новую версию.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Показания по каждому счётчику по всем передачам, с разницами потребления и графиком';

  @override
  String get handoverMetersSubtitle =>
      'Электричество, газ, вода, отопление — с проверкой правдоподобности';

  @override
  String get handoverMoveIn => 'Въезд';

  @override
  String get handoverMoveOut => 'Выезд';

  @override
  String get handoverNew => 'Передача';

  @override
  String get handoverNewTitle => 'Новая передача';

  @override
  String get handoverNewVersionSubtitle =>
      'Копирует всё содержимое в новую, редактируемую передачу; старая версия остаётся без изменений.';

  @override
  String get handoverNewVersionTitle => 'Создать новую версию';

  @override
  String get handoverNoAddress => '(без адреса)';

  @override
  String get handoverNoHandoverYet => 'Передачи ещё нет.';

  @override
  String get handoverNoPreset => 'Нет пресета — стандартные комнаты';

  @override
  String get handoverNotFound => 'Передача не найдена.';

  @override
  String get handoverNotesLabel => 'Примечания';

  @override
  String get handoverOpenHtmlTemplate =>
      'Открыть как HTML-шаблон (с экспортом в ч/б)';

  @override
  String get handoverOpenStatus => 'открыта';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Внимание: $countString фото не совпадают с сохранённым хэшем или отсутствуют.',
      many:
          'Внимание: $countString фото не совпадают с сохранённым хэшем или отсутствуют.',
      few:
          'Внимание: $countString фото не совпадают с сохранённым хэшем или отсутствуют.',
      one:
          'Внимание: $countString фото не совпадает с сохранённым хэшем или отсутствует.',
    );
    return '$_temp0 Акт в таком виде нельзя считать неизменённым.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Эта передача подписана и заблокирована. Шаблон создаёт новый документ; оригинал остаётся без изменений.';

  @override
  String get handoverPdfRecheck => 'Проверить снова';

  @override
  String get handoverPdfSubtitle =>
      'Создать, проверить и отправить (с цепочкой хэшей)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Акт приёма-передачи – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF акта';

  @override
  String get handoverPdfUnsignedBanner =>
      'Эта передача ещё не подписана. В PDF будет показано «не подписано» и не будет цепочки хэшей.';

  @override
  String get handoverPresetAdd => 'Пресет';

  @override
  String get handoverPresetChooseHandover => 'Выбрать передачу';

  @override
  String get handoverPresetCreate => 'Создать';

  @override
  String get handoverPresetCreateTitle => 'Создать пресет';

  @override
  String handoverPresetCreated(String name) {
    return 'Пресет «$name» создан.';
  }

  @override
  String get handoverPresetDefaultName => 'Пресет';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Пресет «$name» будет удалён. Уже созданные передачи останутся без изменений.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Удалить пресет?';

  @override
  String get handoverPresetEditTitle => 'Изменить пресет';

  @override
  String get handoverPresetFromHandover => 'Создать из передачи';

  @override
  String get handoverPresetFromSubtitle => 'Взять комнаты и счётчики передачи';

  @override
  String get handoverPresetHelper =>
      'Предварительно заполняет комнаты и счётчики новой передачи';

  @override
  String get handoverPresetLabel => 'Пресет квартиры (необязательно)';

  @override
  String get handoverPresetManual => 'Создать вручную';

  @override
  String get handoverPresetManualSubtitle => 'Ввести название и комнаты';

  @override
  String get handoverPresetMetersKept =>
      'Счётчики пресета сохраняются. Проще всего изменить счётчики через «Создать из передачи».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString счётчика',
      many: '$countString счётчиков',
      few: '$countString счётчика',
      one: '$countString счётчик',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Пресет: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Название пресета';

  @override
  String get handoverPresetNameRequired => 'Введи название.';

  @override
  String get handoverPresetNameStarLabel => 'Название *';

  @override
  String get handoverPresetNameTitle => 'Назвать пресет';

  @override
  String get handoverPresetRoomsHint => 'Кухня\nВанная\nПрихожая';

  @override
  String get handoverPresetRoomsLabel => 'Комнаты (по одной в строке)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString комнаты',
      many: '$countString комнат',
      few: '$countString комнаты',
      one: '$countString комната',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Пресетов ещё нет.\nСоздай пресет или создай его из существующей передачи — новые передачи будут предварительно заполняться одним нажатием.';

  @override
  String get handoverPresetsTitle => 'Пресеты квартир';

  @override
  String get handoverRoomsSubtitle =>
      'Проверять комнату за комнатой, фиксировать недостатки с фото';

  @override
  String get handoverSaving => 'Сохранение …';

  @override
  String get handoverSignedLocked => 'Подписано и заблокировано';

  @override
  String get handoverSignedStatus => 'подписано';

  @override
  String get handoverTenantLabel => 'Арендатор';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Арендатор: $tenant · арендодатель: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'История доказательств всех недостатков этой квартиры при въезде и выезде';

  @override
  String get handoverTitle => 'Передача';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Найдено расхождение: сохранённые данные больше не соответствуют хэшу акта. Для этой передачи нет хэшей компонентов (старые данные), поэтому место нельзя определить точнее.';

  @override
  String get handoverVerifyOperation => 'Проверка';

  @override
  String get handoverVerifySubtitle =>
      'Пересчитать и сравнить цепочку хэшей и хэши фото';

  @override
  String get handoverVerifySuccess =>
      'Проверка успешна: цепочка хэшей совпадает.';

  @override
  String get handoverVerifyTitle => 'Проверить акт';

  @override
  String get healthAuditFailedFallback => 'Не удалось выполнить аудит.';

  @override
  String get healthDeleteAction => 'Удалить …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString файл(ов) без записи в базе данных будут окончательно удалены:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nЭто действие нельзя отменить.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… и ещё $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Сначала показывает список файлов и удаляет только после твоего явного подтверждения в диалоге.';

  @override
  String get healthDeleteOrphansTitle => 'Удалить осиротевшие файлы?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Удалить осиротевшие файлы ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Удалить окончательно';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $countString осиротевших файла.',
      many: 'Удалено $countString осиротевших файлов.',
      few: 'Удалено $countString осиротевших файла.',
      one: 'Удалён $countString осиротевший файл.',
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

    return 'Удалено: $deletedString, не удалось удалить: $failedString.';
  }

  @override
  String get healthNoResult => 'Нет результата аудита.';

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

    return '$okString OK · $warningsString предупрежд. · $errorsString ошибок. Аудит только читает данные и ничего не меняет.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Общий результат: $label';
  }

  @override
  String get healthRepairNote =>
      'Только по твоему явному действию — сам аудит ничего не исправляет и не удаляет.';

  @override
  String get healthRepairSection => 'Действия по исправлению';

  @override
  String get healthRerunTooltip => 'Выполнить аудит снова';

  @override
  String get healthRescheduleAction => 'Запланировать заново';

  @override
  String get healthRescheduleFailedFallback =>
      'Не удалось заново запланировать напоминания. Пожалуйста, попробуй ещё раз.';

  @override
  String get healthRescheduleSubtitle =>
      'Заново планирует все напоминания по текущим данным (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Напоминания запланированы заново. Примечание: ошибки плагина уведомлений записываются синхронизацией напоминаний во внутренний журнал и не передаются как исключения — поэтому отдельную тихую ошибку плагина здесь показать нельзя.';

  @override
  String get healthRescheduleTitle => 'Запланировать напоминания заново';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Предупреждение';

  @override
  String get healthTitle => 'Аудит состояния и защиты';

  @override
  String get htmlAddRow => 'Добавить строку';

  @override
  String get htmlBack => 'Назад';

  @override
  String get htmlBlockDivider => 'Разделительная линия';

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
      'Этот тип блока ведётся в форме и здесь может только перемещаться или удаляться.';

  @override
  String get htmlBlockPageBreak => 'Разрыв страницы';

  @override
  String get htmlBlockParagraph => 'Абзац';

  @override
  String get htmlBlockSignature => 'Подпись';

  @override
  String get htmlBlockTable => 'Таблица';

  @override
  String get htmlBlocksStale =>
      'Форма была изменена. Блоки ниже ещё в старом состоянии.';

  @override
  String get htmlBwDescription =>
      'Строго чёрно-белый режим: текст чисто чёрный, поверхности белые (заголовки таблиц светло-серые), линии чёрные — для чистой распечатки и заполнения от руки.';

  @override
  String get htmlBwMode => 'Чёрно-белый (печать)';

  @override
  String get htmlChangeKindChanged => 'изменено';

  @override
  String get htmlChangeKindNew => 'новое';

  @override
  String get htmlChangeKindRemoved => 'удалено';

  @override
  String get htmlClose => 'Закрыть';

  @override
  String get htmlColorDescription =>
      'Цветной предпросмотр как в дизайне шаблона. Для распечаток на ч/б принтерах стоит использовать чёрно-белый режим.';

  @override
  String get htmlColorMode => 'Цвет';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Столбец $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Заполни, пожалуйста, ещё';

  @override
  String get htmlCreate => 'Создать';

  @override
  String get htmlDateFormatHint => 'ДД.ММ.ГГГГ';

  @override
  String get htmlDeleteBlock => 'Удалить блок';

  @override
  String get htmlDeleteRow => 'Удалить строку';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Текстовый блок $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Этот черновик отличается от пустого шаблона:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Изменения по сравнению с шаблоном';

  @override
  String get htmlDirectHint =>
      'Нажми на блок, чтобы изменить его текст. Заголовки можно преобразовывать в абзацы и наоборот; блоки можно перемещать, удалять и вставлять заново.';

  @override
  String get htmlDocumentTitleLabel => 'Заголовок документа';

  @override
  String get htmlDraftNotFound => 'Этот черновик не найден.';

  @override
  String get htmlDraftSaved => 'Черновик сохранён.';

  @override
  String get htmlEditListTitle => 'Изменить список';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Изменить строку $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Изменить таблицу';

  @override
  String get htmlEditTextTitle => 'Изменить текст';

  @override
  String get htmlExportAnyway => 'Экспортировать всё равно';

  @override
  String get htmlInsertBlock => 'Вставить блок';

  @override
  String get htmlKindLabel => 'Тип';

  @override
  String get htmlLegalHint =>
      'Помощь в формулировках этого приложения — не юридическая консультация. Сроки и требования к форме вытекают из договора и закона.';

  @override
  String get htmlListHint => 'По одному пункту в строке';

  @override
  String htmlLoadFailed(String error) {
    return 'Не удалось загрузить шаблон.\n$error';
  }

  @override
  String get htmlMenuExport => 'Экспортировать PDF (SAF)';

  @override
  String get htmlMenuPortfolio =>
      'Собрать пакет документов для заявления о приёме на работу';

  @override
  String get htmlMenuPreview => 'Предпросмотр PDF';

  @override
  String get htmlMenuShare => 'Поделиться PDF';

  @override
  String get htmlMenuVault => 'Сохранить PDF в хранилище';

  @override
  String get htmlModeDesign => 'Дизайн и ч/б';

  @override
  String get htmlModeDirect => 'Напрямую';

  @override
  String get htmlModeForm => 'Форма';

  @override
  String get htmlMoveDown => 'Вниз';

  @override
  String get htmlMoveUp => 'Вверх';

  @override
  String get htmlNewHeading => 'Новый заголовок';

  @override
  String get htmlNewParagraph => 'Новый абзац';

  @override
  String get htmlNoRows => 'Строк ещё нет.';

  @override
  String get htmlNoSignatureHint =>
      'Сохранённой подписи нет — будет напечатана линия. Подписями ты управляешь в хранилище.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Этот шаблон был изменён с момента последнего сохранения этого черновика$versions. Твой черновик останется без изменений — новые или изменённые поля шаблона здесь могут быть не видны. Сохранение сбрасывает это примечание.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (черновик: версия $draftVersion, шаблон: версия $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Выбрать дату';

  @override
  String get htmlPortfolioBuildTitle =>
      'Собрать пакет документов для заявления о приёме на работу';

  @override
  String get htmlPortfolioBuilding => 'Создание …';

  @override
  String get htmlPortfolioCertificates => 'Свидетельства из хранилища';

  @override
  String get htmlPortfolioCoverLetterLabel =>
      'Сопроводительное письмо (черновик)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Титульный лист (черновик)';

  @override
  String get htmlPortfolioCreate => 'Создать пакет';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Пакет находится в хранилище ($pagesString стр.):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle =>
      'Пакет документов для заявления о приёме на работу создан';

  @override
  String get htmlPortfolioImage => 'Изображение';

  @override
  String get htmlPortfolioIntro =>
      'Порядок: титульный лист, сопроводительное письмо, это резюме, затем свидетельства. Свидетельства берутся как страницы PDF (текст сохраняется) или как страницы-изображения — другие форматы (например, DOCX) встроить нельзя, и они недоступны для выбора.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Не удалось загрузить выбор.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'В хранилище нет документов PDF или изображений.';

  @override
  String get htmlPortfolioNone => '— нет —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString страницы',
      many: '• $label — $countString страниц',
      few: '• $label — $countString страницы',
      one: '• $label — $countString страница',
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
    return 'Шаблон «$id» отсутствует.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Пакет документов для заявления о приёме на работу — $title';
  }

  @override
  String get htmlRegenerate => 'Создать заново';

  @override
  String get htmlRow => 'Строка';

  @override
  String get htmlSaveDraftTooltip => 'Сохранить черновик';

  @override
  String get htmlSignatureHint =>
      'Выбрать сохранённую подпись или напечатать линию.';

  @override
  String get htmlSignatureLineOption => 'Линия (без изображения подписи)';

  @override
  String get htmlStayHere => 'Остаться здесь';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Заголовок: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Шаблон не найден.';

  @override
  String get htmlTemplateTitle => 'Шаблон';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Шаблон «$id» больше недоступен.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Примечания к шаблону: $warnings';
  }

  @override
  String get htmlTextLabel => 'Текст';

  @override
  String get htmlUnderstood => 'Понятно';

  @override
  String get htmlVaultSavedText =>
      'PDF теперь находится в хранилище и может там дальше обрабатываться инструментами PDF (объединять, подписывать, управлять страницами, зачернять).';

  @override
  String get htmlVaultSavedTitle => 'Сохранено в хранилище';

  @override
  String get htmlViewInVault => 'Посмотреть в хранилище';

  @override
  String get imageApplyCrop => 'Применить обрезку';

  @override
  String get imageClearStrokes => 'Очистить штрихи';

  @override
  String get imageCrop => 'Обрезать';

  @override
  String get imageDoneSave => 'Готово — сохранить';

  @override
  String get imageDragHint => 'Выдели область пальцем или мышью.';

  @override
  String get imageDraw => 'Рисовать';

  @override
  String get imageDrawHint =>
      'Рисуй пальцем или мышью на изображении (красным).';

  @override
  String get imageEditTitle => 'Изменить изображение';

  @override
  String get imageLoadFailed => 'Не удалось загрузить изображение';

  @override
  String get imageNoChanges => 'Нет изменений.';

  @override
  String get imageReplace => 'Заменить';

  @override
  String get imageReplaced => 'Изображение заменено.';

  @override
  String get imageRotate => 'Повернуть';

  @override
  String get imageSaveAsNew => 'Сохранить как новый файл';

  @override
  String get imageSaveBody =>
      '«Сохранить как новый файл» создаёт новый документ в хранилище, а оригинал остаётся без изменений. «Заменить» безвозвратно перезаписывает оригинал.';

  @override
  String get imageSaveTitle => 'Сохранить изменённое изображение';

  @override
  String get imageSavedAsNew => 'Сохранено как новый документ.';

  @override
  String get imageSaving => 'Сохранение …';

  @override
  String get imageStrokeLabel => 'Штрих:';

  @override
  String get imageStrokeMedium => 'Средний';

  @override
  String get imageStrokeThick => 'Толстый';

  @override
  String get imageStrokeThin => 'Тонкий';

  @override
  String imageTitleEdited(String title) {
    return '$title (изменено)';
  }

  @override
  String get inventoryCsvExported => 'CSV экспортирован.';

  @override
  String get inventoryCsvTooltip => 'Экспортировать как CSV';

  @override
  String get inventoryExportCancelled => 'Экспорт отменён.';

  @override
  String get inventoryHtmlTooltip =>
      'Открыть как HTML-шаблон (инвентарь и чек-лист, ч/б печать)';

  @override
  String inventoryIntro(String title) {
    return 'Инвентарь переезда «$title» с оценочными значениями — для страхования домашнего имущества или переезда. Значения являются твоими оценками, а не оценкой стоимости.';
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
      many: '$countString предметов',
      few: '$countString предмета',
      one: '$countString предмет',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'загрузка …';

  @override
  String get inventoryNoBoxes => 'Коробок нет.';

  @override
  String get inventoryOverview => 'Обзор';

  @override
  String get inventoryPdfPreview => 'Предпросмотр PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Инвентарь и чек-лист – $title';
  }

  @override
  String get inventoryTitle => 'Страховой инвентарь';

  @override
  String get keysAdd => 'Ключ';

  @override
  String get keysAddTitle => 'Добавить ключ';

  @override
  String get keysAllHandedOver =>
      'Все ключи отмечены как переданные — ни одного не не хватает для допередачи.';

  @override
  String keysDeleteMessage(String type) {
    return 'Запись «$type» будет удалена.';
  }

  @override
  String get keysDeleteTitle => 'Удалить запись о ключе?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Допередача ключей – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Задокументировать отсутствующие (не переданные) ключи как допередачу (HTML-шаблон, PDF)';

  @override
  String get keysDeliveryTitle => 'Задокументировать допередачу';

  @override
  String get keysEmpty => 'Ключи ещё не внесены.';

  @override
  String get keysHandedOver => 'передан';

  @override
  String get keysHandedOverLabel => 'Передан';

  @override
  String get keysLabelLabel => 'Надпись';

  @override
  String get keysNoLabel => 'без надписи';

  @override
  String get keysNotHandedOver => 'не передан';

  @override
  String get keysQuantityLabel => 'Количество';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Расписка о ключах – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Предварительно заполненная расписка о переданных ключах (HTML-шаблон, PDF)';

  @override
  String get keysReceiptTitle => 'Создать расписку о ключах';

  @override
  String get keysTitle => 'Реестр ключей';

  @override
  String get keysTypeLabel => 'Тип ключа';

  @override
  String get labelsDecreaseStartTooltip => 'Уменьшить начальную позицию';

  @override
  String get labelsIncreaseStartTooltip => 'Увеличить начальную позицию';

  @override
  String get labelsLayoutCompact => 'Компактно (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Макет:';

  @override
  String get labelsLayoutLarge => 'Крупно (2 × 4)';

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
          '$countString этикетки в начале первого листа остаются свободными.',
      many: '$countString этикеток в начале первого листа остаются свободными.',
      few: '$countString этикетки в начале первого листа остаются свободными.',
      one: '$countString этикетка в начале первого листа остаётся свободной.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Остаточный лист: печать начинается с этикетки';

  @override
  String get labelsListLayoutNote =>
      'В макете списка нет фиксированных мест этикеток — начальная позиция там не применяется.';

  @override
  String get labelsNewSheetNote =>
      'Новый лист: печать начинается с первой этикетки.';

  @override
  String get labelsNoneUnprinted =>
      'Нет ненапечатанных этикеток. Выключи переключатель, чтобы напечатать все этикетки снова.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString из $totalString коробок на листе';
  }

  @override
  String get labelsOnlyUnprinted => 'Только ещё не напечатанные этикетки';

  @override
  String get labelsShareButton => 'Поделиться';

  @override
  String get labelsShareSubject => 'QR-этикетки';

  @override
  String get labelsSheetSaved => 'Лист этикеток сохранён.';

  @override
  String get labelsSheetShared => 'Лист этикеток отправлен.';

  @override
  String get labelsTitle => 'Лист QR-этикеток';

  @override
  String get landlordAddressLabel => 'Адрес квартиры *';

  @override
  String landlordDocTitle(String address) {
    return 'Подтверждение арендодателя о проживании $address';
  }

  @override
  String get landlordFillAll =>
      'Заполни все данные — тогда здесь появится предпросмотр.';

  @override
  String get landlordLandlordLabel =>
      'Лицо, предоставляющее жильё / арендодатель *';

  @override
  String get landlordMoveInDateLabel => 'Дата въезда';

  @override
  String get landlordSaveToVault => 'Сохранить в хранилище';

  @override
  String get landlordSavedToVault => 'PDF сохранён в хранилище.';

  @override
  String get landlordSaving => 'Сохранение …';

  @override
  String get landlordTenantLabel => 'Въезжающее лицо (арендатор) *';

  @override
  String get ledgerAdd => 'Запись';

  @override
  String get ledgerAmountLabel => 'Сумма';

  @override
  String get ledgerBalance => 'Сальдо';

  @override
  String get ledgerDateLabel => 'Дата';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Запись «$title» будет удалена.';
  }

  @override
  String get ledgerDeleteTitle => 'Удалить запись?';

  @override
  String get ledgerDeposit => 'Залог';

  @override
  String get ledgerEmpty =>
      'Записей нет. Фиксируй здесь залог и платежи за аренду — они появятся в акте приёма-передачи.';

  @override
  String get ledgerEntryTitle => 'Запись учёта';

  @override
  String get ledgerExpense => 'Расход';

  @override
  String get ledgerIncoming => 'Поступление';

  @override
  String get ledgerInvalidAmount => 'Введи допустимую сумму.';

  @override
  String get ledgerLocalNote =>
      'Чисто локальная кассовая книга для залога и аренды. Платежи не проводятся, IBAN не нужен.';

  @override
  String get ledgerNoteLabel => 'Заметка';

  @override
  String get ledgerRent => 'Аренда';

  @override
  String get ledgerTitleLabel => 'Обозначение *';

  @override
  String get legalBackupText =>
      'Резервные копии зашифрованы алгоритмом AES-256-GCM; ключ выводится из твоего пароля с помощью PBKDF2 (210 000 итераций). Восстановления пароля не существует: потерян пароль = потеряна резервная копия.';

  @override
  String get legalBackupTitle => 'Резервная копия и пароль';

  @override
  String get legalDeadlinesText =>
      'Все сроки (например, перерегистрация в Bürgeramt, сроки уведомления о расторжении, пересылка почты) являются необязательными ориентировочными значениями. Законодательные сроки могут отличаться в зависимости от места, договора и конкретного случая — проверяй по месту и в договоре. Приложение не предоставляет юридических консультаций.';

  @override
  String get legalDeadlinesTitle => 'Сроки в чек-листе, документах и подписках';

  @override
  String get legalDepositRentText =>
      'Учёт залога и аренды — это чисто частная локальная запись. Платежи через приложение не проводятся, IBAN не требуется и платёжные сервисы не подключены.';

  @override
  String get legalDepositRentTitle => 'Залог и аренда';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nКраткая форма (на каждом PDF акта): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Акт приёма-передачи и подписи';

  @override
  String get legalHashChainText =>
      'Каждый подписанный акт содержит цепочку хэшей SHA-256. Она позволяет обнаружить последующие изменения внесённых данных (проверка возможна в приложении). Она не предотвращает изменения и не заменяет нотариальные или административные процедуры.';

  @override
  String get legalHashChainTitle => 'Цепочка хэшей';

  @override
  String get legalInventoryText =>
      'Значения, внесённые в инвентарь, являются оценками пользователя. Они не являются оценкой стоимости и не являются обещанием страховой компании.';

  @override
  String get legalInventoryTitle => 'Страховой инвентарь и оценочные значения';

  @override
  String get legalPrivacyText =>
      'UmzugTresor не собирает данные, не использует серверы, не подключает сторонние SDK и не имеет разрешений на интернет или состояние сети. Все данные остаются локально на устройстве. Экспорт происходит только тогда, когда ты сам сохраняешь или отправляешь данные через системный диалог. Полная политика конфиденциальности находится в проекте в файле docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Конфиденциальность';

  @override
  String get legalRedactionText =>
      'Зачернение работает на растровой основе: страница отрисовывается как изображение, выбранные области зачерняются попиксельно, и результатом является новый PDF без текстового слоя. Зачернённое содержимое в результат не входит. Оригинал остаётся на устройстве без изменений — перед передачей всегда проверяй результат и никогда случайно не передавай оригинал.';

  @override
  String get legalRedactionTitle => 'Зачернение в PDF';

  @override
  String get legalRemindersText =>
      'Напоминания планируются локально с неточными будильниками (около 09:00). В зависимости от производителя устройства и оптимизации батареи они могут приходить с опозданием. Для критичных сроков дополнительно ставь собственный будильник.';

  @override
  String get legalRemindersTitle => 'Напоминания';

  @override
  String get legalTitle => 'Правовая информация и примечания';

  @override
  String get metersAdd => 'Счётчик';

  @override
  String get metersAddTitle => 'Добавить показания счётчика';

  @override
  String get metersCheckTitle => 'Проверить показания счётчика';

  @override
  String get metersConfirmValue => 'Значение верно — сохранить';

  @override
  String get metersCourseEmpty =>
      'В передачах этой квартиры показаний счётчиков ещё нет.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Мин. $min · макс. $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Начальное значение';

  @override
  String get metersCourseTitle => 'Динамика счётчиков';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Итого $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Новое показание *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Новое показание ($current) НИЖЕ старого показания ($previous). Это необычно и может указывать на ошибку считывания или ввода.\n\nСохраняй только если значение действительно верно (например, замена счётчика). Подтверждённое предупреждение будет указано в акте.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Показания счётчика для $type будут удалены.';
  }

  @override
  String get metersDeleteTitle => 'Удалить показания счётчика?';

  @override
  String get metersEditTitle => 'Изменить показания счётчика';

  @override
  String get metersEmpty => 'Показания счётчиков ещё не внесены.';

  @override
  String get metersInvalidReading =>
      'Введи допустимое новое показание счётчика.';

  @override
  String get metersNoPhoto => 'Нет фото';

  @override
  String get metersNumberLabel => 'Номер счётчика';

  @override
  String metersNumberSuffix(String number) {
    return '№ $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Старое: $old · новое: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Фото';

  @override
  String get metersPhotoPresent => 'Фото есть';

  @override
  String get metersPreviousLabel => 'Старое показание (необязательно)';

  @override
  String get metersTitle => 'Показания счётчиков';

  @override
  String get metersTypeElectricity => 'Электричество';

  @override
  String get metersTypeGas => 'Газ';

  @override
  String get metersTypeHeating => 'Отопление';

  @override
  String get metersTypeLabel => 'Тип счётчика';

  @override
  String get metersTypeOther => 'Другой';

  @override
  String get metersTypeWaterCold => 'Холодная вода';

  @override
  String get metersTypeWaterWarm => 'Горячая вода';

  @override
  String get metersUnitLabel => 'Единица';

  @override
  String get metersWarningLine => '⚠ Предупреждение было подтверждено';

  @override
  String get moneyEnterAmount => 'Введи сумму';

  @override
  String get moneyInvalidAmount => 'Недопустимая сумма (например, 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Сумма не может быть отрицательной';

  @override
  String get moreAboutText =>
      'Offline-first · без аккаунта · без рекламы · без отслеживания. Все данные остаются на этом устройстве; интернет приложение использует только для проверки обновлений.';

  @override
  String get moreBackupSubtitle =>
      'Создать или восстановить зашифрованную резервную копию .utvault';

  @override
  String get moreLegalSubtitle =>
      'Отказ от ответственности, сроки, конфиденциальность';

  @override
  String get moreSearchSubtitle => 'Поиск по всем модулям (локально, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Оформление, напоминания, импорт фото';

  @override
  String get moreStorageSubtitle =>
      'Посмотреть расход памяти и проверку файлов';

  @override
  String get moreTemplatesSubtitle =>
      'Резюме, заявления о расторжении, счёт и другое — выбрать дизайн, заполнить, сохранить как PDF';

  @override
  String get moreTemplatesTitle => 'Шаблоны и резюме';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nСумма: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Изменить';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Случай «$title» будет окончательно удалён вместе с его записями фото.';
  }

  @override
  String get moveCaseDeleteTitle => 'Удалить случай?';

  @override
  String get moveCaseDeleteTooltip => 'Удалить случай';

  @override
  String get moveCaseFallbackTitle => 'Случай';

  @override
  String get moveCaseLinkReceiptHint =>
      'Необязательно: связать счёт/чек о покупке';

  @override
  String get moveCaseNoLink => 'Нет связи';

  @override
  String get moveCaseNoReceiptLinked => 'Чек не связан';

  @override
  String get moveCaseNotFound => 'Случай не найден.';

  @override
  String get moveCasePhotoImportFailed => 'Не удалось импортировать фото';

  @override
  String get moveCasePhotoRemoveTooltip => 'Убрать фото';

  @override
  String get moveCasePhotosLoadFailed => 'Не удалось загрузить фото';

  @override
  String get moveCasePickReceiptTitle => 'Выбрать чек';

  @override
  String get moveCaseSectionPhotos => 'Фото';

  @override
  String get moveCaseSectionReceipt => 'Чек о покупке из хранилища';

  @override
  String get moveCaseStatusClosed => 'закрыт';

  @override
  String get moveCaseStatusInProgress => 'в обработке';

  @override
  String get moveCaseStatusOpen => 'открыт';

  @override
  String get moveCaseStatusResolved => 'выполнен';

  @override
  String get moveCaseTypeDamage => 'Повреждение';

  @override
  String get moveCaseTypeReturn => 'Возврат';

  @override
  String get moveCaseVaultError => 'Не удалось загрузить хранилище.';

  @override
  String get moveCaseVaultLoading => 'Загрузка хранилища …';

  @override
  String get moveCasesAddLabel => 'Случай';

  @override
  String get moveCasesCreate => 'Создать';

  @override
  String get moveCasesCreateTitle => 'Создать случай';

  @override
  String get moveCasesEmpty =>
      'Случаев ещё нет. Фиксируй здесь возвраты и повреждения — с фото и чеком о покупке из хранилища.';

  @override
  String get moveCasesFieldAmount => 'Сумма (необязательно)';

  @override
  String get moveCasesFieldDescription => 'Описание';

  @override
  String get moveCasesFieldTitle => 'Заголовок *';

  @override
  String get moveCasesTitle => 'Возвраты и повреждения';

  @override
  String get moveDetailBoxesSubtitle =>
      'Создавать коробки, вносить предметы, вести статус';

  @override
  String get moveDetailBoxesTitle => 'Коробки';

  @override
  String get moveDetailCasesSubtitle =>
      'Случаи с фото, статусом и чеком о покупке из хранилища';

  @override
  String get moveDetailChecklistSubtitle =>
      'Немецкий чек-лист переезда со сроками к дню переезда';

  @override
  String get moveDetailCostsSubtitle =>
      'Расходы на переезд с полосой прогресса бюджета и чеками';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Переезд «$title» будет окончательно удалён со всеми коробками, предметами, пунктами чек-листа и расходами.';
  }

  @override
  String get moveDetailDeleteTitle => 'Удалить переезд?';

  @override
  String get moveDetailFindSubtitle =>
      'Искать предмет — место, комната назначения и статус с первого взгляда';

  @override
  String get moveDetailFindTitle => 'Где …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Откуда: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Экспортировать инвентарь с оценочными значениями как PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Лист A4 с метками обрезки как PDF';

  @override
  String get moveDetailMovingDayOpen => 'День переезда открыт';

  @override
  String get moveDetailScanSubtitle =>
      'Сканировать этикетку — коробка откроется сразу (офлайн)';

  @override
  String get moveDetailTitle => 'Переезд';

  @override
  String moveFindBoxStatus(String status) {
    return ' · коробка $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nРазборка: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · ширина двери $widthString см';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Введи запрос — поиск ведётся по коробкам, предметам и их заметкам (также ширина двери, лестничная клетка и разборка). Всё офлайн.';

  @override
  String get moveFindFieldLabel => 'Искать предмет, комнату или заметку';

  @override
  String get moveFindHintExample => 'например, дрель, кухня, лестничная клетка';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Место: ';

  @override
  String get moveFindNoRoom => 'нет комнаты назначения';

  @override
  String moveFindNotFound(String query) {
    return 'Ничего не найдено по запросу «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Комната назначения $room';
  }

  @override
  String get moveFindSearchFailed => 'Не удалось выполнить поиск.';

  @override
  String moveFindStairs(String note) {
    return '\nЛестничная клетка/доступ: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Статус: $status';
  }

  @override
  String get moveFindTitle => 'Где …?';

  @override
  String get moveFormBudgetLabel => 'Бюджет (необязательно)';

  @override
  String get moveFormChecklistNote =>
      'При создании немецкий чек-лист переезда с относительными сроками к дню переезда создаётся автоматически.';

  @override
  String get moveFormEditTitle => 'Изменить переезд';

  @override
  String get moveFormInvalidAmount => 'Недопустимая сумма';

  @override
  String get moveFormMovingDayLabel => 'День переезда';

  @override
  String get moveFormMovingDayUnset =>
      'Ещё не установлен (он нужен срокам чек-листа)';

  @override
  String get moveFormNewAddress => 'Новый адрес';

  @override
  String get moveFormNewTitle => 'Новый переезд';

  @override
  String get moveFormOldAddress => 'Старый адрес';

  @override
  String get moveFormSaving => 'Сохранение …';

  @override
  String get moveFormTitleLabel => 'Заголовок *';

  @override
  String get moveFormTitleRequired => 'Введи заголовок';

  @override
  String get moveListAddLabel => 'Переезд';

  @override
  String get moveListEmpty =>
      'Переездов ещё нет.\nСоздай переезд — немецкий чек-лист переезда будет создан автоматически со сроками.';

  @override
  String get moveListTitle => 'Переезды';

  @override
  String moveListToAddress(String address) {
    return 'Куда: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'День переезда: $date';
  }

  @override
  String get moveMovingDayOpen => 'День переезда ещё открыт';

  @override
  String get moveNotFound => 'Переезд не найден.';

  @override
  String get moveSectionStatus => 'Статус';

  @override
  String get moveStatusActive => 'Активен';

  @override
  String get moveStatusArchived => 'В архиве';

  @override
  String get moveStatusDone => 'Завершён';

  @override
  String get moveStatusPlanning => 'В планировании';

  @override
  String get navHandover => 'Передача';

  @override
  String get navMore => 'Ещё';

  @override
  String get navMove => 'Переезд';

  @override
  String get navStart => 'Главная';

  @override
  String get navVault => 'Хранилище';

  @override
  String get notifyChannelDescription =>
      'Напоминания о сроках расторжения и окончания (локально, без сервера).';

  @override
  String get notifyChannelName => 'Напоминания о сроках';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Срок: $title';
  }

  @override
  String get notifyDepositBody =>
      'Наступил установленный тобой срок возврата залога — проверь состояние.';

  @override
  String get notifyDepositTitle => 'Залог: срок возврата наступил';

  @override
  String get notifyExpiryBody =>
      'Договор/документ скоро истекает — проверь сейчас.';

  @override
  String get notifyGuaranteeBody =>
      'Внесённое тобой окончание гарантийного срока приближается — собственная запись, не юридическая консультация.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Гарантия (собственная запись) заканчивается: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Последний день расторжения приближается — проверь сейчас.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Расторгнуть не позднее: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Наступил установленный тобой срок расчёта дополнительных расходов — проверь состояние.';

  @override
  String get notifyUtilitiesTitle => 'Расчёт дополнительных расходов: срок';

  @override
  String get notifyWarrantyBody =>
      'Внесённая гарантия скоро заканчивается — проверь сейчас.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Гарантия истекает: $title';
  }

  @override
  String get offlineNote =>
      'Всё остаётся на твоём устройстве — интернет только для проверки обновлений, без аккаунта и рекламы.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString дня',
      many: '$valueString дней',
      few: '$valueString дня',
      one: '$valueString день',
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
      other: '$valueString месяца',
      many: '$valueString месяцев',
      few: '$valueString месяца',
      one: '$valueString месяц',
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
      other: '$valueString недели',
      many: '$valueString недель',
      few: '$valueString недели',
      one: '$valueString неделя',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor не нужен аккаунт и облако. Все функции работают на этом устройстве, и все данные остаются здесь. Интернет приложение использует только для проверки обновлений — небольшой файл версии, при этом данные не покидают твоё устройство.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Акты приёма-передачи с цепочкой хэшей и подписями, коробки с QR-этикетками и сканером, чек-лист со сроками — плюс хранилище для документов, подписок и карточка экстренной помощи.';

  @override
  String get onboardingPage2Title => 'Передача, переезд, хранилище';

  @override
  String get onboardingPage3Text =>
      'Поскольку ничего не хранится в облаке, ты сам защищаешь свои данные: как зашифрованный файл .utvault с твоим паролем. Потерян пароль = потеряна резервная копия. Регулярно создавай резервную копию в разделе «Ещё → Резервная копия».';

  @override
  String get onboardingPage3Title => 'Резервная копия — твоя задача';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingWelcome => 'Добро пожаловать';

  @override
  String get pdfApply => 'Применить';

  @override
  String get pdfBackgroundLabel => 'Фон:';

  @override
  String get pdfBold => 'Жирный';

  @override
  String get pdfColorBlack => 'Чёрный';

  @override
  String get pdfColorBlue => 'Синий';

  @override
  String get pdfColorChoose => 'Выбрать цвет';

  @override
  String get pdfColorFieldLabel => 'Цвет';

  @override
  String get pdfColorGreen => 'Зелёный';

  @override
  String get pdfColorGrey => 'Серый';

  @override
  String get pdfColorLabel => 'Цвет:';

  @override
  String get pdfColorPicker => 'Выбор цвета';

  @override
  String get pdfColorRed => 'Красный';

  @override
  String get pdfColorSampled => 'Цвет взят со страницы.';

  @override
  String get pdfColorWhite => 'Белый';

  @override
  String get pdfColorYellow => 'Жёлтый';

  @override
  String get pdfContinueToPlacement => 'Далее к размещению';

  @override
  String get pdfCoverApplied =>
      'Область закрыта (новый рабочий файл). Теперь сюда можно поместить текст или изображение либо экспортировать результат.';

  @override
  String get pdfCoverArea => 'Закрыть область';

  @override
  String get pdfCoverFailed => 'Не удалось закрыть';

  @override
  String get pdfCoverImageHere => 'Поместить изображение сюда';

  @override
  String get pdfCoverInfoBody =>
      'Прямоугольник будет закрашен цветом. Содержимое под ним останется в файле и будет доступно для копирования — для окончательного удаления используй «По-настоящему зачернить».';

  @override
  String get pdfCoverInfoTitle => 'Только визуально закрыть';

  @override
  String get pdfCoverPhotoHint =>
      'Примечание: на фото или узорах закрытие может быть заметно. Для таких мест «Зачернение» — более чистый выбор.';

  @override
  String get pdfCoverPlaceTextTitle => 'Поместить текст в это место';

  @override
  String get pdfCoverTextHere => 'Поместить текст сюда';

  @override
  String get pdfDragAreaHint => 'Выдели область пальцем или мышью:';

  @override
  String get pdfDuplicate => 'Дублировать';

  @override
  String get pdfEditAddTextBlock => 'Добавить текстовый блок';

  @override
  String get pdfEditAllHidden => 'Все элементы скрыты.';

  @override
  String get pdfEditApplyElements => 'Записать элементы на страницу';

  @override
  String get pdfEditApplyFailed => 'Применение не удалось';

  @override
  String get pdfEditElementsHeading => 'Элементы (порядок рисования):';

  @override
  String get pdfEditElementsMode => 'Элементы';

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
      other: 'Записано $countString элемента',
      many: 'Записано $countString элементов',
      few: 'Записано $countString элемента',
      one: 'Записан $countString элемент',
    );
    return '$_temp0 на страницу $pageString (новый файл).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Шрифт будет воспроизведён максимально похоже. Оригинальный шрифт содержится в файле лишь частично и не может быть использован точно.';

  @override
  String get pdfEditInfoBody =>
      '«Изменить строку»: нажми на строку текста и замени её визуально — исходный текст останется в файле и по-прежнему может быть найден и скопирован; окончательное удаление возможно только через «Зачернение». «Элементы»: помещать на страницу новый текст, изображения и подписи. Подпись вставляется как изображение — не цифровая (криптографическая) подпись.';

  @override
  String get pdfEditInfoTitle => 'Два способа на одной странице';

  @override
  String get pdfEditLineMode => 'Изменить строку';

  @override
  String get pdfEditLineReplaced =>
      'Строка заменена (новый файл). Исходный текст останется в файле и доступен для копирования.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обнаружено $countString строки текста — нажми на строку.',
      many: 'Обнаружено $countString строк текста — нажми на строку.',
      few: 'Обнаружено $countString строки текста — нажми на строку.',
      one: 'Обнаружена $countString строка текста — нажми на строку.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Более длинный заменяющий текст не переносится автоматически, как в Word. После замены проверь, что всё помещается на страницу.';

  @override
  String get pdfEditNewLineText => 'Новый текст строки';

  @override
  String get pdfEditNoLineHere => 'В этом месте нет строки текста.';

  @override
  String get pdfEditNoTextLayer =>
      'У этой страницы нет текстового слоя (скан) — редактирование строк невозможно, а элементы возможны.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Оригинал: $fontName → нарисован заново как $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Не удалось загрузить страницу';

  @override
  String get pdfEditReplaceAction => 'Заменить';

  @override
  String get pdfEditReplaceLineTitle => 'Заменить строку (визуально)';

  @override
  String get pdfEditShowLines => 'Показать обнаруженные строки';

  @override
  String get pdfEditTitle => 'Изменить страницу';

  @override
  String get pdfEditToggleVisibility => 'Показать/скрыть';

  @override
  String get pdfEditUnknownFont => 'неизвестный шрифт';

  @override
  String get pdfEnterText => 'Введи текст.';

  @override
  String get pdfExportCancelled => 'Экспорт отменён.';

  @override
  String get pdfExportCancelledShort => 'Отменено.';

  @override
  String get pdfExportCurrent => 'Экспортировать текущее состояние';

  @override
  String get pdfExportCurrentSaved => 'Текущее состояние сохранено.';

  @override
  String get pdfExportCurrentShared => 'Текущее состояние отправлено.';

  @override
  String get pdfExportFileSaved => 'Файл сохранён.';

  @override
  String get pdfExportFileShared => 'Файл отправлен.';

  @override
  String get pdfExportNewPdfSaved => 'Новый PDF сохранён.';

  @override
  String get pdfExportNewPdfShared => 'Новый PDF отправлен.';

  @override
  String get pdfExportPdfSaved => 'PDF сохранён.';

  @override
  String get pdfExportPdfShared => 'PDF отправлен.';

  @override
  String get pdfExportRedactedSaved => 'Зачернённый PDF сохранён.';

  @override
  String get pdfExportRedactedShared => 'Зачернённый PDF отправлен.';

  @override
  String get pdfExportResult => 'Экспортировать результат';

  @override
  String get pdfExportResultInAppFolder =>
      'Результат находится в папке приложения (экспорт отменён).';

  @override
  String get pdfExportStampedSaved => 'PDF со штампом сохранён.';

  @override
  String get pdfExportStampedShared => 'PDF со штампом отправлен.';

  @override
  String get pdfEyedropper => 'Пипетка';

  @override
  String get pdfImage => 'Изображение';

  @override
  String get pdfItalic => 'Курсив';

  @override
  String get pdfLine => 'Линия';

  @override
  String get pdfLoadFailed => 'Не удалось прочитать PDF';

  @override
  String get pdfLock => 'Заблокировать';

  @override
  String get pdfMoveDown => 'Вниз';

  @override
  String get pdfMoveUp => 'Вверх';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · страница $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Аннотации';

  @override
  String get pdfObjectsEmptyBody =>
      'Этот PDF не содержит аннотаций и полей форм.';

  @override
  String get pdfObjectsEmptyTitle => 'Объектов нет';

  @override
  String get pdfObjectsFormFields => 'Поля форм';

  @override
  String get pdfObjectsInfoBody =>
      'Удалённые объекты в результате действительно исчезнут (не закрашивание). Поля форм не появляются дополнительно как аннотации — их виджет-аннотация удаляется вместе с полем.';

  @override
  String get pdfObjectsInfoTitle => 'Аннотации и поля форм';

  @override
  String get pdfObjectsLoadFailed => 'Не удалось прочитать объекты';

  @override
  String get pdfObjectsRemoveConfirm => 'Удалить';

  @override
  String get pdfObjectsRemoveFailed => 'Удаление не удалось';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString объекта будут удалены из новой рабочей копии. Оригинал останется без изменений.',
      many:
          '$countString объектов будут удалены из новой рабочей копии. Оригинал останется без изменений.',
      few:
          '$countString объекта будут удалены из новой рабочей копии. Оригинал останется без изменений.',
      one:
          '$countString объект будет удалён из новой рабочей копии. Оригинал останется без изменений.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Удалить выбранное ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Удалить объекты?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Удалено $countString объекта (новый рабочий файл). Экспортируй результат, если всё подходит.',
      many:
          'Удалено $countString объектов (новый рабочий файл). Экспортируй результат, если всё подходит.',
      few:
          'Удалено $countString объекта (новый рабочий файл). Экспортируй результат, если всё подходит.',
      one:
          'Удалён $countString объект (новый рабочий файл). Экспортируй результат, если всё подходит.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Удалить объекты';

  @override
  String get pdfObjectsUnnamed => '(без названия)';

  @override
  String get pdfPageColon => 'Страница:';

  @override
  String get pdfPageLoadFailed => 'Не удалось отрисовать страницу';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Страница $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Применить порядок';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString страницы будут удалены из рабочей копии (оригинал останется без изменений).',
      many:
          '$countString страниц будут удалены из рабочей копии (оригинал останется без изменений).',
      few:
          '$countString страницы будут удалены из рабочей копии (оригинал останется без изменений).',
      one:
          '$countString страница будет удалена из рабочей копии (оригинал останется без изменений).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Удалить выбранное';

  @override
  String get pdfPagesDeleteTitle => 'Удалить страницы?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $countString страницы.',
      many: 'Удалено $countString страниц.',
      few: 'Удалено $countString страницы.',
      one: 'Удалена $countString страница.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Удаление, сортировка, поворот и разделение страниц работают структурно — текст страниц остаётся текстом. Изменить существующий текст нельзя. Оригинал остаётся без изменений; в конце экспортируй результат.';

  @override
  String get pdfPagesInfoTitle => 'Текст сохраняется';

  @override
  String get pdfPagesOrderApplied => 'Новый порядок применён.';

  @override
  String get pdfPagesRotateFirst => 'Повернуть (первое выбранное)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Страница $pageString повёрнута на 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $countString страницы.',
      many: 'Выбрано $countString страниц.',
      few: 'Выбрано $countString страницы.',
      one: 'Выбрана $countString страница.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Разделить по выбранному';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Диапазон страниц $startString–$endString сохранён как отдельный файл.';
  }

  @override
  String get pdfPagesSplitShared => 'Диапазон отправлен.';

  @override
  String get pdfPagesTapToSelect => 'Нажимай на страницы для выбора.';

  @override
  String get pdfPagesTitle => 'Управление страницами';

  @override
  String get pdfPick => 'Выбрать PDF';

  @override
  String pdfPickOther(String name) {
    return 'Выбрать другой PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Поместить изображение';

  @override
  String get pdfPlaceTextTitle => 'Поместить текст';

  @override
  String get pdfPlacementApply => 'Разместить и экспортировать как новый PDF';

  @override
  String get pdfPlacementFailed => 'Размещение не удалось';

  @override
  String get pdfPlacementHint =>
      'Перетаскивай элемент пальцем, масштабируй за угловую ручку внизу справа. Оригинал остаётся без изменений — результат является новым файлом.';

  @override
  String get pdfPlacementUnknownElement => 'Неизвестный элемент.';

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

    return 'Позиция: $xString × $yString pt · ширина: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Закрыть прямоугольник цветом, затем поместить текст/изображение';

  @override
  String get pdfProCreatePdf => 'Создать PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Компоновать пустые страницы (текст, изображение, формы) и сохранять в хранилище';

  @override
  String get pdfProCurrentDate => 'Текущая дата';

  @override
  String get pdfProEnterStampText => 'Сначала введи текст штампа.';

  @override
  String get pdfProFavorites => 'Избранное';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Не удалось загрузить избранные штампы';

  @override
  String get pdfProInfoBody =>
      'PDF Pro работает структурно: существующий текст сохраняется и доступен для копирования. Честная граница: существующий текст можно заменить только визуально (закрыть и написать заново) — при этом исходный текст останется в файле; окончательное удаление возможно только через растровое зачернение. Оригинал всегда остаётся без изменений.';

  @override
  String get pdfProInfoTitle => 'Настоящее редактирование с текстовым слоем';

  @override
  String get pdfProManagePagesSubtitle =>
      'Удалять, пересортировывать, поворачивать, разделять — с предпросмотром';

  @override
  String get pdfProManageSignatures => 'Управлять сохранёнными подписями';

  @override
  String get pdfProManageSignaturesSubtitle => 'Создавать, смотреть, удалять';

  @override
  String get pdfProObjectsSubtitle =>
      'Показывать списком и удалять аннотации и поля форм';

  @override
  String get pdfProPageEditor => 'Изменить страницу (редактор)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Нажать на строку и заменить — или поместить на страницу текст, изображения и подписи';

  @override
  String get pdfProPageNumbers => 'Номера страниц («Страница X из Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString страницы',
      many: '$countString страниц',
      few: '$countString страницы',
      one: '$countString страница',
    );
    return 'Выбрать другой PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Фото или изображение из файла';

  @override
  String get pdfProPlaceSignature => 'Поместить сохранённую подпись';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Вставить повторно используемую подпись';

  @override
  String get pdfProPlaceStamp => 'Поместить штамп';

  @override
  String get pdfProPlaceStampSubtitle => 'Текст в рамке, красный или серый';

  @override
  String get pdfProPlaceTextSubtitle => 'Свободный текст с размером и цветом';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Искать текст, закрывать и писать заново — исходный текст останется в файле';

  @override
  String get pdfProSaveFavorite => 'Сохранить как избранное';

  @override
  String get pdfProStampAction => 'Поставить штамп';

  @override
  String get pdfProStampAllTitle => 'Поставить штамп на все страницы';

  @override
  String get pdfProStampPages => 'Штамповать номера страниц / дату';

  @override
  String get pdfProStampPagesSubtitle => 'На все страницы, внизу по центру';

  @override
  String get pdfRectangle => 'Прямоугольник';

  @override
  String get pdfReplaceAnyway => 'Заменить всё равно';

  @override
  String get pdfReplaceApplyExport => 'Заменить и экспортировать как новый PDF';

  @override
  String get pdfReplaceBgSampled => 'Цвет фона взят со страницы.';

  @override
  String get pdfReplaceCaseSensitive => 'Учитывать регистр';

  @override
  String get pdfReplaceEnterQuery => 'Введи текст для поиска.';

  @override
  String get pdfReplaceEnterReplacement => 'Введи заменяющий текст.';

  @override
  String get pdfReplaceFailed => 'Замена не удалась';

  @override
  String get pdfReplaceFontNote =>
      'Шрифт будет воспроизведён максимально похоже. Оригинальный шрифт содержится в файле лишь частично и не может быть использован точно. Более длинный заменяющий текст не переносится автоматически, как в Word, — после замены проверь, что всё помещается на страницу.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Размер шрифта должен быть больше 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Найдено совпадений: $countString. Нажми на отмеченное совпадение, чтобы заменить его.',
      many:
          'Найдено совпадений: $countString. Нажми на отмеченное совпадение, чтобы заменить его.',
      few:
          'Найдено совпадений: $countString. Нажми на отмеченное совпадение, чтобы заменить его.',
      one:
          'Найдено совпадений: $countString. Нажми на отмеченное совпадение, чтобы заменить его.',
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
      other: '$countString совпадения на этой странице',
      many: '$countString совпадений на этой странице',
      few: '$countString совпадения на этой странице',
      one: '$countString совпадение на этой странице',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Новый текст будет написан поверх закрытого места. Исходный текст останется в файле и по-прежнему может быть найден и скопирован. Чтобы окончательно удалить текст, используй «Зачернение».';

  @override
  String get pdfReplaceInfoTitle => 'Визуальная замена';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Нет совпадений по запросу «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Нет совпадений по запросу «$query». Примечание: страницы $pages не имеют текстового слоя (скан) — там поиск невозможен.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Страницы $pages не имеют текстового слоя (скан) и не были просмотрены поиском.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nИз-за этого замена останется заметной в документе. Заменить всё равно?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Замена может быть заметна';

  @override
  String get pdfReplaceReplacementLabel => 'Заменяющий текст';

  @override
  String get pdfReplaceSearchLabel => 'Текст для поиска';

  @override
  String get pdfReplaceSelectHitFirst => 'Сначала выбери совпадение.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Выбрано: «$text» (страница $pageString';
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
  String get pdfReplaceTitle => 'Заменить текст (визуально)';

  @override
  String get pdfSaveSafTooltip => 'Сохранить PDF (SAF)';

  @override
  String get pdfSaved => 'PDF сохранён.';

  @override
  String get pdfSearchButton => 'Искать';

  @override
  String get pdfSearchFailed => 'Поиск не удался';

  @override
  String pdfSelectedElement(String label) {
    return 'Выбрано: $label';
  }

  @override
  String get pdfShareTooltip => 'Поделиться PDF';

  @override
  String get pdfShared => 'PDF отправлен.';

  @override
  String get pdfSignature => 'Подпись';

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
  String get pdfTapPageHint => 'Нажми на страницу …';

  @override
  String get pdfText => 'Текст';

  @override
  String get pdfTextColorLabel => 'Цвет текста:';

  @override
  String get pdfToolsCompress => 'Сжать PDF';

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

    return 'Результат ($resultBytesString байт) не меньше оригинала ($originalBytesString байт). Ничего не было экспортировано — оригинал остаётся лучшим файлом.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Перекодировать страницы как изображения — честно, со сравнением размеров';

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

    return 'Сжато: $originalBytesString → $resultBytesString байт.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Встроить подпись';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Свободно поместить на страницу сохранённую или новую подпись (не квалифицированная подпись)';

  @override
  String get pdfToolsHowBody =>
      'Страницы обрабатываются на устройстве как изображения. Результат — новый PDF без текстового слоя (страницы не доступны для поиска) и без метаданных оригинала. Оригинал всегда остаётся без изменений.';

  @override
  String get pdfToolsHowTitle => 'Как работают инструменты';

  @override
  String get pdfToolsMerge => 'Объединить PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Несколько PDF в выбранном порядке в один PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Объединено: $countString PDF → создан новый файл.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Помещать текст, штампы и изображения, управлять страницами — текстовый слой сохраняется';

  @override
  String get pdfToolsProcessing => 'Обработка — большие PDF требуют времени.';

  @override
  String get pdfToolsRedact => 'По-настоящему зачернить (редактирование)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Области удаляются как пиксели — не просто закрашиваются';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Нарисовать подписи один раз и использовать как угодно часто';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Выбери не менее 2 PDF.';

  @override
  String get pdfToolsTitle => 'Инструменты PDF';

  @override
  String get pdfUnlock => 'Разблокировать';

  @override
  String get redactApply => 'Применить';

  @override
  String get redactApplyExport => 'Зачернить и экспортировать как новый PDF';

  @override
  String get redactConfirmLabel => 'Зачернить';

  @override
  String get redactConfirmMessage =>
      'Отмеченные области будут навсегда зачернены как пиксели на растровой копии страницы. Результат — новый PDF без текстового слоя; оригинал остаётся без изменений. Проверь результат перед передачей.';

  @override
  String get redactConfirmTitle => 'Действительно зачернить?';

  @override
  String get redactDeleteProfileTooltip => 'Удалить профиль';

  @override
  String get redactDragHint => 'Выделяй области пальцем или мышью:';

  @override
  String get redactFailed => 'Зачернение не удалось';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString области',
      many: '$countString областей',
      few: '$countString области',
      one: '$countString область',
    );
    return 'Текущие области на этой странице будут заменены областями профиля: $_temp0. Профили не зависят от страницы (относительные координаты): на страницах другого формата области располагаются относительно одинаково, но могут закрывать другое содержимое — проверь отметки перед зачернением.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Применить профиль «$name»?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Профиль «$name» повреждён';
  }

  @override
  String get redactProfileDeleteFailed => 'Не удалось удалить профиль';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Действительно удалить профиль «$name»?';
  }

  @override
  String get redactProfileDeleteTitle => 'Удалить профиль?';

  @override
  String redactProfileEmpty(String name) {
    return 'В профиле «$name» нет областей.';
  }

  @override
  String get redactProfileNameLabel =>
      'Название профиля (например, копия удостоверения)';

  @override
  String get redactProfileSaveFailed => 'Не удалось сохранить профиль';

  @override
  String get redactProfileSaveTitle => 'Сохранить профиль';

  @override
  String redactProfileSaved(String name) {
    return 'Профиль «$name» сохранён.';
  }

  @override
  String get redactProfilesLoadFailed => 'Не удалось загрузить профили';

  @override
  String get redactProfilesNote =>
      'Профили не зависят от страницы (относительные координаты). Применение заменяет области текущей выбранной страницы — всегда только после подтверждения.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString области',
      many: '$countString областей',
      few: '$countString области',
      one: '$countString область',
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

    return 'Обозначение области $indexString';
  }

  @override
  String get redactRemoveRegion => 'Убрать область';

  @override
  String get redactSaveRegionsAsProfile => 'Сохранить области как профиль';

  @override
  String get redactSavedProfiles => 'Сохранённые профили';

  @override
  String get redactTitle => 'По-настоящему зачернить';

  @override
  String get redactVerifyButton => 'Проверить зачернение (проверочный тест)';

  @override
  String get redactVerifyCoveredTitle => 'Термины, закрытые в оригинале:';

  @override
  String get redactVerifyFailed => 'Проверочный тест не удался';

  @override
  String get redactVerifyImportant =>
      'Важно: тест проверяет текстовый слой. То, что осталось бы читаемым на самом изображении, он увидеть не может — сравни список терминов выше с изображением результата перед передачей.';

  @override
  String get redactVerifyNoText =>
      'Под зачернёнными областями не было читаемого текста (например, скан без текстового слоя) — текстовый тест не смог проверить термины. Проверь изображение результата сам.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Закрыто только частично — проверь на изображении результата: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Все закрытые термины в результате больше не находятся.';

  @override
  String get redactVerifyRasterNote =>
      'Результат — растровое изображение без текстового слоя — термины там не доступны для поиска или копирования.';

  @override
  String get redactVerifyTitle => 'Проверочный тест зачернения';

  @override
  String redactVerifyWarning(String terms) {
    return 'Предупреждение: эти термины всё ещё найдены в результате: $terms';
  }

  @override
  String get redactWhyBody =>
      'Простое закрашивание оставляет текст в PDF — он остаётся доступным для копирования. Здесь страница отрисовывается как изображение, и области заменяются как пиксели. Цена: результат — PDF-изображение без текстового слоя и без поиска. Оригинал всегда остаётся без изменений.';

  @override
  String get redactWhyTitle => 'Зачем растровое зачернение?';

  @override
  String get reminderAddButton => 'Добавить напоминание';

  @override
  String get reminderAnchorContractEnd => 'Окончание договора';

  @override
  String get reminderAnchorFieldLabel => 'Точка привязки';

  @override
  String get reminderAnchorNoticeDay => 'День расторжения';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset до события «$anchor» → дата привязки отсутствует';
  }

  @override
  String reminderChipText(String date, String offset) {
    return 'за $offset → напоминание: $date';
  }

  @override
  String get reminderValueFieldLabel => 'Значение';

  @override
  String get reminderWholeNumberError => 'Введи целое число от 1.';

  @override
  String get roomsAdd => 'Комната';

  @override
  String get roomsAddDefect => 'Добавить недостаток';

  @override
  String get roomsAddTitle => 'Добавить комнату';

  @override
  String get roomsConditionDefect => 'Недостатки';

  @override
  String get roomsConditionHeader => 'Состояние';

  @override
  String roomsConditionLine(String condition) {
    return 'Состояние: $condition';
  }

  @override
  String get roomsConditionOk => 'в порядке';

  @override
  String get roomsConditionOpen => 'открыто';

  @override
  String get roomsConditionUninspected => 'не проверено';

  @override
  String get roomsDefectCostHelper =>
      'Для расчёта залога при выезде; пусто = не оценено.';

  @override
  String get roomsDefectCostInvalid => 'Недопустимая сумма (например, 120,50)';

  @override
  String get roomsDefectCostLabel => 'Расходы на ремонт (необязательно)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Недостаток «$title» будет удалён со всеми фото.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Удалить недостаток?';

  @override
  String get roomsDefectDeleteTooltip => 'Удалить недостаток';

  @override
  String get roomsDefectDescLabel => 'Описание';

  @override
  String get roomsDefectEditTitle => 'Изменить недостаток';

  @override
  String get roomsDefectTitleLabel => 'Обозначение *';

  @override
  String get roomsDefectsHeader => 'Недостатки';

  @override
  String get roomsDeleteRoom => 'Удалить комнату';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Комната «$name» будет удалена со всеми недостатками и фото.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Удалить комнату?';

  @override
  String get roomsEmpty => 'Комнат нет.';

  @override
  String get roomsNameLabel => 'Название комнаты';

  @override
  String get roomsNoDefects => 'В этой комнате недостатков нет.';

  @override
  String get roomsNotFound => 'Комната не найдена.';

  @override
  String get roomsPhotoImportFailed => 'Не удалось импортировать фото';

  @override
  String get roomsPhotosLoadFailed => 'Не удалось загрузить фото';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Расходы на ремонт: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Расходы на ремонт: не оценены';

  @override
  String get roomsRoom => 'Комната';

  @override
  String get roomsTitle => 'Комнаты и недостатки';

  @override
  String get save => 'Сохранить';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Эта коробка не найдена (коробка $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Чужой QR-код (не будет выполнен):\n$code';
  }

  @override
  String get scanHint =>
      'Держи этикетку коробки в рамке — коробка откроется сразу. Работает полностью офлайн.';

  @override
  String get scanTitle => 'Сканировать QR-код';

  @override
  String get scanTorchTooltip => 'Фонарик';

  @override
  String get search => 'Поиск';

  @override
  String get searchBoxGone => 'Коробки больше нет.';

  @override
  String get searchBoxItems => 'Содержимое коробок';

  @override
  String get searchBoxes => 'Коробки';

  @override
  String get searchChecklist => 'Чек-лист';

  @override
  String get searchDocuments => 'Документы';

  @override
  String get searchEmptyPrompt => 'Введи запрос, чтобы искать по всем модулям.';

  @override
  String get searchEntryGone => 'Записи больше нет.';

  @override
  String get searchFieldLabel => 'Поиск';

  @override
  String get searchHandovers => 'Передачи';

  @override
  String get searchHintExample =>
      'например, кухонный комбайн, договор аренды, перерегистрация …';

  @override
  String get searchLedger => 'Операции';

  @override
  String get searchLocalNote =>
      'Поиск выполняется полностью на этом устройстве (индекс FTS5). Данные никуда не отправляются.';

  @override
  String get searchNoDetailPage =>
      'Для этого результата нет страницы с подробностями.';

  @override
  String searchNoResults(String query) {
    return 'Нет результатов по запросу «$query».';
  }

  @override
  String get searchOther => 'Прочее';

  @override
  String get searchSubscriptions => 'Подписки и договоры';

  @override
  String get searchTaskGone => 'Задачи больше нет.';

  @override
  String get searchTemplateDrafts => 'Черновики шаблонов';

  @override
  String get seedItemBroadcastFee =>
      'Перерегистрировать взнос за телерадиовещание';

  @override
  String get seedItemCarInsurance =>
      'Перерегистрировать автомобиль (если есть), изменить адрес в страховках';

  @override
  String get seedItemDefrostFridge =>
      'Разморозить холодильник, использовать замороженные продукты';

  @override
  String get seedItemDepositReturn =>
      'Отслеживать возврат залога за старую квартиру';

  @override
  String get seedItemDepositReturnDesc =>
      'Задокументировать в учёте залога при передаче.';

  @override
  String get seedItemHandoverProtocol =>
      'Акт приёма-передачи старой и новой квартиры с фото и подписью';

  @override
  String get seedItemInternet =>
      'Перерегистрировать интернет/телефон или заключить новый договор';

  @override
  String get seedItemKeyHandoverDates =>
      'Согласовать даты передачи ключей для старой и новой квартиры';

  @override
  String get seedItemLeaseSigned =>
      'Договор аренды новой квартиры подписан, залог прояснён';

  @override
  String get seedItemMailForwarding => 'Оформить пересылку почты на почте';

  @override
  String get seedItemMeterPhotos =>
      'Сфотографировать показания счётчиков в старой квартире';

  @override
  String get seedItemMeterPhotosDesc =>
      'Лучше всего внести прямо в модуле передачи.';

  @override
  String get seedItemMovers =>
      'Заказать транспортную компанию/транспорт или организовать помощников';

  @override
  String get seedItemMovingDay =>
      'День переезда: считать коробки, QR-сканирование при погрузке и разгрузке';

  @override
  String get seedItemNamePlates =>
      'Таблички с именем на звонке/почтовом ящике, проверить квартиру на недостатки';

  @override
  String get seedItemNotifyAddress =>
      'Сообщить новый адрес работодателю, медицинской страховой компании и банку';

  @override
  String get seedItemPackingSupplies =>
      'Купить коробки, упаковку, этикетки; избавиться от лишнего';

  @override
  String get seedItemRegistration => 'Перерегистрация в Bürgeramt';

  @override
  String get seedItemRegistrationDesc =>
      'Обычный срок: 14 дней после въезда — проверь по месту.';

  @override
  String get seedItemStandingOrders =>
      'Проверить постоянные поручения и подписки на предмет нового адреса и расходов';

  @override
  String get seedItemTerminateOld =>
      'Расторгнуть договор аренды старой квартиры в срок';

  @override
  String get seedItemTerminateOldDesc =>
      'Проверь срок в собственном договоре аренды.';

  @override
  String get seedItemUnpackInventory =>
      'Все коробки распакованы? Экспортировать инвентарь для страхования домашнего имущества';

  @override
  String get seedItemUtilities =>
      'Электричество/газ: снятие с учёта по старому адресу, регистрация по новому';

  @override
  String get seedItemUtilitiesDesc =>
      'Записать показания счётчиков в день передачи (модуль передачи).';

  @override
  String get seedKeyTypeBasement => 'Подвал';

  @override
  String get seedKeyTypeFlat => 'Квартира';

  @override
  String get seedKeyTypeFrontDoor => 'Входная дверь';

  @override
  String get seedKeyTypeGarage => 'Гараж';

  @override
  String get seedKeyTypeMailbox => 'Почтовый ящик';

  @override
  String get seedKeyTypeOther => 'Прочее';

  @override
  String get seedRoomBalcony => 'Балкон/терраса';

  @override
  String get seedRoomBasement => 'Подвал';

  @override
  String get seedRoomBathroom => 'Ванная';

  @override
  String get seedRoomBedroom => 'Спальня';

  @override
  String get seedRoomGarage => 'Гараж/парковочное место';

  @override
  String get seedRoomHallway => 'Прихожая';

  @override
  String get seedRoomKidsRoom => 'Детская';

  @override
  String get seedRoomKitchen => 'Кухня';

  @override
  String get seedRoomLivingRoom => 'Гостиная';

  @override
  String get seedRoomOffice => 'Кабинет';

  @override
  String get seedRoomStorage => 'Кладовая';

  @override
  String get seedRoomWc => 'Туалет';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsBackupReminderSubtitle =>
      'Напоминание, если резервная копия никогда не создавалась или ей больше 30 дней.';

  @override
  String get settingsBackupReminderTitle =>
      'Напоминание о резервной копии на главном экране';

  @override
  String get settingsBrowserOpenFailed =>
      'Не удалось открыть браузер — открой адрес выше вручную.';

  @override
  String get settingsCheckUpdates => 'Проверить обновления';

  @override
  String get settingsCopyDiagnostics =>
      'Скопировать диагностическую информацию';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Копирует версию приложения и информацию об устройстве в буфер обмена. Автоматически ничего не отправляется.';

  @override
  String get settingsDiagnosticsCopied =>
      'Диагностическая информация скопирована.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (сборка $buildString)\nВерсия схемы: $schemaString\nПлатформа: Android (офлайн)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Полностью блокирует проверку обновлений: доступа к интернету не происходит вообще — даже при «Проверить обновления».';

  @override
  String get settingsForceOfflineTitle => 'Принудительный офлайн-режим';

  @override
  String get settingsInstalledVersion => 'Установленная версия';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageHint =>
      'Язык интерфейса приложения. «Язык системы» берёт язык твоего устройства, если он поддерживается, иначе — английский.';

  @override
  String get settingsLanguageSystem => 'Язык системы';

  @override
  String get settingsOpenReleasePage => 'Открыть страницу релизов';

  @override
  String get settingsReminderLeadEmpty =>
      'Укажи хотя бы одно допустимое время упреждения.';

  @override
  String get settingsReminderLeadHelper =>
      'Например, «14,3» = за 14 и за 3 дня до срока. Используются неточные будильники (не точный будильник), напоминания приходят около 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Указывай только целые числа через запятую — не сохранено.';

  @override
  String get settingsReminderLeadLabel =>
      'Упреждение напоминаний (дни, через запятую)';

  @override
  String get settingsReminderLeadSaved => 'Упреждение сохранено.';

  @override
  String get settingsSectionAppearance => 'Оформление';

  @override
  String get settingsSectionDiagnostics => 'Диагностика';

  @override
  String get settingsSectionPhotos => 'Фото';

  @override
  String get settingsSectionReminders => 'Напоминания';

  @override
  String get settingsSectionUpdates => 'Обновления';

  @override
  String get settingsStripExifSubtitle =>
      'Удаляет, в частности, GPS-координаты из импортированных фото. Можно изменить для каждого фото в диалоге импорта.';

  @override
  String get settingsStripExifTitle =>
      'Удалять данные EXIF при импорте (по умолчанию)';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeSystem => 'Системная';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Доступна версия $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Доступна версия $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Проверка обновлений заблокирована принудительным офлайн-режимом.';

  @override
  String get settingsUpdateCheckFailed =>
      'Сейчас проверка невозможна (нет сети или сервер недоступен) — приложение продолжает нормально работать офлайн.';

  @override
  String get settingsUpdateInfoText =>
      'Приложение работает полностью офлайн. Только проверка обновлений использует интернет: она загружает небольшой файл версии и сравнивает версию — данные с твоего устройства не отправляются. Обновления ты загружаешь сам со страницы релизов; приложение ничего не устанавливает само.';

  @override
  String get settingsUpdateUpToDate => 'У тебя последняя версия.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (сборка $buildString)';
  }

  @override
  String get signAnyway => 'Подписать всё равно';

  @override
  String get signBackToCheck => 'Назад к проверке';

  @override
  String get signBothRequired =>
      'Нужны обе подписи (подписывай правильно, а не просто нажимай).';

  @override
  String get signChooseTitle => 'Выбрать подпись';

  @override
  String get signClearSignature => 'Очистить подпись';

  @override
  String get signConfirmMessage =>
      'После подписания акт будет заблокирован и его нельзя будет изменить. Цепочка хэшей будет заморожена. Исправления после этого возможны только как новая версия.';

  @override
  String get signConfirmTitle => 'Подписать передачу?';

  @override
  String signCreatedOn(String date) {
    return 'Создано: $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Подпись «$name» будет удалена вместе с её файлами. Уже созданные PDF останутся без изменений.';
  }

  @override
  String get signDeleteTitle => 'Удалить подпись?';

  @override
  String get signDeleteTooltip => 'Удалить подпись';

  @override
  String get signDeleted => 'Подпись удалена.';

  @override
  String get signDisclaimerShort =>
      'Подписи являются простыми электронными подписями, а не квалифицированной электронной подписью по eIDAS. Цепочка хэшей позволяет обнаружить последующие изменения.';

  @override
  String get signDisclaimerTime =>
      'Примечание: время берётся из часов устройства и не защищено от подделки. Подписи не являются квалифицированной электронной подписью по eIDAS.';

  @override
  String get signDrawNew => 'Нарисовать заново';

  @override
  String get signDrawNewEllipsis => 'Нарисовать заново …';

  @override
  String get signDrawTitle => 'Нарисовать подпись';

  @override
  String get signEmptyOrTooShort => 'Подпись пуста или слишком коротка.';

  @override
  String get signEmptyText =>
      'Подпись ещё не сохранена.\nНарисуй подпись и используй её как угодно часто для встраивания в PDF.';

  @override
  String get signFileMissing => 'Файл отсутствует!';

  @override
  String get signImageNote =>
      'Подпись вставляется как изображение. Это не цифровая (криптографическая) подпись.';

  @override
  String get signIncompleteText =>
      'Эти пункты ещё отсутствуют. Ты можешь вернуться к проверке сейчас или сознательно подписать всё равно.';

  @override
  String get signIncompleteTitle => 'Акт ещё неполон';

  @override
  String get signInfoBody =>
      'Нарисовать один раз, помещать на страницы PDF как угодно часто. Сохраняется только рисунок штрихов (прозрачный) — это не квалифицированная электронная подпись по eIDAS.';

  @override
  String get signInfoTitle => 'Для чего нужны сохранённые подписи?';

  @override
  String get signIntro =>
      'Обе стороны подписывают прямо на устройстве. После этого вычисляется цепочка хэшей, и передача блокируется.';

  @override
  String signLandlordSignature(String name) {
    return 'Подпись арендодателя ($name)';
  }

  @override
  String get signNameHint => 'например, моё имя';

  @override
  String get signNameLabel => 'Название подписи';

  @override
  String get signNameRequired => 'Укажи имя для подписи.';

  @override
  String get signNavSubtitleSigned => 'Проверить подписи и цепочку хэшей';

  @override
  String get signNavSubtitleUnsigned =>
      'Арендатор и арендодатель подписывают, цепочка хэшей замораживается';

  @override
  String get signNoneYetLong =>
      'Сохранённой подписи ещё нет — сначала создай её в разделе «Сохранённые подписи».';

  @override
  String get signNoneYetShort =>
      'Подпись ещё не сохранена — сначала создай её.';

  @override
  String get signNowButton => 'Подписать сейчас и заблокировать';

  @override
  String get signPadLabel => 'Подпись';

  @override
  String get signPlaceTitle => 'Поместить подпись';

  @override
  String get signRenderFailed => 'Не удалось отрисовать подпись.';

  @override
  String get signSaved => 'Подпись сохранена.';

  @override
  String get signSavedFile => 'Подпись сохранена (файл SVG)';

  @override
  String get signSavedTitle => 'Сохранённые подписи';

  @override
  String get signSignedSubtitle => 'Эта передача заблокирована.';

  @override
  String get signSignedTitle => 'Подписано';

  @override
  String get signSigningButton => 'Подписание …';

  @override
  String get signSuccess => 'Передача подписана и заблокирована.';

  @override
  String signTenantSignature(String name) {
    return 'Подпись арендатора ($name)';
  }

  @override
  String get signTitle => 'Подписать';

  @override
  String get signUndoStroke => 'Отменить последний штрих';

  @override
  String get signViewTitle => 'Посмотреть подписи';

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
      many: '$charsString символов',
      few: '$charsString символа',
      one: '$charsString символ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString слова',
      many: '$wordsString слов',
      few: '$wordsString слова',
      one: '$wordsString слово',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString строки',
      many: '$linesString строк',
      few: '$linesString строки',
      one: '$linesString строка',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 символов';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» будет окончательно удалён.';
  }

  @override
  String get storageDeleteExportTitle => 'Удалить экспорт?';

  @override
  String get storageDeleteExportTooltip => 'Удалить экспорт';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» будет окончательно удалён. Это действие нельзя отменить.';
  }

  @override
  String get storageDeleteFileTitle => 'Удалить файл?';

  @override
  String get storageDeleteFileTooltip => 'Удалить файл';

  @override
  String get storageEmptyReport => 'Отчёт недоступен.';

  @override
  String get storageExportsSection => 'Экспорты';

  @override
  String get storageHealthSubtitle =>
      'Расширенная проверка: база данных, поисковый индекс, файлы, цепочки хэшей, разрешения, состояние обновлений и офлайн-режима. Только чтение; исправления только по явному действию.';

  @override
  String get storageIntegrityError => 'Целостность базы данных: ОШИБКА';

  @override
  String get storageIntegrityNote =>
      'Проверено с помощью PRAGMA integrity_check. При ошибках восстанови резервную копию из неповреждённого файла.';

  @override
  String get storageIntegrityOk => 'Целостность базы данных: в порядке';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString медиафайла',
      many: '$countString медиафайлов',
      few: '$countString медиафайла',
      one: '$countString медиафайл',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Файлов экспорта нет.';

  @override
  String get storageNoOrphans => 'Осиротевших файлов не найдено.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString файла без ссылки',
      many: '$countString файлов без ссылки',
      few: '$countString файла без ссылки',
      one: '$countString файл без ссылки',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Эти файлы больше не используются ни одной записью. Удаление окончательно.';

  @override
  String get storageOrphansSection => 'Медиафайлы без ссылки (осиротевшие)';

  @override
  String get storageTitle => 'Память и целостность';

  @override
  String storageTotalSize(String size) {
    return 'Общий размер: $size';
  }

  @override
  String get subAddTitle => 'Добавить подписку';

  @override
  String get subAmountLabel => 'Сумма';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/мес.)';
  }

  @override
  String get subBillingLabel => 'Списание';

  @override
  String subCancelBySuffix(String date) {
    return '\nРасторгнуть до: $date';
  }

  @override
  String get subCycleHalfyearly => 'раз в полгода';

  @override
  String get subCycleMonthly => 'ежемесячно';

  @override
  String get subCycleQuarterly => 'ежеквартально';

  @override
  String get subCycleWeekly => 'еженедельно';

  @override
  String get subCycleYearly => 'ежегодно';

  @override
  String get subDeadlinePassedSuffix => ' — срок истёк!';

  @override
  String subDeleteMessage(String title) {
    return 'Подписка «$title» будет удалена.';
  }

  @override
  String get subDeleteTitle => 'Удалить подписку?';

  @override
  String get subEditTitle => 'Изменить подписку';

  @override
  String get subEmpty =>
      'Подписки или договоры не внесены.\nВнеси свои текущие договоры, чтобы держать под контролем месячные и годовые расходы и сроки уведомления о расторжении.';

  @override
  String get subFab => 'Подписка';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Подписка «$title» будет отмечена как расторгнутая и больше не будет учитываться в месячной нагрузке.';
  }

  @override
  String get subMarkCancelledTitle => 'Отметить как расторгнутую?';

  @override
  String get subMarkCancelledTooltip => 'Отметить как расторгнутую';

  @override
  String get subMonthlyTotalTitle => 'Месячная нагрузка всех подписок';

  @override
  String get subNextRenewalLabel => 'Следующее продление / окончание договора';

  @override
  String get subNotFound => 'Подписка не найдена.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Расторгнуть не позднее: $deadline (продление: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Расторгнуть до» = продление минус срок уведомления.';

  @override
  String subPerYear(String amount) {
    return 'в год: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Прогноз: $monthly в месяц · $yearly в год';
  }

  @override
  String get subProviderLabel => 'Поставщик';

  @override
  String subRenewalSuffix(String date) {
    return '\nПродление: $date';
  }

  @override
  String get subTitle => 'Подписки и договоры';

  @override
  String get termAidCatAll => 'Все';

  @override
  String get termAidCatBehoerde => 'Органы власти и подтверждения';

  @override
  String get termAidCatGeld => 'Деньги и залог';

  @override
  String get termAidCatUebergabe => 'Передача';

  @override
  String get termAidCatUmzug => 'Переезд и логистика';

  @override
  String get termAidCatVertrag => 'Договор и расторжение';

  @override
  String get termAidDisclaimer =>
      'Краткая ориентация в повседневной жизни — не юридическая консультация.';

  @override
  String get termAidEntrySubtitle =>
      'Немецкие специальные термины переведены и кратко объяснены';

  @override
  String get termAidExplanationLabel => 'Объяснение на немецком языке';

  @override
  String get termAidGermanLabel => 'Немецкий термин';

  @override
  String get termAidIntro =>
      'Немецкие специальные термины, связанные с арендой и переездом, — переведены и кратко объяснены, чтобы ты мог правильно понимать письма, договоры и документы.';

  @override
  String get termAidNoResults => 'Термин не найден.';

  @override
  String get termAidSearchHint => 'Искать термин …';

  @override
  String get termAidTitle => 'Помощь по терминам: немецкий язык';

  @override
  String tplAddEntry(String label) {
    return '$label: добавить запись';
  }

  @override
  String get tplAddItem => 'Добавить позицию';

  @override
  String get tplAlignCenter => 'По центру';

  @override
  String get tplAlignLeft => 'Слева';

  @override
  String get tplApply => 'Применить';

  @override
  String get tplChangeDesign => 'Сменить дизайн';

  @override
  String get tplChoosePhoto => 'Выбрать фото';

  @override
  String get tplContinueToForm => 'Далее к форме';

  @override
  String get tplContinueToText => 'Далее к тексту';

  @override
  String get tplCreatePdf => 'Создать PDF';

  @override
  String get tplCustomRateHint => 'например, 8,5';

  @override
  String get tplCustomRateLabel => 'Собственная ставка (в процентах)';

  @override
  String get tplDesignIntro =>
      'Сначала выбери дизайн. Позже его можно сменить с теми же данными.';

  @override
  String get tplDocumentGone => 'Этот документ больше не существует.';

  @override
  String get tplDocumentNotFound => 'Документ не найден';

  @override
  String get tplDocumentTextLabel => 'Текст документа (свободно редактируемый)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Запись $numberString';
  }

  @override
  String get tplExport => 'Экспортировать';

  @override
  String get tplExportCancelled => 'Экспорт отменён.';

  @override
  String get tplFillAtLeastOneItem => 'Заполни хотя бы одну позицию.';

  @override
  String tplFillField(String label) {
    return 'Заполни «$label».';
  }

  @override
  String get tplFullTextNote => 'В PDF всегда берётся полный текст.';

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
  String get tplItemUnitPrice => 'Цена за единицу';

  @override
  String get tplItems => 'Позиции';

  @override
  String get tplPdfSaved => 'PDF сохранён.';

  @override
  String get tplPdfSavedToVault => 'PDF сохранён в хранилище.';

  @override
  String get tplPdfShared => 'PDF отправлен.';

  @override
  String get tplPhotoTaken => 'Фото взято.';

  @override
  String get tplRemoveEntry => 'Убрать запись';

  @override
  String get tplRemoveItem => 'Убрать позицию';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Отсутствует обязательное поле: $label';
  }

  @override
  String get tplReset => 'Сбросить';

  @override
  String get tplSaveToVault => 'Сохранить в хранилище';

  @override
  String get tplSaveToVaultAgain => 'Сохранить в хранилище снова';

  @override
  String get tplSavedInVaultBanner => 'Этот PDF сохранён в хранилище.';

  @override
  String get tplShare => 'Поделиться';

  @override
  String get tplSmallBusinessNote =>
      'Малый предприниматель (§ 19 UStG): без НДС.';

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

    return 'Шаг $stepString из $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Текст';

  @override
  String tplTotalsGross(String gross) {
    return 'Итого: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Нетто $net · НДС $vat';
  }

  @override
  String get tplTypoAccentColor => 'Цвет акцента/верхней полосы';

  @override
  String get tplTypoBodyText => 'Основной текст';

  @override
  String get tplTypoBodyWeight => 'Насыщенность текста';

  @override
  String get tplTypoCustomColorLabel =>
      'Собственный цвет (Hex, например, 37474F)';

  @override
  String get tplTypoDefault => 'Стандарт';

  @override
  String tplTypoDesignNote(String name) {
    return 'Дизайн: $name — изменения сохраняются вместе с черновиком.';
  }

  @override
  String get tplTypoFontFamily => 'Семейство шрифтов';

  @override
  String get tplTypoFontSizeTotal => 'Общий размер шрифта';

  @override
  String get tplTypoHeaderAlign => 'Выравнивание заголовка';

  @override
  String get tplTypoHeadingLetterSpacing => 'Межбуквенный интервал заголовков';

  @override
  String get tplTypoHeadingWeight => 'Насыщенность заголовков';

  @override
  String get tplTypoHeadings => 'Заголовки';

  @override
  String get tplTypoLineSpacing => 'Межстрочный интервал';

  @override
  String get tplTypoOverflowWarning =>
      'Примечание: выбранный размер очень большой. Из-за этого длинные разделы могут перетекать на другие страницы или выходить за пределы в фиксированных макетах (боковая панель/верхняя полоса) — предпросмотр показывает результат без изменений.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Цвет текста';

  @override
  String get tplTypography => 'Типографика';

  @override
  String get tplWeightBold => 'Жирный';

  @override
  String get tplWeightLight => 'Лёгкий';

  @override
  String get tplWeightMedium => 'Средний';

  @override
  String get tplWeightRegular => 'Обычный';

  @override
  String get tplWeightThin => 'Тонкий';

  @override
  String get unitDays => 'Дни';

  @override
  String get unitMonths => 'Месяцы';

  @override
  String get unitWeeks => 'Недели';

  @override
  String get vaultCategoryContract => 'Договор';

  @override
  String get vaultCategoryIdCopy => 'Удостоверение/копия';

  @override
  String get vaultCategoryInsurance => 'Страхование';

  @override
  String get vaultCategoryInvoice => 'Счёт';

  @override
  String get vaultCategoryOther => 'Прочее';

  @override
  String get vaultCategoryWarranty => 'Гарантия';

  @override
  String get vaultCreateImportFile => 'Импортировать файл';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Положить существующий файл (PDF, изображение, текст …) в хранилище';

  @override
  String get vaultCreateNewTextDoc => 'Новый текстовый документ';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Писать в редакторе — с форматированием, таблицами и изображениями, можно изменять в любое время';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · расторгнуть до $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · заканчивается $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · напоминание вкл.';

  @override
  String get vaultDocumentFab => 'Документ';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Данные экстренной помощи как печатаемый PDF';

  @override
  String get vaultEmptyCategory => 'В этой категории документов нет.';

  @override
  String get vaultEmptyDocuments =>
      'В хранилище документов ещё нет.\nДокументы импортируются через выбор файла и остаются на устройстве.';

  @override
  String get vaultFilterAll => 'Все';

  @override
  String get vaultNotes => 'Заметки';

  @override
  String get vaultNotificationsNotAllowed =>
      'Уведомления не разрешены — срок останется видимым в приложении, но напоминание не придёт.';

  @override
  String get vaultPdfToolsTile => 'Инструменты PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Объединять, сжимать, встраивать подпись, по-настоящему зачернять';

  @override
  String get vaultSaving => 'Сохранение …';

  @override
  String get vaultShare => 'Поделиться';

  @override
  String get vaultStatus => 'Статус';

  @override
  String get vaultSubsTileSubtitle =>
      'Месячные/годовые расходы и сроки уведомления о расторжении';

  @override
  String get vaultTitle => 'Хранилище и сроки';

  @override
  String get vaultTitleRequired => 'Введи заголовок';

  @override
  String get vaultUnitLabel => 'Единица';

  @override
  String get csvAddColumn => 'Добавить столбец';

  @override
  String get csvAddRow => 'Добавить строку';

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

    return 'Ячейка $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Удалить столбец';

  @override
  String get csvDeleteRow => 'Удалить строку';

  @override
  String get csvEditorTitle => 'Редактор таблиц';

  @override
  String get csvExportCsv => 'Экспортировать как CSV';

  @override
  String get csvExportPdf => 'Экспортировать как PDF';

  @override
  String get csvFilterHint => 'Фильтр (фильтровать строки)';

  @override
  String get csvFormulaHint =>
      'Примечание: Содержимое, начинающееся с =, +, - или @, при экспорте нейтрализуется как текст.';

  @override
  String get csvFormulaWarning =>
      'Некоторые ячейки начинаются с =, +, - или @. При сохранении и экспорте они нейтрализуются как текст, чтобы табличные программы не выполняли их как формулы.';

  @override
  String get csvFormulaWarningTitle => 'Защита от формул активна';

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

    return 'Разделитель: $delimiter · Кодировка: $encoding · $rowsString строк · $colsString столбцов';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Предпросмотр ограничен первыми $countString строками.';
  }

  @override
  String get csvSortAsc => 'Сортировать по возрастанию';

  @override
  String get csvSortDesc => 'Сортировать по убыванию';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'В таблице $cellsString ячеек — редактор поддерживает не более $maxString ячеек.';
  }

  @override
  String get docEditRaw => 'Редактировать необработанный текст';

  @override
  String get docFind => 'Поиск';

  @override
  String get docFindHint => 'Текст для поиска';

  @override
  String get docFindNext => 'Далее';

  @override
  String get docFindPrevious => 'Назад';

  @override
  String get docNoMatches => 'Нет совпадений';

  @override
  String get docReplace => 'Заменить';

  @override
  String get docReplaceAll => 'Заменить все';

  @override
  String get docReplaceHint => 'Замена';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Выполнено $countString замен.';
  }

  @override
  String get docxStructExportDocx => 'Экспортировать как DOCX';

  @override
  String get docxStructExportPdf => 'Экспортировать как PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Заголовок $levelString';
  }

  @override
  String get docxStructHint =>
      'Нажмите на блок, чтобы изменить его текст. Форматирование и изображения сохраняются.';

  @override
  String get docxStructListItem => 'Элемент списка';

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

    return 'Таблица ($rowsString строк, $colsString столбцов)';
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

    return 'Ячейка $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Редактор структуры';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'В документе $paragraphsString абзацев — редактор структуры поддерживает не более $maxString абзацев.';
  }

  @override
  String get errCsvUnclosedQuote => 'Файл CSV содержит незакрытую кавычку.';

  @override
  String get errTextOddUtf16Length =>
      'Текстовый файл повреждён (нечётное количество байтов для UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Одна запись в архиве слишком большая.';

  @override
  String get errZipInvalid => 'Архив не является допустимым ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'У архива подозрительный коэффициент сжатия, и он был отклонён.';

  @override
  String get errZipTooLarge => 'Архив в целом слишком большой.';

  @override
  String get errZipTooManyEntries => 'Архив содержит слишком много записей.';

  @override
  String get errZipUnsafeName =>
      'Архив содержит небезопасное имя файла и был отклонён.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Кодировка: $encoding · Конец строки: $lineEnding · Версия $versionString';
  }

  @override
  String get extDocImportedLabel => 'Импортировано';

  @override
  String get extDocLegacyFormat =>
      'Этот устаревший формат (.doc/.odt) можно только хранить и передавать. Чтобы изменить его, сначала преобразуйте его в современный формат (например, DOCX).';

  @override
  String get extDocLegacyTitle => 'Устаревший формат — только просмотр';

  @override
  String get extDocOpenEditor => 'Открыть в редакторе (кодировка сохраняется)';

  @override
  String get extDocProvenanceTitle => 'Происхождение';

  @override
  String get extDocReadFailed => 'Не удалось прочитать файл.';

  @override
  String get extDocRedo => 'Повторить';

  @override
  String get extDocSaveBackFailed =>
      'Сохранение обратно в оригинал не удалось — сохранена копия в хранилище.';

  @override
  String get extDocSaveBackNoGrant =>
      'Нет разрешения на запись в оригинал — сохранена копия в хранилище.';

  @override
  String get extDocSaveToOriginal => 'Сохранить в оригинал';

  @override
  String get extDocSavedToOriginal => 'Сохранено в оригинал и в хранилище.';

  @override
  String get extDocTooLarge => 'Файл слишком большой для открытия.';

  @override
  String get extDocTooLargeForEditor => 'Файл слишком большой для редактора.';

  @override
  String get extDocUndo => 'Отменить';

  @override
  String get extDocUnsupported =>
      'Этот формат можно только хранить и передавать.';

  @override
  String get extDocVersionLabel => 'Версия';
}
