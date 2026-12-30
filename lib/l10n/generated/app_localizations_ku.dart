// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kurdish (`ku`).
class AppLocalizationsKu extends AppLocalizations {
  AppLocalizationsKu([String locale = 'ku']) : super(locale);

  @override
  String get add => 'Lê zêde bike';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Ji bo $countString radestkirin(an) haşên pêkhateyan tune ne (daneyên kevin) — li wir tenê encama giştî ya zincîrê derbasdar e.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Pêkhate(ên) cuda: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Radestkirin $label ($id): zincîr li hev NAYÊ.';
  }

  @override
  String get auditChainNone =>
      'Radestkirinên îmzekirî tune ne — tiştek ji bo kontrolê tune.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Hemû $totalString radestkirin(ên) îmzekirî hatin piştrastkirin (haşa zincîrê û, li cihê ku hebin, haşên pêkhateyan li hev tên).';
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

    return '$okString ji $totalString radestkirin(ên) îmzekirî hatin piştrastkirin, $failuresString bi cudahî/çewtî. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString radestkirin(ên) îmzekirî hene, lê piştrastkirin di vê çarçoveyê de ne gengaz bû.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Radestkirin $id: piştrastkirin bi ser neket ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Kontrole yekparebûnê nehat kirin ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Herwiha $countString binpêkirin(ên) kilîta biyanî (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check encamek neda.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (bi peyvê). PRAGMA foreign_key_check: binpêkirin tune. Versiyona şemayê $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Ji kerema xwe backupekê ji pelekî saxlem vegerîne.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check ragihand: $violations';
  }

  @override
  String get auditFilesClean => 'Pelên sêwî û pelên winda tune ne.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString tomar(ên) danegihê bê pel (winda): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pel(ên) sêwî bê tomara danegihê. ';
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

    return '$onDiskString pel di peldanka medyayê de, $referencedString rêyên referanskirî, $thumbnailsString wêney(ên) biçûk (jêderkkirî, bê referansa xwe). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString rêz(ên) endeksê tomarên ku êdî tune ne nîşan didin (encamên lêgerînê yên kevin gengaz in).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Fermana FTS5 „integrity-check“ çewtiyek ragihand.';

  @override
  String get auditFtsIntegrityOk =>
      'Fermana FTS5 „integrity-check“ bi serkeftî xebitî (avahiya hundirîn a endeksê baş e).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Fermana FTS5 „integrity-check“ ji aliyê versiyona SQLite ya pêvekirî ve nayê piştgirîkirin — li şûna wê berhevkirina referansan a li jêr hat kontrolkirin.';

  @override
  String get auditFtsMissing =>
      'Tabloya FTS5 „search_index“ tune — lêgerîna nivîsa tam vedigere lêgerîna LIKE ya hêdîtir.';

  @override
  String get auditFtsNoDangling =>
      'Tu rêzên endeksê tomarên jêbirî nîşan nadin.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Rêzên endeksê: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Hemû $totalString pelên bi haşa tomarkirî hatin kontrolkirin (kêmkirina nimûneyê pêwîst nebû).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pel bi haşa tomarkirî re li hev NAYÊN an winda ne: $list';
  }

  @override
  String get auditHashesNone =>
      'Pelên bi SHA-256 ya tomarkirî tune ne — tiştek ji bo kontrolê tune.';

  @override
  String get auditHashesOkSuffix => 'Hemû haşên kontrolkirî li hev tên.';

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

    return 'Nimûneya $checkedString pelan (ji $totalString pelên bi haşa tomarkirî; ji ber sedemên performansê bi $limitString hatiye sînorkirin, hilbijartin li gorî rêza rêyan — $restString pelên mayî ne beşek ji nimûneyê bûn).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Moda offline bi zorê“ VEKIRÎ ye: kontrola nûvekirinê bi temamî hatiye astengkirin, tu gihîştina înternetê pêk nayê.';

  @override
  String get auditOfflineNotForced =>
      '„Moda offline bi zorê“ GIRTI ye: tekane bikaranîna torê ya sepanê kontrola nûvekirinê ya bijarte dimîne; hemû fonksiyon offline dixebitin.';

  @override
  String get auditPermBootPurpose =>
      'Piştî ji nû ve destpêkirina cîhazê bîranînan ji nû ve plan bike.';

  @override
  String get auditPermCameraPurpose => 'Skanera QR û wêne di sepanê de.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString destûr di manifestê de hatine diyarkirin. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Tenê ji bo kontrola nûvekirinê (pelê versiyonê yê biçûk).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Di dema xebitandinê de yek bi yek nayê kontrolkirin (mekanîzmayeke heyî tune) — tenê hatiye diyarkirin.';

  @override
  String get auditPermNotificationsPurpose =>
      'Bîranînên herêmî yên maweyên dawî.';

  @override
  String get auditPermRuntimeDenied =>
      'Rewşa dema xebitandinê: NEHATIYE dayîn.';

  @override
  String get auditPermRuntimeGranted => 'Rewşa dema xebitandinê: hatiye dayîn.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Rewşa dema xebitandinê li vir nayê pirsîn.';

  @override
  String get auditPermRuntimeUnknown =>
      'Rewşa dema xebitandinê nayê diyarkirin.';

  @override
  String get auditPermVibratePurpose => 'Lerizîn di agahdariyan de.';

  @override
  String get auditReasonHashDiffers => 'Haş cuda ye';

  @override
  String get auditReasonMissing => 'Pel winda ye';

  @override
  String get auditReasonUnreadable => 'nayê xwendin';

  @override
  String get auditSourceDefectPhoto => 'Wêneya kêmasî';

  @override
  String get auditSourceMeterPhoto => 'Wêneya jimêrê';

  @override
  String get auditSourceMoveCasePhoto => 'Wêneya vegerandin/zerarê';

  @override
  String get auditSourceSignature => 'Îmzeya tomarkirî (SVG)';

  @override
  String get auditSourceVaultDocument => 'Belgeya qaseyê';

  @override
  String get auditTitleDbIntegrity => 'Yekparebûna danegihê';

  @override
  String get auditTitleFileHashes => 'Haşên pelan (SHA-256)';

  @override
  String get auditTitleFiles => 'Berhevkirina pelan';

  @override
  String get auditTitleFts => 'Endeksa lêgerînê (FTS5)';

  @override
  String get auditTitleHashChain => 'Zincîra haşê ya radestkirinên îmzekirî';

  @override
  String get auditTitleOfflineMode => 'Moda offline';

  @override
  String get auditTitlePermissions => 'Destûr';

  @override
  String get auditTitleUpdateCheck => 'Kontrola nûvekirinê ya dawî';

  @override
  String get auditUpdateNotStored =>
      'Nehatiye tomarkirin: sepan niha dem û encama kontrola nûvekirinê bi domdarî tomar nake — encam tenê di rûniştina heyî de di Mîhengan de („Li nûvekirinan bigere“) xuya dibe. Ji ber vê yekê demeke kevintir bi rastî nayê nîşandan.';

  @override
  String get backup => 'Backup';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tomar',
      one: '1 tomar',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Ji kerema xwe li jêr piştrast bike: şîfre winda bû = backup winda bû.';

  @override
  String get backupContinue => 'Bidomîne';

  @override
  String get backupContinueWithout => 'Bêyî wê bidomîne';

  @override
  String get backupCreateFull => 'Backupa tam a şîfrekirî çêbike';

  @override
  String get backupCreatePartial => 'Backupa qismî ya şîfrekirî çêbike';

  @override
  String get backupEnterPasswordFirst =>
      'Ji kerema xwe pêşî şîfreya backupê binivîse.';

  @override
  String get backupExportCancelled =>
      'Backup di peldanka sepanê de ye (hinardekirin hat betalkirin).';

  @override
  String get backupFailed => 'Backup bi ser neket';

  @override
  String get backupFreeSpaceNote =>
      'Ji kerema xwe berî çêkirinê kontrol bike ku li cihê armancê cihê vala yê têr heye — cihê vala ji hundirê sepanê bi pêbawerî nayê pirsîn.';

  @override
  String get backupFromNewerVersion =>
      'Ev backup ji versiyoneke sepanê ya nûtir tê. Ji kerema xwe pêşî sepanê nû bike — tiştek nehat guhertin.';

  @override
  String get backupFullSelectionNote =>
      'Hemû beş hatin hilbijartin: backupeke tam dê were çêkirin.';

  @override
  String get backupLoadingOverview => 'Stok tê xwendin …';

  @override
  String get backupLossCheckbox =>
      'Ez dizanim: eger ez şîfreyê winda bikim, backup bi temamî winda dibe.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor tiştekî li ser serveran tomar nake. Backupa şîfrekirî tekane ewlehî ye. Bêyî şîfreyê kes nikare backupê veke — piştgirî jî nikare. Şîfre winda bû = backup winda bû.';

  @override
  String get backupNoCloudTitle => 'Backupa ewrê tune';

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

    return '$area: $recordsString tomar, $mediaString pelên medyayê ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Danegih: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Cihê pêwîst ê texmînkirî ji bo hilbijartinê: $size (texmîn)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Cihê pêwîst ê texmînkirî ji bo hilbijartinê: $size (texmîn, sînorê jorîn — backupeke qismî bi gelemperî biçûktir e)';
  }

  @override
  String get backupOverviewLoadFailed => 'Pêşdîtin nehat barkirin';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versiyona sepanê $appVersion · Şemaya danegihê $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Beşên $areas ji backupê hatin vegerandin. Hemû beşên din neguhertî ne. Pêwîstî bi ji nû ve destpêkirina sepanê tune.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Vegerandina qismî qediya';

  @override
  String get backupPartialSelectionNote =>
      'Backupa qismî: tenê beşên hilbijartî dikevin backupê; di vegerandinê de hemû beşên din neguhertî dimînin.';

  @override
  String get backupPasswordLabel => 'Şîfreya backupê (herî kêm 10 tîp)';

  @override
  String get backupPasswordRepeatLabel => 'Şîfreyê dubare bike';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Hêza şîfreyê: $strengthString ji 4';
  }

  @override
  String get backupPasswordsMismatch => 'Şîfre li hev nayên.';

  @override
  String get backupPickFile => 'Pelê backupê hilbijêre û pêşdîtinê bibîne';

  @override
  String get backupRestoreAborted =>
      'Vegerandin hat betalkirin — tiştek nehat guhertin.';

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

    return 'Barkirin: $movesString, Belge: $documentsString, Pelên medyayê: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Daneyên te yên heyî nehatin guhertin.';

  @override
  String get backupRestoreDoneMessage =>
      'Ji kerema xwe niha sepanê bi temamî bigire û ji nû ve veke da ku danegiha vegerandî were vekirin.';

  @override
  String get backupRestoreDoneTitle => 'Vegerandin qediya';

  @override
  String get backupRestoreFullNote =>
      'Daneyên heyî pêşî di peldanka sepanê de tên ewlekirin û paşê bi backupê tên guhertin. ';

  @override
  String get backupRestoreFullTitle => 'Backup were vegerandin?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Di $createdAt de hat çêkirin\nVersiyona sepanê $appVersion, Şema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Têbinî: bê kopiyeke ewlehiyê tê domandin.';

  @override
  String get backupRestoreOperation => 'Vegerandin';

  @override
  String get backupRestorePartialNote =>
      'Tenê beşên ku tê de ne dê werin guhertin; hemû daneyên din neguhertî dimînin. ';

  @override
  String get backupRestorePartialTitle => 'Backupa qismî were vegerandin?';

  @override
  String get backupRestorePasswordLabel => 'Şîfreya backupê';

  @override
  String get backupRestoreSafetyOffer =>
      'Berî wê, backupeke ewlehiyê ya stoka heyî tê pêşniyarkirin.';

  @override
  String get backupRestoreScopeFull => 'Backupa tam';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Qad: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Backupa qismî ($areas)';
  }

  @override
  String get backupRestoreSection => 'Backupê vegerîne';

  @override
  String get backupSafetyCreated =>
      'Backupeke ewlehiyê ya stoka heyî di peldanka sepanê de hat çêkirin.';

  @override
  String get backupSafetyPasswordLabel => 'Şîfreya backupa ewlehiyê';

  @override
  String get backupSafetyText =>
      'Berî vegerandinê, stoka heyî dikare wek backupeke tam a cuda (navê pelê bi „sicherheit“) were ewlekirin. Bi vî awayî vegerandin dikare were paşvegerandin.';

  @override
  String get backupSafetyTitle => 'Backupa ewlehiyê çêbibe?';

  @override
  String get backupSaveAndContinue => 'Ewle bike & bidomîne';

  @override
  String get backupSaved =>
      'Backup hat tomarkirin. Pel û şîfreyê cuda û bi ewlehî biparêze.';

  @override
  String get backupSelectAreaRequired =>
      'Ji kerema xwe herî kêm beşekê hilbijêre.';

  @override
  String get backupShared => 'Backup hat parvekirin.';

  @override
  String get backupSignatureNote =>
      'Têbinî li ser îmzeyê: sepan bi xwe bi pêbawerî nikare bibêje ka ev sazkirin versiyoneke testê ye an versiyoneke bi rêkûpêk îmzekirî ye. Eger ev sazkirin hêj versiyoneke testê be, versiyoneke paşê bi rêkûpêk îmzekirî nikare bi hêsanî li ser wê were sazkirin — wê demê pêşî backupekê çêbike, versiyona kevin rake û backupê di versiyona nû de vegerîne.';

  @override
  String get backupStep1Overview => 'Gav 1: Pêşdîtin';

  @override
  String get backupStep2Areas => 'Gav 2: Beşan hilbijêre';

  @override
  String get backupStep3Password => 'Gav 3: Şîfre';

  @override
  String get backupStep4Create => 'Gav 4: Çêbike & hinarde bike';

  @override
  String get backupTitle => 'Backup & Vegerandin';

  @override
  String get backupUnderstood => 'Fêm kir';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Şîfre şaş e an pel xerabûyî ye — tiştek nehat guhertin.';

  @override
  String get boxAddItem => 'Tişt lê zêde bike';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tişt',
      one: '1 tişt',
    );
    return 'Qutî dê bi $_temp0 bi temamî were jêbirin. Hejmara qutiyê ji nû ve nayê bikaranîn.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Qutiya $numberString were jêbirin?';
  }

  @override
  String get boxDeleteTooltip => 'Qutiyê jê bibe';

  @override
  String get boxHistoryEmpty => 'Hêj guhertinên rewşê nehatine tomarkirin.';

  @override
  String get boxHistoryError => 'Dîrok nehat barkirin.';

  @override
  String get boxHistoryLoading => 'Dîrok tê barkirin …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ dê ji qutiyê were rakirin.';
  }

  @override
  String get boxItemDeleteTitle => 'Tişt were jêbirin?';

  @override
  String get boxItemDeleteTooltip => 'Tiştî jê bibe';

  @override
  String boxItemDisassembly(String note) {
    return '\nJihevkirin: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Jihevkirin (bijarte)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nFirehiya derî: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Firehiya derî (cm, bijarte)';

  @override
  String get boxItemEditTitle => 'Tiştî sererast bike';

  @override
  String get boxItemEditTooltip => 'Tiştî sererast bike';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Nirxa texmînkirî: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Dîroka rewşê';

  @override
  String get boxItemNameLabel => 'Nav *';

  @override
  String get boxItemNotesLabel => 'Têbinî';

  @override
  String get boxItemQuantityLabel => 'Hejmar';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Hejmar: $quantityString · Rewş: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nDerence/Gihîştin: $note';
  }

  @override
  String get boxItemStairsLabel => 'Derence / Gihîştin (bijarte)';

  @override
  String get boxItemStatusDamaged => 'zerar dîtiye';

  @override
  String get boxItemStatusMissing => 'winda ye';

  @override
  String get boxItemStatusPacked => 'hatiye pakkirin';

  @override
  String get boxItemStatusUnpacked => 'hatiye vekirin';

  @override
  String get boxItemValueLabel => 'Nirxa texmînkirî (bijarte)';

  @override
  String get boxItemsEmpty => 'Hêj di vê qutiyê de tişt tune ne.';

  @override
  String get boxItemsTotalLabel => 'Koma nirxên texmînkirî';

  @override
  String get boxLabelField => 'Etîket';

  @override
  String get boxNotFound => 'Qutî nehat dîtin.';

  @override
  String get boxNotesField => 'Têbinî';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Qutî $numberString';
  }

  @override
  String get boxOpenFirst => 'Pêşî veke';

  @override
  String get boxOpenFirstHint =>
      'Ev qutî li cihê armancê pêşî tê bikaranîn (nîşan di lîsteya qutiyan de).';

  @override
  String get boxRoomField => 'Odeya armancê';

  @override
  String get boxSaveButton => 'Qutiyê tomar bike';

  @override
  String get boxSavedMessage => 'Qutî hat tomarkirin.';

  @override
  String get boxSectionItems => 'Tişt';

  @override
  String get boxSegPacking => 'Pakkirin';

  @override
  String get boxSegSealed => 'Girtî';

  @override
  String get boxSegTransit => 'Veguhastin';

  @override
  String get boxSegUnpacked => 'Vekirî';

  @override
  String get boxStatusHistoryTitle => 'Dîroka rewşa qutiyê';

  @override
  String get boxStatusPacking => 'tê pakkirin';

  @override
  String get boxStatusSealed => 'hatiye girtin';

  @override
  String get boxStatusTransit => 'di veguhastinê de';

  @override
  String get boxStatusUnpacked => 'hatiye vekirin';

  @override
  String boxTargetPrefix(String room) {
    return 'Armanc: $room';
  }

  @override
  String get boxTitle => 'Qutî';

  @override
  String get boxesAddLabel => 'Qutî';

  @override
  String get boxesEmpty =>
      'Hêj qutî tune ne. Qutiya yekem çêbike — hejmar û koda QR bixweber tên dayîn.';

  @override
  String get boxesNoOpenFirst =>
      'Qutiyên pêşî-vekirinê nehatine nîşankirin. Nîşankirin di qutiyê de tê danîn.';

  @override
  String get boxesOnlyOpenFirst => 'Tenê qutiyên pêşî-vekirinê';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString ji $totalString qutiyan';
  }

  @override
  String get boxesOpenFirstHint =>
      'Qutiyên ku li cihê armancê pêşî tên vekirin nîşan bide';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString ji $totalString qutiyan hatine pakkirin';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Rêjeya pakkirinê li gorî odeya armancê';

  @override
  String get boxesTitle => 'Qutî';

  @override
  String get cancel => 'Betal bike';

  @override
  String get cancelPkgCreateAction => 'Çêbike';

  @override
  String get cancelPkgCreateTitle => 'Pakêta betalkirinê çêbike';

  @override
  String get cancelPkgDeleteMessage =>
      'Pakêt dê bi belgeya şandina xwe re were jêbirin. Peyman û reşnivîsa betalkirinê dimînin.';

  @override
  String get cancelPkgDeleteTitle => 'Pakêta betalkirinê were jêbirin?';

  @override
  String get cancelPkgDraftDeleted => 'Reşnivîs hat jêbirin';

  @override
  String get cancelPkgEditTitle => 'Pakêta betalkirinê sererast bike';

  @override
  String get cancelPkgEmpty =>
      'Hêj ji bo vê peymanê pakêteke betalkirinê tune.';

  @override
  String get cancelPkgFab => 'Pakêt';

  @override
  String cancelPkgForTitle(String title) {
    return 'Ji bo: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Biçe beşa Şablonan';

  @override
  String get cancelPkgIntro =>
      'Sepan tiştekî naşîne. Pakêt tenê şandina betalkirina te ya xwe belge dike — reşnivîs, rêya şandinê, dîrok û hejmara şopandinê li yek cihî.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Betalkirin: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Şandin: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Hejmara şopandinê: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Pakêtên betalkirinê nehatin barkirin';

  @override
  String get cancelPkgNewTemplateAction =>
      'Betalkirineke nû di beşa Şablonan de çêbike';

  @override
  String get cancelPkgNoDraft =>
      'Hêj reşnivîseke betalkirinê tune. Pêşî di beşa Şablonan de betalkirinekê çêbike — pakêt dikare bê reşnivîs jî were çêkirin û paşê were girêdan.';

  @override
  String get cancelPkgNoSendNote =>
      'Sepan betalkirinê naşîne — pakêt tenê şandina te ya xwe belge dike.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (şabloneke din)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Dîroka şandinê';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' di $date de';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-name';

  @override
  String get cancelPkgSentViaLabel => 'Rêya şandinê';

  @override
  String get cancelPkgSentViaNone => 'Hêj nehatiye şandin';

  @override
  String get cancelPkgSentViaPersonal => 'Bi xwe hatiye radestkirin';

  @override
  String get cancelPkgSentViaPortal => 'Portala online';

  @override
  String get cancelPkgSentViaPost => 'Poste';

  @override
  String get cancelPkgStatusAcknowledged => 'Hatiye piştrastkirin';

  @override
  String get cancelPkgStatusCancelled => 'Hatiye betalkirin';

  @override
  String get cancelPkgStatusDraft => 'Reşnivîs';

  @override
  String get cancelPkgStatusSent => 'Hatiye şandin';

  @override
  String get cancelPkgTemplateLabel => 'Betalkirin (reşnivîsa şablonê)';

  @override
  String get cancelPkgTitle => 'Pakêta betalkirinê';

  @override
  String get cancelPkgTrackingLabel =>
      'Hejmara şopandinê (nivîsa azad, bijarte)';

  @override
  String get cancelPkgWithoutDraft => 'Bê reşnivîs';

  @override
  String get checklistAddTask => 'Erk';

  @override
  String get checklistCategoryAdmin => 'Daîre & Qeydkirin';

  @override
  String get checklistCategoryContracts => 'Peyman';

  @override
  String get checklistCategoryFinance => 'Darayî';

  @override
  String get checklistCategoryHome => 'Xanî & Pakkirin';

  @override
  String get checklistCategoryOther => 'Yên din';

  @override
  String get checklistCustomTaskTitle => 'Erka xwe';

  @override
  String get checklistDisclaimer =>
      'Maweyên dawî (wek mînak guhertina navnîşanê) nirxên rêberiyê yên asayî ne û li gorî şaredariyê cuda ne — ji kerema xwe li cih kontrol bike. Şîreta hiqûqî nîne.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · dawî dibe $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Erk tune ne.';

  @override
  String get checklistFieldCategory => 'Kategorî';

  @override
  String get checklistFieldDescription => 'Danasîn';

  @override
  String get checklistFieldOffsetHelper =>
      'wek mînak -14 = 14 roj berê, 7 = piştî';

  @override
  String get checklistFieldOffsetLabel => 'Roj li gorî roja barkirinê';

  @override
  String get checklistFieldTitle => 'Sernav *';

  @override
  String get checklistNoMovingDay =>
      'Roja barkirinê nehatiye diyarkirin — maweyên dawî bê dîrok tên nîşandan. Roja barkirinê di barkirinê de binivîse.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Cudahî $daysString roj';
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

    return 'Pêşveçûn: $doneString ji $totalString';
  }

  @override
  String get checklistTitle => 'Lîsteya kontrolê';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Çewtî';

  @override
  String get commonGenericError =>
      'Mixabin, ew bi ser neket. Ji kerema xwe dîsa biceribîne.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation bi ser neket.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation bi ser neket: $detail';
  }

  @override
  String get commonRetry => 'Dîsa biceribîne';

  @override
  String get commonShowFullText => 'Nivîsa tam nîşan bide';

  @override
  String get commonShowLess => 'Kêmtir nîşan bide';

  @override
  String commonSomethingWrong(String error) {
    return 'Tiştek şaş çû.\n$error';
  }

  @override
  String get composeAddPage => 'Rûpelê lê zêde bike';

  @override
  String get composeCreateAndSave => 'PDFê çêbike û di qaseyê de tomar bike';

  @override
  String get composeCreateFailed => 'Çêkirin bi ser neket';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rûpel',
      one: '1 rûpel',
    );
    return 'PDF hat çêkirin û di qaseyê de hat tomarkirin ($_temp0, SHA-256: $hash). Ew bi rêya lîsteya belgeyan di viewerê de tê vekirin.';
  }

  @override
  String get composeDeleteElement => 'Hêmanê jê bibe';

  @override
  String get composeDeletePage => 'Rûpelê jê bibe';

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
      other: '$countString hêman',
      one: '1 hêman',
    );
    return 'Rûpela $pageString bi $_temp0 dê ji pêkhateyê were rakirin.';
  }

  @override
  String get composeDeletePageTitle => 'Rûpel were jêbirin?';

  @override
  String get composeEditText => 'Nivîsê sererast bike';

  @override
  String get composeElementsHeading => 'Hêmanên rûpelê (rêza xêzkirinê):';

  @override
  String get composeEnterTitle => 'Ji kerema xwe sernavekî binivîse.';

  @override
  String get composeExportExtra => 'PDFa çêkirî herwiha hinarde bike';

  @override
  String get composeExportExtraSaved => 'PDF herwiha hat tomarkirin.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rûpel',
      one: '1 rûpel',
    );
    return 'bi vê mezinahiya nivîsê nêzîkî $_temp0 yên vê formatê tije dike';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Her tim nivîsa tam tê hinardekirin.';

  @override
  String get composeFullTextNote =>
      'Her tim nivîsa tam tê girtin û hinardekirin — qad bi nivîsa dirêj tenê beşekê nîşan dide.';

  @override
  String get composeLandscape => 'Formata berfereh';

  @override
  String get composeMoveUpDraw => 'Ber bi jor (li ser xêz bike)';

  @override
  String get composeNewPdf => 'PDFa nû';

  @override
  String get composeNoElements => 'Hêj hêman tune ne — li jor lê zêde bike.';

  @override
  String get composeOverflowWarning =>
      'Hişyarî: bloka nivîsê ji keviya jêrîn a rûpelê derbas dibe. Hinardekirin wê wek hatiye nivîsandin xêz dike — ji kerema xwe cih an mezinahiyê kontrol bike.';

  @override
  String get composePageBack => 'Rûpelê ber bi paş';

  @override
  String get composePageForward => 'Rûpelê ber bi pêş';

  @override
  String get composePortrait => 'Formata bilind';

  @override
  String get composeRedo => 'Dubare bike';

  @override
  String get composeTextBlock => 'Bloka nivîsê';

  @override
  String get composeTextMultilineLabel => 'Nivîs (pirrêz gengaz e)';

  @override
  String composeTextPreview(String preview) {
    return 'Nivîs: $preview';
  }

  @override
  String get composeTitleInVault => 'Sernav di qaseyê de';

  @override
  String get composeToggleVisibility =>
      'Nîşan bide/veşêre (hêmanên veşartî nayên hinardekirin)';

  @override
  String get composeUndo => 'Paşve bigire';

  @override
  String get composeWrapNote =>
      'Nivîs di blokê de tê pêçan. Pêçana nivîsa PDFê di hinardekirinê de girêdayî ye — pêşdîtin dikare hinekî cuda be.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rêzên pêçayî',
      one: '1 rêza pêçayî',
    );
    return 'nêzîkî $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Mesrefê binivîse';

  @override
  String get costsAddItem => 'Bend lê zêde bike';

  @override
  String get costsAddLabel => 'Mesref';

  @override
  String costsBudget(String amount) {
    return 'Budce: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budce bi $amount hatiye derbaskirin';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Cudahî: B − A)';
  }

  @override
  String get costsCompareLoading => 'Berhevkirin tê barkirin …';

  @override
  String get costsCompareTitle => 'Senaryoyan berhev bike';

  @override
  String get costsCreate => 'Çêbike';

  @override
  String get costsCreateScenario => 'Senaryoyê çêbike';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Tomara „$title“ dê were jêbirin.';
  }

  @override
  String get costsDeleteEntryTitle => 'Tomar were jêbirin?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Senaryoya „$name“ dê bi hemû bendan re were jêbirin.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Senaryo were jêbirin?';

  @override
  String get costsDeleteScenarioTooltip => 'Senaryoyê jê bibe';

  @override
  String get costsEmpty =>
      'Hêj mesref nehatine tomarkirin. Mesrefên barkirinê li vir binivîse — bi wêneya fatûreyê, eger hebe.';

  @override
  String get costsFieldAmount => 'Mîqdar (mesref)';

  @override
  String get costsFieldAmountPlain => 'Mîqdar';

  @override
  String get costsFieldDate => 'Dîrok';

  @override
  String get costsFieldKind => 'Cûre';

  @override
  String get costsFieldName => 'Nav *';

  @override
  String get costsFieldTitle => 'Danasîn *';

  @override
  String costsIncome(String amount) {
    return 'Hatiniyên: $amount';
  }

  @override
  String get costsInvalidAmount =>
      'Ji kerema xwe mîqdareke derbasdar binivîse.';

  @override
  String get costsItemDeleteTooltip => 'Bendî jê bibe';

  @override
  String get costsItemsError => 'Bend nehatin barkirin.';

  @override
  String get costsLoading => 'Tê barkirin …';

  @override
  String get costsNoBudget =>
      'Budce nehatiye danîn — di barkirinê de budceyekê binivîse da ku çîpa pêşveçûnê bibînî.';

  @override
  String get costsNoReceipt => 'Wêneya fatûreyê tune';

  @override
  String get costsOnlyInA => 'tenê di A de';

  @override
  String get costsOnlyInB => 'tenê di B de';

  @override
  String get costsReceiptButton => 'Fatûre';

  @override
  String get costsReceiptPresent => 'Wêneya fatûreyê heye';

  @override
  String get costsScenarioA => 'Senaryo A';

  @override
  String get costsScenarioAlternative => 'Senaryoya alternatîf';

  @override
  String get costsScenarioB => 'Senaryo B';

  @override
  String get costsScenarioEstimate => 'Texmîna mesrefan';

  @override
  String get costsScenarioInvoice => 'Fatûre';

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
      'Texmîn, fatûre û alternatîfan berhev bike';

  @override
  String get costsScenariosTitle => 'Senaryoyên mesrefan';

  @override
  String get costsSumLabel => 'Kom';

  @override
  String get costsTitle => 'Mesref & Budce';

  @override
  String costsTotalExpenses(String amount) {
    return 'Mesrefên giştî: $amount';
  }

  @override
  String get costsTotalLabel => 'Giştî';

  @override
  String get customRemindersBody =>
      'Agahdariyên herêmî berî roja betalkirinê an dawiya peymanê. Vala = bîranînên xwe tune ne.';

  @override
  String get customRemindersEmpty => 'Bîranînên xwe tune ne.';

  @override
  String get customRemindersTitle => 'Bîranînên xwe';

  @override
  String get dashboardActiveMove => 'Barkirina çalak';

  @override
  String get dashboardBackupOld => 'Backupa dawî ji 30 rojan kevntir e';

  @override
  String get dashboardBackupWarning =>
      'Bêyî backup, eger cîhaza te winda bibe daneyên te dê winda bibin. Backupeke şîfrekirî ya .utvault çêbike.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Betal bike: $title';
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

    return 'Lîsteya kontrolê: $doneString ji $totalString qediya';
  }

  @override
  String get dashboardLastHandover => 'Radestkirina dawî';

  @override
  String dashboardMovingDay(String date) {
    return 'Roja barkirinê: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Maweyên dawî yên bê';

  @override
  String get dashboardNoActiveMove => 'Barkirineke çalak tune';

  @override
  String get dashboardNoActiveMoveHint =>
      'Barkirinekê çêbike da ku qutiyan û lîsteya kontrolê bi kar bînî.';

  @override
  String get dashboardNoBackupYet => 'Hêj backupek nehatiye çêkirin';

  @override
  String get dashboardNoDeadlines => 'Maweyên dawî tune ne.';

  @override
  String get dashboardNoHandover => 'Hêj radestkirinek tune';

  @override
  String get dashboardSignedSuffix => ' · hatiye îmzekirin';

  @override
  String get dashboardTagline =>
      'Her tişt li ser vê cîhazê — bê hesab, bê tor.';

  @override
  String get dashboardVaultCardText =>
      'Belge, abonetiyên bi pêşhesabkirina mesrefan û karta acîl di tabloya Qaseyê de ne.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'di $daysString rojan de dawî dibe';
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
      other: 'Maweya dawî derbas bû (berî $daysString rojan)',
      one: 'Maweya dawî derbas bû (berî 1 rojê)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'îro dawî dibe';

  @override
  String get deadlineTomorrow => 'sibe dawî dibe';

  @override
  String get defectsFirstRecorded => 'cara yekem hatiye tomarkirin';

  @override
  String get defectsHeader => 'Kêmasî di demê de';

  @override
  String get defectsNoPhotos => 'Wêne tune ne';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tomarkirin',
      one: '1 tomarkirin',
    );
    return '$_temp0, yekem $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Wêne $date · Haş $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Rewşa odeyê: $condition · Giranî: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Rewşên odeyan di demê de';

  @override
  String get defectsSeverityMajor => 'mezin';

  @override
  String get defectsSeverityMinor => 'biçûk';

  @override
  String get defectsTimelineEmpty =>
      'Di radestkirinên vê xanî de kêmasî tune ne.';

  @override
  String get defectsTimelineTitle => 'Demxeta kêmasîyan';

  @override
  String get delete => 'Jê bibe';

  @override
  String get depositAdd => 'Depozîto';

  @override
  String get depositAmountLabel => 'Mîqdara depozîtoyê *';

  @override
  String get depositCreateTitle => 'Depozîtoyê çêbike';

  @override
  String get depositDeadlineKindReturn => 'Vegerandina depozîtoyê';

  @override
  String get depositDeadlineKindUtilities => 'Hesabkirina mesrefên zêde';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Maweyên dawî yên li vir hatine nivîsandin ji te ne. Sepan tenê wan tîne bîra te — ew rewşa hiqûqî kontrol nake û şîreta hiqûqî nade.';

  @override
  String get depositDeadlinesOwnTitle => 'Maweyên dawî têbiniyên xwe ne';

  @override
  String depositDeleteMessage(String amount) {
    return 'Tomara depozîtoyê ya $amount dê bi girêdanên belgeyên xwe re were jêbirin. Belgeyên girêdayî bi xwe di qaseyê de dimînin.';
  }

  @override
  String get depositDeleteTitle => 'Depozîto were jêbirin?';

  @override
  String get depositDeleted => 'Depozîto hat jêbirin.';

  @override
  String get depositEditTitle => 'Depozîtoyê sererast bike';

  @override
  String get depositEmpty =>
      'Hêj depozîto nehatiye tomarkirin.\nMîqdar, rewşa dayînê û maweyên dawî yên xwe çêbike — sepan dê wan bîne bîra te.';

  @override
  String depositHandoverLine(String address) {
    return 'Radestkirin: $address';
  }

  @override
  String get depositHint =>
      'Têbinî: maweyên dawî têbiniyên xwe ne. Sepan tenê wan tîne bîra te û şîreta hiqûqî nade.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Belgeyên girêdayî: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Belgeyên qaseyê yên girêdayî';

  @override
  String get depositMemoTitle => 'Benda bîranînê ya depozîtoyê';

  @override
  String get depositNextDeadline => 'Maweya dawî ya bê';

  @override
  String get depositNoVaultDocs =>
      'Di qaseyê de belge tune ne. Wek mînak pêşî meqbûza depozîtoyê di qaseyê de çêbike.';

  @override
  String get depositNotSet => 'nehatiye danîn';

  @override
  String get depositNotesLabel => 'Têbinî';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ji $daysString rojan ve derengmayî ye',
      one: 'ji 1 rojê ve derengmayî ye',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Mîqdara dayî (bijarte)';

  @override
  String depositPaymentLine(String status) {
    return 'Dayîn: $status';
  }

  @override
  String get depositPaymentOpen => 'vekirî';

  @override
  String get depositPaymentPaid => 'bi temamî hatiye dayîn';

  @override
  String get depositPaymentPartial => 'qismî hatiye dayîn';

  @override
  String get depositPaymentStatusLabel => 'Rewşa dayînê';

  @override
  String get depositRemoveDeadline => 'Maweya dawî rake';

  @override
  String get depositReturnDueLabel =>
      'Maweya dawî ya vegerandinê (têbiniya xwe)';

  @override
  String depositReturnDueLine(String date) {
    return 'Vegerandin heta: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Vegerandin: $status';
  }

  @override
  String get depositReturnOpen => 'vekirî';

  @override
  String get depositReturnPartial => 'qismî hatiye vegerandin';

  @override
  String get depositReturnReturned => 'bi temamî hatiye vegerandin';

  @override
  String get depositReturnStatusLabel => 'Rewşa vegerandinê';

  @override
  String get depositReturnWithheld => 'hatiye girtin';

  @override
  String get depositReturnedAmountLabel => 'Mîqdara vegerandî (bijarte)';

  @override
  String get depositSaved => 'Depozîto hat tomarkirin.';

  @override
  String depositTileTitle(String amount) {
    return 'Depozîto: $amount';
  }

  @override
  String get depositTitle => 'Qaseya Depozîtoyê';

  @override
  String get depositUtilitiesDueLabel =>
      'Maweya dawî ya hesabkirina mesrefên zêde (têbiniya xwe)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Hesabkirina mesrefên zêde heta: $date';
  }

  @override
  String get diffValueNo => 'Na';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rêz',
      one: '1 rêz',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'hatiye hilbijartin';

  @override
  String get diffValueYes => 'Erê';

  @override
  String get docAddTitle => 'Belgeyê lê zêde bike';

  @override
  String get docAddedLabel => 'Hatiye zêdekirin';

  @override
  String get docCategory => 'Kategorî';

  @override
  String get docContractEndLabel => 'Dawiya peymanê / dîroka bidawîbûnê';

  @override
  String docDeleteMessage(String title) {
    return 'Belgeya „$title“ û pelê wê dê ji qaseyê werin jêbirin.';
  }

  @override
  String get docDeleteTitle => 'Belge were jêbirin?';

  @override
  String get docDocxSaved => 'Belge hat tomarkirin.';

  @override
  String get docDocxTextLevelText =>
      'Nivîsa guhertî formatkirina beşa yekem a paragrafê (Run) digire. Tablo û wêne neguhertî dimînin, lê nayên sererastkirin. Berî tomarkirinê sepan encamê bi xwendina ji nû ve kontrol dike.';

  @override
  String get docDocxTextLevelTitle => 'Qata nivîsê ya belgeya Word';

  @override
  String get docDocxViewSubtitle =>
      'Paragrafên belgeyê tên nîşandan. Bi rêya „Nivîsê sererast bike“ (îkona pênûsê li jor) nivîsên paragrafan dikarin werin guhertin; tablo û wêne neguhertî dimînin, lê nayên sererastkirin.';

  @override
  String get docDocxViewTitle => 'Dîtina nivîsê ya belgeya Word';

  @override
  String get docEditImage => 'Wêneyê sererast bike';

  @override
  String get docEditInEditorTooltip => 'Di editorê de sererast bike';

  @override
  String get docEditMetadataTooltip => 'Metadaneyan sererast bike';

  @override
  String get docEditText => 'Nivîsê sererast bike';

  @override
  String get docEditWordText => 'Nivîsa Word sererast bike';

  @override
  String get docEmptyDocument => '(Belgeya vala)';

  @override
  String get docEmptyParagraphHint =>
      'Paragrafa vala — li vir nivîs dikare were zêdekirin';

  @override
  String get docExportAsDocx => 'Wek DOCX hinarde bike';

  @override
  String get docExportAsMarkdown => 'Wek Markdown hinarde bike';

  @override
  String get docExportAsPdf => 'Wek PDF hinarde bike';

  @override
  String get docExportCancelled => 'Hinardekirin hat betalkirin.';

  @override
  String get docExportOperation => 'Hinardekirin';

  @override
  String docExportSaved(String fileName) {
    return 'Hinardekirin hat tomarkirin: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Hinardekirin dê were parvekirin: $fileName';
  }

  @override
  String get docExportTooltip => 'Hinarde bike';

  @override
  String get docFallbackTitle => 'Belge';

  @override
  String get docFileLoadFailed => 'Pel nehat barkirin';

  @override
  String get docFileReplaced => 'Pel hat guhertin';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Pel hat guhertin: $size';
  }

  @override
  String get docFileSaved => 'Pel hat tomarkirin.';

  @override
  String get docGuaranteeHint =>
      'Têbinî: dîroka garantiyê têbiniya/texmîna te ya xwe ye. Sepan rewşa hiqûqî ya rewşa te ya taybet nizane — ev ne şîreta hiqûqî ye û ne maweyeke dawî ya kontrolkirî ye.';

  @override
  String get docGuaranteeUntilLabel => 'Garantî diqede di (têbiniya xwe)';

  @override
  String get docImageCannotShow => 'Wêne nayê nîşandan';

  @override
  String get docImageFallbackTitle => 'Wêne';

  @override
  String get docImageMissing => 'Wêne di peldanka sepanê de winda ye';

  @override
  String get docImageNotLoaded =>
      'Ev wêne nayê barkirin (di sepanê de wêneyên torê tune ne).';

  @override
  String get docImportAnyFile =>
      'Her pelekî îtxal bike (tenê tomar bike/parve bike)';

  @override
  String get docImportFileLabel => 'Pelê îtxal bike (PDF/wêne/nivîs/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Pel pelekî nivîsê yê UTF-8 ê derbasdar nîne û nayê sererastkirin.';

  @override
  String get docInvalidUtf8View =>
      'Pel pelekî nivîsê yê UTF-8 ê derbasdar nîne û nayê nîşandan.';

  @override
  String get docLinkCreateAction => 'Girê bide';

  @override
  String get docLinkCreateTitle => 'Girêdanê çêbike';

  @override
  String get docLinkDeleteMessage =>
      'Girêdan dê were rakirin. Belge bi xwe di qaseyê de dimînin.';

  @override
  String get docLinkDeleteTitle => 'Girêdan were jêbirin?';

  @override
  String get docLinkDeleteTooltip => 'Girêdanê jê bibe';

  @override
  String get docLinkDeletedDocument => 'Belgeya jêbirî';

  @override
  String get docLinkFab => 'Girêdan';

  @override
  String get docLinkKindLabel => 'Cûre';

  @override
  String get docLinkLabelHint => 'wek mînak Pêveka Nr. 2';

  @override
  String get docLinkLabelOptional => 'Danasîn (bijarte)';

  @override
  String get docLinkLoadFailed => 'Girêdan nehatin barkirin';

  @override
  String get docLinkNoSecondDocument =>
      'Hêj di qaseyê de belgeyeke duyem tune ku ev belge pê were girêdan.';

  @override
  String get docLinkRelationCancellation => 'Betalkirin';

  @override
  String get docLinkRelationInvoice => 'Fatûre';

  @override
  String get docLinkRelationRelated => 'Referanseke din';

  @override
  String get docLinkRelationSupplement => 'Pêvek / Temamkirin';

  @override
  String get docLinkTargetLabel => 'Nîşanî belgeyê dide';

  @override
  String get docLinksEmpty =>
      'Hêj girêdan tune ne.\nVê belgeyê wek mînak bi pêveka wê, betalkirina pê re an fatûreyekê ve girê bide.';

  @override
  String get docLinksIncoming => 'Ji aliyê … ve tê nîşandan';

  @override
  String get docLinksIntro =>
      'Dara malbatê nîşan dide ka kîjan belge bi hev re ne — wek mînak peyman, pêvek, betalkirin û fatûre.';

  @override
  String get docLinksNotOpened =>
      'Girêdan nayên vekirin — sepan bi temamî offline dixebite.';

  @override
  String get docLinksOutgoing => 'Nîşanî dide';

  @override
  String get docLinksTitle => 'Dara malbata peymanan';

  @override
  String get docLinksTooltip => 'Dara malbata peymanan (girêdan)';

  @override
  String get docLoadFailed => 'Belge nehat barkirin';

  @override
  String get docMimeTypeLabel => 'Cûreya pelê';

  @override
  String get docModifiedLabel => 'Herî dawî hatiye guhertin';

  @override
  String get docNextPage => 'Rûpela bê';

  @override
  String get docNoChanges => 'Guhertin tune ne.';

  @override
  String get docNoPreviewSubtitle =>
      'Pel di qaseyê de hatiye tomarkirin (bi haş û mezinahiyê) û dikare were parvekirin an bi rêya menuya parvekirinê di sepaneke din de were vekirin.';

  @override
  String get docNoPreviewTitle => 'Ji bo vê cûreya pelê pêşdîtin tune';

  @override
  String get docNotFound => 'Belge nehat dîtin.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Herî dereng betal bike di: $deadline (dawiya peymanê: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Berî dawiya peymanê, di yekîneya hilbijartî de.';

  @override
  String get docNoticePeriodLabel => 'Maweya betalkirinê';

  @override
  String get docOcrHelper =>
      'Nivîsa ji belgeyê li vir bixe da ku lêgerîna nivîsa tam wê bibîne. Naskirina nivîsê ya bixweber (OCR) dê di versiyoneke paşê de were — pêdiviya wê bi modelekî pêvekirî heye, ji ber ku sepan ji bo fonksiyonên wiha înternetê bi kar nayîne.';

  @override
  String get docOcrLabel => 'Nivîsa naskirî (bijarte)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Di editora nivîsa dewlemend de veke';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Rûpel $pageString ji $totalString';
  }

  @override
  String get docPageRenderFailed => 'Rûpel nehat renderkirin';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragraf $indexString';
  }

  @override
  String get docPrevPage => 'Rûpela berê';

  @override
  String get docPreview => 'Pêşdîtin';

  @override
  String get docRawText => 'Nivîsa xav';

  @override
  String get docReminderActivate => 'Bîranînê çalak bike';

  @override
  String get docReminderSubtitle =>
      'Agahdariya herêmî berî maweya dawî (standard 14 û 3 roj berê, di Mîhengan de tê guhertin). Bi heman pêşdeman ji bo dîroka garantiyê jî derbasdar e.';

  @override
  String get docRichReadError => 'Belgeya nivîsa dewlemend nehat xwendin.';

  @override
  String get docShareOpenOtherApp => 'Parve bike / di sepaneke din de veke';

  @override
  String get docShow => 'Nîşan bide';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Mezinahî';

  @override
  String get docStatusActive => 'Çalak';

  @override
  String get docStatusArchived => 'Arşîvkirî';

  @override
  String get docStatusCancelled => 'Hatiye betalkirin';

  @override
  String get docStatusHelper =>
      'Belgeyên betalkirî û arşîvkirî êdî bîranînan naçelînin.';

  @override
  String get docTableAddColumn => 'Stûn';

  @override
  String get docTableAddRow => 'Rêz';

  @override
  String get docTableApply => 'Bigire';

  @override
  String get docTableCellHint => 'Xane';

  @override
  String get docTableEditTitle => 'Tabloyê sererast bike';

  @override
  String get docTableFirstRowHeader => 'Rêza yekem rêza serî ye';

  @override
  String get docTableHeaderHint => 'Serî';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Stûna $indexString rake';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Rêza $indexString rake';
  }

  @override
  String get docTextHint => 'Nivîsa belgeyê';

  @override
  String get docTitleLabel => 'Sernav *';

  @override
  String get docTitlePlain => 'Sernav';

  @override
  String get docUnknown => 'nenas';

  @override
  String get docWarrantyUntilLabel => 'Garantî diqede di';

  @override
  String get done => 'Qediya';

  @override
  String get edit => 'Sererast bike';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tîp',
      one: '1 tîp',
    );
    return '$_temp0 · Her tim nivîsa tam tê girtin û hinardekirin.';
  }

  @override
  String get editorConvertNote =>
      'Nivîs bi temamî tê girtin û wek belgeyeke nivîsa dewlemend a nû tê tomarkirin — orîjînal neguhertî dimîne.';

  @override
  String get editorDiscard => 'Bavêje';

  @override
  String get editorDiscardBody => 'Belge hat guhertin, lê nehat tomarkirin.';

  @override
  String get editorDiscardTitle => 'Guhertin werin avêtin?';

  @override
  String get editorEditDocument => 'Belgeyê sererast bike';

  @override
  String get editorEditTable => 'Tabloyê sererast bike';

  @override
  String get editorExportDocx => 'Wek DOCX hinarde bike';

  @override
  String get editorExportMarkdown => 'Wek Markdown hinarde bike';

  @override
  String get editorExportOp => 'Hinardekirin';

  @override
  String get editorExportPdf => 'Wek PDF hinarde bike';

  @override
  String editorExportSaved(String fileName) {
    return 'Hinardekirin hat tomarkirin: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Hinardekirin dê were parvekirin: $fileName';
  }

  @override
  String get editorExportTooltip => 'Hinarde bike';

  @override
  String get editorFontHuge => 'Pir mezin';

  @override
  String get editorFontLarge => 'Mezin';

  @override
  String get editorFontMonospace => 'Firehiya sabît';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Biçûk';

  @override
  String get editorImageMissing => 'Wêne di peldanka sepanê de winda ye';

  @override
  String get editorImageNotDisplayable => 'Wêne nayê nîşandan';

  @override
  String get editorImageUnreadable => 'Wêne nehat xwendin';

  @override
  String get editorInsertImage => 'Wêneyê bixe';

  @override
  String get editorInsertTable => 'Tabloyê bixe';

  @override
  String get editorKeepEditing => 'Sererastkirinê bidomîne';

  @override
  String get editorLinksOffline =>
      'Girêdan nayên vekirin — sepan bi temamî offline dixebite.';

  @override
  String get editorLoadFailed => 'Belge nehat barkirin';

  @override
  String get editorNewDocument => 'Belgeya nû';

  @override
  String get editorNotRichText =>
      'Ev belge ne belgeyeke nivîsa dewlemend e an hatiye jêbirin.';

  @override
  String get editorNotUtf8 =>
      'Pel pelekî nivîsê yê UTF-8 ê derbasdar nîne û nayê veguhertin.';

  @override
  String get editorOpenInEditor => 'Di editorê de veke';

  @override
  String get editorPlaceholder => 'Nivîsê binivîse …';

  @override
  String get editorSaved => 'Belge hat tomarkirin.';

  @override
  String get editorSaving => 'Tê tomarkirin …';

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
  String get editorTableUnreadable => 'Tablo nehat xwendin';

  @override
  String get editorTitleLabel => 'Sernav';

  @override
  String get emergencyAllergiesLabel => 'Alerjî / bêtehamulî';

  @override
  String get emergencyBloodTypeLabel => 'Koma xwînê';

  @override
  String get emergencyContact1Label => 'Têkiliya acîl 1 (nav, telefon)';

  @override
  String get emergencyContact2Label => 'Têkiliya acîl 2 (nav, telefon)';

  @override
  String get emergencyContactsOnlySubject => 'Karta acîl — Tenê têkiliyên acîl';

  @override
  String get emergencyContactsOnlyText =>
      'Karteke kêmkirî ji bo parvekirinê çêdike ku tenê nav û her du têkiliyên acîl dihewîne — koma xwînê tune, derman tune, daneyên sîgortayê tune.';

  @override
  String get emergencyContactsOnlyTitle => 'Hinardekirin: Tenê têkiliyên acîl';

  @override
  String get emergencyInsuranceLabel => 'Sîgortaya tenduristiyê';

  @override
  String get emergencyMedicationsLabel => 'Derman';

  @override
  String get emergencyNameLabel => 'Nav';

  @override
  String get emergencyNotesLabel => 'Têbiniyên din';

  @override
  String get emergencyPdfPreviewTab => 'Pêşdîtina PDFê';

  @override
  String get emergencyPolicyNumberLabel => 'Hejmara sîgortakirî';

  @override
  String get emergencySaved => 'Karta acîl hat tomarkirin.';

  @override
  String get emergencySensitiveText =>
      'Karta acîl daneyên tenduristiyê dihewîne. Ew li ser cîhazê dimîne — PDFê tenê bi zanebûn bi kesên pêbawer re parve bike.';

  @override
  String get emergencySensitiveTitle => 'Daneyên hesas';

  @override
  String get emergencyShareContactsOnly =>
      'Tenê têkiliyên acîl wek PDF parve bike';

  @override
  String get emergencySharePdfTooltip => 'PDFê parve bike';

  @override
  String get emergencyTitle => 'Karta acîl';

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

    return 'Backup ji versiyoneke sepanê ya nûtir tê (şema $backupVersionString, tê piştgirîkirin: $supportedVersionString). Ji kerema xwe pêşî sepanê nû bike.';
  }

  @override
  String get errCropEmpty => 'Qada birrînê vala ye.';

  @override
  String get errDocxInvalidZip =>
      'Pel DOCXeke derbasdar nîne (ZIP xerabûyî ye).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Pel DOCXeke derbasdar nîne ($entry tune).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paragraf $indexString tune ($totalString paragraf).';
  }

  @override
  String get errDocxUnreadable => 'Belgeya DOCX nehat xwendin.';

  @override
  String get errDocxValidationCountChanged =>
      'Piştrastkirin bi ser neket: hejmara paragrafan guherî.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Piştrastkirin bi ser neket: paragraf $indexString bi awayekî rast nehat nivîsandin.';
  }

  @override
  String get errElementOutsidePage => 'Hêmanek li derveyî rûpelê ye.';

  @override
  String get errElementSizeInvalid => 'Hêmanek mezinahiyeke derbasdar nîne.';

  @override
  String get errFontSizePositive => 'Mezinahiya nivîsê divê ji 0 mezintir be.';

  @override
  String get errHandoverNotSigned => 'Ev radestkirin nehatiye îmzekirin.';

  @override
  String get errImageAspectInvalid => 'Rêjeya aliyan a wêneyê nederbasdar e.';

  @override
  String get errImageUnreadable =>
      'Wêne nehat xwendin (formateke nenas an xerabûyî).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kontrola yekparebûnê bi ser neket: $countString wêne bi haşa tomarkirî re li hev nayên. Protokol nayê îmzekirin.';
  }

  @override
  String get errLinkCycle =>
      'Ev girêdan dê di dara malbata peymanan de çerxekê çêbike û ji ber vê yekê tê redkirin.';

  @override
  String get errLinkDocumentsMissing =>
      'Her du belgeyên girêdanê divê di qaseyê de hebin.';

  @override
  String get errLinkDuplicate => 'Ev girêdan jixwe heye.';

  @override
  String get errLinkSelfReference => 'Belgeyek nikare xwe nîşan bide.';

  @override
  String get errLinkUnknownRelation => 'Cûreya girêdanê ya nenas.';

  @override
  String get errMergeMinTwo => 'Ji bo yekkirinê herî kêm 2 PDF pêwîst in.';

  @override
  String get errNoPagesToMerge => 'Rûpelên ji bo yekkirinê tune ne.';

  @override
  String get errNoRedactAreas => 'Qadên reşkirinê nehatine diyarkirin.';

  @override
  String get errPageSizeInvalid => 'Mezinahiya rûpelê nederbasdar e.';

  @override
  String get errPasswordTooShort => 'Şîfre divê herî kêm 10 tîp be.';

  @override
  String get errSelectArea => 'Ji kerema xwe herî kêm beşekê hilbijêre.';

  @override
  String get errSelectObjects => 'Ji kerema xwe herî kêm tiştekî hilbijêre.';

  @override
  String get errSignatureNameRequired =>
      'Ji kerema xwe navekî ji bo îmzeyê binivîse.';

  @override
  String get errVaultAuth => 'Şîfre şaş e an pel xerabûyî ye.';

  @override
  String get errVaultChecksumMismatch =>
      'Kontrola kombûna naveroka backupê li hev nayê.';

  @override
  String get errVaultContentDamaged => 'Naveroka backupê xerabûyî ye.';

  @override
  String get errVaultFileTooShort => 'Pel ji bo backupeke .utvault pir kurt e.';

  @override
  String get errVaultHeaderDamaged => 'Serê backupê xerabûyî ye.';

  @override
  String get errVaultInvalidFile => 'Peleke .utvault a derbasdar nîne.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Versiyona formatê ya nenas $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Rêbaza KDF ya nenas: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Karîyer & Serlêdan';

  @override
  String get galleryAreaHousing => 'Xanî & Radestkirin';

  @override
  String get galleryAreaLegal => 'Hiqûq & Wekaletname';

  @override
  String get galleryAreaMoney => 'Pere & Karsazî';

  @override
  String get galleryAreaMoving => 'Barkirin';

  @override
  String get galleryAreaOther => 'Yên din';

  @override
  String get galleryAreaPrivate => 'Taybet & Aheng';

  @override
  String get galleryAreaTerminations => 'Betalkirin';

  @override
  String get galleryAreaWork => 'Kar & Organîzasyon';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ dê were jêbirin. PDFeke jixwe di qaseyê de tomarkirî li wir dimîne.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Belge were jêbirin?';

  @override
  String get galleryDeleteDocumentTooltip => 'Belgeyê jê bibe';

  @override
  String get galleryDeleteDraftTitle => 'Reşnivîs were jêbirin?';

  @override
  String get galleryDeleteDraftTooltip => 'Reşnivîsê jê bibe';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ dê were rakirin. Reşnivîsên tomarkirî dimînin, lê bê pakêt êdî nayên vekirin.';
  }

  @override
  String get galleryDeletePackageTitle => 'Pakêt were jêbirin?';

  @override
  String get galleryDeletePackageTooltip => 'Pakêta îtxalkirî jê bibe';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dîzayn',
      one: '1 dîzayn',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Dîzayn: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Belge hat jêbirin.';

  @override
  String get galleryHtmlTemplate => 'Şablona HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF di qaseyê de';

  @override
  String get galleryImportRejected => 'Îtxalkirin hat redkirin';

  @override
  String galleryImportSuccess(String title) {
    return 'Şablona „$title“ hat îtxalkirin û kontrolkirin.';
  }

  @override
  String get galleryImportZip => 'Pakêta şablonê ya xwe îtxal bike (ZIP)';

  @override
  String get galleryImportedPackage => 'Pakêta îtxalkirî';

  @override
  String get galleryInVaultSuffix => ' · di qaseyê de hatiye tomarkirin';

  @override
  String get galleryIntro =>
      'Pêşî dîzaynekê hilbijêre, paşê formê tije bike — nivîs piştî wê bi awayekî azad tê sererastkirin. Her tişt li ser vê cîhazê offline dimîne. Tomarên bi nîşana HTML şablonên motora HTML a herêmî ne (form, sererastkirina rasterast û moda çapkirina reş-spî).';

  @override
  String get galleryLoadError => 'Çewtî di barkirinê de';

  @override
  String get galleryLoadFailed => 'Şablon nehatin barkirin';

  @override
  String get galleryMyDocuments => 'Belgeyên min';

  @override
  String get galleryMyHtmlDrafts => 'Reşnivîsên min ên HTML';

  @override
  String get galleryNoDocuments =>
      'Hêj belge tune ne. Ji bo çêkirina ya yekem li jor şablonekê hilbijêre.';

  @override
  String get galleryTitle => 'Şablon & Dîzayn';

  @override
  String get handoverAddressLabel => 'Navnîşana xanî *';

  @override
  String get handoverAddressRequired => 'Ji kerema xwe navnîşanê binivîse';

  @override
  String get handoverClose => 'Bigire';

  @override
  String get handoverCompareBanner =>
      'Rapor ode û kêmasîyên çûyîna hundir bi vê derketinê re berhev dike û mesrefên tamîrê yên kêmasîyên nû li hember depozîtoyê dihesibîne (pirtûka hesabê, beşa Depozîto).';

  @override
  String get handoverCompareFailed => 'Berhevkirin bi ser neket';

  @override
  String get handoverCompareNoMoveIn =>
      'Ji bo vê radestkirina derketinê radestkirineke çûyîna hundir nehat dîtin (heman barkirin an heman navnîşan). Ji kerema xwe pêşî radestkirina çûyîna hundir tomar bike.';

  @override
  String get handoverCompareSubtitle =>
      'Çûyîna hundir li hember derketinê berhev bike, mesrefên tamîrê li hember depozîtoyê hesab bike (PDF)';

  @override
  String get handoverCompareTitle => 'Berhevkirin + Depozîto';

  @override
  String get handoverDateLabel => 'Dîroka radestkirinê';

  @override
  String handoverDeleteMessage(String address) {
    return 'Radestkirina „$address“ dê bi hemû ode, kêmasî, wêne, nirxên jimêrê û mifteyan re bi temamî were jêbirin. Ev nayê paşvegerandin.';
  }

  @override
  String get handoverDeleteTitle => 'Radestkirin were jêbirin?';

  @override
  String get handoverDepositSubtitle =>
      'Mîqdar, rewşa dayîn/vegerandinê, maweyên dawî yên xwe û belgeyên girêdayî';

  @override
  String get handoverDeviationsText =>
      'Ev pêkhate êdî bi rewşa di dema îmzekirinê re li hev nayên. Li pêkhateyekê bitikîne da ku biçî wê derê:';

  @override
  String get handoverDeviationsTitle => 'Cudahî hat dîtin';

  @override
  String get handoverEditTitle => 'Radestkirinê sererast bike';

  @override
  String handoverHashChanges(String hash) {
    return 'Haş: $hash\nGuhertin tenê wek versiyoneke nû gengaz in.';
  }

  @override
  String get handoverKeysSubtitle => 'Cûre, hejmar, etîket, radestkirî erê/na';

  @override
  String get handoverLandlordLabel => 'Xwediyê xanî';

  @override
  String get handoverLandlordSubtitle =>
      'Piştrastkirina yekalî ji bo qeydkirina li daîreya welatiyan, ji daneyên protokolê pêşdagirtî (PDF)';

  @override
  String get handoverLandlordTitle =>
      'Piştrastkirina rûniştinê ji xwediyê xanî';

  @override
  String get handoverLedgerSubtitle =>
      'Pirtûka hesabê ya herêmî — hesab tune, IBAN pêwîst nîne';

  @override
  String get handoverLedgerTitle => 'Depozîto & Kirê';

  @override
  String get handoverListEmpty =>
      'Hêj radestkirinek tune.\nRadestkirina xwe ya yekem çêbike — ode, jimêr û mifte gav bi gav tên tomarkirin.';

  @override
  String get handoverListTitle => 'Radestkirin';

  @override
  String get handoverLockedText =>
      'Ev radestkirin êdî nayê guhertin. Ji bo sererastkirinan ji kerema xwe versiyoneke nû çêbike.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Xwendinên her jimêrê li ser hemû radestkirinan, bi cudahîyên xerckirinê û xêzikê';

  @override
  String get handoverMetersSubtitle =>
      'Elektrîk, gaz, av, germkirin — bi kontrola maqûlbûnê';

  @override
  String get handoverMoveIn => 'Çûyîna hundir';

  @override
  String get handoverMoveOut => 'Derketin';

  @override
  String get handoverNew => 'Radestkirin';

  @override
  String get handoverNewTitle => 'Radestkirina nû';

  @override
  String get handoverNewVersionSubtitle =>
      'Hemû naverokê kopî dike versiyoneke nû ya sererastkirî; versiyona kevin neguhertî dimîne.';

  @override
  String get handoverNewVersionTitle => 'Versiyoneke nû çêbike';

  @override
  String get handoverNoAddress => '(bê navnîşan)';

  @override
  String get handoverNoHandoverYet => 'Hêj radestkirinek tune.';

  @override
  String get handoverNoPreset => 'Preset tune — odeyên standard';

  @override
  String get handoverNotFound => 'Radestkirin nehat dîtin.';

  @override
  String get handoverNotesLabel => 'Têbinî';

  @override
  String get handoverOpenHtmlTemplate =>
      'Wek şablona HTML veke (bi hinardekirina R/Spî)';

  @override
  String get handoverOpenStatus => 'vekirî';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hişyarî: $countString wêne bi haşa tomarkirî re li hev nayên an winda ne.',
      one: 'Hişyarî: 1 wêne bi haşa tomarkirî re li hev nayê an winda ye.',
    );
    return '$_temp0 Protokol di vê rewşê de nikare wek neguhertî were hesibandin.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Ev radestkirin îmzekirî û kilîtkirî ye. Şablon belgeyeke nû çêdike; orîjînal neguhertî dimîne.';

  @override
  String get handoverPdfRecheck => 'Dîsa kontrol bike';

  @override
  String get handoverPdfSubtitle =>
      'Çêbike, kontrol bike û parve bike (bi zincîra haşê)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Protokola radestkirinê – $address';
  }

  @override
  String get handoverPdfTitle => 'PDFa protokolê';

  @override
  String get handoverPdfUnsignedBanner =>
      'Ev radestkirin hêj nehatiye îmzekirin. PDF „nehatiye îmzekirin“ û bê zincîra haşê nîşan dide.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Radestkirinê hilbijêre';

  @override
  String get handoverPresetCreate => 'Çêbike';

  @override
  String get handoverPresetCreateTitle => 'Presetê çêbike';

  @override
  String handoverPresetCreated(String name) {
    return 'Preseta „$name“ hat çêkirin.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Preseta „$name“ dê were jêbirin. Radestkirinên jixwe hatine çêkirin neguhertî dimînin.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Preset were jêbirin?';

  @override
  String get handoverPresetEditTitle => 'Presetê sererast bike';

  @override
  String get handoverPresetFromHandover => 'Ji radestkirinê çêbike';

  @override
  String get handoverPresetFromSubtitle =>
      'Ode û jimêrên radestkirinekê bigire';

  @override
  String get handoverPresetHelper =>
      'Ode û jimêrên radestkirina nû pêşda tije dike';

  @override
  String get handoverPresetLabel => 'Preseta xanî (bijarte)';

  @override
  String get handoverPresetManual => 'Bi destan çêbike';

  @override
  String get handoverPresetManualSubtitle => 'Nav û odeyan binivîse';

  @override
  String get handoverPresetMetersKept =>
      'Jimêrên presetê dimînin. Rêya herî hêsan a guhertina jimêran „Ji radestkirinê çêbike“ ye.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jimêr',
      one: '1 jimêr',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Navê presetê';

  @override
  String get handoverPresetNameRequired => 'Ji kerema xwe navekî binivîse.';

  @override
  String get handoverPresetNameStarLabel => 'Nav *';

  @override
  String get handoverPresetNameTitle => 'Presetê bi nav bike';

  @override
  String get handoverPresetRoomsHint => 'Metbex\nSerşok\nKorîdor';

  @override
  String get handoverPresetRoomsLabel => 'Ode (ji bo her rêzê yek)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ode',
      one: '1 ode',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Hêj preset tune ne.\nPresetekê çêbike an ji radestkirineke heyî yekê çêbike — radestkirinên nû wê demê bi tikandinekê tên pêşdagirtin.';

  @override
  String get handoverPresetsTitle => 'Presetên xanî';

  @override
  String get handoverRoomsSubtitle =>
      'Ode bi ode kontrol bike, kêmasîyan bi wêneyan tomar bike';

  @override
  String get handoverSaving => 'Tê tomarkirin …';

  @override
  String get handoverSignedLocked => 'Îmzekirî û kilîtkirî';

  @override
  String get handoverSignedStatus => 'îmzekirî';

  @override
  String get handoverTenantLabel => 'Kirêdar';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Kirêdar: $tenant · Xwediyê xanî: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Dîroka delîlan a hemû kêmasîyên vê xanî li ser çûyîn û derketinê';

  @override
  String get handoverTitle => 'Radestkirin';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Cudahî hat dîtin: daneyên tomarkirî êdî bi haşa protokolê re li hev nayên. Ji bo vê radestkirinê haşên pêkhateyan tune ne (daneyên kevin), ji ber vê yekê cih bi awayekî zelaltir nayê diyarkirin.';

  @override
  String get handoverVerifyOperation => 'Kontrol';

  @override
  String get handoverVerifySubtitle =>
      'Zincîra haşê û haşên wêneyan ji nû ve hesab bike û berhev bike';

  @override
  String get handoverVerifySuccess =>
      'Kontrol bi ser ket: zincîra haşê li hev tê.';

  @override
  String get handoverVerifyTitle => 'Protokolê kontrol bike';

  @override
  String get healthAuditFailedFallback => 'Kontrol nehat kirin.';

  @override
  String get healthDeleteAction => 'Jê bibe …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pel(ên) bê tomara danegihê dê bi temamî werin jêbirin:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nEv nayê paşvegerandin.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… û $countString yên din';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Pelan pêşî lîste dike û tenê piştî piştrastkirina te ya eşkere di diyalogê de jê dibe.';

  @override
  String get healthDeleteOrphansTitle => 'Pelên sêwî werin jêbirin?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pelên sêwî jê bibe ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Bi temamî jê bibe';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pelên sêwî hatin jêbirin.',
      one: '1 pelê sêwî hat jêbirin.',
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

    return '$deletedString hatin jêbirin, $failedString nehatin jêbirin.';
  }

  @override
  String get healthNoResult => 'Encama kontrolê tune.';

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

    return '$okString OK · $warningsString hişyarî · $errorsString çewtî. Kontrol tenê dixwîne û tiştekî naguherîne.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Encama giştî: $label';
  }

  @override
  String get healthRepairNote =>
      'Tenê bi çalakiya te ya eşkere — kontrol bi xwe tiştekî tamîr nake û jê nabe.';

  @override
  String get healthRepairSection => 'Çalakiyên tamîrê';

  @override
  String get healthRerunTooltip => 'Kontrolê dîsa bimeşîne';

  @override
  String get healthRescheduleAction => 'Ji nû ve plan bike';

  @override
  String get healthRescheduleFailedFallback =>
      'Bîranîn nehatin ji nû ve plankirin. Ji kerema xwe dîsa biceribîne.';

  @override
  String get healthRescheduleSubtitle =>
      'Hemû bîranînan ji stoka daneyên heyî ji nû ve plan dike (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Bîranîn hatin ji nû ve plankirin. Têbinî: çewtiyên pêveka agahdariyê ji aliyê senkronîzasyona bîranînan ve hundirîn tên tomarkirin û wek îstîsna nayên şandin — ji ber vê yekê çewtiyeke bêdeng a pêvekê li vir yek bi yek nayê nîşandan.';

  @override
  String get healthRescheduleTitle => 'Bîranînan ji nû ve plan bike';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Hişyarî';

  @override
  String get healthTitle => 'Kontrola Tenduristî & Parastinê';

  @override
  String get htmlAddRow => 'Rêzê lê zêde bike';

  @override
  String get htmlBack => 'Paşve';

  @override
  String get htmlBlockDivider => 'Xêza veqetandinê';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Sernav $levelString';
  }

  @override
  String get htmlBlockList => 'Lîste';

  @override
  String get htmlBlockNotEditable =>
      'Ev cûreya blokê di formê de tê parastin û li vir tenê dikare were guhertin an jêbirin.';

  @override
  String get htmlBlockPageBreak => 'Veqetandina rûpelê';

  @override
  String get htmlBlockParagraph => 'Paragraf';

  @override
  String get htmlBlockSignature => 'Îmze';

  @override
  String get htmlBlockTable => 'Tablo';

  @override
  String get htmlBlocksStale =>
      'Form hatiye guhertin. Blokên li jêr hêj rewşa kevin in.';

  @override
  String get htmlBwDescription =>
      'Reş-spî ya hişk: nivîs reşa paqij, qad spî (serên tabloyan gewra ronî), xêz reş — ji bo çapkirina paqij û tijekirina bi destan.';

  @override
  String get htmlBwMode => 'Reş-spî (çapkirin)';

  @override
  String get htmlChangeKindChanged => 'hatiye guhertin';

  @override
  String get htmlChangeKindNew => 'nû';

  @override
  String get htmlChangeKindRemoved => 'hatiye rakirin';

  @override
  String get htmlClose => 'Bigire';

  @override
  String get htmlColorDescription =>
      'Pêşdîtina rengîn wek di dîzayna şablonê de. Ji bo çapkirinên li ser çapkerên R/Spî, moda reş-spî kêrhatî ye.';

  @override
  String get htmlColorMode => 'Reng';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Stûn $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Ji kerema xwe hêj temam bike';

  @override
  String get htmlCreate => 'Çêbike';

  @override
  String get htmlDateFormatHint => 'RR.MM.SSSS';

  @override
  String get htmlDeleteBlock => 'Blokê jê bibe';

  @override
  String get htmlDeleteRow => 'Rêzê jê bibe';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bloka nivîsê $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ev reşnivîs ji şablona vala cuda ye:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Guhertin li gorî şablonê';

  @override
  String get htmlDirectHint =>
      'Li blokekê bitikîne da ku nivîsa wê biguherînî. Sernav dikarin bibin paragraf û berevajî; blok dikarin werin guhertin, jêbirin û ji nû ve werin zêdekirin.';

  @override
  String get htmlDocumentTitleLabel => 'Sernavê belgeyê';

  @override
  String get htmlDraftNotFound => 'Ev reşnivîs nehat dîtin.';

  @override
  String get htmlDraftSaved => 'Reşnivîs hat tomarkirin.';

  @override
  String get htmlEditListTitle => 'Lîsteyê sererast bike';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Rêza $numberString sererast bike';
  }

  @override
  String get htmlEditTableTitle => 'Tabloyê sererast bike';

  @override
  String get htmlEditTextTitle => 'Nivîsê sererast bike';

  @override
  String get htmlExportAnyway => 'Dîsa jî hinarde bike';

  @override
  String get htmlInsertBlock => 'Blokê bixe';

  @override
  String get htmlKindLabel => 'Cûre';

  @override
  String get htmlLegalHint =>
      'Alîkariya gotinê ya vê sepanê — şîreta hiqûqî nîne. Maweyên dawî û pêdiviyên formê ji peyman û qanûnê derdikevin.';

  @override
  String get htmlListHint => 'Ji bo her rêzê xalek';

  @override
  String htmlLoadFailed(String error) {
    return 'Şablon nehat barkirin.\n$error';
  }

  @override
  String get htmlMenuExport => 'PDFê hinarde bike (SAF)';

  @override
  String get htmlMenuPortfolio => 'Dosyeya serlêdanê çêbike';

  @override
  String get htmlMenuPreview => 'Pêşdîtina PDFê';

  @override
  String get htmlMenuShare => 'PDFê parve bike';

  @override
  String get htmlMenuVault => 'PDFê di qaseyê de tomar bike';

  @override
  String get htmlModeDesign => 'Dîzayn & R/Spî';

  @override
  String get htmlModeDirect => 'Rasterast';

  @override
  String get htmlModeForm => 'Form';

  @override
  String get htmlMoveDown => 'Ber bi jêr';

  @override
  String get htmlMoveUp => 'Ber bi jor';

  @override
  String get htmlNewHeading => 'Sernava nû';

  @override
  String get htmlNewParagraph => 'Paragrafa nû';

  @override
  String get htmlNoRows => 'Hêj rêz tune ne.';

  @override
  String get htmlNoSignatureHint =>
      'Îmzeyeke tomarkirî tune — xêzek dê were çapkirin. Tu îmzeyan di qaseyê de birêve dibî.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ev şablon ji tomarkirina dawî ya vê reşnivîsê ve hatiye guhertin$versions. Reşnivîsa te neguhertî dimîne — qadên nû an guhertî yên şablonê dibe ku li vir xuya nebin. Tomarkirin vê têbiniyê ji nû ve datîne.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (reşnivîs: versiyon $draftVersion, şablon: versiyon $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Dîrokê hilbijêre';

  @override
  String get htmlPortfolioBuildTitle => 'Dosyeya serlêdanê çêbike';

  @override
  String get htmlPortfolioBuilding => 'Tê çêkirin …';

  @override
  String get htmlPortfolioCertificates => 'Sertîfîkayên ji qaseyê';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Nameya serlêdanê (reşnivîs)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Rûpela bergê (reşnivîs)';

  @override
  String get htmlPortfolioCreate => 'Dosyeyê çêbike';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Dosye di qaseyê de ye ($pagesString rûpel):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dosyeya serlêdanê hat çêkirin';

  @override
  String get htmlPortfolioImage => 'Wêne';

  @override
  String get htmlPortfolioIntro =>
      'Rêz: rûpela bergê, nameya serlêdanê, ev CV, paşê sertîfîka. Sertîfîka wek rûpelên PDF (nivîs tê parastin) an wek rûpelên wêneyê tên girtin — formatên din (wek mînak DOCX) nayên bicîhkirin û ji bo hilbijartinê tune ne.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Hilbijartin nehat barkirin.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Di qaseyê de belgeyên PDF an wêneyê tune ne.';

  @override
  String get htmlPortfolioNone => '— tune —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString rûpel',
      one: '• $label — 1 rûpel',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNehatin girtin:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Şablona „$id“ tune.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dosyeya serlêdanê — $title';
  }

  @override
  String get htmlRegenerate => 'Ji nû ve çêbike';

  @override
  String get htmlRow => 'Rêz';

  @override
  String get htmlSaveDraftTooltip => 'Reşnivîsê tomar bike';

  @override
  String get htmlSignatureHint =>
      'Îmzeyeke tomarkirî hilbijêre an xêzekê çap bike.';

  @override
  String get htmlSignatureLineOption => 'Xêz (bê wêneya îmzeyê)';

  @override
  String get htmlStayHere => 'Li vir bimîne';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Serî: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Şablon nehat dîtin.';

  @override
  String get htmlTemplateTitle => 'Şablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Şablona „$id“ êdî tune.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Têbiniyên li ser şablonê: $warnings';
  }

  @override
  String get htmlTextLabel => 'Nivîs';

  @override
  String get htmlUnderstood => 'Fêm kir';

  @override
  String get htmlVaultSavedText =>
      'PDF niha di qaseyê de ye û dikare li wir bi amûrên PDFê bêtir were xebitandin (yek bike, îmze bike, rûpelan birêve bibe, reş bike).';

  @override
  String get htmlVaultSavedTitle => 'Di qaseyê de hat tomarkirin';

  @override
  String get htmlViewInVault => 'Di qaseyê de bibîne';

  @override
  String get imageApplyCrop => 'Birrînê bi kar bîne';

  @override
  String get imageClearStrokes => 'Xêzan paqij bike';

  @override
  String get imageCrop => 'Bibire';

  @override
  String get imageDoneSave => 'Qediya — tomar bike';

  @override
  String get imageDragHint => 'Qadê bi tilî an mişkê xêz bike.';

  @override
  String get imageDraw => 'Xêz bike';

  @override
  String get imageDrawHint => 'Bi tilî an mişkê li ser wêneyê xêz bike (sor).';

  @override
  String get imageEditTitle => 'Wêneyê sererast bike';

  @override
  String get imageLoadFailed => 'Wêne nehat barkirin';

  @override
  String get imageNoChanges => 'Guhertin tune ne.';

  @override
  String get imageReplace => 'Biguherîne';

  @override
  String get imageReplaced => 'Wêne hat guhertin.';

  @override
  String get imageRotate => 'Bizivirîne';

  @override
  String get imageSaveAsNew => 'Wek pelekî nû tomar bike';

  @override
  String get imageSaveBody =>
      'Tomarkirina wek pelekî nû belgeyeke nû di qaseyê de çêdike û orîjînal neguhertî dimîne. Guhertin orîjînalê bi awayekî nevegerbar li ser dinivîse.';

  @override
  String get imageSaveTitle => 'Wêneya sererastkirî tomar bike';

  @override
  String get imageSavedAsNew => 'Wek belgeyeke nû hat tomarkirin.';

  @override
  String get imageSaving => 'Tê tomarkirin …';

  @override
  String get imageStrokeLabel => 'Xêz:';

  @override
  String get imageStrokeMedium => 'Navîn';

  @override
  String get imageStrokeThick => 'Stûr';

  @override
  String get imageStrokeThin => 'Tenik';

  @override
  String imageTitleEdited(String title) {
    return '$title (hatiye sererastkirin)';
  }

  @override
  String get inventoryCsvExported => 'CSV hat hinardekirin.';

  @override
  String get inventoryCsvTooltip => 'Wek CSV hinarde bike';

  @override
  String get inventoryExportCancelled => 'Hinardekirin hat betalkirin.';

  @override
  String get inventoryHtmlTooltip =>
      'Wek şablona HTML veke (envanter & lîsteya kontrolê, çapkirina R/Spî)';

  @override
  String inventoryIntro(String title) {
    return 'Envantera „$title“ bi nirxên texmînkirî — ji bo sîgortaya malê an barkirinê. Nirx texmînên te ne, ne nirxandin in.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tişt',
      one: '1 tişt',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'tê barkirin …';

  @override
  String get inventoryNoBoxes => 'Qutî tune ne.';

  @override
  String get inventoryOverview => 'Pêşdîtin';

  @override
  String get inventoryPdfPreview => 'Pêşdîtina PDFê';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Envanter & Lîsteya Kontrolê – $title';
  }

  @override
  String get inventoryTitle => 'Envantera sîgortayê';

  @override
  String get keysAdd => 'Mifte';

  @override
  String get keysAddTitle => 'Mifteyê lê zêde bike';

  @override
  String get keysAllHandedOver =>
      'Hemû mifte wek radestkirî hatine nîşankirin — ji bo radestkirina paşê yek jî kêm nîne.';

  @override
  String keysDeleteMessage(String type) {
    return 'Tomara „$type“ dê were jêbirin.';
  }

  @override
  String get keysDeleteTitle => 'Tomara mifteyê were jêbirin?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Radestkirina mifteyan a paşê – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Mifteyên kêm (nehatine radestkirin) wek radestkirina paşê belge bike (şablona HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Radestkirina paşê belge bike';

  @override
  String get keysEmpty => 'Hêj mifte nehatine tomarkirin.';

  @override
  String get keysHandedOver => 'hatiye radestkirin';

  @override
  String get keysHandedOverLabel => 'Radestkirî';

  @override
  String get keysLabelLabel => 'Etîket';

  @override
  String get keysNoLabel => 'bê etîket';

  @override
  String get keysNotHandedOver => 'nehatiye radestkirin';

  @override
  String get keysQuantityLabel => 'Hejmar';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Meqbûza mifteyan – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Meqbûza pêşdagirtî ya mifteyên radestkirî (şablona HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Meqbûza mifteyan çêbike';

  @override
  String get keysTitle => 'Lîsteya mifteyan';

  @override
  String get keysTypeLabel => 'Cûreya mifteyê';

  @override
  String get labelsDecreaseStartTooltip => 'Cihê destpêkê kêm bike';

  @override
  String get labelsIncreaseStartTooltip => 'Cihê destpêkê zêde bike';

  @override
  String get labelsLayoutCompact => 'Kompakt (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Layout:';

  @override
  String get labelsLayoutLarge => 'Mezin (2 × 4)';

  @override
  String get labelsLayoutList => 'Lîste A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString etîket di destpêka pelê yekem de vala dimînin.',
      one: '1 etîket di destpêka pelê yekem de vala dimîne.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Pelê mayî: çapkirin ji etîketê dest pê dike';

  @override
  String get labelsListLayoutNote =>
      'Di layouta lîsteyê de cihên etîketan ên sabît tune ne — cihê destpêkê li wir nayê bikaranîn.';

  @override
  String get labelsNewSheetNote =>
      'Pelê nû: çapkirin ji etîketa yekem dest pê dike.';

  @override
  String get labelsNoneUnprinted =>
      'Etîketên neçapkirî tune ne. Veguheztinê bigire da ku hemû etîketan ji nû ve çap bikî.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString ji $totalString qutiyan li ser pelê';
  }

  @override
  String get labelsOnlyUnprinted => 'Tenê etîketên hêj neçapkirî';

  @override
  String get labelsShareButton => 'Parve bike';

  @override
  String get labelsShareSubject => 'Etîketên QR';

  @override
  String get labelsSheetSaved => 'Pelê etîketan hat tomarkirin.';

  @override
  String get labelsSheetShared => 'Pelê etîketan hat parvekirin.';

  @override
  String get labelsTitle => 'Pelê etîketên QR';

  @override
  String get landlordAddressLabel => 'Navnîşana xanî *';

  @override
  String landlordDocTitle(String address) {
    return 'Piştrastkirina rûniştinê ji xwediyê xanî $address';
  }

  @override
  String get landlordFillAll =>
      'Ji kerema xwe hemû agahiyan tije bike — pêşdîtin dê wê demê li vir xuya bibe.';

  @override
  String get landlordLandlordLabel => 'Xwediyê xanî / kesê ku xanî dide *';

  @override
  String get landlordMoveInDateLabel => 'Dîroka çûyîna hundir';

  @override
  String get landlordSaveToVault => 'Di qaseyê de tomar bike';

  @override
  String get landlordSavedToVault => 'PDF di qaseyê de hat tomarkirin.';

  @override
  String get landlordSaving => 'Tê tomarkirin …';

  @override
  String get landlordTenantLabel => 'Kesê ku diçe hundir (kirêdar) *';

  @override
  String get ledgerAdd => 'Tomar';

  @override
  String get ledgerAmountLabel => 'Mîqdar';

  @override
  String get ledgerBalance => 'Balans';

  @override
  String get ledgerDateLabel => 'Dîrok';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Tomara „$title“ dê were jêbirin.';
  }

  @override
  String get ledgerDeleteTitle => 'Tomar were jêbirin?';

  @override
  String get ledgerDeposit => 'Depozîto';

  @override
  String get ledgerEmpty =>
      'Tomar tune ne. Depozîto û dayînên kirê li vir tomar bike — ew di protokola radestkirinê de xuya dibin.';

  @override
  String get ledgerEntryTitle => 'Tomara pirtûka hesabê';

  @override
  String get ledgerExpense => 'Mesref';

  @override
  String get ledgerIncoming => 'Hatinî';

  @override
  String get ledgerInvalidAmount =>
      'Ji kerema xwe mîqdareke derbasdar binivîse.';

  @override
  String get ledgerLocalNote =>
      'Pirtûka hesabê ya bi temamî herêmî ji bo depozîto û kirê. Tu dayîn pêk nayê û IBAN pêwîst nîne.';

  @override
  String get ledgerNoteLabel => 'Têbinî';

  @override
  String get ledgerRent => 'Kirê';

  @override
  String get ledgerTitleLabel => 'Danasîn *';

  @override
  String get legalBackupText =>
      'Backup bi AES-256-GCM tên şîfrekirin; kilît bi PBKDF2 (210.000 dubarekirin) ji şîfreya te tê wergirtin. Vegerandina şîfreyê tune: şîfre winda bû = backup winda bû.';

  @override
  String get legalBackupTitle => 'Backup û şîfre';

  @override
  String get legalDeadlinesText =>
      'Hemû maweyên dawî (wek mînak guhertina navnîşanê li daîreya welatiyan, maweyên betalkirinê, daxwaza şandina nameyan a navnîşana nû) nirxên rêberiyê yên ne girêdayî ne. Maweyên dawî yên qanûnî dikarin li gorî cih, peyman û rewşa taybet cuda bin — li cih û di peymana xwe de kontrol bike. Sepan şîreta hiqûqî nade.';

  @override
  String get legalDeadlinesTitle =>
      'Maweyên dawî di lîsteya kontrolê, belge û abonetiyan de';

  @override
  String get legalDepositRentText =>
      'Pirtûka depozîto û kirê tomarkirineke bi temamî taybet û herêmî ye. Tu dayîn bi rêya sepanê nayê kirin, IBAN pêwîst nîne û tu xizmeta dayînê nayê bikaranîn.';

  @override
  String get legalDepositRentTitle => 'Depozîto û kirê';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma kurt (li ser her PDFa protokolê): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Protokola radestkirinê û îmze';

  @override
  String get legalHashChainText =>
      'Her protokoleke îmzekirî zincîreke haşê ya SHA-256 dihewîne. Ew guhertinên paşê yên li ser daneyên tomarkirî diyar dike (kontrol di sepanê de gengaz e). Ew guhertinan asteng nake û şûna prosedurên noterî an fermî nagire.';

  @override
  String get legalHashChainTitle => 'Zincîra haşê';

  @override
  String get legalInventoryText =>
      'Nirxên ku di envanterê de hatine tomarkirin texmînên bikarhêner in. Ew ne nirxandin in û ne soza şîrketeke sîgortayê ne.';

  @override
  String get legalInventoryTitle => 'Envantera sîgortayê û nirxên texmînkirî';

  @override
  String get legalPrivacyText =>
      'UmzugTresor tu daneyan kom nake, tu serveran naxebitîne, tu SDKyên aliyên sêyemîn bi kar nayîne û destûra wê ya înternet an rewşa torê tune. Hemû dane li ser cîhazê herêmî dimînin. Hinardekirin tenê dema ku tu wan bi rêya diyaloga pergalê bi awayekî çalak tomar dikî an parve dikî pêk tên. Daxuyaniya nepenîtiyê ya tam di projeyê de di bin docs/privacy-policy.html de ye.';

  @override
  String get legalPrivacyTitle => 'Nepenîtî';

  @override
  String get legalRedactionText =>
      'Reşkirin li ser bingeha rasterê dixebite: rûpel wek wêne tê renderkirin, beşên hilbijartî wek pîksel tên reşkirin, û encam PDFeke nû ya bê qata nivîsê ye. Naveroka reşkirî di encamê de tune. Orîjînal li ser cîhazê neguhertî dimîne — berî parvekirinê her tim encamê kontrol bike û qet bi şaşî orîjînalê parve neke.';

  @override
  String get legalRedactionTitle => 'Reşkirina PDFê';

  @override
  String get legalRemindersText =>
      'Bîranîn bi awayekî herêmî bi alarmên ne diyar tên plankirin (dora 09:00). Li gorî çêkerê cîhazê û optimîzasyona bataryayê, ew dikarin dereng bigihîjin. Ji bo maweyên dawî yên krîtîk alarma xwe jî deyne.';

  @override
  String get legalRemindersTitle => 'Bîranîn';

  @override
  String get legalTitle => 'Hiqûqî & Têbinî';

  @override
  String get metersAdd => 'Jimêr';

  @override
  String get metersAddTitle => 'Nirxa jimêrê lê zêde bike';

  @override
  String get metersCheckTitle => 'Nirxa jimêrê kontrol bike';

  @override
  String get metersConfirmValue => 'Nirx rast e — tomar bike';

  @override
  String get metersCourseEmpty =>
      'Hêj di radestkirinên vê xanî de nirxên jimêrê tune ne.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Nirxa destpêkê';

  @override
  String get metersCourseTitle => 'Dîroka jimêrê';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Giştî $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nirxa nû *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Nirxa nû ($current) ji nirxa kevin ($previous) KÊMTIR e. Ev ne asayî ye û dikare nîşana çewtiyeke xwendin an nivîsandinê be.\n\nTenê tomar bike eger nirx bi rastî rast be (wek mînak guhertina jimêrê). Hişyariya piştrastkirî di protokolê de tê nîşandan.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Nirxa jimêrê ya ji bo $type dê were jêbirin.';
  }

  @override
  String get metersDeleteTitle => 'Nirxa jimêrê were jêbirin?';

  @override
  String get metersEditTitle => 'Nirxa jimêrê sererast bike';

  @override
  String get metersEmpty => 'Hêj nirxên jimêrê nehatine tomarkirin.';

  @override
  String get metersInvalidReading =>
      'Ji kerema xwe nirxeke jimêrê ya nû û derbasdar binivîse.';

  @override
  String get metersNoPhoto => 'Wêne tune';

  @override
  String get metersNumberLabel => 'Hejmara jimêrê';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Kevin: $old · Nû: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Wêne';

  @override
  String get metersPhotoPresent => 'Wêne heye';

  @override
  String get metersPreviousLabel => 'Nirxa kevin (bijarte)';

  @override
  String get metersTitle => 'Nirxên jimêrê';

  @override
  String get metersTypeElectricity => 'Elektrîk';

  @override
  String get metersTypeGas => 'Gaz';

  @override
  String get metersTypeHeating => 'Germkirin';

  @override
  String get metersTypeLabel => 'Cûreya jimêrê';

  @override
  String get metersTypeOther => 'Yên din';

  @override
  String get metersTypeWaterCold => 'Ava sar';

  @override
  String get metersTypeWaterWarm => 'Ava germ';

  @override
  String get metersUnitLabel => 'Yekîne';

  @override
  String get metersWarningLine => '⚠ Hişyarî hat piştrastkirin';

  @override
  String get moneyEnterAmount => 'Ji kerema xwe mîqdarekê binivîse';

  @override
  String get moneyInvalidAmount => 'Mîqdareke derbasdar nîne (wek mînak 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Mîqdar divê neyînî nebe';

  @override
  String get moreAboutText =>
      'Offline-first · bê hesab · bê reklam · bê şopandin. Hemû dane li ser vê cîhazê dimînin; sepan înternetê tenê ji bo kontrola nûvekirinê bi kar tîne.';

  @override
  String get moreBackupSubtitle =>
      'Backupeke .utvault a şîfrekirî çêbike an vegerîne';

  @override
  String get moreLegalSubtitle =>
      'Têbiniyên berpirsiyariyê, maweyên dawî, nepenîtî';

  @override
  String get moreSearchSubtitle => 'Li hemû modulan bigere (herêmî, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Dîzayn, bîranîn, îtxalkirina wêneyan';

  @override
  String get moreStorageSubtitle => 'Bikaranîna depoyê û kontrola pelan bibîne';

  @override
  String get moreTemplatesSubtitle =>
      'CV, betalkirin, fatûre û hêj bêtir — dîzaynê hilbijêre, tije bike, wek PDF tomar bike';

  @override
  String get moreTemplatesTitle => 'Şablon & CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nMîqdar: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Biguherîne';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Doza „$title“ dê bi tomarên xwe yên wêneyan re bi temamî were jêbirin.';
  }

  @override
  String get moveCaseDeleteTitle => 'Doz were jêbirin?';

  @override
  String get moveCaseDeleteTooltip => 'Dozê jê bibe';

  @override
  String get moveCaseFallbackTitle => 'Doz';

  @override
  String get moveCaseLinkReceiptHint =>
      'Bijarte: fatûre/belgeya kirînê girê bide';

  @override
  String get moveCaseNoLink => 'Girêdan tune';

  @override
  String get moveCaseNoReceiptLinked => 'Belge nehatiye girêdan';

  @override
  String get moveCaseNotFound => 'Doz nehat dîtin.';

  @override
  String get moveCasePhotoImportFailed => 'Wêne nehat îtxalkirin';

  @override
  String get moveCasePhotoRemoveTooltip => 'Wêneyê rake';

  @override
  String get moveCasePhotosLoadFailed => 'Wêne nehatin barkirin';

  @override
  String get moveCasePickReceiptTitle => 'Belgeyê hilbijêre';

  @override
  String get moveCaseSectionPhotos => 'Wêne';

  @override
  String get moveCaseSectionReceipt => 'Belgeya kirînê ji qaseyê';

  @override
  String get moveCaseStatusClosed => 'hatiye girtin';

  @override
  String get moveCaseStatusInProgress => 'tê xebitandin';

  @override
  String get moveCaseStatusOpen => 'vekirî';

  @override
  String get moveCaseStatusResolved => 'hatiye çareserkirin';

  @override
  String get moveCaseTypeDamage => 'Zerar';

  @override
  String get moveCaseTypeReturn => 'Vegerandin';

  @override
  String get moveCaseVaultError => 'Qase nehat barkirin.';

  @override
  String get moveCaseVaultLoading => 'Qase tê barkirin …';

  @override
  String get moveCasesAddLabel => 'Doz';

  @override
  String get moveCasesCreate => 'Çêbike';

  @override
  String get moveCasesCreateTitle => 'Dozê çêbike';

  @override
  String get moveCasesEmpty =>
      'Hêj doz tune ne. Vegerandin û zeraran li vir tomar bike — bi wêne û belgeya kirînê ya ji qaseyê.';

  @override
  String get moveCasesFieldAmount => 'Mîqdar (bijarte)';

  @override
  String get moveCasesFieldDescription => 'Danasîn';

  @override
  String get moveCasesFieldTitle => 'Sernav *';

  @override
  String get moveCasesTitle => 'Vegerandin & Zerar';

  @override
  String get moveDetailBoxesSubtitle =>
      'Qutiyan çêbike, tiştan tomar bike, rewşê biparêze';

  @override
  String get moveDetailBoxesTitle => 'Qutî';

  @override
  String get moveDetailCasesSubtitle =>
      'Dozên bi wêne, rewş û belgeya kirînê ya ji qaseyê';

  @override
  String get moveDetailChecklistSubtitle =>
      'Lîsteya kontrolê ya barkirinê ya almanî bi maweyên dawî li gorî roja barkirinê';

  @override
  String get moveDetailCostsSubtitle =>
      'Mesrefên barkirinê bi çîpa pêşveçûna budceyê û belgeyan';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Barkirina „$title“ dê bi hemû qutî, tişt, xalên lîsteya kontrolê û mesrefan re bi temamî were jêbirin.';
  }

  @override
  String get moveDetailDeleteTitle => 'Barkirin were jêbirin?';

  @override
  String get moveDetailFindSubtitle =>
      'Li tiştekî bigere — cih, odeya armancê û rewş bi awirekê';

  @override
  String get moveDetailFindTitle => 'Li ku ye …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Ji: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Envantera bi nirxên texmînkirî wek PDF hinarde bike';

  @override
  String get moveDetailLabelsSubtitle => 'Pelê A4 bi nîşanên birrînê wek PDF';

  @override
  String get moveDetailMovingDayOpen => 'Roja barkirinê vekirî';

  @override
  String get moveDetailScanSubtitle =>
      'Etîketê skan bike — qutî rasterast vedibe (offline)';

  @override
  String get moveDetailTitle => 'Barkirin';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Qutî $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nJihevkirin: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Firehiya derî $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Peyveke lêgerînê binivîse — li qutî, tişt û têbiniyên wan tê gerîn (firehiya derî, derence û jihevkirin jî tê de). Hemû offline.';

  @override
  String get moveFindFieldLabel => 'Li tişt, ode an têbiniyê bigere';

  @override
  String get moveFindHintExample =>
      'wek mînak makîneya qulkirinê, metbex, derence';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Cih: ';

  @override
  String get moveFindNoRoom => 'odeya armancê tune';

  @override
  String moveFindNotFound(String query) {
    return 'Ji bo „$query“ tiştek nehat dîtin.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Odeya armancê $room';
  }

  @override
  String get moveFindSearchFailed => 'Lêgerîn nehat kirin.';

  @override
  String moveFindStairs(String note) {
    return '\nDerence/Gihîştin: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Rewş: $status';
  }

  @override
  String get moveFindTitle => 'Li ku ye …?';

  @override
  String get moveFormBudgetLabel => 'Budce (bijarte)';

  @override
  String get moveFormChecklistNote =>
      'Di çêkirinê de lîsteya kontrolê ya barkirinê ya almanî bi maweyên dawî yên li gorî roja barkirinê bixweber tê çêkirin.';

  @override
  String get moveFormEditTitle => 'Barkirinê sererast bike';

  @override
  String get moveFormInvalidAmount => 'Mîqdareke derbasdar nîne';

  @override
  String get moveFormMovingDayLabel => 'Roja barkirinê';

  @override
  String get moveFormMovingDayUnset =>
      'Hêj nehatiye diyarkirin (maweyên dawî yên lîsteya kontrolê pêdiviya wan pê heye)';

  @override
  String get moveFormNewAddress => 'Navnîşana nû';

  @override
  String get moveFormNewTitle => 'Barkirina nû';

  @override
  String get moveFormOldAddress => 'Navnîşana kevin';

  @override
  String get moveFormSaving => 'Tê tomarkirin …';

  @override
  String get moveFormTitleLabel => 'Sernav *';

  @override
  String get moveFormTitleRequired => 'Ji kerema xwe sernavekî binivîse';

  @override
  String get moveListAddLabel => 'Barkirin';

  @override
  String get moveListEmpty =>
      'Hêj barkirinek tune.\nBarkirinekê çêbike — lîsteya kontrolê ya barkirinê ya almanî dê bi maweyên dawî bixweber were çêkirin.';

  @override
  String get moveListTitle => 'Barkirin';

  @override
  String moveListToAddress(String address) {
    return 'Ber bi: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Roja barkirinê: $date';
  }

  @override
  String get moveMovingDayOpen => 'Roja barkirinê hêj vekirî ye';

  @override
  String get moveNotFound => 'Barkirin nehat dîtin.';

  @override
  String get moveSectionStatus => 'Rewş';

  @override
  String get moveStatusActive => 'Çalak';

  @override
  String get moveStatusArchived => 'Arşîvkirî';

  @override
  String get moveStatusDone => 'Qediyayî';

  @override
  String get moveStatusPlanning => 'Di plankirinê de';

  @override
  String get navHandover => 'Radestkirin';

  @override
  String get navMore => 'Zêdetir';

  @override
  String get navMove => 'Barkirin';

  @override
  String get navStart => 'Destpêk';

  @override
  String get navVault => 'Qase';

  @override
  String get notifyChannelDescription =>
      'Bîranînên ji bo maweyên betalkirin û bidawîbûnê (herêmî, bê server).';

  @override
  String get notifyChannelName => 'Bîranînên maweyên dawî';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Maweya dawî: $title';
  }

  @override
  String get notifyDepositBody =>
      'Maweya dawî ya ku te ji bo vegerandina depozîtoyê daniye gihiştiye — rewşê kontrol bike.';

  @override
  String get notifyDepositTitle => 'Depozîto: vegerandin dawî dibe';

  @override
  String get notifyExpiryBody =>
      'Peyman/belge dê di demek nêzîk de bi dawî bibe — niha kontrol bike.';

  @override
  String get notifyGuaranteeBody =>
      'Dawiya garantiyê ya ku te tomar kiriye nêzîk dibe — têbiniya xwe ye, şîreta hiqûqî nîne.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garantî (têbiniya xwe) diqede: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Roja dawî ya betalkirinê nêzîk dibe — niha kontrol bike.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Herî dereng betal bike: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Maweya dawî ya ku te ji bo hesabkirina mesrefên zêde daniye gihiştiye — rewşê kontrol bike.';

  @override
  String get notifyUtilitiesTitle => 'Hesabkirina mesrefên zêde: maweya dawî';

  @override
  String get notifyWarrantyBody =>
      'Garantiya ku te tomar kiriye dê di demek nêzîk de bi dawî bibe — niha kontrol bike.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garantî diqede: $title';
  }

  @override
  String get offlineNote =>
      'Her tişt li ser cîhaza te dimîne — înternet tenê ji bo kontrola nûvekirinê, bê hesab, bê reklam.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString roj',
      one: '1 roj',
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
      other: '$valueString meh',
      one: '1 meh',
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
      other: '$valueString hefte',
      one: '1 hefte',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Bidomîne';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor pêwîstiya wê bi hesab û ewrê tune. Hemû fonksiyon li ser vê cîhazê dixebitin û hemû dane li vir dimînin. Sepan înternetê tenê ji bo kontrola nûvekirinê bi kar tîne — pelekî versiyonê yê biçûk, bêyî ku dane ji cîhaza te derkevin.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Protokolên radestkirinê yên bi zincîra haşê û îmzeyan, qutiyên bi etîketên QR û skanerê, lîsteya kontrolê ya bi maweyên dawî — û qase ji bo belge, abonetî û karta acîl.';

  @override
  String get onboardingPage2Title => 'Radestkirin, Barkirin, Qase';

  @override
  String get onboardingPage3Text =>
      'Ji ber ku tiştek di ewrekî de nîne, tu daneyên xwe bi xwe ewle dikî: wek pelekî .utvault ê şîfrekirî bi şîfreya xwe. Şîfre winda bû = backup winda bû. Bi rêkûpêk di bin „Zêdetir → Backup“ de backupekê çêbike.';

  @override
  String get onboardingPage3Title => 'Backup berpirsiyariya te ye';

  @override
  String get onboardingSkip => 'Derbas bike';

  @override
  String get onboardingStart => 'Dest pê bike';

  @override
  String get onboardingWelcome => 'Bi xêr hatî';

  @override
  String get pdfApply => 'Bigire';

  @override
  String get pdfBackgroundLabel => 'Paşxane:';

  @override
  String get pdfBold => 'Qalind';

  @override
  String get pdfColorBlack => 'Reş';

  @override
  String get pdfColorBlue => 'Şîn';

  @override
  String get pdfColorChoose => 'Rengê hilbijêre';

  @override
  String get pdfColorFieldLabel => 'Reng';

  @override
  String get pdfColorGreen => 'Kesk';

  @override
  String get pdfColorGrey => 'Gewr';

  @override
  String get pdfColorLabel => 'Reng:';

  @override
  String get pdfColorPicker => 'Hilbijêra rengê';

  @override
  String get pdfColorRed => 'Sor';

  @override
  String get pdfColorSampled => 'Reng ji rûpelê hat girtin.';

  @override
  String get pdfColorWhite => 'Spî';

  @override
  String get pdfColorYellow => 'Zer';

  @override
  String get pdfContinueToPlacement => 'Bidomîne ber bi cihkirinê';

  @override
  String get pdfCoverApplied =>
      'Qad hat nixumandin (pelê xebatê yê nû). Niha nivîs an wêneyek dikare li vê derê were cihkirin an encam were hinardekirin.';

  @override
  String get pdfCoverArea => 'Qadê binixumîne';

  @override
  String get pdfCoverFailed => 'Nixumandin bi ser neket';

  @override
  String get pdfCoverImageHere => 'Wêneyê li vir cih bike';

  @override
  String get pdfCoverInfoBody =>
      'Çargoşe bi reng tê boyaxkirin. Naveroka di bin de di pelê de dimîne û tê kopîkirin — ji bo rakirina bi temamî ji kerema xwe „Bi rastî reş bike“ bi kar bîne.';

  @override
  String get pdfCoverInfoTitle => 'Tenê bi dîtbarî binixumîne';

  @override
  String get pdfCoverPhotoHint =>
      'Têbinî: li ser wêne an nexşan, nixumandin dikare xuya bibe. Ji bo cihên wiha „Reşkirin“ hilbijartina paqijtir e.';

  @override
  String get pdfCoverPlaceTextTitle => 'Nivîsê li vê derê cih bike';

  @override
  String get pdfCoverTextHere => 'Nivîsê li vir cih bike';

  @override
  String get pdfDragAreaHint => 'Qadê bi tilî an mişkê xêz bike:';

  @override
  String get pdfDuplicate => 'Duqat bike';

  @override
  String get pdfEditAddTextBlock => 'Bloka nivîsê lê zêde bike';

  @override
  String get pdfEditAllHidden => 'Hemû hêman veşartî ne.';

  @override
  String get pdfEditApplyElements => 'Hêmanan li ser rûpelê binivîse';

  @override
  String get pdfEditApplyFailed => 'Bikaranîn bi ser neket';

  @override
  String get pdfEditElementsHeading => 'Hêman (rêza xêzkirinê):';

  @override
  String get pdfEditElementsMode => 'Hêman';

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
      other: '$countString hêman',
      one: '1 hêman',
    );
    return '$_temp0 li ser rûpela $pageString hatin nivîsandin (pelê nû).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Nivîs bi awayekî herî nêzîk tê ji nû ve çêkirin. Nivîsa orîjînal di pelê de tenê qismî heye û nikare bi awayekî tam ji nû ve were bikaranîn.';

  @override
  String get pdfEditInfoBody =>
      '„Rêzê sererast bike“: li rêzeke nivîsê bitikîne û bi dîtbarî biguherîne — nivîsa orîjînal di pelê de dimîne û hêj dikare were dîtin û kopîkirin; rakirina bi temamî tenê bi rêya „Reşkirinê“ gengaz e. „Hêman“: nivîs, wêne û îmzeyên nû li ser rûpelê cih bike. Îmze wek wêne tê zêdekirin — ne îmzeyeke dîjîtal (krîptografîk) e.';

  @override
  String get pdfEditInfoTitle => 'Du rê li ser yek rûpelê';

  @override
  String get pdfEditLineMode => 'Rêzê sererast bike';

  @override
  String get pdfEditLineReplaced =>
      'Rêz hat guhertin (pelê nû). Nivîsa orîjînal di pelê de dimîne û tê kopîkirin.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rêzên nivîsê hatin dîtin — li rêzekê bitikîne.',
      one: '1 rêza nivîsê hat dîtin — li rêzekê bitikîne.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Nivîsa guhertinê ya dirêjtir wek di Word de bixweber nayê pêçan. Piştî guhertinê kontrol bike ka her tişt li ser rûpelê cih digire.';

  @override
  String get pdfEditNewLineText => 'Nivîsa rêza nû';

  @override
  String get pdfEditNoLineHere => 'Li vê derê rêzeke nivîsê tune.';

  @override
  String get pdfEditNoTextLayer =>
      'Ev rûpel qata nivîsê tune (skan) — sererastkirina rêzan ne gengaz e, ya hêmanan gengaz e.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Orîjînal: $fontName → wek $family ji nû ve hat xêzkirin.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Rûpel nehat barkirin';

  @override
  String get pdfEditReplaceAction => 'Biguherîne';

  @override
  String get pdfEditReplaceLineTitle => 'Rêzê biguherîne (bi dîtbarî)';

  @override
  String get pdfEditShowLines => 'Rêzên dîtî nîşan bide';

  @override
  String get pdfEditTitle => 'Rûpelê sererast bike';

  @override
  String get pdfEditToggleVisibility => 'Nîşan bide/veşêre';

  @override
  String get pdfEditUnknownFont => 'nivîsa nenas';

  @override
  String get pdfEnterText => 'Ji kerema xwe nivîsekê binivîse.';

  @override
  String get pdfExportCancelled => 'Hinardekirin hat betalkirin.';

  @override
  String get pdfExportCancelledShort => 'Hat betalkirin.';

  @override
  String get pdfExportCurrent => 'Rewşa heyî hinarde bike';

  @override
  String get pdfExportCurrentSaved => 'Rewşa heyî hat tomarkirin.';

  @override
  String get pdfExportCurrentShared => 'Rewşa heyî hat parvekirin.';

  @override
  String get pdfExportFileSaved => 'Pel hat tomarkirin.';

  @override
  String get pdfExportFileShared => 'Pel hat parvekirin.';

  @override
  String get pdfExportNewPdfSaved => 'PDFa nû hat tomarkirin.';

  @override
  String get pdfExportNewPdfShared => 'PDFa nû hat parvekirin.';

  @override
  String get pdfExportPdfSaved => 'PDF hat tomarkirin.';

  @override
  String get pdfExportPdfShared => 'PDF hat parvekirin.';

  @override
  String get pdfExportRedactedSaved => 'PDFa reşkirî hat tomarkirin.';

  @override
  String get pdfExportRedactedShared => 'PDFa reşkirî hat parvekirin.';

  @override
  String get pdfExportResult => 'Encamê hinarde bike';

  @override
  String get pdfExportResultInAppFolder =>
      'Encam di peldanka sepanê de ye (hinardekirin hat betalkirin).';

  @override
  String get pdfExportStampedSaved => 'PDFa mohrkirî hat tomarkirin.';

  @override
  String get pdfExportStampedShared => 'PDFa mohrkirî hat parvekirin.';

  @override
  String get pdfEyedropper => 'Dilopker';

  @override
  String get pdfImage => 'Wêne';

  @override
  String get pdfItalic => 'Xwar';

  @override
  String get pdfLine => 'Xêz';

  @override
  String get pdfLoadFailed => 'PDF nehat xwendin';

  @override
  String get pdfLock => 'Kilît bike';

  @override
  String get pdfMoveDown => 'Ber bi jêr';

  @override
  String get pdfMoveUp => 'Ber bi jor';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Rûpel $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotasyon';

  @override
  String get pdfObjectsEmptyBody =>
      'Ev PDF anotasyon û qadên forman dihewîne tune.';

  @override
  String get pdfObjectsEmptyTitle => 'Tişt tune ne';

  @override
  String get pdfObjectsFormFields => 'Qadên forman';

  @override
  String get pdfObjectsInfoBody =>
      'Tiştên rakirî di encamê de bi rastî winda ne (boyaxkirina ser tune). Qadên forman herwiha wek anotasyon xuya nabin — anotasyona widget a wan bi qadê re tê rakirin.';

  @override
  String get pdfObjectsInfoTitle => 'Anotasyon û qadên forman';

  @override
  String get pdfObjectsLoadFailed => 'Tişt nehatin xwendin';

  @override
  String get pdfObjectsRemoveConfirm => 'Rake';

  @override
  String get pdfObjectsRemoveFailed => 'Rakirin bi ser neket';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString tişt dê ji kopiyeke xebatê ya nû werin rakirin. Orîjînal neguhertî dimîne.',
      one:
          '1 tişt dê ji kopiyeke xebatê ya nû were rakirin. Orîjînal neguhertî dimîne.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hilbijartinê rake ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Tişt werin rakirin?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString tişt hatin rakirin (pelê xebatê yê nû). Eger her tişt guncaw be, encamê hinarde bike.',
      one:
          '1 tişt hat rakirin (pelê xebatê yê nû). Eger her tişt guncaw be, encamê hinarde bike.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Tiştan rake';

  @override
  String get pdfObjectsUnnamed => '(bê nav)';

  @override
  String get pdfPageColon => 'Rûpel:';

  @override
  String get pdfPageLoadFailed => 'Rûpel nehat renderkirin';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Rûpel $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Rêzê bi kar bîne';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString rûpel dê ji kopiya xebatê werin rakirin (orîjînal neguhertî dimîne).',
      one:
          '1 rûpel dê ji kopiya xebatê were rakirin (orîjînal neguhertî dimîne).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Hilbijartinê jê bibe';

  @override
  String get pdfPagesDeleteTitle => 'Rûpel werin jêbirin?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rûpel hatin jêbirin.',
      one: '1 rûpel hat jêbirin.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Jêbirin, rêzkirin, zivirandin û parçekirina rûpelan bi awayekî avahî dixebite — nivîsa rûpelan wek nivîs dimîne. Guhertina nivîsa heyî ne gengaz e. Orîjînal neguhertî dimîne; di dawiyê de encamê hinarde bike.';

  @override
  String get pdfPagesInfoTitle => 'Nivîs tê parastin';

  @override
  String get pdfPagesOrderApplied => 'Rêza nû hat girtin.';

  @override
  String get pdfPagesRotateFirst => 'Bizivirîne (hilbijartina yekem)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Rûpela $pageString bi 90° hat zivirandin.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rûpel hatin hilbijartin.',
      one: '1 rûpel hat hilbijartin.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Li hilbijartinê parçe bike';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Qada rûpel $startString–$endString wek pelekî cuda hat tomarkirin.';
  }

  @override
  String get pdfPagesSplitShared => 'Qad hat parvekirin.';

  @override
  String get pdfPagesTapToSelect => 'Ji bo hilbijartinê li rûpelan bitikîne.';

  @override
  String get pdfPagesTitle => 'Rûpelan birêve bibe';

  @override
  String get pdfPick => 'PDFê hilbijêre';

  @override
  String pdfPickOther(String name) {
    return 'PDFeke din hilbijêre ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Wêneyê cih bike';

  @override
  String get pdfPlaceTextTitle => 'Nivîsê cih bike';

  @override
  String get pdfPlacementApply => 'Cih bike û wek PDFa nû hinarde bike';

  @override
  String get pdfPlacementFailed => 'Cihkirin bi ser neket';

  @override
  String get pdfPlacementHint =>
      'Hêmanê bi tilî bikşîne, li girêka quncikê ya jêr-rast mezin bike. Orîjînal neguhertî dimîne — encam pelekî nû ye.';

  @override
  String get pdfPlacementUnknownElement => 'Hêmaneke nenas.';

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

    return 'Cih: $xString × $yString pt · Firehî: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Çargoşeyê bi reng binixumîne, paşê nivîs/wêneyê cih bike';

  @override
  String get pdfProCreatePdf => 'PDFê çêbike';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Rûpelên vala pêk bîne (nivîs, wêne, şikil) û di qaseyê de tomar bike';

  @override
  String get pdfProCurrentDate => 'Dîroka heyî';

  @override
  String get pdfProEnterStampText =>
      'Ji kerema xwe pêşî nivîseke mohrê binivîse.';

  @override
  String get pdfProFavorites => 'Bijare';

  @override
  String get pdfProFavoritesLoadFailed => 'Bijareyên mohrê nehatin barkirin';

  @override
  String get pdfProInfoBody =>
      'PDF Pro bi awayekî avahî dixebite: nivîsa heyî tê parastin û tê kopîkirin. Sînorê rast: nivîsa heyî tenê bi dîtbarî dikare were guhertin (binixumîne û ji nû ve binivîse) — nivîsa orîjînal di wê rewşê de di pelê de dimîne; rakirina bi temamî tenê bi rêya reşkirina rasterê gengaz e. Orîjînal her tim neguhertî dimîne.';

  @override
  String get pdfProInfoTitle => 'Sererastkirina rastîn bi qata nivîsê';

  @override
  String get pdfProManagePagesSubtitle =>
      'Jê bibe, ji nû ve rêz bike, bizivirîne, parçe bike — bi pêşdîtinê';

  @override
  String get pdfProManageSignatures => 'Îmzeyên tomarkirî birêve bibe';

  @override
  String get pdfProManageSignaturesSubtitle => 'Çêbike, bibîne, jê bibe';

  @override
  String get pdfProObjectsSubtitle =>
      'Anotasyon û qadên forman lîste bike û jê bibe';

  @override
  String get pdfProPageEditor => 'Rûpelê sererast bike (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Li rêzekê bitikîne û biguherîne — an nivîs, wêne û îmzeyan li ser rûpelê cih bike';

  @override
  String get pdfProPageNumbers => 'Hejmarên rûpelan („Rûpel X ji Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rûpel',
      one: '1 rûpel',
    );
    return 'PDFeke din hilbijêre ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Wêne an wêneyek ji pelekî';

  @override
  String get pdfProPlaceSignature => 'Îmzeya tomarkirî cih bike';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Îmzeyeke ji nû ve bikaranîn cih bike';

  @override
  String get pdfProPlaceStamp => 'Mohrê cih bike';

  @override
  String get pdfProPlaceStampSubtitle => 'Nivîs di çarçoveyê de, sor an gewr';

  @override
  String get pdfProPlaceTextSubtitle => 'Nivîsa azad bi mezinahî û rengê';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Li nivîsê bigere, binixumîne û ji nû ve binivîse — nivîsa orîjînal di pelê de dimîne';

  @override
  String get pdfProSaveFavorite => 'Wek bijare tomar bike';

  @override
  String get pdfProStampAction => 'Mohr bike';

  @override
  String get pdfProStampAllTitle => 'Li ser hemû rûpelan mohr bike';

  @override
  String get pdfProStampPages => 'Hejmarên rûpelan / dîrokê mohr bike';

  @override
  String get pdfProStampPagesSubtitle =>
      'Li ser hemû rûpelan, di navenda jêrîn de';

  @override
  String get pdfRectangle => 'Çargoşe';

  @override
  String get pdfReplaceAnyway => 'Dîsa jî biguherîne';

  @override
  String get pdfReplaceApplyExport => 'Biguherîne û wek PDFa nû hinarde bike';

  @override
  String get pdfReplaceBgSampled => 'Rengê paşxaneyê ji rûpelê hat girtin.';

  @override
  String get pdfReplaceCaseSensitive => 'Mezinahiya tîpan berçav bigire';

  @override
  String get pdfReplaceEnterQuery =>
      'Ji kerema xwe nivîseke lêgerînê binivîse.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Ji kerema xwe nivîseke guhertinê binivîse.';

  @override
  String get pdfReplaceFailed => 'Guhertin bi ser neket';

  @override
  String get pdfReplaceFontNote =>
      'Nivîs bi awayekî herî nêzîk tê ji nû ve çêkirin. Nivîsa orîjînal di pelê de tenê qismî heye û nikare bi awayekî tam ji nû ve were bikaranîn. Nivîsa guhertinê ya dirêjtir wek di Word de bixweber nayê pêçan — piştî guhertinê kontrol bike ka her tişt li ser rûpelê cih digire.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Mezinahiya nivîsê divê ji 0 mezintir be.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString encam hatin dîtin. Li encameke nîşankirî bitikîne da ku wê biguherînî.',
      one:
          '1 encam hat dîtin. Li encameke nîşankirî bitikîne da ku wê biguherînî.',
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
      other: '$countString encam li ser vê rûpelê',
      one: '1 encam li ser vê rûpelê',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Nivîsa nû li ser cihê nixumandî tê nivîsandin. Nivîsa orîjînal di pelê de dimîne û hêj dikare were dîtin û kopîkirin. Ji bo rakirina nivîsê bi temamî, „Reş bike“ bi kar bîne.';

  @override
  String get pdfReplaceInfoTitle => 'Guhertina bi dîtbarî';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Ji bo „$query“ encamek tune.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Ji bo „$query“ encamek tune. Têbinî: rûpel(ên) $pages qata nivîsê tune ne (skan) — li wir lêgerîn ne gengaz e.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Rûpel(ên) $pages qata nivîsê tune ne (skan) û nehatin gerîn.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nJi ber vê yekê guhertin dikare di belgeyê de diyar bibe. Dîsa jî were guhertin?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Guhertin dibe ku diyar bibe';

  @override
  String get pdfReplaceReplacementLabel => 'Nivîsa guhertinê';

  @override
  String get pdfReplaceSearchLabel => 'Nivîsa lêgerînê';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Ji kerema xwe pêşî encamekê hilbijêre.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Hatiye hilbijartin: „$text“ (rûpel $pageString';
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
  String get pdfReplaceTitle => 'Nivîsê biguherîne (bi dîtbarî)';

  @override
  String get pdfSaveSafTooltip => 'PDFê tomar bike (SAF)';

  @override
  String get pdfSaved => 'PDF hat tomarkirin.';

  @override
  String get pdfSearchButton => 'Bigere';

  @override
  String get pdfSearchFailed => 'Lêgerîn bi ser neket';

  @override
  String pdfSelectedElement(String label) {
    return 'Hatiye hilbijartin: $label';
  }

  @override
  String get pdfShareTooltip => 'PDFê parve bike';

  @override
  String get pdfShared => 'PDF hat parvekirin.';

  @override
  String get pdfSignature => 'Îmze';

  @override
  String get pdfSizePtLabel => 'Mezinahî (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Mezinahî: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Li rûpelê bitikîne …';

  @override
  String get pdfText => 'Nivîs';

  @override
  String get pdfTextColorLabel => 'Rengê nivîsê:';

  @override
  String get pdfToolsCompress => 'PDFê biçûk bike';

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

    return 'Encam ($resultBytesString bayt) ji orîjînalê ($originalBytesString bayt) biçûktir nîne. Tiştek nehat hinardekirin — orîjînal pelê çêtir dimîne.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Rûpelan wek wêne ji nû ve kod bike — bi rastî, bi berhevkirina mezinahiyê';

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

    return 'Hat biçûkkirin: $originalBytesString → $resultBytesString bayt.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Îmzeyê bicîh bike';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Îmzeyeke tomarkirî an nû bi awayekî azad li ser rûpelê cih bike (ne îmzeyeke jêhatî ye)';

  @override
  String get pdfToolsHowBody =>
      'Rûpel li ser cîhazê wek wêne tên xebitandin. Encam PDFeke nû ya bê qata nivîsê ye (rûpel nayên gerîn) û bê metadaneyên orîjînalê. Orîjînal her tim neguhertî dimîne.';

  @override
  String get pdfToolsHowTitle => 'Amûr çawa dixebitin';

  @override
  String get pdfToolsMerge => 'PDFan yek bike';

  @override
  String get pdfToolsMergeSubtitle =>
      'Gelek PDF li gorî rêza hilbijartî bikin yek PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hat yekkirin: $countString PDF → pelekî nû hat çêkirin.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Nivîs, mohr û wêneyan cih bike, rûpelan birêve bibe — qata nivîsê tê parastin';

  @override
  String get pdfToolsProcessing =>
      'Tê xebitandin — PDFên mezin demekê digirin.';

  @override
  String get pdfToolsRedact => 'Bi rastî reş bike (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Qad wek pîksel tên rakirin — ne tenê tên boyaxkirin';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Îmzeyan carekê xêz bike û bi qasî ku tu bixwazî bi kar bîne';

  @override
  String get pdfToolsSelectAtLeastTwo =>
      'Ji kerema xwe herî kêm 2 PDF hilbijêre.';

  @override
  String get pdfToolsTitle => 'Amûrên PDFê';

  @override
  String get pdfUnlock => 'Kilîtê veke';

  @override
  String get redactApply => 'Bi kar bîne';

  @override
  String get redactApplyExport => 'Reş bike û wek PDFa nû hinarde bike';

  @override
  String get redactConfirmLabel => 'Reş bike';

  @override
  String get redactConfirmMessage =>
      'Qadên nîşankirî dê li ser kopiyeke rasterê ya rûpelê bi awayekî domdarî wek pîksel werin reşkirin. Encam PDFeke nû ya bê qata nivîsê ye; orîjînal neguhertî dimîne. Berî parvekirinê encamê kontrol bike.';

  @override
  String get redactConfirmTitle => 'Bi rastî were reşkirin?';

  @override
  String get redactDeleteProfileTooltip => 'Profîlê jê bibe';

  @override
  String get redactDragHint => 'Qadan bi tilî an mişkê xêz bike:';

  @override
  String get redactFailed => 'Reşkirin bi ser neket';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString qad',
      one: '1 qad',
    );
    return 'Qadên heyî yên li ser vê rûpelê dê bi $_temp0 yên profîlê werin guhertin. Profîl serbixwe ne ji rûpelê (koordînatên rêjeyî): li ser rûpelên bi formateke din, qad bi rêjeyî di heman cihî de ne, lê dibe ku naverokên cuda binixumînin — berî reşkirinê nîşanan kontrol bike.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Profîla „$name“ were bikaranîn?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profîla „$name“ xerabûyî ye';
  }

  @override
  String get redactProfileDeleteFailed => 'Profîl nehat jêbirin';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Profîla „$name“ bi rastî were jêbirin?';
  }

  @override
  String get redactProfileDeleteTitle => 'Profîl were jêbirin?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profîla „$name“ qadan dihewîne tune.';
  }

  @override
  String get redactProfileNameLabel =>
      'Navê profîlê (wek mînak kopiya nasnameyê)';

  @override
  String get redactProfileSaveFailed => 'Profîl nehat tomarkirin';

  @override
  String get redactProfileSaveTitle => 'Profîlê tomar bike';

  @override
  String redactProfileSaved(String name) {
    return 'Profîla „$name“ hat tomarkirin.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profîl nehatin barkirin';

  @override
  String get redactProfilesNote =>
      'Profîl serbixwe ne ji rûpelê (koordînatên rêjeyî). Bikaranîn qadên rûpela niha hilbijartî diguherîne — her tim tenê piştî piştrastkirinê.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString qad',
      one: '1 qad',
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

    return 'Qad $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Danasîna qadê $indexString';
  }

  @override
  String get redactRemoveRegion => 'Qadê rake';

  @override
  String get redactSaveRegionsAsProfile => 'Qadan wek profîl tomar bike';

  @override
  String get redactSavedProfiles => 'Profîlên tomarkirî';

  @override
  String get redactTitle => 'Bi rastî reş bike';

  @override
  String get redactVerifyButton =>
      'Reşkirinê kontrol bike (kontrola piştrastkirinê)';

  @override
  String get redactVerifyCoveredTitle =>
      'Têgihên di orîjînalê de hatine nixumandin:';

  @override
  String get redactVerifyFailed => 'Kontrola piştrastkirinê bi ser neket';

  @override
  String get redactVerifyImportant =>
      'Girîng: kontrol qata nivîsê dixebitîne. Ew nikare bibîne ka çi di wêneyê bi xwe de xwendî dimîne — lîsteya têgihan a li jor bi wêneya encamê re berhev bike berî ku tu wê parve bikî.';

  @override
  String get redactVerifyNoText =>
      'Di bin qadên reşkirî de nivîseke xwendî tune bû (wek mînak skaneke bê qata nivîsê) — kontrola nivîsê tu têgih kontrol nekir. Wêneya encamê bi xwe kontrol bike.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Tenê qismî hatiye nixumandin — ji kerema xwe di wêneya encamê de kontrol bike: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Hemû têgihên nixumandî êdî di encamê de nayên dîtin.';

  @override
  String get redactVerifyRasterNote =>
      'Encam wêneyeke rasterê ya bê qata nivîsê ye — têgih li wir nayên gerîn an kopîkirin.';

  @override
  String get redactVerifyTitle => 'Kontrola piştrastkirina reşkirinê';

  @override
  String redactVerifyWarning(String terms) {
    return 'Hişyarî: ev têgih hêj di encamê de hatin dîtin: $terms';
  }

  @override
  String get redactWhyBody =>
      'Boyaxkirina sade nivîsê di PDFê de dihêle — ew tê kopîkirin. Li vir rûpel wek wêne tê renderkirin û qad wek pîksel tên guhertin. Biha: encam PDFeke wêneyê ya bê qata nivîsê ye û nayê gerîn. Orîjînal her tim neguhertî dimîne.';

  @override
  String get redactWhyTitle => 'Çima reşkirina rasterê?';

  @override
  String get reminderAddButton => 'Bîranînê lê zêde bike';

  @override
  String get reminderAnchorContractEnd => 'Dawiya peymanê';

  @override
  String get reminderAnchorFieldLabel => 'Xala referansê';

  @override
  String get reminderAnchorNoticeDay => 'Roja betalkirinê';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset berî $anchor → dîroka lengerê tune';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset berê → bîranîn di $date de';
  }

  @override
  String get reminderValueFieldLabel => 'Nirx';

  @override
  String get reminderWholeNumberError =>
      'Ji kerema xwe hejmareke tam a herî kêm 1 binivîse.';

  @override
  String get roomsAdd => 'Ode';

  @override
  String get roomsAddDefect => 'Kêmasî lê zêde bike';

  @override
  String get roomsAddTitle => 'Odeyê lê zêde bike';

  @override
  String get roomsConditionDefect => 'Kêmasî';

  @override
  String get roomsConditionHeader => 'Rewş';

  @override
  String roomsConditionLine(String condition) {
    return 'Rewş: $condition';
  }

  @override
  String get roomsConditionOk => 'baş e';

  @override
  String get roomsConditionOpen => 'vekirî';

  @override
  String get roomsConditionUninspected => 'nehatiye kontrolkirin';

  @override
  String get roomsDefectCostHelper =>
      'Ji bo hesabkirina depozîtoyê di derketinê de; vala = nehatiye hejmartin.';

  @override
  String get roomsDefectCostInvalid =>
      'Mîqdareke derbasdar nîne (wek mînak 120,50)';

  @override
  String get roomsDefectCostLabel => 'Mesrefên tamîrê (bijarte)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Kêmasîya „$title“ dê bi hemû wêneyan re were jêbirin.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Kêmasî were jêbirin?';

  @override
  String get roomsDefectDeleteTooltip => 'Kêmasîyê jê bibe';

  @override
  String get roomsDefectDescLabel => 'Danasîn';

  @override
  String get roomsDefectEditTitle => 'Kêmasîyê sererast bike';

  @override
  String get roomsDefectTitleLabel => 'Danasîn *';

  @override
  String get roomsDefectsHeader => 'Kêmasî';

  @override
  String get roomsDeleteRoom => 'Odeyê jê bibe';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Odeya „$name“ dê bi hemû kêmasî û wêneyan re were jêbirin.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Ode were jêbirin?';

  @override
  String get roomsEmpty => 'Ode tune ne.';

  @override
  String get roomsNameLabel => 'Navê odeyê';

  @override
  String get roomsNoDefects => 'Di vê odeyê de kêmasî tune ne.';

  @override
  String get roomsNotFound => 'Ode nehat dîtin.';

  @override
  String get roomsPhotoImportFailed => 'Wêne nehat îtxalkirin';

  @override
  String get roomsPhotosLoadFailed => 'Wêne nehatin barkirin';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Mesrefên tamîrê: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Mesrefên tamîrê: nehatiye hejmartin';

  @override
  String get roomsRoom => 'Ode';

  @override
  String get roomsTitle => 'Ode & Kêmasî';

  @override
  String get save => 'Tomar bike';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ev qutî nehat dîtin (qutî $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Koda QR ya biyanî (nayê meşandin):\n$code';
  }

  @override
  String get scanHint =>
      'Etîketa qutiyekê di çarçoveyê de bigire — qutî rasterast vedibe. Bi temamî offline dixebite.';

  @override
  String get scanTitle => 'Koda QR skan bike';

  @override
  String get scanTorchTooltip => 'Çira';

  @override
  String get search => 'Lêgerîn';

  @override
  String get searchBoxGone => 'Qutî êdî tune.';

  @override
  String get searchBoxItems => 'Naveroka qutiyê';

  @override
  String get searchBoxes => 'Qutî';

  @override
  String get searchChecklist => 'Lîsteya kontrolê';

  @override
  String get searchDocuments => 'Belge';

  @override
  String get searchEmptyPrompt =>
      'Peyveke lêgerînê binivîse da ku li hemû modulan bigerî.';

  @override
  String get searchEntryGone => 'Tomar êdî tune.';

  @override
  String get searchFieldLabel => 'Bigere';

  @override
  String get searchHandovers => 'Radestkirin';

  @override
  String get searchHintExample =>
      'wek mînak amûra metbexê, peymana kirê, guhertina navnîşanê …';

  @override
  String get searchLedger => 'Tomarên hesabê';

  @override
  String get searchLocalNote =>
      'Lêgerîn bi temamî li ser vê cîhazê dixebite (endeksa FTS5). Tu dane nayên şandin.';

  @override
  String get searchNoDetailPage => 'Ji bo vê encamê rûpeleke hûrgilî tune.';

  @override
  String searchNoResults(String query) {
    return 'Ji bo „$query“ encamek tune.';
  }

  @override
  String get searchOther => 'Yên din';

  @override
  String get searchSubscriptions => 'Abonetî & Peyman';

  @override
  String get searchTaskGone => 'Erk êdî tune.';

  @override
  String get searchTemplateDrafts => 'Reşnivîsên şablonan';

  @override
  String get seedItemBroadcastFee => 'Heqê weşanê ji nû ve qeyd bike';

  @override
  String get seedItemCarInsurance =>
      'Erebeyê ji nû ve qeyd bike (eger hebe), navnîşanê li sîgortayan biguherîne';

  @override
  String get seedItemDefrostFridge =>
      'Sarincê bihelîne, xwarinên cemidî bi kar bîne';

  @override
  String get seedItemDepositReturn =>
      'Vegerandina depozîtoya xaniyê kevin bişopîne';

  @override
  String get seedItemDepositReturnDesc =>
      'Di pirtûka depozîtoyê ya radestkirinê de belge bike.';

  @override
  String get seedItemHandoverProtocol =>
      'Protokola radestkirinê ya xaniyê kevin û nû bi wêne + îmze';

  @override
  String get seedItemInternet =>
      'Înternet/telefonê biguherîne an ji nû ve girê bide';

  @override
  String get seedItemKeyHandoverDates =>
      'Randevûyên radestkirina mifteyan kevin/nû diyar bike';

  @override
  String get seedItemLeaseSigned =>
      'Peymana kirê ya xaniyê nû hat îmzekirin, depozîto hat zelalkirin';

  @override
  String get seedItemMailForwarding =>
      'Daxwaza şandina nameyan a navnîşana nû li postexaneyê çêbike';

  @override
  String get seedItemMeterPhotos => 'Nirxên jimêrê yên xaniyê kevin wêne bike';

  @override
  String get seedItemMeterPhotosDesc =>
      'Çêtirîn rasterast di modula Radestkirinê de tomar bike.';

  @override
  String get seedItemMovers =>
      'Şîrketa barkirinê/veguhastinê rezerv bike an alîkaran organîze bike';

  @override
  String get seedItemMovingDay =>
      'Roja barkirinê: qutiyan bijmêre, di barkirin/daxistinê de QRê skan bike';

  @override
  String get seedItemNamePlates =>
      'Etîketên navan li zengilê/qutiya nameyan, xanî ji bo kêmasîyan kontrol bike';

  @override
  String get seedItemNotifyAddress =>
      'Kardêr, sîgortaya tenduristiyê, bankê ji navnîşana nû agahdar bike';

  @override
  String get seedItemPackingSupplies =>
      'Qutî, pakkirin, etîketan peyda bike; tiştên zêde ji hev bike';

  @override
  String get seedItemRegistration => 'Guhertina navnîşanê li daîreya welatiyan';

  @override
  String get seedItemRegistrationDesc =>
      'Maweya dawî ya asayî: 14 roj piştî çûyîna hundir — ji kerema xwe li cih kontrol bike.';

  @override
  String get seedItemStandingOrders =>
      'Fermanên daîmî û abonetiyan ji bo navnîşan/mesrefên nû kontrol bike';

  @override
  String get seedItemTerminateOld => 'Xaniyê kevin di wextê xwe de betal bike';

  @override
  String get seedItemTerminateOldDesc =>
      'Maweya dawî di peymana kirê ya xwe de kontrol bike.';

  @override
  String get seedItemUnpackInventory =>
      'Hemû qutî hatin vekirin? Envanterê ji bo sîgortaya malê hinarde bike';

  @override
  String get seedItemUtilities =>
      'Elektrîk/gaz: qeyda kevin betal bike, ya nû qeyd bike';

  @override
  String get seedItemUtilitiesDesc =>
      'Nirxên jimêrê di roja radestkirinê de binivîse (modula Radestkirinê).';

  @override
  String get seedKeyTypeBasement => 'Bodrum';

  @override
  String get seedKeyTypeFlat => 'Xanî';

  @override
  String get seedKeyTypeFrontDoor => 'Deriyê malê';

  @override
  String get seedKeyTypeGarage => 'Garaj';

  @override
  String get seedKeyTypeMailbox => 'Qutiya nameyan';

  @override
  String get seedKeyTypeOther => 'Yên din';

  @override
  String get seedRoomBalcony => 'Balkon/Teras';

  @override
  String get seedRoomBasement => 'Bodrum';

  @override
  String get seedRoomBathroom => 'Serşok';

  @override
  String get seedRoomBedroom => 'Odeya razanê';

  @override
  String get seedRoomGarage => 'Garaj/Cihê parkkirinê';

  @override
  String get seedRoomHallway => 'Korîdor';

  @override
  String get seedRoomKidsRoom => 'Odeya zarokan';

  @override
  String get seedRoomKitchen => 'Metbex';

  @override
  String get seedRoomLivingRoom => 'Odeya rûniştinê';

  @override
  String get seedRoomOffice => 'Ofîs';

  @override
  String get seedRoomStorage => 'Odeya depoyê';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Mîheng';

  @override
  String get settingsBackupReminderSubtitle =>
      'Têbinî eger qet backupek nehatibe çêkirin an ji 30 rojan zêdetir be.';

  @override
  String get settingsBackupReminderTitle =>
      'Bîranîna backupê li ser ekrana destpêkê';

  @override
  String get settingsBrowserOpenFailed =>
      'Gerok nehat vekirin — ji kerema xwe navnîşana li jor bi destan veke.';

  @override
  String get settingsCheckUpdates => 'Li nûvekirinan bigere';

  @override
  String get settingsCopyDiagnostics => 'Agahiyên teşxîsê kopî bike';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Versiyona sepanê û agahiyên cîhazê kopî dike panoyê. Tiştek bixweber nayê şandin.';

  @override
  String get settingsDiagnosticsCopied => 'Agahiyên teşxîsê hatin kopîkirin.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersiyona şemayê: $schemaString\nPlatform: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Kontrola nûvekirinê bi temamî asteng dike: tu gihîştina înternetê pêk nayê — ji bo „Li nûvekirinan bigere“ jî na.';

  @override
  String get settingsForceOfflineTitle => 'Moda offline bi zorê';

  @override
  String get settingsInstalledVersion => 'Versiyona sazkirî';

  @override
  String get settingsLanguage => 'Ziman';

  @override
  String get settingsLanguageHint =>
      'Zimanê rûyê sepanê. „Zimanê pergalê“ zimanê cîhaza te digire eger were piştgirîkirin, nexwe îngilîzî.';

  @override
  String get settingsLanguageSystem => 'Zimanê pergalê';

  @override
  String get settingsOpenReleasePage => 'Rûpela release veke';

  @override
  String get settingsReminderLeadEmpty =>
      'Ji kerema xwe herî kêm pêşdemeke derbasdar binivîse.';

  @override
  String get settingsReminderLeadHelper =>
      'Wek mînak „14,3“ = 14 û 3 roj berî maweya dawî. Alarmên ne diyar tên bikaranîn (alarma tam nîne), bîranîn dora 09:00 tên.';

  @override
  String get settingsReminderLeadInvalid =>
      'Ji kerema xwe tenê hejmarên tam, bi virgulan cuda, binivîse — nehat tomarkirin.';

  @override
  String get settingsReminderLeadLabel =>
      'Pêşdema bîranînê (roj, bi virgulan cuda)';

  @override
  String get settingsReminderLeadSaved => 'Pêşdem hat tomarkirin.';

  @override
  String get settingsSectionAppearance => 'Xuyabûn';

  @override
  String get settingsSectionDiagnostics => 'Teşxîs';

  @override
  String get settingsSectionPhotos => 'Wêne';

  @override
  String get settingsSectionReminders => 'Bîranîn';

  @override
  String get settingsSectionUpdates => 'Nûvekirin';

  @override
  String get settingsStripExifSubtitle =>
      'Di nav yên din de cihên GPSê ji wêneyên îtxalkirî radike. Ji bo her wêneyî di diyaloga îtxalkirinê de dikare were guhertin.';

  @override
  String get settingsStripExifTitle =>
      'Daneyên EXIF di îtxalkirinê de rake (standard)';

  @override
  String get settingsThemeDark => 'Tarî';

  @override
  String get settingsThemeLight => 'Ronî';

  @override
  String get settingsThemeSystem => 'Standarda pergalê';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versiyona $version heye';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Versiyona $version heye.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Kontrola nûvekirinê ji ber moda offline ya bi zorê hatiye astengkirin.';

  @override
  String get settingsUpdateCheckFailed =>
      'Kontrol niha ne gengaz e (tor tune an server nayê gihîştin) — sepan offline bi awayekî normal didome.';

  @override
  String get settingsUpdateInfoText =>
      'Sepan bi temamî offline dixebite. Tenê kontrola nûvekirinê înternetê bi kar tîne: ew pelekî versiyonê yê biçûk dadixe û versiyonê berhev dike — tu dane ji cîhaza te nayên şandin. Nûvekirinan tu bi xwe ji rûpela release dadixî; sepan tiştekî bi xwe saz nake.';

  @override
  String get settingsUpdateUpToDate => 'Tu di versiyona herî nû de yî.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Dîsa jî îmze bike';

  @override
  String get signBackToCheck => 'Vegere kontrolê';

  @override
  String get signBothRequired =>
      'Her du îmze pêwîst in (ji kerema xwe bi awayekî rast îmze bike, ne tenê bitikîne).';

  @override
  String get signChooseTitle => 'Îmzeyê hilbijêre';

  @override
  String get signClearSignature => 'Îmzeyê paqij bike';

  @override
  String get signConfirmMessage =>
      'Piştî îmzekirinê protokol kilît dibe û êdî nayê guhertin. Zincîra haşê tê cemidandin. Sererastkirin piştî wê tenê wek versiyoneke nû gengaz in.';

  @override
  String get signConfirmTitle => 'Radestkirin were îmzekirin?';

  @override
  String signCreatedOn(String date) {
    return 'Di $date de hat çêkirin';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Îmzeya „$name“ dê bi pelên xwe re were jêbirin. PDFên jixwe hatine çêkirin neguhertî dimînin.';
  }

  @override
  String get signDeleteTitle => 'Îmze were jêbirin?';

  @override
  String get signDeleteTooltip => 'Îmzeyê jê bibe';

  @override
  String get signDeleted => 'Îmze hat jêbirin.';

  @override
  String get signDisclaimerShort =>
      'Îmze îmzeyên elektronîk ên sade ne û ne îmzeyeke elektronîk a jêhatî ya li gorî eIDAS in. Zincîra haşê guhertinên paşê diyar dike.';

  @override
  String get signDisclaimerTime =>
      'Têbinî: dem ji saeta cîhazê tên û ne li hember sextekariyê ewle ne. Îmze ne îmzeyeke elektronîk a jêhatî ya li gorî eIDAS in.';

  @override
  String get signDrawNew => 'Ji nû ve xêz bike';

  @override
  String get signDrawNewEllipsis => 'Ji nû ve xêz bike …';

  @override
  String get signDrawTitle => 'Îmzeyê xêz bike';

  @override
  String get signEmptyOrTooShort => 'Îmze vala ye an pir kurt e.';

  @override
  String get signEmptyText =>
      'Hêj îmzeyek nehatiye tomarkirin.\nÎmzeyekê xêz bike û bi qasî ku tu bixwazî ji bo bicîhkirina di PDFan de bi kar bîne.';

  @override
  String get signFileMissing => 'Pel winda ye!';

  @override
  String get signImageNote =>
      'Îmze wek wêne tê zêdekirin. Ev ne îmzeyeke dîjîtal (krîptografîk) e.';

  @override
  String get signIncompleteText =>
      'Ev xal hêj kêm in. Tu dikarî niha vegere kontrolê an bi zanebûn dîsa jî îmze bikî.';

  @override
  String get signIncompleteTitle => 'Protokol hêj ne temam e';

  @override
  String get signInfoBody =>
      'Carekê xêz bike, bi qasî ku tu bixwazî li ser rûpelên PDFê cih bike. Tenê xêzkirina xêzan (şefaf) tê tomarkirin — ev ne îmzeyeke elektronîk a jêhatî ya li gorî eIDAS e.';

  @override
  String get signInfoTitle => 'Îmzeyên tomarkirî ji bo çi ne?';

  @override
  String get signIntro =>
      'Her du alî rasterast li ser cîhazê îmze dikin. Piştî wê zincîra haşê tê hesabkirin û radestkirin kilît dibe.';

  @override
  String signLandlordSignature(String name) {
    return 'Îmzeya xwediyê xanî ($name)';
  }

  @override
  String get signNameHint => 'wek mînak Navê min';

  @override
  String get signNameLabel => 'Navê îmzeyê';

  @override
  String get signNameRequired => 'Ji kerema xwe navekî ji bo îmzeyê binivîse.';

  @override
  String get signNavSubtitleSigned => 'Îmze û zincîra haşê kontrol bike';

  @override
  String get signNavSubtitleUnsigned =>
      'Kirêdar û xwediyê xanî îmze dikin, zincîra haşê cemidîne';

  @override
  String get signNoneYetLong =>
      'Hêj îmzeyeke tomarkirî tune — pêşî yekê di bin „Îmzeyên tomarkirî“ de çêbike.';

  @override
  String get signNoneYetShort =>
      'Hêj îmzeyek nehatiye tomarkirin — pêşî yekê çêbike.';

  @override
  String get signNowButton => 'Niha îmze bike û kilît bike';

  @override
  String get signPadLabel => 'Îmze';

  @override
  String get signPlaceTitle => 'Îmzeyê cih bike';

  @override
  String get signRenderFailed => 'Îmze nehat renderkirin.';

  @override
  String get signSaved => 'Îmze hat tomarkirin.';

  @override
  String get signSavedFile => 'Îmze hat tomarkirin (pelê SVG)';

  @override
  String get signSavedTitle => 'Îmzeyên tomarkirî';

  @override
  String get signSignedSubtitle => 'Ev radestkirin kilîtkirî ye.';

  @override
  String get signSignedTitle => 'Îmzekirî';

  @override
  String get signSigningButton => 'Tê îmzekirin …';

  @override
  String get signSuccess => 'Radestkirin hat îmzekirin û kilîtkirin.';

  @override
  String signTenantSignature(String name) {
    return 'Îmzeya kirêdar ($name)';
  }

  @override
  String get signTitle => 'Îmze bike';

  @override
  String get signUndoStroke => 'Xêza dawî paşve bigire';

  @override
  String get signViewTitle => 'Îmzeyan bibîne';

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
      other: '$charsString tîp',
      one: '1 tîp',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString peyv',
      one: '1 peyv',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString rêz',
      one: '1 rêz',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 tîp';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ dê bi temamî were jêbirin.';
  }

  @override
  String get storageDeleteExportTitle => 'Hinardekirin were jêbirin?';

  @override
  String get storageDeleteExportTooltip => 'Hinardekirinê jê bibe';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ dê bi temamî were jêbirin. Ev nayê paşvegerandin.';
  }

  @override
  String get storageDeleteFileTitle => 'Pel were jêbirin?';

  @override
  String get storageDeleteFileTooltip => 'Pelê jê bibe';

  @override
  String get storageEmptyReport => 'Rapor tune.';

  @override
  String get storageExportsSection => 'Hinardekirin';

  @override
  String get storageHealthSubtitle =>
      'Kontroleke berfireh: danegih, endeksa lêgerînê, pel, zincîrên haşê, destûr, rewşa nûvekirin û offline. Tenê dixwîne; tamîr tenê bi çalakiya eşkere.';

  @override
  String get storageIntegrityError => 'Yekparebûna danegihê: ÇEWTÎ';

  @override
  String get storageIntegrityNote =>
      'Bi PRAGMA integrity_check hat kontrolkirin. Eger çewtî hebin, ji kerema xwe backupekê ji pelekî saxlem vegerîne.';

  @override
  String get storageIntegrityOk => 'Yekparebûna danegihê: baş e';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pelên medyayê',
      one: '1 pelê medyayê',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Pelên hinardekirinê tune ne.';

  @override
  String get storageNoOrphans => 'Sêwî nehatin dîtin.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pelên bê referans',
      one: '1 pelê bê referans',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ev pel êdî ji aliyê tu tomarekî ve nayên bikaranîn. Jêbirin bi temamî ye.';

  @override
  String get storageOrphansSection => 'Pelên medyayê yên bê referans (sêwî)';

  @override
  String get storageTitle => 'Depo & Yekparebûn';

  @override
  String storageTotalSize(String size) {
    return 'Mezinahiya giştî: $size';
  }

  @override
  String get subAddTitle => 'Abonetiyê lê zêde bike';

  @override
  String get subAmountLabel => 'Mîqdar';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/meh)';
  }

  @override
  String get subBillingLabel => 'Hesabkirin';

  @override
  String subCancelBySuffix(String date) {
    return '\nBetal bike heta: $date';
  }

  @override
  String get subCycleHalfyearly => 'nîvsalane';

  @override
  String get subCycleMonthly => 'mehane';

  @override
  String get subCycleQuarterly => 'çaryeksalane';

  @override
  String get subCycleWeekly => 'hefteyane';

  @override
  String get subCycleYearly => 'salane';

  @override
  String get subDeadlinePassedSuffix => ' — maweya dawî derbas bû!';

  @override
  String subDeleteMessage(String title) {
    return 'Abonetiya „$title“ dê were jêbirin.';
  }

  @override
  String get subDeleteTitle => 'Abonetî were jêbirin?';

  @override
  String get subEditTitle => 'Abonetiyê sererast bike';

  @override
  String get subEmpty =>
      'Abonetî an peyman nehatine tomarkirin.\nPeymanên xwe yên berdewam binivîse da ku mesrefên mehane û salane û maweyên betalkirinê di ber çavên xwe de bihêlî.';

  @override
  String get subFab => 'Abonetî';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Abonetiya „$title“ dê wek betalkirî were nîşankirin û êdî ji bo barê mehane nayê hejmartin.';
  }

  @override
  String get subMarkCancelledTitle => 'Wek betalkirî nîşan bike?';

  @override
  String get subMarkCancelledTooltip => 'Wek betalkirî nîşan bike';

  @override
  String get subMonthlyTotalTitle => 'Barê mehane yê hemû abonetiyan';

  @override
  String get subNextRenewalLabel => 'Nûkirina bê / dawiya peymanê';

  @override
  String get subNotFound => 'Abonetî nehat dîtin.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Herî dereng betal bike di: $deadline (nûkirin: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Betal bike heta“ = nûkirin kêm maweya betalkirinê.';

  @override
  String subPerYear(String amount) {
    return 'ji bo salê: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Pêşhesabkirin: $monthly ji bo mehê · $yearly ji bo salê';
  }

  @override
  String get subProviderLabel => 'Pêşkêşker';

  @override
  String subRenewalSuffix(String date) {
    return '\nNûkirin: $date';
  }

  @override
  String get subTitle => 'Abonetî & Peyman';

  @override
  String get termAidCatAll => 'Hemû';

  @override
  String get termAidCatBehoerde => 'Daîre & Belgeyên Îsbatê';

  @override
  String get termAidCatGeld => 'Pere & Depozîto';

  @override
  String get termAidCatUebergabe => 'Radestkirin';

  @override
  String get termAidCatUmzug => 'Barkirin & Lojîstîk';

  @override
  String get termAidCatVertrag => 'Peyman & Betalkirin';

  @override
  String get termAidDisclaimer =>
      'Rêberiya kurt ji bo jiyana rojane — şîreta hiqûqî nîne.';

  @override
  String get termAidEntrySubtitle =>
      'Têgihên pispor ên almanî hatine wergerandin û bi kurtî hatine şîrovekirin';

  @override
  String get termAidExplanationLabel => 'Şîrove bi almanî';

  @override
  String get termAidGermanLabel => 'Têgiha almanî';

  @override
  String get termAidIntro =>
      'Têgihên pispor ên almanî yên derbarê kirê û barkirinê — hatine wergerandin û bi kurtî hatine şîrovekirin, da ku tu name, peyman û belgeyan rast binirxînî.';

  @override
  String get termAidNoResults => 'Têgihek nehat dîtin.';

  @override
  String get termAidSearchHint => 'Li têgihekê bigere …';

  @override
  String get termAidTitle => 'Alîkariya Têgihan a Almanî';

  @override
  String tplAddEntry(String label) {
    return '$label: tomarê lê zêde bike';
  }

  @override
  String get tplAddItem => 'Bend lê zêde bike';

  @override
  String get tplAlignCenter => 'Navendkirî';

  @override
  String get tplAlignLeft => 'Çep';

  @override
  String get tplApply => 'Bi kar bîne';

  @override
  String get tplChangeDesign => 'Dîzaynê biguherîne';

  @override
  String get tplChoosePhoto => 'Wêneyê hilbijêre';

  @override
  String get tplContinueToForm => 'Bidomîne ber bi formê';

  @override
  String get tplContinueToText => 'Bidomîne ber bi nivîsê';

  @override
  String get tplCreatePdf => 'PDFê çêbike';

  @override
  String get tplCustomRateHint => 'wek mînak 8,5';

  @override
  String get tplCustomRateLabel => 'Rêjeya xwe (bi sedî)';

  @override
  String get tplDesignIntro =>
      'Pêşî dîzaynekê hilbijêre. Tu dikarî paşê bi heman daneyan wê biguherînî.';

  @override
  String get tplDocumentGone => 'Ev belge êdî tune.';

  @override
  String get tplDocumentNotFound => 'Belge nehat dîtin';

  @override
  String get tplDocumentTextLabel =>
      'Nivîsa belgeyê (bi awayekî azad tê sererastkirin)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Tomar $numberString';
  }

  @override
  String get tplExport => 'Hinarde bike';

  @override
  String get tplExportCancelled => 'Hinardekirin hat betalkirin.';

  @override
  String get tplFillAtLeastOneItem =>
      'Ji kerema xwe herî kêm bendekê tije bike.';

  @override
  String tplFillField(String label) {
    return 'Ji kerema xwe „$label“ tije bike.';
  }

  @override
  String get tplFullTextNote => 'Her tim nivîsa tam dikeve PDFê.';

  @override
  String get tplItemDescription => 'Danasîn';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Bend $numberString';
  }

  @override
  String get tplItemQuantity => 'Hejmar';

  @override
  String get tplItemUnitPrice => 'Bihayê yekîneyê';

  @override
  String get tplItems => 'Bend';

  @override
  String get tplPdfSaved => 'PDF hat tomarkirin.';

  @override
  String get tplPdfSavedToVault => 'PDF di qaseyê de hat tomarkirin.';

  @override
  String get tplPdfShared => 'PDF hat parvekirin.';

  @override
  String get tplPhotoTaken => 'Wêne hat girtin.';

  @override
  String get tplRemoveEntry => 'Tomarê rake';

  @override
  String get tplRemoveItem => 'Bendî rake';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Qada pêwîst kêm e: $label';
  }

  @override
  String get tplReset => 'Ji nû ve deyne';

  @override
  String get tplSaveToVault => 'Di qaseyê de tomar bike';

  @override
  String get tplSaveToVaultAgain => 'Dîsa di qaseyê de tomar bike';

  @override
  String get tplSavedInVaultBanner => 'Ev PDF di qaseyê de hatiye tomarkirin.';

  @override
  String get tplShare => 'Parve bike';

  @override
  String get tplSmallBusinessNote => 'Karsaziya biçûk (§ 19 UStG): VAT tune.';

  @override
  String get tplStepDesign => 'Dîzayn';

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

    return 'Gav $stepString ji $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Nivîs';

  @override
  String tplTotalsGross(String gross) {
    return 'Giştî: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Net $net · VAT $vat';
  }

  @override
  String get tplTypoAccentColor => 'Rengê xêza serî/vurguyê';

  @override
  String get tplTypoBodyText => 'Nivîsa bedenê';

  @override
  String get tplTypoBodyWeight => 'Giraniya nivîsa bedenê';

  @override
  String get tplTypoCustomColorLabel => 'Rengê xwe (Hex, wek mînak 37474F)';

  @override
  String get tplTypoDefault => 'Standard';

  @override
  String tplTypoDesignNote(String name) {
    return 'Dîzayn: $name — guhertin bi reşnivîsê re tên tomarkirin.';
  }

  @override
  String get tplTypoFontFamily => 'Malbata nivîsê';

  @override
  String get tplTypoFontSizeTotal => 'Mezinahiya nivîsa giştî';

  @override
  String get tplTypoHeaderAlign => 'Hevrêziya serî';

  @override
  String get tplTypoHeadingLetterSpacing => 'Valahiya tîpên sernavan';

  @override
  String get tplTypoHeadingWeight => 'Giraniya sernavan';

  @override
  String get tplTypoHeadings => 'Sernav';

  @override
  String get tplTypoLineSpacing => 'Valahiya rêzan';

  @override
  String get tplTypoOverflowWarning =>
      'Têbinî: mezinahiya hilbijartî pir mezin e. Beşên dirêj ji ber vê yekê dikarin biçin rûpelên din an di layoutên sabît de (sidebar/xêza serî) biherikin — pêşdîtin encamê neguhertî nîşan dide.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Rengê nivîsê';

  @override
  String get tplTypography => 'Tîpografî';

  @override
  String get tplWeightBold => 'Qalind';

  @override
  String get tplWeightLight => 'Sivik';

  @override
  String get tplWeightMedium => 'Navîn';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Tenik';

  @override
  String get unitDays => 'Roj';

  @override
  String get unitMonths => 'Meh';

  @override
  String get unitWeeks => 'Hefte';

  @override
  String get vaultCategoryContract => 'Peyman';

  @override
  String get vaultCategoryIdCopy => 'Nasname/Kopî';

  @override
  String get vaultCategoryInsurance => 'Sîgorta';

  @override
  String get vaultCategoryInvoice => 'Fatûre';

  @override
  String get vaultCategoryOther => 'Yên din';

  @override
  String get vaultCategoryWarranty => 'Garantî';

  @override
  String get vaultCreateImportFile => 'Pelê îtxal bike';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Pelekî heyî (PDF, wêne, nivîs …) bixe qaseyê';

  @override
  String get vaultCreateNewTextDoc => 'Belgeya nivîsê ya nû';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Di editorê de binivîse — bi formatkirin, tablo û wêneyan, her dem dîsa tê sererastkirin';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · betal bike heta $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · diqede $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · bîranîn vekirî';

  @override
  String get vaultDocumentFab => 'Belge';

  @override
  String get vaultEmergencyTileSubtitle => 'Daneyên acîl wek PDFa çapkirî';

  @override
  String get vaultEmptyCategory => 'Di vê kategoriyê de belge tune ne.';

  @override
  String get vaultEmptyDocuments =>
      'Hêj di qaseyê de belge tune ne.\nBelge bi hilbijartina pelê tên îtxalkirin û li ser cîhazê dimînin.';

  @override
  String get vaultFilterAll => 'Hemû';

  @override
  String get vaultNotes => 'Têbinî';

  @override
  String get vaultNotificationsNotAllowed =>
      'Agahdarî nayên destûrkirin — maweya dawî di sepanê de xuya dibe, lê bîranînek nayê.';

  @override
  String get vaultPdfToolsTile => 'Amûrên PDFê';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Yek bike, biçûk bike, îmzeyê bicîh bike, bi rastî reş bike';

  @override
  String get vaultSaving => 'Tê tomarkirin …';

  @override
  String get vaultShare => 'Parve bike';

  @override
  String get vaultStatus => 'Rewş';

  @override
  String get vaultSubsTileSubtitle =>
      'Mesrefên mehane/salane û maweyên betalkirinê';

  @override
  String get vaultTitle => 'Qase & Maweyên Dawî';

  @override
  String get vaultTitleRequired => 'Ji kerema xwe sernavekî binivîse';

  @override
  String get vaultUnitLabel => 'Yekîne';

  @override
  String get csvAddColumn => 'Stûnekê zêde bike';

  @override
  String get csvAddRow => 'Rêzekê zêde bike';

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

    return 'Xane $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Stûnê jê bibe';

  @override
  String get csvDeleteRow => 'Rêzê jê bibe';

  @override
  String get csvEditorTitle => 'Edîtorê tabloyê';

  @override
  String get csvExportCsv => 'Wek CSV hinarde bike';

  @override
  String get csvExportPdf => 'Wek PDF hinarde bike';

  @override
  String get csvFilterHint => 'Parzûn (rêzan parzûn bike)';

  @override
  String get csvFormulaHint =>
      'Têbînî: Naveroka ku bi =, +, - an @ dest pê dike, di hinardekirinê de wek nivîs tê bêbandorkirin.';

  @override
  String get csvFormulaWarning =>
      'Hin xane bi =, +, - an @ dest pê dikin. Di tomarkirin û hinardekirinê de, ew wek nivîs tên bêbandorkirin da ku bernameyên tabloyan wan wek formul nexebitînin.';

  @override
  String get csvFormulaWarningTitle => 'Parastina formulê çalak e';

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

    return 'Veqetîner: $delimiter · Kodkirin: $encoding · $rowsString rêz · $colsString stûn';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pêşdîtin bi $countString rêzên pêşîn ve sînorkirî ye.';
  }

  @override
  String get csvSortAsc => 'Bi zêdebûnê rêz bike';

  @override
  String get csvSortDesc => 'Bi kêmbûnê rêz bike';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tablo $cellsString xane dihewîne — edîtor herî zêde $maxString xane piştgirî dike.';
  }

  @override
  String get docEditRaw => 'Nivîsa xav biguherîne';

  @override
  String get docFind => 'Lêgerîn';

  @override
  String get docFindHint => 'Nivîsa lêgerînê';

  @override
  String get docFindNext => 'Pêş';

  @override
  String get docFindPrevious => 'Paş';

  @override
  String get docNoMatches => 'Tu lihevhatin tune';

  @override
  String get docReplace => 'Biguhere';

  @override
  String get docReplaceAll => 'Hemûyan biguhere';

  @override
  String get docReplaceHint => 'Veguherîn';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString guherîn hatin kirin.';
  }

  @override
  String get docxStructExportDocx => 'Wek DOCX hinarde bike';

  @override
  String get docxStructExportPdf => 'Wek PDF hinarde bike';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Sernav $levelString';
  }

  @override
  String get docxStructHint =>
      'Ji bo guherandina nivîsa blokekê lê bide. Format û wêne tên parastin.';

  @override
  String get docxStructListItem => 'Tişta lîsteyê';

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

    return 'Tablo ($rowsString rêz, $colsString stûn)';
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

    return 'Xane $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Edîtorê strûkturê';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Belge $paragraphsString paragraf dihewîne — edîtorê strûkturê herî zêde $maxString paragraf piştgirî dike.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Pelê CSV nîşaneke gotinê ya negirtî dihewîne.';

  @override
  String get errTextOddUtf16Length =>
      'Pelê nivîsê xerabûyî ye (hejmara baytan a tak ji bo UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Tiştek di arşîvê de pir mezin e.';

  @override
  String get errZipInvalid => 'Arşîv ZIPeke derbasdar nîne.';

  @override
  String get errZipSuspiciousRatio =>
      'Arşîv rêjeyeke zextkirinê ya bi guman heye û hat redkirin.';

  @override
  String get errZipTooLarge => 'Arşîv bi giştî pir mezin e.';

  @override
  String get errZipTooManyEntries => 'Arşîv pir tiştan dihewîne.';

  @override
  String get errZipUnsafeName =>
      'Arşîv navekî pelê yê ne ewle dihewîne û hat redkirin.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodkirin: $encoding · Dawiya rêzê: $lineEnding · Guherto $versionString';
  }

  @override
  String get extDocImportedLabel => 'Hawirdekirî';

  @override
  String get extDocLegacyFormat =>
      'Ev formata kevn (.doc/.odt) tenê dikare bê tomarkirin û parvekirin. Ji bo guherandina wê, pêşî wê biguherîne formata modern (mînak DOCX).';

  @override
  String get extDocLegacyTitle => 'Formata kevn — tenê dîtin';

  @override
  String get extDocOpenEditor => 'Di edîtorê de veke (kodkirin tê parastin)';

  @override
  String get extDocProvenanceTitle => 'Çavkanî';

  @override
  String get extDocReadFailed => 'Pel nehat xwendin.';

  @override
  String get extDocRedo => 'Dubare bike';

  @override
  String get extDocSaveBackFailed =>
      'Tomarkirina vegerê ya di eslî de serneket — kopiya qaseyê hat tomarkirin.';

  @override
  String get extDocSaveBackNoGrant =>
      'Destûra nivîsandinê ji bo eslî tune — kopiya qaseyê hat tomarkirin.';

  @override
  String get extDocSaveToOriginal => 'Di eslî de tomar bike';

  @override
  String get extDocSavedToOriginal => 'Di eslî û di qaseyê de hat tomarkirin.';

  @override
  String get extDocTooLarge => 'Pel ji bo vekirinê pir mezin e.';

  @override
  String get extDocTooLargeForEditor => 'Pel ji bo edîtorê pir mezin e.';

  @override
  String get extDocUndo => 'Paşve bigire';

  @override
  String get extDocUnsupported =>
      'Ev format tenê dikare bê tomarkirin û parvekirin.';

  @override
  String get extDocVersionLabel => 'Guherto';
}
