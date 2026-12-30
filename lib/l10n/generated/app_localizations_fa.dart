// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get add => 'افزودن';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' برای $countString تحویل، هش مؤلفه‌ای وجود ندارد (داده قدیمی) — در آنجا فقط نتیجه کلی زنجیره معتبر است.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' مؤلفه(های) متفاوت: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'تحویل $label ($id): زنجیره مطابقت ندارد.';
  }

  @override
  String get auditChainNone =>
      'تحویل امضاشده‌ای وجود ندارد — چیزی برای بررسی نیست.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'همه $totalString تحویل امضاشده بررسی شدند (هش زنجیره و، در صورت وجود، هش‌های مؤلفه مطابقت دارند).';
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

    return '$okString از $totalString تحویل امضاشده بررسی شد، $failuresString با تفاوت/خطا. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString تحویل امضاشده وجود دارد، اما بررسی در این زمینه در دسترس نبود.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'تحویل $id: بررسی ناموفق بود ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'بررسی یکپارچگی اجرا نشد ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' علاوه بر آن $countString نقض کلید خارجی (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check نتیجه‌ای نداد.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (عیناً). PRAGMA foreign_key_check: نقضی نیست. نسخه طرح $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' لطفاً پشتیبانی از یک فایل سالم بازیابی کنید.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check گزارش داد: $violations';
  }

  @override
  String get auditFilesClean => 'فایل یتیم و فایل گمشده‌ای نیست.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString رکورد پایگاه داده بدون فایل (گمشده): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString فایل یتیم بدون رکورد پایگاه داده. ';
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

    return '$onDiskString فایل در پوشه رسانه، $referencedString مسیر ارجاع‌شده، $thumbnailsString بندانگشتی (مشتق‌شده، بدون ارجاع خاص خود). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ردیف نمایه به رکوردهایی ارجاع می‌دهند که دیگر وجود ندارند (نتایج جستجوی قدیمی ممکن است).';
  }

  @override
  String get auditFtsIntegrityError =>
      'فرمان «integrity-check» در FTS5 خطا گزارش داد.';

  @override
  String get auditFtsIntegrityOk =>
      'فرمان «integrity-check» در FTS5 با موفقیت اجرا شد (ساختار داخلی نمایه سالم است).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'فرمان «integrity-check» در FTS5 توسط نسخه SQLite همراه پشتیبانی نمی‌شود — به‌جای آن مقایسه ارجاع در زیر بررسی شد.';

  @override
  String get auditFtsMissing =>
      'جدول FTS5 به نام «search_index» وجود ندارد — جستجوی تمام‌متن به جستجوی کندتر LIKE برمی‌گردد.';

  @override
  String get auditFtsNoDangling =>
      'هیچ ردیف نمایه‌ای به رکوردهای حذف‌شده ارجاع نمی‌دهد.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ردیف‌های نمایه: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'همه $totalString فایل با هش ذخیره‌شده بررسی شدند (نیازی به کاهش نمونه‌گیری نبود).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString فایل با هش ذخیره‌شده مطابقت ندارند یا گمشده‌اند: $list';
  }

  @override
  String get auditHashesNone =>
      'فایلی با SHA-256 ذخیره‌شده وجود ندارد — چیزی برای بررسی نیست.';

  @override
  String get auditHashesOkSuffix => 'همه هش‌های بررسی‌شده مطابقت دارند.';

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

    return 'نمونه‌ای از $checkedString فایل (از $totalString فایل با هش ذخیره‌شده؛ محدود به $limitString به دلایل کارایی، انتخاب به ترتیب مسیر — $restString فایل باقی‌مانده جزو نمونه نبودند).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«اجبار حالت آفلاین» روشن است: بررسی به‌روزرسانی کاملاً مسدود است و هیچ دسترسی اینترنتی انجام نمی‌شود.';

  @override
  String get auditOfflineNotForced =>
      '«اجبار حالت آفلاین» خاموش است: تنها استفاده برنامه از شبکه، بررسی اختیاری به‌روزرسانی می‌ماند؛ همه قابلیت‌ها آفلاین کار می‌کنند.';

  @override
  String get auditPermBootPurpose =>
      'برنامه‌ریزی دوباره یادآوری‌ها پس از راه‌اندازی دوباره دستگاه.';

  @override
  String get auditPermCameraPurpose => 'اسکن QR و عکس‌ها در برنامه.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString مجوز در مانیفست اعلام شده است. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'فقط برای بررسی به‌روزرسانی (فایل نسخه کوچک).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'در زمان اجرا به‌صورت جداگانه قابل بررسی نیست (سازوکاری وجود ندارد) — فقط اعلام شده است.';

  @override
  String get auditPermNotificationsPurpose => 'یادآوری‌های محلی مهلت‌ها.';

  @override
  String get auditPermRuntimeDenied => 'وضعیت زمان اجرا: اعطا نشده است.';

  @override
  String get auditPermRuntimeGranted => 'وضعیت زمان اجرا: اعطا شده است.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'وضعیت زمان اجرا در اینجا قابل پرس‌وجو نیست.';

  @override
  String get auditPermRuntimeUnknown => 'وضعیت زمان اجرا قابل تعیین نیست.';

  @override
  String get auditPermVibratePurpose => 'لرزش هنگام اعلان‌ها.';

  @override
  String get auditReasonHashDiffers => 'هش متفاوت است';

  @override
  String get auditReasonMissing => 'فایل گمشده است';

  @override
  String get auditReasonUnreadable => 'خوانا نیست';

  @override
  String get auditSourceDefectPhoto => 'عکس عیب';

  @override
  String get auditSourceMeterPhoto => 'عکس کنتور';

  @override
  String get auditSourceMoveCasePhoto => 'عکس مرجوعی/خسارت';

  @override
  String get auditSourceSignature => 'امضای ذخیره‌شده (SVG)';

  @override
  String get auditSourceVaultDocument => 'سند گاوصندوق';

  @override
  String get auditTitleDbIntegrity => 'یکپارچگی پایگاه داده';

  @override
  String get auditTitleFileHashes => 'هش‌های فایل (SHA-256)';

  @override
  String get auditTitleFiles => 'مقایسه فایل‌ها';

  @override
  String get auditTitleFts => 'نمایه جستجو (FTS5)';

  @override
  String get auditTitleHashChain => 'زنجیره هش تحویل‌های امضاشده';

  @override
  String get auditTitleOfflineMode => 'حالت آفلاین';

  @override
  String get auditTitlePermissions => 'مجوزها';

  @override
  String get auditTitleUpdateCheck => 'آخرین بررسی به‌روزرسانی';

  @override
  String get auditUpdateNotStored =>
      'ذخیره نشده است: برنامه در حال حاضر زمان و نتیجه بررسی به‌روزرسانی را به‌طور دائمی ذخیره نمی‌کند — نتیجه فقط در طول نشست جاری در تنظیمات («بررسی به‌روزرسانی‌ها») دیده می‌شود. بنابراین زمان قدیمی‌تر را نمی‌توان صادقانه نشان داد.';

  @override
  String get backup => 'پشتیبان‌گیری';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رکورد',
      one: '۱ رکورد',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'لطفاً در زیر تأیید کنید: گم‌شدن گذرواژه = از دست رفتن پشتیبان.';

  @override
  String get backupContinue => 'ادامه';

  @override
  String get backupContinueWithout => 'ادامه بدون آن';

  @override
  String get backupCreateFull => 'ساخت پشتیبان کامل رمزگذاری‌شده';

  @override
  String get backupCreatePartial => 'ساخت پشتیبان جزئی رمزگذاری‌شده';

  @override
  String get backupEnterPasswordFirst =>
      'لطفاً ابتدا گذرواژه پشتیبان را وارد کنید.';

  @override
  String get backupExportCancelled =>
      'پشتیبان در پوشه برنامه است (خروجی لغو شد).';

  @override
  String get backupFailed => 'پشتیبان‌گیری ناموفق بود';

  @override
  String get backupFreeSpaceNote =>
      'لطفاً پیش از ساخت بررسی کنید که در مقصد فضای خالی کافی وجود دارد — فضای خالی را نمی‌توان به‌طور مطمئن از داخل برنامه پرس‌وجو کرد.';

  @override
  String get backupFromNewerVersion =>
      'این پشتیبان از نسخه جدیدتری از برنامه است. لطفاً ابتدا برنامه را به‌روز کنید — چیزی تغییر نکرده است.';

  @override
  String get backupFullSelectionNote =>
      'همه بخش‌ها انتخاب شده‌اند: یک پشتیبان کامل ساخته می‌شود.';

  @override
  String get backupLoadingOverview => 'در حال خواندن موجودی …';

  @override
  String get backupLossCheckbox =>
      'می‌دانم: اگر گذرواژه را گم کنم، پشتیبان برای همیشه از دست می‌رود.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor چیزی روی سرورها ذخیره نمی‌کند. پشتیبان رمزگذاری‌شده تنها راه حفاظت است. بدون گذرواژه هیچ‌کس نمی‌تواند پشتیبان را باز کند — حتی پشتیبانی هم نمی‌تواند. گم‌شدن گذرواژه = از دست رفتن پشتیبان.';

  @override
  String get backupNoCloudTitle => 'پشتیبان ابری وجود ندارد';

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

    return '$area: $recordsString رکورد، $mediaString فایل رسانه‌ای ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'پایگاه داده: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'فضای موردنیاز برآوردی برای انتخاب: $size (برآورد)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'فضای موردنیاز برآوردی برای انتخاب: $size (برآورد، حد بالا — پشتیبان جزئی معمولاً کوچک‌تر است)';
  }

  @override
  String get backupOverviewLoadFailed => 'نمای کلی بارگذاری نشد';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'نسخه برنامه $appVersion · طرح پایگاه داده $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'بخش‌های $areas از پشتیبان بازیابی شدند. همه بخش‌های دیگر بدون تغییر ماندند. نیازی به راه‌اندازی دوباره برنامه نیست.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'بازیابی جزئی کامل شد';

  @override
  String get backupPartialSelectionNote =>
      'پشتیبان جزئی: فقط بخش‌های انتخاب‌شده وارد پشتیبان می‌شوند؛ هنگام بازیابی همه بخش‌های دیگر بدون تغییر می‌مانند.';

  @override
  String get backupPasswordLabel => 'گذرواژه پشتیبان (حداقل ۱۰ نویسه)';

  @override
  String get backupPasswordRepeatLabel => 'تکرار گذرواژه';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'قدرت گذرواژه: $strengthString از ۴';
  }

  @override
  String get backupPasswordsMismatch => 'گذرواژه‌ها با هم مطابقت ندارند.';

  @override
  String get backupPickFile => 'انتخاب فایل پشتیبان و مشاهده پیش‌نمایش';

  @override
  String get backupRestoreAborted => 'بازیابی لغو شد — چیزی تغییر نکرده است.';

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

    return 'اسباب‌کشی‌ها: $movesString، اسناد: $documentsString، فایل‌های رسانه‌ای: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'داده‌های فعلی شما جایگزین نشدند.';

  @override
  String get backupRestoreDoneMessage =>
      'لطفاً اکنون برنامه را کاملاً ببندید و دوباره اجرا کنید تا پایگاه داده بازیابی‌شده باز شود.';

  @override
  String get backupRestoreDoneTitle => 'بازیابی کامل شد';

  @override
  String get backupRestoreFullNote =>
      'داده‌های فعلی ابتدا در پوشه برنامه ذخیره و سپس با پشتیبان جایگزین می‌شوند. ';

  @override
  String get backupRestoreFullTitle => 'پشتیبان بازیابی شود؟';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'ساخته‌شده در $createdAt\nنسخه برنامه $appVersion، طرح $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'توجه: بدون نسخه ایمنی ادامه داده می‌شود.';

  @override
  String get backupRestoreOperation => 'بازیابی';

  @override
  String get backupRestorePartialNote =>
      'فقط بخش‌های موجود جایگزین می‌شوند؛ همه داده‌های دیگر بدون تغییر می‌مانند. ';

  @override
  String get backupRestorePartialTitle => 'پشتیبان جزئی بازیابی شود؟';

  @override
  String get backupRestorePasswordLabel => 'گذرواژه پشتیبان';

  @override
  String get backupRestoreSafetyOffer =>
      'پیش از آن، یک پشتیبان ایمنی از موجودی فعلی پیشنهاد می‌شود.';

  @override
  String get backupRestoreScopeFull => 'پشتیبان کامل';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'دامنه: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'پشتیبان جزئی ($areas)';
  }

  @override
  String get backupRestoreSection => 'بازیابی پشتیبان';

  @override
  String get backupSafetyCreated =>
      'یک پشتیبان ایمنی از موجودی فعلی در پوشه برنامه ساخته شد.';

  @override
  String get backupSafetyPasswordLabel => 'گذرواژه پشتیبان ایمنی';

  @override
  String get backupSafetyText =>
      'پیش از بازیابی، موجودی فعلی را می‌توان به‌صورت یک پشتیبان کامل جداگانه ذخیره کرد (نام فایل شامل «sicherheit» است). به این ترتیب بازیابی قابل برگشت است.';

  @override
  String get backupSafetyTitle => 'پشتیبان ایمنی ساخته شود؟';

  @override
  String get backupSaveAndContinue => 'ذخیره و ادامه';

  @override
  String get backupSaved =>
      'پشتیبان ذخیره شد. فایل و گذرواژه را جدا و در جایی امن نگه دارید.';

  @override
  String get backupSelectAreaRequired => 'لطفاً حداقل یک بخش را انتخاب کنید.';

  @override
  String get backupShared => 'پشتیبان به اشتراک گذاشته شد.';

  @override
  String get backupSignatureNote =>
      'توجه درباره امضا: خود برنامه نمی‌تواند به‌طور مطمئن تشخیص دهد که این نصب نسخه آزمایشی است یا نسخه‌ای با امضای رسمی. اگر این نصب هنوز نسخه آزمایشی باشد، نسخه رسمی بعدی را نمی‌توان به‌سادگی روی آن نصب کرد — در این صورت ابتدا پشتیبان بسازید، نسخه قدیمی را حذف کنید و پشتیبان را در نسخه جدید بازیابی کنید.';

  @override
  String get backupStep1Overview => 'گام ۱: نمای کلی';

  @override
  String get backupStep2Areas => 'گام ۲: انتخاب بخش‌ها';

  @override
  String get backupStep3Password => 'گام ۳: گذرواژه';

  @override
  String get backupStep4Create => 'گام ۴: ساخت و خروجی';

  @override
  String get backupTitle => 'پشتیبان‌گیری و بازیابی';

  @override
  String get backupUnderstood => 'متوجه شدم';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'گذرواژه اشتباه است یا فایل آسیب دیده است — چیزی تغییر نکرده است.';

  @override
  String get boxAddItem => 'افزودن کالا';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString کالا',
      one: '۱ کالا',
    );
    return 'جعبه با $_temp0 برای همیشه حذف می‌شود. شماره جعبه دوباره استفاده نمی‌شود.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'جعبه $numberString حذف شود؟';
  }

  @override
  String get boxDeleteTooltip => 'حذف جعبه';

  @override
  String get boxHistoryEmpty => 'هنوز تغییر وضعیتی ثبت نشده است.';

  @override
  String get boxHistoryError => 'سابقه بارگذاری نشد.';

  @override
  String get boxHistoryLoading => 'در حال بارگذاری سابقه …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» از جعبه حذف می‌شود.';
  }

  @override
  String get boxItemDeleteTitle => 'کالا حذف شود؟';

  @override
  String get boxItemDeleteTooltip => 'حذف کالا';

  @override
  String boxItemDisassembly(String note) {
    return '\nبازکردن/جداسازی: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'بازکردن/جداسازی (اختیاری)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nعرض در: $widthString سانتی‌متر';
  }

  @override
  String get boxItemDoorWidthLabel => 'عرض در (سانتی‌متر، اختیاری)';

  @override
  String get boxItemEditTitle => 'ویرایش کالا';

  @override
  String get boxItemEditTooltip => 'ویرایش کالا';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · ارزش برآوردی: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'سابقه وضعیت';

  @override
  String get boxItemNameLabel => 'نام *';

  @override
  String get boxItemNotesLabel => 'یادداشت';

  @override
  String get boxItemQuantityLabel => 'تعداد';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'تعداد: $quantityString · وضعیت: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nراه‌پله/دسترسی: $note';
  }

  @override
  String get boxItemStairsLabel => 'راه‌پله / دسترسی (اختیاری)';

  @override
  String get boxItemStatusDamaged => 'آسیب‌دیده';

  @override
  String get boxItemStatusMissing => 'گمشده';

  @override
  String get boxItemStatusPacked => 'بسته‌بندی‌شده';

  @override
  String get boxItemStatusUnpacked => 'بازشده';

  @override
  String get boxItemValueLabel => 'ارزش برآوردی (اختیاری)';

  @override
  String get boxItemsEmpty => 'هنوز کالایی در این جعبه نیست.';

  @override
  String get boxItemsTotalLabel => 'مجموع ارزش‌های برآوردی';

  @override
  String get boxLabelField => 'برچسب';

  @override
  String get boxNotFound => 'جعبه پیدا نشد.';

  @override
  String get boxNotesField => 'یادداشت‌ها';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'جعبه $numberString';
  }

  @override
  String get boxOpenFirst => 'اول باز شود';

  @override
  String get boxOpenFirstHint =>
      'این جعبه در مقصد اول لازم است (نشان در فهرست جعبه‌ها).';

  @override
  String get boxRoomField => 'اتاق مقصد';

  @override
  String get boxSaveButton => 'ذخیره جعبه';

  @override
  String get boxSavedMessage => 'جعبه ذخیره شد.';

  @override
  String get boxSectionItems => 'کالاها';

  @override
  String get boxSegPacking => 'بسته‌بندی';

  @override
  String get boxSegSealed => 'بسته';

  @override
  String get boxSegTransit => 'حمل';

  @override
  String get boxSegUnpacked => 'بازشده';

  @override
  String get boxStatusHistoryTitle => 'سابقه وضعیت جعبه';

  @override
  String get boxStatusPacking => 'در حال بسته‌بندی';

  @override
  String get boxStatusSealed => 'مهروموم‌شده';

  @override
  String get boxStatusTransit => 'در حال حمل';

  @override
  String get boxStatusUnpacked => 'بازشده';

  @override
  String boxTargetPrefix(String room) {
    return 'مقصد: $room';
  }

  @override
  String get boxTitle => 'جعبه';

  @override
  String get boxesAddLabel => 'جعبه';

  @override
  String get boxesEmpty =>
      'هنوز جعبه‌ای نیست. اولین جعبه را بسازید — شماره و کد QR به‌صورت خودکار اختصاص داده می‌شوند.';

  @override
  String get boxesNoOpenFirst =>
      'جعبه «اول باز شود» علامت نخورده است. علامت در خود جعبه تنظیم می‌شود.';

  @override
  String get boxesOnlyOpenFirst => 'فقط جعبه‌های «اول باز شود»';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString از $totalString جعبه';
  }

  @override
  String get boxesOpenFirstHint => 'نمایش جعبه‌هایی که در مقصد اول باز می‌شوند';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString از $totalString جعبه بسته‌بندی شد';
  }

  @override
  String get boxesPackingProgressTitle => 'نرخ بسته‌بندی به تفکیک اتاق مقصد';

  @override
  String get boxesTitle => 'جعبه‌ها';

  @override
  String get cancel => 'لغو';

  @override
  String get cancelPkgCreateAction => 'ساختن';

  @override
  String get cancelPkgCreateTitle => 'ساختن بسته فسخ';

  @override
  String get cancelPkgDeleteMessage =>
      'بسته با مدرک ارسالش حذف می‌شود. قرارداد و پیش‌نویس فسخ باقی می‌مانند.';

  @override
  String get cancelPkgDeleteTitle => 'بسته فسخ حذف شود؟';

  @override
  String get cancelPkgDraftDeleted => 'پیش‌نویس حذف شد';

  @override
  String get cancelPkgEditTitle => 'ویرایش بسته فسخ';

  @override
  String get cancelPkgEmpty => 'هنوز بسته فسخی برای این قرارداد نیست.';

  @override
  String get cancelPkgFab => 'بسته';

  @override
  String cancelPkgForTitle(String title) {
    return 'برای: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'رفتن به بخش الگوها';

  @override
  String get cancelPkgIntro =>
      'برنامه چیزی ارسال نمی‌کند. بسته فقط ارسال فسخ توسط خودتان را ثبت می‌کند — پیش‌نویس، روش ارسال، تاریخ و شماره رهگیری در یک جا.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'فسخ: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'ارسال: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'شماره رهگیری: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'بسته‌های فسخ بارگذاری نشدند';

  @override
  String get cancelPkgNewTemplateAction => 'ساختن فسخ جدید در بخش الگوها';

  @override
  String get cancelPkgNoDraft =>
      'هنوز پیش‌نویس فسخی وجود ندارد. ابتدا در بخش الگوها یک فسخ بسازید — بسته را می‌توان بدون پیش‌نویس هم ساخت و بعداً پیوند داد.';

  @override
  String get cancelPkgNoSendNote =>
      'برنامه فسخ را ارسال نمی‌کند — بسته فقط ارسال توسط خودتان را ثبت می‌کند.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (الگوی دیگر)';
  }

  @override
  String get cancelPkgSentDateLabel => 'تاریخ ارسال';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' در $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'ایمیل';

  @override
  String get cancelPkgSentViaLabel => 'روش ارسال';

  @override
  String get cancelPkgSentViaNone => 'هنوز ارسال نشده';

  @override
  String get cancelPkgSentViaPersonal => 'تحویل حضوری';

  @override
  String get cancelPkgSentViaPortal => 'درگاه آنلاین';

  @override
  String get cancelPkgSentViaPost => 'پست';

  @override
  String get cancelPkgStatusAcknowledged => 'تأیید شد';

  @override
  String get cancelPkgStatusCancelled => 'لغو شد';

  @override
  String get cancelPkgStatusDraft => 'پیش‌نویس';

  @override
  String get cancelPkgStatusSent => 'ارسال شد';

  @override
  String get cancelPkgTemplateLabel => 'فسخ (پیش‌نویس الگو)';

  @override
  String get cancelPkgTitle => 'بسته فسخ';

  @override
  String get cancelPkgTrackingLabel => 'شماره رهگیری (متن آزاد، اختیاری)';

  @override
  String get cancelPkgWithoutDraft => 'بدون پیش‌نویس';

  @override
  String get checklistAddTask => 'وظیفه';

  @override
  String get checklistCategoryAdmin => 'ادارات و ثبت نشانی';

  @override
  String get checklistCategoryContracts => 'قراردادها';

  @override
  String get checklistCategoryFinance => 'امور مالی';

  @override
  String get checklistCategoryHome => 'خانه و بسته‌بندی';

  @override
  String get checklistCategoryOther => 'سایر';

  @override
  String get checklistCustomTaskTitle => 'وظیفه سفارشی';

  @override
  String get checklistDisclaimer =>
      'مهلت‌ها (مثلاً ثبت نشانی) مقادیر راهنمای معمول هستند و بسته به شهرداری متفاوت‌اند — لطفاً در محل بررسی کنید. مشاوره حقوقی نیست.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · سررسید $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'وظیفه‌ای وجود ندارد.';

  @override
  String get checklistFieldCategory => 'دسته';

  @override
  String get checklistFieldDescription => 'توضیح';

  @override
  String get checklistFieldOffsetHelper =>
      'مثلاً ‎-۱۴ = ۱۴ روز زودتر، ۷ = بعدتر';

  @override
  String get checklistFieldOffsetLabel => 'روز نسبت به روز اسباب‌کشی';

  @override
  String get checklistFieldTitle => 'عنوان *';

  @override
  String get checklistNoMovingDay =>
      'روز اسباب‌کشی تعیین نشده است — مهلت‌ها بدون تاریخ نشان داده می‌شوند. روز اسباب‌کشی را در اسباب‌کشی وارد کنید.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · فاصله $daysString روز';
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

    return 'پیشرفت: $doneString از $totalString';
  }

  @override
  String get checklistTitle => 'چک‌لیست';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'خطا';

  @override
  String get commonGenericError =>
      'متأسفانه انجام نشد. لطفاً دوباره تلاش کنید.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation ناموفق بود.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation ناموفق بود: $detail';
  }

  @override
  String get commonRetry => 'تلاش دوباره';

  @override
  String get commonShowFullText => 'نمایش متن کامل';

  @override
  String get commonShowLess => 'نمایش کمتر';

  @override
  String commonSomethingWrong(String error) {
    return 'مشکلی پیش آمد.\n$error';
  }

  @override
  String get composeAddPage => 'افزودن صفحه';

  @override
  String get composeCreateAndSave => 'ساختن PDF و ذخیره در گاوصندوق';

  @override
  String get composeCreateFailed => 'ساختن ناموفق بود';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحه',
      one: '۱ صفحه',
    );
    return 'PDF ساخته و در گاوصندوق ذخیره شد ($_temp0، SHA-256: $hash). از طریق فهرست اسناد در نمایشگر قابل بازکردن است.';
  }

  @override
  String get composeDeleteElement => 'حذف عنصر';

  @override
  String get composeDeletePage => 'حذف صفحه';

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
      other: '$countString عنصر',
      one: '۱ عنصر',
    );
    return 'صفحه $pageString با $_temp0 از ترکیب حذف می‌شود.';
  }

  @override
  String get composeDeletePageTitle => 'صفحه حذف شود؟';

  @override
  String get composeEditText => 'ویرایش متن';

  @override
  String get composeElementsHeading => 'عناصر صفحه (ترتیب ترسیم):';

  @override
  String get composeEnterTitle => 'لطفاً عنوانی وارد کنید.';

  @override
  String get composeExportExtra => 'خروجی اضافی PDF ساخته‌شده';

  @override
  String get composeExportExtraSaved => 'PDF به‌صورت اضافی ذخیره شد.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحه',
      one: '۱ صفحه',
    );
    return 'حدود $_temp0 از این قالب را با این اندازه قلم پر می‌کند';
  }

  @override
  String get composeFormatLabel => 'قالب:';

  @override
  String get composeFullTextExported => 'همیشه متن کامل خروجی گرفته می‌شود.';

  @override
  String get composeFullTextNote =>
      'همیشه متن کامل گرفته و خروجی می‌شود — این فیلد در متن طولانی فقط بخشی را نشان می‌دهد.';

  @override
  String get composeLandscape => 'افقی';

  @override
  String get composeMoveUpDraw => 'بالا بردن (روی آن ترسیم کن)';

  @override
  String get composeNewPdf => 'PDF جدید';

  @override
  String get composeNoElements => 'هنوز عنصری نیست — از بالا اضافه کنید.';

  @override
  String get composeOverflowWarning =>
      'هشدار: بلوک متن از لبه پایینی صفحه بیرون می‌زند. خروجی آن را همان‌طور که وارد شده ترسیم می‌کند — لطفاً موقعیت یا اندازه را بررسی کنید.';

  @override
  String get composePageBack => 'صفحه به عقب';

  @override
  String get composePageForward => 'صفحه به جلو';

  @override
  String get composePortrait => 'عمودی';

  @override
  String get composeRedo => 'انجام دوباره';

  @override
  String get composeTextBlock => 'بلوک متن';

  @override
  String get composeTextMultilineLabel => 'متن (چندخطی ممکن است)';

  @override
  String composeTextPreview(String preview) {
    return 'متن: $preview';
  }

  @override
  String get composeTitleInVault => 'عنوان در گاوصندوق';

  @override
  String get composeToggleVisibility =>
      'نمایش/پنهان (عناصر پنهان خروجی گرفته نمی‌شوند)';

  @override
  String get composeUndo => 'برگرداندن';

  @override
  String get composeWrapNote =>
      'متن در بلوک شکسته می‌شود. شکست قلم PDF هنگام خروجی معتبر است — پیش‌نمایش ممکن است اندکی متفاوت باشد.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خط شکسته',
      one: '۱ خط شکسته',
    );
    return 'حدود $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'ثبت هزینه';

  @override
  String get costsAddItem => 'افزودن قلم';

  @override
  String get costsAddLabel => 'هزینه';

  @override
  String costsBudget(String amount) {
    return 'بودجه: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'بودجه به‌اندازه $amount فراتر رفت';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (تفاوت: B − A)';
  }

  @override
  String get costsCompareLoading => 'در حال بارگذاری مقایسه …';

  @override
  String get costsCompareTitle => 'مقایسه سناریوها';

  @override
  String get costsCreate => 'ساختن';

  @override
  String get costsCreateScenario => 'ساختن سناریو';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'مورد «$title» حذف می‌شود.';
  }

  @override
  String get costsDeleteEntryTitle => 'مورد حذف شود؟';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'سناریوی «$name» با همه اقلامش حذف می‌شود.';
  }

  @override
  String get costsDeleteScenarioTitle => 'سناریو حذف شود؟';

  @override
  String get costsDeleteScenarioTooltip => 'حذف سناریو';

  @override
  String get costsEmpty =>
      'هنوز هزینه‌ای ثبت نشده است. هزینه‌های اسباب‌کشی را اینجا وارد کنید — با عکس رسید، اگر موجود است.';

  @override
  String get costsFieldAmount => 'مبلغ (هزینه)';

  @override
  String get costsFieldAmountPlain => 'مبلغ';

  @override
  String get costsFieldDate => 'تاریخ';

  @override
  String get costsFieldKind => 'نوع';

  @override
  String get costsFieldName => 'نام *';

  @override
  String get costsFieldTitle => 'عنوان *';

  @override
  String costsIncome(String amount) {
    return 'ورودی‌ها: $amount';
  }

  @override
  String get costsInvalidAmount => 'لطفاً مبلغ معتبری وارد کنید.';

  @override
  String get costsItemDeleteTooltip => 'حذف قلم';

  @override
  String get costsItemsError => 'اقلام بارگذاری نشدند.';

  @override
  String get costsLoading => 'در حال بارگذاری …';

  @override
  String get costsNoBudget =>
      'بودجه‌ای تعیین نشده است — در اسباب‌کشی بودجه وارد کنید تا نوار پیشرفت را ببینید.';

  @override
  String get costsNoReceipt => 'عکس رسید نیست';

  @override
  String get costsOnlyInA => 'فقط در A';

  @override
  String get costsOnlyInB => 'فقط در B';

  @override
  String get costsReceiptButton => 'رسید';

  @override
  String get costsReceiptPresent => 'عکس رسید موجود است';

  @override
  String get costsScenarioA => 'سناریو A';

  @override
  String get costsScenarioAlternative => 'سناریوی جایگزین';

  @override
  String get costsScenarioB => 'سناریو B';

  @override
  String get costsScenarioEstimate => 'برآورد هزینه';

  @override
  String get costsScenarioInvoice => 'فاکتور';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString سناریو',
      one: '۱ سناریو',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'مقایسه برآورد، فاکتور و جایگزین‌ها';

  @override
  String get costsScenariosTitle => 'سناریوهای هزینه';

  @override
  String get costsSumLabel => 'مجموع';

  @override
  String get costsTitle => 'هزینه‌ها و بودجه';

  @override
  String costsTotalExpenses(String amount) {
    return 'مجموع هزینه‌ها: $amount';
  }

  @override
  String get costsTotalLabel => 'کل';

  @override
  String get customRemindersBody =>
      'اعلان‌های محلی پیش از روز فسخ یا پایان قرارداد. خالی = یادآوری سفارشی نیست.';

  @override
  String get customRemindersEmpty => 'یادآوری سفارشی وجود ندارد.';

  @override
  String get customRemindersTitle => 'یادآوری‌های سفارشی';

  @override
  String get dashboardActiveMove => 'اسباب‌کشی فعال';

  @override
  String get dashboardBackupOld => 'آخرین پشتیبان بیش از ۳۰ روز پیش است';

  @override
  String get dashboardBackupWarning =>
      'بدون پشتیبان، در صورت گم‌شدن دستگاه داده‌هایتان از دست می‌رود. یک پشتیبان رمزگذاری‌شده .utvault بسازید.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'فسخ: $title';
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

    return 'چک‌لیست: $doneString از $totalString انجام شد';
  }

  @override
  String get dashboardLastHandover => 'آخرین تحویل';

  @override
  String dashboardMovingDay(String date) {
    return 'روز اسباب‌کشی: $date';
  }

  @override
  String get dashboardNextDeadlines => 'موعدهای مقرر بعدی';

  @override
  String get dashboardNoActiveMove => 'اسباب‌کشی فعالی نیست';

  @override
  String get dashboardNoActiveMoveHint =>
      'یک اسباب‌کشی بسازید تا از جعبه‌ها و چک‌لیست استفاده کنید.';

  @override
  String get dashboardNoBackupYet => 'هنوز پشتیبانی ساخته نشده است';

  @override
  String get dashboardNoDeadlines => 'موعد مقرری وجود ندارد.';

  @override
  String get dashboardNoHandover => 'هنوز تحویلی انجام نشده است';

  @override
  String get dashboardSignedSuffix => ' · امضا شد';

  @override
  String get dashboardTagline =>
      'همه‌چیز روی همین دستگاه — بدون حساب، بدون شبکه.';

  @override
  String get dashboardVaultCardText =>
      'اسناد، اشتراک‌ها با برآورد هزینه و کارت اضطراری را در زبانه گاوصندوق پیدا می‌کنید.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'سررسید در $daysString روز';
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
      other: 'مهلت گذشته است ($daysString روز پیش)',
      one: 'مهلت گذشته است (۱ روز پیش)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'سررسید امروز';

  @override
  String get deadlineTomorrow => 'سررسید فردا';

  @override
  String get defectsFirstRecorded => 'نخستین ثبت';

  @override
  String get defectsHeader => 'عیب‌ها در گذر زمان';

  @override
  String get defectsNoPhotos => 'عکسی نیست';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ثبت',
      one: '۱ ثبت',
    );
    return '$_temp0، نخست $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'عکس $date · هش $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'وضعیت اتاق: $condition · شدت: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'وضعیت اتاق‌ها در گذر زمان';

  @override
  String get defectsSeverityMajor => 'قابل‌توجه';

  @override
  String get defectsSeverityMinor => 'جزئی';

  @override
  String get defectsTimelineEmpty => 'عیبی در تحویل‌های این آپارتمان نیست.';

  @override
  String get defectsTimelineTitle => 'خط زمانی عیب‌ها';

  @override
  String get delete => 'حذف';

  @override
  String get depositAdd => 'ودیعه';

  @override
  String get depositAmountLabel => 'مبلغ ودیعه *';

  @override
  String get depositCreateTitle => 'ساختن ودیعه';

  @override
  String get depositDeadlineKindReturn => 'بازپرداخت ودیعه';

  @override
  String get depositDeadlineKindUtilities => 'صورت‌حساب هزینه‌های جانبی';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'مهلت‌های واردشده در اینجا از خود شما هستند. برنامه فقط یادآوری می‌کند — وضعیت حقوقی را بررسی نمی‌کند و مشاوره حقوقی نمی‌دهد.';

  @override
  String get depositDeadlinesOwnTitle => 'مهلت‌ها اطلاعات خودتان هستند';

  @override
  String depositDeleteMessage(String amount) {
    return 'مورد ودیعه به مبلغ $amount با پیوندهای اسنادش حذف می‌شود. خود اسناد پیوندشده در گاوصندوق می‌مانند.';
  }

  @override
  String get depositDeleteTitle => 'ودیعه حذف شود؟';

  @override
  String get depositDeleted => 'ودیعه حذف شد.';

  @override
  String get depositEditTitle => 'ویرایش ودیعه';

  @override
  String get depositEmpty =>
      'هنوز ودیعه‌ای ثبت نشده است.\nمبلغ، وضعیت پرداخت و مهلت‌هایتان را بسازید — برنامه به شما یادآوری می‌کند.';

  @override
  String depositHandoverLine(String address) {
    return 'تحویل: $address';
  }

  @override
  String get depositHint =>
      'توجه: مهلت‌ها اطلاعات خودتان هستند. برنامه فقط یادآوری می‌کند و مشاوره حقوقی نمی‌دهد.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'اسناد پیوندشده: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'اسناد پیوندشده گاوصندوق';

  @override
  String get depositMemoTitle => 'یادداشت ودیعه';

  @override
  String get depositNextDeadline => 'موعد مقرر بعدی';

  @override
  String get depositNoVaultDocs =>
      'سندی در گاوصندوق نیست. مثلاً ابتدا رسید ودیعه را در گاوصندوق بسازید.';

  @override
  String get depositNotSet => 'تعیین نشده';

  @override
  String get depositNotesLabel => 'یادداشت‌ها';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString روز دیرکرد',
      one: '۱ روز دیرکرد',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'مبلغ پرداخت‌شده (اختیاری)';

  @override
  String depositPaymentLine(String status) {
    return 'پرداخت: $status';
  }

  @override
  String get depositPaymentOpen => 'باز';

  @override
  String get depositPaymentPaid => 'کامل پرداخت شد';

  @override
  String get depositPaymentPartial => 'بخشی پرداخت شد';

  @override
  String get depositPaymentStatusLabel => 'وضعیت پرداخت';

  @override
  String get depositRemoveDeadline => 'حذف مهلت';

  @override
  String get depositReturnDueLabel => 'مهلت بازپرداخت (اطلاعات خودتان)';

  @override
  String depositReturnDueLine(String date) {
    return 'بازپرداخت تا: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'بازپرداخت: $status';
  }

  @override
  String get depositReturnOpen => 'باز';

  @override
  String get depositReturnPartial => 'بخشی بازپرداخت شد';

  @override
  String get depositReturnReturned => 'کامل بازپرداخت شد';

  @override
  String get depositReturnStatusLabel => 'وضعیت بازپرداخت';

  @override
  String get depositReturnWithheld => 'نگه داشته شد';

  @override
  String get depositReturnedAmountLabel => 'مبلغ بازپرداخت‌شده (اختیاری)';

  @override
  String get depositSaved => 'ودیعه ذخیره شد.';

  @override
  String depositTileTitle(String amount) {
    return 'ودیعه: $amount';
  }

  @override
  String get depositTitle => 'گاوصندوق ودیعه';

  @override
  String get depositUtilitiesDueLabel =>
      'مهلت صورت‌حساب هزینه‌های جانبی (اطلاعات خودتان)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'صورت‌حساب هزینه‌های جانبی تا: $date';
  }

  @override
  String get diffValueNo => 'خیر';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ردیف',
      one: '۱ ردیف',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'انتخاب‌شده';

  @override
  String get diffValueYes => 'بله';

  @override
  String get docAddTitle => 'افزودن سند';

  @override
  String get docAddedLabel => 'افزوده شد';

  @override
  String get docCategory => 'دسته';

  @override
  String get docContractEndLabel => 'پایان قرارداد / تاریخ انقضا';

  @override
  String docDeleteMessage(String title) {
    return 'سند «$title» و فایلش از گاوصندوق حذف می‌شوند.';
  }

  @override
  String get docDeleteTitle => 'سند حذف شود؟';

  @override
  String get docDocxSaved => 'سند ذخیره شد.';

  @override
  String get docDocxTextLevelText =>
      'متن تغییرکرده قالب‌بندی اولین بخش پاراگراف (Run) را می‌گیرد. جدول‌ها و تصاویر بدون تغییر می‌مانند، اما قابل ویرایش نیستند. پیش از ذخیره، برنامه نتیجه را با خواندن دوباره بررسی می‌کند.';

  @override
  String get docDocxTextLevelTitle => 'لایه متن سند Word';

  @override
  String get docDocxViewSubtitle =>
      'پاراگراف‌های سند نشان داده می‌شوند. از طریق «ویرایش متن» (نماد مداد در بالا) می‌توان متن پاراگراف‌ها را تغییر داد؛ جدول‌ها و تصاویر بدون تغییر می‌مانند، اما قابل ویرایش نیستند.';

  @override
  String get docDocxViewTitle => 'نمای متن سند Word';

  @override
  String get docEditImage => 'ویرایش تصویر';

  @override
  String get docEditInEditorTooltip => 'ویرایش در ویرایشگر';

  @override
  String get docEditMetadataTooltip => 'ویرایش فراداده';

  @override
  String get docEditText => 'ویرایش متن';

  @override
  String get docEditWordText => 'ویرایش متن Word';

  @override
  String get docEmptyDocument => '(سند خالی)';

  @override
  String get docEmptyParagraphHint =>
      'پاراگراف خالی — می‌توان اینجا متن وارد کرد';

  @override
  String get docExportAsDocx => 'خروجی به‌صورت DOCX';

  @override
  String get docExportAsMarkdown => 'خروجی به‌صورت Markdown';

  @override
  String get docExportAsPdf => 'خروجی به‌صورت PDF';

  @override
  String get docExportCancelled => 'خروجی لغو شد.';

  @override
  String get docExportOperation => 'خروجی';

  @override
  String docExportSaved(String fileName) {
    return 'خروجی ذخیره شد: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'خروجی به اشتراک گذاشته می‌شود: $fileName';
  }

  @override
  String get docExportTooltip => 'خروجی';

  @override
  String get docFallbackTitle => 'سند';

  @override
  String get docFileLoadFailed => 'فایل بارگذاری نشد';

  @override
  String get docFileReplaced => 'فایل جایگزین شد';

  @override
  String docFileReplacedWithSize(String size) {
    return 'فایل جایگزین شد: $size';
  }

  @override
  String get docFileSaved => 'فایل ذخیره شد.';

  @override
  String get docGuaranteeHint =>
      'توجه: تاریخ ضمانت اطلاعات/برآورد خودتان است. برنامه وضعیت حقوقی مورد خاص شما را نمی‌داند — این مشاوره حقوقی و مهلت بررسی‌شده نیست.';

  @override
  String get docGuaranteeUntilLabel =>
      'ضمانت پایان می‌یابد در (اطلاعات خودتان)';

  @override
  String get docImageCannotShow => 'تصویر نمایش داده نمی‌شود';

  @override
  String get docImageFallbackTitle => 'تصویر';

  @override
  String get docImageMissing => 'تصویر در پوشه برنامه گمشده است';

  @override
  String get docImageNotLoaded =>
      'این تصویر بارگذاری نمی‌شود (تصویر شبکه‌ای در برنامه نیست).';

  @override
  String get docImportAnyFile => 'واردکردن هر فایلی (فقط ذخیره/اشتراک‌گذاری)';

  @override
  String get docImportFileLabel => 'واردکردن فایل (PDF/تصویر/متن/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'فایل یک فایل متنی UTF-8 معتبر نیست و قابل ویرایش نیست.';

  @override
  String get docInvalidUtf8View =>
      'فایل یک فایل متنی UTF-8 معتبر نیست و قابل نمایش نیست.';

  @override
  String get docLinkCreateAction => 'پیوند';

  @override
  String get docLinkCreateTitle => 'ساختن پیوند';

  @override
  String get docLinkDeleteMessage =>
      'پیوند حذف می‌شود. خود اسناد در گاوصندوق می‌مانند.';

  @override
  String get docLinkDeleteTitle => 'پیوند حذف شود؟';

  @override
  String get docLinkDeleteTooltip => 'حذف پیوند';

  @override
  String get docLinkDeletedDocument => 'سند حذف‌شده';

  @override
  String get docLinkFab => 'پیوند';

  @override
  String get docLinkKindLabel => 'نوع';

  @override
  String get docLinkLabelHint => 'مثلاً الحاقیه شماره ۲';

  @override
  String get docLinkLabelOptional => 'عنوان (اختیاری)';

  @override
  String get docLinkLoadFailed => 'پیوندها بارگذاری نشدند';

  @override
  String get docLinkNoSecondDocument =>
      'هنوز سند دومی در گاوصندوق نیست که این سند با آن پیوند داده شود.';

  @override
  String get docLinkRelationCancellation => 'فسخ';

  @override
  String get docLinkRelationInvoice => 'فاکتور';

  @override
  String get docLinkRelationRelated => 'ارجاع دیگر';

  @override
  String get docLinkRelationSupplement => 'الحاقیه / ضمیمه';

  @override
  String get docLinkTargetLabel => 'ارجاع به سند';

  @override
  String get docLinksEmpty =>
      'هنوز پیوندی نیست.\nاین سند را مثلاً با الحاقیه‌اش، فسخ مربوط یا یک فاکتور پیوند دهید.';

  @override
  String get docLinksIncoming => 'ارجاع‌شده از سوی';

  @override
  String get docLinksIntro =>
      'درخت خانواده نشان می‌دهد کدام اسناد به هم مربوط‌اند — مثلاً قرارداد، الحاقیه، فسخ و فاکتور.';

  @override
  String get docLinksNotOpened =>
      'پیوندها باز نمی‌شوند — برنامه کاملاً آفلاین کار می‌کند.';

  @override
  String get docLinksOutgoing => 'ارجاع به';

  @override
  String get docLinksTitle => 'درخت خانواده قرارداد';

  @override
  String get docLinksTooltip => 'درخت خانواده قرارداد (پیوندها)';

  @override
  String get docLoadFailed => 'سند بارگذاری نشد';

  @override
  String get docMimeTypeLabel => 'نوع فایل';

  @override
  String get docModifiedLabel => 'آخرین تغییر';

  @override
  String get docNextPage => 'صفحه بعد';

  @override
  String get docNoChanges => 'تغییری نیست.';

  @override
  String get docNoPreviewSubtitle =>
      'فایل در گاوصندوق ذخیره شده است (با هش و اندازه) و می‌توان آن را به اشتراک گذاشت یا از طریق منوی اشتراک‌گذاری در برنامه دیگری باز کرد.';

  @override
  String get docNoPreviewTitle => 'برای این نوع فایل پیش‌نمایشی نیست';

  @override
  String get docNotFound => 'سند پیدا نشد.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'فسخ حداکثر تا: $deadline (پایان قرارداد: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'پیش از پایان قرارداد، در واحد انتخاب‌شده.';

  @override
  String get docNoticePeriodLabel => 'مهلت فسخ';

  @override
  String get docOcrHelper =>
      'متن سند را اینجا وارد کنید تا جستجوی تمام‌متن آن را پیدا کند. تشخیص خودکار متن (OCR) در نسخه بعدی می‌آید — به یک مدل همراه نیاز دارد، زیرا برنامه برای چنین قابلیت‌هایی از اینترنت استفاده نمی‌کند.';

  @override
  String get docOcrLabel => 'متن تشخیص‌داده‌شده (اختیاری)';

  @override
  String get docOpenInRichEditorTooltip => 'بازکردن در ویرایشگر متن غنی';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'صفحه $pageString از $totalString';
  }

  @override
  String get docPageRenderFailed => 'صفحه رندر نشد';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'پاراگراف $indexString';
  }

  @override
  String get docPrevPage => 'صفحه قبل';

  @override
  String get docPreview => 'پیش‌نمایش';

  @override
  String get docRawText => 'متن خام';

  @override
  String get docReminderActivate => 'فعال‌کردن یادآوری';

  @override
  String get docReminderSubtitle =>
      'اعلان محلی پیش از مهلت (پیش‌فرض ۱۴ و ۳ روز زودتر، در تنظیمات قابل تغییر). با همان پیش‌آگاهی‌ها برای تاریخ گارانتی و ضمانت هم اعمال می‌شود.';

  @override
  String get docRichReadError => 'سند متن غنی خوانده نشد.';

  @override
  String get docShareOpenOtherApp => 'اشتراک‌گذاری / بازکردن در برنامه دیگر';

  @override
  String get docShow => 'نمایش';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'اندازه';

  @override
  String get docStatusActive => 'فعال';

  @override
  String get docStatusArchived => 'بایگانی‌شده';

  @override
  String get docStatusCancelled => 'فسخ‌شده';

  @override
  String get docStatusHelper =>
      'اسناد فسخ‌شده و بایگانی‌شده دیگر یادآوری ایجاد نمی‌کنند.';

  @override
  String get docTableAddColumn => 'ستون';

  @override
  String get docTableAddRow => 'ردیف';

  @override
  String get docTableApply => 'اعمال';

  @override
  String get docTableCellHint => 'خانه';

  @override
  String get docTableEditTitle => 'ویرایش جدول';

  @override
  String get docTableFirstRowHeader => 'ردیف اول سربرگ است';

  @override
  String get docTableHeaderHint => 'سربرگ';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'حذف ستون $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'حذف ردیف $indexString';
  }

  @override
  String get docTextHint => 'متن سند';

  @override
  String get docTitleLabel => 'عنوان *';

  @override
  String get docTitlePlain => 'عنوان';

  @override
  String get docUnknown => 'ناشناخته';

  @override
  String get docWarrantyUntilLabel => 'گارانتی پایان می‌یابد در';

  @override
  String get done => 'تمام';

  @override
  String get edit => 'ویرایش';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نویسه',
      one: '۱ نویسه',
    );
    return '$_temp0 · همیشه متن کامل گرفته و خروجی می‌شود.';
  }

  @override
  String get editorConvertNote =>
      'متن به‌طور کامل گرفته و به‌صورت سند متن غنی جدید ذخیره می‌شود — اصل بدون تغییر می‌ماند.';

  @override
  String get editorDiscard => 'دور انداختن';

  @override
  String get editorDiscardBody => 'سند تغییر کرده است، اما ذخیره نشده است.';

  @override
  String get editorDiscardTitle => 'تغییرات دور انداخته شوند؟';

  @override
  String get editorEditDocument => 'ویرایش سند';

  @override
  String get editorEditTable => 'ویرایش جدول';

  @override
  String get editorExportDocx => 'خروجی به‌صورت DOCX';

  @override
  String get editorExportMarkdown => 'خروجی به‌صورت Markdown';

  @override
  String get editorExportOp => 'خروجی';

  @override
  String get editorExportPdf => 'خروجی به‌صورت PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'خروجی ذخیره شد: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'خروجی به اشتراک گذاشته می‌شود: $fileName';
  }

  @override
  String get editorExportTooltip => 'خروجی';

  @override
  String get editorFontHuge => 'بسیار بزرگ';

  @override
  String get editorFontLarge => 'بزرگ';

  @override
  String get editorFontMonospace => 'تک‌عرض';

  @override
  String get editorFontSerif => 'سریف';

  @override
  String get editorFontSmall => 'کوچک';

  @override
  String get editorImageMissing => 'تصویر در پوشه برنامه گمشده است';

  @override
  String get editorImageNotDisplayable => 'تصویر نمایش داده نمی‌شود';

  @override
  String get editorImageUnreadable => 'تصویر خوانده نشد';

  @override
  String get editorInsertImage => 'درج تصویر';

  @override
  String get editorInsertTable => 'درج جدول';

  @override
  String get editorKeepEditing => 'ادامه ویرایش';

  @override
  String get editorLinksOffline =>
      'پیوندها باز نمی‌شوند — برنامه کاملاً آفلاین کار می‌کند.';

  @override
  String get editorLoadFailed => 'سند بارگذاری نشد';

  @override
  String get editorNewDocument => 'سند جدید';

  @override
  String get editorNotRichText => 'این سند سند متن غنی نیست یا حذف شده است.';

  @override
  String get editorNotUtf8 =>
      'فایل یک فایل متنی UTF-8 معتبر نیست و قابل تبدیل نیست.';

  @override
  String get editorOpenInEditor => 'بازکردن در ویرایشگر';

  @override
  String get editorPlaceholder => 'متن بنویسید …';

  @override
  String get editorSaved => 'سند ذخیره شد.';

  @override
  String get editorSaving => 'در حال ذخیره …';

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

    return 'جدول $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'جدول خوانده نشد';

  @override
  String get editorTitleLabel => 'عنوان';

  @override
  String get emergencyAllergiesLabel => 'حساسیت‌ها / ناسازگاری‌ها';

  @override
  String get emergencyBloodTypeLabel => 'گروه خونی';

  @override
  String get emergencyContact1Label => 'مخاطب اضطراری ۱ (نام، تلفن)';

  @override
  String get emergencyContact2Label => 'مخاطب اضطراری ۲ (نام، تلفن)';

  @override
  String get emergencyContactsOnlySubject =>
      'کارت اضطراری — فقط مخاطبان اضطراری';

  @override
  String get emergencyContactsOnlyText =>
      'یک کارت کاهش‌یافته برای اشتراک‌گذاری می‌سازد که فقط نام و دو مخاطب اضطراری را دارد — بدون گروه خونی، بدون دارو، بدون اطلاعات بیمه.';

  @override
  String get emergencyContactsOnlyTitle => 'خروجی: فقط مخاطبان اضطراری';

  @override
  String get emergencyInsuranceLabel => 'بیمه درمانی';

  @override
  String get emergencyMedicationsLabel => 'داروها';

  @override
  String get emergencyNameLabel => 'نام';

  @override
  String get emergencyNotesLabel => 'نکات دیگر';

  @override
  String get emergencyPdfPreviewTab => 'پیش‌نمایش PDF';

  @override
  String get emergencyPolicyNumberLabel => 'شماره بیمه‌شده';

  @override
  String get emergencySaved => 'کارت اضطراری ذخیره شد.';

  @override
  String get emergencySensitiveText =>
      'کارت اضطراری شامل داده‌های سلامت است. روی دستگاه می‌ماند — PDF را فقط آگاهانه با افراد مورد اعتماد به اشتراک بگذارید.';

  @override
  String get emergencySensitiveTitle => 'داده‌های حساس';

  @override
  String get emergencyShareContactsOnly =>
      'اشتراک‌گذاری فقط مخاطبان اضطراری به‌صورت PDF';

  @override
  String get emergencySharePdfTooltip => 'اشتراک‌گذاری PDF';

  @override
  String get emergencyTitle => 'کارت اضطراری';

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

    return 'پشتیبان از نسخه جدیدتری از برنامه است (طرح $backupVersionString، پشتیبانی‌شده: $supportedVersionString). لطفاً ابتدا برنامه را به‌روز کنید.';
  }

  @override
  String get errCropEmpty => 'ناحیه برش خالی است.';

  @override
  String get errDocxInvalidZip => 'فایل یک DOCX معتبر نیست (ZIP خراب است).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'فایل یک DOCX معتبر نیست ($entry وجود ندارد).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'پاراگراف $indexString وجود ندارد ($totalString پاراگراف).';
  }

  @override
  String get errDocxUnreadable => 'سند DOCX خوانده نشد.';

  @override
  String get errDocxValidationCountChanged =>
      'اعتبارسنجی ناموفق بود: تعداد پاراگراف‌ها تغییر کرده است.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'اعتبارسنجی ناموفق بود: پاراگراف $indexString درست نوشته نشده است.';
  }

  @override
  String get errElementOutsidePage => 'یک عنصر بیرون از صفحه قرار دارد.';

  @override
  String get errElementSizeInvalid => 'یک عنصر اندازه معتبری ندارد.';

  @override
  String get errFontSizePositive => 'اندازه قلم باید بزرگ‌تر از ۰ باشد.';

  @override
  String get errHandoverNotSigned => 'این تحویل امضا نشده است.';

  @override
  String get errImageAspectInvalid => 'نسبت ابعاد تصویر نامعتبر است.';

  @override
  String get errImageUnreadable => 'تصویر خوانده نشد (قالب ناشناخته یا خراب).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'بررسی یکپارچگی ناموفق بود: $countString عکس با هش ذخیره‌شده مطابقت ندارند. صورت‌جلسه امضا نمی‌شود.';
  }

  @override
  String get errLinkCycle =>
      'این پیوند یک چرخه در درخت خانواده قرارداد ایجاد می‌کند و به همین دلیل رد می‌شود.';

  @override
  String get errLinkDocumentsMissing =>
      'هر دو سند پیوند باید در گاوصندوق وجود داشته باشند.';

  @override
  String get errLinkDuplicate => 'این پیوند از قبل وجود دارد.';

  @override
  String get errLinkSelfReference => 'یک سند نمی‌تواند به خودش ارجاع دهد.';

  @override
  String get errLinkUnknownRelation => 'نوع پیوند ناشناخته است.';

  @override
  String get errMergeMinTwo => 'برای ادغام حداقل ۲ PDF لازم است.';

  @override
  String get errNoPagesToMerge => 'صفحه‌ای برای ادغام نیست.';

  @override
  String get errNoRedactAreas => 'ناحیه‌ای برای سیاه‌کردن مشخص نشده است.';

  @override
  String get errPageSizeInvalid => 'اندازه صفحه نامعتبر است.';

  @override
  String get errPasswordTooShort => 'گذرواژه باید حداقل ۱۰ نویسه باشد.';

  @override
  String get errSelectArea => 'لطفاً حداقل یک بخش را انتخاب کنید.';

  @override
  String get errSelectObjects => 'لطفاً حداقل یک شیء را انتخاب کنید.';

  @override
  String get errSignatureNameRequired => 'لطفاً نامی برای امضا وارد کنید.';

  @override
  String get errVaultAuth => 'گذرواژه اشتباه است یا فایل آسیب دیده است.';

  @override
  String get errVaultChecksumMismatch =>
      'جمع کنترلی محتوای پشتیبان مطابقت ندارد.';

  @override
  String get errVaultContentDamaged => 'محتوای پشتیبان آسیب دیده است.';

  @override
  String get errVaultFileTooShort =>
      'فایل برای یک پشتیبان .utvault خیلی کوتاه است.';

  @override
  String get errVaultHeaderDamaged => 'سربرگ پشتیبان آسیب دیده است.';

  @override
  String get errVaultInvalidFile => 'فایل .utvault معتبری نیست.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'نسخه قالب ناشناخته $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'روش KDF ناشناخته: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'شغل و درخواست کار';

  @override
  String get galleryAreaHousing => 'مسکن و تحویل';

  @override
  String get galleryAreaLegal => 'حقوق و وکالت‌نامه‌ها';

  @override
  String get galleryAreaMoney => 'پول و کسب‌وکار';

  @override
  String get galleryAreaMoving => 'اسباب‌کشی';

  @override
  String get galleryAreaOther => 'سایر';

  @override
  String get galleryAreaPrivate => 'خصوصی و جشن‌ها';

  @override
  String get galleryAreaTerminations => 'فسخ‌ها';

  @override
  String get galleryAreaWork => 'کار و سازماندهی';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» حذف می‌شود. PDF ذخیره‌شده در گاوصندوق آنجا می‌ماند.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'سند حذف شود؟';

  @override
  String get galleryDeleteDocumentTooltip => 'حذف سند';

  @override
  String get galleryDeleteDraftTitle => 'پیش‌نویس حذف شود؟';

  @override
  String get galleryDeleteDraftTooltip => 'حذف پیش‌نویس';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» حذف می‌شود. پیش‌نویس‌های ذخیره‌شده می‌مانند، اما بدون بسته دیگر باز نمی‌شوند.';
  }

  @override
  String get galleryDeletePackageTitle => 'بسته حذف شود؟';

  @override
  String get galleryDeletePackageTooltip => 'حذف بسته واردشده';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString طرح',
      one: '۱ طرح',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · طرح: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'سند حذف شد.';

  @override
  String get galleryHtmlTemplate => 'الگوی HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF در گاوصندوق';

  @override
  String get galleryImportRejected => 'واردکردن رد شد';

  @override
  String galleryImportSuccess(String title) {
    return 'الگوی «$title» وارد و بررسی شد.';
  }

  @override
  String get galleryImportZip => 'واردکردن بسته الگوی خودتان (ZIP)';

  @override
  String get galleryImportedPackage => 'بسته واردشده';

  @override
  String get galleryInVaultSuffix => ' · در گاوصندوق ذخیره شد';

  @override
  String get galleryIntro =>
      'ابتدا یک طرح انتخاب کنید، سپس فرم را پر کنید — متن پس از آن آزادانه قابل ویرایش است. همه‌چیز به‌صورت آفلاین روی همین دستگاه می‌ماند. موارد با نشان HTML الگوهای موتور HTML محلی هستند (فرم، ویرایش مستقیم و حالت چاپ سیاه‌وسفید).';

  @override
  String get galleryLoadError => 'خطا هنگام بارگذاری';

  @override
  String get galleryLoadFailed => 'الگوها بارگذاری نشدند';

  @override
  String get galleryMyDocuments => 'اسناد من';

  @override
  String get galleryMyHtmlDrafts => 'پیش‌نویس‌های HTML من';

  @override
  String get galleryNoDocuments =>
      'هنوز سندی نیست. در بالا یک الگو انتخاب کنید تا اولین را بسازید.';

  @override
  String get galleryTitle => 'الگوها و طرح‌ها';

  @override
  String get handoverAddressLabel => 'نشانی آپارتمان *';

  @override
  String get handoverAddressRequired => 'لطفاً نشانی وارد کنید';

  @override
  String get handoverClose => 'بستن';

  @override
  String get handoverCompareBanner =>
      'گزارش اتاق‌ها و عیب‌های ورود را با این خروج مقایسه می‌کند و هزینه‌های تعمیر عیب‌های جدید را با ودیعه تسویه می‌کند (دفتر، بخش ودیعه).';

  @override
  String get handoverCompareFailed => 'مقایسه ناموفق بود';

  @override
  String get handoverCompareNoMoveIn =>
      'برای این تحویل خروج، تحویل ورودی پیدا نشد (همان اسباب‌کشی یا همان نشانی). لطفاً ابتدا تحویل ورود را ثبت کنید.';

  @override
  String get handoverCompareSubtitle =>
      'مقایسه ورود با خروج، تسویه هزینه‌های تعمیر با ودیعه (PDF)';

  @override
  String get handoverCompareTitle => 'مقایسه + ودیعه';

  @override
  String get handoverDateLabel => 'تاریخ تحویل';

  @override
  String handoverDeleteMessage(String address) {
    return 'تحویل «$address» با همه اتاق‌ها، عیب‌ها، عکس‌ها، قرائت کنتورها و کلیدها برای همیشه حذف می‌شود. این کار قابل برگشت نیست.';
  }

  @override
  String get handoverDeleteTitle => 'تحویل حذف شود؟';

  @override
  String get handoverDepositSubtitle =>
      'مبلغ، وضعیت پرداخت/بازپرداخت، مهلت‌های خودتان و اسناد پیوندشده';

  @override
  String get handoverDeviationsText =>
      'این مؤلفه‌ها دیگر با وضعیت هنگام امضا مطابقت ندارند. روی یک مؤلفه بزنید تا به آن نقطه بروید:';

  @override
  String get handoverDeviationsTitle => 'تفاوت پیدا شد';

  @override
  String get handoverEditTitle => 'ویرایش تحویل';

  @override
  String handoverHashChanges(String hash) {
    return 'هش: $hash\nتغییرات فقط به‌صورت نسخه جدید ممکن است.';
  }

  @override
  String get handoverKeysSubtitle => 'نوع، تعداد، برچسب، تحویل داده شد بله/خیر';

  @override
  String get handoverLandlordLabel => 'موجر';

  @override
  String get handoverLandlordSubtitle =>
      'تأییدیه یک‌طرفه برای ثبت نشانی در اداره امور شهروندان، از پیش پرشده از داده‌های صورت‌جلسه (PDF)';

  @override
  String get handoverLandlordTitle => 'تأییدیه سکونت از سوی موجر';

  @override
  String get handoverLedgerSubtitle =>
      'دفتر محلی — بدون حساب، بدون نیاز به IBAN';

  @override
  String get handoverLedgerTitle => 'ودیعه و اجاره';

  @override
  String get handoverListEmpty =>
      'هنوز تحویلی نیست.\nاولین تحویل را بسازید — اتاق‌ها، کنتورها و کلیدها گام‌به‌گام ثبت می‌شوند.';

  @override
  String get handoverListTitle => 'تحویل‌ها';

  @override
  String get handoverLockedText =>
      'این تحویل دیگر قابل تغییر نیست. برای اصلاح، لطفاً نسخه جدید بسازید.';

  @override
  String get handoverMeterCourseSubtitle =>
      'قرائت‌ها به تفکیک کنتور در همه تحویل‌ها، با تفاوت‌های مصرف و نمودار';

  @override
  String get handoverMetersSubtitle =>
      'برق، گاز، آب، گرمایش — با بررسی باورپذیری';

  @override
  String get handoverMoveIn => 'تحویل گرفتن (ورود)';

  @override
  String get handoverMoveOut => 'تحویل دادن (خروج)';

  @override
  String get handoverNew => 'تحویل';

  @override
  String get handoverNewTitle => 'تحویل جدید';

  @override
  String get handoverNewVersionSubtitle =>
      'همه محتوا را در یک تحویل جدید و قابل ویرایش کپی می‌کند؛ نسخه قدیمی بدون تغییر می‌ماند.';

  @override
  String get handoverNewVersionTitle => 'ساختن نسخه جدید';

  @override
  String get handoverNoAddress => '(بدون نشانی)';

  @override
  String get handoverNoHandoverYet => 'هنوز تحویلی وجود ندارد.';

  @override
  String get handoverNoPreset => 'پیش‌تنظیمی نیست — اتاق‌های استاندارد';

  @override
  String get handoverNotFound => 'تحویل پیدا نشد.';

  @override
  String get handoverNotesLabel => 'یادداشت‌ها';

  @override
  String get handoverOpenHtmlTemplate =>
      'بازکردن به‌صورت الگوی HTML (با خروجی سیاه‌وسفید)';

  @override
  String get handoverOpenStatus => 'باز';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'هشدار: $countString عکس با هش ذخیره‌شده مطابقت ندارند یا گمشده‌اند.',
      one: 'هشدار: ۱ عکس با هش ذخیره‌شده مطابقت ندارد یا گمشده است.',
    );
    return '$_temp0 صورت‌جلسه در این وضعیت تغییرنکرده محسوب نمی‌شود.';
  }

  @override
  String get handoverPdfLockedNote =>
      'این تحویل امضا و قفل شده است. الگو سندی جدید می‌سازد؛ اصل بدون تغییر می‌ماند.';

  @override
  String get handoverPdfRecheck => 'بررسی دوباره';

  @override
  String get handoverPdfSubtitle =>
      'ساختن، بررسی و اشتراک‌گذاری (با زنجیره هش)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'صورت‌جلسه تحویل – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF صورت‌جلسه';

  @override
  String get handoverPdfUnsignedBanner =>
      'این تحویل هنوز امضا نشده است. PDF عبارت «امضا نشده» و بدون زنجیره هش را نشان می‌دهد.';

  @override
  String get handoverPresetAdd => 'پیش‌تنظیم';

  @override
  String get handoverPresetChooseHandover => 'انتخاب تحویل';

  @override
  String get handoverPresetCreate => 'ساختن';

  @override
  String get handoverPresetCreateTitle => 'ساختن پیش‌تنظیم';

  @override
  String handoverPresetCreated(String name) {
    return 'پیش‌تنظیم «$name» ساخته شد.';
  }

  @override
  String get handoverPresetDefaultName => 'پیش‌تنظیم';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'پیش‌تنظیم «$name» حذف می‌شود. تحویل‌های ساخته‌شده بدون تغییر می‌مانند.';
  }

  @override
  String get handoverPresetDeleteTitle => 'پیش‌تنظیم حذف شود؟';

  @override
  String get handoverPresetEditTitle => 'ویرایش پیش‌تنظیم';

  @override
  String get handoverPresetFromHandover => 'ساختن از تحویل';

  @override
  String get handoverPresetFromSubtitle =>
      'به‌عهده‌گرفتن اتاق‌ها و کنتورهای یک تحویل';

  @override
  String get handoverPresetHelper =>
      'اتاق‌ها و کنتورهای تحویل جدید را از پیش پر می‌کند';

  @override
  String get handoverPresetLabel => 'پیش‌تنظیم آپارتمان (اختیاری)';

  @override
  String get handoverPresetManual => 'ساختن دستی';

  @override
  String get handoverPresetManualSubtitle => 'واردکردن نام و اتاق‌ها';

  @override
  String get handoverPresetMetersKept =>
      'کنتورهای پیش‌تنظیم حفظ می‌شوند. ساده‌ترین راه تغییر کنتورها «ساختن از تحویل» است.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString کنتور',
      one: '۱ کنتور',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'پیش‌تنظیم: $address';
  }

  @override
  String get handoverPresetNameLabel => 'نام پیش‌تنظیم';

  @override
  String get handoverPresetNameRequired => 'لطفاً نامی وارد کنید.';

  @override
  String get handoverPresetNameStarLabel => 'نام *';

  @override
  String get handoverPresetNameTitle => 'نام‌گذاری پیش‌تنظیم';

  @override
  String get handoverPresetRoomsHint => 'آشپزخانه\nحمام\nراهرو';

  @override
  String get handoverPresetRoomsLabel => 'اتاق‌ها (یکی در هر خط)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString اتاق',
      one: '۱ اتاق',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'هنوز پیش‌تنظیمی نیست.\nیک پیش‌تنظیم بسازید یا از یک تحویل موجود بسازید — تحویل‌های جدید آنگاه با یک لمس از پیش پر می‌شوند.';

  @override
  String get handoverPresetsTitle => 'پیش‌تنظیم‌های آپارتمان';

  @override
  String get handoverRoomsSubtitle => 'بررسی اتاق‌به‌اتاق، ثبت عیب‌ها با عکس';

  @override
  String get handoverSaving => 'در حال ذخیره …';

  @override
  String get handoverSignedLocked => 'امضا و قفل شد';

  @override
  String get handoverSignedStatus => 'امضا شد';

  @override
  String get handoverTenantLabel => 'مستأجر';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'مستأجر: $tenant · موجر: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'سابقه شواهد همه عیب‌های این آپارتمان در ورود و خروج';

  @override
  String get handoverTitle => 'تحویل';

  @override
  String get handoverVerifyMismatchLegacy =>
      'تفاوت پیدا شد: داده‌های ذخیره‌شده دیگر با هش صورت‌جلسه مطابقت ندارند. برای این تحویل هش مؤلفه‌ای وجود ندارد (داده قدیمی)، بنابراین نقطه را نمی‌توان دقیق‌تر تعیین کرد.';

  @override
  String get handoverVerifyOperation => 'بررسی';

  @override
  String get handoverVerifySubtitle =>
      'محاسبه دوباره و مقایسه زنجیره هش و هش‌های عکس';

  @override
  String get handoverVerifySuccess => 'بررسی موفق بود: زنجیره هش مطابقت دارد.';

  @override
  String get handoverVerifyTitle => 'بررسی صورت‌جلسه';

  @override
  String get healthAuditFailedFallback => 'ممیزی اجرا نشد.';

  @override
  String get healthDeleteAction => 'حذف …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString فایل بدون رکورد پایگاه داده برای همیشه حذف می‌شوند:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nاین کار قابل برگشت نیست.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… و $countString مورد دیگر';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'ابتدا فایل‌ها را فهرست می‌کند و فقط پس از تأیید صریح شما در گفتگو حذف می‌کند.';

  @override
  String get healthDeleteOrphansTitle => 'فایل‌های یتیم حذف شوند؟';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حذف فایل‌های یتیم ($countString)';
  }

  @override
  String get healthDeletePermanently => 'حذف دائمی';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فایل یتیم حذف شدند.',
      one: '۱ فایل یتیم حذف شد.',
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

    return '$deletedString حذف شد، $failedString حذف نشد.';
  }

  @override
  String get healthNoResult => 'نتیجه ممیزی در دسترس نیست.';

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

    return '$okString سالم · $warningsString هشدار · $errorsString خطا. ممیزی فقط خواندنی است و چیزی را تغییر نمی‌دهد.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'نتیجه کلی: $label';
  }

  @override
  String get healthRepairNote =>
      'فقط با اقدام صریح شما — خود ممیزی چیزی را تعمیر یا حذف نمی‌کند.';

  @override
  String get healthRepairSection => 'اقدام‌های تعمیر';

  @override
  String get healthRerunTooltip => 'اجرای دوباره ممیزی';

  @override
  String get healthRescheduleAction => 'برنامه‌ریزی دوباره';

  @override
  String get healthRescheduleFailedFallback =>
      'یادآوری‌ها دوباره برنامه‌ریزی نشدند. لطفاً دوباره تلاش کنید.';

  @override
  String get healthRescheduleSubtitle =>
      'همه یادآوری‌ها را از موجودی فعلی داده‌ها دوباره برنامه‌ریزی می‌کند (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'یادآوری‌ها دوباره برنامه‌ریزی شدند. توجه: خطاهای افزونه اعلان‌ها توسط همگام‌سازی یادآوری به‌صورت داخلی ثبت می‌شوند و به‌صورت استثنا ارسال نمی‌شوند — بنابراین خطای خاموش افزونه را نمی‌توان در اینجا به‌صورت جداگانه نشان داد.';

  @override
  String get healthRescheduleTitle => 'برنامه‌ریزی دوباره یادآوری‌ها';

  @override
  String get healthStatusOk => 'سالم';

  @override
  String get healthStatusWarning => 'هشدار';

  @override
  String get healthTitle => 'ممیزی سلامت و حفاظت';

  @override
  String get htmlAddRow => 'افزودن ردیف';

  @override
  String get htmlBack => 'بازگشت';

  @override
  String get htmlBlockDivider => 'خط جداکننده';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'عنوان $levelString';
  }

  @override
  String get htmlBlockList => 'فهرست';

  @override
  String get htmlBlockNotEditable =>
      'این نوع بلوک در فرم نگهداری می‌شود و اینجا فقط قابل جابه‌جایی یا حذف است.';

  @override
  String get htmlBlockPageBreak => 'شکست صفحه';

  @override
  String get htmlBlockParagraph => 'پاراگراف';

  @override
  String get htmlBlockSignature => 'امضا';

  @override
  String get htmlBlockTable => 'جدول';

  @override
  String get htmlBlocksStale =>
      'فرم تغییر کرده است. بلوک‌های زیر هنوز وضعیت قدیمی‌اند.';

  @override
  String get htmlBwDescription =>
      'سیاه‌وسفید سخت: متن مشکی خالص، سطوح سفید (سربرگ جدول خاکستری روشن)، خطوط مشکی — برای چاپ تمیز و پرکردن دستی.';

  @override
  String get htmlBwMode => 'سیاه‌وسفید (چاپ)';

  @override
  String get htmlChangeKindChanged => 'تغییر کرد';

  @override
  String get htmlChangeKindNew => 'جدید';

  @override
  String get htmlChangeKindRemoved => 'حذف شد';

  @override
  String get htmlClose => 'بستن';

  @override
  String get htmlColorDescription =>
      'پیش‌نمایش رنگی مانند طرح الگو. برای چاپ روی چاپگرهای سیاه‌وسفید حالت سیاه‌وسفید ارزشمند است.';

  @override
  String get htmlColorMode => 'رنگ';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'ستون $numberString';
  }

  @override
  String get htmlCompleteTitle => 'لطفاً هنوز کامل کنید';

  @override
  String get htmlCreate => 'ساختن';

  @override
  String get htmlDateFormatHint => 'DD.MM.YYYY';

  @override
  String get htmlDeleteBlock => 'حذف بلوک';

  @override
  String get htmlDeleteRow => 'حذف ردیف';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• بلوک متن $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'این پیش‌نویس با الگوی خالی متفاوت است:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'تغییرات نسبت به الگو';

  @override
  String get htmlDirectHint =>
      'روی یک بلوک بزنید تا متنش را تغییر دهید. عنوان‌ها را می‌توان به پاراگراف تبدیل کرد و برعکس؛ بلوک‌ها را می‌توان جابه‌جا، حذف و دوباره درج کرد.';

  @override
  String get htmlDocumentTitleLabel => 'عنوان سند';

  @override
  String get htmlDraftNotFound => 'این پیش‌نویس پیدا نشد.';

  @override
  String get htmlDraftSaved => 'پیش‌نویس ذخیره شد.';

  @override
  String get htmlEditListTitle => 'ویرایش فهرست';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'ویرایش ردیف $numberString';
  }

  @override
  String get htmlEditTableTitle => 'ویرایش جدول';

  @override
  String get htmlEditTextTitle => 'ویرایش متن';

  @override
  String get htmlExportAnyway => 'به هر حال خروجی بگیر';

  @override
  String get htmlInsertBlock => 'درج بلوک';

  @override
  String get htmlKindLabel => 'نوع';

  @override
  String get htmlLegalHint =>
      'کمک نگارشی این برنامه — مشاوره حقوقی نیست. مهلت‌ها و الزامات شکلی از قرارداد و قانون ناشی می‌شوند.';

  @override
  String get htmlListHint => 'یک مورد در هر خط';

  @override
  String htmlLoadFailed(String error) {
    return 'الگو بارگذاری نشد.\n$error';
  }

  @override
  String get htmlMenuExport => 'خروجی PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'ساختن پوشه درخواست کار';

  @override
  String get htmlMenuPreview => 'پیش‌نمایش PDF';

  @override
  String get htmlMenuShare => 'اشتراک‌گذاری PDF';

  @override
  String get htmlMenuVault => 'ذخیره PDF در گاوصندوق';

  @override
  String get htmlModeDesign => 'طرح و سیاه‌وسفید';

  @override
  String get htmlModeDirect => 'مستقیم';

  @override
  String get htmlModeForm => 'فرم';

  @override
  String get htmlMoveDown => 'پایین بردن';

  @override
  String get htmlMoveUp => 'بالا بردن';

  @override
  String get htmlNewHeading => 'عنوان جدید';

  @override
  String get htmlNewParagraph => 'پاراگراف جدید';

  @override
  String get htmlNoRows => 'هنوز ردیفی نیست.';

  @override
  String get htmlNoSignatureHint =>
      'امضای ذخیره‌شده‌ای نیست — یک خط چاپ می‌شود. امضاها را در گاوصندوق مدیریت می‌کنید.';

  @override
  String htmlPackageChanged(String versions) {
    return 'این الگو از آخرین ذخیره این پیش‌نویس تغییر کرده است$versions. پیش‌نویس شما بدون تغییر می‌ماند — فیلدهای جدید یا تغییرکرده الگو ممکن است اینجا دیده نشوند. ذخیره‌کردن این یادداشت را بازنشانی می‌کند.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (پیش‌نویس: نسخه $draftVersion، الگو: نسخه $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'انتخاب تاریخ';

  @override
  String get htmlPortfolioBuildTitle => 'ساختن پوشه درخواست کار';

  @override
  String get htmlPortfolioBuilding => 'در حال ساختن …';

  @override
  String get htmlPortfolioCertificates => 'گواهی‌ها از گاوصندوق';

  @override
  String get htmlPortfolioCoverLetterLabel => 'نامه پوششی (پیش‌نویس)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'برگ جلد (پیش‌نویس)';

  @override
  String get htmlPortfolioCreate => 'ساختن پوشه';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'پوشه در گاوصندوق است ($pagesString صفحه):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'پوشه درخواست کار ساخته شد';

  @override
  String get htmlPortfolioImage => 'تصویر';

  @override
  String get htmlPortfolioIntro =>
      'ترتیب: برگ جلد، نامه پوششی، این رزومه، سپس گواهی‌ها. گواهی‌ها به‌صورت صفحه‌های PDF (متن حفظ می‌شود) یا صفحه‌های تصویری گرفته می‌شوند — قالب‌های دیگر (مثلاً DOCX) قابل جاسازی نیستند و برای انتخاب در دسترس نیستند.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'انتخاب بارگذاری نشد.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'سند PDF یا تصویری در گاوصندوق نیست.';

  @override
  String get htmlPortfolioNone => '— هیچ‌کدام —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString صفحه',
      one: '• $label — ۱ صفحه',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nگرفته نشد:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'الگوی «$id» وجود ندارد.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'پوشه درخواست کار — $title';
  }

  @override
  String get htmlRegenerate => 'ساختن دوباره';

  @override
  String get htmlRow => 'ردیف';

  @override
  String get htmlSaveDraftTooltip => 'ذخیره پیش‌نویس';

  @override
  String get htmlSignatureHint =>
      'امضای ذخیره‌شده انتخاب کنید یا یک خط چاپ کنید.';

  @override
  String get htmlSignatureLineOption => 'خط (بدون تصویر امضا)';

  @override
  String get htmlStayHere => 'اینجا بمان';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'سربرگ: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'الگو پیدا نشد.';

  @override
  String get htmlTemplateTitle => 'الگو';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'الگوی «$id» دیگر در دسترس نیست.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'نکات درباره الگو: $warnings';
  }

  @override
  String get htmlTextLabel => 'متن';

  @override
  String get htmlUnderstood => 'متوجه شدم';

  @override
  String get htmlVaultSavedText =>
      'PDF اکنون در گاوصندوق است و می‌توان آنجا با ابزارهای PDF بیشتر ویرایشش کرد (ادغام، امضا، مدیریت صفحه‌ها، سیاه‌کردن).';

  @override
  String get htmlVaultSavedTitle => 'در گاوصندوق ذخیره شد';

  @override
  String get htmlViewInVault => 'مشاهده در گاوصندوق';

  @override
  String get imageApplyCrop => 'اعمال برش';

  @override
  String get imageClearStrokes => 'پاک‌کردن حرکت‌ها';

  @override
  String get imageCrop => 'برش';

  @override
  String get imageDoneSave => 'تمام — ذخیره';

  @override
  String get imageDragHint => 'ناحیه را با انگشت یا ماوس بکشید.';

  @override
  String get imageDraw => 'ترسیم';

  @override
  String get imageDrawHint => 'با انگشت یا ماوس روی تصویر بکشید (قرمز).';

  @override
  String get imageEditTitle => 'ویرایش تصویر';

  @override
  String get imageLoadFailed => 'تصویر بارگذاری نشد';

  @override
  String get imageNoChanges => 'تغییری نیست.';

  @override
  String get imageReplace => 'جایگزینی';

  @override
  String get imageReplaced => 'تصویر جایگزین شد.';

  @override
  String get imageRotate => 'چرخاندن';

  @override
  String get imageSaveAsNew => 'ذخیره به‌صورت فایل جدید';

  @override
  String get imageSaveBody =>
      'ذخیره به‌صورت فایل جدید سندی جدید در گاوصندوق می‌سازد و اصل بدون تغییر می‌ماند. جایگزینی اصل را به‌طور برگشت‌ناپذیر بازنویسی می‌کند.';

  @override
  String get imageSaveTitle => 'ذخیره تصویر ویرایش‌شده';

  @override
  String get imageSavedAsNew => 'به‌صورت سند جدید ذخیره شد.';

  @override
  String get imageSaving => 'در حال ذخیره …';

  @override
  String get imageStrokeLabel => 'حرکت:';

  @override
  String get imageStrokeMedium => 'متوسط';

  @override
  String get imageStrokeThick => 'ضخیم';

  @override
  String get imageStrokeThin => 'نازک';

  @override
  String imageTitleEdited(String title) {
    return '$title (ویرایش‌شده)';
  }

  @override
  String get inventoryCsvExported => 'CSV خروجی گرفته شد.';

  @override
  String get inventoryCsvTooltip => 'خروجی به‌صورت CSV';

  @override
  String get inventoryExportCancelled => 'خروجی لغو شد.';

  @override
  String get inventoryHtmlTooltip =>
      'بازکردن به‌صورت الگوی HTML (موجودی و چک‌لیست، چاپ سیاه‌وسفید)';

  @override
  String inventoryIntro(String title) {
    return 'موجودی «$title» با ارزش‌های برآوردی — برای بیمه اثاثیه منزل یا بیمه اسباب‌کشی. این مقادیر برآوردهای شما هستند، نه ارزیابی.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString کالا',
      one: '۱ کالا',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'در حال بارگذاری …';

  @override
  String get inventoryNoBoxes => 'جعبه‌ای وجود ندارد.';

  @override
  String get inventoryOverview => 'نمای کلی';

  @override
  String get inventoryPdfPreview => 'پیش‌نمایش PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'موجودی و چک‌لیست – $title';
  }

  @override
  String get inventoryTitle => 'موجودی بیمه';

  @override
  String get keysAdd => 'کلید';

  @override
  String get keysAddTitle => 'افزودن کلید';

  @override
  String get keysAllHandedOver =>
      'همه کلیدها به‌عنوان تحویل‌داده‌شده علامت خورده‌اند — هیچ‌کدام برای تحویل بعدی گمشده نیست.';

  @override
  String keysDeleteMessage(String type) {
    return 'مورد «$type» حذف می‌شود.';
  }

  @override
  String get keysDeleteTitle => 'مورد کلید حذف شود؟';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'تحویل بعدی کلید – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'ثبت کلیدهای گمشده (تحویل‌نشده) به‌عنوان تحویل بعدی (الگوی HTML، PDF)';

  @override
  String get keysDeliveryTitle => 'ثبت تحویل بعدی';

  @override
  String get keysEmpty => 'هنوز کلیدی ثبت نشده است.';

  @override
  String get keysHandedOver => 'تحویل داده شد';

  @override
  String get keysHandedOverLabel => 'تحویل داده شد';

  @override
  String get keysLabelLabel => 'برچسب';

  @override
  String get keysNoLabel => 'بدون برچسب';

  @override
  String get keysNotHandedOver => 'تحویل داده نشد';

  @override
  String get keysQuantityLabel => 'تعداد';

  @override
  String keysReceiptDocTitle(String address) {
    return 'رسید کلید – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'رسید از پیش پرشده برای کلیدهای تحویل‌داده‌شده (الگوی HTML، PDF)';

  @override
  String get keysReceiptTitle => 'ساختن رسید کلید';

  @override
  String get keysTitle => 'فهرست کلیدها';

  @override
  String get keysTypeLabel => 'نوع کلید';

  @override
  String get labelsDecreaseStartTooltip => 'کاهش موقعیت شروع';

  @override
  String get labelsIncreaseStartTooltip => 'افزایش موقعیت شروع';

  @override
  String get labelsLayoutCompact => 'فشرده (۳ × ۷)';

  @override
  String get labelsLayoutLabel => 'چیدمان:';

  @override
  String get labelsLayoutLarge => 'بزرگ (۲ × ۴)';

  @override
  String get labelsLayoutList => 'فهرست A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString برچسب در ابتدای اولین برگ خالی می‌مانند.',
      one: '۱ برچسب در ابتدای اولین برگ خالی می‌ماند.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'برگ باقی‌مانده: چاپ از برچسب شروع می‌شود';

  @override
  String get labelsListLayoutNote =>
      'در چیدمان فهرست جایگاه برچسب ثابتی وجود ندارد — موقعیت شروع در آنجا اعمال نمی‌شود.';

  @override
  String get labelsNewSheetNote => 'برگ جدید: چاپ از اولین برچسب شروع می‌شود.';

  @override
  String get labelsNoneUnprinted =>
      'برچسب چاپ‌نشده‌ای نیست. کلید را خاموش کنید تا همه برچسب‌ها دوباره چاپ شوند.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString از $totalString جعبه روی برگ';
  }

  @override
  String get labelsOnlyUnprinted => 'فقط برچسب‌های هنوز چاپ‌نشده';

  @override
  String get labelsShareButton => 'اشتراک‌گذاری';

  @override
  String get labelsShareSubject => 'برچسب‌های QR';

  @override
  String get labelsSheetSaved => 'برگ برچسب ذخیره شد.';

  @override
  String get labelsSheetShared => 'برگ برچسب به اشتراک گذاشته شد.';

  @override
  String get labelsTitle => 'برگ برچسب QR';

  @override
  String get landlordAddressLabel => 'نشانی آپارتمان *';

  @override
  String landlordDocTitle(String address) {
    return 'تأییدیه سکونت از سوی موجر $address';
  }

  @override
  String get landlordFillAll =>
      'لطفاً همه اطلاعات را پر کنید — پیش‌نمایش آنگاه اینجا ظاهر می‌شود.';

  @override
  String get landlordLandlordLabel => 'موجر / صاحب‌خانه *';

  @override
  String get landlordMoveInDateLabel => 'تاریخ ورود';

  @override
  String get landlordSaveToVault => 'ذخیره در گاوصندوق';

  @override
  String get landlordSavedToVault => 'PDF در گاوصندوق ذخیره شد.';

  @override
  String get landlordSaving => 'در حال ذخیره …';

  @override
  String get landlordTenantLabel => 'شخص واردشونده (مستأجر) *';

  @override
  String get ledgerAdd => 'مورد';

  @override
  String get ledgerAmountLabel => 'مبلغ';

  @override
  String get ledgerBalance => 'مانده';

  @override
  String get ledgerDateLabel => 'تاریخ';

  @override
  String ledgerDeleteMessage(String title) {
    return 'مورد «$title» حذف می‌شود.';
  }

  @override
  String get ledgerDeleteTitle => 'مورد حذف شود؟';

  @override
  String get ledgerDeposit => 'ودیعه';

  @override
  String get ledgerEmpty =>
      'موردی نیست. ودیعه و پرداخت‌های اجاره را اینجا ثبت کنید — در صورت‌جلسه تحویل ظاهر می‌شوند.';

  @override
  String get ledgerEntryTitle => 'مورد دفتر';

  @override
  String get ledgerExpense => 'هزینه';

  @override
  String get ledgerIncoming => 'ورودی';

  @override
  String get ledgerInvalidAmount => 'لطفاً مبلغ معتبری وارد کنید.';

  @override
  String get ledgerLocalNote =>
      'دفتر صرفاً محلی برای ودیعه و اجاره. هیچ پرداختی انجام نمی‌شود و IBAN لازم نیست.';

  @override
  String get ledgerNoteLabel => 'یادداشت';

  @override
  String get ledgerRent => 'اجاره';

  @override
  String get ledgerTitleLabel => 'عنوان *';

  @override
  String get legalBackupText =>
      'پشتیبان‌ها با AES-256-GCM رمزگذاری شده‌اند؛ کلید با PBKDF2 (۲۱۰٬۰۰۰ تکرار) از گذرواژه شما مشتق می‌شود. بازیابی گذرواژه وجود ندارد: گم‌شدن گذرواژه = از دست رفتن پشتیبان.';

  @override
  String get legalBackupTitle => 'پشتیبان و گذرواژه';

  @override
  String get legalDeadlinesText =>
      'همه مهلت‌ها (مثلاً ثبت نشانی در اداره امور شهروندان، مهلت‌های فسخ، درخواست هدایت مرسولات پستی) مقادیر راهنمای غیرالزام‌آور هستند. مهلت‌های قانونی ممکن است بسته به مکان، قرارداد و مورد خاص متفاوت باشند — در محل و در قرارداد بررسی کنید. این برنامه مشاوره حقوقی ارائه نمی‌دهد.';

  @override
  String get legalDeadlinesTitle => 'مهلت‌ها در چک‌لیست، اسناد و اشتراک‌ها';

  @override
  String get legalDepositRentText =>
      'دفتر ودیعه و اجاره صرفاً یک ثبت خصوصی و محلی است. هیچ پرداختی از طریق برنامه انجام نمی‌شود، IBAN لازم نیست و هیچ سرویس پرداختی به کار گرفته نشده است.';

  @override
  String get legalDepositRentTitle => 'ودیعه و اجاره';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nشکل کوتاه (روی هر PDF صورت‌جلسه): $shortText';
  }

  @override
  String get legalHandoverTitle => 'صورت‌جلسه تحویل و امضاها';

  @override
  String get legalHashChainText =>
      'هر صورت‌جلسه امضاشده شامل یک زنجیره هش SHA-256 است. این زنجیره تغییرات بعدی در داده‌های ثبت‌شده را قابل تشخیص می‌کند (بررسی در برنامه ممکن است). از تغییرات جلوگیری نمی‌کند و جایگزین فرایندهای دفتری یا اداری نیست.';

  @override
  String get legalHashChainTitle => 'زنجیره هش';

  @override
  String get legalInventoryText =>
      'مقادیر ثبت‌شده در موجودی، برآوردهای کاربر هستند. آن‌ها ارزیابی یا تعهدی از سوی بیمه‌گر نیستند.';

  @override
  String get legalInventoryTitle => 'موجودی بیمه و مقادیر برآوردی';

  @override
  String get legalPrivacyText =>
      'UmzugTresor هیچ داده‌ای جمع‌آوری نمی‌کند، هیچ سروری ندارد، هیچ SDK شخص ثالثی به کار نمی‌گیرد و مجوزی برای اینترنت یا وضعیت شبکه ندارد. همه داده‌ها به‌صورت محلی روی دستگاه می‌مانند. خروجی‌ها فقط زمانی انجام می‌شوند که خودتان آن‌ها را از طریق گفتگوی سیستم ذخیره یا به اشتراک بگذارید. سیاست کامل حریم خصوصی در پروژه در docs/privacy-policy.html موجود است.';

  @override
  String get legalPrivacyTitle => 'حریم خصوصی';

  @override
  String get legalRedactionText =>
      'سیاه‌کردن بر پایه پیکسل کار می‌کند: صفحه به‌صورت تصویر رندر می‌شود، نواحی انتخاب‌شده به‌صورت پیکسل سیاه می‌شوند و نتیجه یک PDF جدید بدون لایه متن است. محتوای سیاه‌شده در نتیجه وجود ندارد. اصل سند روی دستگاه بدون تغییر می‌ماند — همیشه پیش از ارسال نتیجه را بررسی کنید و هرگز اصل را به‌اشتباه ارسال نکنید.';

  @override
  String get legalRedactionTitle => 'سیاه‌کردن PDF';

  @override
  String get legalRemindersText =>
      'یادآوری‌ها به‌صورت محلی با هشدارهای غیردقیق برنامه‌ریزی می‌شوند (حدود ساعت ۰۹:۰۰). بسته به سازنده دستگاه و بهینه‌سازی باتری ممکن است دیر برسند. برای موعدهای مقرر حساس، یک زنگ هشدار جداگانه هم تنظیم کنید.';

  @override
  String get legalRemindersTitle => 'یادآوری‌ها';

  @override
  String get legalTitle => 'مسائل حقوقی و نکات';

  @override
  String get metersAdd => 'کنتور';

  @override
  String get metersAddTitle => 'افزودن قرائت کنتور';

  @override
  String get metersCheckTitle => 'بررسی قرائت کنتور';

  @override
  String get metersConfirmValue => 'مقدار درست است — ذخیره';

  @override
  String get metersCourseEmpty =>
      'هنوز قرائت کنتوری در تحویل‌های این آپارتمان نیست.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'کمینه $min · بیشینه $max $unit';
  }

  @override
  String get metersCourseStartValue => 'مقدار شروع';

  @override
  String get metersCourseTitle => 'سابقه کنتور';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'کل $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'قرائت جدید *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'قرائت جدید ($current) کمتر از قرائت قدیمی ($previous) است. این غیرمعمول است و ممکن است نشانه خطای قرائت یا ورود باشد.\n\nفقط اگر مقدار واقعاً درست است ذخیره کنید (مثلاً تعویض کنتور). هشدار تأییدشده در صورت‌جلسه نشان داده می‌شود.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'قرائت کنتور برای $type حذف می‌شود.';
  }

  @override
  String get metersDeleteTitle => 'قرائت کنتور حذف شود؟';

  @override
  String get metersEditTitle => 'ویرایش قرائت کنتور';

  @override
  String get metersEmpty => 'هنوز قرائت کنتوری ثبت نشده است.';

  @override
  String get metersInvalidReading => 'لطفاً قرائت کنتور جدید معتبری وارد کنید.';

  @override
  String get metersNoPhoto => 'عکسی نیست';

  @override
  String get metersNumberLabel => 'شماره کنتور';

  @override
  String metersNumberSuffix(String number) {
    return 'شماره $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'قدیمی: $old · جدید: $current $unit';
  }

  @override
  String get metersPhotoButton => 'عکس';

  @override
  String get metersPhotoPresent => 'عکس موجود است';

  @override
  String get metersPreviousLabel => 'قرائت قدیمی (اختیاری)';

  @override
  String get metersTitle => 'قرائت‌های کنتور';

  @override
  String get metersTypeElectricity => 'برق';

  @override
  String get metersTypeGas => 'گاز';

  @override
  String get metersTypeHeating => 'گرمایش';

  @override
  String get metersTypeLabel => 'نوع کنتور';

  @override
  String get metersTypeOther => 'سایر';

  @override
  String get metersTypeWaterCold => 'آب سرد';

  @override
  String get metersTypeWaterWarm => 'آب گرم';

  @override
  String get metersUnitLabel => 'واحد';

  @override
  String get metersWarningLine => '⚠ هشدار تأیید شد';

  @override
  String get moneyEnterAmount => 'لطفاً مبلغ را وارد کنید';

  @override
  String get moneyInvalidAmount => 'مبلغ معتبر نیست (مثلاً ۱۲٫۵۰)';

  @override
  String get moneyNegativeNotAllowed => 'مبلغ نباید منفی باشد';

  @override
  String get moreAboutText =>
      'آفلاین‌محور · بدون حساب · بدون تبلیغات · بدون ردیابی. همه داده‌ها روی همین دستگاه می‌مانند؛ برنامه اینترنت را فقط برای بررسی به‌روزرسانی به کار می‌گیرد.';

  @override
  String get moreBackupSubtitle =>
      'ساخت یا بازیابی پشتیبان رمزگذاری‌شده .utvault';

  @override
  String get moreLegalSubtitle => 'نکات مسئولیت، مهلت‌ها، حریم خصوصی';

  @override
  String get moreSearchSubtitle => 'جستجو در همه بخش‌ها (محلی، FTS5)';

  @override
  String get moreSettingsSubtitle => 'ظاهر، یادآوری‌ها، واردکردن عکس';

  @override
  String get moreStorageSubtitle => 'مشاهده مصرف حافظه و بررسی فایل‌ها';

  @override
  String get moreTemplatesSubtitle =>
      'رزومه، فسخ‌ها، فاکتور و بیشتر — انتخاب طرح، پرکردن، ذخیره به‌صورت PDF';

  @override
  String get moreTemplatesTitle => 'الگوها و رزومه';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nمبلغ: $amount';
  }

  @override
  String get moveCaseChangeButton => 'تغییر';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'پرونده «$title» با موارد عکسش برای همیشه حذف می‌شود.';
  }

  @override
  String get moveCaseDeleteTitle => 'پرونده حذف شود؟';

  @override
  String get moveCaseDeleteTooltip => 'حذف پرونده';

  @override
  String get moveCaseFallbackTitle => 'پرونده';

  @override
  String get moveCaseLinkReceiptHint => 'اختیاری: پیوند فاکتور/رسید خرید';

  @override
  String get moveCaseNoLink => 'پیوندی نیست';

  @override
  String get moveCaseNoReceiptLinked => 'رسیدی پیوند نشده است';

  @override
  String get moveCaseNotFound => 'پرونده پیدا نشد.';

  @override
  String get moveCasePhotoImportFailed => 'عکس وارد نشد';

  @override
  String get moveCasePhotoRemoveTooltip => 'حذف عکس';

  @override
  String get moveCasePhotosLoadFailed => 'عکس‌ها بارگذاری نشدند';

  @override
  String get moveCasePickReceiptTitle => 'انتخاب رسید';

  @override
  String get moveCaseSectionPhotos => 'عکس‌ها';

  @override
  String get moveCaseSectionReceipt => 'رسید خرید از گاوصندوق';

  @override
  String get moveCaseStatusClosed => 'بسته‌شده';

  @override
  String get moveCaseStatusInProgress => 'در حال بررسی';

  @override
  String get moveCaseStatusOpen => 'باز';

  @override
  String get moveCaseStatusResolved => 'انجام‌شده';

  @override
  String get moveCaseTypeDamage => 'خسارت';

  @override
  String get moveCaseTypeReturn => 'مرجوعی';

  @override
  String get moveCaseVaultError => 'گاوصندوق بارگذاری نشد.';

  @override
  String get moveCaseVaultLoading => 'در حال بارگذاری گاوصندوق …';

  @override
  String get moveCasesAddLabel => 'پرونده';

  @override
  String get moveCasesCreate => 'ساختن';

  @override
  String get moveCasesCreateTitle => 'ساختن پرونده';

  @override
  String get moveCasesEmpty =>
      'هنوز پرونده‌ای نیست. مرجوعی‌ها و خسارت‌ها را اینجا ثبت کنید — با عکس و رسید خرید از گاوصندوق.';

  @override
  String get moveCasesFieldAmount => 'مبلغ (اختیاری)';

  @override
  String get moveCasesFieldDescription => 'توضیح';

  @override
  String get moveCasesFieldTitle => 'عنوان *';

  @override
  String get moveCasesTitle => 'مرجوعی‌ها و خسارت‌ها';

  @override
  String get moveDetailBoxesSubtitle => 'ساختن جعبه، ثبت کالاها، نگهداری وضعیت';

  @override
  String get moveDetailBoxesTitle => 'جعبه‌ها';

  @override
  String get moveDetailCasesSubtitle =>
      'پرونده‌ها با عکس، وضعیت و رسید خرید از گاوصندوق';

  @override
  String get moveDetailChecklistSubtitle =>
      'چک‌لیست اسباب‌کشی آلمانی با مهلت‌های نسبت به روز اسباب‌کشی';

  @override
  String get moveDetailCostsSubtitle =>
      'هزینه‌های اسباب‌کشی با نوار پیشرفت بودجه و رسیدها';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'اسباب‌کشی «$title» با همه جعبه‌ها، کالاها، موارد چک‌لیست و هزینه‌ها برای همیشه حذف می‌شود.';
  }

  @override
  String get moveDetailDeleteTitle => 'اسباب‌کشی حذف شود؟';

  @override
  String get moveDetailFindSubtitle =>
      'جستجوی کالا — مکان، اتاق مقصد و وضعیت در یک نگاه';

  @override
  String get moveDetailFindTitle => '… کجاست؟';

  @override
  String moveDetailFromAddress(String address) {
    return 'از: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'خروجی موجودی با ارزش‌های برآوردی به‌صورت PDF';

  @override
  String get moveDetailLabelsSubtitle => 'برگ A4 با علامت‌های برش به‌صورت PDF';

  @override
  String get moveDetailMovingDayOpen => 'روز اسباب‌کشی باز است';

  @override
  String get moveDetailScanSubtitle =>
      'اسکن برچسب — جعبه مستقیم باز می‌شود (آفلاین)';

  @override
  String get moveDetailTitle => 'اسباب‌کشی';

  @override
  String moveFindBoxStatus(String status) {
    return ' · جعبه $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nبازکردن/جداسازی: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · عرض در $widthString سانتی‌متر';
  }

  @override
  String get moveFindEmptyPrompt =>
      'عبارت جستجو وارد کنید — در جعبه‌ها، کالاها و یادداشت‌هایشان جستجو می‌شود (از جمله عرض در، راه‌پله و بازکردن). همه‌چیز آفلاین.';

  @override
  String get moveFindFieldLabel => 'جستجوی کالا، اتاق یا یادداشت';

  @override
  String get moveFindHintExample => 'مثلاً دریل، آشپزخانه، راه‌پله';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'مکان: ';

  @override
  String get moveFindNoRoom => 'اتاق مقصدی نیست';

  @override
  String moveFindNotFound(String query) {
    return 'چیزی برای «$query» پیدا نشد.';
  }

  @override
  String moveFindRoom(String room) {
    return 'اتاق مقصد $room';
  }

  @override
  String get moveFindSearchFailed => 'جستجو اجرا نشد.';

  @override
  String moveFindStairs(String note) {
    return '\nراه‌پله/دسترسی: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'وضعیت: $status';
  }

  @override
  String get moveFindTitle => '… کجاست؟';

  @override
  String get moveFormBudgetLabel => 'بودجه (اختیاری)';

  @override
  String get moveFormChecklistNote =>
      'هنگام ساختن، چک‌لیست اسباب‌کشی آلمانی با مهلت‌های نسبی نسبت به روز اسباب‌کشی به‌صورت خودکار ساخته می‌شود.';

  @override
  String get moveFormEditTitle => 'ویرایش اسباب‌کشی';

  @override
  String get moveFormInvalidAmount => 'مبلغ معتبر نیست';

  @override
  String get moveFormMovingDayLabel => 'روز اسباب‌کشی';

  @override
  String get moveFormMovingDayUnset =>
      'هنوز تعیین نشده است (مهلت‌های چک‌لیست به آن نیاز دارند)';

  @override
  String get moveFormNewAddress => 'نشانی جدید';

  @override
  String get moveFormNewTitle => 'اسباب‌کشی جدید';

  @override
  String get moveFormOldAddress => 'نشانی قدیمی';

  @override
  String get moveFormSaving => 'در حال ذخیره …';

  @override
  String get moveFormTitleLabel => 'عنوان *';

  @override
  String get moveFormTitleRequired => 'لطفاً عنوان وارد کنید';

  @override
  String get moveListAddLabel => 'اسباب‌کشی';

  @override
  String get moveListEmpty =>
      'هنوز اسباب‌کشی‌ای نیست.\nیک اسباب‌کشی بسازید — چک‌لیست اسباب‌کشی آلمانی به‌صورت خودکار با مهلت‌ها ساخته می‌شود.';

  @override
  String get moveListTitle => 'اسباب‌کشی‌ها';

  @override
  String moveListToAddress(String address) {
    return 'به: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'روز اسباب‌کشی: $date';
  }

  @override
  String get moveMovingDayOpen => 'روز اسباب‌کشی هنوز باز است';

  @override
  String get moveNotFound => 'اسباب‌کشی پیدا نشد.';

  @override
  String get moveSectionStatus => 'وضعیت';

  @override
  String get moveStatusActive => 'فعال';

  @override
  String get moveStatusArchived => 'بایگانی‌شده';

  @override
  String get moveStatusDone => 'کامل‌شده';

  @override
  String get moveStatusPlanning => 'در حال برنامه‌ریزی';

  @override
  String get navHandover => 'تحویل';

  @override
  String get navMore => 'بیشتر';

  @override
  String get navMove => 'اسباب‌کشی';

  @override
  String get navStart => 'خانه';

  @override
  String get navVault => 'گاوصندوق';

  @override
  String get notifyChannelDescription =>
      'یادآوری مهلت‌های فسخ و انقضا (محلی، بدون سرور).';

  @override
  String get notifyChannelName => 'یادآوری مهلت‌ها';

  @override
  String notifyDeadlineTitle(String title) {
    return 'مهلت: $title';
  }

  @override
  String get notifyDepositBody =>
      'مهلتی که خودتان برای بازپرداخت ودیعه تعیین کرده‌اید رسیده است — وضعیت را بررسی کنید.';

  @override
  String get notifyDepositTitle => 'ودیعه: بازپرداخت سررسید شده است';

  @override
  String get notifyExpiryBody =>
      'قرارداد/سند به‌زودی منقضی می‌شود — اکنون بررسی کنید.';

  @override
  String get notifyGuaranteeBody =>
      'پایان ضمانتی که وارد کرده‌اید نزدیک می‌شود — اطلاعات خودتان است، مشاوره حقوقی نیست.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'ضمانت (اطلاعات خودتان) پایان می‌یابد: $title';
  }

  @override
  String get notifyNoticeBody =>
      'آخرین روز فسخ نزدیک می‌شود — اکنون بررسی کنید.';

  @override
  String notifyNoticeTitle(String title) {
    return 'فسخ حداکثر تا: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'مهلتی که خودتان برای صورت‌حساب هزینه‌های جانبی تعیین کرده‌اید رسیده است — وضعیت را بررسی کنید.';

  @override
  String get notifyUtilitiesTitle => 'صورت‌حساب هزینه‌های جانبی: مهلت';

  @override
  String get notifyWarrantyBody =>
      'گارانتی واردشده به‌زودی پایان می‌یابد — اکنون بررسی کنید.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'گارانتی منقضی می‌شود: $title';
  }

  @override
  String get offlineNote =>
      'همه‌چیز روی دستگاه شما می‌ماند — اینترنت فقط برای بررسی به‌روزرسانی، بدون حساب، بدون تبلیغات.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString روز',
      one: '۱ روز',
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
      other: '$valueString ماه',
      one: '۱ ماه',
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
      other: '$valueString هفته',
      one: '۱ هفته',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'ادامه';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor به حساب و ابر نیاز ندارد. همه قابلیت‌ها روی همین دستگاه اجرا می‌شوند و همه داده‌ها همین‌جا می‌مانند. برنامه اینترنت را فقط برای بررسی به‌روزرسانی به کار می‌گیرد — یک فایل نسخه کوچک، بدون اینکه داده‌ای دستگاه شما را ترک کند.';

  @override
  String get onboardingPage1Title => 'آفلاین‌محور';

  @override
  String get onboardingPage2Text =>
      'صورت‌جلسه‌های تحویل با زنجیره هش و امضا، جعبه‌ها با برچسب QR و اسکنر، چک‌لیست با مهلت‌ها — به‌علاوه گاوصندوق برای اسناد، اشتراک‌ها و کارت اضطراری.';

  @override
  String get onboardingPage2Title => 'تحویل، اسباب‌کشی، گاوصندوق';

  @override
  String get onboardingPage3Text =>
      'چون چیزی در ابر نیست، خودتان از داده‌هایتان پشتیبان می‌گیرید: به‌صورت فایل رمزگذاری‌شده .utvault با گذرواژه‌تان. گم‌شدن گذرواژه = از دست رفتن پشتیبان. به‌طور منظم در «بیشتر ← پشتیبان‌گیری» پشتیبان بسازید.';

  @override
  String get onboardingPage3Title => 'پشتیبان‌گیری وظیفه شماست';

  @override
  String get onboardingSkip => 'رد کردن';

  @override
  String get onboardingStart => 'شروع';

  @override
  String get onboardingWelcome => 'خوش آمدید';

  @override
  String get pdfApply => 'اعمال';

  @override
  String get pdfBackgroundLabel => 'پس‌زمینه:';

  @override
  String get pdfBold => 'پررنگ';

  @override
  String get pdfColorBlack => 'مشکی';

  @override
  String get pdfColorBlue => 'آبی';

  @override
  String get pdfColorChoose => 'انتخاب رنگ';

  @override
  String get pdfColorFieldLabel => 'رنگ';

  @override
  String get pdfColorGreen => 'سبز';

  @override
  String get pdfColorGrey => 'خاکستری';

  @override
  String get pdfColorLabel => 'رنگ:';

  @override
  String get pdfColorPicker => 'انتخاب‌گر رنگ';

  @override
  String get pdfColorRed => 'قرمز';

  @override
  String get pdfColorSampled => 'رنگ از صفحه گرفته شد.';

  @override
  String get pdfColorWhite => 'سفید';

  @override
  String get pdfColorYellow => 'زرد';

  @override
  String get pdfContinueToPlacement => 'ادامه به جای‌گذاری';

  @override
  String get pdfCoverApplied =>
      'ناحیه پوشانده شد (فایل کاری جدید). اکنون می‌توان متن یا تصویر را در این نقطه قرار داد یا نتیجه را خروجی گرفت.';

  @override
  String get pdfCoverArea => 'پوشاندن ناحیه';

  @override
  String get pdfCoverFailed => 'پوشاندن ناموفق بود';

  @override
  String get pdfCoverImageHere => 'قرار دادن تصویر اینجا';

  @override
  String get pdfCoverInfoBody =>
      'مستطیل با رنگ پوشانده می‌شود. محتوای زیر آن در فایل باقی و قابل کپی می‌ماند — برای حذف نهایی لطفاً از «سیاه‌کردن واقعی» استفاده کنید.';

  @override
  String get pdfCoverInfoTitle => 'فقط پوشاندن بصری';

  @override
  String get pdfCoverPhotoHint =>
      'توجه: روی عکس‌ها یا الگوها ممکن است پوشش دیده شود. برای چنین جاهایی «سیاه‌کردن» انتخاب تمیزتری است.';

  @override
  String get pdfCoverPlaceTextTitle => 'قرار دادن متن در این نقطه';

  @override
  String get pdfCoverTextHere => 'قرار دادن متن اینجا';

  @override
  String get pdfDragAreaHint => 'ناحیه را با انگشت یا ماوس بکشید:';

  @override
  String get pdfDuplicate => 'تکثیر';

  @override
  String get pdfEditAddTextBlock => 'افزودن بلوک متن';

  @override
  String get pdfEditAllHidden => 'همه عناصر پنهان‌اند.';

  @override
  String get pdfEditApplyElements => 'نوشتن عناصر روی صفحه';

  @override
  String get pdfEditApplyFailed => 'اعمال ناموفق بود';

  @override
  String get pdfEditElementsHeading => 'عناصر (ترتیب ترسیم):';

  @override
  String get pdfEditElementsMode => 'عناصر';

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
      other: '$countString عنصر',
      one: '۱ عنصر',
    );
    return '$_temp0 روی صفحه $pageString نوشته شد (فایل جدید).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'قلم تا حد ممکن شبیه بازسازی می‌شود. قلم اصلی فقط بخشی در فایل موجود است و نمی‌توان آن را دقیقاً دوباره به کار گرفت.';

  @override
  String get pdfEditInfoBody =>
      '«ویرایش خط»: روی یک خط متن بزنید و آن را به‌صورت بصری جایگزین کنید — متن اصلی در فایل باقی و همچنان قابل یافتن و کپی می‌ماند؛ حذف نهایی فقط از طریق «سیاه‌کردن» ممکن است. «عناصر»: متن، تصویر و امضای جدید روی صفحه قرار دهید. امضا به‌صورت تصویر درج می‌شود — امضای دیجیتال (رمزنگاری) نیست.';

  @override
  String get pdfEditInfoTitle => 'دو راه روی یک صفحه';

  @override
  String get pdfEditLineMode => 'ویرایش خط';

  @override
  String get pdfEditLineReplaced =>
      'خط جایگزین شد (فایل جدید). متن اصلی در فایل باقی و قابل کپی می‌ماند.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString خط متن شناسایی شدند — روی یک خط بزنید.',
      one: '۱ خط متن شناسایی شد — روی یک خط بزنید.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'متن جایگزین طولانی‌تر مانند Word به‌صورت خودکار شکسته نمی‌شود. پس از جایگزینی بررسی کنید که همه‌چیز روی صفحه جا شود.';

  @override
  String get pdfEditNewLineText => 'متن خط جدید';

  @override
  String get pdfEditNoLineHere => 'خط متنی در این نقطه نیست.';

  @override
  String get pdfEditNoTextLayer =>
      'این صفحه لایه متن ندارد (اسکن) — ویرایش خط ممکن نیست، عناصر ممکن‌اند.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'اصل: $fontName ← دوباره ترسیم‌شده به‌صورت $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'صفحه بارگذاری نشد';

  @override
  String get pdfEditReplaceAction => 'جایگزینی';

  @override
  String get pdfEditReplaceLineTitle => 'جایگزینی خط (بصری)';

  @override
  String get pdfEditShowLines => 'نمایش خطوط شناسایی‌شده';

  @override
  String get pdfEditTitle => 'ویرایش صفحه';

  @override
  String get pdfEditToggleVisibility => 'نمایش/پنهان';

  @override
  String get pdfEditUnknownFont => 'قلم ناشناخته';

  @override
  String get pdfEnterText => 'لطفاً متنی وارد کنید.';

  @override
  String get pdfExportCancelled => 'خروجی لغو شد.';

  @override
  String get pdfExportCancelledShort => 'لغو شد.';

  @override
  String get pdfExportCurrent => 'خروجی وضعیت فعلی';

  @override
  String get pdfExportCurrentSaved => 'وضعیت فعلی ذخیره شد.';

  @override
  String get pdfExportCurrentShared => 'وضعیت فعلی به اشتراک گذاشته شد.';

  @override
  String get pdfExportFileSaved => 'فایل ذخیره شد.';

  @override
  String get pdfExportFileShared => 'فایل به اشتراک گذاشته شد.';

  @override
  String get pdfExportNewPdfSaved => 'PDF جدید ذخیره شد.';

  @override
  String get pdfExportNewPdfShared => 'PDF جدید به اشتراک گذاشته شد.';

  @override
  String get pdfExportPdfSaved => 'PDF ذخیره شد.';

  @override
  String get pdfExportPdfShared => 'PDF به اشتراک گذاشته شد.';

  @override
  String get pdfExportRedactedSaved => 'PDF سیاه‌شده ذخیره شد.';

  @override
  String get pdfExportRedactedShared => 'PDF سیاه‌شده به اشتراک گذاشته شد.';

  @override
  String get pdfExportResult => 'خروجی نتیجه';

  @override
  String get pdfExportResultInAppFolder =>
      'نتیجه در پوشه برنامه است (خروجی لغو شد).';

  @override
  String get pdfExportStampedSaved => 'PDF مهرخورده ذخیره شد.';

  @override
  String get pdfExportStampedShared => 'PDF مهرخورده به اشتراک گذاشته شد.';

  @override
  String get pdfEyedropper => 'قطره‌چکان';

  @override
  String get pdfImage => 'تصویر';

  @override
  String get pdfItalic => 'کج';

  @override
  String get pdfLine => 'خط';

  @override
  String get pdfLoadFailed => 'PDF خوانده نشد';

  @override
  String get pdfLock => 'قفل';

  @override
  String get pdfMoveDown => 'پایین بردن';

  @override
  String get pdfMoveUp => 'بالا بردن';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · صفحه $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'حاشیه‌نویسی‌ها';

  @override
  String get pdfObjectsEmptyBody => 'این PDF حاشیه‌نویسی و فیلد فرم ندارد.';

  @override
  String get pdfObjectsEmptyTitle => 'شیئی وجود ندارد';

  @override
  String get pdfObjectsFormFields => 'فیلدهای فرم';

  @override
  String get pdfObjectsInfoBody =>
      'اشیای حذف‌شده در نتیجه واقعاً رفته‌اند (پوشاندن نیست). فیلدهای فرم علاوه بر آن به‌صورت حاشیه‌نویسی ظاهر نمی‌شوند — حاشیه‌نویسی ابزارشان با فیلد حذف می‌شود.';

  @override
  String get pdfObjectsInfoTitle => 'حاشیه‌نویسی‌ها و فیلدهای فرم';

  @override
  String get pdfObjectsLoadFailed => 'اشیاء خوانده نشدند';

  @override
  String get pdfObjectsRemoveConfirm => 'حذف';

  @override
  String get pdfObjectsRemoveFailed => 'حذف ناموفق بود';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString شیء از یک نسخه کاری جدید حذف می‌شوند. اصل بدون تغییر می‌ماند.',
      one: '۱ شیء از یک نسخه کاری جدید حذف می‌شود. اصل بدون تغییر می‌ماند.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حذف انتخاب ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'اشیاء حذف شوند؟';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString شیء حذف شدند (فایل کاری جدید). اگر همه‌چیز درست است نتیجه را خروجی بگیرید.',
      one:
          '۱ شیء حذف شد (فایل کاری جدید). اگر همه‌چیز درست است نتیجه را خروجی بگیرید.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'حذف اشیاء';

  @override
  String get pdfObjectsUnnamed => '(بدون نام)';

  @override
  String get pdfPageColon => 'صفحه:';

  @override
  String get pdfPageLoadFailed => 'صفحه رندر نشد';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'صفحه $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'اعمال ترتیب';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString صفحه از نسخه کاری حذف می‌شوند (اصل بدون تغییر می‌ماند).',
      one: '۱ صفحه از نسخه کاری حذف می‌شود (اصل بدون تغییر می‌ماند).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'حذف انتخاب';

  @override
  String get pdfPagesDeleteTitle => 'صفحه‌ها حذف شوند؟';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحه حذف شدند.',
      one: '۱ صفحه حذف شد.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'حذف، مرتب‌سازی، چرخاندن و تقسیم صفحه‌ها به‌صورت ساختاری کار می‌کند — متن صفحه‌ها متن می‌ماند. تغییر متن موجود ممکن نیست. اصل بدون تغییر می‌ماند؛ در پایان نتیجه را خروجی بگیرید.';

  @override
  String get pdfPagesInfoTitle => 'متن حفظ می‌شود';

  @override
  String get pdfPagesOrderApplied => 'ترتیب جدید اعمال شد.';

  @override
  String get pdfPagesRotateFirst => 'چرخاندن (اولین انتخاب)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'صفحه $pageString به‌اندازه ۹۰° چرخید.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحه انتخاب شدند.',
      one: '۱ صفحه انتخاب شد.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'تقسیم در انتخاب';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'بازه صفحه $startString–$endString به‌صورت فایل جداگانه ذخیره شد.';
  }

  @override
  String get pdfPagesSplitShared => 'بازه به اشتراک گذاشته شد.';

  @override
  String get pdfPagesTapToSelect => 'برای انتخاب روی صفحه‌ها بزنید.';

  @override
  String get pdfPagesTitle => 'مدیریت صفحه‌ها';

  @override
  String get pdfPick => 'انتخاب PDF';

  @override
  String pdfPickOther(String name) {
    return 'انتخاب PDF دیگر ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'قرار دادن تصویر';

  @override
  String get pdfPlaceTextTitle => 'قرار دادن متن';

  @override
  String get pdfPlacementApply => 'قرار دادن و خروجی به‌صورت PDF جدید';

  @override
  String get pdfPlacementFailed => 'جای‌گذاری ناموفق بود';

  @override
  String get pdfPlacementHint =>
      'عنصر را با انگشت بکشید، از دستگیره گوشه پایین راست مقیاس دهید. اصل بدون تغییر می‌ماند — نتیجه فایلی جدید است.';

  @override
  String get pdfPlacementUnknownElement => 'عنصر ناشناخته.';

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

    return 'موقعیت: $xString × $yString pt · عرض: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'پوشاندن مستطیل با رنگ، سپس قرار دادن متن/تصویر';

  @override
  String get pdfProCreatePdf => 'ساختن PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'ترکیب صفحه‌های خالی (متن، تصویر، شکل) و ذخیره در گاوصندوق';

  @override
  String get pdfProCurrentDate => 'تاریخ فعلی';

  @override
  String get pdfProEnterStampText => 'لطفاً ابتدا متن مهر وارد کنید.';

  @override
  String get pdfProFavorites => 'موارد دلخواه';

  @override
  String get pdfProFavoritesLoadFailed => 'موارد دلخواه مهر بارگذاری نشدند';

  @override
  String get pdfProInfoBody =>
      'PDF Pro به‌صورت ساختاری کار می‌کند: متن موجود حفظ و قابل کپی می‌ماند. حد صادقانه: متن موجود را فقط می‌توان به‌صورت بصری جایگزین کرد (پوشاندن و بازنویسی) — متن اصلی در این صورت در فایل می‌ماند؛ حذف نهایی فقط از طریق سیاه‌کردن پیکسلی ممکن است. اصل همیشه بدون تغییر می‌ماند.';

  @override
  String get pdfProInfoTitle => 'ویرایش واقعی با لایه متن';

  @override
  String get pdfProManagePagesSubtitle =>
      'حذف، مرتب‌سازی دوباره، چرخاندن، تقسیم — با پیش‌نمایش';

  @override
  String get pdfProManageSignatures => 'مدیریت امضاهای ذخیره‌شده';

  @override
  String get pdfProManageSignaturesSubtitle => 'ساختن، مشاهده، حذف';

  @override
  String get pdfProObjectsSubtitle =>
      'فهرست و حذف حاشیه‌نویسی‌ها و فیلدهای فرم';

  @override
  String get pdfProPageEditor => 'ویرایش صفحه (ویرایشگر)';

  @override
  String get pdfProPageEditorSubtitle =>
      'روی یک خط بزنید و جایگزین کنید — یا متن، تصویر و امضا روی صفحه قرار دهید';

  @override
  String get pdfProPageNumbers => 'شماره صفحه‌ها («صفحه X از Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحه',
      one: '۱ صفحه',
    );
    return 'انتخاب PDF دیگر ($name، $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'عکس یا تصویر از یک فایل';

  @override
  String get pdfProPlaceSignature => 'قرار دادن امضای ذخیره‌شده';

  @override
  String get pdfProPlaceSignatureSubtitle => 'درج امضای قابل استفاده دوباره';

  @override
  String get pdfProPlaceStamp => 'قرار دادن مهر';

  @override
  String get pdfProPlaceStampSubtitle => 'متن در قاب، قرمز یا خاکستری';

  @override
  String get pdfProPlaceTextSubtitle => 'متن آزاد با اندازه و رنگ';

  @override
  String get pdfProReplaceTextSubtitle =>
      'جستجوی متن، پوشاندن و بازنویسی — متن اصلی در فایل می‌ماند';

  @override
  String get pdfProSaveFavorite => 'ذخیره به‌عنوان مورد دلخواه';

  @override
  String get pdfProStampAction => 'مهر زدن';

  @override
  String get pdfProStampAllTitle => 'مهر زدن روی همه صفحه‌ها';

  @override
  String get pdfProStampPages => 'مهر شماره صفحه / تاریخ';

  @override
  String get pdfProStampPagesSubtitle => 'روی همه صفحه‌ها، پایین وسط';

  @override
  String get pdfRectangle => 'مستطیل';

  @override
  String get pdfReplaceAnyway => 'به هر حال جایگزین کن';

  @override
  String get pdfReplaceApplyExport => 'جایگزینی و خروجی به‌صورت PDF جدید';

  @override
  String get pdfReplaceBgSampled => 'رنگ پس‌زمینه از صفحه گرفته شد.';

  @override
  String get pdfReplaceCaseSensitive => 'رعایت بزرگی/کوچکی حروف';

  @override
  String get pdfReplaceEnterQuery => 'لطفاً متن جستجو وارد کنید.';

  @override
  String get pdfReplaceEnterReplacement => 'لطفاً متن جایگزین وارد کنید.';

  @override
  String get pdfReplaceFailed => 'جایگزینی ناموفق بود';

  @override
  String get pdfReplaceFontNote =>
      'قلم تا حد ممکن شبیه بازسازی می‌شود. قلم اصلی فقط بخشی در فایل موجود است و نمی‌توان آن را دقیقاً دوباره به کار گرفت. متن جایگزین طولانی‌تر مانند Word به‌صورت خودکار شکسته نمی‌شود — پس از جایگزینی بررسی کنید که همه‌چیز روی صفحه جا شود.';

  @override
  String get pdfReplaceFontSizePositive => 'اندازه قلم باید بزرگ‌تر از ۰ باشد.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString مورد پیدا شدند. روی یک مورد علامت‌خورده بزنید تا جایگزین شود.',
      one: '۱ مورد پیدا شد. روی یک مورد علامت‌خورده بزنید تا جایگزین شود.',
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
      other: '$countString مورد در این صفحه',
      one: '۱ مورد در این صفحه',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'متن جدید روی نقطه پوشانده‌شده نوشته می‌شود. متن اصلی در فایل باقی و همچنان قابل یافتن و کپی می‌ماند. برای حذف نهایی متن از «سیاه‌کردن» استفاده کنید.';

  @override
  String get pdfReplaceInfoTitle => 'جایگزینی بصری';

  @override
  String pdfReplaceNoHit(String query) {
    return 'موردی برای «$query» نیست.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'موردی برای «$query» نیست. توجه: صفحه(های) $pages لایه متن ندارند (اسکن) — در آنجا جستجو ممکن نیست.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' صفحه(های) $pages لایه متن ندارند (اسکن) و جستجو نشدند.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nبه همین دلیل جایگزینی ممکن است در سند دیده شود. به هر حال جایگزین شود؟';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'جایگزینی ممکن است به چشم بیاید';

  @override
  String get pdfReplaceReplacementLabel => 'متن جایگزین';

  @override
  String get pdfReplaceSearchLabel => 'متن جستجو';

  @override
  String get pdfReplaceSelectHitFirst => 'لطفاً ابتدا یک مورد را انتخاب کنید.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'انتخاب‌شده: «$text» (صفحه $pageString';
  }

  @override
  String pdfReplaceSelectedFont(String name) {
    return '، $name';
  }

  @override
  String pdfReplaceSelectedSize(String size) {
    return '، $size pt';
  }

  @override
  String get pdfReplaceTitle => 'جایگزینی متن (بصری)';

  @override
  String get pdfSaveSafTooltip => 'ذخیره PDF (SAF)';

  @override
  String get pdfSaved => 'PDF ذخیره شد.';

  @override
  String get pdfSearchButton => 'جستجو';

  @override
  String get pdfSearchFailed => 'جستجو ناموفق بود';

  @override
  String pdfSelectedElement(String label) {
    return 'انتخاب‌شده: $label';
  }

  @override
  String get pdfShareTooltip => 'اشتراک‌گذاری PDF';

  @override
  String get pdfShared => 'PDF به اشتراک گذاشته شد.';

  @override
  String get pdfSignature => 'امضا';

  @override
  String get pdfSizePtLabel => 'اندازه (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'اندازه: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'روی صفحه بزنید …';

  @override
  String get pdfText => 'متن';

  @override
  String get pdfTextColorLabel => 'رنگ متن:';

  @override
  String get pdfToolsCompress => 'فشرده‌سازی PDF';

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

    return 'نتیجه ($resultBytesString بایت) از اصل ($originalBytesString بایت) کوچک‌تر نیست. چیزی خروجی گرفته نشد — اصل فایل بهتری می‌ماند.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'کدگذاری دوباره صفحه‌ها به‌صورت تصویر — صادقانه، با مقایسه اندازه';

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

    return 'فشرده شد: $originalBytesString → $resultBytesString بایت.';
  }

  @override
  String get pdfToolsEmbedSignature => 'جاسازی امضا';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'قرار دادن آزاد امضای ذخیره‌شده یا جدید روی صفحه (امضای واجد شرایط نیست)';

  @override
  String get pdfToolsHowBody =>
      'صفحه‌ها روی دستگاه به‌صورت تصویر پردازش می‌شوند. نتیجه یک PDF جدید بدون لایه متن (صفحه‌ها قابل جستجو نیستند) و بدون فراداده اصل است. اصل همیشه بدون تغییر می‌ماند.';

  @override
  String get pdfToolsHowTitle => 'ابزارها چگونه کار می‌کنند';

  @override
  String get pdfToolsMerge => 'ادغام PDFها';

  @override
  String get pdfToolsMergeSubtitle => 'چند PDF به ترتیب انتخاب‌شده در یک PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ادغام شد: $countString PDF → فایل جدید ساخته شد.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'قرار دادن متن، مهر و تصویر، مدیریت صفحه‌ها — لایه متن حفظ می‌شود';

  @override
  String get pdfToolsProcessing =>
      'در حال پردازش — PDFهای بزرگ لحظه‌ای طول می‌کشند.';

  @override
  String get pdfToolsRedact => 'سیاه‌کردن واقعی (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'ناحیه‌ها به‌صورت پیکسل حذف می‌شوند — نه فقط پوشانده';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'امضاها را یک‌بار بکشید و هر چند بار خواستید استفاده کنید';

  @override
  String get pdfToolsSelectAtLeastTwo => 'لطفاً حداقل ۲ PDF انتخاب کنید.';

  @override
  String get pdfToolsTitle => 'ابزارهای PDF';

  @override
  String get pdfUnlock => 'بازکردن قفل';

  @override
  String get redactApply => 'اعمال';

  @override
  String get redactApplyExport => 'سیاه‌کردن و خروجی به‌صورت PDF جدید';

  @override
  String get redactConfirmLabel => 'سیاه‌کردن';

  @override
  String get redactConfirmMessage =>
      'ناحیه‌های علامت‌خورده روی یک نسخه پیکسلی از صفحه به‌طور دائمی به‌صورت پیکسل سیاه می‌شوند. نتیجه یک PDF جدید بدون لایه متن است؛ اصل بدون تغییر می‌ماند. پیش از ارسال نتیجه را بررسی کنید.';

  @override
  String get redactConfirmTitle => 'واقعاً سیاه شود؟';

  @override
  String get redactDeleteProfileTooltip => 'حذف نمایه';

  @override
  String get redactDragHint => 'ناحیه‌ها را با انگشت یا ماوس بکشید:';

  @override
  String get redactFailed => 'سیاه‌کردن ناموفق بود';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ناحیه',
      one: '۱ ناحیه',
    );
    return 'ناحیه‌های فعلی این صفحه با $_temp0 از نمایه جایگزین می‌شوند. نمایه‌ها مستقل از صفحه‌اند (مختصات نسبی): در صفحه‌هایی با قالب دیگر ناحیه‌ها به‌صورت نسبی در همان جا قرار می‌گیرند، اما ممکن است محتوای دیگری را بپوشانند — پیش از سیاه‌کردن علامت‌ها را بررسی کنید.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'نمایه «$name» اعمال شود؟';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'نمایه «$name» آسیب دیده است';
  }

  @override
  String get redactProfileDeleteFailed => 'نمایه حذف نشد';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'نمایه «$name» واقعاً حذف شود؟';
  }

  @override
  String get redactProfileDeleteTitle => 'نمایه حذف شود؟';

  @override
  String redactProfileEmpty(String name) {
    return 'نمایه «$name» ناحیه‌ای ندارد.';
  }

  @override
  String get redactProfileNameLabel => 'نام نمایه (مثلاً کپی کارت شناسایی)';

  @override
  String get redactProfileSaveFailed => 'نمایه ذخیره نشد';

  @override
  String get redactProfileSaveTitle => 'ذخیره نمایه';

  @override
  String redactProfileSaved(String name) {
    return 'نمایه «$name» ذخیره شد.';
  }

  @override
  String get redactProfilesLoadFailed => 'نمایه‌ها بارگذاری نشدند';

  @override
  String get redactProfilesNote =>
      'نمایه‌ها مستقل از صفحه‌اند (مختصات نسبی). اعمال‌کردن ناحیه‌های صفحه انتخاب‌شده فعلی را جایگزین می‌کند — همیشه فقط پس از تأیید.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ناحیه',
      one: '۱ ناحیه',
    );
    return '$_temp0';
  }

  @override
  String redactRegionCoords(String h, String w, String x, String y) {
    return 'x $x ٪، y $y ٪، $w ٪ × $h ٪';
  }

  @override
  String redactRegionDefault(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'ناحیه $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'عنوان ناحیه $indexString';
  }

  @override
  String get redactRemoveRegion => 'حذف ناحیه';

  @override
  String get redactSaveRegionsAsProfile => 'ذخیره ناحیه‌ها به‌صورت نمایه';

  @override
  String get redactSavedProfiles => 'نمایه‌های ذخیره‌شده';

  @override
  String get redactTitle => 'سیاه‌کردن واقعی';

  @override
  String get redactVerifyButton => 'بررسی سیاه‌کردن (بررسی کنترلی)';

  @override
  String get redactVerifyCoveredTitle => 'اصطلاحات پوشانده‌شده در اصل:';

  @override
  String get redactVerifyFailed => 'بررسی کنترلی ناموفق بود';

  @override
  String get redactVerifyImportant =>
      'مهم: بررسی لایه متن را می‌سنجد. آنچه در خود تصویر خوانا بماند را نمی‌تواند ببیند — پیش از ارسال، فهرست اصطلاحات بالا را با تصویر نتیجه مقایسه کنید.';

  @override
  String get redactVerifyNoText =>
      'زیر ناحیه‌های سیاه‌شده متن خوانایی نبود (مثلاً اسکن بدون لایه متن) — بررسی متن نتوانست اصطلاحی را بسنجد. تصویر نتیجه را خودتان کنترل کنید.';

  @override
  String redactVerifyPartial(String terms) {
    return 'فقط بخشی پوشانده شد — لطفاً در تصویر نتیجه کنترل کنید: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'همه اصطلاحات پوشانده‌شده دیگر در نتیجه یافت نمی‌شوند.';

  @override
  String get redactVerifyRasterNote =>
      'نتیجه یک تصویر پیکسلی بدون لایه متن است — اصطلاحات در آنجا قابل جستجو یا کپی نیستند.';

  @override
  String get redactVerifyTitle => 'بررسی کنترلی سیاه‌کردن';

  @override
  String redactVerifyWarning(String terms) {
    return 'هشدار: این اصطلاحات هنوز در نتیجه یافت شدند: $terms';
  }

  @override
  String get redactWhyBody =>
      'پوشاندن ساده متن را در PDF باقی می‌گذارد — قابل کپی می‌ماند. اینجا صفحه به‌صورت تصویر رندر می‌شود و ناحیه‌ها به‌صورت پیکسل جایگزین می‌شوند. هزینه: نتیجه یک PDF تصویری بدون لایه متن و غیرقابل جستجو است. اصل همیشه بدون تغییر می‌ماند.';

  @override
  String get redactWhyTitle => 'چرا سیاه‌کردن پیکسلی؟';

  @override
  String get reminderAddButton => 'افزودن یادآوری';

  @override
  String get reminderAnchorContractEnd => 'پایان قرارداد';

  @override
  String get reminderAnchorFieldLabel => 'نقطه مرجع';

  @override
  String get reminderAnchorNoticeDay => 'روز فسخ';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset پیش از $anchor ← تاریخ مرجع وجود ندارد';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset زودتر ← یادآوری در $date';
  }

  @override
  String get reminderValueFieldLabel => 'مقدار';

  @override
  String get reminderWholeNumberError => 'لطفاً یک عدد صحیح حداقل ۱ وارد کنید.';

  @override
  String get roomsAdd => 'اتاق';

  @override
  String get roomsAddDefect => 'افزودن عیب';

  @override
  String get roomsAddTitle => 'افزودن اتاق';

  @override
  String get roomsConditionDefect => 'عیب‌ها';

  @override
  String get roomsConditionHeader => 'وضعیت';

  @override
  String roomsConditionLine(String condition) {
    return 'وضعیت: $condition';
  }

  @override
  String get roomsConditionOk => 'سالم';

  @override
  String get roomsConditionOpen => 'باز';

  @override
  String get roomsConditionUninspected => 'بررسی نشده';

  @override
  String get roomsDefectCostHelper =>
      'برای تسویه ودیعه هنگام خروج؛ خالی = تعیین‌نشده.';

  @override
  String get roomsDefectCostInvalid => 'مبلغ معتبر نیست (مثلاً ۱۲۰٫۵۰)';

  @override
  String get roomsDefectCostLabel => 'هزینه تعمیر (اختیاری)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'عیب «$title» با همه عکس‌هایش حذف می‌شود.';
  }

  @override
  String get roomsDefectDeleteTitle => 'عیب حذف شود؟';

  @override
  String get roomsDefectDeleteTooltip => 'حذف عیب';

  @override
  String get roomsDefectDescLabel => 'توضیح';

  @override
  String get roomsDefectEditTitle => 'ویرایش عیب';

  @override
  String get roomsDefectTitleLabel => 'عنوان *';

  @override
  String get roomsDefectsHeader => 'عیب‌ها';

  @override
  String get roomsDeleteRoom => 'حذف اتاق';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'اتاق «$name» با همه عیب‌ها و عکس‌هایش حذف می‌شود.';
  }

  @override
  String get roomsDeleteRoomTitle => 'اتاق حذف شود؟';

  @override
  String get roomsEmpty => 'اتاقی وجود ندارد.';

  @override
  String get roomsNameLabel => 'نام اتاق';

  @override
  String get roomsNoDefects => 'عیبی در این اتاق نیست.';

  @override
  String get roomsNotFound => 'اتاق پیدا نشد.';

  @override
  String get roomsPhotoImportFailed => 'عکس وارد نشد';

  @override
  String get roomsPhotosLoadFailed => 'عکس‌ها بارگذاری نشدند';

  @override
  String roomsRepairCostLine(String amount) {
    return 'هزینه تعمیر: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'هزینه تعمیر: تعیین‌نشده';

  @override
  String get roomsRoom => 'اتاق';

  @override
  String get roomsTitle => 'اتاق‌ها و عیب‌ها';

  @override
  String get save => 'ذخیره';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'این جعبه پیدا نشد (جعبه $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'کد QR خارجی (اجرا نمی‌شود):\n$code';
  }

  @override
  String get scanHint =>
      'برچسب یک جعبه را در قاب نگه دارید — جعبه مستقیم باز می‌شود. کاملاً آفلاین کار می‌کند.';

  @override
  String get scanTitle => 'اسکن کد QR';

  @override
  String get scanTorchTooltip => 'چراغ‌قوه';

  @override
  String get search => 'جستجو';

  @override
  String get searchBoxGone => 'جعبه دیگر وجود ندارد.';

  @override
  String get searchBoxItems => 'محتویات جعبه';

  @override
  String get searchBoxes => 'جعبه‌ها';

  @override
  String get searchChecklist => 'چک‌لیست';

  @override
  String get searchDocuments => 'اسناد';

  @override
  String get searchEmptyPrompt =>
      'یک عبارت جستجو وارد کنید تا در همه بخش‌ها جستجو شود.';

  @override
  String get searchEntryGone => 'مورد دیگر وجود ندارد.';

  @override
  String get searchFieldLabel => 'جستجو';

  @override
  String get searchHandovers => 'تحویل‌ها';

  @override
  String get searchHintExample => 'مثلاً غذاساز، قرارداد اجاره، ثبت نشانی …';

  @override
  String get searchLedger => 'ثبت‌ها';

  @override
  String get searchLocalNote =>
      'جستجو کاملاً روی همین دستگاه اجرا می‌شود (نمایه FTS5). هیچ داده‌ای ارسال نمی‌شود.';

  @override
  String get searchNoDetailPage => 'برای این نتیجه صفحه جزئیاتی وجود ندارد.';

  @override
  String searchNoResults(String query) {
    return 'نتیجه‌ای برای «$query» پیدا نشد.';
  }

  @override
  String get searchOther => 'سایر';

  @override
  String get searchSubscriptions => 'اشتراک‌ها و قراردادها';

  @override
  String get searchTaskGone => 'وظیفه دیگر وجود ندارد.';

  @override
  String get searchTemplateDrafts => 'پیش‌نویس‌های الگو';

  @override
  String get seedItemBroadcastFee => 'ثبت دوباره هزینه پخش همگانی';

  @override
  String get seedItemCarInsurance =>
      'ثبت دوباره خودرو (در صورت وجود)، تغییر نشانی نزد بیمه‌گران';

  @override
  String get seedItemDefrostFridge => 'یخ‌زدایی یخچال، مصرف مواد منجمد';

  @override
  String get seedItemDepositReturn => 'پیگیری بازپرداخت ودیعه خانه قبلی';

  @override
  String get seedItemDepositReturnDesc => 'در دفتر ودیعه تحویل ثبت کنید.';

  @override
  String get seedItemHandoverProtocol =>
      'صورت‌جلسه تحویل خانه قدیمی و جدید با عکس + امضا';

  @override
  String get seedItemInternet => 'انتقال یا بستن قرارداد جدید اینترنت/تلفن';

  @override
  String get seedItemKeyHandoverDates =>
      'هماهنگی قرارهای تحویل کلید قدیمی/جدید';

  @override
  String get seedItemLeaseSigned =>
      'قرارداد اجاره خانه جدید امضا شد، ودیعه روشن شد';

  @override
  String get seedItemMailForwarding =>
      'ثبت درخواست هدایت مرسولات پستی نزد اداره پست';

  @override
  String get seedItemMeterPhotos => 'عکس‌گرفتن از قرائت کنتورهای خانه قدیمی';

  @override
  String get seedItemMeterPhotosDesc => 'بهتر است مستقیم در بخش تحویل ثبت شود.';

  @override
  String get seedItemMovers =>
      'رزرو شرکت اسباب‌کشی/حمل یا سازماندهی کمک‌کننده‌ها';

  @override
  String get seedItemMovingDay =>
      'روز اسباب‌کشی: شمردن جعبه‌ها، اسکن QR هنگام بارگیری/تخلیه';

  @override
  String get seedItemNamePlates =>
      'پلاک نام روی زنگ/صندوق پست، بررسی خانه از نظر عیب';

  @override
  String get seedItemNotifyAddress =>
      'اطلاع نشانی جدید به کارفرما، بیمه درمانی، بانک';

  @override
  String get seedItemPackingSupplies =>
      'تهیه جعبه، مواد بسته‌بندی، برچسب؛ خلوت‌کردن';

  @override
  String get seedItemRegistration => 'ثبت نشانی در اداره امور شهروندان';

  @override
  String get seedItemRegistrationDesc =>
      'مهلت معمول: ۱۴ روز پس از ورود — لطفاً در محل بررسی کنید.';

  @override
  String get seedItemStandingOrders =>
      'بررسی دستورهای پرداخت ثابت و اشتراک‌ها از نظر نشانی/هزینه جدید';

  @override
  String get seedItemTerminateOld => 'فسخ به‌موقع خانه قدیمی';

  @override
  String get seedItemTerminateOldDesc =>
      'مهلت را در قرارداد اجاره خودتان بررسی کنید.';

  @override
  String get seedItemUnpackInventory =>
      'همه جعبه‌ها باز شدند؟ خروجی موجودی برای بیمه اثاثیه منزل';

  @override
  String get seedItemUtilities => 'برق/گاز: لغو قدیمی، ثبت جدید';

  @override
  String get seedItemUtilitiesDesc =>
      'قرائت کنتورها را در روز تحویل یادداشت کنید (بخش تحویل).';

  @override
  String get seedKeyTypeBasement => 'زیرزمین';

  @override
  String get seedKeyTypeFlat => 'آپارتمان';

  @override
  String get seedKeyTypeFrontDoor => 'در ورودی ساختمان';

  @override
  String get seedKeyTypeGarage => 'گاراژ';

  @override
  String get seedKeyTypeMailbox => 'صندوق پست';

  @override
  String get seedKeyTypeOther => 'سایر';

  @override
  String get seedRoomBalcony => 'بالکن/تراس';

  @override
  String get seedRoomBasement => 'زیرزمین';

  @override
  String get seedRoomBathroom => 'حمام';

  @override
  String get seedRoomBedroom => 'اتاق خواب';

  @override
  String get seedRoomGarage => 'گاراژ/محل پارک';

  @override
  String get seedRoomHallway => 'راهرو';

  @override
  String get seedRoomKidsRoom => 'اتاق کودک';

  @override
  String get seedRoomKitchen => 'آشپزخانه';

  @override
  String get seedRoomLivingRoom => 'اتاق نشیمن';

  @override
  String get seedRoomOffice => 'دفتر کار';

  @override
  String get seedRoomStorage => 'انباری';

  @override
  String get seedRoomWc => 'توالت';

  @override
  String get settings => 'تنظیمات';

  @override
  String get settingsBackupReminderSubtitle =>
      'یادآوری اگر هرگز پشتیبان ساخته نشده یا بیش از ۳۰ روز گذشته باشد.';

  @override
  String get settingsBackupReminderTitle => 'یادآوری پشتیبان در صفحه خانه';

  @override
  String get settingsBrowserOpenFailed =>
      'مرورگر باز نشد — لطفاً نشانی بالا را به‌صورت دستی باز کنید.';

  @override
  String get settingsCheckUpdates => 'بررسی به‌روزرسانی‌ها';

  @override
  String get settingsCopyDiagnostics => 'کپی اطلاعات تشخیصی';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'نسخه برنامه و اطلاعات دستگاه را در حافظه موقت کپی می‌کند. هیچ‌چیز به‌صورت خودکار ارسال نمی‌شود.';

  @override
  String get settingsDiagnosticsCopied => 'اطلاعات تشخیصی کپی شد.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (ساخت $buildString)\nنسخه طرح: $schemaString\nسکو: Android (آفلاین)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'بررسی به‌روزرسانی را کاملاً مسدود می‌کند: هیچ دسترسی اینترنتی انجام نمی‌شود — حتی برای «بررسی به‌روزرسانی‌ها» هم نه.';

  @override
  String get settingsForceOfflineTitle => 'اجبار حالت آفلاین';

  @override
  String get settingsInstalledVersion => 'نسخه نصب‌شده';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageHint =>
      'زبان رابط کاربری برنامه. «زبان سیستم» زبان دستگاه شما را اگر پشتیبانی شود به کار می‌گیرد، وگرنه انگلیسی.';

  @override
  String get settingsLanguageSystem => 'زبان سیستم';

  @override
  String get settingsOpenReleasePage => 'بازکردن صفحه انتشار';

  @override
  String get settingsReminderLeadEmpty =>
      'لطفاً حداقل یک زمان پیش‌آگاهی معتبر وارد کنید.';

  @override
  String get settingsReminderLeadHelper =>
      'مثلاً «۱۴,۳» = ۱۴ و ۳ روز پیش از مهلت. از هشدارهای غیردقیق استفاده می‌شود (زنگ دقیق نیست)؛ یادآوری‌ها حدود ساعت ۰۹:۰۰ می‌رسند.';

  @override
  String get settingsReminderLeadInvalid =>
      'لطفاً فقط اعداد صحیح جداشده با ویرگول وارد کنید — ذخیره نشد.';

  @override
  String get settingsReminderLeadLabel =>
      'پیش‌آگاهی یادآوری (روز، جداشده با ویرگول)';

  @override
  String get settingsReminderLeadSaved => 'پیش‌آگاهی ذخیره شد.';

  @override
  String get settingsSectionAppearance => 'ظاهر';

  @override
  String get settingsSectionDiagnostics => 'تشخیص';

  @override
  String get settingsSectionPhotos => 'عکس‌ها';

  @override
  String get settingsSectionReminders => 'یادآوری‌ها';

  @override
  String get settingsSectionUpdates => 'به‌روزرسانی‌ها';

  @override
  String get settingsStripExifSubtitle =>
      'از جمله موقعیت‌های GPS را از عکس‌های واردشده حذف می‌کند. برای هر عکس در گفتگوی واردکردن قابل تغییر است.';

  @override
  String get settingsStripExifTitle =>
      'حذف داده‌های EXIF هنگام واردکردن (پیش‌فرض)';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeSystem => 'پیش‌فرض سیستم';

  @override
  String settingsUpdateAvailable(String version) {
    return 'نسخه $version در دسترس است';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'نسخه $version در دسترس است.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'بررسی به‌روزرسانی به‌دلیل حالت آفلاین اجباری مسدود است.';

  @override
  String get settingsUpdateCheckFailed =>
      'بررسی در حال حاضر ممکن نیست (شبکه نیست یا سرور در دسترس نیست) — برنامه به‌صورت آفلاین به‌طور عادی کار می‌کند.';

  @override
  String get settingsUpdateInfoText =>
      'برنامه کاملاً آفلاین کار می‌کند. فقط بررسی به‌روزرسانی از اینترنت استفاده می‌کند: یک فایل نسخه کوچک دانلود و نسخه مقایسه می‌شود — هیچ داده‌ای از دستگاه شما ارسال نمی‌شود. به‌روزرسانی‌ها را خودتان از صفحه انتشار دانلود می‌کنید؛ برنامه چیزی را خودش نصب نمی‌کند.';

  @override
  String get settingsUpdateUpToDate => 'شما به‌روز هستید.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (ساخت $buildString)';
  }

  @override
  String get signAnyway => 'به هر حال امضا کن';

  @override
  String get signBackToCheck => 'بازگشت به بررسی';

  @override
  String get signBothRequired =>
      'هر دو امضا لازم است (لطفاً درست امضا کنید، نه فقط لمس).';

  @override
  String get signChooseTitle => 'انتخاب امضا';

  @override
  String get signClearSignature => 'پاک‌کردن امضا';

  @override
  String get signConfirmMessage =>
      'پس از امضا، صورت‌جلسه قفل می‌شود و دیگر قابل تغییر نیست. زنجیره هش منجمد می‌شود. اصلاحات پس از آن فقط به‌صورت نسخه جدید ممکن است.';

  @override
  String get signConfirmTitle => 'تحویل امضا شود؟';

  @override
  String signCreatedOn(String date) {
    return 'ساخته‌شده در $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'امضای «$name» با فایل‌هایش حذف می‌شود. PDFهای ساخته‌شده بدون تغییر می‌مانند.';
  }

  @override
  String get signDeleteTitle => 'امضا حذف شود؟';

  @override
  String get signDeleteTooltip => 'حذف امضا';

  @override
  String get signDeleted => 'امضا حذف شد.';

  @override
  String get signDisclaimerShort =>
      'امضاها امضاهای الکترونیکی ساده هستند و امضای الکترونیکی واجد شرایط طبق eIDAS نیستند. زنجیره هش تغییرات بعدی را قابل تشخیص می‌کند.';

  @override
  String get signDisclaimerTime =>
      'توجه: زمان‌ها از ساعت دستگاه می‌آیند و ضد دست‌کاری نیستند. امضاها امضای الکترونیکی واجد شرایط طبق eIDAS نیستند.';

  @override
  String get signDrawNew => 'کشیدن جدید';

  @override
  String get signDrawNewEllipsis => 'کشیدن جدید …';

  @override
  String get signDrawTitle => 'کشیدن امضا';

  @override
  String get signEmptyOrTooShort => 'امضا خالی یا خیلی کوتاه است.';

  @override
  String get signEmptyText =>
      'هنوز امضایی ذخیره نشده است.\nیک امضا بکشید و هر چند بار خواستید برای جاسازی در PDFها استفاده کنید.';

  @override
  String get signFileMissing => 'فایل گمشده است!';

  @override
  String get signImageNote =>
      'امضا به‌صورت تصویر درج می‌شود. این امضای دیجیتال (رمزنگاری) نیست.';

  @override
  String get signIncompleteText =>
      'این موارد هنوز گمشده‌اند. می‌توانید اکنون به بررسی برگردید یا آگاهانه به هر حال امضا کنید.';

  @override
  String get signIncompleteTitle => 'صورت‌جلسه هنوز ناقص است';

  @override
  String get signInfoBody =>
      'یک‌بار بکشید، هر چند بار خواستید روی صفحه‌های PDF قرار دهید. فقط ترسیم حرکت (شفاف) ذخیره می‌شود — این امضای الکترونیکی واجد شرایط طبق eIDAS نیست.';

  @override
  String get signInfoTitle => 'امضاهای ذخیره‌شده برای چه هستند؟';

  @override
  String get signIntro =>
      'هر دو طرف مستقیم روی دستگاه امضا می‌کنند. سپس زنجیره هش محاسبه و تحویل قفل می‌شود.';

  @override
  String signLandlordSignature(String name) {
    return 'امضای موجر ($name)';
  }

  @override
  String get signNameHint => 'مثلاً نام من';

  @override
  String get signNameLabel => 'نام امضا';

  @override
  String get signNameRequired => 'لطفاً نامی برای امضا وارد کنید.';

  @override
  String get signNavSubtitleSigned => 'بررسی امضاها و زنجیره هش';

  @override
  String get signNavSubtitleUnsigned =>
      'مستأجر و موجر امضا کنند، زنجیره هش منجمد شود';

  @override
  String get signNoneYetLong =>
      'هنوز امضای ذخیره‌شده‌ای نیست — ابتدا در «امضاهای ذخیره‌شده» یکی بسازید.';

  @override
  String get signNoneYetShort =>
      'هنوز امضایی ذخیره نشده است — ابتدا یکی بسازید.';

  @override
  String get signNowButton => 'اکنون امضا و قفل کن';

  @override
  String get signPadLabel => 'امضا';

  @override
  String get signPlaceTitle => 'قرار دادن امضا';

  @override
  String get signRenderFailed => 'امضا رندر نشد.';

  @override
  String get signSaved => 'امضا ذخیره شد.';

  @override
  String get signSavedFile => 'امضا ذخیره شد (فایل SVG)';

  @override
  String get signSavedTitle => 'امضاهای ذخیره‌شده';

  @override
  String get signSignedSubtitle => 'این تحویل قفل است.';

  @override
  String get signSignedTitle => 'امضا شد';

  @override
  String get signSigningButton => 'در حال امضا …';

  @override
  String get signSuccess => 'تحویل امضا و قفل شد.';

  @override
  String signTenantSignature(String name) {
    return 'امضای مستأجر ($name)';
  }

  @override
  String get signTitle => 'امضا';

  @override
  String get signUndoStroke => 'برگرداندن آخرین حرکت';

  @override
  String get signViewTitle => 'مشاهده امضاها';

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
      other: '$charsString نویسه',
      one: '۱ نویسه',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString واژه',
      one: '۱ واژه',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString خط',
      one: '۱ خط',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '۰ نویسه';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» برای همیشه حذف می‌شود.';
  }

  @override
  String get storageDeleteExportTitle => 'خروجی حذف شود؟';

  @override
  String get storageDeleteExportTooltip => 'حذف خروجی';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» برای همیشه حذف می‌شود. این کار قابل برگشت نیست.';
  }

  @override
  String get storageDeleteFileTitle => 'فایل حذف شود؟';

  @override
  String get storageDeleteFileTooltip => 'حذف فایل';

  @override
  String get storageEmptyReport => 'گزارشی در دسترس نیست.';

  @override
  String get storageExportsSection => 'خروجی‌ها';

  @override
  String get storageHealthSubtitle =>
      'بررسی پیشرفته: پایگاه داده، نمایه جستجو، فایل‌ها، زنجیره‌های هش، مجوزها، وضعیت به‌روزرسانی و آفلاین. فقط خواندنی؛ تعمیر فقط با اقدام صریح.';

  @override
  String get storageIntegrityError => 'یکپارچگی پایگاه داده: خطا';

  @override
  String get storageIntegrityNote =>
      'با PRAGMA integrity_check بررسی شد. در صورت خطا، لطفاً پشتیبانی از یک فایل سالم بازیابی کنید.';

  @override
  String get storageIntegrityOk => 'یکپارچگی پایگاه داده: سالم';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فایل رسانه‌ای',
      one: '۱ فایل رسانه‌ای',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'فایل خروجی وجود ندارد.';

  @override
  String get storageNoOrphans => 'فایل یتیمی پیدا نشد.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فایل بدون ارجاع',
      one: '۱ فایل بدون ارجاع',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'این فایل‌ها دیگر توسط هیچ موردی استفاده نمی‌شوند. حذف دائمی است.';

  @override
  String get storageOrphansSection => 'فایل‌های رسانه‌ای بدون ارجاع (یتیم)';

  @override
  String get storageTitle => 'حافظه و یکپارچگی';

  @override
  String storageTotalSize(String size) {
    return 'حجم کل: $size';
  }

  @override
  String get subAddTitle => 'افزودن اشتراک';

  @override
  String get subAmountLabel => 'مبلغ';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/ماه)';
  }

  @override
  String get subBillingLabel => 'صورت‌حساب';

  @override
  String subCancelBySuffix(String date) {
    return '\nفسخ تا: $date';
  }

  @override
  String get subCycleHalfyearly => 'شش‌ماهه';

  @override
  String get subCycleMonthly => 'ماهانه';

  @override
  String get subCycleQuarterly => 'سه‌ماهه';

  @override
  String get subCycleWeekly => 'هفتگی';

  @override
  String get subCycleYearly => 'سالانه';

  @override
  String get subDeadlinePassedSuffix => ' — مهلت گذشته است!';

  @override
  String subDeleteMessage(String title) {
    return 'اشتراک «$title» حذف می‌شود.';
  }

  @override
  String get subDeleteTitle => 'اشتراک حذف شود؟';

  @override
  String get subEditTitle => 'ویرایش اشتراک';

  @override
  String get subEmpty =>
      'اشتراک یا قراردادی ثبت نشده است.\nقراردادهای جاری‌تان را وارد کنید تا هزینه‌های ماهانه و سالانه و مهلت‌های فسخ را زیر نظر داشته باشید.';

  @override
  String get subFab => 'اشتراک';

  @override
  String subMarkCancelledMessage(String title) {
    return 'اشتراک «$title» به‌عنوان فسخ‌شده علامت می‌خورد و دیگر در بار ماهانه حساب نمی‌شود.';
  }

  @override
  String get subMarkCancelledTitle => 'به‌عنوان فسخ‌شده علامت بخورد؟';

  @override
  String get subMarkCancelledTooltip => 'علامت به‌عنوان فسخ‌شده';

  @override
  String get subMonthlyTotalTitle => 'بار ماهانه همه اشتراک‌ها';

  @override
  String get subNextRenewalLabel => 'تمدید بعدی / پایان قرارداد';

  @override
  String get subNotFound => 'اشتراک پیدا نشد.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'فسخ حداکثر تا: $deadline (تمدید: $renewal)';
  }

  @override
  String get subNoticePeriodHelper => '«فسخ تا» = تمدید منهای مهلت.';

  @override
  String subPerYear(String amount) {
    return 'در سال: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'برآورد: $monthly در ماه · $yearly در سال';
  }

  @override
  String get subProviderLabel => 'ارائه‌دهنده';

  @override
  String subRenewalSuffix(String date) {
    return '\nتمدید: $date';
  }

  @override
  String get subTitle => 'اشتراک‌ها و قراردادها';

  @override
  String get termAidCatAll => 'همه';

  @override
  String get termAidCatBehoerde => 'ادارات و مدارک اثباتی';

  @override
  String get termAidCatGeld => 'پول و ودیعه';

  @override
  String get termAidCatUebergabe => 'تحویل';

  @override
  String get termAidCatUmzug => 'اسباب‌کشی و لجستیک';

  @override
  String get termAidCatVertrag => 'قرارداد و فسخ';

  @override
  String get termAidDisclaimer =>
      'راهنمای کوتاه برای زندگی روزمره — مشاوره حقوقی نیست.';

  @override
  String get termAidEntrySubtitle =>
      'اصطلاحات تخصصی آلمانی ترجمه و کوتاه توضیح داده شده‌اند';

  @override
  String get termAidExplanationLabel => 'توضیح به آلمانی';

  @override
  String get termAidGermanLabel => 'اصطلاح آلمانی';

  @override
  String get termAidIntro =>
      'اصطلاحات تخصصی آلمانی درباره اجاره و اسباب‌کشی — ترجمه و کوتاه توضیح داده شده‌اند تا بتوانید نامه‌ها، قراردادها و اسناد را درست دسته‌بندی کنید.';

  @override
  String get termAidNoResults => 'اصطلاحی پیدا نشد.';

  @override
  String get termAidSearchHint => 'جستجوی اصطلاح …';

  @override
  String get termAidTitle => 'راهنمای اصطلاحات آلمانی';

  @override
  String tplAddEntry(String label) {
    return '$label: افزودن مورد';
  }

  @override
  String get tplAddItem => 'افزودن قلم';

  @override
  String get tplAlignCenter => 'وسط‌چین';

  @override
  String get tplAlignLeft => 'چپ';

  @override
  String get tplApply => 'اعمال';

  @override
  String get tplChangeDesign => 'تغییر طرح';

  @override
  String get tplChoosePhoto => 'انتخاب عکس';

  @override
  String get tplContinueToForm => 'ادامه به فرم';

  @override
  String get tplContinueToText => 'ادامه به متن';

  @override
  String get tplCreatePdf => 'ساختن PDF';

  @override
  String get tplCustomRateHint => 'مثلاً ۸٫۵';

  @override
  String get tplCustomRateLabel => 'نرخ سفارشی (به درصد)';

  @override
  String get tplDesignIntro =>
      'ابتدا یک طرح انتخاب کنید. بعداً می‌توانید با همان داده‌ها آن را تغییر دهید.';

  @override
  String get tplDocumentGone => 'این سند دیگر وجود ندارد.';

  @override
  String get tplDocumentNotFound => 'سند پیدا نشد';

  @override
  String get tplDocumentTextLabel => 'متن سند (آزادانه قابل ویرایش)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'مورد $numberString';
  }

  @override
  String get tplExport => 'خروجی';

  @override
  String get tplExportCancelled => 'خروجی لغو شد.';

  @override
  String get tplFillAtLeastOneItem => 'لطفاً حداقل یک قلم را پر کنید.';

  @override
  String tplFillField(String label) {
    return 'لطفاً «$label» را پر کنید.';
  }

  @override
  String get tplFullTextNote => 'همیشه متن کامل در PDF گرفته می‌شود.';

  @override
  String get tplItemDescription => 'توضیح';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'قلم $numberString';
  }

  @override
  String get tplItemQuantity => 'تعداد';

  @override
  String get tplItemUnitPrice => 'قیمت واحد';

  @override
  String get tplItems => 'اقلام';

  @override
  String get tplPdfSaved => 'PDF ذخیره شد.';

  @override
  String get tplPdfSavedToVault => 'PDF در گاوصندوق ذخیره شد.';

  @override
  String get tplPdfShared => 'PDF به اشتراک گذاشته شد.';

  @override
  String get tplPhotoTaken => 'عکس گرفته شد.';

  @override
  String get tplRemoveEntry => 'حذف مورد';

  @override
  String get tplRemoveItem => 'حذف قلم';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'فیلد اجباری گمشده است: $label';
  }

  @override
  String get tplReset => 'بازنشانی';

  @override
  String get tplSaveToVault => 'ذخیره در گاوصندوق';

  @override
  String get tplSaveToVaultAgain => 'ذخیره دوباره در گاوصندوق';

  @override
  String get tplSavedInVaultBanner => 'این PDF در گاوصندوق ذخیره شده است.';

  @override
  String get tplShare => 'اشتراک‌گذاری';

  @override
  String get tplSmallBusinessNote =>
      'کسب‌وکار کوچک (§ 19 UStG): بدون مالیات بر ارزش افزوده.';

  @override
  String get tplStepDesign => 'طرح';

  @override
  String get tplStepForm => 'فرم';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'گام $stepString از $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'متن';

  @override
  String tplTotalsGross(String gross) {
    return 'کل: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'خالص $net · مالیات بر ارزش افزوده $vat';
  }

  @override
  String get tplTypoAccentColor => 'رنگ نوار تأکید/سربرگ';

  @override
  String get tplTypoBodyText => 'متن بدنه';

  @override
  String get tplTypoBodyWeight => 'وزن متن بدنه';

  @override
  String get tplTypoCustomColorLabel => 'رنگ سفارشی (Hex، مثلاً 37474F)';

  @override
  String get tplTypoDefault => 'پیش‌فرض';

  @override
  String tplTypoDesignNote(String name) {
    return 'طرح: $name — تغییرات با پیش‌نویس ذخیره می‌شوند.';
  }

  @override
  String get tplTypoFontFamily => 'خانواده قلم';

  @override
  String get tplTypoFontSizeTotal => 'اندازه قلم کلی';

  @override
  String get tplTypoHeaderAlign => 'تراز سربرگ';

  @override
  String get tplTypoHeadingLetterSpacing => 'فاصله حروف عنوان‌ها';

  @override
  String get tplTypoHeadingWeight => 'وزن عنوان‌ها';

  @override
  String get tplTypoHeadings => 'عنوان‌ها';

  @override
  String get tplTypoLineSpacing => 'فاصله خطوط';

  @override
  String get tplTypoOverflowWarning =>
      'توجه: اندازه انتخاب‌شده بسیار بزرگ است. بخش‌های طولانی ممکن است به همین دلیل به صفحه‌های بعدی سرریز شوند یا در چیدمان‌های ثابت (نوار کناری/نوار سربرگ) بیرون بزنند — پیش‌نمایش نتیجه را بدون تغییر نشان می‌دهد.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'رنگ متن';

  @override
  String get tplTypography => 'تایپوگرافی';

  @override
  String get tplWeightBold => 'پررنگ';

  @override
  String get tplWeightLight => 'سبک';

  @override
  String get tplWeightMedium => 'متوسط';

  @override
  String get tplWeightRegular => 'عادی';

  @override
  String get tplWeightThin => 'نازک';

  @override
  String get unitDays => 'روز';

  @override
  String get unitMonths => 'ماه';

  @override
  String get unitWeeks => 'هفته';

  @override
  String get vaultCategoryContract => 'قرارداد';

  @override
  String get vaultCategoryIdCopy => 'کپی کارت شناسایی';

  @override
  String get vaultCategoryInsurance => 'بیمه';

  @override
  String get vaultCategoryInvoice => 'فاکتور';

  @override
  String get vaultCategoryOther => 'سایر';

  @override
  String get vaultCategoryWarranty => 'گارانتی';

  @override
  String get vaultCreateImportFile => 'واردکردن فایل';

  @override
  String get vaultCreateImportFileSubtitle =>
      'قرار دادن فایل موجود (PDF، تصویر، متن …) در گاوصندوق';

  @override
  String get vaultCreateNewTextDoc => 'سند متنی جدید';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'نوشتن در ویرایشگر — با قالب‌بندی، جدول و تصویر، در هر زمان دوباره قابل ویرایش';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · فسخ تا $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · پایان $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · یادآوری روشن';

  @override
  String get vaultDocumentFab => 'سند';

  @override
  String get vaultEmergencyTileSubtitle =>
      'داده‌های اضطراری به‌صورت PDF قابل چاپ';

  @override
  String get vaultEmptyCategory => 'سندی در این دسته نیست.';

  @override
  String get vaultEmptyDocuments =>
      'هنوز سندی در گاوصندوق نیست.\nاسناد از طریق انتخاب فایل وارد می‌شوند و روی دستگاه می‌مانند.';

  @override
  String get vaultFilterAll => 'همه';

  @override
  String get vaultNotes => 'یادداشت‌ها';

  @override
  String get vaultNotificationsNotAllowed =>
      'اعلان‌ها مجاز نیستند — مهلت در برنامه دیده می‌شود، اما یادآوری نمی‌رسد.';

  @override
  String get vaultPdfToolsTile => 'ابزارهای PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'ادغام، فشرده‌سازی، جاسازی امضا، سیاه‌کردن واقعی';

  @override
  String get vaultSaving => 'در حال ذخیره …';

  @override
  String get vaultShare => 'اشتراک‌گذاری';

  @override
  String get vaultStatus => 'وضعیت';

  @override
  String get vaultSubsTileSubtitle => 'هزینه‌های ماهانه/سالانه و مهلت‌های فسخ';

  @override
  String get vaultTitle => 'گاوصندوق و مهلت‌ها';

  @override
  String get vaultTitleRequired => 'لطفاً عنوان وارد کنید';

  @override
  String get vaultUnitLabel => 'واحد';

  @override
  String get csvAddColumn => 'افزودن ستون';

  @override
  String get csvAddRow => 'افزودن ردیف';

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

    return 'خانه $rowString، $colString';
  }

  @override
  String get csvDeleteColumn => 'حذف ستون';

  @override
  String get csvDeleteRow => 'حذف ردیف';

  @override
  String get csvEditorTitle => 'ویرایشگر جدول';

  @override
  String get csvExportCsv => 'خروجی به‌صورت CSV';

  @override
  String get csvExportPdf => 'خروجی به‌صورت PDF';

  @override
  String get csvFilterHint => 'فیلتر (فیلتر کردن ردیف‌ها)';

  @override
  String get csvFormulaHint =>
      'توجه: محتوایی که با =، +، - یا @ شروع می‌شود، هنگام خروجی گرفتن به‌صورت متن خنثی می‌شود.';

  @override
  String get csvFormulaWarning =>
      'برخی خانه‌ها با =، +، - یا @ شروع می‌شوند. هنگام ذخیره و خروجی گرفتن، آن‌ها به‌صورت متن خنثی می‌شوند تا برنامه‌های صفحه‌گسترده آن‌ها را به‌عنوان فرمول اجرا نکنند.';

  @override
  String get csvFormulaWarningTitle => 'محافظت از فرمول فعال است';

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

    return 'جداکننده: $delimiter · رمزگذاری: $encoding · $rowsString ردیف · $colsString ستون';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'پیش‌نمایش به $countString ردیف اول محدود است.';
  }

  @override
  String get csvSortAsc => 'مرتب‌سازی صعودی';

  @override
  String get csvSortDesc => 'مرتب‌سازی نزولی';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'جدول $cellsString خانه دارد — ویرایشگر حداکثر $maxString خانه را پشتیبانی می‌کند.';
  }

  @override
  String get docEditRaw => 'ویرایش متن خام';

  @override
  String get docFind => 'جستجو';

  @override
  String get docFindHint => 'متن جستجو';

  @override
  String get docFindNext => 'بعدی';

  @override
  String get docFindPrevious => 'قبلی';

  @override
  String get docNoMatches => 'موردی یافت نشد';

  @override
  String get docReplace => 'جایگزینی';

  @override
  String get docReplaceAll => 'جایگزینی همه';

  @override
  String get docReplaceHint => 'جایگزین';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString جایگزینی انجام شد.';
  }

  @override
  String get docxStructExportDocx => 'خروجی به‌صورت DOCX';

  @override
  String get docxStructExportPdf => 'خروجی به‌صورت PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'عنوان $levelString';
  }

  @override
  String get docxStructHint =>
      'برای ویرایش متن یک بلوک، روی آن ضربه بزنید. قالب‌بندی و تصاویر حفظ می‌شوند.';

  @override
  String get docxStructListItem => 'مورد فهرست';

  @override
  String get docxStructParagraph => 'پاراگراف';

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

    return 'جدول ($rowsString ردیف، $colsString ستون)';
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

    return 'خانه $rowString، $colString';
  }

  @override
  String get docxStructTitle => 'ویرایشگر ساختار';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'سند $paragraphsString پاراگراف دارد — ویرایشگر ساختار حداکثر $maxString پاراگراف را پشتیبانی می‌کند.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'فایل CSV دارای یک علامت نقل‌قول بسته‌نشده است.';

  @override
  String get errTextOddUtf16Length =>
      'فایل متنی آسیب دیده است (تعداد بایت فرد برای UTF-16).';

  @override
  String get errZipEntryTooLarge =>
      'یکی از موارد موجود در بایگانی بیش از حد بزرگ است.';

  @override
  String get errZipInvalid => 'بایگانی یک ZIP معتبر نیست.';

  @override
  String get errZipSuspiciousRatio =>
      'بایگانی نسبت فشرده‌سازی مشکوکی دارد و رد شد.';

  @override
  String get errZipTooLarge => 'بایگانی در مجموع بیش از حد بزرگ است.';

  @override
  String get errZipTooManyEntries => 'بایگانی موارد زیادی دارد.';

  @override
  String get errZipUnsafeName => 'بایگانی دارای نام فایل ناامن است و رد شد.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'رمزگذاری: $encoding · پایان خط: $lineEnding · نسخه $versionString';
  }

  @override
  String get extDocImportedLabel => 'وارد شده';

  @override
  String get extDocLegacyFormat =>
      'این قالب قدیمی (.doc/.odt) فقط قابل ذخیره و اشتراک‌گذاری است. برای ویرایش آن، ابتدا آن را به یک قالب مدرن (مثلاً DOCX) تبدیل کنید.';

  @override
  String get extDocLegacyTitle => 'قالب قدیمی — فقط نمایش';

  @override
  String get extDocOpenEditor => 'باز کردن در ویرایشگر (رمزگذاری حفظ می‌شود)';

  @override
  String get extDocProvenanceTitle => 'مبدأ';

  @override
  String get extDocReadFailed => 'فایل قابل خواندن نبود.';

  @override
  String get extDocRedo => 'انجام دوباره';

  @override
  String get extDocSaveBackFailed =>
      'ذخیره در فایل اصلی ناموفق بود — نسخه گاوصندوق ذخیره شد.';

  @override
  String get extDocSaveBackNoGrant =>
      'مجوز نوشتن برای فایل اصلی وجود ندارد — نسخه گاوصندوق ذخیره شد.';

  @override
  String get extDocSaveToOriginal => 'ذخیره در فایل اصلی';

  @override
  String get extDocSavedToOriginal => 'در فایل اصلی و گاوصندوق ذخیره شد.';

  @override
  String get extDocTooLarge => 'فایل برای باز کردن بیش از حد بزرگ است.';

  @override
  String get extDocTooLargeForEditor =>
      'فایل برای ویرایشگر بیش از حد بزرگ است.';

  @override
  String get extDocUndo => 'برگرداندن';

  @override
  String get extDocUnsupported => 'این قالب فقط قابل ذخیره و اشتراک‌گذاری است.';

  @override
  String get extDocVersionLabel => 'نسخه';
}
