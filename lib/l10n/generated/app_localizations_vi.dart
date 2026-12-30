// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get add => 'Thêm';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Tại $countString lần bàn giao không có băm thành phần (dữ liệu cũ) — ở đó chỉ áp dụng kết quả tổng thể của chuỗi.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Thành phần sai lệch: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Bàn giao $label ($id): chuỗi KHÔNG khớp.';
  }

  @override
  String get auditChainNone =>
      'Không có lần bàn giao đã ký nào — không có gì để kiểm tra.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Đã xác minh tất cả $totalString lần bàn giao đã ký (băm chuỗi và, nếu có, băm thành phần đều khớp).';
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

    return 'Đã xác minh $okString / $totalString lần bàn giao đã ký, $failuresString có sai lệch/lỗi. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Có $countString lần bàn giao đã ký, nhưng việc xác minh không khả dụng trong ngữ cảnh này.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Bàn giao $id: xác minh không thành công ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Không thể thực hiện kiểm tra tính toàn vẹn ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Thêm $countString vi phạm khóa ngoại (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check không cho kết quả.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: “ok” (nguyên văn). PRAGMA foreign_key_check: không có vi phạm. Phiên bản lược đồ $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Vui lòng khôi phục bản sao lưu từ một tệp nguyên vẹn.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check báo: $violations';
  }

  @override
  String get auditFilesClean => 'Không có tệp mồ côi và không có tệp bị thiếu.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mục cơ sở dữ liệu không có tệp (bị thiếu): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString tệp mồ côi không có mục cơ sở dữ liệu. ';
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

    return '$onDiskString tệp trong thư mục phương tiện, $referencedString đường dẫn được tham chiếu, $thumbnailsString hình thu nhỏ (phái sinh, không có tham chiếu riêng). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dòng chỉ mục tham chiếu đến các bản ghi không còn tồn tại (có thể có kết quả tìm kiếm lỗi thời).';
  }

  @override
  String get auditFtsIntegrityError => 'Lệnh FTS5 “integrity-check” báo lỗi.';

  @override
  String get auditFtsIntegrityOk =>
      'Lệnh FTS5 “integrity-check” chạy thành công (cấu trúc chỉ mục nội bộ ổn).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Lệnh FTS5 “integrity-check” không được phiên bản SQLite đi kèm hỗ trợ — thay vào đó đã kiểm tra đối chiếu tham chiếu bên dưới.';

  @override
  String get auditFtsMissing =>
      'Bảng FTS5 “search_index” không tồn tại — tìm kiếm toàn văn quay lại tìm kiếm LIKE chậm hơn.';

  @override
  String get auditFtsNoDangling =>
      'Không có dòng chỉ mục nào tham chiếu đến bản ghi đã xóa.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dòng chỉ mục: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Tất cả $totalString tệp có băm đã lưu đều đã được kiểm tra (không cần rút gọn lấy mẫu).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString tệp KHÔNG khớp với băm đã lưu hoặc bị thiếu: $list';
  }

  @override
  String get auditHashesNone =>
      'Không có tệp nào có SHA-256 đã lưu — không có gì để kiểm tra.';

  @override
  String get auditHashesOkSuffix => 'Tất cả các băm đã kiểm tra đều khớp.';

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

    return 'Mẫu $checkedString tệp (trong số $totalString tệp có băm đã lưu; giới hạn ở $limitString vì lý do hiệu năng, lựa chọn theo thứ tự đường dẫn — $restString tệp còn lại không thuộc mẫu).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '“Buộc chế độ ngoại tuyến” đang BẬT: việc kiểm tra cập nhật bị chặn hoàn toàn, không có truy cập internet nào diễn ra.';

  @override
  String get auditOfflineNotForced =>
      '“Buộc chế độ ngoại tuyến” đang TẮT: việc sử dụng mạng duy nhất của ứng dụng vẫn là kiểm tra cập nhật tùy chọn; mọi chức năng đều hoạt động ngoại tuyến.';

  @override
  String get auditPermBootPurpose =>
      'Lên lịch lại lời nhắc sau khi khởi động lại thiết bị.';

  @override
  String get auditPermCameraPurpose => 'Quét QR và chụp ảnh trong ứng dụng.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString quyền được khai báo trong manifest. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Chỉ dùng để kiểm tra cập nhật (tệp phiên bản nhỏ).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Không thể kiểm tra riêng lẻ khi chạy (không có cơ chế sẵn có) — chỉ được khai báo.';

  @override
  String get auditPermNotificationsPurpose =>
      'Nhắc nhở cục bộ về các thời hạn.';

  @override
  String get auditPermRuntimeDenied => 'Trạng thái khi chạy: KHÔNG được cấp.';

  @override
  String get auditPermRuntimeGranted => 'Trạng thái khi chạy: đã cấp.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Trạng thái khi chạy không thể truy vấn tại đây.';

  @override
  String get auditPermRuntimeUnknown =>
      'Không thể xác định trạng thái khi chạy.';

  @override
  String get auditPermVibratePurpose => 'Rung khi có thông báo.';

  @override
  String get auditReasonHashDiffers => 'Băm khác nhau';

  @override
  String get auditReasonMissing => 'Thiếu tệp';

  @override
  String get auditReasonUnreadable => 'không đọc được';

  @override
  String get auditSourceDefectPhoto => 'Ảnh khiếm khuyết';

  @override
  String get auditSourceMeterPhoto => 'Ảnh công tơ';

  @override
  String get auditSourceMoveCasePhoto => 'Ảnh trả hàng/hư hỏng';

  @override
  String get auditSourceSignature => 'Chữ ký đã lưu (SVG)';

  @override
  String get auditSourceVaultDocument => 'Tài liệu trong két sắt';

  @override
  String get auditTitleDbIntegrity => 'Tính toàn vẹn cơ sở dữ liệu';

  @override
  String get auditTitleFileHashes => 'Băm tệp (SHA-256)';

  @override
  String get auditTitleFiles => 'Đối chiếu tệp';

  @override
  String get auditTitleFts => 'Chỉ mục tìm kiếm (FTS5)';

  @override
  String get auditTitleHashChain => 'Chuỗi băm của các lần bàn giao đã ký';

  @override
  String get auditTitleOfflineMode => 'Chế độ ngoại tuyến';

  @override
  String get auditTitlePermissions => 'Quyền';

  @override
  String get auditTitleUpdateCheck => 'Lần kiểm tra cập nhật gần nhất';

  @override
  String get auditUpdateNotStored =>
      'Chưa lưu: ứng dụng hiện không lưu trữ lâu dài thời gian và kết quả kiểm tra cập nhật — kết quả chỉ hiển thị trong phiên hiện tại trong Cài đặt (“Kiểm tra cập nhật”). Do đó một thời điểm cũ hơn thực sự không thể hiển thị.';

  @override
  String get backup => 'Sao lưu';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bản ghi',
      one: '1 bản ghi',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Vui lòng xác nhận bên dưới: mất mật khẩu = mất bản sao lưu.';

  @override
  String get backupContinue => 'Tiếp tục';

  @override
  String get backupContinueWithout => 'Tiếp tục mà không cần';

  @override
  String get backupCreateFull => 'Tạo bản sao lưu đầy đủ đã mã hóa';

  @override
  String get backupCreatePartial => 'Tạo bản sao lưu một phần đã mã hóa';

  @override
  String get backupEnterPasswordFirst =>
      'Vui lòng nhập mật khẩu sao lưu trước.';

  @override
  String get backupExportCancelled =>
      'Bản sao lưu nằm trong thư mục ứng dụng (đã hủy xuất).';

  @override
  String get backupFailed => 'Sao lưu không thành công';

  @override
  String get backupFreeSpaceNote =>
      'Trước khi tạo, vui lòng kiểm tra nơi đích có đủ dung lượng trống — dung lượng trống không thể truy vấn đáng tin cậy từ trong ứng dụng.';

  @override
  String get backupFromNewerVersion =>
      'Bản sao lưu này đến từ phiên bản ứng dụng mới hơn. Vui lòng cập nhật ứng dụng trước — chưa có gì thay đổi.';

  @override
  String get backupFullSelectionNote =>
      'Đã chọn tất cả các khu vực: một bản sao lưu đầy đủ sẽ được tạo.';

  @override
  String get backupLoadingOverview => 'Đang đọc dữ liệu hiện có …';

  @override
  String get backupLossCheckbox =>
      'Tôi hiểu: nếu tôi mất mật khẩu, bản sao lưu sẽ mất vĩnh viễn.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor không lưu trữ gì trên máy chủ. Bản sao lưu đã mã hóa là biện pháp bảo vệ duy nhất. Không có mật khẩu, không ai có thể mở bản sao lưu — kể cả bộ phận hỗ trợ. Mất mật khẩu = mất bản sao lưu.';

  @override
  String get backupNoCloudTitle => 'Không có sao lưu đám mây';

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

    return '$area: $recordsString bản ghi, $mediaString tệp phương tiện ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Cơ sở dữ liệu: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Dung lượng ước tính cần cho lựa chọn: $size (ước tính)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Dung lượng ước tính cần cho lựa chọn: $size (ước tính, giới hạn trên — bản sao lưu một phần thường nhỏ hơn)';
  }

  @override
  String get backupOverviewLoadFailed => 'Không thể tải tổng quan';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Phiên bản ứng dụng $appVersion · Lược đồ cơ sở dữ liệu $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Các khu vực $areas đã được khôi phục từ bản sao lưu. Tất cả các khu vực khác không thay đổi. Không cần khởi động lại ứng dụng.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Đã hoàn tất khôi phục một phần';

  @override
  String get backupPartialSelectionNote =>
      'Sao lưu một phần: chỉ các khu vực đã chọn mới vào bản sao lưu; khi khôi phục, tất cả các khu vực khác vẫn không thay đổi.';

  @override
  String get backupPasswordLabel => 'Mật khẩu sao lưu (tối thiểu 10 ký tự)';

  @override
  String get backupPasswordRepeatLabel => 'Nhập lại mật khẩu';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Độ mạnh mật khẩu: $strengthString / 4';
  }

  @override
  String get backupPasswordsMismatch => 'Các mật khẩu không khớp.';

  @override
  String get backupPickFile => 'Chọn tệp sao lưu và xem bản xem trước';

  @override
  String get backupRestoreAborted => 'Đã hủy khôi phục — chưa có gì thay đổi.';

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

    return 'Lần chuyển nhà: $movesString, Tài liệu: $documentsString, Tệp phương tiện: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Dữ liệu hiện tại của bạn không bị thay thế.';

  @override
  String get backupRestoreDoneMessage =>
      'Vui lòng đóng hoàn toàn ứng dụng ngay bây giờ và khởi động lại để cơ sở dữ liệu đã khôi phục được mở.';

  @override
  String get backupRestoreDoneTitle => 'Đã hoàn tất khôi phục';

  @override
  String get backupRestoreFullNote =>
      'Dữ liệu hiện tại sẽ được lưu trước trong thư mục ứng dụng rồi được thay thế bằng bản sao lưu. ';

  @override
  String get backupRestoreFullTitle => 'Khôi phục bản sao lưu?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Đã tạo vào $createdAt\nPhiên bản ứng dụng $appVersion, Lược đồ $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Lưu ý: tiếp tục mà không có bản sao an toàn.';

  @override
  String get backupRestoreOperation => 'Khôi phục';

  @override
  String get backupRestorePartialNote =>
      'Chỉ các khu vực có trong bản sao lưu mới bị thay thế; tất cả dữ liệu khác vẫn không thay đổi. ';

  @override
  String get backupRestorePartialTitle => 'Khôi phục bản sao lưu một phần?';

  @override
  String get backupRestorePasswordLabel => 'Mật khẩu của bản sao lưu';

  @override
  String get backupRestoreSafetyOffer =>
      'Trước đó, một bản sao lưu an toàn cho dữ liệu hiện tại của bạn sẽ được đề xuất.';

  @override
  String get backupRestoreScopeFull => 'Sao lưu đầy đủ';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Phạm vi: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Sao lưu một phần ($areas)';
  }

  @override
  String get backupRestoreSection => 'Khôi phục bản sao lưu';

  @override
  String get backupSafetyCreated =>
      'Một bản sao lưu an toàn cho dữ liệu hiện tại đã được tạo trong thư mục ứng dụng.';

  @override
  String get backupSafetyPasswordLabel => 'Mật khẩu cho bản sao lưu an toàn';

  @override
  String get backupSafetyText =>
      'Trước khi khôi phục, dữ liệu hiện tại có thể được lưu thành bản sao lưu đầy đủ riêng (tên tệp chứa “sicherheit”). Nhờ đó việc khôi phục có thể được hoàn tác.';

  @override
  String get backupSafetyTitle => 'Tạo bản sao lưu an toàn?';

  @override
  String get backupSaveAndContinue => 'Lưu & tiếp tục';

  @override
  String get backupSaved =>
      'Đã lưu bản sao lưu. Hãy giữ tệp và mật khẩu riêng biệt và ở nơi an toàn.';

  @override
  String get backupSelectAreaRequired => 'Vui lòng chọn ít nhất một khu vực.';

  @override
  String get backupShared => 'Đã chia sẻ bản sao lưu.';

  @override
  String get backupSignatureNote =>
      'Lưu ý về chữ ký: bản thân ứng dụng không thể nhận biết đáng tin cậy liệu bản cài đặt này là phiên bản thử nghiệm hay phiên bản được ký chính thức. Nếu bản cài đặt này vẫn là phiên bản thử nghiệm, phiên bản được ký chính thức sau này không thể cài đặt đơn giản chồng lên nó — trong trường hợp đó, trước tiên hãy tạo bản sao lưu, gỡ cài đặt phiên bản cũ và khôi phục bản sao lưu trong phiên bản mới.';

  @override
  String get backupStep1Overview => 'Bước 1: Tổng quan';

  @override
  String get backupStep2Areas => 'Bước 2: Chọn khu vực';

  @override
  String get backupStep3Password => 'Bước 3: Mật khẩu';

  @override
  String get backupStep4Create => 'Bước 4: Tạo & xuất';

  @override
  String get backupTitle => 'Sao lưu & Khôi phục';

  @override
  String get backupUnderstood => 'Đã hiểu';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Mật khẩu sai hoặc tệp bị hỏng — chưa có gì thay đổi.';

  @override
  String get boxAddItem => 'Thêm vật dụng';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vật dụng',
      one: '1 vật dụng',
    );
    return 'Thùng đồ sẽ bị xóa vĩnh viễn cùng với $_temp0. Số thùng sẽ không được sử dụng lại.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Xóa thùng $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Xóa thùng';

  @override
  String get boxHistoryEmpty => 'Chưa ghi lại thay đổi trạng thái nào.';

  @override
  String get boxHistoryError => 'Không thể tải lịch sử.';

  @override
  String get boxHistoryLoading => 'Đang tải lịch sử …';

  @override
  String boxItemDeleteMessage(String name) {
    return '“$name” sẽ bị gỡ khỏi thùng.';
  }

  @override
  String get boxItemDeleteTitle => 'Xóa vật dụng?';

  @override
  String get boxItemDeleteTooltip => 'Xóa vật dụng';

  @override
  String boxItemDisassembly(String note) {
    return '\nTháo rời: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Tháo rời (tùy chọn)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nChiều rộng cửa: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Chiều rộng cửa (cm, tùy chọn)';

  @override
  String get boxItemEditTitle => 'Chỉnh sửa vật dụng';

  @override
  String get boxItemEditTooltip => 'Chỉnh sửa vật dụng';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Giá trị ước tính: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Lịch sử trạng thái';

  @override
  String get boxItemNameLabel => 'Tên *';

  @override
  String get boxItemNotesLabel => 'Ghi chú';

  @override
  String get boxItemQuantityLabel => 'Số lượng';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Số lượng: $quantityString · Trạng thái: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nCầu thang/Lối vào: $note';
  }

  @override
  String get boxItemStairsLabel => 'Cầu thang / Lối vào (tùy chọn)';

  @override
  String get boxItemStatusDamaged => 'bị hư hỏng';

  @override
  String get boxItemStatusMissing => 'bị thiếu';

  @override
  String get boxItemStatusPacked => 'đã đóng gói';

  @override
  String get boxItemStatusUnpacked => 'đã mở gói';

  @override
  String get boxItemValueLabel => 'Giá trị ước tính (tùy chọn)';

  @override
  String get boxItemsEmpty => 'Chưa có vật dụng nào trong thùng này.';

  @override
  String get boxItemsTotalLabel => 'Tổng giá trị ước tính';

  @override
  String get boxLabelField => 'Nhãn';

  @override
  String get boxNotFound => 'Không tìm thấy thùng.';

  @override
  String get boxNotesField => 'Ghi chú';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Thùng $numberString';
  }

  @override
  String get boxOpenFirst => 'Mở đầu tiên';

  @override
  String get boxOpenFirstHint =>
      'Thùng này cần dùng đầu tiên tại nơi đến (huy hiệu trong danh sách thùng).';

  @override
  String get boxRoomField => 'Phòng đích';

  @override
  String get boxSaveButton => 'Lưu thùng';

  @override
  String get boxSavedMessage => 'Đã lưu thùng.';

  @override
  String get boxSectionItems => 'Vật dụng';

  @override
  String get boxSegPacking => 'Đóng gói';

  @override
  String get boxSegSealed => 'Đã đóng kín';

  @override
  String get boxSegTransit => 'Vận chuyển';

  @override
  String get boxSegUnpacked => 'Đã mở gói';

  @override
  String get boxStatusHistoryTitle => 'Lịch sử trạng thái của thùng';

  @override
  String get boxStatusPacking => 'đang đóng gói';

  @override
  String get boxStatusSealed => 'đã đóng kín';

  @override
  String get boxStatusTransit => 'đang vận chuyển';

  @override
  String get boxStatusUnpacked => 'đã mở gói';

  @override
  String boxTargetPrefix(String room) {
    return 'Đích: $room';
  }

  @override
  String get boxTitle => 'Thùng';

  @override
  String get boxesAddLabel => 'Thùng';

  @override
  String get boxesEmpty =>
      'Chưa có thùng nào. Hãy tạo thùng đầu tiên — số và mã QR sẽ được cấp tự động.';

  @override
  String get boxesNoOpenFirst =>
      'Không có thùng mở đầu tiên nào được đánh dấu. Việc đánh dấu được đặt trong thùng.';

  @override
  String get boxesOnlyOpenFirst => 'Chỉ thùng mở đầu tiên';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString / $totalString thùng';
  }

  @override
  String get boxesOpenFirstHint =>
      'Hiển thị các thùng được mở đầu tiên tại nơi đến';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Đã đóng gói $packedString / $totalString thùng';
  }

  @override
  String get boxesPackingProgressTitle => 'Tỷ lệ đóng gói theo phòng đích';

  @override
  String get boxesTitle => 'Thùng đồ';

  @override
  String get cancel => 'Hủy';

  @override
  String get cancelPkgCreateAction => 'Tạo';

  @override
  String get cancelPkgCreateTitle => 'Tạo gói chấm dứt';

  @override
  String get cancelPkgDeleteMessage =>
      'Gói cùng bằng chứng gửi của nó sẽ bị xóa. Hợp đồng và bản nháp chấm dứt vẫn được giữ nguyên.';

  @override
  String get cancelPkgDeleteTitle => 'Xóa gói chấm dứt?';

  @override
  String get cancelPkgDraftDeleted => 'Bản nháp đã bị xóa';

  @override
  String get cancelPkgEditTitle => 'Chỉnh sửa gói chấm dứt';

  @override
  String get cancelPkgEmpty => 'Chưa có gói chấm dứt nào cho hợp đồng này.';

  @override
  String get cancelPkgFab => 'Gói';

  @override
  String cancelPkgForTitle(String title) {
    return 'Cho: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Đến khu vực Mẫu';

  @override
  String get cancelPkgIntro =>
      'Ứng dụng không gửi bất cứ thứ gì. Gói chỉ ghi lại việc bạn tự gửi thông báo chấm dứt — bản nháp, phương thức gửi, ngày và số vận đơn tại một nơi.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Chấm dứt: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Gửi: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Số vận đơn: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Không thể tải các gói chấm dứt';

  @override
  String get cancelPkgNewTemplateAction =>
      'Tạo thông báo chấm dứt mới trong khu vực Mẫu';

  @override
  String get cancelPkgNoDraft =>
      'Chưa có bản nháp chấm dứt nào. Trước tiên hãy tạo một thông báo chấm dứt trong khu vực Mẫu — gói cũng có thể được tạo mà không cần bản nháp và liên kết sau.';

  @override
  String get cancelPkgNoSendNote =>
      'Ứng dụng không gửi thông báo chấm dứt — gói chỉ ghi lại việc bạn tự gửi.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (mẫu khác)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Ngày gửi';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' vào $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Email';

  @override
  String get cancelPkgSentViaLabel => 'Phương thức gửi';

  @override
  String get cancelPkgSentViaNone => 'Chưa gửi';

  @override
  String get cancelPkgSentViaPersonal => 'Bàn giao trực tiếp';

  @override
  String get cancelPkgSentViaPortal => 'Cổng trực tuyến';

  @override
  String get cancelPkgSentViaPost => 'Bưu điện';

  @override
  String get cancelPkgStatusAcknowledged => 'Đã xác nhận';

  @override
  String get cancelPkgStatusCancelled => 'Đã hủy';

  @override
  String get cancelPkgStatusDraft => 'Bản nháp';

  @override
  String get cancelPkgStatusSent => 'Đã gửi';

  @override
  String get cancelPkgTemplateLabel => 'Chấm dứt (bản nháp mẫu)';

  @override
  String get cancelPkgTitle => 'Gói chấm dứt';

  @override
  String get cancelPkgTrackingLabel => 'Số vận đơn (văn bản tự do, tùy chọn)';

  @override
  String get cancelPkgWithoutDraft => 'Không có bản nháp';

  @override
  String get checklistAddTask => 'Công việc';

  @override
  String get checklistCategoryAdmin => 'Cơ quan & Đăng ký';

  @override
  String get checklistCategoryContracts => 'Hợp đồng';

  @override
  String get checklistCategoryFinance => 'Tài chính';

  @override
  String get checklistCategoryHome => 'Nhà ở & Đóng gói';

  @override
  String get checklistCategoryOther => 'Khác';

  @override
  String get checklistCustomTaskTitle => 'Công việc riêng';

  @override
  String get checklistDisclaimer =>
      'Các thời hạn (ví dụ đăng ký thay đổi địa chỉ) là giá trị định hướng thông thường và khác nhau tùy địa phương — vui lòng kiểm tra tại địa phương. Không phải tư vấn pháp lý.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · đến hạn $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Không có công việc nào.';

  @override
  String get checklistFieldCategory => 'Danh mục';

  @override
  String get checklistFieldDescription => 'Mô tả';

  @override
  String get checklistFieldOffsetHelper => 'ví dụ -14 = 14 ngày trước, 7 = sau';

  @override
  String get checklistFieldOffsetLabel => 'Số ngày so với ngày chuyển nhà';

  @override
  String get checklistFieldTitle => 'Tiêu đề *';

  @override
  String get checklistNoMovingDay =>
      'Chưa đặt ngày chuyển nhà — các thời hạn được hiển thị không có ngày. Hãy nhập ngày chuyển nhà trong lần chuyển nhà.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Độ lệch $daysString ngày';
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

    return 'Tiến độ: $doneString / $totalString';
  }

  @override
  String get checklistTitle => 'Danh sách kiểm tra';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Lỗi';

  @override
  String get commonGenericError =>
      'Rất tiếc, thao tác không thành công. Vui lòng thử lại.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation không thành công.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation không thành công: $detail';
  }

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get commonShowFullText => 'Hiển thị toàn văn';

  @override
  String get commonShowLess => 'Hiển thị ít hơn';

  @override
  String commonSomethingWrong(String error) {
    return 'Đã xảy ra sự cố.\n$error';
  }

  @override
  String get composeAddPage => 'Thêm trang';

  @override
  String get composeCreateAndSave => 'Tạo PDF và lưu vào két sắt';

  @override
  String get composeCreateFailed => 'Tạo không thành công';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trang',
      one: '1 trang',
    );
    return 'Đã tạo PDF và lưu vào két sắt ($_temp0, SHA-256: $hash). Nó có thể mở qua danh sách tài liệu trong trình xem.';
  }

  @override
  String get composeDeleteElement => 'Xóa phần tử';

  @override
  String get composeDeletePage => 'Xóa trang';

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
      other: '$countString phần tử',
      one: '1 phần tử',
    );
    return 'Trang $pageString với $_temp0 sẽ bị gỡ khỏi bản soạn.';
  }

  @override
  String get composeDeletePageTitle => 'Xóa trang?';

  @override
  String get composeEditText => 'Chỉnh sửa văn bản';

  @override
  String get composeElementsHeading => 'Các phần tử trên trang (thứ tự vẽ):';

  @override
  String get composeEnterTitle => 'Vui lòng nhập tiêu đề.';

  @override
  String get composeExportExtra => 'Xuất thêm PDF đã tạo';

  @override
  String get composeExportExtraSaved => 'Đã lưu thêm PDF.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trang',
      one: '1 trang',
    );
    return 'lấp đầy khoảng $_temp0 của định dạng này ở cỡ chữ này';
  }

  @override
  String get composeFormatLabel => 'Định dạng:';

  @override
  String get composeFullTextExported => 'Văn bản đầy đủ luôn được xuất.';

  @override
  String get composeFullTextNote =>
      'Văn bản đầy đủ luôn được nhận và xuất — trường chỉ hiển thị một trích đoạn khi văn bản dài.';

  @override
  String get composeLandscape => 'Ngang';

  @override
  String get composeMoveUpDraw => 'Di chuyển lên (vẽ lên trên)';

  @override
  String get composeNewPdf => 'PDF mới';

  @override
  String get composeNoElements => 'Chưa có phần tử nào — hãy thêm ở trên.';

  @override
  String get composeOverflowWarning =>
      'Cảnh báo: khối văn bản tràn qua mép dưới của trang. Bản xuất vẽ nó như đã nhập — vui lòng kiểm tra vị trí hoặc kích thước.';

  @override
  String get composePageBack => 'Trang về sau';

  @override
  String get composePageForward => 'Trang về trước';

  @override
  String get composePortrait => 'Dọc';

  @override
  String get composeRedo => 'Làm lại';

  @override
  String get composeTextBlock => 'Khối văn bản';

  @override
  String get composeTextMultilineLabel => 'Văn bản (có thể nhiều dòng)';

  @override
  String composeTextPreview(String preview) {
    return 'Văn bản: $preview';
  }

  @override
  String get composeTitleInVault => 'Tiêu đề trong két sắt';

  @override
  String get composeToggleVisibility =>
      'Hiện/ẩn (các phần tử bị ẩn sẽ không được xuất)';

  @override
  String get composeUndo => 'Hoàn tác';

  @override
  String get composeWrapNote =>
      'Văn bản được ngắt dòng trong khối. Việc ngắt dòng của phông chữ PDF khi xuất là có tính ràng buộc — bản xem trước có thể khác một chút.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dòng đã ngắt',
      one: '1 dòng đã ngắt',
    );
    return 'khoảng $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Nhập chi phí';

  @override
  String get costsAddItem => 'Thêm hạng mục';

  @override
  String get costsAddLabel => 'Chi phí';

  @override
  String costsBudget(String amount) {
    return 'Ngân sách: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Đã vượt ngân sách $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Chênh lệch: B − A)';
  }

  @override
  String get costsCompareLoading => 'Đang tải so sánh …';

  @override
  String get costsCompareTitle => 'Đối chiếu các kịch bản';

  @override
  String get costsCreate => 'Tạo';

  @override
  String get costsCreateScenario => 'Tạo kịch bản';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Mục “$title” sẽ bị xóa.';
  }

  @override
  String get costsDeleteEntryTitle => 'Xóa mục?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Kịch bản “$name” sẽ bị xóa cùng tất cả các hạng mục.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Xóa kịch bản?';

  @override
  String get costsDeleteScenarioTooltip => 'Xóa kịch bản';

  @override
  String get costsEmpty =>
      'Chưa ghi chi phí nào. Hãy nhập chi phí chuyển nhà tại đây — kèm ảnh biên lai, nếu có.';

  @override
  String get costsFieldAmount => 'Số tiền (chi phí)';

  @override
  String get costsFieldAmountPlain => 'Số tiền';

  @override
  String get costsFieldDate => 'Ngày';

  @override
  String get costsFieldKind => 'Loại';

  @override
  String get costsFieldName => 'Tên *';

  @override
  String get costsFieldTitle => 'Tên gọi *';

  @override
  String costsIncome(String amount) {
    return 'Thu nhập: $amount';
  }

  @override
  String get costsInvalidAmount => 'Vui lòng nhập số tiền hợp lệ.';

  @override
  String get costsItemDeleteTooltip => 'Xóa hạng mục';

  @override
  String get costsItemsError => 'Không thể tải các hạng mục.';

  @override
  String get costsLoading => 'Đang tải …';

  @override
  String get costsNoBudget =>
      'Chưa đặt ngân sách — hãy nhập ngân sách trong lần chuyển nhà để xem thanh tiến độ.';

  @override
  String get costsNoReceipt => 'Không có ảnh biên lai';

  @override
  String get costsOnlyInA => 'chỉ có trong A';

  @override
  String get costsOnlyInB => 'chỉ có trong B';

  @override
  String get costsReceiptButton => 'Biên lai';

  @override
  String get costsReceiptPresent => 'Có ảnh biên lai';

  @override
  String get costsScenarioA => 'Kịch bản A';

  @override
  String get costsScenarioAlternative => 'Kịch bản thay thế';

  @override
  String get costsScenarioB => 'Kịch bản B';

  @override
  String get costsScenarioEstimate => 'Dự toán chi phí';

  @override
  String get costsScenarioInvoice => 'Hóa đơn';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kịch bản',
      one: '1 kịch bản',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'So sánh dự toán, hóa đơn và các phương án thay thế';

  @override
  String get costsScenariosTitle => 'Kịch bản chi phí';

  @override
  String get costsSumLabel => 'Tổng';

  @override
  String get costsTitle => 'Chi phí & Ngân sách';

  @override
  String costsTotalExpenses(String amount) {
    return 'Tổng chi phí: $amount';
  }

  @override
  String get costsTotalLabel => 'Tổng cộng';

  @override
  String get customRemindersBody =>
      'Thông báo cục bộ trước ngày chấm dứt hoặc ngày kết thúc hợp đồng. Trống = không có lời nhắc riêng.';

  @override
  String get customRemindersEmpty => 'Không có lời nhắc riêng.';

  @override
  String get customRemindersTitle => 'Lời nhắc riêng';

  @override
  String get dashboardActiveMove => 'Lần chuyển nhà đang hoạt động';

  @override
  String get dashboardBackupOld => 'Bản sao lưu gần nhất đã hơn 30 ngày';

  @override
  String get dashboardBackupWarning =>
      'Nếu không có sao lưu, dữ liệu của bạn sẽ mất khi mất thiết bị. Hãy tạo bản sao lưu .utvault đã mã hóa.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Chấm dứt: $title';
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

    return 'Danh sách kiểm tra: đã hoàn thành $doneString / $totalString';
  }

  @override
  String get dashboardLastHandover => 'Lần bàn giao gần nhất';

  @override
  String dashboardMovingDay(String date) {
    return 'Ngày chuyển nhà: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Các thời hạn tiếp theo';

  @override
  String get dashboardNoActiveMove => 'Không có lần chuyển nhà đang hoạt động';

  @override
  String get dashboardNoActiveMoveHint =>
      'Hãy tạo một lần chuyển nhà để dùng thùng đồ và danh sách kiểm tra.';

  @override
  String get dashboardNoBackupYet => 'Chưa tạo bản sao lưu nào';

  @override
  String get dashboardNoDeadlines => 'Không có thời hạn nào.';

  @override
  String get dashboardNoHandover => 'Chưa có lần bàn giao nào';

  @override
  String get dashboardSignedSuffix => ' · đã ký';

  @override
  String get dashboardTagline =>
      'Mọi thứ trên thiết bị này — không tài khoản, không mạng.';

  @override
  String get dashboardVaultCardText =>
      'Tài liệu, gói đăng ký kèm dự báo chi phí và thẻ khẩn cấp nằm trong tab Két sắt.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'đến hạn sau $daysString ngày';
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
      other: 'Thời hạn đã qua ($daysString ngày trước)',
      one: 'Thời hạn đã qua (1 ngày trước)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'đến hạn hôm nay';

  @override
  String get deadlineTomorrow => 'đến hạn ngày mai';

  @override
  String get defectsFirstRecorded => 'ghi lần đầu';

  @override
  String get defectsHeader => 'Khiếm khuyết theo thời gian';

  @override
  String get defectsNoPhotos => 'Không có ảnh';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lần ghi',
      one: '1 lần ghi',
    );
    return '$_temp0, lần đầu $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Ảnh $date · Băm $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Tình trạng phòng: $condition · Mức độ: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Tình trạng phòng theo thời gian';

  @override
  String get defectsSeverityMajor => 'nghiêm trọng';

  @override
  String get defectsSeverityMinor => 'nhẹ';

  @override
  String get defectsTimelineEmpty =>
      'Không có khiếm khuyết trong các lần bàn giao của căn hộ này.';

  @override
  String get defectsTimelineTitle => 'Dòng thời gian khiếm khuyết';

  @override
  String get delete => 'Xóa';

  @override
  String get depositAdd => 'Tiền đặt cọc';

  @override
  String get depositAmountLabel => 'Số tiền đặt cọc *';

  @override
  String get depositCreateTitle => 'Tạo tiền đặt cọc';

  @override
  String get depositDeadlineKindReturn => 'Hoàn trả tiền đặt cọc';

  @override
  String get depositDeadlineKindUtilities => 'Bản quyết toán chi phí bổ sung';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Các thời hạn nhập tại đây là do bạn cung cấp. Ứng dụng chỉ nhắc nhở về chúng — nó không kiểm tra tình trạng pháp lý và không đưa ra tư vấn pháp lý.';

  @override
  String get depositDeadlinesOwnTitle => 'Thời hạn là thông tin do bạn tự nhập';

  @override
  String depositDeleteMessage(String amount) {
    return 'Mục tiền đặt cọc $amount sẽ bị xóa cùng các liên kết tài liệu của nó. Các tài liệu đã liên kết tự chúng vẫn ở trong két sắt.';
  }

  @override
  String get depositDeleteTitle => 'Xóa tiền đặt cọc?';

  @override
  String get depositDeleted => 'Đã xóa tiền đặt cọc.';

  @override
  String get depositEditTitle => 'Chỉnh sửa tiền đặt cọc';

  @override
  String get depositEmpty =>
      'Chưa ghi tiền đặt cọc nào.\nHãy tạo số tiền, trạng thái thanh toán và các thời hạn của bạn — ứng dụng sẽ nhắc bạn về chúng.';

  @override
  String depositHandoverLine(String address) {
    return 'Bàn giao: $address';
  }

  @override
  String get depositHint =>
      'Lưu ý: các thời hạn là thông tin do bạn tự nhập. Ứng dụng chỉ nhắc nhở về chúng và không đưa ra tư vấn pháp lý.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Tài liệu đã liên kết: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Tài liệu trong két sắt đã liên kết';

  @override
  String get depositMemoTitle => 'Mục ghi nhớ tiền đặt cọc';

  @override
  String get depositNextDeadline => 'Thời hạn tiếp theo';

  @override
  String get depositNoVaultDocs =>
      'Không có tài liệu trong két sắt. Ví dụ hãy tạo biên lai tiền đặt cọc trong két sắt trước.';

  @override
  String get depositNotSet => 'chưa đặt';

  @override
  String get depositNotesLabel => 'Ghi chú';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'quá hạn $daysString ngày',
      one: 'quá hạn 1 ngày',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Số tiền đã trả (tùy chọn)';

  @override
  String depositPaymentLine(String status) {
    return 'Thanh toán: $status';
  }

  @override
  String get depositPaymentOpen => 'chưa thanh toán';

  @override
  String get depositPaymentPaid => 'đã trả đầy đủ';

  @override
  String get depositPaymentPartial => 'đã trả một phần';

  @override
  String get depositPaymentStatusLabel => 'Trạng thái thanh toán';

  @override
  String get depositRemoveDeadline => 'Xóa thời hạn';

  @override
  String get depositReturnDueLabel =>
      'Thời hạn hoàn trả (thông tin do bạn tự nhập)';

  @override
  String depositReturnDueLine(String date) {
    return 'Hoàn trả trước: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Hoàn trả: $status';
  }

  @override
  String get depositReturnOpen => 'chưa hoàn trả';

  @override
  String get depositReturnPartial => 'đã hoàn trả một phần';

  @override
  String get depositReturnReturned => 'đã hoàn trả đầy đủ';

  @override
  String get depositReturnStatusLabel => 'Trạng thái hoàn trả';

  @override
  String get depositReturnWithheld => 'bị giữ lại';

  @override
  String get depositReturnedAmountLabel => 'Số tiền đã hoàn trả (tùy chọn)';

  @override
  String get depositSaved => 'Đã lưu tiền đặt cọc.';

  @override
  String depositTileTitle(String amount) {
    return 'Tiền đặt cọc: $amount';
  }

  @override
  String get depositTitle => 'Két tiền đặt cọc';

  @override
  String get depositUtilitiesDueLabel =>
      'Thời hạn bản quyết toán chi phí bổ sung (thông tin do bạn tự nhập)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Bản quyết toán chi phí bổ sung trước: $date';
  }

  @override
  String get diffValueNo => 'Không';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dòng',
      one: '1 dòng',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'đã chọn';

  @override
  String get diffValueYes => 'Có';

  @override
  String get docAddTitle => 'Thêm tài liệu';

  @override
  String get docAddedLabel => 'Đã thêm';

  @override
  String get docCategory => 'Danh mục';

  @override
  String get docContractEndLabel => 'Ngày kết thúc hợp đồng / ngày hết hạn';

  @override
  String docDeleteMessage(String title) {
    return 'Tài liệu “$title” và tệp của nó sẽ bị xóa khỏi két sắt.';
  }

  @override
  String get docDeleteTitle => 'Xóa tài liệu?';

  @override
  String get docDocxSaved => 'Đã lưu tài liệu.';

  @override
  String get docDocxTextLevelText =>
      'Văn bản đã thay đổi sẽ nhận định dạng của đoạn đầu tiên (run). Bảng và hình ảnh vẫn giữ nguyên không thay đổi, nhưng không thể chỉnh sửa. Trước khi lưu, ứng dụng kiểm tra kết quả bằng cách đọc lại.';

  @override
  String get docDocxTextLevelTitle => 'Lớp văn bản của tài liệu Word';

  @override
  String get docDocxViewSubtitle =>
      'Các đoạn của tài liệu được hiển thị. Qua “Chỉnh sửa văn bản” (biểu tượng bút chì ở trên) có thể thay đổi văn bản các đoạn; bảng và hình ảnh vẫn giữ nguyên không thay đổi, nhưng không thể chỉnh sửa.';

  @override
  String get docDocxViewTitle => 'Chế độ xem văn bản của tài liệu Word';

  @override
  String get docEditImage => 'Chỉnh sửa hình ảnh';

  @override
  String get docEditInEditorTooltip => 'Chỉnh sửa trong trình soạn thảo';

  @override
  String get docEditMetadataTooltip => 'Chỉnh sửa siêu dữ liệu';

  @override
  String get docEditText => 'Chỉnh sửa văn bản';

  @override
  String get docEditWordText => 'Chỉnh sửa văn bản Word';

  @override
  String get docEmptyDocument => '(Tài liệu trống)';

  @override
  String get docEmptyParagraphHint =>
      'Đoạn trống — có thể chèn văn bản tại đây';

  @override
  String get docExportAsDocx => 'Xuất dưới dạng DOCX';

  @override
  String get docExportAsMarkdown => 'Xuất dưới dạng Markdown';

  @override
  String get docExportAsPdf => 'Xuất dưới dạng PDF';

  @override
  String get docExportCancelled => 'Đã hủy xuất.';

  @override
  String get docExportOperation => 'Xuất';

  @override
  String docExportSaved(String fileName) {
    return 'Đã lưu bản xuất: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Bản xuất sẽ được chia sẻ: $fileName';
  }

  @override
  String get docExportTooltip => 'Xuất';

  @override
  String get docFallbackTitle => 'Tài liệu';

  @override
  String get docFileLoadFailed => 'Không thể tải tệp';

  @override
  String get docFileReplaced => 'Đã thay thế tệp';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Đã thay thế tệp: $size';
  }

  @override
  String get docFileSaved => 'Đã lưu tệp.';

  @override
  String get docGuaranteeHint =>
      'Lưu ý: ngày bảo hành là thông tin do bạn tự nhập/ước tính. Ứng dụng không biết tình trạng pháp lý trong trường hợp cụ thể của bạn — đây không phải tư vấn pháp lý và không phải thời hạn đã được kiểm chứng.';

  @override
  String get docGuaranteeUntilLabel =>
      'Bảo hành kết thúc vào (thông tin do bạn tự nhập)';

  @override
  String get docImageCannotShow => 'Không thể hiển thị hình ảnh';

  @override
  String get docImageFallbackTitle => 'Hình ảnh';

  @override
  String get docImageMissing => 'Thiếu hình ảnh trong thư mục ứng dụng';

  @override
  String get docImageNotLoaded =>
      'Hình ảnh này không được tải (không có hình ảnh mạng trong ứng dụng).';

  @override
  String get docImportAnyFile => 'Nhập bất kỳ tệp nào (chỉ lưu/chia sẻ)';

  @override
  String get docImportFileLabel => 'Nhập tệp (PDF/hình ảnh/văn bản/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Tệp không phải là tệp văn bản UTF-8 hợp lệ và không thể chỉnh sửa.';

  @override
  String get docInvalidUtf8View =>
      'Tệp không phải là tệp văn bản UTF-8 hợp lệ và không thể hiển thị.';

  @override
  String get docLinkCreateAction => 'Liên kết';

  @override
  String get docLinkCreateTitle => 'Tạo liên kết';

  @override
  String get docLinkDeleteMessage =>
      'Liên kết sẽ bị gỡ bỏ. Các tài liệu tự chúng vẫn ở trong két sắt.';

  @override
  String get docLinkDeleteTitle => 'Xóa liên kết?';

  @override
  String get docLinkDeleteTooltip => 'Xóa liên kết';

  @override
  String get docLinkDeletedDocument => 'Tài liệu đã xóa';

  @override
  String get docLinkFab => 'Liên kết';

  @override
  String get docLinkKindLabel => 'Loại';

  @override
  String get docLinkLabelHint => 'ví dụ Phụ lục số 2';

  @override
  String get docLinkLabelOptional => 'Tên gọi (tùy chọn)';

  @override
  String get docLinkLoadFailed => 'Không thể tải các liên kết';

  @override
  String get docLinkNoSecondDocument =>
      'Chưa có tài liệu thứ hai trong két sắt để tài liệu này có thể liên kết tới.';

  @override
  String get docLinkRelationCancellation => 'Chấm dứt';

  @override
  String get docLinkRelationInvoice => 'Hóa đơn';

  @override
  String get docLinkRelationRelated => 'Tham chiếu khác';

  @override
  String get docLinkRelationSupplement => 'Phụ lục / Bổ sung';

  @override
  String get docLinkTargetLabel => 'Tham chiếu đến tài liệu';

  @override
  String get docLinksEmpty =>
      'Chưa có liên kết nào.\nHãy liên kết tài liệu này, ví dụ với phụ lục của nó, thông báo chấm dứt liên quan hoặc một hóa đơn.';

  @override
  String get docLinksIncoming => 'Được tham chiếu bởi';

  @override
  String get docLinksIntro =>
      'Cây phả hệ cho thấy những tài liệu nào thuộc về nhau — ví dụ hợp đồng, phụ lục, chấm dứt và hóa đơn.';

  @override
  String get docLinksNotOpened =>
      'Các liên kết không được mở — ứng dụng hoạt động hoàn toàn ngoại tuyến.';

  @override
  String get docLinksOutgoing => 'Tham chiếu đến';

  @override
  String get docLinksTitle => 'Cây phả hệ hợp đồng';

  @override
  String get docLinksTooltip => 'Cây phả hệ hợp đồng (liên kết)';

  @override
  String get docLoadFailed => 'Không thể tải tài liệu';

  @override
  String get docMimeTypeLabel => 'Loại tệp';

  @override
  String get docModifiedLabel => 'Sửa đổi lần cuối';

  @override
  String get docNextPage => 'Trang tiếp theo';

  @override
  String get docNoChanges => 'Không có thay đổi.';

  @override
  String get docNoPreviewSubtitle =>
      'Tệp được lưu trong két sắt (với băm và kích thước) và có thể chia sẻ hoặc mở trong ứng dụng khác qua menu chia sẻ.';

  @override
  String get docNoPreviewTitle => 'Không có bản xem trước cho loại tệp này';

  @override
  String get docNotFound => 'Không tìm thấy tài liệu.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Chấm dứt chậm nhất vào: $deadline (kết thúc hợp đồng: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Trước ngày kết thúc hợp đồng, theo đơn vị đã chọn.';

  @override
  String get docNoticePeriodLabel => 'Thời hạn báo trước chấm dứt';

  @override
  String get docOcrHelper =>
      'Dán văn bản từ tài liệu vào đây để tìm kiếm toàn văn có thể tìm thấy nó. Nhận dạng văn bản tự động (OCR) sẽ có trong phiên bản sau — nó cần một mô hình đi kèm, vì ứng dụng không dùng internet cho các chức năng như vậy.';

  @override
  String get docOcrLabel => 'Văn bản đã nhận dạng (tùy chọn)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Mở trong trình soạn thảo văn bản giàu';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Trang $pageString / $totalString';
  }

  @override
  String get docPageRenderFailed => 'Không thể kết xuất trang';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Đoạn $indexString';
  }

  @override
  String get docPrevPage => 'Trang trước';

  @override
  String get docPreview => 'Xem trước';

  @override
  String get docRawText => 'Văn bản thô';

  @override
  String get docReminderActivate => 'Kích hoạt lời nhắc';

  @override
  String get docReminderSubtitle =>
      'Thông báo cục bộ trước thời hạn (mặc định 14 và 3 ngày trước, có thể thay đổi trong Cài đặt). Cũng áp dụng với cùng thời gian báo trước cho ngày bảo hành và ngày bảo hành theo luật.';

  @override
  String get docRichReadError => 'Không thể đọc tài liệu văn bản giàu.';

  @override
  String get docShareOpenOtherApp => 'Chia sẻ / mở trong ứng dụng khác';

  @override
  String get docShow => 'Hiển thị';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Kích thước';

  @override
  String get docStatusActive => 'Đang hoạt động';

  @override
  String get docStatusArchived => 'Đã lưu trữ';

  @override
  String get docStatusCancelled => 'Đã chấm dứt';

  @override
  String get docStatusHelper =>
      'Tài liệu đã chấm dứt và đã lưu trữ không còn kích hoạt lời nhắc nữa.';

  @override
  String get docTableAddColumn => 'Cột';

  @override
  String get docTableAddRow => 'Hàng';

  @override
  String get docTableApply => 'Áp dụng';

  @override
  String get docTableCellHint => 'Ô';

  @override
  String get docTableEditTitle => 'Chỉnh sửa bảng';

  @override
  String get docTableFirstRowHeader => 'Hàng đầu tiên là hàng tiêu đề';

  @override
  String get docTableHeaderHint => 'Tiêu đề';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Gỡ cột $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Gỡ hàng $indexString';
  }

  @override
  String get docTextHint => 'Văn bản của tài liệu';

  @override
  String get docTitleLabel => 'Tiêu đề *';

  @override
  String get docTitlePlain => 'Tiêu đề';

  @override
  String get docUnknown => 'không xác định';

  @override
  String get docWarrantyUntilLabel => 'Bảo hành kết thúc vào';

  @override
  String get done => 'Hoàn tất';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ký tự',
      one: '1 ký tự',
    );
    return '$_temp0 · Văn bản đầy đủ luôn được nhận và xuất.';
  }

  @override
  String get editorConvertNote =>
      'Văn bản được nhận đầy đủ và lưu thành tài liệu văn bản giàu mới — bản gốc vẫn không thay đổi.';

  @override
  String get editorDiscard => 'Hủy bỏ';

  @override
  String get editorDiscardBody => 'Tài liệu đã thay đổi nhưng chưa được lưu.';

  @override
  String get editorDiscardTitle => 'Hủy bỏ thay đổi?';

  @override
  String get editorEditDocument => 'Chỉnh sửa tài liệu';

  @override
  String get editorEditTable => 'Chỉnh sửa bảng';

  @override
  String get editorExportDocx => 'Xuất dưới dạng DOCX';

  @override
  String get editorExportMarkdown => 'Xuất dưới dạng Markdown';

  @override
  String get editorExportOp => 'Xuất';

  @override
  String get editorExportPdf => 'Xuất dưới dạng PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Đã lưu bản xuất: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Bản xuất sẽ được chia sẻ: $fileName';
  }

  @override
  String get editorExportTooltip => 'Xuất';

  @override
  String get editorFontHuge => 'Rất lớn';

  @override
  String get editorFontLarge => 'Lớn';

  @override
  String get editorFontMonospace => 'Đơn cách';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Nhỏ';

  @override
  String get editorImageMissing => 'Thiếu hình ảnh trong thư mục ứng dụng';

  @override
  String get editorImageNotDisplayable => 'Không thể hiển thị hình ảnh';

  @override
  String get editorImageUnreadable => 'Không thể đọc hình ảnh';

  @override
  String get editorInsertImage => 'Chèn hình ảnh';

  @override
  String get editorInsertTable => 'Chèn bảng';

  @override
  String get editorKeepEditing => 'Tiếp tục chỉnh sửa';

  @override
  String get editorLinksOffline =>
      'Các liên kết không được mở — ứng dụng hoạt động hoàn toàn ngoại tuyến.';

  @override
  String get editorLoadFailed => 'Không thể tải tài liệu';

  @override
  String get editorNewDocument => 'Tài liệu mới';

  @override
  String get editorNotRichText =>
      'Tài liệu này không phải là tài liệu văn bản giàu hoặc đã bị xóa.';

  @override
  String get editorNotUtf8 =>
      'Tệp không phải là tệp văn bản UTF-8 hợp lệ và không thể chuyển đổi.';

  @override
  String get editorOpenInEditor => 'Mở trong trình soạn thảo';

  @override
  String get editorPlaceholder => 'Viết văn bản …';

  @override
  String get editorSaved => 'Đã lưu tài liệu.';

  @override
  String get editorSaving => 'Đang lưu …';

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

    return 'Bảng $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Không thể đọc bảng';

  @override
  String get editorTitleLabel => 'Tiêu đề';

  @override
  String get emergencyAllergiesLabel => 'Dị ứng / Không dung nạp';

  @override
  String get emergencyBloodTypeLabel => 'Nhóm máu';

  @override
  String get emergencyContact1Label => 'Liên hệ khẩn cấp 1 (tên, điện thoại)';

  @override
  String get emergencyContact2Label => 'Liên hệ khẩn cấp 2 (tên, điện thoại)';

  @override
  String get emergencyContactsOnlySubject =>
      'Thẻ khẩn cấp — Chỉ liên hệ khẩn cấp';

  @override
  String get emergencyContactsOnlyText =>
      'Tạo một thẻ rút gọn để chia sẻ, chỉ chứa tên và hai liên hệ khẩn cấp — không có nhóm máu, không có thuốc, không có dữ liệu bảo hiểm.';

  @override
  String get emergencyContactsOnlyTitle => 'Xuất: Chỉ liên hệ khẩn cấp';

  @override
  String get emergencyInsuranceLabel => 'Bảo hiểm y tế';

  @override
  String get emergencyMedicationsLabel => 'Thuốc';

  @override
  String get emergencyNameLabel => 'Tên';

  @override
  String get emergencyNotesLabel => 'Lưu ý thêm';

  @override
  String get emergencyPdfPreviewTab => 'Xem trước PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Số người được bảo hiểm';

  @override
  String get emergencySaved => 'Đã lưu thẻ khẩn cấp.';

  @override
  String get emergencySensitiveText =>
      'Thẻ khẩn cấp chứa dữ liệu sức khỏe. Nó ở trên thiết bị — chỉ chia sẻ PDF một cách có ý thức với những người đáng tin cậy.';

  @override
  String get emergencySensitiveTitle => 'Dữ liệu nhạy cảm';

  @override
  String get emergencyShareContactsOnly =>
      'Chia sẻ chỉ liên hệ khẩn cấp dưới dạng PDF';

  @override
  String get emergencySharePdfTooltip => 'Chia sẻ PDF';

  @override
  String get emergencyTitle => 'Thẻ khẩn cấp';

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

    return 'Bản sao lưu đến từ phiên bản ứng dụng mới hơn (lược đồ $backupVersionString, được hỗ trợ: $supportedVersionString). Vui lòng cập nhật ứng dụng trước.';
  }

  @override
  String get errCropEmpty => 'Vùng cắt trống.';

  @override
  String get errDocxInvalidZip => 'Tệp không phải là DOCX hợp lệ (ZIP bị lỗi).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Tệp không phải là DOCX hợp lệ (thiếu $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Đoạn $indexString không tồn tại ($totalString đoạn).';
  }

  @override
  String get errDocxUnreadable => 'Không thể đọc tài liệu DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Xác thực không thành công: số đoạn đã thay đổi.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Xác thực không thành công: đoạn $indexString không được ghi đúng.';
  }

  @override
  String get errElementOutsidePage => 'Một phần tử nằm ngoài trang.';

  @override
  String get errElementSizeInvalid => 'Một phần tử không có kích thước hợp lệ.';

  @override
  String get errFontSizePositive => 'Cỡ chữ phải lớn hơn 0.';

  @override
  String get errHandoverNotSigned => 'Lần bàn giao này chưa được ký.';

  @override
  String get errImageAspectInvalid => 'Tỷ lệ khung hình của ảnh không hợp lệ.';

  @override
  String get errImageUnreadable =>
      'Không thể đọc ảnh (định dạng không xác định hoặc bị lỗi).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kiểm tra tính toàn vẹn không thành công: $countString ảnh không khớp với băm đã lưu. Biên bản sẽ không được ký.';
  }

  @override
  String get errLinkCycle =>
      'Liên kết này sẽ tạo thành vòng tròn trong cây phả hệ hợp đồng và do đó bị từ chối.';

  @override
  String get errLinkDocumentsMissing =>
      'Cả hai tài liệu của liên kết phải có trong két sắt.';

  @override
  String get errLinkDuplicate => 'Liên kết này đã tồn tại.';

  @override
  String get errLinkSelfReference =>
      'Một tài liệu không thể tham chiếu đến chính nó.';

  @override
  String get errLinkUnknownRelation => 'Loại liên kết không xác định.';

  @override
  String get errMergeMinTwo => 'Cần ít nhất 2 PDF để gộp.';

  @override
  String get errNoPagesToMerge => 'Không có trang nào để gộp.';

  @override
  String get errNoRedactAreas => 'Chưa chỉ định khu vực che nào.';

  @override
  String get errPageSizeInvalid => 'Kích thước trang không hợp lệ.';

  @override
  String get errPasswordTooShort => 'Mật khẩu phải dài ít nhất 10 ký tự.';

  @override
  String get errSelectArea => 'Vui lòng chọn ít nhất một khu vực.';

  @override
  String get errSelectObjects => 'Vui lòng chọn ít nhất một đối tượng.';

  @override
  String get errSignatureNameRequired => 'Vui lòng nhập tên cho chữ ký.';

  @override
  String get errVaultAuth => 'Mật khẩu sai hoặc tệp bị hỏng.';

  @override
  String get errVaultChecksumMismatch =>
      'Tổng kiểm tra của nội dung sao lưu không khớp.';

  @override
  String get errVaultContentDamaged => 'Nội dung sao lưu bị hỏng.';

  @override
  String get errVaultFileTooShort =>
      'Tệp quá ngắn đối với bản sao lưu .utvault.';

  @override
  String get errVaultHeaderDamaged => 'Phần đầu của bản sao lưu bị hỏng.';

  @override
  String get errVaultInvalidFile => 'Không phải tệp .utvault hợp lệ.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Phiên bản định dạng không xác định $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Phương pháp KDF không xác định: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Nghề nghiệp & Ứng tuyển';

  @override
  String get galleryAreaHousing => 'Nhà ở & Bàn giao';

  @override
  String get galleryAreaLegal => 'Pháp lý & Giấy ủy quyền';

  @override
  String get galleryAreaMoney => 'Tiền bạc & Kinh doanh';

  @override
  String get galleryAreaMoving => 'Chuyển nhà';

  @override
  String get galleryAreaOther => 'Khác';

  @override
  String get galleryAreaPrivate => 'Cá nhân & Tiệc tùng';

  @override
  String get galleryAreaTerminations => 'Chấm dứt hợp đồng';

  @override
  String get galleryAreaWork => 'Công việc & Tổ chức';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '“$title” sẽ bị xóa. PDF đã lưu trong két sắt vẫn sẽ được giữ lại ở đó.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Xóa tài liệu?';

  @override
  String get galleryDeleteDocumentTooltip => 'Xóa tài liệu';

  @override
  String get galleryDeleteDraftTitle => 'Xóa bản nháp?';

  @override
  String get galleryDeleteDraftTooltip => 'Xóa bản nháp';

  @override
  String galleryDeletePackageMessage(String title) {
    return '“$title” sẽ bị gỡ bỏ. Các bản nháp đã lưu vẫn còn, nhưng không thể mở được nữa nếu không có gói này.';
  }

  @override
  String get galleryDeletePackageTitle => 'Xóa gói?';

  @override
  String get galleryDeletePackageTooltip => 'Xóa gói đã nhập';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thiết kế',
      one: '1 thiết kế',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Thiết kế: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Đã xóa tài liệu.';

  @override
  String get galleryHtmlTemplate => 'Mẫu HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF trong két sắt';

  @override
  String get galleryImportRejected => 'Đã từ chối nhập';

  @override
  String galleryImportSuccess(String title) {
    return 'Đã nhập và kiểm tra mẫu “$title”.';
  }

  @override
  String get galleryImportZip => 'Nhập gói mẫu riêng (ZIP)';

  @override
  String get galleryImportedPackage => 'Gói đã nhập';

  @override
  String get galleryInVaultSuffix => ' · đã lưu trong két sắt';

  @override
  String get galleryIntro =>
      'Trước tiên hãy chọn một thiết kế, sau đó điền biểu mẫu — văn bản có thể chỉnh sửa tự do sau đó. Mọi thứ đều ở chế độ ngoại tuyến trên thiết bị này. Các mục có huy hiệu HTML là mẫu của công cụ HTML cục bộ (biểu mẫu, chỉnh sửa trực tiếp và chế độ in đen trắng).';

  @override
  String get galleryLoadError => 'Lỗi khi tải';

  @override
  String get galleryLoadFailed => 'Không thể tải các mẫu';

  @override
  String get galleryMyDocuments => 'Tài liệu của tôi';

  @override
  String get galleryMyHtmlDrafts => 'Bản nháp HTML của tôi';

  @override
  String get galleryNoDocuments =>
      'Chưa có tài liệu nào. Hãy chọn một mẫu ở trên để tạo tài liệu đầu tiên.';

  @override
  String get galleryTitle => 'Mẫu & Thiết kế';

  @override
  String get handoverAddressLabel => 'Địa chỉ của căn hộ *';

  @override
  String get handoverAddressRequired => 'Vui lòng nhập địa chỉ';

  @override
  String get handoverClose => 'Đóng';

  @override
  String get handoverCompareBanner =>
      'Báo cáo so sánh các phòng và khiếm khuyết khi nhận nhà với lần trả nhà này và khấu trừ chi phí sửa chữa các khiếm khuyết mới vào tiền đặt cọc (sổ, khu vực Tiền đặt cọc).';

  @override
  String get handoverCompareFailed => 'So sánh không thành công';

  @override
  String get handoverCompareNoMoveIn =>
      'Không tìm thấy lần bàn giao nhận nhà cho lần bàn giao trả nhà này (cùng lần chuyển nhà hoặc cùng địa chỉ). Vui lòng ghi lần bàn giao nhận nhà trước.';

  @override
  String get handoverCompareSubtitle =>
      'So sánh nhận nhà với trả nhà, khấu trừ chi phí sửa chữa vào tiền đặt cọc (PDF)';

  @override
  String get handoverCompareTitle => 'So sánh + Tiền đặt cọc';

  @override
  String get handoverDateLabel => 'Ngày bàn giao';

  @override
  String handoverDeleteMessage(String address) {
    return 'Lần bàn giao “$address” sẽ bị xóa vĩnh viễn cùng tất cả các phòng, khiếm khuyết, ảnh, chỉ số công tơ và chìa khóa. Việc này không thể hoàn tác.';
  }

  @override
  String get handoverDeleteTitle => 'Xóa lần bàn giao?';

  @override
  String get handoverDepositSubtitle =>
      'Số tiền, trạng thái thanh toán/hoàn trả, thời hạn của riêng bạn và tài liệu đã liên kết';

  @override
  String get handoverDeviationsText =>
      'Các thành phần này không còn khớp với trạng thái tại thời điểm ký. Chạm vào một thành phần để nhảy đến vị trí đó:';

  @override
  String get handoverDeviationsTitle => 'Đã tìm thấy sai lệch';

  @override
  String get handoverEditTitle => 'Chỉnh sửa lần bàn giao';

  @override
  String handoverHashChanges(String hash) {
    return 'Băm: $hash\nThay đổi chỉ có thể thực hiện dưới dạng phiên bản mới.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Loại, số lượng, nhãn, đã bàn giao có/không';

  @override
  String get handoverLandlordLabel => 'Chủ nhà';

  @override
  String get handoverLandlordSubtitle =>
      'Xác nhận một phía cho việc đăng ký tại văn phòng công dân, được điền sẵn từ dữ liệu biên bản (PDF)';

  @override
  String get handoverLandlordTitle => 'Giấy xác nhận cư trú của chủ nhà';

  @override
  String get handoverLedgerSubtitle =>
      'Sổ cục bộ — không cần tài khoản, không cần IBAN';

  @override
  String get handoverLedgerTitle => 'Tiền đặt cọc & Tiền thuê nhà';

  @override
  String get handoverListEmpty =>
      'Chưa có lần bàn giao nào.\nHãy tạo lần bàn giao đầu tiên — các phòng, công tơ và chìa khóa được ghi từng bước.';

  @override
  String get handoverListTitle => 'Các lần bàn giao';

  @override
  String get handoverLockedText =>
      'Lần bàn giao này không thể thay đổi được nữa. Để sửa chữa, vui lòng tạo phiên bản mới.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Số đọc theo từng công tơ qua tất cả các lần bàn giao, kèm chênh lệch tiêu thụ và biểu đồ';

  @override
  String get handoverMetersSubtitle =>
      'Điện, gas, nước, sưởi — kèm kiểm tra tính hợp lý';

  @override
  String get handoverMoveIn => 'Nhận nhà';

  @override
  String get handoverMoveOut => 'Trả nhà';

  @override
  String get handoverNew => 'Bàn giao';

  @override
  String get handoverNewTitle => 'Lần bàn giao mới';

  @override
  String get handoverNewVersionSubtitle =>
      'Sao chép tất cả nội dung vào một lần bàn giao mới có thể chỉnh sửa; phiên bản cũ vẫn giữ nguyên không thay đổi.';

  @override
  String get handoverNewVersionTitle => 'Tạo phiên bản mới';

  @override
  String get handoverNoAddress => '(không có địa chỉ)';

  @override
  String get handoverNoHandoverYet => 'Chưa có lần bàn giao nào.';

  @override
  String get handoverNoPreset => 'Không có mẫu đặt sẵn — phòng tiêu chuẩn';

  @override
  String get handoverNotFound => 'Không tìm thấy lần bàn giao.';

  @override
  String get handoverNotesLabel => 'Ghi chú';

  @override
  String get handoverOpenHtmlTemplate =>
      'Mở dưới dạng mẫu HTML (với xuất đen trắng)';

  @override
  String get handoverOpenStatus => 'đang mở';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cảnh báo: $countString ảnh không khớp với băm đã lưu hoặc bị thiếu.',
      one: 'Cảnh báo: 1 ảnh không khớp với băm đã lưu hoặc bị thiếu.',
    );
    return '$_temp0 Biên bản không thể được coi là không thay đổi trong trạng thái này.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Lần bàn giao này đã ký và bị khóa. Mẫu tạo ra một tài liệu mới; bản gốc vẫn không thay đổi.';

  @override
  String get handoverPdfRecheck => 'Kiểm tra lại';

  @override
  String get handoverPdfSubtitle => 'Tạo, kiểm tra và chia sẻ (với chuỗi băm)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Biên bản bàn giao – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF biên bản';

  @override
  String get handoverPdfUnsignedBanner =>
      'Lần bàn giao này chưa được ký. PDF hiển thị “chưa ký” và không có chuỗi băm.';

  @override
  String get handoverPresetAdd => 'Mẫu đặt sẵn';

  @override
  String get handoverPresetChooseHandover => 'Chọn lần bàn giao';

  @override
  String get handoverPresetCreate => 'Tạo';

  @override
  String get handoverPresetCreateTitle => 'Tạo mẫu đặt sẵn';

  @override
  String handoverPresetCreated(String name) {
    return 'Đã tạo mẫu đặt sẵn “$name”.';
  }

  @override
  String get handoverPresetDefaultName => 'Mẫu đặt sẵn';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Mẫu đặt sẵn “$name” sẽ bị xóa. Các lần bàn giao đã tạo vẫn không thay đổi.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Xóa mẫu đặt sẵn?';

  @override
  String get handoverPresetEditTitle => 'Chỉnh sửa mẫu đặt sẵn';

  @override
  String get handoverPresetFromHandover => 'Tạo từ lần bàn giao';

  @override
  String get handoverPresetFromSubtitle =>
      'Nhận các phòng và công tơ từ một lần bàn giao';

  @override
  String get handoverPresetHelper =>
      'Điền sẵn các phòng và công tơ của lần bàn giao mới';

  @override
  String get handoverPresetLabel => 'Mẫu đặt sẵn căn hộ (tùy chọn)';

  @override
  String get handoverPresetManual => 'Tạo thủ công';

  @override
  String get handoverPresetManualSubtitle => 'Nhập tên và các phòng';

  @override
  String get handoverPresetMetersKept =>
      'Các công tơ của mẫu đặt sẵn được giữ nguyên. Cách dễ nhất để thay đổi công tơ là qua “Tạo từ lần bàn giao”.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString công tơ',
      one: '1 công tơ',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Mẫu đặt sẵn: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Tên của mẫu đặt sẵn';

  @override
  String get handoverPresetNameRequired => 'Vui lòng nhập tên.';

  @override
  String get handoverPresetNameStarLabel => 'Tên *';

  @override
  String get handoverPresetNameTitle => 'Đặt tên mẫu đặt sẵn';

  @override
  String get handoverPresetRoomsHint => 'Nhà bếp\nPhòng tắm\nHành lang';

  @override
  String get handoverPresetRoomsLabel => 'Các phòng (mỗi phòng một dòng)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString phòng',
      one: '1 phòng',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Chưa có mẫu đặt sẵn nào.\nHãy tạo một mẫu đặt sẵn hoặc tạo từ một lần bàn giao hiện có — các lần bàn giao mới sau đó sẽ được điền sẵn chỉ bằng một chạm.';

  @override
  String get handoverPresetsTitle => 'Mẫu đặt sẵn căn hộ';

  @override
  String get handoverRoomsSubtitle =>
      'Kiểm tra từng phòng, ghi khiếm khuyết kèm ảnh';

  @override
  String get handoverSaving => 'Đang lưu …';

  @override
  String get handoverSignedLocked => 'Đã ký và bị khóa';

  @override
  String get handoverSignedStatus => 'đã ký';

  @override
  String get handoverTenantLabel => 'Người thuê nhà';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Người thuê nhà: $tenant · Chủ nhà: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Lịch sử bằng chứng của tất cả khiếm khuyết trong căn hộ này qua nhận nhà và trả nhà';

  @override
  String get handoverTitle => 'Bàn giao';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Đã tìm thấy sai lệch: dữ liệu đã lưu không còn khớp với băm của biên bản. Đối với lần bàn giao này không có băm thành phần (dữ liệu cũ), vì vậy không thể xác định vị trí chính xác hơn.';

  @override
  String get handoverVerifyOperation => 'Kiểm tra';

  @override
  String get handoverVerifySubtitle =>
      'Tính lại và so sánh chuỗi băm và băm ảnh';

  @override
  String get handoverVerifySuccess => 'Kiểm tra thành công: chuỗi băm khớp.';

  @override
  String get handoverVerifyTitle => 'Kiểm tra biên bản';

  @override
  String get healthAuditFailedFallback => 'Không thể thực hiện kiểm tra.';

  @override
  String get healthDeleteAction => 'Xóa …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString tệp không có mục trong cơ sở dữ liệu sẽ bị xóa vĩnh viễn:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nViệc này không thể hoàn tác.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… và thêm $countString nữa';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Liệt kê các tệp trước và chỉ xóa sau khi bạn xác nhận rõ ràng trong hộp thoại.';

  @override
  String get healthDeleteOrphansTitle => 'Xóa các tệp mồ côi?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Xóa các tệp mồ côi ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Xóa vĩnh viễn';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $countString tệp mồ côi.',
      one: 'Đã xóa 1 tệp mồ côi.',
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

    return 'Đã xóa $deletedString, không thể xóa $failedString.';
  }

  @override
  String get healthNoResult => 'Không có kết quả kiểm tra.';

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

    return '$okString OK · $warningsString cảnh báo · $errorsString lỗi. Việc kiểm tra chỉ đọc và không thay đổi gì.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Kết quả tổng thể: $label';
  }

  @override
  String get healthRepairNote =>
      'Chỉ khi bạn thực hiện hành động rõ ràng — bản thân việc kiểm tra không sửa chữa hay xóa gì.';

  @override
  String get healthRepairSection => 'Hành động sửa chữa';

  @override
  String get healthRerunTooltip => 'Chạy lại kiểm tra';

  @override
  String get healthRescheduleAction => 'Lên lịch lại';

  @override
  String get healthRescheduleFailedFallback =>
      'Không thể lên lịch lại các lời nhắc. Vui lòng thử lại.';

  @override
  String get healthRescheduleSubtitle =>
      'Lên lịch lại tất cả lời nhắc từ dữ liệu hiện tại (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Các lời nhắc đã được lên lịch lại. Lưu ý: lỗi từ plugin thông báo được đồng bộ hóa lời nhắc ghi lại nội bộ và không chuyển tiếp dưới dạng ngoại lệ — do đó lỗi plugin thầm lặng không thể hiển thị riêng ở đây.';

  @override
  String get healthRescheduleTitle => 'Lên lịch lại lời nhắc';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Cảnh báo';

  @override
  String get healthTitle => 'Kiểm tra Sức khỏe & Bảo vệ';

  @override
  String get htmlAddRow => 'Thêm hàng';

  @override
  String get htmlBack => 'Quay lại';

  @override
  String get htmlBlockDivider => 'Đường phân cách';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Tiêu đề $levelString';
  }

  @override
  String get htmlBlockList => 'Danh sách';

  @override
  String get htmlBlockNotEditable =>
      'Loại khối này được quản lý trong biểu mẫu và tại đây chỉ có thể di chuyển hoặc xóa.';

  @override
  String get htmlBlockPageBreak => 'Ngắt trang';

  @override
  String get htmlBlockParagraph => 'Đoạn văn';

  @override
  String get htmlBlockSignature => 'Chữ ký';

  @override
  String get htmlBlockTable => 'Bảng';

  @override
  String get htmlBlocksStale =>
      'Biểu mẫu đã thay đổi. Các khối bên dưới vẫn là trạng thái cũ.';

  @override
  String get htmlBwDescription =>
      'Đen trắng nghiêm ngặt: chữ đen thuần, nền trắng (tiêu đề bảng màu xám nhạt), đường kẻ đen — để in sạch và điền bằng tay.';

  @override
  String get htmlBwMode => 'Đen trắng (in)';

  @override
  String get htmlChangeKindChanged => 'đã thay đổi';

  @override
  String get htmlChangeKindNew => 'mới';

  @override
  String get htmlChangeKindRemoved => 'đã gỡ bỏ';

  @override
  String get htmlClose => 'Đóng';

  @override
  String get htmlColorDescription =>
      'Xem trước màu như trong thiết kế của mẫu. Đối với bản in trên máy in đen trắng, chế độ đen trắng rất đáng dùng.';

  @override
  String get htmlColorMode => 'Màu';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Cột $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Vui lòng hoàn thiện thêm';

  @override
  String get htmlCreate => 'Tạo';

  @override
  String get htmlDateFormatHint => 'DD.MM.YYYY';

  @override
  String get htmlDeleteBlock => 'Xóa khối';

  @override
  String get htmlDeleteRow => 'Xóa hàng';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Khối văn bản $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Bản nháp này khác với mẫu trống:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Thay đổi so với mẫu';

  @override
  String get htmlDirectHint =>
      'Chạm vào một khối để thay đổi văn bản của nó. Tiêu đề có thể chuyển thành đoạn văn và ngược lại; các khối có thể di chuyển, xóa và chèn mới.';

  @override
  String get htmlDocumentTitleLabel => 'Tiêu đề của tài liệu';

  @override
  String get htmlDraftNotFound => 'Không tìm thấy bản nháp này.';

  @override
  String get htmlDraftSaved => 'Đã lưu bản nháp.';

  @override
  String get htmlEditListTitle => 'Chỉnh sửa danh sách';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Chỉnh sửa hàng $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Chỉnh sửa bảng';

  @override
  String get htmlEditTextTitle => 'Chỉnh sửa văn bản';

  @override
  String get htmlExportAnyway => 'Vẫn xuất';

  @override
  String get htmlInsertBlock => 'Chèn khối';

  @override
  String get htmlKindLabel => 'Loại';

  @override
  String get htmlLegalHint =>
      'Hỗ trợ soạn thảo của ứng dụng này — không phải tư vấn pháp lý. Các thời hạn và yêu cầu về hình thức tuân theo hợp đồng và pháp luật.';

  @override
  String get htmlListHint => 'Mỗi mục một dòng';

  @override
  String htmlLoadFailed(String error) {
    return 'Không thể tải mẫu.\n$error';
  }

  @override
  String get htmlMenuExport => 'Xuất PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Tạo hồ sơ ứng tuyển';

  @override
  String get htmlMenuPreview => 'Xem trước PDF';

  @override
  String get htmlMenuShare => 'Chia sẻ PDF';

  @override
  String get htmlMenuVault => 'Lưu PDF vào két sắt';

  @override
  String get htmlModeDesign => 'Thiết kế & Đen trắng';

  @override
  String get htmlModeDirect => 'Trực tiếp';

  @override
  String get htmlModeForm => 'Biểu mẫu';

  @override
  String get htmlMoveDown => 'Di chuyển xuống';

  @override
  String get htmlMoveUp => 'Di chuyển lên';

  @override
  String get htmlNewHeading => 'Tiêu đề mới';

  @override
  String get htmlNewParagraph => 'Đoạn văn mới';

  @override
  String get htmlNoRows => 'Chưa có hàng nào.';

  @override
  String get htmlNoSignatureHint =>
      'Không có chữ ký đã lưu — một đường kẻ sẽ được in. Bạn quản lý chữ ký trong két sắt.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Mẫu này đã thay đổi kể từ lần lưu bản nháp này gần nhất$versions. Bản nháp của bạn vẫn không thay đổi — các trường mới hoặc đã thay đổi của mẫu có thể không hiển thị ở đây. Lưu lại sẽ đặt lại thông báo này.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (bản nháp: phiên bản $draftVersion, mẫu: phiên bản $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Chọn ngày';

  @override
  String get htmlPortfolioBuildTitle => 'Tạo hồ sơ ứng tuyển';

  @override
  String get htmlPortfolioBuilding => 'Đang tạo …';

  @override
  String get htmlPortfolioCertificates => 'Chứng chỉ từ két sắt';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Thư ứng tuyển (bản nháp)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Trang bìa (bản nháp)';

  @override
  String get htmlPortfolioCreate => 'Tạo hồ sơ';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Hồ sơ nằm trong két sắt ($pagesString trang):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Đã tạo hồ sơ ứng tuyển';

  @override
  String get htmlPortfolioImage => 'Hình ảnh';

  @override
  String get htmlPortfolioIntro =>
      'Thứ tự: trang bìa, thư ứng tuyển, sơ yếu lý lịch này, sau đó là các chứng chỉ. Chứng chỉ được đưa vào dưới dạng trang PDF (văn bản được giữ nguyên) hoặc trang hình ảnh — các định dạng khác (ví dụ DOCX) không thể nhúng và không có để chọn.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Không thể tải lựa chọn.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Không có tài liệu PDF hoặc hình ảnh trong két sắt.';

  @override
  String get htmlPortfolioNone => '— không có —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString trang',
      one: '• $label — 1 trang',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nKhông được đưa vào:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Thiếu mẫu “$id”.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Hồ sơ ứng tuyển — $title';
  }

  @override
  String get htmlRegenerate => 'Tạo lại';

  @override
  String get htmlRow => 'Hàng';

  @override
  String get htmlSaveDraftTooltip => 'Lưu bản nháp';

  @override
  String get htmlSignatureHint => 'Chọn chữ ký đã lưu hoặc in một đường kẻ.';

  @override
  String get htmlSignatureLineOption => 'Đường kẻ (không có hình chữ ký)';

  @override
  String get htmlStayHere => 'Ở lại đây';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Tiêu đề: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Không tìm thấy mẫu.';

  @override
  String get htmlTemplateTitle => 'Mẫu';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Mẫu “$id” không còn khả dụng.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Lưu ý về mẫu: $warnings';
  }

  @override
  String get htmlTextLabel => 'Văn bản';

  @override
  String get htmlUnderstood => 'Đã hiểu';

  @override
  String get htmlVaultSavedText =>
      'PDF hiện nằm trong két sắt và có thể chỉnh sửa thêm ở đó bằng các công cụ PDF (gộp, ký, quản lý trang, che thông tin).';

  @override
  String get htmlVaultSavedTitle => 'Đã lưu vào két sắt';

  @override
  String get htmlViewInVault => 'Xem trong két sắt';

  @override
  String get imageApplyCrop => 'Áp dụng cắt';

  @override
  String get imageClearStrokes => 'Xóa các nét';

  @override
  String get imageCrop => 'Cắt';

  @override
  String get imageDoneSave => 'Hoàn tất — lưu';

  @override
  String get imageDragHint => 'Kéo vùng bằng ngón tay hoặc chuột.';

  @override
  String get imageDraw => 'Vẽ';

  @override
  String get imageDrawHint =>
      'Vẽ trên hình ảnh bằng ngón tay hoặc chuột (màu đỏ).';

  @override
  String get imageEditTitle => 'Chỉnh sửa hình ảnh';

  @override
  String get imageLoadFailed => 'Không thể tải hình ảnh';

  @override
  String get imageNoChanges => 'Không có thay đổi.';

  @override
  String get imageReplace => 'Thay thế';

  @override
  String get imageReplaced => 'Đã thay thế hình ảnh.';

  @override
  String get imageRotate => 'Xoay';

  @override
  String get imageSaveAsNew => 'Lưu thành tệp mới';

  @override
  String get imageSaveBody =>
      'Lưu thành tệp mới sẽ tạo một tài liệu mới trong két sắt và bản gốc vẫn không thay đổi. Thay thế sẽ ghi đè bản gốc không thể khôi phục.';

  @override
  String get imageSaveTitle => 'Lưu hình ảnh đã chỉnh sửa';

  @override
  String get imageSavedAsNew => 'Đã lưu thành tài liệu mới.';

  @override
  String get imageSaving => 'Đang lưu …';

  @override
  String get imageStrokeLabel => 'Nét:';

  @override
  String get imageStrokeMedium => 'Trung bình';

  @override
  String get imageStrokeThick => 'Dày';

  @override
  String get imageStrokeThin => 'Mỏng';

  @override
  String imageTitleEdited(String title) {
    return '$title (đã chỉnh sửa)';
  }

  @override
  String get inventoryCsvExported => 'Đã xuất CSV.';

  @override
  String get inventoryCsvTooltip => 'Xuất dưới dạng CSV';

  @override
  String get inventoryExportCancelled => 'Đã hủy xuất.';

  @override
  String get inventoryHtmlTooltip =>
      'Mở dưới dạng mẫu HTML (danh mục kiểm kê & danh sách kiểm tra, in đen trắng)';

  @override
  String inventoryIntro(String title) {
    return 'Danh mục kiểm kê của “$title” với các giá trị ước tính — cho bảo hiểm đồ gia dụng hoặc bảo hiểm chuyển nhà. Các giá trị là ước tính của bạn, không phải định giá.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vật dụng',
      one: '1 vật dụng',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'đang tải …';

  @override
  String get inventoryNoBoxes => 'Không có thùng nào.';

  @override
  String get inventoryOverview => 'Tổng quan';

  @override
  String get inventoryPdfPreview => 'Xem trước PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Danh mục kiểm kê & Danh sách kiểm tra – $title';
  }

  @override
  String get inventoryTitle => 'Danh mục kiểm kê bảo hiểm';

  @override
  String get keysAdd => 'Chìa khóa';

  @override
  String get keysAddTitle => 'Thêm chìa khóa';

  @override
  String get keysAllHandedOver =>
      'Tất cả chìa khóa đều được đánh dấu đã bàn giao — không thiếu chiếc nào để giao bổ sung.';

  @override
  String keysDeleteMessage(String type) {
    return 'Mục “$type” sẽ bị xóa.';
  }

  @override
  String get keysDeleteTitle => 'Xóa mục chìa khóa?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Giao bổ sung chìa khóa – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Ghi lại các chìa khóa còn thiếu (chưa bàn giao) dưới dạng giao bổ sung (mẫu HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Ghi lại giao bổ sung';

  @override
  String get keysEmpty => 'Chưa ghi chìa khóa nào.';

  @override
  String get keysHandedOver => 'đã bàn giao';

  @override
  String get keysHandedOverLabel => 'Đã bàn giao';

  @override
  String get keysLabelLabel => 'Nhãn';

  @override
  String get keysNoLabel => 'không có nhãn';

  @override
  String get keysNotHandedOver => 'chưa bàn giao';

  @override
  String get keysQuantityLabel => 'Số lượng';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Biên lai chìa khóa – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Biên lai được điền sẵn cho các chìa khóa đã bàn giao (mẫu HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Tạo biên lai chìa khóa';

  @override
  String get keysTitle => 'Danh mục chìa khóa';

  @override
  String get keysTypeLabel => 'Loại chìa khóa';

  @override
  String get labelsDecreaseStartTooltip => 'Giảm vị trí bắt đầu';

  @override
  String get labelsIncreaseStartTooltip => 'Tăng vị trí bắt đầu';

  @override
  String get labelsLayoutCompact => 'Gọn (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Bố cục:';

  @override
  String get labelsLayoutLarge => 'Lớn (2 × 4)';

  @override
  String get labelsLayoutList => 'Danh sách A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nhãn ở đầu tờ đầu tiên vẫn trống.',
      one: '1 nhãn ở đầu tờ đầu tiên vẫn trống.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Tờ còn thừa: in bắt đầu từ nhãn';

  @override
  String get labelsListLayoutNote =>
      'Trong bố cục danh sách không có vị trí nhãn cố định — vị trí bắt đầu không được áp dụng ở đó.';

  @override
  String get labelsNewSheetNote => 'Tờ mới: in bắt đầu từ nhãn đầu tiên.';

  @override
  String get labelsNoneUnprinted =>
      'Không có nhãn chưa in. Tắt công tắc để in lại tất cả nhãn.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString / $totalString thùng trên tờ';
  }

  @override
  String get labelsOnlyUnprinted => 'Chỉ các nhãn chưa in';

  @override
  String get labelsShareButton => 'Chia sẻ';

  @override
  String get labelsShareSubject => 'Nhãn QR';

  @override
  String get labelsSheetSaved => 'Đã lưu tờ nhãn.';

  @override
  String get labelsSheetShared => 'Đã chia sẻ tờ nhãn.';

  @override
  String get labelsTitle => 'Tờ nhãn QR';

  @override
  String get landlordAddressLabel => 'Địa chỉ của căn hộ *';

  @override
  String landlordDocTitle(String address) {
    return 'Giấy xác nhận cư trú của chủ nhà $address';
  }

  @override
  String get landlordFillAll =>
      'Vui lòng điền tất cả thông tin — bản xem trước sẽ xuất hiện tại đây.';

  @override
  String get landlordLandlordLabel => 'Chủ nhà / Bên cho thuê *';

  @override
  String get landlordMoveInDateLabel => 'Ngày nhận nhà';

  @override
  String get landlordSaveToVault => 'Lưu vào két sắt';

  @override
  String get landlordSavedToVault => 'Đã lưu PDF vào két sắt.';

  @override
  String get landlordSaving => 'Đang lưu …';

  @override
  String get landlordTenantLabel => 'Người chuyển vào (người thuê nhà) *';

  @override
  String get ledgerAdd => 'Mục';

  @override
  String get ledgerAmountLabel => 'Số tiền';

  @override
  String get ledgerBalance => 'Số dư';

  @override
  String get ledgerDateLabel => 'Ngày';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Mục “$title” sẽ bị xóa.';
  }

  @override
  String get ledgerDeleteTitle => 'Xóa mục?';

  @override
  String get ledgerDeposit => 'Tiền đặt cọc';

  @override
  String get ledgerEmpty =>
      'Không có mục nào. Hãy ghi lại tiền đặt cọc và các khoản thanh toán tiền thuê nhà tại đây — chúng xuất hiện trong biên bản bàn giao.';

  @override
  String get ledgerEntryTitle => 'Mục sổ';

  @override
  String get ledgerExpense => 'Chi phí';

  @override
  String get ledgerIncoming => 'Thu nhập';

  @override
  String get ledgerInvalidAmount => 'Vui lòng nhập số tiền hợp lệ.';

  @override
  String get ledgerLocalNote =>
      'Sổ tiền mặt thuần túy cục bộ cho tiền đặt cọc và tiền thuê nhà. Không có thanh toán nào diễn ra và không cần IBAN.';

  @override
  String get ledgerNoteLabel => 'Ghi chú';

  @override
  String get ledgerRent => 'Tiền thuê nhà';

  @override
  String get ledgerTitleLabel => 'Tên gọi *';

  @override
  String get legalBackupText =>
      'Các bản sao lưu được mã hóa bằng AES-256-GCM; khóa được suy ra từ mật khẩu của bạn bằng PBKDF2 (210.000 vòng lặp). Không có khôi phục mật khẩu: mất mật khẩu = mất bản sao lưu.';

  @override
  String get legalBackupTitle => 'Sao lưu và mật khẩu';

  @override
  String get legalDeadlinesText =>
      'Tất cả các thời hạn (ví dụ đăng ký thay đổi địa chỉ tại văn phòng công dân, thời hạn báo trước chấm dứt, yêu cầu chuyển tiếp thư) đều là giá trị định hướng không ràng buộc. Các thời hạn pháp lý có thể khác nhau tùy nơi, hợp đồng và trường hợp cụ thể — hãy kiểm tra tại địa phương và trong hợp đồng. Ứng dụng không cung cấp tư vấn pháp lý.';

  @override
  String get legalDeadlinesTitle =>
      'Thời hạn trong danh sách kiểm tra, tài liệu và gói đăng ký';

  @override
  String get legalDepositRentText =>
      'Sổ tiền đặt cọc và tiền thuê nhà là bản ghi thuần túy cá nhân, cục bộ. Không có thanh toán nào diễn ra qua ứng dụng, không cần IBAN và không tích hợp dịch vụ thanh toán nào.';

  @override
  String get legalDepositRentTitle => 'Tiền đặt cọc và tiền thuê nhà';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nDạng ngắn (trên mỗi PDF biên bản): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Biên bản bàn giao và chữ ký';

  @override
  String get legalHashChainText =>
      'Mỗi biên bản đã ký đều chứa một chuỗi băm SHA-256. Chuỗi này giúp phát hiện các thay đổi sau này đối với dữ liệu đã ghi (có thể kiểm tra trong ứng dụng). Nó không ngăn chặn thay đổi và không thay thế các thủ tục công chứng hoặc của cơ quan nhà nước.';

  @override
  String get legalHashChainTitle => 'Chuỗi băm';

  @override
  String get legalInventoryText =>
      'Các giá trị ghi trong danh mục kiểm kê là ước tính của người dùng. Chúng không phải là định giá và không phải là cam kết của công ty bảo hiểm.';

  @override
  String get legalInventoryTitle => 'Danh mục bảo hiểm và giá trị ước tính';

  @override
  String get legalPrivacyText =>
      'UmzugTresor không thu thập dữ liệu, không vận hành máy chủ, không tích hợp SDK của bên thứ ba và không có quyền truy cập internet hoặc trạng thái mạng. Tất cả dữ liệu đều ở cục bộ trên thiết bị. Việc xuất chỉ diễn ra khi bạn chủ động lưu hoặc chia sẻ qua hộp thoại hệ thống. Chính sách bảo mật đầy đủ kèm theo dự án tại docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Bảo mật';

  @override
  String get legalRedactionText =>
      'Việc che thông tin hoạt động trên cơ sở raster: trang được kết xuất thành hình ảnh, các khu vực đã chọn được bôi đen dưới dạng điểm ảnh, và kết quả là một PDF mới không có lớp văn bản. Nội dung đã che không có trong kết quả. Bản gốc vẫn không thay đổi trên thiết bị — luôn kiểm tra kết quả trước khi chuyển tiếp và đừng bao giờ vô tình chuyển tiếp bản gốc.';

  @override
  String get legalRedactionTitle => 'Che thông tin trong PDF';

  @override
  String get legalRemindersText =>
      'Lời nhắc được lên lịch cục bộ bằng báo thức không chính xác (khoảng 09:00). Tùy thuộc vào nhà sản xuất thiết bị và tối ưu hóa pin, chúng có thể đến muộn. Đối với các hạn chót quan trọng, hãy đặt thêm báo thức riêng.';

  @override
  String get legalRemindersTitle => 'Lời nhắc';

  @override
  String get legalTitle => 'Pháp lý & Lưu ý';

  @override
  String get metersAdd => 'Công tơ';

  @override
  String get metersAddTitle => 'Thêm chỉ số công tơ';

  @override
  String get metersCheckTitle => 'Kiểm tra chỉ số công tơ';

  @override
  String get metersConfirmValue => 'Giá trị đúng — lưu';

  @override
  String get metersCourseEmpty =>
      'Chưa có chỉ số công tơ trong các lần bàn giao của căn hộ này.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Thấp nhất $min · Cao nhất $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Giá trị bắt đầu';

  @override
  String get metersCourseTitle => 'Diễn biến công tơ';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Tổng $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Chỉ số mới *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Chỉ số mới ($current) THẤP HƠN chỉ số cũ ($previous). Điều này bất thường và có thể cho thấy lỗi đọc hoặc nhập.\n\nChỉ lưu nếu giá trị thực sự đúng (ví dụ thay công tơ). Cảnh báo đã xác nhận được hiển thị trong biên bản.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Chỉ số công tơ cho $type sẽ bị xóa.';
  }

  @override
  String get metersDeleteTitle => 'Xóa chỉ số công tơ?';

  @override
  String get metersEditTitle => 'Chỉnh sửa chỉ số công tơ';

  @override
  String get metersEmpty => 'Chưa ghi chỉ số công tơ nào.';

  @override
  String get metersInvalidReading => 'Vui lòng nhập chỉ số công tơ mới hợp lệ.';

  @override
  String get metersNoPhoto => 'Không có ảnh';

  @override
  String get metersNumberLabel => 'Số công tơ';

  @override
  String metersNumberSuffix(String number) {
    return 'Số $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Cũ: $old · Mới: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Ảnh';

  @override
  String get metersPhotoPresent => 'Có ảnh';

  @override
  String get metersPreviousLabel => 'Chỉ số cũ (tùy chọn)';

  @override
  String get metersTitle => 'Chỉ số công tơ';

  @override
  String get metersTypeElectricity => 'Điện';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Sưởi';

  @override
  String get metersTypeLabel => 'Loại công tơ';

  @override
  String get metersTypeOther => 'Khác';

  @override
  String get metersTypeWaterCold => 'Nước lạnh';

  @override
  String get metersTypeWaterWarm => 'Nước nóng';

  @override
  String get metersUnitLabel => 'Đơn vị';

  @override
  String get metersWarningLine => '⚠ Cảnh báo đã được xác nhận';

  @override
  String get moneyEnterAmount => 'Vui lòng nhập số tiền';

  @override
  String get moneyInvalidAmount => 'Số tiền không hợp lệ (ví dụ 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Số tiền không được âm';

  @override
  String get moreAboutText =>
      'Ưu tiên ngoại tuyến · không tài khoản · không quảng cáo · không theo dõi. Tất cả dữ liệu đều ở trên thiết bị này; ứng dụng chỉ dùng internet để kiểm tra cập nhật.';

  @override
  String get moreBackupSubtitle =>
      'Tạo hoặc khôi phục bản sao lưu .utvault đã mã hóa';

  @override
  String get moreLegalSubtitle => 'Lưu ý trách nhiệm, thời hạn, bảo mật';

  @override
  String get moreSearchSubtitle =>
      'Tìm kiếm trong tất cả các mô-đun (cục bộ, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Thiết kế, lời nhắc, nhập ảnh';

  @override
  String get moreStorageSubtitle => 'Xem mức sử dụng bộ nhớ và kiểm tra tệp';

  @override
  String get moreTemplatesSubtitle =>
      'Sơ yếu lý lịch, chấm dứt hợp đồng, hóa đơn và hơn nữa — chọn thiết kế, điền, lưu thành PDF';

  @override
  String get moreTemplatesTitle => 'Mẫu & Sơ yếu lý lịch';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nSố tiền: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Thay đổi';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Vụ việc “$title” sẽ bị xóa vĩnh viễn cùng các mục ảnh của nó.';
  }

  @override
  String get moveCaseDeleteTitle => 'Xóa vụ việc?';

  @override
  String get moveCaseDeleteTooltip => 'Xóa vụ việc';

  @override
  String get moveCaseFallbackTitle => 'Vụ việc';

  @override
  String get moveCaseLinkReceiptHint =>
      'Tùy chọn: liên kết hóa đơn/biên lai mua hàng';

  @override
  String get moveCaseNoLink => 'Không có liên kết';

  @override
  String get moveCaseNoReceiptLinked => 'Không có biên lai được liên kết';

  @override
  String get moveCaseNotFound => 'Không tìm thấy vụ việc.';

  @override
  String get moveCasePhotoImportFailed => 'Không thể nhập ảnh';

  @override
  String get moveCasePhotoRemoveTooltip => 'Gỡ ảnh';

  @override
  String get moveCasePhotosLoadFailed => 'Không thể tải ảnh';

  @override
  String get moveCasePickReceiptTitle => 'Chọn biên lai';

  @override
  String get moveCaseSectionPhotos => 'Ảnh';

  @override
  String get moveCaseSectionReceipt => 'Biên lai mua hàng từ két sắt';

  @override
  String get moveCaseStatusClosed => 'đã đóng';

  @override
  String get moveCaseStatusInProgress => 'đang xử lý';

  @override
  String get moveCaseStatusOpen => 'đang mở';

  @override
  String get moveCaseStatusResolved => 'đã xử lý xong';

  @override
  String get moveCaseTypeDamage => 'Hư hỏng';

  @override
  String get moveCaseTypeReturn => 'Trả hàng';

  @override
  String get moveCaseVaultError => 'Không thể tải két sắt.';

  @override
  String get moveCaseVaultLoading => 'Đang tải két sắt …';

  @override
  String get moveCasesAddLabel => 'Vụ việc';

  @override
  String get moveCasesCreate => 'Tạo';

  @override
  String get moveCasesCreateTitle => 'Tạo vụ việc';

  @override
  String get moveCasesEmpty =>
      'Chưa có vụ việc nào. Hãy ghi lại việc trả hàng và hư hỏng tại đây — kèm ảnh và biên lai mua hàng từ két sắt.';

  @override
  String get moveCasesFieldAmount => 'Số tiền (tùy chọn)';

  @override
  String get moveCasesFieldDescription => 'Mô tả';

  @override
  String get moveCasesFieldTitle => 'Tiêu đề *';

  @override
  String get moveCasesTitle => 'Trả hàng & Hư hỏng';

  @override
  String get moveDetailBoxesSubtitle =>
      'Tạo thùng, ghi vật dụng, duy trì trạng thái';

  @override
  String get moveDetailBoxesTitle => 'Thùng đồ';

  @override
  String get moveDetailCasesSubtitle =>
      'Vụ việc kèm ảnh, trạng thái và biên lai mua hàng từ két sắt';

  @override
  String get moveDetailChecklistSubtitle =>
      'Danh sách kiểm tra chuyển nhà tiếng Đức với các thời hạn so với ngày chuyển nhà';

  @override
  String get moveDetailCostsSubtitle =>
      'Chi phí chuyển nhà với thanh tiến độ ngân sách và biên lai';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Lần chuyển nhà “$title” sẽ bị xóa vĩnh viễn cùng tất cả thùng đồ, vật dụng, mục danh sách kiểm tra và chi phí.';
  }

  @override
  String get moveDetailDeleteTitle => 'Xóa lần chuyển nhà?';

  @override
  String get moveDetailFindSubtitle =>
      'Tìm vật dụng — vị trí, phòng đích và trạng thái trong nháy mắt';

  @override
  String get moveDetailFindTitle => '… ở đâu?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Từ: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Xuất danh mục kiểm kê với các giá trị ước tính thành PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Tờ A4 với dấu cắt dưới dạng PDF';

  @override
  String get moveDetailMovingDayOpen => 'Ngày chuyển nhà chưa xác định';

  @override
  String get moveDetailScanSubtitle =>
      'Quét nhãn — thùng sẽ mở trực tiếp (ngoại tuyến)';

  @override
  String get moveDetailTitle => 'Chuyển nhà';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Thùng $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nTháo rời: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Chiều rộng cửa $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Nhập từ khóa — tìm kiếm trong thùng đồ, vật dụng và ghi chú của chúng (bao gồm chiều rộng cửa, cầu thang và tháo rời). Tất cả đều ngoại tuyến.';

  @override
  String get moveFindFieldLabel => 'Tìm vật dụng, phòng hoặc ghi chú';

  @override
  String get moveFindHintExample => 'ví dụ máy khoan, nhà bếp, cầu thang';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Vị trí: ';

  @override
  String get moveFindNoRoom => 'không có phòng đích';

  @override
  String moveFindNotFound(String query) {
    return 'Không tìm thấy gì cho “$query”.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Phòng đích $room';
  }

  @override
  String get moveFindSearchFailed => 'Không thể thực hiện tìm kiếm.';

  @override
  String moveFindStairs(String note) {
    return '\nCầu thang/Lối vào: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Trạng thái: $status';
  }

  @override
  String get moveFindTitle => '… ở đâu?';

  @override
  String get moveFormBudgetLabel => 'Ngân sách (tùy chọn)';

  @override
  String get moveFormChecklistNote =>
      'Khi tạo, danh sách kiểm tra chuyển nhà tiếng Đức với các thời hạn tương đối so với ngày chuyển nhà sẽ được tạo tự động.';

  @override
  String get moveFormEditTitle => 'Chỉnh sửa lần chuyển nhà';

  @override
  String get moveFormInvalidAmount => 'Số tiền không hợp lệ';

  @override
  String get moveFormMovingDayLabel => 'Ngày chuyển nhà';

  @override
  String get moveFormMovingDayUnset =>
      'Chưa xác định (các thời hạn trong danh sách kiểm tra cần nó)';

  @override
  String get moveFormNewAddress => 'Địa chỉ mới';

  @override
  String get moveFormNewTitle => 'Lần chuyển nhà mới';

  @override
  String get moveFormOldAddress => 'Địa chỉ cũ';

  @override
  String get moveFormSaving => 'Đang lưu …';

  @override
  String get moveFormTitleLabel => 'Tiêu đề *';

  @override
  String get moveFormTitleRequired => 'Vui lòng nhập tiêu đề';

  @override
  String get moveListAddLabel => 'Chuyển nhà';

  @override
  String get moveListEmpty =>
      'Chưa có lần chuyển nhà nào.\nHãy tạo một lần chuyển nhà — danh sách kiểm tra chuyển nhà tiếng Đức sẽ được tạo tự động kèm các thời hạn.';

  @override
  String get moveListTitle => 'Các lần chuyển nhà';

  @override
  String moveListToAddress(String address) {
    return 'Đến: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Ngày chuyển nhà: $date';
  }

  @override
  String get moveMovingDayOpen => 'Ngày chuyển nhà vẫn chưa xác định';

  @override
  String get moveNotFound => 'Không tìm thấy lần chuyển nhà.';

  @override
  String get moveSectionStatus => 'Trạng thái';

  @override
  String get moveStatusActive => 'Đang hoạt động';

  @override
  String get moveStatusArchived => 'Đã lưu trữ';

  @override
  String get moveStatusDone => 'Đã hoàn thành';

  @override
  String get moveStatusPlanning => 'Đang lập kế hoạch';

  @override
  String get navHandover => 'Bàn giao';

  @override
  String get navMore => 'Thêm';

  @override
  String get navMove => 'Chuyển nhà';

  @override
  String get navStart => 'Trang chủ';

  @override
  String get navVault => 'Két sắt';

  @override
  String get notifyChannelDescription =>
      'Nhắc nhở về các thời hạn chấm dứt và hết hạn (cục bộ, không có máy chủ).';

  @override
  String get notifyChannelName => 'Nhắc nhở thời hạn';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Thời hạn: $title';
  }

  @override
  String get notifyDepositBody =>
      'Thời hạn tự đặt cho việc hoàn trả tiền đặt cọc đã đến — hãy kiểm tra tình trạng.';

  @override
  String get notifyDepositTitle => 'Tiền đặt cọc: đến hạn hoàn trả';

  @override
  String get notifyExpiryBody =>
      'Hợp đồng/tài liệu sắp hết hạn — hãy kiểm tra ngay.';

  @override
  String get notifyGuaranteeBody =>
      'Ngày kết thúc bảo hành do bạn nhập đang đến gần — thông tin do bạn tự nhập, không phải tư vấn pháp lý.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Bảo hành (do bạn tự nhập) kết thúc: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Ngày chấm dứt cuối cùng đang đến gần — hãy kiểm tra ngay.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Chấm dứt chậm nhất: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Thời hạn tự đặt cho bản quyết toán chi phí bổ sung đã đến — hãy kiểm tra tình trạng.';

  @override
  String get notifyUtilitiesTitle => 'Bản quyết toán chi phí bổ sung: thời hạn';

  @override
  String get notifyWarrantyBody =>
      'Bảo hành đã nhập sắp kết thúc — hãy kiểm tra ngay.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Bảo hành hết hạn: $title';
  }

  @override
  String get offlineNote =>
      'Mọi thứ đều ở trên thiết bị của bạn — internet chỉ dùng để kiểm tra cập nhật, không tài khoản, không quảng cáo.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString ngày',
      one: '1 ngày',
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
      other: '$valueString tháng',
      one: '1 tháng',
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
      other: '$valueString tuần',
      one: '1 tuần',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Tiếp tục';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor không cần tài khoản và không cần đám mây. Tất cả các chức năng đều chạy trên thiết bị này và tất cả dữ liệu đều ở đây. Ứng dụng chỉ dùng internet để kiểm tra cập nhật — một tệp phiên bản nhỏ, mà không có dữ liệu nào rời khỏi thiết bị của bạn.';

  @override
  String get onboardingPage1Title => 'Ưu tiên ngoại tuyến';

  @override
  String get onboardingPage2Text =>
      'Biên bản bàn giao với chuỗi băm và chữ ký, thùng đồ với nhãn QR và máy quét, danh sách kiểm tra với các thời hạn — cộng thêm két sắt cho tài liệu, gói đăng ký và thẻ khẩn cấp.';

  @override
  String get onboardingPage2Title => 'Bàn giao, Chuyển nhà, Két sắt';

  @override
  String get onboardingPage3Text =>
      'Vì không có gì nằm trên đám mây, bạn tự sao lưu dữ liệu của mình: dưới dạng tệp .utvault đã mã hóa bằng mật khẩu của bạn. Mất mật khẩu = mất bản sao lưu. Hãy tạo bản sao lưu thường xuyên trong “Thêm → Sao lưu”.';

  @override
  String get onboardingPage3Title => 'Sao lưu là trách nhiệm của bạn';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String get onboardingWelcome => 'Chào mừng';

  @override
  String get pdfApply => 'Áp dụng';

  @override
  String get pdfBackgroundLabel => 'Nền:';

  @override
  String get pdfBold => 'Đậm';

  @override
  String get pdfColorBlack => 'Đen';

  @override
  String get pdfColorBlue => 'Xanh dương';

  @override
  String get pdfColorChoose => 'Chọn màu';

  @override
  String get pdfColorFieldLabel => 'Màu';

  @override
  String get pdfColorGreen => 'Xanh lá';

  @override
  String get pdfColorGrey => 'Xám';

  @override
  String get pdfColorLabel => 'Màu:';

  @override
  String get pdfColorPicker => 'Bộ chọn màu';

  @override
  String get pdfColorRed => 'Đỏ';

  @override
  String get pdfColorSampled => 'Đã lấy màu từ trang.';

  @override
  String get pdfColorWhite => 'Trắng';

  @override
  String get pdfColorYellow => 'Vàng';

  @override
  String get pdfContinueToPlacement => 'Tiếp tục đến đặt vị trí';

  @override
  String get pdfCoverApplied =>
      'Đã che khu vực (tệp làm việc mới). Bây giờ có thể đặt văn bản hoặc hình ảnh tại vị trí này hoặc xuất kết quả.';

  @override
  String get pdfCoverArea => 'Che khu vực';

  @override
  String get pdfCoverFailed => 'Che không thành công';

  @override
  String get pdfCoverImageHere => 'Đặt hình ảnh tại đây';

  @override
  String get pdfCoverInfoBody =>
      'Hình chữ nhật được sơn màu lên trên. Nội dung bên dưới vẫn còn trong tệp và có thể sao chép — để loại bỏ vĩnh viễn, vui lòng dùng “Che thật sự”.';

  @override
  String get pdfCoverInfoTitle => 'Chỉ che trực quan';

  @override
  String get pdfCoverPhotoHint =>
      'Lưu ý: trên ảnh hoặc hoa văn, việc che có thể nhìn thấy được. Đối với những chỗ như vậy, “Che” là lựa chọn sạch hơn.';

  @override
  String get pdfCoverPlaceTextTitle => 'Đặt văn bản tại vị trí này';

  @override
  String get pdfCoverTextHere => 'Đặt văn bản tại đây';

  @override
  String get pdfDragAreaHint => 'Kéo vùng bằng ngón tay hoặc chuột:';

  @override
  String get pdfDuplicate => 'Nhân bản';

  @override
  String get pdfEditAddTextBlock => 'Thêm khối văn bản';

  @override
  String get pdfEditAllHidden => 'Tất cả các phần tử đều bị ẩn.';

  @override
  String get pdfEditApplyElements => 'Ghi các phần tử lên trang';

  @override
  String get pdfEditApplyFailed => 'Áp dụng không thành công';

  @override
  String get pdfEditElementsHeading => 'Các phần tử (thứ tự vẽ):';

  @override
  String get pdfEditElementsMode => 'Phần tử';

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
      other: '$countString phần tử',
      one: '1 phần tử',
    );
    return 'Đã ghi $_temp0 lên trang $pageString (tệp mới).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Phông chữ được tái tạo càng giống càng tốt. Phông chữ gốc chỉ có một phần trong tệp và không thể tái sử dụng chính xác.';

  @override
  String get pdfEditInfoBody =>
      '“Chỉnh sửa dòng”: chạm vào một dòng văn bản và thay thế trực quan — văn bản gốc vẫn còn trong tệp và vẫn có thể tìm và sao chép; việc loại bỏ vĩnh viễn chỉ có thể qua “Che”. “Phần tử”: đặt văn bản, hình ảnh và chữ ký mới lên trang. Chữ ký được chèn dưới dạng hình ảnh — không phải chữ ký số (mật mã).';

  @override
  String get pdfEditInfoTitle => 'Hai cách trên một trang';

  @override
  String get pdfEditLineMode => 'Chỉnh sửa dòng';

  @override
  String get pdfEditLineReplaced =>
      'Đã thay thế dòng (tệp mới). Văn bản gốc vẫn còn trong tệp và có thể sao chép.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhận dạng $countString dòng văn bản — chạm vào một dòng.',
      one: 'Đã nhận dạng 1 dòng văn bản — chạm vào một dòng.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Văn bản thay thế dài hơn không được tự động ngắt dòng như trong Word. Sau khi thay thế, hãy kiểm tra xem mọi thứ có vừa trang không.';

  @override
  String get pdfEditNewLineText => 'Văn bản dòng mới';

  @override
  String get pdfEditNoLineHere => 'Không có dòng văn bản tại vị trí này.';

  @override
  String get pdfEditNoTextLayer =>
      'Trang này không có lớp văn bản (quét) — không thể chỉnh sửa dòng, nhưng có thể dùng phần tử.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Gốc: $fontName → vẽ lại thành $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Không thể tải trang';

  @override
  String get pdfEditReplaceAction => 'Thay thế';

  @override
  String get pdfEditReplaceLineTitle => 'Thay thế dòng (trực quan)';

  @override
  String get pdfEditShowLines => 'Hiển thị các dòng đã nhận dạng';

  @override
  String get pdfEditTitle => 'Chỉnh sửa trang';

  @override
  String get pdfEditToggleVisibility => 'Hiện/ẩn';

  @override
  String get pdfEditUnknownFont => 'phông chữ không xác định';

  @override
  String get pdfEnterText => 'Vui lòng nhập văn bản.';

  @override
  String get pdfExportCancelled => 'Đã hủy xuất.';

  @override
  String get pdfExportCancelledShort => 'Đã hủy.';

  @override
  String get pdfExportCurrent => 'Xuất trạng thái hiện tại';

  @override
  String get pdfExportCurrentSaved => 'Đã lưu trạng thái hiện tại.';

  @override
  String get pdfExportCurrentShared => 'Đã chia sẻ trạng thái hiện tại.';

  @override
  String get pdfExportFileSaved => 'Đã lưu tệp.';

  @override
  String get pdfExportFileShared => 'Đã chia sẻ tệp.';

  @override
  String get pdfExportNewPdfSaved => 'Đã lưu PDF mới.';

  @override
  String get pdfExportNewPdfShared => 'Đã chia sẻ PDF mới.';

  @override
  String get pdfExportPdfSaved => 'Đã lưu PDF.';

  @override
  String get pdfExportPdfShared => 'Đã chia sẻ PDF.';

  @override
  String get pdfExportRedactedSaved => 'Đã lưu PDF đã che.';

  @override
  String get pdfExportRedactedShared => 'Đã chia sẻ PDF đã che.';

  @override
  String get pdfExportResult => 'Xuất kết quả';

  @override
  String get pdfExportResultInAppFolder =>
      'Kết quả nằm trong thư mục ứng dụng (đã hủy xuất).';

  @override
  String get pdfExportStampedSaved => 'Đã lưu PDF đã đóng dấu.';

  @override
  String get pdfExportStampedShared => 'Đã chia sẻ PDF đã đóng dấu.';

  @override
  String get pdfEyedropper => 'Ống nhỏ giọt';

  @override
  String get pdfImage => 'Hình ảnh';

  @override
  String get pdfItalic => 'Nghiêng';

  @override
  String get pdfLine => 'Đường kẻ';

  @override
  String get pdfLoadFailed => 'Không thể đọc PDF';

  @override
  String get pdfLock => 'Khóa';

  @override
  String get pdfMoveDown => 'Di chuyển xuống';

  @override
  String get pdfMoveUp => 'Di chuyển lên';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Trang $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Chú thích';

  @override
  String get pdfObjectsEmptyBody =>
      'PDF này không chứa chú thích và không có trường biểu mẫu.';

  @override
  String get pdfObjectsEmptyTitle => 'Không có đối tượng nào';

  @override
  String get pdfObjectsFormFields => 'Trường biểu mẫu';

  @override
  String get pdfObjectsInfoBody =>
      'Các đối tượng đã gỡ thực sự biến mất trong kết quả (không phải sơn phủ). Trường biểu mẫu không xuất hiện thêm dưới dạng chú thích — chú thích widget của chúng được gỡ cùng với trường.';

  @override
  String get pdfObjectsInfoTitle => 'Chú thích và trường biểu mẫu';

  @override
  String get pdfObjectsLoadFailed => 'Không thể đọc các đối tượng';

  @override
  String get pdfObjectsRemoveConfirm => 'Gỡ bỏ';

  @override
  String get pdfObjectsRemoveFailed => 'Gỡ bỏ không thành công';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString đối tượng sẽ bị gỡ khỏi một bản sao làm việc mới. Bản gốc vẫn không thay đổi.',
      one:
          '1 đối tượng sẽ bị gỡ khỏi một bản sao làm việc mới. Bản gốc vẫn không thay đổi.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Gỡ lựa chọn ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Gỡ các đối tượng?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Đã gỡ $countString đối tượng (tệp làm việc mới). Hãy xuất kết quả nếu mọi thứ phù hợp.',
      one:
          'Đã gỡ 1 đối tượng (tệp làm việc mới). Hãy xuất kết quả nếu mọi thứ phù hợp.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Gỡ đối tượng';

  @override
  String get pdfObjectsUnnamed => '(không có tên)';

  @override
  String get pdfPageColon => 'Trang:';

  @override
  String get pdfPageLoadFailed => 'Không thể kết xuất trang';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Trang $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Áp dụng thứ tự';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString trang sẽ bị gỡ khỏi bản sao làm việc (bản gốc vẫn không thay đổi).',
      one:
          '1 trang sẽ bị gỡ khỏi bản sao làm việc (bản gốc vẫn không thay đổi).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Xóa lựa chọn';

  @override
  String get pdfPagesDeleteTitle => 'Xóa các trang?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $countString trang.',
      one: 'Đã xóa 1 trang.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Xóa, sắp xếp, xoay và chia trang hoạt động theo cấu trúc — văn bản của các trang vẫn là văn bản. Không thể thay đổi văn bản hiện có. Bản gốc vẫn không thay đổi; hãy xuất kết quả ở cuối.';

  @override
  String get pdfPagesInfoTitle => 'Văn bản được giữ nguyên';

  @override
  String get pdfPagesOrderApplied => 'Đã nhận thứ tự mới.';

  @override
  String get pdfPagesRotateFirst => 'Xoay (lựa chọn đầu tiên)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Đã xoay trang $pageString 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $countString trang.',
      one: 'Đã chọn 1 trang.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Chia tại lựa chọn';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Đã lưu phạm vi trang $startString–$endString thành tệp riêng.';
  }

  @override
  String get pdfPagesSplitShared => 'Đã chia sẻ phạm vi.';

  @override
  String get pdfPagesTapToSelect => 'Chạm vào các trang để chọn.';

  @override
  String get pdfPagesTitle => 'Quản lý trang';

  @override
  String get pdfPick => 'Chọn PDF';

  @override
  String pdfPickOther(String name) {
    return 'Chọn PDF khác ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Đặt hình ảnh';

  @override
  String get pdfPlaceTextTitle => 'Đặt văn bản';

  @override
  String get pdfPlacementApply => 'Đặt và xuất thành PDF mới';

  @override
  String get pdfPlacementFailed => 'Đặt không thành công';

  @override
  String get pdfPlacementHint =>
      'Kéo phần tử bằng ngón tay, phóng to thu nhỏ ở tay cầm góc dưới bên phải. Bản gốc vẫn không thay đổi — kết quả là một tệp mới.';

  @override
  String get pdfPlacementUnknownElement => 'Phần tử không xác định.';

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

    return 'Vị trí: $xString × $yString pt · Chiều rộng: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Che hình chữ nhật bằng màu, sau đó đặt văn bản/hình ảnh';

  @override
  String get pdfProCreatePdf => 'Tạo PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Soạn các trang trống (văn bản, hình ảnh, hình dạng) và lưu vào két sắt';

  @override
  String get pdfProCurrentDate => 'Ngày hiện tại';

  @override
  String get pdfProEnterStampText => 'Vui lòng nhập văn bản con dấu trước.';

  @override
  String get pdfProFavorites => 'Mục yêu thích';

  @override
  String get pdfProFavoritesLoadFailed => 'Không thể tải mục yêu thích con dấu';

  @override
  String get pdfProInfoBody =>
      'PDF Pro hoạt động theo cấu trúc: văn bản hiện có được giữ nguyên và có thể sao chép. Giới hạn trung thực: văn bản hiện có chỉ có thể thay thế trực quan (che và viết lại) — văn bản gốc vẫn còn trong tệp trong trường hợp đó; việc loại bỏ vĩnh viễn chỉ có thể qua che raster. Bản gốc luôn giữ nguyên không thay đổi.';

  @override
  String get pdfProInfoTitle => 'Chỉnh sửa thật với lớp văn bản';

  @override
  String get pdfProManagePagesSubtitle =>
      'Xóa, sắp xếp lại, xoay, chia — với bản xem trước';

  @override
  String get pdfProManageSignatures => 'Quản lý chữ ký đã lưu';

  @override
  String get pdfProManageSignaturesSubtitle => 'Tạo, xem, xóa';

  @override
  String get pdfProObjectsSubtitle =>
      'Liệt kê và xóa chú thích và trường biểu mẫu';

  @override
  String get pdfProPageEditor => 'Chỉnh sửa trang (trình soạn thảo)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Chạm vào một dòng và thay thế — hoặc đặt văn bản, hình ảnh và chữ ký lên trang';

  @override
  String get pdfProPageNumbers => 'Số trang (“Trang X / Y”)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trang',
      one: '1 trang',
    );
    return 'Chọn PDF khác ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Ảnh hoặc hình ảnh từ một tệp';

  @override
  String get pdfProPlaceSignature => 'Đặt chữ ký đã lưu';

  @override
  String get pdfProPlaceSignatureSubtitle => 'Chèn chữ ký có thể tái sử dụng';

  @override
  String get pdfProPlaceStamp => 'Đặt con dấu';

  @override
  String get pdfProPlaceStampSubtitle => 'Văn bản trong khung, đỏ hoặc xám';

  @override
  String get pdfProPlaceTextSubtitle =>
      'Văn bản tự do với kích thước và màu sắc';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Tìm văn bản, che và viết lại — văn bản gốc vẫn còn trong tệp';

  @override
  String get pdfProSaveFavorite => 'Lưu thành mục yêu thích';

  @override
  String get pdfProStampAction => 'Đóng dấu';

  @override
  String get pdfProStampAllTitle => 'Đóng dấu lên tất cả các trang';

  @override
  String get pdfProStampPages => 'Đóng dấu số trang / ngày';

  @override
  String get pdfProStampPagesSubtitle => 'Trên tất cả các trang, ở giữa dưới';

  @override
  String get pdfRectangle => 'Hình chữ nhật';

  @override
  String get pdfReplaceAnyway => 'Vẫn thay thế';

  @override
  String get pdfReplaceApplyExport => 'Thay thế và xuất thành PDF mới';

  @override
  String get pdfReplaceBgSampled => 'Đã lấy màu nền từ trang.';

  @override
  String get pdfReplaceCaseSensitive => 'Phân biệt chữ hoa/thường';

  @override
  String get pdfReplaceEnterQuery => 'Vui lòng nhập văn bản tìm kiếm.';

  @override
  String get pdfReplaceEnterReplacement => 'Vui lòng nhập văn bản thay thế.';

  @override
  String get pdfReplaceFailed => 'Thay thế không thành công';

  @override
  String get pdfReplaceFontNote =>
      'Phông chữ được tái tạo càng giống càng tốt. Phông chữ gốc chỉ có một phần trong tệp và không thể tái sử dụng chính xác. Văn bản thay thế dài hơn không được tự động ngắt dòng như trong Word — sau khi thay thế, hãy kiểm tra xem mọi thứ có vừa trang không.';

  @override
  String get pdfReplaceFontSizePositive => 'Cỡ chữ phải lớn hơn 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Đã tìm thấy $countString kết quả. Chạm vào một kết quả được đánh dấu để thay thế nó.',
      one:
          'Đã tìm thấy 1 kết quả. Chạm vào một kết quả được đánh dấu để thay thế nó.',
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
      other: '$countString kết quả trên trang này',
      one: '1 kết quả trên trang này',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Văn bản mới được viết lên trên vị trí đã che. Văn bản gốc vẫn còn trong tệp và vẫn có thể tìm và sao chép. Để loại bỏ văn bản vĩnh viễn, hãy dùng “Che”.';

  @override
  String get pdfReplaceInfoTitle => 'Thay thế trực quan';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Không có kết quả cho “$query”.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Không có kết quả cho “$query”. Lưu ý: trang $pages không có lớp văn bản (quét) — không thể tìm kiếm ở đó.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Trang $pages không có lớp văn bản (quét) và không được tìm kiếm.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nViệc thay thế do đó có thể nhận thấy được trong tài liệu. Vẫn thay thế?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Việc thay thế có thể gây chú ý';

  @override
  String get pdfReplaceReplacementLabel => 'Văn bản thay thế';

  @override
  String get pdfReplaceSearchLabel => 'Văn bản tìm kiếm';

  @override
  String get pdfReplaceSelectHitFirst => 'Vui lòng chọn một kết quả trước.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Đã chọn: “$text” (trang $pageString';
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
  String get pdfReplaceTitle => 'Thay thế văn bản (trực quan)';

  @override
  String get pdfSaveSafTooltip => 'Lưu PDF (SAF)';

  @override
  String get pdfSaved => 'Đã lưu PDF.';

  @override
  String get pdfSearchButton => 'Tìm kiếm';

  @override
  String get pdfSearchFailed => 'Tìm kiếm không thành công';

  @override
  String pdfSelectedElement(String label) {
    return 'Đã chọn: $label';
  }

  @override
  String get pdfShareTooltip => 'Chia sẻ PDF';

  @override
  String get pdfShared => 'Đã chia sẻ PDF.';

  @override
  String get pdfSignature => 'Chữ ký';

  @override
  String get pdfSizePtLabel => 'Kích thước (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Kích thước: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Chạm vào trang …';

  @override
  String get pdfText => 'Văn bản';

  @override
  String get pdfTextColorLabel => 'Màu chữ:';

  @override
  String get pdfToolsCompress => 'Nén PDF';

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

    return 'Kết quả ($resultBytesString byte) không nhỏ hơn bản gốc ($originalBytesString byte). Không có gì được xuất — bản gốc vẫn là tệp tốt hơn.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Mã hóa lại các trang thành hình ảnh — trung thực, với so sánh kích thước';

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

    return 'Đã nén: $originalBytesString → $resultBytesString byte.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Nhúng chữ ký';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Đặt chữ ký đã lưu hoặc mới một cách tự do lên trang (không phải chữ ký đủ điều kiện)';

  @override
  String get pdfToolsHowBody =>
      'Các trang được xử lý trên thiết bị dưới dạng hình ảnh. Kết quả là một PDF mới không có lớp văn bản (các trang không thể tìm kiếm) và không có siêu dữ liệu của bản gốc. Bản gốc luôn giữ nguyên không thay đổi.';

  @override
  String get pdfToolsHowTitle => 'Cách các công cụ hoạt động';

  @override
  String get pdfToolsMerge => 'Gộp các PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Nhiều PDF thành một PDF theo thứ tự đã chọn';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Đã gộp: $countString PDF → đã tạo tệp mới.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Đặt văn bản, con dấu và hình ảnh, quản lý trang — lớp văn bản được giữ nguyên';

  @override
  String get pdfToolsProcessing => 'Đang xử lý — các PDF lớn cần một lúc.';

  @override
  String get pdfToolsRedact => 'Che thật sự (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Các khu vực được loại bỏ dưới dạng điểm ảnh — không chỉ sơn phủ';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Vẽ chữ ký một lần và dùng bao nhiêu lần tùy thích';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Vui lòng chọn ít nhất 2 PDF.';

  @override
  String get pdfToolsTitle => 'Công cụ PDF';

  @override
  String get pdfUnlock => 'Mở khóa';

  @override
  String get redactApply => 'Áp dụng';

  @override
  String get redactApplyExport => 'Che và xuất thành PDF mới';

  @override
  String get redactConfirmLabel => 'Che';

  @override
  String get redactConfirmMessage =>
      'Các khu vực đã đánh dấu sẽ được bôi đen vĩnh viễn dưới dạng điểm ảnh trên một bản sao raster của trang. Kết quả là một PDF mới không có lớp văn bản; bản gốc vẫn không thay đổi. Hãy kiểm tra kết quả trước khi chuyển tiếp.';

  @override
  String get redactConfirmTitle => 'Thật sự che?';

  @override
  String get redactDeleteProfileTooltip => 'Xóa hồ sơ';

  @override
  String get redactDragHint => 'Kéo các khu vực bằng ngón tay hoặc chuột:';

  @override
  String get redactFailed => 'Che không thành công';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString khu vực',
      one: '1 khu vực',
    );
    return 'Các khu vực hiện tại trên trang này sẽ được thay thế bằng $_temp0 của hồ sơ. Hồ sơ không phụ thuộc vào trang (tọa độ tương đối): trên các trang có định dạng khác, các khu vực nằm tương đối ở cùng vị trí, nhưng có thể che nội dung khác — hãy kiểm tra các đánh dấu trước khi che.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Áp dụng hồ sơ “$name”?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Hồ sơ “$name” bị hỏng';
  }

  @override
  String get redactProfileDeleteFailed => 'Không thể xóa hồ sơ';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Thật sự xóa hồ sơ “$name”?';
  }

  @override
  String get redactProfileDeleteTitle => 'Xóa hồ sơ?';

  @override
  String redactProfileEmpty(String name) {
    return 'Hồ sơ “$name” không có khu vực nào.';
  }

  @override
  String get redactProfileNameLabel =>
      'Tên hồ sơ (ví dụ bản sao giấy tờ tùy thân)';

  @override
  String get redactProfileSaveFailed => 'Không thể lưu hồ sơ';

  @override
  String get redactProfileSaveTitle => 'Lưu hồ sơ';

  @override
  String redactProfileSaved(String name) {
    return 'Đã lưu hồ sơ “$name”.';
  }

  @override
  String get redactProfilesLoadFailed => 'Không thể tải các hồ sơ';

  @override
  String get redactProfilesNote =>
      'Hồ sơ không phụ thuộc vào trang (tọa độ tương đối). Việc áp dụng thay thế các khu vực của trang đang chọn — luôn chỉ sau khi xác nhận.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString khu vực',
      one: '1 khu vực',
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

    return 'Khu vực $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Tên gọi khu vực $indexString';
  }

  @override
  String get redactRemoveRegion => 'Gỡ khu vực';

  @override
  String get redactSaveRegionsAsProfile => 'Lưu các khu vực thành hồ sơ';

  @override
  String get redactSavedProfiles => 'Hồ sơ đã lưu';

  @override
  String get redactTitle => 'Che thật sự';

  @override
  String get redactVerifyButton => 'Kiểm tra việc che (kiểm tra xác minh)';

  @override
  String get redactVerifyCoveredTitle =>
      'Các thuật ngữ được che trong bản gốc:';

  @override
  String get redactVerifyFailed => 'Kiểm tra xác minh không thành công';

  @override
  String get redactVerifyImportant =>
      'Quan trọng: việc kiểm tra xem xét lớp văn bản. Nó không thể thấy những gì vẫn đọc được trong chính hình ảnh — hãy đối chiếu danh sách thuật ngữ ở trên với hình ảnh kết quả trước khi chuyển tiếp.';

  @override
  String get redactVerifyNoText =>
      'Không có văn bản đọc được dưới các khu vực đã che (ví dụ quét không có lớp văn bản) — việc kiểm tra văn bản không thể kiểm tra thuật ngữ nào. Hãy tự kiểm tra hình ảnh kết quả.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Chỉ được che một phần — vui lòng kiểm tra trong hình ảnh kết quả: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Tất cả các thuật ngữ đã che không còn tìm thấy trong kết quả nữa.';

  @override
  String get redactVerifyRasterNote =>
      'Kết quả là một hình ảnh raster không có lớp văn bản — các thuật ngữ ở đó không thể tìm kiếm hoặc sao chép.';

  @override
  String get redactVerifyTitle => 'Kiểm tra xác minh việc che';

  @override
  String redactVerifyWarning(String terms) {
    return 'Cảnh báo: các thuật ngữ này vẫn được tìm thấy trong kết quả: $terms';
  }

  @override
  String get redactWhyBody =>
      'Việc sơn phủ đơn giản để lại văn bản trong PDF — nó vẫn có thể sao chép. Tại đây trang được kết xuất thành hình ảnh và các khu vực được thay thế dưới dạng điểm ảnh. Cái giá: kết quả là một PDF hình ảnh không có lớp văn bản và không thể tìm kiếm. Bản gốc luôn giữ nguyên không thay đổi.';

  @override
  String get redactWhyTitle => 'Tại sao che raster?';

  @override
  String get reminderAddButton => 'Thêm lời nhắc';

  @override
  String get reminderAnchorContractEnd => 'Ngày kết thúc hợp đồng';

  @override
  String get reminderAnchorFieldLabel => 'Điểm tham chiếu';

  @override
  String get reminderAnchorNoticeDay => 'Ngày chấm dứt';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset trước $anchor → thiếu ngày mốc';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset trước → nhắc vào $date';
  }

  @override
  String get reminderValueFieldLabel => 'Giá trị';

  @override
  String get reminderWholeNumberError =>
      'Vui lòng nhập một số nguyên từ 1 trở lên.';

  @override
  String get roomsAdd => 'Phòng';

  @override
  String get roomsAddDefect => 'Thêm khiếm khuyết';

  @override
  String get roomsAddTitle => 'Thêm phòng';

  @override
  String get roomsConditionDefect => 'Khiếm khuyết';

  @override
  String get roomsConditionHeader => 'Tình trạng';

  @override
  String roomsConditionLine(String condition) {
    return 'Tình trạng: $condition';
  }

  @override
  String get roomsConditionOk => 'ổn';

  @override
  String get roomsConditionOpen => 'đang mở';

  @override
  String get roomsConditionUninspected => 'chưa kiểm tra';

  @override
  String get roomsDefectCostHelper =>
      'Cho việc quyết toán tiền đặt cọc khi trả nhà; để trống = chưa định lượng.';

  @override
  String get roomsDefectCostInvalid => 'Số tiền không hợp lệ (ví dụ 120,50)';

  @override
  String get roomsDefectCostLabel => 'Chi phí sửa chữa (tùy chọn)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Khiếm khuyết “$title” sẽ bị xóa cùng tất cả ảnh.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Xóa khiếm khuyết?';

  @override
  String get roomsDefectDeleteTooltip => 'Xóa khiếm khuyết';

  @override
  String get roomsDefectDescLabel => 'Mô tả';

  @override
  String get roomsDefectEditTitle => 'Chỉnh sửa khiếm khuyết';

  @override
  String get roomsDefectTitleLabel => 'Tên gọi *';

  @override
  String get roomsDefectsHeader => 'Khiếm khuyết';

  @override
  String get roomsDeleteRoom => 'Xóa phòng';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Phòng “$name” sẽ bị xóa cùng tất cả khiếm khuyết và ảnh.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Xóa phòng?';

  @override
  String get roomsEmpty => 'Không có phòng nào.';

  @override
  String get roomsNameLabel => 'Tên phòng';

  @override
  String get roomsNoDefects => 'Không có khiếm khuyết trong phòng này.';

  @override
  String get roomsNotFound => 'Không tìm thấy phòng.';

  @override
  String get roomsPhotoImportFailed => 'Không thể nhập ảnh';

  @override
  String get roomsPhotosLoadFailed => 'Không thể tải ảnh';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Chi phí sửa chữa: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Chi phí sửa chữa: chưa định lượng';

  @override
  String get roomsRoom => 'Phòng';

  @override
  String get roomsTitle => 'Phòng & Khiếm khuyết';

  @override
  String get save => 'Lưu';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Không tìm thấy thùng này (thùng $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Mã QR lạ (sẽ không được thực thi):\n$code';
  }

  @override
  String get scanHint =>
      'Đưa nhãn của một thùng vào khung — thùng sẽ mở trực tiếp. Hoạt động hoàn toàn ngoại tuyến.';

  @override
  String get scanTitle => 'Quét mã QR';

  @override
  String get scanTorchTooltip => 'Đèn pin';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get searchBoxGone => 'Thùng đồ không còn tồn tại.';

  @override
  String get searchBoxItems => 'Nội dung thùng đồ';

  @override
  String get searchBoxes => 'Thùng đồ';

  @override
  String get searchChecklist => 'Danh sách kiểm tra';

  @override
  String get searchDocuments => 'Tài liệu';

  @override
  String get searchEmptyPrompt =>
      'Nhập từ khóa để tìm kiếm trong tất cả các mô-đun.';

  @override
  String get searchEntryGone => 'Mục không còn tồn tại.';

  @override
  String get searchFieldLabel => 'Tìm kiếm';

  @override
  String get searchHandovers => 'Các lần bàn giao';

  @override
  String get searchHintExample =>
      'ví dụ máy chế biến thực phẩm, hợp đồng thuê nhà, đăng ký thay đổi địa chỉ …';

  @override
  String get searchLedger => 'Các bút toán';

  @override
  String get searchLocalNote =>
      'Tìm kiếm chạy hoàn toàn trên thiết bị này (chỉ mục FTS5). Không có dữ liệu nào được gửi đi.';

  @override
  String get searchNoDetailPage => 'Kết quả này không có trang chi tiết.';

  @override
  String searchNoResults(String query) {
    return 'Không có kết quả cho “$query”.';
  }

  @override
  String get searchOther => 'Khác';

  @override
  String get searchSubscriptions => 'Gói đăng ký & Hợp đồng';

  @override
  String get searchTaskGone => 'Công việc không còn tồn tại.';

  @override
  String get searchTemplateDrafts => 'Bản nháp mẫu';

  @override
  String get seedItemBroadcastFee => 'Đăng ký lại phí phát thanh truyền hình';

  @override
  String get seedItemCarInsurance =>
      'Đăng ký lại xe (nếu có), thay đổi địa chỉ với các công ty bảo hiểm';

  @override
  String get seedItemDefrostFridge =>
      'Rã đông tủ lạnh, dùng hết thực phẩm đông lạnh';

  @override
  String get seedItemDepositReturn =>
      'Theo dõi việc hoàn trả tiền đặt cọc của nhà cũ';

  @override
  String get seedItemDepositReturnDesc =>
      'Ghi lại trong sổ tiền đặt cọc của lần bàn giao.';

  @override
  String get seedItemHandoverProtocol =>
      'Biên bản bàn giao nhà cũ và nhà mới kèm ảnh + chữ ký';

  @override
  String get seedItemInternet => 'Chuyển hoặc ký mới internet/điện thoại';

  @override
  String get seedItemKeyHandoverDates => 'Hẹn lịch bàn giao chìa khóa cũ/mới';

  @override
  String get seedItemLeaseSigned =>
      'Đã ký hợp đồng thuê nhà mới, đã làm rõ tiền đặt cọc';

  @override
  String get seedItemMailForwarding =>
      'Thiết lập yêu cầu chuyển tiếp thư tại bưu điện';

  @override
  String get seedItemMeterPhotos => 'Chụp ảnh chỉ số công tơ của nhà cũ';

  @override
  String get seedItemMeterPhotosDesc =>
      'Tốt nhất ghi trực tiếp trong mô-đun Bàn giao.';

  @override
  String get seedItemMovers =>
      'Đặt công ty chuyển nhà/vận chuyển hoặc tổ chức người giúp';

  @override
  String get seedItemMovingDay =>
      'Ngày chuyển nhà: đếm thùng đồ, quét QR khi bốc lên/xuống';

  @override
  String get seedItemNamePlates =>
      'Biển tên trên chuông cửa/hộp thư, kiểm tra nhà có khiếm khuyết không';

  @override
  String get seedItemNotifyAddress =>
      'Thông báo địa chỉ mới cho chủ lao động, bảo hiểm y tế, ngân hàng';

  @override
  String get seedItemPackingSupplies =>
      'Mua thùng đồ, vật liệu đóng gói, nhãn; dọn dẹp loại bỏ đồ thừa';

  @override
  String get seedItemRegistration =>
      'Đăng ký thay đổi địa chỉ tại văn phòng công dân';

  @override
  String get seedItemRegistrationDesc =>
      'Thời hạn thông thường: 14 ngày sau khi chuyển vào — vui lòng kiểm tra tại địa phương.';

  @override
  String get seedItemStandingOrders =>
      'Kiểm tra lệnh chuyển khoản định kỳ và gói đăng ký về địa chỉ/chi phí mới';

  @override
  String get seedItemTerminateOld => 'Chấm dứt nhà cũ đúng thời hạn';

  @override
  String get seedItemTerminateOldDesc =>
      'Kiểm tra thời hạn trong hợp đồng thuê nhà của chính bạn.';

  @override
  String get seedItemUnpackInventory =>
      'Đã mở hết thùng đồ chưa? Xuất danh mục kiểm kê cho bảo hiểm đồ gia dụng';

  @override
  String get seedItemUtilities => 'Điện/gas: hủy đăng ký cũ, đăng ký mới';

  @override
  String get seedItemUtilitiesDesc =>
      'Ghi chỉ số công tơ vào ngày bàn giao (mô-đun Bàn giao).';

  @override
  String get seedKeyTypeBasement => 'Tầng hầm';

  @override
  String get seedKeyTypeFlat => 'Căn hộ';

  @override
  String get seedKeyTypeFrontDoor => 'Cửa chính tòa nhà';

  @override
  String get seedKeyTypeGarage => 'Ga-ra';

  @override
  String get seedKeyTypeMailbox => 'Hộp thư';

  @override
  String get seedKeyTypeOther => 'Khác';

  @override
  String get seedRoomBalcony => 'Ban công/Sân thượng';

  @override
  String get seedRoomBasement => 'Tầng hầm';

  @override
  String get seedRoomBathroom => 'Phòng tắm';

  @override
  String get seedRoomBedroom => 'Phòng ngủ';

  @override
  String get seedRoomGarage => 'Ga-ra/Chỗ đỗ xe';

  @override
  String get seedRoomHallway => 'Hành lang';

  @override
  String get seedRoomKidsRoom => 'Phòng trẻ em';

  @override
  String get seedRoomKitchen => 'Nhà bếp';

  @override
  String get seedRoomLivingRoom => 'Phòng khách';

  @override
  String get seedRoomOffice => 'Văn phòng';

  @override
  String get seedRoomStorage => 'Phòng kho';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Cài đặt';

  @override
  String get settingsBackupReminderSubtitle =>
      'Thông báo nếu chưa bao giờ tạo sao lưu hoặc đã hơn 30 ngày không tạo.';

  @override
  String get settingsBackupReminderTitle => 'Nhắc sao lưu trên màn hình chính';

  @override
  String get settingsBrowserOpenFailed =>
      'Không thể mở trình duyệt — vui lòng truy cập địa chỉ ở trên theo cách thủ công.';

  @override
  String get settingsCheckUpdates => 'Kiểm tra cập nhật';

  @override
  String get settingsCopyDiagnostics => 'Sao chép thông tin chẩn đoán';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Sao chép phiên bản ứng dụng và thông tin thiết bị vào bộ nhớ tạm. Không có gì được gửi tự động.';

  @override
  String get settingsDiagnosticsCopied => 'Đã sao chép thông tin chẩn đoán.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Bản dựng $buildString)\nPhiên bản lược đồ: $schemaString\nNền tảng: Android (ngoại tuyến)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Chặn hoàn toàn việc kiểm tra cập nhật: không có truy cập internet nào diễn ra — kể cả khi “Kiểm tra cập nhật”.';

  @override
  String get settingsForceOfflineTitle => 'Buộc chế độ ngoại tuyến';

  @override
  String get settingsInstalledVersion => 'Phiên bản đã cài đặt';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageHint =>
      'Ngôn ngữ của giao diện ứng dụng. “Ngôn ngữ hệ thống” dùng ngôn ngữ thiết bị của bạn nếu được hỗ trợ, nếu không sẽ dùng tiếng Anh.';

  @override
  String get settingsLanguageSystem => 'Ngôn ngữ hệ thống';

  @override
  String get settingsOpenReleasePage => 'Mở trang phát hành';

  @override
  String get settingsReminderLeadEmpty =>
      'Vui lòng nhập ít nhất một khoảng thời gian báo trước hợp lệ.';

  @override
  String get settingsReminderLeadHelper =>
      'Ví dụ “14,3” = 14 và 3 ngày trước thời hạn. Báo thức không chính xác được sử dụng (không phải báo thức chính xác); lời nhắc đến vào khoảng 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Vui lòng chỉ nhập số nguyên, cách nhau bằng dấu phẩy — chưa lưu.';

  @override
  String get settingsReminderLeadLabel =>
      'Thời gian báo trước nhắc nhở (ngày, cách nhau bằng dấu phẩy)';

  @override
  String get settingsReminderLeadSaved => 'Đã lưu thời gian báo trước.';

  @override
  String get settingsSectionAppearance => 'Hiển thị';

  @override
  String get settingsSectionDiagnostics => 'Chẩn đoán';

  @override
  String get settingsSectionPhotos => 'Ảnh';

  @override
  String get settingsSectionReminders => 'Lời nhắc';

  @override
  String get settingsSectionUpdates => 'Cập nhật';

  @override
  String get settingsStripExifSubtitle =>
      'Loại bỏ vị trí GPS, cùng những thứ khác, khỏi ảnh đã nhập. Có thể thay đổi cho từng ảnh trong hộp thoại nhập.';

  @override
  String get settingsStripExifTitle => 'Xóa dữ liệu EXIF khi nhập (mặc định)';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeSystem => 'Mặc định hệ thống';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Phiên bản $version đã có sẵn';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Phiên bản $version đã có sẵn.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Việc kiểm tra cập nhật bị chặn bởi chế độ ngoại tuyến bắt buộc.';

  @override
  String get settingsUpdateCheckFailed =>
      'Hiện không thể kiểm tra (không có mạng hoặc máy chủ không truy cập được) — ứng dụng tiếp tục hoạt động ngoại tuyến bình thường.';

  @override
  String get settingsUpdateInfoText =>
      'Ứng dụng hoạt động hoàn toàn ngoại tuyến. Chỉ việc kiểm tra cập nhật mới dùng internet: nó tải xuống một tệp phiên bản nhỏ và so sánh phiên bản — không có dữ liệu nào từ thiết bị của bạn được gửi đi. Bạn tự tải các bản cập nhật qua trang phát hành; ứng dụng không tự cài đặt gì.';

  @override
  String get settingsUpdateUpToDate => 'Bạn đang ở phiên bản mới nhất.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Bản dựng $buildString)';
  }

  @override
  String get signAnyway => 'Vẫn ký';

  @override
  String get signBackToCheck => 'Quay lại kiểm tra';

  @override
  String get signBothRequired =>
      'Cần cả hai chữ ký (vui lòng ký đúng cách, không chỉ chạm).';

  @override
  String get signChooseTitle => 'Chọn chữ ký';

  @override
  String get signClearSignature => 'Xóa chữ ký';

  @override
  String get signConfirmMessage =>
      'Sau khi ký, biên bản bị khóa và không thể thay đổi được nữa. Chuỗi băm được đóng băng. Sau đó việc sửa chữa chỉ có thể thực hiện dưới dạng phiên bản mới.';

  @override
  String get signConfirmTitle => 'Ký lần bàn giao?';

  @override
  String signCreatedOn(String date) {
    return 'Đã tạo vào $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Chữ ký “$name” sẽ bị xóa cùng các tệp của nó. Các PDF đã tạo vẫn không thay đổi.';
  }

  @override
  String get signDeleteTitle => 'Xóa chữ ký?';

  @override
  String get signDeleteTooltip => 'Xóa chữ ký';

  @override
  String get signDeleted => 'Đã xóa chữ ký.';

  @override
  String get signDisclaimerShort =>
      'Các chữ ký là chữ ký điện tử đơn giản và không phải là chữ ký điện tử đủ điều kiện theo eIDAS. Chuỗi băm giúp phát hiện các thay đổi sau này.';

  @override
  String get signDisclaimerTime =>
      'Lưu ý: thời gian lấy từ đồng hồ thiết bị và không chống giả mạo. Các chữ ký không phải là chữ ký điện tử đủ điều kiện theo eIDAS.';

  @override
  String get signDrawNew => 'Vẽ mới';

  @override
  String get signDrawNewEllipsis => 'Vẽ mới …';

  @override
  String get signDrawTitle => 'Vẽ chữ ký';

  @override
  String get signEmptyOrTooShort => 'Chữ ký trống hoặc quá ngắn.';

  @override
  String get signEmptyText =>
      'Chưa lưu chữ ký nào.\nHãy vẽ một chữ ký và dùng nó bao nhiêu lần tùy thích để nhúng vào PDF.';

  @override
  String get signFileMissing => 'Thiếu tệp!';

  @override
  String get signImageNote =>
      'Chữ ký được chèn dưới dạng hình ảnh. Đây không phải là chữ ký số (mật mã).';

  @override
  String get signIncompleteText =>
      'Các điểm này vẫn còn thiếu. Bạn có thể quay lại kiểm tra ngay bây giờ hoặc cố ý vẫn ký.';

  @override
  String get signIncompleteTitle => 'Biên bản vẫn chưa đầy đủ';

  @override
  String get signInfoBody =>
      'Vẽ một lần, đặt lên các trang PDF bao nhiêu lần tùy thích. Chỉ bản vẽ nét (trong suốt) được lưu — đây không phải là chữ ký điện tử đủ điều kiện theo eIDAS.';

  @override
  String get signInfoTitle => 'Chữ ký đã lưu dùng để làm gì?';

  @override
  String get signIntro =>
      'Cả hai bên ký trực tiếp trên thiết bị. Sau đó chuỗi băm được tính và lần bàn giao bị khóa.';

  @override
  String signLandlordSignature(String name) {
    return 'Chữ ký của chủ nhà ($name)';
  }

  @override
  String get signNameHint => 'ví dụ Tên của tôi';

  @override
  String get signNameLabel => 'Tên của chữ ký';

  @override
  String get signNameRequired => 'Vui lòng nhập tên cho chữ ký.';

  @override
  String get signNavSubtitleSigned => 'Kiểm tra chữ ký và chuỗi băm';

  @override
  String get signNavSubtitleUnsigned =>
      'Người thuê nhà và chủ nhà ký, đóng băng chuỗi băm';

  @override
  String get signNoneYetLong =>
      'Chưa có chữ ký đã lưu — trước tiên hãy tạo một cái trong “Chữ ký đã lưu”.';

  @override
  String get signNoneYetShort =>
      'Chưa lưu chữ ký nào — trước tiên hãy tạo một cái.';

  @override
  String get signNowButton => 'Ký ngay và khóa';

  @override
  String get signPadLabel => 'Chữ ký';

  @override
  String get signPlaceTitle => 'Đặt chữ ký';

  @override
  String get signRenderFailed => 'Không thể kết xuất chữ ký.';

  @override
  String get signSaved => 'Đã lưu chữ ký.';

  @override
  String get signSavedFile => 'Đã lưu chữ ký (tệp SVG)';

  @override
  String get signSavedTitle => 'Chữ ký đã lưu';

  @override
  String get signSignedSubtitle => 'Lần bàn giao này đã bị khóa.';

  @override
  String get signSignedTitle => 'Đã ký';

  @override
  String get signSigningButton => 'Đang ký …';

  @override
  String get signSuccess => 'Đã ký và khóa lần bàn giao.';

  @override
  String signTenantSignature(String name) {
    return 'Chữ ký của người thuê nhà ($name)';
  }

  @override
  String get signTitle => 'Ký';

  @override
  String get signUndoStroke => 'Hoàn tác nét cuối cùng';

  @override
  String get signViewTitle => 'Xem chữ ký';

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
      other: '$charsString ký tự',
      one: '1 ký tự',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString từ',
      one: '1 từ',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString dòng',
      one: '1 dòng',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 ký tự';

  @override
  String storageDeleteExportMessage(String name) {
    return '“$name” sẽ bị xóa vĩnh viễn.';
  }

  @override
  String get storageDeleteExportTitle => 'Xóa bản xuất?';

  @override
  String get storageDeleteExportTooltip => 'Xóa bản xuất';

  @override
  String storageDeleteFileMessage(String path) {
    return '“$path” sẽ bị xóa vĩnh viễn. Việc này không thể hoàn tác.';
  }

  @override
  String get storageDeleteFileTitle => 'Xóa tệp?';

  @override
  String get storageDeleteFileTooltip => 'Xóa tệp';

  @override
  String get storageEmptyReport => 'Không có báo cáo.';

  @override
  String get storageExportsSection => 'Các bản xuất';

  @override
  String get storageHealthSubtitle =>
      'Kiểm tra mở rộng: cơ sở dữ liệu, chỉ mục tìm kiếm, tệp, chuỗi băm, quyền, trạng thái cập nhật và ngoại tuyến. Chỉ đọc; sửa chữa chỉ khi có hành động rõ ràng.';

  @override
  String get storageIntegrityError => 'Tính toàn vẹn cơ sở dữ liệu: LỖI';

  @override
  String get storageIntegrityNote =>
      'Được kiểm tra bằng PRAGMA integrity_check. Nếu có lỗi, vui lòng khôi phục bản sao lưu từ một tệp nguyên vẹn.';

  @override
  String get storageIntegrityOk => 'Tính toàn vẹn cơ sở dữ liệu: ổn';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tệp phương tiện',
      one: '1 tệp phương tiện',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Không có tệp xuất nào.';

  @override
  String get storageNoOrphans => 'Không tìm thấy tệp mồ côi nào.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tệp không có tham chiếu',
      one: '1 tệp không có tham chiếu',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Các tệp này không còn được mục nào sử dụng nữa. Việc xóa là vĩnh viễn.';

  @override
  String get storageOrphansSection =>
      'Tệp phương tiện không có tham chiếu (mồ côi)';

  @override
  String get storageTitle => 'Bộ nhớ & Tính toàn vẹn';

  @override
  String storageTotalSize(String size) {
    return 'Tổng dung lượng: $size';
  }

  @override
  String get subAddTitle => 'Thêm gói đăng ký';

  @override
  String get subAmountLabel => 'Số tiền';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/tháng)';
  }

  @override
  String get subBillingLabel => 'Thanh toán';

  @override
  String subCancelBySuffix(String date) {
    return '\nChấm dứt trước: $date';
  }

  @override
  String get subCycleHalfyearly => 'nửa năm một lần';

  @override
  String get subCycleMonthly => 'hằng tháng';

  @override
  String get subCycleQuarterly => 'hằng quý';

  @override
  String get subCycleWeekly => 'hằng tuần';

  @override
  String get subCycleYearly => 'hằng năm';

  @override
  String get subDeadlinePassedSuffix => ' — thời hạn đã qua!';

  @override
  String subDeleteMessage(String title) {
    return 'Gói đăng ký “$title” sẽ bị xóa.';
  }

  @override
  String get subDeleteTitle => 'Xóa gói đăng ký?';

  @override
  String get subEditTitle => 'Chỉnh sửa gói đăng ký';

  @override
  String get subEmpty =>
      'Chưa ghi gói đăng ký hoặc hợp đồng nào.\nHãy nhập các hợp đồng đang chạy của bạn để theo dõi chi phí hằng tháng và hằng năm cũng như thời hạn báo trước chấm dứt.';

  @override
  String get subFab => 'Gói đăng ký';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Gói đăng ký “$title” sẽ được đánh dấu là đã chấm dứt và không còn tính vào gánh nặng hằng tháng.';
  }

  @override
  String get subMarkCancelledTitle => 'Đánh dấu là đã chấm dứt?';

  @override
  String get subMarkCancelledTooltip => 'Đánh dấu là đã chấm dứt';

  @override
  String get subMonthlyTotalTitle =>
      'Gánh nặng hằng tháng của tất cả gói đăng ký';

  @override
  String get subNextRenewalLabel => 'Lần gia hạn tiếp theo / kết thúc hợp đồng';

  @override
  String get subNotFound => 'Không tìm thấy gói đăng ký.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Chấm dứt chậm nhất vào: $deadline (gia hạn: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '“Chấm dứt trước” = gia hạn trừ đi thời hạn báo trước.';

  @override
  String subPerYear(String amount) {
    return 'mỗi năm: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Dự báo: $monthly mỗi tháng · $yearly mỗi năm';
  }

  @override
  String get subProviderLabel => 'Nhà cung cấp';

  @override
  String subRenewalSuffix(String date) {
    return '\nGia hạn: $date';
  }

  @override
  String get subTitle => 'Gói đăng ký & Hợp đồng';

  @override
  String get termAidCatAll => 'Tất cả';

  @override
  String get termAidCatBehoerde => 'Cơ quan & Giấy tờ chứng minh';

  @override
  String get termAidCatGeld => 'Tiền bạc & Tiền đặt cọc';

  @override
  String get termAidCatUebergabe => 'Bàn giao';

  @override
  String get termAidCatUmzug => 'Chuyển nhà & Hậu cần';

  @override
  String get termAidCatVertrag => 'Hợp đồng & Chấm dứt';

  @override
  String get termAidDisclaimer =>
      'Định hướng ngắn gọn cho đời sống hằng ngày — không phải tư vấn pháp lý.';

  @override
  String get termAidEntrySubtitle =>
      'Thuật ngữ chuyên môn tiếng Đức được dịch và giải thích ngắn gọn';

  @override
  String get termAidExplanationLabel => 'Giải thích bằng tiếng Đức';

  @override
  String get termAidGermanLabel => 'Thuật ngữ tiếng Đức';

  @override
  String get termAidIntro =>
      'Các thuật ngữ chuyên môn tiếng Đức liên quan đến thuê nhà và chuyển nhà — được dịch và giải thích ngắn gọn, để bạn có thể phân loại đúng thư từ, hợp đồng và tài liệu.';

  @override
  String get termAidNoResults => 'Không tìm thấy thuật ngữ nào.';

  @override
  String get termAidSearchHint => 'Tìm thuật ngữ …';

  @override
  String get termAidTitle => 'Trợ giúp thuật ngữ tiếng Đức';

  @override
  String tplAddEntry(String label) {
    return '$label: Thêm mục';
  }

  @override
  String get tplAddItem => 'Thêm hạng mục';

  @override
  String get tplAlignCenter => 'Căn giữa';

  @override
  String get tplAlignLeft => 'Căn trái';

  @override
  String get tplApply => 'Áp dụng';

  @override
  String get tplChangeDesign => 'Đổi thiết kế';

  @override
  String get tplChoosePhoto => 'Chọn ảnh';

  @override
  String get tplContinueToForm => 'Tiếp tục đến biểu mẫu';

  @override
  String get tplContinueToText => 'Tiếp tục đến văn bản';

  @override
  String get tplCreatePdf => 'Tạo PDF';

  @override
  String get tplCustomRateHint => 'ví dụ 8,5';

  @override
  String get tplCustomRateLabel => 'Mức riêng (theo phần trăm)';

  @override
  String get tplDesignIntro =>
      'Trước tiên hãy chọn một thiết kế. Bạn có thể đổi nó sau với cùng dữ liệu.';

  @override
  String get tplDocumentGone => 'Tài liệu này không còn tồn tại.';

  @override
  String get tplDocumentNotFound => 'Không tìm thấy tài liệu';

  @override
  String get tplDocumentTextLabel =>
      'Văn bản tài liệu (có thể chỉnh sửa tự do)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Mục $numberString';
  }

  @override
  String get tplExport => 'Xuất';

  @override
  String get tplExportCancelled => 'Đã hủy xuất.';

  @override
  String get tplFillAtLeastOneItem => 'Vui lòng điền ít nhất một hạng mục.';

  @override
  String tplFillField(String label) {
    return 'Vui lòng điền “$label”.';
  }

  @override
  String get tplFullTextNote => 'Văn bản đầy đủ luôn được đưa vào PDF.';

  @override
  String get tplItemDescription => 'Mô tả';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Hạng mục $numberString';
  }

  @override
  String get tplItemQuantity => 'Số lượng';

  @override
  String get tplItemUnitPrice => 'Đơn giá';

  @override
  String get tplItems => 'Các hạng mục';

  @override
  String get tplPdfSaved => 'Đã lưu PDF.';

  @override
  String get tplPdfSavedToVault => 'Đã lưu PDF vào két sắt.';

  @override
  String get tplPdfShared => 'Đã chia sẻ PDF.';

  @override
  String get tplPhotoTaken => 'Đã nhận ảnh.';

  @override
  String get tplRemoveEntry => 'Xóa mục';

  @override
  String get tplRemoveItem => 'Xóa hạng mục';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Thiếu trường bắt buộc: $label';
  }

  @override
  String get tplReset => 'Đặt lại';

  @override
  String get tplSaveToVault => 'Lưu vào két sắt';

  @override
  String get tplSaveToVaultAgain => 'Lưu lại vào két sắt';

  @override
  String get tplSavedInVaultBanner => 'PDF này đã được lưu trong két sắt.';

  @override
  String get tplShare => 'Chia sẻ';

  @override
  String get tplSmallBusinessNote =>
      'Doanh nghiệp nhỏ (§ 19 UStG): không có thuế GTGT.';

  @override
  String get tplStepDesign => 'Thiết kế';

  @override
  String get tplStepForm => 'Biểu mẫu';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Bước $stepString / $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Văn bản';

  @override
  String tplTotalsGross(String gross) {
    return 'Tổng: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Thuần $net · Thuế GTGT $vat';
  }

  @override
  String get tplTypoAccentColor => 'Màu nhấn/dải tiêu đề';

  @override
  String get tplTypoBodyText => 'Văn bản nội dung';

  @override
  String get tplTypoBodyWeight => 'Độ đậm của văn bản';

  @override
  String get tplTypoCustomColorLabel => 'Màu riêng (Hex, ví dụ 37474F)';

  @override
  String get tplTypoDefault => 'Mặc định';

  @override
  String tplTypoDesignNote(String name) {
    return 'Thiết kế: $name — các thay đổi được lưu cùng bản nháp.';
  }

  @override
  String get tplTypoFontFamily => 'Họ phông chữ';

  @override
  String get tplTypoFontSizeTotal => 'Cỡ chữ tổng thể';

  @override
  String get tplTypoHeaderAlign => 'Căn lề phần đầu';

  @override
  String get tplTypoHeadingLetterSpacing => 'Khoảng cách chữ của tiêu đề';

  @override
  String get tplTypoHeadingWeight => 'Độ đậm của tiêu đề';

  @override
  String get tplTypoHeadings => 'Tiêu đề';

  @override
  String get tplTypoLineSpacing => 'Khoảng cách dòng';

  @override
  String get tplTypoOverflowWarning =>
      'Lưu ý: Cỡ đã chọn rất lớn. Các đoạn dài do đó có thể tràn sang các trang khác hoặc tràn trong các bố cục cố định (thanh bên/dải tiêu đề) — bản xem trước hiển thị kết quả không thay đổi.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Màu chữ';

  @override
  String get tplTypography => 'Kiểu chữ';

  @override
  String get tplWeightBold => 'Đậm';

  @override
  String get tplWeightLight => 'Nhẹ';

  @override
  String get tplWeightMedium => 'Trung bình';

  @override
  String get tplWeightRegular => 'Thường';

  @override
  String get tplWeightThin => 'Mỏng';

  @override
  String get unitDays => 'Ngày';

  @override
  String get unitMonths => 'Tháng';

  @override
  String get unitWeeks => 'Tuần';

  @override
  String get vaultCategoryContract => 'Hợp đồng';

  @override
  String get vaultCategoryIdCopy => 'Giấy tờ tùy thân/Bản sao';

  @override
  String get vaultCategoryInsurance => 'Bảo hiểm';

  @override
  String get vaultCategoryInvoice => 'Hóa đơn';

  @override
  String get vaultCategoryOther => 'Khác';

  @override
  String get vaultCategoryWarranty => 'Bảo hành';

  @override
  String get vaultCreateImportFile => 'Nhập tệp';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Đưa một tệp hiện có (PDF, hình ảnh, văn bản …) vào két sắt';

  @override
  String get vaultCreateNewTextDoc => 'Tài liệu văn bản mới';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Viết trong trình soạn thảo — với định dạng, bảng và hình ảnh, có thể chỉnh sửa lại bất cứ lúc nào';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · chấm dứt trước $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · kết thúc $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · lời nhắc bật';

  @override
  String get vaultDocumentFab => 'Tài liệu';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Dữ liệu khẩn cấp dưới dạng PDF có thể in';

  @override
  String get vaultEmptyCategory => 'Không có tài liệu trong danh mục này.';

  @override
  String get vaultEmptyDocuments =>
      'Chưa có tài liệu nào trong két sắt.\nTài liệu được nhập qua chọn tệp và ở trên thiết bị.';

  @override
  String get vaultFilterAll => 'Tất cả';

  @override
  String get vaultNotes => 'Ghi chú';

  @override
  String get vaultNotificationsNotAllowed =>
      'Thông báo không được phép — thời hạn vẫn hiển thị trong ứng dụng, nhưng sẽ không có lời nhắc nào đến.';

  @override
  String get vaultPdfToolsTile => 'Công cụ PDF';

  @override
  String get vaultPdfToolsTileSubtitle => 'Gộp, nén, nhúng chữ ký, che thật sự';

  @override
  String get vaultSaving => 'Đang lưu …';

  @override
  String get vaultShare => 'Chia sẻ';

  @override
  String get vaultStatus => 'Trạng thái';

  @override
  String get vaultSubsTileSubtitle =>
      'Chi phí hằng tháng/hằng năm và thời hạn báo trước chấm dứt';

  @override
  String get vaultTitle => 'Két sắt & Thời hạn';

  @override
  String get vaultTitleRequired => 'Vui lòng nhập tiêu đề';

  @override
  String get vaultUnitLabel => 'Đơn vị';

  @override
  String get csvAddColumn => 'Thêm cột';

  @override
  String get csvAddRow => 'Thêm hàng';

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

    return 'Ô $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Xóa cột';

  @override
  String get csvDeleteRow => 'Xóa hàng';

  @override
  String get csvEditorTitle => 'Trình chỉnh sửa bảng';

  @override
  String get csvExportCsv => 'Xuất dưới dạng CSV';

  @override
  String get csvExportPdf => 'Xuất dưới dạng PDF';

  @override
  String get csvFilterHint => 'Bộ lọc (lọc hàng)';

  @override
  String get csvFormulaHint =>
      'Lưu ý: Nội dung bắt đầu bằng =, +, - hoặc @ sẽ được trung hòa dưới dạng văn bản khi xuất.';

  @override
  String get csvFormulaWarning =>
      'Một số ô bắt đầu bằng =, +, - hoặc @. Khi lưu và xuất, chúng được trung hòa dưới dạng văn bản để các chương trình bảng tính không thực thi chúng dưới dạng công thức.';

  @override
  String get csvFormulaWarningTitle => 'Bảo vệ công thức đang bật';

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

    return 'Dấu phân cách: $delimiter · Mã hóa: $encoding · $rowsString hàng · $colsString cột';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bản xem trước bị giới hạn ở $countString hàng đầu tiên.';
  }

  @override
  String get csvSortAsc => 'Sắp xếp tăng dần';

  @override
  String get csvSortDesc => 'Sắp xếp giảm dần';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Bảng có $cellsString ô — trình chỉnh sửa hỗ trợ tối đa $maxString ô.';
  }

  @override
  String get docEditRaw => 'Chỉnh sửa văn bản thô';

  @override
  String get docFind => 'Tìm kiếm';

  @override
  String get docFindHint => 'Văn bản tìm kiếm';

  @override
  String get docFindNext => 'Tiếp theo';

  @override
  String get docFindPrevious => 'Trước đó';

  @override
  String get docNoMatches => 'Không có kết quả phù hợp';

  @override
  String get docReplace => 'Thay thế';

  @override
  String get docReplaceAll => 'Thay thế tất cả';

  @override
  String get docReplaceHint => 'Nội dung thay thế';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Đã thực hiện $countString lần thay thế.';
  }

  @override
  String get docxStructExportDocx => 'Xuất dưới dạng DOCX';

  @override
  String get docxStructExportPdf => 'Xuất dưới dạng PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Tiêu đề $levelString';
  }

  @override
  String get docxStructHint =>
      'Chạm vào một khối để chỉnh sửa văn bản của nó. Định dạng và hình ảnh được giữ nguyên.';

  @override
  String get docxStructListItem => 'Mục danh sách';

  @override
  String get docxStructParagraph => 'Đoạn văn';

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

    return 'Bảng ($rowsString hàng, $colsString cột)';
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

    return 'Ô $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Trình chỉnh sửa cấu trúc';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tài liệu có $paragraphsString đoạn văn — trình chỉnh sửa cấu trúc hỗ trợ tối đa $maxString đoạn văn.';
  }

  @override
  String get errCsvUnclosedQuote => 'Tệp CSV chứa dấu ngoặc kép chưa đóng.';

  @override
  String get errTextOddUtf16Length =>
      'Tệp văn bản bị hỏng (số byte lẻ đối với UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Một mục trong tệp lưu trữ quá lớn.';

  @override
  String get errZipInvalid => 'Tệp lưu trữ không phải là ZIP hợp lệ.';

  @override
  String get errZipSuspiciousRatio =>
      'Tệp lưu trữ có tỷ lệ nén đáng ngờ và đã bị từ chối.';

  @override
  String get errZipTooLarge => 'Tệp lưu trữ nhìn chung quá lớn.';

  @override
  String get errZipTooManyEntries => 'Tệp lưu trữ chứa quá nhiều mục.';

  @override
  String get errZipUnsafeName =>
      'Tệp lưu trữ chứa tên tệp không an toàn và đã bị từ chối.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Mã hóa: $encoding · Kết thúc dòng: $lineEnding · Phiên bản $versionString';
  }

  @override
  String get extDocImportedLabel => 'Đã nhập';

  @override
  String get extDocLegacyFormat =>
      'Định dạng cũ này (.doc/.odt) chỉ có thể lưu trữ và chia sẻ. Để chỉnh sửa, hãy chuyển đổi nó sang định dạng hiện đại trước (ví dụ: DOCX).';

  @override
  String get extDocLegacyTitle => 'Định dạng cũ — chỉ xem';

  @override
  String get extDocOpenEditor => 'Mở trong trình chỉnh sửa (giữ nguyên mã hóa)';

  @override
  String get extDocProvenanceTitle => 'Nguồn gốc';

  @override
  String get extDocReadFailed => 'Không thể đọc tệp.';

  @override
  String get extDocRedo => 'Làm lại';

  @override
  String get extDocSaveBackFailed =>
      'Lưu trở lại bản gốc thất bại — bản sao trong két sắt đã được lưu.';

  @override
  String get extDocSaveBackNoGrant =>
      'Không có quyền ghi vào bản gốc — bản sao trong két sắt đã được lưu.';

  @override
  String get extDocSaveToOriginal => 'Lưu vào bản gốc';

  @override
  String get extDocSavedToOriginal => 'Đã lưu vào bản gốc và két sắt.';

  @override
  String get extDocTooLarge => 'Tệp quá lớn để mở.';

  @override
  String get extDocTooLargeForEditor => 'Tệp quá lớn đối với trình chỉnh sửa.';

  @override
  String get extDocUndo => 'Hoàn tác';

  @override
  String get extDocUnsupported =>
      'Định dạng này chỉ có thể lưu trữ và chia sẻ.';

  @override
  String get extDocVersionLabel => 'Phiên bản';
}
