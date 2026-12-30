// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get add => 'Adăugați';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' La $countString predare/predări nu există hashuri ale componentelor (date vechi) — acolo este valabil doar rezultatul general al lanțului.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Componentă/componente divergentă(e): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Predarea $label ($id): lanțul NU coincide.';
  }

  @override
  String get auditChainNone =>
      'Nu există predări semnate — nimic de verificat.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Toate cele $totalString predări semnate au fost verificate (hashul lanțului și, unde există, hashurile componentelor coincid).';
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

    return '$okString din $totalString predări semnate verificate, $failuresString cu divergență/eroare. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString predare/predări semnată(e) existentă(e), dar verificarea nu a fost disponibilă în acest context.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Predarea $id: verificarea a eșuat ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Verificarea integrității nu a putut fi executată ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Suplimentar $countString încălcare/încălcări ale cheilor străine (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check nu a livrat niciun rezultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok“ (literal). PRAGMA foreign_key_check: nicio încălcare. Versiunea schemei $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Vă rugăm să restaurați o copie de rezervă dintr-un fișier intact.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check a raportat: $violations';
  }

  @override
  String get auditFilesClean => 'Niciun fișier orfan și niciun fișier lipsă.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString înregistrare/înregistrări în baza de date fără fișier (lipsă): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fișier(e) orfan(e) fără înregistrare în baza de date. ';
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

    return '$onDiskString fișier(e) în dosarul media, $referencedString căi referențiate, $thumbnailsString miniatură/miniaturi (derivate, fără referință proprie). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString rând/rânduri de index indică înregistrări care nu mai există (posibile rezultate de căutare învechite).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Comanda FTS5 „integrity-check“ a raportat o eroare.';

  @override
  String get auditFtsIntegrityOk =>
      'Comanda FTS5 „integrity-check“ a rulat cu succes (structura internă a indexului este în regulă).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Comanda FTS5 „integrity-check“ nu este acceptată de versiunea SQLite inclusă — în schimb s-a verificat reconcilierea referințelor de mai jos.';

  @override
  String get auditFtsMissing =>
      'Tabelul FTS5 „search_index“ nu există — căutarea în text integral revine la căutarea LIKE, mai lentă.';

  @override
  String get auditFtsNoDangling =>
      'Niciun rând de index nu indică înregistrări șterse.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Rânduri de index: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Toate cele $totalString fișiere cu hash salvat au fost verificate (nu a fost necesară o eșantionare).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fișier(e) NU coincid cu hashul salvat sau lipsesc: $list';
  }

  @override
  String get auditHashesNone =>
      'Nu există fișiere cu SHA-256 salvat — nimic de verificat.';

  @override
  String get auditHashesOkSuffix => 'Toate hashurile verificate coincid.';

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

    return 'Eșantion de $checkedString fișiere (din $totalString fișiere cu hash salvat; limitare la $limitString din motive de performanță, selecție în ordinea căilor — celelalte $restString fișiere nu au făcut parte din eșantion).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Forțați modul offline“ este ACTIVAT: verificarea actualizărilor este complet blocată, nu are loc niciun acces la internet.';

  @override
  String get auditOfflineNotForced =>
      '„Forțați modul offline“ este DEZACTIVAT: singura utilizare a rețelei de către aplicație rămâne verificarea opțională a actualizărilor; toate funcțiile lucrează offline.';

  @override
  String get auditPermBootPurpose =>
      'Reprogramarea mementourilor după repornirea dispozitivului.';

  @override
  String get auditPermCameraPurpose => 'Scanare QR și fotografii în aplicație.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString permisiuni sunt declarate în manifest. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Doar pentru verificarea actualizărilor (mic fișier de versiune).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Nu poate fi verificat individual în timpul rulării (nu există un mecanism disponibil) — doar declarat.';

  @override
  String get auditPermNotificationsPurpose =>
      'Mementouri locale pentru termene limită.';

  @override
  String get auditPermRuntimeDenied => 'Stare în timpul rulării: NEACORDATĂ.';

  @override
  String get auditPermRuntimeGranted => 'Stare în timpul rulării: acordată.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Starea în timpul rulării nu poate fi interogată aici.';

  @override
  String get auditPermRuntimeUnknown =>
      'Starea în timpul rulării nu poate fi determinată.';

  @override
  String get auditPermVibratePurpose => 'Vibrație la notificări.';

  @override
  String get auditReasonHashDiffers => 'Hashul diferă';

  @override
  String get auditReasonMissing => 'Fișierul lipsește';

  @override
  String get auditReasonUnreadable => 'nu poate fi citit';

  @override
  String get auditSourceDefectPhoto => 'Fotografie a defectului';

  @override
  String get auditSourceMeterPhoto => 'Fotografie a contorului';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografie de retur/deteriorare';

  @override
  String get auditSourceSignature => 'Semnătură salvată (SVG)';

  @override
  String get auditSourceVaultDocument => 'Document din seif';

  @override
  String get auditTitleDbIntegrity => 'Integritatea bazei de date';

  @override
  String get auditTitleFileHashes => 'Hashuri de fișiere (SHA-256)';

  @override
  String get auditTitleFiles => 'Reconcilierea fișierelor';

  @override
  String get auditTitleFts => 'Index de căutare (FTS5)';

  @override
  String get auditTitleHashChain => 'Lanțul hash al predărilor semnate';

  @override
  String get auditTitleOfflineMode => 'Mod offline';

  @override
  String get auditTitlePermissions => 'Permisiuni';

  @override
  String get auditTitleUpdateCheck => 'Ultima verificare a actualizărilor';

  @override
  String get auditUpdateNotStored =>
      'Nesalvat: aplicația nu salvează momentan permanent momentul și rezultatul verificării actualizărilor — rezultatul este vizibil doar în timpul sesiunii curente, în setări („Căutați actualizări“). Un moment mai vechi nu poate fi, prin urmare, afișat sincer.';

  @override
  String get backup => 'Copie de rezervă';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de înregistrări',
      few: '$countString înregistrări',
      one: '1 înregistrare',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Vă rugăm să confirmați mai jos: parolă pierdută = copie de rezervă pierdută.';

  @override
  String get backupContinue => 'Continuați';

  @override
  String get backupContinueWithout => 'Continuați fără';

  @override
  String get backupCreateFull => 'Creați o copie de rezervă completă criptată';

  @override
  String get backupCreatePartial =>
      'Creați o copie de rezervă parțială criptată';

  @override
  String get backupEnterPasswordFirst =>
      'Vă rugăm să introduceți mai întâi parola copiei de rezervă.';

  @override
  String get backupExportCancelled =>
      'Copia de rezervă se află în dosarul aplicației (export anulat).';

  @override
  String get backupFailed => 'Copia de rezervă a eșuat';

  @override
  String get backupFreeSpaceNote =>
      'Înainte de creare, verificați dacă la destinație există suficient spațiu liber — spațiul liber nu poate fi interogat în mod fiabil din aplicație.';

  @override
  String get backupFromNewerVersion =>
      'Această copie de rezervă provine dintr-o versiune mai nouă a aplicației. Vă rugăm să actualizați mai întâi aplicația — nu s-a modificat nimic.';

  @override
  String get backupFullSelectionNote =>
      'Toate zonele selectate: se va crea o copie de rezervă completă.';

  @override
  String get backupLoadingOverview => 'Se citesc datele …';

  @override
  String get backupLossCheckbox =>
      'Știu: dacă pierd parola, copia de rezervă este pierdută definitiv.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor nu stochează nimic pe servere. Copia de rezervă criptată este singura salvare. Fără parolă, nimeni nu poate deschide copia de rezervă — nici măcar asistența. Parolă pierdută = copie de rezervă pierdută.';

  @override
  String get backupNoCloudTitle => 'Fără copie de rezervă în cloud';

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

    return '$area: $recordsString înregistrări, $mediaString fișiere media ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Bază de date: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Spațiu estimat necesar pentru selecție: $size (estimare)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Spațiu estimat necesar pentru selecție: $size (estimare, limită superioară — o copie parțială este de obicei mai mică)';
  }

  @override
  String get backupOverviewLoadFailed =>
      'Prezentarea generală nu a putut fi încărcată';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versiunea aplicației $appVersion · Schema bazei de date $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Zonele $areas au fost preluate din copia de rezervă. Toate celelalte zone rămân neschimbate. Nu este necesară repornirea aplicației.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Restaurare parțială finalizată';

  @override
  String get backupPartialSelectionNote =>
      'Copie parțială: doar zonele selectate intră în copie; la restaurare, toate celelalte zone rămân neschimbate.';

  @override
  String get backupPasswordLabel =>
      'Parola copiei de rezervă (min. 10 caractere)';

  @override
  String get backupPasswordRepeatLabel => 'Repetați parola';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Puterea parolei: $strengthString din 4';
  }

  @override
  String get backupPasswordsMismatch => 'Parolele nu coincid.';

  @override
  String get backupPickFile =>
      'Alegeți fișierul copiei de rezervă și vizualizați previzualizarea';

  @override
  String get backupRestoreAborted =>
      'Restaurare anulată — nu s-a modificat nimic.';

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

    return 'Mutări: $movesString, Documente: $documentsString, Fișiere media: $mediaString';
  }

  @override
  String get backupRestoreDataKept => 'Datele existente nu au fost înlocuite.';

  @override
  String get backupRestoreDoneMessage =>
      'Vă rugăm să închideți complet aplicația acum și să o reporniți, pentru ca baza de date restaurată să fie deschisă.';

  @override
  String get backupRestoreDoneTitle => 'Restaurare finalizată';

  @override
  String get backupRestoreFullNote =>
      'Datele actuale sunt salvate mai întâi în dosarul aplicației și apoi înlocuite cu copia de rezervă. ';

  @override
  String get backupRestoreFullTitle => 'Restaurați copia de rezervă?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Creată la $createdAt\nVersiunea aplicației $appVersion, Schema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Notă: se continuă fără copie de siguranță.';

  @override
  String get backupRestoreOperation => 'Restaurare';

  @override
  String get backupRestorePartialNote =>
      'Doar zonele incluse vor fi înlocuite; toate celelalte date rămân neschimbate. ';

  @override
  String get backupRestorePartialTitle => 'Restaurați copia parțială?';

  @override
  String get backupRestorePasswordLabel => 'Parola copiei de rezervă';

  @override
  String get backupRestoreSafetyOffer =>
      'Înainte se oferă o copie de siguranță a datelor actuale.';

  @override
  String get backupRestoreScopeFull => 'Copie completă';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Domeniu: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Copie parțială ($areas)';
  }

  @override
  String get backupRestoreSection => 'Restaurați copia de rezervă';

  @override
  String get backupSafetyCreated =>
      'Copia de siguranță a datelor actuale a fost creată în dosarul aplicației.';

  @override
  String get backupSafetyPasswordLabel => 'Parola pentru copia de siguranță';

  @override
  String get backupSafetyText =>
      'Înainte de restaurare, datele actuale pot fi salvate ca o copie completă separată (nume de fișier cu „sicherheit“). Astfel, restaurarea poate fi anulată.';

  @override
  String get backupSafetyTitle => 'Creați o copie de siguranță?';

  @override
  String get backupSaveAndContinue => 'Salvați și continuați';

  @override
  String get backupSaved =>
      'Copie de rezervă salvată. Păstrați fișierul și parola separat și în siguranță.';

  @override
  String get backupSelectAreaRequired =>
      'Vă rugăm să selectați cel puțin o zonă.';

  @override
  String get backupShared => 'Copia de rezervă a fost partajată.';

  @override
  String get backupSignatureNote =>
      'Notă privind semnătura: aplicația însăși nu poate determina în mod fiabil dacă această instalare este o versiune de test sau una semnată obișnuit. Dacă această instalare este încă o versiune de test, o versiune semnată ulterior în mod obișnuit nu poate fi instalată pur și simplu peste ea — creați mai întâi o copie de rezervă, dezinstalați versiunea veche și restaurați copia în versiunea nouă.';

  @override
  String get backupStep1Overview => 'Pasul 1: Prezentare generală';

  @override
  String get backupStep2Areas => 'Pasul 2: Alegeți zonele';

  @override
  String get backupStep3Password => 'Pasul 3: Parola';

  @override
  String get backupStep4Create => 'Pasul 4: Creare și export';

  @override
  String get backupTitle => 'Copie de rezervă și restaurare';

  @override
  String get backupUnderstood => 'Am înțeles';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Parolă greșită sau fișier deteriorat — nu s-a modificat nimic.';

  @override
  String get boxAddItem => 'Adăugați un obiect';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de obiecte',
      few: '$countString obiecte',
      one: '1 obiect',
    );
    return 'Cutia va fi ștearsă definitiv împreună cu $_temp0. Numărul cutiei nu va fi reutilizat.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Ștergeți cutia $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Ștergeți cutia';

  @override
  String get boxHistoryEmpty => 'Nicio modificare de stare înregistrată încă.';

  @override
  String get boxHistoryError => 'Istoricul nu a putut fi încărcat.';

  @override
  String get boxHistoryLoading => 'Se încarcă istoricul …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ va fi scos din cutie.';
  }

  @override
  String get boxItemDeleteTitle => 'Ștergeți obiectul?';

  @override
  String get boxItemDeleteTooltip => 'Ștergeți obiectul';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontare: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontare (opțional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nLățimea ușii: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Lățimea ușii (cm, opțional)';

  @override
  String get boxItemEditTitle => 'Editați obiectul';

  @override
  String get boxItemEditTooltip => 'Editați obiectul';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Valoare estimată: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Istoricul stărilor';

  @override
  String get boxItemNameLabel => 'Nume *';

  @override
  String get boxItemNotesLabel => 'Notă';

  @override
  String get boxItemQuantityLabel => 'Cantitate';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Cantitate: $quantityString · Stare: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nScară/acces: $note';
  }

  @override
  String get boxItemStairsLabel => 'Scară / acces (opțional)';

  @override
  String get boxItemStatusDamaged => 'deteriorat';

  @override
  String get boxItemStatusMissing => 'lipsește';

  @override
  String get boxItemStatusPacked => 'ambalat';

  @override
  String get boxItemStatusUnpacked => 'despachetat';

  @override
  String get boxItemValueLabel => 'Valoare estimată (opțional)';

  @override
  String get boxItemsEmpty => 'Niciun obiect în această cutie încă.';

  @override
  String get boxItemsTotalLabel => 'Totalul valorilor estimate';

  @override
  String get boxLabelField => 'Etichetă';

  @override
  String get boxNotFound => 'Cutia nu a fost găsită.';

  @override
  String get boxNotesField => 'Note';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Cutia $numberString';
  }

  @override
  String get boxOpenFirst => 'Deschideți mai întâi';

  @override
  String get boxOpenFirstHint =>
      'Această cutie va fi necesară prima la destinație (insignă în lista de cutii).';

  @override
  String get boxRoomField => 'Camera de destinație';

  @override
  String get boxSaveButton => 'Salvați cutia';

  @override
  String get boxSavedMessage => 'Cutie salvată.';

  @override
  String get boxSectionItems => 'Obiecte';

  @override
  String get boxSegPacking => 'Ambalare';

  @override
  String get boxSegSealed => 'Închisă';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Despachetată';

  @override
  String get boxStatusHistoryTitle => 'Istoricul stărilor cutiei';

  @override
  String get boxStatusPacking => 'se ambalează';

  @override
  String get boxStatusSealed => 'sigilată';

  @override
  String get boxStatusTransit => 'în transport';

  @override
  String get boxStatusUnpacked => 'despachetată';

  @override
  String boxTargetPrefix(String room) {
    return 'Destinație: $room';
  }

  @override
  String get boxTitle => 'Cutie';

  @override
  String get boxesAddLabel => 'Cutie';

  @override
  String get boxesEmpty =>
      'Nicio cutie încă. Creați prima cutie — numărul și codul QR sunt atribuite automat.';

  @override
  String get boxesNoOpenFirst =>
      'Nicio cutie marcată pentru deschidere imediată. Marcajul se face în cutie.';

  @override
  String get boxesOnlyOpenFirst => 'Doar cutiile de deschis mai întâi';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString din $totalString cutii';
  }

  @override
  String get boxesOpenFirstHint =>
      'Afișați cutiile care se deschid primele la destinație';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString din $totalString cutii ambalate';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Progresul ambalării pe camera de destinație';

  @override
  String get boxesTitle => 'Cutii';

  @override
  String get cancel => 'Anulați';

  @override
  String get cancelPkgCreateAction => 'Creați';

  @override
  String get cancelPkgCreateTitle => 'Creați pachetul de reziliere';

  @override
  String get cancelPkgDeleteMessage =>
      'Pachetul va fi șters împreună cu dovada sa de expediere. Contractul și ciorna de reziliere se păstrează.';

  @override
  String get cancelPkgDeleteTitle => 'Ștergeți pachetul de reziliere?';

  @override
  String get cancelPkgDraftDeleted => 'Ciorna a fost ștearsă';

  @override
  String get cancelPkgEditTitle => 'Editați pachetul de reziliere';

  @override
  String get cancelPkgEmpty =>
      'Niciun pachet de reziliere pentru acest contract încă.';

  @override
  String get cancelPkgFab => 'Pachet';

  @override
  String cancelPkgForTitle(String title) {
    return 'Pentru: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'La secțiunea de șabloane';

  @override
  String get cancelPkgIntro =>
      'Aplicația nu expediază nimic. Pachetul documentează doar expedierea proprie a rezilierii — ciorna, modul de expediere, data și numărul de expediere într-un singur loc.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Reziliere: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Expediere: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Număr de expediere: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Pachetele de reziliere nu au putut fi încărcate';

  @override
  String get cancelPkgNewTemplateAction =>
      'Creați o reziliere nouă în secțiunea de șabloane';

  @override
  String get cancelPkgNoDraft =>
      'Nicio ciornă de reziliere existentă încă. Creați mai întâi o reziliere în secțiunea de șabloane — pachetul poate fi creat și fără ciornă și legat ulterior.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplicația nu expediază rezilierea — pachetul documentează doar expedierea dvs. proprie.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (alt șablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Data expedierii';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' la $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Mod de expediere';

  @override
  String get cancelPkgSentViaNone => 'Neexpediat încă';

  @override
  String get cancelPkgSentViaPersonal => 'Predat personal';

  @override
  String get cancelPkgSentViaPortal => 'Portal online';

  @override
  String get cancelPkgSentViaPost => 'Poștă';

  @override
  String get cancelPkgStatusAcknowledged => 'Confirmat';

  @override
  String get cancelPkgStatusCancelled => 'Anulat';

  @override
  String get cancelPkgStatusDraft => 'Ciornă';

  @override
  String get cancelPkgStatusSent => 'Expediat';

  @override
  String get cancelPkgTemplateLabel => 'Reziliere (ciornă de șablon)';

  @override
  String get cancelPkgTitle => 'Pachet de reziliere';

  @override
  String get cancelPkgTrackingLabel =>
      'Număr de expediere (text liber, opțional)';

  @override
  String get cancelPkgWithoutDraft => 'Fără ciornă';

  @override
  String get checklistAddTask => 'Sarcină';

  @override
  String get checklistCategoryAdmin =>
      'Autorități și înregistrare a domiciliului';

  @override
  String get checklistCategoryContracts => 'Contracte';

  @override
  String get checklistCategoryFinance => 'Finanțe';

  @override
  String get checklistCategoryHome => 'Locuință și ambalare';

  @override
  String get checklistCategoryOther => 'Altele';

  @override
  String get checklistCustomTaskTitle => 'Sarcină proprie';

  @override
  String get checklistDisclaimer =>
      'Termenele limită (de ex. schimbarea domiciliului) sunt valori orientative obișnuite și diferă în funcție de localitate — vă rugăm să verificați local. Nu este consultanță juridică.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · scadent $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nu există sarcini.';

  @override
  String get checklistFieldCategory => 'Categorie';

  @override
  String get checklistFieldDescription => 'Descriere';

  @override
  String get checklistFieldOffsetHelper =>
      'de ex. -14 = cu 14 zile înainte, 7 = după';

  @override
  String get checklistFieldOffsetLabel => 'Zile relativ la ziua mutării';

  @override
  String get checklistFieldTitle => 'Titlu *';

  @override
  String get checklistNoMovingDay =>
      'Nicio zi a mutării stabilită — termenele sunt afișate fără dată. Introduceți ziua mutării în mutare.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Decalaj $daysString zile';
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

    return 'Progres: $doneString din $totalString';
  }

  @override
  String get checklistTitle => 'Listă de verificare';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Eroare';

  @override
  String get commonGenericError =>
      'Din păcate, nu a funcționat. Vă rugăm să încercați din nou.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation a eșuat.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation a eșuat: $detail';
  }

  @override
  String get commonRetry => 'Încercați din nou';

  @override
  String get commonShowFullText => 'Afișați textul complet';

  @override
  String get commonShowLess => 'Afișați mai puțin';

  @override
  String commonSomethingWrong(String error) {
    return 'Ceva nu a mers bine.\n$error';
  }

  @override
  String get composeAddPage => 'Adăugați o pagină';

  @override
  String get composeCreateAndSave => 'Creați PDF-ul și salvați-l în seif';

  @override
  String get composeCreateFailed => 'Crearea a eșuat';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de pagini',
      few: '$countString pagini',
      one: '1 pagină',
    );
    return 'PDF creat și salvat în seif ($_temp0, SHA-256: $hash). Poate fi deschis prin lista de documente, în vizualizator.';
  }

  @override
  String get composeDeleteElement => 'Ștergeți elementul';

  @override
  String get composeDeletePage => 'Ștergeți pagina';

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
      other: '$countString de elemente',
      few: '$countString elemente',
      one: '1 element',
    );
    return 'Pagina $pageString cu $_temp0 va fi eliminată din compoziție.';
  }

  @override
  String get composeDeletePageTitle => 'Ștergeți pagina?';

  @override
  String get composeEditText => 'Editați textul';

  @override
  String get composeElementsHeading =>
      'Elementele paginii (ordinea de desenare):';

  @override
  String get composeEnterTitle => 'Vă rugăm să introduceți un titlu.';

  @override
  String get composeExportExtra => 'Exportați suplimentar PDF-ul creat';

  @override
  String get composeExportExtraSaved => 'PDF salvat suplimentar.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de pagini',
      few: '$countString pagini',
      one: '1 pagină',
    );
    return 'umple aprox. $_temp0 de acest format la această dimensiune a fontului';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported =>
      'Se exportă întotdeauna textul complet.';

  @override
  String get composeFullTextNote =>
      'Se preia și se exportă întotdeauna textul complet — la textele lungi, câmpul arată doar un fragment.';

  @override
  String get composeLandscape => 'Format peisaj';

  @override
  String get composeMoveUpDraw => 'Mutați în sus (desenați deasupra)';

  @override
  String get composeNewPdf => 'PDF nou';

  @override
  String get composeNoElements => 'Niciun element încă — adăugați mai sus.';

  @override
  String get composeOverflowWarning =>
      'Avertisment: blocul de text depășește marginea inferioară a paginii. Exportul îl desenează așa cum a fost introdus — vă rugăm să verificați poziția sau dimensiunea.';

  @override
  String get composePageBack => 'Pagina înapoi';

  @override
  String get composePageForward => 'Pagina înainte';

  @override
  String get composePortrait => 'Format portret';

  @override
  String get composeRedo => 'Repetați';

  @override
  String get composeTextBlock => 'Bloc de text';

  @override
  String get composeTextMultilineLabel => 'Text (posibil pe mai multe rânduri)';

  @override
  String composeTextPreview(String preview) {
    return 'Text: $preview';
  }

  @override
  String get composeTitleInVault => 'Titlul în seif';

  @override
  String get composeToggleVisibility =>
      'Afișați/ascundeți (elementele ascunse nu sunt exportate)';

  @override
  String get composeUndo => 'Anulați';

  @override
  String get composeWrapNote =>
      'Textul este încadrat în bloc. Hotărâtoare este încadrarea fontului PDF la export — previzualizarea poate diferi minimal.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de rânduri încadrate',
      few: '$countString rânduri încadrate',
      one: '1 rând încadrat',
    );
    return 'aprox. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Înregistrați costuri';

  @override
  String get costsAddItem => 'Adăugați o poziție';

  @override
  String get costsAddLabel => 'Costuri';

  @override
  String costsBudget(String amount) {
    return 'Buget: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Buget depășit cu $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Diferență: B − A)';
  }

  @override
  String get costsCompareLoading => 'Se încarcă comparația …';

  @override
  String get costsCompareTitle => 'Comparați scenariile';

  @override
  String get costsCreate => 'Creați';

  @override
  String get costsCreateScenario => 'Creați un scenariu';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Înregistrarea „$title“ va fi ștearsă.';
  }

  @override
  String get costsDeleteEntryTitle => 'Ștergeți înregistrarea?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scenariul „$name“ va fi șters împreună cu toate pozițiile.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Ștergeți scenariul?';

  @override
  String get costsDeleteScenarioTooltip => 'Ștergeți scenariul';

  @override
  String get costsEmpty =>
      'Niciun cost înregistrat încă. Introduceți aici costurile mutării — cu fotografie a chitanței, dacă există.';

  @override
  String get costsFieldAmount => 'Sumă (cheltuială)';

  @override
  String get costsFieldAmountPlain => 'Sumă';

  @override
  String get costsFieldDate => 'Dată';

  @override
  String get costsFieldKind => 'Tip';

  @override
  String get costsFieldName => 'Nume *';

  @override
  String get costsFieldTitle => 'Denumire *';

  @override
  String costsIncome(String amount) {
    return 'Încasări: $amount';
  }

  @override
  String get costsInvalidAmount => 'Vă rugăm să introduceți o sumă validă.';

  @override
  String get costsItemDeleteTooltip => 'Ștergeți poziția';

  @override
  String get costsItemsError => 'Pozițiile nu pot fi încărcate.';

  @override
  String get costsLoading => 'Se încarcă …';

  @override
  String get costsNoBudget =>
      'Niciun buget stabilit — introduceți un buget în mutare pentru a vedea bara de progres.';

  @override
  String get costsNoReceipt => 'Nicio fotografie a chitanței';

  @override
  String get costsOnlyInA => 'doar în A';

  @override
  String get costsOnlyInB => 'doar în B';

  @override
  String get costsReceiptButton => 'Chitanță';

  @override
  String get costsReceiptPresent => 'Fotografie a chitanței existentă';

  @override
  String get costsScenarioA => 'Scenariul A';

  @override
  String get costsScenarioAlternative => 'Scenariu alternativ';

  @override
  String get costsScenarioB => 'Scenariul B';

  @override
  String get costsScenarioEstimate => 'Deviz estimativ';

  @override
  String get costsScenarioInvoice => 'Factură';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de scenarii',
      few: '$countString scenarii',
      one: '1 scenariu',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Comparați devizul, factura și alternativele';

  @override
  String get costsScenariosTitle => 'Scenarii de costuri';

  @override
  String get costsSumLabel => 'Total';

  @override
  String get costsTitle => 'Costuri și buget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Cheltuieli totale: $amount';
  }

  @override
  String get costsTotalLabel => 'Total';

  @override
  String get customRemindersBody =>
      'Notificări locale înainte de ziua rezilierii sau de sfârșitul contractului. Gol = fără mementouri proprii.';

  @override
  String get customRemindersEmpty => 'Niciun memento propriu.';

  @override
  String get customRemindersTitle => 'Mementouri proprii';

  @override
  String get dashboardActiveMove => 'Mutare activă';

  @override
  String get dashboardBackupOld =>
      'Ultima copie de rezervă are peste 30 de zile';

  @override
  String get dashboardBackupWarning =>
      'Fără o copie de rezervă, datele dvs. se pierd dacă pierdeți dispozitivul. Creați o copie de rezervă criptată .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Reziliați: $title';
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

    return 'Listă de verificare: $doneString din $totalString finalizate';
  }

  @override
  String get dashboardLastHandover => 'Ultima predare';

  @override
  String dashboardMovingDay(String date) {
    return 'Ziua mutării: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Următoarele termene limită';

  @override
  String get dashboardNoActiveMove => 'Nicio mutare activă';

  @override
  String get dashboardNoActiveMoveHint =>
      'Creați o mutare pentru a folosi cutiile și lista de verificare.';

  @override
  String get dashboardNoBackupYet => 'Nicio copie de rezervă creată încă';

  @override
  String get dashboardNoDeadlines => 'Nu există termene limită.';

  @override
  String get dashboardNoHandover => 'Nicio predare încă';

  @override
  String get dashboardSignedSuffix => ' · semnat';

  @override
  String get dashboardTagline =>
      'Totul pe acest dispozitiv — fără cont, fără rețea.';

  @override
  String get dashboardVaultCardText =>
      'Documentele, abonamentele cu proiecții de costuri și cardul de urgență se află în fila Seif.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'scadent în $daysString zile';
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
      other: 'Termen depășit (acum $daysString de zile)',
      few: 'Termen depășit (acum $daysString zile)',
      one: 'Termen depășit (acum 1 zi)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'scadent astăzi';

  @override
  String get deadlineTomorrow => 'scadent mâine';

  @override
  String get defectsFirstRecorded => 'înregistrat pentru prima dată';

  @override
  String get defectsHeader => 'Defecte în timp';

  @override
  String get defectsNoPhotos => 'Fără fotografii';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de înregistrări',
      few: '$countString înregistrări',
      one: '1 înregistrare',
    );
    return '$_temp0, prima la $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografie $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Starea camerei: $condition · Gravitate: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stările camerelor în timp';

  @override
  String get defectsSeverityMajor => 'considerabil';

  @override
  String get defectsSeverityMinor => 'minor';

  @override
  String get defectsTimelineEmpty =>
      'Niciun defect în predările acestei locuințe.';

  @override
  String get defectsTimelineTitle => 'Cronologia defectelor';

  @override
  String get delete => 'Ștergeți';

  @override
  String get depositAdd => 'Garanție';

  @override
  String get depositAmountLabel => 'Suma garanției *';

  @override
  String get depositCreateTitle => 'Creați garanția';

  @override
  String get depositDeadlineKindReturn => 'Returnarea garanției';

  @override
  String get depositDeadlineKindUtilities => 'Decontul costurilor suplimentare';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Termenele introduse aici provin de la dvs. Aplicația doar vă reamintește de ele — nu verifică situația juridică și nu oferă consultanță juridică.';

  @override
  String get depositDeadlinesOwnTitle => 'Termenele sunt indicații proprii';

  @override
  String depositDeleteMessage(String amount) {
    return 'Înregistrarea garanției de $amount va fi ștearsă împreună cu legăturile sale către documente. Documentele legate în sine rămân în seif.';
  }

  @override
  String get depositDeleteTitle => 'Ștergeți garanția?';

  @override
  String get depositDeleted => 'Garanție ștearsă.';

  @override
  String get depositEditTitle => 'Editați garanția';

  @override
  String get depositEmpty =>
      'Nicio garanție înregistrată încă.\nCreați suma, starea plății și termenele dvs. — aplicația vă va reaminti de ele.';

  @override
  String depositHandoverLine(String address) {
    return 'Predare: $address';
  }

  @override
  String get depositHint =>
      'Notă: termenele sunt indicațiile dvs. proprii. Aplicația doar vă reamintește de ele și nu oferă consultanță juridică.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Documente legate: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Documente din seif legate';

  @override
  String get depositMemoTitle => 'Notă privind garanția';

  @override
  String get depositNextDeadline => 'Următorul termen limită';

  @override
  String get depositNoVaultDocs =>
      'Niciun document în seif. Creați mai întâi, de ex., chitanța garanției în seif.';

  @override
  String get depositNotSet => 'nestabilit';

  @override
  String get depositNotesLabel => 'Note';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'întârziere de $daysString de zile',
      few: 'întârziere de $daysString zile',
      one: 'întârziere de 1 zi',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Sumă plătită (opțional)';

  @override
  String depositPaymentLine(String status) {
    return 'Plată: $status';
  }

  @override
  String get depositPaymentOpen => 'deschisă';

  @override
  String get depositPaymentPaid => 'plătită integral';

  @override
  String get depositPaymentPartial => 'plătită parțial';

  @override
  String get depositPaymentStatusLabel => 'Starea plății';

  @override
  String get depositRemoveDeadline => 'Eliminați termenul limită';

  @override
  String get depositReturnDueLabel => 'Termen de returnare (indicație proprie)';

  @override
  String depositReturnDueLine(String date) {
    return 'Returnare până la: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Returnare: $status';
  }

  @override
  String get depositReturnOpen => 'deschisă';

  @override
  String get depositReturnPartial => 'returnată parțial';

  @override
  String get depositReturnReturned => 'returnată integral';

  @override
  String get depositReturnStatusLabel => 'Starea returnării';

  @override
  String get depositReturnWithheld => 'reținută';

  @override
  String get depositReturnedAmountLabel => 'Sumă returnată (opțional)';

  @override
  String get depositSaved => 'Garanție salvată.';

  @override
  String depositTileTitle(String amount) {
    return 'Garanție: $amount';
  }

  @override
  String get depositTitle => 'Seiful garanției';

  @override
  String get depositUtilitiesDueLabel =>
      'Termen pentru decontul costurilor suplimentare (indicație proprie)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Decontul costurilor suplimentare până la: $date';
  }

  @override
  String get diffValueNo => 'Nu';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de rânduri',
      few: '$countString rânduri',
      one: '1 rând',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'selectat';

  @override
  String get diffValueYes => 'Da';

  @override
  String get docAddTitle => 'Adăugați un document';

  @override
  String get docAddedLabel => 'Adăugat';

  @override
  String get docCategory => 'Categorie';

  @override
  String get docContractEndLabel => 'Sfârșitul contractului / data expirării';

  @override
  String docDeleteMessage(String title) {
    return 'Documentul „$title“ și fișierul său vor fi șterse din seif.';
  }

  @override
  String get docDeleteTitle => 'Ștergeți documentul?';

  @override
  String get docDocxSaved => 'Document salvat.';

  @override
  String get docDocxTextLevelText =>
      'Textul modificat preia formatarea primei secțiuni de paragraf (Run). Tabelele și imaginile rămân neschimbate, dar nu sunt editabile. Înainte de salvare, aplicația verifică rezultatul prin recitire.';

  @override
  String get docDocxTextLevelTitle => 'Nivelul de text al documentului Word';

  @override
  String get docDocxViewSubtitle =>
      'Sunt afișate paragrafele documentului. Prin „Editați textul“ (simbolul creion, sus) puteți modifica textele paragrafelor; tabelele și imaginile rămân neschimbate, dar nu sunt editabile.';

  @override
  String get docDocxViewTitle => 'Vizualizarea textului documentului Word';

  @override
  String get docEditImage => 'Editați imaginea';

  @override
  String get docEditInEditorTooltip => 'Editați în editor';

  @override
  String get docEditMetadataTooltip => 'Editați metadatele';

  @override
  String get docEditText => 'Editați textul';

  @override
  String get docEditWordText => 'Editați textul Word';

  @override
  String get docEmptyDocument => '(Document gol)';

  @override
  String get docEmptyParagraphHint => 'Paragraf gol — puteți insera text aici';

  @override
  String get docExportAsDocx => 'Exportați ca DOCX';

  @override
  String get docExportAsMarkdown => 'Exportați ca Markdown';

  @override
  String get docExportAsPdf => 'Exportați ca PDF';

  @override
  String get docExportCancelled => 'Export anulat.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export salvat: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Exportul va fi partajat: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportați';

  @override
  String get docFallbackTitle => 'Document';

  @override
  String get docFileLoadFailed => 'Fișierul nu a putut fi încărcat';

  @override
  String get docFileReplaced => 'Fișier înlocuit';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Fișier înlocuit: $size';
  }

  @override
  String get docFileSaved => 'Fișier salvat.';

  @override
  String get docGuaranteeHint =>
      'Notă: data garanției legale este indicația/estimarea dvs. proprie. Aplicația nu cunoaște situația juridică a cazului dvs. individual — aceasta nu este consultanță juridică și nu este un termen verificat.';

  @override
  String get docGuaranteeUntilLabel =>
      'Garanția legală se încheie la (indicație proprie)';

  @override
  String get docImageCannotShow => 'Imaginea nu poate fi afișată';

  @override
  String get docImageFallbackTitle => 'Imagine';

  @override
  String get docImageMissing => 'Imaginea lipsește din dosarul aplicației';

  @override
  String get docImageNotLoaded =>
      'Această imagine nu este încărcată (fără imagini din rețea în aplicație).';

  @override
  String get docImportAnyFile =>
      'Importați orice fișier (doar salvare/partajare)';

  @override
  String get docImportFileLabel =>
      'Importați un fișier (PDF/imagine/text/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Fișierul nu este un fișier text UTF-8 valid și nu poate fi editat.';

  @override
  String get docInvalidUtf8View =>
      'Fișierul nu este un fișier text UTF-8 valid și nu poate fi afișat.';

  @override
  String get docLinkCreateAction => 'Legați';

  @override
  String get docLinkCreateTitle => 'Creați o legătură';

  @override
  String get docLinkDeleteMessage =>
      'Legătura va fi eliminată. Documentele în sine rămân în seif.';

  @override
  String get docLinkDeleteTitle => 'Ștergeți legătura?';

  @override
  String get docLinkDeleteTooltip => 'Ștergeți legătura';

  @override
  String get docLinkDeletedDocument => 'Document șters';

  @override
  String get docLinkFab => 'Legătură';

  @override
  String get docLinkKindLabel => 'Tip';

  @override
  String get docLinkLabelHint => 'de ex. act adițional nr. 2';

  @override
  String get docLinkLabelOptional => 'Denumire (opțional)';

  @override
  String get docLinkLoadFailed => 'Legăturile nu au putut fi încărcate';

  @override
  String get docLinkNoSecondDocument =>
      'Nu există încă un al doilea document în seif cu care acest document ar putea fi legat.';

  @override
  String get docLinkRelationCancellation => 'Reziliere';

  @override
  String get docLinkRelationInvoice => 'Factură';

  @override
  String get docLinkRelationRelated => 'Altă referință';

  @override
  String get docLinkRelationSupplement => 'Act adițional / completare';

  @override
  String get docLinkTargetLabel => 'Se referă la documentul';

  @override
  String get docLinksEmpty =>
      'Nicio legătură încă.\nLegați acest document, de ex., cu actul său adițional, cu rezilierea aferentă sau cu o factură.';

  @override
  String get docLinksIncoming => 'Este referențiat de';

  @override
  String get docLinksIntro =>
      'Arborele contractelor arată ce documente sunt legate între ele — de ex. contract, act adițional, reziliere și factură.';

  @override
  String get docLinksNotOpened =>
      'Legăturile nu sunt deschise — aplicația funcționează complet offline.';

  @override
  String get docLinksOutgoing => 'Se referă la';

  @override
  String get docLinksTitle => 'Arborele contractelor';

  @override
  String get docLinksTooltip => 'Arborele contractelor (legături)';

  @override
  String get docLoadFailed => 'Documentul nu a putut fi încărcat';

  @override
  String get docMimeTypeLabel => 'Tip de fișier';

  @override
  String get docModifiedLabel => 'Ultima modificare';

  @override
  String get docNextPage => 'Pagina următoare';

  @override
  String get docNoChanges => 'Nicio modificare.';

  @override
  String get docNoPreviewSubtitle =>
      'Fișierul este salvat în seif (cu hash și dimensiune) și poate fi partajat sau deschis în altă aplicație prin meniul de partajare.';

  @override
  String get docNoPreviewTitle =>
      'Pentru acest tip de fișier nu există previzualizare';

  @override
  String get docNotFound => 'Documentul nu a fost găsit.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Reziliere cel târziu la: $deadline (sfârșitul contractului: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Înainte de sfârșitul contractului, în unitatea aleasă.';

  @override
  String get docNoticePeriodLabel => 'Termen de preaviz';

  @override
  String get docOcrHelper =>
      'Inserați aici textul din document, pentru ca căutarea în text integral să îl găsească. Recunoașterea automată a textului (OCR) urmează într-o versiune ulterioară — are nevoie de un model inclus, deoarece aplicația nu folosește internetul pentru astfel de funcții.';

  @override
  String get docOcrLabel => 'Text recunoscut (opțional)';

  @override
  String get docOpenInRichEditorTooltip => 'Deschideți în editorul rich-text';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pagina $pageString din $totalString';
  }

  @override
  String get docPageRenderFailed => 'Pagina nu a putut fi randată';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragraful $indexString';
  }

  @override
  String get docPrevPage => 'Pagina anterioară';

  @override
  String get docPreview => 'Previzualizare';

  @override
  String get docRawText => 'Text brut';

  @override
  String get docReminderActivate => 'Activați mementoul';

  @override
  String get docReminderSubtitle =>
      'Notificare locală înainte de termenul limită (implicit cu 14 și 3 zile înainte, modificabil în setări). Se aplică cu aceleași avansuri și pentru data garanției și a garanției legale.';

  @override
  String get docRichReadError => 'Documentul rich-text nu a putut fi citit.';

  @override
  String get docShareOpenOtherApp => 'Partajați / deschideți în altă aplicație';

  @override
  String get docShow => 'Afișați';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Dimensiune';

  @override
  String get docStatusActive => 'Activ';

  @override
  String get docStatusArchived => 'Arhivat';

  @override
  String get docStatusCancelled => 'Reziliat';

  @override
  String get docStatusHelper =>
      'Documentele reziliate și arhivate nu mai declanșează mementouri.';

  @override
  String get docTableAddColumn => 'Coloană';

  @override
  String get docTableAddRow => 'Rând';

  @override
  String get docTableApply => 'Aplicați';

  @override
  String get docTableCellHint => 'Celulă';

  @override
  String get docTableEditTitle => 'Editați tabelul';

  @override
  String get docTableFirstRowHeader => 'Primul rând este antet';

  @override
  String get docTableHeaderHint => 'Antet';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Eliminați coloana $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Eliminați rândul $indexString';
  }

  @override
  String get docTextHint => 'Textul documentului';

  @override
  String get docTitleLabel => 'Titlu *';

  @override
  String get docTitlePlain => 'Titlu';

  @override
  String get docUnknown => 'necunoscut';

  @override
  String get docWarrantyUntilLabel => 'Garanția se încheie la';

  @override
  String get done => 'Gata';

  @override
  String get edit => 'Editați';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de caractere',
      few: '$countString caractere',
      one: '1 caracter',
    );
    return '$_temp0 · Se preia și se exportă întotdeauna textul complet.';
  }

  @override
  String get editorConvertNote =>
      'Textul este preluat complet și salvat ca document rich-text nou — originalul rămâne neschimbat.';

  @override
  String get editorDiscard => 'Renunțați';

  @override
  String get editorDiscardBody =>
      'Documentul a fost modificat, dar nu a fost salvat.';

  @override
  String get editorDiscardTitle => 'Renunțați la modificări?';

  @override
  String get editorEditDocument => 'Editați documentul';

  @override
  String get editorEditTable => 'Editați tabelul';

  @override
  String get editorExportDocx => 'Exportați ca DOCX';

  @override
  String get editorExportMarkdown => 'Exportați ca Markdown';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Exportați ca PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Export salvat: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Exportul va fi partajat: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportați';

  @override
  String get editorFontHuge => 'Foarte mare';

  @override
  String get editorFontLarge => 'Mare';

  @override
  String get editorFontMonospace => 'Lățime fixă';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Mic';

  @override
  String get editorImageMissing => 'Imaginea lipsește din dosarul aplicației';

  @override
  String get editorImageNotDisplayable => 'Imaginea nu poate fi afișată';

  @override
  String get editorImageUnreadable => 'Imaginea nu a putut fi citită';

  @override
  String get editorInsertImage => 'Inserați o imagine';

  @override
  String get editorInsertTable => 'Inserați un tabel';

  @override
  String get editorKeepEditing => 'Continuați editarea';

  @override
  String get editorLinksOffline =>
      'Legăturile nu sunt deschise — aplicația funcționează complet offline.';

  @override
  String get editorLoadFailed => 'Documentul nu a putut fi încărcat';

  @override
  String get editorNewDocument => 'Document nou';

  @override
  String get editorNotRichText =>
      'Acest document nu este un document rich-text sau a fost șters.';

  @override
  String get editorNotUtf8 =>
      'Fișierul nu este un fișier text UTF-8 valid și nu poate fi convertit.';

  @override
  String get editorOpenInEditor => 'Deschideți în editor';

  @override
  String get editorPlaceholder => 'Scrieți text …';

  @override
  String get editorSaved => 'Document salvat.';

  @override
  String get editorSaving => 'Se salvează …';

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

    return 'Tabel $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Tabelul nu a putut fi citit';

  @override
  String get editorTitleLabel => 'Titlu';

  @override
  String get emergencyAllergiesLabel => 'Alergii / intoleranțe';

  @override
  String get emergencyBloodTypeLabel => 'Grupă sanguină';

  @override
  String get emergencyContact1Label => 'Contact de urgență 1 (nume, telefon)';

  @override
  String get emergencyContact2Label => 'Contact de urgență 2 (nume, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Card de urgență — doar contacte de urgență';

  @override
  String get emergencyContactsOnlyText =>
      'Creează un card redus pentru partajare, care conține exclusiv numele și cele două contacte de urgență — fără grupă sanguină, fără medicamente, fără date de asigurare.';

  @override
  String get emergencyContactsOnlyTitle => 'Export: doar contacte de urgență';

  @override
  String get emergencyInsuranceLabel => 'Asigurare de sănătate';

  @override
  String get emergencyMedicationsLabel => 'Medicamente';

  @override
  String get emergencyNameLabel => 'Nume';

  @override
  String get emergencyNotesLabel => 'Alte note';

  @override
  String get emergencyPdfPreviewTab => 'Previzualizare PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Numărul asiguratului';

  @override
  String get emergencySaved => 'Card de urgență salvat.';

  @override
  String get emergencySensitiveText =>
      'Cardul de urgență conține date de sănătate. Rămâne pe dispozitiv — partajați PDF-ul doar în mod conștient, cu persoane de încredere.';

  @override
  String get emergencySensitiveTitle => 'Date sensibile';

  @override
  String get emergencyShareContactsOnly =>
      'Partajați doar contactele de urgență ca PDF';

  @override
  String get emergencySharePdfTooltip => 'Partajați PDF-ul';

  @override
  String get emergencyTitle => 'Card de urgență';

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

    return 'Copia de rezervă provine dintr-o versiune mai nouă a aplicației (schema $backupVersionString, acceptată: $supportedVersionString). Vă rugăm să actualizați mai întâi aplicația.';
  }

  @override
  String get errCropEmpty => 'Zona de decupare este goală.';

  @override
  String get errDocxInvalidZip =>
      'Fișierul nu este un DOCX valid (ZIP defect).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Fișierul nu este un DOCX valid (lipsește $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paragraful $indexString nu există ($totalString paragrafe).';
  }

  @override
  String get errDocxUnreadable => 'Documentul DOCX nu a putut fi citit.';

  @override
  String get errDocxValidationCountChanged =>
      'Validare eșuată: numărul de paragrafe s-a modificat.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validare eșuată: paragraful $indexString nu a fost scris corect.';
  }

  @override
  String get errElementOutsidePage => 'Un element se află în afara paginii.';

  @override
  String get errElementSizeInvalid => 'Un element nu are o dimensiune validă.';

  @override
  String get errFontSizePositive =>
      'Dimensiunea fontului trebuie să fie mai mare decât 0.';

  @override
  String get errHandoverNotSigned => 'Această predare nu este semnată.';

  @override
  String get errImageAspectInvalid =>
      'Raportul de aspect al imaginii este nevalid.';

  @override
  String get errImageUnreadable =>
      'Imaginea nu a putut fi citită (format necunoscut sau defect).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Verificarea integrității a eșuat: $countString fotografie/fotografii nu coincid cu hashul salvat. Procesul-verbal nu va fi semnat.';
  }

  @override
  String get errLinkCycle =>
      'Această legătură ar crea un ciclu în arborele contractelor și este, prin urmare, respinsă.';

  @override
  String get errLinkDocumentsMissing =>
      'Ambele documente ale legăturii trebuie să existe în seif.';

  @override
  String get errLinkDuplicate => 'Această legătură există deja.';

  @override
  String get errLinkSelfReference =>
      'Un document nu se poate referi la el însuși.';

  @override
  String get errLinkUnknownRelation => 'Tip de legătură necunoscut.';

  @override
  String get errMergeMinTwo =>
      'Pentru îmbinare sunt necesare cel puțin 2 PDF-uri.';

  @override
  String get errNoPagesToMerge => 'Nicio pagină de îmbinat.';

  @override
  String get errNoRedactAreas => 'Nu au fost indicate zone de anonimizare.';

  @override
  String get errPageSizeInvalid => 'Dimensiunea paginii este nevalidă.';

  @override
  String get errPasswordTooShort =>
      'Parola trebuie să aibă cel puțin 10 caractere.';

  @override
  String get errSelectArea => 'Vă rugăm să selectați cel puțin o zonă.';

  @override
  String get errSelectObjects => 'Vă rugăm să selectați cel puțin un obiect.';

  @override
  String get errSignatureNameRequired =>
      'Vă rugăm să indicați un nume pentru semnătură.';

  @override
  String get errVaultAuth => 'Parolă greșită sau fișier deteriorat.';

  @override
  String get errVaultChecksumMismatch =>
      'Suma de control a conținutului copiei de rezervă nu coincide.';

  @override
  String get errVaultContentDamaged =>
      'Conținutul copiei de rezervă este deteriorat.';

  @override
  String get errVaultFileTooShort =>
      'Fișierul este prea scurt pentru o copie de rezervă .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'Antetul copiei de rezervă este deteriorat.';

  @override
  String get errVaultInvalidFile => 'Nu este un fișier .utvault valid.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Versiune de format necunoscută $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Procedură KDF necunoscută: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Carieră și candidaturi';

  @override
  String get galleryAreaHousing => 'Locuire și predare';

  @override
  String get galleryAreaLegal => 'Drept și împuterniciri';

  @override
  String get galleryAreaMoney => 'Bani și afaceri';

  @override
  String get galleryAreaMoving => 'Mutare';

  @override
  String get galleryAreaOther => 'Altele';

  @override
  String get galleryAreaPrivate => 'Privat și evenimente';

  @override
  String get galleryAreaTerminations => 'Rezilieri';

  @override
  String get galleryAreaWork => 'Muncă și organizare';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ va fi șters. Un PDF deja salvat în seif rămâne acolo.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Ștergeți documentul?';

  @override
  String get galleryDeleteDocumentTooltip => 'Ștergeți documentul';

  @override
  String get galleryDeleteDraftTitle => 'Ștergeți ciorna?';

  @override
  String get galleryDeleteDraftTooltip => 'Ștergeți ciorna';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ va fi eliminat. Ciornele salvate se păstrează, dar nu mai pot fi deschise fără pachet.';
  }

  @override
  String get galleryDeletePackageTitle => 'Ștergeți pachetul?';

  @override
  String get galleryDeletePackageTooltip => 'Ștergeți pachetul importat';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de designuri',
      few: '$countString designuri',
      one: '1 design',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Design: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Document șters.';

  @override
  String get galleryHtmlTemplate => 'Șablon HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF în seif';

  @override
  String get galleryImportRejected => 'Import respins';

  @override
  String galleryImportSuccess(String title) {
    return 'Șablonul „$title“ a fost importat și verificat.';
  }

  @override
  String get galleryImportZip =>
      'Importați un pachet propriu de șabloane (ZIP)';

  @override
  String get galleryImportedPackage => 'Pachet importat';

  @override
  String get galleryInVaultSuffix => ' · salvat în seif';

  @override
  String get galleryIntro =>
      'Mai întâi alegeți un design, apoi completați formularul — textul este apoi liber editabil. Totul rămâne offline pe acest dispozitiv. Înregistrările cu insigna HTML sunt șabloane ale motorului HTML local (formular, editare directă și mod de imprimare alb-negru).';

  @override
  String get galleryLoadError => 'Eroare la încărcare';

  @override
  String get galleryLoadFailed => 'Șabloanele nu au putut fi încărcate';

  @override
  String get galleryMyDocuments => 'Documentele mele';

  @override
  String get galleryMyHtmlDrafts => 'Ciornele mele HTML';

  @override
  String get galleryNoDocuments =>
      'Niciun document încă. Alegeți mai sus un șablon pentru a crea primul.';

  @override
  String get galleryTitle => 'Șabloane și designuri';

  @override
  String get handoverAddressLabel => 'Adresa locuinței *';

  @override
  String get handoverAddressRequired => 'Vă rugăm să introduceți adresa';

  @override
  String get handoverClose => 'Închideți';

  @override
  String get handoverCompareBanner =>
      'Raportul compară camerele și defectele de la mutarea în locuință cu această părăsire a locuinței și decontează costurile de reparație ale defectelor noi din garanție (registru, zona Garanție).';

  @override
  String get handoverCompareFailed => 'Comparația a eșuat';

  @override
  String get handoverCompareNoMoveIn =>
      'Pentru această predare la părăsirea locuinței nu s-a găsit nicio predare la mutarea în locuință (aceeași mutare sau aceeași adresă). Vă rugăm să înregistrați mai întâi predarea la mutarea în locuință.';

  @override
  String get handoverCompareSubtitle =>
      'Comparați mutarea în locuință cu părăsirea locuinței, decontați costurile de reparație din garanție (PDF)';

  @override
  String get handoverCompareTitle => 'Comparație + garanție';

  @override
  String get handoverDateLabel => 'Data predării';

  @override
  String handoverDeleteMessage(String address) {
    return 'Predarea „$address“ va fi ștearsă definitiv împreună cu toate camerele, defectele, fotografiile, indicii contoarelor și cheile. Aceasta nu poate fi anulată.';
  }

  @override
  String get handoverDeleteTitle => 'Ștergeți predarea?';

  @override
  String get handoverDepositSubtitle =>
      'Sumă, starea plății/returnării, termene proprii și documente legate';

  @override
  String get handoverDeviationsText =>
      'Aceste componente nu mai coincid cu starea de la semnare. Atingeți o componentă pentru a sări la poziția respectivă:';

  @override
  String get handoverDeviationsTitle => 'Divergență găsită';

  @override
  String get handoverEditTitle => 'Editați predarea';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nModificările sunt posibile doar ca versiune nouă.';
  }

  @override
  String get handoverKeysSubtitle => 'Tip, număr, etichetă, predat da/nu';

  @override
  String get handoverLandlordLabel => 'Proprietar';

  @override
  String get handoverLandlordSubtitle =>
      'Confirmare unilaterală pentru înregistrarea domiciliului la biroul de evidență a populației, precompletată din datele procesului-verbal (PDF)';

  @override
  String get handoverLandlordTitle =>
      'Confirmare de domiciliu de la proprietar';

  @override
  String get handoverLedgerSubtitle =>
      'Registru local — fără cont, fără IBAN necesar';

  @override
  String get handoverLedgerTitle => 'Garanție și chirie';

  @override
  String get handoverListEmpty =>
      'Nicio predare încă.\nCreați prima predare — camerele, contoarele și cheile sunt înregistrate pas cu pas.';

  @override
  String get handoverListTitle => 'Predări';

  @override
  String get handoverLockedText =>
      'Această predare nu mai poate fi modificată. Pentru corecturi, vă rugăm să creați o versiune nouă.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Citiri pentru fiecare contor în toate predările, cu diferențe de consum și grafic';

  @override
  String get handoverMetersSubtitle =>
      'Electricitate, gaz, apă, încălzire — cu verificare a plauzibilității';

  @override
  String get handoverMoveIn => 'Mutare în locuință';

  @override
  String get handoverMoveOut => 'Părăsirea locuinței';

  @override
  String get handoverNew => 'Predare';

  @override
  String get handoverNewTitle => 'Predare nouă';

  @override
  String get handoverNewVersionSubtitle =>
      'Copiază tot conținutul într-o predare nouă, editabilă; versiunea veche rămâne neschimbată.';

  @override
  String get handoverNewVersionTitle => 'Creați o versiune nouă';

  @override
  String get handoverNoAddress => '(fără adresă)';

  @override
  String get handoverNoHandoverYet => 'Nicio predare existentă încă.';

  @override
  String get handoverNoPreset => 'Niciun preset — camere standard';

  @override
  String get handoverNotFound => 'Predarea nu a fost găsită.';

  @override
  String get handoverNotesLabel => 'Observații';

  @override
  String get handoverOpenHtmlTemplate =>
      'Deschideți ca șablon HTML (cu export alb-negru)';

  @override
  String get handoverOpenStatus => 'deschisă';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Atenție: $countString de fotografii nu coincid cu hashul salvat sau lipsesc.',
      few:
          'Atenție: $countString fotografii nu coincid cu hashul salvat sau lipsesc.',
      one: 'Atenție: 1 fotografie nu coincide cu hashul salvat sau lipsește.',
    );
    return '$_temp0 Procesul-verbal nu poate fi considerat astfel neschimbat.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Această predare este semnată și blocată. Șablonul creează un document nou; originalul rămâne neschimbat.';

  @override
  String get handoverPdfRecheck => 'Verificați din nou';

  @override
  String get handoverPdfSubtitle =>
      'Creați, verificați și partajați (cu lanț hash)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Proces-verbal de predare-primire – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF al procesului-verbal';

  @override
  String get handoverPdfUnsignedBanner =>
      'Această predare nu este încă semnată. PDF-ul arată „nesemnat“ și niciun lanț hash.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Alegeți predarea';

  @override
  String get handoverPresetCreate => 'Creați';

  @override
  String get handoverPresetCreateTitle => 'Creați un preset';

  @override
  String handoverPresetCreated(String name) {
    return 'Presetul „$name“ a fost creat.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Presetul „$name“ va fi șters. Predările deja create rămân neschimbate.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Ștergeți presetul?';

  @override
  String get handoverPresetEditTitle => 'Editați presetul';

  @override
  String get handoverPresetFromHandover => 'Creați din predare';

  @override
  String get handoverPresetFromSubtitle =>
      'Preia camerele și contoarele unei predări';

  @override
  String get handoverPresetHelper =>
      'Precompletează camerele și contoarele noii predări';

  @override
  String get handoverPresetLabel => 'Preset pentru locuință (opțional)';

  @override
  String get handoverPresetManual => 'Creați manual';

  @override
  String get handoverPresetManualSubtitle => 'Introduceți numele și camerele';

  @override
  String get handoverPresetMetersKept =>
      'Contoarele presetului se păstrează. Contoarele le modificați cel mai simplu prin „Creați din predare“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de contoare',
      few: '$countString contoare',
      one: '1 contor',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Numele presetului';

  @override
  String get handoverPresetNameRequired => 'Vă rugăm să introduceți un nume.';

  @override
  String get handoverPresetNameStarLabel => 'Nume *';

  @override
  String get handoverPresetNameTitle => 'Denumiți presetul';

  @override
  String get handoverPresetRoomsHint => 'Bucătărie\nBaie\nHol';

  @override
  String get handoverPresetRoomsLabel => 'Camere (câte una pe rând)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de camere',
      few: '$countString camere',
      one: '1 cameră',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Niciun preset încă.\nCreați un preset sau creați unul dintr-o predare existentă — predările noi vor fi precompletate cu acesta printr-o atingere.';

  @override
  String get handoverPresetsTitle => 'Preseturi pentru locuință';

  @override
  String get handoverRoomsSubtitle =>
      'Verificați cameră cu cameră, înregistrați defectele cu fotografii';

  @override
  String get handoverSaving => 'Se salvează …';

  @override
  String get handoverSignedLocked => 'Semnat și blocat';

  @override
  String get handoverSignedStatus => 'semnat';

  @override
  String get handoverTenantLabel => 'Chiriaș';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Chiriaș: $tenant · Proprietar: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Istoricul probatoriu al tuturor defectelor acestei locuințe, de-a lungul mutării în și din locuință';

  @override
  String get handoverTitle => 'Predare';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Divergență găsită: datele salvate nu mai coincid cu hashul procesului-verbal. Pentru această predare nu există hashuri ale componentelor (date vechi), de aceea poziția nu poate fi determinată mai precis.';

  @override
  String get handoverVerifyOperation => 'Verificare';

  @override
  String get handoverVerifySubtitle =>
      'Recalculați și comparați lanțul hash și hashurile fotografiilor';

  @override
  String get handoverVerifySuccess =>
      'Verificare reușită: lanțul hash coincide.';

  @override
  String get handoverVerifyTitle => 'Verificați procesul-verbal';

  @override
  String get healthAuditFailedFallback => 'Auditul nu a putut fi executat.';

  @override
  String get healthDeleteAction => 'Ștergeți …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fișier(e) fără înregistrare în baza de date vor fi șterse definitiv:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nAceasta nu poate fi anulată.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… și încă $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Listează mai întâi fișierele și șterge doar după confirmarea dvs. expresă în dialog.';

  @override
  String get healthDeleteOrphansTitle => 'Ștergeți fișierele orfane?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ștergeți fișierele orfane ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Ștergeți definitiv';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de fișiere orfane șterse.',
      few: '$countString fișiere orfane șterse.',
      one: '1 fișier orfan șters.',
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

    return '$deletedString șterse, $failedString nu au putut fi șterse.';
  }

  @override
  String get healthNoResult => 'Niciun rezultat de audit disponibil.';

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

    return '$okString OK · $warningsString avertisment(e) · $errorsString erori. Auditul este pur de citire și nu modifică nimic.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Rezultat general: $label';
  }

  @override
  String get healthRepairNote =>
      'Doar la acțiunea dvs. expresă — auditul în sine nu repară și nu șterge nimic.';

  @override
  String get healthRepairSection => 'Acțiuni de reparare';

  @override
  String get healthRerunTooltip => 'Executați auditul din nou';

  @override
  String get healthRescheduleAction => 'Reprogramați';

  @override
  String get healthRescheduleFailedFallback =>
      'Mementourile nu au putut fi reprogramate. Vă rugăm să încercați din nou.';

  @override
  String get healthRescheduleSubtitle =>
      'Reprogramează toate mementourile din datele actuale (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Mementourile au fost reprogramate. Notă: erorile pluginului de notificări sunt înregistrate intern de sincronizarea mementourilor și nu sunt transmise ca excepții — o eroare silențioasă a pluginului nu poate fi, prin urmare, raportată individual aici.';

  @override
  String get healthRescheduleTitle => 'Reprogramați mementourile';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Avertisment';

  @override
  String get healthTitle => 'Audit de sănătate și protecție';

  @override
  String get htmlAddRow => 'Adăugați un rând';

  @override
  String get htmlBack => 'Înapoi';

  @override
  String get htmlBlockDivider => 'Linie de separare';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titlu $levelString';
  }

  @override
  String get htmlBlockList => 'Listă';

  @override
  String get htmlBlockNotEditable =>
      'Acest tip de bloc este întreținut în formular și poate fi aici doar mutat sau șters.';

  @override
  String get htmlBlockPageBreak => 'Întrerupere de pagină';

  @override
  String get htmlBlockParagraph => 'Paragraf';

  @override
  String get htmlBlockSignature => 'Semnătură';

  @override
  String get htmlBlockTable => 'Tabel';

  @override
  String get htmlBlocksStale =>
      'Formularul a fost modificat. Blocurile de mai jos sunt încă în starea veche.';

  @override
  String get htmlBwDescription =>
      'Alb-negru strict: text negru pur, suprafețe albe (anteturile tabelelor gri deschis), linii negre — pentru o imprimare curată și completare de mână.';

  @override
  String get htmlBwMode => 'Alb-negru (imprimare)';

  @override
  String get htmlChangeKindChanged => 'modificat';

  @override
  String get htmlChangeKindNew => 'nou';

  @override
  String get htmlChangeKindRemoved => 'eliminat';

  @override
  String get htmlClose => 'Închideți';

  @override
  String get htmlColorDescription =>
      'Previzualizare color, ca în designul șablonului. Pentru imprimări pe imprimante alb-negru merită modul alb-negru.';

  @override
  String get htmlColorMode => 'Culoare';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Coloana $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Vă rugăm să completați';

  @override
  String get htmlCreate => 'Creați';

  @override
  String get htmlDateFormatHint => 'ZZ.LL.AAAA';

  @override
  String get htmlDeleteBlock => 'Ștergeți blocul';

  @override
  String get htmlDeleteRow => 'Ștergeți rândul';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bloc de text $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Această ciornă diferă de șablonul gol:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Modificări față de șablon';

  @override
  String get htmlDirectHint =>
      'Atingeți un bloc pentru a-i modifica textul. Titlurile pot fi transformate în paragrafe și invers; blocurile pot fi mutate, șterse și inserate din nou.';

  @override
  String get htmlDocumentTitleLabel => 'Titlul documentului';

  @override
  String get htmlDraftNotFound => 'Această ciornă nu a fost găsită.';

  @override
  String get htmlDraftSaved => 'Ciornă salvată.';

  @override
  String get htmlEditListTitle => 'Editați lista';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Editați rândul $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Editați tabelul';

  @override
  String get htmlEditTextTitle => 'Editați textul';

  @override
  String get htmlExportAnyway => 'Exportați totuși';

  @override
  String get htmlInsertBlock => 'Inserați un bloc';

  @override
  String get htmlKindLabel => 'Tip';

  @override
  String get htmlLegalHint =>
      'Ajutor de formulare al acestei aplicații — nu este consultanță juridică. Termenele și cerințele de formă rezultă din contract și din lege.';

  @override
  String get htmlListHint => 'Un punct pe rând';

  @override
  String htmlLoadFailed(String error) {
    return 'Șablonul nu a putut fi încărcat.\n$error';
  }

  @override
  String get htmlMenuExport => 'Exportați PDF-ul (SAF)';

  @override
  String get htmlMenuPortfolio => 'Construiți dosarul de candidatură';

  @override
  String get htmlMenuPreview => 'Previzualizare PDF';

  @override
  String get htmlMenuShare => 'Partajați PDF-ul';

  @override
  String get htmlMenuVault => 'Salvați PDF-ul în seif';

  @override
  String get htmlModeDesign => 'Design și alb-negru';

  @override
  String get htmlModeDirect => 'Direct';

  @override
  String get htmlModeForm => 'Formular';

  @override
  String get htmlMoveDown => 'Mutați în jos';

  @override
  String get htmlMoveUp => 'Mutați în sus';

  @override
  String get htmlNewHeading => 'Titlu nou';

  @override
  String get htmlNewParagraph => 'Paragraf nou';

  @override
  String get htmlNoRows => 'Niciun rând încă.';

  @override
  String get htmlNoSignatureHint =>
      'Nicio semnătură salvată — va fi imprimată o linie. Semnăturile le gestionați în seif.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Acest șablon a fost modificat de la ultima salvare a acestei ciorne$versions. Ciorna dvs. rămâne neschimbată — câmpurile noi sau modificate ale șablonului este posibil să nu fie vizibile aici. Salvarea resetează această notă.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (ciornă: versiunea $draftVersion, șablon: versiunea $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Alegeți data';

  @override
  String get htmlPortfolioBuildTitle => 'Construiți dosarul de candidatură';

  @override
  String get htmlPortfolioBuilding => 'Se creează …';

  @override
  String get htmlPortfolioCertificates => 'Certificate din seif';

  @override
  String get htmlPortfolioCoverLetterLabel => 'Scrisoare de intenție (ciornă)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Pagină de titlu (ciornă)';

  @override
  String get htmlPortfolioCreate => 'Creați dosarul';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Dosarul se află în seif ($pagesString pagini):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dosar de candidatură creat';

  @override
  String get htmlPortfolioImage => 'Imagine';

  @override
  String get htmlPortfolioIntro =>
      'Ordinea: pagina de titlu, scrisoarea de intenție, acest CV, apoi certificatele. Certificatele sunt preluate ca pagini PDF (textul se păstrează) sau ca pagini-imagine — alte formate (de ex. DOCX) nu pot fi încorporate și nu sunt disponibile pentru selecție.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Selecția nu a putut fi încărcată.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Niciun document PDF sau imagine în seif.';

  @override
  String get htmlPortfolioNone => '— niciunul —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString de pagini',
      few: '• $label — $countString pagini',
      one: '• $label — 1 pagină',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNepreluate:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Șablonul „$id“ lipsește.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dosar de candidatură — $title';
  }

  @override
  String get htmlRegenerate => 'Regenerați';

  @override
  String get htmlRow => 'Rând';

  @override
  String get htmlSaveDraftTooltip => 'Salvați ciorna';

  @override
  String get htmlSignatureHint =>
      'Alegeți o semnătură salvată sau imprimați o linie.';

  @override
  String get htmlSignatureLineOption => 'Linie (fără imaginea semnăturii)';

  @override
  String get htmlStayHere => 'Rămâneți aici';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Antet: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Șablonul nu a fost găsit.';

  @override
  String get htmlTemplateTitle => 'Șablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Șablonul „$id“ nu mai este disponibil.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Note privind șablonul: $warnings';
  }

  @override
  String get htmlTextLabel => 'Text';

  @override
  String get htmlUnderstood => 'Am înțeles';

  @override
  String get htmlVaultSavedText =>
      'PDF-ul se află acum în seif și poate fi procesat în continuare acolo cu instrumentele PDF (îmbinare, semnare, gestionarea paginilor, anonimizare).';

  @override
  String get htmlVaultSavedTitle => 'Salvat în seif';

  @override
  String get htmlViewInVault => 'Vizualizați în seif';

  @override
  String get imageApplyCrop => 'Aplicați decuparea';

  @override
  String get imageClearStrokes => 'Ștergeți trasările';

  @override
  String get imageCrop => 'Decupare';

  @override
  String get imageDoneSave => 'Gata — salvați';

  @override
  String get imageDragHint => 'Trasați zona cu degetul sau cu mouse-ul.';

  @override
  String get imageDraw => 'Desenați';

  @override
  String get imageDrawHint =>
      'Desenați cu degetul sau cu mouse-ul pe imagine (roșu).';

  @override
  String get imageEditTitle => 'Editați imaginea';

  @override
  String get imageLoadFailed => 'Imaginea nu a putut fi încărcată';

  @override
  String get imageNoChanges => 'Nicio modificare.';

  @override
  String get imageReplace => 'Înlocuiți';

  @override
  String get imageReplaced => 'Imagine înlocuită.';

  @override
  String get imageRotate => 'Rotiți';

  @override
  String get imageSaveAsNew => 'Salvați ca fișier nou';

  @override
  String get imageSaveBody =>
      'Salvarea ca fișier nou creează un document nou în seif, iar originalul rămâne neschimbat. Înlocuirea suprascrie originalul în mod irevocabil.';

  @override
  String get imageSaveTitle => 'Salvați imaginea editată';

  @override
  String get imageSavedAsNew => 'Salvat ca document nou.';

  @override
  String get imageSaving => 'Se salvează …';

  @override
  String get imageStrokeLabel => 'Trasare:';

  @override
  String get imageStrokeMedium => 'Medie';

  @override
  String get imageStrokeThick => 'Groasă';

  @override
  String get imageStrokeThin => 'Subțire';

  @override
  String imageTitleEdited(String title) {
    return '$title (editat)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportat.';

  @override
  String get inventoryCsvTooltip => 'Exportați ca CSV';

  @override
  String get inventoryExportCancelled => 'Export anulat.';

  @override
  String get inventoryHtmlTooltip =>
      'Deschideți ca șablon HTML (inventar și listă de verificare, imprimare alb-negru)';

  @override
  String inventoryIntro(String title) {
    return 'Inventarul pentru „$title“ cu valori estimate — pentru asigurarea de locuință sau de mutare. Valorile sunt estimările dvs., nu o evaluare.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de obiecte',
      few: '$countString obiecte',
      one: '1 obiect',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'se încarcă …';

  @override
  String get inventoryNoBoxes => 'Nu există cutii.';

  @override
  String get inventoryOverview => 'Prezentare generală';

  @override
  String get inventoryPdfPreview => 'Previzualizare PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventar și listă de verificare – $title';
  }

  @override
  String get inventoryTitle => 'Inventar pentru asigurare';

  @override
  String get keysAdd => 'Chei';

  @override
  String get keysAddTitle => 'Adăugați chei';

  @override
  String get keysAllHandedOver =>
      'Toate cheile sunt marcate ca predate — nu lipsește niciuna pentru livrare ulterioară.';

  @override
  String keysDeleteMessage(String type) {
    return 'Înregistrarea „$type“ va fi ștearsă.';
  }

  @override
  String get keysDeleteTitle => 'Ștergeți înregistrarea cheii?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Livrare ulterioară a cheilor – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Documentați cheile lipsă (nepredate) ca livrare ulterioară (șablon HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Documentați livrarea ulterioară';

  @override
  String get keysEmpty => 'Nicio cheie înregistrată încă.';

  @override
  String get keysHandedOver => 'predată';

  @override
  String get keysHandedOverLabel => 'Predată';

  @override
  String get keysLabelLabel => 'Etichetă';

  @override
  String get keysNoLabel => 'fără etichetă';

  @override
  String get keysNotHandedOver => 'nepredată';

  @override
  String get keysQuantityLabel => 'Număr';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Chitanță pentru chei – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Chitanță precompletată pentru cheile predate (șablon HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Creați chitanța pentru chei';

  @override
  String get keysTitle => 'Lista cheilor';

  @override
  String get keysTypeLabel => 'Tipul cheii';

  @override
  String get labelsDecreaseStartTooltip => 'Reduceți poziția de start';

  @override
  String get labelsIncreaseStartTooltip => 'Măriți poziția de start';

  @override
  String get labelsLayoutCompact => 'Compact (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Aspect:';

  @override
  String get labelsLayoutLarge => 'Mare (2 × 4)';

  @override
  String get labelsLayoutList => 'Listă A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de etichete la începutul primei coli rămân libere.',
      few: '$countString etichete la începutul primei coli rămân libere.',
      one: '1 etichetă la începutul primei coli rămâne liberă.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Coală restantă: imprimarea începe de la eticheta';

  @override
  String get labelsListLayoutNote =>
      'În aspectul de listă nu există poziții fixe pentru etichete — poziția de start nu se aplică acolo.';

  @override
  String get labelsNewSheetNote =>
      'Coală nouă: imprimarea începe de la prima etichetă.';

  @override
  String get labelsNoneUnprinted =>
      'Nicio etichetă neimprimată. Dezactivați comutatorul pentru a imprima din nou toate etichetele.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString din $totalString cutii pe coală';
  }

  @override
  String get labelsOnlyUnprinted => 'Doar etichetele încă neimprimate';

  @override
  String get labelsShareButton => 'Partajați';

  @override
  String get labelsShareSubject => 'Etichete QR';

  @override
  String get labelsSheetSaved => 'Coală de etichete salvată.';

  @override
  String get labelsSheetShared => 'Coala de etichete a fost partajată.';

  @override
  String get labelsTitle => 'Coală de etichete QR';

  @override
  String get landlordAddressLabel => 'Adresa locuinței *';

  @override
  String landlordDocTitle(String address) {
    return 'Confirmare de domiciliu de la proprietar $address';
  }

  @override
  String get landlordFillAll =>
      'Vă rugăm să completați toate datele — previzualizarea va apărea apoi aici.';

  @override
  String get landlordLandlordLabel =>
      'Proprietar care oferă locuința / proprietar *';

  @override
  String get landlordMoveInDateLabel => 'Data mutării în locuință';

  @override
  String get landlordSaveToVault => 'Salvați în seif';

  @override
  String get landlordSavedToVault => 'PDF salvat în seif.';

  @override
  String get landlordSaving => 'Se salvează …';

  @override
  String get landlordTenantLabel => 'Persoana care se mută (chiriaș) *';

  @override
  String get ledgerAdd => 'Înregistrare';

  @override
  String get ledgerAmountLabel => 'Sumă';

  @override
  String get ledgerBalance => 'Sold';

  @override
  String get ledgerDateLabel => 'Dată';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Înregistrarea „$title“ va fi ștearsă.';
  }

  @override
  String get ledgerDeleteTitle => 'Ștergeți înregistrarea?';

  @override
  String get ledgerDeposit => 'Garanție';

  @override
  String get ledgerEmpty =>
      'Nicio înregistrare. Înregistrați aici garanția și plățile chiriei — acestea apar în procesul-verbal de predare-primire.';

  @override
  String get ledgerEntryTitle => 'Înregistrare în registru';

  @override
  String get ledgerExpense => 'Cheltuială';

  @override
  String get ledgerIncoming => 'Încasare';

  @override
  String get ledgerInvalidAmount => 'Vă rugăm să introduceți o sumă validă.';

  @override
  String get ledgerLocalNote =>
      'Registru de casă pur local pentru garanție și chirie. Nu se efectuează nicio plată și nu este necesar niciun IBAN.';

  @override
  String get ledgerNoteLabel => 'Notă';

  @override
  String get ledgerRent => 'Chirie';

  @override
  String get ledgerTitleLabel => 'Denumire *';

  @override
  String get legalBackupText =>
      'Copiile de rezervă sunt criptate cu AES-256-GCM; cheia este derivată din parola dvs. prin PBKDF2 (210.000 de iterații). Nu există recuperare a parolei: parolă pierdută = copie de rezervă pierdută.';

  @override
  String get legalBackupTitle => 'Copie de rezervă și parolă';

  @override
  String get legalDeadlinesText =>
      'Toate termenele limită (de ex. schimbarea domiciliului la biroul de evidență a populației, termenele de preaviz, cererea de redirecționare a corespondenței) sunt valori orientative, fără caracter obligatoriu. Termenele legale pot diferi în funcție de localitate, contract și caz individual — verificați local și în contract. Aplicația nu oferă consultanță juridică.';

  @override
  String get legalDeadlinesTitle =>
      'Termene limită în lista de verificare, documente și abonamente';

  @override
  String get legalDepositRentText =>
      'Registrul de garanție și chirie este o înregistrare pur privată, locală. Nu se efectuează plăți prin aplicație, nu este necesar niciun IBAN și nu este integrat niciun serviciu de plată.';

  @override
  String get legalDepositRentTitle => 'Garanție și chirie';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma scurtă (pe fiecare PDF al procesului-verbal): $shortText';
  }

  @override
  String get legalHandoverTitle =>
      'Proces-verbal de predare-primire și semnături';

  @override
  String get legalHashChainText =>
      'Fiecare proces-verbal semnat conține un lanț hash SHA-256. Acesta face vizibile modificările ulterioare ale datelor înregistrate (verificare posibilă în aplicație). Nu împiedică modificările și nu înlocuiește procedurile notariale sau oficiale.';

  @override
  String get legalHashChainTitle => 'Lanț hash';

  @override
  String get legalInventoryText =>
      'Valorile înregistrate în inventar sunt estimări ale utilizatorului. Ele nu reprezintă o evaluare și nici o promisiune din partea unei asigurări.';

  @override
  String get legalInventoryTitle =>
      'Inventar pentru asigurare și valori estimate';

  @override
  String get legalPrivacyText =>
      'UmzugTresor nu colectează date, nu operează servere, nu integrează SDK-uri terțe și nu are permisiune pentru internet sau starea rețelei. Toate datele rămân local pe dispozitiv. Exporturile au loc doar dacă le salvați sau partajați activ prin dialogul de sistem. Politica completă de confidențialitate se află în proiect la docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Confidențialitate';

  @override
  String get legalRedactionText =>
      'Anonimizarea funcționează pe bază de raster: pagina este randată ca imagine, zonele alese sunt înnegrite ca pixeli, iar rezultatul este un PDF nou fără strat de text. Conținutul anonimizat nu este inclus în rezultat. Originalul rămâne neschimbat pe dispozitiv — verificați întotdeauna rezultatul înainte de a-l transmite și nu transmiteți niciodată originalul din greșeală.';

  @override
  String get legalRedactionTitle => 'Anonimizare PDF';

  @override
  String get legalRemindersText =>
      'Mementourile sunt programate local cu alarme inexacte (în jurul orei 09:00). În funcție de producătorul dispozitivului și de optimizarea bateriei, acestea pot sosi cu întârziere. Pentru termene critice, setați suplimentar o alarmă proprie.';

  @override
  String get legalRemindersTitle => 'Mementouri';

  @override
  String get legalTitle => 'Aspecte juridice și note';

  @override
  String get metersAdd => 'Contor';

  @override
  String get metersAddTitle => 'Adăugați indexul contorului';

  @override
  String get metersCheckTitle => 'Verificați indexul contorului';

  @override
  String get metersConfirmValue => 'Valoarea este corectă — salvați';

  @override
  String get metersCourseEmpty =>
      'Niciun index de contor în predările acestei locuințe încă.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Valoare inițială';

  @override
  String get metersCourseTitle => 'Evoluția contorului';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Total $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Index nou *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Indexul nou ($current) este MAI MIC decât indexul vechi ($previous). Acest lucru este neobișnuit și poate indica o eroare de citire sau de introducere.\n\nSalvați doar dacă valoarea este cu adevărat corectă (de ex. înlocuirea contorului). Avertismentul confirmat este indicat în procesul-verbal.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Indexul contorului pentru $type va fi șters.';
  }

  @override
  String get metersDeleteTitle => 'Ștergeți indexul contorului?';

  @override
  String get metersEditTitle => 'Editați indexul contorului';

  @override
  String get metersEmpty => 'Niciun index de contor înregistrat încă.';

  @override
  String get metersInvalidReading =>
      'Vă rugăm să introduceți un index nou valid.';

  @override
  String get metersNoPhoto => 'Nicio fotografie';

  @override
  String get metersNumberLabel => 'Numărul contorului';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Vechi: $old · Nou: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotografie';

  @override
  String get metersPhotoPresent => 'Fotografie existentă';

  @override
  String get metersPreviousLabel => 'Index vechi (opțional)';

  @override
  String get metersTitle => 'Indici ai contoarelor';

  @override
  String get metersTypeElectricity => 'Electricitate';

  @override
  String get metersTypeGas => 'Gaz';

  @override
  String get metersTypeHeating => 'Încălzire';

  @override
  String get metersTypeLabel => 'Tipul contorului';

  @override
  String get metersTypeOther => 'Altul';

  @override
  String get metersTypeWaterCold => 'Apă rece';

  @override
  String get metersTypeWaterWarm => 'Apă caldă';

  @override
  String get metersUnitLabel => 'Unitate';

  @override
  String get metersWarningLine => '⚠ Avertismentul a fost confirmat';

  @override
  String get moneyEnterAmount => 'Vă rugăm să introduceți suma';

  @override
  String get moneyInvalidAmount => 'Sumă nevalidă (de ex. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Suma nu poate fi negativă';

  @override
  String get moreAboutText =>
      'Offline-first · fără cont · fără reclame · fără urmărire. Toate datele rămân pe acest dispozitiv; aplicația folosește internetul doar pentru verificarea actualizărilor.';

  @override
  String get moreBackupSubtitle =>
      'Creați sau importați o copie de rezervă criptată .utvault';

  @override
  String get moreLegalSubtitle =>
      'Note privind răspunderea, termene limită, confidențialitate';

  @override
  String get moreSearchSubtitle => 'Căutați în toate modulele (local, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Design, mementouri, import de fotografii';

  @override
  String get moreStorageSubtitle =>
      'Vizualizați consumul de stocare și verificarea fișierelor';

  @override
  String get moreTemplatesSubtitle =>
      'CV, rezilieri, factură și multe altele — alegeți designul, completați, salvați ca PDF';

  @override
  String get moreTemplatesTitle => 'Șabloane și CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nSumă: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Modificați';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Cazul „$title“ va fi șters definitiv împreună cu înregistrările sale foto.';
  }

  @override
  String get moveCaseDeleteTitle => 'Ștergeți cazul?';

  @override
  String get moveCaseDeleteTooltip => 'Ștergeți cazul';

  @override
  String get moveCaseFallbackTitle => 'Caz';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opțional: legați factura/chitanța de cumpărare';

  @override
  String get moveCaseNoLink => 'Nicio legătură';

  @override
  String get moveCaseNoReceiptLinked => 'Nicio chitanță legată';

  @override
  String get moveCaseNotFound => 'Cazul nu a fost găsit.';

  @override
  String get moveCasePhotoImportFailed => 'Fotografia nu a putut fi importată';

  @override
  String get moveCasePhotoRemoveTooltip => 'Eliminați fotografia';

  @override
  String get moveCasePhotosLoadFailed =>
      'Fotografiile nu au putut fi încărcate';

  @override
  String get moveCasePickReceiptTitle => 'Alegeți chitanța';

  @override
  String get moveCaseSectionPhotos => 'Fotografii';

  @override
  String get moveCaseSectionReceipt => 'Chitanță de cumpărare din seif';

  @override
  String get moveCaseStatusClosed => 'închis';

  @override
  String get moveCaseStatusInProgress => 'în curs de procesare';

  @override
  String get moveCaseStatusOpen => 'deschis';

  @override
  String get moveCaseStatusResolved => 'rezolvat';

  @override
  String get moveCaseTypeDamage => 'Deteriorare';

  @override
  String get moveCaseTypeReturn => 'Retur';

  @override
  String get moveCaseVaultError => 'Seiful nu a putut fi încărcat.';

  @override
  String get moveCaseVaultLoading => 'Se încarcă seiful …';

  @override
  String get moveCasesAddLabel => 'Caz';

  @override
  String get moveCasesCreate => 'Creați';

  @override
  String get moveCasesCreateTitle => 'Creați un caz';

  @override
  String get moveCasesEmpty =>
      'Niciun caz încă. Înregistrați aici retururile și deteriorările — cu fotografii și chitanța de cumpărare din seif.';

  @override
  String get moveCasesFieldAmount => 'Sumă (opțional)';

  @override
  String get moveCasesFieldDescription => 'Descriere';

  @override
  String get moveCasesFieldTitle => 'Titlu *';

  @override
  String get moveCasesTitle => 'Retururi și deteriorări';

  @override
  String get moveDetailBoxesSubtitle =>
      'Creați cutii, înregistrați obiecte, mențineți starea';

  @override
  String get moveDetailBoxesTitle => 'Cutii';

  @override
  String get moveDetailCasesSubtitle =>
      'Cazuri cu fotografii, stare și chitanță de cumpărare din seif';

  @override
  String get moveDetailChecklistSubtitle =>
      'Listă de verificare germană pentru mutare, cu termene limită raportate la ziua mutării';

  @override
  String get moveDetailCostsSubtitle =>
      'Costurile mutării cu bară de progres al bugetului și chitanțe';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Mutarea „$title“ va fi ștearsă definitiv împreună cu toate cutiile, obiectele, punctele din lista de verificare și costurile.';
  }

  @override
  String get moveDetailDeleteTitle => 'Ștergeți mutarea?';

  @override
  String get moveDetailFindSubtitle =>
      'Căutați un obiect — locație, cameră de destinație și stare dintr-o privire';

  @override
  String get moveDetailFindTitle => 'Unde este …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'De la: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Exportați inventarul cu valori estimate ca PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Coală A4 cu marcaje de tăiere ca PDF';

  @override
  String get moveDetailMovingDayOpen => 'Ziua mutării este deschisă';

  @override
  String get moveDetailScanSubtitle =>
      'Scanați eticheta — cutia se deschide direct (offline)';

  @override
  String get moveDetailTitle => 'Mutare';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Cutia $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontare: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Lățimea ușii $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Introduceți un termen de căutare — se caută în cutii, obiecte și notele acestora (inclusiv lățimea ușii, scara și demontarea). Totul offline.';

  @override
  String get moveFindFieldLabel => 'Căutați obiect, cameră sau notă';

  @override
  String get moveFindHintExample => 'de ex. bormașină, bucătărie, scară';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Locație: ';

  @override
  String get moveFindNoRoom => 'nicio cameră de destinație';

  @override
  String moveFindNotFound(String query) {
    return 'Nimic găsit pentru „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Camera de destinație $room';
  }

  @override
  String get moveFindSearchFailed => 'Căutarea nu a putut fi executată.';

  @override
  String moveFindStairs(String note) {
    return '\nScară/acces: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Stare: $status';
  }

  @override
  String get moveFindTitle => 'Unde este …?';

  @override
  String get moveFormBudgetLabel => 'Buget (opțional)';

  @override
  String get moveFormChecklistNote =>
      'La creare, lista de verificare germană pentru mutare este creată automat, cu termene limită relative la ziua mutării.';

  @override
  String get moveFormEditTitle => 'Editați mutarea';

  @override
  String get moveFormInvalidAmount => 'Sumă nevalidă';

  @override
  String get moveFormMovingDayLabel => 'Ziua mutării';

  @override
  String get moveFormMovingDayUnset =>
      'Nestabilită încă (termenele listei de verificare au nevoie de ea)';

  @override
  String get moveFormNewAddress => 'Adresă nouă';

  @override
  String get moveFormNewTitle => 'Mutare nouă';

  @override
  String get moveFormOldAddress => 'Adresă veche';

  @override
  String get moveFormSaving => 'Se salvează …';

  @override
  String get moveFormTitleLabel => 'Titlu *';

  @override
  String get moveFormTitleRequired => 'Vă rugăm să introduceți titlul';

  @override
  String get moveListAddLabel => 'Mutare';

  @override
  String get moveListEmpty =>
      'Nicio mutare încă.\nCreați o mutare — lista de verificare germană pentru mutare este creată automat, cu termene limită.';

  @override
  String get moveListTitle => 'Mutări';

  @override
  String moveListToAddress(String address) {
    return 'Către: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Ziua mutării: $date';
  }

  @override
  String get moveMovingDayOpen => 'Ziua mutării încă deschisă';

  @override
  String get moveNotFound => 'Mutarea nu a fost găsită.';

  @override
  String get moveSectionStatus => 'Stare';

  @override
  String get moveStatusActive => 'Activă';

  @override
  String get moveStatusArchived => 'Arhivată';

  @override
  String get moveStatusDone => 'Finalizată';

  @override
  String get moveStatusPlanning => 'În planificare';

  @override
  String get navHandover => 'Predare';

  @override
  String get navMore => 'Mai multe';

  @override
  String get navMove => 'Mutare';

  @override
  String get navStart => 'Start';

  @override
  String get navVault => 'Seif';

  @override
  String get notifyChannelDescription =>
      'Mementouri pentru termenele de reziliere și de expirare (local, fără server).';

  @override
  String get notifyChannelName => 'Mementouri pentru termene limită';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Termen limită: $title';
  }

  @override
  String get notifyDepositBody =>
      'Termenul stabilit de dvs. pentru returnarea garanției a fost atins — verificați situația.';

  @override
  String get notifyDepositTitle => 'Garanție: returnare scadentă';

  @override
  String get notifyExpiryBody =>
      'Contractul/documentul expiră în curând — verificați acum.';

  @override
  String get notifyGuaranteeBody =>
      'Sfârșitul garanției legale introdus de dvs. se apropie — indicație proprie, nu consultanță juridică.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garanția legală (indicație proprie) se încheie: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Ultima zi de reziliere se apropie — verificați acum.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Reziliere cel târziu: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Termenul stabilit de dvs. pentru decontul costurilor suplimentare a fost atins — verificați situația.';

  @override
  String get notifyUtilitiesTitle =>
      'Decontul costurilor suplimentare: termen limită';

  @override
  String get notifyWarrantyBody =>
      'Garanția înregistrată se încheie în curând — verificați acum.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garanția expiră: $title';
  }

  @override
  String get offlineNote =>
      'Totul rămâne pe dispozitivul dvs. — internet doar pentru verificarea actualizărilor, fără cont, fără reclame.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString de zile',
      few: '$valueString zile',
      one: '1 zi',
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
      other: '$valueString luni',
      few: '$valueString luni',
      one: '1 lună',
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
      other: '$valueString de săptămâni',
      few: '$valueString săptămâni',
      one: '1 săptămână',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Continuați';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor nu are nevoie de cont și nici de cloud. Toate funcțiile rulează pe acest dispozitiv și toate datele rămân aici. Aplicația folosește internetul doar pentru verificarea actualizărilor — un mic fișier de versiune, fără ca datele să părăsească dispozitivul.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Procese-verbale de predare-primire cu lanț hash și semnături, cutii cu etichete QR și scanner, listă de verificare cu termene limită — plus seiful pentru documente, abonamente și cardul de urgență.';

  @override
  String get onboardingPage2Title => 'Predare, mutare, seif';

  @override
  String get onboardingPage3Text =>
      'Deoarece nimic nu se află într-un cloud, vă salvați singur datele: ca fișier criptat .utvault, cu parola dvs. Parolă pierdută = copie de rezervă pierdută. Creați regulat o copie de rezervă la „Mai multe → Copie de rezervă“.';

  @override
  String get onboardingPage3Title => 'Copia de rezervă este sarcina dvs.';

  @override
  String get onboardingSkip => 'Omiteți';

  @override
  String get onboardingStart => 'Să începem';

  @override
  String get onboardingWelcome => 'Bine ați venit';

  @override
  String get pdfApply => 'Aplicați';

  @override
  String get pdfBackgroundLabel => 'Fundal:';

  @override
  String get pdfBold => 'Îngroșat';

  @override
  String get pdfColorBlack => 'Negru';

  @override
  String get pdfColorBlue => 'Albastru';

  @override
  String get pdfColorChoose => 'Alegeți culoarea';

  @override
  String get pdfColorFieldLabel => 'Culoare';

  @override
  String get pdfColorGreen => 'Verde';

  @override
  String get pdfColorGrey => 'Gri';

  @override
  String get pdfColorLabel => 'Culoare:';

  @override
  String get pdfColorPicker => 'Selector de culori';

  @override
  String get pdfColorRed => 'Roșu';

  @override
  String get pdfColorSampled => 'Culoare preluată din pagină.';

  @override
  String get pdfColorWhite => 'Alb';

  @override
  String get pdfColorYellow => 'Galben';

  @override
  String get pdfContinueToPlacement => 'Continuați către plasare';

  @override
  String get pdfCoverApplied =>
      'Zonă acoperită (fișier de lucru nou). Acum puteți plasa text sau o imagine în acest loc sau puteți exporta rezultatul.';

  @override
  String get pdfCoverArea => 'Acoperiți zona';

  @override
  String get pdfCoverFailed => 'Acoperirea a eșuat';

  @override
  String get pdfCoverImageHere => 'Plasați imaginea aici';

  @override
  String get pdfCoverInfoBody =>
      'Dreptunghiul va fi suprapus cu culoare. Conținutul de dedesubt rămâne în fișier și poate fi copiat — pentru eliminarea definitivă, vă rugăm să folosiți „Anonimizare reală“.';

  @override
  String get pdfCoverInfoTitle => 'Doar acoperire vizuală';

  @override
  String get pdfCoverPhotoHint =>
      'Notă: peste fotografii sau modele, acoperirea poate fi vizibilă. Pentru astfel de locuri, „Anonimizarea“ este alegerea mai curată.';

  @override
  String get pdfCoverPlaceTextTitle => 'Plasați text în acest loc';

  @override
  String get pdfCoverTextHere => 'Plasați text aici';

  @override
  String get pdfDragAreaHint => 'Trasați zona cu degetul sau cu mouse-ul:';

  @override
  String get pdfDuplicate => 'Duplicați';

  @override
  String get pdfEditAddTextBlock => 'Adăugați un bloc de text';

  @override
  String get pdfEditAllHidden => 'Toate elementele sunt ascunse.';

  @override
  String get pdfEditApplyElements => 'Scrieți elementele pe pagină';

  @override
  String get pdfEditApplyFailed => 'Aplicarea a eșuat';

  @override
  String get pdfEditElementsHeading => 'Elemente (ordinea de desenare):';

  @override
  String get pdfEditElementsMode => 'Elemente';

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
      other: '$countString de elemente',
      few: '$countString elemente',
      one: '1 element',
    );
    return '$_temp0 scrise pe pagina $pageString (fișier nou).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Fontul este reprodus cât mai asemănător posibil. Fontul original este conținut doar parțial în fișier și nu poate fi reutilizat exact.';

  @override
  String get pdfEditInfoBody =>
      '„Editați rândul“: atingeți un rând de text și înlocuiți-l vizual — textul original rămâne în fișier și poate fi în continuare găsit și copiat; eliminarea definitivă este posibilă doar prin „Anonimizare“. „Elemente“: plasați text nou, imagini și semnături pe pagină. Semnătura este inserată ca imagine — nu este o semnătură digitală (criptografică).';

  @override
  String get pdfEditInfoTitle => 'Două căi pe o pagină';

  @override
  String get pdfEditLineMode => 'Editați rândul';

  @override
  String get pdfEditLineReplaced =>
      'Rând înlocuit (fișier nou). Textul original rămâne în fișier și poate fi copiat.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de rânduri de text detectate — atingeți un rând.',
      few: '$countString rânduri de text detectate — atingeți un rând.',
      one: '1 rând de text detectat — atingeți un rând.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Un text de înlocuire mai lung nu este încadrat automat ca în Word. După înlocuire, verificați dacă totul încape pe pagină.';

  @override
  String get pdfEditNewLineText => 'Text nou pentru rând';

  @override
  String get pdfEditNoLineHere => 'Niciun rând de text în acest loc.';

  @override
  String get pdfEditNoTextLayer =>
      'Această pagină nu are strat de text (scanare) — editarea rândurilor nu este posibilă, dar elementele da.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → redesenat ca $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Pagina nu a putut fi încărcată';

  @override
  String get pdfEditReplaceAction => 'Înlocuiți';

  @override
  String get pdfEditReplaceLineTitle => 'Înlocuiți rândul (vizual)';

  @override
  String get pdfEditShowLines => 'Afișați rândurile detectate';

  @override
  String get pdfEditTitle => 'Editați pagina';

  @override
  String get pdfEditToggleVisibility => 'Afișați/ascundeți';

  @override
  String get pdfEditUnknownFont => 'font necunoscut';

  @override
  String get pdfEnterText => 'Vă rugăm să introduceți un text.';

  @override
  String get pdfExportCancelled => 'Export anulat.';

  @override
  String get pdfExportCancelledShort => 'Anulat.';

  @override
  String get pdfExportCurrent => 'Exportați starea actuală';

  @override
  String get pdfExportCurrentSaved => 'Starea actuală salvată.';

  @override
  String get pdfExportCurrentShared => 'Starea actuală a fost partajată.';

  @override
  String get pdfExportFileSaved => 'Fișier salvat.';

  @override
  String get pdfExportFileShared => 'Fișierul a fost partajat.';

  @override
  String get pdfExportNewPdfSaved => 'PDF nou salvat.';

  @override
  String get pdfExportNewPdfShared => 'PDF-ul nou a fost partajat.';

  @override
  String get pdfExportPdfSaved => 'PDF salvat.';

  @override
  String get pdfExportPdfShared => 'PDF-ul a fost partajat.';

  @override
  String get pdfExportRedactedSaved => 'PDF anonimizat salvat.';

  @override
  String get pdfExportRedactedShared => 'PDF-ul anonimizat a fost partajat.';

  @override
  String get pdfExportResult => 'Exportați rezultatul';

  @override
  String get pdfExportResultInAppFolder =>
      'Rezultatul se află în dosarul aplicației (export anulat).';

  @override
  String get pdfExportStampedSaved => 'PDF ștampilat salvat.';

  @override
  String get pdfExportStampedShared => 'PDF-ul ștampilat a fost partajat.';

  @override
  String get pdfEyedropper => 'Pipetă';

  @override
  String get pdfImage => 'Imagine';

  @override
  String get pdfItalic => 'Cursiv';

  @override
  String get pdfLine => 'Linie';

  @override
  String get pdfLoadFailed => 'PDF-ul nu a putut fi citit';

  @override
  String get pdfLock => 'Blocați';

  @override
  String get pdfMoveDown => 'Mutați în jos';

  @override
  String get pdfMoveUp => 'Mutați în sus';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Pagina $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Adnotări';

  @override
  String get pdfObjectsEmptyBody =>
      'Acest PDF nu conține adnotări și nici câmpuri de formular.';

  @override
  String get pdfObjectsEmptyTitle => 'Nu există obiecte';

  @override
  String get pdfObjectsFormFields => 'Câmpuri de formular';

  @override
  String get pdfObjectsInfoBody =>
      'Obiectele eliminate dispar cu adevărat din rezultat (fără suprapunere cu culoare). Câmpurile de formular nu apar suplimentar ca adnotări — adnotarea lor widget este eliminată împreună cu câmpul.';

  @override
  String get pdfObjectsInfoTitle => 'Adnotări și câmpuri de formular';

  @override
  String get pdfObjectsLoadFailed => 'Obiectele nu au putut fi citite';

  @override
  String get pdfObjectsRemoveConfirm => 'Eliminați';

  @override
  String get pdfObjectsRemoveFailed => 'Eliminarea a eșuat';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString de obiecte vor fi eliminate dintr-o copie de lucru nouă. Originalul rămâne neschimbat.',
      few:
          '$countString obiecte vor fi eliminate dintr-o copie de lucru nouă. Originalul rămâne neschimbat.',
      one:
          '1 obiect va fi eliminat dintr-o copie de lucru nouă. Originalul rămâne neschimbat.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Eliminați selecția ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Eliminați obiectele?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString de obiecte eliminate (fișier de lucru nou). Exportați rezultatul dacă totul este în regulă.',
      few:
          '$countString obiecte eliminate (fișier de lucru nou). Exportați rezultatul dacă totul este în regulă.',
      one:
          '1 obiect eliminat (fișier de lucru nou). Exportați rezultatul dacă totul este în regulă.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Eliminați obiecte';

  @override
  String get pdfObjectsUnnamed => '(fără nume)';

  @override
  String get pdfPageColon => 'Pagina:';

  @override
  String get pdfPageLoadFailed => 'Pagina nu a putut fi randată';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Aplicați ordinea';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString de pagini vor fi eliminate din copia de lucru (originalul rămâne neschimbat).',
      few:
          '$countString pagini vor fi eliminate din copia de lucru (originalul rămâne neschimbat).',
      one:
          '1 pagină va fi eliminată din copia de lucru (originalul rămâne neschimbat).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Ștergeți selecția';

  @override
  String get pdfPagesDeleteTitle => 'Ștergeți paginile?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de pagini șterse.',
      few: '$countString pagini șterse.',
      one: '1 pagină ștearsă.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Ștergerea, sortarea, rotirea și divizarea paginilor lucrează structural — textul paginilor rămâne text. Textul existent nu poate fi modificat. Originalul rămâne neschimbat; exportați rezultatul la final.';

  @override
  String get pdfPagesInfoTitle => 'Textul se păstrează';

  @override
  String get pdfPagesOrderApplied => 'Ordinea nouă a fost preluată.';

  @override
  String get pdfPagesRotateFirst => 'Rotiți (prima selecție)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString rotită cu 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de pagini selectate.',
      few: '$countString pagini selectate.',
      one: '1 pagină selectată.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Divizați la selecție';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Intervalul de pagini $startString–$endString salvat ca fișier separat.';
  }

  @override
  String get pdfPagesSplitShared => 'Intervalul a fost partajat.';

  @override
  String get pdfPagesTapToSelect => 'Atingeți paginile pentru selectare.';

  @override
  String get pdfPagesTitle => 'Gestionați paginile';

  @override
  String get pdfPick => 'Alegeți PDF-ul';

  @override
  String pdfPickOther(String name) {
    return 'Alegeți alt PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Plasați imaginea';

  @override
  String get pdfPlaceTextTitle => 'Plasați textul';

  @override
  String get pdfPlacementApply => 'Plasați și exportați ca PDF nou';

  @override
  String get pdfPlacementFailed => 'Plasarea a eșuat';

  @override
  String get pdfPlacementHint =>
      'Trageți elementul cu degetul, scalați-l cu mânerul din colțul din dreapta jos. Originalul rămâne neschimbat — rezultatul este un fișier nou.';

  @override
  String get pdfPlacementUnknownElement => 'Element necunoscut.';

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

    return 'Poziție: $xString × $yString pt · Lățime: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Acoperiți dreptunghiul cu culoare, apoi plasați text/imagine';

  @override
  String get pdfProCreatePdf => 'Creați PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Compuneți pagini goale (text, imagine, forme) și salvați-le în seif';

  @override
  String get pdfProCurrentDate => 'Data curentă';

  @override
  String get pdfProEnterStampText =>
      'Vă rugăm să introduceți mai întâi un text pentru ștampilă.';

  @override
  String get pdfProFavorites => 'Favorite';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Favoritele pentru ștampile nu au putut fi încărcate';

  @override
  String get pdfProInfoBody =>
      'PDF Pro lucrează structural: textul existent se păstrează și poate fi copiat. Limită sinceră: textul existent poate fi înlocuit doar vizual (acoperit și rescris) — textul original rămâne în fișier; eliminarea definitivă este posibilă doar prin anonimizarea pe bază de raster. Originalul rămâne întotdeauna neschimbat.';

  @override
  String get pdfProInfoTitle => 'Editare reală cu strat de text';

  @override
  String get pdfProManagePagesSubtitle =>
      'Ștergeți, resortați, rotiți, divizați — cu previzualizare';

  @override
  String get pdfProManageSignatures => 'Gestionați semnăturile salvate';

  @override
  String get pdfProManageSignaturesSubtitle => 'Creați, vizualizați, ștergeți';

  @override
  String get pdfProObjectsSubtitle =>
      'Listați și ștergeți adnotările și câmpurile de formular';

  @override
  String get pdfProPageEditor => 'Editați pagina (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Atingeți un rând și înlocuiți-l — sau plasați text, imagini și semnături pe pagină';

  @override
  String get pdfProPageNumbers => 'Numere de pagină („Pagina X din Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de pagini',
      few: '$countString pagini',
      one: '1 pagină',
    );
    return 'Alegeți alt PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle =>
      'Fotografie sau imagine dintr-un fișier';

  @override
  String get pdfProPlaceSignature => 'Plasați semnătura salvată';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Inserați o semnătură reutilizabilă';

  @override
  String get pdfProPlaceStamp => 'Plasați ștampila';

  @override
  String get pdfProPlaceStampSubtitle => 'Text în cadru, roșu sau gri';

  @override
  String get pdfProPlaceTextSubtitle => 'Text liber cu dimensiune și culoare';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Căutați text, acoperiți-l și rescrieți-l — textul original rămâne în fișier';

  @override
  String get pdfProSaveFavorite => 'Salvați ca favorit';

  @override
  String get pdfProStampAction => 'Ștampilați';

  @override
  String get pdfProStampAllTitle => 'Ștampilați pe toate paginile';

  @override
  String get pdfProStampPages => 'Ștampilați numerele de pagină / data';

  @override
  String get pdfProStampPagesSubtitle => 'Pe toate paginile, jos la centru';

  @override
  String get pdfRectangle => 'Dreptunghi';

  @override
  String get pdfReplaceAnyway => 'Înlocuiți totuși';

  @override
  String get pdfReplaceApplyExport => 'Înlocuiți și exportați ca PDF nou';

  @override
  String get pdfReplaceBgSampled => 'Culoarea de fundal preluată din pagină.';

  @override
  String get pdfReplaceCaseSensitive => 'Țineți cont de majuscule/minuscule';

  @override
  String get pdfReplaceEnterQuery =>
      'Vă rugăm să introduceți un text de căutat.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Vă rugăm să introduceți un text de înlocuire.';

  @override
  String get pdfReplaceFailed => 'Înlocuirea a eșuat';

  @override
  String get pdfReplaceFontNote =>
      'Fontul este reprodus cât mai asemănător posibil. Fontul original este conținut doar parțial în fișier și nu poate fi reutilizat exact. Un text de înlocuire mai lung nu este încadrat automat ca în Word — după înlocuire, verificați dacă totul încape pe pagină.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Dimensiunea fontului trebuie să fie mai mare decât 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString de rezultate găsite. Atingeți un rezultat marcat pentru a-l înlocui.',
      few:
          '$countString rezultate găsite. Atingeți un rezultat marcat pentru a-l înlocui.',
      one: '1 rezultat găsit. Atingeți un rezultat marcat pentru a-l înlocui.',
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
      other: '$countString de rezultate pe această pagină',
      few: '$countString rezultate pe această pagină',
      one: '1 rezultat pe această pagină',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Textul nou este scris peste locul acoperit. Textul original rămâne în fișier și poate fi în continuare găsit și copiat. Pentru a elimina definitiv textul, folosiți „Anonimizarea“.';

  @override
  String get pdfReplaceInfoTitle => 'Înlocuire vizuală';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Niciun rezultat pentru „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Niciun rezultat pentru „$query“. Notă: pagina/paginile $pages nu au strat de text (scanare) — acolo nu se poate căuta.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Pagina/paginile $pages nu au strat de text (scanare) și nu au fost căutate.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nÎnlocuirea rămâne astfel vizibilă în document. Înlocuiți totuși?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Înlocuirea ar putea fi vizibilă';

  @override
  String get pdfReplaceReplacementLabel => 'Text de înlocuire';

  @override
  String get pdfReplaceSearchLabel => 'Text de căutat';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Vă rugăm să selectați mai întâi un rezultat.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Selectat: „$text“ (pagina $pageString';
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
  String get pdfReplaceTitle => 'Înlocuiți textul (vizual)';

  @override
  String get pdfSaveSafTooltip => 'Salvați PDF-ul (SAF)';

  @override
  String get pdfSaved => 'PDF salvat.';

  @override
  String get pdfSearchButton => 'Căutați';

  @override
  String get pdfSearchFailed => 'Căutarea a eșuat';

  @override
  String pdfSelectedElement(String label) {
    return 'Selectat: $label';
  }

  @override
  String get pdfShareTooltip => 'Partajați PDF-ul';

  @override
  String get pdfShared => 'PDF-ul a fost partajat.';

  @override
  String get pdfSignature => 'Semnătură';

  @override
  String get pdfSizePtLabel => 'Dimensiune (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Dimensiune: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Atingeți pagina …';

  @override
  String get pdfText => 'Text';

  @override
  String get pdfTextColorLabel => 'Culoarea textului:';

  @override
  String get pdfToolsCompress => 'Comprimați PDF-ul';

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

    return 'Rezultatul ($resultBytesString octeți) nu este mai mic decât originalul ($originalBytesString octeți). Nu s-a exportat nimic — originalul rămâne fișierul mai bun.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Recodați paginile ca imagini — sincer, cu compararea dimensiunilor';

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

    return 'Comprimat: $originalBytesString → $resultBytesString octeți.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Încorporați semnătura';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Plasați liber pe pagină o semnătură salvată sau nouă (nu este semnătură calificată)';

  @override
  String get pdfToolsHowBody =>
      'Paginile sunt procesate pe dispozitiv ca imagini. Rezultatul este un PDF nou fără strat de text (paginile nu pot fi căutate) și fără metadatele originalului. Originalul rămâne întotdeauna neschimbat.';

  @override
  String get pdfToolsHowTitle => 'Cum funcționează instrumentele';

  @override
  String get pdfToolsMerge => 'Îmbinați PDF-uri';

  @override
  String get pdfToolsMergeSubtitle =>
      'Mai multe PDF-uri într-un singur PDF, în ordinea aleasă';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Îmbinate: $countString PDF-uri → fișier nou creat.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Plasați text, ștampile și imagini, gestionați paginile — stratul de text se păstrează';

  @override
  String get pdfToolsProcessing =>
      'Se procesează — PDF-urile mari au nevoie de un moment.';

  @override
  String get pdfToolsRedact => 'Anonimizare reală (Redaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Zonele sunt eliminate ca pixeli — nu doar acoperite cu culoare';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Desenați semnăturile o dată și folosiți-le de oricâte ori';

  @override
  String get pdfToolsSelectAtLeastTwo =>
      'Vă rugăm să selectați cel puțin 2 PDF-uri.';

  @override
  String get pdfToolsTitle => 'Instrumente PDF';

  @override
  String get pdfUnlock => 'Deblocați';

  @override
  String get redactApply => 'Aplicați';

  @override
  String get redactApplyExport => 'Anonimizați și exportați ca PDF nou';

  @override
  String get redactConfirmLabel => 'Anonimizați';

  @override
  String get redactConfirmMessage =>
      'Zonele marcate vor fi înnegrite permanent ca pixeli pe o copie raster a paginii. Rezultatul este un PDF nou fără strat de text; originalul rămâne neschimbat. Verificați rezultatul înainte de a-l transmite.';

  @override
  String get redactConfirmTitle => 'Anonimizați cu adevărat?';

  @override
  String get redactDeleteProfileTooltip => 'Ștergeți profilul';

  @override
  String get redactDragHint => 'Trasați zonele cu degetul sau cu mouse-ul:';

  @override
  String get redactFailed => 'Anonimizarea a eșuat';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de zone',
      few: '$countString zone',
      one: '1 zonă',
    );
    return 'Zonele actuale de pe această pagină vor fi înlocuite cu $_temp0 ale profilului. Profilurile sunt independente de pagină (coordonate relative): pe pagini cu alt format, zonele se află relativ la fel, dar este posibil să acopere alte conținuturi — verificați marcajele înainte de anonimizare.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Aplicați profilul „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profilul „$name“ este deteriorat';
  }

  @override
  String get redactProfileDeleteFailed => 'Profilul nu a putut fi șters';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Ștergeți cu adevărat profilul „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Ștergeți profilul?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profilul „$name“ nu are zone.';
  }

  @override
  String get redactProfileNameLabel =>
      'Numele profilului (de ex. copie a actului de identitate)';

  @override
  String get redactProfileSaveFailed => 'Profilul nu a putut fi salvat';

  @override
  String get redactProfileSaveTitle => 'Salvați profilul';

  @override
  String redactProfileSaved(String name) {
    return 'Profilul „$name“ a fost salvat.';
  }

  @override
  String get redactProfilesLoadFailed => 'Profilurile nu au putut fi încărcate';

  @override
  String get redactProfilesNote =>
      'Profilurile sunt independente de pagină (coordonate relative). Aplicarea înlocuiește zonele paginii selectate curent — întotdeauna doar după confirmare.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de zone',
      few: '$countString zone',
      one: '1 zonă',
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

    return 'Zona $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Denumirea zonei $indexString';
  }

  @override
  String get redactRemoveRegion => 'Eliminați zona';

  @override
  String get redactSaveRegionsAsProfile => 'Salvați zonele ca profil';

  @override
  String get redactSavedProfiles => 'Profiluri salvate';

  @override
  String get redactTitle => 'Anonimizare reală';

  @override
  String get redactVerifyButton =>
      'Verificați anonimizarea (verificare de control)';

  @override
  String get redactVerifyCoveredTitle => 'Termeni acoperiți în original:';

  @override
  String get redactVerifyFailed => 'Verificarea de control a eșuat';

  @override
  String get redactVerifyImportant =>
      'Important: verificarea controlează nivelul de text. Ceea ce ar rămâne lizibil pe imaginea însăși nu poate fi văzut de ea — comparați lista de termeni de mai sus cu imaginea rezultatului înainte de a o transmite.';

  @override
  String get redactVerifyNoText =>
      'Sub zonele înnegrite nu s-a aflat text lizibil (de ex. scanare fără strat de text) — verificarea textului nu a putut controla niciun termen. Controlați singur imaginea rezultatului.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Doar parțial acoperit — vă rugăm să controlați în imaginea rezultatului: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Toți termenii acoperiți nu mai pot fi găsiți în rezultat.';

  @override
  String get redactVerifyRasterNote =>
      'Rezultatul este o imagine raster fără strat de text — termenii nu pot fi căutați sau copiați acolo.';

  @override
  String get redactVerifyTitle => 'Verificarea de control a anonimizării';

  @override
  String redactVerifyWarning(String terms) {
    return 'Avertisment: acești termeni au fost găsiți încă în rezultat: $terms';
  }

  @override
  String get redactWhyBody =>
      'Simplă acoperire cu culoare lasă textul în PDF — acesta rămâne copiabil. Aici pagina este randată ca imagine, iar zonele sunt înlocuite ca pixeli. Prețul: rezultatul este un PDF-imagine fără strat de text și nu poate fi căutat. Originalul rămâne întotdeauna neschimbat.';

  @override
  String get redactWhyTitle => 'De ce anonimizare raster?';

  @override
  String get reminderAddButton => 'Adăugați un memento';

  @override
  String get reminderAnchorContractEnd => 'Sfârșitul contractului';

  @override
  String get reminderAnchorFieldLabel => 'Punct de referință';

  @override
  String get reminderAnchorNoticeDay => 'Ziua rezilierii';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset înainte de $anchor → lipsește data de referință';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset înainte → memento la $date';
  }

  @override
  String get reminderValueFieldLabel => 'Valoare';

  @override
  String get reminderWholeNumberError =>
      'Vă rugăm să introduceți un număr întreg de la 1.';

  @override
  String get roomsAdd => 'Cameră';

  @override
  String get roomsAddDefect => 'Adăugați un defect';

  @override
  String get roomsAddTitle => 'Adăugați o cameră';

  @override
  String get roomsConditionDefect => 'Defecte';

  @override
  String get roomsConditionHeader => 'Stare';

  @override
  String roomsConditionLine(String condition) {
    return 'Stare: $condition';
  }

  @override
  String get roomsConditionOk => 'în regulă';

  @override
  String get roomsConditionOpen => 'deschisă';

  @override
  String get roomsConditionUninspected => 'neverificată';

  @override
  String get roomsDefectCostHelper =>
      'Pentru decontul garanției la părăsirea locuinței; gol = necuantificat.';

  @override
  String get roomsDefectCostInvalid => 'Sumă nevalidă (de ex. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Costuri de reparație (opțional)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Defectul „$title“ va fi șters împreună cu toate fotografiile.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Ștergeți defectul?';

  @override
  String get roomsDefectDeleteTooltip => 'Ștergeți defectul';

  @override
  String get roomsDefectDescLabel => 'Descriere';

  @override
  String get roomsDefectEditTitle => 'Editați defectul';

  @override
  String get roomsDefectTitleLabel => 'Denumire *';

  @override
  String get roomsDefectsHeader => 'Defecte';

  @override
  String get roomsDeleteRoom => 'Ștergeți camera';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Camera „$name“ va fi ștearsă împreună cu toate defectele și fotografiile.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Ștergeți camera?';

  @override
  String get roomsEmpty => 'Nu există camere.';

  @override
  String get roomsNameLabel => 'Numele camerei';

  @override
  String get roomsNoDefects => 'Niciun defect în această cameră.';

  @override
  String get roomsNotFound => 'Camera nu a fost găsită.';

  @override
  String get roomsPhotoImportFailed => 'Fotografia nu a putut fi importată';

  @override
  String get roomsPhotosLoadFailed => 'Fotografiile nu au putut fi încărcate';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Costuri de reparație: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Costuri de reparație: necuantificate';

  @override
  String get roomsRoom => 'Cameră';

  @override
  String get roomsTitle => 'Camere și defecte';

  @override
  String get save => 'Salvați';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Această cutie nu a fost găsită (cutia $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Cod QR străin (nu va fi executat):\n$code';
  }

  @override
  String get scanHint =>
      'Țineți eticheta unei cutii în cadru — cutia se deschide direct. Funcționează complet offline.';

  @override
  String get scanTitle => 'Scanați codul QR';

  @override
  String get scanTorchTooltip => 'Lanternă';

  @override
  String get search => 'Căutare';

  @override
  String get searchBoxGone => 'Cutia nu mai există.';

  @override
  String get searchBoxItems => 'Conținutul cutiilor';

  @override
  String get searchBoxes => 'Cutii';

  @override
  String get searchChecklist => 'Listă de verificare';

  @override
  String get searchDocuments => 'Documente';

  @override
  String get searchEmptyPrompt =>
      'Introduceți un termen de căutare pentru a căuta în toate modulele.';

  @override
  String get searchEntryGone => 'Înregistrarea nu mai există.';

  @override
  String get searchFieldLabel => 'Căutați';

  @override
  String get searchHandovers => 'Predări';

  @override
  String get searchHintExample =>
      'de ex. aparat de bucătărie, contract de închiriere, schimbare de domiciliu …';

  @override
  String get searchLedger => 'Înregistrări contabile';

  @override
  String get searchLocalNote =>
      'Căutarea rulează integral pe acest dispozitiv (index FTS5). Nu se trimit date.';

  @override
  String get searchNoDetailPage => 'Acest rezultat nu are pagină de detalii.';

  @override
  String searchNoResults(String query) {
    return 'Niciun rezultat pentru „$query“.';
  }

  @override
  String get searchOther => 'Altele';

  @override
  String get searchSubscriptions => 'Abonamente și contracte';

  @override
  String get searchTaskGone => 'Sarcina nu mai există.';

  @override
  String get searchTemplateDrafts => 'Ciorne de șabloane';

  @override
  String get seedItemBroadcastFee =>
      'Schimbați domiciliul pentru contribuția radio-TV';

  @override
  String get seedItemCarInsurance =>
      'Schimbați domiciliul vehiculului (dacă există), modificați adresa la asigurări';

  @override
  String get seedItemDefrostFridge =>
      'Dezghețați frigiderul, consumați alimentele congelate';

  @override
  String get seedItemDepositReturn =>
      'Urmăriți returnarea garanției pentru vechea locuință';

  @override
  String get seedItemDepositReturnDesc =>
      'Documentați în registrul de garanție al predării.';

  @override
  String get seedItemHandoverProtocol =>
      'Proces-verbal de predare-primire pentru locuința veche și cea nouă, cu fotografii și semnătură';

  @override
  String get seedItemInternet =>
      'Mutați internetul/telefonul sau încheiați un contract nou';

  @override
  String get seedItemKeyHandoverDates =>
      'Stabiliți datele de predare a cheilor, vechi/noi';

  @override
  String get seedItemLeaseSigned =>
      'Contract de închiriere pentru noua locuință semnat, garanția clarificată';

  @override
  String get seedItemMailForwarding =>
      'Configurați cererea de redirecționare a corespondenței la poștă';

  @override
  String get seedItemMeterPhotos =>
      'Fotografiați indicii contoarelor din vechea locuință';

  @override
  String get seedItemMeterPhotosDesc =>
      'Cel mai bine direct în modulul de predare.';

  @override
  String get seedItemMovers =>
      'Rezervați firmă de mutări/transport sau organizați ajutoare';

  @override
  String get seedItemMovingDay =>
      'Ziua mutării: numărați cutiile, scanare QR la încărcare/descărcare';

  @override
  String get seedItemNamePlates =>
      'Plăcuțe cu nume la sonerie/cutia poștală, verificați locuința pentru defecte';

  @override
  String get seedItemNotifyAddress =>
      'Informați angajatorul, casa de asigurări de sănătate și banca despre noua adresă';

  @override
  String get seedItemPackingSupplies =>
      'Procurați cutii, ambalaje, etichete; faceți ordine';

  @override
  String get seedItemRegistration =>
      'Schimbarea domiciliului la biroul de evidență a populației';

  @override
  String get seedItemRegistrationDesc =>
      'Termen obișnuit: 14 zile după mutare — vă rugăm să verificați local.';

  @override
  String get seedItemStandingOrders =>
      'Verificați ordinele permanente și abonamentele pentru noua adresă/costuri';

  @override
  String get seedItemTerminateOld => 'Reziliați vechea locuință la termen';

  @override
  String get seedItemTerminateOldDesc =>
      'Verificați termenul în propriul contract de închiriere.';

  @override
  String get seedItemUnpackInventory =>
      'Toate cutiile despachetate? Exportați inventarul pentru asigurarea de locuință';

  @override
  String get seedItemUtilities =>
      'Electricitate/gaz: reziliere vechi, înregistrare nou';

  @override
  String get seedItemUtilitiesDesc =>
      'Notați indicii contoarelor în ziua predării (modulul de predare).';

  @override
  String get seedKeyTypeBasement => 'Pivniță';

  @override
  String get seedKeyTypeFlat => 'Locuință';

  @override
  String get seedKeyTypeFrontDoor => 'Ușa casei';

  @override
  String get seedKeyTypeGarage => 'Garaj';

  @override
  String get seedKeyTypeMailbox => 'Cutie poștală';

  @override
  String get seedKeyTypeOther => 'Altele';

  @override
  String get seedRoomBalcony => 'Balcon/terasă';

  @override
  String get seedRoomBasement => 'Pivniță';

  @override
  String get seedRoomBathroom => 'Baie';

  @override
  String get seedRoomBedroom => 'Dormitor';

  @override
  String get seedRoomGarage => 'Garaj/loc de parcare';

  @override
  String get seedRoomHallway => 'Hol';

  @override
  String get seedRoomKidsRoom => 'Camera copiilor';

  @override
  String get seedRoomKitchen => 'Bucătărie';

  @override
  String get seedRoomLivingRoom => 'Sufragerie';

  @override
  String get seedRoomOffice => 'Birou';

  @override
  String get seedRoomStorage => 'Debara';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Setări';

  @override
  String get settingsBackupReminderSubtitle =>
      'Notă atunci când nu s-a creat niciodată o copie de rezervă sau nu s-a creat una de peste 30 de zile.';

  @override
  String get settingsBackupReminderTitle =>
      'Memento pentru copia de rezervă pe ecranul de start';

  @override
  String get settingsBrowserOpenFailed =>
      'Browserul nu a putut fi deschis — vă rugăm să accesați manual adresa de mai sus.';

  @override
  String get settingsCheckUpdates => 'Căutați actualizări';

  @override
  String get settingsCopyDiagnostics => 'Copiați informațiile de diagnostic';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copiază versiunea aplicației și informațiile despre dispozitiv în clipboard. Nu se trimite nimic automat.';

  @override
  String get settingsDiagnosticsCopied => 'Informații de diagnostic copiate.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersiunea schemei: $schemaString\nPlatformă: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Blochează complet verificarea actualizărilor: nu are loc niciun acces la internet — nici la „Căutați actualizări“.';

  @override
  String get settingsForceOfflineTitle => 'Forțați modul offline';

  @override
  String get settingsInstalledVersion => 'Versiune instalată';

  @override
  String get settingsLanguage => 'Limbă';

  @override
  String get settingsLanguageHint =>
      'Limba interfeței aplicației. „Limba sistemului“ preia limba dispozitivului dvs., dacă este acceptată, altfel engleza.';

  @override
  String get settingsLanguageSystem => 'Limba sistemului';

  @override
  String get settingsOpenReleasePage => 'Deschideți pagina de lansare';

  @override
  String get settingsReminderLeadEmpty =>
      'Vă rugăm să indicați cel puțin un avans valid.';

  @override
  String get settingsReminderLeadHelper =>
      'De ex. „14,3“ = cu 14 și 3 zile înainte de termenul limită. Se folosesc alarme inexacte (nu alarmă exactă), mementourile sosesc în jurul orei 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Vă rugăm să indicați doar numere întregi, separate prin virgulă — nu s-a salvat.';

  @override
  String get settingsReminderLeadLabel =>
      'Avans pentru memento (zile, separate prin virgulă)';

  @override
  String get settingsReminderLeadSaved => 'Avans salvat.';

  @override
  String get settingsSectionAppearance => 'Aspect';

  @override
  String get settingsSectionDiagnostics => 'Diagnostic';

  @override
  String get settingsSectionPhotos => 'Fotografii';

  @override
  String get settingsSectionReminders => 'Mementouri';

  @override
  String get settingsSectionUpdates => 'Actualizări';

  @override
  String get settingsStripExifSubtitle =>
      'Elimină, printre altele, pozițiile GPS din fotografiile importate. Poate fi modificat pentru fiecare fotografie în dialogul de import.';

  @override
  String get settingsStripExifTitle =>
      'Eliminați datele EXIF la import (implicit)';

  @override
  String get settingsThemeDark => 'Întunecat';

  @override
  String get settingsThemeLight => 'Luminos';

  @override
  String get settingsThemeSystem => 'Implicit al sistemului';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versiunea $version este disponibilă';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Versiunea $version este disponibilă.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Verificarea actualizărilor este blocată de modul offline forțat.';

  @override
  String get settingsUpdateCheckFailed =>
      'Verificarea nu este posibilă momentan (fără rețea sau server inaccesibil) — aplicația continuă să funcționeze normal offline.';

  @override
  String get settingsUpdateInfoText =>
      'Aplicația funcționează complet offline. Doar verificarea actualizărilor folosește internetul: descarcă un mic fișier de versiune și compară versiunea — nu se trimit date de pe dispozitivul dvs. Actualizările le descărcați singur de pe pagina de lansare; aplicația nu instalează nimic de la sine.';

  @override
  String get settingsUpdateUpToDate => 'Aveți cea mai recentă versiune.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Semnați totuși';

  @override
  String get signBackToCheck => 'Înapoi la verificare';

  @override
  String get signBothRequired =>
      'Sunt necesare ambele semnături (vă rugăm să semnați corect, nu doar să atingeți).';

  @override
  String get signChooseTitle => 'Alegeți semnătura';

  @override
  String get signClearSignature => 'Ștergeți semnătura';

  @override
  String get signConfirmMessage =>
      'După semnare, procesul-verbal este blocat și nu mai poate fi modificat. Lanțul hash este înghețat. Corecturile sunt posibile ulterior doar ca versiune nouă.';

  @override
  String get signConfirmTitle => 'Semnați predarea?';

  @override
  String signCreatedOn(String date) {
    return 'Creată la $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Semnătura „$name“ va fi ștearsă împreună cu fișierele sale. PDF-urile deja create rămân neschimbate.';
  }

  @override
  String get signDeleteTitle => 'Ștergeți semnătura?';

  @override
  String get signDeleteTooltip => 'Ștergeți semnătura';

  @override
  String get signDeleted => 'Semnătură ștearsă.';

  @override
  String get signDisclaimerShort =>
      'Semnăturile sunt semnături electronice simple, nu o semnătură electronică calificată conform eIDAS. Lanțul hash face vizibile modificările ulterioare.';

  @override
  String get signDisclaimerTime =>
      'Notă: orele provin de la ceasul dispozitivului și nu sunt protejate împotriva falsificării. Semnăturile nu sunt o semnătură electronică calificată conform eIDAS.';

  @override
  String get signDrawNew => 'Desenați din nou';

  @override
  String get signDrawNewEllipsis => 'Desenați din nou …';

  @override
  String get signDrawTitle => 'Desenați semnătura';

  @override
  String get signEmptyOrTooShort => 'Semnătura este goală sau prea scurtă.';

  @override
  String get signEmptyText =>
      'Nicio semnătură salvată încă.\nDesenați o semnătură și folosiți-o de oricâte ori pentru încorporarea în PDF-uri.';

  @override
  String get signFileMissing => 'Fișierul lipsește!';

  @override
  String get signImageNote =>
      'Semnătura este inserată ca imagine. Aceasta nu este o semnătură digitală (criptografică).';

  @override
  String get signIncompleteText =>
      'Aceste puncte lipsesc încă. Puteți reveni acum la verificare sau puteți semna totuși, în mod conștient.';

  @override
  String get signIncompleteTitle => 'Procesul-verbal este încă incomplet';

  @override
  String get signInfoBody =>
      'Desenați o dată, plasați de oricâte ori pe pagini PDF. Se salvează doar desenul trasat (transparent) — aceasta nu este o semnătură electronică calificată conform eIDAS.';

  @override
  String get signInfoTitle => 'Pentru ce sunt semnăturile salvate?';

  @override
  String get signIntro =>
      'Ambele părți semnează direct pe dispozitiv. Apoi se calculează lanțul hash și predarea este blocată.';

  @override
  String signLandlordSignature(String name) {
    return 'Semnătura proprietarului ($name)';
  }

  @override
  String get signNameHint => 'de ex. numele meu';

  @override
  String get signNameLabel => 'Numele semnăturii';

  @override
  String get signNameRequired =>
      'Vă rugăm să indicați un nume pentru semnătură.';

  @override
  String get signNavSubtitleSigned => 'Verificați semnăturile și lanțul hash';

  @override
  String get signNavSubtitleUnsigned =>
      'Chiriașul și proprietarul semnează, lanțul hash este înghețat';

  @override
  String get signNoneYetLong =>
      'Nicio semnătură salvată încă — creați mai întâi una la „Semnături salvate“.';

  @override
  String get signNoneYetShort =>
      'Nicio semnătură salvată încă — creați mai întâi una.';

  @override
  String get signNowButton => 'Semnați acum și blocați';

  @override
  String get signPadLabel => 'Semnătură';

  @override
  String get signPlaceTitle => 'Plasați semnătura';

  @override
  String get signRenderFailed => 'Semnătura nu a putut fi randată.';

  @override
  String get signSaved => 'Semnătură salvată.';

  @override
  String get signSavedFile => 'Semnătură salvată (fișier SVG)';

  @override
  String get signSavedTitle => 'Semnături salvate';

  @override
  String get signSignedSubtitle => 'Această predare este blocată.';

  @override
  String get signSignedTitle => 'Semnat';

  @override
  String get signSigningButton => 'Se semnează …';

  @override
  String get signSuccess => 'Predare semnată și blocată.';

  @override
  String signTenantSignature(String name) {
    return 'Semnătura chiriașului ($name)';
  }

  @override
  String get signTitle => 'Semnare';

  @override
  String get signUndoStroke => 'Anulați ultima trasare';

  @override
  String get signViewTitle => 'Vizualizați semnăturile';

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
      other: '$charsString de caractere',
      few: '$charsString caractere',
      one: '1 caracter',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString de cuvinte',
      few: '$wordsString cuvinte',
      one: '1 cuvânt',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString de rânduri',
      few: '$linesString rânduri',
      one: '1 rând',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 caractere';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ va fi șters definitiv.';
  }

  @override
  String get storageDeleteExportTitle => 'Ștergeți exportul?';

  @override
  String get storageDeleteExportTooltip => 'Ștergeți exportul';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ va fi șters definitiv. Aceasta nu poate fi anulată.';
  }

  @override
  String get storageDeleteFileTitle => 'Ștergeți fișierul?';

  @override
  String get storageDeleteFileTooltip => 'Ștergeți fișierul';

  @override
  String get storageEmptyReport => 'Niciun raport disponibil.';

  @override
  String get storageExportsSection => 'Exporturi';

  @override
  String get storageHealthSubtitle =>
      'Verificare extinsă: bază de date, index de căutare, fișiere, lanțuri hash, permisiuni, starea actualizărilor și offline. Pur de citire; reparații doar la acțiune expresă.';

  @override
  String get storageIntegrityError => 'Integritatea bazei de date: EROARE';

  @override
  String get storageIntegrityNote =>
      'Verificat cu PRAGMA integrity_check. În caz de erori, vă rugăm să restaurați o copie de rezervă dintr-un fișier intact.';

  @override
  String get storageIntegrityOk => 'Integritatea bazei de date: în regulă';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de fișiere media',
      few: '$countString fișiere media',
      one: '1 fișier media',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nu există fișiere de export.';

  @override
  String get storageNoOrphans => 'Nu s-au găsit orfane.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString de fișiere fără referință',
      few: '$countString fișiere fără referință',
      one: '1 fișier fără referință',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Aceste fișiere nu mai sunt folosite de nicio înregistrare. Ștergerea este definitivă.';

  @override
  String get storageOrphansSection => 'Fișiere media fără referință (orfane)';

  @override
  String get storageTitle => 'Stocare și integritate';

  @override
  String storageTotalSize(String size) {
    return 'Dimensiune totală: $size';
  }

  @override
  String get subAddTitle => 'Adăugați un abonament';

  @override
  String get subAmountLabel => 'Sumă';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/lună)';
  }

  @override
  String get subBillingLabel => 'Facturare';

  @override
  String subCancelBySuffix(String date) {
    return '\nReziliați până la: $date';
  }

  @override
  String get subCycleHalfyearly => 'semestrial';

  @override
  String get subCycleMonthly => 'lunar';

  @override
  String get subCycleQuarterly => 'trimestrial';

  @override
  String get subCycleWeekly => 'săptămânal';

  @override
  String get subCycleYearly => 'anual';

  @override
  String get subDeadlinePassedSuffix => ' — termen depășit!';

  @override
  String subDeleteMessage(String title) {
    return 'Abonamentul „$title“ va fi șters.';
  }

  @override
  String get subDeleteTitle => 'Ștergeți abonamentul?';

  @override
  String get subEditTitle => 'Editați abonamentul';

  @override
  String get subEmpty =>
      'Niciun abonament sau contract înregistrat.\nIntroduceți contractele dvs. curente pentru a urmări costurile lunare și anuale, precum și termenele de preaviz.';

  @override
  String get subFab => 'Abonament';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Abonamentul „$title“ va fi marcat ca reziliat și nu mai contează la cheltuielile lunare.';
  }

  @override
  String get subMarkCancelledTitle => 'Marcați ca reziliat?';

  @override
  String get subMarkCancelledTooltip => 'Marcați ca reziliat';

  @override
  String get subMonthlyTotalTitle =>
      'Cheltuielile lunare ale tuturor abonamentelor';

  @override
  String get subNextRenewalLabel =>
      'Următoarea prelungire / sfârșit al contractului';

  @override
  String get subNotFound => 'Abonamentul nu a fost găsit.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Reziliere cel târziu la: $deadline (prelungire: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Reziliați până la“ = prelungire minus termenul de preaviz.';

  @override
  String subPerYear(String amount) {
    return 'pe an: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Proiecție: $monthly pe lună · $yearly pe an';
  }

  @override
  String get subProviderLabel => 'Furnizor';

  @override
  String subRenewalSuffix(String date) {
    return '\nPrelungire: $date';
  }

  @override
  String get subTitle => 'Abonamente și contracte';

  @override
  String get termAidCatAll => 'Toate';

  @override
  String get termAidCatBehoerde => 'Autorități și documente doveditoare';

  @override
  String get termAidCatGeld => 'Bani și garanție';

  @override
  String get termAidCatUebergabe => 'Predare';

  @override
  String get termAidCatUmzug => 'Mutare și logistică';

  @override
  String get termAidCatVertrag => 'Contract și reziliere';

  @override
  String get termAidDisclaimer =>
      'Scurtă orientare în viața de zi cu zi — nu este consultanță juridică.';

  @override
  String get termAidEntrySubtitle =>
      'Termeni tehnici germani traduși și explicați pe scurt';

  @override
  String get termAidExplanationLabel => 'Explicație în germană';

  @override
  String get termAidGermanLabel => 'Termen german';

  @override
  String get termAidIntro =>
      'Termeni tehnici germani despre chirie și mutare — traduși și explicați pe scurt, pentru a putea clasifica corect scrisorile, contractele și documentele.';

  @override
  String get termAidNoResults => 'Nu s-a găsit niciun termen.';

  @override
  String get termAidSearchHint => 'Căutați un termen …';

  @override
  String get termAidTitle => 'Ajutor pentru termeni germani';

  @override
  String tplAddEntry(String label) {
    return '$label: adăugați o înregistrare';
  }

  @override
  String get tplAddItem => 'Adăugați o poziție';

  @override
  String get tplAlignCenter => 'Centrat';

  @override
  String get tplAlignLeft => 'Stânga';

  @override
  String get tplApply => 'Aplicați';

  @override
  String get tplChangeDesign => 'Schimbați designul';

  @override
  String get tplChoosePhoto => 'Alegeți fotografia';

  @override
  String get tplContinueToForm => 'Continuați către formular';

  @override
  String get tplContinueToText => 'Continuați către text';

  @override
  String get tplCreatePdf => 'Creați PDF-ul';

  @override
  String get tplCustomRateHint => 'de ex. 8,5';

  @override
  String get tplCustomRateLabel => 'Cotă proprie (în procente)';

  @override
  String get tplDesignIntro =>
      'Alegeți mai întâi un design. Îl puteți schimba ulterior cu aceleași date.';

  @override
  String get tplDocumentGone => 'Acest document nu mai există.';

  @override
  String get tplDocumentNotFound => 'Documentul nu a fost găsit';

  @override
  String get tplDocumentTextLabel => 'Textul documentului (liber editabil)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Înregistrarea $numberString';
  }

  @override
  String get tplExport => 'Exportați';

  @override
  String get tplExportCancelled => 'Export anulat.';

  @override
  String get tplFillAtLeastOneItem =>
      'Vă rugăm să completați cel puțin o poziție.';

  @override
  String tplFillField(String label) {
    return 'Vă rugăm să completați „$label“.';
  }

  @override
  String get tplFullTextNote =>
      'Textul complet este preluat întotdeauna în PDF.';

  @override
  String get tplItemDescription => 'Descriere';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Poziția $numberString';
  }

  @override
  String get tplItemQuantity => 'Cantitate';

  @override
  String get tplItemUnitPrice => 'Preț unitar';

  @override
  String get tplItems => 'Poziții';

  @override
  String get tplPdfSaved => 'PDF salvat.';

  @override
  String get tplPdfSavedToVault => 'PDF salvat în seif.';

  @override
  String get tplPdfShared => 'PDF-ul a fost partajat.';

  @override
  String get tplPhotoTaken => 'Fotografie preluată.';

  @override
  String get tplRemoveEntry => 'Eliminați înregistrarea';

  @override
  String get tplRemoveItem => 'Eliminați poziția';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Lipsește câmpul obligatoriu: $label';
  }

  @override
  String get tplReset => 'Resetați';

  @override
  String get tplSaveToVault => 'Salvați în seif';

  @override
  String get tplSaveToVaultAgain => 'Salvați din nou în seif';

  @override
  String get tplSavedInVaultBanner => 'Acest PDF este salvat în seif.';

  @override
  String get tplShare => 'Partajați';

  @override
  String get tplSmallBusinessNote =>
      'Întreprindere mică (§ 19 UStG): fără TVA.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Formular';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pasul $stepString din $totalString: $name';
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
    return 'Net $net · TVA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Culoarea de accent/bandă de antet';

  @override
  String get tplTypoBodyText => 'Text curent';

  @override
  String get tplTypoBodyWeight => 'Greutatea textului';

  @override
  String get tplTypoCustomColorLabel => 'Culoare proprie (hex, de ex. 37474F)';

  @override
  String get tplTypoDefault => 'Implicit';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — modificările sunt salvate împreună cu ciorna.';
  }

  @override
  String get tplTypoFontFamily => 'Familia de fonturi';

  @override
  String get tplTypoFontSizeTotal => 'Dimensiunea totală a fontului';

  @override
  String get tplTypoHeaderAlign => 'Alinierea antetului';

  @override
  String get tplTypoHeadingLetterSpacing => 'Spațierea literelor la titluri';

  @override
  String get tplTypoHeadingWeight => 'Greutatea titlurilor';

  @override
  String get tplTypoHeadings => 'Titluri';

  @override
  String get tplTypoLineSpacing => 'Spațierea rândurilor';

  @override
  String get tplTypoOverflowWarning =>
      'Notă: dimensiunea aleasă este foarte mare. Secțiunile lungi pot astfel să curgă pe pagini suplimentare sau să depășească în aspectele fixe (bară laterală/bandă de antet) — previzualizarea arată rezultatul neschimbat.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Culoarea textului';

  @override
  String get tplTypography => 'Tipografie';

  @override
  String get tplWeightBold => 'Îngroșat';

  @override
  String get tplWeightLight => 'Ușor';

  @override
  String get tplWeightMedium => 'Mediu';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Subțire';

  @override
  String get unitDays => 'Zile';

  @override
  String get unitMonths => 'Luni';

  @override
  String get unitWeeks => 'Săptămâni';

  @override
  String get vaultCategoryContract => 'Contract';

  @override
  String get vaultCategoryIdCopy => 'Act de identitate/copie';

  @override
  String get vaultCategoryInsurance => 'Asigurare';

  @override
  String get vaultCategoryInvoice => 'Factură';

  @override
  String get vaultCategoryOther => 'Altele';

  @override
  String get vaultCategoryWarranty => 'Garanție';

  @override
  String get vaultCreateImportFile => 'Importați un fișier';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Puneți un fișier existent (PDF, imagine, text …) în seif';

  @override
  String get vaultCreateNewTextDoc => 'Document text nou';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Scrieți în editor — cu formatare, tabele și imagini, editabil oricând din nou';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · reziliați până la $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · se încheie $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · memento activat';

  @override
  String get vaultDocumentFab => 'Document';

  @override
  String get vaultEmergencyTileSubtitle => 'Date de urgență ca PDF imprimabil';

  @override
  String get vaultEmptyCategory => 'Niciun document în această categorie.';

  @override
  String get vaultEmptyDocuments =>
      'Niciun document în seif încă.\nDocumentele sunt importate prin selectarea fișierului și rămân pe dispozitiv.';

  @override
  String get vaultFilterAll => 'Toate';

  @override
  String get vaultNotes => 'Note';

  @override
  String get vaultNotificationsNotAllowed =>
      'Notificările nu sunt permise — termenul limită rămâne vizibil în aplicație, dar nu sosește niciun memento.';

  @override
  String get vaultPdfToolsTile => 'Instrumente PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Îmbinați, comprimați, încorporați semnătura, anonimizare reală';

  @override
  String get vaultSaving => 'Se salvează …';

  @override
  String get vaultShare => 'Partajați';

  @override
  String get vaultStatus => 'Stare';

  @override
  String get vaultSubsTileSubtitle =>
      'Costuri lunare/anuale și termene de preaviz';

  @override
  String get vaultTitle => 'Seif și termene limită';

  @override
  String get vaultTitleRequired => 'Vă rugăm să introduceți titlul';

  @override
  String get vaultUnitLabel => 'Unitate';

  @override
  String get csvAddColumn => 'Adăugați o coloană';

  @override
  String get csvAddRow => 'Adăugați un rând';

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

    return 'Celulă $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Ștergeți coloana';

  @override
  String get csvDeleteRow => 'Ștergeți rândul';

  @override
  String get csvEditorTitle => 'Editor de tabele';

  @override
  String get csvExportCsv => 'Exportați ca CSV';

  @override
  String get csvExportPdf => 'Exportați ca PDF';

  @override
  String get csvFilterHint => 'Filtru (filtrați rândurile)';

  @override
  String get csvFormulaHint =>
      'Notă: Conținutul care începe cu =, +, - sau @ este neutralizat ca text la export.';

  @override
  String get csvFormulaWarning =>
      'Unele celule încep cu =, +, - sau @. La salvare și export, acestea sunt neutralizate ca text, astfel încât programele de calcul tabelar să nu le execute ca formule.';

  @override
  String get csvFormulaWarningTitle => 'Protecția formulelor este activă';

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

    return 'Delimitator: $delimiter · Codificare: $encoding · $rowsString rânduri · $colsString coloane';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Previzualizarea este limitată la primele $countString rânduri.';
  }

  @override
  String get csvSortAsc => 'Sortare crescătoare';

  @override
  String get csvSortDesc => 'Sortare descrescătoare';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabelul are $cellsString celule — editorul acceptă cel mult $maxString celule.';
  }

  @override
  String get docEditRaw => 'Editați textul brut';

  @override
  String get docFind => 'Căutare';

  @override
  String get docFindHint => 'Text de căutare';

  @override
  String get docFindNext => 'Următorul';

  @override
  String get docFindPrevious => 'Anteriorul';

  @override
  String get docNoMatches => 'Nicio potrivire';

  @override
  String get docReplace => 'Înlocuiți';

  @override
  String get docReplaceAll => 'Înlocuiți tot';

  @override
  String get docReplaceHint => 'Înlocuire';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Au fost efectuate $countString înlocuiri.';
  }

  @override
  String get docxStructExportDocx => 'Exportați ca DOCX';

  @override
  String get docxStructExportPdf => 'Exportați ca PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titlu $levelString';
  }

  @override
  String get docxStructHint =>
      'Atingeți un bloc pentru a-i edita textul. Formatarea și imaginile sunt păstrate.';

  @override
  String get docxStructListItem => 'Element de listă';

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

    return 'Tabel ($rowsString rânduri, $colsString coloane)';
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

    return 'Celulă $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Editor de structură';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Documentul are $paragraphsString paragrafe — editorul de structură acceptă cel mult $maxString paragrafe.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Fișierul CSV conține o ghilimea neînchisă.';

  @override
  String get errTextOddUtf16Length =>
      'Fișierul text este deteriorat (număr impar de octeți pentru UTF-16).';

  @override
  String get errZipEntryTooLarge => 'O intrare din arhivă este prea mare.';

  @override
  String get errZipInvalid => 'Arhiva nu este un ZIP valid.';

  @override
  String get errZipSuspiciousRatio =>
      'Arhiva are un raport de compresie suspect și a fost respinsă.';

  @override
  String get errZipTooLarge => 'Arhiva este prea mare în total.';

  @override
  String get errZipTooManyEntries => 'Arhiva conține prea multe intrări.';

  @override
  String get errZipUnsafeName =>
      'Arhiva conține un nume de fișier nesigur și a fost respinsă.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Codificare: $encoding · Sfârșit de linie: $lineEnding · Versiunea $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importat';

  @override
  String get extDocLegacyFormat =>
      'Acest format vechi (.doc/.odt) poate fi doar stocat și partajat. Pentru a-l edita, convertiți-l mai întâi într-un format modern (de ex. DOCX).';

  @override
  String get extDocLegacyTitle => 'Format vechi — doar vizualizare';

  @override
  String get extDocOpenEditor =>
      'Deschideți în editor (codificarea este păstrată)';

  @override
  String get extDocProvenanceTitle => 'Origine';

  @override
  String get extDocReadFailed => 'Fișierul nu a putut fi citit.';

  @override
  String get extDocRedo => 'Repetați';

  @override
  String get extDocSaveBackFailed =>
      'Salvarea înapoi în original a eșuat — copia din seif a fost salvată.';

  @override
  String get extDocSaveBackNoGrant =>
      'Fără permisiune de scriere pentru original — copia din seif a fost salvată.';

  @override
  String get extDocSaveToOriginal => 'Salvați în original';

  @override
  String get extDocSavedToOriginal => 'Salvat în original și în seif.';

  @override
  String get extDocTooLarge => 'Fișierul este prea mare pentru a fi deschis.';

  @override
  String get extDocTooLargeForEditor =>
      'Fișierul este prea mare pentru editor.';

  @override
  String get extDocUndo => 'Anulați';

  @override
  String get extDocUnsupported =>
      'Acest format poate fi doar stocat și partajat.';

  @override
  String get extDocVersionLabel => 'Versiune';
}
