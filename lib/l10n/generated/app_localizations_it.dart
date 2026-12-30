// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get add => 'Aggiungi';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Per $countString consegna/e non sono disponibili hash dei componenti (dati legacy) — lì vale solo il risultato complessivo della catena.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Componente/i divergente/i: $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Consegna $label ($id): la catena NON corrisponde.';
  }

  @override
  String get auditChainNone =>
      'Nessuna consegna firmata presente — nulla da verificare.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Tutte le $totalString consegne firmate verificate (hash della catena e, dove presenti, hash dei componenti corrispondono).';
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

    return '$okString di $totalString consegne firmate verificate, $failuresString con divergenza/errore. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString consegna/e firmata/e presente/i, ma la verifica non era disponibile in questo contesto.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Consegna $id: verifica non riuscita ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Impossibile eseguire il controllo di integrità ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Inoltre $countString violazione/i di chiave esterna (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check non ha restituito alcun risultato.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (letterale). PRAGMA foreign_key_check: nessuna violazione. Versione schema $versionString.';
  }

  @override
  String get auditDbRestoreHint => ' Ripristina un backup da un file integro.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check ha segnalato: $violations';
  }

  @override
  String get auditFilesClean => 'Nessun file orfano e nessun file mancante.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString voce/i del database senza file (mancanti): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString file orfano/i senza voce nel database. ';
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

    return '$onDiskString file nella cartella multimediale, $referencedString percorsi referenziati, $thumbnailsString miniatura/e (derivate, senza riferimento proprio). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString riga/righe dell\'indice rimandano a record che non esistono più (possibili risultati di ricerca obsoleti).';
  }

  @override
  String get auditFtsIntegrityError =>
      'Il comando FTS5 «integrity-check» ha segnalato un errore.';

  @override
  String get auditFtsIntegrityOk =>
      'Il comando FTS5 «integrity-check» è stato eseguito con successo (struttura interna dell\'indice a posto).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'Il comando FTS5 «integrity-check» non è supportato dalla versione di SQLite inclusa — è stato invece verificato il confronto dei riferimenti qui sotto.';

  @override
  String get auditFtsMissing =>
      'La tabella FTS5 «search_index» non esiste — la ricerca a testo completo ricade sulla ricerca LIKE più lenta.';

  @override
  String get auditFtsNoDangling =>
      'Nessuna riga dell\'indice rimanda a record eliminati.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Righe dell\'indice: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Tutti i $totalString file con hash salvato sono stati verificati (nessuna riduzione a campione necessaria).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString file NON corrispondono all\'hash salvato o mancano: $list';
  }

  @override
  String get auditHashesNone =>
      'Nessun file con SHA-256 salvato presente — nulla da verificare.';

  @override
  String get auditHashesOkSuffix => 'Tutti gli hash verificati corrispondono.';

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

    return 'Campione di $checkedString file (su $totalString file con hash salvato; limitazione a $limitString per motivi di prestazioni, selezione in ordine di percorso — i restanti $restString file non facevano parte del campione).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«Forza modalità offline» è ATTIVA: il controllo degli aggiornamenti è completamente bloccato, non avviene alcun accesso a Internet.';

  @override
  String get auditOfflineNotForced =>
      '«Forza modalità offline» è DISATTIVATA: l\'unico uso della rete da parte dell\'app resta il controllo opzionale degli aggiornamenti; tutte le funzioni operano offline.';

  @override
  String get auditPermBootPurpose =>
      'Ripianificare i promemoria dopo il riavvio del dispositivo.';

  @override
  String get auditPermCameraPurpose => 'Scansione QR e foto nell\'app.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString autorizzazioni sono dichiarate nel manifest. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Solo per il controllo degli aggiornamenti (piccolo file di versione).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Non verificabile singolarmente in fase di esecuzione (nessun meccanismo disponibile) — solo dichiarato.';

  @override
  String get auditPermNotificationsPurpose =>
      'Promemoria locali delle scadenze.';

  @override
  String get auditPermRuntimeDenied =>
      'Stato in fase di esecuzione: NON concessa.';

  @override
  String get auditPermRuntimeGranted =>
      'Stato in fase di esecuzione: concessa.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Stato in fase di esecuzione non interrogabile qui.';

  @override
  String get auditPermRuntimeUnknown =>
      'Stato in fase di esecuzione non determinabile.';

  @override
  String get auditPermVibratePurpose => 'Vibrazione per le notifiche.';

  @override
  String get auditReasonHashDiffers => 'L\'hash differisce';

  @override
  String get auditReasonMissing => 'File mancante';

  @override
  String get auditReasonUnreadable => 'non leggibile';

  @override
  String get auditSourceDefectPhoto => 'Foto del difetto';

  @override
  String get auditSourceMeterPhoto => 'Foto del contatore';

  @override
  String get auditSourceMoveCasePhoto => 'Foto reso/danno';

  @override
  String get auditSourceSignature => 'Firma salvata (SVG)';

  @override
  String get auditSourceVaultDocument => 'Documento della cassaforte';

  @override
  String get auditTitleDbIntegrity => 'Integrità del database';

  @override
  String get auditTitleFileHashes => 'Hash dei file (SHA-256)';

  @override
  String get auditTitleFiles => 'Confronto file';

  @override
  String get auditTitleFts => 'Indice di ricerca (FTS5)';

  @override
  String get auditTitleHashChain => 'Catena di hash delle consegne firmate';

  @override
  String get auditTitleOfflineMode => 'Modalità offline';

  @override
  String get auditTitlePermissions => 'Autorizzazioni';

  @override
  String get auditTitleUpdateCheck => 'Ultimo controllo aggiornamenti';

  @override
  String get auditUpdateNotStored =>
      'Non salvato: attualmente l\'app non salva in modo permanente data e risultato del controllo degli aggiornamenti — il risultato è visibile solo durante la sessione in corso nelle Impostazioni («Controlla aggiornamenti»). Una data precedente non può quindi essere mostrata onestamente.';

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
      other: '$countString record',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Conferma qui sotto: password persa = backup perso.';

  @override
  String get backupContinue => 'Continua';

  @override
  String get backupContinueWithout => 'Continua senza';

  @override
  String get backupCreateFull => 'Crea backup completo crittografato';

  @override
  String get backupCreatePartial => 'Crea backup parziale crittografato';

  @override
  String get backupEnterPasswordFirst =>
      'Inserisci prima la password del backup.';

  @override
  String get backupExportCancelled =>
      'Il backup si trova nella cartella dell\'app (esportazione annullata).';

  @override
  String get backupFailed => 'Backup non riuscito';

  @override
  String get backupFreeSpaceNote =>
      'Prima di crearlo, verifica che nella destinazione ci sia spazio libero sufficiente — lo spazio libero non può essere rilevato in modo affidabile dall\'app.';

  @override
  String get backupFromNewerVersion =>
      'Questo backup proviene da una versione più recente dell\'app. Aggiorna prima l\'app — non è stato modificato nulla.';

  @override
  String get backupFullSelectionNote =>
      'Tutte le aree selezionate: verrà creato un backup completo.';

  @override
  String get backupLoadingOverview => 'Lettura dell\'inventario …';

  @override
  String get backupLossCheckbox =>
      'Lo so: se perdo la password, il backup è perso definitivamente.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor non salva nulla su server. Il backup crittografato è l\'unica protezione. Senza password nessuno può aprire il backup — nemmeno l\'assistenza. Password persa = backup perso.';

  @override
  String get backupNoCloudTitle => 'Nessun backup su cloud';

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

    return '$area: $recordsString record, $mediaString file multimediali ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Database: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Spazio stimato necessario per la selezione: $size (stima)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Spazio stimato necessario per la selezione: $size (stima, limite massimo — un backup parziale è di solito più piccolo)';
  }

  @override
  String get backupOverviewLoadFailed => 'Impossibile caricare la panoramica';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versione app $appVersion · Schema database $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Le aree $areas sono state ripristinate dal backup. Tutte le altre aree sono rimaste invariate. Non è necessario riavviare l\'app.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Ripristino parziale completato';

  @override
  String get backupPartialSelectionNote =>
      'Backup parziale: nel backup entrano solo le aree selezionate; durante il ripristino tutte le altre aree restano invariate.';

  @override
  String get backupPasswordLabel => 'Password del backup (min. 10 caratteri)';

  @override
  String get backupPasswordRepeatLabel => 'Ripeti la password';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Robustezza della password: $strengthString su 4';
  }

  @override
  String get backupPasswordsMismatch => 'Le password non coincidono.';

  @override
  String get backupPickFile =>
      'Scegli il file di backup e visualizza l\'anteprima';

  @override
  String get backupRestoreAborted =>
      'Ripristino annullato — non è stato modificato nulla.';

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

    return 'Traslochi: $movesString, Documenti: $documentsString, File multimediali: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'I dati esistenti non sono stati sostituiti.';

  @override
  String get backupRestoreDoneMessage =>
      'Chiudi ora completamente l\'app e riavviala, in modo che il database ripristinato venga aperto.';

  @override
  String get backupRestoreDoneTitle => 'Ripristino completato';

  @override
  String get backupRestoreFullNote =>
      'I dati attuali verranno prima salvati nella cartella dell\'app e poi sostituiti dal backup. ';

  @override
  String get backupRestoreFullTitle => 'Ripristinare il backup?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Creato il $createdAt\nVersione app $appVersion, Schema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Nota: si prosegue senza copia di sicurezza.';

  @override
  String get backupRestoreOperation => 'Ripristino';

  @override
  String get backupRestorePartialNote =>
      'Verranno sostituite solo le aree incluse; tutti gli altri dati restano invariati. ';

  @override
  String get backupRestorePartialTitle => 'Ripristinare il backup parziale?';

  @override
  String get backupRestorePasswordLabel => 'Password del backup';

  @override
  String get backupRestoreSafetyOffer =>
      'Prima verrà offerto un backup di sicurezza dei dati attuali.';

  @override
  String get backupRestoreScopeFull => 'Backup completo';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Ambito: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Backup parziale ($areas)';
  }

  @override
  String get backupRestoreSection => 'Ripristina backup';

  @override
  String get backupSafetyCreated =>
      'Nella cartella dell\'app è stato creato un backup di sicurezza dei dati attuali.';

  @override
  String get backupSafetyPasswordLabel => 'Password per il backup di sicurezza';

  @override
  String get backupSafetyText =>
      'Prima del ripristino, i dati attuali possono essere salvati come backup completo separato (nome file con «sicherheit»). In questo modo il ripristino può essere annullato.';

  @override
  String get backupSafetyTitle => 'Creare un backup di sicurezza?';

  @override
  String get backupSaveAndContinue => 'Salva e continua';

  @override
  String get backupSaved =>
      'Backup salvato. Conserva file e password separatamente e in un luogo sicuro.';

  @override
  String get backupSelectAreaRequired => 'Seleziona almeno un\'area.';

  @override
  String get backupShared => 'Il backup è stato condiviso.';

  @override
  String get backupSignatureNote =>
      'Nota sulla firma: l\'app stessa non può stabilire in modo affidabile se questa installazione è una versione di prova o una versione firmata regolarmente. Se questa installazione è ancora una versione di prova, una versione successiva firmata regolarmente non potrà essere semplicemente installata sopra — in tal caso crea prima un backup, disinstalla la vecchia versione e ripristina il backup nella nuova versione.';

  @override
  String get backupStep1Overview => 'Passaggio 1: Panoramica';

  @override
  String get backupStep2Areas => 'Passaggio 2: Scegli le aree';

  @override
  String get backupStep3Password => 'Passaggio 3: Password';

  @override
  String get backupStep4Create => 'Passaggio 4: Crea ed esporta';

  @override
  String get backupTitle => 'Backup e ripristino';

  @override
  String get backupUnderstood => 'Capito';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Password errata o file danneggiato — non è stato modificato nulla.';

  @override
  String get boxAddItem => 'Aggiungi oggetto';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oggetti',
      one: '1 oggetto',
    );
    return 'Lo scatolone verrà eliminato definitivamente con $_temp0. Il numero dello scatolone non verrà riutilizzato.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Eliminare lo scatolone $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Elimina scatolone';

  @override
  String get boxHistoryEmpty => 'Nessuna modifica di stato registrata finora.';

  @override
  String get boxHistoryError => 'Impossibile caricare la cronologia.';

  @override
  String get boxHistoryLoading => 'Caricamento della cronologia …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» verrà rimosso dallo scatolone.';
  }

  @override
  String get boxItemDeleteTitle => 'Eliminare l\'oggetto?';

  @override
  String get boxItemDeleteTooltip => 'Elimina oggetto';

  @override
  String boxItemDisassembly(String note) {
    return '\nSmontaggio: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Smontaggio (facoltativo)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nLarghezza porta: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Larghezza porta (cm, facoltativo)';

  @override
  String get boxItemEditTitle => 'Modifica oggetto';

  @override
  String get boxItemEditTooltip => 'Modifica oggetto';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Valore stimato: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Cronologia degli stati';

  @override
  String get boxItemNameLabel => 'Nome *';

  @override
  String get boxItemNotesLabel => 'Nota';

  @override
  String get boxItemQuantityLabel => 'Quantità';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Quantità: $quantityString · Stato: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nVano scale/Accesso: $note';
  }

  @override
  String get boxItemStairsLabel => 'Vano scale / Accesso (facoltativo)';

  @override
  String get boxItemStatusDamaged => 'danneggiato';

  @override
  String get boxItemStatusMissing => 'mancante';

  @override
  String get boxItemStatusPacked => 'imballato';

  @override
  String get boxItemStatusUnpacked => 'disimballato';

  @override
  String get boxItemValueLabel => 'Valore stimato (facoltativo)';

  @override
  String get boxItemsEmpty => 'Nessun oggetto in questo scatolone finora.';

  @override
  String get boxItemsTotalLabel => 'Somma dei valori stimati';

  @override
  String get boxLabelField => 'Etichetta';

  @override
  String get boxNotFound => 'Scatolone non trovato.';

  @override
  String get boxNotesField => 'Note';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Scatolone $numberString';
  }

  @override
  String get boxOpenFirst => 'Apri per primo';

  @override
  String get boxOpenFirstHint =>
      'Questo scatolone serve per primo a destinazione (badge nell\'elenco degli scatoloni).';

  @override
  String get boxRoomField => 'Stanza di destinazione';

  @override
  String get boxSaveButton => 'Salva scatolone';

  @override
  String get boxSavedMessage => 'Scatolone salvato.';

  @override
  String get boxSectionItems => 'Oggetti';

  @override
  String get boxSegPacking => 'Imballaggio';

  @override
  String get boxSegSealed => 'Chiuso';

  @override
  String get boxSegTransit => 'Trasporto';

  @override
  String get boxSegUnpacked => 'Disimballato';

  @override
  String get boxStatusHistoryTitle => 'Cronologia degli stati dello scatolone';

  @override
  String get boxStatusPacking => 'in imballaggio';

  @override
  String get boxStatusSealed => 'sigillato';

  @override
  String get boxStatusTransit => 'in trasporto';

  @override
  String get boxStatusUnpacked => 'disimballato';

  @override
  String boxTargetPrefix(String room) {
    return 'Destinazione: $room';
  }

  @override
  String get boxTitle => 'Scatolone';

  @override
  String get boxesAddLabel => 'Scatolone';

  @override
  String get boxesEmpty =>
      'Nessuno scatolone finora. Crea il primo scatolone — numero e codice QR vengono assegnati automaticamente.';

  @override
  String get boxesNoOpenFirst =>
      'Nessuno scatolone contrassegnato come «apri per primo». Il contrassegno si imposta nello scatolone.';

  @override
  String get boxesOnlyOpenFirst => 'Solo scatoloni «apri per primo»';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString di $totalString scatoloni';
  }

  @override
  String get boxesOpenFirstHint =>
      'Mostra gli scatoloni da aprire per primi a destinazione';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString di $totalString scatoloni imballati';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Quota di imballaggio per stanza di destinazione';

  @override
  String get boxesTitle => 'Scatoloni';

  @override
  String get cancel => 'Annulla';

  @override
  String get cancelPkgCreateAction => 'Crea';

  @override
  String get cancelPkgCreateTitle => 'Crea pacchetto di disdetta';

  @override
  String get cancelPkgDeleteMessage =>
      'Il pacchetto verrà eliminato con la sua prova di invio. Contratto e bozza di disdetta restano invariati.';

  @override
  String get cancelPkgDeleteTitle => 'Eliminare il pacchetto di disdetta?';

  @override
  String get cancelPkgDraftDeleted => 'La bozza è stata eliminata';

  @override
  String get cancelPkgEditTitle => 'Modifica pacchetto di disdetta';

  @override
  String get cancelPkgEmpty =>
      'Nessun pacchetto di disdetta per questo contratto finora.';

  @override
  String get cancelPkgFab => 'Pacchetto';

  @override
  String cancelPkgForTitle(String title) {
    return 'Per: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Vai all\'area Modelli';

  @override
  String get cancelPkgIntro =>
      'L\'app non invia nulla. Il pacchetto documenta soltanto il tuo invio della disdetta — bozza, modalità di invio, data e numero di tracciamento in un unico posto.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Disdetta: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Invio: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Numero di tracciamento: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Impossibile caricare i pacchetti di disdetta';

  @override
  String get cancelPkgNewTemplateAction =>
      'Crea una nuova disdetta nell\'area Modelli';

  @override
  String get cancelPkgNoDraft =>
      'Nessuna bozza di disdetta presente finora. Crea prima una disdetta nell\'area Modelli — il pacchetto può essere creato anche senza bozza e collegato in seguito.';

  @override
  String get cancelPkgNoSendNote =>
      'L\'app non invia la disdetta — il pacchetto documenta soltanto il tuo invio.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (altro modello)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Data di invio';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' il $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Modalità di invio';

  @override
  String get cancelPkgSentViaNone => 'Non ancora inviata';

  @override
  String get cancelPkgSentViaPersonal => 'Consegnata di persona';

  @override
  String get cancelPkgSentViaPortal => 'Portale online';

  @override
  String get cancelPkgSentViaPost => 'Posta';

  @override
  String get cancelPkgStatusAcknowledged => 'Confermata';

  @override
  String get cancelPkgStatusCancelled => 'Annullato';

  @override
  String get cancelPkgStatusDraft => 'Bozza';

  @override
  String get cancelPkgStatusSent => 'Inviata';

  @override
  String get cancelPkgTemplateLabel => 'Disdetta (bozza di modello)';

  @override
  String get cancelPkgTitle => 'Pacchetto di disdetta';

  @override
  String get cancelPkgTrackingLabel =>
      'Numero di tracciamento (testo libero, facoltativo)';

  @override
  String get cancelPkgWithoutDraft => 'Senza bozza';

  @override
  String get checklistAddTask => 'Attività';

  @override
  String get checklistCategoryAdmin => 'Autorità e registrazione';

  @override
  String get checklistCategoryContracts => 'Contratti';

  @override
  String get checklistCategoryFinance => 'Finanze';

  @override
  String get checklistCategoryHome => 'Casa e imballaggio';

  @override
  String get checklistCategoryOther => 'Altro';

  @override
  String get checklistCustomTaskTitle => 'Attività personalizzata';

  @override
  String get checklistDisclaimer =>
      'Le scadenze (ad es. cambio di residenza) sono valori indicativi abituali e variano a seconda del comune — verificare localmente. Non è consulenza legale.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · scade il $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Nessuna attività presente.';

  @override
  String get checklistFieldCategory => 'Categoria';

  @override
  String get checklistFieldDescription => 'Descrizione';

  @override
  String get checklistFieldOffsetHelper =>
      'ad es. -14 = 14 giorni prima, 7 = dopo';

  @override
  String get checklistFieldOffsetLabel =>
      'Giorni rispetto al giorno del trasloco';

  @override
  String get checklistFieldTitle => 'Titolo *';

  @override
  String get checklistNoMovingDay =>
      'Nessun giorno del trasloco impostato — le scadenze vengono mostrate senza data. Inserisci il giorno del trasloco nel trasloco.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Scostamento $daysString giorni';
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

    return 'Avanzamento: $doneString di $totalString';
  }

  @override
  String get checklistTitle => 'Checklist';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Errore';

  @override
  String get commonGenericError => 'Purtroppo non ha funzionato. Riprova.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation non riuscita.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation non riuscita: $detail';
  }

  @override
  String get commonRetry => 'Riprova';

  @override
  String get commonShowFullText => 'Mostra testo completo';

  @override
  String get commonShowLess => 'Mostra meno';

  @override
  String commonSomethingWrong(String error) {
    return 'Qualcosa è andato storto.\n$error';
  }

  @override
  String get composeAddPage => 'Aggiungi pagina';

  @override
  String get composeCreateAndSave => 'Crea PDF e salva nella cassaforte';

  @override
  String get composeCreateFailed => 'Creazione non riuscita';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagine',
      one: '1 pagina',
    );
    return 'PDF creato e salvato nella cassaforte ($_temp0, SHA-256: $hash). Può essere aperto tramite l\'elenco dei documenti nel visualizzatore.';
  }

  @override
  String get composeDeleteElement => 'Elimina elemento';

  @override
  String get composeDeletePage => 'Elimina pagina';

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
      other: '$countString elementi',
      one: '1 elemento',
    );
    return 'La pagina $pageString con $_temp0 verrà rimossa dalla composizione.';
  }

  @override
  String get composeDeletePageTitle => 'Eliminare la pagina?';

  @override
  String get composeEditText => 'Modifica testo';

  @override
  String get composeElementsHeading =>
      'Elementi della pagina (ordine di disegno):';

  @override
  String get composeEnterTitle => 'Inserisci un titolo.';

  @override
  String get composeExportExtra => 'Esporta inoltre il PDF creato';

  @override
  String get composeExportExtraSaved => 'PDF salvato inoltre.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagine',
      one: '1 pagina',
    );
    return 'riempie circa $_temp0 di questo formato con questa dimensione del carattere';
  }

  @override
  String get composeFormatLabel => 'Formato:';

  @override
  String get composeFullTextExported =>
      'Viene sempre esportato il testo completo.';

  @override
  String get composeFullTextNote =>
      'Viene sempre adottato ed esportato il testo completo — con testi lunghi il campo mostra solo un estratto.';

  @override
  String get composeLandscape => 'Orizzontale';

  @override
  String get composeMoveUpDraw => 'Sposta su (disegna sopra)';

  @override
  String get composeNewPdf => 'Nuovo PDF';

  @override
  String get composeNoElements => 'Nessun elemento finora — aggiungine sopra.';

  @override
  String get composeOverflowWarning =>
      'Avviso: il blocco di testo supera il margine inferiore della pagina. L\'esportazione lo disegna come inserito — verifica posizione o dimensione.';

  @override
  String get composePageBack => 'Pagina indietro';

  @override
  String get composePageForward => 'Pagina avanti';

  @override
  String get composePortrait => 'Verticale';

  @override
  String get composeRedo => 'Ripeti';

  @override
  String get composeTextBlock => 'Blocco di testo';

  @override
  String get composeTextMultilineLabel => 'Testo (possibili più righe)';

  @override
  String composeTextPreview(String preview) {
    return 'Testo: $preview';
  }

  @override
  String get composeTitleInVault => 'Titolo nella cassaforte';

  @override
  String get composeToggleVisibility =>
      'Mostra/nascondi (gli elementi nascosti non vengono esportati)';

  @override
  String get composeUndo => 'Annulla';

  @override
  String get composeWrapNote =>
      'Il testo viene mandato a capo nel blocco. Fa fede l\'a-capo del carattere PDF durante l\'esportazione — l\'anteprima può differire leggermente.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString righe a capo',
      one: '1 riga a capo',
    );
    return 'circa $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Registra costo';

  @override
  String get costsAddItem => 'Aggiungi voce';

  @override
  String get costsAddLabel => 'Costo';

  @override
  String costsBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budget superato di $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Differenza: B − A)';
  }

  @override
  String get costsCompareLoading => 'Caricamento del confronto …';

  @override
  String get costsCompareTitle => 'Confronta scenari';

  @override
  String get costsCreate => 'Crea';

  @override
  String get costsCreateScenario => 'Crea scenario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'La voce «$title» verrà eliminata.';
  }

  @override
  String get costsDeleteEntryTitle => 'Eliminare la voce?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Lo scenario «$name» verrà eliminato con tutte le voci.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Eliminare lo scenario?';

  @override
  String get costsDeleteScenarioTooltip => 'Elimina scenario';

  @override
  String get costsEmpty =>
      'Nessun costo registrato finora. Inserisci qui i costi del trasloco — con foto della ricevuta, se disponibile.';

  @override
  String get costsFieldAmount => 'Importo (spesa)';

  @override
  String get costsFieldAmountPlain => 'Importo';

  @override
  String get costsFieldDate => 'Data';

  @override
  String get costsFieldKind => 'Tipo';

  @override
  String get costsFieldName => 'Nome *';

  @override
  String get costsFieldTitle => 'Descrizione *';

  @override
  String costsIncome(String amount) {
    return 'Entrate: $amount';
  }

  @override
  String get costsInvalidAmount => 'Inserisci un importo valido.';

  @override
  String get costsItemDeleteTooltip => 'Elimina voce';

  @override
  String get costsItemsError => 'Impossibile caricare le voci.';

  @override
  String get costsLoading => 'Caricamento …';

  @override
  String get costsNoBudget =>
      'Nessun budget impostato — inserisci un budget nel trasloco per vedere la barra di avanzamento.';

  @override
  String get costsNoReceipt => 'Nessuna foto della ricevuta';

  @override
  String get costsOnlyInA => 'solo in A';

  @override
  String get costsOnlyInB => 'solo in B';

  @override
  String get costsReceiptButton => 'Ricevuta';

  @override
  String get costsReceiptPresent => 'Foto della ricevuta presente';

  @override
  String get costsScenarioA => 'Scenario A';

  @override
  String get costsScenarioAlternative => 'Scenario alternativo';

  @override
  String get costsScenarioB => 'Scenario B';

  @override
  String get costsScenarioEstimate => 'Preventivo di spesa';

  @override
  String get costsScenarioInvoice => 'Fattura';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scenari',
      one: '1 scenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Confronta preventivo, fattura e alternative';

  @override
  String get costsScenariosTitle => 'Scenari di costo';

  @override
  String get costsSumLabel => 'Somma';

  @override
  String get costsTitle => 'Costi e budget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Spese totali: $amount';
  }

  @override
  String get costsTotalLabel => 'Totale';

  @override
  String get customRemindersBody =>
      'Notifiche locali prima del giorno di disdetta o della fine del contratto. Vuoto = nessun promemoria personalizzato.';

  @override
  String get customRemindersEmpty => 'Nessun promemoria personalizzato.';

  @override
  String get customRemindersTitle => 'Promemoria personalizzati';

  @override
  String get dashboardActiveMove => 'Trasloco attivo';

  @override
  String get dashboardBackupOld => 'L\'ultimo backup ha più di 30 giorni';

  @override
  String get dashboardBackupWarning =>
      'Senza backup, i dati andranno persi in caso di perdita del dispositivo. Crea un backup .utvault crittografato.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Disdici: $title';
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

    return 'Checklist: $doneString di $totalString completate';
  }

  @override
  String get dashboardLastHandover => 'Ultima consegna';

  @override
  String dashboardMovingDay(String date) {
    return 'Giorno del trasloco: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Prossime scadenze';

  @override
  String get dashboardNoActiveMove => 'Nessun trasloco attivo';

  @override
  String get dashboardNoActiveMoveHint =>
      'Crea un trasloco per usare scatoloni e checklist.';

  @override
  String get dashboardNoBackupYet => 'Nessun backup creato finora';

  @override
  String get dashboardNoDeadlines => 'Nessuna scadenza presente.';

  @override
  String get dashboardNoHandover => 'Nessuna consegna finora';

  @override
  String get dashboardSignedSuffix => ' · firmato';

  @override
  String get dashboardTagline =>
      'Tutto su questo dispositivo — senza account, senza rete.';

  @override
  String get dashboardVaultCardText =>
      'Documenti, abbonamenti con proiezione dei costi e scheda di emergenza si trovano nella scheda Cassaforte.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'scade tra $daysString giorni';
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
      other: 'Scadenza superata ($daysString giorni fa)',
      one: 'Scadenza superata (1 giorno fa)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'scade oggi';

  @override
  String get deadlineTomorrow => 'scade domani';

  @override
  String get defectsFirstRecorded => 'registrato per la prima volta';

  @override
  String get defectsHeader => 'Difetti nel tempo';

  @override
  String get defectsNoPhotos => 'Nessuna foto';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString registrazioni',
      one: '1 registrazione',
    );
    return '$_temp0, prima il $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Foto $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Stato della stanza: $condition · Gravità: $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'Stati delle stanze nel tempo';

  @override
  String get defectsSeverityMajor => 'rilevante';

  @override
  String get defectsSeverityMinor => 'lieve';

  @override
  String get defectsTimelineEmpty =>
      'Nessun difetto nelle consegne di questo appartamento.';

  @override
  String get defectsTimelineTitle => 'Cronologia dei difetti';

  @override
  String get delete => 'Elimina';

  @override
  String get depositAdd => 'Cauzione';

  @override
  String get depositAmountLabel => 'Importo della cauzione *';

  @override
  String get depositCreateTitle => 'Crea cauzione';

  @override
  String get depositDeadlineKindReturn => 'Restituzione della cauzione';

  @override
  String get depositDeadlineKindUtilities => 'Conteggio delle spese accessorie';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Le scadenze inserite qui provengono da te. L\'app le ricorda soltanto — non verifica alcuna situazione giuridica e non fornisce consulenza legale.';

  @override
  String get depositDeadlinesOwnTitle => 'Le scadenze sono dati personali';

  @override
  String depositDeleteMessage(String amount) {
    return 'La voce cauzione di $amount verrà eliminata con i suoi collegamenti ai documenti. I documenti collegati stessi restano nella cassaforte.';
  }

  @override
  String get depositDeleteTitle => 'Eliminare la cauzione?';

  @override
  String get depositDeleted => 'Cauzione eliminata.';

  @override
  String get depositEditTitle => 'Modifica cauzione';

  @override
  String get depositEmpty =>
      'Nessuna cauzione registrata finora.\nCrea importo, stato di pagamento e le tue scadenze — l\'app te le ricorderà.';

  @override
  String depositHandoverLine(String address) {
    return 'Consegna: $address';
  }

  @override
  String get depositHint =>
      'Nota: le scadenze sono dati personali. L\'app le ricorda soltanto e non fornisce consulenza legale.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Documenti collegati: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Documenti collegati della cassaforte';

  @override
  String get depositMemoTitle => 'Promemoria cauzione';

  @override
  String get depositNextDeadline => 'Prossima scadenza';

  @override
  String get depositNoVaultDocs =>
      'Nessun documento nella cassaforte. Crea prima ad es. la ricevuta della cauzione nella cassaforte.';

  @override
  String get depositNotSet => 'non impostata';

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
      other: 'in ritardo di $daysString giorni',
      one: 'in ritardo di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Importo pagato (facoltativo)';

  @override
  String depositPaymentLine(String status) {
    return 'Pagamento: $status';
  }

  @override
  String get depositPaymentOpen => 'aperto';

  @override
  String get depositPaymentPaid => 'pagato per intero';

  @override
  String get depositPaymentPartial => 'pagato parzialmente';

  @override
  String get depositPaymentStatusLabel => 'Stato di pagamento';

  @override
  String get depositRemoveDeadline => 'Rimuovi scadenza';

  @override
  String get depositReturnDueLabel => 'Scadenza restituzione (dato personale)';

  @override
  String depositReturnDueLine(String date) {
    return 'Restituzione entro: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Restituzione: $status';
  }

  @override
  String get depositReturnOpen => 'aperta';

  @override
  String get depositReturnPartial => 'restituita parzialmente';

  @override
  String get depositReturnReturned => 'restituita per intero';

  @override
  String get depositReturnStatusLabel => 'Stato di restituzione';

  @override
  String get depositReturnWithheld => 'trattenuta';

  @override
  String get depositReturnedAmountLabel => 'Importo restituito (facoltativo)';

  @override
  String get depositSaved => 'Cauzione salvata.';

  @override
  String depositTileTitle(String amount) {
    return 'Cauzione: $amount';
  }

  @override
  String get depositTitle => 'Cassaforte cauzione';

  @override
  String get depositUtilitiesDueLabel =>
      'Scadenza conteggio spese accessorie (dato personale)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Conteggio spese accessorie entro: $date';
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
      other: '$countString righe',
      one: '1 riga',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'selezionato';

  @override
  String get diffValueYes => 'Sì';

  @override
  String get docAddTitle => 'Aggiungi documento';

  @override
  String get docAddedLabel => 'Aggiunto';

  @override
  String get docCategory => 'Categoria';

  @override
  String get docContractEndLabel => 'Fine del contratto / Data di scadenza';

  @override
  String docDeleteMessage(String title) {
    return 'Il documento «$title» e il suo file verranno eliminati dalla cassaforte.';
  }

  @override
  String get docDeleteTitle => 'Eliminare il documento?';

  @override
  String get docDocxSaved => 'Documento salvato.';

  @override
  String get docDocxTextLevelText =>
      'Il testo modificato adotta la formattazione della prima sezione del paragrafo (run). Tabelle e immagini restano invariate, ma non sono modificabili. Prima di salvare, l\'app verifica il risultato leggendolo di nuovo.';

  @override
  String get docDocxTextLevelTitle => 'Livello di testo del documento Word';

  @override
  String get docDocxViewSubtitle =>
      'Vengono mostrati i paragrafi del documento. Tramite «Modifica testo» (icona matita in alto) si possono modificare i testi dei paragrafi; tabelle e immagini restano invariate, ma non sono modificabili.';

  @override
  String get docDocxViewTitle => 'Vista testuale del documento Word';

  @override
  String get docEditImage => 'Modifica immagine';

  @override
  String get docEditInEditorTooltip => 'Modifica nell\'editor';

  @override
  String get docEditMetadataTooltip => 'Modifica metadati';

  @override
  String get docEditText => 'Modifica testo';

  @override
  String get docEditWordText => 'Modifica testo Word';

  @override
  String get docEmptyDocument => '(Documento vuoto)';

  @override
  String get docEmptyParagraphHint =>
      'Paragrafo vuoto — qui è possibile inserire testo';

  @override
  String get docExportAsDocx => 'Esporta come DOCX';

  @override
  String get docExportAsMarkdown => 'Esporta come Markdown';

  @override
  String get docExportAsPdf => 'Esporta come PDF';

  @override
  String get docExportCancelled => 'Esportazione annullata.';

  @override
  String get docExportOperation => 'Esportazione';

  @override
  String docExportSaved(String fileName) {
    return 'Esportazione salvata: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'Esportazione in condivisione: $fileName';
  }

  @override
  String get docExportTooltip => 'Esporta';

  @override
  String get docFallbackTitle => 'Documento';

  @override
  String get docFileLoadFailed => 'Impossibile caricare il file';

  @override
  String get docFileReplaced => 'File sostituito';

  @override
  String docFileReplacedWithSize(String size) {
    return 'File sostituito: $size';
  }

  @override
  String get docFileSaved => 'File salvato.';

  @override
  String get docGuaranteeHint =>
      'Nota: la data di garanzia è un dato/stima personale. L\'app non conosce la situazione giuridica del tuo caso specifico — non è consulenza legale né una scadenza verificata.';

  @override
  String get docGuaranteeUntilLabel =>
      'La garanzia termina il (dato personale)';

  @override
  String get docImageCannotShow => 'Impossibile visualizzare l\'immagine';

  @override
  String get docImageFallbackTitle => 'Immagine';

  @override
  String get docImageMissing => 'Immagine mancante nella cartella dell\'app';

  @override
  String get docImageNotLoaded =>
      'Questa immagine non viene caricata (nessuna immagine di rete nell\'app).';

  @override
  String get docImportAnyFile =>
      'Importa un file qualsiasi (solo salvataggio/condivisione)';

  @override
  String get docImportFileLabel => 'Importa file (PDF/immagine/testo/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Il file non è un file di testo UTF-8 valido e non può essere modificato.';

  @override
  String get docInvalidUtf8View =>
      'Il file non è un file di testo UTF-8 valido e non può essere visualizzato.';

  @override
  String get docLinkCreateAction => 'Collega';

  @override
  String get docLinkCreateTitle => 'Crea collegamento';

  @override
  String get docLinkDeleteMessage =>
      'Il collegamento verrà rimosso. I documenti stessi restano nella cassaforte.';

  @override
  String get docLinkDeleteTitle => 'Eliminare il collegamento?';

  @override
  String get docLinkDeleteTooltip => 'Elimina collegamento';

  @override
  String get docLinkDeletedDocument => 'Documento eliminato';

  @override
  String get docLinkFab => 'Collegamento';

  @override
  String get docLinkKindLabel => 'Tipo';

  @override
  String get docLinkLabelHint => 'ad es. Supplemento n. 2';

  @override
  String get docLinkLabelOptional => 'Descrizione (facoltativo)';

  @override
  String get docLinkLoadFailed => 'Impossibile caricare i collegamenti';

  @override
  String get docLinkNoSecondDocument =>
      'Non esiste ancora un secondo documento nella cassaforte con cui collegare questo documento.';

  @override
  String get docLinkRelationCancellation => 'Disdetta';

  @override
  String get docLinkRelationInvoice => 'Fattura';

  @override
  String get docLinkRelationRelated => 'Altro riferimento';

  @override
  String get docLinkRelationSupplement => 'Supplemento / Integrazione';

  @override
  String get docLinkTargetLabel => 'Rimanda al documento';

  @override
  String get docLinksEmpty =>
      'Nessun collegamento finora.\nCollega questo documento ad es. con il suo supplemento, la disdetta associata o una fattura.';

  @override
  String get docLinksIncoming => 'È richiamato da';

  @override
  String get docLinksIntro =>
      'L\'albero genealogico mostra quali documenti sono collegati — ad es. contratto, supplemento, disdetta e fattura.';

  @override
  String get docLinksNotOpened =>
      'I collegamenti non vengono aperti — l\'app funziona interamente offline.';

  @override
  String get docLinksOutgoing => 'Rimanda a';

  @override
  String get docLinksTitle => 'Albero genealogico dei contratti';

  @override
  String get docLinksTooltip =>
      'Albero genealogico dei contratti (collegamenti)';

  @override
  String get docLoadFailed => 'Impossibile caricare il documento';

  @override
  String get docMimeTypeLabel => 'Tipo di file';

  @override
  String get docModifiedLabel => 'Ultima modifica';

  @override
  String get docNextPage => 'Pagina successiva';

  @override
  String get docNoChanges => 'Nessuna modifica.';

  @override
  String get docNoPreviewSubtitle =>
      'Il file è salvato nella cassaforte (con hash e dimensione) e può essere condiviso o aperto in un\'altra app tramite il menu di condivisione.';

  @override
  String get docNoPreviewTitle =>
      'Per questo tipo di file non esiste un\'anteprima';

  @override
  String get docNotFound => 'Documento non trovato.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Disdetta entro il: $deadline (fine del contratto: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Prima della fine del contratto, nell\'unità scelta.';

  @override
  String get docNoticePeriodLabel => 'Termine di preavviso';

  @override
  String get docOcrHelper =>
      'Incolla qui il testo del documento, in modo che la ricerca a testo completo possa trovarlo. Il riconoscimento automatico del testo (OCR) arriverà in una versione successiva — necessita di un modello incluso, perché l\'app non usa Internet per tali funzioni.';

  @override
  String get docOcrLabel => 'Testo riconosciuto (facoltativo)';

  @override
  String get docOpenInRichEditorTooltip => 'Apri nell\'editor rich text';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Pagina $pageString di $totalString';
  }

  @override
  String get docPageRenderFailed => 'Impossibile renderizzare la pagina';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragrafo $indexString';
  }

  @override
  String get docPrevPage => 'Pagina precedente';

  @override
  String get docPreview => 'Anteprima';

  @override
  String get docRawText => 'Testo grezzo';

  @override
  String get docReminderActivate => 'Attiva promemoria';

  @override
  String get docReminderSubtitle =>
      'Notifica locale prima della scadenza (predefinito 14 e 3 giorni prima, modificabile nelle Impostazioni). Con gli stessi anticipi vale anche per la data di garanzia legale e convenzionale.';

  @override
  String get docRichReadError => 'Impossibile leggere il documento rich text.';

  @override
  String get docShareOpenOtherApp => 'Condividi / apri in un\'altra app';

  @override
  String get docShow => 'Mostra';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Dimensione';

  @override
  String get docStatusActive => 'Attivo';

  @override
  String get docStatusArchived => 'Archiviato';

  @override
  String get docStatusCancelled => 'Disdetto';

  @override
  String get docStatusHelper =>
      'I documenti disdetti e archiviati non attivano più promemoria.';

  @override
  String get docTableAddColumn => 'Colonna';

  @override
  String get docTableAddRow => 'Riga';

  @override
  String get docTableApply => 'Applica';

  @override
  String get docTableCellHint => 'Cella';

  @override
  String get docTableEditTitle => 'Modifica tabella';

  @override
  String get docTableFirstRowHeader =>
      'La prima riga è la riga di intestazione';

  @override
  String get docTableHeaderHint => 'Intestazione';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Rimuovi colonna $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Rimuovi riga $indexString';
  }

  @override
  String get docTextHint => 'Testo del documento';

  @override
  String get docTitleLabel => 'Titolo *';

  @override
  String get docTitlePlain => 'Titolo';

  @override
  String get docUnknown => 'sconosciuto';

  @override
  String get docWarrantyUntilLabel => 'La garanzia termina il';

  @override
  String get done => 'Fatto';

  @override
  String get edit => 'Modifica';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString caratteri',
      one: '1 carattere',
    );
    return '$_temp0 · Viene sempre adottato ed esportato il testo completo.';
  }

  @override
  String get editorConvertNote =>
      'Il testo viene adottato per intero e salvato come nuovo documento rich text — l\'originale resta invariato.';

  @override
  String get editorDiscard => 'Scarta';

  @override
  String get editorDiscardBody =>
      'Il documento è stato modificato, ma non salvato.';

  @override
  String get editorDiscardTitle => 'Scartare le modifiche?';

  @override
  String get editorEditDocument => 'Modifica documento';

  @override
  String get editorEditTable => 'Modifica tabella';

  @override
  String get editorExportDocx => 'Esporta come DOCX';

  @override
  String get editorExportMarkdown => 'Esporta come Markdown';

  @override
  String get editorExportOp => 'Esportazione';

  @override
  String get editorExportPdf => 'Esporta come PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Esportazione salvata: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'Esportazione in condivisione: $fileName';
  }

  @override
  String get editorExportTooltip => 'Esporta';

  @override
  String get editorFontHuge => 'Molto grande';

  @override
  String get editorFontLarge => 'Grande';

  @override
  String get editorFontMonospace => 'Larghezza fissa';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Piccolo';

  @override
  String get editorImageMissing => 'Immagine mancante nella cartella dell\'app';

  @override
  String get editorImageNotDisplayable =>
      'Impossibile visualizzare l\'immagine';

  @override
  String get editorImageUnreadable => 'Impossibile leggere l\'immagine';

  @override
  String get editorInsertImage => 'Inserisci immagine';

  @override
  String get editorInsertTable => 'Inserisci tabella';

  @override
  String get editorKeepEditing => 'Continua a modificare';

  @override
  String get editorLinksOffline =>
      'I collegamenti non vengono aperti — l\'app funziona interamente offline.';

  @override
  String get editorLoadFailed => 'Impossibile caricare il documento';

  @override
  String get editorNewDocument => 'Nuovo documento';

  @override
  String get editorNotRichText =>
      'Questo documento non è un documento rich text o è stato eliminato.';

  @override
  String get editorNotUtf8 =>
      'Il file non è un file di testo UTF-8 valido e non può essere convertito.';

  @override
  String get editorOpenInEditor => 'Apri nell\'editor';

  @override
  String get editorPlaceholder => 'Scrivi il testo …';

  @override
  String get editorSaved => 'Documento salvato.';

  @override
  String get editorSaving => 'Salvataggio …';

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

    return 'Tabella $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Impossibile leggere la tabella';

  @override
  String get editorTitleLabel => 'Titolo';

  @override
  String get emergencyAllergiesLabel => 'Allergie / Intolleranze';

  @override
  String get emergencyBloodTypeLabel => 'Gruppo sanguigno';

  @override
  String get emergencyContact1Label =>
      'Contatto di emergenza 1 (nome, telefono)';

  @override
  String get emergencyContact2Label =>
      'Contatto di emergenza 2 (nome, telefono)';

  @override
  String get emergencyContactsOnlySubject =>
      'Scheda di emergenza — Solo contatti di emergenza';

  @override
  String get emergencyContactsOnlyText =>
      'Crea una scheda ridotta da condividere, contenente esclusivamente il nome e i due contatti di emergenza — nessun gruppo sanguigno, nessun farmaco, nessun dato assicurativo.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Esportazione: Solo contatti di emergenza';

  @override
  String get emergencyInsuranceLabel => 'Assicurazione sanitaria';

  @override
  String get emergencyMedicationsLabel => 'Farmaci';

  @override
  String get emergencyNameLabel => 'Nome';

  @override
  String get emergencyNotesLabel => 'Ulteriori note';

  @override
  String get emergencyPdfPreviewTab => 'Anteprima PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Numero di assicurato';

  @override
  String get emergencySaved => 'Scheda di emergenza salvata.';

  @override
  String get emergencySensitiveText =>
      'La scheda di emergenza contiene dati sanitari. Resta sul dispositivo — condividi il PDF solo consapevolmente con persone fidate.';

  @override
  String get emergencySensitiveTitle => 'Dati sensibili';

  @override
  String get emergencyShareContactsOnly =>
      'Condividi solo i contatti di emergenza come PDF';

  @override
  String get emergencySharePdfTooltip => 'Condividi PDF';

  @override
  String get emergencyTitle => 'Scheda di emergenza';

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

    return 'Il backup proviene da una versione più recente dell\'app (schema $backupVersionString, supportato: $supportedVersionString). Aggiorna prima l\'app.';
  }

  @override
  String get errCropEmpty => 'L\'area di ritaglio è vuota.';

  @override
  String get errDocxInvalidZip =>
      'Il file non è un DOCX valido (ZIP difettoso).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Il file non è un DOCX valido ($entry mancante).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Il paragrafo $indexString non esiste ($totalString paragrafi).';
  }

  @override
  String get errDocxUnreadable => 'Impossibile leggere il documento DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Convalida non riuscita: il numero di paragrafi è cambiato.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Convalida non riuscita: il paragrafo $indexString non è stato scritto correttamente.';
  }

  @override
  String get errElementOutsidePage =>
      'Un elemento si trova fuori dalla pagina.';

  @override
  String get errElementSizeInvalid =>
      'Un elemento non ha una dimensione valida.';

  @override
  String get errFontSizePositive =>
      'La dimensione del carattere deve essere maggiore di 0.';

  @override
  String get errHandoverNotSigned => 'Questa consegna non è firmata.';

  @override
  String get errImageAspectInvalid =>
      'Le proporzioni dell\'immagine non sono valide.';

  @override
  String get errImageUnreadable =>
      'Impossibile leggere l\'immagine (formato sconosciuto o difettoso).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Controllo di integrità non riuscito: $countString foto non corrispondono all\'hash salvato. Il verbale non verrà firmato.';
  }

  @override
  String get errLinkCycle =>
      'Questo collegamento creerebbe un ciclo nell\'albero genealogico dei contratti e viene quindi rifiutato.';

  @override
  String get errLinkDocumentsMissing =>
      'Entrambi i documenti del collegamento devono essere presenti nella cassaforte.';

  @override
  String get errLinkDuplicate => 'Questo collegamento esiste già.';

  @override
  String get errLinkSelfReference =>
      'Un documento non può rimandare a se stesso.';

  @override
  String get errLinkUnknownRelation => 'Tipo di collegamento sconosciuto.';

  @override
  String get errMergeMinTwo => 'Per l\'unione sono necessari almeno 2 PDF.';

  @override
  String get errNoPagesToMerge => 'Nessuna pagina da unire.';

  @override
  String get errNoRedactAreas => 'Nessuna area di oscuramento indicata.';

  @override
  String get errPageSizeInvalid => 'Il formato della pagina non è valido.';

  @override
  String get errPasswordTooShort =>
      'La password deve essere lunga almeno 10 caratteri.';

  @override
  String get errSelectArea => 'Seleziona almeno un\'area.';

  @override
  String get errSelectObjects => 'Seleziona almeno un oggetto.';

  @override
  String get errSignatureNameRequired => 'Inserisci un nome per la firma.';

  @override
  String get errVaultAuth => 'Password errata o file danneggiato.';

  @override
  String get errVaultChecksumMismatch =>
      'Il checksum del contenuto del backup non corrisponde.';

  @override
  String get errVaultContentDamaged => 'Il contenuto del backup è danneggiato.';

  @override
  String get errVaultFileTooShort =>
      'Il file è troppo corto per un backup .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'L\'intestazione del backup è danneggiata.';

  @override
  String get errVaultInvalidFile => 'Non è un file .utvault valido.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Versione del formato sconosciuta $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Procedura KDF sconosciuta: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Carriera e candidature';

  @override
  String get galleryAreaHousing => 'Abitare e consegna';

  @override
  String get galleryAreaLegal => 'Diritto e procure';

  @override
  String get galleryAreaMoney => 'Denaro e affari';

  @override
  String get galleryAreaMoving => 'Trasloco';

  @override
  String get galleryAreaOther => 'Altro';

  @override
  String get galleryAreaPrivate => 'Privato e celebrazioni';

  @override
  String get galleryAreaTerminations => 'Disdette';

  @override
  String get galleryAreaWork => 'Lavoro e organizzazione';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» verrà eliminato. Un PDF già salvato nella cassaforte resterà lì conservato.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Eliminare il documento?';

  @override
  String get galleryDeleteDocumentTooltip => 'Elimina documento';

  @override
  String get galleryDeleteDraftTitle => 'Eliminare la bozza?';

  @override
  String get galleryDeleteDraftTooltip => 'Elimina bozza';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» verrà rimosso. Le bozze salvate restano intatte, ma senza il pacchetto non potranno più essere aperte.';
  }

  @override
  String get galleryDeletePackageTitle => 'Eliminare il pacchetto?';

  @override
  String get galleryDeletePackageTooltip => 'Elimina pacchetto importato';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString design',
      one: '1 design',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Design: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Documento eliminato.';

  @override
  String get galleryHtmlTemplate => 'Modello HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF nella cassaforte';

  @override
  String get galleryImportRejected => 'Importazione rifiutata';

  @override
  String galleryImportSuccess(String title) {
    return 'Modello «$title» importato e verificato.';
  }

  @override
  String get galleryImportZip =>
      'Importa un pacchetto di modelli personalizzato (ZIP)';

  @override
  String get galleryImportedPackage => 'Pacchetto importato';

  @override
  String get galleryInVaultSuffix => ' · salvato nella cassaforte';

  @override
  String get galleryIntro =>
      'Scegli prima un design, poi compila il modulo — il testo sarà poi liberamente modificabile. Tutto resta offline su questo dispositivo. Le voci con badge HTML sono modelli del motore HTML locale (modulo, modifica diretta e modalità di stampa in bianco e nero).';

  @override
  String get galleryLoadError => 'Errore durante il caricamento';

  @override
  String get galleryLoadFailed => 'Impossibile caricare i modelli';

  @override
  String get galleryMyDocuments => 'I miei documenti';

  @override
  String get galleryMyHtmlDrafts => 'Le mie bozze HTML';

  @override
  String get galleryNoDocuments =>
      'Nessun documento finora. Scegli un modello qui sopra per creare il primo.';

  @override
  String get galleryTitle => 'Modelli e design';

  @override
  String get handoverAddressLabel => 'Indirizzo dell\'appartamento *';

  @override
  String get handoverAddressRequired => 'Inserisci l\'indirizzo';

  @override
  String get handoverClose => 'Chiudi';

  @override
  String get handoverCompareBanner =>
      'Il rapporto confronta stanze e difetti dell\'ingresso con questa uscita e compensa i costi di riparazione dei nuovi difetti con la cauzione (registro, area Cauzione).';

  @override
  String get handoverCompareFailed => 'Confronto non riuscito';

  @override
  String get handoverCompareNoMoveIn =>
      'Per questa consegna di uscita non è stata trovata alcuna consegna di ingresso (stesso trasloco o stesso indirizzo). Registra prima la consegna di ingresso.';

  @override
  String get handoverCompareSubtitle =>
      'Confronta ingresso e uscita, compensa i costi di riparazione con la cauzione (PDF)';

  @override
  String get handoverCompareTitle => 'Confronto + Cauzione';

  @override
  String get handoverDateLabel => 'Data della consegna';

  @override
  String handoverDeleteMessage(String address) {
    return 'La consegna «$address» verrà eliminata definitivamente con tutte le stanze, i difetti, le foto, le letture dei contatori e le chiavi. Questa operazione non può essere annullata.';
  }

  @override
  String get handoverDeleteTitle => 'Eliminare la consegna?';

  @override
  String get handoverDepositSubtitle =>
      'Importo, stato di pagamento/restituzione, scadenze personali e documenti collegati';

  @override
  String get handoverDeviationsText =>
      'Questi componenti non corrispondono più allo stato al momento della firma. Tocca un componente per passare a quel punto:';

  @override
  String get handoverDeviationsTitle => 'Divergenza trovata';

  @override
  String get handoverEditTitle => 'Modifica consegna';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nLe modifiche sono possibili solo come nuova versione.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Tipo, quantità, etichetta, consegnata sì/no';

  @override
  String get handoverLandlordLabel => 'Locatore';

  @override
  String get handoverLandlordSubtitle =>
      'Conferma unilaterale per la registrazione all\'ufficio anagrafe, precompilata dai dati del verbale (PDF)';

  @override
  String get handoverLandlordTitle => 'Conferma di residenza del locatore';

  @override
  String get handoverLedgerSubtitle =>
      'Registro locale — nessun account, nessun IBAN necessario';

  @override
  String get handoverLedgerTitle => 'Cauzione e affitto';

  @override
  String get handoverListEmpty =>
      'Nessuna consegna finora.\nCrea la tua prima consegna — stanze, contatori e chiavi vengono registrati passo dopo passo.';

  @override
  String get handoverListTitle => 'Consegne';

  @override
  String get handoverLockedText =>
      'Questa consegna non può più essere modificata. Per le correzioni crea una nuova versione.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Letture per contatore in tutte le consegne, con differenze di consumo e grafico';

  @override
  String get handoverMetersSubtitle =>
      'Elettricità, gas, acqua, riscaldamento — con controllo di plausibilità';

  @override
  String get handoverMoveIn => 'Ingresso';

  @override
  String get handoverMoveOut => 'Uscita';

  @override
  String get handoverNew => 'Consegna';

  @override
  String get handoverNewTitle => 'Nuova consegna';

  @override
  String get handoverNewVersionSubtitle =>
      'Copia tutti i contenuti in una nuova consegna modificabile; la vecchia versione resta invariata.';

  @override
  String get handoverNewVersionTitle => 'Crea nuova versione';

  @override
  String get handoverNoAddress => '(senza indirizzo)';

  @override
  String get handoverNoHandoverYet => 'Nessuna consegna presente finora.';

  @override
  String get handoverNoPreset => 'Nessun preset — stanze standard';

  @override
  String get handoverNotFound => 'Consegna non trovata.';

  @override
  String get handoverNotesLabel => 'Note';

  @override
  String get handoverOpenHtmlTemplate =>
      'Apri come modello HTML (con esportazione B/N)';

  @override
  String get handoverOpenStatus => 'aperta';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Attenzione: $countString foto non corrispondono all\'hash salvato o mancano.',
      one: 'Attenzione: 1 foto non corrisponde all\'hash salvato o manca.',
    );
    return '$_temp0 In questo stato il verbale non può essere considerato invariato.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Questa consegna è firmata e bloccata. Il modello crea un nuovo documento; l\'originale resta invariato.';

  @override
  String get handoverPdfRecheck => 'Verifica di nuovo';

  @override
  String get handoverPdfSubtitle =>
      'Crea, verifica e condividi (con catena di hash)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Verbale di consegna – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF del verbale';

  @override
  String get handoverPdfUnsignedBanner =>
      'Questa consegna non è ancora firmata. Il PDF mostra «non firmato» e nessuna catena di hash.';

  @override
  String get handoverPresetAdd => 'Preset';

  @override
  String get handoverPresetChooseHandover => 'Scegli consegna';

  @override
  String get handoverPresetCreate => 'Crea';

  @override
  String get handoverPresetCreateTitle => 'Crea preset';

  @override
  String handoverPresetCreated(String name) {
    return 'Preset «$name» creato.';
  }

  @override
  String get handoverPresetDefaultName => 'Preset';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Il preset «$name» verrà eliminato. Le consegne già create restano invariate.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Eliminare il preset?';

  @override
  String get handoverPresetEditTitle => 'Modifica preset';

  @override
  String get handoverPresetFromHandover => 'Crea da consegna';

  @override
  String get handoverPresetFromSubtitle =>
      'Adotta stanze e contatori di una consegna';

  @override
  String get handoverPresetHelper =>
      'Precompila stanze e contatori della nuova consegna';

  @override
  String get handoverPresetLabel => 'Preset appartamento (facoltativo)';

  @override
  String get handoverPresetManual => 'Crea manualmente';

  @override
  String get handoverPresetManualSubtitle => 'Inserisci nome e stanze';

  @override
  String get handoverPresetMetersKept =>
      'I contatori del preset vengono mantenuti. Il modo più semplice per modificare i contatori è «Crea da consegna».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString contatori',
      one: '1 contatore',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Preset: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Nome del preset';

  @override
  String get handoverPresetNameRequired => 'Inserisci un nome.';

  @override
  String get handoverPresetNameStarLabel => 'Nome *';

  @override
  String get handoverPresetNameTitle => 'Assegna un nome al preset';

  @override
  String get handoverPresetRoomsHint => 'Cucina\nBagno\nCorridoio';

  @override
  String get handoverPresetRoomsLabel => 'Stanze (una per riga)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stanze',
      one: '1 stanza',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Nessun preset finora.\nCrea un preset o creane uno da una consegna esistente — le nuove consegne verranno così precompilate con un tocco.';

  @override
  String get handoverPresetsTitle => 'Preset appartamento';

  @override
  String get handoverRoomsSubtitle =>
      'Controlla stanza per stanza, registra i difetti con foto';

  @override
  String get handoverSaving => 'Salvataggio …';

  @override
  String get handoverSignedLocked => 'Firmata e bloccata';

  @override
  String get handoverSignedStatus => 'firmata';

  @override
  String get handoverTenantLabel => 'Inquilino';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Inquilino: $tenant · Locatore: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Cronologia probatoria di tutti i difetti di questo appartamento, tra ingresso e uscita';

  @override
  String get handoverTitle => 'Consegna';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Divergenza trovata: i dati salvati non corrispondono più all\'hash del verbale. Per questa consegna non sono disponibili hash dei componenti (dati legacy), quindi il punto non può essere determinato con maggiore precisione.';

  @override
  String get handoverVerifyOperation => 'Verifica';

  @override
  String get handoverVerifySubtitle =>
      'Ricalcola e confronta catena di hash e hash delle foto';

  @override
  String get handoverVerifySuccess =>
      'Verifica riuscita: la catena di hash corrisponde.';

  @override
  String get handoverVerifyTitle => 'Verifica verbale';

  @override
  String get healthAuditFailedFallback => 'Impossibile eseguire la verifica.';

  @override
  String get healthDeleteAction => 'Elimina …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString file senza voce nel database verranno eliminati definitivamente:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nQuesta operazione non può essere annullata.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… e altri $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Elenca prima i file ed elimina solo dopo la conferma esplicita nella finestra di dialogo.';

  @override
  String get healthDeleteOrphansTitle => 'Eliminare i file orfani?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Elimina file orfani ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Elimina definitivamente';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file orfani eliminati.',
      one: '1 file orfano eliminato.',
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

    return '$deletedString eliminati, $failedString non è stato possibile eliminarli.';
  }

  @override
  String get healthNoResult => 'Nessun risultato di verifica disponibile.';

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

    return '$okString OK · $warningsString avviso/i · $errorsString errori. La verifica è di sola lettura e non modifica nulla.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Risultato complessivo: $label';
  }

  @override
  String get healthRepairNote =>
      'Solo su azione esplicita — la verifica stessa non ripara né elimina nulla.';

  @override
  String get healthRepairSection => 'Azioni di riparazione';

  @override
  String get healthRerunTooltip => 'Esegui di nuovo la verifica';

  @override
  String get healthRescheduleAction => 'Ripianifica';

  @override
  String get healthRescheduleFailedFallback =>
      'Impossibile ripianificare i promemoria. Riprova.';

  @override
  String get healthRescheduleSubtitle =>
      'Ripianifica tutti i promemoria dai dati attuali (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'I promemoria sono stati ripianificati. Nota: gli errori del plug-in di notifica vengono registrati internamente dalla sincronizzazione dei promemoria e non vengono propagati come eccezioni — un errore silenzioso del plug-in non può quindi essere mostrato singolarmente qui.';

  @override
  String get healthRescheduleTitle => 'Ripianifica promemoria';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Avviso';

  @override
  String get healthTitle => 'Verifica di integrità e protezione';

  @override
  String get htmlAddRow => 'Aggiungi riga';

  @override
  String get htmlBack => 'Indietro';

  @override
  String get htmlBlockDivider => 'Linea di separazione';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titolo $levelString';
  }

  @override
  String get htmlBlockList => 'Elenco';

  @override
  String get htmlBlockNotEditable =>
      'Questo tipo di blocco viene gestito nel modulo e qui può solo essere spostato o eliminato.';

  @override
  String get htmlBlockPageBreak => 'Interruzione di pagina';

  @override
  String get htmlBlockParagraph => 'Paragrafo';

  @override
  String get htmlBlockSignature => 'Firma';

  @override
  String get htmlBlockTable => 'Tabella';

  @override
  String get htmlBlocksStale =>
      'Il modulo è stato modificato. I blocchi qui sotto sono ancora allo stato precedente.';

  @override
  String get htmlBwDescription =>
      'Bianco e nero rigoroso: testo nero puro, superfici bianche (intestazioni di tabella grigio chiaro), linee nere — per una stampa pulita e la compilazione a mano.';

  @override
  String get htmlBwMode => 'Bianco e nero (stampa)';

  @override
  String get htmlChangeKindChanged => 'modificato';

  @override
  String get htmlChangeKindNew => 'nuovo';

  @override
  String get htmlChangeKindRemoved => 'rimosso';

  @override
  String get htmlClose => 'Chiudi';

  @override
  String get htmlColorDescription =>
      'Anteprima a colori come nel design del modello. Per le stampe su stampanti B/N conviene la modalità bianco e nero.';

  @override
  String get htmlColorMode => 'Colore';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Colonna $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Da completare';

  @override
  String get htmlCreate => 'Crea';

  @override
  String get htmlDateFormatHint => 'GG.MM.AAAA';

  @override
  String get htmlDeleteBlock => 'Elimina blocco';

  @override
  String get htmlDeleteRow => 'Elimina riga';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Blocco di testo $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Questa bozza differisce dal modello vuoto:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Modifiche rispetto al modello';

  @override
  String get htmlDirectHint =>
      'Tocca un blocco per modificarne il testo. I titoli possono essere convertiti in paragrafi e viceversa; i blocchi possono essere spostati, eliminati e inseriti di nuovo.';

  @override
  String get htmlDocumentTitleLabel => 'Titolo del documento';

  @override
  String get htmlDraftNotFound => 'Questa bozza non è stata trovata.';

  @override
  String get htmlDraftSaved => 'Bozza salvata.';

  @override
  String get htmlEditListTitle => 'Modifica elenco';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Modifica riga $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Modifica tabella';

  @override
  String get htmlEditTextTitle => 'Modifica testo';

  @override
  String get htmlExportAnyway => 'Esporta comunque';

  @override
  String get htmlInsertBlock => 'Inserisci blocco';

  @override
  String get htmlKindLabel => 'Tipo';

  @override
  String get htmlLegalHint =>
      'Aiuto alla formulazione di questa app — non è consulenza legale. Scadenze e requisiti formali derivano da contratto e legge.';

  @override
  String get htmlListHint => 'Un punto per riga';

  @override
  String htmlLoadFailed(String error) {
    return 'Impossibile caricare il modello.\n$error';
  }

  @override
  String get htmlMenuExport => 'Esporta PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Crea dossier di candidatura';

  @override
  String get htmlMenuPreview => 'Anteprima PDF';

  @override
  String get htmlMenuShare => 'Condividi PDF';

  @override
  String get htmlMenuVault => 'Salva PDF nella cassaforte';

  @override
  String get htmlModeDesign => 'Design e B/N';

  @override
  String get htmlModeDirect => 'Diretto';

  @override
  String get htmlModeForm => 'Modulo';

  @override
  String get htmlMoveDown => 'Sposta giù';

  @override
  String get htmlMoveUp => 'Sposta su';

  @override
  String get htmlNewHeading => 'Nuovo titolo';

  @override
  String get htmlNewParagraph => 'Nuovo paragrafo';

  @override
  String get htmlNoRows => 'Nessuna riga finora.';

  @override
  String get htmlNoSignatureHint =>
      'Nessuna firma salvata — verrà stampata una linea. Le firme si gestiscono nella cassaforte.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Questo modello è stato modificato dall\'ultimo salvataggio di questa bozza$versions. La bozza resta invariata — campi nuovi o modificati del modello potrebbero non essere visibili qui. Il salvataggio reimposta questo avviso.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (Bozza: versione $draftVersion, Modello: versione $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Scegli data';

  @override
  String get htmlPortfolioBuildTitle => 'Crea dossier di candidatura';

  @override
  String get htmlPortfolioBuilding => 'Creazione in corso …';

  @override
  String get htmlPortfolioCertificates => 'Certificati dalla cassaforte';

  @override
  String get htmlPortfolioCoverLetterLabel =>
      'Lettera di presentazione (bozza)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Copertina (bozza)';

  @override
  String get htmlPortfolioCreate => 'Crea dossier';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Il dossier si trova nella cassaforte ($pagesString pagine):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dossier di candidatura creato';

  @override
  String get htmlPortfolioImage => 'Immagine';

  @override
  String get htmlPortfolioIntro =>
      'Ordine: copertina, lettera di presentazione, questo CV, poi i certificati. I certificati vengono adottati come pagine PDF (il testo viene conservato) o come pagine immagine — altri formati (ad es. DOCX) non possono essere incorporati e non sono disponibili per la selezione.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Impossibile caricare la selezione.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Nessun documento PDF o immagine nella cassaforte.';

  @override
  String get htmlPortfolioNone => '— nessuno —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString pagine',
      one: '• $label — 1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNon adottati:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Il modello «$id» manca.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dossier di candidatura — $title';
  }

  @override
  String get htmlRegenerate => 'Rigenera';

  @override
  String get htmlRow => 'Riga';

  @override
  String get htmlSaveDraftTooltip => 'Salva bozza';

  @override
  String get htmlSignatureHint =>
      'Scegli una firma salvata o stampa una linea.';

  @override
  String get htmlSignatureLineOption => 'Linea (senza immagine della firma)';

  @override
  String get htmlStayHere => 'Resta qui';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Intestazione: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Il modello non è stato trovato.';

  @override
  String get htmlTemplateTitle => 'Modello';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Il modello «$id» non è più disponibile.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Note sul modello: $warnings';
  }

  @override
  String get htmlTextLabel => 'Testo';

  @override
  String get htmlUnderstood => 'Capito';

  @override
  String get htmlVaultSavedText =>
      'Il PDF si trova ora nella cassaforte e lì può essere ulteriormente elaborato con gli strumenti PDF (unisci, firma, gestisci pagine, oscura).';

  @override
  String get htmlVaultSavedTitle => 'Salvato nella cassaforte';

  @override
  String get htmlViewInVault => 'Visualizza nella cassaforte';

  @override
  String get imageApplyCrop => 'Applica ritaglio';

  @override
  String get imageClearStrokes => 'Cancella tratti';

  @override
  String get imageCrop => 'Ritaglia';

  @override
  String get imageDoneSave => 'Fatto — salva';

  @override
  String get imageDragHint => 'Disegna l\'area con il dito o il mouse.';

  @override
  String get imageDraw => 'Disegna';

  @override
  String get imageDrawHint =>
      'Disegna sull\'immagine con il dito o il mouse (rosso).';

  @override
  String get imageEditTitle => 'Modifica immagine';

  @override
  String get imageLoadFailed => 'Impossibile caricare l\'immagine';

  @override
  String get imageNoChanges => 'Nessuna modifica.';

  @override
  String get imageReplace => 'Sostituisci';

  @override
  String get imageReplaced => 'Immagine sostituita.';

  @override
  String get imageRotate => 'Ruota';

  @override
  String get imageSaveAsNew => 'Salva come nuovo file';

  @override
  String get imageSaveBody =>
      'Salvare come nuovo file crea un nuovo documento nella cassaforte e l\'originale resta invariato. Sostituire sovrascrive l\'originale in modo irreversibile.';

  @override
  String get imageSaveTitle => 'Salva immagine modificata';

  @override
  String get imageSavedAsNew => 'Salvato come nuovo documento.';

  @override
  String get imageSaving => 'Salvataggio …';

  @override
  String get imageStrokeLabel => 'Tratto:';

  @override
  String get imageStrokeMedium => 'Medio';

  @override
  String get imageStrokeThick => 'Spesso';

  @override
  String get imageStrokeThin => 'Sottile';

  @override
  String imageTitleEdited(String title) {
    return '$title (modificato)';
  }

  @override
  String get inventoryCsvExported => 'CSV esportato.';

  @override
  String get inventoryCsvTooltip => 'Esporta come CSV';

  @override
  String get inventoryExportCancelled => 'Esportazione annullata.';

  @override
  String get inventoryHtmlTooltip =>
      'Apri come modello HTML (inventario e checklist, stampa B/N)';

  @override
  String inventoryIntro(String title) {
    return 'Inventario di «$title» con valori stimati — per l\'assicurazione sulla casa o sul trasloco. I valori sono tue stime, non una valutazione.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oggetti',
      one: '1 oggetto',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'caricamento …';

  @override
  String get inventoryNoBoxes => 'Nessuno scatolone presente.';

  @override
  String get inventoryOverview => 'Panoramica';

  @override
  String get inventoryPdfPreview => 'Anteprima PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventario e checklist – $title';
  }

  @override
  String get inventoryTitle => 'Inventario assicurativo';

  @override
  String get keysAdd => 'Chiave';

  @override
  String get keysAddTitle => 'Aggiungi chiave';

  @override
  String get keysAllHandedOver =>
      'Tutte le chiavi sono contrassegnate come consegnate — nessuna manca per la consegna successiva.';

  @override
  String keysDeleteMessage(String type) {
    return 'La voce «$type» verrà eliminata.';
  }

  @override
  String get keysDeleteTitle => 'Eliminare la voce chiave?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Consegna successiva chiavi – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Documenta le chiavi mancanti (non consegnate) come consegna successiva (modello HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Documenta consegna successiva';

  @override
  String get keysEmpty => 'Nessuna chiave registrata finora.';

  @override
  String get keysHandedOver => 'consegnata';

  @override
  String get keysHandedOverLabel => 'Consegnata';

  @override
  String get keysLabelLabel => 'Etichetta';

  @override
  String get keysNoLabel => 'senza etichetta';

  @override
  String get keysNotHandedOver => 'non consegnata';

  @override
  String get keysQuantityLabel => 'Quantità';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Ricevuta chiavi – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Ricevuta precompilata per le chiavi consegnate (modello HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Crea ricevuta chiavi';

  @override
  String get keysTitle => 'Elenco chiavi';

  @override
  String get keysTypeLabel => 'Tipo di chiave';

  @override
  String get labelsDecreaseStartTooltip => 'Riduci posizione iniziale';

  @override
  String get labelsIncreaseStartTooltip => 'Aumenta posizione iniziale';

  @override
  String get labelsLayoutCompact => 'Compatto (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Layout:';

  @override
  String get labelsLayoutLarge => 'Grande (2 × 4)';

  @override
  String get labelsLayoutList => 'Elenco A4';

  @override
  String labelsLeftoverNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString etichette all\'inizio del primo foglio restano libere.',
      one: '1 etichetta all\'inizio del primo foglio resta libera.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Foglio residuo: la stampa inizia dall\'etichetta';

  @override
  String get labelsListLayoutNote =>
      'Nel layout elenco non ci sono posizioni fisse per le etichette — la posizione iniziale non viene applicata.';

  @override
  String get labelsNewSheetNote =>
      'Nuovo foglio: la stampa inizia dalla prima etichetta.';

  @override
  String get labelsNoneUnprinted =>
      'Nessuna etichetta non stampata. Disattiva l\'interruttore per stampare di nuovo tutte le etichette.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString di $totalString scatoloni sul foglio';
  }

  @override
  String get labelsOnlyUnprinted => 'Solo etichette non ancora stampate';

  @override
  String get labelsShareButton => 'Condividi';

  @override
  String get labelsShareSubject => 'Etichette QR';

  @override
  String get labelsSheetSaved => 'Foglio di etichette salvato.';

  @override
  String get labelsSheetShared => 'Il foglio di etichette è stato condiviso.';

  @override
  String get labelsTitle => 'Foglio di etichette QR';

  @override
  String get landlordAddressLabel => 'Indirizzo dell\'appartamento *';

  @override
  String landlordDocTitle(String address) {
    return 'Conferma di residenza del locatore $address';
  }

  @override
  String get landlordFillAll =>
      'Compila tutti i dati — l\'anteprima apparirà qui.';

  @override
  String get landlordLandlordLabel => 'Locatore / Fornitore dell\'alloggio *';

  @override
  String get landlordMoveInDateLabel => 'Data di ingresso';

  @override
  String get landlordSaveToVault => 'Salva nella cassaforte';

  @override
  String get landlordSavedToVault => 'PDF salvato nella cassaforte.';

  @override
  String get landlordSaving => 'Salvataggio in corso …';

  @override
  String get landlordTenantLabel => 'Persona che si trasferisce (inquilino) *';

  @override
  String get ledgerAdd => 'Voce';

  @override
  String get ledgerAmountLabel => 'Importo';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Data';

  @override
  String ledgerDeleteMessage(String title) {
    return 'La voce «$title» verrà eliminata.';
  }

  @override
  String get ledgerDeleteTitle => 'Eliminare la voce?';

  @override
  String get ledgerDeposit => 'Cauzione';

  @override
  String get ledgerEmpty =>
      'Nessuna voce. Registra qui cauzione e pagamenti dell\'affitto — compaiono nel verbale di consegna.';

  @override
  String get ledgerEntryTitle => 'Voce del registro';

  @override
  String get ledgerExpense => 'Spesa';

  @override
  String get ledgerIncoming => 'Entrata';

  @override
  String get ledgerInvalidAmount => 'Inserisci un importo valido.';

  @override
  String get ledgerLocalNote =>
      'Registro di cassa puramente locale per cauzione e affitto. Non avviene alcun pagamento e non è necessario alcun IBAN.';

  @override
  String get ledgerNoteLabel => 'Nota';

  @override
  String get ledgerRent => 'Affitto';

  @override
  String get ledgerTitleLabel => 'Descrizione *';

  @override
  String get legalBackupText =>
      'I backup sono crittografati con AES-256-GCM; la chiave viene derivata dalla password tramite PBKDF2 (210.000 iterazioni). Non esiste alcun recupero della password: password persa = backup perso.';

  @override
  String get legalBackupTitle => 'Backup e password';

  @override
  String get legalDeadlinesText =>
      'Tutte le scadenze (ad es. cambio di residenza all\'ufficio anagrafe, termini di preavviso, richiesta di inoltro della posta) sono valori indicativi non vincolanti. Le scadenze legali possono variare a seconda del luogo, del contratto e del caso specifico — verificale localmente e nel contratto. L\'app non fornisce consulenza legale.';

  @override
  String get legalDeadlinesTitle =>
      'Scadenze in checklist, documenti e abbonamenti';

  @override
  String get legalDepositRentText =>
      'Il registro di cauzione e affitto è una registrazione puramente privata e locale. Tramite l\'app non avviene alcun pagamento, non è richiesto alcun IBAN e non è integrato alcun servizio di pagamento.';

  @override
  String get legalDepositRentTitle => 'Cauzione e affitto';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma breve (su ogni PDF del verbale): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Verbale di consegna e firme';

  @override
  String get legalHashChainText =>
      'Ogni verbale firmato contiene una catena di hash SHA-256. Rende riconoscibili le modifiche successive ai dati registrati (verifica possibile nell\'app). Non impedisce le modifiche e non sostituisce procedure notarili o amministrative.';

  @override
  String get legalHashChainTitle => 'Catena di hash';

  @override
  String get legalInventoryText =>
      'I valori registrati nell\'inventario sono stime dell\'utente. Non sono una valutazione né una promessa di un assicuratore.';

  @override
  String get legalInventoryTitle => 'Inventario assicurativo e valori stimati';

  @override
  String get legalPrivacyText =>
      'UmzugTresor non raccoglie dati, non gestisce server, non integra SDK di terze parti e non dispone di autorizzazioni per Internet o lo stato della rete. Tutti i dati restano localmente sul dispositivo. Le esportazioni avvengono solo quando le salvi o le condividi attivamente tramite la finestra di dialogo di sistema. L\'informativa privacy completa è allegata al progetto in docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privacy';

  @override
  String get legalRedactionText =>
      'L\'oscuramento funziona su base raster: la pagina viene renderizzata come immagine, le aree selezionate vengono annerite come pixel e il risultato è un nuovo PDF senza livello di testo. Il contenuto oscurato non è presente nel risultato. L\'originale resta invariato sul dispositivo — controlla sempre il risultato prima di condividerlo e non condividere mai per errore l\'originale.';

  @override
  String get legalRedactionTitle => 'Oscuramento PDF';

  @override
  String get legalRemindersText =>
      'I promemoria vengono pianificati localmente con allarmi imprecisi (verso le 09:00). A seconda del produttore del dispositivo e dell\'ottimizzazione della batteria, possono arrivare in ritardo. Per le scadenze critiche imposta anche una sveglia personale.';

  @override
  String get legalRemindersTitle => 'Promemoria';

  @override
  String get legalTitle => 'Note legali e avvertenze';

  @override
  String get metersAdd => 'Contatore';

  @override
  String get metersAddTitle => 'Aggiungi lettura del contatore';

  @override
  String get metersCheckTitle => 'Verifica lettura del contatore';

  @override
  String get metersConfirmValue => 'Il valore è corretto — salva';

  @override
  String get metersCourseEmpty =>
      'Nessuna lettura dei contatori nelle consegne di questo appartamento finora.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Valore iniziale';

  @override
  String get metersCourseTitle => 'Andamento contatori';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Totale $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nuova lettura *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'La nuova lettura ($current) è INFERIORE alla vecchia lettura ($previous). È insolito e può indicare un errore di lettura o di inserimento.\n\nSalva solo se il valore è davvero corretto (ad es. sostituzione del contatore). L\'avviso confermato viene indicato nel verbale.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'La lettura del contatore per $type verrà eliminata.';
  }

  @override
  String get metersDeleteTitle => 'Eliminare la lettura del contatore?';

  @override
  String get metersEditTitle => 'Modifica lettura del contatore';

  @override
  String get metersEmpty => 'Nessuna lettura dei contatori registrata finora.';

  @override
  String get metersInvalidReading =>
      'Inserisci una nuova lettura del contatore valida.';

  @override
  String get metersNoPhoto => 'Nessuna foto';

  @override
  String get metersNumberLabel => 'Numero del contatore';

  @override
  String metersNumberSuffix(String number) {
    return 'N. $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Vecchia: $old · Nuova: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Foto';

  @override
  String get metersPhotoPresent => 'Foto presente';

  @override
  String get metersPreviousLabel => 'Vecchia lettura (facoltativo)';

  @override
  String get metersTitle => 'Letture dei contatori';

  @override
  String get metersTypeElectricity => 'Elettricità';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Riscaldamento';

  @override
  String get metersTypeLabel => 'Tipo di contatore';

  @override
  String get metersTypeOther => 'Altro';

  @override
  String get metersTypeWaterCold => 'Acqua fredda';

  @override
  String get metersTypeWaterWarm => 'Acqua calda';

  @override
  String get metersUnitLabel => 'Unità';

  @override
  String get metersWarningLine => '⚠ Avviso confermato';

  @override
  String get moneyEnterAmount => 'Inserisci un importo';

  @override
  String get moneyInvalidAmount => 'Importo non valido (ad es. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'L\'importo non può essere negativo';

  @override
  String get moreAboutText =>
      'Offline-first · nessun account · nessuna pubblicità · nessun tracciamento. Tutti i dati restano su questo dispositivo; l\'app usa Internet solo per il controllo degli aggiornamenti.';

  @override
  String get moreBackupSubtitle =>
      'Crea o ripristina un backup .utvault crittografato';

  @override
  String get moreLegalSubtitle => 'Note di responsabilità, scadenze, privacy';

  @override
  String get moreSearchSubtitle => 'Cerca in tutti i moduli (locale, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Aspetto, promemoria, importazione foto';

  @override
  String get moreStorageSubtitle =>
      'Visualizza uso dello spazio e controllo dei file';

  @override
  String get moreTemplatesSubtitle =>
      'CV, disdette, fattura e altro — scegli un design, compila, salva come PDF';

  @override
  String get moreTemplatesTitle => 'Modelli e CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nImporto: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Modifica';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'La pratica «$title» verrà eliminata definitivamente con le sue voci fotografiche.';
  }

  @override
  String get moveCaseDeleteTitle => 'Eliminare la pratica?';

  @override
  String get moveCaseDeleteTooltip => 'Elimina pratica';

  @override
  String get moveCaseFallbackTitle => 'Pratica';

  @override
  String get moveCaseLinkReceiptHint =>
      'Facoltativo: collega fattura/ricevuta d\'acquisto';

  @override
  String get moveCaseNoLink => 'Nessun collegamento';

  @override
  String get moveCaseNoReceiptLinked => 'Nessuna ricevuta collegata';

  @override
  String get moveCaseNotFound => 'Pratica non trovata.';

  @override
  String get moveCasePhotoImportFailed => 'Impossibile importare la foto';

  @override
  String get moveCasePhotoRemoveTooltip => 'Rimuovi foto';

  @override
  String get moveCasePhotosLoadFailed => 'Impossibile caricare le foto';

  @override
  String get moveCasePickReceiptTitle => 'Scegli ricevuta';

  @override
  String get moveCaseSectionPhotos => 'Foto';

  @override
  String get moveCaseSectionReceipt => 'Ricevuta d\'acquisto dalla cassaforte';

  @override
  String get moveCaseStatusClosed => 'chiusa';

  @override
  String get moveCaseStatusInProgress => 'in lavorazione';

  @override
  String get moveCaseStatusOpen => 'aperta';

  @override
  String get moveCaseStatusResolved => 'risolta';

  @override
  String get moveCaseTypeDamage => 'Danno';

  @override
  String get moveCaseTypeReturn => 'Reso';

  @override
  String get moveCaseVaultError => 'Impossibile caricare la cassaforte.';

  @override
  String get moveCaseVaultLoading => 'Caricamento della cassaforte …';

  @override
  String get moveCasesAddLabel => 'Pratica';

  @override
  String get moveCasesCreate => 'Crea';

  @override
  String get moveCasesCreateTitle => 'Crea pratica';

  @override
  String get moveCasesEmpty =>
      'Nessuna pratica finora. Registra qui resi e danni — con foto e ricevuta d\'acquisto dalla cassaforte.';

  @override
  String get moveCasesFieldAmount => 'Importo (facoltativo)';

  @override
  String get moveCasesFieldDescription => 'Descrizione';

  @override
  String get moveCasesFieldTitle => 'Titolo *';

  @override
  String get moveCasesTitle => 'Resi e danni';

  @override
  String get moveDetailBoxesSubtitle =>
      'Crea scatoloni, registra oggetti, gestisci gli stati';

  @override
  String get moveDetailBoxesTitle => 'Scatoloni';

  @override
  String get moveDetailCasesSubtitle =>
      'Pratiche con foto, stato e ricevuta d\'acquisto dalla cassaforte';

  @override
  String get moveDetailChecklistSubtitle =>
      'Checklist tedesca del trasloco con scadenze rispetto al giorno del trasloco';

  @override
  String get moveDetailCostsSubtitle =>
      'Costi del trasloco con barra di avanzamento del budget e ricevute';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Il trasloco «$title» verrà eliminato definitivamente con tutti gli scatoloni, oggetti, punti della checklist e costi.';
  }

  @override
  String get moveDetailDeleteTitle => 'Eliminare il trasloco?';

  @override
  String get moveDetailFindSubtitle =>
      'Cerca un oggetto — posizione, stanza di destinazione e stato a colpo d\'occhio';

  @override
  String get moveDetailFindTitle => 'Dov\'è …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Da: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Esporta l\'inventario con valori stimati come PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'Foglio A4 con segni di taglio come PDF';

  @override
  String get moveDetailMovingDayOpen => 'Giorno del trasloco aperto';

  @override
  String get moveDetailScanSubtitle =>
      'Scansiona l\'etichetta — lo scatolone si apre direttamente (offline)';

  @override
  String get moveDetailTitle => 'Trasloco';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Scatolone $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nSmontaggio: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Larghezza porta $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Inserisci un termine di ricerca — la ricerca avviene in scatoloni, oggetti e relative note (incl. larghezza porta, vano scale e smontaggio). Tutto offline.';

  @override
  String get moveFindFieldLabel => 'Cerca oggetto, stanza o nota';

  @override
  String get moveFindHintExample => 'ad es. trapano, cucina, vano scale';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Posizione: ';

  @override
  String get moveFindNoRoom => 'nessuna stanza di destinazione';

  @override
  String moveFindNotFound(String query) {
    return 'Nessun risultato per «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Stanza di destinazione $room';
  }

  @override
  String get moveFindSearchFailed => 'Impossibile eseguire la ricerca.';

  @override
  String moveFindStairs(String note) {
    return '\nVano scale/Accesso: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Stato: $status';
  }

  @override
  String get moveFindTitle => 'Dov\'è …?';

  @override
  String get moveFormBudgetLabel => 'Budget (facoltativo)';

  @override
  String get moveFormChecklistNote =>
      'Alla creazione, la checklist tedesca del trasloco con scadenze relative al giorno del trasloco viene creata automaticamente.';

  @override
  String get moveFormEditTitle => 'Modifica trasloco';

  @override
  String get moveFormInvalidAmount => 'Importo non valido';

  @override
  String get moveFormMovingDayLabel => 'Giorno del trasloco';

  @override
  String get moveFormMovingDayUnset =>
      'Non ancora impostato (le scadenze della checklist ne hanno bisogno)';

  @override
  String get moveFormNewAddress => 'Nuovo indirizzo';

  @override
  String get moveFormNewTitle => 'Nuovo trasloco';

  @override
  String get moveFormOldAddress => 'Vecchio indirizzo';

  @override
  String get moveFormSaving => 'Salvataggio …';

  @override
  String get moveFormTitleLabel => 'Titolo *';

  @override
  String get moveFormTitleRequired => 'Inserisci un titolo';

  @override
  String get moveListAddLabel => 'Trasloco';

  @override
  String get moveListEmpty =>
      'Nessun trasloco finora.\nCrea un trasloco — la checklist tedesca del trasloco verrà creata automaticamente con le scadenze.';

  @override
  String get moveListTitle => 'Traslochi';

  @override
  String moveListToAddress(String address) {
    return 'A: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Giorno del trasloco: $date';
  }

  @override
  String get moveMovingDayOpen => 'Giorno del trasloco ancora aperto';

  @override
  String get moveNotFound => 'Trasloco non trovato.';

  @override
  String get moveSectionStatus => 'Stato';

  @override
  String get moveStatusActive => 'Attivo';

  @override
  String get moveStatusArchived => 'Archiviato';

  @override
  String get moveStatusDone => 'Completato';

  @override
  String get moveStatusPlanning => 'In pianificazione';

  @override
  String get navHandover => 'Consegna';

  @override
  String get navMore => 'Altro';

  @override
  String get navMove => 'Trasloco';

  @override
  String get navStart => 'Home';

  @override
  String get navVault => 'Cassaforte';

  @override
  String get notifyChannelDescription =>
      'Promemoria per scadenze di disdetta e di scadenza (locali, senza server).';

  @override
  String get notifyChannelName => 'Promemoria scadenze';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Scadenza: $title';
  }

  @override
  String get notifyDepositBody =>
      'La scadenza autoimpostata per la restituzione della cauzione è arrivata — verifica lo stato.';

  @override
  String get notifyDepositTitle => 'Cauzione: restituzione dovuta';

  @override
  String get notifyExpiryBody =>
      'Il contratto/documento scadrà presto — verificalo ora.';

  @override
  String get notifyGuaranteeBody =>
      'La fine della garanzia inserita si avvicina — dato personale, non è consulenza legale.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garanzia (dato personale) in scadenza: $title';
  }

  @override
  String get notifyNoticeBody =>
      'L\'ultimo giorno utile per la disdetta si avvicina — verificalo ora.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Disdetta entro: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'La scadenza autoimpostata per il conteggio delle spese accessorie è arrivata — verifica lo stato.';

  @override
  String get notifyUtilitiesTitle => 'Conteggio spese accessorie: scadenza';

  @override
  String get notifyWarrantyBody =>
      'La garanzia registrata scade presto — verificala ora.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'Garanzia in scadenza: $title';
  }

  @override
  String get offlineNote =>
      'Tutto resta sul dispositivo — Internet solo per il controllo degli aggiornamenti, nessun account, nessuna pubblicità.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString giorni',
      one: '1 giorno',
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
      other: '$valueString mesi',
      one: '1 mese',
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
      other: '$valueString settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor non richiede account né cloud. Tutte le funzioni operano su questo dispositivo e tutti i dati restano qui. L\'app usa Internet solo per il controllo degli aggiornamenti — un piccolo file di versione, senza che alcun dato lasci il dispositivo.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Verbali di consegna con catena di hash e firme, scatoloni con etichette QR e scanner, checklist con scadenze — più la cassaforte per documenti, abbonamenti e scheda di emergenza.';

  @override
  String get onboardingPage2Title => 'Consegna, Trasloco, Cassaforte';

  @override
  String get onboardingPage3Text =>
      'Poiché nulla si trova in un cloud, proteggi tu stesso i tuoi dati: come file .utvault crittografato con la tua password. Password persa = backup perso. Crea regolarmente un backup in «Altro → Backup».';

  @override
  String get onboardingPage3Title => 'Il backup è compito tuo';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingStart => 'Inizia';

  @override
  String get onboardingWelcome => 'Benvenuto';

  @override
  String get pdfApply => 'Applica';

  @override
  String get pdfBackgroundLabel => 'Sfondo:';

  @override
  String get pdfBold => 'Grassetto';

  @override
  String get pdfColorBlack => 'Nero';

  @override
  String get pdfColorBlue => 'Blu';

  @override
  String get pdfColorChoose => 'Scegli colore';

  @override
  String get pdfColorFieldLabel => 'Colore';

  @override
  String get pdfColorGreen => 'Verde';

  @override
  String get pdfColorGrey => 'Grigio';

  @override
  String get pdfColorLabel => 'Colore:';

  @override
  String get pdfColorPicker => 'Selettore colore';

  @override
  String get pdfColorRed => 'Rosso';

  @override
  String get pdfColorSampled => 'Colore prelevato dalla pagina.';

  @override
  String get pdfColorWhite => 'Bianco';

  @override
  String get pdfColorYellow => 'Giallo';

  @override
  String get pdfContinueToPlacement => 'Continua al posizionamento';

  @override
  String get pdfCoverApplied =>
      'Area coperta (nuovo file di lavoro). Ora è possibile posizionare testo o un\'immagine in questo punto oppure esportare il risultato.';

  @override
  String get pdfCoverArea => 'Copri area';

  @override
  String get pdfCoverFailed => 'Copertura non riuscita';

  @override
  String get pdfCoverImageHere => 'Posiziona immagine qui';

  @override
  String get pdfCoverInfoBody =>
      'Il rettangolo viene dipinto con un colore. Il contenuto sottostante resta presente nel file e copiabile — per rimuoverlo definitivamente usa «Oscura davvero».';

  @override
  String get pdfCoverInfoTitle => 'Copri solo visivamente';

  @override
  String get pdfCoverPhotoHint =>
      'Nota: su foto o motivi la copertura può risultare visibile. Per tali punti «Oscura» è la scelta più pulita.';

  @override
  String get pdfCoverPlaceTextTitle => 'Posiziona testo in questo punto';

  @override
  String get pdfCoverTextHere => 'Posiziona testo qui';

  @override
  String get pdfDragAreaHint => 'Disegna l\'area con il dito o il mouse:';

  @override
  String get pdfDuplicate => 'Duplica';

  @override
  String get pdfEditAddTextBlock => 'Aggiungi blocco di testo';

  @override
  String get pdfEditAllHidden => 'Tutti gli elementi sono nascosti.';

  @override
  String get pdfEditApplyElements => 'Scrivi gli elementi sulla pagina';

  @override
  String get pdfEditApplyFailed => 'Applicazione non riuscita';

  @override
  String get pdfEditElementsHeading => 'Elementi (ordine di disegno):';

  @override
  String get pdfEditElementsMode => 'Elementi';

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
      other: '$countString elementi',
      one: '1 elemento',
    );
    return '$_temp0 scritti sulla pagina $pageString (nuovo file).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'Il carattere viene riprodotto il più fedelmente possibile. Il carattere originale è contenuto nel file solo parzialmente e non può essere riutilizzato esattamente.';

  @override
  String get pdfEditInfoBody =>
      '«Modifica riga»: tocca una riga di testo e sostituiscila visivamente — il testo originale resta presente nel file e può continuare a essere trovato e copiato; la rimozione definitiva è possibile solo tramite «Oscura». «Elementi»: posiziona nuovo testo, immagini e firme sulla pagina. La firma viene inserita come immagine — non è una firma digitale (crittografica).';

  @override
  String get pdfEditInfoTitle => 'Due modi su una pagina';

  @override
  String get pdfEditLineMode => 'Modifica riga';

  @override
  String get pdfEditLineReplaced =>
      'Riga sostituita (nuovo file). Il testo originale resta presente nel file e copiabile.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString righe di testo rilevate — tocca una riga.',
      one: '1 riga di testo rilevata — tocca una riga.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Un testo sostitutivo più lungo non viene mandato a capo automaticamente come in Word. Dopo la sostituzione verifica che tutto entri nella pagina.';

  @override
  String get pdfEditNewLineText => 'Nuovo testo della riga';

  @override
  String get pdfEditNoLineHere => 'Nessuna riga di testo in questo punto.';

  @override
  String get pdfEditNoTextLayer =>
      'Questa pagina non ha un livello di testo (scansione) — la modifica delle righe non è possibile, quella degli elementi sì.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Originale: $fontName → ridisegnato come $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Impossibile caricare la pagina';

  @override
  String get pdfEditReplaceAction => 'Sostituisci';

  @override
  String get pdfEditReplaceLineTitle => 'Sostituisci riga (visivamente)';

  @override
  String get pdfEditShowLines => 'Mostra righe rilevate';

  @override
  String get pdfEditTitle => 'Modifica pagina';

  @override
  String get pdfEditToggleVisibility => 'Mostra/nascondi';

  @override
  String get pdfEditUnknownFont => 'carattere sconosciuto';

  @override
  String get pdfEnterText => 'Inserisci un testo.';

  @override
  String get pdfExportCancelled => 'Esportazione annullata.';

  @override
  String get pdfExportCancelledShort => 'Annullata.';

  @override
  String get pdfExportCurrent => 'Esporta stato attuale';

  @override
  String get pdfExportCurrentSaved => 'Stato attuale salvato.';

  @override
  String get pdfExportCurrentShared => 'Lo stato attuale è stato condiviso.';

  @override
  String get pdfExportFileSaved => 'File salvato.';

  @override
  String get pdfExportFileShared => 'Il file è stato condiviso.';

  @override
  String get pdfExportNewPdfSaved => 'Nuovo PDF salvato.';

  @override
  String get pdfExportNewPdfShared => 'Il nuovo PDF è stato condiviso.';

  @override
  String get pdfExportPdfSaved => 'PDF salvato.';

  @override
  String get pdfExportPdfShared => 'Il PDF è stato condiviso.';

  @override
  String get pdfExportRedactedSaved => 'PDF oscurato salvato.';

  @override
  String get pdfExportRedactedShared => 'Il PDF oscurato è stato condiviso.';

  @override
  String get pdfExportResult => 'Esporta risultato';

  @override
  String get pdfExportResultInAppFolder =>
      'Il risultato si trova nella cartella dell\'app (esportazione annullata).';

  @override
  String get pdfExportStampedSaved => 'PDF timbrato salvato.';

  @override
  String get pdfExportStampedShared => 'Il PDF timbrato è stato condiviso.';

  @override
  String get pdfEyedropper => 'Contagocce';

  @override
  String get pdfImage => 'Immagine';

  @override
  String get pdfItalic => 'Corsivo';

  @override
  String get pdfLine => 'Linea';

  @override
  String get pdfLoadFailed => 'Impossibile leggere il PDF';

  @override
  String get pdfLock => 'Blocca';

  @override
  String get pdfMoveDown => 'Sposta giù';

  @override
  String get pdfMoveUp => 'Sposta su';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Pagina $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Annotazioni';

  @override
  String get pdfObjectsEmptyBody =>
      'Questo PDF non contiene annotazioni né campi modulo.';

  @override
  String get pdfObjectsEmptyTitle => 'Nessun oggetto presente';

  @override
  String get pdfObjectsFormFields => 'Campi modulo';

  @override
  String get pdfObjectsInfoBody =>
      'Gli oggetti rimossi sono davvero spariti nel risultato (nessuna copertura). I campi modulo non compaiono anche come annotazioni — la loro annotazione widget viene rimossa con il campo.';

  @override
  String get pdfObjectsInfoTitle => 'Annotazioni e campi modulo';

  @override
  String get pdfObjectsLoadFailed => 'Impossibile leggere gli oggetti';

  @override
  String get pdfObjectsRemoveConfirm => 'Rimuovi';

  @override
  String get pdfObjectsRemoveFailed => 'Rimozione non riuscita';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString oggetti verranno rimossi da una nuova copia di lavoro. L\'originale resta invariato.',
      one:
          '1 oggetto verrà rimosso da una nuova copia di lavoro. L\'originale resta invariato.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Rimuovi selezione ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Rimuovere gli oggetti?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString oggetti rimossi (nuovo file di lavoro). Esporta il risultato se tutto è a posto.',
      one:
          '1 oggetto rimosso (nuovo file di lavoro). Esporta il risultato se tutto è a posto.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Rimuovi oggetti';

  @override
  String get pdfObjectsUnnamed => '(senza nome)';

  @override
  String get pdfPageColon => 'Pagina:';

  @override
  String get pdfPageLoadFailed => 'Impossibile renderizzare la pagina';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Applica ordine';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString pagine verranno rimosse dalla copia di lavoro (l\'originale resta invariato).',
      one:
          '1 pagina verrà rimossa dalla copia di lavoro (l\'originale resta invariato).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Elimina selezione';

  @override
  String get pdfPagesDeleteTitle => 'Eliminare le pagine?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagine eliminate.',
      one: '1 pagina eliminata.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Eliminare, ordinare, ruotare e dividere le pagine funziona in modo strutturale — il testo delle pagine resta testo. Non è possibile modificare il testo esistente. L\'originale resta invariato; alla fine esporta il risultato.';

  @override
  String get pdfPagesInfoTitle => 'Il testo viene conservato';

  @override
  String get pdfPagesOrderApplied => 'Nuovo ordine adottato.';

  @override
  String get pdfPagesRotateFirst => 'Ruota (prima selezione)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString ruotata di 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagine selezionate.',
      one: '1 pagina selezionata.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Dividi alla selezione';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Intervallo pagine $startString–$endString salvato come file separato.';
  }

  @override
  String get pdfPagesSplitShared => 'L\'intervallo è stato condiviso.';

  @override
  String get pdfPagesTapToSelect => 'Tocca le pagine per selezionarle.';

  @override
  String get pdfPagesTitle => 'Gestisci pagine';

  @override
  String get pdfPick => 'Seleziona PDF';

  @override
  String pdfPickOther(String name) {
    return 'Seleziona un altro PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Posiziona immagine';

  @override
  String get pdfPlaceTextTitle => 'Posiziona testo';

  @override
  String get pdfPlacementApply => 'Posiziona ed esporta come nuovo PDF';

  @override
  String get pdfPlacementFailed => 'Posizionamento non riuscito';

  @override
  String get pdfPlacementHint =>
      'Trascina l\'elemento con il dito, ridimensionalo con la maniglia d\'angolo in basso a destra. L\'originale resta invariato — il risultato è un nuovo file.';

  @override
  String get pdfPlacementUnknownElement => 'Elemento sconosciuto.';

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

    return 'Posizione: $xString × $yString pt · Larghezza: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Copri il rettangolo con un colore, poi posiziona testo/immagine';

  @override
  String get pdfProCreatePdf => 'Crea PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Componi pagine vuote (testo, immagine, forme) e salva nella cassaforte';

  @override
  String get pdfProCurrentDate => 'Data attuale';

  @override
  String get pdfProEnterStampText => 'Inserisci prima un testo per il timbro.';

  @override
  String get pdfProFavorites => 'Preferiti';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Impossibile caricare i timbri preferiti';

  @override
  String get pdfProInfoBody =>
      'PDF Pro funziona in modo strutturale: il testo esistente viene conservato e resta copiabile. Limite onesto: il testo esistente può essere sostituito solo visivamente (copri e riscrivi) — il testo originale resta in tal caso presente nel file; la rimozione definitiva è possibile solo tramite l\'oscuramento raster. L\'originale resta sempre invariato.';

  @override
  String get pdfProInfoTitle => 'Modifica reale con livello di testo';

  @override
  String get pdfProManagePagesSubtitle =>
      'Elimina, riordina, ruota, dividi — con anteprima';

  @override
  String get pdfProManageSignatures => 'Gestisci firme salvate';

  @override
  String get pdfProManageSignaturesSubtitle => 'Crea, visualizza, elimina';

  @override
  String get pdfProObjectsSubtitle =>
      'Elenca ed elimina annotazioni e campi modulo';

  @override
  String get pdfProPageEditor => 'Modifica pagina (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Tocca una riga e sostituiscila — oppure posiziona testo, immagini e firme sulla pagina';

  @override
  String get pdfProPageNumbers => 'Numeri di pagina («Pagina X di Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pagine',
      one: '1 pagina',
    );
    return 'Seleziona un altro PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Foto o immagine da un file';

  @override
  String get pdfProPlaceSignature => 'Posiziona firma salvata';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Inserisci una firma riutilizzabile';

  @override
  String get pdfProPlaceStamp => 'Posiziona timbro';

  @override
  String get pdfProPlaceStampSubtitle => 'Testo in cornice, rosso o grigio';

  @override
  String get pdfProPlaceTextSubtitle => 'Testo libero con dimensione e colore';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Cerca testo, coprilo e riscrivilo — il testo originale resta presente nel file';

  @override
  String get pdfProSaveFavorite => 'Salva come preferito';

  @override
  String get pdfProStampAction => 'Timbra';

  @override
  String get pdfProStampAllTitle => 'Timbra su tutte le pagine';

  @override
  String get pdfProStampPages => 'Timbra numeri di pagina / data';

  @override
  String get pdfProStampPagesSubtitle =>
      'Su tutte le pagine, in basso al centro';

  @override
  String get pdfRectangle => 'Rettangolo';

  @override
  String get pdfReplaceAnyway => 'Sostituisci comunque';

  @override
  String get pdfReplaceApplyExport => 'Sostituisci ed esporta come nuovo PDF';

  @override
  String get pdfReplaceBgSampled => 'Colore di sfondo prelevato dalla pagina.';

  @override
  String get pdfReplaceCaseSensitive => 'Distingui maiuscole/minuscole';

  @override
  String get pdfReplaceEnterQuery => 'Inserisci un testo di ricerca.';

  @override
  String get pdfReplaceEnterReplacement => 'Inserisci un testo sostitutivo.';

  @override
  String get pdfReplaceFailed => 'Sostituzione non riuscita';

  @override
  String get pdfReplaceFontNote =>
      'Il carattere viene riprodotto il più fedelmente possibile. Il carattere originale è contenuto nel file solo parzialmente e non può essere riutilizzato esattamente. Un testo sostitutivo più lungo non viene mandato a capo automaticamente come in Word — dopo la sostituzione verifica che tutto entri nella pagina.';

  @override
  String get pdfReplaceFontSizePositive =>
      'La dimensione del carattere deve essere maggiore di 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString corrispondenze trovate. Tocca una corrispondenza evidenziata per sostituirla.',
      one:
          '1 corrispondenza trovata. Tocca una corrispondenza evidenziata per sostituirla.',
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
      other: '$countString corrispondenze in questa pagina',
      one: '1 corrispondenza in questa pagina',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Il nuovo testo viene scritto sul punto coperto. Il testo originale resta presente nel file e può continuare a essere trovato e copiato. Per rimuovere il testo definitivamente, usa «Oscura».';

  @override
  String get pdfReplaceInfoTitle => 'Sostituzione visiva';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Nessuna corrispondenza per «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Nessuna corrispondenza per «$query». Nota: la/le pagina/e $pages non hanno un livello di testo (scansione) — lì la ricerca non è possibile.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' La/le pagina/e $pages non hanno un livello di testo (scansione) e non sono state cercate.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nLa sostituzione potrebbe quindi risultare visibile nel documento. Sostituire comunque?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'La sostituzione potrebbe notarsi';

  @override
  String get pdfReplaceReplacementLabel => 'Testo sostitutivo';

  @override
  String get pdfReplaceSearchLabel => 'Testo di ricerca';

  @override
  String get pdfReplaceSelectHitFirst => 'Seleziona prima una corrispondenza.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Selezionato: «$text» (pagina $pageString';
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
  String get pdfReplaceTitle => 'Sostituisci testo (visivamente)';

  @override
  String get pdfSaveSafTooltip => 'Salva PDF (SAF)';

  @override
  String get pdfSaved => 'PDF salvato.';

  @override
  String get pdfSearchButton => 'Cerca';

  @override
  String get pdfSearchFailed => 'Ricerca non riuscita';

  @override
  String pdfSelectedElement(String label) {
    return 'Selezionato: $label';
  }

  @override
  String get pdfShareTooltip => 'Condividi PDF';

  @override
  String get pdfShared => 'Il PDF è stato condiviso.';

  @override
  String get pdfSignature => 'Firma';

  @override
  String get pdfSizePtLabel => 'Dimensione (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Dimensione: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Tocca la pagina …';

  @override
  String get pdfText => 'Testo';

  @override
  String get pdfTextColorLabel => 'Colore del testo:';

  @override
  String get pdfToolsCompress => 'Comprimi PDF';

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

    return 'Il risultato ($resultBytesString byte) non è più piccolo dell\'originale ($originalBytesString byte). Non è stato esportato nulla — l\'originale resta il file migliore.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Ricodifica le pagine come immagini — onestamente, con confronto delle dimensioni';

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

    return 'Compresso: da $originalBytesString a $resultBytesString byte.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Incorpora firma';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Posiziona liberamente sulla pagina una firma salvata o nuova (non è una firma qualificata)';

  @override
  String get pdfToolsHowBody =>
      'Le pagine vengono elaborate sul dispositivo come immagini. Il risultato è un nuovo PDF senza livello di testo (le pagine non sono ricercabili) e senza i metadati dell\'originale. L\'originale resta sempre invariato.';

  @override
  String get pdfToolsHowTitle => 'Come funzionano gli strumenti';

  @override
  String get pdfToolsMerge => 'Unisci PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Più PDF in un unico PDF nell\'ordine scelto';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Uniti: $countString PDF → nuovo file creato.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Posiziona testo, timbri e immagini, gestisci le pagine — il livello di testo viene conservato';

  @override
  String get pdfToolsProcessing =>
      'Elaborazione in corso — i PDF grandi richiedono un momento.';

  @override
  String get pdfToolsRedact => 'Oscura davvero (redazione)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Le aree vengono rimosse come pixel — non solo coperte';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Disegna le firme una volta e usale quante volte vuoi';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Seleziona almeno 2 PDF.';

  @override
  String get pdfToolsTitle => 'Strumenti PDF';

  @override
  String get pdfUnlock => 'Sblocca';

  @override
  String get redactApply => 'Applica';

  @override
  String get redactApplyExport => 'Oscura ed esporta come nuovo PDF';

  @override
  String get redactConfirmLabel => 'Oscura';

  @override
  String get redactConfirmMessage =>
      'Le aree contrassegnate verranno annerite in modo permanente come pixel su una copia raster della pagina. Il risultato è un nuovo PDF senza livello di testo; l\'originale resta invariato. Verifica il risultato prima di condividerlo.';

  @override
  String get redactConfirmTitle => 'Oscurare davvero?';

  @override
  String get redactDeleteProfileTooltip => 'Elimina profilo';

  @override
  String get redactDragHint => 'Disegna le aree con il dito o il mouse:';

  @override
  String get redactFailed => 'Oscuramento non riuscito';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aree',
      one: '1 area',
    );
    return 'Le aree attuali in questa pagina verranno sostituite dalle $_temp0 del profilo. I profili sono indipendenti dalla pagina (coordinate relative): su pagine con formato diverso le aree si trovano relativamente nella stessa posizione, ma potrebbero coprire contenuti diversi — verifica i contrassegni prima di oscurare.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Applicare il profilo «$name»?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Il profilo «$name» è danneggiato';
  }

  @override
  String get redactProfileDeleteFailed => 'Impossibile eliminare il profilo';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Eliminare davvero il profilo «$name»?';
  }

  @override
  String get redactProfileDeleteTitle => 'Eliminare il profilo?';

  @override
  String redactProfileEmpty(String name) {
    return 'Il profilo «$name» non ha aree.';
  }

  @override
  String get redactProfileNameLabel =>
      'Nome del profilo (ad es. Copia documento d\'identità)';

  @override
  String get redactProfileSaveFailed => 'Impossibile salvare il profilo';

  @override
  String get redactProfileSaveTitle => 'Salva profilo';

  @override
  String redactProfileSaved(String name) {
    return 'Profilo «$name» salvato.';
  }

  @override
  String get redactProfilesLoadFailed => 'Impossibile caricare i profili';

  @override
  String get redactProfilesNote =>
      'I profili sono indipendenti dalla pagina (coordinate relative). L\'applicazione sostituisce le aree della pagina attualmente selezionata — sempre solo dopo conferma.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aree',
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

    return 'Descrizione area $indexString';
  }

  @override
  String get redactRemoveRegion => 'Rimuovi area';

  @override
  String get redactSaveRegionsAsProfile => 'Salva aree come profilo';

  @override
  String get redactSavedProfiles => 'Profili salvati';

  @override
  String get redactTitle => 'Oscura davvero';

  @override
  String get redactVerifyButton => 'Verifica oscuramento (controllo)';

  @override
  String get redactVerifyCoveredTitle => 'Termini coperti nell\'originale:';

  @override
  String get redactVerifyFailed => 'Controllo di verifica non riuscito';

  @override
  String get redactVerifyImportant =>
      'Importante: il controllo esamina il livello di testo. Non può vedere ciò che resterebbe leggibile nell\'immagine stessa — confronta l\'elenco dei termini qui sopra con l\'immagine del risultato prima di condividerlo.';

  @override
  String get redactVerifyNoText =>
      'Sotto le aree oscurate non c\'era testo leggibile (ad es. scansione senza livello di testo) — il controllo del testo non ha potuto verificare alcun termine. Controlla tu stesso l\'immagine del risultato.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Coperto solo parzialmente — verifica nell\'immagine del risultato: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Tutti i termini coperti non sono più reperibili nel risultato.';

  @override
  String get redactVerifyRasterNote =>
      'Il risultato è un\'immagine raster senza livello di testo — i termini lì non sono ricercabili né copiabili.';

  @override
  String get redactVerifyTitle => 'Controllo di verifica dell\'oscuramento';

  @override
  String redactVerifyWarning(String terms) {
    return 'Avviso: questi termini sono stati ancora trovati nel risultato: $terms';
  }

  @override
  String get redactWhyBody =>
      'Una semplice copertura lascia il testo nel PDF — resta copiabile. Qui la pagina viene renderizzata come immagine e le aree vengono sostituite come pixel. Prezzo: il risultato è un PDF-immagine senza livello di testo e non ricercabile. L\'originale resta sempre invariato.';

  @override
  String get redactWhyTitle => 'Perché l\'oscuramento raster?';

  @override
  String get reminderAddButton => 'Aggiungi promemoria';

  @override
  String get reminderAnchorContractEnd => 'Fine del contratto';

  @override
  String get reminderAnchorFieldLabel => 'Punto di riferimento';

  @override
  String get reminderAnchorNoticeDay => 'Giorno di disdetta';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset prima di: $anchor → data di riferimento mancante';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset prima → promemoria il $date';
  }

  @override
  String get reminderValueFieldLabel => 'Valore';

  @override
  String get reminderWholeNumberError =>
      'Inserisci un numero intero di almeno 1.';

  @override
  String get roomsAdd => 'Stanza';

  @override
  String get roomsAddDefect => 'Aggiungi difetto';

  @override
  String get roomsAddTitle => 'Aggiungi stanza';

  @override
  String get roomsConditionDefect => 'Difetti';

  @override
  String get roomsConditionHeader => 'Stato';

  @override
  String roomsConditionLine(String condition) {
    return 'Stato: $condition';
  }

  @override
  String get roomsConditionOk => 'a posto';

  @override
  String get roomsConditionOpen => 'aperto';

  @override
  String get roomsConditionUninspected => 'non controllata';

  @override
  String get roomsDefectCostHelper =>
      'Per il conteggio della cauzione all\'uscita; vuoto = non quantificato.';

  @override
  String get roomsDefectCostInvalid => 'Importo non valido (ad es. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Costi di riparazione (facoltativo)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Il difetto «$title» verrà eliminato con tutte le foto.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Eliminare il difetto?';

  @override
  String get roomsDefectDeleteTooltip => 'Elimina difetto';

  @override
  String get roomsDefectDescLabel => 'Descrizione';

  @override
  String get roomsDefectEditTitle => 'Modifica difetto';

  @override
  String get roomsDefectTitleLabel => 'Descrizione *';

  @override
  String get roomsDefectsHeader => 'Difetti';

  @override
  String get roomsDeleteRoom => 'Elimina stanza';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'La stanza «$name» verrà eliminata con tutti i difetti e le foto.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Eliminare la stanza?';

  @override
  String get roomsEmpty => 'Nessuna stanza presente.';

  @override
  String get roomsNameLabel => 'Nome della stanza';

  @override
  String get roomsNoDefects => 'Nessun difetto in questa stanza.';

  @override
  String get roomsNotFound => 'Stanza non trovata.';

  @override
  String get roomsPhotoImportFailed => 'Impossibile importare la foto';

  @override
  String get roomsPhotosLoadFailed => 'Impossibile caricare le foto';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Costi di riparazione: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Costi di riparazione: non quantificati';

  @override
  String get roomsRoom => 'Stanza';

  @override
  String get roomsTitle => 'Stanze e difetti';

  @override
  String get save => 'Salva';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Questo scatolone non è stato trovato (scatolone $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Codice QR estraneo (non verrà eseguito):\n$code';
  }

  @override
  String get scanHint =>
      'Tieni l\'etichetta di uno scatolone nella cornice — lo scatolone si apre direttamente. Funziona completamente offline.';

  @override
  String get scanTitle => 'Scansiona codice QR';

  @override
  String get scanTorchTooltip => 'Torcia';

  @override
  String get search => 'Ricerca';

  @override
  String get searchBoxGone => 'Lo scatolone non esiste più.';

  @override
  String get searchBoxItems => 'Contenuto degli scatoloni';

  @override
  String get searchBoxes => 'Scatoloni';

  @override
  String get searchChecklist => 'Checklist';

  @override
  String get searchDocuments => 'Documenti';

  @override
  String get searchEmptyPrompt =>
      'Inserisci un termine per cercare in tutti i moduli.';

  @override
  String get searchEntryGone => 'La voce non esiste più.';

  @override
  String get searchFieldLabel => 'Cerca';

  @override
  String get searchHandovers => 'Consegne';

  @override
  String get searchHintExample =>
      'ad es. robot da cucina, contratto di affitto, cambio di residenza …';

  @override
  String get searchLedger => 'Movimenti';

  @override
  String get searchLocalNote =>
      'La ricerca avviene interamente su questo dispositivo (indice FTS5). Nessun dato viene inviato.';

  @override
  String get searchNoDetailPage =>
      'Per questo risultato non esiste una pagina di dettaglio.';

  @override
  String searchNoResults(String query) {
    return 'Nessun risultato per «$query».';
  }

  @override
  String get searchOther => 'Altro';

  @override
  String get searchSubscriptions => 'Abbonamenti e contratti';

  @override
  String get searchTaskGone => 'L\'attività non esiste più.';

  @override
  String get searchTemplateDrafts => 'Bozze di modelli';

  @override
  String get seedItemBroadcastFee => 'Trasferire il canone radiotelevisivo';

  @override
  String get seedItemCarInsurance =>
      'Reimmatricolare l\'auto (se presente), comunicare il nuovo indirizzo alle assicurazioni';

  @override
  String get seedItemDefrostFridge =>
      'Sbrinare il frigorifero, consumare i surgelati';

  @override
  String get seedItemDepositReturn =>
      'Monitorare la restituzione della cauzione del vecchio appartamento';

  @override
  String get seedItemDepositReturnDesc =>
      'Documentare nel registro cauzione della consegna.';

  @override
  String get seedItemHandoverProtocol =>
      'Verbale di consegna del vecchio e del nuovo appartamento con foto e firma';

  @override
  String get seedItemInternet =>
      'Trasferire o stipulare ex novo Internet/telefono';

  @override
  String get seedItemKeyHandoverDates =>
      'Concordare gli appuntamenti per la consegna delle chiavi (vecchio/nuovo)';

  @override
  String get seedItemLeaseSigned =>
      'Contratto di affitto del nuovo appartamento firmato, cauzione chiarita';

  @override
  String get seedItemMailForwarding =>
      'Attivare la richiesta di inoltro della posta';

  @override
  String get seedItemMeterPhotos =>
      'Fotografare le letture dei contatori del vecchio appartamento';

  @override
  String get seedItemMeterPhotosDesc =>
      'Meglio registrarle direttamente nel modulo Consegna.';

  @override
  String get seedItemMovers =>
      'Prenotare ditta di traslochi/trasporto o organizzare aiutanti';

  @override
  String get seedItemMovingDay =>
      'Giorno del trasloco: contare gli scatoloni, scansione QR durante carico/scarico';

  @override
  String get seedItemNamePlates =>
      'Targhette con nome su campanello/cassetta della posta, controllare l\'appartamento per difetti';

  @override
  String get seedItemNotifyAddress =>
      'Comunicare il nuovo indirizzo a datore di lavoro, cassa malattia, banca';

  @override
  String get seedItemPackingSupplies =>
      'Procurare scatoloni, materiale da imballaggio, etichette; fare ordine';

  @override
  String get seedItemRegistration =>
      'Cambio di residenza all\'ufficio anagrafe';

  @override
  String get seedItemRegistrationDesc =>
      'Scadenza abituale: 14 giorni dall\'ingresso — verificare localmente.';

  @override
  String get seedItemStandingOrders =>
      'Controllare ordini permanenti e abbonamenti per nuovo indirizzo/costi';

  @override
  String get seedItemTerminateOld =>
      'Disdire il vecchio appartamento entro i termini';

  @override
  String get seedItemTerminateOldDesc =>
      'Verificare la scadenza nel proprio contratto di affitto.';

  @override
  String get seedItemUnpackInventory =>
      'Tutti gli scatoloni disimballati? Esportare l\'inventario per l\'assicurazione sulla casa';

  @override
  String get seedItemUtilities =>
      'Elettricità/gas: disdetta vecchio, attivazione nuovo';

  @override
  String get seedItemUtilitiesDesc =>
      'Annotare le letture dei contatori il giorno della consegna (modulo Consegna).';

  @override
  String get seedKeyTypeBasement => 'Cantina';

  @override
  String get seedKeyTypeFlat => 'Appartamento';

  @override
  String get seedKeyTypeFrontDoor => 'Porta d\'ingresso';

  @override
  String get seedKeyTypeGarage => 'Garage';

  @override
  String get seedKeyTypeMailbox => 'Cassetta della posta';

  @override
  String get seedKeyTypeOther => 'Altro';

  @override
  String get seedRoomBalcony => 'Balcone/Terrazza';

  @override
  String get seedRoomBasement => 'Cantina';

  @override
  String get seedRoomBathroom => 'Bagno';

  @override
  String get seedRoomBedroom => 'Camera da letto';

  @override
  String get seedRoomGarage => 'Garage/Posto auto';

  @override
  String get seedRoomHallway => 'Corridoio';

  @override
  String get seedRoomKidsRoom => 'Camera dei bambini';

  @override
  String get seedRoomKitchen => 'Cucina';

  @override
  String get seedRoomLivingRoom => 'Soggiorno';

  @override
  String get seedRoomOffice => 'Ufficio';

  @override
  String get seedRoomStorage => 'Ripostiglio';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsBackupReminderSubtitle =>
      'Avviso se non è mai stato creato un backup o se l\'ultimo risale a più di 30 giorni fa.';

  @override
  String get settingsBackupReminderTitle =>
      'Promemoria backup nella schermata iniziale';

  @override
  String get settingsBrowserOpenFailed =>
      'Impossibile aprire il browser — visita manualmente l\'indirizzo qui sopra.';

  @override
  String get settingsCheckUpdates => 'Controlla aggiornamenti';

  @override
  String get settingsCopyDiagnostics => 'Copia informazioni diagnostiche';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copia negli appunti la versione dell\'app e le informazioni sul dispositivo. Nulla viene inviato automaticamente.';

  @override
  String get settingsDiagnosticsCopied => 'Informazioni diagnostiche copiate.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersione schema: $schemaString\nPiattaforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Blocca completamente il controllo degli aggiornamenti: non avviene alcun accesso a Internet — nemmeno con «Controlla aggiornamenti».';

  @override
  String get settingsForceOfflineTitle => 'Forza modalità offline';

  @override
  String get settingsInstalledVersion => 'Versione installata';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageHint =>
      'Lingua dell\'interfaccia dell\'app. «Lingua di sistema» adotta la lingua del dispositivo, se supportata, altrimenti l\'inglese.';

  @override
  String get settingsLanguageSystem => 'Lingua di sistema';

  @override
  String get settingsOpenReleasePage => 'Apri la pagina delle release';

  @override
  String get settingsReminderLeadEmpty =>
      'Inserisci almeno un anticipo valido.';

  @override
  String get settingsReminderLeadHelper =>
      'Ad es. «14,3» = 14 e 3 giorni prima della scadenza. Vengono usati allarmi imprecisi (nessuna sveglia esatta), i promemoria arrivano verso le 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Inserisci solo numeri interi separati da virgole — non salvato.';

  @override
  String get settingsReminderLeadLabel =>
      'Anticipo promemoria (giorni, separati da virgole)';

  @override
  String get settingsReminderLeadSaved => 'Anticipo salvato.';

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get settingsSectionDiagnostics => 'Diagnostica';

  @override
  String get settingsSectionPhotos => 'Foto';

  @override
  String get settingsSectionReminders => 'Promemoria';

  @override
  String get settingsSectionUpdates => 'Aggiornamenti';

  @override
  String get settingsStripExifSubtitle =>
      'Rimuove, tra l\'altro, le posizioni GPS dalle foto importate. Modificabile per ogni foto nella finestra di importazione.';

  @override
  String get settingsStripExifTitle =>
      'Rimuovi dati EXIF all\'importazione (predefinito)';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeSystem => 'Predefinito di sistema';

  @override
  String settingsUpdateAvailable(String version) {
    return 'È disponibile la versione $version';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'È disponibile la versione $version.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'Il controllo degli aggiornamenti è bloccato dalla modalità offline forzata.';

  @override
  String get settingsUpdateCheckFailed =>
      'Controllo al momento non possibile (nessuna rete o server non raggiungibile) — l\'app continua a funzionare normalmente offline.';

  @override
  String get settingsUpdateInfoText =>
      'L\'app funziona interamente offline. Solo il controllo degli aggiornamenti usa Internet: scarica un piccolo file di versione e confronta la versione — nessun dato del dispositivo viene inviato. Gli aggiornamenti li scarichi tu stesso dalla pagina delle release; l\'app non installa nulla da sola.';

  @override
  String get settingsUpdateUpToDate => 'Sei aggiornato all\'ultima versione.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Firma comunque';

  @override
  String get signBackToCheck => 'Torna alla verifica';

  @override
  String get signBothRequired =>
      'Sono necessarie entrambe le firme (firma correttamente, non limitarti a toccare).';

  @override
  String get signChooseTitle => 'Scegli firma';

  @override
  String get signClearSignature => 'Cancella firma';

  @override
  String get signConfirmMessage =>
      'Dopo la firma, il verbale viene bloccato e non può più essere modificato. La catena di hash viene congelata. Le correzioni saranno poi possibili solo come nuova versione.';

  @override
  String get signConfirmTitle => 'Firmare la consegna?';

  @override
  String signCreatedOn(String date) {
    return 'Creata il $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'La firma «$name» verrà eliminata con i suoi file. I PDF già creati restano invariati.';
  }

  @override
  String get signDeleteTitle => 'Eliminare la firma?';

  @override
  String get signDeleteTooltip => 'Elimina firma';

  @override
  String get signDeleted => 'Firma eliminata.';

  @override
  String get signDisclaimerShort =>
      'Le firme sono firme elettroniche semplici e non una firma elettronica qualificata ai sensi dell\'eIDAS. La catena di hash rende riconoscibili le modifiche successive.';

  @override
  String get signDisclaimerTime =>
      'Nota: gli orari provengono dall\'orologio del dispositivo e non sono a prova di manomissione. Le firme non sono una firma elettronica qualificata ai sensi dell\'eIDAS.';

  @override
  String get signDrawNew => 'Disegna nuova';

  @override
  String get signDrawNewEllipsis => 'Disegna nuova …';

  @override
  String get signDrawTitle => 'Disegna firma';

  @override
  String get signEmptyOrTooShort => 'La firma è vuota o troppo corta.';

  @override
  String get signEmptyText =>
      'Nessuna firma salvata finora.\nDisegna una firma e usala quante volte vuoi per incorporarla nei PDF.';

  @override
  String get signFileMissing => 'File mancante!';

  @override
  String get signImageNote =>
      'La firma viene inserita come immagine. Non è una firma digitale (crittografica).';

  @override
  String get signIncompleteText =>
      'Questi punti mancano ancora. Puoi ora tornare alla verifica oppure firmare comunque consapevolmente.';

  @override
  String get signIncompleteTitle => 'Il verbale è ancora incompleto';

  @override
  String get signInfoBody =>
      'Disegna una volta, posiziona sulle pagine PDF quante volte vuoi. Viene salvato solo il disegno del tratto (trasparente) — non è una firma elettronica qualificata ai sensi dell\'eIDAS.';

  @override
  String get signInfoTitle => 'A cosa servono le firme salvate?';

  @override
  String get signIntro =>
      'Entrambe le parti firmano direttamente sul dispositivo. Successivamente viene calcolata la catena di hash e la consegna viene bloccata.';

  @override
  String signLandlordSignature(String name) {
    return 'Firma del locatore ($name)';
  }

  @override
  String get signNameHint => 'ad es. Il mio nome';

  @override
  String get signNameLabel => 'Nome della firma';

  @override
  String get signNameRequired => 'Inserisci un nome per la firma.';

  @override
  String get signNavSubtitleSigned => 'Verifica firme e catena di hash';

  @override
  String get signNavSubtitleUnsigned =>
      'Inquilino e locatore firmano, congela la catena di hash';

  @override
  String get signNoneYetLong =>
      'Nessuna firma salvata finora — creane prima una in «Firme salvate».';

  @override
  String get signNoneYetShort =>
      'Nessuna firma salvata finora — creane prima una.';

  @override
  String get signNowButton => 'Firma ora e blocca';

  @override
  String get signPadLabel => 'Firma';

  @override
  String get signPlaceTitle => 'Posiziona firma';

  @override
  String get signRenderFailed => 'Impossibile renderizzare la firma.';

  @override
  String get signSaved => 'Firma salvata.';

  @override
  String get signSavedFile => 'Firma salvata (file SVG)';

  @override
  String get signSavedTitle => 'Firme salvate';

  @override
  String get signSignedSubtitle => 'Questa consegna è bloccata.';

  @override
  String get signSignedTitle => 'Firmata';

  @override
  String get signSigningButton => 'Firma in corso …';

  @override
  String get signSuccess => 'Consegna firmata e bloccata.';

  @override
  String signTenantSignature(String name) {
    return 'Firma dell\'inquilino ($name)';
  }

  @override
  String get signTitle => 'Firma';

  @override
  String get signUndoStroke => 'Annulla ultimo tratto';

  @override
  String get signViewTitle => 'Visualizza firme';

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
      other: '$charsString caratteri',
      one: '1 carattere',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString parole',
      one: '1 parola',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString righe',
      one: '1 riga',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 caratteri';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» verrà eliminato definitivamente.';
  }

  @override
  String get storageDeleteExportTitle => 'Eliminare l\'esportazione?';

  @override
  String get storageDeleteExportTooltip => 'Elimina esportazione';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» verrà eliminato definitivamente. Questa operazione non può essere annullata.';
  }

  @override
  String get storageDeleteFileTitle => 'Eliminare il file?';

  @override
  String get storageDeleteFileTooltip => 'Elimina file';

  @override
  String get storageEmptyReport => 'Nessun rapporto disponibile.';

  @override
  String get storageExportsSection => 'Esportazioni';

  @override
  String get storageHealthSubtitle =>
      'Controllo esteso: database, indice di ricerca, file, catene di hash, autorizzazioni, stato aggiornamenti e offline. Di sola lettura; riparazioni solo su azione esplicita.';

  @override
  String get storageIntegrityError => 'Integrità del database: ERRORE';

  @override
  String get storageIntegrityNote =>
      'Controllato con PRAGMA integrity_check. In caso di errori, ripristina un backup da un file integro.';

  @override
  String get storageIntegrityOk => 'Integrità del database: a posto';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file multimediali',
      one: '1 file multimediale',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Nessun file di esportazione presente.';

  @override
  String get storageNoOrphans => 'Nessun orfano trovato.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file senza riferimento',
      one: '1 file senza riferimento',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Questi file non sono più utilizzati da alcuna voce. L\'eliminazione è definitiva.';

  @override
  String get storageOrphansSection =>
      'File multimediali senza riferimento (orfani)';

  @override
  String get storageTitle => 'Spazio e integrità';

  @override
  String storageTotalSize(String size) {
    return 'Dimensione totale: $size';
  }

  @override
  String get subAddTitle => 'Aggiungi abbonamento';

  @override
  String get subAmountLabel => 'Importo';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mese)';
  }

  @override
  String get subBillingLabel => 'Fatturazione';

  @override
  String subCancelBySuffix(String date) {
    return '\nDisdici entro: $date';
  }

  @override
  String get subCycleHalfyearly => 'semestrale';

  @override
  String get subCycleMonthly => 'mensile';

  @override
  String get subCycleQuarterly => 'trimestrale';

  @override
  String get subCycleWeekly => 'settimanale';

  @override
  String get subCycleYearly => 'annuale';

  @override
  String get subDeadlinePassedSuffix => ' — scadenza superata!';

  @override
  String subDeleteMessage(String title) {
    return 'L\'abbonamento «$title» verrà eliminato.';
  }

  @override
  String get subDeleteTitle => 'Eliminare l\'abbonamento?';

  @override
  String get subEditTitle => 'Modifica abbonamento';

  @override
  String get subEmpty =>
      'Nessun abbonamento o contratto registrato.\nInserisci i tuoi contratti in corso per tenere sotto controllo costi mensili e annuali e termini di preavviso.';

  @override
  String get subFab => 'Abbonamento';

  @override
  String subMarkCancelledMessage(String title) {
    return 'L\'abbonamento «$title» verrà contrassegnato come disdetto e non conterà più nel carico mensile.';
  }

  @override
  String get subMarkCancelledTitle => 'Contrassegnare come disdetto?';

  @override
  String get subMarkCancelledTooltip => 'Contrassegna come disdetto';

  @override
  String get subMonthlyTotalTitle => 'Carico mensile di tutti gli abbonamenti';

  @override
  String get subNextRenewalLabel => 'Prossimo rinnovo / Fine del contratto';

  @override
  String get subNotFound => 'Abbonamento non trovato.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Disdetta entro il: $deadline (rinnovo: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Disdici entro» = rinnovo meno termine di preavviso.';

  @override
  String subPerYear(String amount) {
    return 'all\'anno: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Proiezione: $monthly al mese · $yearly all\'anno';
  }

  @override
  String get subProviderLabel => 'Fornitore';

  @override
  String subRenewalSuffix(String date) {
    return '\nRinnovo: $date';
  }

  @override
  String get subTitle => 'Abbonamenti e contratti';

  @override
  String get termAidCatAll => 'Tutti';

  @override
  String get termAidCatBehoerde => 'Autorità e documenti';

  @override
  String get termAidCatGeld => 'Denaro e cauzione';

  @override
  String get termAidCatUebergabe => 'Consegna';

  @override
  String get termAidCatUmzug => 'Trasloco e logistica';

  @override
  String get termAidCatVertrag => 'Contratto e disdetta';

  @override
  String get termAidDisclaimer =>
      'Breve orientamento quotidiano — non è consulenza legale.';

  @override
  String get termAidEntrySubtitle =>
      'Termini tecnici tedeschi tradotti e spiegati brevemente';

  @override
  String get termAidExplanationLabel => 'Spiegazione in tedesco';

  @override
  String get termAidGermanLabel => 'Termine tedesco';

  @override
  String get termAidIntro =>
      'Termini tecnici tedeschi relativi ad affitto e trasloco — tradotti e spiegati brevemente, per classificare correttamente lettere, contratti e documenti.';

  @override
  String get termAidNoResults => 'Nessun termine trovato.';

  @override
  String get termAidSearchHint => 'Cerca un termine …';

  @override
  String get termAidTitle => 'Aiuto terminologico tedesco';

  @override
  String tplAddEntry(String label) {
    return '$label: Aggiungi voce';
  }

  @override
  String get tplAddItem => 'Aggiungi voce';

  @override
  String get tplAlignCenter => 'Centrato';

  @override
  String get tplAlignLeft => 'Sinistra';

  @override
  String get tplApply => 'Applica';

  @override
  String get tplChangeDesign => 'Cambia design';

  @override
  String get tplChoosePhoto => 'Scegli foto';

  @override
  String get tplContinueToForm => 'Continua al modulo';

  @override
  String get tplContinueToText => 'Continua al testo';

  @override
  String get tplCreatePdf => 'Crea PDF';

  @override
  String get tplCustomRateHint => 'ad es. 8,5';

  @override
  String get tplCustomRateLabel => 'Aliquota personalizzata (in percento)';

  @override
  String get tplDesignIntro =>
      'Scegli prima un design. Potrai cambiarlo in seguito con gli stessi dati.';

  @override
  String get tplDocumentGone => 'Questo documento non esiste più.';

  @override
  String get tplDocumentNotFound => 'Documento non trovato';

  @override
  String get tplDocumentTextLabel =>
      'Testo del documento (liberamente modificabile)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Voce $numberString';
  }

  @override
  String get tplExport => 'Esporta';

  @override
  String get tplExportCancelled => 'Esportazione annullata.';

  @override
  String get tplFillAtLeastOneItem => 'Compila almeno una voce.';

  @override
  String tplFillField(String label) {
    return 'Compila «$label».';
  }

  @override
  String get tplFullTextNote =>
      'Nel PDF viene sempre adottato il testo completo.';

  @override
  String get tplItemDescription => 'Descrizione';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Voce $numberString';
  }

  @override
  String get tplItemQuantity => 'Quantità';

  @override
  String get tplItemUnitPrice => 'Prezzo unitario';

  @override
  String get tplItems => 'Voci';

  @override
  String get tplPdfSaved => 'PDF salvato.';

  @override
  String get tplPdfSavedToVault => 'PDF salvato nella cassaforte.';

  @override
  String get tplPdfShared => 'Il PDF è stato condiviso.';

  @override
  String get tplPhotoTaken => 'Foto adottata.';

  @override
  String get tplRemoveEntry => 'Rimuovi voce';

  @override
  String get tplRemoveItem => 'Rimuovi voce';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Campo obbligatorio mancante: $label';
  }

  @override
  String get tplReset => 'Reimposta';

  @override
  String get tplSaveToVault => 'Salva nella cassaforte';

  @override
  String get tplSaveToVaultAgain => 'Salva di nuovo nella cassaforte';

  @override
  String get tplSavedInVaultBanner => 'Questo PDF è salvato nella cassaforte.';

  @override
  String get tplShare => 'Condividi';

  @override
  String get tplSmallBusinessNote =>
      'Piccola impresa (§ 19 UStG): nessuna IVA.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Modulo';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Passaggio $stepString di $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Testo';

  @override
  String tplTotalsGross(String gross) {
    return 'Totale: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Netto $net · IVA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Colore accento/banda di intestazione';

  @override
  String get tplTypoBodyText => 'Testo corrente';

  @override
  String get tplTypoBodyWeight => 'Peso del testo';

  @override
  String get tplTypoCustomColorLabel =>
      'Colore personalizzato (esadecimale, ad es. 37474F)';

  @override
  String get tplTypoDefault => 'Predefinito';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — le modifiche vengono salvate con la bozza.';
  }

  @override
  String get tplTypoFontFamily => 'Famiglia di caratteri';

  @override
  String get tplTypoFontSizeTotal => 'Dimensione complessiva del carattere';

  @override
  String get tplTypoHeaderAlign => 'Allineamento intestazione';

  @override
  String get tplTypoHeadingLetterSpacing => 'Spaziatura lettere dei titoli';

  @override
  String get tplTypoHeadingWeight => 'Peso dei titoli';

  @override
  String get tplTypoHeadings => 'Titoli';

  @override
  String get tplTypoLineSpacing => 'Interlinea';

  @override
  String get tplTypoOverflowWarning =>
      'Nota: la dimensione scelta è molto grande. Sezioni lunghe possono quindi fluire su ulteriori pagine o traboccare in layout fissi (barra laterale/banda di intestazione) — l\'anteprima mostra il risultato invariato.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Colore del testo';

  @override
  String get tplTypography => 'Tipografia';

  @override
  String get tplWeightBold => 'Grassetto';

  @override
  String get tplWeightLight => 'Leggero';

  @override
  String get tplWeightMedium => 'Medio';

  @override
  String get tplWeightRegular => 'Normale';

  @override
  String get tplWeightThin => 'Sottile';

  @override
  String get unitDays => 'Giorni';

  @override
  String get unitMonths => 'Mesi';

  @override
  String get unitWeeks => 'Settimane';

  @override
  String get vaultCategoryContract => 'Contratto';

  @override
  String get vaultCategoryIdCopy => 'Documento d\'identità/Copia';

  @override
  String get vaultCategoryInsurance => 'Assicurazione';

  @override
  String get vaultCategoryInvoice => 'Fattura';

  @override
  String get vaultCategoryOther => 'Altro';

  @override
  String get vaultCategoryWarranty => 'Garanzia';

  @override
  String get vaultCreateImportFile => 'Importa file';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Inserisci un file esistente (PDF, immagine, testo …) nella cassaforte';

  @override
  String get vaultCreateNewTextDoc => 'Nuovo documento di testo';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Scrivi nell\'editor — con formattazione, tabelle e immagini, modificabile in qualsiasi momento';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · disdici entro il $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · termina il $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · promemoria attivo';

  @override
  String get vaultDocumentFab => 'Documento';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Dati di emergenza come PDF stampabile';

  @override
  String get vaultEmptyCategory => 'Nessun documento in questa categoria.';

  @override
  String get vaultEmptyDocuments =>
      'Nessun documento nella cassaforte finora.\nI documenti vengono importati tramite selezione file e restano sul dispositivo.';

  @override
  String get vaultFilterAll => 'Tutti';

  @override
  String get vaultNotes => 'Note';

  @override
  String get vaultNotificationsNotAllowed =>
      'Le notifiche non sono consentite — la scadenza resta visibile nell\'app, ma non arriverà alcun promemoria.';

  @override
  String get vaultPdfToolsTile => 'Strumenti PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Unisci, comprimi, incorpora firma, oscura davvero';

  @override
  String get vaultSaving => 'Salvataggio …';

  @override
  String get vaultShare => 'Condividi';

  @override
  String get vaultStatus => 'Stato';

  @override
  String get vaultSubsTileSubtitle =>
      'Costi mensili/annuali e termini di preavviso';

  @override
  String get vaultTitle => 'Cassaforte e scadenze';

  @override
  String get vaultTitleRequired => 'Inserisci un titolo';

  @override
  String get vaultUnitLabel => 'Unità';

  @override
  String get csvAddColumn => 'Aggiungi colonna';

  @override
  String get csvAddRow => 'Aggiungi riga';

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

    return 'Cella $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Elimina colonna';

  @override
  String get csvDeleteRow => 'Elimina riga';

  @override
  String get csvEditorTitle => 'Editor di tabelle';

  @override
  String get csvExportCsv => 'Esporta come CSV';

  @override
  String get csvExportPdf => 'Esporta come PDF';

  @override
  String get csvFilterHint => 'Filtro (filtra righe)';

  @override
  String get csvFormulaHint =>
      'Nota: i contenuti che iniziano con =, +, - o @ vengono neutralizzati come testo durante l\'esportazione.';

  @override
  String get csvFormulaWarning =>
      'Alcune celle iniziano con =, +, - o @. Durante il salvataggio e l\'esportazione, vengono neutralizzate come testo in modo che i programmi per fogli di calcolo non le eseguano come formule.';

  @override
  String get csvFormulaWarningTitle => 'Protezione formule attiva';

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

    return 'Delimitatore: $delimiter · Codifica: $encoding · $rowsString righe · $colsString colonne';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'L\'anteprima è limitata alle prime $countString righe.';
  }

  @override
  String get csvSortAsc => 'Ordine crescente';

  @override
  String get csvSortDesc => 'Ordine decrescente';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'La tabella ha $cellsString celle — l\'editor supporta al massimo $maxString celle.';
  }

  @override
  String get docEditRaw => 'Modifica testo grezzo';

  @override
  String get docFind => 'Trova';

  @override
  String get docFindHint => 'Testo da cercare';

  @override
  String get docFindNext => 'Successivo';

  @override
  String get docFindPrevious => 'Precedente';

  @override
  String get docNoMatches => 'Nessuna corrispondenza';

  @override
  String get docReplace => 'Sostituisci';

  @override
  String get docReplaceAll => 'Sostituisci tutto';

  @override
  String get docReplaceHint => 'Sostituzione';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString sostituzioni effettuate.';
  }

  @override
  String get docxStructExportDocx => 'Esporta come DOCX';

  @override
  String get docxStructExportPdf => 'Esporta come PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titolo $levelString';
  }

  @override
  String get docxStructHint =>
      'Tocca un blocco per modificarne il testo. La formattazione e le immagini vengono conservate.';

  @override
  String get docxStructListItem => 'Elemento di elenco';

  @override
  String get docxStructParagraph => 'Paragrafo';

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

    return 'Tabella ($rowsString righe, $colsString colonne)';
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

    return 'Cella $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Editor di struttura';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Il documento ha $paragraphsString paragrafi — l\'editor di struttura supporta al massimo $maxString paragrafi.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Il file CSV contiene una virgoletta non chiusa.';

  @override
  String get errTextOddUtf16Length =>
      'Il file di testo è danneggiato (numero dispari di byte per UTF-16).';

  @override
  String get errZipEntryTooLarge => 'Una voce dell\'archivio è troppo grande.';

  @override
  String get errZipInvalid => 'L\'archivio non è un ZIP valido.';

  @override
  String get errZipSuspiciousRatio =>
      'L\'archivio ha un rapporto di compressione sospetto ed è stato rifiutato.';

  @override
  String get errZipTooLarge => 'L\'archivio è complessivamente troppo grande.';

  @override
  String get errZipTooManyEntries => 'L\'archivio contiene troppe voci.';

  @override
  String get errZipUnsafeName =>
      'L\'archivio contiene un nome file non sicuro ed è stato rifiutato.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Codifica: $encoding · Fine riga: $lineEnding · Versione $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importato';

  @override
  String get extDocLegacyFormat =>
      'Questo formato legacy (.doc/.odt) può solo essere archiviato e condiviso. Per modificarlo, convertilo prima in un formato moderno (ad es. DOCX).';

  @override
  String get extDocLegacyTitle => 'Formato legacy — solo visualizzazione';

  @override
  String get extDocOpenEditor => 'Apri nell\'editor (codifica preservata)';

  @override
  String get extDocProvenanceTitle => 'Origine';

  @override
  String get extDocReadFailed => 'Impossibile leggere il file.';

  @override
  String get extDocRedo => 'Ripeti';

  @override
  String get extDocSaveBackFailed =>
      'Il salvataggio nell\'originale non è riuscito — è stata salvata la copia nella cassaforte.';

  @override
  String get extDocSaveBackNoGrant =>
      'Nessun permesso di scrittura per l\'originale — è stata salvata la copia nella cassaforte.';

  @override
  String get extDocSaveToOriginal => 'Salva nell\'originale';

  @override
  String get extDocSavedToOriginal =>
      'Salvato nell\'originale e nella cassaforte.';

  @override
  String get extDocTooLarge => 'Il file è troppo grande per essere aperto.';

  @override
  String get extDocTooLargeForEditor =>
      'Il file è troppo grande per l\'editor.';

  @override
  String get extDocUndo => 'Annulla';

  @override
  String get extDocUnsupported =>
      'Questo formato può solo essere archiviato e condiviso.';

  @override
  String get extDocVersionLabel => 'Versione';
}
