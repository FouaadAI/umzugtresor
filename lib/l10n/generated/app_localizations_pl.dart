// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get add => 'Dodaj';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Przy $countString przekazaniach brakuje hashy składników (stare dane) — tam obowiązuje tylko ogólny wynik łańcucha.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Odmienne składniki: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Przekazanie $label ($id): łańcuch się NIE zgadza.';
  }

  @override
  String get auditChainNone =>
      'Brak podpisanych przekazań — nie ma nic do sprawdzenia.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Wszystkie $totalString podpisane przekazania zweryfikowane (hash łańcucha oraz, gdzie dostępne, hashe składników się zgadzają).';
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

    return 'Zweryfikowano $okString z $totalString podpisanych przekazań, $failuresString z odchyleniem/błędem. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dostępnych jest $countString podpisanych przekazań, ale weryfikacja nie była dostępna w tym kontekście.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Przekazanie $id: weryfikacja nie powiodła się ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Nie udało się wykonać kontroli integralności ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Dodatkowo $countString naruszeń kluczy obcych (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult => 'PRAGMA integrity_check nie zwróciło wyniku.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: „ok\" (dosłownie). PRAGMA foreign_key_check: brak naruszeń. Wersja schematu $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Przywróć kopię zapasową z nienaruszonego pliku.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check zgłosiło: $violations';
  }

  @override
  String get auditFilesClean => 'Brak osieroconych i brakujących plików.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString wpisów w bazie bez pliku (brakujące): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString osieroconych plików bez wpisu w bazie. ';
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

    return '$onDiskString plików w folderze mediów, $referencedString przywoływanych ścieżek, $thumbnailsString miniaturek (pochodne, bez własnego odwołania). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString wierszy indeksu wskazuje na rekordy, które już nie istnieją (możliwe nieaktualne wyniki wyszukiwania).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Polecenie FTS5 „integrity-check\" zgłosiło błąd.';

  @override
  String get auditFtsIntegrityOk =>
      'Polecenie FTS5 „integrity-check\" wykonało się pomyślnie (wewnętrzna struktura indeksu w porządku).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Polecenie FTS5 „integrity-check\" nie jest obsługiwane przez dołączoną wersję SQLite — zamiast tego sprawdzono porównanie odwołań poniżej.';

  @override
  String get auditFtsMissing =>
      'Tabela FTS5 „search_index\" nie istnieje — wyszukiwanie pełnotekstowe wraca do wolniejszego wyszukiwania LIKE.';

  @override
  String get auditFtsNoDangling =>
      'Żaden wiersz indeksu nie wskazuje na usunięte rekordy.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Wiersze indeksu: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Sprawdzono wszystkie $totalString pliki z zapisanym hashem (nie było potrzeby ograniczania próby).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString plików NIE zgadza się z zapisanym hashem lub ich brakuje: $list';
  }

  @override
  String get auditHashesNone =>
      'Brak plików z zapisanym SHA-256 — nie ma nic do sprawdzenia.';

  @override
  String get auditHashesOkSuffix => 'Wszystkie sprawdzone hashe się zgadzają.';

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

    return 'Próba $checkedString plików (z $totalString plików z zapisanym hashem; ograniczenie do $limitString ze względów wydajnościowych, wybór w kolejności ścieżek — pozostałe $restString pliki nie były częścią próby).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '„Wymuś tryb offline\" jest WŁĄCZONE: sprawdzanie aktualizacji jest całkowicie zablokowane, nie ma żadnego dostępu do internetu.';

  @override
  String get auditOfflineNotForced =>
      '„Wymuś tryb offline\" jest WYŁĄCZONE: jedynym użyciem sieci przez aplikację pozostaje opcjonalne sprawdzanie aktualizacji; wszystkie funkcje działają offline.';

  @override
  String get auditPermBootPurpose =>
      'Ponownie planować przypomnienia po restarcie urządzenia.';

  @override
  String get auditPermCameraPurpose => 'Skanowanie QR i zdjęcia w aplikacji.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'W manifeście zadeklarowano $countString uprawnień. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Tylko do sprawdzania aktualizacji (mały plik wersji).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Niesprawdzalne w czasie działania pojedynczo (brak mechanizmu) — tylko zadeklarowane.';

  @override
  String get auditPermNotificationsPurpose =>
      'Lokalne przypomnienia o terminach.';

  @override
  String get auditPermRuntimeDenied =>
      'Stan w czasie działania: NIE udzielono.';

  @override
  String get auditPermRuntimeGranted => 'Stan w czasie działania: udzielono.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Stanu w czasie działania nie da się tu odczytać.';

  @override
  String get auditPermRuntimeUnknown =>
      'Nie udało się ustalić stanu w czasie działania.';

  @override
  String get auditPermVibratePurpose => 'Wibracje przy powiadomieniach.';

  @override
  String get auditReasonHashDiffers => 'Hash się różni';

  @override
  String get auditReasonMissing => 'Brak pliku';

  @override
  String get auditReasonUnreadable => 'nieczytelny';

  @override
  String get auditSourceDefectPhoto => 'Zdjęcie usterki';

  @override
  String get auditSourceMeterPhoto => 'Zdjęcie licznika';

  @override
  String get auditSourceMoveCasePhoto => 'Zdjęcie zwrotu/uszkodzenia';

  @override
  String get auditSourceSignature => 'Zapisany podpis (SVG)';

  @override
  String get auditSourceVaultDocument => 'Dokument z sejfu';

  @override
  String get auditTitleDbIntegrity => 'Integralność bazy danych';

  @override
  String get auditTitleFileHashes => 'Hashe plików (SHA-256)';

  @override
  String get auditTitleFiles => 'Porównanie plików';

  @override
  String get auditTitleFts => 'Indeks wyszukiwania (FTS5)';

  @override
  String get auditTitleHashChain => 'Łańcuch hashy podpisanych przekazań';

  @override
  String get auditTitleOfflineMode => 'Tryb offline';

  @override
  String get auditTitlePermissions => 'Uprawnienia';

  @override
  String get auditTitleUpdateCheck => 'Ostatnie sprawdzenie aktualizacji';

  @override
  String get auditUpdateNotStored =>
      'Nie zapisano: aplikacja obecnie nie zapisuje trwale czasu i wyniku sprawdzania aktualizacji — wynik jest widoczny tylko podczas bieżącej sesji w ustawieniach („Szukaj aktualizacji\"). Starszego czasu nie da się więc uczciwie pokazać.';

  @override
  String get backup => 'Kopia zapasowa';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rekordu',
      many: '$countString rekordów',
      few: '$countString rekordy',
      one: '1 rekord',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Potwierdź poniżej: utrata hasła = utrata kopii zapasowej.';

  @override
  String get backupContinue => 'Dalej';

  @override
  String get backupContinueWithout => 'Kontynuuj bez';

  @override
  String get backupCreateFull => 'Utwórz zaszyfrowaną pełną kopię zapasową';

  @override
  String get backupCreatePartial =>
      'Utwórz zaszyfrowaną częściową kopię zapasową';

  @override
  String get backupEnterPasswordFirst =>
      'Najpierw wprowadź hasło kopii zapasowej.';

  @override
  String get backupExportCancelled =>
      'Kopia zapasowa znajduje się w folderze aplikacji (eksport anulowany).';

  @override
  String get backupFailed => 'Tworzenie kopii zapasowej nie powiodło się';

  @override
  String get backupFreeSpaceNote =>
      'Przed utworzeniem sprawdź, czy w miejscu docelowym jest wystarczająco dużo wolnego miejsca — aplikacja nie może rzetelnie zapytać o wolne miejsce.';

  @override
  String get backupFromNewerVersion =>
      'Ta kopia zapasowa pochodzi z nowszej wersji aplikacji. Najpierw zaktualizuj aplikację — nic nie zostało zmienione.';

  @override
  String get backupFullSelectionNote =>
      'Wybrano wszystkie obszary: zostanie utworzona pełna kopia zapasowa.';

  @override
  String get backupLoadingOverview => 'Wczytywanie zasobów …';

  @override
  String get backupLossCheckbox =>
      'Wiem: jeśli utracę hasło, kopia zapasowa będzie bezpowrotnie utracona.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor nie przechowuje niczego na serwerach. Zaszyfrowana kopia zapasowa jest jedynym zabezpieczeniem. Bez hasła nikt nie otworzy kopii — nawet wsparcie techniczne. Utrata hasła = utrata kopii zapasowej.';

  @override
  String get backupNoCloudTitle => 'Brak kopii w chmurze';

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

    return '$area: $recordsString rekordów, $mediaString plików multimedialnych ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Baza danych: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Szacowane zapotrzebowanie na miejsce dla wyboru: $size (szacunek)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Szacowane zapotrzebowanie na miejsce dla wyboru: $size (szacunek, górna granica — częściowa kopia jest zwykle mniejsza)';
  }

  @override
  String get backupOverviewLoadFailed => 'Nie udało się wczytać przeglądu';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Wersja aplikacji $appVersion · schemat bazy danych $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Obszary $areas zostały przejęte z kopii zapasowej. Wszystkie pozostałe obszary pozostały bez zmian. Restart aplikacji nie jest konieczny.';
  }

  @override
  String get backupPartialRestoreDoneTitle =>
      'Częściowe przywracanie zakończone';

  @override
  String get backupPartialSelectionNote =>
      'Częściowa kopia: do kopii trafiają tylko wybrane obszary; przy przywracaniu wszystkie pozostałe obszary pozostają bez zmian.';

  @override
  String get backupPasswordLabel => 'Hasło kopii zapasowej (min. 10 znaków)';

  @override
  String get backupPasswordRepeatLabel => 'Powtórz hasło';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Siła hasła: $strengthString z 4';
  }

  @override
  String get backupPasswordsMismatch => 'Hasła się nie zgadzają.';

  @override
  String get backupPickFile => 'Wybierz plik kopii zapasowej i zobacz podgląd';

  @override
  String get backupRestoreAborted =>
      'Przywracanie przerwane — nic nie zostało zmienione.';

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

    return 'Przeprowadzki: $movesString, dokumenty: $documentsString, pliki multimedialne: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Dotychczasowe dane nie zostały zastąpione.';

  @override
  String get backupRestoreDoneMessage =>
      'Całkowicie zamknij aplikację i uruchom ją ponownie, aby otworzyć przywróconą bazę danych.';

  @override
  String get backupRestoreDoneTitle => 'Przywracanie zakończone';

  @override
  String get backupRestoreFullNote =>
      'Aktualne dane zostaną najpierw zapisane w folderze aplikacji, a następnie zastąpione kopią zapasową. ';

  @override
  String get backupRestoreFullTitle => 'Przywrócić kopię zapasową?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Utworzono $createdAt\nWersja aplikacji $appVersion, schemat $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Uwaga: kontynuacja bez kopii bezpieczeństwa.';

  @override
  String get backupRestoreOperation => 'Przywracanie';

  @override
  String get backupRestorePartialNote =>
      'Zastąpione zostaną tylko zawarte obszary; wszystkie pozostałe dane pozostaną bez zmian. ';

  @override
  String get backupRestorePartialTitle =>
      'Przywrócić częściową kopię zapasową?';

  @override
  String get backupRestorePasswordLabel => 'Hasło kopii zapasowej';

  @override
  String get backupRestoreSafetyOffer =>
      'Wcześniej zostanie zaproponowana kopia bezpieczeństwa aktualnych zasobów.';

  @override
  String get backupRestoreScopeFull => 'Pełna kopia zapasowa';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Zakres: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Częściowa kopia zapasowa ($areas)';
  }

  @override
  String get backupRestoreSection => 'Przywróć kopię zapasową';

  @override
  String get backupSafetyCreated =>
      'Kopia bezpieczeństwa aktualnych zasobów została utworzona w folderze aplikacji.';

  @override
  String get backupSafetyPasswordLabel => 'Hasło kopii bezpieczeństwa';

  @override
  String get backupSafetyText =>
      'Przed przywróceniem aktualne zasoby można zapisać jako osobną pełną kopię zapasową (nazwa pliku zawiera „sicherheit“). Dzięki temu przywracanie można cofnąć.';

  @override
  String get backupSafetyTitle => 'Utworzyć kopię bezpieczeństwa?';

  @override
  String get backupSaveAndContinue => 'Zapisz i kontynuuj';

  @override
  String get backupSaved =>
      'Kopia zapasowa zapisana. Przechowuj plik i hasło oddzielnie i bezpiecznie.';

  @override
  String get backupSelectAreaRequired => 'Wybierz co najmniej jeden obszar.';

  @override
  String get backupShared => 'Kopia zapasowa została udostępniona.';

  @override
  String get backupSignatureNote =>
      'Uwaga dotycząca podpisu: aplikacja sama nie może rzetelnie rozpoznać, czy ta instalacja jest wersją testową, czy regularnie podpisaną. Jeśli ta instalacja jest jeszcze wersją testową, później regularnie podpisanej wersji nie da się po prostu zainstalować na nią — wtedy najpierw utwórz kopię zapasową, odinstaluj starą wersję i przywróć kopię w nowej wersji.';

  @override
  String get backupStep1Overview => 'Krok 1: Przegląd';

  @override
  String get backupStep2Areas => 'Krok 2: Wybierz obszary';

  @override
  String get backupStep3Password => 'Krok 3: Hasło';

  @override
  String get backupStep4Create => 'Krok 4: Tworzenie i eksport';

  @override
  String get backupTitle => 'Kopia zapasowa i przywracanie';

  @override
  String get backupUnderstood => 'Rozumiem';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Błędne hasło lub uszkodzony plik — nic nie zostało zmienione.';

  @override
  String get boxAddItem => 'Dodaj przedmiot';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString przedmiotem',
      many: '$countString przedmiotami',
      few: '$countString przedmiotami',
      one: '1 przedmiotem',
    );
    return 'Karton zostanie trwale usunięty wraz z $_temp0. Numer kartonu nie zostanie ponownie użyty.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Usunąć karton $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Usuń karton';

  @override
  String get boxHistoryEmpty => 'Nie zarejestrowano jeszcze zmian statusu.';

  @override
  String get boxHistoryError => 'Nie udało się wczytać historii.';

  @override
  String get boxHistoryLoading => 'Wczytywanie historii …';

  @override
  String boxItemDeleteMessage(String name) {
    return '„$name“ zostanie usunięty z kartonu.';
  }

  @override
  String get boxItemDeleteTitle => 'Usunąć przedmiot?';

  @override
  String get boxItemDeleteTooltip => 'Usuń przedmiot';

  @override
  String boxItemDisassembly(String note) {
    return '\nDemontaż: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Demontaż (opcjonalnie)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nSzerokość drzwi: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Szerokość drzwi (cm, opcjonalnie)';

  @override
  String get boxItemEditTitle => 'Edytuj przedmiot';

  @override
  String get boxItemEditTooltip => 'Edytuj przedmiot';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Wartość szacunkowa: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Historia statusu';

  @override
  String get boxItemNameLabel => 'Nazwa *';

  @override
  String get boxItemNotesLabel => 'Notatka';

  @override
  String get boxItemQuantityLabel => 'Ilość';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Ilość: $quantityString · Status: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nKlatka schodowa/dostęp: $note';
  }

  @override
  String get boxItemStairsLabel => 'Klatka schodowa / dostęp (opcjonalnie)';

  @override
  String get boxItemStatusDamaged => 'uszkodzony';

  @override
  String get boxItemStatusMissing => 'brakuje';

  @override
  String get boxItemStatusPacked => 'spakowany';

  @override
  String get boxItemStatusUnpacked => 'rozpakowany';

  @override
  String get boxItemValueLabel => 'Wartość szacunkowa (opcjonalnie)';

  @override
  String get boxItemsEmpty => 'Brak przedmiotów w tym kartonie.';

  @override
  String get boxItemsTotalLabel => 'Suma wartości szacunkowych';

  @override
  String get boxLabelField => 'Etykieta';

  @override
  String get boxNotFound => 'Nie znaleziono kartonu.';

  @override
  String get boxNotesField => 'Notatki';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Karton $numberString';
  }

  @override
  String get boxOpenFirst => 'Otwórz od razu';

  @override
  String get boxOpenFirstHint =>
      'Ten karton będzie potrzebny w miejscu docelowym jako pierwszy (odznaka na liście kartonów).';

  @override
  String get boxRoomField => 'Pomieszczenie docelowe';

  @override
  String get boxSaveButton => 'Zapisz karton';

  @override
  String get boxSavedMessage => 'Zapisano karton.';

  @override
  String get boxSectionItems => 'Przedmioty';

  @override
  String get boxSegPacking => 'Pakowanie';

  @override
  String get boxSegSealed => 'Zamknięty';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Rozpakowany';

  @override
  String get boxStatusHistoryTitle => 'Historia statusu kartonu';

  @override
  String get boxStatusPacking => 'w trakcie pakowania';

  @override
  String get boxStatusSealed => 'zamknięty';

  @override
  String get boxStatusTransit => 'w transporcie';

  @override
  String get boxStatusUnpacked => 'rozpakowany';

  @override
  String boxTargetPrefix(String room) {
    return 'Cel: $room';
  }

  @override
  String get boxTitle => 'Karton';

  @override
  String get boxesAddLabel => 'Karton';

  @override
  String get boxesEmpty =>
      'Brak kartonów. Utwórz pierwszy karton — numer i kod QR zostaną nadane automatycznie.';

  @override
  String get boxesNoOpenFirst =>
      'Nie oznaczono kartonów do otwarcia od razu. Oznaczenie ustawia się w kartonie.';

  @override
  String get boxesOnlyOpenFirst => 'Tylko kartony do otwarcia od razu';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString z $totalString kartonów';
  }

  @override
  String get boxesOpenFirstHint =>
      'Pokaż kartony, które w miejscu docelowym otwiera się jako pierwsze';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Spakowano $packedString z $totalString kartonów';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Postęp pakowania według pomieszczeń docelowych';

  @override
  String get boxesTitle => 'Kartony';

  @override
  String get cancel => 'Anuluj';

  @override
  String get cancelPkgCreateAction => 'Utwórz';

  @override
  String get cancelPkgCreateTitle => 'Utwórz pakiet wypowiedzenia';

  @override
  String get cancelPkgDeleteMessage =>
      'Pakiet wraz z dowodem wysyłki zostanie usunięty. Umowa i szkic wypowiedzenia pozostaną zachowane.';

  @override
  String get cancelPkgDeleteTitle => 'Usunąć pakiet wypowiedzenia?';

  @override
  String get cancelPkgDraftDeleted => 'Szkic został usunięty';

  @override
  String get cancelPkgEditTitle => 'Edytuj pakiet wypowiedzenia';

  @override
  String get cancelPkgEmpty => 'Brak pakietu wypowiedzenia dla tej umowy.';

  @override
  String get cancelPkgFab => 'Pakiet';

  @override
  String cancelPkgForTitle(String title) {
    return 'Do: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Do obszaru szablonów';

  @override
  String get cancelPkgIntro =>
      'Aplikacja niczego nie wysyła. Pakiet dokumentuje tylko Twoją własną wysyłkę wypowiedzenia — szkic, drogę wysyłki, datę i numer przesyłki w jednym miejscu.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Wypowiedzenie: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Wysyłka: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Numer przesyłki: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Nie udało się wczytać pakietów wypowiedzenia';

  @override
  String get cancelPkgNewTemplateAction =>
      'Utwórz nowe wypowiedzenie w obszarze szablonów';

  @override
  String get cancelPkgNoDraft =>
      'Brak szkicu wypowiedzenia. Najpierw utwórz wypowiedzenie w obszarze szablonów — pakiet można utworzyć także bez szkicu i powiązać później.';

  @override
  String get cancelPkgNoSendNote =>
      'Aplikacja nie wysyła wypowiedzenia — pakiet dokumentuje tylko Twoją własną wysyłkę.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (inny szablon)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Data wysyłki';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' dnia $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Droga wysyłki';

  @override
  String get cancelPkgSentViaNone => 'Jeszcze nie wysłano';

  @override
  String get cancelPkgSentViaPersonal => 'Dostarczono osobiście';

  @override
  String get cancelPkgSentViaPortal => 'Portal online';

  @override
  String get cancelPkgSentViaPost => 'Poczta';

  @override
  String get cancelPkgStatusAcknowledged => 'Potwierdzono';

  @override
  String get cancelPkgStatusCancelled => 'Przerwano';

  @override
  String get cancelPkgStatusDraft => 'Szkic';

  @override
  String get cancelPkgStatusSent => 'Wysłano';

  @override
  String get cancelPkgTemplateLabel => 'Wypowiedzenie (szkic szablonu)';

  @override
  String get cancelPkgTitle => 'Pakiet wypowiedzenia';

  @override
  String get cancelPkgTrackingLabel =>
      'Numer przesyłki (dowolny tekst, opcjonalnie)';

  @override
  String get cancelPkgWithoutDraft => 'Bez szkicu';

  @override
  String get checklistAddTask => 'Zadanie';

  @override
  String get checklistCategoryAdmin => 'Urzędy i meldunek';

  @override
  String get checklistCategoryContracts => 'Umowy';

  @override
  String get checklistCategoryFinance => 'Finanse';

  @override
  String get checklistCategoryHome => 'Mieszkanie i pakowanie';

  @override
  String get checklistCategoryOther => 'Inne';

  @override
  String get checklistCustomTaskTitle => 'Własne zadanie';

  @override
  String get checklistDisclaimer =>
      'Terminy (np. przemeldowanie) są zwykłymi wartościami orientacyjnymi i różnią się w zależności od gminy — sprawdź lokalnie. To nie jest porada prawna.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · termin $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Brak zadań.';

  @override
  String get checklistFieldCategory => 'Kategoria';

  @override
  String get checklistFieldDescription => 'Opis';

  @override
  String get checklistFieldOffsetHelper => 'np. -14 = 14 dni przed, 7 = po';

  @override
  String get checklistFieldOffsetLabel => 'Dni względem dnia przeprowadzki';

  @override
  String get checklistFieldTitle => 'Tytuł *';

  @override
  String get checklistNoMovingDay =>
      'Nie ustalono dnia przeprowadzki — terminy są pokazywane bez daty. Wprowadź dzień przeprowadzki w przeprowadzce.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · przesunięcie $daysString dni';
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

    return 'Postęp: $doneString z $totalString';
  }

  @override
  String get checklistTitle => 'Lista kontrolna';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Błąd';

  @override
  String get commonGenericError => 'Niestety nie udało się. Spróbuj ponownie.';

  @override
  String commonOperationFailed(String operation) {
    return 'Operacja nie powiodła się: $operation.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return 'Operacja nie powiodła się: $operation: $detail';
  }

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get commonShowFullText => 'Pokaż pełny tekst';

  @override
  String get commonShowLess => 'Pokaż mniej';

  @override
  String commonSomethingWrong(String error) {
    return 'Coś poszło nie tak.\n$error';
  }

  @override
  String get composeAddPage => 'Dodaj stronę';

  @override
  String get composeCreateAndSave => 'Utwórz PDF i zapisz w sejfie';

  @override
  String get composeCreateFailed => 'Tworzenie nie powiodło się';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString strony',
      many: '$countString stron',
      few: '$countString strony',
      one: '1 strona',
    );
    return 'Utworzono PDF i zapisano w sejfie ($_temp0, SHA-256: $hash). Można go otworzyć przez listę dokumentów w przeglądarce.';
  }

  @override
  String get composeDeleteElement => 'Usuń element';

  @override
  String get composeDeletePage => 'Usuń stronę';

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
      other: '$countString elementem',
      many: '$countString elementami',
      few: '$countString elementami',
      one: '1 elementem',
    );
    return 'Strona $pageString z $_temp0 zostanie usunięta z kompozycji.';
  }

  @override
  String get composeDeletePageTitle => 'Usunąć stronę?';

  @override
  String get composeEditText => 'Edytuj tekst';

  @override
  String get composeElementsHeading => 'Elementy strony (kolejność rysowania):';

  @override
  String get composeEnterTitle => 'Wprowadź tytuł.';

  @override
  String get composeExportExtra => 'Dodatkowo eksportuj utworzony PDF';

  @override
  String get composeExportExtraSaved => 'Dodatkowo zapisano PDF.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString strony',
      many: '$countString stron',
      few: '$countString strony',
      one: '1 stronę',
    );
    return 'wypełnia ok. $_temp0 tego formatu przy tym rozmiarze czcionki';
  }

  @override
  String get composeFormatLabel => 'Format:';

  @override
  String get composeFullTextExported => 'Zawsze eksportowany jest pełny tekst.';

  @override
  String get composeFullTextNote =>
      'Zawsze przejmowany i eksportowany jest pełny tekst — pole pokazuje przy długim tekście tylko fragment.';

  @override
  String get composeLandscape => 'Poziomo';

  @override
  String get composeMoveUpDraw => 'W górę (rysuj powyżej)';

  @override
  String get composeNewPdf => 'Nowy PDF';

  @override
  String get composeNoElements => 'Brak elementów — dodaj powyżej.';

  @override
  String get composeOverflowWarning =>
      'Ostrzeżenie: blok tekstowy wykracza poza dolny margines strony. Eksport narysuje go tak, jak wprowadzono — sprawdź pozycję lub rozmiar.';

  @override
  String get composePageBack => 'Strona do tyłu';

  @override
  String get composePageForward => 'Strona do przodu';

  @override
  String get composePortrait => 'Pionowo';

  @override
  String get composeRedo => 'Ponów';

  @override
  String get composeTextBlock => 'Blok tekstowy';

  @override
  String get composeTextMultilineLabel => 'Tekst (możliwe wiele wierszy)';

  @override
  String composeTextPreview(String preview) {
    return 'Tekst: $preview';
  }

  @override
  String get composeTitleInVault => 'Tytuł w sejfie';

  @override
  String get composeToggleVisibility =>
      'Pokaż/ukryj (ukryte elementy nie są eksportowane)';

  @override
  String get composeUndo => 'Cofnij';

  @override
  String get composeWrapNote =>
      'Tekst jest zawijany w bloku. Wiążące jest zawijanie czcionki PDF przy eksporcie — podgląd może się nieznacznie różnić.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zawiniętego wiersza',
      many: '$countString zawiniętych wierszy',
      few: '$countString zawinięte wiersze',
      one: '1 zawinięty wiersz',
    );
    return 'ok. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Wprowadź koszty';

  @override
  String get costsAddItem => 'Dodaj pozycję';

  @override
  String get costsAddLabel => 'Koszty';

  @override
  String costsBudget(String amount) {
    return 'Budżet: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budżet przekroczony o $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (różnica: B − A)';
  }

  @override
  String get costsCompareLoading => 'Wczytywanie porównania …';

  @override
  String get costsCompareTitle => 'Porównaj scenariusze';

  @override
  String get costsCreate => 'Utwórz';

  @override
  String get costsCreateScenario => 'Utwórz scenariusz';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'Wpis „$title“ zostanie usunięty.';
  }

  @override
  String get costsDeleteEntryTitle => 'Usunąć wpis?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Scenariusz „$name“ zostanie usunięty wraz ze wszystkimi pozycjami.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Usunąć scenariusz?';

  @override
  String get costsDeleteScenarioTooltip => 'Usuń scenariusz';

  @override
  String get costsEmpty =>
      'Nie zarejestrowano jeszcze kosztów. Wprowadź tu koszty przeprowadzki — ze zdjęciem dowodu, jeśli jest.';

  @override
  String get costsFieldAmount => 'Kwota (wydatek)';

  @override
  String get costsFieldAmountPlain => 'Kwota';

  @override
  String get costsFieldDate => 'Data';

  @override
  String get costsFieldKind => 'Rodzaj';

  @override
  String get costsFieldName => 'Nazwa *';

  @override
  String get costsFieldTitle => 'Opis *';

  @override
  String costsIncome(String amount) {
    return 'Wpływy: $amount';
  }

  @override
  String get costsInvalidAmount => 'Wprowadź prawidłową kwotę.';

  @override
  String get costsItemDeleteTooltip => 'Usuń pozycję';

  @override
  String get costsItemsError => 'Nie udało się wczytać pozycji.';

  @override
  String get costsLoading => 'Wczytywanie …';

  @override
  String get costsNoBudget =>
      'Nie ustawiono budżetu — wprowadź budżet w przeprowadzce, aby zobaczyć pasek postępu.';

  @override
  String get costsNoReceipt => 'Brak zdjęcia dowodu';

  @override
  String get costsOnlyInA => 'tylko w A';

  @override
  String get costsOnlyInB => 'tylko w B';

  @override
  String get costsReceiptButton => 'Dowód';

  @override
  String get costsReceiptPresent => 'Zdjęcie dowodu dostępne';

  @override
  String get costsScenarioA => 'Scenariusz A';

  @override
  String get costsScenarioAlternative => 'Scenariusz alternatywny';

  @override
  String get costsScenarioB => 'Scenariusz B';

  @override
  String get costsScenarioEstimate => 'Kosztorys';

  @override
  String get costsScenarioInvoice => 'Faktura';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scenariusza',
      many: '$countString scenariuszy',
      few: '$countString scenariusze',
      one: '1 scenariusz',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Porównaj kosztorys, fakturę i alternatywy';

  @override
  String get costsScenariosTitle => 'Scenariusze kosztów';

  @override
  String get costsSumLabel => 'Suma';

  @override
  String get costsTitle => 'Koszty i budżet';

  @override
  String costsTotalExpenses(String amount) {
    return 'Wydatki łącznie: $amount';
  }

  @override
  String get costsTotalLabel => 'Łącznie';

  @override
  String get customRemindersBody =>
      'Lokalne powiadomienia przed dniem wypowiedzenia lub końcem umowy. Puste = brak własnych przypomnień.';

  @override
  String get customRemindersEmpty => 'Brak własnych przypomnień.';

  @override
  String get customRemindersTitle => 'Własne przypomnienia';

  @override
  String get dashboardActiveMove => 'Aktywna przeprowadzka';

  @override
  String get dashboardBackupOld => 'Ostatnia kopia zapasowa ma ponad 30 dni';

  @override
  String get dashboardBackupWarning =>
      'Bez kopii zapasowej stracisz dane w razie utraty urządzenia. Utwórz zaszyfrowaną kopię .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Wypowiedz: $title';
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

    return 'Lista kontrolna: ukończono $doneString z $totalString';
  }

  @override
  String get dashboardLastHandover => 'Ostatnie przekazanie';

  @override
  String dashboardMovingDay(String date) {
    return 'Dzień przeprowadzki: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Najbliższe terminy';

  @override
  String get dashboardNoActiveMove => 'Brak aktywnej przeprowadzki';

  @override
  String get dashboardNoActiveMoveHint =>
      'Utwórz przeprowadzkę, aby korzystać z kartonów i listy kontrolnej.';

  @override
  String get dashboardNoBackupYet => 'Nie utworzono jeszcze kopii zapasowej';

  @override
  String get dashboardNoDeadlines => 'Brak terminów.';

  @override
  String get dashboardNoHandover => 'Brak przekazania';

  @override
  String get dashboardSignedSuffix => ' · podpisano';

  @override
  String get dashboardTagline =>
      'Wszystko na tym urządzeniu — bez konta, bez sieci.';

  @override
  String get dashboardVaultCardText =>
      'Dokumenty, subskrypcje z prognozą kosztów i kartę awaryjną znajdziesz w zakładce Sejf.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'termin za $daysString dni';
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
      other: 'Termin minął ($daysString dnia temu)',
      many: 'Termin minął ($daysString dni temu)',
      few: 'Termin minął ($daysString dni temu)',
      one: 'Termin minął (1 dzień temu)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'termin dzisiaj';

  @override
  String get deadlineTomorrow => 'termin jutro';

  @override
  String get defectsFirstRecorded => 'zarejestrowano po raz pierwszy';

  @override
  String get defectsHeader => 'Usterki w czasie';

  @override
  String get defectsNoPhotos => 'Brak zdjęć';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rejestracji',
      many: '$countString rejestracji',
      few: '$countString rejestracje',
      one: '1 rejestracja',
    );
    return '$_temp0, najpierw $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Zdjęcie $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stan pomieszczenia: $condition · Waga: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stany pomieszczeń w czasie';

  @override
  String get defectsSeverityMajor => 'znaczna';

  @override
  String get defectsSeverityMinor => 'drobna';

  @override
  String get defectsTimelineEmpty =>
      'Brak usterek w przekazaniach tego mieszkania.';

  @override
  String get defectsTimelineTitle => 'Oś czasu usterek';

  @override
  String get delete => 'Usuń';

  @override
  String get depositAdd => 'Kaucja';

  @override
  String get depositAmountLabel => 'Kwota kaucji *';

  @override
  String get depositCreateTitle => 'Utwórz kaucję';

  @override
  String get depositDeadlineKindReturn => 'Zwrot kaucji';

  @override
  String get depositDeadlineKindUtilities => 'Rozliczenie kosztów dodatkowych';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Terminy wpisane tutaj pochodzą od Ciebie. Aplikacja tylko o nich przypomina — nie sprawdza stanu prawnego i nie świadczy porad prawnych.';

  @override
  String get depositDeadlinesOwnTitle => 'Terminy to własne informacje';

  @override
  String depositDeleteMessage(String amount) {
    return 'Wpis kaucji na kwotę $amount zostanie usunięty wraz z powiązaniami dokumentów. Same powiązane dokumenty pozostaną w sejfie.';
  }

  @override
  String get depositDeleteTitle => 'Usunąć kaucję?';

  @override
  String get depositDeleted => 'Usunięto kaucję.';

  @override
  String get depositEditTitle => 'Edytuj kaucję';

  @override
  String get depositEmpty =>
      'Nie zarejestrowano jeszcze kaucji.\nWprowadź kwotę, stan płatności i własne terminy — aplikacja Ci o nich przypomni.';

  @override
  String depositHandoverLine(String address) {
    return 'Przekazanie: $address';
  }

  @override
  String get depositHint =>
      'Uwaga: terminy są Twoimi własnymi informacjami. Aplikacja tylko o nich przypomina i nie świadczy porad prawnych.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Powiązane dokumenty: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Powiązane dokumenty z sejfu';

  @override
  String get depositMemoTitle => 'Pozycja przypominająca: kaucja';

  @override
  String get depositNextDeadline => 'Następny termin';

  @override
  String get depositNoVaultDocs =>
      'Brak dokumentów w sejfie. Najpierw utwórz np. pokwitowanie kaucji w sejfie.';

  @override
  String get depositNotSet => 'nie ustawiono';

  @override
  String get depositNotesLabel => 'Notatki';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'po terminie od $daysString dnia',
      many: 'po terminie od $daysString dni',
      few: 'po terminie od $daysString dni',
      one: 'po terminie od 1 dnia',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Zapłacona kwota (opcjonalnie)';

  @override
  String depositPaymentLine(String status) {
    return 'Płatność: $status';
  }

  @override
  String get depositPaymentOpen => 'otwarta';

  @override
  String get depositPaymentPaid => 'zapłacona w całości';

  @override
  String get depositPaymentPartial => 'zapłacona częściowo';

  @override
  String get depositPaymentStatusLabel => 'Status płatności';

  @override
  String get depositRemoveDeadline => 'Usuń termin';

  @override
  String get depositReturnDueLabel => 'Termin zwrotu (własna informacja)';

  @override
  String depositReturnDueLine(String date) {
    return 'Zwrot do: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Zwrot: $status';
  }

  @override
  String get depositReturnOpen => 'otwarty';

  @override
  String get depositReturnPartial => 'zwrócona częściowo';

  @override
  String get depositReturnReturned => 'zwrócona w całości';

  @override
  String get depositReturnStatusLabel => 'Status zwrotu';

  @override
  String get depositReturnWithheld => 'potrącona';

  @override
  String get depositReturnedAmountLabel => 'Zwrócona kwota (opcjonalnie)';

  @override
  String get depositSaved => 'Zapisano kaucję.';

  @override
  String depositTileTitle(String amount) {
    return 'Kaucja: $amount';
  }

  @override
  String get depositTitle => 'Sejf kaucji';

  @override
  String get depositUtilitiesDueLabel =>
      'Termin rozliczenia kosztów dodatkowych (własna informacja)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Rozliczenie kosztów dodatkowych do: $date';
  }

  @override
  String get diffValueNo => 'Nie';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wiersza',
      many: '$countString wierszy',
      few: '$countString wiersze',
      one: '1 wiersz',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'wybrano';

  @override
  String get diffValueYes => 'Tak';

  @override
  String get docAddTitle => 'Dodaj dokument';

  @override
  String get docAddedLabel => 'Dodano';

  @override
  String get docCategory => 'Kategoria';

  @override
  String get docContractEndLabel => 'Koniec umowy / data wygaśnięcia';

  @override
  String docDeleteMessage(String title) {
    return 'Dokument „$title“ i jego plik zostaną usunięte z sejfu.';
  }

  @override
  String get docDeleteTitle => 'Usunąć dokument?';

  @override
  String get docDocxSaved => 'Zapisano dokument.';

  @override
  String get docDocxTextLevelText =>
      'Zmieniony tekst przejmuje formatowanie pierwszego fragmentu akapitu (Run). Tabele i obrazy pozostają bez zmian, ale nie można ich edytować. Przed zapisaniem aplikacja sprawdza wynik poprzez ponowny odczyt.';

  @override
  String get docDocxTextLevelTitle => 'Warstwa tekstowa dokumentu Word';

  @override
  String get docDocxViewSubtitle =>
      'Pokazywane są akapity dokumentu. Przez „Edytuj tekst“ (ikona ołówka na górze) można zmieniać teksty akapitów; tabele i obrazy pozostają bez zmian, ale nie można ich edytować.';

  @override
  String get docDocxViewTitle => 'Widok tekstowy dokumentu Word';

  @override
  String get docEditImage => 'Edytuj obraz';

  @override
  String get docEditInEditorTooltip => 'Edytuj w edytorze';

  @override
  String get docEditMetadataTooltip => 'Edytuj metadane';

  @override
  String get docEditText => 'Edytuj tekst';

  @override
  String get docEditWordText => 'Edytuj tekst Word';

  @override
  String get docEmptyDocument => '(Pusty dokument)';

  @override
  String get docEmptyParagraphHint => 'Pusty akapit — można tu wstawić tekst';

  @override
  String get docExportAsDocx => 'Eksportuj jako DOCX';

  @override
  String get docExportAsMarkdown => 'Eksportuj jako Markdown';

  @override
  String get docExportAsPdf => 'Eksportuj jako PDF';

  @override
  String get docExportCancelled => 'Eksport anulowany.';

  @override
  String get docExportOperation => 'Eksport';

  @override
  String docExportSaved(String fileName) {
    return 'Zapisano eksport: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Eksport jest udostępniany: $fileName';
  }

  @override
  String get docExportTooltip => 'Eksportuj';

  @override
  String get docFallbackTitle => 'Dokument';

  @override
  String get docFileLoadFailed => 'Nie udało się wczytać pliku';

  @override
  String get docFileReplaced => 'Zastąpiono plik';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Zastąpiono plik: $size';
  }

  @override
  String get docFileSaved => 'Zapisano plik.';

  @override
  String get docGuaranteeHint =>
      'Uwaga: data rękojmi jest Twoją własną informacją/szacunkiem. Aplikacja nie zna sytuacji prawnej Twojego konkretnego przypadku — to nie jest porada prawna ani zweryfikowany termin.';

  @override
  String get docGuaranteeUntilLabel =>
      'Rękojmia kończy się (własna informacja)';

  @override
  String get docImageCannotShow => 'Nie można wyświetlić obrazu';

  @override
  String get docImageFallbackTitle => 'Obraz';

  @override
  String get docImageMissing => 'Brak obrazu w folderze aplikacji';

  @override
  String get docImageNotLoaded =>
      'Ten obraz nie jest wczytywany (brak obrazów z sieci w aplikacji).';

  @override
  String get docImportAnyFile =>
      'Importuj dowolny plik (tylko zapis/udostępnianie)';

  @override
  String get docImportFileLabel => 'Importuj plik (PDF/obraz/tekst/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Plik nie jest prawidłową pliką tekstową UTF-8 i nie można go edytować.';

  @override
  String get docInvalidUtf8View =>
      'Plik nie jest prawidłową pliką tekstową UTF-8 i nie można go wyświetlić.';

  @override
  String get docLinkCreateAction => 'Powiąż';

  @override
  String get docLinkCreateTitle => 'Utwórz powiązanie';

  @override
  String get docLinkDeleteMessage =>
      'Powiązanie zostanie usunięte. Same dokumenty pozostaną w sejfie.';

  @override
  String get docLinkDeleteTitle => 'Usunąć powiązanie?';

  @override
  String get docLinkDeleteTooltip => 'Usuń powiązanie';

  @override
  String get docLinkDeletedDocument => 'Usunięty dokument';

  @override
  String get docLinkFab => 'Powiązanie';

  @override
  String get docLinkKindLabel => 'Rodzaj';

  @override
  String get docLinkLabelHint => 'np. Aneks nr 2';

  @override
  String get docLinkLabelOptional => 'Oznaczenie (opcjonalnie)';

  @override
  String get docLinkLoadFailed => 'Nie udało się wczytać powiązań';

  @override
  String get docLinkNoSecondDocument =>
      'W sejfie nie ma jeszcze drugiego dokumentu, z którym można by powiązać ten dokument.';

  @override
  String get docLinkRelationCancellation => 'Wypowiedzenie';

  @override
  String get docLinkRelationInvoice => 'Faktura';

  @override
  String get docLinkRelationRelated => 'Inny związek';

  @override
  String get docLinkRelationSupplement => 'Aneks / uzupełnienie';

  @override
  String get docLinkTargetLabel => 'Odnosi się do dokumentu';

  @override
  String get docLinksEmpty =>
      'Brak powiązań.\nPowiąż ten dokument np. z jego aneksem, odpowiednim wypowiedzeniem lub fakturą.';

  @override
  String get docLinksIncoming => 'Odniesienia od';

  @override
  String get docLinksIntro =>
      'Drzewo umów pokazuje, które dokumenty są ze sobą powiązane — np. umowa, aneks, wypowiedzenie i faktura.';

  @override
  String get docLinksNotOpened =>
      'Linki nie są otwierane — aplikacja działa w pełni offline.';

  @override
  String get docLinksOutgoing => 'Odnosi się do';

  @override
  String get docLinksTitle => 'Drzewo umów';

  @override
  String get docLinksTooltip => 'Drzewo umów (powiązania)';

  @override
  String get docLoadFailed => 'Nie udało się wczytać dokumentu';

  @override
  String get docMimeTypeLabel => 'Typ pliku';

  @override
  String get docModifiedLabel => 'Ostatnio zmieniono';

  @override
  String get docNextPage => 'Następna strona';

  @override
  String get docNoChanges => 'Brak zmian.';

  @override
  String get docNoPreviewSubtitle =>
      'Plik jest zapisany w sejfie (z hashem i rozmiarem) i można go udostępnić lub otworzyć w innej aplikacji przez menu udostępniania.';

  @override
  String get docNoPreviewTitle => 'Dla tego typu pliku nie ma podglądu';

  @override
  String get docNotFound => 'Nie znaleziono dokumentu.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Wypowiedzenie najpóźniej: $deadline (koniec umowy: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Przed końcem umowy, w wybranej jednostce.';

  @override
  String get docNoticePeriodLabel => 'Okres wypowiedzenia';

  @override
  String get docOcrHelper =>
      'Wklej tu tekst z dokumentu, aby wyszukiwanie pełnotekstowe mogło go znaleźć. Automatyczne rozpoznawanie tekstu (OCR) pojawi się w późniejszej wersji — wymaga dołączonego modelu, ponieważ aplikacja nie używa internetu do takich funkcji.';

  @override
  String get docOcrLabel => 'Rozpoznany tekst (opcjonalnie)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Otwórz w edytorze tekstu sformatowanego';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Strona $pageString z $totalString';
  }

  @override
  String get docPageRenderFailed => 'Nie udało się wyrenderować strony';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Akapit $indexString';
  }

  @override
  String get docPrevPage => 'Poprzednia strona';

  @override
  String get docPreview => 'Podgląd';

  @override
  String get docRawText => 'Tekst surowy';

  @override
  String get docReminderActivate => 'Aktywuj przypomnienie';

  @override
  String get docReminderSubtitle =>
      'Lokalne powiadomienie przed terminem (domyślnie 14 i 3 dni przed, można zmienić w ustawieniach). Obowiązuje z tymi samymi wyprzedzeniami także dla daty gwarancji i rękojmi.';

  @override
  String get docRichReadError =>
      'Nie udało się odczytać dokumentu tekstu sformatowanego.';

  @override
  String get docShareOpenOtherApp => 'Udostępnij / otwórz w innej aplikacji';

  @override
  String get docShow => 'Pokaż';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Rozmiar';

  @override
  String get docStatusActive => 'Aktywny';

  @override
  String get docStatusArchived => 'Zarchiwizowany';

  @override
  String get docStatusCancelled => 'Wypowiedziany';

  @override
  String get docStatusHelper =>
      'Wypowiedziane i zarchiwizowane dokumenty nie wyzwalają już przypomnień.';

  @override
  String get docTableAddColumn => 'Kolumna';

  @override
  String get docTableAddRow => 'Wiersz';

  @override
  String get docTableApply => 'Zastosuj';

  @override
  String get docTableCellHint => 'Komórka';

  @override
  String get docTableEditTitle => 'Edytuj tabelę';

  @override
  String get docTableFirstRowHeader => 'Pierwszy wiersz jest wierszem nagłówka';

  @override
  String get docTableHeaderHint => 'Nagłówek';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Usuń kolumnę $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Usuń wiersz $indexString';
  }

  @override
  String get docTextHint => 'Tekst dokumentu';

  @override
  String get docTitleLabel => 'Tytuł *';

  @override
  String get docTitlePlain => 'Tytuł';

  @override
  String get docUnknown => 'nieznany';

  @override
  String get docWarrantyUntilLabel => 'Gwarancja kończy się';

  @override
  String get done => 'Gotowe';

  @override
  String get edit => 'Edytuj';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString znaku',
      many: '$countString znaków',
      few: '$countString znaki',
      one: '1 znak',
    );
    return '$_temp0 · Zawsze przejmowany i eksportowany jest pełny tekst.';
  }

  @override
  String get editorConvertNote =>
      'Tekst zostanie w pełni przejęty i zapisany jako nowy dokument tekstu sformatowanego — oryginał pozostanie bez zmian.';

  @override
  String get editorDiscard => 'Odrzuć';

  @override
  String get editorDiscardBody =>
      'Dokument został zmieniony, ale nie zapisany.';

  @override
  String get editorDiscardTitle => 'Odrzucić zmiany?';

  @override
  String get editorEditDocument => 'Edytuj dokument';

  @override
  String get editorEditTable => 'Edytuj tabelę';

  @override
  String get editorExportDocx => 'Eksportuj jako DOCX';

  @override
  String get editorExportMarkdown => 'Eksportuj jako Markdown';

  @override
  String get editorExportOp => 'Eksport';

  @override
  String get editorExportPdf => 'Eksportuj jako PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Zapisano eksport: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Eksport jest udostępniany: $fileName';
  }

  @override
  String get editorExportTooltip => 'Eksportuj';

  @override
  String get editorFontHuge => 'Bardzo duży';

  @override
  String get editorFontLarge => 'Duży';

  @override
  String get editorFontMonospace => 'O stałej szerokości';

  @override
  String get editorFontSerif => 'Szeryfowa';

  @override
  String get editorFontSmall => 'Mały';

  @override
  String get editorImageMissing => 'Brak obrazu w folderze aplikacji';

  @override
  String get editorImageNotDisplayable => 'Nie można wyświetlić obrazu';

  @override
  String get editorImageUnreadable => 'Nie udało się odczytać obrazu';

  @override
  String get editorInsertImage => 'Wstaw obraz';

  @override
  String get editorInsertTable => 'Wstaw tabelę';

  @override
  String get editorKeepEditing => 'Kontynuuj edycję';

  @override
  String get editorLinksOffline =>
      'Linki nie są otwierane — aplikacja działa w pełni offline.';

  @override
  String get editorLoadFailed => 'Nie udało się wczytać dokumentu';

  @override
  String get editorNewDocument => 'Nowy dokument';

  @override
  String get editorNotRichText =>
      'Ten dokument nie jest dokumentem tekstu sformatowanego lub został usunięty.';

  @override
  String get editorNotUtf8 =>
      'Plik nie jest prawidłowym plikiem tekstowym UTF-8 i nie można go przekształcić.';

  @override
  String get editorOpenInEditor => 'Otwórz w edytorze';

  @override
  String get editorPlaceholder => 'Pisz tekst …';

  @override
  String get editorSaved => 'Zapisano dokument.';

  @override
  String get editorSaving => 'Zapisywanie …';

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

    return 'Tabela $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Nie udało się odczytać tabeli';

  @override
  String get editorTitleLabel => 'Tytuł';

  @override
  String get emergencyAllergiesLabel => 'Alergie / nietolerancje';

  @override
  String get emergencyBloodTypeLabel => 'Grupa krwi';

  @override
  String get emergencyContact1Label => 'Kontakt awaryjny 1 (imię, telefon)';

  @override
  String get emergencyContact2Label => 'Kontakt awaryjny 2 (imię, telefon)';

  @override
  String get emergencyContactsOnlySubject =>
      'Karta awaryjna — tylko kontakty awaryjne';

  @override
  String get emergencyContactsOnlyText =>
      'Tworzy zredukowaną kartę do udostępnienia, zawierającą wyłącznie imię i oba kontakty awaryjne — bez grupy krwi, leków i danych ubezpieczeniowych.';

  @override
  String get emergencyContactsOnlyTitle => 'Eksport: tylko kontakty awaryjne';

  @override
  String get emergencyInsuranceLabel => 'Ubezpieczenie zdrowotne';

  @override
  String get emergencyMedicationsLabel => 'Leki';

  @override
  String get emergencyNameLabel => 'Imię i nazwisko';

  @override
  String get emergencyNotesLabel => 'Dalsze wskazówki';

  @override
  String get emergencyPdfPreviewTab => 'Podgląd PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Numer ubezpieczonego';

  @override
  String get emergencySaved => 'Zapisano kartę awaryjną.';

  @override
  String get emergencySensitiveText =>
      'Karta awaryjna zawiera dane zdrowotne. Pozostaje na urządzeniu — udostępniaj PDF tylko świadomie zaufanym osobom.';

  @override
  String get emergencySensitiveTitle => 'Dane wrażliwe';

  @override
  String get emergencyShareContactsOnly =>
      'Udostępnij tylko kontakty awaryjne jako PDF';

  @override
  String get emergencySharePdfTooltip => 'Udostępnij PDF';

  @override
  String get emergencyTitle => 'Karta awaryjna';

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

    return 'Kopia zapasowa pochodzi z nowszej wersji aplikacji (schemat $backupVersionString, obsługiwany: $supportedVersionString). Najpierw zaktualizuj aplikację.';
  }

  @override
  String get errCropEmpty => 'Obszar przycięcia jest pusty.';

  @override
  String get errDocxInvalidZip =>
      'Plik nie jest prawidłowym dokumentem DOCX (uszkodzony ZIP).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Plik nie jest prawidłowym dokumentem DOCX (brakuje $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Akapit $indexString nie istnieje ($totalString akapitów).';
  }

  @override
  String get errDocxUnreadable => 'Nie udało się odczytać dokumentu DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Walidacja nie powiodła się: zmieniła się liczba akapitów.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Walidacja nie powiodła się: akapit $indexString nie został poprawnie zapisany.';
  }

  @override
  String get errElementOutsidePage => 'Element znajduje się poza stroną.';

  @override
  String get errElementSizeInvalid => 'Element ma nieprawidłowy rozmiar.';

  @override
  String get errFontSizePositive => 'Rozmiar czcionki musi być większy niż 0.';

  @override
  String get errHandoverNotSigned => 'To przekazanie nie jest podpisane.';

  @override
  String get errImageAspectInvalid => 'Proporcje obrazu są nieprawidłowe.';

  @override
  String get errImageUnreadable =>
      'Nie udało się odczytać obrazu (nieznany lub uszkodzony format).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kontrola integralności nie powiodła się: $countString zdjęć nie zgadza się z zapisanym hashem. Protokół nie zostanie podpisany.';
  }

  @override
  String get errLinkCycle =>
      'To powiązanie utworzyłoby cykl w drzewie umów i dlatego jest odrzucane.';

  @override
  String get errLinkDocumentsMissing =>
      'Oba dokumenty powiązania muszą znajdować się w sejfie.';

  @override
  String get errLinkDuplicate => 'To powiązanie już istnieje.';

  @override
  String get errLinkSelfReference =>
      'Dokument nie może odwoływać się do samego siebie.';

  @override
  String get errLinkUnknownRelation => 'Nieznany rodzaj powiązania.';

  @override
  String get errMergeMinTwo => 'Do scalenia potrzeba co najmniej 2 plików PDF.';

  @override
  String get errNoPagesToMerge => 'Brak stron do scalenia.';

  @override
  String get errNoRedactAreas => 'Nie podano obszarów do zaczernienia.';

  @override
  String get errPageSizeInvalid => 'Rozmiar strony jest nieprawidłowy.';

  @override
  String get errPasswordTooShort => 'Hasło musi mieć co najmniej 10 znaków.';

  @override
  String get errSelectArea => 'Wybierz co najmniej jeden obszar.';

  @override
  String get errSelectObjects => 'Wybierz co najmniej jeden obiekt.';

  @override
  String get errSignatureNameRequired => 'Podaj nazwę dla podpisu.';

  @override
  String get errVaultAuth => 'Błędne hasło lub uszkodzony plik.';

  @override
  String get errVaultChecksumMismatch =>
      'Suma kontrolna zawartości kopii zapasowej się nie zgadza.';

  @override
  String get errVaultContentDamaged =>
      'Zawartość kopii zapasowej jest uszkodzona.';

  @override
  String get errVaultFileTooShort =>
      'Plik jest za krótki jak na kopię .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'Nagłówek kopii zapasowej jest uszkodzony.';

  @override
  String get errVaultInvalidFile => 'Nieprawidłowy plik .utvault.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Nieznana wersja formatu $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Nieznana procedura KDF: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Kariera i aplikowanie';

  @override
  String get galleryAreaHousing => 'Mieszkanie i przekazanie';

  @override
  String get galleryAreaLegal => 'Prawo i pełnomocnictwa';

  @override
  String get galleryAreaMoney => 'Pieniądze i biznes';

  @override
  String get galleryAreaMoving => 'Przeprowadzka';

  @override
  String get galleryAreaOther => 'Inne';

  @override
  String get galleryAreaPrivate => 'Prywatne i uroczystości';

  @override
  String get galleryAreaTerminations => 'Wypowiedzenia';

  @override
  String get galleryAreaWork => 'Praca i organizacja';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '„$title“ zostanie usunięty. PDF już zapisany w sejfie pozostanie tam zachowany.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Usunąć dokument?';

  @override
  String get galleryDeleteDocumentTooltip => 'Usuń dokument';

  @override
  String get galleryDeleteDraftTitle => 'Usunąć szkic?';

  @override
  String get galleryDeleteDraftTooltip => 'Usuń szkic';

  @override
  String galleryDeletePackageMessage(String title) {
    return '„$title“ zostanie usunięty. Zapisane szkice pozostaną, ale bez pakietu nie będzie można ich już otworzyć.';
  }

  @override
  String get galleryDeletePackageTitle => 'Usunąć pakiet?';

  @override
  String get galleryDeletePackageTooltip => 'Usuń zaimportowany pakiet';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString projektu',
      many: '$countString projektów',
      few: '$countString projekty',
      one: '1 projekt',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Projekt: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Usunięto dokument.';

  @override
  String get galleryHtmlTemplate => 'Szablon HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF w sejfie';

  @override
  String get galleryImportRejected => 'Import odrzucony';

  @override
  String galleryImportSuccess(String title) {
    return 'Zaimportowano i sprawdzono szablon „$title“.';
  }

  @override
  String get galleryImportZip => 'Importuj własny pakiet szablonów (ZIP)';

  @override
  String get galleryImportedPackage => 'Zaimportowany pakiet';

  @override
  String get galleryInVaultSuffix => ' · zapisano w sejfie';

  @override
  String get galleryIntro =>
      'Najpierw wybierz projekt, potem wypełnij formularz — tekst można potem dowolnie edytować. Wszystko pozostaje offline na tym urządzeniu. Wpisy z odznaką HTML są szablonami lokalnego silnika HTML (formularz, edycja bezpośrednia i tryb druku czarno-białego).';

  @override
  String get galleryLoadError => 'Błąd podczas wczytywania';

  @override
  String get galleryLoadFailed => 'Nie udało się wczytać szablonów';

  @override
  String get galleryMyDocuments => 'Moje dokumenty';

  @override
  String get galleryMyHtmlDrafts => 'Moje szkice HTML';

  @override
  String get galleryNoDocuments =>
      'Brak dokumentów. Wybierz powyżej szablon, aby utworzyć pierwszy.';

  @override
  String get galleryTitle => 'Szablony i projekty';

  @override
  String get handoverAddressLabel => 'Adres mieszkania *';

  @override
  String get handoverAddressRequired => 'Wprowadź adres';

  @override
  String get handoverClose => 'Zamknij';

  @override
  String get handoverCompareBanner =>
      'Raport porównuje pomieszczenia i usterki wprowadzenia się z tym wyprowadzeniem się i rozlicza koszty napraw nowych usterek względem kaucji (rejestr, obszar Kaucja).';

  @override
  String get handoverCompareFailed => 'Porównanie nie powiodło się';

  @override
  String get handoverCompareNoMoveIn =>
      'Dla tego przekazania wyprowadzenia nie znaleziono przekazania wprowadzenia (ta sama przeprowadzka lub ten sam adres). Najpierw zarejestruj przekazanie wprowadzenia.';

  @override
  String get handoverCompareSubtitle =>
      'Porównaj wprowadzenie z wyprowadzeniem, rozlicz koszty napraw względem kaucji (PDF)';

  @override
  String get handoverCompareTitle => 'Porównanie + kaucja';

  @override
  String get handoverDateLabel => 'Data przekazania';

  @override
  String handoverDeleteMessage(String address) {
    return 'Przekazanie „$address“ zostanie trwale usunięte wraz ze wszystkimi pomieszczeniami, usterkami, zdjęciami, stanami liczników i kluczami. Nie da się tego cofnąć.';
  }

  @override
  String get handoverDeleteTitle => 'Usunąć przekazanie?';

  @override
  String get handoverDepositSubtitle =>
      'Kwota, stan płatności/zwrotu, własne terminy i powiązane dokumenty';

  @override
  String get handoverDeviationsText =>
      'Te składniki nie zgadzają się już ze stanem z chwili podpisu. Dotknij składnika, aby przejść do miejsca:';

  @override
  String get handoverDeviationsTitle => 'Znaleziono odchylenie';

  @override
  String get handoverEditTitle => 'Edytuj przekazanie';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nZmiany możliwe tylko jako nowa wersja.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Typ, liczba, oznaczenie, przekazano tak/nie';

  @override
  String get handoverLandlordLabel => 'Wynajmujący';

  @override
  String get handoverLandlordSubtitle =>
      'Jednostronne potwierdzenie do zameldowania w urzędzie meldunkowym, wstępnie wypełnione z danych protokołu (PDF)';

  @override
  String get handoverLandlordTitle =>
      'Potwierdzenie zamieszkania od wynajmującego';

  @override
  String get handoverLedgerSubtitle => 'Lokalny rejestr — bez konta, bez IBAN';

  @override
  String get handoverLedgerTitle => 'Kaucja i czynsz';

  @override
  String get handoverListEmpty =>
      'Brak przekazania.\nUtwórz swoje pierwsze przekazanie — pomieszczenia, liczniki i klucze będą rejestrowane krok po kroku.';

  @override
  String get handoverListTitle => 'Przekazania';

  @override
  String get handoverLockedText =>
      'Tego przekazania nie można już zmienić. W celu poprawek utwórz nową wersję.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Odczyty każdego licznika we wszystkich przekazaniach, z różnicami zużycia i krzywą';

  @override
  String get handoverMetersSubtitle =>
      'Prąd, gaz, woda, ogrzewanie — z kontrolą wiarygodności';

  @override
  String get handoverMoveIn => 'Wprowadzenie się';

  @override
  String get handoverMoveOut => 'Wyprowadzenie się';

  @override
  String get handoverNew => 'Przekazanie';

  @override
  String get handoverNewTitle => 'Nowe przekazanie';

  @override
  String get handoverNewVersionSubtitle =>
      'Kopiuje całą zawartość do nowego, edytowalnego przekazania; stara wersja pozostaje bez zmian.';

  @override
  String get handoverNewVersionTitle => 'Utwórz nową wersję';

  @override
  String get handoverNoAddress => '(bez adresu)';

  @override
  String get handoverNoHandoverYet => 'Brak przekazania.';

  @override
  String get handoverNoPreset => 'Brak presetu — standardowe pomieszczenia';

  @override
  String get handoverNotFound => 'Nie znaleziono przekazania.';

  @override
  String get handoverNotesLabel => 'Uwagi';

  @override
  String get handoverOpenHtmlTemplate =>
      'Otwórz jako szablon HTML (z eksportem czarno-białym)';

  @override
  String get handoverOpenStatus => 'otwarte';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Uwaga: $countString zdjęcia nie zgadza się z zapisanym hashem lub go brakuje.',
      many:
          'Uwaga: $countString zdjęć nie zgadza się z zapisanym hashem lub ich brakuje.',
      few:
          'Uwaga: $countString zdjęcia nie zgadzają się z zapisanym hashem lub ich brakuje.',
      one: 'Uwaga: 1 zdjęcie nie zgadza się z zapisanym hashem lub go brakuje.',
    );
    return '$_temp0 Protokół nie może w ten sposób uchodzić za niezmieniony.';
  }

  @override
  String get handoverPdfLockedNote =>
      'To przekazanie jest podpisane i zablokowane. Szablon tworzy nowy dokument; oryginał pozostaje bez zmian.';

  @override
  String get handoverPdfRecheck => 'Sprawdź ponownie';

  @override
  String get handoverPdfSubtitle =>
      'Twórz, sprawdzaj i udostępniaj (z łańcuchem hashy)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Protokół zdawczo-odbiorczy – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF protokołu';

  @override
  String get handoverPdfUnsignedBanner =>
      'To przekazanie nie jest jeszcze podpisane. PDF pokaże „niepodpisano“ i brak łańcucha hashy.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Wybierz przekazanie';

  @override
  String get handoverPresetCreate => 'Utwórz';

  @override
  String get handoverPresetCreateTitle => 'Utwórz preset';

  @override
  String handoverPresetCreated(String name) {
    return 'Utworzono preset „$name“.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Preset „$name“ zostanie usunięty. Już utworzone przekazania pozostaną bez zmian.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Usunąć preset?';

  @override
  String get handoverPresetEditTitle => 'Edytuj preset';

  @override
  String get handoverPresetFromHandover => 'Utwórz z przekazania';

  @override
  String get handoverPresetFromSubtitle =>
      'Przejmij pomieszczenia i liczniki z przekazania';

  @override
  String get handoverPresetHelper =>
      'Wstępnie wypełnia pomieszczenia i liczniki nowego przekazania';

  @override
  String get handoverPresetLabel => 'Preset mieszkania (opcjonalnie)';

  @override
  String get handoverPresetManual => 'Utwórz ręcznie';

  @override
  String get handoverPresetManualSubtitle => 'Wprowadź nazwę i pomieszczenia';

  @override
  String get handoverPresetMetersKept =>
      'Liczniki presetu zostaną zachowane. Liczniki najłatwiej zmienisz przez „Utwórz z przekazania“.';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString licznika',
      many: '$countString liczników',
      few: '$countString liczniki',
      one: '1 licznik',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Nazwa presetu';

  @override
  String get handoverPresetNameRequired => 'Wprowadź nazwę.';

  @override
  String get handoverPresetNameStarLabel => 'Nazwa *';

  @override
  String get handoverPresetNameTitle => 'Nazwij preset';

  @override
  String get handoverPresetRoomsHint => 'Kuchnia\nŁazienka\nPrzedpokój';

  @override
  String get handoverPresetRoomsLabel => 'Pomieszczenia (jedno w wierszu)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pomieszczenia',
      many: '$countString pomieszczeń',
      few: '$countString pomieszczenia',
      one: '1 pomieszczenie',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Brak presetów.\nUtwórz preset lub utwórz go z istniejącego przekazania — nowe przekazania będą nim wstępnie wypełniane jednym dotknięciem.';

  @override
  String get handoverPresetsTitle => 'Presety mieszkań';

  @override
  String get handoverRoomsSubtitle =>
      'Sprawdzaj pomieszczenie po pomieszczeniu, rejestruj usterki ze zdjęciami';

  @override
  String get handoverSaving => 'Zapisywanie …';

  @override
  String get handoverSignedLocked => 'Podpisano i zablokowano';

  @override
  String get handoverSignedStatus => 'podpisano';

  @override
  String get handoverTenantLabel => 'Najemca';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Najemca: $tenant · Wynajmujący: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Przebieg dowodowy wszystkich usterek tego mieszkania przy wprowadzeniu i wyprowadzeniu';

  @override
  String get handoverTitle => 'Przekazanie';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Znaleziono odchylenie: zapisane dane nie zgadzają się już z hashem protokołu. Dla tego przekazania brakuje hashy składników (stare dane), dlatego miejsca nie da się dokładniej określić.';

  @override
  String get handoverVerifyOperation => 'Sprawdzenie';

  @override
  String get handoverVerifySubtitle =>
      'Przelicz i porównaj łańcuch hashy oraz hashe zdjęć';

  @override
  String get handoverVerifySuccess =>
      'Sprawdzenie pomyślne: łańcuch hashy się zgadza.';

  @override
  String get handoverVerifyTitle => 'Sprawdź protokół';

  @override
  String get healthAuditFailedFallback => 'Nie udało się wykonać audytu.';

  @override
  String get healthDeleteAction => 'Usuń …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString plików bez wpisu w bazie danych zostanie trwale usuniętych:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible => '\n\nNie da się tego cofnąć.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… i $countString kolejnych';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Najpierw wymienia pliki i usuwa je dopiero po Twoim wyraźnym potwierdzeniu w oknie dialogowym.';

  @override
  String get healthDeleteOrphansTitle => 'Usunąć osierocone pliki?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Usuń osierocone pliki ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Usuń trwale';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $countString osieroconego pliku.',
      many: 'Usunięto $countString osieroconych plików.',
      few: 'Usunięto $countString osierocone pliki.',
      one: 'Usunięto 1 osierocony plik.',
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

    return 'Usunięto $deletedString, nie udało się usunąć $failedString.';
  }

  @override
  String get healthNoResult => 'Brak dostępnego wyniku audytu.';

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

    return '$okString OK · $warningsString ostrzeżeń · $errorsString błędów. Audyt jest wyłącznie odczytujący i niczego nie zmienia.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Wynik ogólny: $label';
  }

  @override
  String get healthRepairNote =>
      'Tylko na Twoje wyraźne działanie — sam audyt niczego nie naprawia ani nie usuwa.';

  @override
  String get healthRepairSection => 'Działania naprawcze';

  @override
  String get healthRerunTooltip => 'Wykonaj audyt ponownie';

  @override
  String get healthRescheduleAction => 'Zaplanuj ponownie';

  @override
  String get healthRescheduleFailedFallback =>
      'Nie udało się ponownie zaplanować przypomnień. Spróbuj ponownie.';

  @override
  String get healthRescheduleSubtitle =>
      'Planuje wszystkie przypomnienia na nowo na podstawie aktualnych danych (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Przypomnienia zostały ponownie zaplanowane. Uwaga: błędy wtyczki powiadomień są rejestrowane wewnętrznie przez synchronizację przypomnień i nie są przekazywane jako wyjątki — pojedynczy cichy błąd wtyczki nie może być tu wykazany osobno.';

  @override
  String get healthRescheduleTitle => 'Zaplanuj przypomnienia ponownie';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Ostrzeżenie';

  @override
  String get healthTitle => 'Audyt kondycji i ochrony';

  @override
  String get htmlAddRow => 'Dodaj wiersz';

  @override
  String get htmlBack => 'Wstecz';

  @override
  String get htmlBlockDivider => 'Linia podziału';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Nagłówek $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Ten typ bloku jest utrzymywany w formularzu i można go tu tylko przesuwać lub usuwać.';

  @override
  String get htmlBlockPageBreak => 'Podział strony';

  @override
  String get htmlBlockParagraph => 'Akapit';

  @override
  String get htmlBlockSignature => 'Podpis';

  @override
  String get htmlBlockTable => 'Tabela';

  @override
  String get htmlBlocksStale =>
      'Formularz został zmieniony. Bloki poniżej są jeszcze w starym stanie.';

  @override
  String get htmlBwDescription =>
      'Ścisłe czarno-białe: tekst czysto czarny, powierzchnie białe (nagłówki tabel jasnoszare), linie czarne — dla czystego wydruku i ręcznego wypełniania.';

  @override
  String get htmlBwMode => 'Czarno-biały (druk)';

  @override
  String get htmlChangeKindChanged => 'zmieniono';

  @override
  String get htmlChangeKindNew => 'nowy';

  @override
  String get htmlChangeKindRemoved => 'usunięto';

  @override
  String get htmlClose => 'Zamknij';

  @override
  String get htmlColorDescription =>
      'Podgląd kolorów jak w projekcie szablonu. Dla wydruków na drukarkach czarno-białych warto użyć trybu czarno-białego.';

  @override
  String get htmlColorMode => 'Kolor';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Kolumna $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Uzupełnij jeszcze';

  @override
  String get htmlCreate => 'Utwórz';

  @override
  String get htmlDateFormatHint => 'DD.MM.RRRR';

  @override
  String get htmlDeleteBlock => 'Usuń blok';

  @override
  String get htmlDeleteRow => 'Usuń wiersz';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Blok tekstowy $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ten szkic różni się od pustego szablonu:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Zmiany względem szablonu';

  @override
  String get htmlDirectHint =>
      'Dotknij bloku, aby zmienić jego tekst. Nagłówki można przekształcać w akapity i odwrotnie; bloki można przesuwać, usuwać i wstawiać na nowo.';

  @override
  String get htmlDocumentTitleLabel => 'Tytuł dokumentu';

  @override
  String get htmlDraftNotFound => 'Nie znaleziono tego szkicu.';

  @override
  String get htmlDraftSaved => 'Zapisano szkic.';

  @override
  String get htmlEditListTitle => 'Edytuj listę';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Edytuj wiersz $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Edytuj tabelę';

  @override
  String get htmlEditTextTitle => 'Edytuj tekst';

  @override
  String get htmlExportAnyway => 'Eksportuj mimo to';

  @override
  String get htmlInsertBlock => 'Wstaw blok';

  @override
  String get htmlKindLabel => 'Rodzaj';

  @override
  String get htmlLegalHint =>
      'Pomoc w formułowaniu tej aplikacji — nie jest to porada prawna. Terminy i wymogi formalne wynikają z umowy i prawa.';

  @override
  String get htmlListHint => 'Jeden punkt w wierszu';

  @override
  String htmlLoadFailed(String error) {
    return 'Nie udało się wczytać szablonu.\n$error';
  }

  @override
  String get htmlMenuExport => 'Eksportuj PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Zbuduj teczkę aplikacyjną';

  @override
  String get htmlMenuPreview => 'Podgląd PDF';

  @override
  String get htmlMenuShare => 'Udostępnij PDF';

  @override
  String get htmlMenuVault => 'Zapisz PDF w sejfie';

  @override
  String get htmlModeDesign => 'Projekt i czarno-biały';

  @override
  String get htmlModeDirect => 'Bezpośrednio';

  @override
  String get htmlModeForm => 'Formularz';

  @override
  String get htmlMoveDown => 'W dół';

  @override
  String get htmlMoveUp => 'W górę';

  @override
  String get htmlNewHeading => 'Nowy nagłówek';

  @override
  String get htmlNewParagraph => 'Nowy akapit';

  @override
  String get htmlNoRows => 'Brak wierszy.';

  @override
  String get htmlNoSignatureHint =>
      'Brak zapisanego podpisu — zostanie wydrukowana linia. Podpisami zarządzasz w sejfie.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ten szablon został zmieniony od ostatniego zapisania tego szkicu$versions. Twój szkic pozostaje bez zmian — nowe lub zmienione pola szablonu mogą tu nie być widoczne. Zapisanie resetuje tę wskazówkę.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (szkic: wersja $draftVersion, szablon: wersja $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Wybierz datę';

  @override
  String get htmlPortfolioBuildTitle => 'Zbuduj teczkę aplikacyjną';

  @override
  String get htmlPortfolioBuilding => 'Tworzenie …';

  @override
  String get htmlPortfolioCertificates => 'Świadectwa z sejfu';

  @override
  String get htmlPortfolioCoverLetterLabel => 'List motywacyjny (szkic)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Strona tytułowa (szkic)';

  @override
  String get htmlPortfolioCreate => 'Utwórz teczkę';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Teczka znajduje się w sejfie ($pagesString stron):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Utworzono teczkę aplikacyjną';

  @override
  String get htmlPortfolioImage => 'Obraz';

  @override
  String get htmlPortfolioIntro =>
      'Kolejność: strona tytułowa, list motywacyjny, to CV, potem świadectwa. Świadectwa są przejmowane jako strony PDF (tekst zostaje zachowany) lub strony obrazów — inne formaty (np. DOCX) nie mogą być osadzone i nie są dostępne do wyboru.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Nie udało się wczytać wyboru.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Brak dokumentów PDF lub obrazów w sejfie.';

  @override
  String get htmlPortfolioNone => '— brak —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString strony',
      many: '• $label — $countString stron',
      few: '• $label — $countString strony',
      one: '• $label — 1 strona',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNie przejęto:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Brakuje szablonu „$id“.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Teczka aplikacyjna — $title';
  }

  @override
  String get htmlRegenerate => 'Wygeneruj na nowo';

  @override
  String get htmlRow => 'Wiersz';

  @override
  String get htmlSaveDraftTooltip => 'Zapisz szkic';

  @override
  String get htmlSignatureHint => 'Wybierz zapisany podpis lub drukuj linię.';

  @override
  String get htmlSignatureLineOption => 'Linia (bez obrazu podpisu)';

  @override
  String get htmlStayHere => 'Zostań tutaj';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Nagłówek: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Nie znaleziono szablonu.';

  @override
  String get htmlTemplateTitle => 'Szablon';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Szablon „$id“ nie jest już dostępny.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Wskazówki dotyczące szablonu: $warnings';
  }

  @override
  String get htmlTextLabel => 'Tekst';

  @override
  String get htmlUnderstood => 'Rozumiem';

  @override
  String get htmlVaultSavedText =>
      'PDF znajduje się teraz w sejfie i można go tam dalej przetwarzać narzędziami PDF (scalanie, podpisywanie, zarządzanie stronami, zaczernianie).';

  @override
  String get htmlVaultSavedTitle => 'Zapisano w sejfie';

  @override
  String get htmlViewInVault => 'Zobacz w sejfie';

  @override
  String get imageApplyCrop => 'Zastosuj przycięcie';

  @override
  String get imageClearStrokes => 'Wyczyść pociągnięcia';

  @override
  String get imageCrop => 'Przytnij';

  @override
  String get imageDoneSave => 'Gotowe — zapisz';

  @override
  String get imageDragHint => 'Rozciągnij obszar palcem lub myszą.';

  @override
  String get imageDraw => 'Rysuj';

  @override
  String get imageDrawHint =>
      'Rysuj palcem lub myszą na obrazie (na czerwono).';

  @override
  String get imageEditTitle => 'Edytuj obraz';

  @override
  String get imageLoadFailed => 'Nie udało się wczytać obrazu';

  @override
  String get imageNoChanges => 'Brak zmian.';

  @override
  String get imageReplace => 'Zastąp';

  @override
  String get imageReplaced => 'Zastąpiono obraz.';

  @override
  String get imageRotate => 'Obróć';

  @override
  String get imageSaveAsNew => 'Zapisz jako nowy plik';

  @override
  String get imageSaveBody =>
      'Zapisanie jako nowy plik tworzy nowy dokument w sejfie, a oryginał pozostaje bez zmian. Zastąpienie nadpisuje oryginał nieodwracalnie.';

  @override
  String get imageSaveTitle => 'Zapisz edytowany obraz';

  @override
  String get imageSavedAsNew => 'Zapisano jako nowy dokument.';

  @override
  String get imageSaving => 'Zapisywanie …';

  @override
  String get imageStrokeLabel => 'Pociągnięcie:';

  @override
  String get imageStrokeMedium => 'Średnie';

  @override
  String get imageStrokeThick => 'Grube';

  @override
  String get imageStrokeThin => 'Cienkie';

  @override
  String imageTitleEdited(String title) {
    return '$title (edytowany)';
  }

  @override
  String get inventoryCsvExported => 'Wyeksportowano CSV.';

  @override
  String get inventoryCsvTooltip => 'Eksportuj jako CSV';

  @override
  String get inventoryExportCancelled => 'Eksport anulowany.';

  @override
  String get inventoryHtmlTooltip =>
      'Otwórz jako szablon HTML (inwentarz i lista kontrolna, druk czarno-biały)';

  @override
  String inventoryIntro(String title) {
    return 'Inwentarz „$title“ z wartościami szacunkowymi — dla ubezpieczenia mienia domowego lub przeprowadzkowego. Wartości są Twoimi szacunkami, nie wyceną.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString przedmiotu',
      many: '$countString przedmiotów',
      few: '$countString przedmioty',
      one: '1 przedmiot',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'wczytywanie …';

  @override
  String get inventoryNoBoxes => 'Brak kartonów.';

  @override
  String get inventoryOverview => 'Przegląd';

  @override
  String get inventoryPdfPreview => 'Podgląd PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inwentarz i lista kontrolna – $title';
  }

  @override
  String get inventoryTitle => 'Inwentarz ubezpieczeniowy';

  @override
  String get keysAdd => 'Klucze';

  @override
  String get keysAddTitle => 'Dodaj klucze';

  @override
  String get keysAllHandedOver =>
      'Wszystkie klucze są oznaczone jako przekazane — żaden nie brakuje do dosłania.';

  @override
  String keysDeleteMessage(String type) {
    return 'Wpis „$type“ zostanie usunięty.';
  }

  @override
  String get keysDeleteTitle => 'Usunąć wpis kluczy?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Dosłanie kluczy – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Udokumentuj brakujące (nieprzekazane) klucze jako dosłanie (szablon HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Udokumentuj dosłanie';

  @override
  String get keysEmpty => 'Nie zarejestrowano jeszcze kluczy.';

  @override
  String get keysHandedOver => 'przekazano';

  @override
  String get keysHandedOverLabel => 'Przekazano';

  @override
  String get keysLabelLabel => 'Oznaczenie';

  @override
  String get keysNoLabel => 'bez oznaczenia';

  @override
  String get keysNotHandedOver => 'nie przekazano';

  @override
  String get keysQuantityLabel => 'Liczba';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Pokwitowanie kluczy – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Wstępnie wypełnione pokwitowanie przekazanych kluczy (szablon HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Utwórz pokwitowanie kluczy';

  @override
  String get keysTitle => 'Wykaz kluczy';

  @override
  String get keysTypeLabel => 'Typ klucza';

  @override
  String get labelsDecreaseStartTooltip => 'Zmniejsz pozycję startową';

  @override
  String get labelsIncreaseStartTooltip => 'Zwiększ pozycję startową';

  @override
  String get labelsLayoutCompact => 'Kompaktowy (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Układ:';

  @override
  String get labelsLayoutLarge => 'Duży (2 × 4)';

  @override
  String get labelsLayoutList => 'Lista A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString etykiety na początku pierwszego arkusza pozostanie wolna.',
      many:
          '$countString etykiet na początku pierwszego arkusza pozostanie wolnych.',
      few:
          '$countString etykiety na początku pierwszego arkusza pozostaną wolne.',
      one: '1 etykieta na początku pierwszego arkusza pozostanie wolna.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Arkusz resztkowy: druk zaczyna się od etykiety';

  @override
  String get labelsListLayoutNote =>
      'W układzie listy nie ma stałych miejsc etykiet — pozycja startowa nie jest tam stosowana.';

  @override
  String get labelsNewSheetNote =>
      'Nowy arkusz: druk zaczyna się od pierwszej etykiety.';

  @override
  String get labelsNoneUnprinted =>
      'Brak niewydrukowanych etykiet. Wyłącz przełącznik, aby wydrukować wszystkie etykiety ponownie.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString z $totalString kartonów na arkuszu';
  }

  @override
  String get labelsOnlyUnprinted => 'Tylko jeszcze niewydrukowane etykiety';

  @override
  String get labelsShareButton => 'Udostępnij';

  @override
  String get labelsShareSubject => 'Etykiety QR';

  @override
  String get labelsSheetSaved => 'Zapisano arkusz etykiet.';

  @override
  String get labelsSheetShared => 'Arkusz etykiet został udostępniony.';

  @override
  String get labelsTitle => 'Arkusz etykiet QR';

  @override
  String get landlordAddressLabel => 'Adres mieszkania *';

  @override
  String landlordDocTitle(String address) {
    return 'Potwierdzenie zamieszkania od wynajmującego $address';
  }

  @override
  String get landlordFillAll =>
      'Wypełnij wszystkie dane — podgląd pojawi się wtedy tutaj.';

  @override
  String get landlordLandlordLabel =>
      'Wynajmujący / osoba użyczająca mieszkanie *';

  @override
  String get landlordMoveInDateLabel => 'Data wprowadzenia się';

  @override
  String get landlordSaveToVault => 'Zapisz w sejfie';

  @override
  String get landlordSavedToVault => 'Zapisano PDF w sejfie.';

  @override
  String get landlordSaving => 'Zapisywanie …';

  @override
  String get landlordTenantLabel => 'Osoba wprowadzająca się (najemca) *';

  @override
  String get ledgerAdd => 'Wpis';

  @override
  String get ledgerAmountLabel => 'Kwota';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Data';

  @override
  String ledgerDeleteMessage(String title) {
    return 'Wpis „$title“ zostanie usunięty.';
  }

  @override
  String get ledgerDeleteTitle => 'Usunąć wpis?';

  @override
  String get ledgerDeposit => 'Kaucja';

  @override
  String get ledgerEmpty =>
      'Brak wpisów. Zapisuj tu kaucję i płatności czynszu — pojawią się w protokole zdawczo-odbiorczym.';

  @override
  String get ledgerEntryTitle => 'Wpis rejestru';

  @override
  String get ledgerExpense => 'Wydatek';

  @override
  String get ledgerIncoming => 'Wpływ';

  @override
  String get ledgerInvalidAmount => 'Wprowadź prawidłową kwotę.';

  @override
  String get ledgerLocalNote =>
      'Wyłącznie lokalna księga kasowa dla kaucji i czynszu. Nie odbywa się żadna płatność i nie jest potrzebny IBAN.';

  @override
  String get ledgerNoteLabel => 'Notatka';

  @override
  String get ledgerRent => 'Czynsz';

  @override
  String get ledgerTitleLabel => 'Opis *';

  @override
  String get legalBackupText =>
      'Kopie zapasowe są szyfrowane AES-256-GCM; klucz jest wyprowadzany z Twojego hasła za pomocą PBKDF2 (210 000 iteracji). Nie ma odzyskiwania hasła: utrata hasła = utrata kopii zapasowej.';

  @override
  String get legalBackupTitle => 'Kopia zapasowa i hasło';

  @override
  String get legalDeadlinesText =>
      'Wszystkie terminy (np. przemeldowanie w urzędzie meldunkowym, okresy wypowiedzenia, wniosek o przekierowanie poczty) są niewiążącymi wartościami orientacyjnymi. Ustawowe terminy mogą się różnić w zależności od miejsca, umowy i konkretnego przypadku — sprawdź lokalnie i w umowie. Aplikacja nie świadczy porad prawnych.';

  @override
  String get legalDeadlinesTitle =>
      'Terminy na liście kontrolnej, w dokumentach i subskrypcjach';

  @override
  String get legalDepositRentText =>
      'Rejestr kaucji i czynszu to wyłącznie prywatny, lokalny zapis. Przez aplikację nie odbywa się żadna płatność, nie jest potrzebny IBAN i nie jest zintegrowana żadna usługa płatnicza.';

  @override
  String get legalDepositRentTitle => 'Kaucja i czynsz';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma skrócona (na każdym PDF protokołu): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Protokół zdawczo-odbiorczy i podpisy';

  @override
  String get legalHashChainText =>
      'Każdy podpisany protokół zawiera łańcuch hashy SHA-256. Umożliwia on wykrycie późniejszych zmian w zarejestrowanych danych (sprawdzenie możliwe w aplikacji). Nie zapobiega zmianom i nie zastępuje procedur notarialnych ani urzędowych.';

  @override
  String get legalHashChainTitle => 'Łańcuch hashy';

  @override
  String get legalInventoryText =>
      'Wartości zapisane w inwentarzu są wartościami szacunkowymi użytkownika. Nie są wyceną ani obietnicą ubezpieczyciela.';

  @override
  String get legalInventoryTitle =>
      'Inwentarz ubezpieczeniowy i wartości szacunkowe';

  @override
  String get legalPrivacyText =>
      'UmzugTresor nie zbiera danych, nie prowadzi serwerów, nie integruje zewnętrznych SDK i nie ma uprawnień do internetu ani stanu sieci. Wszystkie dane pozostają lokalnie na urządzeniu. Eksporty odbywają się tylko wtedy, gdy aktywnie zapiszesz je lub udostępnisz przez okno systemowe. Pełna polityka prywatności jest dołączona do projektu w pliku docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Prywatność';

  @override
  String get legalRedactionText =>
      'Zaczernianie działa na zasadzie rastrowej: strona jest renderowana jako obraz, wybrane obszary są zaczerniane jako piksele, a wynikiem jest nowy PDF bez warstwy tekstowej. Zaczerniona treść nie znajduje się w wyniku. Oryginał pozostaje niezmieniony na urządzeniu — przed przekazaniem zawsze sprawdź wynik i nigdy nie przekazuj przypadkiem oryginału.';

  @override
  String get legalRedactionTitle => 'Zaczernianie PDF';

  @override
  String get legalRemindersText =>
      'Przypomnienia są planowane lokalnie z niedokładnymi alarmami (około 09:00). W zależności od producenta urządzenia i optymalizacji baterii mogą dotrzeć z opóźnieniem. Dla krytycznych terminów ustaw dodatkowo własny budzik.';

  @override
  String get legalRemindersTitle => 'Przypomnienia';

  @override
  String get legalTitle => 'Informacje prawne i uwagi';

  @override
  String get metersAdd => 'Licznik';

  @override
  String get metersAddTitle => 'Dodaj stan licznika';

  @override
  String get metersCheckTitle => 'Sprawdź stan licznika';

  @override
  String get metersConfirmValue => 'Wartość się zgadza — zapisz';

  @override
  String get metersCourseEmpty =>
      'Brak stanów liczników w przekazaniach tego mieszkania.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Maks $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Wartość początkowa';

  @override
  String get metersCourseTitle => 'Przebieg licznika';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Łącznie $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nowy stan *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Nowy stan ($current) jest NIŻSZY niż stary stan ($previous). To nietypowe i może wskazywać na błąd odczytu lub wpisu.\n\nZapisz tylko, jeśli wartość naprawdę się zgadza (np. wymiana licznika). Potwierdzone ostrzeżenie zostanie wykazane w protokole.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Stan licznika dla $type zostanie usunięty.';
  }

  @override
  String get metersDeleteTitle => 'Usunąć stan licznika?';

  @override
  String get metersEditTitle => 'Edytuj stan licznika';

  @override
  String get metersEmpty => 'Nie zarejestrowano jeszcze stanów liczników.';

  @override
  String get metersInvalidReading => 'Wprowadź prawidłowy nowy stan licznika.';

  @override
  String get metersNoPhoto => 'Brak zdjęcia';

  @override
  String get metersNumberLabel => 'Numer licznika';

  @override
  String metersNumberSuffix(String number) {
    return 'Nr $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Stary: $old · Nowy: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Zdjęcie';

  @override
  String get metersPhotoPresent => 'Zdjęcie dostępne';

  @override
  String get metersPreviousLabel => 'Stary stan (opcjonalnie)';

  @override
  String get metersTitle => 'Stany liczników';

  @override
  String get metersTypeElectricity => 'Prąd';

  @override
  String get metersTypeGas => 'Gaz';

  @override
  String get metersTypeHeating => 'Ogrzewanie';

  @override
  String get metersTypeLabel => 'Rodzaj licznika';

  @override
  String get metersTypeOther => 'Inny';

  @override
  String get metersTypeWaterCold => 'Woda zimna';

  @override
  String get metersTypeWaterWarm => 'Woda ciepła';

  @override
  String get metersUnitLabel => 'Jednostka';

  @override
  String get metersWarningLine => '⚠ Ostrzeżenie zostało potwierdzone';

  @override
  String get moneyEnterAmount => 'Wprowadź kwotę';

  @override
  String get moneyInvalidAmount => 'Nieprawidłowa kwota (np. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Kwota nie może być ujemna';

  @override
  String get moreAboutText =>
      'Offline-first · bez konta · bez reklam · bez śledzenia. Wszystkie dane pozostają na tym urządzeniu; aplikacja używa internetu tylko do sprawdzania aktualizacji.';

  @override
  String get moreBackupSubtitle =>
      'Utwórz zaszyfrowaną kopię .utvault lub ją wczytaj';

  @override
  String get moreLegalSubtitle =>
      'Zastrzeżenia odpowiedzialności, terminy, prywatność';

  @override
  String get moreSearchSubtitle =>
      'Przeszukaj wszystkie moduły (lokalnie, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Wygląd, przypomnienia, import zdjęć';

  @override
  String get moreStorageSubtitle => 'Zobacz zużycie miejsca i kontrolę plików';

  @override
  String get moreTemplatesSubtitle =>
      'CV, wypowiedzenia, faktura i więcej — wybierz wygląd, wypełnij, zapisz jako PDF';

  @override
  String get moreTemplatesTitle => 'Szablony i CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nKwota: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Zmień';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Sprawa „$title“ zostanie trwale usunięta wraz ze swoimi zdjęciami.';
  }

  @override
  String get moveCaseDeleteTitle => 'Usunąć sprawę?';

  @override
  String get moveCaseDeleteTooltip => 'Usuń sprawę';

  @override
  String get moveCaseFallbackTitle => 'Sprawa';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opcjonalnie: powiąż fakturę/dowód zakupu';

  @override
  String get moveCaseNoLink => 'Brak powiązania';

  @override
  String get moveCaseNoReceiptLinked => 'Nie powiązano dowodu';

  @override
  String get moveCaseNotFound => 'Nie znaleziono sprawy.';

  @override
  String get moveCasePhotoImportFailed => 'Nie udało się zaimportować zdjęcia';

  @override
  String get moveCasePhotoRemoveTooltip => 'Usuń zdjęcie';

  @override
  String get moveCasePhotosLoadFailed => 'Nie udało się wczytać zdjęć';

  @override
  String get moveCasePickReceiptTitle => 'Wybierz dowód';

  @override
  String get moveCaseSectionPhotos => 'Zdjęcia';

  @override
  String get moveCaseSectionReceipt => 'Dowód zakupu z sejfu';

  @override
  String get moveCaseStatusClosed => 'zamknięta';

  @override
  String get moveCaseStatusInProgress => 'w opracowaniu';

  @override
  String get moveCaseStatusOpen => 'otwarta';

  @override
  String get moveCaseStatusResolved => 'załatwiona';

  @override
  String get moveCaseTypeDamage => 'Uszkodzenie';

  @override
  String get moveCaseTypeReturn => 'Zwrot';

  @override
  String get moveCaseVaultError => 'Nie udało się wczytać sejfu.';

  @override
  String get moveCaseVaultLoading => 'Wczytywanie sejfu …';

  @override
  String get moveCasesAddLabel => 'Sprawa';

  @override
  String get moveCasesCreate => 'Utwórz';

  @override
  String get moveCasesCreateTitle => 'Utwórz sprawę';

  @override
  String get moveCasesEmpty =>
      'Brak spraw. Rejestruj tu zwroty i uszkodzenia — ze zdjęciami i dowodem zakupu z sejfu.';

  @override
  String get moveCasesFieldAmount => 'Kwota (opcjonalnie)';

  @override
  String get moveCasesFieldDescription => 'Opis';

  @override
  String get moveCasesFieldTitle => 'Tytuł *';

  @override
  String get moveCasesTitle => 'Zwroty i uszkodzenia';

  @override
  String get moveDetailBoxesSubtitle =>
      'Twórz kartony, rejestruj przedmioty, utrzymuj status';

  @override
  String get moveDetailBoxesTitle => 'Kartony';

  @override
  String get moveDetailCasesSubtitle =>
      'Sprawy ze zdjęciami, statusem i dowodem zakupu z sejfu';

  @override
  String get moveDetailChecklistSubtitle =>
      'Niemiecka lista kontrolna przeprowadzki z terminami względem dnia przeprowadzki';

  @override
  String get moveDetailCostsSubtitle =>
      'Koszty przeprowadzki z paskiem postępu budżetu i dowodami';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Przeprowadzka „$title“ zostanie trwale usunięta wraz ze wszystkimi kartonami, przedmiotami, punktami listy kontrolnej i kosztami.';
  }

  @override
  String get moveDetailDeleteTitle => 'Usunąć przeprowadzkę?';

  @override
  String get moveDetailFindSubtitle =>
      'Szukaj przedmiotu — lokalizacja, pomieszczenie docelowe i status na pierwszy rzut oka';

  @override
  String get moveDetailFindTitle => 'Gdzie jest …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Z: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Eksportuj inwentarz z wartościami szacunkowymi jako PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Arkusz A4 ze znakami cięcia jako PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dzień przeprowadzki otwarty';

  @override
  String get moveDetailScanSubtitle =>
      'Zeskanuj etykietę — karton otworzy się bezpośrednio (offline)';

  @override
  String get moveDetailTitle => 'Przeprowadzka';

  @override
  String moveFindBoxStatus(String status) {
    return ' · karton $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDemontaż: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · szerokość drzwi $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Wpisz hasło — przeszukiwane są kartony, przedmioty i ich notatki (także szerokość drzwi, klatka schodowa i demontaż). Wszystko offline.';

  @override
  String get moveFindFieldLabel =>
      'Szukaj przedmiotu, pomieszczenia lub notatki';

  @override
  String get moveFindHintExample => 'np. wiertarka, kuchnia, klatka schodowa';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Lokalizacja: ';

  @override
  String get moveFindNoRoom => 'brak pomieszczenia docelowego';

  @override
  String moveFindNotFound(String query) {
    return 'Nic nie znaleziono dla „$query“.';
  }

  @override
  String moveFindRoom(String room) {
    return 'Pomieszczenie docelowe $room';
  }

  @override
  String get moveFindSearchFailed => 'Nie udało się wykonać wyszukiwania.';

  @override
  String moveFindStairs(String note) {
    return '\nKlatka schodowa/dostęp: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String get moveFindTitle => 'Gdzie jest …?';

  @override
  String get moveFormBudgetLabel => 'Budżet (opcjonalnie)';

  @override
  String get moveFormChecklistNote =>
      'Przy tworzeniu niemiecka lista kontrolna przeprowadzki z terminami względnymi do dnia przeprowadzki zostanie utworzona automatycznie.';

  @override
  String get moveFormEditTitle => 'Edytuj przeprowadzkę';

  @override
  String get moveFormInvalidAmount => 'Nieprawidłowa kwota';

  @override
  String get moveFormMovingDayLabel => 'Dzień przeprowadzki';

  @override
  String get moveFormMovingDayUnset =>
      'Jeszcze nie ustalono (terminy listy kontrolnej go potrzebują)';

  @override
  String get moveFormNewAddress => 'Nowy adres';

  @override
  String get moveFormNewTitle => 'Nowa przeprowadzka';

  @override
  String get moveFormOldAddress => 'Stary adres';

  @override
  String get moveFormSaving => 'Zapisywanie …';

  @override
  String get moveFormTitleLabel => 'Tytuł *';

  @override
  String get moveFormTitleRequired => 'Wprowadź tytuł';

  @override
  String get moveListAddLabel => 'Przeprowadzka';

  @override
  String get moveListEmpty =>
      'Brak przeprowadzki.\nUtwórz przeprowadzkę — niemiecka lista kontrolna przeprowadzki zostanie utworzona automatycznie z terminami.';

  @override
  String get moveListTitle => 'Przeprowadzki';

  @override
  String moveListToAddress(String address) {
    return 'Do: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Dzień przeprowadzki: $date';
  }

  @override
  String get moveMovingDayOpen => 'Dzień przeprowadzki jeszcze otwarty';

  @override
  String get moveNotFound => 'Nie znaleziono przeprowadzki.';

  @override
  String get moveSectionStatus => 'Status';

  @override
  String get moveStatusActive => 'Aktywna';

  @override
  String get moveStatusArchived => 'Zarchiwizowana';

  @override
  String get moveStatusDone => 'Zakończona';

  @override
  String get moveStatusPlanning => 'W planowaniu';

  @override
  String get navHandover => 'Przekazanie';

  @override
  String get navMore => 'Więcej';

  @override
  String get navMove => 'Przeprowadzka';

  @override
  String get navStart => 'Start';

  @override
  String get navVault => 'Sejf';

  @override
  String get notifyChannelDescription =>
      'Przypomnienia o terminach wypowiedzenia i wygaśnięcia (lokalnie, bez serwera).';

  @override
  String get notifyChannelName => 'Przypomnienia o terminach';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Termin: $title';
  }

  @override
  String get notifyDepositBody =>
      'Nadszedł samodzielnie ustawiony termin zwrotu kaucji — sprawdź stan.';

  @override
  String get notifyDepositTitle => 'Kaucja: czas na zwrot';

  @override
  String get notifyExpiryBody =>
      'Umowa/dokument wkrótce wygaśnie — sprawdź teraz.';

  @override
  String get notifyGuaranteeBody =>
      'Zbliża się wpisany przez Ciebie koniec rękojmi — własna informacja, nie porada prawna.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Rękojmia (własna informacja) się kończy: $title';
  }

  @override
  String get notifyNoticeBody =>
      'Zbliża się ostatni dzień wypowiedzenia — sprawdź teraz.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Wypowiedzenie najpóźniej: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Nadszedł samodzielnie ustawiony termin rozliczenia kosztów dodatkowych — sprawdź stan.';

  @override
  String get notifyUtilitiesTitle => 'Rozliczenie kosztów dodatkowych: termin';

  @override
  String get notifyWarrantyBody =>
      'Wpisana gwarancja wkrótce się kończy — sprawdź teraz.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Gwarancja wygasa: $title';
  }

  @override
  String get offlineNote =>
      'Wszystko zostaje na Twoim urządzeniu — internet tylko do sprawdzania aktualizacji, bez konta i reklam.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dnia',
      many: '$valueString dni',
      few: '$valueString dni',
      one: '1 dzień',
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
      other: '$valueString miesiąca',
      many: '$valueString miesięcy',
      few: '$valueString miesiące',
      one: '1 miesiąc',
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
      other: '$valueString tygodnia',
      many: '$valueString tygodni',
      few: '$valueString tygodnie',
      one: '1 tydzień',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor nie potrzebuje konta ani chmury. Wszystkie funkcje działają na tym urządzeniu i wszystkie dane tu pozostają. Aplikacja używa internetu tylko do sprawdzania aktualizacji — małego pliku wersji, bez wysyłania danych z urządzenia.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Protokoły zdawczo-odbiorcze z łańcuchem hashy i podpisami, kartony z etykietami QR i skanerem, lista kontrolna z terminami — plus sejf na dokumenty, subskrypcje i kartę awaryjną.';

  @override
  String get onboardingPage2Title => 'Przekazanie, przeprowadzka, sejf';

  @override
  String get onboardingPage3Text =>
      'Ponieważ nic nie znajduje się w chmurze, dane zabezpieczasz samodzielnie: jako zaszyfrowany plik .utvault z własnym hasłem. Utrata hasła = utrata kopii zapasowej. Regularnie twórz kopię w „Więcej → Kopia zapasowa“.';

  @override
  String get onboardingPage3Title => 'Kopia zapasowa to Twoje zadanie';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingStart => 'Zacznij';

  @override
  String get onboardingWelcome => 'Witaj';

  @override
  String get pdfApply => 'Zastosuj';

  @override
  String get pdfBackgroundLabel => 'Tło:';

  @override
  String get pdfBold => 'Pogrubienie';

  @override
  String get pdfColorBlack => 'Czarny';

  @override
  String get pdfColorBlue => 'Niebieski';

  @override
  String get pdfColorChoose => 'Wybierz kolor';

  @override
  String get pdfColorFieldLabel => 'Kolor';

  @override
  String get pdfColorGreen => 'Zielony';

  @override
  String get pdfColorGrey => 'Szary';

  @override
  String get pdfColorLabel => 'Kolor:';

  @override
  String get pdfColorPicker => 'Wybór koloru';

  @override
  String get pdfColorRed => 'Czerwony';

  @override
  String get pdfColorSampled => 'Przejęto kolor ze strony.';

  @override
  String get pdfColorWhite => 'Biały';

  @override
  String get pdfColorYellow => 'Żółty';

  @override
  String get pdfContinueToPlacement => 'Dalej do umieszczania';

  @override
  String get pdfCoverApplied =>
      'Zakryto obszar (nowy plik roboczy). Teraz można umieścić tekst lub obraz w tym miejscu albo wyeksportować wynik.';

  @override
  String get pdfCoverArea => 'Zakryj obszar';

  @override
  String get pdfCoverFailed => 'Zakrywanie nie powiodło się';

  @override
  String get pdfCoverImageHere => 'Umieść tu obraz';

  @override
  String get pdfCoverInfoBody =>
      'Prostokąt zostanie zamalowany kolorem. Zawartość pod nim pozostanie w pliku i będzie kopiowalna — do trwałego usunięcia użyj „Prawdziwe zaczernianie“.';

  @override
  String get pdfCoverInfoTitle => 'Zakryj tylko wizualnie';

  @override
  String get pdfCoverPhotoHint =>
      'Uwaga: na zdjęciach lub wzorach zakrycie może być widoczne. Dla takich miejsc „Zaczernianie“ jest czystszym wyborem.';

  @override
  String get pdfCoverPlaceTextTitle => 'Umieść tekst w tym miejscu';

  @override
  String get pdfCoverTextHere => 'Umieść tu tekst';

  @override
  String get pdfDragAreaHint => 'Rozciągnij obszar palcem lub myszą:';

  @override
  String get pdfDuplicate => 'Duplikuj';

  @override
  String get pdfEditAddTextBlock => 'Dodaj blok tekstowy';

  @override
  String get pdfEditAllHidden => 'Wszystkie elementy są ukryte.';

  @override
  String get pdfEditApplyElements => 'Zapisz elementy na stronie';

  @override
  String get pdfEditApplyFailed => 'Zastosowanie nie powiodło się';

  @override
  String get pdfEditElementsHeading => 'Elementy (kolejność rysowania):';

  @override
  String get pdfEditElementsMode => 'Elementy';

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
      other: '$countString elementu',
      many: '$countString elementów',
      few: '$countString elementy',
      one: '1 element',
    );
    return 'Zapisano $_temp0 na stronie $pageString (nowy plik).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Czcionka jest odwzorowywana możliwie podobnie. Oryginalna czcionka jest zawarta w pliku tylko częściowo i nie może zostać dokładnie ponownie użyta.';

  @override
  String get pdfEditInfoBody =>
      '„Edytuj wiersz“: dotknij wiersza tekstu i zastąp go wizualnie — oryginalny tekst pozostanie w pliku i nadal będzie można go znaleźć i skopiować; trwałe usunięcie jest możliwe tylko przez „Zaczernianie“. „Elementy“: umieść nowy tekst, obrazy i podpisy na stronie. Podpis jest wstawiany jako obraz — nie jest podpisem cyfrowym (kryptograficznym).';

  @override
  String get pdfEditInfoTitle => 'Dwie drogi na jednej stronie';

  @override
  String get pdfEditLineMode => 'Edytuj wiersz';

  @override
  String get pdfEditLineReplaced =>
      'Zastąpiono wiersz (nowy plik). Oryginalny tekst pozostanie w pliku i będzie kopiowalny.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wykryto $countString wiersza tekstu — dotknij wiersza.',
      many: 'Wykryto $countString wierszy tekstu — dotknij wiersza.',
      few: 'Wykryto $countString wiersze tekstu — dotknij wiersza.',
      one: 'Wykryto 1 wiersz tekstu — dotknij wiersza.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Dłuższy tekst zastępczy nie jest automatycznie zawijany jak w Wordzie. Po zastąpieniu sprawdź, czy wszystko mieści się na stronie.';

  @override
  String get pdfEditNewLineText => 'Nowy tekst wiersza';

  @override
  String get pdfEditNoLineHere => 'Brak wiersza tekstu w tym miejscu.';

  @override
  String get pdfEditNoTextLayer =>
      'Ta strona nie ma warstwy tekstowej (skan) — edycja wierszy nie jest możliwa, elementy już tak.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Oryginał: $fontName → narysowano na nowo jako $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Nie udało się wczytać strony';

  @override
  String get pdfEditReplaceAction => 'Zastąp';

  @override
  String get pdfEditReplaceLineTitle => 'Zastąp wiersz (wizualnie)';

  @override
  String get pdfEditShowLines => 'Pokaż wykryte wiersze';

  @override
  String get pdfEditTitle => 'Edytuj stronę';

  @override
  String get pdfEditToggleVisibility => 'Pokaż/ukryj';

  @override
  String get pdfEditUnknownFont => 'nieznana czcionka';

  @override
  String get pdfEnterText => 'Wprowadź tekst.';

  @override
  String get pdfExportCancelled => 'Eksport anulowany.';

  @override
  String get pdfExportCancelledShort => 'Anulowano.';

  @override
  String get pdfExportCurrent => 'Eksportuj aktualny stan';

  @override
  String get pdfExportCurrentSaved => 'Zapisano aktualny stan.';

  @override
  String get pdfExportCurrentShared => 'Aktualny stan został udostępniony.';

  @override
  String get pdfExportFileSaved => 'Zapisano plik.';

  @override
  String get pdfExportFileShared => 'Plik został udostępniony.';

  @override
  String get pdfExportNewPdfSaved => 'Zapisano nowy PDF.';

  @override
  String get pdfExportNewPdfShared => 'Nowy PDF został udostępniony.';

  @override
  String get pdfExportPdfSaved => 'Zapisano PDF.';

  @override
  String get pdfExportPdfShared => 'PDF został udostępniony.';

  @override
  String get pdfExportRedactedSaved => 'Zapisano zaczerniony PDF.';

  @override
  String get pdfExportRedactedShared => 'Zaczerniony PDF został udostępniony.';

  @override
  String get pdfExportResult => 'Eksportuj wynik';

  @override
  String get pdfExportResultInAppFolder =>
      'Wynik znajduje się w folderze aplikacji (eksport anulowany).';

  @override
  String get pdfExportStampedSaved => 'Zapisano ostemplowany PDF.';

  @override
  String get pdfExportStampedShared => 'Ostemplowany PDF został udostępniony.';

  @override
  String get pdfEyedropper => 'Pipeta';

  @override
  String get pdfImage => 'Obraz';

  @override
  String get pdfItalic => 'Kursywa';

  @override
  String get pdfLine => 'Linia';

  @override
  String get pdfLoadFailed => 'Nie udało się odczytać PDF';

  @override
  String get pdfLock => 'Zablokuj';

  @override
  String get pdfMoveDown => 'W dół';

  @override
  String get pdfMoveUp => 'W górę';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · strona $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Adnotacje';

  @override
  String get pdfObjectsEmptyBody =>
      'Ten PDF nie zawiera adnotacji ani pól formularza.';

  @override
  String get pdfObjectsEmptyTitle => 'Brak obiektów';

  @override
  String get pdfObjectsFormFields => 'Pola formularza';

  @override
  String get pdfObjectsInfoBody =>
      'Usunięte obiekty naprawdę znikają z wyniku (bez zamalowywania). Pola formularza nie pojawiają się dodatkowo jako adnotacje — ich adnotacja widżetu jest usuwana wraz z polem.';

  @override
  String get pdfObjectsInfoTitle => 'Adnotacje i pola formularza';

  @override
  String get pdfObjectsLoadFailed => 'Nie udało się odczytać obiektów';

  @override
  String get pdfObjectsRemoveConfirm => 'Usuń';

  @override
  String get pdfObjectsRemoveFailed => 'Usuwanie nie powiodło się';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString obiektu zostanie usunięte z nowej kopii roboczej. Oryginał pozostanie bez zmian.',
      many:
          '$countString obiektów zostanie usuniętych z nowej kopii roboczej. Oryginał pozostanie bez zmian.',
      few:
          '$countString obiekty zostaną usunięte z nowej kopii roboczej. Oryginał pozostanie bez zmian.',
      one:
          '1 obiekt zostanie usunięty z nowej kopii roboczej. Oryginał pozostanie bez zmian.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Usuń wybór ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Usunąć obiekty?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Usunięto $countString obiektu (nowy plik roboczy). Wyeksportuj wynik, gdy wszystko się zgadza.',
      many:
          'Usunięto $countString obiektów (nowy plik roboczy). Wyeksportuj wynik, gdy wszystko się zgadza.',
      few:
          'Usunięto $countString obiekty (nowy plik roboczy). Wyeksportuj wynik, gdy wszystko się zgadza.',
      one:
          'Usunięto 1 obiekt (nowy plik roboczy). Wyeksportuj wynik, gdy wszystko się zgadza.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Usuń obiekty';

  @override
  String get pdfObjectsUnnamed => '(bez nazwy)';

  @override
  String get pdfPageColon => 'Strona:';

  @override
  String get pdfPageLoadFailed => 'Nie udało się wyrenderować strony';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Strona $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Zastosuj kolejność';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString strony zostanie usunięta z kopii roboczej (oryginał pozostanie bez zmian).',
      many:
          '$countString stron zostanie usuniętych z kopii roboczej (oryginał pozostanie bez zmian).',
      few:
          '$countString strony zostaną usunięte z kopii roboczej (oryginał pozostanie bez zmian).',
      one:
          '1 strona zostanie usunięta z kopii roboczej (oryginał pozostanie bez zmian).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Usuń wybór';

  @override
  String get pdfPagesDeleteTitle => 'Usunąć strony?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $countString strony.',
      many: 'Usunięto $countString stron.',
      few: 'Usunięto $countString strony.',
      one: 'Usunięto 1 stronę.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Usuwanie, sortowanie, obracanie i dzielenie stron działa strukturalnie — tekst stron pozostaje tekstem. Zmiana istniejącego tekstu nie jest możliwa. Oryginał pozostaje bez zmian; na końcu wyeksportuj wynik.';

  @override
  String get pdfPagesInfoTitle => 'Tekst zostaje zachowany';

  @override
  String get pdfPagesOrderApplied => 'Przejęto nową kolejność.';

  @override
  String get pdfPagesRotateFirst => 'Obróć (pierwszy wybór)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Obrócono stronę $pageString o 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $countString strony.',
      many: 'Wybrano $countString stron.',
      few: 'Wybrano $countString strony.',
      one: 'Wybrano 1 stronę.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Podziel przy wyborze';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Zapisano zakres stron $startString–$endString jako osobny plik.';
  }

  @override
  String get pdfPagesSplitShared => 'Zakres został udostępniony.';

  @override
  String get pdfPagesTapToSelect => 'Dotknij stron, aby wybrać.';

  @override
  String get pdfPagesTitle => 'Zarządzaj stronami';

  @override
  String get pdfPick => 'Wybierz PDF';

  @override
  String pdfPickOther(String name) {
    return 'Wybierz inny PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Umieść obraz';

  @override
  String get pdfPlaceTextTitle => 'Umieść tekst';

  @override
  String get pdfPlacementApply => 'Umieść i eksportuj jako nowy PDF';

  @override
  String get pdfPlacementFailed => 'Umieszczanie nie powiodło się';

  @override
  String get pdfPlacementHint =>
      'Przeciągnij element palcem, skaluj uchwytem w prawym dolnym rogu. Oryginał pozostaje bez zmian — wynik jest nowym plikiem.';

  @override
  String get pdfPlacementUnknownElement => 'Nieznany element.';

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

    return 'Pozycja: $xString × $yString pt · Szerokość: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Zakryj prostokąt kolorem, potem umieść tekst/obraz';

  @override
  String get pdfProCreatePdf => 'Utwórz PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Komponuj puste strony (tekst, obraz, kształty) i zapisuj w sejfie';

  @override
  String get pdfProCurrentDate => 'Aktualna data';

  @override
  String get pdfProEnterStampText => 'Najpierw wprowadź tekst stempla.';

  @override
  String get pdfProFavorites => 'Ulubione';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Nie udało się wczytać ulubionych stempli';

  @override
  String get pdfProInfoBody =>
      'PDF Pro działa strukturalnie: istniejący tekst zostaje zachowany i kopiowalny. Uczciwa granica: istniejący tekst można tylko zastąpić wizualnie (zakryć i napisać na nowo) — oryginalny tekst pozostanie przy tym w pliku; trwałe usunięcie jest możliwe tylko przez zaczernianie rastrowe. Oryginał zawsze pozostaje bez zmian.';

  @override
  String get pdfProInfoTitle => 'Prawdziwa edycja z warstwą tekstową';

  @override
  String get pdfProManagePagesSubtitle =>
      'Usuwaj, sortuj, obracaj, dziel — z podglądem';

  @override
  String get pdfProManageSignatures => 'Zarządzaj zapisanymi podpisami';

  @override
  String get pdfProManageSignaturesSubtitle => 'Twórz, przeglądaj, usuwaj';

  @override
  String get pdfProObjectsSubtitle =>
      'Wymieniaj i usuwaj adnotacje oraz pola formularza';

  @override
  String get pdfProPageEditor => 'Edytuj stronę (edytor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Dotknij wiersza i zastąp go — lub umieść tekst, obrazy i podpisy na stronie';

  @override
  String get pdfProPageNumbers => 'Numery stron („Strona X z Y“)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString strony',
      many: '$countString stron',
      few: '$countString strony',
      one: '1 strona',
    );
    return 'Wybierz inny PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Zdjęcie lub obraz z pliku';

  @override
  String get pdfProPlaceSignature => 'Umieść zapisany podpis';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Wstaw podpis wielokrotnego użytku';

  @override
  String get pdfProPlaceStamp => 'Umieść stempel';

  @override
  String get pdfProPlaceStampSubtitle => 'Tekst w ramce, czerwony lub szary';

  @override
  String get pdfProPlaceTextSubtitle => 'Dowolny tekst z rozmiarem i kolorem';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Szukaj tekstu, zakryj i napisz na nowo — oryginalny tekst pozostanie w pliku';

  @override
  String get pdfProSaveFavorite => 'Zapisz jako ulubiony';

  @override
  String get pdfProStampAction => 'Stempluj';

  @override
  String get pdfProStampAllTitle => 'Stempluj na wszystkich stronach';

  @override
  String get pdfProStampPages => 'Stempluj numery stron / datę';

  @override
  String get pdfProStampPagesSubtitle =>
      'Na wszystkich stronach, na dole na środku';

  @override
  String get pdfRectangle => 'Prostokąt';

  @override
  String get pdfReplaceAnyway => 'Zastąp mimo to';

  @override
  String get pdfReplaceApplyExport => 'Zastąp i eksportuj jako nowy PDF';

  @override
  String get pdfReplaceBgSampled => 'Przejęto kolor tła ze strony.';

  @override
  String get pdfReplaceCaseSensitive => 'Uwzględnij wielkość liter';

  @override
  String get pdfReplaceEnterQuery => 'Wprowadź tekst do wyszukania.';

  @override
  String get pdfReplaceEnterReplacement => 'Wprowadź tekst zastępczy.';

  @override
  String get pdfReplaceFailed => 'Zastępowanie nie powiodło się';

  @override
  String get pdfReplaceFontNote =>
      'Czcionka jest odwzorowywana możliwie podobnie. Oryginalna czcionka jest zawarta w pliku tylko częściowo i nie może zostać dokładnie ponownie użyta. Dłuższy tekst zastępczy nie jest automatycznie zawijany jak w Wordzie — po zastąpieniu sprawdź, czy wszystko mieści się na stronie.';

  @override
  String get pdfReplaceFontSizePositive =>
      'Rozmiar czcionki musi być większy niż 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Znaleziono $countString trafienia. Dotknij oznaczonego trafienia, aby je zastąpić.',
      many:
          'Znaleziono $countString trafień. Dotknij oznaczonego trafienia, aby je zastąpić.',
      few:
          'Znaleziono $countString trafienia. Dotknij oznaczonego trafienia, aby je zastąpić.',
      one:
          'Znaleziono 1 trafienie. Dotknij oznaczonego trafienia, aby je zastąpić.',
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
      other: '$countString trafienia na tej stronie',
      many: '$countString trafień na tej stronie',
      few: '$countString trafienia na tej stronie',
      one: '1 trafienie na tej stronie',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Nowy tekst zostanie napisany na zakrytym miejscu. Oryginalny tekst pozostanie w pliku i nadal będzie można go znaleźć i skopiować. Aby trwale usunąć tekst, użyj „Zaczernianie“.';

  @override
  String get pdfReplaceInfoTitle => 'Zastępowanie wizualne';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Brak trafienia dla „$query“.';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Brak trafienia dla „$query“. Uwaga: strony $pages nie mają warstwy tekstowej (skan) — tam nie można szukać.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' Strony $pages nie mają warstwy tekstowej (skan) i nie zostały przeszukane.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nZastąpienie pozostanie przez to rozpoznawalne w dokumencie. Zastąpić mimo to?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Zastąpienie może być zauważalne';

  @override
  String get pdfReplaceReplacementLabel => 'Tekst zastępczy';

  @override
  String get pdfReplaceSearchLabel => 'Tekst do wyszukania';

  @override
  String get pdfReplaceSelectHitFirst => 'Najpierw wybierz trafienie.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Wybrano: „$text“ (strona $pageString';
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
  String get pdfReplaceTitle => 'Zastąp tekst (wizualnie)';

  @override
  String get pdfSaveSafTooltip => 'Zapisz PDF (SAF)';

  @override
  String get pdfSaved => 'Zapisano PDF.';

  @override
  String get pdfSearchButton => 'Szukaj';

  @override
  String get pdfSearchFailed => 'Wyszukiwanie nie powiodło się';

  @override
  String pdfSelectedElement(String label) {
    return 'Wybrano: $label';
  }

  @override
  String get pdfShareTooltip => 'Udostępnij PDF';

  @override
  String get pdfShared => 'PDF został udostępniony.';

  @override
  String get pdfSignature => 'Podpis';

  @override
  String get pdfSizePtLabel => 'Rozmiar (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Rozmiar: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Dotknij strony …';

  @override
  String get pdfText => 'Tekst';

  @override
  String get pdfTextColorLabel => 'Kolor tekstu:';

  @override
  String get pdfToolsCompress => 'Kompresuj PDF';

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

    return 'Wynik ($resultBytesString bajtów) nie jest mniejszy niż oryginał ($originalBytesString bajtów). Nic nie wyeksportowano — oryginał pozostaje lepszym plikiem.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Koduj strony na nowo jako obrazy — uczciwie z porównaniem rozmiarów';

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

    return 'Skompresowano: $originalBytesString → $resultBytesString bajtów.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Osadź podpis';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Umieść zapisany lub nowy podpis dowolnie na stronie (nie jest to podpis kwalifikowany)';

  @override
  String get pdfToolsHowBody =>
      'Strony są przetwarzane na urządzeniu jako obrazy. Wynikiem jest nowy PDF bez warstwy tekstowej (stron nie można przeszukiwać) i bez metadanych oryginału. Oryginał zawsze pozostaje bez zmian.';

  @override
  String get pdfToolsHowTitle => 'Tak działają narzędzia';

  @override
  String get pdfToolsMerge => 'Scal pliki PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Wiele plików PDF w wybranej kolejności w jeden PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Scalono: $countString plików PDF → utworzono nowy plik.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Umieszczaj tekst, stemple i obrazy, zarządzaj stronami — warstwa tekstowa zostaje zachowana';

  @override
  String get pdfToolsProcessing =>
      'Przetwarzanie — duże pliki PDF potrzebują chwili.';

  @override
  String get pdfToolsRedact => 'Prawdziwe zaczernianie (redakcja)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Obszary są usuwane jako piksele — nie tylko zamalowywane';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Narysuj podpisy raz i używaj dowolnie często';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Wybierz co najmniej 2 pliki PDF.';

  @override
  String get pdfToolsTitle => 'Narzędzia PDF';

  @override
  String get pdfUnlock => 'Odblokuj';

  @override
  String get redactApply => 'Zastosuj';

  @override
  String get redactApplyExport => 'Zaczernij i eksportuj jako nowy PDF';

  @override
  String get redactConfirmLabel => 'Zaczernij';

  @override
  String get redactConfirmMessage =>
      'Oznaczone obszary zostaną na rastrowej kopii strony trwale zaczernione jako piksele. Wynikiem jest nowy PDF bez warstwy tekstowej; oryginał pozostaje bez zmian. Sprawdź wynik przed przekazaniem.';

  @override
  String get redactConfirmTitle => 'Naprawdę zaczernnić?';

  @override
  String get redactDeleteProfileTooltip => 'Usuń profil';

  @override
  String get redactDragHint => 'Rozciągnij obszary palcem lub myszą:';

  @override
  String get redactFailed => 'Zaczernianie nie powiodło się';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString obszaru',
      many: '$countString obszarów',
      few: '$countString obszary',
      one: '1 obszar',
    );
    return 'Aktualne obszary na tej stronie zostaną zastąpione przez $_temp0 profilu. Profile są niezależne od strony (współrzędne względne): na stronach o innym formacie obszary leżą relatywnie tak samo, ale mogą zakrywać inne treści — sprawdź oznaczenia przed zaczernieniem.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Zastosować profil „$name“?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Profil „$name“ jest uszkodzony';
  }

  @override
  String get redactProfileDeleteFailed => 'Nie udało się usunąć profilu';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Naprawdę usunąć profil „$name“?';
  }

  @override
  String get redactProfileDeleteTitle => 'Usunąć profil?';

  @override
  String redactProfileEmpty(String name) {
    return 'Profil „$name“ nie ma obszarów.';
  }

  @override
  String get redactProfileNameLabel => 'Nazwa profilu (np. kopia dowodu)';

  @override
  String get redactProfileSaveFailed => 'Nie udało się zapisać profilu';

  @override
  String get redactProfileSaveTitle => 'Zapisz profil';

  @override
  String redactProfileSaved(String name) {
    return 'Zapisano profil „$name“.';
  }

  @override
  String get redactProfilesLoadFailed => 'Nie udało się wczytać profili';

  @override
  String get redactProfilesNote =>
      'Profile są niezależne od strony (współrzędne względne). Zastosowanie zastępuje obszary aktualnie wybranej strony — zawsze dopiero po potwierdzeniu.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString obszaru',
      many: '$countString obszarów',
      few: '$countString obszary',
      one: '1 obszar',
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

    return 'Obszar $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Oznaczenie obszaru $indexString';
  }

  @override
  String get redactRemoveRegion => 'Usuń obszar';

  @override
  String get redactSaveRegionsAsProfile => 'Zapisz obszary jako profil';

  @override
  String get redactSavedProfiles => 'Zapisane profile';

  @override
  String get redactTitle => 'Prawdziwe zaczernianie';

  @override
  String get redactVerifyButton => 'Sprawdź zaczernienie (kontrola)';

  @override
  String get redactVerifyCoveredTitle => 'Pojęcia zakryte w oryginale:';

  @override
  String get redactVerifyFailed => 'Kontrola nie powiodła się';

  @override
  String get redactVerifyImportant =>
      'Ważne: kontrola sprawdza warstwę tekstową. Tego, co pozostałoby czytelne na samym obrazie, nie widzi — porównaj listę pojęć powyżej z obrazem wyniku, zanim go przekażesz.';

  @override
  String get redactVerifyNoText =>
      'Pod zaczernionymi obszarami nie było czytelnego tekstu (np. skan bez warstwy tekstowej) — kontrola tekstu nie mogła sprawdzić żadnych pojęć. Samodzielnie skontroluj obraz wyniku.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Tylko częściowo zakryte — sprawdź w obrazie wyniku: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Wszystkie zakryte pojęcia nie są już odnajdywalne w wyniku.';

  @override
  String get redactVerifyRasterNote =>
      'Wynik jest obrazem rastrowym bez warstwy tekstowej — pojęć nie można tam wyszukiwać ani kopiować.';

  @override
  String get redactVerifyTitle => 'Kontrola zaczernienia';

  @override
  String redactVerifyWarning(String terms) {
    return 'Ostrzeżenie: te pojęcia znaleziono jeszcze w wyniku: $terms';
  }

  @override
  String get redactWhyBody =>
      'Proste zamalowanie pozostawia tekst w PDF — pozostaje kopiowalny. Tutaj strona jest renderowana jako obraz, a obszary są zastępowane jako piksele. Cena: wynik jest PDF-obrazem bez warstwy tekstowej i nie można go przeszukiwać. Oryginał zawsze pozostaje bez zmian.';

  @override
  String get redactWhyTitle => 'Dlaczego zaczernianie rastrowe?';

  @override
  String get reminderAddButton => 'Dodaj przypomnienie';

  @override
  String get reminderAnchorContractEnd => 'Koniec umowy';

  @override
  String get reminderAnchorFieldLabel => 'Punkt odniesienia';

  @override
  String get reminderAnchorNoticeDay => 'Dzień wypowiedzenia';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset przed: $anchor → brak daty odniesienia';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset wcześniej → przypomnienie: $date';
  }

  @override
  String get reminderValueFieldLabel => 'Wartość';

  @override
  String get reminderWholeNumberError => 'Wprowadź liczbę całkowitą od 1.';

  @override
  String get roomsAdd => 'Pomieszczenie';

  @override
  String get roomsAddDefect => 'Dodaj usterkę';

  @override
  String get roomsAddTitle => 'Dodaj pomieszczenie';

  @override
  String get roomsConditionDefect => 'Usterki';

  @override
  String get roomsConditionHeader => 'Stan';

  @override
  String roomsConditionLine(String condition) {
    return 'Stan: $condition';
  }

  @override
  String get roomsConditionOk => 'w porządku';

  @override
  String get roomsConditionOpen => 'otwarty';

  @override
  String get roomsConditionUninspected => 'niesprawdzony';

  @override
  String get roomsDefectCostHelper =>
      'Do rozliczenia kaucji przy wyprowadzeniu; puste = bez wyceny.';

  @override
  String get roomsDefectCostInvalid => 'Nieprawidłowa kwota (np. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Koszty naprawy (opcjonalnie)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Usterka „$title“ zostanie usunięta wraz ze wszystkimi zdjęciami.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Usunąć usterkę?';

  @override
  String get roomsDefectDeleteTooltip => 'Usuń usterkę';

  @override
  String get roomsDefectDescLabel => 'Opis';

  @override
  String get roomsDefectEditTitle => 'Edytuj usterkę';

  @override
  String get roomsDefectTitleLabel => 'Opis *';

  @override
  String get roomsDefectsHeader => 'Usterki';

  @override
  String get roomsDeleteRoom => 'Usuń pomieszczenie';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'Pomieszczenie „$name“ zostanie usunięte wraz ze wszystkimi usterkami i zdjęciami.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Usunąć pomieszczenie?';

  @override
  String get roomsEmpty => 'Brak pomieszczeń.';

  @override
  String get roomsNameLabel => 'Nazwa pomieszczenia';

  @override
  String get roomsNoDefects => 'Brak usterek w tym pomieszczeniu.';

  @override
  String get roomsNotFound => 'Nie znaleziono pomieszczenia.';

  @override
  String get roomsPhotoImportFailed => 'Nie udało się zaimportować zdjęcia';

  @override
  String get roomsPhotosLoadFailed => 'Nie udało się wczytać zdjęć';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Koszty naprawy: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Koszty naprawy: bez wyceny';

  @override
  String get roomsRoom => 'Pomieszczenie';

  @override
  String get roomsTitle => 'Pomieszczenia i usterki';

  @override
  String get save => 'Zapisz';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Nie znaleziono tego kartonu (karton $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Obcy kod QR (nie zostanie wykonany):\n$code';
  }

  @override
  String get scanHint =>
      'Trzymaj etykietę kartonu w ramce — karton otworzy się bezpośrednio. Działa całkowicie offline.';

  @override
  String get scanTitle => 'Skanuj kod QR';

  @override
  String get scanTorchTooltip => 'Latarka';

  @override
  String get search => 'Szukaj';

  @override
  String get searchBoxGone => 'Kartonu już nie ma.';

  @override
  String get searchBoxItems => 'Zawartość kartonów';

  @override
  String get searchBoxes => 'Kartony';

  @override
  String get searchChecklist => 'Lista kontrolna';

  @override
  String get searchDocuments => 'Dokumenty';

  @override
  String get searchEmptyPrompt =>
      'Wpisz hasło, aby przeszukać wszystkie moduły.';

  @override
  String get searchEntryGone => 'Wpisu już nie ma.';

  @override
  String get searchFieldLabel => 'Szukaj';

  @override
  String get searchHandovers => 'Przekazania';

  @override
  String get searchHintExample =>
      'np. robot kuchenny, umowa najmu, zameldowanie …';

  @override
  String get searchLedger => 'Zapisy księgowe';

  @override
  String get searchLocalNote =>
      'Wyszukiwanie odbywa się w całości na tym urządzeniu (indeks FTS5). Żadne dane nie są wysyłane.';

  @override
  String get searchNoDetailPage => 'Ten wynik nie ma strony szczegółów.';

  @override
  String searchNoResults(String query) {
    return 'Brak wyników dla „$query“.';
  }

  @override
  String get searchOther => 'Inne';

  @override
  String get searchSubscriptions => 'Subskrypcje i umowy';

  @override
  String get searchTaskGone => 'Zadania już nie ma.';

  @override
  String get searchTemplateDrafts => 'Szkice szablonów';

  @override
  String get seedItemBroadcastFee =>
      'Przemeldować abonament radiowo-telewizyjny';

  @override
  String get seedItemCarInsurance =>
      'Przemeldować samochód (jeśli jest), zmienić adres w ubezpieczeniach';

  @override
  String get seedItemDefrostFridge => 'Rozmrozić lodówkę, zużyć mrożonki';

  @override
  String get seedItemDepositReturn =>
      'Dopilnować zwrotu kaucji za stare mieszkanie';

  @override
  String get seedItemDepositReturnDesc =>
      'Udokumentować w rejestrze kaucji przekazania.';

  @override
  String get seedItemHandoverProtocol =>
      'Protokół zdawczo-odbiorczy starego i nowego mieszkania ze zdjęciami i podpisem';

  @override
  String get seedItemInternet =>
      'Przemeldować internet/telefon lub zawrzeć nową umowę';

  @override
  String get seedItemKeyHandoverDates =>
      'Umówić terminy przekazania kluczy stare/nowe';

  @override
  String get seedItemLeaseSigned =>
      'Umowa najmu nowego mieszkania podpisana, kaucja wyjaśniona';

  @override
  String get seedItemMailForwarding =>
      'Złożyć wniosek o przekierowanie poczty na poczcie';

  @override
  String get seedItemMeterPhotos =>
      'Sfotografować stany liczników w starym mieszkaniu';

  @override
  String get seedItemMeterPhotosDesc =>
      'Najlepiej zarejestrować bezpośrednio w module Przekazanie.';

  @override
  String get seedItemMovers =>
      'Zarezerwować firmę przeprowadzkową/transport lub zorganizować pomocników';

  @override
  String get seedItemMovingDay =>
      'Dzień przeprowadzki: policzyć kartony, skanować QR przy załadunku/rozładunku';

  @override
  String get seedItemNamePlates =>
      'Tabliczki z nazwiskiem przy dzwonku/skrzynce, sprawdzić mieszkanie pod kątem usterek';

  @override
  String get seedItemNotifyAddress =>
      'Poinformować pracodawcę, kasę chorych i bank o nowym adresie';

  @override
  String get seedItemPackingSupplies =>
      'Zaopatrzyć się w kartony, materiały do pakowania i etykiety; pozbyć się zbędnych rzeczy';

  @override
  String get seedItemRegistration => 'Przemeldowanie w urzędzie meldunkowym';

  @override
  String get seedItemRegistrationDesc =>
      'Zwykły termin: 14 dni po wprowadzeniu się — sprawdź lokalnie.';

  @override
  String get seedItemStandingOrders =>
      'Sprawdzić zlecenia stałe i subskrypcje pod kątem nowego adresu/kosztów';

  @override
  String get seedItemTerminateOld => 'Wypowiedzieć stare mieszkanie w terminie';

  @override
  String get seedItemTerminateOldDesc =>
      'Sprawdź termin we własnej umowie najmu.';

  @override
  String get seedItemUnpackInventory =>
      'Wszystkie kartony rozpakowane? Wyeksportować inwentarz dla ubezpieczenia mienia domowego';

  @override
  String get seedItemUtilities =>
      'Prąd/gaz: wyrejestrować stare, zarejestrować nowe';

  @override
  String get seedItemUtilitiesDesc =>
      'Zapisać stany liczników w dniu przekazania (moduł Przekazanie).';

  @override
  String get seedKeyTypeBasement => 'Piwnica';

  @override
  String get seedKeyTypeFlat => 'Mieszkanie';

  @override
  String get seedKeyTypeFrontDoor => 'Drzwi wejściowe';

  @override
  String get seedKeyTypeGarage => 'Garaż';

  @override
  String get seedKeyTypeMailbox => 'Skrzynka pocztowa';

  @override
  String get seedKeyTypeOther => 'Inne';

  @override
  String get seedRoomBalcony => 'Balkon/taras';

  @override
  String get seedRoomBasement => 'Piwnica';

  @override
  String get seedRoomBathroom => 'Łazienka';

  @override
  String get seedRoomBedroom => 'Sypialnia';

  @override
  String get seedRoomGarage => 'Garaż/miejsce parkingowe';

  @override
  String get seedRoomHallway => 'Przedpokój';

  @override
  String get seedRoomKidsRoom => 'Pokój dziecięcy';

  @override
  String get seedRoomKitchen => 'Kuchnia';

  @override
  String get seedRoomLivingRoom => 'Salon';

  @override
  String get seedRoomOffice => 'Biuro';

  @override
  String get seedRoomStorage => 'Komórka';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Ustawienia';

  @override
  String get settingsBackupReminderSubtitle =>
      'Wskazówka, gdy kopia zapasowa nigdy nie została utworzona lub ma ponad 30 dni.';

  @override
  String get settingsBackupReminderTitle =>
      'Przypomnienie o kopii zapasowej na ekranie startowym';

  @override
  String get settingsBrowserOpenFailed =>
      'Nie udało się otworzyć przeglądarki — otwórz adres powyżej ręcznie.';

  @override
  String get settingsCheckUpdates => 'Szukaj aktualizacji';

  @override
  String get settingsCopyDiagnostics => 'Kopiuj informacje diagnostyczne';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Kopiuje wersję aplikacji i informacje o urządzeniu do schowka. Nic nie jest wysyłane automatycznie.';

  @override
  String get settingsDiagnosticsCopied =>
      'Skopiowano informacje diagnostyczne.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (kompilacja $buildString)\nWersja schematu: $schemaString\nPlatforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Całkowicie blokuje sprawdzanie aktualizacji: nie ma żadnego dostępu do internetu — także przy „Szukaj aktualizacji“.';

  @override
  String get settingsForceOfflineTitle => 'Wymuś tryb offline';

  @override
  String get settingsInstalledVersion => 'Zainstalowana wersja';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageHint =>
      'Język interfejsu aplikacji. „Język systemu“ przejmuje język urządzenia, jeśli jest obsługiwany, w przeciwnym razie angielski.';

  @override
  String get settingsLanguageSystem => 'Język systemu';

  @override
  String get settingsOpenReleasePage => 'Otwórz stronę wydań';

  @override
  String get settingsReminderLeadEmpty =>
      'Podaj co najmniej jedno prawidłowe wyprzedzenie.';

  @override
  String get settingsReminderLeadHelper =>
      'Np. „14,3“ = 14 i 3 dni przed terminem. Stosowane są niedokładne alarmy (nie dokładny budzik), przypomnienia przychodzą około 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Podaj tylko liczby całkowite oddzielone przecinkami — nie zapisano.';

  @override
  String get settingsReminderLeadLabel =>
      'Wyprzedzenie przypomnienia (dni, oddzielone przecinkami)';

  @override
  String get settingsReminderLeadSaved => 'Zapisano wyprzedzenie.';

  @override
  String get settingsSectionAppearance => 'Wygląd';

  @override
  String get settingsSectionDiagnostics => 'Diagnostyka';

  @override
  String get settingsSectionPhotos => 'Zdjęcia';

  @override
  String get settingsSectionReminders => 'Przypomnienia';

  @override
  String get settingsSectionUpdates => 'Aktualizacje';

  @override
  String get settingsStripExifSubtitle =>
      'Usuwa m.in. pozycje GPS z importowanych zdjęć. Można zmienić dla każdego zdjęcia w oknie importu.';

  @override
  String get settingsStripExifTitle =>
      'Usuwaj dane EXIF przy imporcie (domyślnie)';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeSystem => 'Domyślny systemu';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Dostępna jest wersja $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'Dostępna jest wersja $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Sprawdzanie aktualizacji jest zablokowane przez wymuszony tryb offline.';

  @override
  String get settingsUpdateCheckFailed =>
      'Sprawdzenie obecnie niemożliwe (brak sieci lub serwer nieosiągalny) — aplikacja działa dalej normalnie w trybie offline.';

  @override
  String get settingsUpdateInfoText =>
      'Aplikacja działa w pełni offline. Tylko sprawdzanie aktualizacji używa internetu: pobiera mały plik wersji i porównuje wersję — żadne dane z Twojego urządzenia nie są wysyłane. Aktualizacje pobierasz samodzielnie ze strony wydań; aplikacja niczego sama nie instaluje.';

  @override
  String get settingsUpdateUpToDate => 'Masz najnowszą wersję.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (kompilacja $buildString)';
  }

  @override
  String get signAnyway => 'Podpisz mimo to';

  @override
  String get signBackToCheck => 'Wróć do sprawdzenia';

  @override
  String get signBothRequired =>
      'Potrzebne są oba podpisy (podpisz prawidłowo, nie tylko dotknij).';

  @override
  String get signChooseTitle => 'Wybierz podpis';

  @override
  String get signClearSignature => 'Wyczyść podpis';

  @override
  String get signConfirmMessage =>
      'Po podpisaniu protokół zostanie zablokowany i nie będzie go można zmienić. Łańcuch hashy zostanie zamrożony. Poprawki będą potem możliwe tylko jako nowa wersja.';

  @override
  String get signConfirmTitle => 'Podpisać przekazanie?';

  @override
  String signCreatedOn(String date) {
    return 'Utworzono $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'Podpis „$name“ zostanie usunięty wraz ze swoimi plikami. Już utworzone pliki PDF pozostaną bez zmian.';
  }

  @override
  String get signDeleteTitle => 'Usunąć podpis?';

  @override
  String get signDeleteTooltip => 'Usuń podpis';

  @override
  String get signDeleted => 'Usunięto podpis.';

  @override
  String get signDisclaimerShort =>
      'Podpisy są prostymi podpisami elektronicznymi, a nie kwalifikowanym podpisem elektronicznym według eIDAS. Łańcuch hashy uwidacznia późniejsze zmiany.';

  @override
  String get signDisclaimerTime =>
      'Uwaga: informacje o czasie pochodzą z zegara urządzenia i nie są zabezpieczone przed manipulacją. Podpisy nie są kwalifikowanym podpisem elektronicznym według eIDAS.';

  @override
  String get signDrawNew => 'Rysuj na nowo';

  @override
  String get signDrawNewEllipsis => 'Rysuj na nowo …';

  @override
  String get signDrawTitle => 'Rysuj podpis';

  @override
  String get signEmptyOrTooShort => 'Podpis jest pusty lub za krótki.';

  @override
  String get signEmptyText =>
      'Nie zapisano jeszcze podpisu.\nNarysuj podpis i używaj go dowolnie często do osadzania w plikach PDF.';

  @override
  String get signFileMissing => 'Brak pliku!';

  @override
  String get signImageNote =>
      'Podpis jest wstawiany jako obraz. To nie jest podpis cyfrowy (kryptograficzny).';

  @override
  String get signIncompleteText =>
      'Tych punktów jeszcze brakuje. Możesz teraz wrócić do sprawdzenia lub świadomie podpisać mimo to.';

  @override
  String get signIncompleteTitle => 'Protokół jest jeszcze niekompletny';

  @override
  String get signInfoBody =>
      'Narysuj raz, umieszczaj dowolnie często na stronach PDF. Zapisywany jest tylko rysunek pociągnięć (przezroczysty) — to nie jest kwalifikowany podpis elektroniczny według eIDAS.';

  @override
  String get signInfoTitle => 'Do czego służą zapisane podpisy?';

  @override
  String get signIntro =>
      'Obie strony podpisują bezpośrednio na urządzeniu. Następnie zostanie obliczony łańcuch hashy, a przekazanie zostanie zablokowane.';

  @override
  String signLandlordSignature(String name) {
    return 'Podpis wynajmującego ($name)';
  }

  @override
  String get signNameHint => 'np. Moje imię i nazwisko';

  @override
  String get signNameLabel => 'Nazwa podpisu';

  @override
  String get signNameRequired => 'Podaj nazwę dla podpisu.';

  @override
  String get signNavSubtitleSigned => 'Sprawdź podpisy i łańcuch hashy';

  @override
  String get signNavSubtitleUnsigned =>
      'Najemca i wynajmujący podpisują, zamroź łańcuch hashy';

  @override
  String get signNoneYetLong =>
      'Brak zapisanego podpisu — najpierw utwórz go w „Zapisane podpisy“.';

  @override
  String get signNoneYetShort =>
      'Brak zapisanego podpisu — najpierw utwórz go.';

  @override
  String get signNowButton => 'Podpisz teraz i zablokuj';

  @override
  String get signPadLabel => 'Podpis';

  @override
  String get signPlaceTitle => 'Umieść podpis';

  @override
  String get signRenderFailed => 'Nie udało się wyrenderować podpisu.';

  @override
  String get signSaved => 'Zapisano podpis.';

  @override
  String get signSavedFile => 'Podpis zapisany (plik SVG)';

  @override
  String get signSavedTitle => 'Zapisane podpisy';

  @override
  String get signSignedSubtitle => 'To przekazanie jest zablokowane.';

  @override
  String get signSignedTitle => 'Podpisano';

  @override
  String get signSigningButton => 'Podpisywanie …';

  @override
  String get signSuccess => 'Przekazanie podpisano i zablokowano.';

  @override
  String signTenantSignature(String name) {
    return 'Podpis najemcy ($name)';
  }

  @override
  String get signTitle => 'Podpisz';

  @override
  String get signUndoStroke => 'Cofnij ostatni pociągnięcie';

  @override
  String get signViewTitle => 'Zobacz podpisy';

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
      other: '$charsString znaku',
      many: '$charsString znaków',
      few: '$charsString znaki',
      one: '1 znak',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString słowa',
      many: '$wordsString słów',
      few: '$wordsString słowa',
      one: '1 słowo',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString wiersza',
      many: '$linesString wierszy',
      few: '$linesString wiersze',
      one: '1 wiersz',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 znaków';

  @override
  String storageDeleteExportMessage(String name) {
    return '„$name“ zostanie trwale usunięty.';
  }

  @override
  String get storageDeleteExportTitle => 'Usunąć eksport?';

  @override
  String get storageDeleteExportTooltip => 'Usuń eksport';

  @override
  String storageDeleteFileMessage(String path) {
    return '„$path“ zostanie trwale usunięty. Nie da się tego cofnąć.';
  }

  @override
  String get storageDeleteFileTitle => 'Usunąć plik?';

  @override
  String get storageDeleteFileTooltip => 'Usuń plik';

  @override
  String get storageEmptyReport => 'Brak dostępnego raportu.';

  @override
  String get storageExportsSection => 'Eksporty';

  @override
  String get storageHealthSubtitle =>
      'Rozszerzona kontrola: baza danych, indeks wyszukiwania, pliki, łańcuchy hashy, uprawnienia, stan aktualizacji i offline. Wyłącznie odczyt; naprawy tylko na wyraźne działanie.';

  @override
  String get storageIntegrityError => 'Integralność bazy danych: BŁĄD';

  @override
  String get storageIntegrityNote =>
      'Sprawdzono za pomocą PRAGMA integrity_check. W przypadku błędów przywróć kopię zapasową z nienaruszonego pliku.';

  @override
  String get storageIntegrityOk => 'Integralność bazy danych: w porządku';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pliku multimedialnego',
      many: '$countString plików multimedialnych',
      few: '$countString pliki multimedialne',
      one: '1 plik multimedialny',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Brak plików eksportu.';

  @override
  String get storageNoOrphans => 'Nie znaleziono sierot.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pliku bez odwołania',
      many: '$countString plików bez odwołania',
      few: '$countString pliki bez odwołania',
      one: '1 plik bez odwołania',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Te pliki nie są już używane przez żaden wpis. Usunięcie jest trwałe.';

  @override
  String get storageOrphansSection =>
      'Pliki multimedialne bez odwołania (sieroty)';

  @override
  String get storageTitle => 'Miejsce i integralność';

  @override
  String storageTotalSize(String size) {
    return 'Rozmiar łączny: $size';
  }

  @override
  String get subAddTitle => 'Dodaj subskrypcję';

  @override
  String get subAmountLabel => 'Kwota';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/miesiąc)';
  }

  @override
  String get subBillingLabel => 'Rozliczenie';

  @override
  String subCancelBySuffix(String date) {
    return '\nWypowiedz do: $date';
  }

  @override
  String get subCycleHalfyearly => 'co pół roku';

  @override
  String get subCycleMonthly => 'miesięcznie';

  @override
  String get subCycleQuarterly => 'kwartalnie';

  @override
  String get subCycleWeekly => 'tygodniowo';

  @override
  String get subCycleYearly => 'rocznie';

  @override
  String get subDeadlinePassedSuffix => ' — termin minął!';

  @override
  String subDeleteMessage(String title) {
    return 'Subskrypcja „$title“ zostanie usunięta.';
  }

  @override
  String get subDeleteTitle => 'Usunąć subskrypcję?';

  @override
  String get subEditTitle => 'Edytuj subskrypcję';

  @override
  String get subEmpty =>
      'Nie zarejestrowano subskrypcji ani umów.\nWprowadź swoje bieżące umowy, aby mieć na oku koszty miesięczne i roczne oraz okresy wypowiedzenia.';

  @override
  String get subFab => 'Subskrypcja';

  @override
  String subMarkCancelledMessage(String title) {
    return 'Subskrypcja „$title“ zostanie oznaczona jako wypowiedziana i nie będzie już wliczana do obciążenia miesięcznego.';
  }

  @override
  String get subMarkCancelledTitle => 'Oznaczyć jako wypowiedzianą?';

  @override
  String get subMarkCancelledTooltip => 'Oznacz jako wypowiedzianą';

  @override
  String get subMonthlyTotalTitle =>
      'Obciążenie miesięczne wszystkich subskrypcji';

  @override
  String get subNextRenewalLabel => 'Następne przedłużenie / koniec umowy';

  @override
  String get subNotFound => 'Nie znaleziono subskrypcji.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Wypowiedzenie najpóźniej: $deadline (przedłużenie: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '„Wypowiedz do“ = przedłużenie minus okres.';

  @override
  String subPerYear(String amount) {
    return 'rocznie: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Prognoza: $monthly miesięcznie · $yearly rocznie';
  }

  @override
  String get subProviderLabel => 'Dostawca';

  @override
  String subRenewalSuffix(String date) {
    return '\nPrzedłużenie: $date';
  }

  @override
  String get subTitle => 'Subskrypcje i umowy';

  @override
  String get termAidCatAll => 'Wszystkie';

  @override
  String get termAidCatBehoerde => 'Urzędy i zaświadczenia';

  @override
  String get termAidCatGeld => 'Pieniądze i kaucja';

  @override
  String get termAidCatUebergabe => 'Przekazanie';

  @override
  String get termAidCatUmzug => 'Przeprowadzka i logistyka';

  @override
  String get termAidCatVertrag => 'Umowa i wypowiedzenie';

  @override
  String get termAidDisclaimer =>
      'Krótka orientacja na co dzień — to nie jest porada prawna.';

  @override
  String get termAidEntrySubtitle =>
      'Niemieckie pojęcia fachowe przetłumaczone i krótko wyjaśnione';

  @override
  String get termAidExplanationLabel => 'Wyjaśnienie po niemiecku';

  @override
  String get termAidGermanLabel => 'Pojęcie niemieckie';

  @override
  String get termAidIntro =>
      'Niemieckie pojęcia fachowe dotyczące najmu i przeprowadzki — przetłumaczone i krótko wyjaśnione, abyś mógł poprawnie przyporządkować pisma, umowy i dokumenty.';

  @override
  String get termAidNoResults => 'Nie znaleziono pojęcia.';

  @override
  String get termAidSearchHint => 'Szukaj pojęcia …';

  @override
  String get termAidTitle => 'Pomoc pojęciowa: niemiecki';

  @override
  String tplAddEntry(String label) {
    return '$label: dodaj wpis';
  }

  @override
  String get tplAddItem => 'Dodaj pozycję';

  @override
  String get tplAlignCenter => 'Wyśrodkowane';

  @override
  String get tplAlignLeft => 'Do lewej';

  @override
  String get tplApply => 'Zastosuj';

  @override
  String get tplChangeDesign => 'Zmień projekt';

  @override
  String get tplChoosePhoto => 'Wybierz zdjęcie';

  @override
  String get tplContinueToForm => 'Dalej do formularza';

  @override
  String get tplContinueToText => 'Dalej do tekstu';

  @override
  String get tplCreatePdf => 'Utwórz PDF';

  @override
  String get tplCustomRateHint => 'np. 8,5';

  @override
  String get tplCustomRateLabel => 'Własna stawka (w procentach)';

  @override
  String get tplDesignIntro =>
      'Najpierw wybierz projekt. Możesz go później zmienić z tymi samymi danymi.';

  @override
  String get tplDocumentGone => 'Ten dokument już nie istnieje.';

  @override
  String get tplDocumentNotFound => 'Nie znaleziono dokumentu';

  @override
  String get tplDocumentTextLabel => 'Tekst dokumentu (dowolnie edytowalny)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Wpis $numberString';
  }

  @override
  String get tplExport => 'Eksportuj';

  @override
  String get tplExportCancelled => 'Eksport anulowany.';

  @override
  String get tplFillAtLeastOneItem => 'Wypełnij co najmniej jedną pozycję.';

  @override
  String tplFillField(String label) {
    return 'Wypełnij „$label“.';
  }

  @override
  String get tplFullTextNote => 'Do PDF zawsze przejmowany jest pełny tekst.';

  @override
  String get tplItemDescription => 'Opis';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Pozycja $numberString';
  }

  @override
  String get tplItemQuantity => 'Ilość';

  @override
  String get tplItemUnitPrice => 'Cena jednostkowa';

  @override
  String get tplItems => 'Pozycje';

  @override
  String get tplPdfSaved => 'Zapisano PDF.';

  @override
  String get tplPdfSavedToVault => 'Zapisano PDF w sejfie.';

  @override
  String get tplPdfShared => 'PDF został udostępniony.';

  @override
  String get tplPhotoTaken => 'Przejęto zdjęcie.';

  @override
  String get tplRemoveEntry => 'Usuń wpis';

  @override
  String get tplRemoveItem => 'Usuń pozycję';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Brakuje pola obowiązkowego: $label';
  }

  @override
  String get tplReset => 'Resetuj';

  @override
  String get tplSaveToVault => 'Zapisz w sejfie';

  @override
  String get tplSaveToVaultAgain => 'Zapisz ponownie w sejfie';

  @override
  String get tplSavedInVaultBanner => 'Ten PDF jest zapisany w sejfie.';

  @override
  String get tplShare => 'Udostępnij';

  @override
  String get tplSmallBusinessNote =>
      'Mały przedsiębiorca (§ 19 UStG): bez VAT.';

  @override
  String get tplStepDesign => 'Projekt';

  @override
  String get tplStepForm => 'Formularz';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Krok $stepString z $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Tekst';

  @override
  String tplTotalsGross(String gross) {
    return 'Łącznie: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Netto $net · VAT $vat';
  }

  @override
  String get tplTypoAccentColor => 'Kolor akcentu/paska nagłówka';

  @override
  String get tplTypoBodyText => 'Tekst ciągły';

  @override
  String get tplTypoBodyWeight => 'Grubość tekstu';

  @override
  String get tplTypoCustomColorLabel => 'Własny kolor (hex, np. 37474F)';

  @override
  String get tplTypoDefault => 'Standard';

  @override
  String tplTypoDesignNote(String name) {
    return 'Projekt: $name — zmiany są zapisywane ze szkicem.';
  }

  @override
  String get tplTypoFontFamily => 'Rodzina czcionek';

  @override
  String get tplTypoFontSizeTotal => 'Rozmiar czcionki łączny';

  @override
  String get tplTypoHeaderAlign => 'Wyrównanie nagłówka';

  @override
  String get tplTypoHeadingLetterSpacing => 'Rozstrzelenie nagłówków';

  @override
  String get tplTypoHeadingWeight => 'Grubość nagłówków';

  @override
  String get tplTypoHeadings => 'Nagłówki';

  @override
  String get tplTypoLineSpacing => 'Interlinia';

  @override
  String get tplTypoOverflowWarning =>
      'Uwaga: wybrany rozmiar jest bardzo duży. Długie fragmenty mogą przez to spływać na kolejne strony lub przelewać się w stałych układach (pasek boczny/pasek nagłówka) — podgląd pokazuje wynik bez zmian.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Kolor tekstu';

  @override
  String get tplTypography => 'Typografia';

  @override
  String get tplWeightBold => 'Pogrubiona';

  @override
  String get tplWeightLight => 'Lekka';

  @override
  String get tplWeightMedium => 'Średnia';

  @override
  String get tplWeightRegular => 'Normalna';

  @override
  String get tplWeightThin => 'Cienka';

  @override
  String get unitDays => 'Dni';

  @override
  String get unitMonths => 'Miesiące';

  @override
  String get unitWeeks => 'Tygodnie';

  @override
  String get vaultCategoryContract => 'Umowa';

  @override
  String get vaultCategoryIdCopy => 'Dowód/kopia';

  @override
  String get vaultCategoryInsurance => 'Ubezpieczenie';

  @override
  String get vaultCategoryInvoice => 'Faktura';

  @override
  String get vaultCategoryOther => 'Inne';

  @override
  String get vaultCategoryWarranty => 'Gwarancja';

  @override
  String get vaultCreateImportFile => 'Importuj plik';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Umieść istniejący plik (PDF, obraz, tekst …) w sejfie';

  @override
  String get vaultCreateNewTextDoc => 'Nowy dokument tekstowy';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Pisz w edytorze — z formatowaniem, tabelami i obrazami, edytowalny w każdej chwili';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · wypowiedz do $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · kończy się $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · przypomnienie włączone';

  @override
  String get vaultDocumentFab => 'Dokument';

  @override
  String get vaultEmergencyTileSubtitle => 'Dane awaryjne jako drukowalny PDF';

  @override
  String get vaultEmptyCategory => 'Brak dokumentów w tej kategorii.';

  @override
  String get vaultEmptyDocuments =>
      'Brak dokumentów w sejfie.\nDokumenty są importowane przez wybór pliku i pozostają na urządzeniu.';

  @override
  String get vaultFilterAll => 'Wszystkie';

  @override
  String get vaultNotes => 'Notatki';

  @override
  String get vaultNotificationsNotAllowed =>
      'Powiadomienia nie są dozwolone — termin pozostaje widoczny w aplikacji, ale nie przyjdzie przypomnienie.';

  @override
  String get vaultPdfToolsTile => 'Narzędzia PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Scalanie, kompresja, osadzanie podpisu, prawdziwe zaczernianie';

  @override
  String get vaultSaving => 'Zapisywanie …';

  @override
  String get vaultShare => 'Udostępnij';

  @override
  String get vaultStatus => 'Status';

  @override
  String get vaultSubsTileSubtitle =>
      'Koszty miesięczne/roczne i okresy wypowiedzenia';

  @override
  String get vaultTitle => 'Sejf i terminy';

  @override
  String get vaultTitleRequired => 'Wprowadź tytuł';

  @override
  String get vaultUnitLabel => 'Jednostka';

  @override
  String get csvAddColumn => 'Dodaj kolumnę';

  @override
  String get csvAddRow => 'Dodaj wiersz';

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

    return 'Komórka $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Usuń kolumnę';

  @override
  String get csvDeleteRow => 'Usuń wiersz';

  @override
  String get csvEditorTitle => 'Edytor tabel';

  @override
  String get csvExportCsv => 'Eksportuj jako CSV';

  @override
  String get csvExportPdf => 'Eksportuj jako PDF';

  @override
  String get csvFilterHint => 'Filtr (filtruj wiersze)';

  @override
  String get csvFormulaHint =>
      'Uwaga: Treść zaczynająca się od =, +, - lub @ jest podczas eksportu neutralizowana jako tekst.';

  @override
  String get csvFormulaWarning =>
      'Niektóre komórki zaczynają się od =, +, - lub @. Podczas zapisywania i eksportu są neutralizowane jako tekst, aby programy arkuszy kalkulacyjnych nie wykonywały ich jako formuł.';

  @override
  String get csvFormulaWarningTitle => 'Ochrona formuł aktywna';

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

    return 'Separator: $delimiter · Kodowanie: $encoding · $rowsString wierszy · $colsString kolumn';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Podgląd ograniczony do pierwszych $countString wierszy.';
  }

  @override
  String get csvSortAsc => 'Sortuj rosnąco';

  @override
  String get csvSortDesc => 'Sortuj malejąco';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Tabela ma $cellsString komórek — edytor obsługuje maksymalnie $maxString komórek.';
  }

  @override
  String get docEditRaw => 'Edytuj surowy tekst';

  @override
  String get docFind => 'Szukaj';

  @override
  String get docFindHint => 'Szukany tekst';

  @override
  String get docFindNext => 'Następny';

  @override
  String get docFindPrevious => 'Poprzedni';

  @override
  String get docNoMatches => 'Brak dopasowań';

  @override
  String get docReplace => 'Zamień';

  @override
  String get docReplaceAll => 'Zamień wszystko';

  @override
  String get docReplaceHint => 'Tekst zastępczy';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Wykonano $countString zamian.';
  }

  @override
  String get docxStructExportDocx => 'Eksportuj jako DOCX';

  @override
  String get docxStructExportPdf => 'Eksportuj jako PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Nagłówek $levelString';
  }

  @override
  String get docxStructHint =>
      'Dotknij bloku, aby edytować jego tekst. Formatowanie i obrazy zostaną zachowane.';

  @override
  String get docxStructListItem => 'Element listy';

  @override
  String get docxStructParagraph => 'Akapit';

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

    return 'Tabela ($rowsString wierszy, $colsString kolumn)';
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

    return 'Komórka $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Edytor struktury';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Dokument ma $paragraphsString akapitów — edytor struktury obsługuje maksymalnie $maxString akapitów.';
  }

  @override
  String get errCsvUnclosedQuote => 'Plik CSV zawiera niedomknięty cudzysłów.';

  @override
  String get errTextOddUtf16Length =>
      'Plik tekstowy jest uszkodzony (nieparzysta liczba bajtów dla UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Jeden wpis w archiwum jest zbyt duży.';

  @override
  String get errZipInvalid => 'Archiwum nie jest prawidłowym plikiem ZIP.';

  @override
  String get errZipSuspiciousRatio =>
      'Archiwum ma podejrzany współczynnik kompresji i zostało odrzucone.';

  @override
  String get errZipTooLarge => 'Archiwum jest łącznie zbyt duże.';

  @override
  String get errZipTooManyEntries => 'Archiwum zawiera zbyt wiele wpisów.';

  @override
  String get errZipUnsafeName =>
      'Archiwum zawiera niebezpieczną nazwę pliku i zostało odrzucone.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Kodowanie: $encoding · Koniec wiersza: $lineEnding · Wersja $versionString';
  }

  @override
  String get extDocImportedLabel => 'Zaimportowano';

  @override
  String get extDocLegacyFormat =>
      'Ten starszy format (.doc/.odt) można tylko zapisywać i udostępniać. Aby go edytować, najpierw przekonwertuj go na nowoczesny format (np. DOCX).';

  @override
  String get extDocLegacyTitle => 'Starszy format — tylko podgląd';

  @override
  String get extDocOpenEditor =>
      'Otwórz w edytorze (kodowanie zostanie zachowane)';

  @override
  String get extDocProvenanceTitle => 'Pochodzenie';

  @override
  String get extDocReadFailed => 'Nie udało się odczytać pliku.';

  @override
  String get extDocRedo => 'Ponów';

  @override
  String get extDocSaveBackFailed =>
      'Zapisanie z powrotem do oryginału nie powiodło się — zapisano kopię w sejfie.';

  @override
  String get extDocSaveBackNoGrant =>
      'Brak uprawnień do zapisu w oryginale — zapisano kopię w sejfie.';

  @override
  String get extDocSaveToOriginal => 'Zapisz w oryginale';

  @override
  String get extDocSavedToOriginal => 'Zapisano w oryginale i w sejfie.';

  @override
  String get extDocTooLarge => 'Plik jest zbyt duży, aby go otworzyć.';

  @override
  String get extDocTooLargeForEditor => 'Plik jest zbyt duży dla edytora.';

  @override
  String get extDocUndo => 'Cofnij';

  @override
  String get extDocUnsupported =>
      'Ten format można tylko zapisywać i udostępniać.';

  @override
  String get extDocVersionLabel => 'Wersja';
}
