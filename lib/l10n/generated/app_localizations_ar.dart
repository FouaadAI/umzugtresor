// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get add => 'إضافة';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' في $countString من عمليات التسليم لا توجد بصمات للمكونات (بيانات قديمة) — وهناك تسري فقط النتيجة الإجمالية للسلسلة.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' المكونات المختلفة: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'التسليم $label ($id): السلسلة غير متطابقة.';
  }

  @override
  String get auditChainNone => 'لا توجد عمليات تسليم موقّعة — لا شيء للفحص.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'تم التحقق من جميع عمليات التسليم الموقّعة وعددها $totalString (بصمة السلسلة، وحيثما وجدت بصمات المكونات، متطابقة).';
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

    return 'تم التحقق من $okString من $totalString من عمليات التسليم الموقّعة، و$failuresString فيها اختلاف/خطأ. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'توجد $countString من عمليات التسليم الموقّعة، لكن التحقق لم يكن متاحًا في هذا السياق.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'التسليم $id: فشل التحقق ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'تعذر تنفيذ فحص السلامة ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' بالإضافة إلى $countString من انتهاكات المفاتيح الخارجية (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'لم يُرجع PRAGMA integrity_check أي نتيجة.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (حرفيًا). PRAGMA foreign_key_check: لا انتهاكات. إصدار المخطط $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' يرجى الاستعادة من نسخة احتياطية من ملف سليم.';

  @override
  String auditDbViolations(String violations) {
    return 'أبلغ PRAGMA integrity_check عن: $violations';
  }

  @override
  String get auditFilesClean => 'لا توجد ملفات يتيمة ولا ملفات مفقودة.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString من إدخالات قاعدة البيانات بدون ملف (مفقودة): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString من الملفات اليتيمة بدون إدخال في قاعدة البيانات. ';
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

    return '$onDiskString من الملفات في مجلد الوسائط، و$referencedString من المسارات المشار إليها، و$thumbnailsString من الصور المصغرة (مشتقة، بدون مرجع خاص بها). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'يشير $countString من أسطر الفهرس إلى سجلات لم تعد موجودة (قد تظهر نتائج بحث قديمة).';
  }

  @override
  String get auditFtsIntegrityError =>
      'أبلغ أمر FTS5 ‏«integrity-check» عن خطأ.';

  @override
  String get auditFtsIntegrityOk =>
      'عمل أمر FTS5 ‏«integrity-check» بنجاح (البنية الداخلية للفهرس سليمة).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'أمر FTS5 ‏«integrity-check» غير مدعوم من إصدار SQLite المرفق — تم بدلًا من ذلك فحص مطابقة المراجع أدناه.';

  @override
  String get auditFtsMissing =>
      'جدول FTS5 ‏«search_index» غير موجود — يعود البحث النصي الكامل إلى بحث LIKE الأبطأ.';

  @override
  String get auditFtsNoDangling =>
      'لا تشير أي أسطر في الفهرس إلى سجلات محذوفة.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'أسطر الفهرس: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'تم فحص جميع الملفات ذات البصمة المحفوظة وعددها $totalString (لم يكن اختصار العينة ضروريًا).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString من الملفات لا تطابق البصمة المحفوظة أو مفقودة: $list';
  }

  @override
  String get auditHashesNone =>
      'لا توجد ملفات ذات بصمة SHA-256 محفوظة — لا شيء للفحص.';

  @override
  String get auditHashesOkSuffix => 'جميع البصمات المفحوصة متطابقة.';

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

    return 'عينة من $checkedString ملف (من $totalString ملف ذي بصمة محفوظة؛ حد $limitString لأسباب الأداء، والاختيار بترتيب المسار — الملفات المتبقية وعددها $restString لم تكن جزءًا من العينة).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«فرض وضع عدم الاتصال» مفعّل: فحص التحديثات محظور بالكامل، ولا يحدث أي وصول إلى الإنترنت.';

  @override
  String get auditOfflineNotForced =>
      '«فرض وضع عدم الاتصال» غير مفعّل: يبقى الاستخدام الوحيد للشبكة في التطبيق هو فحص التحديثات الاختياري؛ وتعمل جميع الوظائف دون اتصال.';

  @override
  String get auditPermBootPurpose =>
      'إعادة جدولة التذكيرات بعد إعادة تشغيل الجهاز.';

  @override
  String get auditPermCameraPurpose => 'مسح QR والصور في التطبيق.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString من الأذونات معلنة في البيان. ';
  }

  @override
  String get auditPermInternetPurpose => 'لفحص التحديثات فقط (ملف إصدار صغير).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'لا يمكن فحصه فرديًا أثناء التشغيل (لا توجد آلية متاحة) — معلن فقط.';

  @override
  String get auditPermNotificationsPurpose =>
      'تذكيرات محلية بالمواعيد النهائية.';

  @override
  String get auditPermRuntimeDenied => 'حالة التشغيل: غير ممنوح.';

  @override
  String get auditPermRuntimeGranted => 'حالة التشغيل: ممنوح.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'حالة التشغيل غير قابلة للاستعلام هنا.';

  @override
  String get auditPermRuntimeUnknown => 'تعذر تحديد حالة التشغيل.';

  @override
  String get auditPermVibratePurpose => 'الاهتزاز عند الإشعارات.';

  @override
  String get auditReasonHashDiffers => 'البصمة مختلفة';

  @override
  String get auditReasonMissing => 'الملف مفقود';

  @override
  String get auditReasonUnreadable => 'غير قابل للقراءة';

  @override
  String get auditSourceDefectPhoto => 'صورة عيب';

  @override
  String get auditSourceMeterPhoto => 'صورة عداد';

  @override
  String get auditSourceMoveCasePhoto => 'صورة إرجاع/ضرر';

  @override
  String get auditSourceSignature => 'توقيع محفوظ (SVG)';

  @override
  String get auditSourceVaultDocument => 'مستند في الخزنة';

  @override
  String get auditTitleDbIntegrity => 'سلامة قاعدة البيانات';

  @override
  String get auditTitleFileHashes => 'بصمات الملفات (SHA-256)';

  @override
  String get auditTitleFiles => 'مطابقة الملفات';

  @override
  String get auditTitleFts => 'فهرس البحث (FTS5)';

  @override
  String get auditTitleHashChain => 'سلسلة بصمات عمليات التسليم الموقّعة';

  @override
  String get auditTitleOfflineMode => 'وضع عدم الاتصال';

  @override
  String get auditTitlePermissions => 'الأذونات';

  @override
  String get auditTitleUpdateCheck => 'آخر فحص للتحديثات';

  @override
  String get auditUpdateNotStored =>
      'غير محفوظ: لا يحفظ التطبيق حاليًا وقت ونتيجة فحص التحديثات بشكل دائم — النتيجة مرئية فقط أثناء الجلسة الحالية في الإعدادات («البحث عن تحديثات»). ولذلك لا يمكن عرض وقت أقدم بصدق.';

  @override
  String get backup => 'النسخ الاحتياطي';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString سجل',
      many: '$countString سجلًا',
      few: '$countString سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
      zero: 'لا سجلات',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'يرجى التأكيد أدناه: فقدان كلمة المرور = فقدان النسخة الاحتياطية.';

  @override
  String get backupContinue => 'متابعة';

  @override
  String get backupContinueWithout => 'المتابعة بدون ذلك';

  @override
  String get backupCreateFull => 'إنشاء نسخة احتياطية كاملة مشفرة';

  @override
  String get backupCreatePartial => 'إنشاء نسخة احتياطية جزئية مشفرة';

  @override
  String get backupEnterPasswordFirst =>
      'يرجى إدخال كلمة مرور النسخة الاحتياطية أولًا.';

  @override
  String get backupExportCancelled =>
      'توجد النسخة الاحتياطية في مجلد التطبيق (أُلغي التصدير).';

  @override
  String get backupFailed => 'فشلت النسخة الاحتياطية';

  @override
  String get backupFreeSpaceNote =>
      'يرجى التحقق قبل الإنشاء من وجود مساحة حرة كافية في الموقع المستهدف — لا يمكن الاستعلام عن المساحة الحرة بشكل موثوق من داخل التطبيق.';

  @override
  String get backupFromNewerVersion =>
      'هذه النسخة الاحتياطية من إصدار أحدث من التطبيق. يرجى تحديث التطبيق أولًا — لم يتغير شيء.';

  @override
  String get backupFullSelectionNote =>
      'تم اختيار جميع المجالات: ستُنشأ نسخة احتياطية كاملة.';

  @override
  String get backupLoadingOverview => 'جارٍ قراءة المخزون …';

  @override
  String get backupLossCheckbox =>
      'أعلم: إذا فقدت كلمة المرور، فستفقد النسخة الاحتياطية نهائيًا.';

  @override
  String get backupNoCloudText =>
      'لا يخزن UmzugTresor أي شيء على خوادم. النسخة الاحتياطية المشفرة هي الضمان الوحيد. بدون كلمة المرور لا يمكن لأحد فتح النسخة الاحتياطية — ولا حتى الدعم. فقدان كلمة المرور = فقدان النسخة الاحتياطية.';

  @override
  String get backupNoCloudTitle => 'لا توجد نسخة احتياطية سحابية';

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

    return '$area: $recordsString سجل، $mediaString ملف وسائط ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'قاعدة البيانات: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'المساحة التقديرية اللازمة للاختيار: $size (تقدير)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'المساحة التقديرية اللازمة للاختيار: $size (تقدير، حد أعلى — النسخة الجزئية عادة أصغر)';
  }

  @override
  String get backupOverviewLoadFailed => 'تعذر تحميل النظرة العامة';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'إصدار التطبيق $appVersion · مخطط قاعدة البيانات $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'تم استيراد المجالات $areas من النسخة الاحتياطية. جميع المجالات الأخرى لم تتغير. لا يلزم إعادة تشغيل التطبيق.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'اكتملت الاستعادة الجزئية';

  @override
  String get backupPartialSelectionNote =>
      'نسخة جزئية: تدخل المجالات المختارة فقط في النسخة الاحتياطية؛ وعند الاستعادة تبقى جميع المجالات الأخرى دون تغيير.';

  @override
  String get backupPasswordLabel =>
      'كلمة مرور النسخة الاحتياطية (10 أحرف على الأقل)';

  @override
  String get backupPasswordRepeatLabel => 'تكرار كلمة المرور';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'قوة كلمة المرور: $strengthString من 4';
  }

  @override
  String get backupPasswordsMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get backupPickFile => 'اختيار ملف النسخة الاحتياطية وعرض المعاينة';

  @override
  String get backupRestoreAborted => 'أُلغيت الاستعادة — لم يتغير شيء.';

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

    return 'عمليات الانتقال: $movesString، المستندات: $documentsString، ملفات الوسائط: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'لم يتم استبدال البيانات الحالية.';

  @override
  String get backupRestoreDoneMessage =>
      'يرجى الآن إنهاء التطبيق بالكامل وإعادة تشغيله، حتى تُفتح قاعدة البيانات المستعادة.';

  @override
  String get backupRestoreDoneTitle => 'اكتملت الاستعادة';

  @override
  String get backupRestoreFullNote =>
      'ستُحفظ البيانات الحالية أولًا في مجلد التطبيق ثم تُستبدل بالنسخة الاحتياطية. ';

  @override
  String get backupRestoreFullTitle => 'استعادة النسخة الاحتياطية؟';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'أُنشئت في $createdAt\nإصدار التطبيق $appVersion، المخطط $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'ملاحظة: ستتم المتابعة بدون نسخة أمان.';

  @override
  String get backupRestoreOperation => 'الاستعادة';

  @override
  String get backupRestorePartialNote =>
      'تُستبدل المجالات المضمنة فقط؛ وتبقى جميع البيانات الأخرى دون تغيير. ';

  @override
  String get backupRestorePartialTitle => 'استعادة نسخة جزئية؟';

  @override
  String get backupRestorePasswordLabel => 'كلمة مرور النسخة الاحتياطية';

  @override
  String get backupRestoreSafetyOffer =>
      'يُعرض قبل ذلك إنشاء نسخة أمان من المخزون الحالي.';

  @override
  String get backupRestoreScopeFull => 'نسخة احتياطية كاملة';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'النطاق: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'نسخة جزئية ($areas)';
  }

  @override
  String get backupRestoreSection => 'استعادة النسخة الاحتياطية';

  @override
  String get backupSafetyCreated =>
      'تم إنشاء نسخة أمان من المخزون الحالي في مجلد التطبيق.';

  @override
  String get backupSafetyPasswordLabel => 'كلمة مرور نسخة الأمان';

  @override
  String get backupSafetyText =>
      'قبل الاستعادة يمكن حفظ المخزون الحالي كنسخة احتياطية كاملة خاصة به (اسم ملف يحتوي على «sicherheit»). وبهذا يمكن التراجع عن الاستعادة.';

  @override
  String get backupSafetyTitle => 'إنشاء نسخة أمان؟';

  @override
  String get backupSaveAndContinue => 'حفظ ومتابعة';

  @override
  String get backupSaved =>
      'تم حفظ النسخة الاحتياطية. احتفظ بالملف وكلمة المرور منفصلين وبشكل آمن.';

  @override
  String get backupSelectAreaRequired => 'يرجى اختيار مجال واحد على الأقل.';

  @override
  String get backupShared => 'تمت مشاركة النسخة الاحتياطية.';

  @override
  String get backupSignatureNote =>
      'ملاحظة حول التوقيع: لا يستطيع التطبيق نفسه أن يحدد بشكل موثوق ما إذا كان هذا التثبيت إصدارًا تجريبيًا أم إصدارًا موقّعًا بشكل نظامي. إذا كان هذا التثبيت لا يزال إصدارًا تجريبيًا، فلا يمكن تثبيت إصدار موقّع نظاميًا لاحقًا فوقه ببساطة — أنشئ عندها أولًا نسخة احتياطية، ثم ألغِ تثبيت الإصدار القديم واستعد النسخة الاحتياطية في الإصدار الجديد.';

  @override
  String get backupStep1Overview => 'الخطوة 1: نظرة عامة';

  @override
  String get backupStep2Areas => 'الخطوة 2: اختيار المجالات';

  @override
  String get backupStep3Password => 'الخطوة 3: كلمة المرور';

  @override
  String get backupStep4Create => 'الخطوة 4: الإنشاء والتصدير';

  @override
  String get backupTitle => 'النسخ الاحتياطي والاستعادة';

  @override
  String get backupUnderstood => 'فهمت';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'كلمة المرور خاطئة أو الملف تالف — لم يتغير شيء.';

  @override
  String get boxAddItem => 'إضافة غرض';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString غرض',
      many: '$countString غرضًا',
      few: '$countString أغراض',
      two: 'غرضين',
      one: 'غرض واحد',
    );
    return 'سيتم حذف الصندوق نهائيًا مع $_temp0. لن يُعاد استخدام رقم الصندوق.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'حذف الصندوق $numberString؟';
  }

  @override
  String get boxDeleteTooltip => 'حذف الصندوق';

  @override
  String get boxHistoryEmpty => 'لم تُسجل أي تغييرات في الحالة بعد.';

  @override
  String get boxHistoryError => 'تعذر تحميل السجل.';

  @override
  String get boxHistoryLoading => 'جارٍ تحميل السجل …';

  @override
  String boxItemDeleteMessage(String name) {
    return 'ستتم إزالة «$name» من الصندوق.';
  }

  @override
  String get boxItemDeleteTitle => 'حذف الغرض؟';

  @override
  String get boxItemDeleteTooltip => 'حذف الغرض';

  @override
  String boxItemDisassembly(String note) {
    return '\nالتفكيك: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'التفكيك (اختياري)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nعرض الباب: $widthString سم';
  }

  @override
  String get boxItemDoorWidthLabel => 'عرض الباب (سم، اختياري)';

  @override
  String get boxItemEditTitle => 'تعديل الغرض';

  @override
  String get boxItemEditTooltip => 'تعديل الغرض';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · القيمة التقديرية: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'سجل الحالة';

  @override
  String get boxItemNameLabel => 'الاسم *';

  @override
  String get boxItemNotesLabel => 'ملاحظة';

  @override
  String get boxItemQuantityLabel => 'الكمية';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'الكمية: $quantityString · الحالة: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nالسلّم/المدخل: $note';
  }

  @override
  String get boxItemStairsLabel => 'السلّم / المدخل (اختياري)';

  @override
  String get boxItemStatusDamaged => 'تالف';

  @override
  String get boxItemStatusMissing => 'مفقود';

  @override
  String get boxItemStatusPacked => 'معبأ';

  @override
  String get boxItemStatusUnpacked => 'مفرّغ';

  @override
  String get boxItemValueLabel => 'القيمة التقديرية (اختياري)';

  @override
  String get boxItemsEmpty => 'لا توجد أغراض في هذا الصندوق بعد.';

  @override
  String get boxItemsTotalLabel => 'مجموع القيم التقديرية';

  @override
  String get boxLabelField => 'الملصق';

  @override
  String get boxNotFound => 'لم يتم العثور على الصندوق.';

  @override
  String get boxNotesField => 'ملاحظات';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الصندوق $numberString';
  }

  @override
  String get boxOpenFirst => 'يُفتح أولًا';

  @override
  String get boxOpenFirstHint =>
      'سيحتاج هذا الصندوق أولًا في الوجهة (شارة في قائمة الصناديق).';

  @override
  String get boxRoomField => 'غرفة الوجهة';

  @override
  String get boxSaveButton => 'حفظ الصندوق';

  @override
  String get boxSavedMessage => 'تم حفظ الصندوق.';

  @override
  String get boxSectionItems => 'الأغراض';

  @override
  String get boxSegPacking => 'التعبئة';

  @override
  String get boxSegSealed => 'مغلق';

  @override
  String get boxSegTransit => 'النقل';

  @override
  String get boxSegUnpacked => 'مفرّغ';

  @override
  String get boxStatusHistoryTitle => 'سجل حالة الصندوق';

  @override
  String get boxStatusPacking => 'قيد التعبئة';

  @override
  String get boxStatusSealed => 'مغلق';

  @override
  String get boxStatusTransit => 'قيد النقل';

  @override
  String get boxStatusUnpacked => 'مفرّغ';

  @override
  String boxTargetPrefix(String room) {
    return 'الوجهة: $room';
  }

  @override
  String get boxTitle => 'الصندوق';

  @override
  String get boxesAddLabel => 'صندوق';

  @override
  String get boxesEmpty =>
      'لا توجد صناديق بعد. أنشئ الصندوق الأول — يُخصص الرقم ورمز QR تلقائيًا.';

  @override
  String get boxesNoOpenFirst =>
      'لم تُعلّم أي صناديق «تُفتح أولًا». يتم التعيين في الصندوق.';

  @override
  String get boxesOnlyOpenFirst => 'صناديق «تُفتح أولًا» فقط';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString من $totalString صندوق';
  }

  @override
  String get boxesOpenFirstHint => 'عرض الصناديق التي تُفتح أولًا في الوجهة';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'تمت تعبئة $packedString من $totalString صندوق';
  }

  @override
  String get boxesPackingProgressTitle => 'نسبة التعبئة حسب غرفة الوجهة';

  @override
  String get boxesTitle => 'الصناديق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get cancelPkgCreateAction => 'إنشاء';

  @override
  String get cancelPkgCreateTitle => 'إنشاء حزمة إنهاء العقد';

  @override
  String get cancelPkgDeleteMessage =>
      'سيتم حذف الحزمة مع إثبات إرسالها. يبقى العقد ومسودة الإنهاء محفوظين.';

  @override
  String get cancelPkgDeleteTitle => 'حذف حزمة إنهاء العقد؟';

  @override
  String get cancelPkgDraftDeleted => 'تم حذف المسودة';

  @override
  String get cancelPkgEditTitle => 'تعديل حزمة إنهاء العقد';

  @override
  String get cancelPkgEmpty => 'لا توجد حزمة إنهاء عقد لهذا العقد بعد.';

  @override
  String get cancelPkgFab => 'حزمة';

  @override
  String cancelPkgForTitle(String title) {
    return 'إلى: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'إلى قسم القوالب';

  @override
  String get cancelPkgIntro =>
      'لا يرسل التطبيق أي شيء. توثق الحزمة فقط إرسالك الخاص لإنهاء العقد — المسودة وطريقة الإرسال والتاريخ ورقم التتبع في مكان واحد.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'إنهاء العقد: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'الإرسال: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'رقم التتبع: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'تعذر تحميل حزم إنهاء العقد';

  @override
  String get cancelPkgNewTemplateAction =>
      'إنشاء إنهاء عقد جديد في قسم القوالب';

  @override
  String get cancelPkgNoDraft =>
      'لا توجد مسودة إنهاء عقد بعد. أنشئ أولًا إنهاء عقد في قسم القوالب — يمكن أيضًا إنشاء الحزمة بدون مسودة وربطها لاحقًا.';

  @override
  String get cancelPkgNoSendNote =>
      'لا يرسل التطبيق إنهاء العقد — توثق الحزمة فقط إرسالك الخاص.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (قالب آخر)';
  }

  @override
  String get cancelPkgSentDateLabel => 'تاريخ الإرسال';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' في $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'البريد الإلكتروني';

  @override
  String get cancelPkgSentViaLabel => 'طريقة الإرسال';

  @override
  String get cancelPkgSentViaNone => 'لم يُرسل بعد';

  @override
  String get cancelPkgSentViaPersonal => 'تم تسليمه شخصيًا';

  @override
  String get cancelPkgSentViaPortal => 'بوابة إلكترونية';

  @override
  String get cancelPkgSentViaPost => 'البريد';

  @override
  String get cancelPkgStatusAcknowledged => 'تم تأكيده';

  @override
  String get cancelPkgStatusCancelled => 'تم إلغاؤه';

  @override
  String get cancelPkgStatusDraft => 'مسودة';

  @override
  String get cancelPkgStatusSent => 'تم إرساله';

  @override
  String get cancelPkgTemplateLabel => 'إنهاء العقد (مسودة قالب)';

  @override
  String get cancelPkgTitle => 'حزمة إنهاء العقد';

  @override
  String get cancelPkgTrackingLabel => 'رقم التتبع (نص حر، اختياري)';

  @override
  String get cancelPkgWithoutDraft => 'بدون مسودة';

  @override
  String get checklistAddTask => 'مهمة';

  @override
  String get checklistCategoryAdmin => 'الجهات الرسمية والتسجيل';

  @override
  String get checklistCategoryContracts => 'العقود';

  @override
  String get checklistCategoryFinance => 'الشؤون المالية';

  @override
  String get checklistCategoryHome => 'السكن والتعبئة';

  @override
  String get checklistCategoryOther => 'أخرى';

  @override
  String get checklistCustomTaskTitle => 'مهمة خاصة';

  @override
  String get checklistDisclaimer =>
      'المواعيد النهائية (مثال: تغيير العنوان) هي قيم إرشادية معتادة وتختلف حسب البلدية — يرجى التحقق محليًا. ليست استشارة قانونية.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · يستحق في $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'لا توجد مهام.';

  @override
  String get checklistFieldCategory => 'الفئة';

  @override
  String get checklistFieldDescription => 'الوصف';

  @override
  String get checklistFieldOffsetHelper =>
      'مثال: ‎-14 = قبل 14 يومًا، 7 = بعد ذلك';

  @override
  String get checklistFieldOffsetLabel => 'الأيام بالنسبة إلى يوم الانتقال';

  @override
  String get checklistFieldTitle => 'العنوان *';

  @override
  String get checklistNoMovingDay =>
      'لم يُحدد يوم انتقال — تُعرض المواعيد النهائية بدون تاريخ. أدخل يوم الانتقال في عملية الانتقال.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · الإزاحة $daysString يوم';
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

    return 'التقدم: $doneString من $totalString';
  }

  @override
  String get checklistTitle => 'قائمة المهام';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'خطأ';

  @override
  String get commonGenericError => 'للأسف لم ينجح ذلك. يرجى المحاولة مرة أخرى.';

  @override
  String commonOperationFailed(String operation) {
    return 'فشلت العملية: $operation.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return 'فشلت العملية $operation: $detail';
  }

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonShowFullText => 'عرض النص الكامل';

  @override
  String get commonShowLess => 'عرض أقل';

  @override
  String commonSomethingWrong(String error) {
    return 'حدث خطأ ما.\n$error';
  }

  @override
  String get composeAddPage => 'إضافة صفحة';

  @override
  String get composeCreateAndSave => 'إنشاء PDF وحفظه في الخزنة';

  @override
  String get composeCreateFailed => 'فشل الإنشاء';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحة',
      many: '$countString صفحةً',
      few: '$countString صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
    );
    return 'تم إنشاء PDF وحفظه في الخزنة ($_temp0، SHA-256: $hash). يمكن فتحه عبر قائمة المستندات في العارض.';
  }

  @override
  String get composeDeleteElement => 'حذف العنصر';

  @override
  String get composeDeletePage => 'حذف الصفحة';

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
      many: '$countString عنصرًا',
      few: '$countString عناصر',
      two: 'عنصرين',
      one: 'عنصر واحد',
    );
    return 'ستتم إزالة الصفحة $pageString مع $_temp0 من التكوين.';
  }

  @override
  String get composeDeletePageTitle => 'حذف الصفحة؟';

  @override
  String get composeEditText => 'تعديل النص';

  @override
  String get composeElementsHeading => 'عناصر الصفحة (ترتيب الرسم):';

  @override
  String get composeEnterTitle => 'يرجى إدخال عنوان.';

  @override
  String get composeExportExtra => 'تصدير PDF المنشأ إضافيًا';

  @override
  String get composeExportExtraSaved => 'تم حفظ PDF إضافيًا.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحة',
      many: '$countString صفحةً',
      few: '$countString صفحات',
      two: 'صفحتين',
      one: 'صفحة واحدة',
    );
    return 'يملأ تقريبًا $_temp0 من هذا التنسيق عند حجم الخط هذا';
  }

  @override
  String get composeFormatLabel => 'التنسيق:';

  @override
  String get composeFullTextExported => 'يُصدّر دائمًا النص الكامل.';

  @override
  String get composeFullTextNote =>
      'يُعتمد دائمًا النص الكامل ويُصدّر — يعرض الحقل عند النص الطويل مقطعًا فقط.';

  @override
  String get composeLandscape => 'أفقي';

  @override
  String get composeMoveUpDraw => 'إلى الأعلى (الرسم فوق)';

  @override
  String get composeNewPdf => 'PDF جديد';

  @override
  String get composeNoElements => 'لا توجد عناصر بعد — أضف من الأعلى.';

  @override
  String get composeOverflowWarning =>
      'تحذير: تتجاوز كتلة النص الحافة السفلية للصفحة. يرسمها التصدير كما أُدخلت — يرجى فحص الموضع أو الحجم.';

  @override
  String get composePageBack => 'الصفحة إلى الخلف';

  @override
  String get composePageForward => 'الصفحة إلى الأمام';

  @override
  String get composePortrait => 'عمودي';

  @override
  String get composeRedo => 'إعادة';

  @override
  String get composeTextBlock => 'كتلة نص';

  @override
  String get composeTextMultilineLabel => 'النص (متعدد الأسطر ممكن)';

  @override
  String composeTextPreview(String preview) {
    return 'النص: $preview';
  }

  @override
  String get composeTitleInVault => 'العنوان في الخزنة';

  @override
  String get composeToggleVisibility =>
      'إظهار/إخفاء (لا تُصدّر العناصر المخفية)';

  @override
  String get composeUndo => 'تراجع';

  @override
  String get composeWrapNote =>
      'يُلتف النص في الكتلة. الملزم هو التفاف خط PDF عند التصدير — قد تختلف المعاينة قليلًا.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString سطر ملتف',
      many: '$countString سطرًا ملتفًا',
      few: '$countString أسطر ملتفة',
      two: 'سطران ملتفان',
      one: 'سطر ملتف واحد',
    );
    return 'تقريبًا $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'إدخال تكلفة';

  @override
  String get costsAddItem => 'إضافة بند';

  @override
  String get costsAddLabel => 'تكاليف';

  @override
  String costsBudget(String amount) {
    return 'الميزانية: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'تم تجاوز الميزانية بمقدار $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA ← $nameB (الفرق: B − A)';
  }

  @override
  String get costsCompareLoading => 'جارٍ تحميل المقارنة …';

  @override
  String get costsCompareTitle => 'مقارنة السيناريوهات';

  @override
  String get costsCreate => 'إنشاء';

  @override
  String get costsCreateScenario => 'إنشاء سيناريو';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'سيتم حذف الإدخال «$title».';
  }

  @override
  String get costsDeleteEntryTitle => 'حذف الإدخال؟';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'سيتم حذف السيناريو «$name» مع جميع بنوده.';
  }

  @override
  String get costsDeleteScenarioTitle => 'حذف السيناريو؟';

  @override
  String get costsDeleteScenarioTooltip => 'حذف السيناريو';

  @override
  String get costsEmpty =>
      'لم تُسجل أي تكاليف بعد. أدخل تكاليف الانتقال هنا — مع صورة الإيصال إن وجدت.';

  @override
  String get costsFieldAmount => 'المبلغ (مصروف)';

  @override
  String get costsFieldAmountPlain => 'المبلغ';

  @override
  String get costsFieldDate => 'التاريخ';

  @override
  String get costsFieldKind => 'النوع';

  @override
  String get costsFieldName => 'الاسم *';

  @override
  String get costsFieldTitle => 'التسمية *';

  @override
  String costsIncome(String amount) {
    return 'الإيرادات: $amount';
  }

  @override
  String get costsInvalidAmount => 'يرجى إدخال مبلغ صالح.';

  @override
  String get costsItemDeleteTooltip => 'حذف البند';

  @override
  String get costsItemsError => 'تعذر تحميل البنود.';

  @override
  String get costsLoading => 'جارٍ التحميل …';

  @override
  String get costsNoBudget =>
      'لم تُحدد ميزانية — أدخل ميزانية في عملية الانتقال لرؤية شريط التقدم.';

  @override
  String get costsNoReceipt => 'لا توجد صورة إيصال';

  @override
  String get costsOnlyInA => 'في A فقط';

  @override
  String get costsOnlyInB => 'في B فقط';

  @override
  String get costsReceiptButton => 'الإيصال';

  @override
  String get costsReceiptPresent => 'توجد صورة إيصال';

  @override
  String get costsScenarioA => 'السيناريو A';

  @override
  String get costsScenarioAlternative => 'سيناريو بديل';

  @override
  String get costsScenarioB => 'السيناريو B';

  @override
  String get costsScenarioEstimate => 'عرض تكلفة تقديري';

  @override
  String get costsScenarioInvoice => 'فاتورة';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString سيناريو',
      many: '$countString سيناريو',
      few: '$countString سيناريوهات',
      two: 'سيناريوهان',
      one: 'سيناريو واحد',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'مقارنة العروض التقديرية والفواتير والبدائل';

  @override
  String get costsScenariosTitle => 'سيناريوهات التكاليف';

  @override
  String get costsSumLabel => 'المجموع';

  @override
  String get costsTitle => 'التكاليف والميزانية';

  @override
  String costsTotalExpenses(String amount) {
    return 'إجمالي المصروفات: $amount';
  }

  @override
  String get costsTotalLabel => 'الإجمالي';

  @override
  String get customRemindersBody =>
      'إشعارات محلية قبل يوم إنهاء العقد أو نهاية العقد. فارغ = لا توجد تذكيرات خاصة.';

  @override
  String get customRemindersEmpty => 'لا توجد تذكيرات خاصة.';

  @override
  String get customRemindersTitle => 'تذكيرات خاصة';

  @override
  String get dashboardActiveMove => 'انتقال نشط';

  @override
  String get dashboardBackupOld => 'مرّ أكثر من 30 يومًا على آخر نسخة احتياطية';

  @override
  String get dashboardBackupWarning =>
      'بدون نسخة احتياطية ستفقد بياناتك عند فقدان الجهاز. أنشئ نسخة احتياطية مشفرة بصيغة .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'إنهاء العقد: $title';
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

    return 'قائمة المهام: أُنجز $doneString من $totalString';
  }

  @override
  String get dashboardLastHandover => 'آخر تسليم';

  @override
  String dashboardMovingDay(String date) {
    return 'يوم الانتقال: $date';
  }

  @override
  String get dashboardNextDeadlines => 'المواعيد النهائية القادمة';

  @override
  String get dashboardNoActiveMove => 'لا يوجد انتقال نشط';

  @override
  String get dashboardNoActiveMoveHint =>
      'أنشئ عملية انتقال لاستخدام الصناديق وقائمة المهام.';

  @override
  String get dashboardNoBackupYet => 'لم تُنشأ نسخة احتياطية بعد';

  @override
  String get dashboardNoDeadlines => 'لا توجد مواعيد نهائية.';

  @override
  String get dashboardNoHandover => 'لا يوجد تسليم بعد';

  @override
  String get dashboardSignedSuffix => ' · موقّع';

  @override
  String get dashboardTagline =>
      'كل شيء على هذا الجهاز — بدون حساب وبدون شبكة.';

  @override
  String get dashboardVaultCardText =>
      'تجد المستندات والاشتراكات مع تقدير التكاليف وبطاقة الطوارئ في تبويب الخزنة.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'يستحق خلال $daysString يومًا';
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
      other: 'انقضى الموعد النهائي (قبل $daysString يوم)',
      many: 'انقضى الموعد النهائي (قبل $daysString يومًا)',
      few: 'انقضى الموعد النهائي (قبل $daysString أيام)',
      two: 'انقضى الموعد النهائي (قبل يومين)',
      one: 'انقضى الموعد النهائي (قبل يوم واحد)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'يستحق اليوم';

  @override
  String get deadlineTomorrow => 'يستحق غدًا';

  @override
  String get defectsFirstRecorded => 'سُجل لأول مرة';

  @override
  String get defectsHeader => 'العيوب عبر الزمن';

  @override
  String get defectsNoPhotos => 'لا توجد صور';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString تسجيل',
      many: '$countString تسجيلًا',
      few: '$countString تسجيلات',
      two: 'تسجيلان',
      one: 'تسجيل واحد',
    );
    return '$_temp0، أولها في $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'صورة $date · البصمة $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'حالة الغرفة: $condition · الخطورة: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'حالات الغرف عبر الزمن';

  @override
  String get defectsSeverityMajor => 'كبير';

  @override
  String get defectsSeverityMinor => 'طفيف';

  @override
  String get defectsTimelineEmpty => 'لا توجد عيوب في عمليات تسليم هذا السكن.';

  @override
  String get defectsTimelineTitle => 'الخط الزمني للعيوب';

  @override
  String get delete => 'حذف';

  @override
  String get depositAdd => 'مبلغ التأمين';

  @override
  String get depositAmountLabel => 'مبلغ التأمين *';

  @override
  String get depositCreateTitle => 'إنشاء مبلغ التأمين';

  @override
  String get depositDeadlineKindReturn => 'استرداد مبلغ التأمين';

  @override
  String get depositDeadlineKindUtilities => 'كشف التكاليف الإضافية';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'المواعيد النهائية المدخلة هنا هي منك أنت. يذكّرك التطبيق بها فقط — ولا يفحص أي وضع قانوني ولا يقدم استشارة قانونية.';

  @override
  String get depositDeadlinesOwnTitle => 'المواعيد النهائية بيانات خاصة';

  @override
  String depositDeleteMessage(String amount) {
    return 'سيتم حذف إدخال مبلغ التأمين بمبلغ $amount مع روابط مستنداته. تبقى المستندات المرتبطة نفسها في الخزنة.';
  }

  @override
  String get depositDeleteTitle => 'حذف مبلغ التأمين؟';

  @override
  String get depositDeleted => 'تم حذف مبلغ التأمين.';

  @override
  String get depositEditTitle => 'تعديل مبلغ التأمين';

  @override
  String get depositEmpty =>
      'لم يُسجل مبلغ تأمين بعد.\nأدخل المبلغ وحالة الدفع ومواعيدك النهائية — سيذكّرك التطبيق بها.';

  @override
  String depositHandoverLine(String address) {
    return 'التسليم: $address';
  }

  @override
  String get depositHint =>
      'ملاحظة: المواعيد النهائية هي بياناتك الخاصة. يذكّرك التطبيق بها فقط ولا يقدم استشارة قانونية.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المستندات المرتبطة: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'مستندات الخزنة المرتبطة';

  @override
  String get depositMemoTitle => 'بند تذكير مبلغ التأمين';

  @override
  String get depositNextDeadline => 'الموعد النهائي التالي';

  @override
  String get depositNoVaultDocs =>
      'لا توجد مستندات في الخزنة. أنشئ مثالًا إيصال مبلغ التأمين أولًا في الخزنة.';

  @override
  String get depositNotSet => 'غير محدد';

  @override
  String get depositNotesLabel => 'ملاحظات';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متأخر منذ $daysString يوم',
      many: 'متأخر منذ $daysString يومًا',
      few: 'متأخر منذ $daysString أيام',
      two: 'متأخر منذ يومين',
      one: 'متأخر منذ يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'المبلغ المدفوع (اختياري)';

  @override
  String depositPaymentLine(String status) {
    return 'الدفع: $status';
  }

  @override
  String get depositPaymentOpen => 'مفتوح';

  @override
  String get depositPaymentPaid => 'مدفوع بالكامل';

  @override
  String get depositPaymentPartial => 'مدفوع جزئيًا';

  @override
  String get depositPaymentStatusLabel => 'حالة الدفع';

  @override
  String get depositRemoveDeadline => 'إزالة الموعد النهائي';

  @override
  String get depositReturnDueLabel => 'موعد الاسترداد النهائي (بيان خاص)';

  @override
  String depositReturnDueLine(String date) {
    return 'الاسترداد حتى: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'الاسترداد: $status';
  }

  @override
  String get depositReturnOpen => 'مفتوح';

  @override
  String get depositReturnPartial => 'تم استرداد جزء منه';

  @override
  String get depositReturnReturned => 'تم استرداده بالكامل';

  @override
  String get depositReturnStatusLabel => 'حالة الاسترداد';

  @override
  String get depositReturnWithheld => 'محتجز';

  @override
  String get depositReturnedAmountLabel => 'المبلغ المسترد (اختياري)';

  @override
  String get depositSaved => 'تم حفظ مبلغ التأمين.';

  @override
  String depositTileTitle(String amount) {
    return 'مبلغ التأمين: $amount';
  }

  @override
  String get depositTitle => 'خزنة مبلغ التأمين';

  @override
  String get depositUtilitiesDueLabel =>
      'موعد كشف التكاليف الإضافية النهائي (بيان خاص)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'كشف التكاليف الإضافية حتى: $date';
  }

  @override
  String get diffValueNo => 'لا';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString سطر',
      many: '$countString سطرًا',
      few: '$countString أسطر',
      two: 'سطران',
      one: 'سطر واحد',
      zero: 'لا أسطر',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'محدد';

  @override
  String get diffValueYes => 'نعم';

  @override
  String get docAddTitle => 'إضافة مستند';

  @override
  String get docAddedLabel => 'تمت إضافته';

  @override
  String get docCategory => 'الفئة';

  @override
  String get docContractEndLabel => 'نهاية العقد / تاريخ الانتهاء';

  @override
  String docDeleteMessage(String title) {
    return 'سيتم حذف المستند «$title» وملفه من الخزنة.';
  }

  @override
  String get docDeleteTitle => 'حذف المستند؟';

  @override
  String get docDocxSaved => 'تم حفظ المستند.';

  @override
  String get docDocxTextLevelText =>
      'يعتمد النص المعدّل تنسيق أول مقطع في الفقرة (Run). تبقى الجداول والصور دون تغيير، لكنها غير قابلة للتعديل. قبل الحفظ يفحص التطبيق النتيجة بإعادة القراءة.';

  @override
  String get docDocxTextLevelTitle => 'مستوى نص مستند Word';

  @override
  String get docDocxViewSubtitle =>
      'تُعرض فقرات المستند. عبر «تعديل النص» (رمز القلم في الأعلى) يمكن تغيير نصوص الفقرات؛ وتبقى الجداول والصور دون تغيير، لكنها غير قابلة للتعديل.';

  @override
  String get docDocxViewTitle => 'عرض نص مستند Word';

  @override
  String get docEditImage => 'تعديل الصورة';

  @override
  String get docEditInEditorTooltip => 'التعديل في المحرر';

  @override
  String get docEditMetadataTooltip => 'تعديل البيانات الوصفية';

  @override
  String get docEditText => 'تعديل النص';

  @override
  String get docEditWordText => 'تعديل نص Word';

  @override
  String get docEmptyDocument => '(مستند فارغ)';

  @override
  String get docEmptyParagraphHint => 'فقرة فارغة — يمكن إدراج نص هنا';

  @override
  String get docExportAsDocx => 'تصدير كـ DOCX';

  @override
  String get docExportAsMarkdown => 'تصدير كـ Markdown';

  @override
  String get docExportAsPdf => 'تصدير كـ PDF';

  @override
  String get docExportCancelled => 'أُلغي التصدير.';

  @override
  String get docExportOperation => 'التصدير';

  @override
  String docExportSaved(String fileName) {
    return 'تم حفظ التصدير: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'ستتم مشاركة التصدير: $fileName';
  }

  @override
  String get docExportTooltip => 'تصدير';

  @override
  String get docFallbackTitle => 'مستند';

  @override
  String get docFileLoadFailed => 'تعذر تحميل الملف';

  @override
  String get docFileReplaced => 'تم استبدال الملف';

  @override
  String docFileReplacedWithSize(String size) {
    return 'تم استبدال الملف: $size';
  }

  @override
  String get docFileSaved => 'تم حفظ الملف.';

  @override
  String get docGuaranteeHint =>
      'ملاحظة: تاريخ الضمان القانوني هو بيان/تقدير خاص بك. لا يعرف التطبيق الوضع القانوني لحالتك الفردية — هذه ليست استشارة قانونية ولا موعدًا نهائيًا مفحوصًا.';

  @override
  String get docGuaranteeUntilLabel => 'ينتهي الضمان القانوني في (بيان خاص)';

  @override
  String get docImageCannotShow => 'لا يمكن عرض الصورة';

  @override
  String get docImageFallbackTitle => 'صورة';

  @override
  String get docImageMissing => 'الصورة مفقودة في مجلد التطبيق';

  @override
  String get docImageNotLoaded =>
      'لن تُحمّل هذه الصورة (لا توجد صور شبكية في التطبيق).';

  @override
  String get docImportAnyFile => 'استيراد أي ملف (للحفظ/المشاركة فقط)';

  @override
  String get docImportFileLabel => 'استيراد ملف (PDF/صورة/نص/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'الملف ليس ملفًا نصيًا صالحًا بصيغة UTF-8 ولا يمكن تعديله.';

  @override
  String get docInvalidUtf8View =>
      'الملف ليس ملفًا نصيًا صالحًا بصيغة UTF-8 ولا يمكن عرضه.';

  @override
  String get docLinkCreateAction => 'ربط';

  @override
  String get docLinkCreateTitle => 'إنشاء رابطة';

  @override
  String get docLinkDeleteMessage =>
      'ستتم إزالة الرابطة. تبقى المستندات نفسها في الخزنة.';

  @override
  String get docLinkDeleteTitle => 'حذف الرابطة؟';

  @override
  String get docLinkDeleteTooltip => 'حذف الرابطة';

  @override
  String get docLinkDeletedDocument => 'مستند محذوف';

  @override
  String get docLinkFab => 'رابطة';

  @override
  String get docLinkKindLabel => 'النوع';

  @override
  String get docLinkLabelHint => 'مثال: ملحق رقم 2';

  @override
  String get docLinkLabelOptional => 'التسمية (اختياري)';

  @override
  String get docLinkLoadFailed => 'تعذر تحميل الروابط';

  @override
  String get docLinkNoSecondDocument =>
      'لا يوجد مستند ثانٍ في الخزنة بعد يمكن ربط هذا المستند به.';

  @override
  String get docLinkRelationCancellation => 'إنهاء العقد';

  @override
  String get docLinkRelationInvoice => 'فاتورة';

  @override
  String get docLinkRelationRelated => 'علاقة أخرى';

  @override
  String get docLinkRelationSupplement => 'ملحق / إضافة';

  @override
  String get docLinkTargetLabel => 'يشير إلى مستند';

  @override
  String get docLinksEmpty =>
      'لا توجد روابط بعد.\nاربط هذا المستند مثالًا بملحقه أو إنهاء العقد المرتبط به أو فاتورة.';

  @override
  String get docLinksIncoming => 'يُشار إليه من';

  @override
  String get docLinksIntro =>
      'تُظهر شجرة العقود أي المستندات مرتبطة ببعضها — مثال: العقد والملحق وإنهاء العقد والفاتورة.';

  @override
  String get docLinksNotOpened =>
      'لا تُفتح الروابط — يعمل التطبيق بالكامل دون اتصال.';

  @override
  String get docLinksOutgoing => 'يشير إلى';

  @override
  String get docLinksTitle => 'شجرة العقود';

  @override
  String get docLinksTooltip => 'شجرة العقود (الروابط)';

  @override
  String get docLoadFailed => 'تعذر تحميل المستند';

  @override
  String get docMimeTypeLabel => 'نوع الملف';

  @override
  String get docModifiedLabel => 'آخر تعديل';

  @override
  String get docNextPage => 'الصفحة التالية';

  @override
  String get docNoChanges => 'لا توجد تغييرات.';

  @override
  String get docNoPreviewSubtitle =>
      'الملف محفوظ في الخزنة (مع البصمة والحجم) ويمكن مشاركته أو فتحه عبر قائمة المشاركة في تطبيق آخر.';

  @override
  String get docNoPreviewTitle => 'لا توجد معاينة لنوع الملف هذا';

  @override
  String get docNotFound => 'لم يتم العثور على المستند.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'إنهاء العقد في موعد أقصاه: $deadline (نهاية العقد: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper => 'قبل نهاية العقد، بالوحدة المختارة.';

  @override
  String get docNoticePeriodLabel => 'مهلة الإنهاء';

  @override
  String get docOcrHelper =>
      'الصق النص من المستند هنا لكي يجده البحث النصي الكامل. التعرف التلقائي على النص (OCR) سيأتي في إصدار لاحق — يحتاج إلى نموذج مرفق، لأن التطبيق لا يستخدم الإنترنت لمثل هذه الوظائف.';

  @override
  String get docOcrLabel => 'النص المتعرف عليه (اختياري)';

  @override
  String get docOpenInRichEditorTooltip => 'فتح في محرر النصوص المنسقة';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الصفحة $pageString من $totalString';
  }

  @override
  String get docPageRenderFailed => 'تعذر عرض الصفحة';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'الفقرة $indexString';
  }

  @override
  String get docPrevPage => 'الصفحة السابقة';

  @override
  String get docPreview => 'المعاينة';

  @override
  String get docRawText => 'النص الخام';

  @override
  String get docReminderActivate => 'تفعيل التذكير';

  @override
  String get docReminderSubtitle =>
      'إشعار محلي قبل الموعد النهائي (افتراضيًا قبل 14 و3 أيام، قابل للتغيير في الإعدادات). يسري بنفس المهلات المسبقة أيضًا على تاريخ الضمانة والضمان القانوني.';

  @override
  String get docRichReadError => 'تعذرت قراءة مستند النصوص المنسقة.';

  @override
  String get docShareOpenOtherApp => 'مشاركة / فتح في تطبيق آخر';

  @override
  String get docShow => 'عرض';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'الحجم';

  @override
  String get docStatusActive => 'نشط';

  @override
  String get docStatusArchived => 'مؤرشف';

  @override
  String get docStatusCancelled => 'تم إنهاء عقده';

  @override
  String get docStatusHelper =>
      'المستندات التي تم إنهاء عقدها أو أرشفتها لم تعد تطلق تذكيرات.';

  @override
  String get docTableAddColumn => 'عمود';

  @override
  String get docTableAddRow => 'سطر';

  @override
  String get docTableApply => 'اعتماد';

  @override
  String get docTableCellHint => 'خلية';

  @override
  String get docTableEditTitle => 'تعديل الجدول';

  @override
  String get docTableFirstRowHeader => 'السطر الأول هو سطر الترويسة';

  @override
  String get docTableHeaderHint => 'الترويسة';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'إزالة العمود $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'إزالة السطر $indexString';
  }

  @override
  String get docTextHint => 'نص المستند';

  @override
  String get docTitleLabel => 'العنوان *';

  @override
  String get docTitlePlain => 'العنوان';

  @override
  String get docUnknown => 'غير معروف';

  @override
  String get docWarrantyUntilLabel => 'تنتهي الضمانة في';

  @override
  String get done => 'تم';

  @override
  String get edit => 'تعديل';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString حرف',
      many: '$countString حرفًا',
      few: '$countString أحرف',
      two: 'حرفان',
      one: 'حرف واحد',
    );
    return '$_temp0 · يُعتمد دائمًا النص الكامل ويُصدّر.';
  }

  @override
  String get editorConvertNote =>
      'يُعتمد النص بالكامل ويُحفظ كمستند نص منسق جديد — يبقى الأصل دون تغيير.';

  @override
  String get editorDiscard => 'تجاهل';

  @override
  String get editorDiscardBody => 'تم تغيير المستند لكنه لم يُحفظ.';

  @override
  String get editorDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get editorEditDocument => 'تعديل المستند';

  @override
  String get editorEditTable => 'تعديل الجدول';

  @override
  String get editorExportDocx => 'تصدير كـ DOCX';

  @override
  String get editorExportMarkdown => 'تصدير كـ Markdown';

  @override
  String get editorExportOp => 'التصدير';

  @override
  String get editorExportPdf => 'تصدير كـ PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'تم حفظ التصدير: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'ستتم مشاركة التصدير: $fileName';
  }

  @override
  String get editorExportTooltip => 'تصدير';

  @override
  String get editorFontHuge => 'كبير جدًا';

  @override
  String get editorFontLarge => 'كبير';

  @override
  String get editorFontMonospace => 'ثابت العرض';

  @override
  String get editorFontSerif => 'بأطراف مزخرفة';

  @override
  String get editorFontSmall => 'صغير';

  @override
  String get editorImageMissing => 'الصورة مفقودة في مجلد التطبيق';

  @override
  String get editorImageNotDisplayable => 'لا يمكن عرض الصورة';

  @override
  String get editorImageUnreadable => 'تعذرت قراءة الصورة';

  @override
  String get editorInsertImage => 'إدراج صورة';

  @override
  String get editorInsertTable => 'إدراج جدول';

  @override
  String get editorKeepEditing => 'متابعة التعديل';

  @override
  String get editorLinksOffline =>
      'لا تُفتح الروابط — يعمل التطبيق بالكامل دون اتصال.';

  @override
  String get editorLoadFailed => 'تعذر تحميل المستند';

  @override
  String get editorNewDocument => 'مستند جديد';

  @override
  String get editorNotRichText => 'هذا المستند ليس مستند نص منسق أو تم حذفه.';

  @override
  String get editorNotUtf8 =>
      'الملف ليس ملفًا نصيًا صالحًا بصيغة UTF-8 ولا يمكن تحويله.';

  @override
  String get editorOpenInEditor => 'فتح في المحرر';

  @override
  String get editorPlaceholder => 'اكتب النص …';

  @override
  String get editorSaved => 'تم حفظ المستند.';

  @override
  String get editorSaving => 'جارٍ الحفظ …';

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

    return 'الجدول $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'تعذرت قراءة الجدول';

  @override
  String get editorTitleLabel => 'العنوان';

  @override
  String get emergencyAllergiesLabel => 'الحساسية / عدم التحمل';

  @override
  String get emergencyBloodTypeLabel => 'فصيلة الدم';

  @override
  String get emergencyContact1Label => 'جهة اتصال الطوارئ 1 (الاسم، الهاتف)';

  @override
  String get emergencyContact2Label => 'جهة اتصال الطوارئ 2 (الاسم، الهاتف)';

  @override
  String get emergencyContactsOnlySubject =>
      'بطاقة الطوارئ — جهات اتصال الطوارئ فقط';

  @override
  String get emergencyContactsOnlyText =>
      'ينشئ بطاقة مختصرة للمشاركة تحتوي فقط على الاسم وجهتي اتصال الطوارئ — بدون فصيلة دم وبدون أدوية وبدون بيانات تأمين.';

  @override
  String get emergencyContactsOnlyTitle => 'التصدير: جهات اتصال الطوارئ فقط';

  @override
  String get emergencyInsuranceLabel => 'التأمين الصحي';

  @override
  String get emergencyMedicationsLabel => 'الأدوية';

  @override
  String get emergencyNameLabel => 'الاسم';

  @override
  String get emergencyNotesLabel => 'ملاحظات إضافية';

  @override
  String get emergencyPdfPreviewTab => 'معاينة PDF';

  @override
  String get emergencyPolicyNumberLabel => 'رقم المؤمّن عليه';

  @override
  String get emergencySaved => 'تم حفظ بطاقة الطوارئ.';

  @override
  String get emergencySensitiveText =>
      'تحتوي بطاقة الطوارئ على بيانات صحية. تبقى على الجهاز — شارك PDF بوعي فقط مع أشخاص موثوقين.';

  @override
  String get emergencySensitiveTitle => 'بيانات حساسة';

  @override
  String get emergencyShareContactsOnly =>
      'مشاركة جهات اتصال الطوارئ فقط كـ PDF';

  @override
  String get emergencySharePdfTooltip => 'مشاركة PDF';

  @override
  String get emergencyTitle => 'بطاقة الطوارئ';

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

    return 'النسخة الاحتياطية من إصدار أحدث من التطبيق (المخطط $backupVersionString، المدعوم: $supportedVersionString). يرجى تحديث التطبيق أولًا.';
  }

  @override
  String get errCropEmpty => 'منطقة القص فارغة.';

  @override
  String get errDocxInvalidZip => 'الملف ليس DOCX صالحًا (ZIP تالف).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'الملف ليس DOCX صالحًا (يفتقد $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الفقرة $indexString غير موجودة ($totalString فقرة).';
  }

  @override
  String get errDocxUnreadable => 'تعذرت قراءة مستند DOCX.';

  @override
  String get errDocxValidationCountChanged => 'فشل التحقق: تغيّر عدد الفقرات.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'فشل التحقق: لم تُكتب الفقرة $indexString بشكل صحيح.';
  }

  @override
  String get errElementOutsidePage => 'يوجد عنصر خارج الصفحة.';

  @override
  String get errElementSizeInvalid => 'أحد العناصر ليس له حجم صالح.';

  @override
  String get errFontSizePositive => 'يجب أن يكون حجم الخط أكبر من 0.';

  @override
  String get errHandoverNotSigned => 'عملية التسليم هذه غير موقّعة.';

  @override
  String get errImageAspectInvalid => 'نسبة أبعاد الصورة غير صالحة.';

  @override
  String get errImageUnreadable =>
      'تعذرت قراءة الصورة (تنسيق غير معروف أو تالف).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'فشل فحص السلامة: $countString صورة لا تطابق البصمة المحفوظة. لن يتم توقيع المحضر.';
  }

  @override
  String get errLinkCycle =>
      'ستؤدي هذه الرابطة إلى حلقة في شجرة العقود، ولذلك تم رفضها.';

  @override
  String get errLinkDocumentsMissing =>
      'يجب أن يكون كلا مستندي الرابطة موجودين في الخزنة.';

  @override
  String get errLinkDuplicate => 'هذه الرابطة موجودة بالفعل.';

  @override
  String get errLinkSelfReference => 'لا يمكن لمستند أن يشير إلى نفسه.';

  @override
  String get errLinkUnknownRelation => 'نوع رابطة غير معروف.';

  @override
  String get errMergeMinTwo => 'يلزم ملفا PDF على الأقل للدمج.';

  @override
  String get errNoPagesToMerge => 'لا توجد صفحات للدمج.';

  @override
  String get errNoRedactAreas => 'لم تُحدد أي مناطق للتعتيم.';

  @override
  String get errPageSizeInvalid => 'حجم الصفحة غير صالح.';

  @override
  String get errPasswordTooShort =>
      'يجب أن تتكون كلمة المرور من 10 أحرف على الأقل.';

  @override
  String get errSelectArea => 'يرجى تحديد منطقة واحدة على الأقل.';

  @override
  String get errSelectObjects => 'يرجى تحديد كائن واحد على الأقل.';

  @override
  String get errSignatureNameRequired => 'يرجى إدخال اسم للتوقيع.';

  @override
  String get errVaultAuth => 'كلمة المرور خاطئة أو الملف تالف.';

  @override
  String get errVaultChecksumMismatch =>
      'المجموع الاختباري لمحتوى النسخة الاحتياطية غير متطابق.';

  @override
  String get errVaultContentDamaged => 'محتوى النسخة الاحتياطية تالف.';

  @override
  String get errVaultFileTooShort =>
      'الملف قصير جدًا بالنسبة لنسخة احتياطية بصيغة .utvault.';

  @override
  String get errVaultHeaderDamaged => 'ترويسة النسخة الاحتياطية تالفة.';

  @override
  String get errVaultInvalidFile => 'ليس ملف .utvault صالحًا.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'إصدار تنسيق غير معروف $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'إجراء KDF غير معروف: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'المهنة والتقديم';

  @override
  String get galleryAreaHousing => 'السكن والتسليم';

  @override
  String get galleryAreaLegal => 'القانون والتوكيلات';

  @override
  String get galleryAreaMoney => 'المال والأعمال';

  @override
  String get galleryAreaMoving => 'الانتقال';

  @override
  String get galleryAreaOther => 'أخرى';

  @override
  String get galleryAreaPrivate => 'الخاص والمناسبات';

  @override
  String get galleryAreaTerminations => 'إنهاءات العقود';

  @override
  String get galleryAreaWork => 'العمل والتنظيم';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return 'سيتم حذف «$title». يبقى PDF محفوظ بالفعل في الخزنة محفوظًا هناك.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'حذف المستند؟';

  @override
  String get galleryDeleteDocumentTooltip => 'حذف المستند';

  @override
  String get galleryDeleteDraftTitle => 'حذف المسودة؟';

  @override
  String get galleryDeleteDraftTooltip => 'حذف المسودة';

  @override
  String galleryDeletePackageMessage(String title) {
    return 'ستتم إزالة «$title». تبقى المسودات المحفوظة موجودة، لكنها لن تُفتح بدون الحزمة بعد.';
  }

  @override
  String get galleryDeletePackageTitle => 'حذف الحزمة؟';

  @override
  String get galleryDeletePackageTooltip => 'حذف الحزمة المستوردة';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString تصميم',
      many: '$countString تصميمًا',
      few: '$countString تصاميم',
      two: 'تصميمان',
      one: 'تصميم واحد',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · التصميم: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'تم حذف المستند.';

  @override
  String get galleryHtmlTemplate => 'قالب HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF في الخزنة';

  @override
  String get galleryImportRejected => 'تم رفض الاستيراد';

  @override
  String galleryImportSuccess(String title) {
    return 'تم استيراد القالب «$title» وفحصه.';
  }

  @override
  String get galleryImportZip => 'استيراد حزمة قوالب خاصة (ZIP)';

  @override
  String get galleryImportedPackage => 'حزمة مستوردة';

  @override
  String get galleryInVaultSuffix => ' · محفوظ في الخزنة';

  @override
  String get galleryIntro =>
      'اختر تصميمًا أولًا، ثم املأ النموذج — النص بعد ذلك قابل للتعديل بحرية. يبقى كل شيء دون اتصال على هذا الجهاز. الإدخالات ذات شارة HTML هي قوالب محرك HTML المحلي (نموذج، تعديل مباشر ووضع طباعة أبيض وأسود).';

  @override
  String get galleryLoadError => 'خطأ أثناء التحميل';

  @override
  String get galleryLoadFailed => 'تعذر تحميل القوالب';

  @override
  String get galleryMyDocuments => 'مستنداتي';

  @override
  String get galleryMyHtmlDrafts => 'مسودات HTML الخاصة بي';

  @override
  String get galleryNoDocuments =>
      'لا توجد مستندات بعد. اختر قالبًا أعلاه لإنشاء الأول.';

  @override
  String get galleryTitle => 'القوالب والتصاميم';

  @override
  String get handoverAddressLabel => 'عنوان السكن *';

  @override
  String get handoverAddressRequired => 'يرجى إدخال العنوان';

  @override
  String get handoverClose => 'إغلاق';

  @override
  String get handoverCompareBanner =>
      'يقارن التقرير غرف وعيوب الانتقال إلى السكن مع هذه المغادرة ويحسب تكاليف إصلاح العيوب الجديدة مقابل مبلغ التأمين (السجل، مجال مبلغ التأمين).';

  @override
  String get handoverCompareFailed => 'فشلت المقارنة';

  @override
  String get handoverCompareNoMoveIn =>
      'لم يتم العثور على تسليم انتقال إلى السكن لهذا التسليم للمغادرة (نفس عملية الانتقال أو نفس العنوان). يرجى تسجيل تسليم الانتقال إلى السكن أولًا.';

  @override
  String get handoverCompareSubtitle =>
      'مقارنة الانتقال إلى السكن مع المغادرة، وحساب تكاليف الإصلاح مقابل مبلغ التأمين (PDF)';

  @override
  String get handoverCompareTitle => 'المقارنة + مبلغ التأمين';

  @override
  String get handoverDateLabel => 'تاريخ التسليم';

  @override
  String handoverDeleteMessage(String address) {
    return 'سيتم حذف التسليم «$address» نهائيًا مع جميع الغرف والعيوب والصور وقراءات العدادات والمفاتيح. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get handoverDeleteTitle => 'حذف التسليم؟';

  @override
  String get handoverDepositSubtitle =>
      'المبلغ وحالة الدفع/الاسترداد والمواعيد النهائية الخاصة والمستندات المرتبطة';

  @override
  String get handoverDeviationsText =>
      'لم تعد هذه المكونات مطابقة للحالة عند التوقيع. اضغط على مكون للانتقال إلى الموضع:';

  @override
  String get handoverDeviationsTitle => 'تم العثور على اختلاف';

  @override
  String get handoverEditTitle => 'تعديل التسليم';

  @override
  String handoverHashChanges(String hash) {
    return 'البصمة: $hash\nالتغييرات ممكنة فقط كإصدار جديد.';
  }

  @override
  String get handoverKeysSubtitle => 'النوع والعدد والتسمية، تم التسليم نعم/لا';

  @override
  String get handoverLandlordLabel => 'المؤجّر';

  @override
  String get handoverLandlordSubtitle =>
      'تأكيد أحادي الجانب لتسجيل العنوان لدى مكتب المواطنين، مملوء مسبقًا من بيانات المحضر (PDF)';

  @override
  String get handoverLandlordTitle => 'تأكيد السكن من المؤجّر';

  @override
  String get handoverLedgerSubtitle => 'سجل محلي — بدون حساب، ولا يلزم IBAN';

  @override
  String get handoverLedgerTitle => 'مبلغ التأمين والإيجار';

  @override
  String get handoverListEmpty =>
      'لا يوجد تسليم بعد.\nأنشئ أول تسليم لك — تُسجل الغرف والعدادات والمفاتيح خطوة بخطوة.';

  @override
  String get handoverListTitle => 'عمليات التسليم';

  @override
  String get handoverLockedText =>
      'لم يعد بالإمكان تغيير هذا التسليم. للتصحيحات يرجى إنشاء إصدار جديد.';

  @override
  String get handoverMeterCourseSubtitle =>
      'القراءات لكل عداد عبر جميع عمليات التسليم، مع فروق الاستهلاك ومنحنى';

  @override
  String get handoverMetersSubtitle =>
      'الكهرباء والغاز والماء والتدفئة — مع فحص المعقولية';

  @override
  String get handoverMoveIn => 'الانتقال إلى السكن';

  @override
  String get handoverMoveOut => 'مغادرة السكن';

  @override
  String get handoverNew => 'تسليم';

  @override
  String get handoverNewTitle => 'تسليم جديد';

  @override
  String get handoverNewVersionSubtitle =>
      'ينسخ جميع المحتويات إلى تسليم جديد قابل للتعديل؛ ويبقى الإصدار القديم دون تغيير.';

  @override
  String get handoverNewVersionTitle => 'إنشاء إصدار جديد';

  @override
  String get handoverNoAddress => '(بدون عنوان)';

  @override
  String get handoverNoHandoverYet => 'لا يوجد تسليم بعد.';

  @override
  String get handoverNoPreset => 'لا توجد إعدادات مسبقة — غرف قياسية';

  @override
  String get handoverNotFound => 'لم يتم العثور على التسليم.';

  @override
  String get handoverNotesLabel => 'ملاحظات';

  @override
  String get handoverOpenHtmlTemplate => 'فتح كقالب HTML (مع تصدير أبيض وأسود)';

  @override
  String get handoverOpenStatus => 'مفتوح';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنبيه: $countString صورة لا تطابق البصمة المحفوظة أو مفقودة.',
      many: 'تنبيه: $countString صورةً لا تطابق البصمة المحفوظة أو مفقودة.',
      few: 'تنبيه: $countString صور لا تطابق البصمة المحفوظة أو مفقودة.',
      two: 'تنبيه: صورتان لا تطابقان البصمة المحفوظة أو مفقودتان.',
      one: 'تنبيه: صورة واحدة لا تطابق البصمة المحفوظة أو مفقودة.',
    );
    return '$_temp0 لا يمكن اعتبار المحضر عندها غير معدّل.';
  }

  @override
  String get handoverPdfLockedNote =>
      'هذا التسليم موقّع ومقفل. ينشئ القالب مستندًا جديدًا؛ ويبقى الأصل دون تغيير.';

  @override
  String get handoverPdfRecheck => 'إعادة الفحص';

  @override
  String get handoverPdfSubtitle => 'الإنشاء والفحص والمشاركة (مع سلسلة بصمات)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'محضر التسليم – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF المحضر';

  @override
  String get handoverPdfUnsignedBanner =>
      'هذا التسليم غير موقّع بعد. يعرض PDF عبارة «غير موقّع» وبدون سلسلة بصمات.';

  @override
  String get handoverPresetAdd => 'إعداد مسبق';

  @override
  String get handoverPresetChooseHandover => 'اختيار التسليم';

  @override
  String get handoverPresetCreate => 'إنشاء';

  @override
  String get handoverPresetCreateTitle => 'إنشاء إعداد مسبق';

  @override
  String handoverPresetCreated(String name) {
    return 'تم إنشاء الإعداد المسبق «$name».';
  }

  @override
  String get handoverPresetDefaultName => 'إعداد مسبق';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'سيتم حذف الإعداد المسبق «$name». تبقى عمليات التسليم المنشأة بالفعل دون تغيير.';
  }

  @override
  String get handoverPresetDeleteTitle => 'حذف الإعداد المسبق؟';

  @override
  String get handoverPresetEditTitle => 'تعديل الإعداد المسبق';

  @override
  String get handoverPresetFromHandover => 'إنشاء من تسليم';

  @override
  String get handoverPresetFromSubtitle => 'اعتماد غرف وعدادات تسليم ما';

  @override
  String get handoverPresetHelper => 'يملأ مسبقًا غرف وعدادات التسليم الجديد';

  @override
  String get handoverPresetLabel => 'إعداد مسبق للسكن (اختياري)';

  @override
  String get handoverPresetManual => 'إنشاء يدوي';

  @override
  String get handoverPresetManualSubtitle => 'إدخال الاسم والغرف';

  @override
  String get handoverPresetMetersKept =>
      'تبقى عدادات الإعداد المسبق محفوظة. تغيير العدادات أسهل عبر «إنشاء من تسليم».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString عداد',
      many: '$countString عدادًا',
      few: '$countString عدادات',
      two: 'عدادان',
      one: 'عداد واحد',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'إعداد مسبق: $address';
  }

  @override
  String get handoverPresetNameLabel => 'اسم الإعداد المسبق';

  @override
  String get handoverPresetNameRequired => 'يرجى إدخال اسم.';

  @override
  String get handoverPresetNameStarLabel => 'الاسم *';

  @override
  String get handoverPresetNameTitle => 'تسمية الإعداد المسبق';

  @override
  String get handoverPresetRoomsHint => 'المطبخ\nالحمام\nالممر';

  @override
  String get handoverPresetRoomsLabel => 'الغرف (واحدة في كل سطر)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString غرفة',
      many: '$countString غرفةً',
      few: '$countString غرف',
      two: 'غرفتان',
      one: 'غرفة واحدة',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'لا توجد إعدادات مسبقة بعد.\nأنشئ إعدادًا مسبقًا أو أنشئ واحدًا من تسليم موجود — ستُملأ عمليات التسليم الجديدة به بضغطة واحدة.';

  @override
  String get handoverPresetsTitle => 'إعدادات السكن المسبقة';

  @override
  String get handoverRoomsSubtitle => 'فحص غرفة بغرفة، وتسجيل العيوب مع الصور';

  @override
  String get handoverSaving => 'جارٍ الحفظ …';

  @override
  String get handoverSignedLocked => 'موقّع ومقفل';

  @override
  String get handoverSignedStatus => 'موقّع';

  @override
  String get handoverTenantLabel => 'المستأجر';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'المستأجر: $tenant · المؤجّر: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'سجل إثبات جميع عيوب هذا السكن عبر الانتقال إليه ومغادرته';

  @override
  String get handoverTitle => 'التسليم';

  @override
  String get handoverVerifyMismatchLegacy =>
      'تم العثور على اختلاف: لم تعد البيانات المحفوظة مطابقة لبصمة المحضر. لا توجد بصمات مكونات لهذا التسليم (بيانات قديمة)، ولذلك لا يمكن تحديد الموضع بدقة أكبر.';

  @override
  String get handoverVerifyOperation => 'الفحص';

  @override
  String get handoverVerifySubtitle =>
      'إعادة حساب سلسلة البصمات وبصمات الصور ومقارنتها';

  @override
  String get handoverVerifySuccess => 'نجح الفحص: سلسلة البصمات متطابقة.';

  @override
  String get handoverVerifyTitle => 'فحص المحضر';

  @override
  String get healthAuditFailedFallback => 'تعذر تنفيذ التدقيق.';

  @override
  String get healthDeleteAction => 'حذف …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'سيتم حذف $countString من الملفات بدون إدخال في قاعدة البيانات نهائيًا:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nلا يمكن التراجع عن ذلك.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… و$countString أخرى';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'يعرض الملفات أولًا ولا يحذف إلا بعد تأكيدك الصريح في الحوار.';

  @override
  String get healthDeleteOrphansTitle => 'حذف الملفات اليتيمة؟';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حذف الملفات اليتيمة ($countString)';
  }

  @override
  String get healthDeletePermanently => 'حذف نهائي';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $countString ملف يتيم.',
      many: 'تم حذف $countString ملفًا يتيمًا.',
      few: 'تم حذف $countString ملفات يتيمة.',
      two: 'تم حذف ملفين يتيمين.',
      one: 'تم حذف ملف يتيم واحد.',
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

    return 'تم حذف $deletedString، وتعذر حذف $failedString.';
  }

  @override
  String get healthNoResult => 'لا تتوفر نتيجة تدقيق.';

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

    return '$okString سليم · $warningsString تحذير · $errorsString خطأ. التدقيق للقراءة فقط ولا يغيّر شيئًا.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'النتيجة الإجمالية: $label';
  }

  @override
  String get healthRepairNote =>
      'فقط بناءً على إجراء صريح منك — التدقيق نفسه لا يصلح ولا يحذف شيئًا.';

  @override
  String get healthRepairSection => 'إجراءات الإصلاح';

  @override
  String get healthRerunTooltip => 'إعادة تنفيذ التدقيق';

  @override
  String get healthRescheduleAction => 'إعادة الجدولة';

  @override
  String get healthRescheduleFailedFallback =>
      'تعذرت إعادة جدولة التذكيرات. يرجى المحاولة مرة أخرى.';

  @override
  String get healthRescheduleSubtitle =>
      'يعيد جدولة جميع التذكيرات من المخزون الحالي للبيانات (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'أُعيدت جدولة التذكيرات. ملاحظة: أخطاء إضافة الإشعارات تُسجل داخليًا بواسطة مزامنة التذكيرات ولا تُمرر كاستثناء — ولذلك لا يمكن إظهار خطأ إضافي صامت بشكل فردي هنا.';

  @override
  String get healthRescheduleTitle => 'إعادة جدولة التذكيرات';

  @override
  String get healthStatusOk => 'سليم';

  @override
  String get healthStatusWarning => 'تحذير';

  @override
  String get healthTitle => 'تدقيق الصحة والحماية';

  @override
  String get htmlAddRow => 'إضافة سطر';

  @override
  String get htmlBack => 'عودة';

  @override
  String get htmlBlockDivider => 'خط فاصل';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'عنوان $levelString';
  }

  @override
  String get htmlBlockList => 'قائمة';

  @override
  String get htmlBlockNotEditable =>
      'يُدار نوع الكتلة هذا في النموذج ويمكن هنا نقله أو حذفه فقط.';

  @override
  String get htmlBlockPageBreak => 'فاصل صفحات';

  @override
  String get htmlBlockParagraph => 'فقرة';

  @override
  String get htmlBlockSignature => 'توقيع';

  @override
  String get htmlBlockTable => 'جدول';

  @override
  String get htmlBlocksStale =>
      'تم تغيير النموذج. الكتل أدناه ما زالت هي الحالة القديمة.';

  @override
  String get htmlBwDescription =>
      'أبيض وأسود صارم: النص أسود نقي، والمساحات بيضاء (رؤوس الجداول رمادية فاتحة)، والخطوط سوداء — لطباعة نظيفة وملء يدوي.';

  @override
  String get htmlBwMode => 'أبيض وأسود (طباعة)';

  @override
  String get htmlChangeKindChanged => 'تم تغييره';

  @override
  String get htmlChangeKindNew => 'جديد';

  @override
  String get htmlChangeKindRemoved => 'تمت إزالته';

  @override
  String get htmlClose => 'إغلاق';

  @override
  String get htmlColorDescription =>
      'معاينة ملونة كما في تصميم القالب. للطباعة على طابعات أبيض وأسود ينفع وضع الأبيض والأسود.';

  @override
  String get htmlColorMode => 'اللون';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'العمود $numberString';
  }

  @override
  String get htmlCompleteTitle => 'يرجى الإكمال بعد';

  @override
  String get htmlCreate => 'إنشاء';

  @override
  String get htmlDateFormatHint => 'TT.MM.JJJJ';

  @override
  String get htmlDeleteBlock => 'حذف الكتلة';

  @override
  String get htmlDeleteRow => 'حذف السطر';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• كتلة نص $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before ← $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'تختلف هذه المسودة عن القالب الفارغ:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'التغييرات مقارنة بالقالب';

  @override
  String get htmlDirectHint =>
      'اضغط على كتلة لتغيير نصها. يمكن تحويل العناوين إلى فقرات والعكس؛ ويمكن نقل الكتل وحذفها وإدراجها من جديد.';

  @override
  String get htmlDocumentTitleLabel => 'عنوان المستند';

  @override
  String get htmlDraftNotFound => 'لم يتم العثور على هذه المسودة.';

  @override
  String get htmlDraftSaved => 'تم حفظ المسودة.';

  @override
  String get htmlEditListTitle => 'تعديل القائمة';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'تعديل السطر $numberString';
  }

  @override
  String get htmlEditTableTitle => 'تعديل الجدول';

  @override
  String get htmlEditTextTitle => 'تعديل النص';

  @override
  String get htmlExportAnyway => 'التصدير رغم ذلك';

  @override
  String get htmlInsertBlock => 'إدراج كتلة';

  @override
  String get htmlKindLabel => 'النوع';

  @override
  String get htmlLegalHint =>
      'مساعدة صياغة من هذا التطبيق — ليست استشارة قانونية. تنشأ المواعيد النهائية ومتطلبات الشكل من العقد والقانون.';

  @override
  String get htmlListHint => 'نقطة واحدة في كل سطر';

  @override
  String htmlLoadFailed(String error) {
    return 'تعذر تحميل القالب.\n$error';
  }

  @override
  String get htmlMenuExport => 'تصدير PDF ‏(SAF)';

  @override
  String get htmlMenuPortfolio => 'بناء ملف التقديم';

  @override
  String get htmlMenuPreview => 'معاينة PDF';

  @override
  String get htmlMenuShare => 'مشاركة PDF';

  @override
  String get htmlMenuVault => 'حفظ PDF في الخزنة';

  @override
  String get htmlModeDesign => 'التصميم والأبيض والأسود';

  @override
  String get htmlModeDirect => 'مباشر';

  @override
  String get htmlModeForm => 'النموذج';

  @override
  String get htmlMoveDown => 'إلى الأسفل';

  @override
  String get htmlMoveUp => 'إلى الأعلى';

  @override
  String get htmlNewHeading => 'عنوان جديد';

  @override
  String get htmlNewParagraph => 'فقرة جديدة';

  @override
  String get htmlNoRows => 'لا توجد أسطر بعد.';

  @override
  String get htmlNoSignatureHint =>
      'لا يوجد توقيع محفوظ — سيُطبع خط. تدير التوقيعات في الخزنة.';

  @override
  String htmlPackageChanged(String versions) {
    return 'تم تغيير هذا القالب منذ آخر حفظ لهذه المسودة$versions. تبقى مسودتك دون تغيير — قد لا تكون الحقول الجديدة أو المعدّلة في القالب مرئية هنا. الحفظ يعيد تعيين هذا التنبيه.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (المسودة: الإصدار $draftVersion، القالب: الإصدار $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'اختيار التاريخ';

  @override
  String get htmlPortfolioBuildTitle => 'بناء ملف التقديم';

  @override
  String get htmlPortfolioBuilding => 'جارٍ الإنشاء …';

  @override
  String get htmlPortfolioCertificates => 'الشهادات من الخزنة';

  @override
  String get htmlPortfolioCoverLetterLabel => 'خطاب التقديم (مسودة)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'ورقة الغلاف (مسودة)';

  @override
  String get htmlPortfolioCreate => 'إنشاء الملف';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'الملف موجود في الخزنة ($pagesString صفحة):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'تم إنشاء ملف التقديم';

  @override
  String get htmlPortfolioImage => 'صورة';

  @override
  String get htmlPortfolioIntro =>
      'الترتيب: ورقة الغلاف، خطاب التقديم، هذه السيرة الذاتية، ثم الشهادات. تُعتمد الشهادات كصفحات PDF (يبقى النص محفوظًا) أو كصفحات صور — التنسيقات الأخرى (مثال: DOCX) لا يمكن تضمينها وغير متاحة للاختيار.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'تعذر تحميل الاختيار.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'لا توجد مستندات PDF أو صور في الخزنة.';

  @override
  String get htmlPortfolioNone => '— لا شيء —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString صفحة',
      many: '• $label — $countString صفحةً',
      few: '• $label — $countString صفحات',
      two: '• $label — صفحتان',
      one: '• $label — صفحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nلم يتم اعتمادها:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'القالب «$id» مفقود.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'ملف التقديم — $title';
  }

  @override
  String get htmlRegenerate => 'إعادة الإنشاء';

  @override
  String get htmlRow => 'سطر';

  @override
  String get htmlSaveDraftTooltip => 'حفظ المسودة';

  @override
  String get htmlSignatureHint => 'اختيار توقيع محفوظ أو طباعة خط.';

  @override
  String get htmlSignatureLineOption => 'خط (بدون صورة توقيع)';

  @override
  String get htmlStayHere => 'البقاء هنا';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'الترويسة: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'لم يتم العثور على القالب.';

  @override
  String get htmlTemplateTitle => 'قالب';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'القالب «$id» لم يعد متاحًا.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'ملاحظات حول القالب: $warnings';
  }

  @override
  String get htmlTextLabel => 'النص';

  @override
  String get htmlUnderstood => 'فهمت';

  @override
  String get htmlVaultSavedText =>
      'أصبح PDF الآن في الخزنة ويمكن مواصلة تعديله هناك بأدوات PDF (الدمج، التوقيع، إدارة الصفحات، التعتيم).';

  @override
  String get htmlVaultSavedTitle => 'تم الحفظ في الخزنة';

  @override
  String get htmlViewInVault => 'عرض في الخزنة';

  @override
  String get imageApplyCrop => 'تطبيق القص';

  @override
  String get imageClearStrokes => 'مسح الخطوط';

  @override
  String get imageCrop => 'القص';

  @override
  String get imageDoneSave => 'تم — حفظ';

  @override
  String get imageDragHint => 'اسحب المنطقة بالإصبع أو الفأرة.';

  @override
  String get imageDraw => 'الرسم';

  @override
  String get imageDrawHint => 'ارسم بالإصبع أو الفأرة على الصورة (أحمر).';

  @override
  String get imageEditTitle => 'تعديل الصورة';

  @override
  String get imageLoadFailed => 'تعذر تحميل الصورة';

  @override
  String get imageNoChanges => 'لا توجد تغييرات.';

  @override
  String get imageReplace => 'استبدال';

  @override
  String get imageReplaced => 'تم استبدال الصورة.';

  @override
  String get imageRotate => 'تدوير';

  @override
  String get imageSaveAsNew => 'حفظ كملف جديد';

  @override
  String get imageSaveBody =>
      'الحفظ كملف جديد ينشئ مستندًا جديدًا في الخزنة ويبقى الأصل دون تغيير. الاستبدال يكتب فوق الأصل بشكل لا رجعة فيه.';

  @override
  String get imageSaveTitle => 'حفظ الصورة المعدلة';

  @override
  String get imageSavedAsNew => 'تم الحفظ كمستند جديد.';

  @override
  String get imageSaving => 'جارٍ الحفظ …';

  @override
  String get imageStrokeLabel => 'الخط:';

  @override
  String get imageStrokeMedium => 'متوسط';

  @override
  String get imageStrokeThick => 'سميك';

  @override
  String get imageStrokeThin => 'رفيع';

  @override
  String imageTitleEdited(String title) {
    return '$title (معدّل)';
  }

  @override
  String get inventoryCsvExported => 'تم تصدير CSV.';

  @override
  String get inventoryCsvTooltip => 'تصدير كـ CSV';

  @override
  String get inventoryExportCancelled => 'أُلغي التصدير.';

  @override
  String get inventoryHtmlTooltip =>
      'فتح كقالب HTML (الجرد وقائمة المهام، طباعة أبيض وأسود)';

  @override
  String inventoryIntro(String title) {
    return 'جرد «$title» مع القيم التقديرية — لتأمين محتويات المنزل أو تأمين الانتقال. القيم هي تقديراتك، وليست تقييمًا.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString غرض',
      many: '$countString غرضًا',
      few: '$countString أغراض',
      two: 'غرضان',
      one: 'غرض واحد',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'جارٍ التحميل …';

  @override
  String get inventoryNoBoxes => 'لا توجد صناديق.';

  @override
  String get inventoryOverview => 'نظرة عامة';

  @override
  String get inventoryPdfPreview => 'معاينة PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'الجرد وقائمة المهام – $title';
  }

  @override
  String get inventoryTitle => 'جرد التأمين';

  @override
  String get keysAdd => 'مفتاح';

  @override
  String get keysAddTitle => 'إضافة مفتاح';

  @override
  String get keysAllHandedOver =>
      'جميع المفاتيح معلّمة كمسلّمة — لا ينقص أي مفتاح للتسليم اللاحق.';

  @override
  String keysDeleteMessage(String type) {
    return 'سيتم حذف الإدخال «$type».';
  }

  @override
  String get keysDeleteTitle => 'حذف إدخال المفتاح؟';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'تسليم المفاتيح اللاحق – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'توثيق المفاتيح الناقصة (غير المسلّمة) كتسليم لاحق (قالب HTML، PDF)';

  @override
  String get keysDeliveryTitle => 'توثيق التسليم اللاحق';

  @override
  String get keysEmpty => 'لم تُسجل أي مفاتيح بعد.';

  @override
  String get keysHandedOver => 'تم تسليمه';

  @override
  String get keysHandedOverLabel => 'تم التسليم';

  @override
  String get keysLabelLabel => 'التسمية';

  @override
  String get keysNoLabel => 'بدون تسمية';

  @override
  String get keysNotHandedOver => 'لم يتم تسليمه';

  @override
  String get keysQuantityLabel => 'العدد';

  @override
  String keysReceiptDocTitle(String address) {
    return 'إيصال المفاتيح – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'إيصال مملوء مسبقًا عن المفاتيح المسلّمة (قالب HTML، PDF)';

  @override
  String get keysReceiptTitle => 'إنشاء إيصال المفاتيح';

  @override
  String get keysTitle => 'سجل المفاتيح';

  @override
  String get keysTypeLabel => 'نوع المفتاح';

  @override
  String get labelsDecreaseStartTooltip => 'تقليل موضع البداية';

  @override
  String get labelsIncreaseStartTooltip => 'زيادة موضع البداية';

  @override
  String get labelsLayoutCompact => 'مدمج (3 × 7)';

  @override
  String get labelsLayoutLabel => 'التخطيط:';

  @override
  String get labelsLayoutLarge => 'كبير (2 × 4)';

  @override
  String get labelsLayoutList => 'قائمة A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يبقى $countString ملصق في بداية الورقة الأولى فارغًا.',
      many: 'يبقى $countString ملصقًا في بداية الورقة الأولى فارغًا.',
      few: 'تبقى $countString ملصقات في بداية الورقة الأولى فارغة.',
      two: 'يبقى ملصقان في بداية الورقة الأولى فارغين.',
      one: 'يبقى ملصق واحد في بداية الورقة الأولى فارغًا.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'ورقة متبقية: تبدأ الطباعة من الملصق';

  @override
  String get labelsListLayoutNote =>
      'في تخطيط القائمة لا توجد مواضع ملصقات ثابتة — لا يُطبق موضع البداية هناك.';

  @override
  String get labelsNewSheetNote => 'ورقة جديدة: تبدأ الطباعة من الملصق الأول.';

  @override
  String get labelsNoneUnprinted =>
      'لا توجد ملصقات غير مطبوعة. أوقف المفتاح لطباعة جميع الملصقات من جديد.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString من $totalString صندوق على الورقة';
  }

  @override
  String get labelsOnlyUnprinted => 'الملصقات غير المطبوعة بعد فقط';

  @override
  String get labelsShareButton => 'مشاركة';

  @override
  String get labelsShareSubject => 'ملصقات QR';

  @override
  String get labelsSheetSaved => 'تم حفظ ورقة الملصقات.';

  @override
  String get labelsSheetShared => 'تمت مشاركة ورقة الملصقات.';

  @override
  String get labelsTitle => 'ورقة ملصقات QR';

  @override
  String get landlordAddressLabel => 'عنوان السكن *';

  @override
  String landlordDocTitle(String address) {
    return 'تأكيد السكن من المؤجّر $address';
  }

  @override
  String get landlordFillAll =>
      'يرجى ملء جميع البيانات — ستظهر المعاينة هنا عندها.';

  @override
  String get landlordLandlordLabel => 'مقدم السكن / المؤجّر *';

  @override
  String get landlordMoveInDateLabel => 'تاريخ الانتقال إلى السكن';

  @override
  String get landlordSaveToVault => 'حفظ في الخزنة';

  @override
  String get landlordSavedToVault => 'تم حفظ PDF في الخزنة.';

  @override
  String get landlordSaving => 'جارٍ الحفظ …';

  @override
  String get landlordTenantLabel => 'الشخص المنتقل (المستأجر) *';

  @override
  String get ledgerAdd => 'إدخال';

  @override
  String get ledgerAmountLabel => 'المبلغ';

  @override
  String get ledgerBalance => 'الرصيد';

  @override
  String get ledgerDateLabel => 'التاريخ';

  @override
  String ledgerDeleteMessage(String title) {
    return 'سيتم حذف الإدخال «$title».';
  }

  @override
  String get ledgerDeleteTitle => 'حذف الإدخال؟';

  @override
  String get ledgerDeposit => 'مبلغ التأمين';

  @override
  String get ledgerEmpty =>
      'لا توجد إدخالات. سجّل مبلغ التأمين ومدفوعات الإيجار هنا — ستظهر في محضر التسليم.';

  @override
  String get ledgerEntryTitle => 'إدخال في السجل';

  @override
  String get ledgerExpense => 'مصروف';

  @override
  String get ledgerIncoming => 'إيراد';

  @override
  String get ledgerInvalidAmount => 'يرجى إدخال مبلغ صالح.';

  @override
  String get ledgerLocalNote =>
      'سجل نقدي محلي بحت لمبلغ التأمين والإيجار. لا تتم أي عملية دفع ولا يلزم أي IBAN.';

  @override
  String get ledgerNoteLabel => 'ملاحظة';

  @override
  String get ledgerRent => 'الإيجار';

  @override
  String get ledgerTitleLabel => 'التسمية *';

  @override
  String get legalBackupText =>
      'النسخ الاحتياطية مشفرة بـ AES-256-GCM؛ ويُشتق المفتاح من كلمة مرورك عبر PBKDF2 (210.000 تكرار). لا توجد استعادة لكلمة المرور: فقدان كلمة المرور = فقدان النسخة الاحتياطية.';

  @override
  String get legalBackupTitle => 'النسخة الاحتياطية وكلمة المرور';

  @override
  String get legalDeadlinesText =>
      'جميع المواعيد النهائية (مثال: تغيير العنوان لدى مكتب المواطنين، مهل إنهاء العقود، طلب إعادة توجيه البريد) هي قيم إرشادية غير ملزمة. قد تختلف المواعيد القانونية حسب المكان والعقد والحالة الفردية — تحقق محليًا وفي العقد. لا يقدم التطبيق استشارة قانونية.';

  @override
  String get legalDeadlinesTitle =>
      'المواعيد النهائية في قائمة المهام والمستندات والاشتراكات';

  @override
  String get legalDepositRentText =>
      'سجل مبلغ التأمين والإيجار هو تسجيل خاص محلي بحت. لا تتم أي عملية دفع عبر التطبيق، ولا يلزم أي IBAN ولا يتم ربط أي خدمة دفع.';

  @override
  String get legalDepositRentTitle => 'مبلغ التأمين والإيجار';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nصيغة مختصرة (في كل PDF للمحضر): $shortText';
  }

  @override
  String get legalHandoverTitle => 'محضر التسليم والتوقيعات';

  @override
  String get legalHashChainText =>
      'يحتوي كل محضر موقّع على سلسلة بصمات SHA-256. وهي تجعل التعديلات اللاحقة على البيانات المسجلة قابلة للاكتشاف (يمكن الفحص في التطبيق). وهي لا تمنع التعديلات ولا تحل محل الإجراءات التوثيقية أو الرسمية.';

  @override
  String get legalHashChainTitle => 'سلسلة البصمات';

  @override
  String get legalInventoryText =>
      'القيم المسجلة في الجرد هي قيم تقديرية من المستخدم. وهي ليست تقييمًا ولا وعدًا من شركة تأمين.';

  @override
  String get legalInventoryTitle => 'جرد التأمين والقيم التقديرية';

  @override
  String get legalPrivacyText =>
      'لا يجمع UmzugTresor أي بيانات، ولا يشغّل أي خوادم، ولا يدمج أي حزم تطوير لجهات خارجية، وليس لديه إذن بالإنترنت أو حالة الشبكة. تبقى جميع البيانات محليًا على الجهاز. ولا تتم عمليات التصدير إلا عندما تحفظها أو تشاركها بنشاط عبر حوار النظام. إعلان الخصوصية الكامل مرفق بالمشروع تحت docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'حماية البيانات';

  @override
  String get legalRedactionText =>
      'يعمل التعتيم على أساس نقطي: تُعرض الصفحة كصورة، وتُعتم المناطق المختارة كبكسلات، والنتيجة هي PDF جديد بدون طبقة نص. المحتوى المعتّم غير موجود في النتيجة. يبقى الأصل دون تغيير على الجهاز — تحقق دائمًا من النتيجة قبل تمريرها ولا تمرر الأصل عن طريق الخطأ أبدًا.';

  @override
  String get legalRedactionTitle => 'تعتيم PDF';

  @override
  String get legalRemindersText =>
      'تُجدول التذكيرات محليًا بمنبهات غير دقيقة (حوالي الساعة 09:00). وحسب الشركة المصنعة للجهاز وتحسين البطارية قد تصل متأخرة. للمواعيد النهائية الحرجة ضع منبهًا خاصًا إضافيًا.';

  @override
  String get legalRemindersTitle => 'التذكيرات';

  @override
  String get legalTitle => 'أمور قانونية وملاحظات';

  @override
  String get metersAdd => 'عداد';

  @override
  String get metersAddTitle => 'إضافة قراءة العداد';

  @override
  String get metersCheckTitle => 'فحص قراءة العداد';

  @override
  String get metersConfirmValue => 'القيمة صحيحة — حفظ';

  @override
  String get metersCourseEmpty =>
      'لا توجد قراءات عدادات في عمليات تسليم هذا السكن بعد.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'الأدنى $min · الأقصى $max $unit';
  }

  @override
  String get metersCourseStartValue => 'القيمة الابتدائية';

  @override
  String get metersCourseTitle => 'سجل العداد';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'الإجمالي $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'القراءة الجديدة *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'القراءة الجديدة ($current) أقل من القراءة القديمة ($previous). هذا غير معتاد وقد يشير إلى خطأ في القراءة أو الإدخال.\n\nاحفظ فقط إذا كانت القيمة صحيحة فعلًا (مثال: تبديل العداد). سيُعرض التحذير المؤكد في المحضر.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'سيتم حذف قراءة العداد لـ $type.';
  }

  @override
  String get metersDeleteTitle => 'حذف قراءة العداد؟';

  @override
  String get metersEditTitle => 'تعديل قراءة العداد';

  @override
  String get metersEmpty => 'لم تُسجل أي قراءات عدادات بعد.';

  @override
  String get metersInvalidReading => 'يرجى إدخال قراءة عداد جديدة صالحة.';

  @override
  String get metersNoPhoto => 'لا توجد صورة';

  @override
  String get metersNumberLabel => 'رقم العداد';

  @override
  String metersNumberSuffix(String number) {
    return 'رقم $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'القديم: $old · الجديد: $current $unit';
  }

  @override
  String get metersPhotoButton => 'صورة';

  @override
  String get metersPhotoPresent => 'توجد صورة';

  @override
  String get metersPreviousLabel => 'القراءة القديمة (اختياري)';

  @override
  String get metersTitle => 'قراءات العدادات';

  @override
  String get metersTypeElectricity => 'الكهرباء';

  @override
  String get metersTypeGas => 'الغاز';

  @override
  String get metersTypeHeating => 'التدفئة';

  @override
  String get metersTypeLabel => 'نوع العداد';

  @override
  String get metersTypeOther => 'آخر';

  @override
  String get metersTypeWaterCold => 'الماء البارد';

  @override
  String get metersTypeWaterWarm => 'الماء الساخن';

  @override
  String get metersUnitLabel => 'الوحدة';

  @override
  String get metersWarningLine => '⚠ تم تأكيد التحذير';

  @override
  String get moneyEnterAmount => 'يرجى إدخال المبلغ';

  @override
  String get moneyInvalidAmount => 'مبلغ غير صالح (مثال: 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'لا يجوز أن يكون المبلغ سالبًا';

  @override
  String get moreAboutText =>
      'يعمل دون اتصال أولًا · بدون حساب · بدون إعلانات · بدون تتبع. تبقى جميع البيانات على هذا الجهاز؛ ويستخدم التطبيق الإنترنت فقط لفحص التحديثات.';

  @override
  String get moreBackupSubtitle =>
      'إنشاء نسخة احتياطية مشفرة بصيغة .utvault أو استيرادها';

  @override
  String get moreLegalSubtitle =>
      'إخلاء المسؤولية والمواعيد النهائية وحماية البيانات';

  @override
  String get moreSearchSubtitle => 'البحث في جميع الوحدات (محليًا، FTS5)';

  @override
  String get moreSettingsSubtitle => 'المظهر والتذكيرات واستيراد الصور';

  @override
  String get moreStorageSubtitle => 'عرض استهلاك التخزين وفحص الملفات';

  @override
  String get moreTemplatesSubtitle =>
      'السيرة الذاتية وإنهاءات العقود والفواتير والمزيد — اختر التصميم واملأ واحفظ كـ PDF';

  @override
  String get moreTemplatesTitle => 'القوالب والسيرة الذاتية';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nالمبلغ: $amount';
  }

  @override
  String get moveCaseChangeButton => 'تغيير';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'سيتم حذف العملية «$title» نهائيًا مع إدخالات صورها.';
  }

  @override
  String get moveCaseDeleteTitle => 'حذف العملية؟';

  @override
  String get moveCaseDeleteTooltip => 'حذف العملية';

  @override
  String get moveCaseFallbackTitle => 'عملية';

  @override
  String get moveCaseLinkReceiptHint => 'اختياري: ربط فاتورة/إيصال شراء';

  @override
  String get moveCaseNoLink => 'لا توجد رابطة';

  @override
  String get moveCaseNoReceiptLinked => 'لم يتم ربط إيصال';

  @override
  String get moveCaseNotFound => 'لم يتم العثور على العملية.';

  @override
  String get moveCasePhotoImportFailed => 'تعذر استيراد الصورة';

  @override
  String get moveCasePhotoRemoveTooltip => 'إزالة الصورة';

  @override
  String get moveCasePhotosLoadFailed => 'تعذر تحميل الصور';

  @override
  String get moveCasePickReceiptTitle => 'اختيار الإيصال';

  @override
  String get moveCaseSectionPhotos => 'الصور';

  @override
  String get moveCaseSectionReceipt => 'إيصال الشراء من الخزنة';

  @override
  String get moveCaseStatusClosed => 'مغلقة';

  @override
  String get moveCaseStatusInProgress => 'قيد المعالجة';

  @override
  String get moveCaseStatusOpen => 'مفتوحة';

  @override
  String get moveCaseStatusResolved => 'منجزة';

  @override
  String get moveCaseTypeDamage => 'ضرر';

  @override
  String get moveCaseTypeReturn => 'إرجاع';

  @override
  String get moveCaseVaultError => 'تعذر تحميل الخزنة.';

  @override
  String get moveCaseVaultLoading => 'جارٍ تحميل الخزنة …';

  @override
  String get moveCasesAddLabel => 'عملية';

  @override
  String get moveCasesCreate => 'إنشاء';

  @override
  String get moveCasesCreateTitle => 'إنشاء عملية';

  @override
  String get moveCasesEmpty =>
      'لا توجد عمليات بعد. سجّل عمليات الإرجاع والأضرار هنا — مع الصور وإيصال الشراء من الخزنة.';

  @override
  String get moveCasesFieldAmount => 'المبلغ (اختياري)';

  @override
  String get moveCasesFieldDescription => 'الوصف';

  @override
  String get moveCasesFieldTitle => 'العنوان *';

  @override
  String get moveCasesTitle => 'عمليات الإرجاع والأضرار';

  @override
  String get moveDetailBoxesSubtitle =>
      'إنشاء الصناديق وتسجيل الأغراض والحفاظ على الحالة';

  @override
  String get moveDetailBoxesTitle => 'الصناديق';

  @override
  String get moveDetailCasesSubtitle =>
      'عمليات مع الصور والحالة وإيصال الشراء من الخزنة';

  @override
  String get moveDetailChecklistSubtitle =>
      'قائمة مهام الانتقال الألمانية مع المواعيد النهائية بالنسبة إلى يوم الانتقال';

  @override
  String get moveDetailCostsSubtitle =>
      'تكاليف الانتقال مع شريط تقدم الميزانية والإيصالات';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'سيتم حذف عملية الانتقال «$title» نهائيًا مع جميع الصناديق والأغراض وبنود قائمة المهام والتكاليف.';
  }

  @override
  String get moveDetailDeleteTitle => 'حذف عملية الانتقال؟';

  @override
  String get moveDetailFindSubtitle =>
      'البحث عن غرض — الموقع وغرفة الوجهة والحالة في نظرة واحدة';

  @override
  String get moveDetailFindTitle => 'أين هو …؟';

  @override
  String moveDetailFromAddress(String address) {
    return 'من: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'تصدير الجرد مع القيم التقديرية كـ PDF';

  @override
  String get moveDetailLabelsSubtitle => 'ورقة A4 مع علامات قص كـ PDF';

  @override
  String get moveDetailMovingDayOpen => 'يوم الانتقال مفتوح';

  @override
  String get moveDetailScanSubtitle =>
      'مسح الملصق — يفتح الصندوق مباشرة (دون اتصال)';

  @override
  String get moveDetailTitle => 'الانتقال';

  @override
  String moveFindBoxStatus(String status) {
    return ' · الصندوق $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nالتفكيك: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · عرض الباب $widthString سم';
  }

  @override
  String get moveFindEmptyPrompt =>
      'أدخل مصطلح بحث — يتم البحث في الصناديق والأغراض وملاحظاتها (أيضًا عرض الباب والسلّم والتفكيك). كل شيء دون اتصال.';

  @override
  String get moveFindFieldLabel => 'البحث عن غرض أو غرفة أو ملاحظة';

  @override
  String get moveFindHintExample => 'مثال: مثقاب، مطبخ، سلّم';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'الموقع: ';

  @override
  String get moveFindNoRoom => 'لا توجد غرفة وجهة';

  @override
  String moveFindNotFound(String query) {
    return 'لم يتم العثور على شيء عن «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'غرفة الوجهة $room';
  }

  @override
  String get moveFindSearchFailed => 'تعذر تنفيذ البحث.';

  @override
  String moveFindStairs(String note) {
    return '\nالسلّم/المدخل: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'الحالة: $status';
  }

  @override
  String get moveFindTitle => 'أين هو …؟';

  @override
  String get moveFormBudgetLabel => 'الميزانية (اختياري)';

  @override
  String get moveFormChecklistNote =>
      'عند الإنشاء تُنشأ قائمة مهام الانتقال الألمانية تلقائيًا مع مواعيد نهائية نسبية بالنسبة إلى يوم الانتقال.';

  @override
  String get moveFormEditTitle => 'تعديل الانتقال';

  @override
  String get moveFormInvalidAmount => 'مبلغ غير صالح';

  @override
  String get moveFormMovingDayLabel => 'يوم الانتقال';

  @override
  String get moveFormMovingDayUnset =>
      'لم يُحدد بعد (تحتاجه مواعيد قائمة المهام النهائية)';

  @override
  String get moveFormNewAddress => 'العنوان الجديد';

  @override
  String get moveFormNewTitle => 'انتقال جديد';

  @override
  String get moveFormOldAddress => 'العنوان القديم';

  @override
  String get moveFormSaving => 'جارٍ الحفظ …';

  @override
  String get moveFormTitleLabel => 'العنوان *';

  @override
  String get moveFormTitleRequired => 'يرجى إدخال العنوان';

  @override
  String get moveListAddLabel => 'انتقال';

  @override
  String get moveListEmpty =>
      'لا توجد عملية انتقال بعد.\nأنشئ عملية انتقال — ستُنشأ قائمة مهام الانتقال الألمانية تلقائيًا مع المواعيد النهائية.';

  @override
  String get moveListTitle => 'عمليات الانتقال';

  @override
  String moveListToAddress(String address) {
    return 'إلى: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'يوم الانتقال: $date';
  }

  @override
  String get moveMovingDayOpen => 'يوم الانتقال ما زال مفتوحًا';

  @override
  String get moveNotFound => 'لم يتم العثور على عملية الانتقال.';

  @override
  String get moveSectionStatus => 'الحالة';

  @override
  String get moveStatusActive => 'نشط';

  @override
  String get moveStatusArchived => 'مؤرشف';

  @override
  String get moveStatusDone => 'منجز';

  @override
  String get moveStatusPlanning => 'قيد التخطيط';

  @override
  String get navHandover => 'التسليم';

  @override
  String get navMore => 'المزيد';

  @override
  String get navMove => 'الانتقال';

  @override
  String get navStart => 'البداية';

  @override
  String get navVault => 'الخزنة';

  @override
  String get notifyChannelDescription =>
      'تذكيرات بمواعيد إنهاء العقود وانتهائها (محليًا، بدون خادم).';

  @override
  String get notifyChannelName => 'تذكيرات المواعيد النهائية';

  @override
  String notifyDeadlineTitle(String title) {
    return 'موعد نهائي: $title';
  }

  @override
  String get notifyDepositBody =>
      'حان الموعد النهائي الذي حددته بنفسك لاسترداد مبلغ التأمين — تحقق من الحالة.';

  @override
  String get notifyDepositTitle => 'مبلغ التأمين: الاسترداد مستحق';

  @override
  String get notifyExpiryBody => 'سينتهي العقد/المستند قريبًا — تحقق الآن.';

  @override
  String get notifyGuaranteeBody =>
      'يقترب موعد انتهاء الضمان القانوني الذي أدخلته — بيان خاص بك، وليس استشارة قانونية.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'الضمان القانوني (بيان خاص) ينتهي: $title';
  }

  @override
  String get notifyNoticeBody => 'يقترب آخر يوم لإنهاء العقد — تحقق الآن.';

  @override
  String notifyNoticeTitle(String title) {
    return 'إنهاء العقد في موعد أقصاه: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'حان الموعد النهائي الذي حددته بنفسك لكشف التكاليف الإضافية — تحقق من الحالة.';

  @override
  String get notifyUtilitiesTitle => 'كشف التكاليف الإضافية: موعد نهائي';

  @override
  String get notifyWarrantyBody => 'ستنتهي الضمانة المدخلة قريبًا — تحقق الآن.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'تنتهي الضمانة: $title';
  }

  @override
  String get offlineNote =>
      'يبقى كل شيء على جهازك — الإنترنت فقط لفحص التحديثات، بدون حساب وبدون إعلانات.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString يوم',
      many: '$valueString يومًا',
      few: '$valueString أيام',
      two: 'يومان',
      one: 'يوم واحد',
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
      other: '$valueString شهر',
      many: '$valueString شهرًا',
      few: '$valueString أشهر',
      two: 'شهران',
      one: 'شهر واحد',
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
      other: '$valueString أسبوع',
      many: '$valueString أسبوعًا',
      few: '$valueString أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingPage1Text =>
      'لا يحتاج UmzugTresor إلى حساب ولا سحابة. تعمل جميع الوظائف على هذا الجهاز وتبقى جميع البيانات هنا. ويستخدم التطبيق الإنترنت فقط لفحص التحديثات — ملف إصدار صغير، دون أن تغادر أي بيانات جهازك.';

  @override
  String get onboardingPage1Title => 'يعمل دون اتصال أولًا';

  @override
  String get onboardingPage2Text =>
      'محاضر تسليم مع سلسلة بصمات وتوقيعات، وصناديق مع ملصقات QR وماسح، وقائمة مهام مع مواعيد نهائية — بالإضافة إلى الخزنة للمستندات والاشتراكات وبطاقة الطوارئ.';

  @override
  String get onboardingPage2Title => 'التسليم والانتقال والخزنة';

  @override
  String get onboardingPage3Text =>
      'لأنه لا يوجد شيء في سحابة، تؤمّن بياناتك بنفسك: كملف .utvault مشفر بكلمة مرورك. فقدان كلمة المرور = فقدان النسخة الاحتياطية. أنشئ نسخة احتياطية بانتظام تحت «المزيد ← النسخ الاحتياطي».';

  @override
  String get onboardingPage3Title => 'النسخ الاحتياطي مهمتك';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingWelcome => 'مرحبًا';

  @override
  String get pdfApply => 'اعتماد';

  @override
  String get pdfBackgroundLabel => 'الخلفية:';

  @override
  String get pdfBold => 'عريض';

  @override
  String get pdfColorBlack => 'أسود';

  @override
  String get pdfColorBlue => 'أزرق';

  @override
  String get pdfColorChoose => 'اختيار اللون';

  @override
  String get pdfColorFieldLabel => 'اللون';

  @override
  String get pdfColorGreen => 'أخضر';

  @override
  String get pdfColorGrey => 'رمادي';

  @override
  String get pdfColorLabel => 'اللون:';

  @override
  String get pdfColorPicker => 'منتقي الألوان';

  @override
  String get pdfColorRed => 'أحمر';

  @override
  String get pdfColorSampled => 'تم اعتماد اللون من الصفحة.';

  @override
  String get pdfColorWhite => 'أبيض';

  @override
  String get pdfColorYellow => 'أصفر';

  @override
  String get pdfContinueToPlacement => 'متابعة إلى الموضعة';

  @override
  String get pdfCoverApplied =>
      'تمت تغطية المنطقة (ملف عمل جديد). يمكن الآن وضع نص أو صورة في هذا الموضع أو تصدير النتيجة.';

  @override
  String get pdfCoverArea => 'تغطية المنطقة';

  @override
  String get pdfCoverFailed => 'فشلت التغطية';

  @override
  String get pdfCoverImageHere => 'وضع صورة هنا';

  @override
  String get pdfCoverInfoBody =>
      'سيتم طلاء المستطيل بلون. يبقى المحتوى تحته موجودًا في الملف وقابلًا للنسخ — للإزالة النهائية يرجى استخدام «التعتيم الحقيقي».';

  @override
  String get pdfCoverInfoTitle => 'التغطية البصرية فقط';

  @override
  String get pdfCoverPhotoHint =>
      'ملاحظة: فوق الصور أو الأنماط قد تكون التغطية مرئية. لمثل هذه المواضع «التعتيم» هو الخيار الأنظف.';

  @override
  String get pdfCoverPlaceTextTitle => 'وضع نص في هذا الموضع';

  @override
  String get pdfCoverTextHere => 'وضع نص هنا';

  @override
  String get pdfDragAreaHint => 'اسحب المنطقة بالإصبع أو الفأرة:';

  @override
  String get pdfDuplicate => 'تكرار';

  @override
  String get pdfEditAddTextBlock => 'إضافة كتلة نص';

  @override
  String get pdfEditAllHidden => 'جميع العناصر مخفية.';

  @override
  String get pdfEditApplyElements => 'كتابة العناصر على الصفحة';

  @override
  String get pdfEditApplyFailed => 'فشل التطبيق';

  @override
  String get pdfEditElementsHeading => 'العناصر (ترتيب الرسم):';

  @override
  String get pdfEditElementsMode => 'العناصر';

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
      many: '$countString عنصرًا',
      few: '$countString عناصر',
      two: 'عنصرين',
      one: 'عنصر واحد',
    );
    return 'تمت كتابة $_temp0 على الصفحة $pageString (ملف جديد).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'يُعاد تشكيل الخط بشكل مشابه قدر الإمكان. الخط الأصلي موجود في الملف جزئيًا فقط ولا يمكن إعادة استخدامه بدقة.';

  @override
  String get pdfEditInfoBody =>
      '«تعديل السطر»: اضغط على سطر نص واستبدله بصريًا — يبقى النص الأصلي موجودًا في الملف ويمكن العثور عليه ونسخه؛ الإزالة النهائية ممكنة فقط عبر «التعتيم». «العناصر»: وضع نصوص وصور وتوقيعات جديدة على الصفحة. يُدرج التوقيع كصورة — وليس توقيعًا رقميًا (تشفيريًا).';

  @override
  String get pdfEditInfoTitle => 'طريقتان على صفحة واحدة';

  @override
  String get pdfEditLineMode => 'تعديل السطر';

  @override
  String get pdfEditLineReplaced =>
      'تم استبدال السطر (ملف جديد). يبقى النص الأصلي موجودًا في الملف وقابلًا للنسخ.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم التعرف على $countString سطر نص — اضغط على سطر.',
      many: 'تم التعرف على $countString سطرًا نصيًا — اضغط على سطر.',
      few: 'تم التعرف على $countString أسطر نص — اضغط على سطر.',
      two: 'تم التعرف على سطري نص — اضغط على سطر.',
      one: 'تم التعرف على سطر نص واحد — اضغط على سطر.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'لا يُلتف النص البديل الأطول تلقائيًا كما في Word. تحقق بعد الاستبدال مما إذا كان كل شيء يتسع على الصفحة.';

  @override
  String get pdfEditNewLineText => 'نص السطر الجديد';

  @override
  String get pdfEditNoLineHere => 'لا يوجد سطر نص في هذا الموضع.';

  @override
  String get pdfEditNoTextLayer =>
      'هذه الصفحة ليس فيها طبقة نص (مسح ضوئي) — تعديل الأسطر غير ممكن، لكن العناصر ممكنة.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'الأصل: $fontName ← يُرسم من جديد كـ $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'تعذر تحميل الصفحة';

  @override
  String get pdfEditReplaceAction => 'استبدال';

  @override
  String get pdfEditReplaceLineTitle => 'استبدال السطر (بصريًا)';

  @override
  String get pdfEditShowLines => 'إظهار الأسطر المتعرف عليها';

  @override
  String get pdfEditTitle => 'تعديل الصفحة';

  @override
  String get pdfEditToggleVisibility => 'إظهار/إخفاء';

  @override
  String get pdfEditUnknownFont => 'خط غير معروف';

  @override
  String get pdfEnterText => 'يرجى إدخال نص.';

  @override
  String get pdfExportCancelled => 'أُلغي التصدير.';

  @override
  String get pdfExportCancelledShort => 'تم الإلغاء.';

  @override
  String get pdfExportCurrent => 'تصدير الحالة الحالية';

  @override
  String get pdfExportCurrentSaved => 'تم حفظ الحالة الحالية.';

  @override
  String get pdfExportCurrentShared => 'تمت مشاركة الحالة الحالية.';

  @override
  String get pdfExportFileSaved => 'تم حفظ الملف.';

  @override
  String get pdfExportFileShared => 'تمت مشاركة الملف.';

  @override
  String get pdfExportNewPdfSaved => 'تم حفظ PDF الجديد.';

  @override
  String get pdfExportNewPdfShared => 'تمت مشاركة PDF الجديد.';

  @override
  String get pdfExportPdfSaved => 'تم حفظ PDF.';

  @override
  String get pdfExportPdfShared => 'تمت مشاركة PDF.';

  @override
  String get pdfExportRedactedSaved => 'تم حفظ PDF المعتّم.';

  @override
  String get pdfExportRedactedShared => 'تمت مشاركة PDF المعتّم.';

  @override
  String get pdfExportResult => 'تصدير النتيجة';

  @override
  String get pdfExportResultInAppFolder =>
      'النتيجة في مجلد التطبيق (أُلغي التصدير).';

  @override
  String get pdfExportStampedSaved => 'تم حفظ PDF المختوم.';

  @override
  String get pdfExportStampedShared => 'تمت مشاركة PDF المختوم.';

  @override
  String get pdfEyedropper => 'القطّارة';

  @override
  String get pdfImage => 'صورة';

  @override
  String get pdfItalic => 'مائل';

  @override
  String get pdfLine => 'خط';

  @override
  String get pdfLoadFailed => 'تعذرت قراءة PDF';

  @override
  String get pdfLock => 'قفل';

  @override
  String get pdfMoveDown => 'إلى الأسفل';

  @override
  String get pdfMoveUp => 'إلى الأعلى';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · الصفحة $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'التعليقات';

  @override
  String get pdfObjectsEmptyBody =>
      'لا يحتوي PDF هذا على تعليقات ولا حقول نماذج.';

  @override
  String get pdfObjectsEmptyTitle => 'لا توجد كائنات';

  @override
  String get pdfObjectsFormFields => 'حقول النماذج';

  @override
  String get pdfObjectsInfoBody =>
      'الكائنات المحذوفة تزول فعلًا في النتيجة (ليس طلاءً فوقها). لا تظهر حقول النماذج إضافيًا كتعليقات — يُحذف تعليق الأداة الخاص بها مع الحقل.';

  @override
  String get pdfObjectsInfoTitle => 'التعليقات وحقول النماذج';

  @override
  String get pdfObjectsLoadFailed => 'تعذر قراءة الكائنات';

  @override
  String get pdfObjectsRemoveConfirm => 'إزالة';

  @override
  String get pdfObjectsRemoveFailed => 'فشلت الإزالة';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ستتم إزالة $countString كائن من نسخة عمل جديدة. يبقى الأصل دون تغيير.',
      many:
          'ستتم إزالة $countString كائنًا من نسخة عمل جديدة. يبقى الأصل دون تغيير.',
      few:
          'ستتم إزالة $countString كائنات من نسخة عمل جديدة. يبقى الأصل دون تغيير.',
      two: 'ستتم إزالة كائنين من نسخة عمل جديدة. يبقى الأصل دون تغيير.',
      one: 'ستتم إزالة كائن واحد من نسخة عمل جديدة. يبقى الأصل دون تغيير.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'إزالة الاختيار ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'إزالة الكائنات؟';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تمت إزالة $countString كائن (ملف عمل جديد). صدّر النتيجة عندما يكون كل شيء مناسبًا.',
      many:
          'تمت إزالة $countString كائنًا (ملف عمل جديد). صدّر النتيجة عندما يكون كل شيء مناسبًا.',
      few:
          'تمت إزالة $countString كائنات (ملف عمل جديد). صدّر النتيجة عندما يكون كل شيء مناسبًا.',
      two:
          'تمت إزالة كائنين (ملف عمل جديد). صدّر النتيجة عندما يكون كل شيء مناسبًا.',
      one:
          'تمت إزالة كائن واحد (ملف عمل جديد). صدّر النتيجة عندما يكون كل شيء مناسبًا.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'إزالة الكائنات';

  @override
  String get pdfObjectsUnnamed => '(بدون اسم)';

  @override
  String get pdfPageColon => 'الصفحة:';

  @override
  String get pdfPageLoadFailed => 'تعذر عرض الصفحة';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'الصفحة $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'اعتماد الترتيب';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ستتم إزالة $countString صفحة من نسخة العمل (يبقى الأصل دون تغيير).',
      many:
          'ستتم إزالة $countString صفحةً من نسخة العمل (يبقى الأصل دون تغيير).',
      few:
          'ستتم إزالة $countString صفحات من نسخة العمل (يبقى الأصل دون تغيير).',
      two: 'ستتم إزالة صفحتين من نسخة العمل (يبقى الأصل دون تغيير).',
      one: 'ستتم إزالة صفحة واحدة من نسخة العمل (يبقى الأصل دون تغيير).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'حذف الاختيار';

  @override
  String get pdfPagesDeleteTitle => 'حذف الصفحات؟';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $countString صفحة.',
      many: 'تم حذف $countString صفحةً.',
      few: 'تم حذف $countString صفحات.',
      two: 'تم حذف صفحتين.',
      one: 'تم حذف صفحة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'حذف الصفحات وفرزها وتدويرها وتقسيمها يعمل بنيويًا — يبقى نص الصفحات نصًا. تغيير نص موجود غير ممكن. يبقى الأصل دون تغيير؛ صدّر النتيجة في النهاية.';

  @override
  String get pdfPagesInfoTitle => 'يبقى النص محفوظًا';

  @override
  String get pdfPagesOrderApplied => 'تم اعتماد الترتيب الجديد.';

  @override
  String get pdfPagesRotateFirst => 'تدوير (الاختيار الأول)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'تم تدوير الصفحة $pageString بمقدار 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $countString صفحة.',
      many: 'تم اختيار $countString صفحةً.',
      few: 'تم اختيار $countString صفحات.',
      two: 'تم اختيار صفحتين.',
      one: 'تم اختيار صفحة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'تقسيم عند الاختيار';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'تم حفظ النطاق الصفحات $startString–$endString كملف خاص.';
  }

  @override
  String get pdfPagesSplitShared => 'تمت مشاركة النطاق.';

  @override
  String get pdfPagesTapToSelect => 'اضغط على الصفحات للاختيار.';

  @override
  String get pdfPagesTitle => 'إدارة الصفحات';

  @override
  String get pdfPick => 'اختيار PDF';

  @override
  String pdfPickOther(String name) {
    return 'اختيار PDF آخر ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'وضع صورة';

  @override
  String get pdfPlaceTextTitle => 'وضع نص';

  @override
  String get pdfPlacementApply => 'الموضعة والتصدير كـ PDF جديد';

  @override
  String get pdfPlacementFailed => 'فشلت الموضعة';

  @override
  String get pdfPlacementHint =>
      'اسحب العنصر بالإصبع وقم بتحجيمه من مقبض الزاوية أسفل اليمين. يبقى الأصل دون تغيير — النتيجة ملف جديد.';

  @override
  String get pdfPlacementUnknownElement => 'عنصر غير معروف.';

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

    return 'الموضع: $xString × $yString pt · العرض: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle => 'تغطية مستطيل بلون، ثم وضع نص/صورة';

  @override
  String get pdfProCreatePdf => 'إنشاء PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'تكوين صفحات فارغة (نص، صورة، أشكال) وحفظها في الخزنة';

  @override
  String get pdfProCurrentDate => 'التاريخ الحالي';

  @override
  String get pdfProEnterStampText => 'يرجى إدخال نص ختم أولًا.';

  @override
  String get pdfProFavorites => 'المفضلة';

  @override
  String get pdfProFavoritesLoadFailed => 'تعذر تحميل مفضلات الأختام';

  @override
  String get pdfProInfoBody =>
      'يعمل PDF Pro بنيويًا: يبقى النص الموجود محفوظًا وقابلًا للنسخ. حد صادق: لا يمكن استبدال النص الموجود إلا بصريًا (التغطية وإعادة الكتابة) — يبقى النص الأصلي عندها موجودًا في الملف؛ الإزالة النهائية ممكنة فقط عبر التعتيم النقطي. يبقى الأصل دائمًا دون تغيير.';

  @override
  String get pdfProInfoTitle => 'تعديل حقيقي مع طبقة نص';

  @override
  String get pdfProManagePagesSubtitle =>
      'الحذف وإعادة الفرز والتدوير والتقسيم — مع معاينة';

  @override
  String get pdfProManageSignatures => 'إدارة التوقيعات المحفوظة';

  @override
  String get pdfProManageSignaturesSubtitle => 'الإنشاء والعرض والحذف';

  @override
  String get pdfProObjectsSubtitle => 'عرض التعليقات وحقول النماذج وحذفها';

  @override
  String get pdfProPageEditor => 'تعديل الصفحة (المحرر)';

  @override
  String get pdfProPageEditorSubtitle =>
      'اضغط على سطر واستبدله — أو ضع نصوصًا وصورًا وتوقيعات على الصفحة';

  @override
  String get pdfProPageNumbers => 'أرقام الصفحات («الصفحة X من Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString صفحة',
      many: '$countString صفحةً',
      few: '$countString صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
    );
    return 'اختيار PDF آخر ($name، $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'صورة أو صورة من ملف';

  @override
  String get pdfProPlaceSignature => 'وضع توقيع محفوظ';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'إدراج توقيع قابل لإعادة الاستخدام';

  @override
  String get pdfProPlaceStamp => 'وضع ختم';

  @override
  String get pdfProPlaceStampSubtitle => 'نص في إطار، أحمر أو رمادي';

  @override
  String get pdfProPlaceTextSubtitle => 'نص حر مع الحجم واللون';

  @override
  String get pdfProReplaceTextSubtitle =>
      'البحث عن نص وتغطيته وإعادة كتابته — يبقى النص الأصلي موجودًا في الملف';

  @override
  String get pdfProSaveFavorite => 'حفظ كمفضل';

  @override
  String get pdfProStampAction => 'الختم';

  @override
  String get pdfProStampAllTitle => 'الختم على جميع الصفحات';

  @override
  String get pdfProStampPages => 'ختم أرقام الصفحات / التاريخ';

  @override
  String get pdfProStampPagesSubtitle => 'على جميع الصفحات، في الأسفل بالمنتصف';

  @override
  String get pdfRectangle => 'مستطيل';

  @override
  String get pdfReplaceAnyway => 'الاستبدال رغم ذلك';

  @override
  String get pdfReplaceApplyExport => 'الاستبدال والتصدير كـ PDF جديد';

  @override
  String get pdfReplaceBgSampled => 'تم اعتماد لون الخلفية من الصفحة.';

  @override
  String get pdfReplaceCaseSensitive => 'مراعاة حالة الأحرف';

  @override
  String get pdfReplaceEnterQuery => 'يرجى إدخال نص بحث.';

  @override
  String get pdfReplaceEnterReplacement => 'يرجى إدخال نص بديل.';

  @override
  String get pdfReplaceFailed => 'فشل الاستبدال';

  @override
  String get pdfReplaceFontNote =>
      'يُعاد تشكيل الخط بشكل مشابه قدر الإمكان. الخط الأصلي موجود في الملف جزئيًا فقط ولا يمكن إعادة استخدامه بدقة. لا يُلتف النص البديل الأطول تلقائيًا كما في Word — تحقق بعد الاستبدال مما إذا كان كل شيء يتسع على الصفحة.';

  @override
  String get pdfReplaceFontSizePositive => 'يجب أن يكون حجم الخط أكبر من 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تم العثور على $countString نتيجة. اضغط على نتيجة معلّمة لاستبدالها.',
      many:
          'تم العثور على $countString نتيجةً. اضغط على نتيجة معلّمة لاستبدالها.',
      few:
          'تم العثور على $countString نتائج. اضغط على نتيجة معلّمة لاستبدالها.',
      two: 'تم العثور على نتيجتين. اضغط على نتيجة معلّمة لاستبدالها.',
      one: 'تم العثور على نتيجة واحدة. اضغط على نتيجة معلّمة لاستبدالها.',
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
      other: '$countString نتيجة في هذه الصفحة',
      many: '$countString نتيجةً في هذه الصفحة',
      few: '$countString نتائج في هذه الصفحة',
      two: 'نتيجتان في هذه الصفحة',
      one: 'نتيجة واحدة في هذه الصفحة',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'سيُكتب النص الجديد فوق الموضع المغطى. يبقى النص الأصلي موجودًا في الملف ويمكن العثور عليه ونسخه. لإزالة النص نهائيًا استخدم «التعتيم».';

  @override
  String get pdfReplaceInfoTitle => 'الاستبدال البصري';

  @override
  String pdfReplaceNoHit(String query) {
    return 'لا توجد نتيجة عن «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'لا توجد نتيجة عن «$query». ملاحظة: الصفحات $pages ليس فيها طبقة نص (مسح ضوئي) — لا يمكن البحث هناك.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' الصفحات $pages ليس فيها طبقة نص (مسح ضوئي) ولم يتم البحث فيها.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nسيبقى الاستبدال بذلك ملحوظًا في المستند. الاستبدال رغم ذلك؟';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'قد يكون الاستبدال ملحوظًا';

  @override
  String get pdfReplaceReplacementLabel => 'النص البديل';

  @override
  String get pdfReplaceSearchLabel => 'نص البحث';

  @override
  String get pdfReplaceSelectHitFirst => 'يرجى اختيار نتيجة أولًا.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'المختار: «$text» (الصفحة $pageString';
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
  String get pdfReplaceTitle => 'استبدال النص (بصريًا)';

  @override
  String get pdfSaveSafTooltip => 'حفظ PDF ‏(SAF)';

  @override
  String get pdfSaved => 'تم حفظ PDF.';

  @override
  String get pdfSearchButton => 'بحث';

  @override
  String get pdfSearchFailed => 'فشل البحث';

  @override
  String pdfSelectedElement(String label) {
    return 'المختار: $label';
  }

  @override
  String get pdfShareTooltip => 'مشاركة PDF';

  @override
  String get pdfShared => 'تمت مشاركة PDF.';

  @override
  String get pdfSignature => 'التوقيع';

  @override
  String get pdfSizePtLabel => 'الحجم (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'الحجم: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'اضغط على الصفحة …';

  @override
  String get pdfText => 'النص';

  @override
  String get pdfTextColorLabel => 'لون النص:';

  @override
  String get pdfToolsCompress => 'ضغط PDF';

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

    return 'النتيجة ($resultBytesString بايت) ليست أصغر من الأصل ($originalBytesString بايت). لم يتم تصدير شيء — يبقى الأصل هو الملف الأفضل.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'إعادة ترميز الصفحات كصور — بصدق مع مقارنة الأحجام';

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

    return 'تم الضغط: $originalBytesString ← $resultBytesString بايت.';
  }

  @override
  String get pdfToolsEmbedSignature => 'تضمين التوقيع';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'وضع توقيع محفوظ أو جديد بحرية على الصفحة (ليس توقيعًا مؤهلًا)';

  @override
  String get pdfToolsHowBody =>
      'تُعالج الصفحات على الجهاز كصور. النتيجة هي PDF جديد بدون طبقة نص (الصفحات غير قابلة للبحث) وبدون بيانات وصفية للأصل. يبقى الأصل دائمًا دون تغيير.';

  @override
  String get pdfToolsHowTitle => 'هكذا تعمل الأدوات';

  @override
  String get pdfToolsMerge => 'دمج ملفات PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'دمج عدة ملفات PDF بالترتيب المختار في PDF واحد';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تم الدمج: $countString من ملفات PDF ← تم إنشاء ملف جديد.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'وضع النص والأختام والصور، وإدارة الصفحات — تبقى طبقة النص محفوظة';

  @override
  String get pdfToolsProcessing =>
      'جارٍ المعالجة — ملفات PDF الكبيرة تحتاج إلى لحظة.';

  @override
  String get pdfToolsRedact => 'التعتيم الحقيقي (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'تُزال المناطق كبكسلات — وليس مجرد طلاء فوقها';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'ارسم التوقيعات مرة واحدة واستخدمها أي عدد من المرات';

  @override
  String get pdfToolsSelectAtLeastTwo => 'يرجى اختيار ملفي PDF على الأقل.';

  @override
  String get pdfToolsTitle => 'أدوات PDF';

  @override
  String get pdfUnlock => 'إلغاء القفل';

  @override
  String get redactApply => 'تطبيق';

  @override
  String get redactApplyExport => 'التعتيم والتصدير كـ PDF جديد';

  @override
  String get redactConfirmLabel => 'التعتيم';

  @override
  String get redactConfirmMessage =>
      'ستُعتّم المناطق المعلّمة على نسخة نقطية من الصفحة بشكل دائم كبكسلات. النتيجة هي PDF جديد بدون طبقة نص؛ ويبقى الأصل دون تغيير. تحقق من النتيجة قبل تمريرها.';

  @override
  String get redactConfirmTitle => 'التعتيم فعلًا؟';

  @override
  String get redactDeleteProfileTooltip => 'حذف الملف التعريفي';

  @override
  String get redactDragHint => 'اسحب المناطق بالإصبع أو الفأرة:';

  @override
  String get redactFailed => 'فشل التعتيم';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString منطقة',
      many: '$countString منطقةً',
      few: '$countString مناطق',
      two: 'منطقتان',
      one: 'منطقة واحدة',
    );
    return 'ستُستبدل المناطق الحالية في هذه الصفحة بمناطق الملف التعريفي وعددها $_temp0. الملفات التعريفية مستقلة عن الصفحة (إحداثيات نسبية): في صفحات بتنسيق آخر تكون المناطق في نفس الموضع النسبي، لكنها قد تغطي محتويات أخرى — تحقق من العلامات قبل التعتيم.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'تطبيق الملف التعريفي «$name»؟';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'الملف التعريفي «$name» تالف';
  }

  @override
  String get redactProfileDeleteFailed => 'تعذر حذف الملف التعريفي';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'حذف الملف التعريفي «$name» فعلًا؟';
  }

  @override
  String get redactProfileDeleteTitle => 'حذف الملف التعريفي؟';

  @override
  String redactProfileEmpty(String name) {
    return 'الملف التعريفي «$name» ليس فيه مناطق.';
  }

  @override
  String get redactProfileNameLabel => 'اسم الملف التعريفي (مثال: نسخة هوية)';

  @override
  String get redactProfileSaveFailed => 'تعذر حفظ الملف التعريفي';

  @override
  String get redactProfileSaveTitle => 'حفظ الملف التعريفي';

  @override
  String redactProfileSaved(String name) {
    return 'تم حفظ الملف التعريفي «$name».';
  }

  @override
  String get redactProfilesLoadFailed => 'تعذر تحميل الملفات التعريفية';

  @override
  String get redactProfilesNote =>
      'الملفات التعريفية مستقلة عن الصفحة (إحداثيات نسبية). التطبيق يستبدل مناطق الصفحة المختارة حاليًا — دائمًا بعد التأكيد فقط.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString منطقة',
      many: '$countString منطقةً',
      few: '$countString مناطق',
      two: 'منطقتان',
      one: 'منطقة واحدة',
      zero: 'لا مناطق',
    );
    return '$_temp0';
  }

  @override
  String redactRegionCoords(String h, String w, String x, String y) {
    return 'x ‏$x %، y ‏$y %، $w % × $h %';
  }

  @override
  String redactRegionDefault(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'المنطقة $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'تسمية المنطقة $indexString';
  }

  @override
  String get redactRemoveRegion => 'إزالة المنطقة';

  @override
  String get redactSaveRegionsAsProfile => 'حفظ المناطق كملف تعريفي';

  @override
  String get redactSavedProfiles => 'الملفات التعريفية المحفوظة';

  @override
  String get redactTitle => 'التعتيم الحقيقي';

  @override
  String get redactVerifyButton => 'فحص التعتيم (فحص التحقق)';

  @override
  String get redactVerifyCoveredTitle => 'المصطلحات المغطاة في الأصل:';

  @override
  String get redactVerifyFailed => 'فشل فحص التحقق';

  @override
  String get redactVerifyImportant =>
      'مهم: يفحص التحقق طبقة النص. ما قد يبقى مقروءًا على الصورة نفسها لا يمكنه رؤيته — قارن قائمة المصطلحات أعلاه مع صورة النتيجة قبل تمريرها.';

  @override
  String get redactVerifyNoText =>
      'لم يكن تحت المناطق المعتّمة نص مقروء (مثال: مسح ضوئي بدون طبقة نص) — لم يستطع فحص النص فحص أي مصطلحات. تحقق من صورة النتيجة بنفسك.';

  @override
  String redactVerifyPartial(String terms) {
    return 'مغطى جزئيًا فقط — يرجى التحقق في صورة النتيجة: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'جميع المصطلحات المغطاة لم تعد قابلة للعثور عليها في النتيجة.';

  @override
  String get redactVerifyRasterNote =>
      'النتيجة هي صورة نقطية بدون طبقة نص — المصطلحات غير قابلة للبحث أو النسخ هناك.';

  @override
  String get redactVerifyTitle => 'فحص التحقق من التعتيم';

  @override
  String redactVerifyWarning(String terms) {
    return 'تحذير: ما زالت هذه المصطلحات موجودة في النتيجة: $terms';
  }

  @override
  String get redactWhyBody =>
      'الطلاء البسيط يترك النص في PDF — يبقى قابلًا للنسخ. هنا تُعرض الصفحة كصورة وتُستبدل المناطق كبكسلات. الثمن: النتيجة هي PDF صورة بدون طبقة نص وغير قابلة للبحث. يبقى الأصل دائمًا دون تغيير.';

  @override
  String get redactWhyTitle => 'لماذا التعتيم النقطي؟';

  @override
  String get reminderAddButton => 'إضافة تذكير';

  @override
  String get reminderAnchorContractEnd => 'نهاية العقد';

  @override
  String get reminderAnchorFieldLabel => 'نقطة الارتكاز';

  @override
  String get reminderAnchorNoticeDay => 'يوم إنهاء العقد';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset قبل $anchor ← تاريخ الارتكاز مفقود';
  }

  @override
  String reminderChipText(String date, String offset) {
    return 'قبل ذلك بـ$offset ← تذكير في $date';
  }

  @override
  String get reminderValueFieldLabel => 'القيمة';

  @override
  String get reminderWholeNumberError => 'يرجى إدخال عدد صحيح ابتداءً من 1.';

  @override
  String get roomsAdd => 'غرفة';

  @override
  String get roomsAddDefect => 'إضافة عيب';

  @override
  String get roomsAddTitle => 'إضافة غرفة';

  @override
  String get roomsConditionDefect => 'عيوب';

  @override
  String get roomsConditionHeader => 'الحالة';

  @override
  String roomsConditionLine(String condition) {
    return 'الحالة: $condition';
  }

  @override
  String get roomsConditionOk => 'سليمة';

  @override
  String get roomsConditionOpen => 'مفتوحة';

  @override
  String get roomsConditionUninspected => 'غير مفحوصة';

  @override
  String get roomsDefectCostHelper =>
      'لحساب مبلغ التأمين عند المغادرة؛ فارغ = غير محدد القيمة.';

  @override
  String get roomsDefectCostInvalid => 'مبلغ غير صالح (مثال: 120,50)';

  @override
  String get roomsDefectCostLabel => 'تكاليف الإصلاح (اختياري)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'سيتم حذف العيب «$title» مع جميع صوره.';
  }

  @override
  String get roomsDefectDeleteTitle => 'حذف العيب؟';

  @override
  String get roomsDefectDeleteTooltip => 'حذف العيب';

  @override
  String get roomsDefectDescLabel => 'الوصف';

  @override
  String get roomsDefectEditTitle => 'تعديل العيب';

  @override
  String get roomsDefectTitleLabel => 'التسمية *';

  @override
  String get roomsDefectsHeader => 'العيوب';

  @override
  String get roomsDeleteRoom => 'حذف الغرفة';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'سيتم حذف الغرفة «$name» مع جميع عيوبها وصورها.';
  }

  @override
  String get roomsDeleteRoomTitle => 'حذف الغرفة؟';

  @override
  String get roomsEmpty => 'لا توجد غرف.';

  @override
  String get roomsNameLabel => 'اسم الغرفة';

  @override
  String get roomsNoDefects => 'لا توجد عيوب في هذه الغرفة.';

  @override
  String get roomsNotFound => 'لم يتم العثور على الغرفة.';

  @override
  String get roomsPhotoImportFailed => 'تعذر استيراد الصورة';

  @override
  String get roomsPhotosLoadFailed => 'تعذر تحميل الصور';

  @override
  String roomsRepairCostLine(String amount) {
    return 'تكاليف الإصلاح: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'تكاليف الإصلاح: غير محددة القيمة';

  @override
  String get roomsRoom => 'غرفة';

  @override
  String get roomsTitle => 'الغرف والعيوب';

  @override
  String get save => 'حفظ';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'لم يتم العثور على هذا الصندوق (الصندوق $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'رمز QR غريب (لن يتم تنفيذه):\n$code';
  }

  @override
  String get scanHint =>
      'ضع ملصق صندوق داخل الإطار — سيفتح الصندوق مباشرة. يعمل بالكامل دون اتصال.';

  @override
  String get scanTitle => 'مسح رمز QR';

  @override
  String get scanTorchTooltip => 'المصباح';

  @override
  String get search => 'بحث';

  @override
  String get searchBoxGone => 'لم يعد الصندوق موجودًا.';

  @override
  String get searchBoxItems => 'محتويات الصناديق';

  @override
  String get searchBoxes => 'الصناديق';

  @override
  String get searchChecklist => 'قائمة المهام';

  @override
  String get searchDocuments => 'المستندات';

  @override
  String get searchEmptyPrompt => 'أدخل مصطلح بحث للبحث في جميع الوحدات.';

  @override
  String get searchEntryGone => 'لم يعد الإدخال موجودًا.';

  @override
  String get searchFieldLabel => 'بحث';

  @override
  String get searchHandovers => 'عمليات التسليم';

  @override
  String get searchHintExample =>
      'مثال: آلة المطبخ، عقد الإيجار، تغيير العنوان …';

  @override
  String get searchLedger => 'الحركات المالية';

  @override
  String get searchLocalNote =>
      'يعمل البحث بالكامل على هذا الجهاز (فهرس FTS5). لا تُرسل أي بيانات.';

  @override
  String get searchNoDetailPage => 'لا توجد صفحة تفاصيل لهذه النتيجة.';

  @override
  String searchNoResults(String query) {
    return 'لا توجد نتائج عن «$query».';
  }

  @override
  String get searchOther => 'أخرى';

  @override
  String get searchSubscriptions => 'الاشتراكات والعقود';

  @override
  String get searchTaskGone => 'لم تعد المهمة موجودة.';

  @override
  String get searchTemplateDrafts => 'مسودات القوالب';

  @override
  String get seedItemBroadcastFee => 'تغيير عنوان رسوم البث';

  @override
  String get seedItemCarInsurance =>
      'تغيير عنوان السيارة (إن وجدت)، وتعديل عنوان التأمينات';

  @override
  String get seedItemDefrostFridge =>
      'إذابة الثلج في الثلاجة واستهلاك الأطعمة المجمدة';

  @override
  String get seedItemDepositReturn =>
      'متابعة استرداد مبلغ التأمين للسكن القديم';

  @override
  String get seedItemDepositReturnDesc =>
      'توثيق ذلك في سجل مبلغ التأمين ضمن التسليم.';

  @override
  String get seedItemHandoverProtocol =>
      'محضر التسليم للسكن القديم والجديد مع الصور والتوقيع';

  @override
  String get seedItemInternet => 'نقل خدمة الإنترنت/الهاتف أو التعاقد من جديد';

  @override
  String get seedItemKeyHandoverDates =>
      'الاتفاق على مواعيد تسليم المفاتيح للقديم والجديد';

  @override
  String get seedItemLeaseSigned =>
      'تم توقيع عقد إيجار السكن الجديد وتسوية مبلغ التأمين';

  @override
  String get seedItemMailForwarding =>
      'إعداد طلب إعادة توجيه البريد لدى البريد';

  @override
  String get seedItemMeterPhotos => 'تصوير قراءات العدادات في السكن القديم';

  @override
  String get seedItemMeterPhotosDesc =>
      'يُفضّل تسجيلها مباشرة في وحدة التسليم.';

  @override
  String get seedItemMovers => 'حجز شركة انتقال/وسيلة نقل أو تنظيم مساعدين';

  @override
  String get seedItemMovingDay =>
      'يوم الانتقال: عدّ الصناديق ومسح QR عند التحميل والتفريغ';

  @override
  String get seedItemNamePlates =>
      'لوحات الاسم على الجرس/صندوق البريد، وفحص السكن بحثًا عن العيوب';

  @override
  String get seedItemNotifyAddress =>
      'إبلاغ جهة العمل والتأمين الصحي والبنك بالعنوان الجديد';

  @override
  String get seedItemPackingSupplies =>
      'شراء الصناديق ومواد التغليف والملصقات؛ والتخلص من الزائد';

  @override
  String get seedItemRegistration => 'تغيير العنوان لدى مكتب المواطنين';

  @override
  String get seedItemRegistrationDesc =>
      'المهلة المعتادة: 14 يومًا بعد الانتقال إلى السكن — يرجى التحقق محليًا.';

  @override
  String get seedItemStandingOrders =>
      'فحص الأوامر الدائمة والاشتراكات من حيث العنوان الجديد والتكاليف';

  @override
  String get seedItemTerminateOld => 'إنهاء عقد السكن القديم في الموعد المحدد';

  @override
  String get seedItemTerminateOldDesc =>
      'تحقق من المهلة في عقد الإيجار الخاص بك.';

  @override
  String get seedItemUnpackInventory =>
      'هل فُرّغت جميع الصناديق؟ تصدير الجرد لتأمين محتويات المنزل';

  @override
  String get seedItemUtilities =>
      'الكهرباء/الغاز: إلغاء القديم والتسجيل للجديد';

  @override
  String get seedItemUtilitiesDesc =>
      'تدوين قراءات العدادات في يوم التسليم (وحدة التسليم).';

  @override
  String get seedKeyTypeBasement => 'القبو';

  @override
  String get seedKeyTypeFlat => 'السكن';

  @override
  String get seedKeyTypeFrontDoor => 'باب المبنى';

  @override
  String get seedKeyTypeGarage => 'المرآب';

  @override
  String get seedKeyTypeMailbox => 'صندوق البريد';

  @override
  String get seedKeyTypeOther => 'أخرى';

  @override
  String get seedRoomBalcony => 'الشرفة/المصطبة';

  @override
  String get seedRoomBasement => 'القبو';

  @override
  String get seedRoomBathroom => 'الحمام';

  @override
  String get seedRoomBedroom => 'غرفة النوم';

  @override
  String get seedRoomGarage => 'المرآب/موقف السيارة';

  @override
  String get seedRoomHallway => 'الممر';

  @override
  String get seedRoomKidsRoom => 'غرفة الأطفال';

  @override
  String get seedRoomKitchen => 'المطبخ';

  @override
  String get seedRoomLivingRoom => 'غرفة المعيشة';

  @override
  String get seedRoomOffice => 'المكتب';

  @override
  String get seedRoomStorage => 'غرفة التخزين';

  @override
  String get seedRoomWc => 'المرحاض';

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsBackupReminderSubtitle =>
      'تنبيه عندما لم تُنشأ نسخة احتياطية أبدًا أو منذ أكثر من 30 يومًا.';

  @override
  String get settingsBackupReminderTitle =>
      'تذكير بالنسخة الاحتياطية على الشاشة الرئيسية';

  @override
  String get settingsBrowserOpenFailed =>
      'تعذر فتح المتصفح — يرجى فتح العنوان أعلاه يدويًا.';

  @override
  String get settingsCheckUpdates => 'البحث عن تحديثات';

  @override
  String get settingsCopyDiagnostics => 'نسخ معلومات التشخيص';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'ينسخ إصدار التطبيق ومعلومات الجهاز إلى الحافظة. لا يُرسل أي شيء تلقائيًا.';

  @override
  String get settingsDiagnosticsCopied => 'تم نسخ معلومات التشخيص.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (البناء $buildString)\nإصدار المخطط: $schemaString\nالمنصة: Android (دون اتصال)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'يحظر فحص التحديثات بالكامل: لا يحدث أي وصول إلى الإنترنت — ولا حتى عند «البحث عن تحديثات».';

  @override
  String get settingsForceOfflineTitle => 'فرض وضع عدم الاتصال';

  @override
  String get settingsInstalledVersion => 'الإصدار المثبت';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageHint =>
      'لغة واجهة التطبيق. «لغة النظام» تعتمد لغة جهازك إن كانت مدعومة، وإلا الإنجليزية.';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsOpenReleasePage => 'فتح صفحة الإصدار';

  @override
  String get settingsReminderLeadEmpty =>
      'يرجى إدخال مهلة مسبقة صالحة واحدة على الأقل.';

  @override
  String get settingsReminderLeadHelper =>
      'مثال: «14,3» = قبل الموعد النهائي بـ 14 و3 أيام. تُستخدم منبهات غير دقيقة (ليست منبهًا دقيقًا)، وتصل التذكيرات حوالي الساعة 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'يرجى إدخال أعداد صحيحة فقط مفصولة بفواصل — لم يتم الحفظ.';

  @override
  String get settingsReminderLeadLabel =>
      'المهلة المسبقة للتذكير (أيام، مفصولة بفواصل)';

  @override
  String get settingsReminderLeadSaved => 'تم حفظ المهلة المسبقة.';

  @override
  String get settingsSectionAppearance => 'المظهر';

  @override
  String get settingsSectionDiagnostics => 'التشخيص';

  @override
  String get settingsSectionPhotos => 'الصور';

  @override
  String get settingsSectionReminders => 'التذكيرات';

  @override
  String get settingsSectionUpdates => 'التحديثات';

  @override
  String get settingsStripExifSubtitle =>
      'يزيل من بين أمور أخرى مواقع GPS من الصور المستوردة. قابل للتغيير لكل صورة في حوار الاستيراد.';

  @override
  String get settingsStripExifTitle =>
      'إزالة بيانات EXIF عند الاستيراد (افتراضي)';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeSystem => 'افتراضي النظام';

  @override
  String settingsUpdateAvailable(String version) {
    return 'الإصدار $version متاح';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'الإصدار $version متاح.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'فحص التحديثات محظور بسبب وضع عدم الاتصال المفروض.';

  @override
  String get settingsUpdateCheckFailed =>
      'الفحص غير ممكن حاليًا (لا شبكة أو الخادم غير قابل للوصول) — يعمل التطبيق دون اتصال بشكل طبيعي.';

  @override
  String get settingsUpdateInfoText =>
      'يعمل التطبيق بالكامل دون اتصال. فقط فحص التحديثات يستخدم الإنترنت: يحمّل ملف إصدار صغيرًا ويقارن الإصدار — لا تُرسل أي بيانات من جهازك. تقوم أنت بتنزيل التحديثات بنفسك عبر صفحة الإصدار؛ ولا يثبّت التطبيق أي شيء من تلقاء نفسه.';

  @override
  String get settingsUpdateUpToDate => 'أنت على أحدث إصدار.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (البناء $buildString)';
  }

  @override
  String get signAnyway => 'التوقيع رغم ذلك';

  @override
  String get signBackToCheck => 'عودة إلى الفحص';

  @override
  String get signBothRequired =>
      'يلزم كلا التوقيعين (يرجى التوقيع بشكل صحيح، وليس مجرد الضغط).';

  @override
  String get signChooseTitle => 'اختيار التوقيع';

  @override
  String get signClearSignature => 'مسح التوقيع';

  @override
  String get signConfirmMessage =>
      'بعد التوقيع سيُقفل المحضر ولا يمكن تغييره بعد. ستُجمّد سلسلة البصمات. والتصحيحات بعد ذلك ممكنة فقط كإصدار جديد.';

  @override
  String get signConfirmTitle => 'توقيع التسليم؟';

  @override
  String signCreatedOn(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'سيتم حذف التوقيع «$name» مع ملفاته. تبقى ملفات PDF المنشأة بالفعل دون تغيير.';
  }

  @override
  String get signDeleteTitle => 'حذف التوقيع؟';

  @override
  String get signDeleteTooltip => 'حذف التوقيع';

  @override
  String get signDeleted => 'تم حذف التوقيع.';

  @override
  String get signDisclaimerShort =>
      'التوقيعات هي توقيعات إلكترونية بسيطة وليست توقيعًا إلكترونيًا مؤهلًا وفق eIDAS. سلسلة البصمات تجعل التعديلات اللاحقة قابلة للاكتشاف.';

  @override
  String get signDisclaimerTime =>
      'ملاحظة: بيانات الوقت تأتي من ساعة الجهاز وليست محمية من التلاعب. التوقيعات ليست توقيعًا إلكترونيًا مؤهلًا وفق eIDAS.';

  @override
  String get signDrawNew => 'رسم جديد';

  @override
  String get signDrawNewEllipsis => 'رسم جديد …';

  @override
  String get signDrawTitle => 'رسم التوقيع';

  @override
  String get signEmptyOrTooShort => 'التوقيع فارغ أو قصير جدًا.';

  @override
  String get signEmptyText =>
      'لم يُحفظ أي توقيع بعد.\nارسم توقيعًا واستخدمه أي عدد من المرات لتضمينه في ملفات PDF.';

  @override
  String get signFileMissing => 'الملف مفقود!';

  @override
  String get signImageNote =>
      'سيُدرج التوقيع كصورة. هذا ليس توقيعًا رقميًا (تشفيريًا).';

  @override
  String get signIncompleteText =>
      'هذه النقاط ما زالت مفقودة. يمكنك الآن العودة إلى الفحص أو التوقيع بوعي رغم ذلك.';

  @override
  String get signIncompleteTitle => 'المحضر ما زال غير مكتمل';

  @override
  String get signInfoBody =>
      'ارسم مرة واحدة وضعه أي عدد من المرات على صفحات PDF. يُحفظ فقط رسم الخطوط (شفاف) — هذا ليس توقيعًا إلكترونيًا مؤهلًا وفق eIDAS.';

  @override
  String get signInfoTitle => 'لماذا التوقيعات المحفوظة؟';

  @override
  String get signIntro =>
      'يوقّع الطرفان مباشرة على الجهاز. بعد ذلك تُحسب سلسلة البصمات ويُقفل التسليم.';

  @override
  String signLandlordSignature(String name) {
    return 'توقيع المؤجّر ($name)';
  }

  @override
  String get signNameHint => 'مثال: اسمي';

  @override
  String get signNameLabel => 'اسم التوقيع';

  @override
  String get signNameRequired => 'يرجى إدخال اسم للتوقيع.';

  @override
  String get signNavSubtitleSigned => 'فحص التوقيعات وسلسلة البصمات';

  @override
  String get signNavSubtitleUnsigned =>
      'يوقّع المستأجر والمؤجّر، وتُجمّد سلسلة البصمات';

  @override
  String get signNoneYetLong =>
      'لا يوجد توقيع محفوظ بعد — أنشئ أولًا واحدًا تحت «التوقيعات المحفوظة».';

  @override
  String get signNoneYetShort => 'لا يوجد توقيع محفوظ بعد — أنشئ واحدًا أولًا.';

  @override
  String get signNowButton => 'التوقيع والقفل الآن';

  @override
  String get signPadLabel => 'التوقيع';

  @override
  String get signPlaceTitle => 'وضع التوقيع';

  @override
  String get signRenderFailed => 'تعذر عرض التوقيع.';

  @override
  String get signSaved => 'تم حفظ التوقيع.';

  @override
  String get signSavedFile => 'تم حفظ التوقيع (ملف SVG)';

  @override
  String get signSavedTitle => 'التوقيعات المحفوظة';

  @override
  String get signSignedSubtitle => 'هذا التسليم مقفل.';

  @override
  String get signSignedTitle => 'موقّع';

  @override
  String get signSigningButton => 'جارٍ التوقيع …';

  @override
  String get signSuccess => 'تم توقيع التسليم وقفله.';

  @override
  String signTenantSignature(String name) {
    return 'توقيع المستأجر ($name)';
  }

  @override
  String get signTitle => 'التوقيع';

  @override
  String get signUndoStroke => 'التراجع عن آخر خط';

  @override
  String get signViewTitle => 'عرض التوقيعات';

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
      other: '$charsString حرف',
      many: '$charsString حرفًا',
      few: '$charsString أحرف',
      two: 'حرفان',
      one: 'حرف واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString كلمة',
      many: '$wordsString كلمةً',
      few: '$wordsString كلمات',
      two: 'كلمتان',
      one: 'كلمة واحدة',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString سطر',
      many: '$linesString سطرًا',
      few: '$linesString أسطر',
      two: 'سطران',
      one: 'سطر واحد',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 حرف';

  @override
  String storageDeleteExportMessage(String name) {
    return 'سيتم حذف «$name» نهائيًا.';
  }

  @override
  String get storageDeleteExportTitle => 'حذف التصدير؟';

  @override
  String get storageDeleteExportTooltip => 'حذف التصدير';

  @override
  String storageDeleteFileMessage(String path) {
    return 'سيتم حذف «$path» نهائيًا. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get storageDeleteFileTitle => 'حذف الملف؟';

  @override
  String get storageDeleteFileTooltip => 'حذف الملف';

  @override
  String get storageEmptyReport => 'لا يتوفر تقرير.';

  @override
  String get storageExportsSection => 'التصديرات';

  @override
  String get storageHealthSubtitle =>
      'فحص موسّع: قاعدة البيانات وفهرس البحث والملفات وسلاسل البصمات والأذونات وحالة التحديث وعدم الاتصال. للقراءة فقط؛ والإصلاحات فقط بإجراء صريح.';

  @override
  String get storageIntegrityError => 'سلامة قاعدة البيانات: خطأ';

  @override
  String get storageIntegrityNote =>
      'تم الفحص بـ PRAGMA integrity_check. عند وجود أخطاء يرجى الاستعادة من نسخة احتياطية من ملف سليم.';

  @override
  String get storageIntegrityOk => 'سلامة قاعدة البيانات: سليمة';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ملف وسائط',
      many: '$countString ملف وسائط',
      few: '$countString ملفات وسائط',
      two: 'ملفا وسائط',
      one: 'ملف وسائط واحد',
      zero: 'لا ملفات وسائط',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'لا توجد ملفات تصدير.';

  @override
  String get storageNoOrphans => 'لم يتم العثور على يتامى.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ملف بدون مرجع',
      many: '$countString ملفًا بدون مرجع',
      few: '$countString ملفات بدون مرجع',
      two: 'ملفان بدون مرجع',
      one: 'ملف واحد بدون مرجع',
      zero: 'لا ملفات بدون مرجع',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'هذه الملفات لم تعد مستخدمة من أي إدخال. الحذف نهائي.';

  @override
  String get storageOrphansSection => 'ملفات وسائط بدون مرجع (يتامى)';

  @override
  String get storageTitle => 'التخزين والسلامة';

  @override
  String storageTotalSize(String size) {
    return 'الحجم الإجمالي: $size';
  }

  @override
  String get subAddTitle => 'إضافة اشتراك';

  @override
  String get subAmountLabel => 'المبلغ';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/شهر)';
  }

  @override
  String get subBillingLabel => 'الفوترة';

  @override
  String subCancelBySuffix(String date) {
    return '\nإنهاء العقد حتى: $date';
  }

  @override
  String get subCycleHalfyearly => 'نصف سنوي';

  @override
  String get subCycleMonthly => 'شهري';

  @override
  String get subCycleQuarterly => 'ربع سنوي';

  @override
  String get subCycleWeekly => 'أسبوعي';

  @override
  String get subCycleYearly => 'سنوي';

  @override
  String get subDeadlinePassedSuffix => ' — انقضى الموعد النهائي!';

  @override
  String subDeleteMessage(String title) {
    return 'سيتم حذف الاشتراك «$title».';
  }

  @override
  String get subDeleteTitle => 'حذف الاشتراك؟';

  @override
  String get subEditTitle => 'تعديل الاشتراك';

  @override
  String get subEmpty =>
      'لم تُسجل أي اشتراكات أو عقود.\nأدخل عقودك الجارية لتتبع التكاليف الشهرية والسنوية ومهل إنهاء العقود.';

  @override
  String get subFab => 'اشتراك';

  @override
  String subMarkCancelledMessage(String title) {
    return 'سيُعلّم الاشتراك «$title» كمُنهى العقد ولن يُحتسب بعد في العبء الشهري.';
  }

  @override
  String get subMarkCancelledTitle => 'التعليم كمُنهى العقد؟';

  @override
  String get subMarkCancelledTooltip => 'التعليم كمُنهى العقد';

  @override
  String get subMonthlyTotalTitle => 'العبء الشهري لجميع الاشتراكات';

  @override
  String get subNextRenewalLabel => 'التجديد التالي / نهاية العقد';

  @override
  String get subNotFound => 'لم يتم العثور على الاشتراك.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'إنهاء العقد في موعد أقصاه: $deadline (التجديد: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«إنهاء العقد حتى» = التجديد ناقص المهلة.';

  @override
  String subPerYear(String amount) {
    return 'سنويًا: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'تقدير: $monthly شهريًا · $yearly سنويًا';
  }

  @override
  String get subProviderLabel => 'المزود';

  @override
  String subRenewalSuffix(String date) {
    return '\nالتجديد: $date';
  }

  @override
  String get subTitle => 'الاشتراكات والعقود';

  @override
  String get termAidCatAll => 'الكل';

  @override
  String get termAidCatBehoerde => 'الجهات الرسمية والإثباتات';

  @override
  String get termAidCatGeld => 'المال ومبلغ التأمين';

  @override
  String get termAidCatUebergabe => 'التسليم';

  @override
  String get termAidCatUmzug => 'الانتقال واللوجستيات';

  @override
  String get termAidCatVertrag => 'العقد وإنهاء العقد';

  @override
  String get termAidDisclaimer =>
      'إرشاد موجز للحياة اليومية — ليس استشارة قانونية.';

  @override
  String get termAidEntrySubtitle =>
      'مصطلحات ألمانية متخصصة مترجمة ومشروحة باختصار';

  @override
  String get termAidExplanationLabel => 'الشرح بالألمانية';

  @override
  String get termAidGermanLabel => 'المصطلح الألماني';

  @override
  String get termAidIntro =>
      'مصطلحات ألمانية متخصصة حول الإيجار والانتقال — مترجمة ومشروحة باختصار، لتتمكن من تصنيف الرسائل والعقود والمستندات بشكل صحيح.';

  @override
  String get termAidNoResults => 'لم يتم العثور على أي مصطلح.';

  @override
  String get termAidSearchHint => 'بحث عن مصطلح …';

  @override
  String get termAidTitle => 'مساعدة المصطلحات الألمانية';

  @override
  String tplAddEntry(String label) {
    return '$label: إضافة إدخال';
  }

  @override
  String get tplAddItem => 'إضافة بند';

  @override
  String get tplAlignCenter => 'في المنتصف';

  @override
  String get tplAlignLeft => 'يسار';

  @override
  String get tplApply => 'تطبيق';

  @override
  String get tplChangeDesign => 'تغيير التصميم';

  @override
  String get tplChoosePhoto => 'اختيار صورة';

  @override
  String get tplContinueToForm => 'متابعة إلى النموذج';

  @override
  String get tplContinueToText => 'متابعة إلى النص';

  @override
  String get tplCreatePdf => 'إنشاء PDF';

  @override
  String get tplCustomRateHint => 'مثال: 8,5';

  @override
  String get tplCustomRateLabel => 'معدل خاص (بالنسبة المئوية)';

  @override
  String get tplDesignIntro =>
      'اختر تصميمًا أولًا. يمكنك تغييره لاحقًا بنفس البيانات.';

  @override
  String get tplDocumentGone => 'لم يعد هذا المستند موجودًا.';

  @override
  String get tplDocumentNotFound => 'لم يتم العثور على المستند';

  @override
  String get tplDocumentTextLabel => 'نص المستند (قابل للتعديل بحرية)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الإدخال $numberString';
  }

  @override
  String get tplExport => 'تصدير';

  @override
  String get tplExportCancelled => 'أُلغي التصدير.';

  @override
  String get tplFillAtLeastOneItem => 'يرجى ملء بند واحد على الأقل.';

  @override
  String tplFillField(String label) {
    return 'يرجى ملء «$label».';
  }

  @override
  String get tplFullTextNote => 'يُعتمد دائمًا النص الكامل في PDF.';

  @override
  String get tplItemDescription => 'الوصف';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'البند $numberString';
  }

  @override
  String get tplItemQuantity => 'الكمية';

  @override
  String get tplItemUnitPrice => 'سعر الوحدة';

  @override
  String get tplItems => 'البنود';

  @override
  String get tplPdfSaved => 'تم حفظ PDF.';

  @override
  String get tplPdfSavedToVault => 'تم حفظ PDF في الخزنة.';

  @override
  String get tplPdfShared => 'تمت مشاركة PDF.';

  @override
  String get tplPhotoTaken => 'تم اعتماد الصورة.';

  @override
  String get tplRemoveEntry => 'إزالة الإدخال';

  @override
  String get tplRemoveItem => 'إزالة البند';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'حقل إلزامي مفقود: $label';
  }

  @override
  String get tplReset => 'إعادة تعيين';

  @override
  String get tplSaveToVault => 'حفظ في الخزنة';

  @override
  String get tplSaveToVaultAgain => 'حفظ من جديد في الخزنة';

  @override
  String get tplSavedInVaultBanner => 'هذا PDF محفوظ في الخزنة.';

  @override
  String get tplShare => 'مشاركة';

  @override
  String get tplSmallBusinessNote =>
      'منشأة صغيرة (§ 19 UStG): بدون ضريبة قيمة مضافة.';

  @override
  String get tplStepDesign => 'التصميم';

  @override
  String get tplStepForm => 'النموذج';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الخطوة $stepString من $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'النص';

  @override
  String tplTotalsGross(String gross) {
    return 'الإجمالي: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'الصافي $net · ضريبة القيمة المضافة $vat';
  }

  @override
  String get tplTypoAccentColor => 'لون التمييز/الشريط العلوي';

  @override
  String get tplTypoBodyText => 'النص الأساسي';

  @override
  String get tplTypoBodyWeight => 'وزن النص';

  @override
  String get tplTypoCustomColorLabel => 'لون خاص (Hex، مثال: 37474F)';

  @override
  String get tplTypoDefault => 'قياسي';

  @override
  String tplTypoDesignNote(String name) {
    return 'التصميم: $name — تُحفظ التغييرات مع المسودة.';
  }

  @override
  String get tplTypoFontFamily => 'عائلة الخط';

  @override
  String get tplTypoFontSizeTotal => 'حجم الخط الإجمالي';

  @override
  String get tplTypoHeaderAlign => 'محاذاة الترويسة';

  @override
  String get tplTypoHeadingLetterSpacing => 'تباعد أحرف العناوين';

  @override
  String get tplTypoHeadingWeight => 'وزن العناوين';

  @override
  String get tplTypoHeadings => 'العناوين';

  @override
  String get tplTypoLineSpacing => 'تباعد الأسطر';

  @override
  String get tplTypoOverflowWarning =>
      'ملاحظة: الحجم المختار كبير جدًا. قد تتدفق المقاطع الطويلة بذلك إلى صفحات أخرى أو تفيض في تخطيطات ثابتة (شريط جانبي/شريط علوي) — تعرض المعاينة النتيجة دون تغيير.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'لون النص';

  @override
  String get tplTypography => 'الطباعة';

  @override
  String get tplWeightBold => 'عريض';

  @override
  String get tplWeightLight => 'خفيف';

  @override
  String get tplWeightMedium => 'متوسط';

  @override
  String get tplWeightRegular => 'عادي';

  @override
  String get tplWeightThin => 'رفيع جدًا';

  @override
  String get unitDays => 'أيام';

  @override
  String get unitMonths => 'أشهر';

  @override
  String get unitWeeks => 'أسابيع';

  @override
  String get vaultCategoryContract => 'عقد';

  @override
  String get vaultCategoryIdCopy => 'هوية/نسخة';

  @override
  String get vaultCategoryInsurance => 'تأمين';

  @override
  String get vaultCategoryInvoice => 'فاتورة';

  @override
  String get vaultCategoryOther => 'أخرى';

  @override
  String get vaultCategoryWarranty => 'ضمانة';

  @override
  String get vaultCreateImportFile => 'استيراد ملف';

  @override
  String get vaultCreateImportFileSubtitle =>
      'وضع ملف موجود (PDF، صورة، نص …) في الخزنة';

  @override
  String get vaultCreateNewTextDoc => 'مستند نصي جديد';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'الكتابة في المحرر — مع التنسيق والجداول والصور، وقابل للتعديل في أي وقت';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · إنهاء العقد حتى $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · ينتهي في $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · التذكير مفعّل';

  @override
  String get vaultDocumentFab => 'مستند';

  @override
  String get vaultEmergencyTileSubtitle => 'بيانات الطوارئ كـ PDF قابل للطباعة';

  @override
  String get vaultEmptyCategory => 'لا توجد مستندات في هذه الفئة.';

  @override
  String get vaultEmptyDocuments =>
      'لا توجد مستندات في الخزنة بعد.\nتُستورد المستندات عبر اختيار الملف وتبقى على الجهاز.';

  @override
  String get vaultFilterAll => 'الكل';

  @override
  String get vaultNotes => 'ملاحظات';

  @override
  String get vaultNotificationsNotAllowed =>
      'الإشعارات غير مسموح بها — يبقى الموعد النهائي مرئيًا في التطبيق، لكن لن يأتي أي تذكير.';

  @override
  String get vaultPdfToolsTile => 'أدوات PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'الدمج والضغط وتضمين التوقيع والتعتيم الحقيقي';

  @override
  String get vaultSaving => 'جارٍ الحفظ …';

  @override
  String get vaultShare => 'مشاركة';

  @override
  String get vaultStatus => 'الحالة';

  @override
  String get vaultSubsTileSubtitle =>
      'التكاليف الشهرية/السنوية ومهل إنهاء العقود';

  @override
  String get vaultTitle => 'الخزنة والمواعيد النهائية';

  @override
  String get vaultTitleRequired => 'يرجى إدخال العنوان';

  @override
  String get vaultUnitLabel => 'الوحدة';

  @override
  String get csvAddColumn => 'إضافة عمود';

  @override
  String get csvAddRow => 'إضافة سطر';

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

    return 'خلية $rowString، $colString';
  }

  @override
  String get csvDeleteColumn => 'حذف عمود';

  @override
  String get csvDeleteRow => 'حذف سطر';

  @override
  String get csvEditorTitle => 'محرر الجدول';

  @override
  String get csvExportCsv => 'تصدير كـ CSV';

  @override
  String get csvExportPdf => 'تصدير كـ PDF';

  @override
  String get csvFilterHint => 'تصفية (تصفية الأسطر)';

  @override
  String get csvFormulaHint =>
      'ملاحظة: المحتوى الذي يبدأ بـ =, +, - أو @ يُحيَّد كنص عند التصدير.';

  @override
  String get csvFormulaWarning =>
      'تبدأ بعض الخلايا بـ =, +, - أو @. عند الحفظ والتصدير، تُحيَّد كنص حتى لا تنفذها برامج الجداول كصيغ.';

  @override
  String get csvFormulaWarningTitle => 'حماية الصيغ مفعّلة';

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

    return 'الفاصل: $delimiter · الترميز: $encoding · $rowsString أسطر · $colsString أعمدة';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تقتصر المعاينة على أول $countString أسطر.';
  }

  @override
  String get csvSortAsc => 'فرز تصاعدي';

  @override
  String get csvSortDesc => 'فرز تنازلي';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'يحتوي الجدول على $cellsString خلية — يدعم المحرر $maxString خلية كحد أقصى.';
  }

  @override
  String get docEditRaw => 'تحرير النص الخام';

  @override
  String get docFind => 'بحث';

  @override
  String get docFindHint => 'نص البحث';

  @override
  String get docFindNext => 'التالي';

  @override
  String get docFindPrevious => 'السابق';

  @override
  String get docNoMatches => 'لا توجد نتائج مطابقة';

  @override
  String get docReplace => 'استبدال';

  @override
  String get docReplaceAll => 'استبدال الكل';

  @override
  String get docReplaceHint => 'الاستبدال';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تم إجراء $countString عمليات استبدال.';
  }

  @override
  String get docxStructExportDocx => 'تصدير كـ DOCX';

  @override
  String get docxStructExportPdf => 'تصدير كـ PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'عنوان $levelString';
  }

  @override
  String get docxStructHint =>
      'اضغط على كتلة لتحرير نصها. يتم الحفاظ على التنسيق والصور.';

  @override
  String get docxStructListItem => 'عنصر قائمة';

  @override
  String get docxStructParagraph => 'فقرة';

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

    return 'جدول ($rowsString أسطر، $colsString أعمدة)';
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

    return 'خلية $rowString، $colString';
  }

  @override
  String get docxStructTitle => 'محرر البنية';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'يحتوي المستند على $paragraphsString فقرة — يدعم محرر البنية $maxString فقرة كحد أقصى.';
  }

  @override
  String get errCsvUnclosedQuote => 'يحتوي ملف CSV على علامة اقتباس غير مغلقة.';

  @override
  String get errTextOddUtf16Length =>
      'ملف النص تالف (عدد بايتات فردي لـ UTF-16).';

  @override
  String get errZipEntryTooLarge => 'أحد الإدخالات في الأرشيف كبير جدًا.';

  @override
  String get errZipInvalid => 'الأرشيف ليس ZIP صالحًا.';

  @override
  String get errZipSuspiciousRatio => 'نسبة ضغط الأرشيف مشبوهة وتم رفضه.';

  @override
  String get errZipTooLarge => 'الأرشيف كبير جدًا إجمالًا.';

  @override
  String get errZipTooManyEntries => 'يحتوي الأرشيف على إدخالات كثيرة جدًا.';

  @override
  String get errZipUnsafeName => 'يحتوي الأرشيف على اسم ملف غير آمن وتم رفضه.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'الترميز: $encoding · نهاية السطر: $lineEnding · الإصدار $versionString';
  }

  @override
  String get extDocImportedLabel => 'مستورد';

  @override
  String get extDocLegacyFormat =>
      'لا يمكن لهذا التنسيق القديم (.doc/.odt) سوى التخزين والمشاركة. لتحريره، يرجى تحويله أولًا إلى تنسيق حديث (مثل DOCX).';

  @override
  String get extDocLegacyTitle => 'تنسيق قديم — للعرض فقط';

  @override
  String get extDocOpenEditor => 'فتح في المحرر (يتم الحفاظ على الترميز)';

  @override
  String get extDocProvenanceTitle => 'المصدر';

  @override
  String get extDocReadFailed => 'تعذر قراءة الملف.';

  @override
  String get extDocRedo => 'إعادة';

  @override
  String get extDocSaveBackFailed =>
      'فشل الحفظ في الملف الأصلي — تم حفظ نسخة الخزنة.';

  @override
  String get extDocSaveBackNoGrant =>
      'لا إذن بالكتابة في الملف الأصلي — تم حفظ نسخة الخزنة.';

  @override
  String get extDocSaveToOriginal => 'حفظ في الملف الأصلي';

  @override
  String get extDocSavedToOriginal => 'تم الحفظ في الملف الأصلي والخزنة.';

  @override
  String get extDocTooLarge => 'الملف كبير جدًا للفتح.';

  @override
  String get extDocTooLargeForEditor => 'الملف كبير جدًا للمحرر.';

  @override
  String get extDocUndo => 'تراجع';

  @override
  String get extDocUnsupported => 'لا يمكن لهذا التنسيق سوى التخزين والمشاركة.';

  @override
  String get extDocVersionLabel => 'الإصدار';
}
