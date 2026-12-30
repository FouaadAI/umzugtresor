// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get add => 'Προσθήκη';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Για $countString παράδοση/-σεις δεν υπάρχουν hash συστατικών (παλαιά δεδομένα) — εκεί ισχύει μόνο το συνολικό αποτέλεσμα της αλυσίδας.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Αποκλίνον/-τα συστατικό/-ά: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Παράδοση $label ($id): η αλυσίδα ΔΕΝ συμφωνεί.';
  }

  @override
  String get auditChainNone =>
      'Δεν υπάρχουν υπογεγραμμένες παραδόσεις — τίποτα προς έλεγχο.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Επαληθεύτηκαν και οι $totalString υπογεγραμμένες παραδόσεις (το hash αλυσίδας και, όπου υπάρχουν, τα hash συστατικών συμφωνούν).';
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

    return 'Επαληθεύτηκαν $okString από $totalString υπογεγραμμένες παραδόσεις, $failuresString με απόκλιση/σφάλμα. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Υπάρχουν $countString υπογεγραμμένες παραδόσεις, αλλά η επαλήθευση δεν ήταν διαθέσιμη σε αυτό το πλαίσιο.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Παράδοση $id: η επαλήθευση απέτυχε ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Ο έλεγχος ακεραιότητας δεν ήταν δυνατό να εκτελεστεί ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Επιπλέον $countString παραβίαση/-σεις ξένου κλειδιού (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'Το PRAGMA integrity_check δεν επέστρεψε αποτέλεσμα.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (κυριολεκτικά). PRAGMA foreign_key_check: καμία παραβίαση. Έκδοση σχήματος $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Επαναφέρετε ένα αντίγραφο ασφαλείας από ένα ακέραιο αρχείο.';

  @override
  String auditDbViolations(String violations) {
    return 'Το PRAGMA integrity_check ανέφερε: $violations';
  }

  @override
  String get auditFilesClean => 'Κανένα ορφανό και κανένα αρχείο που λείπει.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString καταχώριση/-σεις βάσης δεδομένων χωρίς αρχείο (λείπει): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ορφανό/-ά αρχείο/-α χωρίς καταχώριση στη βάση δεδομένων. ';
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

    return '$onDiskString αρχείο/-α στον φάκελο πολυμέσων, $referencedString διαδρομές που αναφέρονται, $thumbnailsString μικρογραφία/-ες (παράγωγες, χωρίς δική τους αναφορά). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString γραμμή/-ές ευρετηρίου αναφέρονται σε εγγραφές που δεν υπάρχουν πλέον (πιθανά παρωχημένα αποτελέσματα αναζήτησης).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Η εντολή FTS5 «integrity-check» ανέφερε σφάλμα.';

  @override
  String get auditFtsIntegrityOk =>
      'Η εντολή FTS5 «integrity-check» εκτελέστηκε επιτυχώς (η εσωτερική δομή του ευρετηρίου είναι εντάξει).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Η εντολή FTS5 «integrity-check» δεν υποστηρίζεται από την ενσωματωμένη έκδοση SQLite — ελέγχθηκε αντ\' αυτής η αντιστοίχιση αναφορών παρακάτω.';

  @override
  String get auditFtsMissing =>
      'Ο πίνακας FTS5 «search_index» δεν υπάρχει — η αναζήτηση πλήρους κειμένου επιστρέφει στην πιο αργή αναζήτηση LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Καμία γραμμή ευρετηρίου δεν αναφέρεται σε διαγραμμένες εγγραφές.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Γραμμές ευρετηρίου: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Ελέγχθηκαν και τα $totalString αρχεία με αποθηκευμένο hash (δεν χρειάστηκε περικοπή δείγματος).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString αρχείο/-α ΔΕΝ συμφωνούν με το αποθηκευμένο hash ή λείπουν: $list';
  }

  @override
  String get auditHashesNone =>
      'Δεν υπάρχουν αρχεία με αποθηκευμένο SHA-256 — τίποτα προς έλεγχο.';

  @override
  String get auditHashesOkSuffix => 'Όλα τα ελεγμένα hash συμφωνούν.';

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

    return 'Δείγμα $checkedString αρχείων (από $totalString αρχεία με αποθηκευμένο hash· περιορισμός σε $limitString για λόγους απόδοσης, επιλογή κατά σειρά διαδρομής — τα υπόλοιπα $restString αρχεία δεν ήταν μέρος του δείγματος).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      'Η «Αναγκαστική λειτουργία εκτός σύνδεσης» είναι ΕΝΕΡΓΗ: ο έλεγχος ενημερώσεων είναι πλήρως αποκλεισμένος, δεν πραγματοποιείται καμία πρόσβαση στο ίντερνετ.';

  @override
  String get auditOfflineNotForced =>
      'Η «Αναγκαστική λειτουργία εκτός σύνδεσης» είναι ΑΝΕΝΕΡΓΗ: η μόνη χρήση δικτύου της εφαρμογής παραμένει ο προαιρετικός έλεγχος ενημερώσεων· όλες οι λειτουργίες δουλεύουν εκτός σύνδεσης.';

  @override
  String get auditPermBootPurpose =>
      'Επαναπρογραμματισμός υπενθυμίσεων μετά την επανεκκίνηση της συσκευής.';

  @override
  String get auditPermCameraPurpose =>
      'Σάρωση QR και φωτογραφίες στην εφαρμογή.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString δικαιώματα δηλώνονται στο μανιφέστο. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Μόνο για τον έλεγχο ενημερώσεων (μικρό αρχείο έκδοσης).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Δεν μπορεί να ελεγχθεί μεμονωμένα κατά την εκτέλεση (δεν υπάρχει μηχανισμός) — μόνο δηλωμένο.';

  @override
  String get auditPermNotificationsPurpose =>
      'Τοπικές υπενθυμίσεις προθεσμιών.';

  @override
  String get auditPermRuntimeDenied => 'Κατάσταση εκτέλεσης: ΔΕΝ χορηγήθηκε.';

  @override
  String get auditPermRuntimeGranted => 'Κατάσταση εκτέλεσης: χορηγήθηκε.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Η κατάσταση εκτέλεσης δεν μπορεί να ερωτηθεί εδώ.';

  @override
  String get auditPermRuntimeUnknown =>
      'Η κατάσταση εκτέλεσης δεν μπορεί να προσδιοριστεί.';

  @override
  String get auditPermVibratePurpose => 'Δόνηση στις ειδοποιήσεις.';

  @override
  String get auditReasonHashDiffers => 'Το hash αποκλίνει';

  @override
  String get auditReasonMissing => 'Το αρχείο λείπει';

  @override
  String get auditReasonUnreadable => 'μη αναγνώσιμο';

  @override
  String get auditSourceDefectPhoto => 'Φωτογραφία ελαττώματος';

  @override
  String get auditSourceMeterPhoto => 'Φωτογραφία μετρητή';

  @override
  String get auditSourceMoveCasePhoto => 'Φωτογραφία επιστροφής/ζημιάς';

  @override
  String get auditSourceSignature => 'Αποθηκευμένη υπογραφή (SVG)';

  @override
  String get auditSourceVaultDocument => 'Έγγραφο θησαυροφυλακίου';

  @override
  String get auditTitleDbIntegrity => 'Ακεραιότητα βάσης δεδομένων';

  @override
  String get auditTitleFileHashes => 'Hash αρχείων (SHA-256)';

  @override
  String get auditTitleFiles => 'Αντιστοίχιση αρχείων';

  @override
  String get auditTitleFts => 'Ευρετήριο αναζήτησης (FTS5)';

  @override
  String get auditTitleHashChain => 'Αλυσίδα hash υπογεγραμμένων παραδόσεων';

  @override
  String get auditTitleOfflineMode => 'Λειτουργία εκτός σύνδεσης';

  @override
  String get auditTitlePermissions => 'Δικαιώματα';

  @override
  String get auditTitleUpdateCheck => 'Τελευταίος έλεγχος ενημερώσεων';

  @override
  String get auditUpdateNotStored =>
      'Δεν αποθηκεύεται: η εφαρμογή προς το παρόν δεν αποθηκεύει μόνιμα τον χρόνο και το αποτέλεσμα του ελέγχου ενημερώσεων — το αποτέλεσμα είναι ορατό μόνο κατά την τρέχουσα συνεδρία στις Ρυθμίσεις («Έλεγχος για ενημερώσεις»). Ένας παλαιότερος χρόνος επομένως ειλικρινά δεν μπορεί να εμφανιστεί.';

  @override
  String get backup => 'Αντίγραφο ασφαλείας';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString εγγραφές',
      one: '1 εγγραφή',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Επιβεβαιώστε παρακάτω: χαμένος κωδικός = χαμένο αντίγραφο.';

  @override
  String get backupContinue => 'Συνέχεια';

  @override
  String get backupContinueWithout => 'Συνέχεια χωρίς αυτό';

  @override
  String get backupCreateFull =>
      'Δημιουργία κρυπτογραφημένου πλήρους αντιγράφου';

  @override
  String get backupCreatePartial =>
      'Δημιουργία κρυπτογραφημένου μερικού αντιγράφου';

  @override
  String get backupEnterPasswordFirst =>
      'Εισαγάγετε πρώτα τον κωδικό του αντιγράφου.';

  @override
  String get backupExportCancelled =>
      'Το αντίγραφο βρίσκεται στον φάκελο της εφαρμογής (η εξαγωγή ακυρώθηκε).';

  @override
  String get backupFailed => 'Το αντίγραφο ασφαλείας απέτυχε';

  @override
  String get backupFreeSpaceNote =>
      'Πριν τη δημιουργία, ελέγξτε ότι υπάρχει αρκετός ελεύθερος χώρος στον προορισμό — ο ελεύθερος χώρος δεν μπορεί να ερωτηθεί αξιόπιστα μέσα από την εφαρμογή.';

  @override
  String get backupFromNewerVersion =>
      'Αυτό το αντίγραφο προέρχεται από νεότερη έκδοση της εφαρμογής. Ενημερώστε πρώτα την εφαρμογή — δεν άλλαξε τίποτα.';

  @override
  String get backupFullSelectionNote =>
      'Επιλέχθηκαν όλες οι περιοχές: θα δημιουργηθεί πλήρες αντίγραφο.';

  @override
  String get backupLoadingOverview => 'Ανάγνωση αποθέματος …';

  @override
  String get backupLossCheckbox =>
      'Κατανοώ: αν χάσω τον κωδικό, το αντίγραφο χάνεται οριστικά.';

  @override
  String get backupNoCloudText =>
      'Το UmzugTresor δεν αποθηκεύει τίποτα σε διακομιστές. Το κρυπτογραφημένο αντίγραφο είναι η μόνη προστασία. Χωρίς τον κωδικό κανείς δεν μπορεί να ανοίξει το αντίγραφο — ούτε η υποστήριξη. Χαμένος κωδικός = χαμένο αντίγραφο.';

  @override
  String get backupNoCloudTitle => 'Κανένα αντίγραφο στο cloud';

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

    return '$area: $recordsString εγγραφές, $mediaString αρχεία πολυμέσων ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Βάση δεδομένων: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Εκτιμώμενος απαιτούμενος χώρος για την επιλογή: $size (εκτίμηση)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Εκτιμώμενος απαιτούμενος χώρος για την επιλογή: $size (εκτίμηση, ανώτατο όριο — ένα μερικό αντίγραφο είναι συνήθως μικρότερο)';
  }

  @override
  String get backupOverviewLoadFailed =>
      'Η επισκόπηση δεν ήταν δυνατό να φορτωθεί';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Έκδοση εφαρμογής $appVersion · Σχήμα βάσης δεδομένων $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Οι περιοχές $areas επαναφέρθηκαν από το αντίγραφο. Όλες οι άλλες περιοχές παραμένουν αμετάβλητες. Δεν χρειάζεται επανεκκίνηση της εφαρμογής.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Η μερική επαναφορά ολοκληρώθηκε';

  @override
  String get backupPartialSelectionNote =>
      'Μερικό αντίγραφο: μόνο οι επιλεγμένες περιοχές μπαίνουν στο αντίγραφο· κατά την επαναφορά όλες οι άλλες περιοχές παραμένουν αμετάβλητες.';

  @override
  String get backupPasswordLabel => 'Κωδικός αντιγράφου (τουλ. 10 χαρακτήρες)';

  @override
  String get backupPasswordRepeatLabel => 'Επανάληψη κωδικού';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Ισχύς κωδικού: $strengthString από 4';
  }

  @override
  String get backupPasswordsMismatch => 'Οι κωδικοί δεν συμφωνούν.';

  @override
  String get backupPickFile =>
      'Επιλογή αρχείου αντιγράφου και προβολή προεπισκόπησης';

  @override
  String get backupRestoreAborted =>
      'Η επαναφορά ακυρώθηκε — δεν άλλαξε τίποτα.';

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

    return 'Μετακομίσεις: $movesString, Έγγραφα: $documentsString, Αρχεία πολυμέσων: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Τα υπάρχοντα δεδομένα σας δεν αντικαταστάθηκαν.';

  @override
  String get backupRestoreDoneMessage =>
      'Κλείστε τώρα εντελώς την εφαρμογή και επανεκκινήστε την, ώστε να ανοίξει η επαναφερμένη βάση δεδομένων.';

  @override
  String get backupRestoreDoneTitle => 'Η επαναφορά ολοκληρώθηκε';

  @override
  String get backupRestoreFullNote =>
      'Τα τρέχοντα δεδομένα θα αποθηκευτούν πρώτα στον φάκελο της εφαρμογής και στη συνέχεια θα αντικατασταθούν από το αντίγραφο. ';

  @override
  String get backupRestoreFullTitle => 'Επαναφορά αντιγράφου;';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Δημιουργήθηκε στις $createdAt\nΈκδοση εφαρμογής $appVersion, Σχήμα $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Σημείωση: συνεχίζεται χωρίς αντίγραφο ασφαλείας προστασίας.';

  @override
  String get backupRestoreOperation => 'Επαναφορά';

  @override
  String get backupRestorePartialNote =>
      'Μόνο οι περιεχόμενες περιοχές θα αντικατασταθούν· όλα τα άλλα δεδομένα παραμένουν αμετάβλητα. ';

  @override
  String get backupRestorePartialTitle => 'Επαναφορά μερικού αντιγράφου;';

  @override
  String get backupRestorePasswordLabel => 'Κωδικός του αντιγράφου';

  @override
  String get backupRestoreSafetyOffer =>
      'Προηγουμένως θα προσφερθεί ένα αντίγραφο προστασίας του τρέχοντος αποθέματος.';

  @override
  String get backupRestoreScopeFull => 'Πλήρες αντίγραφο';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Έκταση: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Μερικό αντίγραφο ($areas)';
  }

  @override
  String get backupRestoreSection => 'Επαναφορά αντιγράφου';

  @override
  String get backupSafetyCreated =>
      'Δημιουργήθηκε αντίγραφο προστασίας του τρέχοντος αποθέματος στον φάκελο της εφαρμογής.';

  @override
  String get backupSafetyPasswordLabel => 'Κωδικός για το αντίγραφο προστασίας';

  @override
  String get backupSafetyText =>
      'Πριν την επαναφορά, το τρέχον απόθεμα μπορεί να αποθηκευτεί ως ξεχωριστό πλήρες αντίγραφο (όνομα αρχείου με «sicherheit»). Έτσι η επαναφορά μπορεί να αναιρεθεί.';

  @override
  String get backupSafetyTitle => 'Δημιουργία αντιγράφου προστασίας;';

  @override
  String get backupSaveAndContinue => 'Αποθήκευση & συνέχεια';

  @override
  String get backupSaved =>
      'Το αντίγραφο αποθηκεύτηκε. Φυλάξτε το αρχείο και τον κωδικό χωριστά και με ασφάλεια.';

  @override
  String get backupSelectAreaRequired => 'Επιλέξτε τουλάχιστον μία περιοχή.';

  @override
  String get backupShared => 'Το αντίγραφο κοινοποιήθηκε.';

  @override
  String get backupSignatureNote =>
      'Σημείωση για την υπογραφή: η ίδια η εφαρμογή δεν μπορεί να αναγνωρίσει αξιόπιστα αν αυτή η εγκατάσταση είναι δοκιμαστική έκδοση ή κανονικά υπογεγραμμένη έκδοση. Αν αυτή η εγκατάσταση είναι ακόμη δοκιμαστική έκδοση, μια μεταγενέστερη κανονικά υπογεγραμμένη έκδοση δεν μπορεί απλώς να εγκατασταθεί από πάνω — τότε δημιουργήστε πρώτα ένα αντίγραφο, απεγκαταστήστε την παλιά έκδοση και επαναφέρετε το αντίγραφο στη νέα έκδοση.';

  @override
  String get backupStep1Overview => 'Βήμα 1: Επισκόπηση';

  @override
  String get backupStep2Areas => 'Βήμα 2: Επιλογή περιοχών';

  @override
  String get backupStep3Password => 'Βήμα 3: Κωδικός';

  @override
  String get backupStep4Create => 'Βήμα 4: Δημιουργία & εξαγωγή';

  @override
  String get backupTitle => 'Αντίγραφο ασφαλείας & επαναφορά';

  @override
  String get backupUnderstood => 'Κατανοητό';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Λάθος κωδικός ή κατεστραμμένο αρχείο — δεν άλλαξε τίποτα.';

  @override
  String get boxAddItem => 'Προσθήκη αντικειμένου';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αντικείμενα',
      one: '1 αντικείμενο',
    );
    return 'Η κούτα θα διαγραφεί οριστικά μαζί με $_temp0. Ο αριθμός κούτας δεν θα επαναχρησιμοποιηθεί.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Διαγραφή κούτας $numberString;';
  }

  @override
  String get boxDeleteTooltip => 'Διαγραφή κούτας';

  @override
  String get boxHistoryEmpty =>
      'Δεν έχουν καταγραφεί ακόμη αλλαγές κατάστασης.';

  @override
  String get boxHistoryError => 'Το ιστορικό δεν ήταν δυνατό να φορτωθεί.';

  @override
  String get boxHistoryLoading => 'Φόρτωση ιστορικού …';

  @override
  String boxItemDeleteMessage(String name) {
    return 'Το «$name» θα αφαιρεθεί από την κούτα.';
  }

  @override
  String get boxItemDeleteTitle => 'Διαγραφή αντικειμένου;';

  @override
  String get boxItemDeleteTooltip => 'Διαγραφή αντικειμένου';

  @override
  String boxItemDisassembly(String note) {
    return '\nΑποσυναρμολόγηση: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Αποσυναρμολόγηση (προαιρετικό)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nΠλάτος πόρτας: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Πλάτος πόρτας (cm, προαιρετικό)';

  @override
  String get boxItemEditTitle => 'Επεξεργασία αντικειμένου';

  @override
  String get boxItemEditTooltip => 'Επεξεργασία αντικειμένου';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Εκτιμώμενη αξία: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Ιστορικό κατάστασης';

  @override
  String get boxItemNameLabel => 'Όνομα *';

  @override
  String get boxItemNotesLabel => 'Σημείωση';

  @override
  String get boxItemQuantityLabel => 'Ποσότητα';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Ποσότητα: $quantityString · Κατάσταση: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nΚλιμακοστάσιο/Πρόσβαση: $note';
  }

  @override
  String get boxItemStairsLabel => 'Κλιμακοστάσιο / πρόσβαση (προαιρετικό)';

  @override
  String get boxItemStatusDamaged => 'κατεστραμμένο';

  @override
  String get boxItemStatusMissing => 'λείπει';

  @override
  String get boxItemStatusPacked => 'συσκευασμένο';

  @override
  String get boxItemStatusUnpacked => 'ξεπακεταρισμένο';

  @override
  String get boxItemValueLabel => 'Εκτιμώμενη αξία (προαιρετικό)';

  @override
  String get boxItemsEmpty =>
      'Δεν υπάρχουν ακόμη αντικείμενα σε αυτή την κούτα.';

  @override
  String get boxItemsTotalLabel => 'Σύνολο εκτιμώμενων αξιών';

  @override
  String get boxLabelField => 'Ετικέτα';

  @override
  String get boxNotFound => 'Η κούτα δεν βρέθηκε.';

  @override
  String get boxNotesField => 'Σημειώσεις';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Κούτα $numberString';
  }

  @override
  String get boxOpenFirst => 'Άνοιγμα πρώτα';

  @override
  String get boxOpenFirstHint =>
      'Αυτή η κούτα χρειάζεται πρώτη στον προορισμό (σήμανση στη λίστα κουτών).';

  @override
  String get boxRoomField => 'Δωμάτιο προορισμού';

  @override
  String get boxSaveButton => 'Αποθήκευση κούτας';

  @override
  String get boxSavedMessage => 'Η κούτα αποθηκεύτηκε.';

  @override
  String get boxSectionItems => 'Αντικείμενα';

  @override
  String get boxSegPacking => 'Συσκευασία';

  @override
  String get boxSegSealed => 'Κλειστή';

  @override
  String get boxSegTransit => 'Μεταφορά';

  @override
  String get boxSegUnpacked => 'Ξεπακεταρισμένη';

  @override
  String get boxStatusHistoryTitle => 'Ιστορικό κατάστασης της κούτας';

  @override
  String get boxStatusPacking => 'συσκευάζεται';

  @override
  String get boxStatusSealed => 'σφραγισμένη';

  @override
  String get boxStatusTransit => 'σε μεταφορά';

  @override
  String get boxStatusUnpacked => 'ξεπακεταρισμένη';

  @override
  String boxTargetPrefix(String room) {
    return 'Προορισμός: $room';
  }

  @override
  String get boxTitle => 'Κούτα';

  @override
  String get boxesAddLabel => 'Κούτα';

  @override
  String get boxesEmpty =>
      'Δεν υπάρχουν ακόμη κούτες. Δημιουργήστε την πρώτη κούτα — ο αριθμός και ο κωδικός QR εκχωρούνται αυτόματα.';

  @override
  String get boxesNoOpenFirst =>
      'Δεν έχουν σημανθεί κούτες για άνοιγμα πρώτα. Η σήμανση ορίζεται μέσα στην κούτα.';

  @override
  String get boxesOnlyOpenFirst => 'Μόνο κούτες για άνοιγμα πρώτα';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString από $totalString κούτες';
  }

  @override
  String get boxesOpenFirstHint =>
      'Εμφάνιση κουτών που ανοίγουν πρώτες στον προορισμό';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString από $totalString κούτες συσκευασμένες';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Ποσοστό συσκευασίας ανά δωμάτιο προορισμού';

  @override
  String get boxesTitle => 'Κούτες';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get cancelPkgCreateAction => 'Δημιουργία';

  @override
  String get cancelPkgCreateTitle => 'Δημιουργία πακέτου καταγγελίας';

  @override
  String get cancelPkgDeleteMessage =>
      'Το πακέτο θα διαγραφεί μαζί με την απόδειξη αποστολής του. Η σύμβαση και το πρόχειρο καταγγελίας παραμένουν.';

  @override
  String get cancelPkgDeleteTitle => 'Διαγραφή πακέτου καταγγελίας;';

  @override
  String get cancelPkgDraftDeleted => 'Το πρόχειρο διαγράφηκε';

  @override
  String get cancelPkgEditTitle => 'Επεξεργασία πακέτου καταγγελίας';

  @override
  String get cancelPkgEmpty =>
      'Δεν υπάρχει ακόμη πακέτο καταγγελίας για αυτή τη σύμβαση.';

  @override
  String get cancelPkgFab => 'Πακέτο';

  @override
  String cancelPkgForTitle(String title) {
    return 'Για: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Στην περιοχή Προτύπων';

  @override
  String get cancelPkgIntro =>
      'Η εφαρμογή δεν αποστέλλει τίποτα. Το πακέτο τεκμηριώνει μόνο τη δική σας αποστολή της καταγγελίας — πρόχειρο, τρόπος αποστολής, ημερομηνία και αριθμός παρακολούθησης σε ένα μέρος.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Καταγγελία: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Αποστολή: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Αριθμός παρακολούθησης: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Τα πακέτα καταγγελίας δεν ήταν δυνατό να φορτωθούν';

  @override
  String get cancelPkgNewTemplateAction =>
      'Δημιουργία νέας καταγγελίας στην περιοχή Προτύπων';

  @override
  String get cancelPkgNoDraft =>
      'Δεν υπάρχει ακόμη πρόχειρο καταγγελίας. Δημιουργήστε πρώτα μια καταγγελία στην περιοχή Προτύπων — το πακέτο μπορεί να δημιουργηθεί και χωρίς πρόχειρο και να συνδεθεί αργότερα.';

  @override
  String get cancelPkgNoSendNote =>
      'Η εφαρμογή δεν αποστέλλει την καταγγελία — το πακέτο τεκμηριώνει μόνο τη δική σας αποστολή.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (άλλο πρότυπο)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Ημερομηνία αποστολής';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' στις $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-Mail';

  @override
  String get cancelPkgSentViaLabel => 'Τρόπος αποστολής';

  @override
  String get cancelPkgSentViaNone => 'Δεν έχει αποσταλεί ακόμη';

  @override
  String get cancelPkgSentViaPersonal => 'Παραδόθηκε αυτοπροσώπως';

  @override
  String get cancelPkgSentViaPortal => 'Διαδικτυακή πύλη';

  @override
  String get cancelPkgSentViaPost => 'Ταχυδρομείο';

  @override
  String get cancelPkgStatusAcknowledged => 'Επιβεβαιωμένη';

  @override
  String get cancelPkgStatusCancelled => 'Ακυρωμένη';

  @override
  String get cancelPkgStatusDraft => 'Πρόχειρο';

  @override
  String get cancelPkgStatusSent => 'Απεσταλμένη';

  @override
  String get cancelPkgTemplateLabel => 'Καταγγελία (πρόχειρο προτύπου)';

  @override
  String get cancelPkgTitle => 'Πακέτο καταγγελίας';

  @override
  String get cancelPkgTrackingLabel =>
      'Αριθμός παρακολούθησης (ελεύθερο κείμενο, προαιρετικό)';

  @override
  String get cancelPkgWithoutDraft => 'Χωρίς πρόχειρο';

  @override
  String get checklistAddTask => 'Εργασία';

  @override
  String get checklistCategoryAdmin => 'Αρχές & δήλωση διεύθυνσης';

  @override
  String get checklistCategoryContracts => 'Συμβάσεις';

  @override
  String get checklistCategoryFinance => 'Οικονομικά';

  @override
  String get checklistCategoryHome => 'Κατοικία & συσκευασία';

  @override
  String get checklistCategoryOther => 'Λοιπά';

  @override
  String get checklistCustomTaskTitle => 'Δική σας εργασία';

  @override
  String get checklistDisclaimer =>
      'Οι προθεσμίες (π.χ. δήλωση διεύθυνσης) είναι συνήθεις ενδεικτικές τιμές και διαφέρουν ανά δήμο — ελέγξτε τοπικά. Όχι νομική συμβουλή.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · λήγει $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Δεν υπάρχουν εργασίες.';

  @override
  String get checklistFieldCategory => 'Κατηγορία';

  @override
  String get checklistFieldDescription => 'Περιγραφή';

  @override
  String get checklistFieldOffsetHelper =>
      'π.χ. -14 = 14 ημέρες πριν, 7 = μετά';

  @override
  String get checklistFieldOffsetLabel =>
      'Ημέρες σε σχέση με την ημέρα μετακόμισης';

  @override
  String get checklistFieldTitle => 'Τίτλος *';

  @override
  String get checklistNoMovingDay =>
      'Δεν έχει οριστεί ημέρα μετακόμισης — οι προθεσμίες εμφανίζονται χωρίς ημερομηνία. Καταχωρίστε την ημέρα μετακόμισης στη μετακόμιση.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Μετατόπιση $daysString ημέρες';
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

    return 'Πρόοδος: $doneString από $totalString';
  }

  @override
  String get checklistTitle => 'Λίστα ελέγχου';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Σφάλμα';

  @override
  String get commonGenericError =>
      'Δυστυχώς, αυτό δεν λειτούργησε. Δοκιμάστε ξανά.';

  @override
  String commonOperationFailed(String operation) {
    return 'Η ενέργεια $operation απέτυχε.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return 'Η ενέργεια $operation απέτυχε: $detail';
  }

  @override
  String get commonRetry => 'Νέα προσπάθεια';

  @override
  String get commonShowFullText => 'Εμφάνιση πλήρους κειμένου';

  @override
  String get commonShowLess => 'Εμφάνιση λιγότερων';

  @override
  String commonSomethingWrong(String error) {
    return 'Κάτι πήγε στραβά.\n$error';
  }

  @override
  String get composeAddPage => 'Προσθήκη σελίδας';

  @override
  String get composeCreateAndSave =>
      'Δημιουργία PDF και αποθήκευση στο θησαυροφυλάκιο';

  @override
  String get composeCreateFailed => 'Η δημιουργία απέτυχε';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString σελίδες',
      one: '1 σελίδα',
    );
    return 'Το PDF δημιουργήθηκε και αποθηκεύτηκε στο θησαυροφυλάκιο ($_temp0, SHA-256: $hash). Μπορεί να ανοίξει μέσω της λίστας εγγράφων στον προβολέα.';
  }

  @override
  String get composeDeleteElement => 'Διαγραφή στοιχείου';

  @override
  String get composeDeletePage => 'Διαγραφή σελίδας';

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
      other: '$countString στοιχεία',
      one: '1 στοιχείο',
    );
    return 'Η σελίδα $pageString με $_temp0 θα αφαιρεθεί από τη σύνθεση.';
  }

  @override
  String get composeDeletePageTitle => 'Διαγραφή σελίδας;';

  @override
  String get composeEditText => 'Επεξεργασία κειμένου';

  @override
  String get composeElementsHeading =>
      'Στοιχεία της σελίδας (σειρά σχεδίασης):';

  @override
  String get composeEnterTitle => 'Εισαγάγετε έναν τίτλο.';

  @override
  String get composeExportExtra => 'Επιπλέον εξαγωγή του δημιουργημένου PDF';

  @override
  String get composeExportExtraSaved => 'Το PDF αποθηκεύτηκε επιπλέον.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString σελίδες',
      one: '1 σελίδα',
    );
    return 'γεμίζει περ. $_temp0 αυτής της μορφής σε αυτό το μέγεθος γραμματοσειράς';
  }

  @override
  String get composeFormatLabel => 'Μορφή:';

  @override
  String get composeFullTextExported => 'Εξάγεται πάντα το πλήρες κείμενο.';

  @override
  String get composeFullTextNote =>
      'Αναλαμβάνεται και εξάγεται πάντα το πλήρες κείμενο — το πεδίο δείχνει σε μακρύ κείμενο μόνο ένα απόσπασμα.';

  @override
  String get composeLandscape => 'Οριζόντια';

  @override
  String get composeMoveUpDraw => 'Προς τα πάνω (σχεδίαση από πάνω)';

  @override
  String get composeNewPdf => 'Νέο PDF';

  @override
  String get composeNoElements =>
      'Δεν υπάρχουν ακόμη στοιχεία — προσθέστε παραπάνω.';

  @override
  String get composeOverflowWarning =>
      'Προειδοποίηση: το μπλοκ κειμένου εκτείνεται πέρα από το κάτω άκρο της σελίδας. Η εξαγωγή το σχεδιάζει όπως εισήχθη — ελέγξτε τη θέση ή το μέγεθος.';

  @override
  String get composePageBack => 'Σελίδα προς τα πίσω';

  @override
  String get composePageForward => 'Σελίδα προς τα εμπρός';

  @override
  String get composePortrait => 'Κατακόρυφη';

  @override
  String get composeRedo => 'Επανάληψη';

  @override
  String get composeTextBlock => 'Μπλοκ κειμένου';

  @override
  String get composeTextMultilineLabel => 'Κείμενο (δυνατές πολλές γραμμές)';

  @override
  String composeTextPreview(String preview) {
    return 'Κείμενο: $preview';
  }

  @override
  String get composeTitleInVault => 'Τίτλος στο θησαυροφυλάκιο';

  @override
  String get composeToggleVisibility =>
      'Εμφάνιση/απόκρυψη (τα κρυμμένα στοιχεία δεν εξάγονται)';

  @override
  String get composeUndo => 'Αναίρεση';

  @override
  String get composeWrapNote =>
      'Το κείμενο αναδιπλώνεται μέσα στο μπλοκ. Δεσμευτική είναι η αναδίπλωση της γραμματοσειράς PDF κατά την εξαγωγή — η προεπισκόπηση μπορεί να διαφέρει ελάχιστα.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αναδιπλωμένες γραμμές',
      one: '1 αναδιπλωμένη γραμμή',
    );
    return 'περ. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Καταχώριση κόστους';

  @override
  String get costsAddItem => 'Προσθήκη θέσης';

  @override
  String get costsAddLabel => 'Κόστος';

  @override
  String costsBudget(String amount) {
    return 'Προϋπολογισμός: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Υπέρβαση προϋπολογισμού κατά $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Διαφορά: B − A)';
  }

  @override
  String get costsCompareLoading => 'Φόρτωση σύγκρισης …';

  @override
  String get costsCompareTitle => 'Σύγκριση σεναρίων';

  @override
  String get costsCreate => 'Δημιουργία';

  @override
  String get costsCreateScenario => 'Δημιουργία σεναρίου';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Η καταχώριση «$title» θα διαγραφεί.';
  }

  @override
  String get costsDeleteEntryTitle => 'Διαγραφή καταχώρισης;';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Το σενάριο «$name» θα διαγραφεί με όλες τις θέσεις.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Διαγραφή σεναρίου;';

  @override
  String get costsDeleteScenarioTooltip => 'Διαγραφή σεναρίου';

  @override
  String get costsEmpty =>
      'Δεν έχουν καταγραφεί ακόμη κόστη. Καταχωρίστε εδώ τα κόστη μετακόμισης — με φωτογραφία απόδειξης, αν υπάρχει.';

  @override
  String get costsFieldAmount => 'Ποσό (έξοδο)';

  @override
  String get costsFieldAmountPlain => 'Ποσό';

  @override
  String get costsFieldDate => 'Ημερομηνία';

  @override
  String get costsFieldKind => 'Είδος';

  @override
  String get costsFieldName => 'Όνομα *';

  @override
  String get costsFieldTitle => 'Περιγραφή *';

  @override
  String costsIncome(String amount) {
    return 'Έσοδα: $amount';
  }

  @override
  String get costsInvalidAmount => 'Εισαγάγετε έγκυρο ποσό.';

  @override
  String get costsItemDeleteTooltip => 'Διαγραφή θέσης';

  @override
  String get costsItemsError => 'Οι θέσεις δεν ήταν δυνατό να φορτωθούν.';

  @override
  String get costsLoading => 'Φόρτωση …';

  @override
  String get costsNoBudget =>
      'Δεν έχει οριστεί προϋπολογισμός — καταχωρίστε προϋπολογισμό στη μετακόμιση για να δείτε τη γραμμή προόδου.';

  @override
  String get costsNoReceipt => 'Καμία φωτογραφία απόδειξης';

  @override
  String get costsOnlyInA => 'μόνο στο A';

  @override
  String get costsOnlyInB => 'μόνο στο B';

  @override
  String get costsReceiptButton => 'Απόδειξη';

  @override
  String get costsReceiptPresent => 'Υπάρχει φωτογραφία απόδειξης';

  @override
  String get costsScenarioA => 'Σενάριο A';

  @override
  String get costsScenarioAlternative => 'Εναλλακτικό σενάριο';

  @override
  String get costsScenarioB => 'Σενάριο B';

  @override
  String get costsScenarioEstimate => 'Προσφορά κόστους';

  @override
  String get costsScenarioInvoice => 'Τιμολόγιο';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString σενάρια',
      one: '1 σενάριο',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Σύγκριση προσφοράς, τιμολογίου και εναλλακτικών';

  @override
  String get costsScenariosTitle => 'Σενάρια κόστους';

  @override
  String get costsSumLabel => 'Σύνολο';

  @override
  String get costsTitle => 'Κόστη & προϋπολογισμός';

  @override
  String costsTotalExpenses(String amount) {
    return 'Συνολικά έξοδα: $amount';
  }

  @override
  String get costsTotalLabel => 'Σύνολο';

  @override
  String get customRemindersBody =>
      'Τοπικές ειδοποιήσεις πριν από την ημέρα καταγγελίας ή τη λήξη της σύμβασης. Κενό = καμία δική σας υπενθύμιση.';

  @override
  String get customRemindersEmpty => 'Καμία δική σας υπενθύμιση.';

  @override
  String get customRemindersTitle => 'Δικές σας υπενθυμίσεις';

  @override
  String get dashboardActiveMove => 'Ενεργή μετακόμιση';

  @override
  String get dashboardBackupOld =>
      'Το τελευταίο αντίγραφο ασφαλείας είναι παλαιότερο από 30 ημέρες';

  @override
  String get dashboardBackupWarning =>
      'Χωρίς αντίγραφο ασφαλείας, τα δεδομένα σας θα χαθούν αν χάσετε τη συσκευή. Δημιουργήστε ένα κρυπτογραφημένο αντίγραφο .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Καταγγελία: $title';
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

    return 'Λίστα ελέγχου: $doneString από $totalString ολοκληρώθηκαν';
  }

  @override
  String get dashboardLastHandover => 'Τελευταία παράδοση';

  @override
  String dashboardMovingDay(String date) {
    return 'Ημέρα μετακόμισης: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Επόμενες προθεσμίες';

  @override
  String get dashboardNoActiveMove => 'Καμία ενεργή μετακόμιση';

  @override
  String get dashboardNoActiveMoveHint =>
      'Δημιουργήστε μια μετακόμιση για να χρησιμοποιήσετε κούτες και τη λίστα ελέγχου.';

  @override
  String get dashboardNoBackupYet =>
      'Δεν έχει δημιουργηθεί ακόμη αντίγραφο ασφαλείας';

  @override
  String get dashboardNoDeadlines => 'Δεν υπάρχουν προθεσμίες.';

  @override
  String get dashboardNoHandover => 'Δεν υπάρχει ακόμη παράδοση';

  @override
  String get dashboardSignedSuffix => ' · υπογεγραμμένο';

  @override
  String get dashboardTagline =>
      'Όλα σε αυτή τη συσκευή — χωρίς λογαριασμό, χωρίς δίκτυο.';

  @override
  String get dashboardVaultCardText =>
      'Έγγραφα, συνδρομές με πρόβλεψη κόστους και την κάρτα έκτακτης ανάγκης θα τα βρείτε στην καρτέλα Θησαυροφυλάκιο.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'λήγει σε $daysString ημέρες';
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
      other: 'Η προθεσμία έληξε (πριν από $daysString ημέρες)',
      one: 'Η προθεσμία έληξε (πριν από 1 ημέρα)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'λήγει σήμερα';

  @override
  String get deadlineTomorrow => 'λήγει αύριο';

  @override
  String get defectsFirstRecorded => 'καταγράφηκε πρώτη φορά';

  @override
  String get defectsHeader => 'Ελαττώματα διαχρονικά';

  @override
  String get defectsNoPhotos => 'Καμία φωτογραφία';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString καταγραφές',
      one: '1 καταγραφή',
    );
    return '$_temp0, πρώτη $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Φωτογραφία $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Κατάσταση δωματίου: $condition · Σοβαρότητα: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Καταστάσεις δωματίων διαχρονικά';

  @override
  String get defectsSeverityMajor => 'σημαντικό';

  @override
  String get defectsSeverityMinor => 'μικρό';

  @override
  String get defectsTimelineEmpty =>
      'Κανένα ελάττωμα στις παραδόσεις αυτής της κατοικίας.';

  @override
  String get defectsTimelineTitle => 'Χρονολόγιο ελαττωμάτων';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get depositAdd => 'Εγγύηση';

  @override
  String get depositAmountLabel => 'Ποσό εγγύησης *';

  @override
  String get depositCreateTitle => 'Δημιουργία εγγύησης';

  @override
  String get depositDeadlineKindReturn => 'Επιστροφή εγγύησης';

  @override
  String get depositDeadlineKindUtilities => 'Λογαριασμός λειτουργικών εξόδων';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Οι προθεσμίες που καταχωρίζονται εδώ προέρχονται από εσάς. Η εφαρμογή μόνο σας τις υπενθυμίζει — δεν ελέγχει καμία νομική κατάσταση και δεν δίνει νομικές συμβουλές.';

  @override
  String get depositDeadlinesOwnTitle =>
      'Οι προθεσμίες είναι δικές σας καταχωρίσεις';

  @override
  String depositDeleteMessage(String amount) {
    return 'Η καταχώριση εγγύησης για $amount θα διαγραφεί μαζί με τις συνδέσεις εγγράφων της. Τα ίδια τα συνδεδεμένα έγγραφα παραμένουν στο θησαυροφυλάκιο.';
  }

  @override
  String get depositDeleteTitle => 'Διαγραφή εγγύησης;';

  @override
  String get depositDeleted => 'Η εγγύηση διαγράφηκε.';

  @override
  String get depositEditTitle => 'Επεξεργασία εγγύησης';

  @override
  String get depositEmpty =>
      'Δεν έχει καταγραφεί ακόμη εγγύηση.\nΔημιουργήστε ποσό, κατάσταση πληρωμής και τις προθεσμίες σας — η εφαρμογή θα σας τις υπενθυμίζει.';

  @override
  String depositHandoverLine(String address) {
    return 'Παράδοση: $address';
  }

  @override
  String get depositHint =>
      'Σημείωση: οι προθεσμίες είναι δικές σας καταχωρίσεις. Η εφαρμογή μόνο σας τις υπενθυμίζει και δεν δίνει νομικές συμβουλές.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Συνδεδεμένα έγγραφα: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Συνδεδεμένα έγγραφα θησαυροφυλακίου';

  @override
  String get depositMemoTitle => 'Σημείωμα εγγύησης';

  @override
  String get depositNextDeadline => 'Επόμενη προθεσμία';

  @override
  String get depositNoVaultDocs =>
      'Κανένα έγγραφο στο θησαυροφυλάκιο. Δημιουργήστε π.χ. πρώτα την απόδειξη εγγύησης στο θησαυροφυλάκιο.';

  @override
  String get depositNotSet => 'δεν ορίστηκε';

  @override
  String get depositNotesLabel => 'Σημειώσεις';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'εκπρόθεσμη εδώ και $daysString ημέρες',
      one: 'εκπρόθεσμη εδώ και 1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Πληρωμένο ποσό (προαιρετικό)';

  @override
  String depositPaymentLine(String status) {
    return 'Πληρωμή: $status';
  }

  @override
  String get depositPaymentOpen => 'ανοιχτή';

  @override
  String get depositPaymentPaid => 'πληρώθηκε πλήρως';

  @override
  String get depositPaymentPartial => 'πληρώθηκε μερικώς';

  @override
  String get depositPaymentStatusLabel => 'Κατάσταση πληρωμής';

  @override
  String get depositRemoveDeadline => 'Αφαίρεση προθεσμίας';

  @override
  String get depositReturnDueLabel =>
      'Προθεσμία επιστροφής (δική σας καταχώριση)';

  @override
  String depositReturnDueLine(String date) {
    return 'Επιστροφή έως: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Επιστροφή: $status';
  }

  @override
  String get depositReturnOpen => 'ανοιχτή';

  @override
  String get depositReturnPartial => 'επιστράφηκε μερικώς';

  @override
  String get depositReturnReturned => 'επιστράφηκε πλήρως';

  @override
  String get depositReturnStatusLabel => 'Κατάσταση επιστροφής';

  @override
  String get depositReturnWithheld => 'παρακρατήθηκε';

  @override
  String get depositReturnedAmountLabel => 'Επιστραφέν ποσό (προαιρετικό)';

  @override
  String get depositSaved => 'Η εγγύηση αποθηκεύτηκε.';

  @override
  String depositTileTitle(String amount) {
    return 'Εγγύηση: $amount';
  }

  @override
  String get depositTitle => 'Θησαυροφυλάκιο εγγύησης';

  @override
  String get depositUtilitiesDueLabel =>
      'Προθεσμία λογαριασμού λειτουργικών εξόδων (δική σας καταχώριση)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Λογαριασμός λειτουργικών εξόδων έως: $date';
  }

  @override
  String get diffValueNo => 'Όχι';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString γραμμές',
      one: '1 γραμμή',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'επιλεγμένο';

  @override
  String get diffValueYes => 'Ναι';

  @override
  String get docAddTitle => 'Προσθήκη εγγράφου';

  @override
  String get docAddedLabel => 'Προστέθηκε';

  @override
  String get docCategory => 'Κατηγορία';

  @override
  String get docContractEndLabel => 'Λήξη σύμβασης / ημερομηνία λήξης';

  @override
  String docDeleteMessage(String title) {
    return 'Το έγγραφο «$title» και το αρχείο του θα διαγραφούν από το θησαυροφυλάκιο.';
  }

  @override
  String get docDeleteTitle => 'Διαγραφή εγγράφου;';

  @override
  String get docDocxSaved => 'Το έγγραφο αποθηκεύτηκε.';

  @override
  String get docDocxTextLevelText =>
      'Το αλλαγμένο κείμενο υιοθετεί τη μορφοποίηση του πρώτου τμήματος της παραγράφου (run). Πίνακες και εικόνες παραμένουν αμετάβλητα, αλλά δεν είναι επεξεργάσιμα. Πριν την αποθήκευση, η εφαρμογή ελέγχει το αποτέλεσμα διαβάζοντάς το ξανά.';

  @override
  String get docDocxTextLevelTitle => 'Επίπεδο κειμένου του εγγράφου Word';

  @override
  String get docDocxViewSubtitle =>
      'Εμφανίζονται οι παράγραφοι του εγγράφου. Μέσω «Επεξεργασία κειμένου» (εικονίδιο μολυβιού επάνω) μπορούν να αλλάξουν τα κείμενα των παραγράφων· πίνακες και εικόνες παραμένουν αμετάβλητα, αλλά δεν είναι επεξεργάσιμα.';

  @override
  String get docDocxViewTitle => 'Προβολή κειμένου του εγγράφου Word';

  @override
  String get docEditImage => 'Επεξεργασία εικόνας';

  @override
  String get docEditInEditorTooltip => 'Επεξεργασία στον επεξεργαστή';

  @override
  String get docEditMetadataTooltip => 'Επεξεργασία μεταδεδομένων';

  @override
  String get docEditText => 'Επεξεργασία κειμένου';

  @override
  String get docEditWordText => 'Επεξεργασία κειμένου Word';

  @override
  String get docEmptyDocument => '(Κενό έγγραφο)';

  @override
  String get docEmptyParagraphHint =>
      'Κενή παράγραφος — εδώ μπορεί να εισαχθεί κείμενο';

  @override
  String get docExportAsDocx => 'Εξαγωγή ως DOCX';

  @override
  String get docExportAsMarkdown => 'Εξαγωγή ως Markdown';

  @override
  String get docExportAsPdf => 'Εξαγωγή ως PDF';

  @override
  String get docExportCancelled => 'Η εξαγωγή ακυρώθηκε.';

  @override
  String get docExportOperation => 'Εξαγωγή';

  @override
  String docExportSaved(String fileName) {
    return 'Η εξαγωγή αποθηκεύτηκε: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Η εξαγωγή θα κοινοποιηθεί: $fileName';
  }

  @override
  String get docExportTooltip => 'Εξαγωγή';

  @override
  String get docFallbackTitle => 'Έγγραφο';

  @override
  String get docFileLoadFailed => 'Το αρχείο δεν ήταν δυνατό να φορτωθεί';

  @override
  String get docFileReplaced => 'Το αρχείο αντικαταστάθηκε';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Το αρχείο αντικαταστάθηκε: $size';
  }

  @override
  String get docFileSaved => 'Το αρχείο αποθηκεύτηκε.';

  @override
  String get docGuaranteeHint =>
      'Σημείωση: η ημερομηνία εγγύησης καλής λειτουργίας είναι δική σας καταχώριση/εκτίμηση. Η εφαρμογή δεν γνωρίζει τη νομική κατάσταση της περίπτωσής σας — αυτό δεν είναι νομική συμβουλή ούτε ελεγμένη προθεσμία.';

  @override
  String get docGuaranteeUntilLabel =>
      'Η εγγύηση καλής λειτουργίας λήγει στις (δική σας καταχώριση)';

  @override
  String get docImageCannotShow => 'Η εικόνα δεν μπορεί να εμφανιστεί';

  @override
  String get docImageFallbackTitle => 'Εικόνα';

  @override
  String get docImageMissing => 'Η εικόνα λείπει από τον φάκελο της εφαρμογής';

  @override
  String get docImageNotLoaded =>
      'Αυτή η εικόνα δεν φορτώνεται (καμία εικόνα δικτύου στην εφαρμογή).';

  @override
  String get docImportAnyFile =>
      'Εισαγωγή οποιουδήποτε αρχείου (μόνο αποθήκευση/κοινοποίηση)';

  @override
  String get docImportFileLabel => 'Εισαγωγή αρχείου (PDF/εικόνα/κείμενο/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Το αρχείο δεν είναι έγκυρο αρχείο κειμένου UTF-8 και δεν μπορεί να επεξεργαστεί.';

  @override
  String get docInvalidUtf8View =>
      'Το αρχείο δεν είναι έγκυρο αρχείο κειμένου UTF-8 και δεν μπορεί να εμφανιστεί.';

  @override
  String get docLinkCreateAction => 'Σύνδεση';

  @override
  String get docLinkCreateTitle => 'Δημιουργία σύνδεσης';

  @override
  String get docLinkDeleteMessage =>
      'Η σύνδεση θα αφαιρεθεί. Τα ίδια τα έγγραφα παραμένουν στο θησαυροφυλάκιο.';

  @override
  String get docLinkDeleteTitle => 'Διαγραφή σύνδεσης;';

  @override
  String get docLinkDeleteTooltip => 'Διαγραφή σύνδεσης';

  @override
  String get docLinkDeletedDocument => 'Διαγραμμένο έγγραφο';

  @override
  String get docLinkFab => 'Σύνδεση';

  @override
  String get docLinkKindLabel => 'Είδος';

  @override
  String get docLinkLabelHint => 'π.χ. Παράρτημα αρ. 2';

  @override
  String get docLinkLabelOptional => 'Ονομασία (προαιρετικό)';

  @override
  String get docLinkLoadFailed => 'Οι συνδέσεις δεν ήταν δυνατό να φορτωθούν';

  @override
  String get docLinkNoSecondDocument =>
      'Δεν υπάρχει ακόμη δεύτερο έγγραφο στο θησαυροφυλάκιο με το οποίο θα μπορούσε να συνδεθεί αυτό το έγγραφο.';

  @override
  String get docLinkRelationCancellation => 'Καταγγελία';

  @override
  String get docLinkRelationInvoice => 'Τιμολόγιο';

  @override
  String get docLinkRelationRelated => 'Άλλη αναφορά';

  @override
  String get docLinkRelationSupplement => 'Παράρτημα / συμπλήρωμα';

  @override
  String get docLinkTargetLabel => 'Αναφέρεται στο έγγραφο';

  @override
  String get docLinksEmpty =>
      'Δεν υπάρχουν ακόμη συνδέσεις.\nΣυνδέστε αυτό το έγγραφο π.χ. με το παράρτημά του, τη σχετική καταγγελία ή ένα τιμολόγιο.';

  @override
  String get docLinksIncoming => 'Αναφέρεται από';

  @override
  String get docLinksIntro =>
      'Το γενεαλογικό δέντρο δείχνει ποια έγγραφα ανήκουν μαζί — π.χ. σύμβαση, παράρτημα, καταγγελία και τιμολόγιο.';

  @override
  String get docLinksNotOpened =>
      'Οι σύνδεσμοι δεν ανοίγουν — η εφαρμογή λειτουργεί πλήρως εκτός σύνδεσης.';

  @override
  String get docLinksOutgoing => 'Αναφέρεται σε';

  @override
  String get docLinksTitle => 'Γενεαλογικό δέντρο συμβάσεων';

  @override
  String get docLinksTooltip => 'Γενεαλογικό δέντρο συμβάσεων (συνδέσεις)';

  @override
  String get docLoadFailed => 'Το έγγραφο δεν ήταν δυνατό να φορτωθεί';

  @override
  String get docMimeTypeLabel => 'Τύπος αρχείου';

  @override
  String get docModifiedLabel => 'Τελευταία τροποποίηση';

  @override
  String get docNextPage => 'Επόμενη σελίδα';

  @override
  String get docNoChanges => 'Καμία αλλαγή.';

  @override
  String get docNoPreviewSubtitle =>
      'Το αρχείο είναι αποθηκευμένο στο θησαυροφυλάκιο (με hash και μέγεθος) και μπορεί να κοινοποιηθεί ή να ανοίξει σε άλλη εφαρμογή μέσω του μενού κοινοποίησης.';

  @override
  String get docNoPreviewTitle =>
      'Για αυτόν τον τύπο αρχείου δεν υπάρχει προεπισκόπηση';

  @override
  String get docNotFound => 'Το έγγραφο δεν βρέθηκε.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Καταγγελία το αργότερο στις: $deadline (λήξη σύμβασης: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Πριν από τη λήξη της σύμβασης, στην επιλεγμένη μονάδα.';

  @override
  String get docNoticePeriodLabel => 'Προθεσμία καταγγελίας';

  @override
  String get docOcrHelper =>
      'Επικολλήστε εδώ κείμενο από το έγγραφο, ώστε να το βρίσκει η αναζήτηση πλήρους κειμένου. Η αυτόματη αναγνώριση κειμένου (OCR) θα ακολουθήσει σε μεταγενέστερη έκδοση — χρειάζεται ενσωματωμένο μοντέλο, επειδή η εφαρμογή δεν χρησιμοποιεί ίντερνετ για τέτοιες λειτουργίες.';

  @override
  String get docOcrLabel => 'Αναγνωρισμένο κείμενο (προαιρετικό)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Άνοιγμα στον επεξεργαστή εμπλουτισμένου κειμένου';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Σελίδα $pageString από $totalString';
  }

  @override
  String get docPageRenderFailed => 'Η σελίδα δεν ήταν δυνατό να αποδοθεί';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Παράγραφος $indexString';
  }

  @override
  String get docPrevPage => 'Προηγούμενη σελίδα';

  @override
  String get docPreview => 'Προεπισκόπηση';

  @override
  String get docRawText => 'Ακατέργαστο κείμενο';

  @override
  String get docReminderActivate => 'Ενεργοποίηση υπενθύμισης';

  @override
  String get docReminderSubtitle =>
      'Τοπική ειδοποίηση πριν από την προθεσμία (προεπιλογή 14 και 3 ημέρες πριν, μπορεί να αλλάξει στις Ρυθμίσεις). Ισχύει με τους ίδιους χρόνους προειδοποίησης και για την ημερομηνία εγγύησης και εγγύησης καλής λειτουργίας.';

  @override
  String get docRichReadError =>
      'Το έγγραφο εμπλουτισμένου κειμένου δεν ήταν δυνατό να διαβαστεί.';

  @override
  String get docShareOpenOtherApp => 'Κοινοποίηση / άνοιγμα σε άλλη εφαρμογή';

  @override
  String get docShow => 'Εμφάνιση';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Μέγεθος';

  @override
  String get docStatusActive => 'Ενεργό';

  @override
  String get docStatusArchived => 'Αρχειοθετημένο';

  @override
  String get docStatusCancelled => 'Καταγγελμένο';

  @override
  String get docStatusHelper =>
      'Τα καταγγελμένα και αρχειοθετημένα έγγραφα δεν ενεργοποιούν πλέον υπενθυμίσεις.';

  @override
  String get docTableAddColumn => 'Στήλη';

  @override
  String get docTableAddRow => 'Γραμμή';

  @override
  String get docTableApply => 'Εφαρμογή';

  @override
  String get docTableCellHint => 'Κελί';

  @override
  String get docTableEditTitle => 'Επεξεργασία πίνακα';

  @override
  String get docTableFirstRowHeader => 'Η πρώτη γραμμή είναι γραμμή κεφαλίδας';

  @override
  String get docTableHeaderHint => 'Κεφαλίδα';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Αφαίρεση στήλης $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Αφαίρεση γραμμής $indexString';
  }

  @override
  String get docTextHint => 'Κείμενο του εγγράφου';

  @override
  String get docTitleLabel => 'Τίτλος *';

  @override
  String get docTitlePlain => 'Τίτλος';

  @override
  String get docUnknown => 'άγνωστο';

  @override
  String get docWarrantyUntilLabel => 'Η εγγύηση λήγει στις';

  @override
  String get done => 'Τέλος';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString χαρακτήρες',
      one: '1 χαρακτήρας',
    );
    return '$_temp0 · Αναλαμβάνεται και εξάγεται πάντα το πλήρες κείμενο.';
  }

  @override
  String get editorConvertNote =>
      'Το κείμενο αναλαμβάνεται πλήρως και αποθηκεύεται ως νέο έγγραφο εμπλουτισμένου κειμένου — το πρωτότυπο παραμένει αμετάβλητο.';

  @override
  String get editorDiscard => 'Απόρριψη';

  @override
  String get editorDiscardBody => 'Το έγγραφο άλλαξε, αλλά δεν αποθηκεύτηκε.';

  @override
  String get editorDiscardTitle => 'Απόρριψη αλλαγών;';

  @override
  String get editorEditDocument => 'Επεξεργασία εγγράφου';

  @override
  String get editorEditTable => 'Επεξεργασία πίνακα';

  @override
  String get editorExportDocx => 'Εξαγωγή ως DOCX';

  @override
  String get editorExportMarkdown => 'Εξαγωγή ως Markdown';

  @override
  String get editorExportOp => 'Εξαγωγή';

  @override
  String get editorExportPdf => 'Εξαγωγή ως PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Η εξαγωγή αποθηκεύτηκε: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Η εξαγωγή θα κοινοποιηθεί: $fileName';
  }

  @override
  String get editorExportTooltip => 'Εξαγωγή';

  @override
  String get editorFontHuge => 'Πολύ μεγάλο';

  @override
  String get editorFontLarge => 'Μεγάλο';

  @override
  String get editorFontMonospace => 'Σταθερού πλάτους';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Μικρό';

  @override
  String get editorImageMissing =>
      'Η εικόνα λείπει από τον φάκελο της εφαρμογής';

  @override
  String get editorImageNotDisplayable => 'Η εικόνα δεν μπορεί να εμφανιστεί';

  @override
  String get editorImageUnreadable => 'Η εικόνα δεν ήταν δυνατό να διαβαστεί';

  @override
  String get editorInsertImage => 'Εισαγωγή εικόνας';

  @override
  String get editorInsertTable => 'Εισαγωγή πίνακα';

  @override
  String get editorKeepEditing => 'Συνέχεια επεξεργασίας';

  @override
  String get editorLinksOffline =>
      'Οι σύνδεσμοι δεν ανοίγουν — η εφαρμογή λειτουργεί πλήρως εκτός σύνδεσης.';

  @override
  String get editorLoadFailed => 'Το έγγραφο δεν ήταν δυνατό να φορτωθεί';

  @override
  String get editorNewDocument => 'Νέο έγγραφο';

  @override
  String get editorNotRichText =>
      'Αυτό το έγγραφο δεν είναι έγγραφο εμπλουτισμένου κειμένου ή διαγράφηκε.';

  @override
  String get editorNotUtf8 =>
      'Το αρχείο δεν είναι έγκυρο αρχείο κειμένου UTF-8 και δεν μπορεί να μετατραπεί.';

  @override
  String get editorOpenInEditor => 'Άνοιγμα στον επεξεργαστή';

  @override
  String get editorPlaceholder => 'Γράψτε κείμενο …';

  @override
  String get editorSaved => 'Το έγγραφο αποθηκεύτηκε.';

  @override
  String get editorSaving => 'Αποθήκευση …';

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

    return 'Πίνακας $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Ο πίνακας δεν ήταν δυνατό να διαβαστεί';

  @override
  String get editorTitleLabel => 'Τίτλος';

  @override
  String get emergencyAllergiesLabel => 'Αλλεργίες / δυσανεξίες';

  @override
  String get emergencyBloodTypeLabel => 'Ομάδα αίματος';

  @override
  String get emergencyContact1Label =>
      'Επαφή έκτακτης ανάγκης 1 (όνομα, τηλέφωνο)';

  @override
  String get emergencyContact2Label =>
      'Επαφή έκτακτης ανάγκης 2 (όνομα, τηλέφωνο)';

  @override
  String get emergencyContactsOnlySubject =>
      'Κάρτα έκτακτης ανάγκης — μόνο επαφές έκτακτης ανάγκης';

  @override
  String get emergencyContactsOnlyText =>
      'Δημιουργεί μια μειωμένη κάρτα για κοινοποίηση, που περιέχει μόνο το όνομα και τις δύο επαφές έκτακτης ανάγκης — καμία ομάδα αίματος, κανένα φάρμακο, κανένα στοιχείο ασφάλισης.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Εξαγωγή: μόνο επαφές έκτακτης ανάγκης';

  @override
  String get emergencyInsuranceLabel => 'Ασφάλιση υγείας';

  @override
  String get emergencyMedicationsLabel => 'Φάρμακα';

  @override
  String get emergencyNameLabel => 'Όνομα';

  @override
  String get emergencyNotesLabel => 'Περαιτέρω σημειώσεις';

  @override
  String get emergencyPdfPreviewTab => 'Προεπισκόπηση PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Αριθμός ασφαλισμένου';

  @override
  String get emergencySaved => 'Η κάρτα έκτακτης ανάγκης αποθηκεύτηκε.';

  @override
  String get emergencySensitiveText =>
      'Η κάρτα έκτακτης ανάγκης περιέχει δεδομένα υγείας. Παραμένει στη συσκευή — κοινοποιήστε το PDF μόνο συνειδητά σε έμπιστα άτομα.';

  @override
  String get emergencySensitiveTitle => 'Ευαίσθητα δεδομένα';

  @override
  String get emergencyShareContactsOnly =>
      'Κοινοποίηση μόνο επαφών έκτακτης ανάγκης ως PDF';

  @override
  String get emergencySharePdfTooltip => 'Κοινοποίηση PDF';

  @override
  String get emergencyTitle => 'Κάρτα έκτακτης ανάγκης';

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

    return 'Το αντίγραφο ασφαλείας προέρχεται από νεότερη έκδοση της εφαρμογής (σχήμα $backupVersionString, υποστηρίζεται: $supportedVersionString). Ενημερώστε πρώτα την εφαρμογή.';
  }

  @override
  String get errCropEmpty => 'Η περιοχή περικοπής είναι κενή.';

  @override
  String get errDocxInvalidZip =>
      'Το αρχείο δεν είναι έγκυρο DOCX (κατεστραμμένο ZIP).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Το αρχείο δεν είναι έγκυρο DOCX (λείπει το $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Η παράγραφος $indexString δεν υπάρχει ($totalString παράγραφοι).';
  }

  @override
  String get errDocxUnreadable =>
      'Το έγγραφο DOCX δεν ήταν δυνατό να διαβαστεί.';

  @override
  String get errDocxValidationCountChanged =>
      'Ο έλεγχος απέτυχε: ο αριθμός των παραγράφων άλλαξε.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ο έλεγχος απέτυχε: η παράγραφος $indexString δεν γράφτηκε σωστά.';
  }

  @override
  String get errElementOutsidePage => 'Ένα στοιχείο βρίσκεται εκτός σελίδας.';

  @override
  String get errElementSizeInvalid => 'Ένα στοιχείο δεν έχει έγκυρο μέγεθος.';

  @override
  String get errFontSizePositive =>
      'Το μέγεθος γραμματοσειράς πρέπει να είναι μεγαλύτερο από 0.';

  @override
  String get errHandoverNotSigned => 'Αυτή η παράδοση δεν είναι υπογεγραμμένη.';

  @override
  String get errImageAspectInvalid =>
      'Η αναλογία διαστάσεων της εικόνας δεν είναι έγκυρη.';

  @override
  String get errImageUnreadable =>
      'Η εικόνα δεν ήταν δυνατό να διαβαστεί (άγνωστη ή κατεστραμμένη μορφή).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ο έλεγχος ακεραιότητας απέτυχε: $countString φωτογραφία/-ες δεν συμφωνούν με το αποθηκευμένο hash. Το πρωτόκολλο δεν θα υπογραφεί.';
  }

  @override
  String get errLinkCycle =>
      'Αυτή η σύνδεση θα δημιουργούσε κύκλο στο γενεαλογικό δέντρο των συμβάσεων και γι\' αυτό απορρίπτεται.';

  @override
  String get errLinkDocumentsMissing =>
      'Και τα δύο έγγραφα της σύνδεσης πρέπει να υπάρχουν στο θησαυροφυλάκιο.';

  @override
  String get errLinkDuplicate => 'Αυτή η σύνδεση υπάρχει ήδη.';

  @override
  String get errLinkSelfReference =>
      'Ένα έγγραφο δεν μπορεί να αναφέρεται στον εαυτό του.';

  @override
  String get errLinkUnknownRelation => 'Άγνωστος τύπος σύνδεσης.';

  @override
  String get errMergeMinTwo =>
      'Για τη συγχώνευση απαιτούνται τουλάχιστον 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Δεν υπάρχουν σελίδες προς συγχώνευση.';

  @override
  String get errNoRedactAreas => 'Δεν ορίστηκαν περιοχές απόκρυψης.';

  @override
  String get errPageSizeInvalid => 'Το μέγεθος σελίδας δεν είναι έγκυρο.';

  @override
  String get errPasswordTooShort =>
      'Ο κωδικός πρόσβασης πρέπει να έχει τουλάχιστον 10 χαρακτήρες.';

  @override
  String get errSelectArea => 'Επιλέξτε τουλάχιστον μία περιοχή.';

  @override
  String get errSelectObjects => 'Επιλέξτε τουλάχιστον ένα αντικείμενο.';

  @override
  String get errSignatureNameRequired =>
      'Εισαγάγετε ένα όνομα για την υπογραφή.';

  @override
  String get errVaultAuth => 'Λάθος κωδικός ή κατεστραμμένο αρχείο.';

  @override
  String get errVaultChecksumMismatch =>
      'Το άθροισμα ελέγχου του περιεχομένου του αντιγράφου δεν συμφωνεί.';

  @override
  String get errVaultContentDamaged =>
      'Το περιεχόμενο του αντιγράφου είναι κατεστραμμένο.';

  @override
  String get errVaultFileTooShort =>
      'Το αρχείο είναι πολύ μικρό για αντίγραφο .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'Η κεφαλίδα του αντιγράφου είναι κατεστραμμένη.';

  @override
  String get errVaultInvalidFile => 'Μη έγκυρο αρχείο .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Άγνωστη έκδοση μορφής $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Άγνωστη μέθοδος KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Καριέρα & αιτήσεις';

  @override
  String get galleryAreaHousing => 'Κατοικία & παράδοση';

  @override
  String get galleryAreaLegal => 'Δίκαιο & πληρεξούσια';

  @override
  String get galleryAreaMoney => 'Χρήματα & επιχειρήσεις';

  @override
  String get galleryAreaMoving => 'Μετακόμιση';

  @override
  String get galleryAreaOther => 'Λοιπά';

  @override
  String get galleryAreaPrivate => 'Ιδιωτικά & γιορτές';

  @override
  String get galleryAreaTerminations => 'Καταγγελίες';

  @override
  String get galleryAreaWork => 'Εργασία & οργάνωση';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return 'Το «$title» θα διαγραφεί. Ένα PDF που έχει ήδη αποθηκευτεί στο θησαυροφυλάκιο παραμένει εκεί.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Διαγραφή εγγράφου;';

  @override
  String get galleryDeleteDocumentTooltip => 'Διαγραφή εγγράφου';

  @override
  String get galleryDeleteDraftTitle => 'Διαγραφή πρόχειρου;';

  @override
  String get galleryDeleteDraftTooltip => 'Διαγραφή πρόχειρου';

  @override
  String galleryDeletePackageMessage(String title) {
    return 'Το «$title» θα αφαιρεθεί. Τα αποθηκευμένα πρόχειρα παραμένουν, αλλά δεν μπορούν πλέον να ανοίξουν χωρίς το πακέτο.';
  }

  @override
  String get galleryDeletePackageTitle => 'Διαγραφή πακέτου;';

  @override
  String get galleryDeletePackageTooltip => 'Διαγραφή εισαγόμενου πακέτου';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString σχέδια',
      one: '1 σχέδιο',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Σχέδιο: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Το έγγραφο διαγράφηκε.';

  @override
  String get galleryHtmlTemplate => 'Πρότυπο HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF στο θησαυροφυλάκιο';

  @override
  String get galleryImportRejected => 'Η εισαγωγή απορρίφθηκε';

  @override
  String galleryImportSuccess(String title) {
    return 'Το πρότυπο «$title» εισήχθη και ελέγχθηκε.';
  }

  @override
  String get galleryImportZip => 'Εισαγωγή δικού σας πακέτου προτύπων (ZIP)';

  @override
  String get galleryImportedPackage => 'Εισαγόμενο πακέτο';

  @override
  String get galleryInVaultSuffix => ' · αποθηκευμένο στο θησαυροφυλάκιο';

  @override
  String get galleryIntro =>
      'Επιλέξτε πρώτα ένα σχέδιο, μετά συμπληρώστε τη φόρμα — το κείμενο μπορεί μετά να επεξεργαστεί ελεύθερα. Όλα παραμένουν εκτός σύνδεσης σε αυτή τη συσκευή. Οι καταχωρίσεις με σήμανση HTML είναι πρότυπα της τοπικής μηχανής HTML (φόρμα, άμεση επεξεργασία και ασπρόμαυρη λειτουργία εκτύπωσης).';

  @override
  String get galleryLoadError => 'Σφάλμα κατά τη φόρτωση';

  @override
  String get galleryLoadFailed => 'Τα πρότυπα δεν ήταν δυνατό να φορτωθούν';

  @override
  String get galleryMyDocuments => 'Τα έγγραφά μου';

  @override
  String get galleryMyHtmlDrafts => 'Τα πρόχειρά μου HTML';

  @override
  String get galleryNoDocuments =>
      'Δεν υπάρχουν ακόμη έγγραφα. Επιλέξτε παραπάνω ένα πρότυπο για να δημιουργήσετε το πρώτο.';

  @override
  String get galleryTitle => 'Πρότυπα & σχέδια';

  @override
  String get handoverAddressLabel => 'Διεύθυνση της κατοικίας *';

  @override
  String get handoverAddressRequired => 'Εισαγάγετε διεύθυνση';

  @override
  String get handoverClose => 'Κλείσιμο';

  @override
  String get handoverCompareBanner =>
      'Η αναφορά συγκρίνει δωμάτια και ελαττώματα της μετακόμισης εισόδου με αυτή την έξοδο και συμψηφίζει το κόστος επισκευής νέων ελαττωμάτων με την εγγύηση (βιβλίο, περιοχή Εγγύηση).';

  @override
  String get handoverCompareFailed => 'Η σύγκριση απέτυχε';

  @override
  String get handoverCompareNoMoveIn =>
      'Για αυτή την παράδοση εξόδου δεν βρέθηκε παράδοση εισόδου (ίδια μετακόμιση ή ίδια διεύθυνση). Καταγράψτε πρώτα την παράδοση εισόδου.';

  @override
  String get handoverCompareSubtitle =>
      'Σύγκριση εισόδου με έξοδο, συμψηφισμός κόστους επισκευής με την εγγύηση (PDF)';

  @override
  String get handoverCompareTitle => 'Σύγκριση + εγγύηση';

  @override
  String get handoverDateLabel => 'Ημερομηνία της παράδοσης';

  @override
  String handoverDeleteMessage(String address) {
    return 'Η παράδοση «$address» θα διαγραφεί οριστικά με όλα τα δωμάτια, τα ελαττώματα, τις φωτογραφίες, τις ενδείξεις μετρητών και τα κλειδιά. Αυτό δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get handoverDeleteTitle => 'Διαγραφή παράδοσης;';

  @override
  String get handoverDepositSubtitle =>
      'Ποσό, κατάσταση πληρωμής/επιστροφής, δικές σας προθεσμίες και συνδεδεμένα έγγραφα';

  @override
  String get handoverDeviationsText =>
      'Αυτά τα συστατικά δεν συμφωνούν πλέον με την κατάσταση κατά την υπογραφή. Πατήστε ένα συστατικό για να μεταβείτε σε εκείνο το σημείο:';

  @override
  String get handoverDeviationsTitle => 'Βρέθηκε απόκλιση';

  @override
  String get handoverEditTitle => 'Επεξεργασία παράδοσης';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nΑλλαγές είναι δυνατές μόνο ως νέα έκδοση.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Τύπος, αριθμός, επιγραφή, παραδόθηκε ναι/όχι';

  @override
  String get handoverLandlordLabel => 'Εκμισθωτής';

  @override
  String get handoverLandlordSubtitle =>
      'Μονόπλευρη βεβαίωση για τη δήλωση στο γραφείο πολιτών, προσυμπληρωμένη από τα δεδομένα του πρωτοκόλλου (PDF)';

  @override
  String get handoverLandlordTitle => 'Βεβαίωση κατοικίας από τον εκμισθωτή';

  @override
  String get handoverLedgerSubtitle =>
      'Τοπικό βιβλίο — χωρίς λογαριασμό, χωρίς IBAN';

  @override
  String get handoverLedgerTitle => 'Εγγύηση & ενοίκιο';

  @override
  String get handoverListEmpty =>
      'Δεν υπάρχει ακόμη παράδοση.\nΔημιουργήστε την πρώτη σας παράδοση — δωμάτια, μετρητές και κλειδιά καταγράφονται βήμα προς βήμα.';

  @override
  String get handoverListTitle => 'Παραδόσεις';

  @override
  String get handoverLockedText =>
      'Αυτή η παράδοση δεν μπορεί πλέον να αλλάξει. Για διορθώσεις δημιουργήστε μια νέα έκδοση.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Ενδείξεις ανά μετρητή σε όλες τις παραδόσεις, με διαφορές κατανάλωσης και καμπύλη';

  @override
  String get handoverMetersSubtitle =>
      'Ρεύμα, αέριο, νερό, θέρμανση — με έλεγχο αξιοπιστίας';

  @override
  String get handoverMoveIn => 'Μετακόμιση εισόδου';

  @override
  String get handoverMoveOut => 'Μετακόμιση εξόδου';

  @override
  String get handoverNew => 'Παράδοση';

  @override
  String get handoverNewTitle => 'Νέα παράδοση';

  @override
  String get handoverNewVersionSubtitle =>
      'Αντιγράφει όλο το περιεχόμενο σε μια νέα, επεξεργάσιμη παράδοση· η παλιά έκδοση παραμένει αμετάβλητη.';

  @override
  String get handoverNewVersionTitle => 'Δημιουργία νέας έκδοσης';

  @override
  String get handoverNoAddress => '(χωρίς διεύθυνση)';

  @override
  String get handoverNoHandoverYet => 'Δεν υπάρχει ακόμη παράδοση.';

  @override
  String get handoverNoPreset => 'Κανένα preset — τυπικά δωμάτια';

  @override
  String get handoverNotFound => 'Η παράδοση δεν βρέθηκε.';

  @override
  String get handoverNotesLabel => 'Παρατηρήσεις';

  @override
  String get handoverOpenHtmlTemplate =>
      'Άνοιγμα ως πρότυπο HTML (με ασπρόμαυρη εξαγωγή)';

  @override
  String get handoverOpenStatus => 'ανοιχτή';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Προσοχή: $countString φωτογραφίες δεν συμφωνούν με το αποθηκευμένο hash ή λείπουν.',
      one:
          'Προσοχή: 1 φωτογραφία δεν συμφωνεί με το αποθηκευμένο hash ή λείπει.',
    );
    return '$_temp0 Το πρωτόκολλο δεν μπορεί έτσι να θεωρηθεί αμετάβλητο.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Αυτή η παράδοση είναι υπογεγραμμένη και κλειδωμένη. Το πρότυπο δημιουργεί ένα νέο έγγραφο· το πρωτότυπο παραμένει αμετάβλητο.';

  @override
  String get handoverPdfRecheck => 'Επανέλεγχος';

  @override
  String get handoverPdfSubtitle =>
      'Δημιουργία, έλεγχος και κοινοποίηση (με αλυσίδα hash)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Πρωτόκολλο παράδοσης-παραλαβής – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF πρωτοκόλλου';

  @override
  String get handoverPdfUnsignedBanner =>
      'Αυτή η παράδοση δεν είναι ακόμη υπογεγραμμένη. Το PDF εμφανίζει «δεν υπογράφηκε» και καμία αλυσίδα hash.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Επιλογή παράδοσης';

  @override
  String get handoverPresetCreate => 'Δημιουργία';

  @override
  String get handoverPresetCreateTitle => 'Δημιουργία preset';

  @override
  String handoverPresetCreated(String name) {
    return 'Το preset «$name» δημιουργήθηκε.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Το preset «$name» θα διαγραφεί. Οι παραδόσεις που έχουν ήδη δημιουργηθεί παραμένουν αμετάβλητες.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Διαγραφή preset;';

  @override
  String get handoverPresetEditTitle => 'Επεξεργασία preset';

  @override
  String get handoverPresetFromHandover => 'Δημιουργία από παράδοση';

  @override
  String get handoverPresetFromSubtitle =>
      'Ανάληψη δωματίων και μετρητών μιας παράδοσης';

  @override
  String get handoverPresetHelper =>
      'Προσυμπληρώνει δωμάτια και μετρητές της νέας παράδοσης';

  @override
  String get handoverPresetLabel => 'Preset κατοικίας (προαιρετικό)';

  @override
  String get handoverPresetManual => 'Χειροκίνητη δημιουργία';

  @override
  String get handoverPresetManualSubtitle => 'Εισαγωγή ονόματος και δωματίων';

  @override
  String get handoverPresetMetersKept =>
      'Οι μετρητές του preset διατηρούνται. Τους μετρητές τους αλλάζετε ευκολότερα μέσω «Δημιουργία από παράδοση».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString μετρητές',
      one: '1 μετρητής',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Όνομα του preset';

  @override
  String get handoverPresetNameRequired => 'Εισαγάγετε ένα όνομα.';

  @override
  String get handoverPresetNameStarLabel => 'Όνομα *';

  @override
  String get handoverPresetNameTitle => 'Ονομασία preset';

  @override
  String get handoverPresetRoomsHint => 'Κουζίνα\nΜπάνιο\nΔιάδρομος';

  @override
  String get handoverPresetRoomsLabel => 'Δωμάτια (ένα ανά γραμμή)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString δωμάτια',
      one: '1 δωμάτιο',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Δεν υπάρχουν ακόμη preset.\nΔημιουργήστε ένα preset ή δημιουργήστε ένα από μια υπάρχουσα παράδοση — οι νέες παραδόσεις προσυμπληρώνονται τότε με ένα πάτημα.';

  @override
  String get handoverPresetsTitle => 'Preset κατοικιών';

  @override
  String get handoverRoomsSubtitle =>
      'Έλεγχος δωμάτιο προς δωμάτιο, καταγραφή ελαττωμάτων με φωτογραφίες';

  @override
  String get handoverSaving => 'Αποθήκευση …';

  @override
  String get handoverSignedLocked => 'Υπογεγραμμένη και κλειδωμένη';

  @override
  String get handoverSignedStatus => 'υπογεγραμμένη';

  @override
  String get handoverTenantLabel => 'Μισθωτής';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Μισθωτής: $tenant · Εκμισθωτής: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Ιστορικό αποδείξεων όλων των ελαττωμάτων αυτής της κατοικίας σε είσοδο και έξοδο';

  @override
  String get handoverTitle => 'Παράδοση';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Βρέθηκε απόκλιση: τα αποθηκευμένα δεδομένα δεν συμφωνούν πλέον με το hash του πρωτοκόλλου. Για αυτή την παράδοση δεν υπάρχουν hash συστατικών (παλαιά δεδομένα), γι\' αυτό το σημείο δεν μπορεί να προσδιοριστεί ακριβέστερα.';

  @override
  String get handoverVerifyOperation => 'Έλεγχος';

  @override
  String get handoverVerifySubtitle =>
      'Επαναυπολογισμός και σύγκριση αλυσίδας hash και hash φωτογραφιών';

  @override
  String get handoverVerifySuccess =>
      'Ο έλεγχος πέτυχε: η αλυσίδα hash συμφωνεί.';

  @override
  String get handoverVerifyTitle => 'Έλεγχος πρωτοκόλλου';

  @override
  String get healthAuditFailedFallback =>
      'Ο έλεγχος δεν ήταν δυνατό να εκτελεστεί.';

  @override
  String get healthDeleteAction => 'Διαγραφή …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString αρχείο/-α χωρίς καταχώριση στη βάση δεδομένων θα διαγραφούν οριστικά:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nΑυτό δεν μπορεί να αναιρεθεί.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… και $countString ακόμη';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Παραθέτει πρώτα τα αρχεία και διαγράφει μόνο μετά τη ρητή επιβεβαίωσή σας στον διάλογο.';

  @override
  String get healthDeleteOrphansTitle => 'Διαγραφή ορφανών αρχείων;';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Διαγραφή ορφανών αρχείων ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Οριστική διαγραφή';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν $countString ορφανά αρχεία.',
      one: 'Διαγράφηκε 1 ορφανό αρχείο.',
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

    return 'Διαγράφηκαν $deletedString, $failedString δεν ήταν δυνατό να διαγραφούν.';
  }

  @override
  String get healthNoResult => 'Δεν υπάρχει διαθέσιμο αποτέλεσμα ελέγχου.';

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

    return '$okString OK · $warningsString προειδοποίηση/-σεις · $errorsString σφάλματα. Ο έλεγχος είναι μόνο για ανάγνωση και δεν αλλάζει τίποτα.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Συνολικό αποτέλεσμα: $label';
  }

  @override
  String get healthRepairNote =>
      'Μόνο με τη ρητή ενέργειά σας — ο ίδιος ο έλεγχος δεν επιδιορθώνει και δεν διαγράφει τίποτα.';

  @override
  String get healthRepairSection => 'Ενέργειες επιδιόρθωσης';

  @override
  String get healthRerunTooltip => 'Επανεκτέλεση ελέγχου';

  @override
  String get healthRescheduleAction => 'Επαναπρογραμματισμός';

  @override
  String get healthRescheduleFailedFallback =>
      'Οι υπενθυμίσεις δεν ήταν δυνατό να επαναπρογραμματιστούν. Δοκιμάστε ξανά.';

  @override
  String get healthRescheduleSubtitle =>
      'Επαναπρογραμματίζει όλες τις υπενθυμίσεις από το τρέχον απόθεμα δεδομένων (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Οι υπενθυμίσεις επαναπρογραμματίστηκαν. Σημείωση: τα σφάλματα της προσθήκης ειδοποιήσεων καταγράφονται εσωτερικά από τον συγχρονισμό υπενθυμίσεων και δεν μεταβιβάζονται ως εξαιρέσεις — ένα σιωπηλό σφάλμα προσθήκης επομένως δεν μπορεί να εμφανιστεί εδώ μεμονωμένα.';

  @override
  String get healthRescheduleTitle => 'Επαναπρογραμματισμός υπενθυμίσεων';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Προειδοποίηση';

  @override
  String get healthTitle => 'Έλεγχος υγείας & προστασίας';

  @override
  String get htmlAddRow => 'Προσθήκη γραμμής';

  @override
  String get htmlBack => 'Πίσω';

  @override
  String get htmlBlockDivider => 'Διαχωριστική γραμμή';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Επικεφαλίδα $levelString';
  }

  @override
  String get htmlBlockList => 'Λίστα';

  @override
  String get htmlBlockNotEditable =>
      'Αυτός ο τύπος μπλοκ διατηρείται στη φόρμα και εδώ μπορεί μόνο να μετακινηθεί ή να διαγραφεί.';

  @override
  String get htmlBlockPageBreak => 'Αλλαγή σελίδας';

  @override
  String get htmlBlockParagraph => 'Παράγραφος';

  @override
  String get htmlBlockSignature => 'Υπογραφή';

  @override
  String get htmlBlockTable => 'Πίνακας';

  @override
  String get htmlBlocksStale =>
      'Η φόρμα άλλαξε. Τα μπλοκ παρακάτω είναι ακόμη η παλιά κατάσταση.';

  @override
  String get htmlBwDescription =>
      'Αυστηρά ασπρόμαυρο: κείμενο καθαρό μαύρο, επιφάνειες λευκές (κεφαλίδες πινάκων ανοιχτό γκρι), γραμμές μαύρες — για καθαρή εκτύπωση και χειρόγραφη συμπλήρωση.';

  @override
  String get htmlBwMode => 'Ασπρόμαυρο (εκτύπωση)';

  @override
  String get htmlChangeKindChanged => 'άλλαξε';

  @override
  String get htmlChangeKindNew => 'νέο';

  @override
  String get htmlChangeKindRemoved => 'αφαιρέθηκε';

  @override
  String get htmlClose => 'Κλείσιμο';

  @override
  String get htmlColorDescription =>
      'Έγχρωμη προεπισκόπηση όπως στο σχέδιο του προτύπου. Για εκτυπώσεις σε ασπρόμαυρους εκτυπωτές αξίζει η ασπρόμαυρη λειτουργία.';

  @override
  String get htmlColorMode => 'Χρώμα';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Στήλη $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Συμπληρώστε ακόμη';

  @override
  String get htmlCreate => 'Δημιουργία';

  @override
  String get htmlDateFormatHint => 'ΗΗ.ΜΜ.ΕΕΕΕ';

  @override
  String get htmlDeleteBlock => 'Διαγραφή μπλοκ';

  @override
  String get htmlDeleteRow => 'Διαγραφή γραμμής';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Μπλοκ κειμένου $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Αυτό το πρόχειρο αποκλίνει από το κενό πρότυπο:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Αλλαγές σε σχέση με το πρότυπο';

  @override
  String get htmlDirectHint =>
      'Πατήστε ένα μπλοκ για να αλλάξετε το κείμενό του. Οι επικεφαλίδες μπορούν να μετατραπούν σε παραγράφους και αντίστροφα· τα μπλοκ μπορούν να μετακινηθούν, να διαγραφούν και να εισαχθούν εκ νέου.';

  @override
  String get htmlDocumentTitleLabel => 'Τίτλος του εγγράφου';

  @override
  String get htmlDraftNotFound => 'Αυτό το πρόχειρο δεν βρέθηκε.';

  @override
  String get htmlDraftSaved => 'Το πρόχειρο αποθηκεύτηκε.';

  @override
  String get htmlEditListTitle => 'Επεξεργασία λίστας';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Επεξεργασία γραμμής $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Επεξεργασία πίνακα';

  @override
  String get htmlEditTextTitle => 'Επεξεργασία κειμένου';

  @override
  String get htmlExportAnyway => 'Εξαγωγή παρόλα αυτά';

  @override
  String get htmlInsertBlock => 'Εισαγωγή μπλοκ';

  @override
  String get htmlKindLabel => 'Είδος';

  @override
  String get htmlLegalHint =>
      'Βοήθεια διατύπωσης αυτής της εφαρμογής — όχι νομική συμβουλή. Προθεσμίες και τυπικές απαιτήσεις προκύπτουν από τη σύμβαση και τον νόμο.';

  @override
  String get htmlListHint => 'Ένα σημείο ανά γραμμή';

  @override
  String htmlLoadFailed(String error) {
    return 'Το πρότυπο δεν ήταν δυνατό να φορτωθεί.\n$error';
  }

  @override
  String get htmlMenuExport => 'Εξαγωγή PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Δημιουργία φακέλου αίτησης';

  @override
  String get htmlMenuPreview => 'Προεπισκόπηση PDF';

  @override
  String get htmlMenuShare => 'Κοινοποίηση PDF';

  @override
  String get htmlMenuVault => 'Αποθήκευση PDF στο θησαυροφυλάκιο';

  @override
  String get htmlModeDesign => 'Σχέδιο & Α/Μ';

  @override
  String get htmlModeDirect => 'Άμεσα';

  @override
  String get htmlModeForm => 'Φόρμα';

  @override
  String get htmlMoveDown => 'Προς τα κάτω';

  @override
  String get htmlMoveUp => 'Προς τα πάνω';

  @override
  String get htmlNewHeading => 'Νέα επικεφαλίδα';

  @override
  String get htmlNewParagraph => 'Νέα παράγραφος';

  @override
  String get htmlNoRows => 'Δεν υπάρχουν ακόμη γραμμές.';

  @override
  String get htmlNoSignatureHint =>
      'Καμία αποθηκευμένη υπογραφή — θα εκτυπωθεί μια γραμμή. Τις υπογραφές τις διαχειρίζεστε στο θησαυροφυλάκιο.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Αυτό το πρότυπο άλλαξε από την τελευταία αποθήκευση αυτού του πρόχειρου$versions. Το πρόχειρό σας παραμένει αμετάβλητο — νέα ή αλλαγμένα πεδία του προτύπου μπορεί να μην είναι ορατά εδώ. Η αποθήκευση επαναφέρει αυτή τη σημείωση.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (πρόχειρο: έκδοση $draftVersion, πρότυπο: έκδοση $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Επιλογή ημερομηνίας';

  @override
  String get htmlPortfolioBuildTitle => 'Δημιουργία φακέλου αίτησης';

  @override
  String get htmlPortfolioBuilding => 'Δημιουργία …';

  @override
  String get htmlPortfolioCertificates => 'Πιστοποιητικά από το θησαυροφυλάκιο';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Συνοδευτική επιστολή (πρόχειρο)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Εξώφυλλο (πρόχειρο)';

  @override
  String get htmlPortfolioCreate => 'Δημιουργία φακέλου';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Ο φάκελος βρίσκεται στο θησαυροφυλάκιο ($pagesString σελίδες):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Ο φάκελος αίτησης δημιουργήθηκε';

  @override
  String get htmlPortfolioImage => 'Εικόνα';

  @override
  String get htmlPortfolioIntro =>
      'Σειρά: εξώφυλλο, συνοδευτική επιστολή, αυτό το βιογραφικό, μετά τα πιστοποιητικά. Τα πιστοποιητικά αναλαμβάνονται ως σελίδες PDF (το κείμενο διατηρείται) ή ως σελίδες εικόνας — άλλες μορφές (π.χ. DOCX) δεν μπορούν να ενσωματωθούν και δεν είναι διαθέσιμες για επιλογή.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Η επιλογή δεν ήταν δυνατό να φορτωθεί.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Κανένα έγγραφο PDF ή εικόνας στο θησαυροφυλάκιο.';

  @override
  String get htmlPortfolioNone => '— κανένα —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString σελίδες',
      one: '• $label — 1 σελίδα',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nΔεν αναλήφθηκαν:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Το πρότυπο «$id» λείπει.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Φάκελος αίτησης — $title';
  }

  @override
  String get htmlRegenerate => 'Επαναδημιουργία';

  @override
  String get htmlRow => 'Γραμμή';

  @override
  String get htmlSaveDraftTooltip => 'Αποθήκευση πρόχειρου';

  @override
  String get htmlSignatureHint =>
      'Επιλέξτε αποθηκευμένη υπογραφή ή εκτυπώστε μια γραμμή.';

  @override
  String get htmlSignatureLineOption => 'Γραμμή (χωρίς εικόνα υπογραφής)';

  @override
  String get htmlStayHere => 'Παραμονή εδώ';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Κεφαλίδα: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Το πρότυπο δεν βρέθηκε.';

  @override
  String get htmlTemplateTitle => 'Πρότυπο';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Το πρότυπο «$id» δεν είναι πλέον διαθέσιμο.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Σημειώσεις για το πρότυπο: $warnings';
  }

  @override
  String get htmlTextLabel => 'Κείμενο';

  @override
  String get htmlUnderstood => 'Κατανοητό';

  @override
  String get htmlVaultSavedText =>
      'Το PDF βρίσκεται τώρα στο θησαυροφυλάκιο και μπορεί να επεξεργαστεί περαιτέρω εκεί με τα εργαλεία PDF (συγχώνευση, υπογραφή, διαχείριση σελίδων, απόκρυψη).';

  @override
  String get htmlVaultSavedTitle => 'Αποθηκεύτηκε στο θησαυροφυλάκιο';

  @override
  String get htmlViewInVault => 'Προβολή στο θησαυροφυλάκιο';

  @override
  String get imageApplyCrop => 'Εφαρμογή περικοπής';

  @override
  String get imageClearStrokes => 'Καθαρισμός γραμμών';

  @override
  String get imageCrop => 'Περικοπή';

  @override
  String get imageDoneSave => 'Τέλος — αποθήκευση';

  @override
  String get imageDragHint => 'Σύρετε την περιοχή με το δάχτυλο ή το ποντίκι.';

  @override
  String get imageDraw => 'Σχεδίαση';

  @override
  String get imageDrawHint =>
      'Σχεδιάστε πάνω στην εικόνα με το δάχτυλο ή το ποντίκι (κόκκινο).';

  @override
  String get imageEditTitle => 'Επεξεργασία εικόνας';

  @override
  String get imageLoadFailed => 'Η εικόνα δεν ήταν δυνατό να φορτωθεί';

  @override
  String get imageNoChanges => 'Καμία αλλαγή.';

  @override
  String get imageReplace => 'Αντικατάσταση';

  @override
  String get imageReplaced => 'Η εικόνα αντικαταστάθηκε.';

  @override
  String get imageRotate => 'Περιστροφή';

  @override
  String get imageSaveAsNew => 'Αποθήκευση ως νέο αρχείο';

  @override
  String get imageSaveBody =>
      'Η αποθήκευση ως νέο αρχείο δημιουργεί ένα νέο έγγραφο στο θησαυροφυλάκιο και το πρωτότυπο παραμένει αμετάβλητο. Η αντικατάσταση αντικαθιστά το πρωτότυπο αμετάκλητα.';

  @override
  String get imageSaveTitle => 'Αποθήκευση επεξεργασμένης εικόνας';

  @override
  String get imageSavedAsNew => 'Αποθηκεύτηκε ως νέο έγγραφο.';

  @override
  String get imageSaving => 'Αποθήκευση …';

  @override
  String get imageStrokeLabel => 'Γραμμή:';

  @override
  String get imageStrokeMedium => 'Μεσαία';

  @override
  String get imageStrokeThick => 'Χοντρή';

  @override
  String get imageStrokeThin => 'Λεπτή';

  @override
  String imageTitleEdited(String title) {
    return '$title (επεξεργασμένο)';
  }

  @override
  String get inventoryCsvExported => 'Το CSV εξήχθη.';

  @override
  String get inventoryCsvTooltip => 'Εξαγωγή ως CSV';

  @override
  String get inventoryExportCancelled => 'Η εξαγωγή ακυρώθηκε.';

  @override
  String get inventoryHtmlTooltip =>
      'Άνοιγμα ως πρότυπο HTML (απογραφή & λίστα ελέγχου, ασπρόμαυρη εκτύπωση)';

  @override
  String inventoryIntro(String title) {
    return 'Απογραφή του «$title» με εκτιμώμενες αξίες — για την ασφάλεια περιεχομένου κατοικίας ή μετακόμισης. Οι τιμές είναι οι δικές σας εκτιμήσεις, όχι αποτίμηση.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αντικείμενα',
      one: '1 αντικείμενο',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'φόρτωση …';

  @override
  String get inventoryNoBoxes => 'Δεν υπάρχουν κούτες.';

  @override
  String get inventoryOverview => 'Επισκόπηση';

  @override
  String get inventoryPdfPreview => 'Προεπισκόπηση PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Απογραφή & λίστα ελέγχου – $title';
  }

  @override
  String get inventoryTitle => 'Απογραφή ασφάλισης';

  @override
  String get keysAdd => 'Κλειδί';

  @override
  String get keysAddTitle => 'Προσθήκη κλειδιού';

  @override
  String get keysAllHandedOver =>
      'Όλα τα κλειδιά έχουν σημανθεί ως παραδομένα — κανένα δεν λείπει για μεταγενέστερη παράδοση.';

  @override
  String keysDeleteMessage(String type) {
    return 'Η καταχώριση «$type» θα διαγραφεί.';
  }

  @override
  String get keysDeleteTitle => 'Διαγραφή καταχώρισης κλειδιού;';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Μεταγενέστερη παράδοση κλειδιών – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Τεκμηρίωση κλειδιών που λείπουν (δεν παραδόθηκαν) ως μεταγενέστερη παράδοση (πρότυπο HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Τεκμηρίωση μεταγενέστερης παράδοσης';

  @override
  String get keysEmpty => 'Δεν έχουν καταγραφεί ακόμη κλειδιά.';

  @override
  String get keysHandedOver => 'παραδόθηκε';

  @override
  String get keysHandedOverLabel => 'Παραδόθηκε';

  @override
  String get keysLabelLabel => 'Επιγραφή';

  @override
  String get keysNoLabel => 'χωρίς επιγραφή';

  @override
  String get keysNotHandedOver => 'δεν παραδόθηκε';

  @override
  String get keysQuantityLabel => 'Αριθμός';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Απόδειξη κλειδιών – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Προσυμπληρωμένη απόδειξη για τα παραδομένα κλειδιά (πρότυπο HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Δημιουργία απόδειξης κλειδιών';

  @override
  String get keysTitle => 'Κατάλογος κλειδιών';

  @override
  String get keysTypeLabel => 'Τύπος κλειδιού';

  @override
  String get labelsDecreaseStartTooltip => 'Μείωση θέσης έναρξης';

  @override
  String get labelsIncreaseStartTooltip => 'Αύξηση θέσης έναρξης';

  @override
  String get labelsLayoutCompact => 'Συμπαγές (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Διάταξη:';

  @override
  String get labelsLayoutLarge => 'Μεγάλο (2 × 4)';

  @override
  String get labelsLayoutList => 'Λίστα A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString ετικέτες στην αρχή του πρώτου φύλλου παραμένουν ελεύθερες.',
      one: '1 ετικέτα στην αρχή του πρώτου φύλλου παραμένει ελεύθερη.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Υπόλοιπο φύλλο: η εκτύπωση ξεκινά από την ετικέτα';

  @override
  String get labelsListLayoutNote =>
      'Στη διάταξη λίστας δεν υπάρχουν σταθερές θέσεις ετικετών — η θέση έναρξης δεν εφαρμόζεται εκεί.';

  @override
  String get labelsNewSheetNote =>
      'Νέο φύλλο: η εκτύπωση ξεκινά από την πρώτη ετικέτα.';

  @override
  String get labelsNoneUnprinted =>
      'Καμία μη εκτυπωμένη ετικέτα. Απενεργοποιήστε τον διακόπτη για να εκτυπώσετε ξανά όλες τις ετικέτες.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString από $totalString κούτες στο φύλλο';
  }

  @override
  String get labelsOnlyUnprinted =>
      'Μόνο ετικέτες που δεν έχουν εκτυπωθεί ακόμη';

  @override
  String get labelsShareButton => 'Κοινοποίηση';

  @override
  String get labelsShareSubject => 'Ετικέτες QR';

  @override
  String get labelsSheetSaved => 'Το φύλλο ετικετών αποθηκεύτηκε.';

  @override
  String get labelsSheetShared => 'Το φύλλο ετικετών κοινοποιήθηκε.';

  @override
  String get labelsTitle => 'Φύλλο ετικετών QR';

  @override
  String get landlordAddressLabel => 'Διεύθυνση της κατοικίας *';

  @override
  String landlordDocTitle(String address) {
    return 'Βεβαίωση κατοικίας από τον εκμισθωτή $address';
  }

  @override
  String get landlordFillAll =>
      'Συμπληρώστε όλα τα στοιχεία — η προεπισκόπηση θα εμφανιστεί τότε εδώ.';

  @override
  String get landlordLandlordLabel => 'Παρέχων κατοικία / εκμισθωτής *';

  @override
  String get landlordMoveInDateLabel => 'Ημερομηνία μετακόμισης εισόδου';

  @override
  String get landlordSaveToVault => 'Αποθήκευση στο θησαυροφυλάκιο';

  @override
  String get landlordSavedToVault => 'Το PDF αποθηκεύτηκε στο θησαυροφυλάκιο.';

  @override
  String get landlordSaving => 'Αποθήκευση …';

  @override
  String get landlordTenantLabel => 'Άτομο που μετακομίζει (μισθωτής) *';

  @override
  String get ledgerAdd => 'Καταχώριση';

  @override
  String get ledgerAmountLabel => 'Ποσό';

  @override
  String get ledgerBalance => 'Υπόλοιπο';

  @override
  String get ledgerDateLabel => 'Ημερομηνία';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Η καταχώριση «$title» θα διαγραφεί.';
  }

  @override
  String get ledgerDeleteTitle => 'Διαγραφή καταχώρισης;';

  @override
  String get ledgerDeposit => 'Εγγύηση';

  @override
  String get ledgerEmpty =>
      'Καμία καταχώριση. Καταγράψτε εδώ εγγύηση και πληρωμές ενοικίου — εμφανίζονται στο πρωτόκολλο παράδοσης-παραλαβής.';

  @override
  String get ledgerEntryTitle => 'Καταχώριση βιβλίου';

  @override
  String get ledgerExpense => 'Έξοδο';

  @override
  String get ledgerIncoming => 'Έσοδο';

  @override
  String get ledgerInvalidAmount => 'Εισαγάγετε έγκυρο ποσό.';

  @override
  String get ledgerLocalNote =>
      'Καθαρά τοπικό βιβλίο ταμείου για εγγύηση και ενοίκιο. Δεν πραγματοποιείται καμία πληρωμή και δεν απαιτείται IBAN.';

  @override
  String get ledgerNoteLabel => 'Σημείωση';

  @override
  String get ledgerRent => 'Ενοίκιο';

  @override
  String get ledgerTitleLabel => 'Περιγραφή *';

  @override
  String get legalBackupText =>
      'Τα αντίγραφα ασφαλείας κρυπτογραφούνται με AES-256-GCM· το κλειδί προκύπτει από τον κωδικό σας μέσω PBKDF2 (210.000 επαναλήψεις). Δεν υπάρχει ανάκτηση κωδικού: χαμένος κωδικός = χαμένο αντίγραφο.';

  @override
  String get legalBackupTitle => 'Αντίγραφο ασφαλείας και κωδικός';

  @override
  String get legalDeadlinesText =>
      'Όλες οι προθεσμίες (π.χ. δήλωση διεύθυνσης στο γραφείο πολιτών, προθεσμίες καταγγελίας, αίτηση προώθησης αλληλογραφίας) είναι μη δεσμευτικές ενδεικτικές τιμές. Οι νόμιμες προθεσμίες μπορεί να διαφέρουν ανάλογα με τον τόπο, τη σύμβαση και την περίπτωση — ελέγξτε τοπικά και στη σύμβαση. Η εφαρμογή δεν παρέχει νομικές συμβουλές.';

  @override
  String get legalDeadlinesTitle =>
      'Προθεσμίες σε λίστα ελέγχου, έγγραφα και συνδρομές';

  @override
  String get legalDepositRentText =>
      'Το βιβλίο εγγύησης και ενοικίου είναι μια καθαρά ιδιωτική, τοπική καταγραφή. Δεν πραγματοποιείται καμία πληρωμή μέσω της εφαρμογής, δεν απαιτείται IBAN και δεν ενσωματώνεται καμία υπηρεσία πληρωμών.';

  @override
  String get legalDepositRentTitle => 'Εγγύηση και ενοίκιο';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nΣύντομη μορφή (σε κάθε PDF πρωτοκόλλου): $shortText';
  }

  @override
  String get legalHandoverTitle =>
      'Πρωτόκολλο παράδοσης-παραλαβής και υπογραφές';

  @override
  String get legalHashChainText =>
      'Κάθε υπογεγραμμένο πρωτόκολλο περιέχει μια αλυσίδα hash SHA-256. Καθιστά ανιχνεύσιμες τις μεταγενέστερες αλλαγές στα καταγεγραμμένα δεδομένα (έλεγχος δυνατός στην εφαρμογή). Δεν αποτρέπει αλλαγές και δεν αντικαθιστά συμβολαιογραφικές ή επίσημες διαδικασίες.';

  @override
  String get legalHashChainTitle => 'Αλυσίδα hash';

  @override
  String get legalInventoryText =>
      'Οι τιμές που καταχωρίζονται στην απογραφή είναι εκτιμήσεις του χρήστη. Δεν αποτελούν αποτίμηση ούτε δέσμευση ασφαλιστή.';

  @override
  String get legalInventoryTitle => 'Απογραφή ασφάλισης και εκτιμώμενες τιμές';

  @override
  String get legalPrivacyText =>
      'Το UmzugTresor δεν συλλέγει δεδομένα, δεν λειτουργεί διακομιστές, δεν ενσωματώνει SDK τρίτων και δεν έχει δικαίωμα για ίντερνετ ή κατάσταση δικτύου. Όλα τα δεδομένα παραμένουν τοπικά στη συσκευή. Οι εξαγωγές γίνονται μόνο όταν τις αποθηκεύετε ή τις κοινοποιείτε ενεργά μέσω του διαλόγου συστήματος. Η πλήρης πολιτική απορρήτου περιλαμβάνεται στο έργο στο docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Απόρρητο';

  @override
  String get legalRedactionText =>
      'Η απόκρυψη λειτουργεί σε βάση ράστερ: η σελίδα αποδίδεται ως εικόνα, οι επιλεγμένες περιοχές μαυρίζονται ως εικονοστοιχεία και το αποτέλεσμα είναι ένα νέο PDF χωρίς επίπεδο κειμένου. Το αποκρυμμένο περιεχόμενο δεν περιλαμβάνεται στο αποτέλεσμα. Το πρωτότυπο παραμένει αμετάβλητο στη συσκευή — ελέγχετε πάντα το αποτέλεσμα πριν το παραδώσετε και μην παραδίδετε ποτέ κατά λάθος το πρωτότυπο.';

  @override
  String get legalRedactionTitle => 'Απόκρυψη σε PDF';

  @override
  String get legalRemindersText =>
      'Οι υπενθυμίσεις προγραμματίζονται τοπικά με ανακριβείς συναγερμούς (γύρω στις 09:00). Ανάλογα με τον κατασκευαστή της συσκευής και τη βελτιστοποίηση μπαταρίας μπορεί να φτάσουν καθυστερημένα. Για κρίσιμες προθεσμίες ορίστε επιπλέον το δικό σας ξυπνητήρι.';

  @override
  String get legalRemindersTitle => 'Υπενθυμίσεις';

  @override
  String get legalTitle => 'Νομικά & σημειώσεις';

  @override
  String get metersAdd => 'Μετρητής';

  @override
  String get metersAddTitle => 'Προσθήκη ένδειξης μετρητή';

  @override
  String get metersCheckTitle => 'Έλεγχος ένδειξης μετρητή';

  @override
  String get metersConfirmValue => 'Η τιμή είναι σωστή — αποθήκευση';

  @override
  String get metersCourseEmpty =>
      'Δεν υπάρχουν ακόμη ενδείξεις μετρητών στις παραδόσεις αυτής της κατοικίας.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Ελάχ. $min · Μέγ. $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Αρχική τιμή';

  @override
  String get metersCourseTitle => 'Ιστορικό μετρητών';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Σύνολο $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Νέα ένδειξη *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Η νέα ένδειξη ($current) είναι ΧΑΜΗΛΟΤΕΡΗ από την παλιά ένδειξη ($previous). Αυτό είναι ασυνήθιστο και μπορεί να υποδηλώνει σφάλμα ανάγνωσης ή εισαγωγής.\n\nΑποθηκεύστε μόνο αν η τιμή είναι πραγματικά σωστή (π.χ. αντικατάσταση μετρητή). Η επιβεβαιωμένη προειδοποίηση εμφανίζεται στο πρωτόκολλο.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Η ένδειξη μετρητή για $type θα διαγραφεί.';
  }

  @override
  String get metersDeleteTitle => 'Διαγραφή ένδειξης μετρητή;';

  @override
  String get metersEditTitle => 'Επεξεργασία ένδειξης μετρητή';

  @override
  String get metersEmpty => 'Δεν έχουν καταγραφεί ακόμη ενδείξεις μετρητών.';

  @override
  String get metersInvalidReading =>
      'Εισαγάγετε μια έγκυρη νέα ένδειξη μετρητή.';

  @override
  String get metersNoPhoto => 'Καμία φωτογραφία';

  @override
  String get metersNumberLabel => 'Αριθμός μετρητή';

  @override
  String metersNumberSuffix(String number) {
    return 'Αρ. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Παλιά: $old · Νέα: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Φωτογραφία';

  @override
  String get metersPhotoPresent => 'Υπάρχει φωτογραφία';

  @override
  String get metersPreviousLabel => 'Παλιά ένδειξη (προαιρετικό)';

  @override
  String get metersTitle => 'Ενδείξεις μετρητών';

  @override
  String get metersTypeElectricity => 'Ρεύμα';

  @override
  String get metersTypeGas => 'Αέριο';

  @override
  String get metersTypeHeating => 'Θέρμανση';

  @override
  String get metersTypeLabel => 'Τύπος μετρητή';

  @override
  String get metersTypeOther => 'Λοιπός';

  @override
  String get metersTypeWaterCold => 'Κρύο νερό';

  @override
  String get metersTypeWaterWarm => 'Ζεστό νερό';

  @override
  String get metersUnitLabel => 'Μονάδα';

  @override
  String get metersWarningLine => '⚠ Η προειδοποίηση επιβεβαιώθηκε';

  @override
  String get moneyEnterAmount => 'Εισαγάγετε ποσό';

  @override
  String get moneyInvalidAmount => 'Μη έγκυρο ποσό (π.χ. 12,50)';

  @override
  String get moneyNegativeNotAllowed =>
      'Το ποσό δεν επιτρέπεται να είναι αρνητικό';

  @override
  String get moreAboutText =>
      'Πρώτα εκτός σύνδεσης · χωρίς λογαριασμό · χωρίς διαφημίσεις · χωρίς παρακολούθηση. Όλα τα δεδομένα παραμένουν σε αυτή τη συσκευή· η εφαρμογή χρησιμοποιεί το ίντερνετ μόνο για τον έλεγχο ενημερώσεων.';

  @override
  String get moreBackupSubtitle =>
      'Δημιουργία ή επαναφορά κρυπτογραφημένου αντιγράφου .utvault';

  @override
  String get moreLegalSubtitle => 'Σημειώσεις ευθύνης, προθεσμίες, απόρρητο';

  @override
  String get moreSearchSubtitle =>
      'Αναζήτηση σε όλες τις ενότητες (τοπικά, FTS5)';

  @override
  String get moreSettingsSubtitle =>
      'Σχεδιασμός, υπενθυμίσεις, εισαγωγή φωτογραφιών';

  @override
  String get moreStorageSubtitle =>
      'Προβολή χρήσης αποθήκευσης και ελέγχων αρχείων';

  @override
  String get moreTemplatesSubtitle =>
      'Βιογραφικό, καταγγελίες, τιμολόγιο και άλλα — επιλέξτε σχεδιασμό, συμπληρώστε, αποθηκεύστε ως PDF';

  @override
  String get moreTemplatesTitle => 'Πρότυπα & βιογραφικό';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nΠοσό: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Αλλαγή';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Η υπόθεση «$title» θα διαγραφεί οριστικά μαζί με τις καταχωρίσεις φωτογραφιών της.';
  }

  @override
  String get moveCaseDeleteTitle => 'Διαγραφή υπόθεσης;';

  @override
  String get moveCaseDeleteTooltip => 'Διαγραφή υπόθεσης';

  @override
  String get moveCaseFallbackTitle => 'Υπόθεση';

  @override
  String get moveCaseLinkReceiptHint =>
      'Προαιρετικά: σύνδεση τιμολογίου/απόδειξης αγοράς';

  @override
  String get moveCaseNoLink => 'Καμία σύνδεση';

  @override
  String get moveCaseNoReceiptLinked => 'Δεν συνδέθηκε απόδειξη';

  @override
  String get moveCaseNotFound => 'Η υπόθεση δεν βρέθηκε.';

  @override
  String get moveCasePhotoImportFailed =>
      'Η φωτογραφία δεν ήταν δυνατό να εισαχθεί';

  @override
  String get moveCasePhotoRemoveTooltip => 'Αφαίρεση φωτογραφίας';

  @override
  String get moveCasePhotosLoadFailed =>
      'Οι φωτογραφίες δεν ήταν δυνατό να φορτωθούν';

  @override
  String get moveCasePickReceiptTitle => 'Επιλογή απόδειξης';

  @override
  String get moveCaseSectionPhotos => 'Φωτογραφίες';

  @override
  String get moveCaseSectionReceipt => 'Απόδειξη αγοράς από το θησαυροφυλάκιο';

  @override
  String get moveCaseStatusClosed => 'κλειστή';

  @override
  String get moveCaseStatusInProgress => 'σε επεξεργασία';

  @override
  String get moveCaseStatusOpen => 'ανοιχτή';

  @override
  String get moveCaseStatusResolved => 'διευθετημένη';

  @override
  String get moveCaseTypeDamage => 'Ζημιά';

  @override
  String get moveCaseTypeReturn => 'Επιστροφή';

  @override
  String get moveCaseVaultError =>
      'Το θησαυροφυλάκιο δεν ήταν δυνατό να φορτωθεί.';

  @override
  String get moveCaseVaultLoading => 'Φόρτωση θησαυροφυλακίου …';

  @override
  String get moveCasesAddLabel => 'Υπόθεση';

  @override
  String get moveCasesCreate => 'Δημιουργία';

  @override
  String get moveCasesCreateTitle => 'Δημιουργία υπόθεσης';

  @override
  String get moveCasesEmpty =>
      'Δεν υπάρχουν ακόμη υποθέσεις. Καταγράψτε εδώ επιστροφές και ζημιές — με φωτογραφίες και την απόδειξη αγοράς από το θησαυροφυλάκιο.';

  @override
  String get moveCasesFieldAmount => 'Ποσό (προαιρετικό)';

  @override
  String get moveCasesFieldDescription => 'Περιγραφή';

  @override
  String get moveCasesFieldTitle => 'Τίτλος *';

  @override
  String get moveCasesTitle => 'Επιστροφές & ζημιές';

  @override
  String get moveDetailBoxesSubtitle =>
      'Δημιουργία κουτών, καταγραφή αντικειμένων, διατήρηση κατάστασης';

  @override
  String get moveDetailBoxesTitle => 'Κούτες';

  @override
  String get moveDetailCasesSubtitle =>
      'Υποθέσεις με φωτογραφίες, κατάσταση και απόδειξη αγοράς από το θησαυροφυλάκιο';

  @override
  String get moveDetailChecklistSubtitle =>
      'Γερμανική λίστα ελέγχου μετακόμισης με προθεσμίες ως προς την ημέρα μετακόμισης';

  @override
  String get moveDetailCostsSubtitle =>
      'Κόστη μετακόμισης με γραμμή προόδου προϋπολογισμού και αποδείξεις';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Η μετακόμιση «$title» θα διαγραφεί οριστικά με όλες τις κούτες, τα αντικείμενα, τα σημεία της λίστας ελέγχου και τα κόστη.';
  }

  @override
  String get moveDetailDeleteTitle => 'Διαγραφή μετακόμισης;';

  @override
  String get moveDetailFindSubtitle =>
      'Αναζήτηση αντικειμένου — τοποθεσία, δωμάτιο προορισμού και κατάσταση με μια ματιά';

  @override
  String get moveDetailFindTitle => 'Πού είναι …;';

  @override
  String moveDetailFromAddress(String address) {
    return 'Από: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Εξαγωγή απογραφής με εκτιμώμενες αξίες ως PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Φύλλο A4 με σημάδια κοπής ως PDF';

  @override
  String get moveDetailMovingDayOpen => 'Ημέρα μετακόμισης ανοιχτή';

  @override
  String get moveDetailScanSubtitle =>
      'Σάρωση ετικέτας — η κούτα ανοίγει απευθείας (εκτός σύνδεσης)';

  @override
  String get moveDetailTitle => 'Μετακόμιση';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Κούτα $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nΑποσυναρμολόγηση: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Πλάτος πόρτας $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Εισαγάγετε όρο αναζήτησης — η αναζήτηση γίνεται σε κούτες, αντικείμενα και τις σημειώσεις τους (και πλάτος πόρτας, κλιμακοστάσιο και αποσυναρμολόγηση). Όλα εκτός σύνδεσης.';

  @override
  String get moveFindFieldLabel =>
      'Αναζήτηση αντικειμένου, δωματίου ή σημείωσης';

  @override
  String get moveFindHintExample => 'π.χ. τρυπάνι, κουζίνα, κλιμακοστάσιο';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Τοποθεσία: ';

  @override
  String get moveFindNoRoom => 'κανένα δωμάτιο προορισμού';

  @override
  String moveFindNotFound(String query) {
    return 'Δεν βρέθηκε τίποτα για «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Δωμάτιο προορισμού $room';
  }

  @override
  String get moveFindSearchFailed =>
      'Η αναζήτηση δεν ήταν δυνατό να εκτελεστεί.';

  @override
  String moveFindStairs(String note) {
    return '\nΚλιμακοστάσιο/Πρόσβαση: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Κατάσταση: $status';
  }

  @override
  String get moveFindTitle => 'Πού είναι …;';

  @override
  String get moveFormBudgetLabel => 'Προϋπολογισμός (προαιρετικό)';

  @override
  String get moveFormChecklistNote =>
      'Κατά τη δημιουργία, η γερμανική λίστα ελέγχου μετακόμισης με σχετικές προθεσμίες ως προς την ημέρα μετακόμισης δημιουργείται αυτόματα.';

  @override
  String get moveFormEditTitle => 'Επεξεργασία μετακόμισης';

  @override
  String get moveFormInvalidAmount => 'Μη έγκυρο ποσό';

  @override
  String get moveFormMovingDayLabel => 'Ημέρα μετακόμισης';

  @override
  String get moveFormMovingDayUnset =>
      'Δεν έχει οριστεί ακόμη (οι προθεσμίες της λίστας ελέγχου τον χρειάζονται)';

  @override
  String get moveFormNewAddress => 'Νέα διεύθυνση';

  @override
  String get moveFormNewTitle => 'Νέα μετακόμιση';

  @override
  String get moveFormOldAddress => 'Παλιά διεύθυνση';

  @override
  String get moveFormSaving => 'Αποθήκευση …';

  @override
  String get moveFormTitleLabel => 'Τίτλος *';

  @override
  String get moveFormTitleRequired => 'Εισαγάγετε τίτλο';

  @override
  String get moveListAddLabel => 'Μετακόμιση';

  @override
  String get moveListEmpty =>
      'Δεν υπάρχει ακόμη μετακόμιση.\nΔημιουργήστε μια μετακόμιση — η γερμανική λίστα ελέγχου μετακόμισης θα δημιουργηθεί αυτόματα με προθεσμίες.';

  @override
  String get moveListTitle => 'Μετακομίσεις';

  @override
  String moveListToAddress(String address) {
    return 'Προς: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Ημέρα μετακόμισης: $date';
  }

  @override
  String get moveMovingDayOpen => 'Ημέρα μετακόμισης ακόμη ανοιχτή';

  @override
  String get moveNotFound => 'Η μετακόμιση δεν βρέθηκε.';

  @override
  String get moveSectionStatus => 'Κατάσταση';

  @override
  String get moveStatusActive => 'Ενεργή';

  @override
  String get moveStatusArchived => 'Αρχειοθετημένη';

  @override
  String get moveStatusDone => 'Ολοκληρωμένη';

  @override
  String get moveStatusPlanning => 'Σε σχεδιασμό';

  @override
  String get navHandover => 'Παράδοση';

  @override
  String get navMore => 'Περισσότερα';

  @override
  String get navMove => 'Μετακόμιση';

  @override
  String get navStart => 'Έναρξη';

  @override
  String get navVault => 'Θησαυροφυλάκιο';

  @override
  String get notifyChannelDescription =>
      'Υπενθυμίσεις για προθεσμίες καταγγελίας και λήξης (τοπικά, χωρίς διακομιστή).';

  @override
  String get notifyChannelName => 'Υπενθυμίσεις προθεσμιών';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Προθεσμία: $title';
  }

  @override
  String get notifyDepositBody =>
      'Η προθεσμία που ορίσατε εσείς για την επιστροφή της εγγύησης έφτασε — ελέγξτε την κατάσταση.';

  @override
  String get notifyDepositTitle => 'Εγγύηση: οφείλεται επιστροφή';

  @override
  String get notifyExpiryBody =>
      'Η σύμβαση/το έγγραφο λήγει σύντομα — ελέγξτε το τώρα.';

  @override
  String get notifyGuaranteeBody =>
      'Το τέλος της εγγύησης καλής λειτουργίας που καταχωρίσατε πλησιάζει — δική σας καταχώριση, όχι νομική συμβουλή.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Η εγγύηση καλής λειτουργίας (δική σας καταχώριση) λήγει: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Η τελευταία ημέρα καταγγελίας πλησιάζει — ελέγξτε το τώρα.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Καταγγελία το αργότερο: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Η προθεσμία που ορίσατε εσείς για τον λογαριασμό λειτουργικών εξόδων έφτασε — ελέγξτε την κατάσταση.';

  @override
  String get notifyUtilitiesTitle =>
      'Λογαριασμός λειτουργικών εξόδων: προθεσμία';

  @override
  String get notifyWarrantyBody =>
      'Η καταχωρισμένη εγγύηση λήγει σύντομα — ελέγξτε το τώρα.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Η εγγύηση λήγει: $title';
  }

  @override
  String get offlineNote =>
      'Όλα παραμένουν στη συσκευή σας — ίντερνετ μόνο για τον έλεγχο ενημερώσεων, χωρίς λογαριασμό, χωρίς διαφημίσεις.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString ημέρες',
      one: '1 ημέρα',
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
      other: '$valueString μήνες',
      one: '1 μήνας',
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
      other: '$valueString εβδομάδες',
      one: '1 εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Συνέχεια';

  @override
  String get onboardingPage1Text =>
      'Το UmzugTresor δεν χρειάζεται λογαριασμό ούτε cloud. Όλες οι λειτουργίες εκτελούνται σε αυτή τη συσκευή και όλα τα δεδομένα παραμένουν εδώ. Η εφαρμογή χρησιμοποιεί το ίντερνετ μόνο για τον έλεγχο ενημερώσεων — ένα μικρό αρχείο έκδοσης, χωρίς να φεύγουν δεδομένα από τη συσκευή σας.';

  @override
  String get onboardingPage1Title => 'Πρώτα εκτός σύνδεσης';

  @override
  String get onboardingPage2Text =>
      'Πρωτόκολλα παράδοσης-παραλαβής με αλυσίδα hash και υπογραφές, κούτες με ετικέτες QR και σαρωτή, λίστα ελέγχου με προθεσμίες — συν το θησαυροφυλάκιο για έγγραφα, συνδρομές και την κάρτα έκτακτης ανάγκης.';

  @override
  String get onboardingPage2Title => 'Παράδοση, μετακόμιση, θησαυροφυλάκιο';

  @override
  String get onboardingPage3Text =>
      'Επειδή τίποτα δεν βρίσκεται σε cloud, ασφαλίζετε εσείς οι ίδιοι τα δεδομένα σας: ως κρυπτογραφημένο αρχείο .utvault με τον κωδικό σας. Χαμένος κωδικός = χαμένο αντίγραφο. Δημιουργείτε τακτικά αντίγραφο στο «Περισσότερα → Αντίγραφο ασφαλείας».';

  @override
  String get onboardingPage3Title =>
      'Το αντίγραφο ασφαλείας είναι δική σας ευθύνη';

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingStart => 'Ξεκινήστε';

  @override
  String get onboardingWelcome => 'Καλώς ήρθατε';

  @override
  String get pdfApply => 'Εφαρμογή';

  @override
  String get pdfBackgroundLabel => 'Φόντο:';

  @override
  String get pdfBold => 'Έντονα';

  @override
  String get pdfColorBlack => 'Μαύρο';

  @override
  String get pdfColorBlue => 'Μπλε';

  @override
  String get pdfColorChoose => 'Επιλογή χρώματος';

  @override
  String get pdfColorFieldLabel => 'Χρώμα';

  @override
  String get pdfColorGreen => 'Πράσινο';

  @override
  String get pdfColorGrey => 'Γκρι';

  @override
  String get pdfColorLabel => 'Χρώμα:';

  @override
  String get pdfColorPicker => 'Επιλογέας χρώματος';

  @override
  String get pdfColorRed => 'Κόκκινο';

  @override
  String get pdfColorSampled => 'Το χρώμα αναλήφθηκε από τη σελίδα.';

  @override
  String get pdfColorWhite => 'Λευκό';

  @override
  String get pdfColorYellow => 'Κίτρινο';

  @override
  String get pdfContinueToPlacement => 'Συνέχεια στην τοποθέτηση';

  @override
  String get pdfCoverApplied =>
      'Η περιοχή καλύφθηκε (νέο αρχείο εργασίας). Τώρα μπορεί να τοποθετηθεί κείμενο ή εικόνα σε αυτό το σημείο ή να εξαχθεί το αποτέλεσμα.';

  @override
  String get pdfCoverArea => 'Κάλυψη περιοχής';

  @override
  String get pdfCoverFailed => 'Η κάλυψη απέτυχε';

  @override
  String get pdfCoverImageHere => 'Τοποθέτηση εικόνας εδώ';

  @override
  String get pdfCoverInfoBody =>
      'Το ορθογώνιο βάφεται με χρώμα. Το περιεχόμενο από κάτω παραμένει στο αρχείο και μπορεί να αντιγραφεί — για οριστική αφαίρεση χρησιμοποιήστε την «Πραγματική απόκρυψη».';

  @override
  String get pdfCoverInfoTitle => 'Μόνο οπτική κάλυψη';

  @override
  String get pdfCoverPhotoHint =>
      'Σημείωση: πάνω σε φωτογραφίες ή μοτίβα η κάλυψη μπορεί να είναι ορατή. Για τέτοια σημεία η «Απόκρυψη» είναι η καθαρότερη επιλογή.';

  @override
  String get pdfCoverPlaceTextTitle => 'Τοποθέτηση κειμένου σε αυτό το σημείο';

  @override
  String get pdfCoverTextHere => 'Τοποθέτηση κειμένου εδώ';

  @override
  String get pdfDragAreaHint =>
      'Σύρετε την περιοχή με το δάχτυλο ή το ποντίκι:';

  @override
  String get pdfDuplicate => 'Διπλασιασμός';

  @override
  String get pdfEditAddTextBlock => 'Προσθήκη μπλοκ κειμένου';

  @override
  String get pdfEditAllHidden => 'Όλα τα στοιχεία είναι κρυμμένα.';

  @override
  String get pdfEditApplyElements => 'Εγγραφή στοιχείων στη σελίδα';

  @override
  String get pdfEditApplyFailed => 'Η εφαρμογή απέτυχε';

  @override
  String get pdfEditElementsHeading => 'Στοιχεία (σειρά σχεδίασης):';

  @override
  String get pdfEditElementsMode => 'Στοιχεία';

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
      other: '$countString στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0 γράφτηκαν στη σελίδα $pageString (νέο αρχείο).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Η γραμματοσειρά αναδημιουργείται όσο το δυνατόν παρόμοια. Η αρχική γραμματοσειρά περιέχεται στο αρχείο μόνο μερικώς και δεν μπορεί να επαναχρησιμοποιηθεί ακριβώς.';

  @override
  String get pdfEditInfoBody =>
      '«Επεξεργασία γραμμής»: πατήστε μια γραμμή κειμένου και αντικαταστήστε την οπτικά — το αρχικό κείμενο παραμένει στο αρχείο και μπορεί ακόμη να βρεθεί και να αντιγραφεί· οριστική αφαίρεση γίνεται μόνο μέσω «Απόκρυψης». «Στοιχεία»: τοποθετήστε νέο κείμενο, εικόνες και υπογραφές στη σελίδα. Η υπογραφή εισάγεται ως εικόνα — όχι ψηφιακή (κρυπτογραφική) υπογραφή.';

  @override
  String get pdfEditInfoTitle => 'Δύο τρόποι σε μία σελίδα';

  @override
  String get pdfEditLineMode => 'Επεξεργασία γραμμής';

  @override
  String get pdfEditLineReplaced =>
      'Η γραμμή αντικαταστάθηκε (νέο αρχείο). Το αρχικό κείμενο παραμένει στο αρχείο και μπορεί να αντιγραφεί.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Αναγνωρίστηκαν $countString γραμμές κειμένου — πατήστε μια γραμμή.',
      one: 'Αναγνωρίστηκε 1 γραμμή κειμένου — πατήστε μια γραμμή.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Μακρύτερο κείμενο αντικατάστασης δεν αναδιπλώνεται αυτόματα όπως στο Word. Μετά την αντικατάσταση ελέγξτε αν όλα χωρούν στη σελίδα.';

  @override
  String get pdfEditNewLineText => 'Νέο κείμενο γραμμής';

  @override
  String get pdfEditNoLineHere => 'Καμία γραμμή κειμένου σε αυτό το σημείο.';

  @override
  String get pdfEditNoTextLayer =>
      'Αυτή η σελίδα δεν έχει επίπεδο κειμένου (σάρωση) — η επεξεργασία γραμμών δεν είναι δυνατή, τα στοιχεία όμως ναι.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Αρχική: $fontName → επανασχεδιάστηκε ως $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Η σελίδα δεν ήταν δυνατό να φορτωθεί';

  @override
  String get pdfEditReplaceAction => 'Αντικατάσταση';

  @override
  String get pdfEditReplaceLineTitle => 'Αντικατάσταση γραμμής (οπτικά)';

  @override
  String get pdfEditShowLines => 'Εμφάνιση αναγνωρισμένων γραμμών';

  @override
  String get pdfEditTitle => 'Επεξεργασία σελίδας';

  @override
  String get pdfEditToggleVisibility => 'Εμφάνιση/απόκρυψη';

  @override
  String get pdfEditUnknownFont => 'άγνωστη γραμματοσειρά';

  @override
  String get pdfEnterText => 'Εισαγάγετε ένα κείμενο.';

  @override
  String get pdfExportCancelled => 'Η εξαγωγή ακυρώθηκε.';

  @override
  String get pdfExportCancelledShort => 'Ακυρώθηκε.';

  @override
  String get pdfExportCurrent => 'Εξαγωγή τρέχουσας κατάστασης';

  @override
  String get pdfExportCurrentSaved => 'Η τρέχουσα κατάσταση αποθηκεύτηκε.';

  @override
  String get pdfExportCurrentShared => 'Η τρέχουσα κατάσταση κοινοποιήθηκε.';

  @override
  String get pdfExportFileSaved => 'Το αρχείο αποθηκεύτηκε.';

  @override
  String get pdfExportFileShared => 'Το αρχείο κοινοποιήθηκε.';

  @override
  String get pdfExportNewPdfSaved => 'Το νέο PDF αποθηκεύτηκε.';

  @override
  String get pdfExportNewPdfShared => 'Το νέο PDF κοινοποιήθηκε.';

  @override
  String get pdfExportPdfSaved => 'Το PDF αποθηκεύτηκε.';

  @override
  String get pdfExportPdfShared => 'Το PDF κοινοποιήθηκε.';

  @override
  String get pdfExportRedactedSaved => 'Το αποκρυμμένο PDF αποθηκεύτηκε.';

  @override
  String get pdfExportRedactedShared => 'Το αποκρυμμένο PDF κοινοποιήθηκε.';

  @override
  String get pdfExportResult => 'Εξαγωγή αποτελέσματος';

  @override
  String get pdfExportResultInAppFolder =>
      'Το αποτέλεσμα βρίσκεται στον φάκελο της εφαρμογής (η εξαγωγή ακυρώθηκε).';

  @override
  String get pdfExportStampedSaved => 'Το σφραγισμένο PDF αποθηκεύτηκε.';

  @override
  String get pdfExportStampedShared => 'Το σφραγισμένο PDF κοινοποιήθηκε.';

  @override
  String get pdfEyedropper => 'Σταγονόμετρο';

  @override
  String get pdfImage => 'Εικόνα';

  @override
  String get pdfItalic => 'Πλάγια';

  @override
  String get pdfLine => 'Γραμμή';

  @override
  String get pdfLoadFailed => 'Το PDF δεν ήταν δυνατό να διαβαστεί';

  @override
  String get pdfLock => 'Κλείδωμα';

  @override
  String get pdfMoveDown => 'Προς τα κάτω';

  @override
  String get pdfMoveUp => 'Προς τα πάνω';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Σελίδα $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Σχολιασμοί';

  @override
  String get pdfObjectsEmptyBody =>
      'Αυτό το PDF δεν περιέχει σχολιασμούς ούτε πεδία φόρμας.';

  @override
  String get pdfObjectsEmptyTitle => 'Δεν υπάρχουν αντικείμενα';

  @override
  String get pdfObjectsFormFields => 'Πεδία φόρμας';

  @override
  String get pdfObjectsInfoBody =>
      'Τα αφαιρεμένα αντικείμενα λείπουν πραγματικά στο αποτέλεσμα (όχι βάψιμο από πάνω). Τα πεδία φόρμας δεν εμφανίζονται επιπλέον ως σχολιασμοί — ο σχολιασμός widget τους αφαιρείται μαζί με το πεδίο.';

  @override
  String get pdfObjectsInfoTitle => 'Σχολιασμοί και πεδία φόρμας';

  @override
  String get pdfObjectsLoadFailed =>
      'Τα αντικείμενα δεν ήταν δυνατό να διαβαστούν';

  @override
  String get pdfObjectsRemoveConfirm => 'Αφαίρεση';

  @override
  String get pdfObjectsRemoveFailed => 'Η αφαίρεση απέτυχε';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString αντικείμενα θα αφαιρεθούν από ένα νέο αντίγραφο εργασίας. Το πρωτότυπο παραμένει αμετάβλητο.',
      one:
          '1 αντικείμενο θα αφαιρεθεί από ένα νέο αντίγραφο εργασίας. Το πρωτότυπο παραμένει αμετάβλητο.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Αφαίρεση επιλογής ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Αφαίρεση αντικειμένων;';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Αφαιρέθηκαν $countString αντικείμενα (νέο αρχείο εργασίας). Εξαγάγετε το αποτέλεσμα αν όλα ταιριάζουν.',
      one:
          'Αφαιρέθηκε 1 αντικείμενο (νέο αρχείο εργασίας). Εξαγάγετε το αποτέλεσμα αν όλα ταιριάζουν.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Αφαίρεση αντικειμένων';

  @override
  String get pdfObjectsUnnamed => '(χωρίς όνομα)';

  @override
  String get pdfPageColon => 'Σελίδα:';

  @override
  String get pdfPageLoadFailed => 'Η σελίδα δεν ήταν δυνατό να αποδοθεί';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Σελίδα $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Εφαρμογή σειράς';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString σελίδες θα αφαιρεθούν από το αντίγραφο εργασίας (το πρωτότυπο παραμένει αμετάβλητο).',
      one:
          '1 σελίδα θα αφαιρεθεί από το αντίγραφο εργασίας (το πρωτότυπο παραμένει αμετάβλητο).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Διαγραφή επιλογής';

  @override
  String get pdfPagesDeleteTitle => 'Διαγραφή σελίδων;';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν $countString σελίδες.',
      one: 'Διαγράφηκε 1 σελίδα.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Η διαγραφή, ταξινόμηση, περιστροφή και διαίρεση σελίδων λειτουργεί δομικά — το κείμενο των σελίδων παραμένει κείμενο. Η αλλαγή υπάρχοντος κειμένου δεν είναι δυνατή. Το πρωτότυπο παραμένει αμετάβλητο· εξαγάγετε στο τέλος το αποτέλεσμα.';

  @override
  String get pdfPagesInfoTitle => 'Το κείμενο διατηρείται';

  @override
  String get pdfPagesOrderApplied => 'Η νέα σειρά αναλήφθηκε.';

  @override
  String get pdfPagesRotateFirst => 'Περιστροφή (πρώτη επιλογή)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Η σελίδα $pageString περιστράφηκε κατά 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιλέχθηκαν $countString σελίδες.',
      one: 'Επιλέχθηκε 1 σελίδα.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Διαίρεση στην επιλογή';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Το εύρος σελίδων $startString–$endString αποθηκεύτηκε ως ξεχωριστό αρχείο.';
  }

  @override
  String get pdfPagesSplitShared => 'Το εύρος κοινοποιήθηκε.';

  @override
  String get pdfPagesTapToSelect => 'Πατήστε τις σελίδες για επιλογή.';

  @override
  String get pdfPagesTitle => 'Διαχείριση σελίδων';

  @override
  String get pdfPick => 'Επιλογή PDF';

  @override
  String pdfPickOther(String name) {
    return 'Επιλογή άλλου PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Τοποθέτηση εικόνας';

  @override
  String get pdfPlaceTextTitle => 'Τοποθέτηση κειμένου';

  @override
  String get pdfPlacementApply => 'Τοποθέτηση και εξαγωγή ως νέο PDF';

  @override
  String get pdfPlacementFailed => 'Η τοποθέτηση απέτυχε';

  @override
  String get pdfPlacementHint =>
      'Σύρετε το στοιχείο με το δάχτυλο, αλλάξτε κλίμακα στη λαβή γωνίας κάτω δεξιά. Το πρωτότυπο παραμένει αμετάβλητο — το αποτέλεσμα είναι νέο αρχείο.';

  @override
  String get pdfPlacementUnknownElement => 'Άγνωστο στοιχείο.';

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

    return 'Θέση: $xString × $yString pt · Πλάτος: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Κάλυψη ορθογωνίου με χρώμα, μετά τοποθέτηση κειμένου/εικόνας';

  @override
  String get pdfProCreatePdf => 'Δημιουργία PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Σύνθεση κενών σελίδων (κείμενο, εικόνα, σχήματα) και αποθήκευση στο θησαυροφυλάκιο';

  @override
  String get pdfProCurrentDate => 'Τρέχουσα ημερομηνία';

  @override
  String get pdfProEnterStampText => 'Εισαγάγετε πρώτα ένα κείμενο σφραγίδας.';

  @override
  String get pdfProFavorites => 'Αγαπημένα';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Τα αγαπημένα σφραγίδων δεν ήταν δυνατό να φορτωθούν';

  @override
  String get pdfProInfoBody =>
      'Το PDF Pro λειτουργεί δομικά: το υπάρχον κείμενο διατηρείται και μπορεί να αντιγραφεί. Ειλικρινές όριο: υπάρχον κείμενο μπορεί να αντικατασταθεί μόνο οπτικά (κάλυψη και επαναγραφή) — το αρχικό κείμενο παραμένει τότε στο αρχείο· οριστική αφαίρεση γίνεται μόνο μέσω της απόκρυψης ράστερ. Το πρωτότυπο παραμένει πάντα αμετάβλητο.';

  @override
  String get pdfProInfoTitle => 'Πραγματική επεξεργασία με επίπεδο κειμένου';

  @override
  String get pdfProManagePagesSubtitle =>
      'Διαγραφή, αναδιάταξη, περιστροφή, διαίρεση — με προεπισκόπηση';

  @override
  String get pdfProManageSignatures => 'Διαχείριση αποθηκευμένων υπογραφών';

  @override
  String get pdfProManageSignaturesSubtitle => 'Δημιουργία, προβολή, διαγραφή';

  @override
  String get pdfProObjectsSubtitle =>
      'Καταγραφή και διαγραφή σχολιασμών και πεδίων φόρμας';

  @override
  String get pdfProPageEditor => 'Επεξεργασία σελίδας (επεξεργαστής)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Πατήστε μια γραμμή και αντικαταστήστε την — ή τοποθετήστε κείμενο, εικόνες και υπογραφές στη σελίδα';

  @override
  String get pdfProPageNumbers => 'Αριθμοί σελίδων («Σελίδα X από Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString σελίδες',
      one: '1 σελίδα',
    );
    return 'Επιλογή άλλου PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Φωτογραφία ή εικόνα από αρχείο';

  @override
  String get pdfProPlaceSignature => 'Τοποθέτηση αποθηκευμένης υπογραφής';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Εισαγωγή επαναχρησιμοποιήσιμης υπογραφής';

  @override
  String get pdfProPlaceStamp => 'Τοποθέτηση σφραγίδας';

  @override
  String get pdfProPlaceStampSubtitle => 'Κείμενο σε πλαίσιο, κόκκινο ή γκρι';

  @override
  String get pdfProPlaceTextSubtitle => 'Ελεύθερο κείμενο με μέγεθος και χρώμα';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Αναζήτηση κειμένου, κάλυψη και επαναγραφή — το αρχικό κείμενο παραμένει στο αρχείο';

  @override
  String get pdfProSaveFavorite => 'Αποθήκευση ως αγαπημένο';

  @override
  String get pdfProStampAction => 'Σφράγισμα';

  @override
  String get pdfProStampAllTitle => 'Σφράγισμα σε όλες τις σελίδες';

  @override
  String get pdfProStampPages => 'Σφράγισμα αριθμών σελίδων / ημερομηνίας';

  @override
  String get pdfProStampPagesSubtitle => 'Σε όλες τις σελίδες, κάτω στο κέντρο';

  @override
  String get pdfRectangle => 'Ορθογώνιο';

  @override
  String get pdfReplaceAnyway => 'Αντικατάσταση παρόλα αυτά';

  @override
  String get pdfReplaceApplyExport => 'Αντικατάσταση και εξαγωγή ως νέο PDF';

  @override
  String get pdfReplaceBgSampled => 'Το χρώμα φόντου αναλήφθηκε από τη σελίδα.';

  @override
  String get pdfReplaceCaseSensitive => 'Διάκριση πεζών/κεφαλαίων';

  @override
  String get pdfReplaceEnterQuery => 'Εισαγάγετε ένα κείμενο αναζήτησης.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Εισαγάγετε ένα κείμενο αντικατάστασης.';

  @override
  String get pdfReplaceFailed => 'Η αντικατάσταση απέτυχε';

  @override
  String get pdfReplaceFontNote =>
      'Η γραμματοσειρά αναδημιουργείται όσο το δυνατόν παρόμοια. Η αρχική γραμματοσειρά περιέχεται στο αρχείο μόνο μερικώς και δεν μπορεί να επαναχρησιμοποιηθεί ακριβώς. Μακρύτερο κείμενο αντικατάστασης δεν αναδιπλώνεται αυτόματα όπως στο Word — μετά την αντικατάσταση ελέγξτε αν όλα χωρούν στη σελίδα.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Το μέγεθος γραμματοσειράς πρέπει να είναι μεγαλύτερο από 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Βρέθηκαν $countString αποτελέσματα. Πατήστε ένα επισημασμένο αποτέλεσμα για να το αντικαταστήσετε.',
      one:
          'Βρέθηκε 1 αποτέλεσμα. Πατήστε ένα επισημασμένο αποτέλεσμα για να το αντικαταστήσετε.',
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
      other: '$countString αποτελέσματα σε αυτή τη σελίδα',
      one: '1 αποτέλεσμα σε αυτή τη σελίδα',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Το νέο κείμενο γράφεται πάνω στο καλυμμένο σημείο. Το αρχικό κείμενο παραμένει στο αρχείο και μπορεί ακόμη να βρεθεί και να αντιγραφεί. Για να αφαιρέσετε κείμενο οριστικά, χρησιμοποιήστε την «Απόκρυψη».';

  @override
  String get pdfReplaceInfoTitle => 'Οπτική αντικατάσταση';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Κανένα αποτέλεσμα για «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Κανένα αποτέλεσμα για «$query». Σημείωση: η/οι σελίδα/-ες $pages δεν έχουν επίπεδο κειμένου (σάρωση) — εκεί δεν μπορεί να γίνει αναζήτηση.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Η/οι σελίδα/-ες $pages δεν έχουν επίπεδο κειμένου (σάρωση) και δεν αναζητήθηκαν.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nΗ αντικατάσταση μπορεί γι\' αυτό να είναι αντιληπτή στο έγγραφο. Αντικατάσταση παρόλα αυτά;';
  }

  @override
  String get pdfReplaceNoticeableTitle =>
      'Η αντικατάσταση μπορεί να γίνει αντιληπτή';

  @override
  String get pdfReplaceReplacementLabel => 'Κείμενο αντικατάστασης';

  @override
  String get pdfReplaceSearchLabel => 'Κείμενο αναζήτησης';

  @override
  String get pdfReplaceSelectHitFirst => 'Επιλέξτε πρώτα ένα αποτέλεσμα.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Επιλεγμένο: «$text» (σελίδα $pageString';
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
  String get pdfReplaceTitle => 'Αντικατάσταση κειμένου (οπτικά)';

  @override
  String get pdfSaveSafTooltip => 'Αποθήκευση PDF (SAF)';

  @override
  String get pdfSaved => 'Το PDF αποθηκεύτηκε.';

  @override
  String get pdfSearchButton => 'Αναζήτηση';

  @override
  String get pdfSearchFailed => 'Η αναζήτηση απέτυχε';

  @override
  String pdfSelectedElement(String label) {
    return 'Επιλεγμένο: $label';
  }

  @override
  String get pdfShareTooltip => 'Κοινοποίηση PDF';

  @override
  String get pdfShared => 'Το PDF κοινοποιήθηκε.';

  @override
  String get pdfSignature => 'Υπογραφή';

  @override
  String get pdfSizePtLabel => 'Μέγεθος (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Μέγεθος: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Πατήστε τη σελίδα …';

  @override
  String get pdfText => 'Κείμενο';

  @override
  String get pdfTextColorLabel => 'Χρώμα κειμένου:';

  @override
  String get pdfToolsCompress => 'Συμπίεση PDF';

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

    return 'Το αποτέλεσμα ($resultBytesString bytes) δεν είναι μικρότερο από το πρωτότυπο ($originalBytesString bytes). Δεν εξήχθη τίποτα — το πρωτότυπο παραμένει το καλύτερο αρχείο.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Επανακωδικοποίηση σελίδων ως εικόνες — ειλικρινά, με σύγκριση μεγέθους';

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

    return 'Συμπιέστηκε: $originalBytesString → $resultBytesString bytes.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Ενσωμάτωση υπογραφής';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Τοποθέτηση αποθηκευμένης ή νέας υπογραφής ελεύθερα στη σελίδα (όχι εγκεκριμένη υπογραφή)';

  @override
  String get pdfToolsHowBody =>
      'Οι σελίδες επεξεργάζονται στη συσκευή ως εικόνες. Το αποτέλεσμα είναι ένα νέο PDF χωρίς επίπεδο κειμένου (οι σελίδες δεν είναι αναζητήσιμες) και χωρίς τα μεταδεδομένα του πρωτοτύπου. Το πρωτότυπο παραμένει πάντα αμετάβλητο.';

  @override
  String get pdfToolsHowTitle => 'Έτσι λειτουργούν τα εργαλεία';

  @override
  String get pdfToolsMerge => 'Συγχώνευση PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Πολλά PDF σε ένα PDF με την επιλεγμένη σειρά';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Συγχωνεύτηκαν: $countString PDF → δημιουργήθηκε νέο αρχείο.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Τοποθέτηση κειμένου, σφραγίδων και εικόνων, διαχείριση σελίδων — το επίπεδο κειμένου διατηρείται';

  @override
  String get pdfToolsProcessing =>
      'Επεξεργασία — τα μεγάλα PDF χρειάζονται μια στιγμή.';

  @override
  String get pdfToolsRedact => 'Πραγματική απόκρυψη (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Οι περιοχές αφαιρούνται ως εικονοστοιχεία — όχι μόνο βάψιμο από πάνω';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Σχεδιάστε υπογραφές μία φορά και χρησιμοποιήστε τις όσες φορές θέλετε';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Επιλέξτε τουλάχιστον 2 PDF.';

  @override
  String get pdfToolsTitle => 'Εργαλεία PDF';

  @override
  String get pdfUnlock => 'Ξεκλείδωμα';

  @override
  String get redactApply => 'Εφαρμογή';

  @override
  String get redactApplyExport => 'Απόκρυψη και εξαγωγή ως νέο PDF';

  @override
  String get redactConfirmLabel => 'Απόκρυψη';

  @override
  String get redactConfirmMessage =>
      'Οι επισημασμένες περιοχές θα μαυριστούν μόνιμα ως εικονοστοιχεία σε ένα αντίγραφο ράστερ της σελίδας. Το αποτέλεσμα είναι ένα νέο PDF χωρίς επίπεδο κειμένου· το πρωτότυπο παραμένει αμετάβλητο. Ελέγξτε το αποτέλεσμα πριν το παραδώσετε.';

  @override
  String get redactConfirmTitle => 'Πραγματικά απόκρυψη;';

  @override
  String get redactDeleteProfileTooltip => 'Διαγραφή προφίλ';

  @override
  String get redactDragHint => 'Σύρετε περιοχές με το δάχτυλο ή το ποντίκι:';

  @override
  String get redactFailed => 'Η απόκρυψη απέτυχε';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString περιοχές',
      one: '1 περιοχή',
    );
    return 'Οι τρέχουσες περιοχές σε αυτή τη σελίδα θα αντικατασταθούν από $_temp0 του προφίλ. Τα προφίλ είναι ανεξάρτητα από σελίδα (σχετικές συντεταγμένες): σε σελίδες με άλλη μορφή οι περιοχές βρίσκονται σχετικά στο ίδιο σημείο, αλλά μπορεί να καλύπτουν άλλο περιεχόμενο — ελέγξτε τις επισημάνσεις πριν την απόκρυψη.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Εφαρμογή προφίλ «$name»;';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Το προφίλ «$name» είναι κατεστραμμένο';
  }

  @override
  String get redactProfileDeleteFailed =>
      'Το προφίλ δεν ήταν δυνατό να διαγραφεί';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Πραγματικά διαγραφή προφίλ «$name»;';
  }

  @override
  String get redactProfileDeleteTitle => 'Διαγραφή προφίλ;';

  @override
  String redactProfileEmpty(String name) {
    return 'Το προφίλ «$name» δεν έχει περιοχές.';
  }

  @override
  String get redactProfileNameLabel =>
      'Όνομα προφίλ (π.χ. αντίγραφο ταυτότητας)';

  @override
  String get redactProfileSaveFailed =>
      'Το προφίλ δεν ήταν δυνατό να αποθηκευτεί';

  @override
  String get redactProfileSaveTitle => 'Αποθήκευση προφίλ';

  @override
  String redactProfileSaved(String name) {
    return 'Το προφίλ «$name» αποθηκεύτηκε.';
  }

  @override
  String get redactProfilesLoadFailed =>
      'Τα προφίλ δεν ήταν δυνατό να φορτωθούν';

  @override
  String get redactProfilesNote =>
      'Τα προφίλ είναι ανεξάρτητα από σελίδα (σχετικές συντεταγμένες). Η εφαρμογή αντικαθιστά τις περιοχές της τρέχουσας επιλεγμένης σελίδας — πάντα μόνο μετά από επιβεβαίωση.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString περιοχές',
      one: '1 περιοχή',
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

    return 'Περιοχή $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Ονομασία περιοχής $indexString';
  }

  @override
  String get redactRemoveRegion => 'Αφαίρεση περιοχής';

  @override
  String get redactSaveRegionsAsProfile => 'Αποθήκευση περιοχών ως προφίλ';

  @override
  String get redactSavedProfiles => 'Αποθηκευμένα προφίλ';

  @override
  String get redactTitle => 'Πραγματική απόκρυψη';

  @override
  String get redactVerifyButton => 'Έλεγχος απόκρυψης (έλεγχος επαλήθευσης)';

  @override
  String get redactVerifyCoveredTitle => 'Όροι που καλύφθηκαν στο πρωτότυπο:';

  @override
  String get redactVerifyFailed => 'Ο έλεγχος επαλήθευσης απέτυχε';

  @override
  String get redactVerifyImportant =>
      'Σημαντικό: ο έλεγχος εξετάζει το επίπεδο κειμένου. Δεν μπορεί να δει τι θα παρέμενε αναγνώσιμο στην ίδια την εικόνα — συγκρίνετε τη λίστα όρων παραπάνω με την εικόνα αποτελέσματος πριν το παραδώσετε.';

  @override
  String get redactVerifyNoText =>
      'Κάτω από τις αποκρυμμένες περιοχές δεν υπήρχε αναγνώσιμο κείμενο (π.χ. σάρωση χωρίς επίπεδο κειμένου) — ο έλεγχος κειμένου δεν μπόρεσε να ελέγξει όρους. Ελέγξτε οι ίδιοι την εικόνα αποτελέσματος.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Καλύφθηκε μόνο μερικώς — ελέγξτε στην εικόνα αποτελέσματος: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Όλοι οι καλυμμένοι όροι δεν μπορούν πλέον να βρεθούν στο αποτέλεσμα.';

  @override
  String get redactVerifyRasterNote =>
      'Το αποτέλεσμα είναι εικόνα ράστερ χωρίς επίπεδο κειμένου — οι όροι εκεί δεν είναι αναζητήσιμοι ούτε αντιγράψιμοι.';

  @override
  String get redactVerifyTitle => 'Έλεγχος επαλήθευσης της απόκρυψης';

  @override
  String redactVerifyWarning(String terms) {
    return 'Προειδοποίηση: αυτοί οι όροι βρέθηκαν ακόμη στο αποτέλεσμα: $terms';
  }

  @override
  String get redactWhyBody =>
      'Το απλό βάψιμο από πάνω αφήνει το κείμενο στο PDF — παραμένει αντιγράψιμο. Εδώ η σελίδα αποδίδεται ως εικόνα και οι περιοχές αντικαθίστανται ως εικονοστοιχεία. Τιμή: το αποτέλεσμα είναι ένα PDF εικόνας χωρίς επίπεδο κειμένου και δεν είναι αναζητήσιμο. Το πρωτότυπο παραμένει πάντα αμετάβλητο.';

  @override
  String get redactWhyTitle => 'Γιατί απόκρυψη ράστερ;';

  @override
  String get reminderAddButton => 'Προσθήκη υπενθύμισης';

  @override
  String get reminderAnchorContractEnd => 'Λήξη σύμβασης';

  @override
  String get reminderAnchorFieldLabel => 'Σημείο αναφοράς';

  @override
  String get reminderAnchorNoticeDay => 'Ημέρα καταγγελίας';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset πριν από $anchor → λείπει η ημερομηνία αναφοράς';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset πριν → υπενθύμιση στις $date';
  }

  @override
  String get reminderValueFieldLabel => 'Τιμή';

  @override
  String get reminderWholeNumberError =>
      'Εισαγάγετε έναν ακέραιο αριθμό τουλάχιστον 1.';

  @override
  String get roomsAdd => 'Δωμάτιο';

  @override
  String get roomsAddDefect => 'Προσθήκη ελαττώματος';

  @override
  String get roomsAddTitle => 'Προσθήκη δωματίου';

  @override
  String get roomsConditionDefect => 'Ελαττώματα';

  @override
  String get roomsConditionHeader => 'Κατάσταση';

  @override
  String roomsConditionLine(String condition) {
    return 'Κατάσταση: $condition';
  }

  @override
  String get roomsConditionOk => 'εντάξει';

  @override
  String get roomsConditionOpen => 'ανοιχτή';

  @override
  String get roomsConditionUninspected => 'δεν ελέγχθηκε';

  @override
  String get roomsDefectCostHelper =>
      'Για τον διακανονισμό της εγγύησης κατά την έξοδο· κενό = δεν ποσοτικοποιήθηκε.';

  @override
  String get roomsDefectCostInvalid => 'Μη έγκυρο ποσό (π.χ. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Κόστος επισκευής (προαιρετικό)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Το ελάττωμα «$title» θα διαγραφεί με όλες τις φωτογραφίες.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Διαγραφή ελαττώματος;';

  @override
  String get roomsDefectDeleteTooltip => 'Διαγραφή ελαττώματος';

  @override
  String get roomsDefectDescLabel => 'Περιγραφή';

  @override
  String get roomsDefectEditTitle => 'Επεξεργασία ελαττώματος';

  @override
  String get roomsDefectTitleLabel => 'Περιγραφή *';

  @override
  String get roomsDefectsHeader => 'Ελαττώματα';

  @override
  String get roomsDeleteRoom => 'Διαγραφή δωματίου';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Το δωμάτιο «$name» θα διαγραφεί με όλα τα ελαττώματα και τις φωτογραφίες.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Διαγραφή δωματίου;';

  @override
  String get roomsEmpty => 'Δεν υπάρχουν δωμάτια.';

  @override
  String get roomsNameLabel => 'Όνομα δωματίου';

  @override
  String get roomsNoDefects => 'Κανένα ελάττωμα σε αυτό το δωμάτιο.';

  @override
  String get roomsNotFound => 'Το δωμάτιο δεν βρέθηκε.';

  @override
  String get roomsPhotoImportFailed =>
      'Η φωτογραφία δεν ήταν δυνατό να εισαχθεί';

  @override
  String get roomsPhotosLoadFailed =>
      'Οι φωτογραφίες δεν ήταν δυνατό να φορτωθούν';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Κόστος επισκευής: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Κόστος επισκευής: δεν ποσοτικοποιήθηκε';

  @override
  String get roomsRoom => 'Δωμάτιο';

  @override
  String get roomsTitle => 'Δωμάτια & ελαττώματα';

  @override
  String get save => 'Αποθήκευση';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Αυτή η κούτα δεν βρέθηκε (κούτα $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Ξένος κωδικός QR (δεν θα εκτελεστεί):\n$code';
  }

  @override
  String get scanHint =>
      'Κρατήστε την ετικέτα μιας κούτας μέσα στο πλαίσιο — η κούτα ανοίγει απευθείας. Λειτουργεί πλήρως εκτός σύνδεσης.';

  @override
  String get scanTitle => 'Σάρωση κωδικού QR';

  @override
  String get scanTorchTooltip => 'Φακός';

  @override
  String get search => 'Αναζήτηση';

  @override
  String get searchBoxGone => 'Η κούτα δεν υπάρχει πλέον.';

  @override
  String get searchBoxItems => 'Περιεχόμενα κούτας';

  @override
  String get searchBoxes => 'Κούτες';

  @override
  String get searchChecklist => 'Λίστα ελέγχου';

  @override
  String get searchDocuments => 'Έγγραφα';

  @override
  String get searchEmptyPrompt =>
      'Εισαγάγετε έναν όρο αναζήτησης για αναζήτηση σε όλες τις ενότητες.';

  @override
  String get searchEntryGone => 'Η καταχώριση δεν υπάρχει πλέον.';

  @override
  String get searchFieldLabel => 'Αναζήτηση';

  @override
  String get searchHandovers => 'Παραδόσεις';

  @override
  String get searchHintExample =>
      'π.χ. πολυμηχάνημα κουζίνας, μισθωτήριο, αλλαγή διεύθυνσης …';

  @override
  String get searchLedger => 'Καταχωρίσεις';

  @override
  String get searchLocalNote =>
      'Η αναζήτηση εκτελείται εξ ολοκλήρου σε αυτή τη συσκευή (ευρετήριο FTS5). Δεν αποστέλλονται δεδομένα.';

  @override
  String get searchNoDetailPage =>
      'Δεν υπάρχει σελίδα λεπτομερειών για αυτό το αποτέλεσμα.';

  @override
  String searchNoResults(String query) {
    return 'Κανένα αποτέλεσμα για «$query».';
  }

  @override
  String get searchOther => 'Λοιπά';

  @override
  String get searchSubscriptions => 'Συνδρομές & συμβάσεις';

  @override
  String get searchTaskGone => 'Η εργασία δεν υπάρχει πλέον.';

  @override
  String get searchTemplateDrafts => 'Πρόχειρα προτύπων';

  @override
  String get seedItemBroadcastFee =>
      'Αλλαγή διεύθυνσης για το τέλος ραδιοτηλεόρασης';

  @override
  String get seedItemCarInsurance =>
      'Αλλαγή στοιχείων οχήματος (αν υπάρχει), αλλαγή διεύθυνσης στις ασφάλειες';

  @override
  String get seedItemDefrostFridge =>
      'Απόψυξη ψυγείου, κατανάλωση κατεψυγμένων';

  @override
  String get seedItemDepositReturn =>
      'Παρακολούθηση επιστροφής εγγύησης παλιάς κατοικίας';

  @override
  String get seedItemDepositReturnDesc =>
      'Τεκμηρίωση στο βιβλίο εγγύησης της παράδοσης.';

  @override
  String get seedItemHandoverProtocol =>
      'Πρωτόκολλο παράδοσης-παραλαβής παλιάς και νέας κατοικίας με φωτογραφίες + υπογραφή';

  @override
  String get seedItemInternet => 'Μεταφορά ή νέα σύνδεση ίντερνετ/τηλεφώνου';

  @override
  String get seedItemKeyHandoverDates =>
      'Συμφωνία ραντεβού παράδοσης κλειδιών παλιάς/νέας κατοικίας';

  @override
  String get seedItemLeaseSigned =>
      'Μισθωτήριο νέας κατοικίας υπογεγραμμένο, εγγύηση διευθετημένη';

  @override
  String get seedItemMailForwarding =>
      'Ενεργοποίηση αίτησης προώθησης αλληλογραφίας στα ταχυδρομεία';

  @override
  String get seedItemMeterPhotos =>
      'Φωτογράφιση ενδείξεων μετρητών παλιάς κατοικίας';

  @override
  String get seedItemMeterPhotosDesc =>
      'Καλύτερα να καταχωριστεί απευθείας στην ενότητα Παράδοση.';

  @override
  String get seedItemMovers =>
      'Κράτηση μεταφορικής/μεταφοράς ή οργάνωση βοηθών';

  @override
  String get seedItemMovingDay =>
      'Ημέρα μετακόμισης: μέτρηση κουτών, σάρωση QR κατά τη φόρτωση/εκφόρτωση';

  @override
  String get seedItemNamePlates =>
      'Πινακίδες ονόματος στο κουδούνι/γραμματοκιβώτιο, έλεγχος κατοικίας για ελαττώματα';

  @override
  String get seedItemNotifyAddress =>
      'Ενημέρωση εργοδότη, ασφαλιστικού φορέα υγείας, τράπεζας για τη νέα διεύθυνση';

  @override
  String get seedItemPackingSupplies =>
      'Προμήθεια κουτών, υλικών συσκευασίας, ετικετών· ξεκαθάρισμα';

  @override
  String get seedItemRegistration => 'Δήλωση διεύθυνσης στο γραφείο πολιτών';

  @override
  String get seedItemRegistrationDesc =>
      'Συνήθης προθεσμία: 14 ημέρες μετά τη μετακόμιση εισόδου — ελέγξτε τοπικά.';

  @override
  String get seedItemStandingOrders =>
      'Έλεγχος πάγιων εντολών και συνδρομών για νέα διεύθυνση/κόστος';

  @override
  String get seedItemTerminateOld =>
      'Καταγγελία παλιάς κατοικίας εντός προθεσμίας';

  @override
  String get seedItemTerminateOldDesc =>
      'Ελέγξτε την προθεσμία στο δικό σας μισθωτήριο.';

  @override
  String get seedItemUnpackInventory =>
      'Ξεπακετάρατε όλες τις κούτες; Εξαγωγή απογραφής για την ασφάλεια περιεχομένου κατοικίας';

  @override
  String get seedItemUtilities =>
      'Ρεύμα/αέριο: διακοπή παλιάς, σύνδεση νέας παροχής';

  @override
  String get seedItemUtilitiesDesc =>
      'Σημειώστε τις ενδείξεις μετρητών την ημέρα της παράδοσης (ενότητα Παράδοση).';

  @override
  String get seedKeyTypeBasement => 'Υπόγειο';

  @override
  String get seedKeyTypeFlat => 'Κατοικία';

  @override
  String get seedKeyTypeFrontDoor => 'Κύρια είσοδος';

  @override
  String get seedKeyTypeGarage => 'Γκαράζ';

  @override
  String get seedKeyTypeMailbox => 'Γραμματοκιβώτιο';

  @override
  String get seedKeyTypeOther => 'Λοιπά';

  @override
  String get seedRoomBalcony => 'Μπαλκόνι/Βεράντα';

  @override
  String get seedRoomBasement => 'Υπόγειο';

  @override
  String get seedRoomBathroom => 'Μπάνιο';

  @override
  String get seedRoomBedroom => 'Υπνοδωμάτιο';

  @override
  String get seedRoomGarage => 'Γκαράζ/Θέση στάθμευσης';

  @override
  String get seedRoomHallway => 'Διάδρομος';

  @override
  String get seedRoomKidsRoom => 'Παιδικό δωμάτιο';

  @override
  String get seedRoomKitchen => 'Κουζίνα';

  @override
  String get seedRoomLivingRoom => 'Σαλόνι';

  @override
  String get seedRoomOffice => 'Γραφείο';

  @override
  String get seedRoomStorage => 'Αποθήκη';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get settingsBackupReminderSubtitle =>
      'Σημείωση αν δεν δημιουργήθηκε ποτέ αντίγραφο ή κανένα εδώ και πάνω από 30 ημέρες.';

  @override
  String get settingsBackupReminderTitle =>
      'Υπενθύμιση αντιγράφου στην αρχική οθόνη';

  @override
  String get settingsBrowserOpenFailed =>
      'Το πρόγραμμα περιήγησης δεν ήταν δυνατό να ανοίξει — επισκεφθείτε χειροκίνητα τη διεύθυνση παραπάνω.';

  @override
  String get settingsCheckUpdates => 'Έλεγχος για ενημερώσεις';

  @override
  String get settingsCopyDiagnostics => 'Αντιγραφή διαγνωστικών πληροφοριών';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Αντιγράφει την έκδοση της εφαρμογής και πληροφορίες συσκευής στο πρόχειρο. Τίποτα δεν αποστέλλεται αυτόματα.';

  @override
  String get settingsDiagnosticsCopied =>
      'Οι διαγνωστικές πληροφορίες αντιγράφηκαν.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nΈκδοση σχήματος: $schemaString\nΠλατφόρμα: Android (εκτός σύνδεσης)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Αποκλείει πλήρως τον έλεγχο ενημερώσεων: δεν πραγματοποιείται καμία πρόσβαση στο ίντερνετ — ούτε για τον «Έλεγχο για ενημερώσεις».';

  @override
  String get settingsForceOfflineTitle =>
      'Αναγκαστική λειτουργία εκτός σύνδεσης';

  @override
  String get settingsInstalledVersion => 'Εγκατεστημένη έκδοση';

  @override
  String get settingsLanguage => 'Γλώσσα';

  @override
  String get settingsLanguageHint =>
      'Γλώσσα της διεπαφής της εφαρμογής. Η «Γλώσσα συστήματος» χρησιμοποιεί τη γλώσσα της συσκευής σας αν υποστηρίζεται, διαφορετικά τα αγγλικά.';

  @override
  String get settingsLanguageSystem => 'Γλώσσα συστήματος';

  @override
  String get settingsOpenReleasePage => 'Άνοιγμα σελίδας έκδοσης';

  @override
  String get settingsReminderLeadEmpty =>
      'Εισαγάγετε τουλάχιστον έναν έγκυρο χρόνο προειδοποίησης.';

  @override
  String get settingsReminderLeadHelper =>
      'Π.χ. «14,3» = 14 και 3 ημέρες πριν από την προθεσμία. Χρησιμοποιούνται ανακριβείς συναγερμοί (όχι ακριβές ξυπνητήρι), οι υπενθυμίσεις έρχονται γύρω στις 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Εισαγάγετε μόνο ακέραιους αριθμούς, χωρισμένους με κόμματα — δεν αποθηκεύτηκε.';

  @override
  String get settingsReminderLeadLabel =>
      'Χρόνος προειδοποίησης υπενθύμισης (ημέρες, χωρισμένες με κόμματα)';

  @override
  String get settingsReminderLeadSaved =>
      'Ο χρόνος προειδοποίησης αποθηκεύτηκε.';

  @override
  String get settingsSectionAppearance => 'Εμφάνιση';

  @override
  String get settingsSectionDiagnostics => 'Διαγνωστικά';

  @override
  String get settingsSectionPhotos => 'Φωτογραφίες';

  @override
  String get settingsSectionReminders => 'Υπενθυμίσεις';

  @override
  String get settingsSectionUpdates => 'Ενημερώσεις';

  @override
  String get settingsStripExifSubtitle =>
      'Αφαιρεί μεταξύ άλλων τις θέσεις GPS από τις εισαγόμενες φωτογραφίες. Μπορεί να αλλάξει ανά φωτογραφία στον διάλογο εισαγωγής.';

  @override
  String get settingsStripExifTitle =>
      'Αφαίρεση δεδομένων EXIF κατά την εισαγωγή (προεπιλογή)';

  @override
  String get settingsThemeDark => 'Σκούρο';

  @override
  String get settingsThemeLight => 'Ανοιχτό';

  @override
  String get settingsThemeSystem => 'Προεπιλογή συστήματος';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Η έκδοση $version είναι διαθέσιμη';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Η έκδοση $version είναι διαθέσιμη.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Ο έλεγχος ενημερώσεων αποκλείεται από την αναγκαστική λειτουργία εκτός σύνδεσης.';

  @override
  String get settingsUpdateCheckFailed =>
      'Ο έλεγχος δεν είναι δυνατός αυτή τη στιγμή (κανένα δίκτυο ή ο διακομιστής δεν είναι προσβάσιμος) — η εφαρμογή συνεχίζει να λειτουργεί κανονικά εκτός σύνδεσης.';

  @override
  String get settingsUpdateInfoText =>
      'Η εφαρμογή λειτουργεί πλήρως εκτός σύνδεσης. Μόνο ο έλεγχος ενημερώσεων χρησιμοποιεί το ίντερνετ: κατεβάζει ένα μικρό αρχείο έκδοσης και συγκρίνει την έκδοση — δεν αποστέλλονται δεδομένα από τη συσκευή σας. Τις ενημερώσεις τις κατεβάζετε εσείς μέσω της σελίδας έκδοσης· η εφαρμογή δεν εγκαθιστά τίποτα από μόνη της.';

  @override
  String get settingsUpdateUpToDate => 'Είστε ενημερωμένοι.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Υπογραφή παρόλα αυτά';

  @override
  String get signBackToCheck => 'Πίσω στον έλεγχο';

  @override
  String get signBothRequired =>
      'Απαιτούνται και οι δύο υπογραφές (υπογράψτε σωστά, όχι μόνο πάτημα).';

  @override
  String get signChooseTitle => 'Επιλογή υπογραφής';

  @override
  String get signClearSignature => 'Καθαρισμός υπογραφής';

  @override
  String get signConfirmMessage =>
      'Μετά την υπογραφή το πρωτόκολλο κλειδώνεται και δεν μπορεί πλέον να αλλάξει. Η αλυσίδα hash παγώνει. Διορθώσεις μετά είναι δυνατές μόνο ως νέα έκδοση.';

  @override
  String get signConfirmTitle => 'Υπογραφή παράδοσης;';

  @override
  String signCreatedOn(String date) {
    return 'Δημιουργήθηκε στις $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Η υπογραφή «$name» θα διαγραφεί μαζί με τα αρχεία της. Τα PDF που έχουν ήδη δημιουργηθεί παραμένουν αμετάβλητα.';
  }

  @override
  String get signDeleteTitle => 'Διαγραφή υπογραφής;';

  @override
  String get signDeleteTooltip => 'Διαγραφή υπογραφής';

  @override
  String get signDeleted => 'Η υπογραφή διαγράφηκε.';

  @override
  String get signDisclaimerShort =>
      'Οι υπογραφές είναι απλές ηλεκτρονικές υπογραφές και όχι εγκεκριμένη ηλεκτρονική υπογραφή κατά eIDAS. Η αλυσίδα hash καθιστά ανιχνεύσιμες τις μεταγενέστερες αλλαγές.';

  @override
  String get signDisclaimerTime =>
      'Σημείωση: οι χρόνοι προέρχονται από το ρολόι της συσκευής και δεν είναι ασφαλείς από παραποίηση. Οι υπογραφές δεν είναι εγκεκριμένη ηλεκτρονική υπογραφή κατά eIDAS.';

  @override
  String get signDrawNew => 'Νέα σχεδίαση';

  @override
  String get signDrawNewEllipsis => 'Νέα σχεδίαση …';

  @override
  String get signDrawTitle => 'Σχεδίαση υπογραφής';

  @override
  String get signEmptyOrTooShort => 'Η υπογραφή είναι κενή ή πολύ σύντομη.';

  @override
  String get signEmptyText =>
      'Δεν έχει αποθηκευτεί ακόμη υπογραφή.\nΣχεδιάστε μια υπογραφή και χρησιμοποιήστε την όσες φορές θέλετε για ενσωμάτωση σε PDF.';

  @override
  String get signFileMissing => 'Το αρχείο λείπει!';

  @override
  String get signImageNote =>
      'Η υπογραφή εισάγεται ως εικόνα. Αυτή δεν είναι ψηφιακή (κρυπτογραφική) υπογραφή.';

  @override
  String get signIncompleteText =>
      'Αυτά τα σημεία λείπουν ακόμη. Μπορείτε τώρα να επιστρέψετε στον έλεγχο ή συνειδητά να υπογράψετε παρόλα αυτά.';

  @override
  String get signIncompleteTitle => 'Το πρωτόκολλο είναι ακόμη ελλιπές';

  @override
  String get signInfoBody =>
      'Σχεδιάστε μία φορά, τοποθετήστε σε σελίδες PDF όσες φορές θέλετε. Αποθηκεύεται μόνο το σχέδιο γραμμών (διαφανές) — αυτή δεν είναι εγκεκριμένη ηλεκτρονική υπογραφή κατά eIDAS.';

  @override
  String get signInfoTitle => 'Για τι είναι οι αποθηκευμένες υπογραφές;';

  @override
  String get signIntro =>
      'Και τα δύο μέρη υπογράφουν απευθείας στη συσκευή. Στη συνέχεια υπολογίζεται η αλυσίδα hash και η παράδοση κλειδώνεται.';

  @override
  String signLandlordSignature(String name) {
    return 'Υπογραφή εκμισθωτή ($name)';
  }

  @override
  String get signNameHint => 'π.χ. Το όνομά μου';

  @override
  String get signNameLabel => 'Όνομα της υπογραφής';

  @override
  String get signNameRequired => 'Εισαγάγετε ένα όνομα για την υπογραφή.';

  @override
  String get signNavSubtitleSigned => 'Έλεγχος υπογραφών και αλυσίδας hash';

  @override
  String get signNavSubtitleUnsigned =>
      'Υπογραφή μισθωτή και εκμισθωτή, πάγωμα αλυσίδας hash';

  @override
  String get signNoneYetLong =>
      'Δεν υπάρχει ακόμη αποθηκευμένη υπογραφή — δημιουργήστε πρώτα μία στις «Αποθηκευμένες υπογραφές».';

  @override
  String get signNoneYetShort =>
      'Δεν έχει αποθηκευτεί ακόμη υπογραφή — δημιουργήστε πρώτα μία.';

  @override
  String get signNowButton => 'Υπογραφή τώρα και κλείδωμα';

  @override
  String get signPadLabel => 'Υπογραφή';

  @override
  String get signPlaceTitle => 'Τοποθέτηση υπογραφής';

  @override
  String get signRenderFailed => 'Η υπογραφή δεν ήταν δυνατό να αποδοθεί.';

  @override
  String get signSaved => 'Η υπογραφή αποθηκεύτηκε.';

  @override
  String get signSavedFile => 'Η υπογραφή αποθηκεύτηκε (αρχείο SVG)';

  @override
  String get signSavedTitle => 'Αποθηκευμένες υπογραφές';

  @override
  String get signSignedSubtitle => 'Αυτή η παράδοση είναι κλειδωμένη.';

  @override
  String get signSignedTitle => 'Υπογεγραμμένη';

  @override
  String get signSigningButton => 'Υπογραφή …';

  @override
  String get signSuccess => 'Η παράδοση υπογράφηκε και κλειδώθηκε.';

  @override
  String signTenantSignature(String name) {
    return 'Υπογραφή μισθωτή ($name)';
  }

  @override
  String get signTitle => 'Υπογραφή';

  @override
  String get signUndoStroke => 'Αναίρεση τελευταίας γραμμής';

  @override
  String get signViewTitle => 'Προβολή υπογραφών';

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
      other: '$charsString χαρακτήρες',
      one: '1 χαρακτήρας',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString λέξεις',
      one: '1 λέξη',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString γραμμές',
      one: '1 γραμμή',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 χαρακτήρες';

  @override
  String storageDeleteExportMessage(String name) {
    return 'Το «$name» θα διαγραφεί οριστικά.';
  }

  @override
  String get storageDeleteExportTitle => 'Διαγραφή εξαγωγής;';

  @override
  String get storageDeleteExportTooltip => 'Διαγραφή εξαγωγής';

  @override
  String storageDeleteFileMessage(String path) {
    return 'Το «$path» θα διαγραφεί οριστικά. Αυτό δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get storageDeleteFileTitle => 'Διαγραφή αρχείου;';

  @override
  String get storageDeleteFileTooltip => 'Διαγραφή αρχείου';

  @override
  String get storageEmptyReport => 'Δεν υπάρχει διαθέσιμη αναφορά.';

  @override
  String get storageExportsSection => 'Εξαγωγές';

  @override
  String get storageHealthSubtitle =>
      'Εκτεταμένος έλεγχος: βάση δεδομένων, ευρετήριο αναζήτησης, αρχεία, αλυσίδες hash, δικαιώματα, κατάσταση ενημέρωσης και εκτός σύνδεσης. Μόνο για ανάγνωση· επιδιορθώσεις μόνο με ρητή ενέργεια.';

  @override
  String get storageIntegrityError => 'Ακεραιότητα βάσης δεδομένων: ΣΦΑΛΜΑ';

  @override
  String get storageIntegrityNote =>
      'Ελέγχθηκε με PRAGMA integrity_check. Σε περίπτωση σφαλμάτων επαναφέρετε ένα αντίγραφο από ένα ακέραιο αρχείο.';

  @override
  String get storageIntegrityOk => 'Ακεραιότητα βάσης δεδομένων: εντάξει';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αρχεία πολυμέσων',
      one: '1 αρχείο πολυμέσων',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Δεν υπάρχουν αρχεία εξαγωγής.';

  @override
  String get storageNoOrphans => 'Δεν βρέθηκαν ορφανά.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αρχεία χωρίς αναφορά',
      one: '1 αρχείο χωρίς αναφορά',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Αυτά τα αρχεία δεν χρησιμοποιούνται πλέον από καμία καταχώριση. Η διαγραφή είναι οριστική.';

  @override
  String get storageOrphansSection => 'Αρχεία πολυμέσων χωρίς αναφορά (ορφανά)';

  @override
  String get storageTitle => 'Αποθήκευση & ακεραιότητα';

  @override
  String storageTotalSize(String size) {
    return 'Συνολικό μέγεθος: $size';
  }

  @override
  String get subAddTitle => 'Προσθήκη συνδρομής';

  @override
  String get subAmountLabel => 'Ποσό';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/μήνα)';
  }

  @override
  String get subBillingLabel => 'Χρέωση';

  @override
  String subCancelBySuffix(String date) {
    return '\nΚαταγγελία έως: $date';
  }

  @override
  String get subCycleHalfyearly => 'εξαμηνιαία';

  @override
  String get subCycleMonthly => 'μηνιαία';

  @override
  String get subCycleQuarterly => 'τριμηνιαία';

  @override
  String get subCycleWeekly => 'εβδομαδιαία';

  @override
  String get subCycleYearly => 'ετήσια';

  @override
  String get subDeadlinePassedSuffix => ' — η προθεσμία έληξε!';

  @override
  String subDeleteMessage(String title) {
    return 'Η συνδρομή «$title» θα διαγραφεί.';
  }

  @override
  String get subDeleteTitle => 'Διαγραφή συνδρομής;';

  @override
  String get subEditTitle => 'Επεξεργασία συνδρομής';

  @override
  String get subEmpty =>
      'Δεν έχουν καταγραφεί συνδρομές ή συμβάσεις.\nΚαταχωρίστε τις τρέχουσες συμβάσεις σας, για να παρακολουθείτε τα μηνιαία και ετήσια κόστη και τις προθεσμίες καταγγελίας.';

  @override
  String get subFab => 'Συνδρομή';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Η συνδρομή «$title» θα σημανθεί ως καταγγελμένη και δεν θα μετρά πλέον στη μηνιαία επιβάρυνση.';
  }

  @override
  String get subMarkCancelledTitle => 'Σήμανση ως καταγγελμένη;';

  @override
  String get subMarkCancelledTooltip => 'Σήμανση ως καταγγελμένη';

  @override
  String get subMonthlyTotalTitle => 'Μηνιαία επιβάρυνση όλων των συνδρομών';

  @override
  String get subNextRenewalLabel => 'Επόμενη ανανέωση / λήξη σύμβασης';

  @override
  String get subNotFound => 'Η συνδρομή δεν βρέθηκε.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Καταγγελία το αργότερο στις: $deadline (ανανέωση: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Καταγγελία έως» = ανανέωση μείον προθεσμία.';

  @override
  String subPerYear(String amount) {
    return 'ανά έτος: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Πρόβλεψη: $monthly ανά μήνα · $yearly ανά έτος';
  }

  @override
  String get subProviderLabel => 'Πάροχος';

  @override
  String subRenewalSuffix(String date) {
    return '\nΑνανέωση: $date';
  }

  @override
  String get subTitle => 'Συνδρομές & συμβάσεις';

  @override
  String get termAidCatAll => 'Όλα';

  @override
  String get termAidCatBehoerde => 'Αρχές & αποδεικτικά';

  @override
  String get termAidCatGeld => 'Χρήματα & εγγύηση';

  @override
  String get termAidCatUebergabe => 'Παράδοση';

  @override
  String get termAidCatUmzug => 'Μετακόμιση & εφοδιαστική';

  @override
  String get termAidCatVertrag => 'Σύμβαση & καταγγελία';

  @override
  String get termAidDisclaimer =>
      'Σύντομη καθοδήγηση για την καθημερινότητα — όχι νομική συμβουλή.';

  @override
  String get termAidEntrySubtitle =>
      'Γερμανικοί ειδικοί όροι μεταφρασμένοι και σύντομα εξηγημένοι';

  @override
  String get termAidExplanationLabel => 'Εξήγηση στα γερμανικά';

  @override
  String get termAidGermanLabel => 'Γερμανικός όρος';

  @override
  String get termAidIntro =>
      'Γερμανικοί ειδικοί όροι γύρω από την ενοικίαση και τη μετακόμιση — μεταφρασμένοι και σύντομα εξηγημένοι, ώστε να μπορείτε να ταξινομείτε σωστά επιστολές, συμβάσεις και έγγραφα.';

  @override
  String get termAidNoResults => 'Δεν βρέθηκε κανένας όρος.';

  @override
  String get termAidSearchHint => 'Αναζήτηση όρου …';

  @override
  String get termAidTitle => 'Βοήθεια γερμανικής ορολογίας';

  @override
  String tplAddEntry(String label) {
    return '$label: Προσθήκη καταχώρισης';
  }

  @override
  String get tplAddItem => 'Προσθήκη θέσης';

  @override
  String get tplAlignCenter => 'Στο κέντρο';

  @override
  String get tplAlignLeft => 'Αριστερά';

  @override
  String get tplApply => 'Εφαρμογή';

  @override
  String get tplChangeDesign => 'Αλλαγή σχεδίου';

  @override
  String get tplChoosePhoto => 'Επιλογή φωτογραφίας';

  @override
  String get tplContinueToForm => 'Συνέχεια στη φόρμα';

  @override
  String get tplContinueToText => 'Συνέχεια στο κείμενο';

  @override
  String get tplCreatePdf => 'Δημιουργία PDF';

  @override
  String get tplCustomRateHint => 'π.χ. 8,5';

  @override
  String get tplCustomRateLabel => 'Δικός σας συντελεστής (σε ποσοστό)';

  @override
  String get tplDesignIntro =>
      'Επιλέξτε πρώτα ένα σχέδιο. Μπορείτε να το αλλάξετε αργότερα με τα ίδια δεδομένα.';

  @override
  String get tplDocumentGone => 'Αυτό το έγγραφο δεν υπάρχει πλέον.';

  @override
  String get tplDocumentNotFound => 'Το έγγραφο δεν βρέθηκε';

  @override
  String get tplDocumentTextLabel => 'Κείμενο εγγράφου (ελεύθερα επεξεργάσιμο)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Καταχώριση $numberString';
  }

  @override
  String get tplExport => 'Εξαγωγή';

  @override
  String get tplExportCancelled => 'Η εξαγωγή ακυρώθηκε.';

  @override
  String get tplFillAtLeastOneItem => 'Συμπληρώστε τουλάχιστον μία θέση.';

  @override
  String tplFillField(String label) {
    return 'Συμπληρώστε το «$label».';
  }

  @override
  String get tplFullTextNote =>
      'Αναλαμβάνεται πάντα το πλήρες κείμενο στο PDF.';

  @override
  String get tplItemDescription => 'Περιγραφή';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Θέση $numberString';
  }

  @override
  String get tplItemQuantity => 'Ποσότητα';

  @override
  String get tplItemUnitPrice => 'Τιμή μονάδας';

  @override
  String get tplItems => 'Θέσεις';

  @override
  String get tplPdfSaved => 'Το PDF αποθηκεύτηκε.';

  @override
  String get tplPdfSavedToVault => 'Το PDF αποθηκεύτηκε στο θησαυροφυλάκιο.';

  @override
  String get tplPdfShared => 'Το PDF κοινοποιήθηκε.';

  @override
  String get tplPhotoTaken => 'Η φωτογραφία αναλήφθηκε.';

  @override
  String get tplRemoveEntry => 'Αφαίρεση καταχώρισης';

  @override
  String get tplRemoveItem => 'Αφαίρεση θέσης';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Λείπει υποχρεωτικό πεδίο: $label';
  }

  @override
  String get tplReset => 'Επαναφορά';

  @override
  String get tplSaveToVault => 'Αποθήκευση στο θησαυροφυλάκιο';

  @override
  String get tplSaveToVaultAgain => 'Εκ νέου αποθήκευση στο θησαυροφυλάκιο';

  @override
  String get tplSavedInVaultBanner =>
      'Αυτό το PDF είναι αποθηκευμένο στο θησαυροφυλάκιο.';

  @override
  String get tplShare => 'Κοινοποίηση';

  @override
  String get tplSmallBusinessNote => 'Μικρή επιχείρηση (§ 19 UStG): χωρίς ΦΠΑ.';

  @override
  String get tplStepDesign => 'Σχέδιο';

  @override
  String get tplStepForm => 'Φόρμα';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Βήμα $stepString από $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Κείμενο';

  @override
  String tplTotalsGross(String gross) {
    return 'Σύνολο: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Καθαρό $net · ΦΠΑ $vat';
  }

  @override
  String get tplTypoAccentColor => 'Χρώμα έμφασης/λωρίδας κεφαλίδας';

  @override
  String get tplTypoBodyText => 'Κύριο κείμενο';

  @override
  String get tplTypoBodyWeight => 'Βάρος κειμένου';

  @override
  String get tplTypoCustomColorLabel => 'Δικό σας χρώμα (Hex, π.χ. 37474F)';

  @override
  String get tplTypoDefault => 'Προεπιλογή';

  @override
  String tplTypoDesignNote(String name) {
    return 'Σχέδιο: $name — οι αλλαγές αποθηκεύονται με το πρόχειρο.';
  }

  @override
  String get tplTypoFontFamily => 'Οικογένεια γραμματοσειράς';

  @override
  String get tplTypoFontSizeTotal => 'Συνολικό μέγεθος γραμματοσειράς';

  @override
  String get tplTypoHeaderAlign => 'Στοίχιση κεφαλίδας';

  @override
  String get tplTypoHeadingLetterSpacing => 'Διάστιχο επικεφαλίδων';

  @override
  String get tplTypoHeadingWeight => 'Βάρος επικεφαλίδων';

  @override
  String get tplTypoHeadings => 'Επικεφαλίδες';

  @override
  String get tplTypoLineSpacing => 'Διάστιχο γραμμών';

  @override
  String get tplTypoOverflowWarning =>
      'Σημείωση: το επιλεγμένο μέγεθος είναι πολύ μεγάλο. Μακρά τμήματα μπορεί γι\' αυτό να ρέουν σε περαιτέρω σελίδες ή να ξεχειλίζουν σε σταθερές διατάξεις (πλευρική στήλη/λωρίδα κεφαλίδας) — η προεπισκόπηση δείχνει το αποτέλεσμα αμετάβλητο.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Χρώμα κειμένου';

  @override
  String get tplTypography => 'Τυπογραφία';

  @override
  String get tplWeightBold => 'Έντονο';

  @override
  String get tplWeightLight => 'Ελαφρύ';

  @override
  String get tplWeightMedium => 'Μεσαίο';

  @override
  String get tplWeightRegular => 'Κανονικό';

  @override
  String get tplWeightThin => 'Λεπτό';

  @override
  String get unitDays => 'Ημέρες';

  @override
  String get unitMonths => 'Μήνες';

  @override
  String get unitWeeks => 'Εβδομάδες';

  @override
  String get vaultCategoryContract => 'Σύμβαση';

  @override
  String get vaultCategoryIdCopy => 'Ταυτότητα/αντίγραφο';

  @override
  String get vaultCategoryInsurance => 'Ασφάλιση';

  @override
  String get vaultCategoryInvoice => 'Τιμολόγιο';

  @override
  String get vaultCategoryOther => 'Λοιπά';

  @override
  String get vaultCategoryWarranty => 'Εγγύηση';

  @override
  String get vaultCreateImportFile => 'Εισαγωγή αρχείου';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Τοποθέτηση υπάρχοντος αρχείου (PDF, εικόνα, κείμενο …) στο θησαυροφυλάκιο';

  @override
  String get vaultCreateNewTextDoc => 'Νέο έγγραφο κειμένου';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Γράψιμο στον επεξεργαστή — με μορφοποίηση, πίνακες και εικόνες, επεξεργάσιμο ξανά ανά πάσα στιγμή';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · καταγγελία έως $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · λήγει $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · υπενθύμιση ενεργή';

  @override
  String get vaultDocumentFab => 'Έγγραφο';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Δεδομένα έκτακτης ανάγκης ως εκτυπώσιμο PDF';

  @override
  String get vaultEmptyCategory => 'Κανένα έγγραφο σε αυτή την κατηγορία.';

  @override
  String get vaultEmptyDocuments =>
      'Δεν υπάρχουν ακόμη έγγραφα στο θησαυροφυλάκιο.\nΤα έγγραφα εισάγονται μέσω επιλογής αρχείου και παραμένουν στη συσκευή.';

  @override
  String get vaultFilterAll => 'Όλα';

  @override
  String get vaultNotes => 'Σημειώσεις';

  @override
  String get vaultNotificationsNotAllowed =>
      'Οι ειδοποιήσεις δεν επιτρέπονται — η προθεσμία παραμένει ορατή στην εφαρμογή, αλλά δεν θα έρθει υπενθύμιση.';

  @override
  String get vaultPdfToolsTile => 'Εργαλεία PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Συγχώνευση, συμπίεση, ενσωμάτωση υπογραφής, πραγματική απόκρυψη';

  @override
  String get vaultSaving => 'Αποθήκευση …';

  @override
  String get vaultShare => 'Κοινοποίηση';

  @override
  String get vaultStatus => 'Κατάσταση';

  @override
  String get vaultSubsTileSubtitle =>
      'Μηνιαία/ετήσια κόστη και προθεσμίες καταγγελίας';

  @override
  String get vaultTitle => 'Θησαυροφυλάκιο & προθεσμίες';

  @override
  String get vaultTitleRequired => 'Εισαγάγετε τίτλο';

  @override
  String get vaultUnitLabel => 'Μονάδα';

  @override
  String get csvAddColumn => 'Προσθήκη στήλης';

  @override
  String get csvAddRow => 'Προσθήκη γραμμής';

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

    return 'Κελί $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Διαγραφή στήλης';

  @override
  String get csvDeleteRow => 'Διαγραφή γραμμής';

  @override
  String get csvEditorTitle => 'Επεξεργαστής πινάκων';

  @override
  String get csvExportCsv => 'Εξαγωγή ως CSV';

  @override
  String get csvExportPdf => 'Εξαγωγή ως PDF';

  @override
  String get csvFilterHint => 'Φίλτρο (φιλτράρισμα γραμμών)';

  @override
  String get csvFormulaHint =>
      'Σημείωση: Το περιεχόμενο που ξεκινά με =, +, - ή @ εξουδετερώνεται ως κείμενο κατά την εξαγωγή.';

  @override
  String get csvFormulaWarning =>
      'Ορισμένα κελιά ξεκινούν με =, +, - ή @. Κατά την αποθήκευση και την εξαγωγή, εξουδετερώνονται ως κείμενο, ώστε τα προγράμματα υπολογιστικών φύλλων να μην τα εκτελούν ως τύπους.';

  @override
  String get csvFormulaWarningTitle => 'Η προστασία τύπων είναι ενεργή';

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

    return 'Διαχωριστικό: $delimiter · Κωδικοποίηση: $encoding · $rowsString γραμμές · $colsString στήλες';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Η προεπισκόπηση περιορίζεται στις πρώτες $countString γραμμές.';
  }

  @override
  String get csvSortAsc => 'Αύξουσα ταξινόμηση';

  @override
  String get csvSortDesc => 'Φθίνουσα ταξινόμηση';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Ο πίνακας έχει $cellsString κελιά — ο επεξεργαστής υποστηρίζει το πολύ $maxString κελιά.';
  }

  @override
  String get docEditRaw => 'Επεξεργασία ακατέργαστου κειμένου';

  @override
  String get docFind => 'Αναζήτηση';

  @override
  String get docFindHint => 'Κείμενο αναζήτησης';

  @override
  String get docFindNext => 'Επόμενο';

  @override
  String get docFindPrevious => 'Προηγούμενο';

  @override
  String get docNoMatches => 'Καμία αντιστοιχία';

  @override
  String get docReplace => 'Αντικατάσταση';

  @override
  String get docReplaceAll => 'Αντικατάσταση όλων';

  @override
  String get docReplaceHint => 'Αντικατάσταση';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Πραγματοποιήθηκαν $countString αντικαταστάσεις.';
  }

  @override
  String get docxStructExportDocx => 'Εξαγωγή ως DOCX';

  @override
  String get docxStructExportPdf => 'Εξαγωγή ως PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Επικεφαλίδα $levelString';
  }

  @override
  String get docxStructHint =>
      'Πατήστε ένα μπλοκ για να επεξεργαστείτε το κείμενό του. Η μορφοποίηση και οι εικόνες διατηρούνται.';

  @override
  String get docxStructListItem => 'Στοιχείο λίστας';

  @override
  String get docxStructParagraph => 'Παράγραφος';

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

    return 'Πίνακας ($rowsString γραμμές, $colsString στήλες)';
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

    return 'Κελί $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Επεξεργαστής δομής';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Το έγγραφο έχει $paragraphsString παραγράφους — ο επεξεργαστής δομής υποστηρίζει το πολύ $maxString παραγράφους.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Το αρχείο CSV περιέχει ένα εισαγωγικό που δεν έχει κλείσει.';

  @override
  String get errTextOddUtf16Length =>
      'Το αρχείο κειμένου είναι κατεστραμμένο (μονός αριθμός byte για UTF-16).';

  @override
  String get errZipEntryTooLarge =>
      'Μια καταχώριση στο αρχείο είναι πολύ μεγάλη.';

  @override
  String get errZipInvalid => 'Το αρχείο δεν είναι έγκυρο ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Το αρχείο έχει ύποπτο λόγο συμπίεσης και απορρίφθηκε.';

  @override
  String get errZipTooLarge => 'Το αρχείο είναι συνολικά πολύ μεγάλο.';

  @override
  String get errZipTooManyEntries =>
      'Το αρχείο περιέχει πάρα πολλές καταχωρίσεις.';

  @override
  String get errZipUnsafeName =>
      'Το αρχείο περιέχει μη ασφαλές όνομα αρχείου και απορρίφθηκε.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Κωδικοποίηση: $encoding · Τέλος γραμμής: $lineEnding · Έκδοση $versionString';
  }

  @override
  String get extDocImportedLabel => 'Εισαγόμενο';

  @override
  String get extDocLegacyFormat =>
      'Αυτή η παλαιού τύπου μορφή (.doc/.odt) μπορεί μόνο να αποθηκευτεί και να κοινοποιηθεί. Για να την επεξεργαστείτε, μετατρέψτε την πρώτα σε σύγχρονη μορφή (π.χ. DOCX).';

  @override
  String get extDocLegacyTitle => 'Παλαιού τύπου μορφή — μόνο προβολή';

  @override
  String get extDocOpenEditor =>
      'Άνοιγμα στον επεξεργαστή (η κωδικοποίηση διατηρείται)';

  @override
  String get extDocProvenanceTitle => 'Προέλευση';

  @override
  String get extDocReadFailed => 'Δεν ήταν δυνατή η ανάγνωση του αρχείου.';

  @override
  String get extDocRedo => 'Επανάληψη';

  @override
  String get extDocSaveBackFailed =>
      'Η αποθήκευση πίσω στο πρωτότυπο απέτυχε — αποθηκεύτηκε το αντίγραφο του θησαυροφυλακίου.';

  @override
  String get extDocSaveBackNoGrant =>
      'Δεν υπάρχει δικαίωμα εγγραφής στο πρωτότυπο — αποθηκεύτηκε το αντίγραφο του θησαυροφυλακίου.';

  @override
  String get extDocSaveToOriginal => 'Αποθήκευση στο πρωτότυπο';

  @override
  String get extDocSavedToOriginal =>
      'Αποθηκεύτηκε στο πρωτότυπο και στο θησαυροφυλάκιο.';

  @override
  String get extDocTooLarge => 'Το αρχείο είναι πολύ μεγάλο για άνοιγμα.';

  @override
  String get extDocTooLargeForEditor =>
      'Το αρχείο είναι πολύ μεγάλο για τον επεξεργαστή.';

  @override
  String get extDocUndo => 'Αναίρεση';

  @override
  String get extDocUnsupported =>
      'Αυτή η μορφή μπορεί μόνο να αποθηκευτεί και να κοινοποιηθεί.';

  @override
  String get extDocVersionLabel => 'Έκδοση';
}
