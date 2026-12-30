// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get add => 'Add';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' For $countString handover(s), no component hashes are available (legacy data) — only the overall result of the chain applies there.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Deviating component(s): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Handover $label ($id): chain does NOT match.';
  }

  @override
  String get auditChainNone =>
      'No signed handovers available — nothing to check.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'All $totalString signed handover(s) verified (chain hash and, where available, component hashes match).';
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

    return '$okString of $totalString signed handover(s) verified, $failuresString with deviation/error. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString signed handover(s) available, but verification was not available in this context.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Handover $id: verification failed ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'The integrity check could not be carried out ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Additionally $countString foreign key violation(s) (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check returned no result.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: “ok” (literally). PRAGMA foreign_key_check: no violations. Schema version $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Please restore a backup from an intact file.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check reported: $violations';
  }

  @override
  String get auditFilesClean => 'No orphaned and no missing files.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString database entry/entries with no file (missing): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString orphaned file(s) with no database entry. ';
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

    return '$onDiskString file(s) in the media folder, $referencedString referenced paths, $thumbnailsString thumbnail(s) (derived, with no own reference). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString index row(s) refer to records that no longer exist (outdated search results possible).';
  }

  @override
  String get auditFtsIntegrityError =>
      'The FTS5 command “integrity-check” reported an error.';

  @override
  String get auditFtsIntegrityOk =>
      'The FTS5 command “integrity-check” ran successfully (internal index structure OK).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'The FTS5 command “integrity-check” is not supported by the bundled SQLite version — instead, the reference comparison below was checked.';

  @override
  String get auditFtsMissing =>
      'The FTS5 table “search_index” does not exist — full-text search falls back to the slower LIKE search.';

  @override
  String get auditFtsNoDangling => 'No index rows refer to deleted records.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Index rows: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'All $totalString files with a stored hash were checked (no sampling reduction necessary).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString file(s) do NOT match the stored hash or are missing: $list';
  }

  @override
  String get auditHashesNone =>
      'No files with a stored SHA-256 available — nothing to check.';

  @override
  String get auditHashesOkSuffix => 'All checked hashes match.';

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

    return 'Sample of $checkedString files (of $totalString files with a stored hash; limited to $limitString for performance reasons, selection in path order — the remaining $restString files were not part of the sample).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '“Force offline mode” is ON: the update check is completely blocked; no internet access takes place at all.';

  @override
  String get auditOfflineNotForced =>
      '“Force offline mode” is OFF: the app\'s only network use remains the optional update check; all functions work offline.';

  @override
  String get auditPermBootPurpose =>
      'Reschedule reminders after device restart.';

  @override
  String get auditPermCameraPurpose => 'QR scan and photos in the app.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString permissions are declared in the manifest. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Only for the update check (small version file).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Cannot be checked individually at runtime (no mechanism available) — only declared.';

  @override
  String get auditPermNotificationsPurpose => 'Local reminders of deadlines.';

  @override
  String get auditPermRuntimeDenied => 'Runtime status: NOT granted.';

  @override
  String get auditPermRuntimeGranted => 'Runtime status: granted.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Runtime status cannot be queried here.';

  @override
  String get auditPermRuntimeUnknown => 'Runtime status cannot be determined.';

  @override
  String get auditPermVibratePurpose => 'Vibration for notifications.';

  @override
  String get auditReasonHashDiffers => 'Hash differs';

  @override
  String get auditReasonMissing => 'File missing';

  @override
  String get auditReasonUnreadable => 'not readable';

  @override
  String get auditSourceDefectPhoto => 'Defect photo';

  @override
  String get auditSourceMeterPhoto => 'Meter photo';

  @override
  String get auditSourceMoveCasePhoto => 'Returns/damage photo';

  @override
  String get auditSourceSignature => 'Stored signature (SVG)';

  @override
  String get auditSourceVaultDocument => 'Vault document';

  @override
  String get auditTitleDbIntegrity => 'Database integrity';

  @override
  String get auditTitleFileHashes => 'File hashes (SHA-256)';

  @override
  String get auditTitleFiles => 'File comparison';

  @override
  String get auditTitleFts => 'Search index (FTS5)';

  @override
  String get auditTitleHashChain => 'Hash chain of signed handovers';

  @override
  String get auditTitleOfflineMode => 'Offline mode';

  @override
  String get auditTitlePermissions => 'Permissions';

  @override
  String get auditTitleUpdateCheck => 'Last update check';

  @override
  String get auditUpdateNotStored =>
      'Not stored: the app currently does not permanently store the time and result of the update check — the result is only visible during the current session in Settings (“Check for updates”). An earlier time therefore honestly cannot be shown.';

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
      other: '$countString records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Please confirm below: password lost = backup lost.';

  @override
  String get backupContinue => 'Continue';

  @override
  String get backupContinueWithout => 'Continue without';

  @override
  String get backupCreateFull => 'Create encrypted full backup';

  @override
  String get backupCreatePartial => 'Create encrypted partial backup';

  @override
  String get backupEnterPasswordFirst =>
      'Please enter the backup password first.';

  @override
  String get backupExportCancelled =>
      'Backup is in the app folder (export cancelled).';

  @override
  String get backupFailed => 'Backup failed';

  @override
  String get backupFreeSpaceNote =>
      'Before creating it, please check that there is enough free space at the destination — free space cannot be reliably queried from within the app.';

  @override
  String get backupFromNewerVersion =>
      'This backup comes from a newer app version. Please update the app first — nothing has been changed.';

  @override
  String get backupFullSelectionNote =>
      'All areas selected: a full backup will be created.';

  @override
  String get backupLoadingOverview => 'Reading inventory …';

  @override
  String get backupLossCheckbox =>
      'I understand: if I lose the password, the backup is lost for good.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor does not store anything on servers. The encrypted backup is the only safeguard. Without the password, nobody can open the backup — not even support. Password lost = backup lost.';

  @override
  String get backupNoCloudTitle => 'No cloud backup';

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

    return '$area: $recordsString records, $mediaString media files ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Database: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Estimated storage required for the selection: $size (estimate)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Estimated storage required for the selection: $size (estimate, upper limit — a partial backup is usually smaller)';
  }

  @override
  String get backupOverviewLoadFailed => 'Overview could not be loaded';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'App version $appVersion · Database schema $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'The areas $areas were restored from the backup. All other areas are unchanged. There is no need to restart the app.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Partial restore completed';

  @override
  String get backupPartialSelectionNote =>
      'Partial backup: only the selected areas go into the backup; when restoring, all other areas remain unchanged.';

  @override
  String get backupPasswordLabel => 'Backup password (min. 10 characters)';

  @override
  String get backupPasswordRepeatLabel => 'Repeat password';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Password strength: $strengthString of 4';
  }

  @override
  String get backupPasswordsMismatch => 'The passwords do not match.';

  @override
  String get backupPickFile => 'Choose backup file and view preview';

  @override
  String get backupRestoreAborted =>
      'Restore cancelled — nothing has been changed.';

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

    return 'Moves: $movesString, Documents: $documentsString, Media files: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Your existing data was not replaced.';

  @override
  String get backupRestoreDoneMessage =>
      'Please now close the app completely and restart it so that the restored database is opened.';

  @override
  String get backupRestoreDoneTitle => 'Restore completed';

  @override
  String get backupRestoreFullNote =>
      'Your current data will first be saved in the app folder and then replaced by the backup. ';

  @override
  String get backupRestoreFullTitle => 'Restore backup?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Created on $createdAt\nApp version $appVersion, Schema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Note: continuing without a safety copy.';

  @override
  String get backupRestoreOperation => 'Restore';

  @override
  String get backupRestorePartialNote =>
      'Only the areas included will be replaced; all other data remains unchanged. ';

  @override
  String get backupRestorePartialTitle => 'Restore partial backup?';

  @override
  String get backupRestorePasswordLabel => 'Password for the backup';

  @override
  String get backupRestoreSafetyOffer =>
      'Beforehand, a safety backup of your current inventory will be offered.';

  @override
  String get backupRestoreScopeFull => 'Full backup';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Scope: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Partial backup ($areas)';
  }

  @override
  String get backupRestoreSection => 'Restore backup';

  @override
  String get backupSafetyCreated =>
      'A safety backup of your current inventory was created in the app folder.';

  @override
  String get backupSafetyPasswordLabel => 'Password for the safety backup';

  @override
  String get backupSafetyText =>
      'Before restoring, your current inventory can be saved as a separate full backup (file name containing “sicherheit”). This allows the restore to be undone.';

  @override
  String get backupSafetyTitle => 'Create safety backup?';

  @override
  String get backupSaveAndContinue => 'Save & continue';

  @override
  String get backupSaved =>
      'Backup saved. Keep the file and password separately and in a safe place.';

  @override
  String get backupSelectAreaRequired => 'Please select at least one area.';

  @override
  String get backupShared => 'Backup was shared.';

  @override
  String get backupSignatureNote =>
      'Note on signing: the app itself cannot reliably tell whether this installation is a test version or a regularly signed version. If this installation is still a test version, a later regularly signed version cannot simply be installed over it — in that case, first create a backup, uninstall the old version and restore the backup in the new version.';

  @override
  String get backupStep1Overview => 'Step 1: Overview';

  @override
  String get backupStep2Areas => 'Step 2: Choose areas';

  @override
  String get backupStep3Password => 'Step 3: Password';

  @override
  String get backupStep4Create => 'Step 4: Create & export';

  @override
  String get backupTitle => 'Backup & Restore';

  @override
  String get backupUnderstood => 'Understood';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Wrong password or file damaged — nothing has been changed.';

  @override
  String get boxAddItem => 'Add item';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString items',
      one: '1 item',
    );
    return 'The box will be permanently deleted with $_temp0. The box number will not be reused.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Delete box $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Delete box';

  @override
  String get boxHistoryEmpty => 'No status changes logged yet.';

  @override
  String get boxHistoryError => 'History could not be loaded.';

  @override
  String get boxHistoryLoading => 'Loading history …';

  @override
  String boxItemDeleteMessage(String name) {
    return '“$name” will be removed from the box.';
  }

  @override
  String get boxItemDeleteTitle => 'Delete item?';

  @override
  String get boxItemDeleteTooltip => 'Delete item';

  @override
  String boxItemDisassembly(String note) {
    return '\nDisassembly: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Disassembly (optional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nDoor width: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Door width (cm, optional)';

  @override
  String get boxItemEditTitle => 'Edit item';

  @override
  String get boxItemEditTooltip => 'Edit item';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Estimated value: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Status history';

  @override
  String get boxItemNameLabel => 'Name *';

  @override
  String get boxItemNotesLabel => 'Note';

  @override
  String get boxItemQuantityLabel => 'Quantity';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Quantity: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nStairwell/access: $note';
  }

  @override
  String get boxItemStairsLabel => 'Stairwell / access (optional)';

  @override
  String get boxItemStatusDamaged => 'damaged';

  @override
  String get boxItemStatusMissing => 'missing';

  @override
  String get boxItemStatusPacked => 'packed';

  @override
  String get boxItemStatusUnpacked => 'unpacked';

  @override
  String get boxItemValueLabel => 'Estimated value (optional)';

  @override
  String get boxItemsEmpty => 'No items in this box yet.';

  @override
  String get boxItemsTotalLabel => 'Total of estimated values';

  @override
  String get boxLabelField => 'Label';

  @override
  String get boxNotFound => 'Box not found.';

  @override
  String get boxNotesField => 'Notes';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Box $numberString';
  }

  @override
  String get boxOpenFirst => 'Open first';

  @override
  String get boxOpenFirstHint =>
      'This box is needed first at the destination (badge in the box list).';

  @override
  String get boxRoomField => 'Destination room';

  @override
  String get boxSaveButton => 'Save box';

  @override
  String get boxSavedMessage => 'Box saved.';

  @override
  String get boxSectionItems => 'Items';

  @override
  String get boxSegPacking => 'Packing';

  @override
  String get boxSegSealed => 'Sealed';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Unpacked';

  @override
  String get boxStatusHistoryTitle => 'Status history of the box';

  @override
  String get boxStatusPacking => 'being packed';

  @override
  String get boxStatusSealed => 'sealed';

  @override
  String get boxStatusTransit => 'in transit';

  @override
  String get boxStatusUnpacked => 'unpacked';

  @override
  String boxTargetPrefix(String room) {
    return 'Destination: $room';
  }

  @override
  String get boxTitle => 'Box';

  @override
  String get boxesAddLabel => 'Box';

  @override
  String get boxesEmpty =>
      'No boxes yet. Create the first box — the number and QR code are assigned automatically.';

  @override
  String get boxesNoOpenFirst =>
      'No open-first boxes marked. The marking is set in the box.';

  @override
  String get boxesOnlyOpenFirst => 'Only open-first boxes';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString of $totalString boxes';
  }

  @override
  String get boxesOpenFirstHint =>
      'Show boxes that are opened first at the destination';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString of $totalString boxes packed';
  }

  @override
  String get boxesPackingProgressTitle => 'Packing rate per destination room';

  @override
  String get boxesTitle => 'Boxes';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelPkgCreateAction => 'Create';

  @override
  String get cancelPkgCreateTitle => 'Create termination package';

  @override
  String get cancelPkgDeleteMessage =>
      'The package will be deleted with its proof of dispatch. Contract and termination draft remain intact.';

  @override
  String get cancelPkgDeleteTitle => 'Delete termination package?';

  @override
  String get cancelPkgDraftDeleted => 'Draft was deleted';

  @override
  String get cancelPkgEditTitle => 'Edit termination package';

  @override
  String get cancelPkgEmpty => 'No termination package for this contract yet.';

  @override
  String get cancelPkgFab => 'Package';

  @override
  String cancelPkgForTitle(String title) {
    return 'For: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Go to Templates';

  @override
  String get cancelPkgIntro =>
      'The app sends nothing. The package only documents your own dispatch of the termination — draft, dispatch method, date and tracking number in one place.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Termination: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Dispatch: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Tracking number: $number';
  }

  @override
  String get cancelPkgLoadFailed => 'Termination packages could not be loaded';

  @override
  String get cancelPkgNewTemplateAction =>
      'Create new termination in Templates';

  @override
  String get cancelPkgNoDraft =>
      'No termination draft available yet. First create a termination in Templates — the package can also be created without a draft and linked later.';

  @override
  String get cancelPkgNoSendNote =>
      'The app does not send the termination — the package only documents your own dispatch.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (other template)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Dispatch date';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' on $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Email';

  @override
  String get cancelPkgSentViaLabel => 'Dispatch method';

  @override
  String get cancelPkgSentViaNone => 'Not yet sent';

  @override
  String get cancelPkgSentViaPersonal => 'Handed over in person';

  @override
  String get cancelPkgSentViaPortal => 'Online portal';

  @override
  String get cancelPkgSentViaPost => 'Post';

  @override
  String get cancelPkgStatusAcknowledged => 'Acknowledged';

  @override
  String get cancelPkgStatusCancelled => 'Cancelled';

  @override
  String get cancelPkgStatusDraft => 'Draft';

  @override
  String get cancelPkgStatusSent => 'Sent';

  @override
  String get cancelPkgTemplateLabel => 'Termination (template draft)';

  @override
  String get cancelPkgTitle => 'Termination package';

  @override
  String get cancelPkgTrackingLabel => 'Tracking number (free text, optional)';

  @override
  String get cancelPkgWithoutDraft => 'Without draft';

  @override
  String get checklistAddTask => 'Task';

  @override
  String get checklistCategoryAdmin => 'Authorities & Registration';

  @override
  String get checklistCategoryContracts => 'Contracts';

  @override
  String get checklistCategoryFinance => 'Finances';

  @override
  String get checklistCategoryHome => 'Home & Packing';

  @override
  String get checklistCategoryOther => 'Other';

  @override
  String get checklistCustomTaskTitle => 'Custom task';

  @override
  String get checklistDisclaimer =>
      'Deadlines (e.g. address registration) are usual guide values and differ by municipality — please check locally. Not legal advice.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · due $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'No tasks available.';

  @override
  String get checklistFieldCategory => 'Category';

  @override
  String get checklistFieldDescription => 'Description';

  @override
  String get checklistFieldOffsetHelper =>
      'e.g. -14 = 14 days before, 7 = after';

  @override
  String get checklistFieldOffsetLabel => 'Days relative to moving day';

  @override
  String get checklistFieldTitle => 'Title *';

  @override
  String get checklistNoMovingDay =>
      'No moving day set — deadlines are shown without a date. Enter the moving day in the move.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Offset $daysString days';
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

    return 'Progress: $doneString of $totalString';
  }

  @override
  String get checklistTitle => 'Checklist';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Error';

  @override
  String get commonGenericError =>
      'Unfortunately, that did not work. Please try again.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation failed.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation failed: $detail';
  }

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonShowFullText => 'Show full text';

  @override
  String get commonShowLess => 'Show less';

  @override
  String commonSomethingWrong(String error) {
    return 'Something went wrong.\n$error';
  }

  @override
  String get composeAddPage => 'Add page';

  @override
  String get composeCreateAndSave => 'Create PDF and save in vault';

  @override
  String get composeCreateFailed => 'Creation failed';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages',
      one: '1 page',
    );
    return 'PDF created and saved in vault ($_temp0, SHA-256: $hash). It can be opened via the document list in the viewer.';
  }

  @override
  String get composeDeleteElement => 'Delete element';

  @override
  String get composeDeletePage => 'Delete page';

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
      other: '$countString elements',
      one: '1 element',
    );
    return 'Page $pageString with $_temp0 will be removed from the composition.';
  }

  @override
  String get composeDeletePageTitle => 'Delete page?';

  @override
  String get composeEditText => 'Edit text';

  @override
  String get composeElementsHeading => 'Elements on the page (drawing order):';

  @override
  String get composeEnterTitle => 'Please enter a title.';

  @override
  String get composeExportExtra => 'Additionally export created PDF';

  @override
  String get composeExportExtraSaved => 'PDF additionally saved.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages',
      one: '1 page',
    );
    return 'fills approx. $_temp0 of this format at this font size';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'The full text is always exported.';

  @override
  String get composeFullTextNote =>
      'The full text is always adopted and exported — with long text, the field only shows an excerpt.';

  @override
  String get composeLandscape => 'Landscape';

  @override
  String get composeMoveUpDraw => 'Move up (draw on top)';

  @override
  String get composeNewPdf => 'New PDF';

  @override
  String get composeNoElements => 'No elements yet — add above.';

  @override
  String get composeOverflowWarning =>
      'Warning: the text block extends beyond the bottom edge of the page. The export draws it as entered — please check position or size.';

  @override
  String get composePageBack => 'Page backwards';

  @override
  String get composePageForward => 'Page forwards';

  @override
  String get composePortrait => 'Portrait';

  @override
  String get composeRedo => 'Redo';

  @override
  String get composeTextBlock => 'Text block';

  @override
  String get composeTextMultilineLabel => 'Text (multiple lines possible)';

  @override
  String composeTextPreview(String preview) {
    return 'Text: $preview';
  }

  @override
  String get composeTitleInVault => 'Title in vault';

  @override
  String get composeToggleVisibility =>
      'Show/hide (hidden elements are not exported)';

  @override
  String get composeUndo => 'Undo';

  @override
  String get composeWrapNote =>
      'The text is wrapped in the block. The wrapping of the PDF font on export is authoritative — the preview may differ slightly.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wrapped lines',
      one: '1 wrapped line',
    );
    return 'approx. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Enter cost';

  @override
  String get costsAddItem => 'Add item';

  @override
  String get costsAddLabel => 'Cost';

  @override
  String costsBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budget exceeded by $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Difference: B − A)';
  }

  @override
  String get costsCompareLoading => 'Loading comparison …';

  @override
  String get costsCompareTitle => 'Compare scenarios';

  @override
  String get costsCreate => 'Create';

  @override
  String get costsCreateScenario => 'Create scenario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'The entry “$title” will be deleted.';
  }

  @override
  String get costsDeleteEntryTitle => 'Delete entry?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'The scenario “$name” will be deleted with all items.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Delete scenario?';

  @override
  String get costsDeleteScenarioTooltip => 'Delete scenario';

  @override
  String get costsEmpty =>
      'No costs recorded yet. Enter moving costs here — with a receipt photo, if available.';

  @override
  String get costsFieldAmount => 'Amount (expense)';

  @override
  String get costsFieldAmountPlain => 'Amount';

  @override
  String get costsFieldDate => 'Date';

  @override
  String get costsFieldKind => 'Type';

  @override
  String get costsFieldName => 'Name *';

  @override
  String get costsFieldTitle => 'Description *';

  @override
  String costsIncome(String amount) {
    return 'Income: $amount';
  }

  @override
  String get costsInvalidAmount => 'Please enter a valid amount.';

  @override
  String get costsItemDeleteTooltip => 'Delete item';

  @override
  String get costsItemsError => 'Items could not be loaded.';

  @override
  String get costsLoading => 'Loading …';

  @override
  String get costsNoBudget =>
      'No budget set — enter a budget in the move to see the progress bar.';

  @override
  String get costsNoReceipt => 'No receipt photo';

  @override
  String get costsOnlyInA => 'only in A';

  @override
  String get costsOnlyInB => 'only in B';

  @override
  String get costsReceiptButton => 'Receipt';

  @override
  String get costsReceiptPresent => 'Receipt photo available';

  @override
  String get costsScenarioA => 'Scenario A';

  @override
  String get costsScenarioAlternative => 'Alternative scenario';

  @override
  String get costsScenarioB => 'Scenario B';

  @override
  String get costsScenarioEstimate => 'Cost estimate';

  @override
  String get costsScenarioInvoice => 'Invoice';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scenarios',
      one: '1 scenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Compare estimate, invoice and alternatives';

  @override
  String get costsScenariosTitle => 'Cost scenarios';

  @override
  String get costsSumLabel => 'Total';

  @override
  String get costsTitle => 'Costs & Budget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Total expenses: $amount';
  }

  @override
  String get costsTotalLabel => 'Total';

  @override
  String get customRemindersBody =>
      'Local notifications before the termination day or the contract end. Empty = no custom reminders.';

  @override
  String get customRemindersEmpty => 'No custom reminders.';

  @override
  String get customRemindersTitle => 'Custom reminders';

  @override
  String get dashboardActiveMove => 'Active move';

  @override
  String get dashboardBackupOld => 'Last backup is more than 30 days old';

  @override
  String get dashboardBackupWarning =>
      'Without a backup, your data will be lost if you lose your device. Create an encrypted .utvault backup.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Terminate: $title';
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

    return 'Checklist: $doneString of $totalString completed';
  }

  @override
  String get dashboardLastHandover => 'Last handover';

  @override
  String dashboardMovingDay(String date) {
    return 'Moving day: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Next deadlines';

  @override
  String get dashboardNoActiveMove => 'No active move';

  @override
  String get dashboardNoActiveMoveHint =>
      'Create a move to use boxes and the checklist.';

  @override
  String get dashboardNoBackupYet => 'No backup created yet';

  @override
  String get dashboardNoDeadlines => 'No deadlines.';

  @override
  String get dashboardNoHandover => 'No handover yet';

  @override
  String get dashboardSignedSuffix => ' · signed';

  @override
  String get dashboardTagline =>
      'Everything on this device — no account, no network.';

  @override
  String get dashboardVaultCardText =>
      'You will find documents, subscriptions with cost projections and the emergency card in the Vault tab.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'due in $daysString days';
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
      other: 'Deadline passed ($daysString days ago)',
      one: 'Deadline passed (1 day ago)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'due today';

  @override
  String get deadlineTomorrow => 'due tomorrow';

  @override
  String get defectsFirstRecorded => 'first recorded';

  @override
  String get defectsHeader => 'Defects over time';

  @override
  String get defectsNoPhotos => 'No photos';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString records',
      one: '1 record',
    );
    return '$_temp0, first $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Photo $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Room condition: $condition · Severity: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Room conditions over time';

  @override
  String get defectsSeverityMajor => 'major';

  @override
  String get defectsSeverityMinor => 'minor';

  @override
  String get defectsTimelineEmpty =>
      'No defects in the handovers for this flat.';

  @override
  String get defectsTimelineTitle => 'Defect timeline';

  @override
  String get delete => 'Delete';

  @override
  String get depositAdd => 'Security deposit';

  @override
  String get depositAmountLabel => 'Deposit amount *';

  @override
  String get depositCreateTitle => 'Create security deposit';

  @override
  String get depositDeadlineKindReturn => 'Security deposit repayment';

  @override
  String get depositDeadlineKindUtilities => 'Service charge statement';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'The deadlines entered here come from you. The app only reminds you of them — it does not check any legal position and gives no legal advice.';

  @override
  String get depositDeadlinesOwnTitle => 'Deadlines are your own entries';

  @override
  String depositDeleteMessage(String amount) {
    return 'The security deposit entry for $amount will be deleted with its document links. The linked documents themselves remain in the vault.';
  }

  @override
  String get depositDeleteTitle => 'Delete security deposit?';

  @override
  String get depositDeleted => 'Security deposit deleted.';

  @override
  String get depositEditTitle => 'Edit security deposit';

  @override
  String get depositEmpty =>
      'No security deposit recorded yet.\nCreate the amount, payment status and your deadlines — the app will remind you.';

  @override
  String depositHandoverLine(String address) {
    return 'Handover: $address';
  }

  @override
  String get depositHint =>
      'Note: deadlines are your own entries. The app only reminds you of them and gives no legal advice.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Linked documents: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Linked vault documents';

  @override
  String get depositMemoTitle => 'Security deposit memo item';

  @override
  String get depositNextDeadline => 'Next deadline';

  @override
  String get depositNoVaultDocs =>
      'No documents in the vault. First create e.g. the deposit receipt in the vault.';

  @override
  String get depositNotSet => 'not set';

  @override
  String get depositNotesLabel => 'Notes';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'overdue by $daysString days',
      one: 'overdue by 1 day',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Amount paid (optional)';

  @override
  String depositPaymentLine(String status) {
    return 'Payment: $status';
  }

  @override
  String get depositPaymentOpen => 'open';

  @override
  String get depositPaymentPaid => 'paid in full';

  @override
  String get depositPaymentPartial => 'partially paid';

  @override
  String get depositPaymentStatusLabel => 'Payment status';

  @override
  String get depositRemoveDeadline => 'Remove deadline';

  @override
  String get depositReturnDueLabel => 'Repayment deadline (your own entry)';

  @override
  String depositReturnDueLine(String date) {
    return 'Repayment by: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Repayment: $status';
  }

  @override
  String get depositReturnOpen => 'open';

  @override
  String get depositReturnPartial => 'partially repaid';

  @override
  String get depositReturnReturned => 'repaid in full';

  @override
  String get depositReturnStatusLabel => 'Repayment status';

  @override
  String get depositReturnWithheld => 'withheld';

  @override
  String get depositReturnedAmountLabel => 'Amount repaid (optional)';

  @override
  String get depositSaved => 'Security deposit saved.';

  @override
  String depositTileTitle(String amount) {
    return 'Security deposit: $amount';
  }

  @override
  String get depositTitle => 'Security Deposit Safe';

  @override
  String get depositUtilitiesDueLabel =>
      'Service charge statement deadline (your own entry)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Service charge statement by: $date';
  }

  @override
  String get diffValueNo => 'No';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rows',
      one: '1 row',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'selected';

  @override
  String get diffValueYes => 'Yes';

  @override
  String get docAddTitle => 'Add document';

  @override
  String get docAddedLabel => 'Added';

  @override
  String get docCategory => 'Category';

  @override
  String get docContractEndLabel => 'Contract end / expiry date';

  @override
  String docDeleteMessage(String title) {
    return 'The document “$title” and its file will be deleted from the vault.';
  }

  @override
  String get docDeleteTitle => 'Delete document?';

  @override
  String get docDocxSaved => 'Document saved.';

  @override
  String get docDocxTextLevelText =>
      'Changed text adopts the formatting of the first paragraph section (run). Tables and images remain unchanged, but are not editable. Before saving, the app checks the result by reading it again.';

  @override
  String get docDocxTextLevelTitle => 'Text level of the Word document';

  @override
  String get docDocxViewSubtitle =>
      'The paragraphs of the document are shown. Via “Edit text” (pencil icon at the top) the paragraph texts can be changed; tables and images remain unchanged, but are not editable.';

  @override
  String get docDocxViewTitle => 'Text view of the Word document';

  @override
  String get docEditImage => 'Edit image';

  @override
  String get docEditInEditorTooltip => 'Edit in editor';

  @override
  String get docEditMetadataTooltip => 'Edit metadata';

  @override
  String get docEditText => 'Edit text';

  @override
  String get docEditWordText => 'Edit Word text';

  @override
  String get docEmptyDocument => '(Empty document)';

  @override
  String get docEmptyParagraphHint =>
      'Empty paragraph — text can be inserted here';

  @override
  String get docExportAsDocx => 'Export as DOCX';

  @override
  String get docExportAsMarkdown => 'Export as Markdown';

  @override
  String get docExportAsPdf => 'Export as PDF';

  @override
  String get docExportCancelled => 'Export cancelled.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export saved: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Export will be shared: $fileName';
  }

  @override
  String get docExportTooltip => 'Export';

  @override
  String get docFallbackTitle => 'Document';

  @override
  String get docFileLoadFailed => 'File could not be loaded';

  @override
  String get docFileReplaced => 'File replaced';

  @override
  String docFileReplacedWithSize(String size) {
    return 'File replaced: $size';
  }

  @override
  String get docFileSaved => 'File saved.';

  @override
  String get docGuaranteeHint =>
      'Note: the warranty date is your own entry/estimate. The app does not know the legal position in your individual case — this is not legal advice and not a verified deadline.';

  @override
  String get docGuaranteeUntilLabel => 'Warranty ends on (your own entry)';

  @override
  String get docImageCannotShow => 'Image cannot be displayed';

  @override
  String get docImageFallbackTitle => 'Image';

  @override
  String get docImageMissing => 'Image missing in app folder';

  @override
  String get docImageNotLoaded =>
      'This image is not loaded (no network images in the app).';

  @override
  String get docImportAnyFile => 'Import any file (save/share only)';

  @override
  String get docImportFileLabel => 'Import file (PDF/image/text/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'The file is not a valid UTF-8 text file and cannot be edited.';

  @override
  String get docInvalidUtf8View =>
      'The file is not a valid UTF-8 text file and cannot be displayed.';

  @override
  String get docLinkCreateAction => 'Link';

  @override
  String get docLinkCreateTitle => 'Create link';

  @override
  String get docLinkDeleteMessage =>
      'The link will be removed. The documents themselves remain in the vault.';

  @override
  String get docLinkDeleteTitle => 'Delete link?';

  @override
  String get docLinkDeleteTooltip => 'Delete link';

  @override
  String get docLinkDeletedDocument => 'Deleted document';

  @override
  String get docLinkFab => 'Link';

  @override
  String get docLinkKindLabel => 'Type';

  @override
  String get docLinkLabelHint => 'e.g. Supplement no. 2';

  @override
  String get docLinkLabelOptional => 'Label (optional)';

  @override
  String get docLinkLoadFailed => 'Links could not be loaded';

  @override
  String get docLinkNoSecondDocument =>
      'There is no second document in the vault yet with which this document could be linked.';

  @override
  String get docLinkRelationCancellation => 'Termination';

  @override
  String get docLinkRelationInvoice => 'Invoice';

  @override
  String get docLinkRelationRelated => 'Other reference';

  @override
  String get docLinkRelationSupplement => 'Supplement / addendum';

  @override
  String get docLinkTargetLabel => 'Refers to document';

  @override
  String get docLinksEmpty =>
      'No links yet.\nLink this document e.g. with its supplement, the associated termination or an invoice.';

  @override
  String get docLinksIncoming => 'Is referred to by';

  @override
  String get docLinksIntro =>
      'The family tree shows which documents belong together — e.g. contract, supplement, termination and invoice.';

  @override
  String get docLinksNotOpened =>
      'Links are not opened — the app works entirely offline.';

  @override
  String get docLinksOutgoing => 'Refers to';

  @override
  String get docLinksTitle => 'Contract family tree';

  @override
  String get docLinksTooltip => 'Contract family tree (links)';

  @override
  String get docLoadFailed => 'Document could not be loaded';

  @override
  String get docMimeTypeLabel => 'File type';

  @override
  String get docModifiedLabel => 'Last modified';

  @override
  String get docNextPage => 'Next page';

  @override
  String get docNoChanges => 'No changes.';

  @override
  String get docNoPreviewSubtitle =>
      'The file is stored in the vault (with hash and size) and can be shared or opened in another app via the share menu.';

  @override
  String get docNoPreviewTitle => 'There is no preview for this file type';

  @override
  String get docNotFound => 'Document not found.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Terminate by: $deadline (contract end: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Before the contract end, in the selected unit.';

  @override
  String get docNoticePeriodLabel => 'Notice period';

  @override
  String get docOcrHelper =>
      'Paste text from the document here so that full-text search can find it. Automatic text recognition (OCR) will follow in a later version — it needs a bundled model, because the app does not use the internet for such functions.';

  @override
  String get docOcrLabel => 'Recognised text (optional)';

  @override
  String get docOpenInRichEditorTooltip => 'Open in rich text editor';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Page $pageString of $totalString';
  }

  @override
  String get docPageRenderFailed => 'Page could not be rendered';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragraph $indexString';
  }

  @override
  String get docPrevPage => 'Previous page';

  @override
  String get docPreview => 'Preview';

  @override
  String get docRawText => 'Raw text';

  @override
  String get docReminderActivate => 'Activate reminder';

  @override
  String get docReminderSubtitle =>
      'Local notification before the deadline (default 14 and 3 days before, can be changed in Settings). Applies with the same lead times also to the warranty date and the guarantee date.';

  @override
  String get docRichReadError => 'The rich text document could not be read.';

  @override
  String get docShareOpenOtherApp => 'Share / open in another app';

  @override
  String get docShow => 'Show';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Size';

  @override
  String get docStatusActive => 'Active';

  @override
  String get docStatusArchived => 'Archived';

  @override
  String get docStatusCancelled => 'Terminated';

  @override
  String get docStatusHelper =>
      'Terminated and archived documents no longer trigger reminders.';

  @override
  String get docTableAddColumn => 'Column';

  @override
  String get docTableAddRow => 'Row';

  @override
  String get docTableApply => 'Apply';

  @override
  String get docTableCellHint => 'Cell';

  @override
  String get docTableEditTitle => 'Edit table';

  @override
  String get docTableFirstRowHeader => 'First row is header row';

  @override
  String get docTableHeaderHint => 'Header';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remove column $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remove row $indexString';
  }

  @override
  String get docTextHint => 'Text of the document';

  @override
  String get docTitleLabel => 'Title *';

  @override
  String get docTitlePlain => 'Title';

  @override
  String get docUnknown => 'unknown';

  @override
  String get docWarrantyUntilLabel => 'Warranty ends on';

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString characters',
      one: '1 character',
    );
    return '$_temp0 · The full text is always adopted and exported.';
  }

  @override
  String get editorConvertNote =>
      'The text is adopted in full and saved as a new rich text document — the original remains unchanged.';

  @override
  String get editorDiscard => 'Discard';

  @override
  String get editorDiscardBody => 'The document was changed but not saved.';

  @override
  String get editorDiscardTitle => 'Discard changes?';

  @override
  String get editorEditDocument => 'Edit document';

  @override
  String get editorEditTable => 'Edit table';

  @override
  String get editorExportDocx => 'Export as DOCX';

  @override
  String get editorExportMarkdown => 'Export as Markdown';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Export as PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Export saved: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Export will be shared: $fileName';
  }

  @override
  String get editorExportTooltip => 'Export';

  @override
  String get editorFontHuge => 'Very large';

  @override
  String get editorFontLarge => 'Large';

  @override
  String get editorFontMonospace => 'Monospace';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Small';

  @override
  String get editorImageMissing => 'Image missing in app folder';

  @override
  String get editorImageNotDisplayable => 'Image cannot be displayed';

  @override
  String get editorImageUnreadable => 'Image could not be read';

  @override
  String get editorInsertImage => 'Insert image';

  @override
  String get editorInsertTable => 'Insert table';

  @override
  String get editorKeepEditing => 'Continue editing';

  @override
  String get editorLinksOffline =>
      'Links are not opened — the app works entirely offline.';

  @override
  String get editorLoadFailed => 'Document could not be loaded';

  @override
  String get editorNewDocument => 'New document';

  @override
  String get editorNotRichText =>
      'This document is not a rich text document or was deleted.';

  @override
  String get editorNotUtf8 =>
      'The file is not a valid UTF-8 text file and cannot be converted.';

  @override
  String get editorOpenInEditor => 'Open in editor';

  @override
  String get editorPlaceholder => 'Write text …';

  @override
  String get editorSaved => 'Document saved.';

  @override
  String get editorSaving => 'Saving …';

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

    return 'Table $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Table could not be read';

  @override
  String get editorTitleLabel => 'Title';

  @override
  String get emergencyAllergiesLabel => 'Allergies / intolerances';

  @override
  String get emergencyBloodTypeLabel => 'Blood group';

  @override
  String get emergencyContact1Label => 'Emergency contact 1 (name, telephone)';

  @override
  String get emergencyContact2Label => 'Emergency contact 2 (name, telephone)';

  @override
  String get emergencyContactsOnlySubject =>
      'Emergency card — emergency contacts only';

  @override
  String get emergencyContactsOnlyText =>
      'Creates a reduced card for sharing that contains only the name and the two emergency contacts — no blood group, no medication, no insurance data.';

  @override
  String get emergencyContactsOnlyTitle => 'Export: emergency contacts only';

  @override
  String get emergencyInsuranceLabel => 'Health insurance';

  @override
  String get emergencyMedicationsLabel => 'Medication';

  @override
  String get emergencyNameLabel => 'Name';

  @override
  String get emergencyNotesLabel => 'Further notes';

  @override
  String get emergencyPdfPreviewTab => 'PDF preview';

  @override
  String get emergencyPolicyNumberLabel => 'Insured person number';

  @override
  String get emergencySaved => 'Emergency card saved.';

  @override
  String get emergencySensitiveText =>
      'The emergency card contains health data. It stays on the device — only share the PDF deliberately with trusted people.';

  @override
  String get emergencySensitiveTitle => 'Sensitive data';

  @override
  String get emergencyShareContactsOnly =>
      'Share emergency contacts only as PDF';

  @override
  String get emergencySharePdfTooltip => 'Share PDF';

  @override
  String get emergencyTitle => 'Emergency card';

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

    return 'The backup comes from a newer app version (schema $backupVersionString, supported: $supportedVersionString). Please update the app first.';
  }

  @override
  String get errCropEmpty => 'The crop area is empty.';

  @override
  String get errDocxInvalidZip =>
      'The file is not a valid DOCX (ZIP defective).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'The file is not a valid DOCX ($entry missing).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paragraph $indexString does not exist ($totalString paragraphs).';
  }

  @override
  String get errDocxUnreadable => 'The DOCX document could not be read.';

  @override
  String get errDocxValidationCountChanged =>
      'Validation failed: number of paragraphs has changed.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validation failed: paragraph $indexString was not written correctly.';
  }

  @override
  String get errElementOutsidePage => 'An element lies outside the page.';

  @override
  String get errElementSizeInvalid => 'An element has no valid size.';

  @override
  String get errFontSizePositive => 'The font size must be greater than 0.';

  @override
  String get errHandoverNotSigned => 'This handover is not signed.';

  @override
  String get errImageAspectInvalid => 'The image\'s aspect ratio is invalid.';

  @override
  String get errImageUnreadable =>
      'The image could not be read (unknown or defective format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Integrity check failed: $countString photo(s) do not match the stored hash. The report will not be signed.';
  }

  @override
  String get errLinkCycle =>
      'This link would create a cycle in the contract family tree and is therefore rejected.';

  @override
  String get errLinkDocumentsMissing =>
      'Both documents of the link must be present in the vault.';

  @override
  String get errLinkDuplicate => 'This link already exists.';

  @override
  String get errLinkSelfReference => 'A document cannot refer to itself.';

  @override
  String get errLinkUnknownRelation => 'Unknown link type.';

  @override
  String get errMergeMinTwo => 'At least 2 PDFs are needed for merging.';

  @override
  String get errNoPagesToMerge => 'No pages to merge.';

  @override
  String get errNoRedactAreas => 'No redaction areas specified.';

  @override
  String get errPageSizeInvalid => 'The page size is invalid.';

  @override
  String get errPasswordTooShort =>
      'The password must be at least 10 characters long.';

  @override
  String get errSelectArea => 'Please select at least one area.';

  @override
  String get errSelectObjects => 'Please select at least one object.';

  @override
  String get errSignatureNameRequired =>
      'Please enter a name for the signature.';

  @override
  String get errVaultAuth => 'Wrong password or file damaged.';

  @override
  String get errVaultChecksumMismatch =>
      'Checksum of the backup content does not match.';

  @override
  String get errVaultContentDamaged => 'Backup content is damaged.';

  @override
  String get errVaultFileTooShort => 'File is too short for a .utvault backup.';

  @override
  String get errVaultHeaderDamaged => 'Backup header is damaged.';

  @override
  String get errVaultInvalidFile => 'Not a valid .utvault file.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Unknown format version $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Unknown KDF method: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Career & Applications';

  @override
  String get galleryAreaHousing => 'Housing & Handover';

  @override
  String get galleryAreaLegal => 'Law & Powers of Attorney';

  @override
  String get galleryAreaMoney => 'Money & Business';

  @override
  String get galleryAreaMoving => 'Moving';

  @override
  String get galleryAreaOther => 'Other';

  @override
  String get galleryAreaPrivate => 'Private & Celebrations';

  @override
  String get galleryAreaTerminations => 'Terminations';

  @override
  String get galleryAreaWork => 'Work & Organisation';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '“$title” will be deleted. A PDF already saved in the vault will remain there.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Delete document?';

  @override
  String get galleryDeleteDocumentTooltip => 'Delete document';

  @override
  String get galleryDeleteDraftTitle => 'Delete draft?';

  @override
  String get galleryDeleteDraftTooltip => 'Delete draft';

  @override
  String galleryDeletePackageMessage(String title) {
    return '“$title” will be removed. Saved drafts remain intact, but can no longer be opened without the package.';
  }

  @override
  String get galleryDeletePackageTitle => 'Delete package?';

  @override
  String get galleryDeletePackageTooltip => 'Delete imported package';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString designs',
      one: '1 design',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Design: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Document deleted.';

  @override
  String get galleryHtmlTemplate => 'HTML template';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF in vault';

  @override
  String get galleryImportRejected => 'Import rejected';

  @override
  String galleryImportSuccess(String title) {
    return 'Template “$title” imported and checked.';
  }

  @override
  String get galleryImportZip => 'Import your own template package (ZIP)';

  @override
  String get galleryImportedPackage => 'Imported package';

  @override
  String get galleryInVaultSuffix => ' · saved in vault';

  @override
  String get galleryIntro =>
      'First choose a design, then fill in the form — the text can be edited freely afterwards. Everything stays offline on this device. Entries with an HTML badge are templates of the local HTML engine (form, direct editing and black-and-white print mode).';

  @override
  String get galleryLoadError => 'Error loading';

  @override
  String get galleryLoadFailed => 'Templates could not be loaded';

  @override
  String get galleryMyDocuments => 'My documents';

  @override
  String get galleryMyHtmlDrafts => 'My HTML drafts';

  @override
  String get galleryNoDocuments =>
      'No documents yet. Choose a template above to create the first one.';

  @override
  String get galleryTitle => 'Templates & Designs';

  @override
  String get handoverAddressLabel => 'Address of the flat *';

  @override
  String get handoverAddressRequired => 'Please enter address';

  @override
  String get handoverClose => 'Close';

  @override
  String get handoverCompareBanner =>
      'The report compares rooms and defects from moving in with this move-out and offsets the repair costs of new defects against the security deposit (ledger, Deposit area).';

  @override
  String get handoverCompareFailed => 'Comparison failed';

  @override
  String get handoverCompareNoMoveIn =>
      'No move-in handover was found for this move-out handover (same move or same address). Please record the move-in handover first.';

  @override
  String get handoverCompareSubtitle =>
      'Compare moving in against moving out, offset repair costs against the security deposit (PDF)';

  @override
  String get handoverCompareTitle => 'Comparison + Security Deposit';

  @override
  String get handoverDateLabel => 'Date of the handover';

  @override
  String handoverDeleteMessage(String address) {
    return 'The handover “$address” will be permanently deleted with all rooms, defects, photos, meter readings and keys. This cannot be undone.';
  }

  @override
  String get handoverDeleteTitle => 'Delete handover?';

  @override
  String get handoverDepositSubtitle =>
      'Amount, payment/repayment status, your own deadlines and linked documents';

  @override
  String get handoverDeviationsText =>
      'These components no longer match the state at the time of signing. Tap a component to jump to that point:';

  @override
  String get handoverDeviationsTitle => 'Deviation found';

  @override
  String get handoverEditTitle => 'Edit handover';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nChanges are only possible as a new version.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Type, number, labelling, handed over yes/no';

  @override
  String get handoverLandlordLabel => 'Landlord';

  @override
  String get handoverLandlordSubtitle =>
      'One-sided confirmation for registration at the citizens\' office, pre-filled from the report data (PDF)';

  @override
  String get handoverLandlordTitle => 'Landlord\'s confirmation of residence';

  @override
  String get handoverLedgerSubtitle =>
      'Local ledger — no account, no IBAN required';

  @override
  String get handoverLedgerTitle => 'Security Deposit & Rent';

  @override
  String get handoverListEmpty =>
      'No handover yet.\nCreate your first handover — rooms, meters and keys are recorded step by step.';

  @override
  String get handoverListTitle => 'Handovers';

  @override
  String get handoverLockedText =>
      'This handover can no longer be changed. For corrections, please create a new version.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Readings per meter across all handovers, with consumption differences and chart';

  @override
  String get handoverMetersSubtitle =>
      'Electricity, gas, water, heating — with plausibility check';

  @override
  String get handoverMoveIn => 'Moving in';

  @override
  String get handoverMoveOut => 'Moving out';

  @override
  String get handoverNew => 'Handover';

  @override
  String get handoverNewTitle => 'New handover';

  @override
  String get handoverNewVersionSubtitle =>
      'Copies all content into a new, editable handover; the old version remains unchanged.';

  @override
  String get handoverNewVersionTitle => 'Create new version';

  @override
  String get handoverNoAddress => '(no address)';

  @override
  String get handoverNoHandoverYet => 'No handover available yet.';

  @override
  String get handoverNoPreset => 'No preset — standard rooms';

  @override
  String get handoverNotFound => 'Handover not found.';

  @override
  String get handoverNotesLabel => 'Notes';

  @override
  String get handoverOpenHtmlTemplate =>
      'Open as HTML template (with B/W export)';

  @override
  String get handoverOpenStatus => 'open';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Warning: $countString photos do not match the stored hash or are missing.',
      one: 'Warning: 1 photo does not match the stored hash or is missing.',
    );
    return '$_temp0 The report cannot be regarded as unchanged in this state.';
  }

  @override
  String get handoverPdfLockedNote =>
      'This handover is signed and locked. The template creates a new document; the original remains unchanged.';

  @override
  String get handoverPdfRecheck => 'Check again';

  @override
  String get handoverPdfSubtitle => 'Create, check and share (with hash chain)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Handover report – $address';
  }

  @override
  String get handoverPdfTitle => 'Report PDF';

  @override
  String get handoverPdfUnsignedBanner =>
      'This handover is not yet signed. The PDF shows “not signed” and no hash chain.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Choose handover';

  @override
  String get handoverPresetCreate => 'Create';

  @override
  String get handoverPresetCreateTitle => 'Create preset';

  @override
  String handoverPresetCreated(String name) {
    return 'Preset “$name” created.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'The preset “$name” will be deleted. Handovers already created remain unchanged.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Delete preset?';

  @override
  String get handoverPresetEditTitle => 'Edit preset';

  @override
  String get handoverPresetFromHandover => 'Create from handover';

  @override
  String get handoverPresetFromSubtitle =>
      'Take over rooms and meters from a handover';

  @override
  String get handoverPresetHelper =>
      'Pre-fills rooms and meters of the new handover';

  @override
  String get handoverPresetLabel => 'Flat preset (optional)';

  @override
  String get handoverPresetManual => 'Create manually';

  @override
  String get handoverPresetManualSubtitle => 'Enter name and rooms';

  @override
  String get handoverPresetMetersKept =>
      'Meters from the preset are kept. The easiest way to change meters is via “Create from handover”.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meters',
      one: '1 meter',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Name of the preset';

  @override
  String get handoverPresetNameRequired => 'Please enter a name.';

  @override
  String get handoverPresetNameStarLabel => 'Name *';

  @override
  String get handoverPresetNameTitle => 'Name preset';

  @override
  String get handoverPresetRoomsHint => 'Kitchen\nBathroom\nHallway';

  @override
  String get handoverPresetRoomsLabel => 'Rooms (one per line)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rooms',
      one: '1 room',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'No presets yet.\nCreate a preset or create one from an existing handover — new handovers are then pre-filled with one tap.';

  @override
  String get handoverPresetsTitle => 'Flat presets';

  @override
  String get handoverRoomsSubtitle =>
      'Check room by room, record defects with photos';

  @override
  String get handoverSaving => 'Saving …';

  @override
  String get handoverSignedLocked => 'Signed and locked';

  @override
  String get handoverSignedStatus => 'signed';

  @override
  String get handoverTenantLabel => 'Tenant';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Tenant: $tenant · Landlord: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Evidence history of all defects in this flat across moving in and moving out';

  @override
  String get handoverTitle => 'Handover';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Deviation found: the stored data no longer matches the report hash. No component hashes are available for this handover (legacy data), so the point cannot be determined more precisely.';

  @override
  String get handoverVerifyOperation => 'Check';

  @override
  String get handoverVerifySubtitle =>
      'Recalculate and compare hash chain and photo hashes';

  @override
  String get handoverVerifySuccess =>
      'Check successful: the hash chain matches.';

  @override
  String get handoverVerifyTitle => 'Check report';

  @override
  String get healthAuditFailedFallback => 'The audit could not be carried out.';

  @override
  String get healthDeleteAction => 'Delete …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString file(s) with no database entry will be permanently deleted:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nThis cannot be undone.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… and $countString more';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Lists the files first and deletes only after your explicit confirmation in the dialogue.';

  @override
  String get healthDeleteOrphansTitle => 'Delete orphaned files?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Delete orphaned files ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Delete permanently';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString orphaned files deleted.',
      one: '1 orphaned file deleted.',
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

    return '$deletedString deleted, $failedString could not be deleted.';
  }

  @override
  String get healthNoResult => 'No audit result available.';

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

    return '$okString OK · $warningsString warning(s) · $errorsString errors. The audit is read-only and changes nothing.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Overall result: $label';
  }

  @override
  String get healthRepairNote =>
      'Only on your explicit action — the audit itself repairs and deletes nothing.';

  @override
  String get healthRepairSection => 'Repair actions';

  @override
  String get healthRerunTooltip => 'Run audit again';

  @override
  String get healthRescheduleAction => 'Reschedule';

  @override
  String get healthRescheduleFailedFallback =>
      'Reminders could not be rescheduled. Please try again.';

  @override
  String get healthRescheduleSubtitle =>
      'Reschedules all reminders from the current data inventory (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Reminders have been rescheduled. Note: errors from the notification plug-in are logged internally by reminder synchronisation and not passed on as exceptions — a silent plug-in error therefore cannot be shown individually here.';

  @override
  String get healthRescheduleTitle => 'Reschedule reminders';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Warning';

  @override
  String get healthTitle => 'Health & Protection Audit';

  @override
  String get htmlAddRow => 'Add row';

  @override
  String get htmlBack => 'Back';

  @override
  String get htmlBlockDivider => 'Divider line';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Heading $levelString';
  }

  @override
  String get htmlBlockList => 'List';

  @override
  String get htmlBlockNotEditable =>
      'This block type is maintained in the form and can only be moved or deleted here.';

  @override
  String get htmlBlockPageBreak => 'Page break';

  @override
  String get htmlBlockParagraph => 'Paragraph';

  @override
  String get htmlBlockSignature => 'Signature';

  @override
  String get htmlBlockTable => 'Table';

  @override
  String get htmlBlocksStale =>
      'The form has been changed. The blocks below are still the old state.';

  @override
  String get htmlBwDescription =>
      'Strict black and white: text pure black, areas white (table headers light grey), lines black — for clean printing and filling in by hand.';

  @override
  String get htmlBwMode => 'Black and white (print)';

  @override
  String get htmlChangeKindChanged => 'changed';

  @override
  String get htmlChangeKindNew => 'new';

  @override
  String get htmlChangeKindRemoved => 'removed';

  @override
  String get htmlClose => 'Close';

  @override
  String get htmlColorDescription =>
      'Colour preview as in the template design. For printouts on B/W printers, black-and-white mode is worthwhile.';

  @override
  String get htmlColorMode => 'Colour';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Column $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Please complete';

  @override
  String get htmlCreate => 'Create';

  @override
  String get htmlDateFormatHint => 'DD.MM.YYYY';

  @override
  String get htmlDeleteBlock => 'Delete block';

  @override
  String get htmlDeleteRow => 'Delete row';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Text block $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'This draft differs from the blank template:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Changes compared with the template';

  @override
  String get htmlDirectHint =>
      'Tap a block to change its text. Headings can be converted into paragraphs and vice versa; blocks can be moved, deleted and newly inserted.';

  @override
  String get htmlDocumentTitleLabel => 'Title of the document';

  @override
  String get htmlDraftNotFound => 'This draft was not found.';

  @override
  String get htmlDraftSaved => 'Draft saved.';

  @override
  String get htmlEditListTitle => 'Edit list';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Edit row $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Edit table';

  @override
  String get htmlEditTextTitle => 'Edit text';

  @override
  String get htmlExportAnyway => 'Export anyway';

  @override
  String get htmlInsertBlock => 'Insert block';

  @override
  String get htmlKindLabel => 'Type';

  @override
  String get htmlLegalHint =>
      'Wording aid from this app — not legal advice. Deadlines and formal requirements follow from contract and law.';

  @override
  String get htmlListHint => 'One point per line';

  @override
  String htmlLoadFailed(String error) {
    return 'The template could not be loaded.\n$error';
  }

  @override
  String get htmlMenuExport => 'Export PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Build application portfolio';

  @override
  String get htmlMenuPreview => 'PDF preview';

  @override
  String get htmlMenuShare => 'Share PDF';

  @override
  String get htmlMenuVault => 'Save PDF in vault';

  @override
  String get htmlModeDesign => 'Design & B/W';

  @override
  String get htmlModeDirect => 'Direct';

  @override
  String get htmlModeForm => 'Form';

  @override
  String get htmlMoveDown => 'Move down';

  @override
  String get htmlMoveUp => 'Move up';

  @override
  String get htmlNewHeading => 'New heading';

  @override
  String get htmlNewParagraph => 'New paragraph';

  @override
  String get htmlNoRows => 'No rows yet.';

  @override
  String get htmlNoSignatureHint =>
      'No stored signature — a line will be printed. You manage signatures in the vault.';

  @override
  String htmlPackageChanged(String versions) {
    return 'This template has been changed since this draft was last saved$versions. Your draft remains unchanged — new or changed fields of the template may not be visible here. Saving resets this note.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (draft: version $draftVersion, template: version $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Choose date';

  @override
  String get htmlPortfolioBuildTitle => 'Build application portfolio';

  @override
  String get htmlPortfolioBuilding => 'Creating …';

  @override
  String get htmlPortfolioCertificates => 'Certificates from the vault';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Cover letter (draft)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Cover sheet (draft)';

  @override
  String get htmlPortfolioCreate => 'Create portfolio';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'The portfolio is in the vault ($pagesString pages):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Application portfolio created';

  @override
  String get htmlPortfolioImage => 'Image';

  @override
  String get htmlPortfolioIntro =>
      'Order: cover sheet, cover letter, this CV, then the certificates. Certificates are adopted as PDF pages (text is preserved) or as image pages — other formats (e.g. DOCX) cannot be embedded and are not available for selection.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'The selection could not be loaded.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'No PDF or image documents in the vault.';

  @override
  String get htmlPortfolioNone => '— none —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString pages',
      one: '• $label — 1 page',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNot adopted:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'The template “$id” is missing.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Application portfolio — $title';
  }

  @override
  String get htmlRegenerate => 'Regenerate';

  @override
  String get htmlRow => 'Row';

  @override
  String get htmlSaveDraftTooltip => 'Save draft';

  @override
  String get htmlSignatureHint => 'Choose a stored signature or print a line.';

  @override
  String get htmlSignatureLineOption => 'Line (without signature image)';

  @override
  String get htmlStayHere => 'Stay here';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Header: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'The template was not found.';

  @override
  String get htmlTemplateTitle => 'Template';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'The template “$id” is no longer available.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Notes on the template: $warnings';
  }

  @override
  String get htmlTextLabel => 'Text';

  @override
  String get htmlUnderstood => 'Understood';

  @override
  String get htmlVaultSavedText =>
      'The PDF is now in the vault and can be edited further there with the PDF tools (merge, sign, manage pages, redact).';

  @override
  String get htmlVaultSavedTitle => 'Saved in vault';

  @override
  String get htmlViewInVault => 'View in vault';

  @override
  String get imageApplyCrop => 'Apply crop';

  @override
  String get imageClearStrokes => 'Clear strokes';

  @override
  String get imageCrop => 'Crop';

  @override
  String get imageDoneSave => 'Done — save';

  @override
  String get imageDragHint => 'Draw the area with your finger or the mouse.';

  @override
  String get imageDraw => 'Draw';

  @override
  String get imageDrawHint =>
      'Draw on the image with your finger or the mouse (red).';

  @override
  String get imageEditTitle => 'Edit image';

  @override
  String get imageLoadFailed => 'Image could not be loaded';

  @override
  String get imageNoChanges => 'No changes.';

  @override
  String get imageReplace => 'Replace';

  @override
  String get imageReplaced => 'Image replaced.';

  @override
  String get imageRotate => 'Rotate';

  @override
  String get imageSaveAsNew => 'Save as new file';

  @override
  String get imageSaveBody =>
      'Saving as a new file creates a new document in the vault and the original remains unchanged. Replacing overwrites the original irrevocably.';

  @override
  String get imageSaveTitle => 'Save edited image';

  @override
  String get imageSavedAsNew => 'Saved as new document.';

  @override
  String get imageSaving => 'Saving …';

  @override
  String get imageStrokeLabel => 'Stroke:';

  @override
  String get imageStrokeMedium => 'Medium';

  @override
  String get imageStrokeThick => 'Thick';

  @override
  String get imageStrokeThin => 'Thin';

  @override
  String imageTitleEdited(String title) {
    return '$title (edited)';
  }

  @override
  String get inventoryCsvExported => 'CSV exported.';

  @override
  String get inventoryCsvTooltip => 'Export as CSV';

  @override
  String get inventoryExportCancelled => 'Export cancelled.';

  @override
  String get inventoryHtmlTooltip =>
      'Open as HTML template (inventory & checklist, B/W print)';

  @override
  String inventoryIntro(String title) {
    return 'Inventory of “$title” with estimated values — for home contents or removal insurance. The values are your estimates, not a valuation.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'loading …';

  @override
  String get inventoryNoBoxes => 'No boxes available.';

  @override
  String get inventoryOverview => 'Overview';

  @override
  String get inventoryPdfPreview => 'PDF preview';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventory & Checklist – $title';
  }

  @override
  String get inventoryTitle => 'Insurance inventory';

  @override
  String get keysAdd => 'Key';

  @override
  String get keysAddTitle => 'Add key';

  @override
  String get keysAllHandedOver =>
      'All keys are marked as handed over — none is missing for subsequent delivery.';

  @override
  String keysDeleteMessage(String type) {
    return 'The entry “$type” will be deleted.';
  }

  @override
  String get keysDeleteTitle => 'Delete key entry?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Key subsequent delivery – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Document missing (not handed over) keys as subsequent delivery (HTML template, PDF)';

  @override
  String get keysDeliveryTitle => 'Document subsequent delivery';

  @override
  String get keysEmpty => 'No keys recorded yet.';

  @override
  String get keysHandedOver => 'handed over';

  @override
  String get keysHandedOverLabel => 'Handed over';

  @override
  String get keysLabelLabel => 'Labelling';

  @override
  String get keysNoLabel => 'no labelling';

  @override
  String get keysNotHandedOver => 'not handed over';

  @override
  String get keysQuantityLabel => 'Number';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Key receipt – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Pre-filled receipt for the keys handed over (HTML template, PDF)';

  @override
  String get keysReceiptTitle => 'Create key receipt';

  @override
  String get keysTitle => 'Key directory';

  @override
  String get keysTypeLabel => 'Key type';

  @override
  String get labelsDecreaseStartTooltip => 'Decrease start position';

  @override
  String get labelsIncreaseStartTooltip => 'Increase start position';

  @override
  String get labelsLayoutCompact => 'Compact (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Layout:';

  @override
  String get labelsLayoutLarge => 'Large (2 × 4)';

  @override
  String get labelsLayoutList => 'List A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString labels at the start of the first sheet remain free.',
      one: '1 label at the start of the first sheet remains free.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet => 'Leftover sheet: printing starts at label';

  @override
  String get labelsListLayoutNote =>
      'In the list layout there are no fixed label positions — the start position is not applied there.';

  @override
  String get labelsNewSheetNote =>
      'New sheet: printing starts at the first label.';

  @override
  String get labelsNoneUnprinted =>
      'No unprinted labels. Turn the switch off to print all labels again.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString of $totalString boxes on the sheet';
  }

  @override
  String get labelsOnlyUnprinted => 'Only labels not yet printed';

  @override
  String get labelsShareButton => 'Share';

  @override
  String get labelsShareSubject => 'QR labels';

  @override
  String get labelsSheetSaved => 'Label sheet saved.';

  @override
  String get labelsSheetShared => 'Label sheet was shared.';

  @override
  String get labelsTitle => 'QR label sheet';

  @override
  String get landlordAddressLabel => 'Address of the flat *';

  @override
  String landlordDocTitle(String address) {
    return 'Landlord\'s confirmation of residence $address';
  }

  @override
  String get landlordFillAll =>
      'Please fill in all details — the preview will then appear here.';

  @override
  String get landlordLandlordLabel => 'Landlord / person providing the home *';

  @override
  String get landlordMoveInDateLabel => 'Date of moving in';

  @override
  String get landlordSaveToVault => 'Save in vault';

  @override
  String get landlordSavedToVault => 'PDF saved in vault.';

  @override
  String get landlordSaving => 'Saving …';

  @override
  String get landlordTenantLabel => 'Person moving in (tenant) *';

  @override
  String get ledgerAdd => 'Entry';

  @override
  String get ledgerAmountLabel => 'Amount';

  @override
  String get ledgerBalance => 'Balance';

  @override
  String get ledgerDateLabel => 'Date';

  @override
  String ledgerDeleteMessage(String title) {
    return 'The entry “$title” will be deleted.';
  }

  @override
  String get ledgerDeleteTitle => 'Delete entry?';

  @override
  String get ledgerDeposit => 'Security deposit';

  @override
  String get ledgerEmpty =>
      'No entries. Record security deposit and rent payments here — they appear in the handover report.';

  @override
  String get ledgerEntryTitle => 'Ledger entry';

  @override
  String get ledgerExpense => 'Expense';

  @override
  String get ledgerIncoming => 'Income';

  @override
  String get ledgerInvalidAmount => 'Please enter a valid amount.';

  @override
  String get ledgerLocalNote =>
      'Purely local ledger for security deposit and rent. No payment takes place and no IBAN is required.';

  @override
  String get ledgerNoteLabel => 'Note';

  @override
  String get ledgerRent => 'Rent';

  @override
  String get ledgerTitleLabel => 'Description *';

  @override
  String get legalBackupText =>
      'Backups are encrypted with AES-256-GCM; the key is derived from your password using PBKDF2 (210,000 iterations). There is no password recovery: password lost = backup lost.';

  @override
  String get legalBackupTitle => 'Backup and password';

  @override
  String get legalDeadlinesText =>
      'All deadlines (e.g. registering your address at the citizens\' office, notice periods, mail forwarding order) are non-binding guide values. Legal deadlines may differ depending on place, contract and individual case — check locally and in your contract. The app does not provide legal advice.';

  @override
  String get legalDeadlinesTitle =>
      'Deadlines in checklist, documents and subscriptions';

  @override
  String get legalDepositRentText =>
      'The deposit and rent ledger is a purely private, local record. No payment takes place via the app, no IBAN is required and no payment service is integrated.';

  @override
  String get legalDepositRentTitle => 'Security deposit and rent';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nShort form (on every report PDF): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Handover report and signatures';

  @override
  String get legalHashChainText =>
      'Every signed report contains a SHA-256 hash chain. It makes subsequent changes to the recorded data detectable (verification possible in the app). It does not prevent changes and does not replace notarial or official procedures.';

  @override
  String get legalHashChainTitle => 'Hash chain';

  @override
  String get legalInventoryText =>
      'The values recorded in the inventory are the user\'s estimates. They are not a valuation and not a promise from an insurer.';

  @override
  String get legalInventoryTitle => 'Insurance inventory and estimates';

  @override
  String get legalPrivacyText =>
      'UmzugTresor does not collect any data, operates no servers, integrates no third-party SDKs and has no permission for internet or network status. All data remains locally on the device. Exports only take place when you actively save or share them via the system dialogue. The full privacy policy is included with the project under docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privacy';

  @override
  String get legalRedactionText =>
      'Redaction works on a raster basis: the page is rendered as an image, the selected areas are blacked out as pixels, and the result is a new PDF without a text layer. The redacted content is not included in the result. The original remains unchanged on the device — always check the result before passing it on and never accidentally pass on the original.';

  @override
  String get legalRedactionTitle => 'PDF redaction';

  @override
  String get legalRemindersText =>
      'Reminders are scheduled locally with inexact alarms (at approx. 09:00). Depending on the device manufacturer and battery optimisation, they may arrive late. For critical deadlines, also set your own alarm.';

  @override
  String get legalRemindersTitle => 'Reminders';

  @override
  String get legalTitle => 'Legal & Notes';

  @override
  String get metersAdd => 'Meter';

  @override
  String get metersAddTitle => 'Add meter reading';

  @override
  String get metersCheckTitle => 'Check meter reading';

  @override
  String get metersConfirmValue => 'Value is correct — save';

  @override
  String get metersCourseEmpty =>
      'No meter readings in the handovers for this flat yet.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Start value';

  @override
  String get metersCourseTitle => 'Meter history';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Total $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'New reading *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'The new reading ($current) is LOWER than the old reading ($previous). This is unusual and may indicate a reading or input error.\n\nOnly save if the value is really correct (e.g. meter replacement). The confirmed warning is shown in the report.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'The meter reading for $type will be deleted.';
  }

  @override
  String get metersDeleteTitle => 'Delete meter reading?';

  @override
  String get metersEditTitle => 'Edit meter reading';

  @override
  String get metersEmpty => 'No meter readings recorded yet.';

  @override
  String get metersInvalidReading => 'Please enter a valid new meter reading.';

  @override
  String get metersNoPhoto => 'No photo';

  @override
  String get metersNumberLabel => 'Meter number';

  @override
  String metersNumberSuffix(String number) {
    return 'No. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Old: $old · New: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Photo';

  @override
  String get metersPhotoPresent => 'Photo available';

  @override
  String get metersPreviousLabel => 'Old reading (optional)';

  @override
  String get metersTitle => 'Meter readings';

  @override
  String get metersTypeElectricity => 'Electricity';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Heating';

  @override
  String get metersTypeLabel => 'Meter type';

  @override
  String get metersTypeOther => 'Other';

  @override
  String get metersTypeWaterCold => 'Cold water';

  @override
  String get metersTypeWaterWarm => 'Hot water';

  @override
  String get metersUnitLabel => 'Unit';

  @override
  String get metersWarningLine => '⚠ Warning was confirmed';

  @override
  String get moneyEnterAmount => 'Please enter an amount';

  @override
  String get moneyInvalidAmount => 'Not a valid amount (e.g. 12.50)';

  @override
  String get moneyNegativeNotAllowed => 'Amount must not be negative';

  @override
  String get moreAboutText =>
      'Offline-first · no account · no advertising · no tracking. All data stays on this device; the app only uses the internet for the update check.';

  @override
  String get moreBackupSubtitle =>
      'Create or restore an encrypted .utvault backup';

  @override
  String get moreLegalSubtitle => 'Liability notes, deadlines, privacy';

  @override
  String get moreSearchSubtitle => 'Search all modules (local, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Design, reminders, photo import';

  @override
  String get moreStorageSubtitle => 'View storage usage and file checks';

  @override
  String get moreTemplatesSubtitle =>
      'CV, terminations, invoice and more — choose a design, fill in, save as PDF';

  @override
  String get moreTemplatesTitle => 'Templates & CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nAmount: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Change';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'The case “$title” will be permanently deleted with its photo entries.';
  }

  @override
  String get moveCaseDeleteTitle => 'Delete case?';

  @override
  String get moveCaseDeleteTooltip => 'Delete case';

  @override
  String get moveCaseFallbackTitle => 'Case';

  @override
  String get moveCaseLinkReceiptHint =>
      'Optional: link invoice/purchase receipt';

  @override
  String get moveCaseNoLink => 'No link';

  @override
  String get moveCaseNoReceiptLinked => 'No receipt linked';

  @override
  String get moveCaseNotFound => 'Case not found.';

  @override
  String get moveCasePhotoImportFailed => 'Photo could not be imported';

  @override
  String get moveCasePhotoRemoveTooltip => 'Remove photo';

  @override
  String get moveCasePhotosLoadFailed => 'Photos could not be loaded';

  @override
  String get moveCasePickReceiptTitle => 'Choose receipt';

  @override
  String get moveCaseSectionPhotos => 'Photos';

  @override
  String get moveCaseSectionReceipt => 'Purchase receipt from the vault';

  @override
  String get moveCaseStatusClosed => 'closed';

  @override
  String get moveCaseStatusInProgress => 'in progress';

  @override
  String get moveCaseStatusOpen => 'open';

  @override
  String get moveCaseStatusResolved => 'resolved';

  @override
  String get moveCaseTypeDamage => 'Damage';

  @override
  String get moveCaseTypeReturn => 'Return';

  @override
  String get moveCaseVaultError => 'Vault could not be loaded.';

  @override
  String get moveCaseVaultLoading => 'Loading vault …';

  @override
  String get moveCasesAddLabel => 'Case';

  @override
  String get moveCasesCreate => 'Create';

  @override
  String get moveCasesCreateTitle => 'Create case';

  @override
  String get moveCasesEmpty =>
      'No cases yet. Record returns and damage here — with photos and the purchase receipt from the vault.';

  @override
  String get moveCasesFieldAmount => 'Amount (optional)';

  @override
  String get moveCasesFieldDescription => 'Description';

  @override
  String get moveCasesFieldTitle => 'Title *';

  @override
  String get moveCasesTitle => 'Returns & Damage';

  @override
  String get moveDetailBoxesSubtitle =>
      'Create boxes, record items, maintain status';

  @override
  String get moveDetailBoxesTitle => 'Boxes';

  @override
  String get moveDetailCasesSubtitle =>
      'Cases with photos, status and purchase receipt from the vault';

  @override
  String get moveDetailChecklistSubtitle =>
      'German moving checklist with deadlines relative to moving day';

  @override
  String get moveDetailCostsSubtitle =>
      'Moving costs with budget progress bar and receipts';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'The move “$title” will be permanently deleted with all boxes, items, checklist points and costs.';
  }

  @override
  String get moveDetailDeleteTitle => 'Delete move?';

  @override
  String get moveDetailFindSubtitle =>
      'Search for an item — location, destination room and status at a glance';

  @override
  String get moveDetailFindTitle => 'Where is …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'From: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Export inventory with estimated values as PDF';

  @override
  String get moveDetailLabelsSubtitle => 'A4 sheet with cutting marks as PDF';

  @override
  String get moveDetailMovingDayOpen => 'Moving day open';

  @override
  String get moveDetailScanSubtitle =>
      'Scan label — the box opens directly (offline)';

  @override
  String get moveDetailTitle => 'Move';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Box $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDisassembly: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Door width $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Enter a search term — searching in boxes, items and their notes (including door width, stairwell and disassembly). All offline.';

  @override
  String get moveFindFieldLabel => 'Search for item, room or note';

  @override
  String get moveFindHintExample => 'e.g. drill, kitchen, stairwell';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Location: ';

  @override
  String get moveFindNoRoom => 'no destination room';

  @override
  String moveFindNotFound(String query) {
    return 'Nothing found for “$query”.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Destination room $room';
  }

  @override
  String get moveFindSearchFailed => 'The search could not be carried out.';

  @override
  String moveFindStairs(String note) {
    return '\nStairwell/access: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Where is …?';

  @override
  String get moveFormBudgetLabel => 'Budget (optional)';

  @override
  String get moveFormChecklistNote =>
      'When creating, the German moving checklist with relative deadlines to moving day is created automatically.';

  @override
  String get moveFormEditTitle => 'Edit move';

  @override
  String get moveFormInvalidAmount => 'Not a valid amount';

  @override
  String get moveFormMovingDayLabel => 'Moving day';

  @override
  String get moveFormMovingDayUnset =>
      'Not yet set (checklist deadlines need it)';

  @override
  String get moveFormNewAddress => 'New address';

  @override
  String get moveFormNewTitle => 'New move';

  @override
  String get moveFormOldAddress => 'Old address';

  @override
  String get moveFormSaving => 'Saving …';

  @override
  String get moveFormTitleLabel => 'Title *';

  @override
  String get moveFormTitleRequired => 'Please enter a title';

  @override
  String get moveListAddLabel => 'Move';

  @override
  String get moveListEmpty =>
      'No move yet.\nCreate a move — the German moving checklist will be created automatically with deadlines.';

  @override
  String get moveListTitle => 'Moves';

  @override
  String moveListToAddress(String address) {
    return 'To: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Moving day: $date';
  }

  @override
  String get moveMovingDayOpen => 'Moving day still open';

  @override
  String get moveNotFound => 'Move not found.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Active';

  @override
  String get moveStatusArchived => 'Archived';

  @override
  String get moveStatusDone => 'Completed';

  @override
  String get moveStatusPlanning => 'In planning';

  @override
  String get navHandover => 'Handover';

  @override
  String get navMore => 'More';

  @override
  String get navMove => 'Move';

  @override
  String get navStart => 'Home';

  @override
  String get navVault => 'Vault';

  @override
  String get notifyChannelDescription =>
      'Reminders of termination and expiry deadlines (local, without a server).';

  @override
  String get notifyChannelName => 'Deadline reminders';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Deadline: $title';
  }

  @override
  String get notifyDepositBody =>
      'The self-set deadline for the security deposit repayment has been reached — check the status.';

  @override
  String get notifyDepositTitle => 'Security deposit: repayment due';

  @override
  String get notifyExpiryBody =>
      'Contract/document will expire soon — check now.';

  @override
  String get notifyGuaranteeBody =>
      'The warranty end you entered is approaching — your own entry, not legal advice.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Warranty (your own entry) ends: $title';
  }

  @override
  String get notifyNoticeBody =>
      'The last day for termination is approaching — check now.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Terminate by: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'The self-set deadline for the service charge statement has been reached — check the status.';

  @override
  String get notifyUtilitiesTitle => 'Service charge statement: deadline';

  @override
  String get notifyWarrantyBody =>
      'The warranty entered ends soon — check now.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Warranty expires: $title';
  }

  @override
  String get offlineNote =>
      'Everything stays on your device — internet only for the update check, no account, no advertising.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString days',
      one: '1 day',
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
      other: '$valueString months',
      one: '1 month',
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
      other: '$valueString weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor needs no account and no cloud. All functions run on this device and all data stays here. The app only uses the internet for the update check — a small version file, without any data leaving your device.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Handover reports with hash chain and signatures, boxes with QR labels and scanner, checklist with deadlines — plus the vault for documents, subscriptions and the emergency card.';

  @override
  String get onboardingPage2Title => 'Handover, Move, Vault';

  @override
  String get onboardingPage3Text =>
      'Because nothing is stored in a cloud, you back up your data yourself: as an encrypted .utvault file with your password. Password lost = backup lost. Create a backup regularly under “More → Backup”.';

  @override
  String get onboardingPage3Title => 'Backup is your responsibility';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingWelcome => 'Welcome';

  @override
  String get pdfApply => 'Apply';

  @override
  String get pdfBackgroundLabel => 'Background:';

  @override
  String get pdfBold => 'Bold';

  @override
  String get pdfColorBlack => 'Black';

  @override
  String get pdfColorBlue => 'Blue';

  @override
  String get pdfColorChoose => 'Choose colour';

  @override
  String get pdfColorFieldLabel => 'Colour';

  @override
  String get pdfColorGreen => 'Green';

  @override
  String get pdfColorGrey => 'Grey';

  @override
  String get pdfColorLabel => 'Colour:';

  @override
  String get pdfColorPicker => 'Colour picker';

  @override
  String get pdfColorRed => 'Red';

  @override
  String get pdfColorSampled => 'Colour sampled from the page.';

  @override
  String get pdfColorWhite => 'White';

  @override
  String get pdfColorYellow => 'Yellow';

  @override
  String get pdfContinueToPlacement => 'Continue to placement';

  @override
  String get pdfCoverApplied =>
      'Area covered (new working file). Text or an image can now be placed at this point, or the result exported.';

  @override
  String get pdfCoverArea => 'Cover area';

  @override
  String get pdfCoverFailed => 'Covering failed';

  @override
  String get pdfCoverImageHere => 'Place image here';

  @override
  String get pdfCoverInfoBody =>
      'The rectangle is painted over in colour. The content underneath remains in the file and can be copied — to remove it permanently, please use “Truly redact”.';

  @override
  String get pdfCoverInfoTitle => 'Cover only visually';

  @override
  String get pdfCoverPhotoHint =>
      'Note: over photos or patterns, the covering may be visible. For such places, “Redact” is the cleaner choice.';

  @override
  String get pdfCoverPlaceTextTitle => 'Place text at this point';

  @override
  String get pdfCoverTextHere => 'Place text here';

  @override
  String get pdfDragAreaHint => 'Draw the area with your finger or the mouse:';

  @override
  String get pdfDuplicate => 'Duplicate';

  @override
  String get pdfEditAddTextBlock => 'Add text block';

  @override
  String get pdfEditAllHidden => 'All elements are hidden.';

  @override
  String get pdfEditApplyElements => 'Write elements onto the page';

  @override
  String get pdfEditApplyFailed => 'Applying failed';

  @override
  String get pdfEditElementsHeading => 'Elements (drawing order):';

  @override
  String get pdfEditElementsMode => 'Elements';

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
      other: '$countString elements',
      one: '1 element',
    );
    return '$_temp0 written onto page $pageString (new file).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'The font is recreated as closely as possible. The original font is only partially contained in the file and cannot be reused exactly.';

  @override
  String get pdfEditInfoBody =>
      '“Edit line”: tap a text line and replace it visually — the original text remains in the file and can still be found and copied; permanent removal is only possible via “Redact”. “Elements”: place new text, images and signatures onto the page. The signature is inserted as an image — not a digital (cryptographic) signature.';

  @override
  String get pdfEditInfoTitle => 'Two ways on one page';

  @override
  String get pdfEditLineMode => 'Edit line';

  @override
  String get pdfEditLineReplaced =>
      'Line replaced (new file). The original text remains in the file and can be copied.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString text lines detected — tap a line.',
      one: '1 text line detected — tap a line.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Longer replacement text is not automatically wrapped as in Word. After replacing, check that everything fits on the page.';

  @override
  String get pdfEditNewLineText => 'New line text';

  @override
  String get pdfEditNoLineHere => 'No text line at this point.';

  @override
  String get pdfEditNoTextLayer =>
      'This page has no text layer (scan) — line editing is not possible, elements are.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → redrawn as $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Page could not be loaded';

  @override
  String get pdfEditReplaceAction => 'Replace';

  @override
  String get pdfEditReplaceLineTitle => 'Replace line (visually)';

  @override
  String get pdfEditShowLines => 'Show detected lines';

  @override
  String get pdfEditTitle => 'Edit page';

  @override
  String get pdfEditToggleVisibility => 'Show/hide';

  @override
  String get pdfEditUnknownFont => 'unknown font';

  @override
  String get pdfEnterText => 'Please enter a text.';

  @override
  String get pdfExportCancelled => 'Export cancelled.';

  @override
  String get pdfExportCancelledShort => 'Cancelled.';

  @override
  String get pdfExportCurrent => 'Export current state';

  @override
  String get pdfExportCurrentSaved => 'Current state saved.';

  @override
  String get pdfExportCurrentShared => 'Current state was shared.';

  @override
  String get pdfExportFileSaved => 'File saved.';

  @override
  String get pdfExportFileShared => 'File was shared.';

  @override
  String get pdfExportNewPdfSaved => 'New PDF saved.';

  @override
  String get pdfExportNewPdfShared => 'New PDF was shared.';

  @override
  String get pdfExportPdfSaved => 'PDF saved.';

  @override
  String get pdfExportPdfShared => 'PDF was shared.';

  @override
  String get pdfExportRedactedSaved => 'Redacted PDF saved.';

  @override
  String get pdfExportRedactedShared => 'Redacted PDF was shared.';

  @override
  String get pdfExportResult => 'Export result';

  @override
  String get pdfExportResultInAppFolder =>
      'Result is in the app folder (export cancelled).';

  @override
  String get pdfExportStampedSaved => 'Stamped PDF saved.';

  @override
  String get pdfExportStampedShared => 'Stamped PDF was shared.';

  @override
  String get pdfEyedropper => 'Eyedropper';

  @override
  String get pdfImage => 'Image';

  @override
  String get pdfItalic => 'Italic';

  @override
  String get pdfLine => 'Line';

  @override
  String get pdfLoadFailed => 'PDF could not be read';

  @override
  String get pdfLock => 'Lock';

  @override
  String get pdfMoveDown => 'Move down';

  @override
  String get pdfMoveUp => 'Move up';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Page $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Annotations';

  @override
  String get pdfObjectsEmptyBody =>
      'This PDF contains no annotations and no form fields.';

  @override
  String get pdfObjectsEmptyTitle => 'No objects available';

  @override
  String get pdfObjectsFormFields => 'Form fields';

  @override
  String get pdfObjectsInfoBody =>
      'Removed objects are really gone in the result (no painting over). Form fields do not also appear as annotations — their widget annotation is removed with the field.';

  @override
  String get pdfObjectsInfoTitle => 'Annotations and form fields';

  @override
  String get pdfObjectsLoadFailed => 'Objects could not be read';

  @override
  String get pdfObjectsRemoveConfirm => 'Remove';

  @override
  String get pdfObjectsRemoveFailed => 'Removing failed';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objects will be removed from a new working copy. The original remains unchanged.',
      one:
          '1 object will be removed from a new working copy. The original remains unchanged.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Remove selection ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Remove objects?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objects removed (new working file). Export the result if everything fits.',
      one:
          '1 object removed (new working file). Export the result if everything fits.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Remove objects';

  @override
  String get pdfObjectsUnnamed => '(no name)';

  @override
  String get pdfPageColon => 'Page:';

  @override
  String get pdfPageLoadFailed => 'Page could not be rendered';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Apply order';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString pages will be removed from the working copy (original remains unchanged).',
      one:
          '1 page will be removed from the working copy (original remains unchanged).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Delete selection';

  @override
  String get pdfPagesDeleteTitle => 'Delete pages?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages deleted.',
      one: '1 page deleted.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Deleting, sorting, rotating and splitting pages works structurally — the text of the pages remains text. Changing existing text is not possible. The original remains unchanged; export the result at the end.';

  @override
  String get pdfPagesInfoTitle => 'Text is preserved';

  @override
  String get pdfPagesOrderApplied => 'New order applied.';

  @override
  String get pdfPagesRotateFirst => 'Rotate (first selection)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString rotated by 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages selected.',
      one: '1 page selected.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Split at selection';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Range page $startString–$endString saved as a separate file.';
  }

  @override
  String get pdfPagesSplitShared => 'Range was shared.';

  @override
  String get pdfPagesTapToSelect => 'Tap pages to select.';

  @override
  String get pdfPagesTitle => 'Manage pages';

  @override
  String get pdfPick => 'Select PDF';

  @override
  String pdfPickOther(String name) {
    return 'Select other PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Place image';

  @override
  String get pdfPlaceTextTitle => 'Place text';

  @override
  String get pdfPlacementApply => 'Place and export as new PDF';

  @override
  String get pdfPlacementFailed => 'Placement failed';

  @override
  String get pdfPlacementHint =>
      'Drag the element with your finger, scale it at the corner handle at the bottom right. The original remains unchanged — the result is a new file.';

  @override
  String get pdfPlacementUnknownElement => 'Unknown element.';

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

    return 'Position: $xString × $yString pt · Width: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Cover rectangle in colour, then place text/image';

  @override
  String get pdfProCreatePdf => 'Create PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Compose blank pages (text, image, shapes) and save in vault';

  @override
  String get pdfProCurrentDate => 'Current date';

  @override
  String get pdfProEnterStampText => 'Please enter a stamp text first.';

  @override
  String get pdfProFavorites => 'Favourites';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Stamp favourites could not be loaded';

  @override
  String get pdfProInfoBody =>
      'PDF Pro works structurally: existing text is preserved and can be copied. Honest limit: existing text can only be replaced visually (cover and rewrite) — the original text remains in the file in that case; permanent removal is only possible via raster redaction. The original always remains unchanged.';

  @override
  String get pdfProInfoTitle => 'Real editing with text layer';

  @override
  String get pdfProManagePagesSubtitle =>
      'Delete, reorder, rotate, split — with preview';

  @override
  String get pdfProManageSignatures => 'Manage stored signatures';

  @override
  String get pdfProManageSignaturesSubtitle => 'Create, view, delete';

  @override
  String get pdfProObjectsSubtitle =>
      'List and delete annotations and form fields';

  @override
  String get pdfProPageEditor => 'Edit page (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Tap a line and replace it — or place text, images and signatures onto the page';

  @override
  String get pdfProPageNumbers => 'Page numbers (“Page X of Y”)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages',
      one: '1 page',
    );
    return 'Select other PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Photo or image from a file';

  @override
  String get pdfProPlaceSignature => 'Place stored signature';

  @override
  String get pdfProPlaceSignatureSubtitle => 'Insert reusable signature';

  @override
  String get pdfProPlaceStamp => 'Place stamp';

  @override
  String get pdfProPlaceStampSubtitle => 'Text in a frame, red or grey';

  @override
  String get pdfProPlaceTextSubtitle => 'Free text with size and colour';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Search for text, cover it and rewrite — original text remains in the file';

  @override
  String get pdfProSaveFavorite => 'Save as favourite';

  @override
  String get pdfProStampAction => 'Stamp';

  @override
  String get pdfProStampAllTitle => 'Stamp on all pages';

  @override
  String get pdfProStampPages => 'Stamp page numbers / date';

  @override
  String get pdfProStampPagesSubtitle => 'On all pages, bottom centre';

  @override
  String get pdfRectangle => 'Rectangle';

  @override
  String get pdfReplaceAnyway => 'Replace anyway';

  @override
  String get pdfReplaceApplyExport => 'Replace and export as new PDF';

  @override
  String get pdfReplaceBgSampled => 'Background colour sampled from the page.';

  @override
  String get pdfReplaceCaseSensitive => 'Case-sensitive';

  @override
  String get pdfReplaceEnterQuery => 'Please enter a search text.';

  @override
  String get pdfReplaceEnterReplacement => 'Please enter a replacement text.';

  @override
  String get pdfReplaceFailed => 'Replacing failed';

  @override
  String get pdfReplaceFontNote =>
      'The font is recreated as closely as possible. The original font is only partially contained in the file and cannot be reused exactly. Longer replacement text is not automatically wrapped as in Word — after replacing, check that everything fits on the page.';

  @override
  String get pdfReplaceFontSizePositive =>
      'The font size must be greater than 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString matches found. Tap a highlighted match to replace it.',
      one: '1 match found. Tap a highlighted match to replace it.',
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
      other: '$countString matches on this page',
      one: '1 match on this page',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'The new text is written over the covered point. The original text remains in the file and can still be found and copied. To remove text permanently, use “Redact”.';

  @override
  String get pdfReplaceInfoTitle => 'Visual replacement';

  @override
  String pdfReplaceNoHit(String query) {
    return 'No match for “$query”.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'No match for “$query”. Note: page(s) $pages have no text layer (scan) — searching is not possible there.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Page(s) $pages have no text layer (scan) and were not searched.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nThe replacement may therefore be noticeable in the document. Replace anyway?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Replacement may be noticeable';

  @override
  String get pdfReplaceReplacementLabel => 'Replacement text';

  @override
  String get pdfReplaceSearchLabel => 'Search text';

  @override
  String get pdfReplaceSelectHitFirst => 'Please select a match first.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Selected: “$text” (page $pageString';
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
  String get pdfReplaceTitle => 'Replace text (visually)';

  @override
  String get pdfSaveSafTooltip => 'Save PDF (SAF)';

  @override
  String get pdfSaved => 'PDF saved.';

  @override
  String get pdfSearchButton => 'Search';

  @override
  String get pdfSearchFailed => 'Search failed';

  @override
  String pdfSelectedElement(String label) {
    return 'Selected: $label';
  }

  @override
  String get pdfShareTooltip => 'Share PDF';

  @override
  String get pdfShared => 'PDF was shared.';

  @override
  String get pdfSignature => 'Signature';

  @override
  String get pdfSizePtLabel => 'Size (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Size: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Tap the page …';

  @override
  String get pdfText => 'Text';

  @override
  String get pdfTextColorLabel => 'Text colour:';

  @override
  String get pdfToolsCompress => 'Compress PDF';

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

    return 'The result ($resultBytesString bytes) is not smaller than the original ($originalBytesString bytes). Nothing was exported — the original remains the better file.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Re-encode pages as images — honestly, with size comparison';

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

    return 'Compressed: $originalBytesString → $resultBytesString bytes.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Embed signature';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Place a stored or new signature freely on the page (not a qualified signature)';

  @override
  String get pdfToolsHowBody =>
      'Pages are processed on the device as images. The result is a new PDF without a text layer (pages are not searchable) and without the original\'s metadata. The original always remains unchanged.';

  @override
  String get pdfToolsHowTitle => 'How the tools work';

  @override
  String get pdfToolsMerge => 'Merge PDFs';

  @override
  String get pdfToolsMergeSubtitle =>
      'Multiple PDFs into one PDF in the chosen order';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Merged: $countString PDFs → new file created.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Place text, stamps and images, manage pages — the text layer is preserved';

  @override
  String get pdfToolsProcessing => 'Processing — large PDFs take a moment.';

  @override
  String get pdfToolsRedact => 'Truly redact (redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Areas are removed as pixels — not just painted over';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Draw signatures once and use them as often as you like';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Please select at least 2 PDFs.';

  @override
  String get pdfToolsTitle => 'PDF tools';

  @override
  String get pdfUnlock => 'Unlock';

  @override
  String get redactApply => 'Apply';

  @override
  String get redactApplyExport => 'Redact and export as new PDF';

  @override
  String get redactConfirmLabel => 'Redact';

  @override
  String get redactConfirmMessage =>
      'The marked areas will be permanently blacked out as pixels on a raster copy of the page. The result is a new PDF without a text layer; the original remains unchanged. Check the result before passing it on.';

  @override
  String get redactConfirmTitle => 'Really redact?';

  @override
  String get redactDeleteProfileTooltip => 'Delete profile';

  @override
  String get redactDragHint => 'Draw areas with your finger or the mouse:';

  @override
  String get redactFailed => 'Redaction failed';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString areas',
      one: '1 area',
    );
    return 'The current areas on this page will be replaced by the $_temp0 of the profile. Profiles are page-independent (relative coordinates): on pages with a different format, the areas are relatively in the same place, but may cover different content — check the markings before redacting.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Apply profile “$name”?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profile “$name” is damaged';
  }

  @override
  String get redactProfileDeleteFailed => 'Profile could not be deleted';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Really delete profile “$name”?';
  }

  @override
  String get redactProfileDeleteTitle => 'Delete profile?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profile “$name” has no areas.';
  }

  @override
  String get redactProfileNameLabel => 'Profile name (e.g. ID copy)';

  @override
  String get redactProfileSaveFailed => 'Profile could not be saved';

  @override
  String get redactProfileSaveTitle => 'Save profile';

  @override
  String redactProfileSaved(String name) {
    return 'Profile “$name” saved.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profiles could not be loaded';

  @override
  String get redactProfilesNote =>
      'Profiles are page-independent (relative coordinates). Applying replaces the areas of the currently selected page — always only after confirmation.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString areas',
      one: '1 area',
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

    return 'Area $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Label for area $indexString';
  }

  @override
  String get redactRemoveRegion => 'Remove area';

  @override
  String get redactSaveRegionsAsProfile => 'Save areas as profile';

  @override
  String get redactSavedProfiles => 'Saved profiles';

  @override
  String get redactTitle => 'Truly redact';

  @override
  String get redactVerifyButton => 'Check redaction (verification check)';

  @override
  String get redactVerifyCoveredTitle => 'Terms covered in the original:';

  @override
  String get redactVerifyFailed => 'Verification check failed';

  @override
  String get redactVerifyImportant =>
      'Important: the check examines the text layer. It cannot see what would remain readable in the image itself — compare the list of terms above with the result image before passing it on.';

  @override
  String get redactVerifyNoText =>
      'There was no readable text under the redacted areas (e.g. scan without text layer) — the text check could not check any terms. Check the result image yourself.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Only partially covered — please check in the result image: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'All covered terms can no longer be found in the result.';

  @override
  String get redactVerifyRasterNote =>
      'The result is a raster image without a text layer — terms there are not searchable or copyable.';

  @override
  String get redactVerifyTitle => 'Redaction verification check';

  @override
  String redactVerifyWarning(String terms) {
    return 'Warning: these terms were still found in the result: $terms';
  }

  @override
  String get redactWhyBody =>
      'Simple painting over leaves the text in the PDF — it remains copyable. Here the page is rendered as an image and the areas are replaced as pixels. Price: the result is an image PDF without a text layer and is not searchable. The original always remains unchanged.';

  @override
  String get redactWhyTitle => 'Why raster redaction?';

  @override
  String get reminderAddButton => 'Add reminder';

  @override
  String get reminderAnchorContractEnd => 'Contract end';

  @override
  String get reminderAnchorFieldLabel => 'Reference point';

  @override
  String get reminderAnchorNoticeDay => 'Termination day';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset before the $anchor → anchor date missing';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset before → reminder on $date';
  }

  @override
  String get reminderValueFieldLabel => 'Value';

  @override
  String get reminderWholeNumberError =>
      'Please enter a whole number of at least 1.';

  @override
  String get roomsAdd => 'Room';

  @override
  String get roomsAddDefect => 'Add defect';

  @override
  String get roomsAddTitle => 'Add room';

  @override
  String get roomsConditionDefect => 'Defects';

  @override
  String get roomsConditionHeader => 'Condition';

  @override
  String roomsConditionLine(String condition) {
    return 'Condition: $condition';
  }

  @override
  String get roomsConditionOk => 'in order';

  @override
  String get roomsConditionOpen => 'open';

  @override
  String get roomsConditionUninspected => 'not checked';

  @override
  String get roomsDefectCostHelper =>
      'For the deposit settlement when moving out; empty = not quantified.';

  @override
  String get roomsDefectCostInvalid => 'Not a valid amount (e.g. 120.50)';

  @override
  String get roomsDefectCostLabel => 'Repair costs (optional)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'The defect “$title” will be deleted with all photos.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Delete defect?';

  @override
  String get roomsDefectDeleteTooltip => 'Delete defect';

  @override
  String get roomsDefectDescLabel => 'Description';

  @override
  String get roomsDefectEditTitle => 'Edit defect';

  @override
  String get roomsDefectTitleLabel => 'Description *';

  @override
  String get roomsDefectsHeader => 'Defects';

  @override
  String get roomsDeleteRoom => 'Delete room';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'The room “$name” will be deleted with all defects and photos.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Delete room?';

  @override
  String get roomsEmpty => 'No rooms available.';

  @override
  String get roomsNameLabel => 'Room name';

  @override
  String get roomsNoDefects => 'No defects in this room.';

  @override
  String get roomsNotFound => 'Room not found.';

  @override
  String get roomsPhotoImportFailed => 'Photo could not be imported';

  @override
  String get roomsPhotosLoadFailed => 'Photos could not be loaded';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Repair costs: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Repair costs: not quantified';

  @override
  String get roomsRoom => 'Room';

  @override
  String get roomsTitle => 'Rooms & Defects';

  @override
  String get save => 'Save';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'This box was not found (box $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Foreign QR code (will not be executed):\n$code';
  }

  @override
  String get scanHint =>
      'Hold a box label in the frame — the box opens directly. Works completely offline.';

  @override
  String get scanTitle => 'Scan QR code';

  @override
  String get scanTorchTooltip => 'Torch';

  @override
  String get search => 'Search';

  @override
  String get searchBoxGone => 'Box no longer exists.';

  @override
  String get searchBoxItems => 'Box contents';

  @override
  String get searchBoxes => 'Boxes';

  @override
  String get searchChecklist => 'Checklist';

  @override
  String get searchDocuments => 'Documents';

  @override
  String get searchEmptyPrompt => 'Enter a search term to search all modules.';

  @override
  String get searchEntryGone => 'Entry no longer exists.';

  @override
  String get searchFieldLabel => 'Search';

  @override
  String get searchHandovers => 'Handovers';

  @override
  String get searchHintExample =>
      'e.g. food processor, tenancy agreement, address registration …';

  @override
  String get searchLedger => 'Entries';

  @override
  String get searchLocalNote =>
      'Search runs entirely on this device (FTS5 index). No data is sent.';

  @override
  String get searchNoDetailPage => 'There is no detail page for this result.';

  @override
  String searchNoResults(String query) {
    return 'No results for “$query”.';
  }

  @override
  String get searchOther => 'Other';

  @override
  String get searchSubscriptions => 'Subscriptions & contracts';

  @override
  String get searchTaskGone => 'Task no longer exists.';

  @override
  String get searchTemplateDrafts => 'Template drafts';

  @override
  String get seedItemBroadcastFee => 'Re-register broadcasting licence fee';

  @override
  String get seedItemCarInsurance =>
      'Re-register car (if applicable), change address with insurers';

  @override
  String get seedItemDefrostFridge => 'Defrost fridge, use up frozen food';

  @override
  String get seedItemDepositReturn =>
      'Track security deposit repayment for old flat';

  @override
  String get seedItemDepositReturnDesc =>
      'Document in the deposit ledger of the handover.';

  @override
  String get seedItemHandoverProtocol =>
      'Handover report for old and new flat with photos + signature';

  @override
  String get seedItemInternet => 'Move or newly set up internet/telephone';

  @override
  String get seedItemKeyHandoverDates =>
      'Arrange key handover appointments old/new';

  @override
  String get seedItemLeaseSigned =>
      'Tenancy agreement for new flat signed, security deposit clarified';

  @override
  String get seedItemMailForwarding =>
      'Set up mail forwarding order with the postal service';

  @override
  String get seedItemMeterPhotos => 'Photograph meter readings in old flat';

  @override
  String get seedItemMeterPhotosDesc =>
      'Best recorded directly in the Handover module.';

  @override
  String get seedItemMovers =>
      'Book removal company/transport or organise helpers';

  @override
  String get seedItemMovingDay =>
      'Moving day: count boxes, QR scan when loading/unloading';

  @override
  String get seedItemNamePlates =>
      'Name plates on doorbell/mailbox, check flat for defects';

  @override
  String get seedItemNotifyAddress =>
      'Inform employer, health insurer, bank of new address';

  @override
  String get seedItemPackingSupplies =>
      'Get boxes, packing material, labels; declutter';

  @override
  String get seedItemRegistration =>
      'Register address at the citizens\' office';

  @override
  String get seedItemRegistrationDesc =>
      'Usual deadline: 14 days after moving in — please check locally.';

  @override
  String get seedItemStandingOrders =>
      'Check standing orders and subscriptions for new address/costs';

  @override
  String get seedItemTerminateOld => 'Terminate old flat in due time';

  @override
  String get seedItemTerminateOldDesc =>
      'Check the deadline in your own tenancy agreement.';

  @override
  String get seedItemUnpackInventory =>
      'All boxes unpacked? Export inventory for home contents insurance';

  @override
  String get seedItemUtilities =>
      'Electricity/gas: deregister old, register new';

  @override
  String get seedItemUtilitiesDesc =>
      'Note meter readings on handover day (Handover module).';

  @override
  String get seedKeyTypeBasement => 'Basement';

  @override
  String get seedKeyTypeFlat => 'Flat';

  @override
  String get seedKeyTypeFrontDoor => 'Front door';

  @override
  String get seedKeyTypeGarage => 'Garage';

  @override
  String get seedKeyTypeMailbox => 'Mailbox';

  @override
  String get seedKeyTypeOther => 'Other';

  @override
  String get seedRoomBalcony => 'Balcony/Terrace';

  @override
  String get seedRoomBasement => 'Basement';

  @override
  String get seedRoomBathroom => 'Bathroom';

  @override
  String get seedRoomBedroom => 'Bedroom';

  @override
  String get seedRoomGarage => 'Garage/Parking space';

  @override
  String get seedRoomHallway => 'Hallway';

  @override
  String get seedRoomKidsRoom => 'Children\'s room';

  @override
  String get seedRoomKitchen => 'Kitchen';

  @override
  String get seedRoomLivingRoom => 'Living room';

  @override
  String get seedRoomOffice => 'Office';

  @override
  String get seedRoomStorage => 'Storage room';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Settings';

  @override
  String get settingsBackupReminderSubtitle =>
      'Note if no backup has ever been created or none for more than 30 days.';

  @override
  String get settingsBackupReminderTitle =>
      'Backup reminder on the home screen';

  @override
  String get settingsBrowserOpenFailed =>
      'The browser could not be opened — please visit the address above manually.';

  @override
  String get settingsCheckUpdates => 'Check for updates';

  @override
  String get settingsCopyDiagnostics => 'Copy diagnostic information';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copies app version and device information to the clipboard. Nothing is sent automatically.';

  @override
  String get settingsDiagnosticsCopied => 'Diagnostic information copied.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nSchema version: $schemaString\nPlatform: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Blocks the update check completely: no internet access takes place at all — not even for “Check for updates”.';

  @override
  String get settingsForceOfflineTitle => 'Force offline mode';

  @override
  String get settingsInstalledVersion => 'Installed version';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageHint =>
      'Language of the app interface. “System language” uses your device language if it is supported, otherwise English.';

  @override
  String get settingsLanguageSystem => 'System language';

  @override
  String get settingsOpenReleasePage => 'Open release page';

  @override
  String get settingsReminderLeadEmpty =>
      'Please enter at least one valid lead time.';

  @override
  String get settingsReminderLeadHelper =>
      'E.g. “14,3” = 14 and 3 days before the deadline. Inexact alarms are used (no exact alarm); reminders arrive at approx. 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Please enter only whole numbers, separated by commas — not saved.';

  @override
  String get settingsReminderLeadLabel =>
      'Reminder lead time (days, comma-separated)';

  @override
  String get settingsReminderLeadSaved => 'Lead time saved.';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionDiagnostics => 'Diagnostics';

  @override
  String get settingsSectionPhotos => 'Photos';

  @override
  String get settingsSectionReminders => 'Reminders';

  @override
  String get settingsSectionUpdates => 'Updates';

  @override
  String get settingsStripExifSubtitle =>
      'Removes GPS locations, among other things, from imported photos. Can be changed per photo in the import dialogue.';

  @override
  String get settingsStripExifTitle => 'Remove EXIF data on import (default)';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Version $version is available';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Version $version is available.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'The update check is blocked by forced offline mode.';

  @override
  String get settingsUpdateCheckFailed =>
      'Check not possible at the moment (no network or server unreachable) — the app continues to work normally offline.';

  @override
  String get settingsUpdateInfoText =>
      'The app works entirely offline. Only the update check uses the internet: it downloads a small version file and compares the version — no data from your device is sent. You download updates yourself via the release page; the app installs nothing by itself.';

  @override
  String get settingsUpdateUpToDate => 'You are up to date.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Sign anyway';

  @override
  String get signBackToCheck => 'Back to check';

  @override
  String get signBothRequired =>
      'Both signatures are required (please sign properly, not just tap).';

  @override
  String get signChooseTitle => 'Choose signature';

  @override
  String get signClearSignature => 'Clear signature';

  @override
  String get signConfirmMessage =>
      'After signing, the report is locked and can no longer be changed. The hash chain is frozen. Corrections are then only possible as a new version.';

  @override
  String get signConfirmTitle => 'Sign handover?';

  @override
  String signCreatedOn(String date) {
    return 'Created on $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'The signature “$name” will be deleted with its files. PDFs already created remain unchanged.';
  }

  @override
  String get signDeleteTitle => 'Delete signature?';

  @override
  String get signDeleteTooltip => 'Delete signature';

  @override
  String get signDeleted => 'Signature deleted.';

  @override
  String get signDisclaimerShort =>
      'The signatures are simple electronic signatures and not a qualified electronic signature under eIDAS. The hash chain makes subsequent changes detectable.';

  @override
  String get signDisclaimerTime =>
      'Note: times come from the device clock and are not tamper-proof. The signatures are not a qualified electronic signature under eIDAS.';

  @override
  String get signDrawNew => 'Draw new';

  @override
  String get signDrawNewEllipsis => 'Draw new …';

  @override
  String get signDrawTitle => 'Draw signature';

  @override
  String get signEmptyOrTooShort => 'The signature is empty or too short.';

  @override
  String get signEmptyText =>
      'No signature stored yet.\nDraw a signature and use it as often as you like for embedding in PDFs.';

  @override
  String get signFileMissing => 'File missing!';

  @override
  String get signImageNote =>
      'The signature is inserted as an image. This is not a digital (cryptographic) signature.';

  @override
  String get signIncompleteText =>
      'These points are still missing. You can now go back to the check or deliberately sign anyway.';

  @override
  String get signIncompleteTitle => 'Report is still incomplete';

  @override
  String get signInfoBody =>
      'Draw once, place on PDF pages as often as you like. Only the stroke drawing (transparent) is stored — this is not a qualified electronic signature under eIDAS.';

  @override
  String get signInfoTitle => 'What are stored signatures for?';

  @override
  String get signIntro =>
      'Both parties sign directly on the device. The hash chain is then calculated and the handover is locked.';

  @override
  String signLandlordSignature(String name) {
    return 'Landlord signature ($name)';
  }

  @override
  String get signNameHint => 'e.g. My name';

  @override
  String get signNameLabel => 'Name of the signature';

  @override
  String get signNameRequired => 'Please enter a name for the signature.';

  @override
  String get signNavSubtitleSigned => 'Check signatures and hash chain';

  @override
  String get signNavSubtitleUnsigned =>
      'Tenant and landlord sign, freeze hash chain';

  @override
  String get signNoneYetLong =>
      'No stored signature yet — first create one under “Stored signatures”.';

  @override
  String get signNoneYetShort => 'No signature stored yet — create one first.';

  @override
  String get signNowButton => 'Sign now and lock';

  @override
  String get signPadLabel => 'Signature';

  @override
  String get signPlaceTitle => 'Place signature';

  @override
  String get signRenderFailed => 'The signature could not be rendered.';

  @override
  String get signSaved => 'Signature saved.';

  @override
  String get signSavedFile => 'Signature saved (SVG file)';

  @override
  String get signSavedTitle => 'Stored signatures';

  @override
  String get signSignedSubtitle => 'This handover is locked.';

  @override
  String get signSignedTitle => 'Signed';

  @override
  String get signSigningButton => 'Signing …';

  @override
  String get signSuccess => 'Handover signed and locked.';

  @override
  String signTenantSignature(String name) {
    return 'Tenant signature ($name)';
  }

  @override
  String get signTitle => 'Sign';

  @override
  String get signUndoStroke => 'Undo last stroke';

  @override
  String get signViewTitle => 'View signatures';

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
      other: '$charsString characters',
      one: '1 character',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString words',
      one: '1 word',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString lines',
      one: '1 line',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 characters';

  @override
  String storageDeleteExportMessage(String name) {
    return '“$name” will be permanently deleted.';
  }

  @override
  String get storageDeleteExportTitle => 'Delete export?';

  @override
  String get storageDeleteExportTooltip => 'Delete export';

  @override
  String storageDeleteFileMessage(String path) {
    return '“$path” will be permanently deleted. This cannot be undone.';
  }

  @override
  String get storageDeleteFileTitle => 'Delete file?';

  @override
  String get storageDeleteFileTooltip => 'Delete file';

  @override
  String get storageEmptyReport => 'No report available.';

  @override
  String get storageExportsSection => 'Exports';

  @override
  String get storageHealthSubtitle =>
      'Extended check: database, search index, files, hash chains, permissions, update and offline status. Read-only; repairs only on explicit action.';

  @override
  String get storageIntegrityError => 'Database integrity: ERROR';

  @override
  String get storageIntegrityNote =>
      'Checked with PRAGMA integrity_check. If there are errors, please restore a backup from an intact file.';

  @override
  String get storageIntegrityOk => 'Database integrity: OK';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString media files',
      one: '1 media file',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'No export files available.';

  @override
  String get storageNoOrphans => 'No orphans found.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString files with no reference',
      one: '1 file with no reference',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'These files are no longer used by any entry. Deleting is permanent.';

  @override
  String get storageOrphansSection => 'Media files with no reference (orphans)';

  @override
  String get storageTitle => 'Storage & Integrity';

  @override
  String storageTotalSize(String size) {
    return 'Total size: $size';
  }

  @override
  String get subAddTitle => 'Add subscription';

  @override
  String get subAmountLabel => 'Amount';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/month)';
  }

  @override
  String get subBillingLabel => 'Billing';

  @override
  String subCancelBySuffix(String date) {
    return '\nTerminate by: $date';
  }

  @override
  String get subCycleHalfyearly => 'half-yearly';

  @override
  String get subCycleMonthly => 'monthly';

  @override
  String get subCycleQuarterly => 'quarterly';

  @override
  String get subCycleWeekly => 'weekly';

  @override
  String get subCycleYearly => 'yearly';

  @override
  String get subDeadlinePassedSuffix => ' — deadline passed!';

  @override
  String subDeleteMessage(String title) {
    return 'The subscription “$title” will be deleted.';
  }

  @override
  String get subDeleteTitle => 'Delete subscription?';

  @override
  String get subEditTitle => 'Edit subscription';

  @override
  String get subEmpty =>
      'No subscriptions or contracts recorded.\nEnter your current contracts to keep an eye on monthly and yearly costs and notice periods.';

  @override
  String get subFab => 'Subscription';

  @override
  String subMarkCancelledMessage(String title) {
    return 'The subscription “$title” will be marked as terminated and no longer counts towards the monthly burden.';
  }

  @override
  String get subMarkCancelledTitle => 'Mark as terminated?';

  @override
  String get subMarkCancelledTooltip => 'Mark as terminated';

  @override
  String get subMonthlyTotalTitle => 'Monthly burden of all subscriptions';

  @override
  String get subNextRenewalLabel => 'Next renewal / contract end';

  @override
  String get subNotFound => 'Subscription not found.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Terminate by: $deadline (renewal: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '“Terminate by” = renewal minus notice period.';

  @override
  String subPerYear(String amount) {
    return 'per year: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projection: $monthly per month · $yearly per year';
  }

  @override
  String get subProviderLabel => 'Provider';

  @override
  String subRenewalSuffix(String date) {
    return '\nRenewal: $date';
  }

  @override
  String get subTitle => 'Subscriptions & Contracts';

  @override
  String get termAidCatAll => 'All';

  @override
  String get termAidCatBehoerde => 'Authorities & Evidence';

  @override
  String get termAidCatGeld => 'Money & Security Deposit';

  @override
  String get termAidCatUebergabe => 'Handover';

  @override
  String get termAidCatUmzug => 'Move & Logistics';

  @override
  String get termAidCatVertrag => 'Contract & Termination';

  @override
  String get termAidDisclaimer =>
      'Brief guidance for everyday life — not legal advice.';

  @override
  String get termAidEntrySubtitle =>
      'German technical terms translated and briefly explained';

  @override
  String get termAidExplanationLabel => 'Explanation in German';

  @override
  String get termAidGermanLabel => 'German term';

  @override
  String get termAidIntro =>
      'German technical terms relating to renting and moving — translated and briefly explained, so that you can correctly classify letters, contracts and documents.';

  @override
  String get termAidNoResults => 'No term found.';

  @override
  String get termAidSearchHint => 'Search for a term …';

  @override
  String get termAidTitle => 'German Terminology Aid';

  @override
  String tplAddEntry(String label) {
    return '$label: Add entry';
  }

  @override
  String get tplAddItem => 'Add item';

  @override
  String get tplAlignCenter => 'Centred';

  @override
  String get tplAlignLeft => 'Left';

  @override
  String get tplApply => 'Apply';

  @override
  String get tplChangeDesign => 'Change design';

  @override
  String get tplChoosePhoto => 'Choose photo';

  @override
  String get tplContinueToForm => 'Continue to form';

  @override
  String get tplContinueToText => 'Continue to text';

  @override
  String get tplCreatePdf => 'Create PDF';

  @override
  String get tplCustomRateHint => 'e.g. 8.5';

  @override
  String get tplCustomRateLabel => 'Custom rate (in percent)';

  @override
  String get tplDesignIntro =>
      'First choose a design. You can change it later with the same data.';

  @override
  String get tplDocumentGone => 'This document no longer exists.';

  @override
  String get tplDocumentNotFound => 'Document not found';

  @override
  String get tplDocumentTextLabel => 'Document text (freely editable)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Entry $numberString';
  }

  @override
  String get tplExport => 'Export';

  @override
  String get tplExportCancelled => 'Export cancelled.';

  @override
  String get tplFillAtLeastOneItem => 'Please fill in at least one item.';

  @override
  String tplFillField(String label) {
    return 'Please fill in “$label”.';
  }

  @override
  String get tplFullTextNote => 'The full text is always adopted into the PDF.';

  @override
  String get tplItemDescription => 'Description';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Item $numberString';
  }

  @override
  String get tplItemQuantity => 'Quantity';

  @override
  String get tplItemUnitPrice => 'Unit price';

  @override
  String get tplItems => 'Items';

  @override
  String get tplPdfSaved => 'PDF saved.';

  @override
  String get tplPdfSavedToVault => 'PDF saved in vault.';

  @override
  String get tplPdfShared => 'PDF was shared.';

  @override
  String get tplPhotoTaken => 'Photo adopted.';

  @override
  String get tplRemoveEntry => 'Remove entry';

  @override
  String get tplRemoveItem => 'Remove item';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Required field missing: $label';
  }

  @override
  String get tplReset => 'Reset';

  @override
  String get tplSaveToVault => 'Save in vault';

  @override
  String get tplSaveToVaultAgain => 'Save in vault again';

  @override
  String get tplSavedInVaultBanner => 'This PDF is saved in the vault.';

  @override
  String get tplShare => 'Share';

  @override
  String get tplSmallBusinessNote => 'Small business (§ 19 UStG): no VAT.';

  @override
  String get tplStepDesign => 'Design';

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

    return 'Step $stepString of $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Text';

  @override
  String tplTotalsGross(String gross) {
    return 'Total: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Net $net · VAT $vat';
  }

  @override
  String get tplTypoAccentColor => 'Accent/header band colour';

  @override
  String get tplTypoBodyText => 'Body text';

  @override
  String get tplTypoBodyWeight => 'Body text weight';

  @override
  String get tplTypoCustomColorLabel => 'Custom colour (hex, e.g. 37474F)';

  @override
  String get tplTypoDefault => 'Default';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — changes are saved with the draft.';
  }

  @override
  String get tplTypoFontFamily => 'Font family';

  @override
  String get tplTypoFontSizeTotal => 'Overall font size';

  @override
  String get tplTypoHeaderAlign => 'Header alignment';

  @override
  String get tplTypoHeadingLetterSpacing => 'Heading letter spacing';

  @override
  String get tplTypoHeadingWeight => 'Heading weight';

  @override
  String get tplTypoHeadings => 'Headings';

  @override
  String get tplTypoLineSpacing => 'Line spacing';

  @override
  String get tplTypoOverflowWarning =>
      'Note: the size chosen is very large. Long sections may therefore flow onto further pages or overflow in fixed layouts (sidebar/header band) — the preview shows the result unchanged.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Text colour';

  @override
  String get tplTypography => 'Typography';

  @override
  String get tplWeightBold => 'Bold';

  @override
  String get tplWeightLight => 'Light';

  @override
  String get tplWeightMedium => 'Medium';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Thin';

  @override
  String get unitDays => 'Days';

  @override
  String get unitMonths => 'Months';

  @override
  String get unitWeeks => 'Weeks';

  @override
  String get vaultCategoryContract => 'Contract';

  @override
  String get vaultCategoryIdCopy => 'ID/card copy';

  @override
  String get vaultCategoryInsurance => 'Insurance';

  @override
  String get vaultCategoryInvoice => 'Invoice';

  @override
  String get vaultCategoryOther => 'Other';

  @override
  String get vaultCategoryWarranty => 'Warranty';

  @override
  String get vaultCreateImportFile => 'Import file';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Put an existing file (PDF, image, text …) in the vault';

  @override
  String get vaultCreateNewTextDoc => 'New text document';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Write in the editor — with formatting, tables and images, editable again at any time';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · terminate by $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · ends $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · reminder on';

  @override
  String get vaultDocumentFab => 'Document';

  @override
  String get vaultEmergencyTileSubtitle => 'Emergency data as printable PDF';

  @override
  String get vaultEmptyCategory => 'No documents in this category.';

  @override
  String get vaultEmptyDocuments =>
      'No documents in the vault yet.\nDocuments are imported via file selection and stay on the device.';

  @override
  String get vaultFilterAll => 'All';

  @override
  String get vaultNotes => 'Notes';

  @override
  String get vaultNotificationsNotAllowed =>
      'Notifications are not allowed — the deadline remains visible in the app, but no reminder will arrive.';

  @override
  String get vaultPdfToolsTile => 'PDF tools';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Merge, compress, embed signature, truly redact';

  @override
  String get vaultSaving => 'Saving …';

  @override
  String get vaultShare => 'Share';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle => 'Monthly/yearly costs and notice periods';

  @override
  String get vaultTitle => 'Vault & Deadlines';

  @override
  String get vaultTitleRequired => 'Please enter a title';

  @override
  String get vaultUnitLabel => 'Unit';

  @override
  String get csvAddColumn => 'Add column';

  @override
  String get csvAddRow => 'Add row';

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

    return 'Cell $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Delete column';

  @override
  String get csvDeleteRow => 'Delete row';

  @override
  String get csvEditorTitle => 'Table editor';

  @override
  String get csvExportCsv => 'Export as CSV';

  @override
  String get csvExportPdf => 'Export as PDF';

  @override
  String get csvFilterHint => 'Filter (filter rows)';

  @override
  String get csvFormulaHint =>
      'Note: Content starting with =, +, - or @ is neutralized as text on export.';

  @override
  String get csvFormulaWarning =>
      'Some cells start with =, +, - or @. When saving and exporting, they are neutralized as text so spreadsheet programs do not execute them as formulas.';

  @override
  String get csvFormulaWarningTitle => 'Formula protection active';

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

    return 'Delimiter: $delimiter · Encoding: $encoding · $rowsString rows · $colsString columns';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Preview limited to the first $countString rows.';
  }

  @override
  String get csvSortAsc => 'Sort ascending';

  @override
  String get csvSortDesc => 'Sort descending';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'The table has $cellsString cells — the editor supports at most $maxString cells.';
  }

  @override
  String get docEditRaw => 'Edit raw text';

  @override
  String get docFind => 'Find';

  @override
  String get docFindHint => 'Search text';

  @override
  String get docFindNext => 'Next';

  @override
  String get docFindPrevious => 'Previous';

  @override
  String get docNoMatches => 'No matches';

  @override
  String get docReplace => 'Replace';

  @override
  String get docReplaceAll => 'Replace all';

  @override
  String get docReplaceHint => 'Replacement';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString replacements made.';
  }

  @override
  String get docxStructExportDocx => 'Export as DOCX';

  @override
  String get docxStructExportPdf => 'Export as PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Heading $levelString';
  }

  @override
  String get docxStructHint =>
      'Tap a block to edit its text. Formatting and images are preserved.';

  @override
  String get docxStructListItem => 'List item';

  @override
  String get docxStructParagraph => 'Paragraph';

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

    return 'Table ($rowsString rows, $colsString columns)';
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

    return 'Cell $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Structure editor';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'The document has $paragraphsString paragraphs — the structure editor supports at most $maxString paragraphs.';
  }

  @override
  String get errCsvUnclosedQuote => 'The CSV file contains an unclosed quote.';

  @override
  String get errTextOddUtf16Length =>
      'The text file is damaged (odd byte count for UTF-16).';

  @override
  String get errZipEntryTooLarge => 'An entry in the archive is too large.';

  @override
  String get errZipInvalid => 'The archive is not a valid ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'The archive has a suspicious compression ratio and was rejected.';

  @override
  String get errZipTooLarge => 'The archive is too large overall.';

  @override
  String get errZipTooManyEntries => 'The archive contains too many entries.';

  @override
  String get errZipUnsafeName =>
      'The archive contains an unsafe file name and was rejected.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Encoding: $encoding · Line ending: $lineEnding · Version $versionString';
  }

  @override
  String get extDocImportedLabel => 'Imported';

  @override
  String get extDocLegacyFormat =>
      'This legacy format (.doc/.odt) can only be stored and shared. To edit it, please convert it to a modern format first (e.g. DOCX).';

  @override
  String get extDocLegacyTitle => 'Legacy format — view only';

  @override
  String get extDocOpenEditor => 'Open in editor (encoding preserved)';

  @override
  String get extDocProvenanceTitle => 'Origin';

  @override
  String get extDocReadFailed => 'The file could not be read.';

  @override
  String get extDocRedo => 'Redo';

  @override
  String get extDocSaveBackFailed =>
      'Saving back to the original failed — the vault copy was saved.';

  @override
  String get extDocSaveBackNoGrant =>
      'No write permission for the original — the vault copy was saved.';

  @override
  String get extDocSaveToOriginal => 'Save to original';

  @override
  String get extDocSavedToOriginal => 'Saved to the original and the vault.';

  @override
  String get extDocTooLarge => 'The file is too large to open.';

  @override
  String get extDocTooLargeForEditor => 'The file is too large for the editor.';

  @override
  String get extDocUndo => 'Undo';

  @override
  String get extDocUnsupported => 'This format can only be stored and shared.';

  @override
  String get extDocVersionLabel => 'Version';
}
