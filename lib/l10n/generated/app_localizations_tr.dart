// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get add => 'Ekle';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' $countString teslimde bileşen hash\'leri yok (eski kayıtlar) — orada yalnızca zincirin genel sonucu geçerlidir.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Farklı bileşen(ler): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return '$label teslimi ($id): Zincir UYUŞMUYOR.';
  }

  @override
  String get auditChainNone =>
      'İmzalı teslim yok — kontrol edilecek bir şey yok.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Tüm $totalString imzalı teslim doğrulandı (zincir hash\'i ve varsa bileşen hash\'leri uyuşuyor).';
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

    return '$totalString imzalı teslimden $okString tanesi doğrulandı, $failuresString tanesinde fark/hata var. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString imzalı teslim var, ancak doğrulama bu bağlamda kullanılamadı.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return '$id teslimi: Doğrulama başarısız oldu ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Bütünlük kontrolü çalıştırılamadı ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Ayrıca $countString yabancı anahtar ihlali (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check sonuç vermedi.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok\" (kelimesi kelimesine). PRAGMA foreign_key_check: ihlal yok. Şema sürümü $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Lütfen sağlam bir dosyadan yedek geri yükle.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check bildirdi: $violations';
  }

  @override
  String get auditFilesClean => 'Sahipsiz ve eksik dosya yok.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dosyası olmayan $countString veritabanı kaydı (eksik): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Veritabanı kaydı olmayan $countString sahipsiz dosya. ';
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

    return 'Medya klasöründe $onDiskString dosya, $referencedString referanslı yol, $thumbnailsString küçük resim (türetilmiş, kendi referansı yok). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dizin satırı artık mevcut olmayan kayıtlara işaret ediyor (eski arama sonuçları mümkün).';
  }

  @override
  String get auditFtsIntegrityError =>
      'FTS5 „integrity-check\" komutu bir hata bildirdi.';

  @override
  String get auditFtsIntegrityOk =>
      'FTS5 „integrity-check\" komutu başarıyla çalıştı (dahili dizin yapısı sorunsuz).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'FTS5 „integrity-check\" komutu, birlikte gelen SQLite sürümü tarafından desteklenmiyor — bunun yerine aşağıdaki referans karşılaştırması kontrol edildi.';

  @override
  String get auditFtsMissing =>
      'FTS5 tablosu „search_index\" mevcut değil — tam metin arama daha yavaş olan LIKE aramasına geri döner.';

  @override
  String get auditFtsNoDangling =>
      'Hiçbir dizin satırı silinmiş kayıtlara işaret etmiyor.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dizin satırları: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Kaydedilmiş hash\'i olan tüm $totalString dosya kontrol edildi (örnekleme kısaltması gerekmedi).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dosya kaydedilmiş hash ile UYUŞMUYOR veya eksik: $list';
  }

  @override
  String get auditHashesNone =>
      'Kaydedilmiş SHA-256 hash\'i olan dosya yok — kontrol edilecek bir şey yok.';

  @override
  String get auditHashesOkSuffix => 'Kontrol edilen tüm hash\'ler uyuşuyor.';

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

    return '$checkedString dosyadan oluşan örneklem (kaydedilmiş hash\'i olan $totalString dosyadan; performans nedeniyle $limitString ile sınırlı, seçim yol sırasına göre — kalan $restString dosya örneklemin parçası değildi).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Çevrimdışı modu zorla\" AÇIK: Güncelleme kontrolü tamamen engellendi, hiçbir internet erişimi gerçekleşmiyor.';

  @override
  String get auditOfflineNotForced =>
      '„Çevrimdışı modu zorla\" KAPALI: Uygulamanın tek ağ kullanımı isteğe bağlı güncelleme kontrolü olmaya devam ediyor; tüm işlevler çevrimdışı çalışır.';

  @override
  String get auditPermBootPurpose =>
      'Cihaz yeniden başlatıldıktan sonra hatırlatmaları yeniden planla.';

  @override
  String get auditPermCameraPurpose => 'Uygulamada QR tarama ve fotoğraflar.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Manifestte $countString izin tanımlı. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Yalnızca güncelleme kontrolü için (küçük sürüm dosyası).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Çalışma zamanında tek tek kontrol edilemez (mevcut mekanizma yok) — yalnızca tanımlı.';

  @override
  String get auditPermNotificationsPurpose =>
      'Son tarihlere dair yerel hatırlatmalar.';

  @override
  String get auditPermRuntimeDenied => 'Çalışma zamanı durumu: VERİLMEDİ.';

  @override
  String get auditPermRuntimeGranted => 'Çalışma zamanı durumu: verildi.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Çalışma zamanı durumu burada sorgulanamaz.';

  @override
  String get auditPermRuntimeUnknown => 'Çalışma zamanı durumu belirlenemiyor.';

  @override
  String get auditPermVibratePurpose => 'Bildirimlerde titreşim.';

  @override
  String get auditReasonHashDiffers => 'Hash farklı';

  @override
  String get auditReasonMissing => 'Dosya eksik';

  @override
  String get auditReasonUnreadable => 'okunamıyor';

  @override
  String get auditSourceDefectPhoto => 'Kusur fotoğrafı';

  @override
  String get auditSourceMeterPhoto => 'Sayaç fotoğrafı';

  @override
  String get auditSourceMoveCasePhoto => 'İade/hasar fotoğrafı';

  @override
  String get auditSourceSignature => 'Kaydedilmiş imza (SVG)';

  @override
  String get auditSourceVaultDocument => 'Kasa belgesi';

  @override
  String get auditTitleDbIntegrity => 'Veritabanı bütünlüğü';

  @override
  String get auditTitleFileHashes => 'Dosya hash\'leri (SHA-256)';

  @override
  String get auditTitleFiles => 'Dosya karşılaştırması';

  @override
  String get auditTitleFts => 'Arama dizini (FTS5)';

  @override
  String get auditTitleHashChain => 'İmzalı teslimlerin hash zinciri';

  @override
  String get auditTitleOfflineMode => 'Çevrimdışı mod';

  @override
  String get auditTitlePermissions => 'İzinler';

  @override
  String get auditTitleUpdateCheck => 'Son güncelleme kontrolü';

  @override
  String get auditUpdateNotStored =>
      'Kaydedilmedi: Uygulama, güncelleme kontrolünün zamanını ve sonucunu şu anda kalıcı olarak saklamıyor — sonuç yalnızca mevcut oturum sırasında ayarlarda („Güncellemeleri kontrol et“) görünür. Bu nedenle daha eski bir zaman dürüstçe gösterilemez.';

  @override
  String get backup => 'Yedek';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kayıt',
      one: '1 kayıt',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Lütfen aşağıda onayla: Parola kaybolursa yedek de kaybolur.';

  @override
  String get backupContinue => 'Devam et';

  @override
  String get backupContinueWithout => 'Olmadan devam et';

  @override
  String get backupCreateFull => 'Şifreli tam yedek oluştur';

  @override
  String get backupCreatePartial => 'Şifreli kısmi yedek oluştur';

  @override
  String get backupEnterPasswordFirst => 'Lütfen önce yedek parolasını gir.';

  @override
  String get backupExportCancelled =>
      'Yedek uygulama klasöründe (dışa aktarma iptal edildi).';

  @override
  String get backupFailed => 'Yedekleme başarısız oldu';

  @override
  String get backupFreeSpaceNote =>
      'Oluşturmadan önce lütfen hedef konumda yeterli boş alan olduğunu kontrol et — boş alan uygulama içinden güvenilir şekilde sorgulanamaz.';

  @override
  String get backupFromNewerVersion =>
      'Bu yedek daha yeni bir uygulama sürümünden geliyor. Lütfen önce uygulamayı güncelle — hiçbir şey değiştirilmedi.';

  @override
  String get backupFullSelectionNote =>
      'Tüm alanlar seçildi: Tam yedek oluşturulacak.';

  @override
  String get backupLoadingOverview => 'Envanter okunuyor …';

  @override
  String get backupLossCheckbox =>
      'Biliyorum: Parolayı kaybedersem yedek kalıcı olarak kaybolur.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor hiçbir şeyi sunucularda saklamaz. Şifreli yedek tek güvencedir. Parola olmadan yedeği kimse açamaz — destek ekibi de açamaz. Parola kaybolursa yedek de kaybolur.';

  @override
  String get backupNoCloudTitle => 'Bulut yedeği yok';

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

    return '$area: $recordsString kayıt, $mediaString medya dosyası ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Veritabanı: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Seçim için tahmini alan ihtiyacı: $size (tahmin)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Seçim için tahmini alan ihtiyacı: $size (tahmin, üst sınır — kısmi yedek genelde daha küçüktür)';
  }

  @override
  String get backupOverviewLoadFailed => 'Genel bakış yüklenemedi';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Uygulama sürümü $appVersion · Veritabanı şeması $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return '$areas alanları yedekten alındı. Diğer tüm alanlar değişmedi. Uygulamayı yeniden başlatmak gerekmez.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Kısmi geri yükleme tamamlandı';

  @override
  String get backupPartialSelectionNote =>
      'Kısmi yedek: Yalnızca seçilen alanlar yedeğe girer; geri yüklemede diğer tüm alanlar değişmez.';

  @override
  String get backupPasswordLabel => 'Yedek parolası (en az 10 karakter)';

  @override
  String get backupPasswordRepeatLabel => 'Parolayı tekrarla';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Parola gücü: 4 üzerinden $strengthString';
  }

  @override
  String get backupPasswordsMismatch => 'Parolalar birbiriyle uyuşmuyor.';

  @override
  String get backupPickFile => 'Yedek dosyasını seç ve önizlemeyi gör';

  @override
  String get backupRestoreAborted =>
      'Geri yükleme iptal edildi — hiçbir şey değiştirilmedi.';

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

    return 'Taşınmalar: $movesString, Belgeler: $documentsString, Medya dosyaları: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Mevcut veriler değiştirilmedi.';

  @override
  String get backupRestoreDoneMessage =>
      'Geri yüklenen veritabanının açılması için lütfen uygulamayı şimdi tamamen kapatıp yeniden başlat.';

  @override
  String get backupRestoreDoneTitle => 'Geri yükleme tamamlandı';

  @override
  String get backupRestoreFullNote =>
      'Mevcut veriler önce uygulama klasörüne yedeklenir, ardından yedekle değiştirilir. ';

  @override
  String get backupRestoreFullTitle => 'Yedek geri yüklensin mi?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return '$createdAt tarihinde oluşturuldu\nUygulama sürümü $appVersion, Şema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Not: Güvenlik kopyası olmadan devam ediliyor.';

  @override
  String get backupRestoreOperation => 'Geri yükleme';

  @override
  String get backupRestorePartialNote =>
      'Yalnızca içerilen alanlar değiştirilir; diğer tüm veriler değişmez. ';

  @override
  String get backupRestorePartialTitle => 'Kısmi yedek geri yüklensin mi?';

  @override
  String get backupRestorePasswordLabel => 'Yedeğin parolası';

  @override
  String get backupRestoreSafetyOffer =>
      'Önce mevcut envanterin bir güvenlik yedeği önerilir.';

  @override
  String get backupRestoreScopeFull => 'Tam yedek';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Kapsam: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Kısmi yedek ($areas)';
  }

  @override
  String get backupRestoreSection => 'Yedeği geri yükle';

  @override
  String get backupSafetyCreated =>
      'Mevcut envanterin güvenlik yedeği uygulama klasöründe oluşturuldu.';

  @override
  String get backupSafetyPasswordLabel => 'Güvenlik yedeğinin parolası';

  @override
  String get backupSafetyText =>
      'Geri yüklemeden önce mevcut envanter, kendi tam yedeği olarak (dosya adında „sicherheit“ ile) kaydedilebilir. Böylece geri yükleme işlemi geri alınabilir.';

  @override
  String get backupSafetyTitle => 'Güvenlik yedeği oluşturulsun mu?';

  @override
  String get backupSaveAndContinue => 'Kaydet ve devam et';

  @override
  String get backupSaved =>
      'Yedek kaydedildi. Dosyayı ve parolayı ayrı ve güvenli yerlerde sakla.';

  @override
  String get backupSelectAreaRequired => 'Lütfen en az bir alan seç.';

  @override
  String get backupShared => 'Yedek paylaşıldı.';

  @override
  String get backupSignatureNote =>
      'İmzaya dair not: Bu kurulumun bir test sürümü mü yoksa normal imzalı bir sürüm mü olduğunu uygulamanın kendisi güvenilir şekilde tespit edemez. Bu kurulum hâlâ bir test sürümüyse, daha sonra normal imzalanacak bir sürüm bunun üzerine doğrudan kurulamaz — o durumda önce bir yedek oluştur, eski sürümü kaldır ve yedeği yeni sürümde geri yükle.';

  @override
  String get backupStep1Overview => 'Adım 1: Genel bakış';

  @override
  String get backupStep2Areas => 'Adım 2: Alanları seç';

  @override
  String get backupStep3Password => 'Adım 3: Parola';

  @override
  String get backupStep4Create => 'Adım 4: Oluştur ve dışa aktar';

  @override
  String get backupTitle => 'Yedek ve Geri Yükleme';

  @override
  String get backupUnderstood => 'Anlaşıldı';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Parola yanlış veya dosya bozuk — hiçbir şey değiştirilmedi.';

  @override
  String get boxAddItem => 'Eşya ekle';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eşya',
      one: '1 eşya',
    );
    return 'Koli, $_temp0 ile birlikte kalıcı olarak silinecek. Koli numarası yeniden kullanılmayacak.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString numaralı koli silinsin mi?';
  }

  @override
  String get boxDeleteTooltip => 'Koliyi sil';

  @override
  String get boxHistoryEmpty => 'Henüz durum değişikliği kaydedilmedi.';

  @override
  String get boxHistoryError => 'Geçmiş yüklenemedi.';

  @override
  String get boxHistoryLoading => 'Geçmiş yükleniyor …';

  @override
  String boxItemDeleteMessage(String name) {
    return '“$name” koliden çıkarılacak.';
  }

  @override
  String get boxItemDeleteTitle => 'Eşya silinsin mi?';

  @override
  String get boxItemDeleteTooltip => 'Eşyayı sil';

  @override
  String boxItemDisassembly(String note) {
    return '\nSöküm: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Söküm (isteğe bağlı)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nKapı genişliği: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Kapı genişliği (cm, isteğe bağlı)';

  @override
  String get boxItemEditTitle => 'Eşyayı düzenle';

  @override
  String get boxItemEditTooltip => 'Eşyayı düzenle';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Tahmini değer: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Durum geçmişi';

  @override
  String get boxItemNameLabel => 'Ad *';

  @override
  String get boxItemNotesLabel => 'Not';

  @override
  String get boxItemQuantityLabel => 'Miktar';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Miktar: $quantityString · Durum: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nMerdiven boşluğu/erişim: $note';
  }

  @override
  String get boxItemStairsLabel => 'Merdiven boşluğu / erişim (isteğe bağlı)';

  @override
  String get boxItemStatusDamaged => 'hasarlı';

  @override
  String get boxItemStatusMissing => 'eksik';

  @override
  String get boxItemStatusPacked => 'paketlendi';

  @override
  String get boxItemStatusUnpacked => 'açıldı';

  @override
  String get boxItemValueLabel => 'Tahmini değer (isteğe bağlı)';

  @override
  String get boxItemsEmpty => 'Bu kolide henüz eşya yok.';

  @override
  String get boxItemsTotalLabel => 'Tahmini değerler toplamı';

  @override
  String get boxLabelField => 'Etiket';

  @override
  String get boxNotFound => 'Koli bulunamadı.';

  @override
  String get boxNotesField => 'Notlar';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Koli $numberString';
  }

  @override
  String get boxOpenFirst => 'Hemen aç';

  @override
  String get boxOpenFirstHint =>
      'Bu koliye varış yerinde ilk önce ihtiyaç duyulur (koli listesinde rozet).';

  @override
  String get boxRoomField => 'Hedef oda';

  @override
  String get boxSaveButton => 'Koliyi kaydet';

  @override
  String get boxSavedMessage => 'Koli kaydedildi.';

  @override
  String get boxSectionItems => 'Eşyalar';

  @override
  String get boxSegPacking => 'Paketleme';

  @override
  String get boxSegSealed => 'Kapalı';

  @override
  String get boxSegTransit => 'Taşıma';

  @override
  String get boxSegUnpacked => 'Açıldı';

  @override
  String get boxStatusHistoryTitle => 'Kolinin durum geçmişi';

  @override
  String get boxStatusPacking => 'paketleniyor';

  @override
  String get boxStatusSealed => 'kapatıldı';

  @override
  String get boxStatusTransit => 'taşınıyor';

  @override
  String get boxStatusUnpacked => 'açıldı';

  @override
  String boxTargetPrefix(String room) {
    return 'Hedef: $room';
  }

  @override
  String get boxTitle => 'Koli';

  @override
  String get boxesAddLabel => 'Koli';

  @override
  String get boxesEmpty =>
      'Henüz koli yok. İlk koliyi oluştur — numara ve QR kodu otomatik verilir.';

  @override
  String get boxesNoOpenFirst =>
      'Hemen açılacak koli işaretlenmedi. İşaretleme kolide yapılır.';

  @override
  String get boxesOnlyOpenFirst => 'Yalnızca hemen açılacak koliler';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString koliden $shownString tanesi';
  }

  @override
  String get boxesOpenFirstHint => 'Varış yerinde ilk açılacak kolileri göster';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString koliden $packedString tanesi paketlendi';
  }

  @override
  String get boxesPackingProgressTitle => 'Hedef odaya göre paketleme oranı';

  @override
  String get boxesTitle => 'Koliler';

  @override
  String get cancel => 'İptal';

  @override
  String get cancelPkgCreateAction => 'Oluştur';

  @override
  String get cancelPkgCreateTitle => 'Fesih paketi oluştur';

  @override
  String get cancelPkgDeleteMessage =>
      'Paket, gönderim kanıtıyla birlikte silinecek. Sözleşme ve fesih taslağı korunur.';

  @override
  String get cancelPkgDeleteTitle => 'Fesih paketi silinsin mi?';

  @override
  String get cancelPkgDraftDeleted => 'Taslak silindi';

  @override
  String get cancelPkgEditTitle => 'Fesih paketini düzenle';

  @override
  String get cancelPkgEmpty => 'Bu sözleşme için henüz fesih paketi yok.';

  @override
  String get cancelPkgFab => 'Paket';

  @override
  String cancelPkgForTitle(String title) {
    return 'İlgili: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Şablon alanına git';

  @override
  String get cancelPkgIntro =>
      'Uygulama hiçbir şey göndermez. Paket yalnızca feshini kendi gönderimini belgeler — taslak, gönderim yolu, tarih ve takip numarası tek bir yerde.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Fesih: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Gönderim: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Takip numarası: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Fesih paketleri yüklenemedi';

  @override
  String get cancelPkgNewTemplateAction => 'Şablon alanında yeni fesih oluştur';

  @override
  String get cancelPkgNoDraft =>
      'Henüz fesih taslağı yok. Önce şablon alanında bir fesih oluştur — paket taslaksız da oluşturulabilir ve sonra bağlanabilir.';

  @override
  String get cancelPkgNoSendNote =>
      'Uygulama feshi göndermez — paket yalnızca kendi gönderimini belgeler.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (diğer şablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Gönderim tarihi';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' $date tarihinde';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-posta';

  @override
  String get cancelPkgSentViaLabel => 'Gönderim yolu';

  @override
  String get cancelPkgSentViaNone => 'Henüz gönderilmedi';

  @override
  String get cancelPkgSentViaPersonal => 'Şahsen teslim edildi';

  @override
  String get cancelPkgSentViaPortal => 'Çevrimiçi portal';

  @override
  String get cancelPkgSentViaPost => 'Posta';

  @override
  String get cancelPkgStatusAcknowledged => 'Onaylandı';

  @override
  String get cancelPkgStatusCancelled => 'İptal edildi';

  @override
  String get cancelPkgStatusDraft => 'Taslak';

  @override
  String get cancelPkgStatusSent => 'Gönderildi';

  @override
  String get cancelPkgTemplateLabel => 'Fesih (şablon taslağı)';

  @override
  String get cancelPkgTitle => 'Fesih Paketi';

  @override
  String get cancelPkgTrackingLabel =>
      'Takip numarası (serbest metin, isteğe bağlı)';

  @override
  String get cancelPkgWithoutDraft => 'Taslaksız';

  @override
  String get checklistAddTask => 'Görev';

  @override
  String get checklistCategoryAdmin => 'Resmi kurumlar ve kayıt';

  @override
  String get checklistCategoryContracts => 'Sözleşmeler';

  @override
  String get checklistCategoryFinance => 'Finans';

  @override
  String get checklistCategoryHome => 'Ev ve paketleme';

  @override
  String get checklistCategoryOther => 'Diğer';

  @override
  String get checklistCustomTaskTitle => 'Kendi görevin';

  @override
  String get checklistDisclaimer =>
      'Son tarihler (örn. adres değişikliği) genel yönlendirici değerlerdir ve belediyeye göre değişir — lütfen yerel olarak kontrol et. Hukuki danışmanlık değildir.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · son tarih $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Görev yok.';

  @override
  String get checklistFieldCategory => 'Kategori';

  @override
  String get checklistFieldDescription => 'Açıklama';

  @override
  String get checklistFieldOffsetHelper => 'örn. -14 = 14 gün önce, 7 = sonra';

  @override
  String get checklistFieldOffsetLabel => 'Taşınma gününe göre gün';

  @override
  String get checklistFieldTitle => 'Başlık *';

  @override
  String get checklistNoMovingDay =>
      'Taşınma günü belirlenmedi — son tarihler tarihsiz gösterilir. Taşınma gününü taşınmaya gir.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Kaydırma $daysString gün';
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

    return 'İlerleme: $totalString görevden $doneString tanesi';
  }

  @override
  String get checklistTitle => 'Kontrol listesi';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Hata';

  @override
  String get commonGenericError =>
      'Maalesef bu işlem olmadı. Lütfen tekrar dene.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation başarısız oldu.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation başarısız oldu: $detail';
  }

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get commonShowFullText => 'Tam metni göster';

  @override
  String get commonShowLess => 'Daha az göster';

  @override
  String commonSomethingWrong(String error) {
    return 'Bir şeyler ters gitti.\n$error';
  }

  @override
  String get composeAddPage => 'Sayfa ekle';

  @override
  String get composeCreateAndSave => 'PDF oluştur ve kasaya kaydet';

  @override
  String get composeCreateFailed => 'Oluşturma başarısız oldu';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayfa',
      one: '1 sayfa',
    );
    return 'PDF oluşturuldu ve kasaya kaydedildi ($_temp0, SHA-256: $hash). Belge listesinden görüntüleyicide açılabilir.';
  }

  @override
  String get composeDeleteElement => 'Öğeyi sil';

  @override
  String get composeDeletePage => 'Sayfayı sil';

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
      other: '$countString öğe',
      one: '1 öğe',
    );
    return '$pageString. sayfa, $_temp0 ile birlikte kompozisyondan kaldırılacak.';
  }

  @override
  String get composeDeletePageTitle => 'Sayfa silinsin mi?';

  @override
  String get composeEditText => 'Metni düzenle';

  @override
  String get composeElementsHeading => 'Sayfanın öğeleri (çizim sırası):';

  @override
  String get composeEnterTitle => 'Lütfen bir başlık gir.';

  @override
  String get composeExportExtra => 'Oluşturulan PDF\'i ayrıca dışa aktar';

  @override
  String get composeExportExtraSaved => 'PDF ayrıca kaydedildi.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayfa',
      one: '1 sayfa',
    );
    return 'bu yazı boyutunda bu formatta yaklaşık $_temp0 doldurur';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Her zaman tam metin dışa aktarılır.';

  @override
  String get composeFullTextNote =>
      'Her zaman tam metin alınır ve dışa aktarılır — alan, uzun metinde yalnızca bir bölüm gösterir.';

  @override
  String get composeLandscape => 'Yatay format';

  @override
  String get composeMoveUpDraw => 'Yukarı taşı (üzerine çiz)';

  @override
  String get composeNewPdf => 'Yeni PDF';

  @override
  String get composeNoElements => 'Henüz öğe yok — yukarıdan ekle.';

  @override
  String get composeOverflowWarning =>
      'Uyarı: Metin bloğu alt sayfa kenarının ötesine taşıyor. Dışa aktarma, girildiği gibi çizer — lütfen konumu veya boyutu kontrol et.';

  @override
  String get composePageBack => 'Sayfayı geri al';

  @override
  String get composePageForward => 'Sayfayı ileri al';

  @override
  String get composePortrait => 'Dikey format';

  @override
  String get composeRedo => 'Yinele';

  @override
  String get composeTextBlock => 'Metin bloğu';

  @override
  String get composeTextMultilineLabel => 'Metin (çok satırlı mümkün)';

  @override
  String composeTextPreview(String preview) {
    return 'Metin: $preview';
  }

  @override
  String get composeTitleInVault => 'Kasadaki başlık';

  @override
  String get composeToggleVisibility =>
      'Göster/gizle (gizli öğeler dışa aktarılmaz)';

  @override
  String get composeUndo => 'Geri al';

  @override
  String get composeWrapNote =>
      'Metin blok içinde kaydırılır. Dışa aktarmada PDF yazı tipinin kaydırması geçerlidir — önizleme çok az farklılık gösterebilir.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kaydırılmış satır',
      one: '1 kaydırılmış satır',
    );
    return 'yaklaşık $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Maliyet gir';

  @override
  String get costsAddItem => 'Kalem ekle';

  @override
  String get costsAddLabel => 'Maliyetler';

  @override
  String costsBudget(String amount) {
    return 'Bütçe: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Bütçe $amount aşıldı';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Fark: B − A)';
  }

  @override
  String get costsCompareLoading => 'Karşılaştırma yükleniyor …';

  @override
  String get costsCompareTitle => 'Senaryoları karşılaştır';

  @override
  String get costsCreate => 'Oluştur';

  @override
  String get costsCreateScenario => 'Senaryo oluştur';

  @override
  String costsDeleteEntryMessage(String title) {
    return '“$title” kaydı silinecek.';
  }

  @override
  String get costsDeleteEntryTitle => 'Kayıt silinsin mi?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return '“$name” senaryosu tüm kalemleriyle birlikte silinecek.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Senaryo silinsin mi?';

  @override
  String get costsDeleteScenarioTooltip => 'Senaryoyu sil';

  @override
  String get costsEmpty =>
      'Henüz maliyet girilmedi. Taşınma maliyetlerini buraya gir — varsa belge fotoğrafıyla.';

  @override
  String get costsFieldAmount => 'Tutar (gider)';

  @override
  String get costsFieldAmountPlain => 'Tutar';

  @override
  String get costsFieldDate => 'Tarih';

  @override
  String get costsFieldKind => 'Tür';

  @override
  String get costsFieldName => 'Ad *';

  @override
  String get costsFieldTitle => 'Tanım *';

  @override
  String costsIncome(String amount) {
    return 'Gelirler: $amount';
  }

  @override
  String get costsInvalidAmount => 'Lütfen geçerli bir tutar gir.';

  @override
  String get costsItemDeleteTooltip => 'Kalemi sil';

  @override
  String get costsItemsError => 'Kalemler yüklenemedi.';

  @override
  String get costsLoading => 'Yükleniyor …';

  @override
  String get costsNoBudget =>
      'Bütçe belirlenmedi — ilerleme çubuğunu görmek için taşınmaya bir bütçe gir.';

  @override
  String get costsNoReceipt => 'Belge fotoğrafı yok';

  @override
  String get costsOnlyInA => 'yalnızca A\'da';

  @override
  String get costsOnlyInB => 'yalnızca B\'de';

  @override
  String get costsReceiptButton => 'Belge';

  @override
  String get costsReceiptPresent => 'Belge fotoğrafı mevcut';

  @override
  String get costsScenarioA => 'Senaryo A';

  @override
  String get costsScenarioAlternative => 'Alternatif senaryo';

  @override
  String get costsScenarioB => 'Senaryo B';

  @override
  String get costsScenarioEstimate => 'Maliyet tahmini';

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
      other: '$countString senaryo',
      one: '1 senaryo',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Tahmini, faturayı ve alternatifleri karşılaştır';

  @override
  String get costsScenariosTitle => 'Maliyet senaryoları';

  @override
  String get costsSumLabel => 'Toplam';

  @override
  String get costsTitle => 'Maliyetler ve Bütçe';

  @override
  String costsTotalExpenses(String amount) {
    return 'Toplam giderler: $amount';
  }

  @override
  String get costsTotalLabel => 'Genel toplam';

  @override
  String get customRemindersBody =>
      'Fesih gününden veya sözleşme bitişinden önce yerel bildirimler. Boş = kendi hatırlatman yok.';

  @override
  String get customRemindersEmpty => 'Kendi hatırlatman yok.';

  @override
  String get customRemindersTitle => 'Kendi hatırlatmaların';

  @override
  String get dashboardActiveMove => 'Aktif taşınma';

  @override
  String get dashboardBackupOld => 'Son yedek 30 günden eski';

  @override
  String get dashboardBackupWarning =>
      'Yedek olmadan, cihazını kaybedersen verilerin gider. Şifreli bir .utvault yedeği oluştur.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Feshet: $title';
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

    return 'Kontrol listesi: $totalString maddeden $doneString tanesi tamam';
  }

  @override
  String get dashboardLastHandover => 'Son teslim';

  @override
  String dashboardMovingDay(String date) {
    return 'Taşınma günü: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Sıradaki son tarihler';

  @override
  String get dashboardNoActiveMove => 'Aktif taşınma yok';

  @override
  String get dashboardNoActiveMoveHint =>
      'Kolileri ve kontrol listesini kullanmak için bir taşınma oluştur.';

  @override
  String get dashboardNoBackupYet => 'Henüz yedek oluşturulmadı';

  @override
  String get dashboardNoDeadlines => 'Son tarih yok.';

  @override
  String get dashboardNoHandover => 'Henüz teslim yok';

  @override
  String get dashboardSignedSuffix => ' · imzalandı';

  @override
  String get dashboardTagline => 'Her şey bu cihazda — hesap yok, ağ yok.';

  @override
  String get dashboardVaultCardText =>
      'Belgeleri, maliyet projeksiyonlu abonelikleri ve acil durum kartını Kasa sekmesinde bulursun.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return '$daysString gün içinde doluyor';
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
      other: 'Son tarih geçti ($daysString gün önce)',
      one: 'Son tarih geçti (1 gün önce)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'bugün doluyor';

  @override
  String get deadlineTomorrow => 'yarın doluyor';

  @override
  String get defectsFirstRecorded => 'ilk kez kaydedildi';

  @override
  String get defectsHeader => 'Zaman içinde kusurlar';

  @override
  String get defectsNoPhotos => 'Fotoğraf yok';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kayıt',
      one: '1 kayıt',
    );
    return '$_temp0, ilki $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotoğraf $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Oda durumu: $condition · Önem: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Zaman içinde oda durumları';

  @override
  String get defectsSeverityMajor => 'önemli';

  @override
  String get defectsSeverityMinor => 'hafif';

  @override
  String get defectsTimelineEmpty => 'Bu evin teslimlerinde kusur yok.';

  @override
  String get defectsTimelineTitle => 'Kusur zaman çizelgesi';

  @override
  String get delete => 'Sil';

  @override
  String get depositAdd => 'Depozito';

  @override
  String get depositAmountLabel => 'Depozito tutarı *';

  @override
  String get depositCreateTitle => 'Depozito oluştur';

  @override
  String get depositDeadlineKindReturn => 'Depozito iadesi';

  @override
  String get depositDeadlineKindUtilities => 'Yan giderler hesaplaşması';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Buraya girilen son tarihler senden geliyor. Uygulama yalnızca hatırlatır — hukuki durumu kontrol etmez ve hukuki danışmanlık vermez.';

  @override
  String get depositDeadlinesOwnTitle => 'Son tarihler kendi bilgilerindir';

  @override
  String depositDeleteMessage(String amount) {
    return '$amount tutarındaki depozito kaydı, belge bağlantılarıyla birlikte silinecek. Bağlı belgelerin kendisi kasada kalır.';
  }

  @override
  String get depositDeleteTitle => 'Depozito silinsin mi?';

  @override
  String get depositDeleted => 'Depozito silindi.';

  @override
  String get depositEditTitle => 'Depozitoyu düzenle';

  @override
  String get depositEmpty =>
      'Henüz depozito kaydedilmedi.\nTutarı, ödeme durumunu ve son tarihlerini oluştur — uygulama sana hatırlatır.';

  @override
  String depositHandoverLine(String address) {
    return 'Teslim: $address';
  }

  @override
  String get depositHint =>
      'Not: Son tarihler kendi bilgilerindir. Uygulama yalnızca hatırlatır ve hukuki danışmanlık vermez.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bağlı belgeler: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Bağlı kasa belgeleri';

  @override
  String get depositMemoTitle => 'Depozito not kalemi';

  @override
  String get depositNextDeadline => 'Sonraki son tarih';

  @override
  String get depositNoVaultDocs =>
      'Kasada belge yok. Örn. depozito makbuzunu önce kasada oluştur.';

  @override
  String get depositNotSet => 'belirlenmedi';

  @override
  String get depositNotesLabel => 'Notlar';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString gündür gecikmiş',
      one: '1 gündür gecikmiş',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Ödenen tutar (isteğe bağlı)';

  @override
  String depositPaymentLine(String status) {
    return 'Ödeme: $status';
  }

  @override
  String get depositPaymentOpen => 'açık';

  @override
  String get depositPaymentPaid => 'tamamen ödendi';

  @override
  String get depositPaymentPartial => 'kısmen ödendi';

  @override
  String get depositPaymentStatusLabel => 'Ödeme durumu';

  @override
  String get depositRemoveDeadline => 'Son tarihi kaldır';

  @override
  String get depositReturnDueLabel => 'İade son tarihi (kendi bilgin)';

  @override
  String depositReturnDueLine(String date) {
    return 'İade tarihi: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'İade: $status';
  }

  @override
  String get depositReturnOpen => 'açık';

  @override
  String get depositReturnPartial => 'kısmen iade edildi';

  @override
  String get depositReturnReturned => 'tamamen iade edildi';

  @override
  String get depositReturnStatusLabel => 'İade durumu';

  @override
  String get depositReturnWithheld => 'kesildi';

  @override
  String get depositReturnedAmountLabel => 'İade edilen tutar (isteğe bağlı)';

  @override
  String get depositSaved => 'Depozito kaydedildi.';

  @override
  String depositTileTitle(String amount) {
    return 'Depozito: $amount';
  }

  @override
  String get depositTitle => 'Depozito Kasası';

  @override
  String get depositUtilitiesDueLabel =>
      'Yan giderler hesaplaşması son tarihi (kendi bilgin)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Yan giderler hesaplaşması tarihi: $date';
  }

  @override
  String get diffValueNo => 'Hayır';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString satır',
      one: '1 satır',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'seçildi';

  @override
  String get diffValueYes => 'Evet';

  @override
  String get docAddTitle => 'Belge ekle';

  @override
  String get docAddedLabel => 'Eklendi';

  @override
  String get docCategory => 'Kategori';

  @override
  String get docContractEndLabel => 'Sözleşme bitişi / son kullanma tarihi';

  @override
  String docDeleteMessage(String title) {
    return '“$title” belgesi ve dosyası kasadan silinecek.';
  }

  @override
  String get docDeleteTitle => 'Belge silinsin mi?';

  @override
  String get docDocxSaved => 'Belge kaydedildi.';

  @override
  String get docDocxTextLevelText =>
      'Değiştirilen metin, ilk paragraf bölümünün (Run) biçimlendirmesini devralır. Tablolar ve görüntüler değişmeden korunur, ancak düzenlenemez. Kaydetmeden önce uygulama, sonucu tekrar okuyarak kontrol eder.';

  @override
  String get docDocxTextLevelTitle => 'Word belgesinin metin katmanı';

  @override
  String get docDocxViewSubtitle =>
      'Belgenin paragrafları gösterilir. „Metni düzenle“ (üstteki kalem simgesi) ile paragraf metinleri değiştirilebilir; tablolar ve görüntüler değişmeden korunur, ancak düzenlenemez.';

  @override
  String get docDocxViewTitle => 'Word belgesinin metin görünümü';

  @override
  String get docEditImage => 'Görüntüyü düzenle';

  @override
  String get docEditInEditorTooltip => 'Editörde düzenle';

  @override
  String get docEditMetadataTooltip => 'Meta verileri düzenle';

  @override
  String get docEditText => 'Metni düzenle';

  @override
  String get docEditWordText => 'Word metnini düzenle';

  @override
  String get docEmptyDocument => '(Boş belge)';

  @override
  String get docEmptyParagraphHint => 'Boş paragraf — buraya metin eklenebilir';

  @override
  String get docExportAsDocx => 'DOCX olarak dışa aktar';

  @override
  String get docExportAsMarkdown => 'Markdown olarak dışa aktar';

  @override
  String get docExportAsPdf => 'PDF olarak dışa aktar';

  @override
  String get docExportCancelled => 'Dışa aktarma iptal edildi.';

  @override
  String get docExportOperation => 'Dışa aktarma';

  @override
  String docExportSaved(String fileName) {
    return 'Dışa aktarma kaydedildi: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Dışa aktarma paylaşılıyor: $fileName';
  }

  @override
  String get docExportTooltip => 'Dışa aktar';

  @override
  String get docFallbackTitle => 'Belge';

  @override
  String get docFileLoadFailed => 'Dosya yüklenemedi';

  @override
  String get docFileReplaced => 'Dosya değiştirildi';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Dosya değiştirildi: $size';
  }

  @override
  String get docFileSaved => 'Dosya kaydedildi.';

  @override
  String get docGuaranteeHint =>
      'Not: Garanti tarihi kendi bilgin/tahminindir. Uygulama senin durumunun hukuki halini bilmez — bu hukuki danışmanlık veya kontrol edilmiş bir son tarih değildir.';

  @override
  String get docGuaranteeUntilLabel => 'Garanti bitiş tarihi (kendi bilgin)';

  @override
  String get docImageCannotShow => 'Görüntü gösterilemiyor';

  @override
  String get docImageFallbackTitle => 'Görüntü';

  @override
  String get docImageMissing => 'Görüntü uygulama klasöründe eksik';

  @override
  String get docImageNotLoaded =>
      'Bu görüntü yüklenmiyor (uygulamada ağ görüntüleri yok).';

  @override
  String get docImportAnyFile =>
      'Herhangi bir dosya içe aktar (yalnızca kaydet/paylaş)';

  @override
  String get docImportFileLabel => 'Dosya içe aktar (PDF/görüntü/metin/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Dosya geçerli bir UTF-8 metin dosyası değil ve düzenlenemez.';

  @override
  String get docInvalidUtf8View =>
      'Dosya geçerli bir UTF-8 metin dosyası değil ve görüntülenemez.';

  @override
  String get docLinkCreateAction => 'Bağla';

  @override
  String get docLinkCreateTitle => 'Bağlantı oluştur';

  @override
  String get docLinkDeleteMessage =>
      'Bağlantı kaldırılacak. Belgelerin kendisi kasada kalır.';

  @override
  String get docLinkDeleteTitle => 'Bağlantı silinsin mi?';

  @override
  String get docLinkDeleteTooltip => 'Bağlantıyı sil';

  @override
  String get docLinkDeletedDocument => 'Silinmiş belge';

  @override
  String get docLinkFab => 'Bağlantı';

  @override
  String get docLinkKindLabel => 'Tür';

  @override
  String get docLinkLabelHint => 'örn. Ek No. 2';

  @override
  String get docLinkLabelOptional => 'Tanım (isteğe bağlı)';

  @override
  String get docLinkLoadFailed => 'Bağlantılar yüklenemedi';

  @override
  String get docLinkNoSecondDocument =>
      'Kasada, bu belgenin bağlanabileceği ikinci bir belge henüz yok.';

  @override
  String get docLinkRelationCancellation => 'Fesih';

  @override
  String get docLinkRelationInvoice => 'Fatura';

  @override
  String get docLinkRelationRelated => 'Diğer ilişki';

  @override
  String get docLinkRelationSupplement => 'Ek / Tamamlayıcı';

  @override
  String get docLinkTargetLabel => 'Şu belgeye işaret ediyor';

  @override
  String get docLinksEmpty =>
      'Henüz bağlantı yok.\nBu belgeyi örn. ekiyle, ilgili fesihle veya bir faturayla bağla.';

  @override
  String get docLinksIncoming => 'Şuradan işaret ediliyor';

  @override
  String get docLinksIntro =>
      'Aile ağacı, hangi belgelerin birbiriyle bağlantılı olduğunu gösterir — örn. sözleşme, ek, fesih ve fatura.';

  @override
  String get docLinksNotOpened =>
      'Bağlantılar açılmaz — uygulama tamamen çevrimdışı çalışır.';

  @override
  String get docLinksOutgoing => 'Şuna işaret ediyor';

  @override
  String get docLinksTitle => 'Sözleşme aile ağacı';

  @override
  String get docLinksTooltip => 'Sözleşme aile ağacı (bağlantılar)';

  @override
  String get docLoadFailed => 'Belge yüklenemedi';

  @override
  String get docMimeTypeLabel => 'Dosya türü';

  @override
  String get docModifiedLabel => 'Son değiştirilme';

  @override
  String get docNextPage => 'Sonraki sayfa';

  @override
  String get docNoChanges => 'Değişiklik yok.';

  @override
  String get docNoPreviewSubtitle =>
      'Dosya kasada saklanır (hash ve boyut ile) ve paylaşılabilir ya da paylaşım menüsü üzerinden başka bir uygulamada açılabilir.';

  @override
  String get docNoPreviewTitle => 'Bu dosya türü için önizleme yok';

  @override
  String get docNotFound => 'Belge bulunamadı.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'En geç fesih tarihi: $deadline (Sözleşme bitişi: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Sözleşme bitişinden önce, seçilen birimde.';

  @override
  String get docNoticePeriodLabel => 'Fesih süresi';

  @override
  String get docOcrHelper =>
      'Tam metin aramanın bulması için belgedeki metni buraya yapıştır. Otomatik metin tanıma (OCR) daha sonraki bir sürümde gelecek — uygulama bu tür işlevler için internet kullanmadığından, birlikte gelen bir model gerektirir.';

  @override
  String get docOcrLabel => 'Tanınan metin (isteğe bağlı)';

  @override
  String get docOpenInRichEditorTooltip => 'Zengin metin editöründe aç';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Sayfa $pageString / $totalString';
  }

  @override
  String get docPageRenderFailed => 'Sayfa işlenemedi';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragraf $indexString';
  }

  @override
  String get docPrevPage => 'Önceki sayfa';

  @override
  String get docPreview => 'Önizleme';

  @override
  String get docRawText => 'Ham metin';

  @override
  String get docReminderActivate => 'Hatırlatmayı etkinleştir';

  @override
  String get docReminderSubtitle =>
      'Son tarihten önce yerel bildirim (varsayılan 14 ve 3 gün önce, ayarlardan değiştirilebilir). Aynı ön sürelerle garanti ve yasal garanti tarihi için de geçerlidir.';

  @override
  String get docRichReadError => 'Zengin metin belgesi okunamadı.';

  @override
  String get docShareOpenOtherApp => 'Paylaş / başka uygulamada aç';

  @override
  String get docShow => 'Göster';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Boyut';

  @override
  String get docStatusActive => 'Aktif';

  @override
  String get docStatusArchived => 'Arşivlendi';

  @override
  String get docStatusCancelled => 'Feshedildi';

  @override
  String get docStatusHelper =>
      'Feshedilmiş ve arşivlenmiş belgeler artık hatırlatma tetiklemez.';

  @override
  String get docTableAddColumn => 'Sütun';

  @override
  String get docTableAddRow => 'Satır';

  @override
  String get docTableApply => 'Uygula';

  @override
  String get docTableCellHint => 'Hücre';

  @override
  String get docTableEditTitle => 'Tabloyu düzenle';

  @override
  String get docTableFirstRowHeader => 'İlk satır başlık satırıdır';

  @override
  String get docTableHeaderHint => 'Başlık';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. sütunu kaldır';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. satırı kaldır';
  }

  @override
  String get docTextHint => 'Belgenin metni';

  @override
  String get docTitleLabel => 'Başlık *';

  @override
  String get docTitlePlain => 'Başlık';

  @override
  String get docUnknown => 'bilinmiyor';

  @override
  String get docWarrantyUntilLabel => 'Garanti bitiş tarihi';

  @override
  String get done => 'Bitti';

  @override
  String get edit => 'Düzenle';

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
    return '$_temp0 · Her zaman tam metin alınır ve dışa aktarılır.';
  }

  @override
  String get editorConvertNote =>
      'Metin tamamen alınır ve yeni bir zengin metin belgesi olarak kaydedilir — orijinal değişmeden kalır.';

  @override
  String get editorDiscard => 'Vazgeç';

  @override
  String get editorDiscardBody => 'Belge değiştirildi ancak kaydedilmedi.';

  @override
  String get editorDiscardTitle => 'Değişiklikler iptal edilsin mi?';

  @override
  String get editorEditDocument => 'Belgeyi düzenle';

  @override
  String get editorEditTable => 'Tabloyu düzenle';

  @override
  String get editorExportDocx => 'DOCX olarak dışa aktar';

  @override
  String get editorExportMarkdown => 'Markdown olarak dışa aktar';

  @override
  String get editorExportOp => 'Dışa aktarma';

  @override
  String get editorExportPdf => 'PDF olarak dışa aktar';

  @override
  String editorExportSaved(String fileName) {
    return 'Dışa aktarma kaydedildi: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Dışa aktarma paylaşılıyor: $fileName';
  }

  @override
  String get editorExportTooltip => 'Dışa aktar';

  @override
  String get editorFontHuge => 'Çok büyük';

  @override
  String get editorFontLarge => 'Büyük';

  @override
  String get editorFontMonospace => 'Sabit genişlik';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Küçük';

  @override
  String get editorImageMissing => 'Görüntü uygulama klasöründe eksik';

  @override
  String get editorImageNotDisplayable => 'Görüntü gösterilemiyor';

  @override
  String get editorImageUnreadable => 'Görüntü okunamadı';

  @override
  String get editorInsertImage => 'Görüntü ekle';

  @override
  String get editorInsertTable => 'Tablo ekle';

  @override
  String get editorKeepEditing => 'Düzenlemeye devam et';

  @override
  String get editorLinksOffline =>
      'Bağlantılar açılmaz — uygulama tamamen çevrimdışı çalışır.';

  @override
  String get editorLoadFailed => 'Belge yüklenemedi';

  @override
  String get editorNewDocument => 'Yeni belge';

  @override
  String get editorNotRichText =>
      'Bu belge bir zengin metin belgesi değil veya silinmiş.';

  @override
  String get editorNotUtf8 =>
      'Dosya geçerli bir UTF-8 metin dosyası değil ve dönüştürülemez.';

  @override
  String get editorOpenInEditor => 'Editörde aç';

  @override
  String get editorPlaceholder => 'Metin yaz …';

  @override
  String get editorSaved => 'Belge kaydedildi.';

  @override
  String get editorSaving => 'Kaydediliyor …';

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

    return 'Tablo $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tablo okunamadı';

  @override
  String get editorTitleLabel => 'Başlık';

  @override
  String get emergencyAllergiesLabel => 'Alerjiler / intoleranslar';

  @override
  String get emergencyBloodTypeLabel => 'Kan grubu';

  @override
  String get emergencyContact1Label => 'Acil durum kişisi 1 (ad, telefon)';

  @override
  String get emergencyContact2Label => 'Acil durum kişisi 2 (ad, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Acil durum kartı — Yalnızca acil kişiler';

  @override
  String get emergencyContactsOnlyText =>
      'Paylaşmak için yalnızca adı ve iki acil durum kişisini içeren küçültülmüş bir kart oluşturur — kan grubu yok, ilaç yok, sigorta bilgisi yok.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Dışa aktarma: Yalnızca acil kişiler';

  @override
  String get emergencyInsuranceLabel => 'Sağlık sigortası';

  @override
  String get emergencyMedicationsLabel => 'İlaçlar';

  @override
  String get emergencyNameLabel => 'Ad';

  @override
  String get emergencyNotesLabel => 'Diğer notlar';

  @override
  String get emergencyPdfPreviewTab => 'PDF önizlemesi';

  @override
  String get emergencyPolicyNumberLabel => 'Sigortalı numarası';

  @override
  String get emergencySaved => 'Acil durum kartı kaydedildi.';

  @override
  String get emergencySensitiveText =>
      'Acil durum kartı sağlık verileri içerir. Cihazda kalır — PDF\'i yalnızca bilinçli olarak güvendiğin kişilerle paylaş.';

  @override
  String get emergencySensitiveTitle => 'Hassas veriler';

  @override
  String get emergencyShareContactsOnly =>
      'Yalnızca acil kişileri PDF olarak paylaş';

  @override
  String get emergencySharePdfTooltip => 'PDF\'yi paylaş';

  @override
  String get emergencyTitle => 'Acil durum kartı';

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

    return 'Yedek daha yeni bir uygulama sürümünden geliyor (Şema $backupVersionString, desteklenen: $supportedVersionString). Lütfen önce uygulamayı güncelle.';
  }

  @override
  String get errCropEmpty => 'Kırpma alanı boş.';

  @override
  String get errDocxInvalidZip => 'Dosya geçerli bir DOCX değil (ZIP bozuk).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Dosya geçerli bir DOCX değil ($entry eksik).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paragraf $indexString mevcut değil ($totalString paragraf).';
  }

  @override
  String get errDocxUnreadable => 'DOCX belgesi okunamadı.';

  @override
  String get errDocxValidationCountChanged =>
      'Doğrulama başarısız: Paragraf sayısı değişti.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Doğrulama başarısız: Paragraf $indexString doğru yazılmadı.';
  }

  @override
  String get errElementOutsidePage => 'Bir öğe sayfanın dışında bulunuyor.';

  @override
  String get errElementSizeInvalid => 'Bir öğenin geçerli bir boyutu yok.';

  @override
  String get errFontSizePositive => 'Yazı tipi boyutu 0\'dan büyük olmalıdır.';

  @override
  String get errHandoverNotSigned => 'Bu teslim imzalanmamış.';

  @override
  String get errImageAspectInvalid => 'Görüntünün en-boy oranı geçersiz.';

  @override
  String get errImageUnreadable =>
      'Görüntü okunamadı (bilinmeyen veya bozuk format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bütünlük kontrolü başarısız: $countString fotoğraf kaydedilmiş hash ile uyuşmuyor. Tutanak imzalanmayacak.';
  }

  @override
  String get errLinkCycle =>
      'Bu bağlantı, sözleşme ağacında bir döngü oluşturacağı için reddedildi.';

  @override
  String get errLinkDocumentsMissing =>
      'Bağlantının her iki belgesi de kasada mevcut olmalıdır.';

  @override
  String get errLinkDuplicate => 'Bu bağlantı zaten mevcut.';

  @override
  String get errLinkSelfReference => 'Bir belge kendisine referans veremez.';

  @override
  String get errLinkUnknownRelation => 'Bilinmeyen bağlantı türü.';

  @override
  String get errMergeMinTwo => 'Birleştirmek için en az 2 PDF gerekir.';

  @override
  String get errNoPagesToMerge => 'Birleştirilecek sayfa yok.';

  @override
  String get errNoRedactAreas => 'Karartma alanı belirtilmedi.';

  @override
  String get errPageSizeInvalid => 'Sayfa boyutu geçersiz.';

  @override
  String get errPasswordTooShort =>
      'Parola en az 10 karakter uzunluğunda olmalıdır.';

  @override
  String get errSelectArea => 'Lütfen en az bir alan seç.';

  @override
  String get errSelectObjects => 'Lütfen en az bir nesne seç.';

  @override
  String get errSignatureNameRequired => 'Lütfen imza için bir ad belirt.';

  @override
  String get errVaultAuth => 'Parola yanlış veya dosya bozuk.';

  @override
  String get errVaultChecksumMismatch =>
      'Yedek içeriğinin sağlama toplamı uyuşmuyor.';

  @override
  String get errVaultContentDamaged => 'Yedek içeriği bozuk.';

  @override
  String get errVaultFileTooShort => 'Dosya bir .utvault yedeği için çok kısa.';

  @override
  String get errVaultHeaderDamaged => 'Yedek başlığı bozuk.';

  @override
  String get errVaultInvalidFile => 'Geçerli bir .utvault dosyası değil.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Bilinmeyen format sürümü $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Bilinmeyen KDF yöntemi: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Kariyer ve Başvuru';

  @override
  String get galleryAreaHousing => 'Konut ve Teslim';

  @override
  String get galleryAreaLegal => 'Hukuk ve Vekaletnameler';

  @override
  String get galleryAreaMoney => 'Para ve İş';

  @override
  String get galleryAreaMoving => 'Taşınma';

  @override
  String get galleryAreaOther => 'Diğer';

  @override
  String get galleryAreaPrivate => 'Özel ve Kutlamalar';

  @override
  String get galleryAreaTerminations => 'Fesihler';

  @override
  String get galleryAreaWork => 'İş ve Organizasyon';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '“$title” silinecek. Kasada zaten kaydedilmiş bir PDF orada korunur.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Belge silinsin mi?';

  @override
  String get galleryDeleteDocumentTooltip => 'Belgeyi sil';

  @override
  String get galleryDeleteDraftTitle => 'Taslak silinsin mi?';

  @override
  String get galleryDeleteDraftTooltip => 'Taslağı sil';

  @override
  String galleryDeletePackageMessage(String title) {
    return '“$title” kaldırılacak. Kaydedilmiş taslaklar korunur, ancak paket olmadan artık açılamazlar.';
  }

  @override
  String get galleryDeletePackageTitle => 'Paket silinsin mi?';

  @override
  String get galleryDeletePackageTooltip => 'İçe aktarılan paketi sil';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tasarım',
      one: '1 tasarım',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Tasarım: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Belge silindi.';

  @override
  String get galleryHtmlTemplate => 'HTML şablonu';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF kasada';

  @override
  String get galleryImportRejected => 'İçe aktarma reddedildi';

  @override
  String galleryImportSuccess(String title) {
    return '“$title” şablonu içe aktarıldı ve kontrol edildi.';
  }

  @override
  String get galleryImportZip => 'Kendi şablon paketini içe aktar (ZIP)';

  @override
  String get galleryImportedPackage => 'İçe aktarılan paket';

  @override
  String get galleryInVaultSuffix => ' · kasaya kaydedildi';

  @override
  String get galleryIntro =>
      'Önce bir tasarım seç, sonra formu doldur — metin bundan sonra serbestçe düzenlenebilir. Her şey bu cihazda çevrimdışı kalır. HTML rozetli kayıtlar, yerel HTML motorunun şablonlarıdır (form, doğrudan düzenleme ve siyah-beyaz baskı modu).';

  @override
  String get galleryLoadError => 'Yükleme hatası';

  @override
  String get galleryLoadFailed => 'Şablonlar yüklenemedi';

  @override
  String get galleryMyDocuments => 'Belgelerim';

  @override
  String get galleryMyHtmlDrafts => 'HTML taslaklarım';

  @override
  String get galleryNoDocuments =>
      'Henüz belge yok. İlkini oluşturmak için yukarıdan bir şablon seç.';

  @override
  String get galleryTitle => 'Şablonlar ve Tasarımlar';

  @override
  String get handoverAddressLabel => 'Evin adresi *';

  @override
  String get handoverAddressRequired => 'Lütfen adres gir';

  @override
  String get handoverClose => 'Kapat';

  @override
  String get handoverCompareBanner =>
      'Rapor, giriş tesliminin odalarını ve kusurlarını bu çıkış teslimiyle karşılaştırır ve yeni kusurların onarım maliyetlerini depozitoya mahsup eder (defter, Depozito alanı).';

  @override
  String get handoverCompareFailed => 'Karşılaştırma başarısız oldu';

  @override
  String get handoverCompareNoMoveIn =>
      'Bu çıkış teslimi için giriş teslimi bulunamadı (aynı taşınma veya aynı adres). Lütfen önce giriş teslimini kaydet.';

  @override
  String get handoverCompareSubtitle =>
      'Girişi çıkışla karşılaştır, onarım maliyetlerini depozitoya mahsup et (PDF)';

  @override
  String get handoverCompareTitle => 'Karşılaştırma + Depozito';

  @override
  String get handoverDateLabel => 'Teslim tarihi';

  @override
  String handoverDeleteMessage(String address) {
    return '“$address” teslimi; tüm odaları, kusurları, fotoğrafları, sayaç okuma değerleri ve anahtarlarıyla birlikte kalıcı olarak silinecek. Bu geri alınamaz.';
  }

  @override
  String get handoverDeleteTitle => 'Teslim silinsin mi?';

  @override
  String get handoverDepositSubtitle =>
      'Tutar, ödeme/iade durumu, kendi son tarihlerin ve bağlı belgeler';

  @override
  String get handoverDeviationsText =>
      'Bu bileşenler artık imza anındaki durumla uyuşmuyor. Konuma atlamak için bir bileşene dokun:';

  @override
  String get handoverDeviationsTitle => 'Fark bulundu';

  @override
  String get handoverEditTitle => 'Teslimi düzenle';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nDeğişiklikler yalnızca yeni sürüm olarak mümkündür.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Tür, miktar, etiket, teslim edildi evet/hayır';

  @override
  String get handoverLandlordLabel => 'Ev sahibi';

  @override
  String get handoverLandlordSubtitle =>
      'Bürgeramt\'ta kayıt için tek taraflı onay, tutanak verilerinden önceden doldurulmuş (PDF)';

  @override
  String get handoverLandlordTitle => 'Ev sahibinin ikamet onayı';

  @override
  String get handoverLedgerSubtitle =>
      'Yerel defter — hesap gerekmez, IBAN gerekmez';

  @override
  String get handoverLedgerTitle => 'Depozito ve Kira';

  @override
  String get handoverListEmpty =>
      'Henüz teslim yok.\nİlk teslimini oluştur — odalar, sayaçlar ve anahtarlar adım adım kaydedilir.';

  @override
  String get handoverListTitle => 'Teslimler';

  @override
  String get handoverLockedText =>
      'Bu teslim artık değiştirilemez. Düzeltmeler için lütfen yeni bir sürüm oluştur.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Tüm teslimlerde sayaç başına okumalar, tüketim farkları ve grafik ile';

  @override
  String get handoverMetersSubtitle =>
      'Elektrik, gaz, su, ısıtma — tutarlılık kontrolü ile';

  @override
  String get handoverMoveIn => 'Taşınma (giriş)';

  @override
  String get handoverMoveOut => 'Taşınma (çıkış)';

  @override
  String get handoverNew => 'Teslim';

  @override
  String get handoverNewTitle => 'Yeni teslim';

  @override
  String get handoverNewVersionSubtitle =>
      'Tüm içerikleri yeni, düzenlenebilir bir teslime kopyalar; eski sürüm değişmeden kalır.';

  @override
  String get handoverNewVersionTitle => 'Yeni sürüm oluştur';

  @override
  String get handoverNoAddress => '(adres yok)';

  @override
  String get handoverNoHandoverYet => 'Henüz teslim yok.';

  @override
  String get handoverNoPreset => 'Ön ayar yok — standart odalar';

  @override
  String get handoverNotFound => 'Teslim bulunamadı.';

  @override
  String get handoverNotesLabel => 'Notlar';

  @override
  String get handoverOpenHtmlTemplate =>
      'HTML şablonu olarak aç (S/B dışa aktarma ile)';

  @override
  String get handoverOpenStatus => 'açık';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dikkat: $countString fotoğraf kaydedilmiş hash ile uyuşmuyor veya eksik.',
      one: 'Dikkat: 1 fotoğraf kaydedilmiş hash ile uyuşmuyor veya eksik.',
    );
    return '$_temp0 Tutanak bu haliyle değişmemiş sayılamaz.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Bu teslim imzalandı ve kilitlendi. Şablon yeni bir belge oluşturur; orijinal değişmeden kalır.';

  @override
  String get handoverPdfRecheck => 'Tekrar kontrol et';

  @override
  String get handoverPdfSubtitle =>
      'Oluştur, kontrol et ve paylaş (hash zinciri ile)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Teslim tutanağı – $address';
  }

  @override
  String get handoverPdfTitle => 'Tutanak PDF\'i';

  @override
  String get handoverPdfUnsignedBanner =>
      'Bu teslim henüz imzalanmadı. PDF „imzalanmadı“ gösterir ve hash zinciri içermez.';

  @override
  String get handoverPresetAdd => 'Ön ayar';

  @override
  String get handoverPresetChooseHandover => 'Teslim seç';

  @override
  String get handoverPresetCreate => 'Oluştur';

  @override
  String get handoverPresetCreateTitle => 'Ön ayar oluştur';

  @override
  String handoverPresetCreated(String name) {
    return '“$name” ön ayarı oluşturuldu.';
  }

  @override
  String get handoverPresetDefaultName => 'Ön ayar';

  @override
  String handoverPresetDeleteMessage(String name) {
    return '“$name” ön ayarı silinecek. Zaten oluşturulmuş teslimler değişmeden kalır.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Ön ayar silinsin mi?';

  @override
  String get handoverPresetEditTitle => 'Ön ayarı düzenle';

  @override
  String get handoverPresetFromHandover => 'Teslimden oluştur';

  @override
  String get handoverPresetFromSubtitle =>
      'Bir teslimin odalarını ve sayaçlarını al';

  @override
  String get handoverPresetHelper =>
      'Yeni teslimin odalarını ve sayaçlarını önceden doldurur';

  @override
  String get handoverPresetLabel => 'Ev ön ayarı (isteğe bağlı)';

  @override
  String get handoverPresetManual => 'Elle oluştur';

  @override
  String get handoverPresetManualSubtitle => 'Ad ve odaları gir';

  @override
  String get handoverPresetMetersKept =>
      'Ön ayarın sayaçları korunur. Sayaçları en kolay „Teslimden oluştur“ ile değiştirirsin.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayaç',
      one: '1 sayaç',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Ön ayar: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Ön ayarın adı';

  @override
  String get handoverPresetNameRequired => 'Lütfen bir ad gir.';

  @override
  String get handoverPresetNameStarLabel => 'Ad *';

  @override
  String get handoverPresetNameTitle => 'Ön ayarı adlandır';

  @override
  String get handoverPresetRoomsHint => 'Mutfak\nBanyo\nKoridor';

  @override
  String get handoverPresetRoomsLabel => 'Odalar (satır başına bir tane)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oda',
      one: '1 oda',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Henüz ön ayar yok.\nBir ön ayar oluştur veya mevcut bir teslimden bir tane oluştur — yeni teslimler böylece tek dokunuşla önceden doldurulur.';

  @override
  String get handoverPresetsTitle => 'Ev ön ayarları';

  @override
  String get handoverRoomsSubtitle =>
      'Oda oda kontrol et, kusurları fotoğraflarla kaydet';

  @override
  String get handoverSaving => 'Kaydediliyor …';

  @override
  String get handoverSignedLocked => 'İmzalandı ve kilitlendi';

  @override
  String get handoverSignedStatus => 'imzalandı';

  @override
  String get handoverTenantLabel => 'Kiracı';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Kiracı: $tenant · Ev sahibi: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Bu evin tüm kusurlarının giriş ve çıkış boyunca kanıt geçmişi';

  @override
  String get handoverTitle => 'Teslim';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Fark bulundu: Kaydedilen veriler artık tutanak hash\'i ile uyuşmuyor. Bu teslim için bileşen hash\'leri yok (eski kayıt), bu nedenle konum daha kesin belirlenemez.';

  @override
  String get handoverVerifyOperation => 'Kontrol';

  @override
  String get handoverVerifySubtitle =>
      'Hash zincirini ve fotoğraf hash\'lerini yeniden hesapla ve karşılaştır';

  @override
  String get handoverVerifySuccess =>
      'Kontrol başarılı: Hash zinciri uyuşuyor.';

  @override
  String get handoverVerifyTitle => 'Tutanağı kontrol et';

  @override
  String get healthAuditFailedFallback => 'Denetim çalıştırılamadı.';

  @override
  String get healthDeleteAction => 'Sil …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Veritabanı kaydı olmayan $countString dosya kalıcı olarak silinecek:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nBu geri alınamaz.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… ve $countString tane daha';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Dosyaları önce listeler ve yalnızca iletişim kutusunda açıkça onayladıktan sonra siler.';

  @override
  String get healthDeleteOrphansTitle => 'Sahipsiz dosyalar silinsin mi?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sahipsiz dosyaları sil ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Kalıcı olarak sil';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sahipsiz dosya silindi.',
      one: '1 sahipsiz dosya silindi.',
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

    return '$deletedString silindi, $failedString silinemedi.';
  }

  @override
  String get healthNoResult => 'Denetim sonucu yok.';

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

    return '$okString OK · $warningsString uyarı · $errorsString hata. Denetim salt okunurdur ve hiçbir şeyi değiştirmez.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Genel sonuç: $label';
  }

  @override
  String get healthRepairNote =>
      'Yalnızca senin açık işleminle — denetimin kendisi hiçbir şeyi onarmaz veya silmez.';

  @override
  String get healthRepairSection => 'Onarım işlemleri';

  @override
  String get healthRerunTooltip => 'Denetimi yeniden çalıştır';

  @override
  String get healthRescheduleAction => 'Yeniden planla';

  @override
  String get healthRescheduleFailedFallback =>
      'Hatırlatmalar yeniden planlanamadı. Lütfen tekrar dene.';

  @override
  String get healthRescheduleSubtitle =>
      'Tüm hatırlatmaları mevcut verilerden yeniden planlar (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Hatırlatmalar yeniden planlandı. Not: Bildirim eklentisi hataları, hatırlatma senkronizasyonu tarafından dahili olarak kaydedilir ve istisna olarak iletilmez — bu nedenle sessiz bir eklenti hatası burada tek tek gösterilemez.';

  @override
  String get healthRescheduleTitle => 'Hatırlatmaları yeniden planla';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Uyarı';

  @override
  String get healthTitle => 'Sağlık ve Koruma Denetimi';

  @override
  String get htmlAddRow => 'Satır ekle';

  @override
  String get htmlBack => 'Geri';

  @override
  String get htmlBlockDivider => 'Ayırıcı çizgi';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Başlık $levelString';
  }

  @override
  String get htmlBlockList => 'Liste';

  @override
  String get htmlBlockNotEditable =>
      'Bu blok türü formda korunur ve burada yalnızca taşınabilir veya silinebilir.';

  @override
  String get htmlBlockPageBreak => 'Sayfa sonu';

  @override
  String get htmlBlockParagraph => 'Paragraf';

  @override
  String get htmlBlockSignature => 'İmza';

  @override
  String get htmlBlockTable => 'Tablo';

  @override
  String get htmlBlocksStale =>
      'Form değiştirildi. Aşağıdaki bloklar hâlâ eski durumda.';

  @override
  String get htmlBwDescription =>
      'Katı siyah-beyaz: Metin saf siyah, alanlar beyaz (tablo başlıkları açık gri), çizgiler siyah — temiz çıktı ve elle doldurma için.';

  @override
  String get htmlBwMode => 'Siyah-beyaz (baskı)';

  @override
  String get htmlChangeKindChanged => 'değiştirildi';

  @override
  String get htmlChangeKindNew => 'yeni';

  @override
  String get htmlChangeKindRemoved => 'kaldırıldı';

  @override
  String get htmlClose => 'Kapat';

  @override
  String get htmlColorDescription =>
      'Şablonun tasarımındaki gibi renkli önizleme. S/B yazıcılardaki çıktılar için siyah-beyaz modu değerlidir.';

  @override
  String get htmlColorMode => 'Renk';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Sütun $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Lütfen tamamla';

  @override
  String get htmlCreate => 'Oluştur';

  @override
  String get htmlDateFormatHint => 'GG.AA.YYYY';

  @override
  String get htmlDeleteBlock => 'Bloğu sil';

  @override
  String get htmlDeleteRow => 'Satırı sil';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Metin bloğu $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Bu taslak, boş şablondan farklıdır:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Şablona göre değişiklikler';

  @override
  String get htmlDirectHint =>
      'Metnini değiştirmek için bir bloğa dokun. Başlıklar paragraflara dönüştürülebilir ve tersi de mümkündür; bloklar taşınabilir, silinebilir ve yeniden eklenebilir.';

  @override
  String get htmlDocumentTitleLabel => 'Belgenin başlığı';

  @override
  String get htmlDraftNotFound => 'Bu taslak bulunamadı.';

  @override
  String get htmlDraftSaved => 'Taslak kaydedildi.';

  @override
  String get htmlEditListTitle => 'Listeyi düzenle';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. satırı düzenle';
  }

  @override
  String get htmlEditTableTitle => 'Tabloyu düzenle';

  @override
  String get htmlEditTextTitle => 'Metni düzenle';

  @override
  String get htmlExportAnyway => 'Yine de dışa aktar';

  @override
  String get htmlInsertBlock => 'Blok ekle';

  @override
  String get htmlKindLabel => 'Tür';

  @override
  String get htmlLegalHint =>
      'Bu uygulamanın ifade yardımı — hukuki danışmanlık değildir. Son tarihler ve şekil şartları sözleşme ve yasadan doğar.';

  @override
  String get htmlListHint => 'Satır başına bir madde';

  @override
  String htmlLoadFailed(String error) {
    return 'Şablon yüklenemedi.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDF dışa aktar (SAF)';

  @override
  String get htmlMenuPortfolio => 'Başvuru dosyası oluştur';

  @override
  String get htmlMenuPreview => 'PDF önizlemesi';

  @override
  String get htmlMenuShare => 'PDF\'yi paylaş';

  @override
  String get htmlMenuVault => 'PDF\'i kasaya kaydet';

  @override
  String get htmlModeDesign => 'Tasarım ve S/B';

  @override
  String get htmlModeDirect => 'Doğrudan';

  @override
  String get htmlModeForm => 'Form';

  @override
  String get htmlMoveDown => 'Aşağı taşı';

  @override
  String get htmlMoveUp => 'Yukarı taşı';

  @override
  String get htmlNewHeading => 'Yeni başlık';

  @override
  String get htmlNewParagraph => 'Yeni paragraf';

  @override
  String get htmlNoRows => 'Henüz satır yok.';

  @override
  String get htmlNoSignatureHint =>
      'Kaydedilmiş imza yok — bir çizgi basılacak. İmzaları kasada yönetirsin.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Bu şablon, bu taslağın son kaydedilmesinden bu yana değişti$versions. Taslağın değişmeden kalır — şablonun yeni veya değişen alanları burada görünmeyebilir. Kaydetmek bu notu sıfırlar.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (Taslak: Sürüm $draftVersion, Şablon: Sürüm $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Tarih seç';

  @override
  String get htmlPortfolioBuildTitle => 'Başvuru dosyası oluştur';

  @override
  String get htmlPortfolioBuilding => 'Oluşturuluyor …';

  @override
  String get htmlPortfolioCertificates => 'Kasadan sertifikalar';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Ön yazı (taslak)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Kapak sayfası (taslak)';

  @override
  String get htmlPortfolioCreate => 'Dosya oluştur';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Dosya kasada ($pagesString sayfa):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Başvuru dosyası oluşturuldu';

  @override
  String get htmlPortfolioImage => 'Görüntü';

  @override
  String get htmlPortfolioIntro =>
      'Sıra: Kapak sayfası, ön yazı, bu özgeçmiş, ardından sertifikalar. Sertifikalar PDF sayfaları (metin korunur) veya görüntü sayfaları olarak alınır — diğer formatlar (örn. DOCX) gömülemez ve seçimde yer almaz.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Seçim yüklenemedi.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Kasada PDF veya görüntü belgesi yok.';

  @override
  String get htmlPortfolioNone => '— hiçbiri —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString sayfa',
      one: '• $label — 1 sayfa',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nAlınmadı:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return '“$id” şablonu eksik.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Başvuru dosyası — $title';
  }

  @override
  String get htmlRegenerate => 'Yeniden oluştur';

  @override
  String get htmlRow => 'Satır';

  @override
  String get htmlSaveDraftTooltip => 'Taslağı kaydet';

  @override
  String get htmlSignatureHint => 'Kaydedilmiş imza seç veya çizgi bas.';

  @override
  String get htmlSignatureLineOption => 'Çizgi (imza görüntüsü yok)';

  @override
  String get htmlStayHere => 'Burada kal';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Başlık: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Şablon bulunamadı.';

  @override
  String get htmlTemplateTitle => 'Şablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return '“$id” şablonu artık mevcut değil.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Şablon notları: $warnings';
  }

  @override
  String get htmlTextLabel => 'Metin';

  @override
  String get htmlUnderstood => 'Anlaşıldı';

  @override
  String get htmlVaultSavedText =>
      'PDF artık kasada ve oradaki PDF araçlarıyla düzenlenmeye devam edilebilir (birleştir, imzala, sayfaları yönet, karart).';

  @override
  String get htmlVaultSavedTitle => 'Kasaya kaydedildi';

  @override
  String get htmlViewInVault => 'Kasada görüntüle';

  @override
  String get imageApplyCrop => 'Kırpmayı uygula';

  @override
  String get imageClearStrokes => 'Çizgileri sil';

  @override
  String get imageCrop => 'Kırp';

  @override
  String get imageDoneSave => 'Bitti — kaydet';

  @override
  String get imageDragHint => 'Alanı parmağınla veya fareyle sürükleyerek çiz.';

  @override
  String get imageDraw => 'Çiz';

  @override
  String get imageDrawHint =>
      'Parmağınla veya fareyle görüntünün üzerinde çiz (kırmızı).';

  @override
  String get imageEditTitle => 'Görüntüyü düzenle';

  @override
  String get imageLoadFailed => 'Görüntü yüklenemedi';

  @override
  String get imageNoChanges => 'Değişiklik yok.';

  @override
  String get imageReplace => 'Değiştir';

  @override
  String get imageReplaced => 'Görüntü değiştirildi.';

  @override
  String get imageRotate => 'Döndür';

  @override
  String get imageSaveAsNew => 'Yeni dosya olarak kaydet';

  @override
  String get imageSaveBody =>
      'Yeni dosya olarak kaydetmek, kasada yeni bir belge oluşturur ve orijinal değişmeden kalır. Değiştirmek, orijinali geri alınamaz şekilde üzerine yazar.';

  @override
  String get imageSaveTitle => 'Düzenlenen görüntüyü kaydet';

  @override
  String get imageSavedAsNew => 'Yeni belge olarak kaydedildi.';

  @override
  String get imageSaving => 'Kaydediliyor …';

  @override
  String get imageStrokeLabel => 'Çizgi:';

  @override
  String get imageStrokeMedium => 'Orta';

  @override
  String get imageStrokeThick => 'Kalın';

  @override
  String get imageStrokeThin => 'İnce';

  @override
  String imageTitleEdited(String title) {
    return '$title (düzenlendi)';
  }

  @override
  String get inventoryCsvExported => 'CSV dışa aktarıldı.';

  @override
  String get inventoryCsvTooltip => 'CSV olarak dışa aktar';

  @override
  String get inventoryExportCancelled => 'Dışa aktarma iptal edildi.';

  @override
  String get inventoryHtmlTooltip =>
      'HTML şablonu olarak aç (envanter ve kontrol listesi, S/B baskı)';

  @override
  String inventoryIntro(String title) {
    return '“$title” envanteri, tahmini değerlerle — ev eşyası veya taşınma sigortası için. Değerler senin tahminlerindir, bir değerleme değildir.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eşya',
      one: '1 eşya',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'yükleniyor …';

  @override
  String get inventoryNoBoxes => 'Koli yok.';

  @override
  String get inventoryOverview => 'Genel bakış';

  @override
  String get inventoryPdfPreview => 'PDF önizlemesi';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Envanter ve Kontrol Listesi – $title';
  }

  @override
  String get inventoryTitle => 'Sigorta envanteri';

  @override
  String get keysAdd => 'Anahtar';

  @override
  String get keysAddTitle => 'Anahtar ekle';

  @override
  String get keysAllHandedOver =>
      'Tüm anahtarlar teslim edildi olarak işaretli — sonradan teslim edilecek anahtar yok.';

  @override
  String keysDeleteMessage(String type) {
    return '“$type” kaydı silinecek.';
  }

  @override
  String get keysDeleteTitle => 'Anahtar kaydı silinsin mi?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Anahtar sonradan teslimi – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Eksik (teslim edilmemiş) anahtarları sonradan teslim olarak belgele (HTML şablonu, PDF)';

  @override
  String get keysDeliveryTitle => 'Sonradan teslimi belgele';

  @override
  String get keysEmpty => 'Henüz anahtar kaydedilmedi.';

  @override
  String get keysHandedOver => 'teslim edildi';

  @override
  String get keysHandedOverLabel => 'Teslim edildi';

  @override
  String get keysLabelLabel => 'Etiket';

  @override
  String get keysNoLabel => 'etiketsiz';

  @override
  String get keysNotHandedOver => 'teslim edilmedi';

  @override
  String get keysQuantityLabel => 'Miktar';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Anahtar makbuzu – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Teslim edilen anahtarlar için önceden doldurulmuş makbuz (HTML şablonu, PDF)';

  @override
  String get keysReceiptTitle => 'Anahtar makbuzu oluştur';

  @override
  String get keysTitle => 'Anahtar listesi';

  @override
  String get keysTypeLabel => 'Anahtar türü';

  @override
  String get labelsDecreaseStartTooltip => 'Başlangıç konumunu azalt';

  @override
  String get labelsIncreaseStartTooltip => 'Başlangıç konumunu artır';

  @override
  String get labelsLayoutCompact => 'Kompakt (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Düzen:';

  @override
  String get labelsLayoutLarge => 'Büyük (2 × 4)';

  @override
  String get labelsLayoutList => 'Liste A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İlk sayfanın başında $countString etiket boş kalır.',
      one: 'İlk sayfanın başında 1 etiket boş kalır.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Kalan sayfa: Baskı şu etiketten başlar';

  @override
  String get labelsListLayoutNote =>
      'Liste düzeninde sabit etiket konumları yoktur — başlangıç konumu orada uygulanmaz.';

  @override
  String get labelsNewSheetNote => 'Yeni sayfa: Baskı ilk etiketten başlar.';

  @override
  String get labelsNoneUnprinted =>
      'Basılmamış etiket yok. Tüm etiketleri yeniden basmak için anahtarı kapat.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Sayfada $totalString koliden $includedString tanesi';
  }

  @override
  String get labelsOnlyUnprinted => 'Yalnızca henüz basılmamış etiketler';

  @override
  String get labelsShareButton => 'Paylaş';

  @override
  String get labelsShareSubject => 'QR etiketleri';

  @override
  String get labelsSheetSaved => 'Etiket sayfası kaydedildi.';

  @override
  String get labelsSheetShared => 'Etiket sayfası paylaşıldı.';

  @override
  String get labelsTitle => 'QR etiket sayfası';

  @override
  String get landlordAddressLabel => 'Evin adresi *';

  @override
  String landlordDocTitle(String address) {
    return 'Ev sahibinin ikamet onayı $address';
  }

  @override
  String get landlordFillAll =>
      'Lütfen tüm bilgileri doldur — önizleme o zaman burada görünür.';

  @override
  String get landlordLandlordLabel => 'Ev sahibi (kiraya veren) *';

  @override
  String get landlordMoveInDateLabel => 'Taşınma tarihi';

  @override
  String get landlordSaveToVault => 'Kasaya kaydet';

  @override
  String get landlordSavedToVault => 'PDF kasaya kaydedildi.';

  @override
  String get landlordSaving => 'Kaydediliyor …';

  @override
  String get landlordTenantLabel => 'Taşınan kişi (kiracı) *';

  @override
  String get ledgerAdd => 'Kayıt';

  @override
  String get ledgerAmountLabel => 'Tutar';

  @override
  String get ledgerBalance => 'Bakiye';

  @override
  String get ledgerDateLabel => 'Tarih';

  @override
  String ledgerDeleteMessage(String title) {
    return '“$title” kaydı silinecek.';
  }

  @override
  String get ledgerDeleteTitle => 'Kayıt silinsin mi?';

  @override
  String get ledgerDeposit => 'Depozito';

  @override
  String get ledgerEmpty =>
      'Kayıt yok. Depozito ve kira ödemelerini buraya kaydet — teslim tutanağında görünürler.';

  @override
  String get ledgerEntryTitle => 'Defter kaydı';

  @override
  String get ledgerExpense => 'Gider';

  @override
  String get ledgerIncoming => 'Gelir';

  @override
  String get ledgerInvalidAmount => 'Lütfen geçerli bir tutar gir.';

  @override
  String get ledgerLocalNote =>
      'Depozito ve kira için tamamen yerel kasa defteri. Ödeme yapılmaz ve IBAN gerekmez.';

  @override
  String get ledgerNoteLabel => 'Not';

  @override
  String get ledgerRent => 'Kira';

  @override
  String get ledgerTitleLabel => 'Tanım *';

  @override
  String get legalBackupText =>
      'Yedekler AES-256-GCM ile şifrelenir; anahtar, parolandan PBKDF2 (210.000 yineleme) ile türetilir. Parola kurtarma yoktur: Parola kaybolursa yedek de kaybolur.';

  @override
  String get legalBackupTitle => 'Yedek ve parola';

  @override
  String get legalDeadlinesText =>
      'Tüm son tarihler (örn. Bürgeramt\'ta adres değişikliği, fesih süreleri, posta yönlendirme talebi) bağlayıcı olmayan yönlendirici değerlerdir. Yasal süreler yere, sözleşmeye ve duruma göre değişebilir — yerel olarak ve sözleşmede kontrol et. Uygulama hukuki danışmanlık vermez.';

  @override
  String get legalDeadlinesTitle =>
      'Kontrol listesi, belgeler ve aboneliklerdeki son tarihler';

  @override
  String get legalDepositRentText =>
      'Depozito ve kira defteri tamamen özel, yerel bir kayıttır. Uygulama üzerinden ödeme yapılmaz, IBAN gerekmez ve hiçbir ödeme hizmeti entegre edilmemiştir.';

  @override
  String get legalDepositRentTitle => 'Depozito ve kira';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nKısa form (her tutanak PDF\'inde): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Teslim tutanağı ve imzalar';

  @override
  String get legalHashChainText =>
      'İmzalanan her tutanak bir SHA-256 hash zinciri içerir. Bu, kaydedilen verilerde sonradan yapılan değişiklikleri fark edilebilir kılar (uygulamada kontrol mümkündür). Değişiklikleri engellemez ve noter ya da resmi işlemlerin yerini tutmaz.';

  @override
  String get legalHashChainTitle => 'Hash zinciri';

  @override
  String get legalInventoryText =>
      'Envantere girilen değerler kullanıcının tahminleridir. Bunlar bir değerleme veya bir sigorta taahhüdü değildir.';

  @override
  String get legalInventoryTitle => 'Sigorta envanteri ve tahmini değerler';

  @override
  String get legalPrivacyText =>
      'UmzugTresor veri toplamaz, sunucu işletmez, üçüncü taraf SDK\'ları entegre etmez ve internet veya ağ durumu iznine sahip değildir. Tüm veriler cihazda yerel olarak kalır. Dışa aktarmalar yalnızca sen bunları sistem iletişim kutusuyla aktif olarak kaydettiğinde veya paylaştığında gerçekleşir. Tam gizlilik bildirimi projede docs/privacy-policy.html olarak bulunur.';

  @override
  String get legalPrivacyTitle => 'Gizlilik';

  @override
  String get legalRedactionText =>
      'Karartma raster tabanlı çalışır: Sayfa görüntü olarak işlenir, seçilen alanlar piksel olarak karartılır ve sonuç, metin katmanı olmayan yeni bir PDF olur. Karartılan içerik sonuçta yer almaz. Orijinal cihazda değişmeden kalır — paylaşmadan önce her zaman sonucu kontrol et ve yanlışlıkla orijinali asla paylaşma.';

  @override
  String get legalRedactionTitle => 'PDF karartma';

  @override
  String get legalRemindersText =>
      'Hatırlatmalar, kesin olmayan alarmlarla yerel olarak planlanır (saat 09:00 civarı). Cihaz üreticisine ve pil optimizasyonuna bağlı olarak gecikebilirler. Kritik son tarihler için ayrıca kendi alarmını kur.';

  @override
  String get legalRemindersTitle => 'Hatırlatmalar';

  @override
  String get legalTitle => 'Yasal Bilgiler ve Notlar';

  @override
  String get metersAdd => 'Sayaç';

  @override
  String get metersAddTitle => 'Sayaç okuma değeri ekle';

  @override
  String get metersCheckTitle => 'Sayaç okuma değerini kontrol et';

  @override
  String get metersConfirmValue => 'Değer doğru — kaydet';

  @override
  String get metersCourseEmpty =>
      'Bu evin teslimlerinde henüz sayaç okuma değeri yok.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Başlangıç değeri';

  @override
  String get metersCourseTitle => 'Sayaç geçmişi';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Toplam $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Yeni değer *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Yeni değer ($current), eski değerden ($previous) DAHA DÜŞÜK. Bu olağandışıdır ve bir okuma veya giriş hatasına işaret edebilir.\n\nYalnızca değer gerçekten doğruysa kaydet (örn. sayaç değişimi). Onaylanan uyarı tutanakta gösterilir.';
  }

  @override
  String metersDeleteMessage(String type) {
    return '$type için sayaç okuma değeri silinecek.';
  }

  @override
  String get metersDeleteTitle => 'Sayaç okuma değeri silinsin mi?';

  @override
  String get metersEditTitle => 'Sayaç okuma değerini düzenle';

  @override
  String get metersEmpty => 'Henüz sayaç okuma değeri kaydedilmedi.';

  @override
  String get metersInvalidReading =>
      'Lütfen geçerli bir yeni sayaç okuma değeri gir.';

  @override
  String get metersNoPhoto => 'Fotoğraf yok';

  @override
  String get metersNumberLabel => 'Sayaç numarası';

  @override
  String metersNumberSuffix(String number) {
    return 'No. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Eski: $old · Yeni: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotoğraf';

  @override
  String get metersPhotoPresent => 'Fotoğraf mevcut';

  @override
  String get metersPreviousLabel => 'Eski değer (isteğe bağlı)';

  @override
  String get metersTitle => 'Sayaç okuma değerleri';

  @override
  String get metersTypeElectricity => 'Elektrik';

  @override
  String get metersTypeGas => 'Gaz';

  @override
  String get metersTypeHeating => 'Isıtma';

  @override
  String get metersTypeLabel => 'Sayaç türü';

  @override
  String get metersTypeOther => 'Diğer';

  @override
  String get metersTypeWaterCold => 'Soğuk su';

  @override
  String get metersTypeWaterWarm => 'Sıcak su';

  @override
  String get metersUnitLabel => 'Birim';

  @override
  String get metersWarningLine => '⚠ Uyarı onaylandı';

  @override
  String get moneyEnterAmount => 'Lütfen tutar gir';

  @override
  String get moneyInvalidAmount => 'Geçerli bir tutar değil (örn. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Tutar negatif olamaz';

  @override
  String get moreAboutText =>
      'Önce çevrimdışı · hesap yok · reklam yok · takip yok. Tüm veriler bu cihazda kalır; uygulama interneti yalnızca güncelleme kontrolü için kullanır.';

  @override
  String get moreBackupSubtitle =>
      'Şifreli .utvault yedeği oluştur veya geri yükle';

  @override
  String get moreLegalSubtitle => 'Sorumluluk notları, son tarihler, gizlilik';

  @override
  String get moreSearchSubtitle => 'Tüm modüllerde ara (yerel, FTS5)';

  @override
  String get moreSettingsSubtitle =>
      'Tasarım, hatırlatmalar, fotoğraf içe aktarma';

  @override
  String get moreStorageSubtitle =>
      'Depolama kullanımını ve dosya kontrolünü gör';

  @override
  String get moreTemplatesSubtitle =>
      'Özgeçmiş, fesihler, fatura ve daha fazlası — tasarım seç, doldur, PDF olarak kaydet';

  @override
  String get moreTemplatesTitle => 'Şablonlar ve Özgeçmiş';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nTutar: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Değiştir';

  @override
  String moveCaseDeleteMessage(String title) {
    return '“$title” işlemi, fotoğraf kayıtlarıyla birlikte kalıcı olarak silinecek.';
  }

  @override
  String get moveCaseDeleteTitle => 'İşlem silinsin mi?';

  @override
  String get moveCaseDeleteTooltip => 'İşlemi sil';

  @override
  String get moveCaseFallbackTitle => 'İşlem';

  @override
  String get moveCaseLinkReceiptHint =>
      'İsteğe bağlı: Faturayı/satın alma belgesini bağla';

  @override
  String get moveCaseNoLink => 'Bağlantı yok';

  @override
  String get moveCaseNoReceiptLinked => 'Bağlı belge yok';

  @override
  String get moveCaseNotFound => 'İşlem bulunamadı.';

  @override
  String get moveCasePhotoImportFailed => 'Fotoğraf içe aktarılamadı';

  @override
  String get moveCasePhotoRemoveTooltip => 'Fotoğrafı kaldır';

  @override
  String get moveCasePhotosLoadFailed => 'Fotoğraflar yüklenemedi';

  @override
  String get moveCasePickReceiptTitle => 'Belge seç';

  @override
  String get moveCaseSectionPhotos => 'Fotoğraflar';

  @override
  String get moveCaseSectionReceipt => 'Kasadan satın alma belgesi';

  @override
  String get moveCaseStatusClosed => 'kapatıldı';

  @override
  String get moveCaseStatusInProgress => 'işleniyor';

  @override
  String get moveCaseStatusOpen => 'açık';

  @override
  String get moveCaseStatusResolved => 'tamamlandı';

  @override
  String get moveCaseTypeDamage => 'Hasar';

  @override
  String get moveCaseTypeReturn => 'İade';

  @override
  String get moveCaseVaultError => 'Kasa yüklenemedi.';

  @override
  String get moveCaseVaultLoading => 'Kasa yükleniyor …';

  @override
  String get moveCasesAddLabel => 'İşlem';

  @override
  String get moveCasesCreate => 'Oluştur';

  @override
  String get moveCasesCreateTitle => 'İşlem oluştur';

  @override
  String get moveCasesEmpty =>
      'Henüz işlem yok. İadeleri ve hasarları buraya kaydet — fotoğraflarla ve kasadaki satın alma belgesiyle.';

  @override
  String get moveCasesFieldAmount => 'Tutar (isteğe bağlı)';

  @override
  String get moveCasesFieldDescription => 'Açıklama';

  @override
  String get moveCasesFieldTitle => 'Başlık *';

  @override
  String get moveCasesTitle => 'İadeler ve Hasarlar';

  @override
  String get moveDetailBoxesSubtitle =>
      'Koli oluştur, eşyaları kaydet, durumu koru';

  @override
  String get moveDetailBoxesTitle => 'Koliler';

  @override
  String get moveDetailCasesSubtitle =>
      'Fotoğraflı, durumlu ve kasadan satın alma belgeli işlemler';

  @override
  String get moveDetailChecklistSubtitle =>
      'Taşınma gününe göre son tarihli Almanca taşınma kontrol listesi';

  @override
  String get moveDetailCostsSubtitle =>
      'Bütçe ilerleme çubuklu ve belgeli taşınma maliyetleri';

  @override
  String moveDetailDeleteMessage(String title) {
    return '“$title” taşınması; tüm kolileri, eşyaları, kontrol listesi maddeleri ve maliyetleriyle birlikte kalıcı olarak silinecek.';
  }

  @override
  String get moveDetailDeleteTitle => 'Taşınma silinsin mi?';

  @override
  String get moveDetailFindSubtitle =>
      'Eşya ara — konum, hedef oda ve durum bir bakışta';

  @override
  String get moveDetailFindTitle => 'Nerede …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Nereden: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Tahmini değerli envanteri PDF olarak dışa aktar';

  @override
  String get moveDetailLabelsSubtitle => 'Kesim işaretli A4 sayfası PDF olarak';

  @override
  String get moveDetailMovingDayOpen => 'Taşınma günü açık';

  @override
  String get moveDetailScanSubtitle =>
      'Etiketi tara — koli doğrudan açılır (çevrimdışı)';

  @override
  String get moveDetailTitle => 'Taşınma';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Koli $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nSöküm: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Kapı genişliği $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Arama terimi gir — kolilerde, eşyalarda ve notlarında arama yapılır (kapı genişliği, merdiven boşluğu ve söküm dahil). Tamamen çevrimdışı.';

  @override
  String get moveFindFieldLabel => 'Eşya, oda veya not ara';

  @override
  String get moveFindHintExample => 'örn. matkap, mutfak, merdiven boşluğu';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Konum: ';

  @override
  String get moveFindNoRoom => 'hedef oda yok';

  @override
  String moveFindNotFound(String query) {
    return '“$query” için bir şey bulunamadı.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Hedef oda $room';
  }

  @override
  String get moveFindSearchFailed => 'Arama gerçekleştirilemedi.';

  @override
  String moveFindStairs(String note) {
    return '\nMerdiven boşluğu/erişim: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Durum: $status';
  }

  @override
  String get moveFindTitle => 'Nerede …?';

  @override
  String get moveFormBudgetLabel => 'Bütçe (isteğe bağlı)';

  @override
  String get moveFormChecklistNote =>
      'Oluştururken, taşınma gününe göre göreli son tarihli Almanca taşınma kontrol listesi otomatik oluşturulur.';

  @override
  String get moveFormEditTitle => 'Taşınmayı düzenle';

  @override
  String get moveFormInvalidAmount => 'Geçerli bir tutar değil';

  @override
  String get moveFormMovingDayLabel => 'Taşınma günü';

  @override
  String get moveFormMovingDayUnset =>
      'Henüz belirlenmedi (kontrol listesi son tarihleri bunu gerektirir)';

  @override
  String get moveFormNewAddress => 'Yeni adres';

  @override
  String get moveFormNewTitle => 'Yeni taşınma';

  @override
  String get moveFormOldAddress => 'Eski adres';

  @override
  String get moveFormSaving => 'Kaydediliyor …';

  @override
  String get moveFormTitleLabel => 'Başlık *';

  @override
  String get moveFormTitleRequired => 'Lütfen başlık gir';

  @override
  String get moveListAddLabel => 'Taşınma';

  @override
  String get moveListEmpty =>
      'Henüz taşınma yok.\nBir taşınma oluştur — Almanca taşınma kontrol listesi son tarihlerle otomatik oluşturulur.';

  @override
  String get moveListTitle => 'Taşınmalar';

  @override
  String moveListToAddress(String address) {
    return 'Nereye: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Taşınma günü: $date';
  }

  @override
  String get moveMovingDayOpen => 'Taşınma günü henüz açık';

  @override
  String get moveNotFound => 'Taşınma bulunamadı.';

  @override
  String get moveSectionStatus => 'Durum';

  @override
  String get moveStatusActive => 'Aktif';

  @override
  String get moveStatusArchived => 'Arşivlendi';

  @override
  String get moveStatusDone => 'Tamamlandı';

  @override
  String get moveStatusPlanning => 'Planlanıyor';

  @override
  String get navHandover => 'Teslim';

  @override
  String get navMore => 'Diğer';

  @override
  String get navMove => 'Taşınma';

  @override
  String get navStart => 'Başlangıç';

  @override
  String get navVault => 'Kasa';

  @override
  String get notifyChannelDescription =>
      'Fesih ve bitiş son tarihlerine dair hatırlatmalar (yerel, sunucusuz).';

  @override
  String get notifyChannelName => 'Son tarih hatırlatmaları';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Son tarih: $title';
  }

  @override
  String get notifyDepositBody =>
      'Depozito iadesi için kendin belirlediğin son tarihe ulaşıldı — durumu kontrol et.';

  @override
  String get notifyDepositTitle => 'Depozito: İade zamanı geldi';

  @override
  String get notifyExpiryBody =>
      'Sözleşme/belge yakında sona eriyor — şimdi kontrol et.';

  @override
  String get notifyGuaranteeBody =>
      'Girdiğin garanti bitiş tarihi yaklaşıyor — kendi bilgin, hukuki danışmanlık değildir.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garanti (kendi bilgin) bitiyor: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Son fesih günü yaklaşıyor — şimdi kontrol et.';

  @override
  String notifyNoticeTitle(String title) {
    return 'En geç fesih: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Yan giderler hesaplaşması için kendin belirlediğin son tarihe ulaşıldı — durumu kontrol et.';

  @override
  String get notifyUtilitiesTitle => 'Yan giderler hesaplaşması: Son tarih';

  @override
  String get notifyWarrantyBody =>
      'Girilen garanti yakında bitiyor — şimdi kontrol et.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garanti bitiyor: $title';
  }

  @override
  String get offlineNote =>
      'Her şey cihazında kalır — internet yalnızca güncelleme kontrolü için, hesap yok, reklam yok.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString gün',
      one: '1 gün',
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
      other: '$valueString ay',
      one: '1 ay',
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
      other: '$valueString hafta',
      one: '1 hafta',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Devam et';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor için hesap veya bulut gerekmez. Tüm işlevler bu cihazda çalışır ve tüm veriler burada kalır. Uygulama interneti yalnızca güncelleme kontrolü için kullanır — verilerin cihazını terk etmeden, küçük bir sürüm dosyası.';

  @override
  String get onboardingPage1Title => 'Önce çevrimdışı';

  @override
  String get onboardingPage2Text =>
      'Hash zincirli ve imzalı teslim tutanakları, QR etiketli ve tarayıcılı koliler, son tarihli kontrol listesi — ayrıca belgeler, abonelikler ve acil durum kartı için kasa.';

  @override
  String get onboardingPage2Title => 'Teslim, Taşınma, Kasa';

  @override
  String get onboardingPage3Text =>
      'Hiçbir şey bulutta olmadığı için verilerini kendin yedeklersin: parolanla şifreli bir .utvault dosyası olarak. Parola kaybolursa yedek de kaybolur. „Diğer → Yedek“ altında düzenli olarak yedek oluştur.';

  @override
  String get onboardingPage3Title => 'Yedek senin görevin';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingStart => 'Başla';

  @override
  String get onboardingWelcome => 'Hoş geldin';

  @override
  String get pdfApply => 'Uygula';

  @override
  String get pdfBackgroundLabel => 'Arka plan:';

  @override
  String get pdfBold => 'Kalın';

  @override
  String get pdfColorBlack => 'Siyah';

  @override
  String get pdfColorBlue => 'Mavi';

  @override
  String get pdfColorChoose => 'Renk seç';

  @override
  String get pdfColorFieldLabel => 'Renk';

  @override
  String get pdfColorGreen => 'Yeşil';

  @override
  String get pdfColorGrey => 'Gri';

  @override
  String get pdfColorLabel => 'Renk:';

  @override
  String get pdfColorPicker => 'Renk seçici';

  @override
  String get pdfColorRed => 'Kırmızı';

  @override
  String get pdfColorSampled => 'Renk sayfadan alındı.';

  @override
  String get pdfColorWhite => 'Beyaz';

  @override
  String get pdfColorYellow => 'Sarı';

  @override
  String get pdfContinueToPlacement => 'Yerleştirmeye devam et';

  @override
  String get pdfCoverApplied =>
      'Alan kapatıldı (yeni çalışma dosyası). Şimdi bu konuma metin veya görüntü yerleştirilebilir ya da sonuç dışa aktarılabilir.';

  @override
  String get pdfCoverArea => 'Alanı kapat';

  @override
  String get pdfCoverFailed => 'Kapatma başarısız oldu';

  @override
  String get pdfCoverImageHere => 'Görüntüyü buraya yerleştir';

  @override
  String get pdfCoverInfoBody =>
      'Dikdörtgen renkle boyanır. Altındaki içerik dosyada kalır ve kopyalanabilir — kalıcı olarak kaldırmak için lütfen „Gerçekten karart“ kullan.';

  @override
  String get pdfCoverInfoTitle => 'Yalnızca görsel olarak kapat';

  @override
  String get pdfCoverPhotoHint =>
      'Not: Fotoğraflar veya desenler üzerinde kapatma görünür olabilir. Bu tür yerler için „Karart“ daha temiz bir seçimdir.';

  @override
  String get pdfCoverPlaceTextTitle => 'Metni bu konuma yerleştir';

  @override
  String get pdfCoverTextHere => 'Metni buraya yerleştir';

  @override
  String get pdfDragAreaHint =>
      'Alanı parmağınla veya fareyle sürükleyerek çiz:';

  @override
  String get pdfDuplicate => 'Çoğalt';

  @override
  String get pdfEditAddTextBlock => 'Metin bloğu ekle';

  @override
  String get pdfEditAllHidden => 'Tüm öğeler gizli.';

  @override
  String get pdfEditApplyElements => 'Öğeleri sayfaya yaz';

  @override
  String get pdfEditApplyFailed => 'Uygulama başarısız oldu';

  @override
  String get pdfEditElementsHeading => 'Öğeler (çizim sırası):';

  @override
  String get pdfEditElementsMode => 'Öğeler';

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
      other: '$countString öğe',
      one: '1 öğe',
    );
    return '$_temp0 $pageString. sayfaya yazıldı (yeni dosya).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Yazı tipi mümkün olduğunca benzer şekilde yeniden oluşturulur. Orijinal yazı tipi dosyada yalnızca kısmen bulunur ve tam olarak yeniden kullanılamaz.';

  @override
  String get pdfEditInfoBody =>
      '„Satırı düzenle“: Metin satırına dokun ve görsel olarak değiştir — orijinal metin dosyada kalır ve bulunmaya ve kopyalanmaya devam edebilir; kalıcı kaldırma yalnızca „Karart“ ile mümkündür. „Öğeler“: Sayfaya yeni metin, görüntüler ve imzalar yerleştir. İmza görüntü olarak eklenir — dijital (kriptografik) bir imza değildir.';

  @override
  String get pdfEditInfoTitle => 'Bir sayfada iki yol';

  @override
  String get pdfEditLineMode => 'Satırı düzenle';

  @override
  String get pdfEditLineReplaced =>
      'Satır değiştirildi (yeni dosya). Orijinal metin dosyada kalır ve kopyalanabilir.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString metin satırı algılandı — bir satıra dokun.',
      one: '1 metin satırı algılandı — bir satıra dokun.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Daha uzun yedek metin, Word\'deki gibi otomatik kaydırılmaz. Değiştirdikten sonra her şeyin sayfaya sığıp sığmadığını kontrol et.';

  @override
  String get pdfEditNewLineText => 'Yeni satır metni';

  @override
  String get pdfEditNoLineHere => 'Bu konumda metin satırı yok.';

  @override
  String get pdfEditNoTextLayer =>
      'Bu sayfanın metin katmanı yok (tarama) — satır düzenleme mümkün değil, öğeler mümkün.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Orijinal: $fontName → $family olarak yeniden çizildi.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Sayfa yüklenemedi';

  @override
  String get pdfEditReplaceAction => 'Değiştir';

  @override
  String get pdfEditReplaceLineTitle => 'Satırı değiştir (görsel)';

  @override
  String get pdfEditShowLines => 'Algılanan satırları göster';

  @override
  String get pdfEditTitle => 'Sayfayı düzenle';

  @override
  String get pdfEditToggleVisibility => 'Göster/gizle';

  @override
  String get pdfEditUnknownFont => 'bilinmeyen yazı tipi';

  @override
  String get pdfEnterText => 'Lütfen bir metin gir.';

  @override
  String get pdfExportCancelled => 'Dışa aktarma iptal edildi.';

  @override
  String get pdfExportCancelledShort => 'İptal edildi.';

  @override
  String get pdfExportCurrent => 'Mevcut durumu dışa aktar';

  @override
  String get pdfExportCurrentSaved => 'Mevcut durum kaydedildi.';

  @override
  String get pdfExportCurrentShared => 'Mevcut durum paylaşıldı.';

  @override
  String get pdfExportFileSaved => 'Dosya kaydedildi.';

  @override
  String get pdfExportFileShared => 'Dosya paylaşıldı.';

  @override
  String get pdfExportNewPdfSaved => 'Yeni PDF kaydedildi.';

  @override
  String get pdfExportNewPdfShared => 'Yeni PDF paylaşıldı.';

  @override
  String get pdfExportPdfSaved => 'PDF kaydedildi.';

  @override
  String get pdfExportPdfShared => 'PDF paylaşıldı.';

  @override
  String get pdfExportRedactedSaved => 'Karartılmış PDF kaydedildi.';

  @override
  String get pdfExportRedactedShared => 'Karartılmış PDF paylaşıldı.';

  @override
  String get pdfExportResult => 'Sonucu dışa aktar';

  @override
  String get pdfExportResultInAppFolder =>
      'Sonuç uygulama klasöründe (dışa aktarma iptal edildi).';

  @override
  String get pdfExportStampedSaved => 'Damgalı PDF kaydedildi.';

  @override
  String get pdfExportStampedShared => 'Damgalı PDF paylaşıldı.';

  @override
  String get pdfEyedropper => 'Damlalık';

  @override
  String get pdfImage => 'Görüntü';

  @override
  String get pdfItalic => 'İtalik';

  @override
  String get pdfLine => 'Çizgi';

  @override
  String get pdfLoadFailed => 'PDF okunamadı';

  @override
  String get pdfLock => 'Kilitle';

  @override
  String get pdfMoveDown => 'Aşağı taşı';

  @override
  String get pdfMoveUp => 'Yukarı taşı';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Sayfa $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Ek açıklamalar';

  @override
  String get pdfObjectsEmptyBody =>
      'Bu PDF ek açıklama ve form alanı içermiyor.';

  @override
  String get pdfObjectsEmptyTitle => 'Nesne yok';

  @override
  String get pdfObjectsFormFields => 'Form alanları';

  @override
  String get pdfObjectsInfoBody =>
      'Kaldırılan nesneler sonuçta gerçekten gider (üzeri boyanmaz). Form alanları ayrıca ek açıklama olarak görünmez — widget ek açıklamaları alanla birlikte kaldırılır.';

  @override
  String get pdfObjectsInfoTitle => 'Ek açıklamalar ve form alanları';

  @override
  String get pdfObjectsLoadFailed => 'Nesneler okunamadı';

  @override
  String get pdfObjectsRemoveConfirm => 'Kaldır';

  @override
  String get pdfObjectsRemoveFailed => 'Kaldırma başarısız oldu';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString nesne yeni bir çalışma kopyasından kaldırılacak. Orijinal değişmeden kalır.',
      one:
          '1 nesne yeni bir çalışma kopyasından kaldırılacak. Orijinal değişmeden kalır.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Seçimi kaldır ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Nesneler kaldırılsın mı?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString nesne kaldırıldı (yeni çalışma dosyası). Her şey uygunsa sonucu dışa aktar.',
      one:
          '1 nesne kaldırıldı (yeni çalışma dosyası). Her şey uygunsa sonucu dışa aktar.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Nesneleri kaldır';

  @override
  String get pdfObjectsUnnamed => '(adsız)';

  @override
  String get pdfPageColon => 'Sayfa:';

  @override
  String get pdfPageLoadFailed => 'Sayfa işlenemedi';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Sayfa $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Sırayı uygula';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString sayfa çalışma kopyasından kaldırılacak (orijinal değişmeden kalır).',
      one:
          '1 sayfa çalışma kopyasından kaldırılacak (orijinal değişmeden kalır).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Seçimi sil';

  @override
  String get pdfPagesDeleteTitle => 'Sayfalar silinsin mi?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayfa silindi.',
      one: '1 sayfa silindi.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Sayfaları silmek, sıralamak, döndürmek ve bölmek yapısal olarak çalışır — sayfaların metni metin olarak kalır. Mevcut metni değiştirmek mümkün değildir. Orijinal değişmeden kalır; sonunda sonucu dışa aktar.';

  @override
  String get pdfPagesInfoTitle => 'Metin korunur';

  @override
  String get pdfPagesOrderApplied => 'Yeni sıra alındı.';

  @override
  String get pdfPagesRotateFirst => 'Döndür (ilk seçim)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$pageString. sayfa 90° döndürüldü.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayfa seçildi.',
      one: '1 sayfa seçildi.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Seçimde böl';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return '$startString–$endString sayfa aralığı ayrı dosya olarak kaydedildi.';
  }

  @override
  String get pdfPagesSplitShared => 'Aralık paylaşıldı.';

  @override
  String get pdfPagesTapToSelect => 'Seçmek için sayfalara dokun.';

  @override
  String get pdfPagesTitle => 'Sayfaları yönet';

  @override
  String get pdfPick => 'PDF seç';

  @override
  String pdfPickOther(String name) {
    return 'Başka PDF seç ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Görüntü yerleştir';

  @override
  String get pdfPlaceTextTitle => 'Metin yerleştir';

  @override
  String get pdfPlacementApply => 'Yerleştir ve yeni PDF olarak dışa aktar';

  @override
  String get pdfPlacementFailed => 'Yerleştirme başarısız oldu';

  @override
  String get pdfPlacementHint =>
      'Öğeyi parmağınla sürükle, sağ alttaki köşe tutamacından ölçeklendir. Orijinal değişmeden kalır — sonuç yeni bir dosyadır.';

  @override
  String get pdfPlacementUnknownElement => 'Bilinmeyen öğe.';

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

    return 'Konum: $xString × $yString pt · Genişlik: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Dikdörtgeni renkle kapat, ardından metin/görüntü yerleştir';

  @override
  String get pdfProCreatePdf => 'PDF oluştur';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Boş sayfalar oluştur (metin, görüntü, şekiller) ve kasaya kaydet';

  @override
  String get pdfProCurrentDate => 'Bugünün tarihi';

  @override
  String get pdfProEnterStampText => 'Lütfen önce bir damga metni gir.';

  @override
  String get pdfProFavorites => 'Favoriler';

  @override
  String get pdfProFavoritesLoadFailed => 'Damga favorileri yüklenemedi';

  @override
  String get pdfProInfoBody =>
      'PDF Pro yapısal olarak çalışır: Mevcut metin korunur ve kopyalanabilir. Dürüst sınır: Mevcut metin yalnızca görsel olarak değiştirilebilir (kapat ve yeniden yaz) — orijinal metin dosyada kalır; kalıcı kaldırma yalnızca raster karartma ile mümkündür. Orijinal her zaman değişmeden kalır.';

  @override
  String get pdfProInfoTitle => 'Metin katmanıyla gerçek düzenleme';

  @override
  String get pdfProManagePagesSubtitle =>
      'Sil, yeniden sırala, döndür, böl — önizleme ile';

  @override
  String get pdfProManageSignatures => 'Kaydedilmiş imzaları yönet';

  @override
  String get pdfProManageSignaturesSubtitle => 'Oluştur, görüntüle, sil';

  @override
  String get pdfProObjectsSubtitle =>
      'Ek açıklamaları ve form alanlarını listele ve sil';

  @override
  String get pdfProPageEditor => 'Sayfayı düzenle (Editör)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Satıra dokun ve değiştir — veya sayfaya metin, görüntü ve imza yerleştir';

  @override
  String get pdfProPageNumbers => 'Sayfa numaraları („Sayfa X / Y\")';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sayfa',
      one: '1 sayfa',
    );
    return 'Başka PDF seç ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Dosyadan fotoğraf veya görüntü';

  @override
  String get pdfProPlaceSignature => 'Kaydedilmiş imzayı yerleştir';

  @override
  String get pdfProPlaceSignatureSubtitle => 'Yeniden kullanılabilir imza ekle';

  @override
  String get pdfProPlaceStamp => 'Damga yerleştir';

  @override
  String get pdfProPlaceStampSubtitle =>
      'Çerçeve içinde metin, kırmızı veya gri';

  @override
  String get pdfProPlaceTextSubtitle => 'Boyut ve renkle serbest metin';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Metin ara, kapat ve yeniden yaz — orijinal metin dosyada kalır';

  @override
  String get pdfProSaveFavorite => 'Favori olarak kaydet';

  @override
  String get pdfProStampAction => 'Damgala';

  @override
  String get pdfProStampAllTitle => 'Tüm sayfalara damgala';

  @override
  String get pdfProStampPages => 'Sayfa numaralarını / tarihi damgala';

  @override
  String get pdfProStampPagesSubtitle => 'Tüm sayfalara, alt ortada';

  @override
  String get pdfRectangle => 'Dikdörtgen';

  @override
  String get pdfReplaceAnyway => 'Yine de değiştir';

  @override
  String get pdfReplaceApplyExport => 'Değiştir ve yeni PDF olarak dışa aktar';

  @override
  String get pdfReplaceBgSampled => 'Arka plan rengi sayfadan alındı.';

  @override
  String get pdfReplaceCaseSensitive => 'Büyük/küçük harfe dikkat et';

  @override
  String get pdfReplaceEnterQuery => 'Lütfen bir arama metni gir.';

  @override
  String get pdfReplaceEnterReplacement => 'Lütfen bir yedek metin gir.';

  @override
  String get pdfReplaceFailed => 'Değiştirme başarısız oldu';

  @override
  String get pdfReplaceFontNote =>
      'Yazı tipi mümkün olduğunca benzer şekilde yeniden oluşturulur. Orijinal yazı tipi dosyada yalnızca kısmen bulunur ve tam olarak yeniden kullanılamaz. Daha uzun yedek metin, Word\'deki gibi otomatik kaydırılmaz — değiştirdikten sonra her şeyin sayfaya sığıp sığmadığını kontrol et.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Yazı tipi boyutu 0\'dan büyük olmalıdır.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString sonuç bulundu. Değiştirmek için işaretli bir sonuca dokun.',
      one: '1 sonuç bulundu. Değiştirmek için işaretli bir sonuca dokun.',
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
      other: 'Bu sayfada $countString sonuç',
      one: 'Bu sayfada 1 sonuç',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Yeni metin, kapatılan konumun üzerine yazılır. Orijinal metin dosyada kalır ve bulunmaya ve kopyalanmaya devam edebilir. Metni kalıcı olarak kaldırmak için „Karart“ kullan.';

  @override
  String get pdfReplaceInfoTitle => 'Görsel değiştirme';

  @override
  String pdfReplaceNoHit(String query) {
    return '“$query” için sonuç yok.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return '“$query” için sonuç yok. Not: $pages sayfalarının metin katmanı yok (tarama) — orada arama yapılamaz.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' $pages sayfalarının metin katmanı yok (tarama) ve aranmadı.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nBu nedenle değişiklik belgede fark edilebilir kalır. Yine de değiştirilsin mi?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Değişiklik fark edilebilir';

  @override
  String get pdfReplaceReplacementLabel => 'Yedek metin';

  @override
  String get pdfReplaceSearchLabel => 'Arama metni';

  @override
  String get pdfReplaceSelectHitFirst => 'Lütfen önce bir sonuç seç.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Seçildi: „$text\" (Sayfa $pageString';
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
  String get pdfReplaceTitle => 'Metni değiştir (görsel)';

  @override
  String get pdfSaveSafTooltip => 'PDF\'yi kaydet (SAF)';

  @override
  String get pdfSaved => 'PDF kaydedildi.';

  @override
  String get pdfSearchButton => 'Ara';

  @override
  String get pdfSearchFailed => 'Arama başarısız oldu';

  @override
  String pdfSelectedElement(String label) {
    return 'Seçildi: $label';
  }

  @override
  String get pdfShareTooltip => 'PDF\'yi paylaş';

  @override
  String get pdfShared => 'PDF paylaşıldı.';

  @override
  String get pdfSignature => 'İmza';

  @override
  String get pdfSizePtLabel => 'Boyut (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Boyut: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Sayfaya dokun …';

  @override
  String get pdfText => 'Metin';

  @override
  String get pdfTextColorLabel => 'Metin rengi:';

  @override
  String get pdfToolsCompress => 'PDF\'i sıkıştır';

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

    return 'Sonuç ($resultBytesString bayt), orijinalden ($originalBytesString bayt) daha küçük değil. Hiçbir şey dışa aktarılmadı — orijinal daha iyi dosya olarak kalır.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Sayfaları görüntü olarak yeniden kodla — boyut karşılaştırmasıyla dürüstçe';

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

    return 'Sıkıştırıldı: $originalBytesString → $resultBytesString bayt.';
  }

  @override
  String get pdfToolsEmbedSignature => 'İmza göm';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Kaydedilmiş veya yeni imzayı sayfada serbestçe yerleştir (nitelikli imza değildir)';

  @override
  String get pdfToolsHowBody =>
      'Sayfalar cihazda görüntü olarak işlenir. Sonuç, metin katmanı olmayan (sayfalar aranamaz) ve orijinalin meta verileri olmayan yeni bir PDF\'dir. Orijinal her zaman değişmeden kalır.';

  @override
  String get pdfToolsHowTitle => 'Araçlar böyle çalışır';

  @override
  String get pdfToolsMerge => 'PDF\'leri birleştir';

  @override
  String get pdfToolsMergeSubtitle =>
      'Birden çok PDF\'i seçilen sırada tek bir PDF\'de birleştir';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Birleştirildi: $countString PDF → yeni dosya oluşturuldu.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Metin, damga ve görüntü yerleştir, sayfaları yönet — metin katmanı korunur';

  @override
  String get pdfToolsProcessing => 'İşleniyor — büyük PDF\'ler bir an sürer.';

  @override
  String get pdfToolsRedact => 'Gerçekten karart (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Alanlar piksel olarak kaldırılır — yalnızca üzeri boyanmaz';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'İmzaları bir kez çiz ve istediğin sıklıkta kullan';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Lütfen en az 2 PDF seç.';

  @override
  String get pdfToolsTitle => 'PDF araçları';

  @override
  String get pdfUnlock => 'Kilidi aç';

  @override
  String get redactApply => 'Uygula';

  @override
  String get redactApplyExport => 'Karart ve yeni PDF olarak dışa aktar';

  @override
  String get redactConfirmLabel => 'Karart';

  @override
  String get redactConfirmMessage =>
      'İşaretli alanlar, sayfanın raster kopyasında piksel olarak kalıcı şekilde karartılacak. Sonuç, metin katmanı olmayan yeni bir PDF\'dir; orijinal değişmeden kalır. Paylaşmadan önce sonucu kontrol et.';

  @override
  String get redactConfirmTitle => 'Gerçekten karartılsın mı?';

  @override
  String get redactDeleteProfileTooltip => 'Profili sil';

  @override
  String get redactDragHint =>
      'Alanları parmağınla veya fareyle sürükleyerek çiz:';

  @override
  String get redactFailed => 'Karartma başarısız oldu';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString alanı',
      one: '1 alanı',
    );
    return 'Bu sayfadaki mevcut alanlar, profilin $_temp0 ile değiştirilecek. Profiller sayfadan bağımsızdır (göreli koordinatlar): Farklı formattaki sayfalarda alanlar göreli olarak aynı konumda olur, ancak farklı içerikleri kapatabilir — karartmadan önce işaretleri kontrol et.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return '“$name” profili uygulansın mı?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return '“$name” profili bozuk';
  }

  @override
  String get redactProfileDeleteFailed => 'Profil silinemedi';

  @override
  String redactProfileDeleteMessage(String name) {
    return '“$name” profili gerçekten silinsin mi?';
  }

  @override
  String get redactProfileDeleteTitle => 'Profil silinsin mi?';

  @override
  String redactProfileEmpty(String name) {
    return '“$name” profilinin alanı yok.';
  }

  @override
  String get redactProfileNameLabel => 'Profil adı (örn. kimlik kopyası)';

  @override
  String get redactProfileSaveFailed => 'Profil kaydedilemedi';

  @override
  String get redactProfileSaveTitle => 'Profili kaydet';

  @override
  String redactProfileSaved(String name) {
    return '“$name” profili kaydedildi.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profiller yüklenemedi';

  @override
  String get redactProfilesNote =>
      'Profiller sayfadan bağımsızdır (göreli koordinatlar). Uygulamak, o anda seçili sayfanın alanlarını değiştirir — her zaman yalnızca onaydan sonra.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString alan',
      one: '1 alan',
    );
    return '$_temp0';
  }

  @override
  String redactRegionCoords(String h, String w, String x, String y) {
    return 'x %$x, y %$y, %$w × %$h';
  }

  @override
  String redactRegionDefault(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Alan $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return '$indexString. alanın tanımı';
  }

  @override
  String get redactRemoveRegion => 'Alanı kaldır';

  @override
  String get redactSaveRegionsAsProfile => 'Alanları profil olarak kaydet';

  @override
  String get redactSavedProfiles => 'Kaydedilmiş profiller';

  @override
  String get redactTitle => 'Gerçekten karart';

  @override
  String get redactVerifyButton => 'Karartmayı kontrol et (kontrol)';

  @override
  String get redactVerifyCoveredTitle => 'Orijinalde kapatılan terimler:';

  @override
  String get redactVerifyFailed => 'Kontrol başarısız oldu';

  @override
  String get redactVerifyImportant =>
      'Önemli: Kontrol, metin katmanını inceler. Görüntünün kendisinde okunabilir kalacak şeyleri göremez — paylaşmadan önce yukarıdaki terim listesini sonuç görüntüsüyle karşılaştır.';

  @override
  String get redactVerifyNoText =>
      'Karartılan alanların altında okunabilir metin yoktu (örn. metin katmansız tarama) — metin kontrolü hiçbir terimi inceleyemedi. Sonuç görüntüsünü kendin kontrol et.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Yalnızca kısmen kapatıldı — lütfen sonuç görüntüsünde kontrol et: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Kapatılan tüm terimler sonuçta artık bulunamıyor.';

  @override
  String get redactVerifyRasterNote =>
      'Sonuç, metin katmanı olmayan bir raster görüntüdür — terimler orada aranamaz veya kopyalanamaz.';

  @override
  String get redactVerifyTitle => 'Karartma kontrolü';

  @override
  String redactVerifyWarning(String terms) {
    return 'Uyarı: Bu terimler sonuçta hâlâ bulundu: $terms';
  }

  @override
  String get redactWhyBody =>
      'Basit üzerini boyama, metni PDF\'de bırakır — kopyalanabilir kalır. Burada sayfa görüntü olarak işlenir ve alanlar piksel olarak değiştirilir. Bedeli: Sonuç, metin katmanı olmayan ve aranamayan bir görüntü PDF\'idir. Orijinal her zaman değişmeden kalır.';

  @override
  String get redactWhyTitle => 'Neden raster karartma?';

  @override
  String get reminderAddButton => 'Hatırlatma ekle';

  @override
  String get reminderAnchorContractEnd => 'Sözleşme bitişi';

  @override
  String get reminderAnchorFieldLabel => 'Referans noktası';

  @override
  String get reminderAnchorNoticeDay => 'Fesih günü';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$anchor tarihinden $offset önce → referans tarihi eksik';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset önce → $date tarihinde hatırlatma';
  }

  @override
  String get reminderValueFieldLabel => 'Değer';

  @override
  String get reminderWholeNumberError =>
      'Lütfen 1\'den başlayan bir tam sayı gir.';

  @override
  String get roomsAdd => 'Oda';

  @override
  String get roomsAddDefect => 'Kusur ekle';

  @override
  String get roomsAddTitle => 'Oda ekle';

  @override
  String get roomsConditionDefect => 'Kusurlar';

  @override
  String get roomsConditionHeader => 'Durum';

  @override
  String roomsConditionLine(String condition) {
    return 'Durum: $condition';
  }

  @override
  String get roomsConditionOk => 'sorunsuz';

  @override
  String get roomsConditionOpen => 'açık';

  @override
  String get roomsConditionUninspected => 'kontrol edilmedi';

  @override
  String get roomsDefectCostHelper =>
      'Çıkışta depozito hesaplaşması için; boş = belirtilmemiş.';

  @override
  String get roomsDefectCostInvalid => 'Geçerli bir tutar değil (örn. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Onarım maliyeti (isteğe bağlı)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return '“$title” kusuru tüm fotoğraflarıyla birlikte silinecek.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Kusur silinsin mi?';

  @override
  String get roomsDefectDeleteTooltip => 'Kusuru sil';

  @override
  String get roomsDefectDescLabel => 'Açıklama';

  @override
  String get roomsDefectEditTitle => 'Kusuru düzenle';

  @override
  String get roomsDefectTitleLabel => 'Tanım *';

  @override
  String get roomsDefectsHeader => 'Kusurlar';

  @override
  String get roomsDeleteRoom => 'Odayı sil';

  @override
  String roomsDeleteRoomMessage(String name) {
    return '“$name” odası tüm kusurları ve fotoğraflarıyla birlikte silinecek.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Oda silinsin mi?';

  @override
  String get roomsEmpty => 'Oda yok.';

  @override
  String get roomsNameLabel => 'Oda adı';

  @override
  String get roomsNoDefects => 'Bu odada kusur yok.';

  @override
  String get roomsNotFound => 'Oda bulunamadı.';

  @override
  String get roomsPhotoImportFailed => 'Fotoğraf içe aktarılamadı';

  @override
  String get roomsPhotosLoadFailed => 'Fotoğraflar yüklenemedi';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Onarım maliyeti: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Onarım maliyeti: belirtilmedi';

  @override
  String get roomsRoom => 'Oda';

  @override
  String get roomsTitle => 'Odalar ve Kusurlar';

  @override
  String get save => 'Kaydet';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Bu koli bulunamadı (Koli $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Yabancı QR kodu (çalıştırılmayacak):\n$code';
  }

  @override
  String get scanHint =>
      'Bir kolinin etiketini çerçeveye tut — koli doğrudan açılır. Tamamen çevrimdışı çalışır.';

  @override
  String get scanTitle => 'QR kodu tara';

  @override
  String get scanTorchTooltip => 'El feneri';

  @override
  String get search => 'Ara';

  @override
  String get searchBoxGone => 'Koli artık mevcut değil.';

  @override
  String get searchBoxItems => 'Koli içerikleri';

  @override
  String get searchBoxes => 'Koliler';

  @override
  String get searchChecklist => 'Kontrol listesi';

  @override
  String get searchDocuments => 'Belgeler';

  @override
  String get searchEmptyPrompt =>
      'Tüm modüllerde arama yapmak için bir arama terimi gir.';

  @override
  String get searchEntryGone => 'Kayıt artık mevcut değil.';

  @override
  String get searchFieldLabel => 'Ara';

  @override
  String get searchHandovers => 'Teslimler';

  @override
  String get searchHintExample =>
      'örn. mutfak robotu, kira sözleşmesi, adres değişikliği …';

  @override
  String get searchLedger => 'Kayıtlar';

  @override
  String get searchLocalNote =>
      'Arama tamamen bu cihazda çalışır (FTS5 dizini). Hiçbir veri gönderilmez.';

  @override
  String get searchNoDetailPage => 'Bu sonuç için ayrıntı sayfası yok.';

  @override
  String searchNoResults(String query) {
    return '“$query” için sonuç bulunamadı.';
  }

  @override
  String get searchOther => 'Diğer';

  @override
  String get searchSubscriptions => 'Abonelikler ve sözleşmeler';

  @override
  String get searchTaskGone => 'Görev artık mevcut değil.';

  @override
  String get searchTemplateDrafts => 'Şablon taslakları';

  @override
  String get seedItemBroadcastFee => 'Radyo-TV katkı payı kaydını taşı';

  @override
  String get seedItemCarInsurance =>
      'Aracın kaydını taşı (varsa), sigortalarda adresi değiştir';

  @override
  String get seedItemDefrostFridge =>
      'Buzdolabının buzunu çöz, dondurulmuş gıdaları tüket';

  @override
  String get seedItemDepositReturn => 'Eski evin depozito iadesini takip et';

  @override
  String get seedItemDepositReturnDesc =>
      'Teslimin depozito defterinde belgele.';

  @override
  String get seedItemHandoverProtocol =>
      'Eski ve yeni ev için fotoğraflı + imzalı teslim tutanağı';

  @override
  String get seedItemInternet =>
      'İnternet/telefon kaydını taşı veya yeni abonelik başlat';

  @override
  String get seedItemKeyHandoverDates =>
      'Eski/yeni anahtar teslim randevularını ayarla';

  @override
  String get seedItemLeaseSigned =>
      'Yeni evin kira sözleşmesi imzalandı, depozito netleşti';

  @override
  String get seedItemMailForwarding =>
      'Postanede posta yönlendirme talebi oluştur';

  @override
  String get seedItemMeterPhotos =>
      'Eski evin sayaç okuma değerlerini fotoğrafla';

  @override
  String get seedItemMeterPhotosDesc =>
      'En iyisi doğrudan Teslim modülünde kaydet.';

  @override
  String get seedItemMovers =>
      'Taşıma şirketi/nakliye ayarla veya yardımcılar organize et';

  @override
  String get seedItemMovingDay =>
      'Taşınma günü: Kolileri say, yükleme/indirmede QR tara';

  @override
  String get seedItemNamePlates =>
      'Zil/posta kutusu isimlikleri, evi kusurlar açısından kontrol et';

  @override
  String get seedItemNotifyAddress =>
      'İşvereni, sağlık sigortasını, bankayı yeni adres hakkında bilgilendir';

  @override
  String get seedItemPackingSupplies =>
      'Koli, ambalaj, etiket temin et; ayıklama yap';

  @override
  String get seedItemRegistration => 'Bürgeramt\'ta adres değişikliği';

  @override
  String get seedItemRegistrationDesc =>
      'Genel süre: Taşındıktan sonra 14 gün — lütfen yerel olarak kontrol et.';

  @override
  String get seedItemStandingOrders =>
      'Otomatik ödemeleri ve abonelikleri yeni adres/maliyet açısından kontrol et';

  @override
  String get seedItemTerminateOld => 'Eski evi süresinde feshet';

  @override
  String get seedItemTerminateOldDesc =>
      'Süreyi kendi kira sözleşmende kontrol et.';

  @override
  String get seedItemUnpackInventory =>
      'Tüm koliler açıldı mı? Ev eşyası sigortası için envanteri dışa aktar';

  @override
  String get seedItemUtilities =>
      'Elektrik/gaz: Eski aboneliği kapat, yenisini başlat';

  @override
  String get seedItemUtilitiesDesc =>
      'Teslim gününde sayaç okuma değerlerini not et (Teslim modülü).';

  @override
  String get seedKeyTypeBasement => 'Bodrum';

  @override
  String get seedKeyTypeFlat => 'Daire';

  @override
  String get seedKeyTypeFrontDoor => 'Bina kapısı';

  @override
  String get seedKeyTypeGarage => 'Garaj';

  @override
  String get seedKeyTypeMailbox => 'Posta kutusu';

  @override
  String get seedKeyTypeOther => 'Diğer';

  @override
  String get seedRoomBalcony => 'Balkon/teras';

  @override
  String get seedRoomBasement => 'Bodrum';

  @override
  String get seedRoomBathroom => 'Banyo';

  @override
  String get seedRoomBedroom => 'Yatak odası';

  @override
  String get seedRoomGarage => 'Garaj/otopark';

  @override
  String get seedRoomHallway => 'Koridor';

  @override
  String get seedRoomKidsRoom => 'Çocuk odası';

  @override
  String get seedRoomKitchen => 'Mutfak';

  @override
  String get seedRoomLivingRoom => 'Oturma odası';

  @override
  String get seedRoomOffice => 'Çalışma odası';

  @override
  String get seedRoomStorage => 'Kiler';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Ayarlar';

  @override
  String get settingsBackupReminderSubtitle =>
      'Hiç yedek oluşturulmadıysa veya son yedeğin üzerinden 30 günden fazla geçtiyse not.';

  @override
  String get settingsBackupReminderTitle =>
      'Başlangıç ekranında yedek hatırlatması';

  @override
  String get settingsBrowserOpenFailed =>
      'Tarayıcı açılamadı — lütfen yukarıdaki adresi elle aç.';

  @override
  String get settingsCheckUpdates => 'Güncellemeleri kontrol et';

  @override
  String get settingsCopyDiagnostics => 'Tanı bilgilerini kopyala';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Uygulama sürümünü ve cihaz bilgilerini panoya kopyalar. Hiçbir şey otomatik olarak gönderilmez.';

  @override
  String get settingsDiagnosticsCopied => 'Tanı bilgileri kopyalandı.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Derleme $buildString)\nŞema sürümü: $schemaString\nPlatform: Android (çevrimdışı)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Güncelleme kontrolünü tamamen engeller: Hiçbir internet erişimi gerçekleşmez — „Güncellemeleri kontrol et“ ile de gerçekleşmez.';

  @override
  String get settingsForceOfflineTitle => 'Çevrimdışı modu zorla';

  @override
  String get settingsInstalledVersion => 'Kurulu sürüm';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageHint =>
      'Uygulama arayüzünün dili. „Sistem dili“, destekleniyorsa cihazının dilini kullanır, aksi takdirde İngilizce kullanılır.';

  @override
  String get settingsLanguageSystem => 'Sistem dili';

  @override
  String get settingsOpenReleasePage => 'Sürüm sayfasını aç';

  @override
  String get settingsReminderLeadEmpty =>
      'Lütfen en az bir geçerli ön süre gir.';

  @override
  String get settingsReminderLeadHelper =>
      'Örn. „14,3“ = son tarihten 14 ve 3 gün önce. Kesin olmayan alarmlar kullanılır (tam alarm değil), hatırlatmalar saat 09:00 civarında gelir.';

  @override
  String get settingsReminderLeadInvalid =>
      'Lütfen yalnızca virgülle ayrılmış tam sayılar gir — kaydedilmedi.';

  @override
  String get settingsReminderLeadLabel =>
      'Hatırlatma ön süresi (gün, virgülle ayrılmış)';

  @override
  String get settingsReminderLeadSaved => 'Ön süre kaydedildi.';

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get settingsSectionDiagnostics => 'Tanı';

  @override
  String get settingsSectionPhotos => 'Fotoğraflar';

  @override
  String get settingsSectionReminders => 'Hatırlatmalar';

  @override
  String get settingsSectionUpdates => 'Güncellemeler';

  @override
  String get settingsStripExifSubtitle =>
      'İçe aktarılan fotoğraflardan GPS konumları gibi verileri kaldırır. İçe aktarma iletişim kutusunda fotoğraf başına değiştirilebilir.';

  @override
  String get settingsStripExifTitle =>
      'İçe aktarırken EXIF verilerini kaldır (varsayılan)';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeSystem => 'Sistem varsayılanı';

  @override
  String settingsUpdateAvailable(String version) {
    return '$version sürümü mevcut';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return '$version sürümü mevcut.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Güncelleme kontrolü, zorlanan çevrimdışı mod tarafından engellendi.';

  @override
  String get settingsUpdateCheckFailed =>
      'Şu anda kontrol mümkün değil (ağ yok veya sunucuya ulaşılamıyor) — uygulama çevrimdışı normal çalışmaya devam eder.';

  @override
  String get settingsUpdateInfoText =>
      'Uygulama tamamen çevrimdışı çalışır. Yalnızca güncelleme kontrolü interneti kullanır: Küçük bir sürüm dosyası indirir ve sürümü karşılaştırır — cihazından hiçbir veri gönderilmez. Güncellemeleri sürüm sayfasından kendin indirirsin; uygulama kendi kendine hiçbir şey kurmaz.';

  @override
  String get settingsUpdateUpToDate => 'En güncel sürümdesin.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Derleme $buildString)';
  }

  @override
  String get signAnyway => 'Yine de imzala';

  @override
  String get signBackToCheck => 'Kontrole geri dön';

  @override
  String get signBothRequired =>
      'Her iki imza da gereklidir (lütfen düzgün imzala, yalnızca dokunma).';

  @override
  String get signChooseTitle => 'İmza seç';

  @override
  String get signClearSignature => 'İmzayı sil';

  @override
  String get signConfirmMessage =>
      'İmzaladıktan sonra tutanak kilitlenir ve artık değiştirilemez. Hash zinciri dondurulur. Düzeltmeler bundan sonra yalnızca yeni sürüm olarak mümkündür.';

  @override
  String get signConfirmTitle => 'Teslim imzalansın mı?';

  @override
  String signCreatedOn(String date) {
    return '$date tarihinde oluşturuldu';
  }

  @override
  String signDeleteMessage(String name) {
    return '“$name” imzası, dosyalarıyla birlikte silinecek. Zaten oluşturulmuş PDF\'ler değişmeden kalır.';
  }

  @override
  String get signDeleteTitle => 'İmza silinsin mi?';

  @override
  String get signDeleteTooltip => 'İmzayı sil';

  @override
  String get signDeleted => 'İmza silindi.';

  @override
  String get signDisclaimerShort =>
      'İmzalar basit elektronik imzalardır ve eIDAS\'a göre nitelikli elektronik imza değildir. Hash zinciri, sonradan yapılan değişiklikleri fark edilebilir kılar.';

  @override
  String get signDisclaimerTime =>
      'Not: Zaman bilgileri cihaz saatinden gelir ve sahteciliğe karşı korumalı değildir. İmzalar, eIDAS\'a göre nitelikli elektronik imza değildir.';

  @override
  String get signDrawNew => 'Yeni çiz';

  @override
  String get signDrawNewEllipsis => 'Yeni çiz …';

  @override
  String get signDrawTitle => 'İmza çiz';

  @override
  String get signEmptyOrTooShort => 'İmza boş veya çok kısa.';

  @override
  String get signEmptyText =>
      'Henüz imza kaydedilmedi.\nBir imza çiz ve PDF\'lere gömmek için istediğin sıklıkta kullan.';

  @override
  String get signFileMissing => 'Dosya eksik!';

  @override
  String get signImageNote =>
      'İmza görüntü olarak eklenir. Bu dijital (kriptografik) bir imza değildir.';

  @override
  String get signIncompleteText =>
      'Bu maddeler hâlâ eksik. Şimdi kontrole geri dönebilir veya bilinçli olarak yine de imzalayabilirsin.';

  @override
  String get signIncompleteTitle => 'Tutanak henüz eksik';

  @override
  String get signInfoBody =>
      'Bir kez çiz, PDF sayfalarına istediğin sıklıkta yerleştir. Yalnızca çizgi çizimi (şeffaf) kaydedilir — bu, eIDAS\'a göre nitelikli bir elektronik imza değildir.';

  @override
  String get signInfoTitle => 'Kaydedilmiş imzalar ne işe yarar?';

  @override
  String get signIntro =>
      'Her iki taraf da doğrudan cihazda imzalar. Ardından hash zinciri hesaplanır ve teslim kilitlenir.';

  @override
  String signLandlordSignature(String name) {
    return 'Ev sahibinin imzası ($name)';
  }

  @override
  String get signNameHint => 'örn. Adım';

  @override
  String get signNameLabel => 'İmzanın adı';

  @override
  String get signNameRequired => 'Lütfen imza için bir ad belirt.';

  @override
  String get signNavSubtitleSigned => 'İmzaları ve hash zincirini kontrol et';

  @override
  String get signNavSubtitleUnsigned =>
      'Kiracı ve ev sahibi imzalar, hash zinciri dondurulur';

  @override
  String get signNoneYetLong =>
      'Henüz kaydedilmiş imza yok — önce „Kaydedilmiş İmzalar“ altında bir tane oluştur.';

  @override
  String get signNoneYetShort =>
      'Henüz imza kaydedilmedi — önce bir tane oluştur.';

  @override
  String get signNowButton => 'Şimdi imzala ve kilitle';

  @override
  String get signPadLabel => 'İmza';

  @override
  String get signPlaceTitle => 'İmzayı yerleştir';

  @override
  String get signRenderFailed => 'İmza işlenemedi.';

  @override
  String get signSaved => 'İmza kaydedildi.';

  @override
  String get signSavedFile => 'İmza kaydedildi (SVG dosyası)';

  @override
  String get signSavedTitle => 'Kaydedilmiş İmzalar';

  @override
  String get signSignedSubtitle => 'Bu teslim kilitli.';

  @override
  String get signSignedTitle => 'İmzalandı';

  @override
  String get signSigningButton => 'İmzalanıyor …';

  @override
  String get signSuccess => 'Teslim imzalandı ve kilitlendi.';

  @override
  String signTenantSignature(String name) {
    return 'Kiracının imzası ($name)';
  }

  @override
  String get signTitle => 'İmzala';

  @override
  String get signUndoStroke => 'Son çizgiyi geri al';

  @override
  String get signViewTitle => 'İmzaları görüntüle';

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
      other: '$wordsString kelime',
      one: '1 kelime',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString satır',
      one: '1 satır',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 karakter';

  @override
  String storageDeleteExportMessage(String name) {
    return '“$name” kalıcı olarak silinecek.';
  }

  @override
  String get storageDeleteExportTitle => 'Dışa aktarma silinsin mi?';

  @override
  String get storageDeleteExportTooltip => 'Dışa aktarmayı sil';

  @override
  String storageDeleteFileMessage(String path) {
    return '“$path” kalıcı olarak silinecek. Bu geri alınamaz.';
  }

  @override
  String get storageDeleteFileTitle => 'Dosya silinsin mi?';

  @override
  String get storageDeleteFileTooltip => 'Dosyayı sil';

  @override
  String get storageEmptyReport => 'Rapor yok.';

  @override
  String get storageExportsSection => 'Dışa aktarmalar';

  @override
  String get storageHealthSubtitle =>
      'Genişletilmiş kontrol: veritabanı, arama dizini, dosyalar, hash zincirleri, izinler, güncelleme ve çevrimdışı durumu. Salt okunur; onarımlar yalnızca açık işlemle.';

  @override
  String get storageIntegrityError => 'Veritabanı bütünlüğü: HATA';

  @override
  String get storageIntegrityNote =>
      'PRAGMA integrity_check ile kontrol edildi. Hata durumunda lütfen sağlam bir dosyadan yedek geri yükle.';

  @override
  String get storageIntegrityOk => 'Veritabanı bütünlüğü: sorunsuz';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString medya dosyası',
      one: '1 medya dosyası',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Dışa aktarma dosyası yok.';

  @override
  String get storageNoOrphans => 'Sahipsiz dosya bulunamadı.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString referanssız dosya',
      one: '1 referanssız dosya',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Bu dosyalar artık hiçbir kayıt tarafından kullanılmıyor. Silme kalıcıdır.';

  @override
  String get storageOrphansSection =>
      'Referanssız medya dosyaları (sahipsizler)';

  @override
  String get storageTitle => 'Depolama ve Bütünlük';

  @override
  String storageTotalSize(String size) {
    return 'Toplam boyut: $size';
  }

  @override
  String get subAddTitle => 'Abonelik ekle';

  @override
  String get subAmountLabel => 'Tutar';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/ay)';
  }

  @override
  String get subBillingLabel => 'Faturalandırma';

  @override
  String subCancelBySuffix(String date) {
    return '\nFesih tarihi: $date';
  }

  @override
  String get subCycleHalfyearly => 'altı aylık';

  @override
  String get subCycleMonthly => 'aylık';

  @override
  String get subCycleQuarterly => 'üç aylık';

  @override
  String get subCycleWeekly => 'haftalık';

  @override
  String get subCycleYearly => 'yıllık';

  @override
  String get subDeadlinePassedSuffix => ' — Son tarih geçti!';

  @override
  String subDeleteMessage(String title) {
    return '“$title” aboneliği silinecek.';
  }

  @override
  String get subDeleteTitle => 'Abonelik silinsin mi?';

  @override
  String get subEditTitle => 'Aboneliği düzenle';

  @override
  String get subEmpty =>
      'Abonelik veya sözleşme kaydedilmedi.\nAylık ve yıllık maliyetleri ve fesih sürelerini takip etmek için devam eden sözleşmelerini gir.';

  @override
  String get subFab => 'Abonelik';

  @override
  String subMarkCancelledMessage(String title) {
    return '“$title” aboneliği feshedildi olarak işaretlenecek ve artık aylık yüke dahil edilmeyecek.';
  }

  @override
  String get subMarkCancelledTitle => 'Feshedildi olarak işaretlensin mi?';

  @override
  String get subMarkCancelledTooltip => 'Feshedildi olarak işaretle';

  @override
  String get subMonthlyTotalTitle => 'Tüm aboneliklerin aylık yükü';

  @override
  String get subNextRenewalLabel => 'Sonraki yenileme / sözleşme bitişi';

  @override
  String get subNotFound => 'Abonelik bulunamadı.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'En geç fesih tarihi: $deadline (Yenileme: $renewal)';
  }

  @override
  String get subNoticePeriodHelper => '“Fesih tarihi” = yenileme eksi süre.';

  @override
  String subPerYear(String amount) {
    return 'yıllık: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projeksiyon: aylık $monthly · yıllık $yearly';
  }

  @override
  String get subProviderLabel => 'Sağlayıcı';

  @override
  String subRenewalSuffix(String date) {
    return '\nYenileme: $date';
  }

  @override
  String get subTitle => 'Abonelikler ve Sözleşmeler';

  @override
  String get termAidCatAll => 'Tümü';

  @override
  String get termAidCatBehoerde => 'Resmi kurumlar ve belgeler';

  @override
  String get termAidCatGeld => 'Para ve depozito';

  @override
  String get termAidCatUebergabe => 'Teslim';

  @override
  String get termAidCatUmzug => 'Taşınma ve lojistik';

  @override
  String get termAidCatVertrag => 'Sözleşme ve fesih';

  @override
  String get termAidDisclaimer =>
      'Günlük hayatta kısa bir yönlendirme — hukuki danışmanlık değildir.';

  @override
  String get termAidEntrySubtitle =>
      'Almanca teknik terimler çevrildi ve kısaca açıklandı';

  @override
  String get termAidExplanationLabel => 'Almanca açıklama';

  @override
  String get termAidGermanLabel => 'Almanca terim';

  @override
  String get termAidIntro =>
      'Kira ve taşınma ile ilgili Almanca teknik terimler — mektupları, sözleşmeleri ve belgeleri doğru sınıflandırabilmen için çevrildi ve kısaca açıklandı.';

  @override
  String get termAidNoResults => 'Terim bulunamadı.';

  @override
  String get termAidSearchHint => 'Terim ara …';

  @override
  String get termAidTitle => 'Almanca Terim Yardımı';

  @override
  String tplAddEntry(String label) {
    return '$label: Kayıt ekle';
  }

  @override
  String get tplAddItem => 'Kalem ekle';

  @override
  String get tplAlignCenter => 'Ortalanmış';

  @override
  String get tplAlignLeft => 'Solda';

  @override
  String get tplApply => 'Uygula';

  @override
  String get tplChangeDesign => 'Tasarımı değiştir';

  @override
  String get tplChoosePhoto => 'Fotoğraf seç';

  @override
  String get tplContinueToForm => 'Forma devam et';

  @override
  String get tplContinueToText => 'Metne devam et';

  @override
  String get tplCreatePdf => 'PDF oluştur';

  @override
  String get tplCustomRateHint => 'örn. 8,5';

  @override
  String get tplCustomRateLabel => 'Kendi oranı (yüzde olarak)';

  @override
  String get tplDesignIntro =>
      'Önce bir tasarım seç. Daha sonra aynı verilerle değiştirebilirsin.';

  @override
  String get tplDocumentGone => 'Bu belge artık mevcut değil.';

  @override
  String get tplDocumentNotFound => 'Belge bulunamadı';

  @override
  String get tplDocumentTextLabel => 'Belge metni (serbestçe düzenlenebilir)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kayıt $numberString';
  }

  @override
  String get tplExport => 'Dışa aktar';

  @override
  String get tplExportCancelled => 'Dışa aktarma iptal edildi.';

  @override
  String get tplFillAtLeastOneItem => 'Lütfen en az bir kalem doldur.';

  @override
  String tplFillField(String label) {
    return 'Lütfen „$label“ alanını doldur.';
  }

  @override
  String get tplFullTextNote => 'Her zaman tam metin PDF\'e alınır.';

  @override
  String get tplItemDescription => 'Açıklama';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kalem $numberString';
  }

  @override
  String get tplItemQuantity => 'Miktar';

  @override
  String get tplItemUnitPrice => 'Birim fiyat';

  @override
  String get tplItems => 'Kalemler';

  @override
  String get tplPdfSaved => 'PDF kaydedildi.';

  @override
  String get tplPdfSavedToVault => 'PDF kasaya kaydedildi.';

  @override
  String get tplPdfShared => 'PDF paylaşıldı.';

  @override
  String get tplPhotoTaken => 'Fotoğraf alındı.';

  @override
  String get tplRemoveEntry => 'Kaydı kaldır';

  @override
  String get tplRemoveItem => 'Kalemi kaldır';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Zorunlu alan eksik: $label';
  }

  @override
  String get tplReset => 'Sıfırla';

  @override
  String get tplSaveToVault => 'Kasaya kaydet';

  @override
  String get tplSaveToVaultAgain => 'Kasaya tekrar kaydet';

  @override
  String get tplSavedInVaultBanner => 'Bu PDF kasaya kaydedildi.';

  @override
  String get tplShare => 'Paylaş';

  @override
  String get tplSmallBusinessNote => 'Küçük işletme (§ 19 UStG): KDV yok.';

  @override
  String get tplStepDesign => 'Tasarım';

  @override
  String get tplStepForm => 'Form';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Adım $stepString / $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Metin';

  @override
  String tplTotalsGross(String gross) {
    return 'Toplam: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Net $net · KDV $vat';
  }

  @override
  String get tplTypoAccentColor => 'Vurgu/üst bant rengi';

  @override
  String get tplTypoBodyText => 'Gövde metni';

  @override
  String get tplTypoBodyWeight => 'Metin kalınlığı';

  @override
  String get tplTypoCustomColorLabel => 'Kendi rengi (Hex, örn. 37474F)';

  @override
  String get tplTypoDefault => 'Varsayılan';

  @override
  String tplTypoDesignNote(String name) {
    return 'Tasarım: $name — Değişiklikler taslakla kaydedilir.';
  }

  @override
  String get tplTypoFontFamily => 'Yazı tipi ailesi';

  @override
  String get tplTypoFontSizeTotal => 'Toplam yazı tipi boyutu';

  @override
  String get tplTypoHeaderAlign => 'Üst bilgi hizalaması';

  @override
  String get tplTypoHeadingLetterSpacing => 'Başlık harf aralığı';

  @override
  String get tplTypoHeadingWeight => 'Başlık kalınlığı';

  @override
  String get tplTypoHeadings => 'Başlıklar';

  @override
  String get tplTypoLineSpacing => 'Satır aralığı';

  @override
  String get tplTypoOverflowWarning =>
      'Not: Seçilen boyut çok büyük. Uzun bölümler bu nedenle başka sayfalara taşabilir veya sabit düzenlerde (kenar çubuğu/üst bant) taşabilir — önizleme sonucu değişmeden gösterir.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Metin rengi';

  @override
  String get tplTypography => 'Tipografi';

  @override
  String get tplWeightBold => 'Kalın';

  @override
  String get tplWeightLight => 'Hafif';

  @override
  String get tplWeightMedium => 'Orta';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'İnce';

  @override
  String get unitDays => 'Gün';

  @override
  String get unitMonths => 'Ay';

  @override
  String get unitWeeks => 'Hafta';

  @override
  String get vaultCategoryContract => 'Sözleşme';

  @override
  String get vaultCategoryIdCopy => 'Kimlik/kopya';

  @override
  String get vaultCategoryInsurance => 'Sigorta';

  @override
  String get vaultCategoryInvoice => 'Fatura';

  @override
  String get vaultCategoryOther => 'Diğer';

  @override
  String get vaultCategoryWarranty => 'Garanti';

  @override
  String get vaultCreateImportFile => 'Dosya içe aktar';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Mevcut dosyayı (PDF, görüntü, metin …) kasaya koy';

  @override
  String get vaultCreateNewTextDoc => 'Yeni metin belgesi';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Editörde yaz — biçimlendirme, tablolar ve görüntülerle, her zaman yeniden düzenlenebilir';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · fesih tarihi $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · bitiş $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · Hatırlatma açık';

  @override
  String get vaultDocumentFab => 'Belge';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Acil durum verileri yazdırılabilir PDF olarak';

  @override
  String get vaultEmptyCategory => 'Bu kategoride belge yok.';

  @override
  String get vaultEmptyDocuments =>
      'Kasada henüz belge yok.\nBelgeler dosya seçimiyle içe aktarılır ve cihazda kalır.';

  @override
  String get vaultFilterAll => 'Tümü';

  @override
  String get vaultNotes => 'Notlar';

  @override
  String get vaultNotificationsNotAllowed =>
      'Bildirimlere izin verilmiyor — son tarih uygulamada görünür kalır, ancak hatırlatma gelmez.';

  @override
  String get vaultPdfToolsTile => 'PDF araçları';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Birleştir, sıkıştır, imza göm, gerçekten karart';

  @override
  String get vaultSaving => 'Kaydediliyor …';

  @override
  String get vaultShare => 'Paylaş';

  @override
  String get vaultStatus => 'Durum';

  @override
  String get vaultSubsTileSubtitle =>
      'Aylık/yıllık maliyetler ve fesih süreleri';

  @override
  String get vaultTitle => 'Kasa ve Son Tarihler';

  @override
  String get vaultTitleRequired => 'Lütfen başlık gir';

  @override
  String get vaultUnitLabel => 'Birim';

  @override
  String get csvAddColumn => 'Sütun ekle';

  @override
  String get csvAddRow => 'Satır ekle';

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

    return 'Hücre $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Sütunu sil';

  @override
  String get csvDeleteRow => 'Satırı sil';

  @override
  String get csvEditorTitle => 'Tablo düzenleyici';

  @override
  String get csvExportCsv => 'CSV olarak dışa aktar';

  @override
  String get csvExportPdf => 'PDF olarak dışa aktar';

  @override
  String get csvFilterHint => 'Filtre (satırları filtrele)';

  @override
  String get csvFormulaHint =>
      'Not: =, +, - veya @ ile başlayan içerik, dışa aktarırken metin olarak etkisiz hale getirilir.';

  @override
  String get csvFormulaWarning =>
      'Bazı hücreler =, +, - veya @ ile başlıyor. Kaydederken ve dışa aktarırken, elektronik tablo programlarının bunları formül olarak çalıştırmaması için metin olarak etkisiz hale getirilirler.';

  @override
  String get csvFormulaWarningTitle => 'Formül koruması etkin';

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

    return 'Ayırıcı: $delimiter · Kodlama: $encoding · $rowsString satır · $colsString sütun';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Önizleme ilk $countString satırla sınırlıdır.';
  }

  @override
  String get csvSortAsc => 'Artan sırala';

  @override
  String get csvSortDesc => 'Azalan sırala';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabloda $cellsString hücre var — düzenleyici en fazla $maxString hücreyi destekler.';
  }

  @override
  String get docEditRaw => 'Ham metni düzenle';

  @override
  String get docFind => 'Ara';

  @override
  String get docFindHint => 'Arama metni';

  @override
  String get docFindNext => 'Sonraki';

  @override
  String get docFindPrevious => 'Önceki';

  @override
  String get docNoMatches => 'Eşleşme yok';

  @override
  String get docReplace => 'Değiştir';

  @override
  String get docReplaceAll => 'Tümünü değiştir';

  @override
  String get docReplaceHint => 'Değiştirme';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString değiştirme yapıldı.';
  }

  @override
  String get docxStructExportDocx => 'DOCX olarak dışa aktar';

  @override
  String get docxStructExportPdf => 'PDF olarak dışa aktar';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Başlık $levelString';
  }

  @override
  String get docxStructHint =>
      'Metnini düzenlemek için bir bloğa dokunun. Biçimlendirme ve resimler korunur.';

  @override
  String get docxStructListItem => 'Liste öğesi';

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

    return 'Tablo ($rowsString satır, $colsString sütun)';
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

    return 'Hücre $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Yapı düzenleyici';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Belgede $paragraphsString paragraf var — yapı düzenleyici en fazla $maxString paragrafı destekler.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'CSV dosyası kapatılmamış bir tırnak işareti içeriyor.';

  @override
  String get errTextOddUtf16Length =>
      'Metin dosyası hasarlı (UTF-16 için tek sayıda bayt).';

  @override
  String get errZipEntryTooLarge => 'Arşivdeki bir girdi çok büyük.';

  @override
  String get errZipInvalid => 'Arşiv geçerli bir ZIP değil.';

  @override
  String get errZipSuspiciousRatio =>
      'Arşivin şüpheli bir sıkıştırma oranı var ve reddedildi.';

  @override
  String get errZipTooLarge => 'Arşiv toplamda çok büyük.';

  @override
  String get errZipTooManyEntries => 'Arşiv çok fazla girdi içeriyor.';

  @override
  String get errZipUnsafeName =>
      'Arşiv güvenli olmayan bir dosya adı içeriyor ve reddedildi.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodlama: $encoding · Satır sonu: $lineEnding · Sürüm $versionString';
  }

  @override
  String get extDocImportedLabel => 'İçe aktarıldı';

  @override
  String get extDocLegacyFormat =>
      'Bu eski biçim (.doc/.odt) yalnızca saklanabilir ve paylaşılabilir. Düzenlemek için lütfen önce modern bir biçime (örn. DOCX) dönüştürün.';

  @override
  String get extDocLegacyTitle => 'Eski biçim — yalnızca görüntüleme';

  @override
  String get extDocOpenEditor => 'Düzenleyicide aç (kodlama korunur)';

  @override
  String get extDocProvenanceTitle => 'Köken';

  @override
  String get extDocReadFailed => 'Dosya okunamadı.';

  @override
  String get extDocRedo => 'Yinele';

  @override
  String get extDocSaveBackFailed =>
      'Aslına geri kaydetme başarısız oldu — kasadaki kopya kaydedildi.';

  @override
  String get extDocSaveBackNoGrant =>
      'Aslı için yazma izni yok — kasadaki kopya kaydedildi.';

  @override
  String get extDocSaveToOriginal => 'Aslına kaydet';

  @override
  String get extDocSavedToOriginal => 'Aslına ve kasaya kaydedildi.';

  @override
  String get extDocTooLarge => 'Dosya açılmak için çok büyük.';

  @override
  String get extDocTooLargeForEditor => 'Dosya düzenleyici için çok büyük.';

  @override
  String get extDocUndo => 'Geri al';

  @override
  String get extDocUnsupported =>
      'Bu biçim yalnızca saklanabilir ve paylaşılabilir.';

  @override
  String get extDocVersionLabel => 'Sürüm';
}
