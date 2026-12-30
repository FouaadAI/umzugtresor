// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get add => 'Ajouter';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Pour $countString remise(s), aucun hachage de composant n\'est disponible (données anciennes) — seul le résultat global de la chaîne s\'applique dans ce cas.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Composant(s) divergent(s) : $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Remise $label ($id) : la chaîne NE correspond PAS.';
  }

  @override
  String get auditChainNone =>
      'Aucune remise signée disponible — rien à vérifier.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Toutes les $totalString remise(s) signée(s) vérifiées (le hachage de la chaîne et, lorsqu\'ils sont disponibles, les hachages des composants correspondent).';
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

    return '$okString sur $totalString remise(s) signée(s) vérifiées, $failuresString avec divergence/erreur. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString remise(s) signée(s) disponible(s), mais la vérification n\'était pas disponible dans ce contexte.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Remise $id : échec de la vérification ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'La vérification d\'intégrité n\'a pas pu être exécutée ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' En outre $countString violation(s) de clé étrangère (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check n\'a retourné aucun résultat.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check : « ok » (littéralement). PRAGMA foreign_key_check : aucune violation. Version du schéma $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Veuillez restaurer une sauvegarde à partir d\'un fichier intact.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check a signalé : $violations';
  }

  @override
  String get auditFilesClean =>
      'Aucun fichier orphelin et aucun fichier manquant.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString entrée(s) de la base de données sans fichier (manquant) : $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fichier(s) orphelin(s) sans entrée dans la base de données. ';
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

    return '$onDiskString fichier(s) dans le dossier multimédia, $referencedString chemins référencés, $thumbnailsString miniature(s) (dérivée(s), sans référence propre). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ligne(s) d\'index renvoient à des enregistrements qui n\'existent plus (résultats de recherche obsolètes possibles).';
  }

  @override
  String get auditFtsIntegrityError =>
      'La commande FTS5 « integrity-check » a signalé une erreur.';

  @override
  String get auditFtsIntegrityOk =>
      'La commande FTS5 « integrity-check » s\'est exécutée avec succès (structure interne de l\'index en ordre).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'La commande FTS5 « integrity-check » n\'est pas prise en charge par la version de SQLite intégrée — c\'est la comparaison des références ci-dessous qui a été vérifiée à la place.';

  @override
  String get auditFtsMissing =>
      'La table FTS5 « search_index » n\'existe pas — la recherche en texte intégral bascule sur la recherche LIKE, plus lente.';

  @override
  String get auditFtsNoDangling =>
      'Aucune ligne d\'index ne renvoie à des enregistrements supprimés.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Lignes d\'index : $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Tous les $totalString fichiers avec un hachage enregistré ont été vérifiés (aucune réduction par échantillonnage nécessaire).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fichier(s) ne correspondent PAS au hachage enregistré ou sont manquants : $list';
  }

  @override
  String get auditHashesNone =>
      'Aucun fichier avec un SHA-256 enregistré — rien à vérifier.';

  @override
  String get auditHashesOkSuffix => 'Tous les hachages vérifiés correspondent.';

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

    return 'Échantillon de $checkedString fichiers (sur $totalString fichiers avec un hachage enregistré ; limité à $limitString pour des raisons de performance, sélection dans l\'ordre des chemins — les $restString fichiers restants ne faisaient pas partie de l\'échantillon).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label : $reason)';
  }

  @override
  String get auditOfflineForced =>
      '« Forcer le mode hors ligne » est ACTIVÉ : la vérification des mises à jour est complètement bloquée, aucun accès à Internet n\'a lieu.';

  @override
  String get auditOfflineNotForced =>
      '« Forcer le mode hors ligne » est DÉSACTIVÉ : la seule utilisation du réseau par l\'application reste la vérification facultative des mises à jour ; toutes les fonctions fonctionnent hors ligne.';

  @override
  String get auditPermBootPurpose =>
      'Replanifier les rappels après le redémarrage de l\'appareil.';

  @override
  String get auditPermCameraPurpose => 'Scan QR et photos dans l\'application.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString autorisations sont déclarées dans le manifeste. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Uniquement pour la vérification des mises à jour (petit fichier de version).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name : $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Non vérifiable individuellement à l\'exécution (aucun mécanisme disponible) — uniquement déclaré.';

  @override
  String get auditPermNotificationsPurpose => 'Rappels locaux des échéances.';

  @override
  String get auditPermRuntimeDenied => 'État à l\'exécution : NON accordée.';

  @override
  String get auditPermRuntimeGranted => 'État à l\'exécution : accordée.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'État à l\'exécution non interrogeable ici.';

  @override
  String get auditPermRuntimeUnknown => 'État à l\'exécution indéterminable.';

  @override
  String get auditPermVibratePurpose => 'Vibration lors des notifications.';

  @override
  String get auditReasonHashDiffers => 'Le hachage diffère';

  @override
  String get auditReasonMissing => 'Fichier manquant';

  @override
  String get auditReasonUnreadable => 'illisible';

  @override
  String get auditSourceDefectPhoto => 'Photo de défaut';

  @override
  String get auditSourceMeterPhoto => 'Photo de compteur';

  @override
  String get auditSourceMoveCasePhoto => 'Photo de retour/dommage';

  @override
  String get auditSourceSignature => 'Signature enregistrée (SVG)';

  @override
  String get auditSourceVaultDocument => 'Document du coffre-fort';

  @override
  String get auditTitleDbIntegrity => 'Intégrité de la base de données';

  @override
  String get auditTitleFileHashes => 'Hachages de fichiers (SHA-256)';

  @override
  String get auditTitleFiles => 'Comparaison des fichiers';

  @override
  String get auditTitleFts => 'Index de recherche (FTS5)';

  @override
  String get auditTitleHashChain => 'Chaîne de hachage des remises signées';

  @override
  String get auditTitleOfflineMode => 'Mode hors ligne';

  @override
  String get auditTitlePermissions => 'Autorisations';

  @override
  String get auditTitleUpdateCheck => 'Dernière vérification des mises à jour';

  @override
  String get auditUpdateNotStored =>
      'Non enregistré : l\'application n\'enregistre actuellement pas durablement l\'heure et le résultat de la vérification des mises à jour — le résultat n\'est visible que pendant la session en cours dans les Paramètres (« Rechercher des mises à jour »). Une heure antérieure ne peut donc honnêtement pas être affichée.';

  @override
  String get backup => 'Sauvegarde';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enregistrements',
      one: '1 enregistrement',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Veuillez confirmer ci-dessous : mot de passe perdu = sauvegarde perdue.';

  @override
  String get backupContinue => 'Continuer';

  @override
  String get backupContinueWithout => 'Continuer sans';

  @override
  String get backupCreateFull => 'Créer une sauvegarde complète chiffrée';

  @override
  String get backupCreatePartial => 'Créer une sauvegarde partielle chiffrée';

  @override
  String get backupEnterPasswordFirst =>
      'Veuillez d\'abord saisir le mot de passe de sauvegarde.';

  @override
  String get backupExportCancelled =>
      'La sauvegarde se trouve dans le dossier de l\'application (export annulé).';

  @override
  String get backupFailed => 'Échec de la sauvegarde';

  @override
  String get backupFreeSpaceNote =>
      'Avant de la créer, veuillez vérifier qu\'il y a suffisamment d\'espace libre à l\'emplacement de destination — l\'espace libre ne peut pas être interrogé de manière fiable depuis l\'application.';

  @override
  String get backupFromNewerVersion =>
      'Cette sauvegarde provient d\'une version plus récente de l\'application. Veuillez d\'abord mettre à jour l\'application — rien n\'a été modifié.';

  @override
  String get backupFullSelectionNote =>
      'Tous les domaines sélectionnés : une sauvegarde complète sera créée.';

  @override
  String get backupLoadingOverview => 'Lecture de l\'inventaire …';

  @override
  String get backupLossCheckbox =>
      'Je sais : si je perds le mot de passe, la sauvegarde sera définitivement perdue.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor ne stocke rien sur des serveurs. La sauvegarde chiffrée est la seule protection. Sans le mot de passe, personne ne peut ouvrir la sauvegarde — pas même le support. Mot de passe perdu = sauvegarde perdue.';

  @override
  String get backupNoCloudTitle => 'Pas de sauvegarde dans le cloud';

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

    return '$area : $recordsString enregistrements, $mediaString fichiers multimédias ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Base de données : $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Espace de stockage estimé pour la sélection : $size (estimation)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Espace de stockage estimé pour la sélection : $size (estimation, limite supérieure — une sauvegarde partielle est généralement plus petite)';
  }

  @override
  String get backupOverviewLoadFailed => 'L\'aperçu n\'a pas pu être chargé';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Version de l\'application $appVersion · Schéma de la base de données $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Les domaines $areas ont été restaurés à partir de la sauvegarde. Tous les autres domaines sont inchangés. Il n\'est pas nécessaire de redémarrer l\'application.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Restauration partielle terminée';

  @override
  String get backupPartialSelectionNote =>
      'Sauvegarde partielle : seuls les domaines sélectionnés sont inclus dans la sauvegarde ; lors de la restauration, tous les autres domaines restent inchangés.';

  @override
  String get backupPasswordLabel =>
      'Mot de passe de sauvegarde (min. 10 caractères)';

  @override
  String get backupPasswordRepeatLabel => 'Répéter le mot de passe';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Force du mot de passe : $strengthString sur 4';
  }

  @override
  String get backupPasswordsMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get backupPickFile =>
      'Choisir le fichier de sauvegarde et afficher l\'aperçu';

  @override
  String get backupRestoreAborted =>
      'Restauration annulée — rien n\'a été modifié.';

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

    return 'Déménagements : $movesString, documents : $documentsString, fichiers multimédias : $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Vos données actuelles n\'ont pas été remplacées.';

  @override
  String get backupRestoreDoneMessage =>
      'Veuillez maintenant fermer complètement l\'application et la redémarrer afin que la base de données restaurée soit ouverte.';

  @override
  String get backupRestoreDoneTitle => 'Restauration terminée';

  @override
  String get backupRestoreFullNote =>
      'Les données actuelles seront d\'abord enregistrées dans le dossier de l\'application, puis remplacées par la sauvegarde. ';

  @override
  String get backupRestoreFullTitle => 'Restaurer la sauvegarde ?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Créée le $createdAt\nVersion de l\'application $appVersion, schéma $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Remarque : poursuite sans copie de sécurité.';

  @override
  String get backupRestoreOperation => 'Restauration';

  @override
  String get backupRestorePartialNote =>
      'Seuls les domaines inclus seront remplacés ; toutes les autres données restent inchangées. ';

  @override
  String get backupRestorePartialTitle => 'Restaurer la sauvegarde partielle ?';

  @override
  String get backupRestorePasswordLabel => 'Mot de passe de la sauvegarde';

  @override
  String get backupRestoreSafetyOffer =>
      'Une sauvegarde de sécurité de l\'inventaire actuel sera proposée au préalable.';

  @override
  String get backupRestoreScopeFull => 'Sauvegarde complète';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Étendue : $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Sauvegarde partielle ($areas)';
  }

  @override
  String get backupRestoreSection => 'Restaurer une sauvegarde';

  @override
  String get backupSafetyCreated =>
      'Une sauvegarde de sécurité de l\'inventaire actuel a été créée dans le dossier de l\'application.';

  @override
  String get backupSafetyPasswordLabel =>
      'Mot de passe pour la sauvegarde de sécurité';

  @override
  String get backupSafetyText =>
      'Avant la restauration, l\'inventaire actuel peut être enregistré comme sauvegarde complète distincte (nom de fichier contenant « sicherheit »). Cela permet d\'annuler la restauration.';

  @override
  String get backupSafetyTitle => 'Créer une sauvegarde de sécurité ?';

  @override
  String get backupSaveAndContinue => 'Enregistrer et continuer';

  @override
  String get backupSaved =>
      'Sauvegarde enregistrée. Conservez le fichier et le mot de passe séparément et en lieu sûr.';

  @override
  String get backupSelectAreaRequired =>
      'Veuillez sélectionner au moins un domaine.';

  @override
  String get backupShared => 'La sauvegarde a été partagée.';

  @override
  String get backupSignatureNote =>
      'Remarque sur la signature : l\'application elle-même ne peut pas déterminer de manière fiable si cette installation est une version de test ou une version signée normalement. Si cette installation est encore une version de test, une version signée normalement ultérieure ne pourra pas simplement être installée par-dessus — dans ce cas, créez d\'abord une sauvegarde, désinstallez l\'ancienne version et restaurez la sauvegarde dans la nouvelle version.';

  @override
  String get backupStep1Overview => 'Étape 1 : Aperçu';

  @override
  String get backupStep2Areas => 'Étape 2 : Choisir les domaines';

  @override
  String get backupStep3Password => 'Étape 3 : Mot de passe';

  @override
  String get backupStep4Create => 'Étape 4 : Créer et exporter';

  @override
  String get backupTitle => 'Sauvegarde et restauration';

  @override
  String get backupUnderstood => 'Compris';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Mot de passe incorrect ou fichier endommagé — rien n\'a été modifié.';

  @override
  String get boxAddItem => 'Ajouter un objet';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString objets',
      one: '1 objet',
    );
    return 'Le carton sera définitivement supprimé avec $_temp0. Le numéro du carton ne sera pas réutilisé.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Supprimer le carton $numberString ?';
  }

  @override
  String get boxDeleteTooltip => 'Supprimer le carton';

  @override
  String get boxHistoryEmpty =>
      'Aucun changement de statut enregistré pour le moment.';

  @override
  String get boxHistoryError => 'L\'historique n\'a pas pu être chargé.';

  @override
  String get boxHistoryLoading => 'Chargement de l\'historique …';

  @override
  String boxItemDeleteMessage(String name) {
    return '« $name » sera retiré du carton.';
  }

  @override
  String get boxItemDeleteTitle => 'Supprimer l\'objet ?';

  @override
  String get boxItemDeleteTooltip => 'Supprimer l\'objet';

  @override
  String boxItemDisassembly(String note) {
    return '\nDémontage : $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Démontage (facultatif)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nLargeur de porte : $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Largeur de porte (cm, facultatif)';

  @override
  String get boxItemEditTitle => 'Modifier l\'objet';

  @override
  String get boxItemEditTooltip => 'Modifier l\'objet';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Valeur estimée : $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Historique des statuts';

  @override
  String get boxItemNameLabel => 'Nom *';

  @override
  String get boxItemNotesLabel => 'Note';

  @override
  String get boxItemQuantityLabel => 'Quantité';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Quantité : $quantityString · Statut : $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nCage d\'escalier/accès : $note';
  }

  @override
  String get boxItemStairsLabel => 'Cage d\'escalier / accès (facultatif)';

  @override
  String get boxItemStatusDamaged => 'endommagé';

  @override
  String get boxItemStatusMissing => 'manquant';

  @override
  String get boxItemStatusPacked => 'emballé';

  @override
  String get boxItemStatusUnpacked => 'déballé';

  @override
  String get boxItemValueLabel => 'Valeur estimée (facultatif)';

  @override
  String get boxItemsEmpty => 'Aucun objet dans ce carton pour le moment.';

  @override
  String get boxItemsTotalLabel => 'Total des valeurs estimées';

  @override
  String get boxLabelField => 'Étiquette';

  @override
  String get boxNotFound => 'Carton introuvable.';

  @override
  String get boxNotesField => 'Notes';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Carton $numberString';
  }

  @override
  String get boxOpenFirst => 'À ouvrir en premier';

  @override
  String get boxOpenFirstHint =>
      'Ce carton sera nécessaire en premier à destination (badge dans la liste des cartons).';

  @override
  String get boxRoomField => 'Pièce de destination';

  @override
  String get boxSaveButton => 'Enregistrer le carton';

  @override
  String get boxSavedMessage => 'Carton enregistré.';

  @override
  String get boxSectionItems => 'Objets';

  @override
  String get boxSegPacking => 'Emballage';

  @override
  String get boxSegSealed => 'Fermé';

  @override
  String get boxSegTransit => 'Transport';

  @override
  String get boxSegUnpacked => 'Déballé';

  @override
  String get boxStatusHistoryTitle => 'Historique des statuts du carton';

  @override
  String get boxStatusPacking => 'en cours d\'emballage';

  @override
  String get boxStatusSealed => 'fermé';

  @override
  String get boxStatusTransit => 'en transit';

  @override
  String get boxStatusUnpacked => 'déballé';

  @override
  String boxTargetPrefix(String room) {
    return 'Destination : $room';
  }

  @override
  String get boxTitle => 'Carton';

  @override
  String get boxesAddLabel => 'Carton';

  @override
  String get boxesEmpty =>
      'Aucun carton pour le moment. Créez le premier carton — le numéro et le code QR seront attribués automatiquement.';

  @override
  String get boxesNoOpenFirst =>
      'Aucun carton marqué « à ouvrir en premier ». Le marquage se fait dans le carton.';

  @override
  String get boxesOnlyOpenFirst => 'Uniquement les cartons à ouvrir en premier';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString sur $totalString cartons';
  }

  @override
  String get boxesOpenFirstHint =>
      'Afficher les cartons qui seront ouverts en premier à destination';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString sur $totalString cartons emballés';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Taux d\'emballage par pièce de destination';

  @override
  String get boxesTitle => 'Cartons';

  @override
  String get cancel => 'Annuler';

  @override
  String get cancelPkgCreateAction => 'Créer';

  @override
  String get cancelPkgCreateTitle => 'Créer un dossier de résiliation';

  @override
  String get cancelPkgDeleteMessage =>
      'Le dossier sera supprimé avec sa preuve d\'envoi. Le contrat et le brouillon de résiliation sont conservés.';

  @override
  String get cancelPkgDeleteTitle => 'Supprimer le dossier de résiliation ?';

  @override
  String get cancelPkgDraftDeleted => 'Le brouillon a été supprimé';

  @override
  String get cancelPkgEditTitle => 'Modifier le dossier de résiliation';

  @override
  String get cancelPkgEmpty =>
      'Aucun dossier de résiliation pour ce contrat pour le moment.';

  @override
  String get cancelPkgFab => 'Dossier';

  @override
  String cancelPkgForTitle(String title) {
    return 'Pour : $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Aller à la section Modèles';

  @override
  String get cancelPkgIntro =>
      'L\'application n\'envoie rien. Le dossier documente uniquement votre propre envoi de la résiliation — brouillon, mode d\'envoi, date et numéro de suivi au même endroit.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Résiliation : $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Envoi : $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Numéro de suivi : $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Les dossiers de résiliation n\'ont pas pu être chargés';

  @override
  String get cancelPkgNewTemplateAction =>
      'Créer une nouvelle résiliation dans la section Modèles';

  @override
  String get cancelPkgNoDraft =>
      'Aucun brouillon de résiliation disponible pour le moment. Créez d\'abord une résiliation dans la section Modèles — le dossier peut aussi être créé sans brouillon et lié ultérieurement.';

  @override
  String get cancelPkgNoSendNote =>
      'L\'application n\'envoie pas la résiliation — le dossier documente uniquement votre propre envoi.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (autre modèle)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Date d\'envoi';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' le $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Mode d\'envoi';

  @override
  String get cancelPkgSentViaNone => 'Pas encore envoyé';

  @override
  String get cancelPkgSentViaPersonal => 'Remis en main propre';

  @override
  String get cancelPkgSentViaPortal => 'Portail en ligne';

  @override
  String get cancelPkgSentViaPost => 'Poste';

  @override
  String get cancelPkgStatusAcknowledged => 'Confirmé';

  @override
  String get cancelPkgStatusCancelled => 'Annulé';

  @override
  String get cancelPkgStatusDraft => 'Brouillon';

  @override
  String get cancelPkgStatusSent => 'Envoyé';

  @override
  String get cancelPkgTemplateLabel => 'Résiliation (brouillon de modèle)';

  @override
  String get cancelPkgTitle => 'Dossier de résiliation';

  @override
  String get cancelPkgTrackingLabel =>
      'Numéro de suivi (texte libre, facultatif)';

  @override
  String get cancelPkgWithoutDraft => 'Sans brouillon';

  @override
  String get checklistAddTask => 'Tâche';

  @override
  String get checklistCategoryAdmin => 'Administrations et inscription';

  @override
  String get checklistCategoryContracts => 'Contrats';

  @override
  String get checklistCategoryFinance => 'Finances';

  @override
  String get checklistCategoryHome => 'Logement et emballage';

  @override
  String get checklistCategoryOther => 'Autres';

  @override
  String get checklistCustomTaskTitle => 'Tâche personnalisée';

  @override
  String get checklistDisclaimer =>
      'Les échéances (p. ex. déclaration de changement d\'adresse) sont des valeurs indicatives habituelles et varient selon la commune — veuillez vérifier localement. Pas de conseil juridique.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · échéance le $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Aucune tâche disponible.';

  @override
  String get checklistFieldCategory => 'Catégorie';

  @override
  String get checklistFieldDescription => 'Description';

  @override
  String get checklistFieldOffsetHelper =>
      'p. ex. -14 = 14 jours avant, 7 = après';

  @override
  String get checklistFieldOffsetLabel =>
      'Jours par rapport au jour du déménagement';

  @override
  String get checklistFieldTitle => 'Titre *';

  @override
  String get checklistNoMovingDay =>
      'Aucun jour de déménagement défini — les échéances sont affichées sans date. Saisissez le jour du déménagement dans le déménagement.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Décalage de $daysString jours';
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

    return 'Progression : $doneString sur $totalString';
  }

  @override
  String get checklistTitle => 'Liste de contrôle';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base : $detail';
  }

  @override
  String get commonError => 'Erreur';

  @override
  String get commonGenericError =>
      'Malheureusement, cela n\'a pas fonctionné. Veuillez réessayer.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation a échoué.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation a échoué : $detail';
  }

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonShowFullText => 'Afficher le texte complet';

  @override
  String get commonShowLess => 'Afficher moins';

  @override
  String commonSomethingWrong(String error) {
    return 'Une erreur s\'est produite.\n$error';
  }

  @override
  String get composeAddPage => 'Ajouter une page';

  @override
  String get composeCreateAndSave =>
      'Créer le PDF et l\'enregistrer dans le coffre-fort';

  @override
  String get composeCreateFailed => 'Échec de la création';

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
    return 'PDF créé et enregistré dans le coffre-fort ($_temp0, SHA-256 : $hash). Il peut être ouvert via la liste des documents dans le visionneur.';
  }

  @override
  String get composeDeleteElement => 'Supprimer l\'élément';

  @override
  String get composeDeletePage => 'Supprimer la page';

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
      other: '$countString éléments',
      one: '1 élément',
    );
    return 'La page $pageString avec $_temp0 sera retirée de la composition.';
  }

  @override
  String get composeDeletePageTitle => 'Supprimer la page ?';

  @override
  String get composeEditText => 'Modifier le texte';

  @override
  String get composeElementsHeading =>
      'Éléments de la page (ordre de dessin) :';

  @override
  String get composeEnterTitle => 'Veuillez saisir un titre.';

  @override
  String get composeExportExtra => 'Exporter en plus le PDF créé';

  @override
  String get composeExportExtraSaved => 'PDF enregistré en plus.';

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
    return 'remplit environ $_temp0 de ce format à cette taille de police';
  }

  @override
  String get composeFormatLabel => 'Format :';

  @override
  String get composeFullTextExported =>
      'Le texte complet est toujours exporté.';

  @override
  String get composeFullTextNote =>
      'Le texte complet est toujours repris et exporté — en cas de texte long, le champ n\'affiche qu\'un extrait.';

  @override
  String get composeLandscape => 'Paysage';

  @override
  String get composeMoveUpDraw => 'Vers le haut (dessiner par-dessus)';

  @override
  String get composeNewPdf => 'Nouveau PDF';

  @override
  String get composeNoElements =>
      'Aucun élément pour le moment — ajoutez-en ci-dessus.';

  @override
  String get composeOverflowWarning =>
      'Avertissement : le bloc de texte dépasse le bord inférieur de la page. L\'export le dessine tel que saisi — veuillez vérifier la position ou la taille.';

  @override
  String get composePageBack => 'Page vers l\'arrière';

  @override
  String get composePageForward => 'Page vers l\'avant';

  @override
  String get composePortrait => 'Portrait';

  @override
  String get composeRedo => 'Rétablir';

  @override
  String get composeTextBlock => 'Bloc de texte';

  @override
  String get composeTextMultilineLabel => 'Texte (plusieurs lignes possibles)';

  @override
  String composeTextPreview(String preview) {
    return 'Texte : $preview';
  }

  @override
  String get composeTitleInVault => 'Titre dans le coffre-fort';

  @override
  String get composeToggleVisibility =>
      'Afficher/masquer (les éléments masqués ne sont pas exportés)';

  @override
  String get composeUndo => 'Annuler';

  @override
  String get composeWrapNote =>
      'Le texte est renvoyé à la ligne dans le bloc. Le renvoi à la ligne de la police PDF lors de l\'export fait foi — l\'aperçu peut différer légèrement.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lignes renvoyées',
      one: '1 ligne renvoyée',
    );
    return 'environ $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Saisir un coût';

  @override
  String get costsAddItem => 'Ajouter un poste';

  @override
  String get costsAddLabel => 'Coût';

  @override
  String costsBudget(String amount) {
    return 'Budget : $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Budget dépassé de $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Différence : B − A)';
  }

  @override
  String get costsCompareLoading => 'Chargement de la comparaison …';

  @override
  String get costsCompareTitle => 'Comparer les scénarios';

  @override
  String get costsCreate => 'Créer';

  @override
  String get costsCreateScenario => 'Créer un scénario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'L\'entrée « $title » sera supprimée.';
  }

  @override
  String get costsDeleteEntryTitle => 'Supprimer l\'entrée ?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'Le scénario « $name » sera supprimé avec tous ses postes.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Supprimer le scénario ?';

  @override
  String get costsDeleteScenarioTooltip => 'Supprimer le scénario';

  @override
  String get costsEmpty =>
      'Aucun coût enregistré pour le moment. Saisissez ici les coûts du déménagement — avec une photo du justificatif, si disponible.';

  @override
  String get costsFieldAmount => 'Montant (dépense)';

  @override
  String get costsFieldAmountPlain => 'Montant';

  @override
  String get costsFieldDate => 'Date';

  @override
  String get costsFieldKind => 'Type';

  @override
  String get costsFieldName => 'Nom *';

  @override
  String get costsFieldTitle => 'Désignation *';

  @override
  String costsIncome(String amount) {
    return 'Entrées : $amount';
  }

  @override
  String get costsInvalidAmount => 'Veuillez saisir un montant valide.';

  @override
  String get costsItemDeleteTooltip => 'Supprimer le poste';

  @override
  String get costsItemsError => 'Les postes n\'ont pas pu être chargés.';

  @override
  String get costsLoading => 'Chargement …';

  @override
  String get costsNoBudget =>
      'Aucun budget défini — saisissez un budget dans le déménagement pour voir la barre de progression.';

  @override
  String get costsNoReceipt => 'Pas de photo de justificatif';

  @override
  String get costsOnlyInA => 'uniquement dans A';

  @override
  String get costsOnlyInB => 'uniquement dans B';

  @override
  String get costsReceiptButton => 'Justificatif';

  @override
  String get costsReceiptPresent => 'Photo de justificatif disponible';

  @override
  String get costsScenarioA => 'Scénario A';

  @override
  String get costsScenarioAlternative => 'Scénario alternatif';

  @override
  String get costsScenarioB => 'Scénario B';

  @override
  String get costsScenarioEstimate => 'Devis';

  @override
  String get costsScenarioInvoice => 'Facture';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString scénarios',
      one: '1 scénario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Comparer devis, facture et alternatives';

  @override
  String get costsScenariosTitle => 'Scénarios de coûts';

  @override
  String get costsSumLabel => 'Total';

  @override
  String get costsTitle => 'Coûts et budget';

  @override
  String costsTotalExpenses(String amount) {
    return 'Dépenses totales : $amount';
  }

  @override
  String get costsTotalLabel => 'Total';

  @override
  String get customRemindersBody =>
      'Notifications locales avant le jour de résiliation ou la fin du contrat. Vide = aucun rappel personnalisé.';

  @override
  String get customRemindersEmpty => 'Aucun rappel personnalisé.';

  @override
  String get customRemindersTitle => 'Rappels personnalisés';

  @override
  String get dashboardActiveMove => 'Déménagement en cours';

  @override
  String get dashboardBackupOld =>
      'La dernière sauvegarde date de plus de 30 jours';

  @override
  String get dashboardBackupWarning =>
      'Sans sauvegarde, vos données seront perdues en cas de perte de l\'appareil. Créez une sauvegarde chiffrée .utvault.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Résilier : $title';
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

    return 'Liste de contrôle : $doneString sur $totalString terminés';
  }

  @override
  String get dashboardLastHandover => 'Dernière remise';

  @override
  String dashboardMovingDay(String date) {
    return 'Jour du déménagement : $date';
  }

  @override
  String get dashboardNextDeadlines => 'Prochaines échéances';

  @override
  String get dashboardNoActiveMove => 'Aucun déménagement en cours';

  @override
  String get dashboardNoActiveMoveHint =>
      'Créez un déménagement pour utiliser les cartons et la liste de contrôle.';

  @override
  String get dashboardNoBackupYet => 'Aucune sauvegarde créée pour le moment';

  @override
  String get dashboardNoDeadlines => 'Aucune échéance.';

  @override
  String get dashboardNoHandover => 'Aucune remise pour le moment';

  @override
  String get dashboardSignedSuffix => ' · signé';

  @override
  String get dashboardTagline =>
      'Tout sur cet appareil — sans compte, sans réseau.';

  @override
  String get dashboardVaultCardText =>
      'Vous trouverez les documents, les abonnements avec projection des coûts et la carte d\'urgence dans l\'onglet Coffre-fort.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'échéance dans $daysString jours';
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
      other: 'Échéance dépassée (il y a $daysString jours)',
      one: 'Échéance dépassée (il y a 1 jour)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'échéance aujourd\'hui';

  @override
  String get deadlineTomorrow => 'échéance demain';

  @override
  String get defectsFirstRecorded => 'enregistré pour la première fois';

  @override
  String get defectsHeader => 'Défauts au fil du temps';

  @override
  String get defectsNoPhotos => 'Aucune photo';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enregistrements',
      one: '1 enregistrement',
    );
    return '$_temp0, d\'abord le $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Photo $date · Hachage $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'État de la pièce : $condition · Gravité : $severity';
  }

  @override
  String get defectsRoomConditionsHeader => 'États des pièces au fil du temps';

  @override
  String get defectsSeverityMajor => 'important';

  @override
  String get defectsSeverityMinor => 'mineur';

  @override
  String get defectsTimelineEmpty =>
      'Aucun défaut dans les remises de ce logement.';

  @override
  String get defectsTimelineTitle => 'Chronologie des défauts';

  @override
  String get delete => 'Supprimer';

  @override
  String get depositAdd => 'Dépôt de garantie';

  @override
  String get depositAmountLabel => 'Montant du dépôt de garantie *';

  @override
  String get depositCreateTitle => 'Créer un dépôt de garantie';

  @override
  String get depositDeadlineKindReturn => 'Remboursement du dépôt de garantie';

  @override
  String get depositDeadlineKindUtilities => 'Décompte des charges';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind : $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Les échéances saisies ici proviennent de vous. L\'application vous les rappelle uniquement — elle ne vérifie aucune situation juridique et ne fournit pas de conseil juridique.';

  @override
  String get depositDeadlinesOwnTitle =>
      'Les échéances sont vos propres indications';

  @override
  String depositDeleteMessage(String amount) {
    return 'L\'entrée de dépôt de garantie de $amount sera supprimée avec ses liens vers des documents. Les documents liés eux-mêmes restent dans le coffre-fort.';
  }

  @override
  String get depositDeleteTitle => 'Supprimer le dépôt de garantie ?';

  @override
  String get depositDeleted => 'Dépôt de garantie supprimé.';

  @override
  String get depositEditTitle => 'Modifier le dépôt de garantie';

  @override
  String get depositEmpty =>
      'Aucun dépôt de garantie enregistré pour le moment.\nCréez le montant, l\'état de paiement et vos échéances — l\'application vous les rappellera.';

  @override
  String depositHandoverLine(String address) {
    return 'Remise : $address';
  }

  @override
  String get depositHint =>
      'Remarque : les échéances sont vos propres indications. L\'application vous les rappelle uniquement et ne fournit pas de conseil juridique.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Documents liés : $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Documents du coffre-fort liés';

  @override
  String get depositMemoTitle => 'Mémo dépôt de garantie';

  @override
  String get depositNextDeadline => 'Prochaine échéance';

  @override
  String get depositNoVaultDocs =>
      'Aucun document dans le coffre-fort. Créez d\'abord p. ex. le reçu du dépôt de garantie dans le coffre-fort.';

  @override
  String get depositNotSet => 'non défini';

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
      other: 'en retard depuis $daysString jours',
      one: 'en retard depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Montant payé (facultatif)';

  @override
  String depositPaymentLine(String status) {
    return 'Paiement : $status';
  }

  @override
  String get depositPaymentOpen => 'ouvert';

  @override
  String get depositPaymentPaid => 'payé intégralement';

  @override
  String get depositPaymentPartial => 'payé partiellement';

  @override
  String get depositPaymentStatusLabel => 'État de paiement';

  @override
  String get depositRemoveDeadline => 'Retirer l\'échéance';

  @override
  String get depositReturnDueLabel =>
      'Échéance de remboursement (indication personnelle)';

  @override
  String depositReturnDueLine(String date) {
    return 'Remboursement jusqu\'au : $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Remboursement : $status';
  }

  @override
  String get depositReturnOpen => 'ouvert';

  @override
  String get depositReturnPartial => 'remboursé partiellement';

  @override
  String get depositReturnReturned => 'remboursé intégralement';

  @override
  String get depositReturnStatusLabel => 'État de remboursement';

  @override
  String get depositReturnWithheld => 'retenu';

  @override
  String get depositReturnedAmountLabel => 'Montant remboursé (facultatif)';

  @override
  String get depositSaved => 'Dépôt de garantie enregistré.';

  @override
  String depositTileTitle(String amount) {
    return 'Dépôt de garantie : $amount';
  }

  @override
  String get depositTitle => 'Coffre du dépôt de garantie';

  @override
  String get depositUtilitiesDueLabel =>
      'Échéance du décompte des charges (indication personnelle)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Décompte des charges jusqu\'au : $date';
  }

  @override
  String get diffValueNo => 'Non';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lignes',
      one: '1 ligne',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'sélectionné';

  @override
  String get diffValueYes => 'Oui';

  @override
  String get docAddTitle => 'Ajouter un document';

  @override
  String get docAddedLabel => 'Ajouté';

  @override
  String get docCategory => 'Catégorie';

  @override
  String get docContractEndLabel => 'Fin du contrat / date d\'expiration';

  @override
  String docDeleteMessage(String title) {
    return 'Le document « $title » et son fichier seront supprimés du coffre-fort.';
  }

  @override
  String get docDeleteTitle => 'Supprimer le document ?';

  @override
  String get docDocxSaved => 'Document enregistré.';

  @override
  String get docDocxTextLevelText =>
      'Le texte modifié adopte la mise en forme de la première section de paragraphe (Run). Les tableaux et images restent inchangés, mais ne sont pas modifiables. Avant l\'enregistrement, l\'application vérifie le résultat en le relisant.';

  @override
  String get docDocxTextLevelTitle => 'Niveau texte du document Word';

  @override
  String get docDocxViewSubtitle =>
      'Les paragraphes du document sont affichés. Via « Modifier le texte » (icône crayon en haut), vous pouvez modifier les textes des paragraphes ; les tableaux et images restent inchangés, mais ne sont pas modifiables.';

  @override
  String get docDocxViewTitle => 'Vue texte du document Word';

  @override
  String get docEditImage => 'Modifier l\'image';

  @override
  String get docEditInEditorTooltip => 'Modifier dans l\'éditeur';

  @override
  String get docEditMetadataTooltip => 'Modifier les métadonnées';

  @override
  String get docEditText => 'Modifier le texte';

  @override
  String get docEditWordText => 'Modifier le texte Word';

  @override
  String get docEmptyDocument => '(Document vide)';

  @override
  String get docEmptyParagraphHint =>
      'Paragraphe vide — du texte peut être inséré ici';

  @override
  String get docExportAsDocx => 'Exporter en DOCX';

  @override
  String get docExportAsMarkdown => 'Exporter en Markdown';

  @override
  String get docExportAsPdf => 'Exporter en PDF';

  @override
  String get docExportCancelled => 'Export annulé.';

  @override
  String get docExportOperation => 'Export';

  @override
  String docExportSaved(String fileName) {
    return 'Export enregistré : $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'L\'export va être partagé : $fileName';
  }

  @override
  String get docExportTooltip => 'Exporter';

  @override
  String get docFallbackTitle => 'Document';

  @override
  String get docFileLoadFailed => 'Le fichier n\'a pas pu être chargé';

  @override
  String get docFileReplaced => 'Fichier remplacé';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Fichier remplacé : $size';
  }

  @override
  String get docFileSaved => 'Fichier enregistré.';

  @override
  String get docGuaranteeHint =>
      'Remarque : la date de garantie est votre propre indication/estimation. L\'application ne connaît pas la situation juridique de votre cas particulier — ce n\'est pas un conseil juridique ni une échéance vérifiée.';

  @override
  String get docGuaranteeUntilLabel =>
      'La garantie se termine le (indication personnelle)';

  @override
  String get docImageCannotShow => 'L\'image ne peut pas être affichée';

  @override
  String get docImageFallbackTitle => 'Image';

  @override
  String get docImageMissing =>
      'Image manquante dans le dossier de l\'application';

  @override
  String get docImageNotLoaded =>
      'Cette image n\'est pas chargée (pas d\'images réseau dans l\'application).';

  @override
  String get docImportAnyFile =>
      'Importer un fichier quelconque (enregistrer/partager uniquement)';

  @override
  String get docImportFileLabel => 'Importer un fichier (PDF/image/texte/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'Le fichier n\'est pas un fichier texte UTF-8 valide et ne peut pas être modifié.';

  @override
  String get docInvalidUtf8View =>
      'Le fichier n\'est pas un fichier texte UTF-8 valide et ne peut pas être affiché.';

  @override
  String get docLinkCreateAction => 'Lier';

  @override
  String get docLinkCreateTitle => 'Créer un lien';

  @override
  String get docLinkDeleteMessage =>
      'Le lien sera retiré. Les documents eux-mêmes restent dans le coffre-fort.';

  @override
  String get docLinkDeleteTitle => 'Supprimer le lien ?';

  @override
  String get docLinkDeleteTooltip => 'Supprimer le lien';

  @override
  String get docLinkDeletedDocument => 'Document supprimé';

  @override
  String get docLinkFab => 'Lien';

  @override
  String get docLinkKindLabel => 'Type';

  @override
  String get docLinkLabelHint => 'p. ex. Avenant n° 2';

  @override
  String get docLinkLabelOptional => 'Désignation (facultatif)';

  @override
  String get docLinkLoadFailed => 'Les liens n\'ont pas pu être chargés';

  @override
  String get docLinkNoSecondDocument =>
      'Il n\'y a pas encore de deuxième document dans le coffre-fort auquel ce document pourrait être lié.';

  @override
  String get docLinkRelationCancellation => 'Résiliation';

  @override
  String get docLinkRelationInvoice => 'Facture';

  @override
  String get docLinkRelationRelated => 'Autre référence';

  @override
  String get docLinkRelationSupplement => 'Avenant / complément';

  @override
  String get docLinkTargetLabel => 'Fait référence au document';

  @override
  String get docLinksEmpty =>
      'Aucun lien pour le moment.\nLiez ce document p. ex. à son avenant, à la résiliation associée ou à une facture.';

  @override
  String get docLinksIncoming => 'Référencé par';

  @override
  String get docLinksIntro =>
      'L\'arborescence montre quels documents sont liés — p. ex. contrat, avenant, résiliation et facture.';

  @override
  String get docLinksNotOpened =>
      'Les liens ne sont pas ouverts — l\'application fonctionne entièrement hors ligne.';

  @override
  String get docLinksOutgoing => 'Fait référence à';

  @override
  String get docLinksTitle => 'Arborescence des contrats';

  @override
  String get docLinksTooltip => 'Arborescence des contrats (liens)';

  @override
  String get docLoadFailed => 'Le document n\'a pas pu être chargé';

  @override
  String get docMimeTypeLabel => 'Type de fichier';

  @override
  String get docModifiedLabel => 'Dernière modification';

  @override
  String get docNextPage => 'Page suivante';

  @override
  String get docNoChanges => 'Aucune modification.';

  @override
  String get docNoPreviewSubtitle =>
      'Le fichier est enregistré dans le coffre-fort (avec hachage et taille) et peut être partagé ou ouvert dans une autre application via le menu de partage.';

  @override
  String get docNoPreviewTitle =>
      'Il n\'y a pas d\'aperçu pour ce type de fichier';

  @override
  String get docNotFound => 'Document introuvable.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Résilier au plus tard le : $deadline (fin du contrat : $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Avant la fin du contrat, dans l\'unité choisie.';

  @override
  String get docNoticePeriodLabel => 'Délai de préavis';

  @override
  String get docOcrHelper =>
      'Collez ici le texte du document afin que la recherche en texte intégral le trouve. La reconnaissance automatique de texte (OCR) suivra dans une version ultérieure — elle nécessite un modèle intégré, car l\'application n\'utilise pas Internet pour de telles fonctions.';

  @override
  String get docOcrLabel => 'Texte reconnu (facultatif)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Ouvrir dans l\'éditeur de texte enrichi';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Page $pageString sur $totalString';
  }

  @override
  String get docPageRenderFailed => 'La page n\'a pas pu être rendue';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Paragraphe $indexString';
  }

  @override
  String get docPrevPage => 'Page précédente';

  @override
  String get docPreview => 'Aperçu';

  @override
  String get docRawText => 'Texte brut';

  @override
  String get docReminderActivate => 'Activer le rappel';

  @override
  String get docReminderSubtitle =>
      'Notification locale avant l\'échéance (par défaut 14 et 3 jours avant, modifiable dans les Paramètres). S\'applique avec les mêmes délais d\'anticipation à la date de garantie légale et à la date de garantie commerciale.';

  @override
  String get docRichReadError =>
      'Le document en texte enrichi n\'a pas pu être lu.';

  @override
  String get docShareOpenOtherApp =>
      'Partager / ouvrir dans une autre application';

  @override
  String get docShow => 'Afficher';

  @override
  String docSizeKb(String size) {
    return '$size Ko';
  }

  @override
  String get docSizeLabel => 'Taille';

  @override
  String get docStatusActive => 'Actif';

  @override
  String get docStatusArchived => 'Archivé';

  @override
  String get docStatusCancelled => 'Résilié';

  @override
  String get docStatusHelper =>
      'Les documents résiliés et archivés ne déclenchent plus de rappels.';

  @override
  String get docTableAddColumn => 'Colonne';

  @override
  String get docTableAddRow => 'Ligne';

  @override
  String get docTableApply => 'Appliquer';

  @override
  String get docTableCellHint => 'Cellule';

  @override
  String get docTableEditTitle => 'Modifier le tableau';

  @override
  String get docTableFirstRowHeader =>
      'La première ligne est la ligne d\'en-tête';

  @override
  String get docTableHeaderHint => 'En-tête';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Retirer la colonne $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Retirer la ligne $indexString';
  }

  @override
  String get docTextHint => 'Texte du document';

  @override
  String get docTitleLabel => 'Titre *';

  @override
  String get docTitlePlain => 'Titre';

  @override
  String get docUnknown => 'inconnu';

  @override
  String get docWarrantyUntilLabel => 'La garantie se termine le';

  @override
  String get done => 'Terminé';

  @override
  String get edit => 'Modifier';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString caractères',
      one: '1 caractère',
    );
    return '$_temp0 · Le texte complet est toujours repris et exporté.';
  }

  @override
  String get editorConvertNote =>
      'Le texte est repris intégralement et enregistré comme nouveau document en texte enrichi — l\'original reste inchangé.';

  @override
  String get editorDiscard => 'Abandonner';

  @override
  String get editorDiscardBody =>
      'Le document a été modifié, mais pas enregistré.';

  @override
  String get editorDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get editorEditDocument => 'Modifier le document';

  @override
  String get editorEditTable => 'Modifier le tableau';

  @override
  String get editorExportDocx => 'Exporter en DOCX';

  @override
  String get editorExportMarkdown => 'Exporter en Markdown';

  @override
  String get editorExportOp => 'Export';

  @override
  String get editorExportPdf => 'Exporter en PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Export enregistré : $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'L\'export va être partagé : $fileName';
  }

  @override
  String get editorExportTooltip => 'Exporter';

  @override
  String get editorFontHuge => 'Très grand';

  @override
  String get editorFontLarge => 'Grand';

  @override
  String get editorFontMonospace => 'Chasse fixe';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Petit';

  @override
  String get editorImageMissing =>
      'Image manquante dans le dossier de l\'application';

  @override
  String get editorImageNotDisplayable => 'L\'image ne peut pas être affichée';

  @override
  String get editorImageUnreadable => 'L\'image n\'a pas pu être lue';

  @override
  String get editorInsertImage => 'Insérer une image';

  @override
  String get editorInsertTable => 'Insérer un tableau';

  @override
  String get editorKeepEditing => 'Continuer la modification';

  @override
  String get editorLinksOffline =>
      'Les liens ne sont pas ouverts — l\'application fonctionne entièrement hors ligne.';

  @override
  String get editorLoadFailed => 'Le document n\'a pas pu être chargé';

  @override
  String get editorNewDocument => 'Nouveau document';

  @override
  String get editorNotRichText =>
      'Ce document n\'est pas un document en texte enrichi ou a été supprimé.';

  @override
  String get editorNotUtf8 =>
      'Le fichier n\'est pas un fichier texte UTF-8 valide et ne peut pas être converti.';

  @override
  String get editorOpenInEditor => 'Ouvrir dans l\'éditeur';

  @override
  String get editorPlaceholder => 'Écrire du texte …';

  @override
  String get editorSaved => 'Document enregistré.';

  @override
  String get editorSaving => 'Enregistrement …';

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

    return 'Tableau $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'Le tableau n\'a pas pu être lu';

  @override
  String get editorTitleLabel => 'Titre';

  @override
  String get emergencyAllergiesLabel => 'Allergies / intolérances';

  @override
  String get emergencyBloodTypeLabel => 'Groupe sanguin';

  @override
  String get emergencyContact1Label => 'Contact d\'urgence 1 (nom, téléphone)';

  @override
  String get emergencyContact2Label => 'Contact d\'urgence 2 (nom, téléphone)';

  @override
  String get emergencyContactsOnlySubject =>
      'Carte d\'urgence — contacts d\'urgence uniquement';

  @override
  String get emergencyContactsOnlyText =>
      'Crée une carte réduite à partager, contenant uniquement le nom et les deux contacts d\'urgence — pas de groupe sanguin, pas de médicaments, pas de données d\'assurance.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Export : contacts d\'urgence uniquement';

  @override
  String get emergencyInsuranceLabel => 'Assurance maladie';

  @override
  String get emergencyMedicationsLabel => 'Médicaments';

  @override
  String get emergencyNameLabel => 'Nom';

  @override
  String get emergencyNotesLabel => 'Autres remarques';

  @override
  String get emergencyPdfPreviewTab => 'Aperçu PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Numéro d\'assuré';

  @override
  String get emergencySaved => 'Carte d\'urgence enregistrée.';

  @override
  String get emergencySensitiveText =>
      'La carte d\'urgence contient des données de santé. Elle reste sur l\'appareil — ne partagez le PDF qu\'en toute connaissance de cause avec des personnes de confiance.';

  @override
  String get emergencySensitiveTitle => 'Données sensibles';

  @override
  String get emergencyShareContactsOnly =>
      'Partager uniquement les contacts d\'urgence en PDF';

  @override
  String get emergencySharePdfTooltip => 'Partager le PDF';

  @override
  String get emergencyTitle => 'Carte d\'urgence';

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

    return 'La sauvegarde provient d\'une version plus récente de l\'application (schéma $backupVersionString, pris en charge : $supportedVersionString). Veuillez d\'abord mettre à jour l\'application.';
  }

  @override
  String get errCropEmpty => 'La zone de recadrage est vide.';

  @override
  String get errDocxInvalidZip =>
      'Le fichier n\'est pas un DOCX valide (ZIP défectueux).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'Le fichier n\'est pas un DOCX valide ($entry manquant).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Le paragraphe $indexString n\'existe pas ($totalString paragraphes).';
  }

  @override
  String get errDocxUnreadable => 'Le document DOCX n\'a pas pu être lu.';

  @override
  String get errDocxValidationCountChanged =>
      'Échec de la validation : le nombre de paragraphes a changé.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Échec de la validation : le paragraphe $indexString n\'a pas été écrit correctement.';
  }

  @override
  String get errElementOutsidePage =>
      'Un élément se trouve en dehors de la page.';

  @override
  String get errElementSizeInvalid => 'Un élément n\'a pas de taille valide.';

  @override
  String get errFontSizePositive =>
      'La taille de police doit être supérieure à 0.';

  @override
  String get errHandoverNotSigned => 'Cette remise n\'est pas signée.';

  @override
  String get errImageAspectInvalid =>
      'Le rapport d\'aspect de l\'image est invalide.';

  @override
  String get errImageUnreadable =>
      'L\'image n\'a pas pu être lue (format inconnu ou défectueux).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Échec de la vérification d\'intégrité : $countString photo(s) ne correspondent pas au hachage enregistré. Le procès-verbal ne sera pas signé.';
  }

  @override
  String get errLinkCycle =>
      'Ce lien créerait un cycle dans l\'arborescence des contrats et est donc rejeté.';

  @override
  String get errLinkDocumentsMissing =>
      'Les deux documents du lien doivent être présents dans le coffre-fort.';

  @override
  String get errLinkDuplicate => 'Ce lien existe déjà.';

  @override
  String get errLinkSelfReference =>
      'Un document ne peut pas faire référence à lui-même.';

  @override
  String get errLinkUnknownRelation => 'Type de lien inconnu.';

  @override
  String get errMergeMinTwo =>
      'Au moins 2 PDF sont nécessaires pour la fusion.';

  @override
  String get errNoPagesToMerge => 'Aucune page à fusionner.';

  @override
  String get errNoRedactAreas => 'Aucune zone de masquage indiquée.';

  @override
  String get errPageSizeInvalid => 'La taille de page est invalide.';

  @override
  String get errPasswordTooShort =>
      'Le mot de passe doit comporter au moins 10 caractères.';

  @override
  String get errSelectArea => 'Veuillez sélectionner au moins un domaine.';

  @override
  String get errSelectObjects => 'Veuillez sélectionner au moins un objet.';

  @override
  String get errSignatureNameRequired =>
      'Veuillez indiquer un nom pour la signature.';

  @override
  String get errVaultAuth => 'Mot de passe incorrect ou fichier endommagé.';

  @override
  String get errVaultChecksumMismatch =>
      'La somme de contrôle du contenu de la sauvegarde ne correspond pas.';

  @override
  String get errVaultContentDamaged =>
      'Le contenu de la sauvegarde est endommagé.';

  @override
  String get errVaultFileTooShort =>
      'Le fichier est trop court pour une sauvegarde .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'L\'en-tête de la sauvegarde est endommagé.';

  @override
  String get errVaultInvalidFile => 'Fichier .utvault non valide.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Version de format inconnue $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Procédé KDF inconnu : $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Carrière et candidatures';

  @override
  String get galleryAreaHousing => 'Logement et remise';

  @override
  String get galleryAreaLegal => 'Droit et procurations';

  @override
  String get galleryAreaMoney => 'Argent et affaires';

  @override
  String get galleryAreaMoving => 'Déménagement';

  @override
  String get galleryAreaOther => 'Autres';

  @override
  String get galleryAreaPrivate => 'Privé et fêtes';

  @override
  String get galleryAreaTerminations => 'Résiliations';

  @override
  String get galleryAreaWork => 'Travail et organisation';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '« $title » sera supprimé. Un PDF déjà enregistré dans le coffre-fort y restera.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Supprimer le document ?';

  @override
  String get galleryDeleteDocumentTooltip => 'Supprimer le document';

  @override
  String get galleryDeleteDraftTitle => 'Supprimer le brouillon ?';

  @override
  String get galleryDeleteDraftTooltip => 'Supprimer le brouillon';

  @override
  String galleryDeletePackageMessage(String title) {
    return '« $title » sera retiré. Les brouillons enregistrés subsistent, mais ne peuvent plus être ouverts sans le paquet.';
  }

  @override
  String get galleryDeletePackageTitle => 'Supprimer le paquet ?';

  @override
  String get galleryDeletePackageTooltip => 'Supprimer le paquet importé';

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
    return '$templateTitle · Design : $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Document supprimé.';

  @override
  String get galleryHtmlTemplate => 'Modèle HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF dans le coffre-fort';

  @override
  String get galleryImportRejected => 'Import rejeté';

  @override
  String galleryImportSuccess(String title) {
    return 'Modèle « $title » importé et vérifié.';
  }

  @override
  String get galleryImportZip =>
      'Importer votre propre paquet de modèles (ZIP)';

  @override
  String get galleryImportedPackage => 'Paquet importé';

  @override
  String get galleryInVaultSuffix => ' · enregistré dans le coffre-fort';

  @override
  String get galleryIntro =>
      'Choisissez d\'abord un design, puis remplissez le formulaire — le texte est ensuite librement modifiable. Tout reste hors ligne sur cet appareil. Les entrées avec un badge HTML sont des modèles du moteur HTML local (formulaire, édition directe et mode d\'impression noir et blanc).';

  @override
  String get galleryLoadError => 'Erreur lors du chargement';

  @override
  String get galleryLoadFailed => 'Les modèles n\'ont pas pu être chargés';

  @override
  String get galleryMyDocuments => 'Mes documents';

  @override
  String get galleryMyHtmlDrafts => 'Mes brouillons HTML';

  @override
  String get galleryNoDocuments =>
      'Aucun document pour le moment. Choisissez un modèle ci-dessus pour créer le premier.';

  @override
  String get galleryTitle => 'Modèles et designs';

  @override
  String get handoverAddressLabel => 'Adresse du logement *';

  @override
  String get handoverAddressRequired => 'Veuillez saisir l\'adresse';

  @override
  String get handoverClose => 'Fermer';

  @override
  String get handoverCompareBanner =>
      'Le rapport compare les pièces et les défauts de l\'emménagement avec ce déménagement (sortie) et déduit les coûts de réparation des nouveaux défauts du dépôt de garantie (registre, domaine Dépôt de garantie).';

  @override
  String get handoverCompareFailed => 'Échec de la comparaison';

  @override
  String get handoverCompareNoMoveIn =>
      'Aucune remise d\'emménagement n\'a été trouvée pour cette remise de sortie (même déménagement ou même adresse). Veuillez d\'abord enregistrer la remise d\'emménagement.';

  @override
  String get handoverCompareSubtitle =>
      'Comparer l\'emménagement avec la sortie, déduire les coûts de réparation du dépôt de garantie (PDF)';

  @override
  String get handoverCompareTitle => 'Comparaison + dépôt de garantie';

  @override
  String get handoverDateLabel => 'Date de la remise';

  @override
  String handoverDeleteMessage(String address) {
    return 'La remise « $address » sera définitivement supprimée avec toutes les pièces, défauts, photos, relevés de compteur et clés. Cette action est irréversible.';
  }

  @override
  String get handoverDeleteTitle => 'Supprimer la remise ?';

  @override
  String get handoverDepositSubtitle =>
      'Montant, état de paiement/remboursement, vos propres échéances et documents liés';

  @override
  String get handoverDeviationsText =>
      'Ces composants ne correspondent plus à l\'état au moment de la signature. Touchez un composant pour accéder à l\'endroit correspondant :';

  @override
  String get handoverDeviationsTitle => 'Divergence trouvée';

  @override
  String get handoverEditTitle => 'Modifier la remise';

  @override
  String handoverHashChanges(String hash) {
    return 'Hachage : $hash\nLes modifications ne sont possibles que sous forme de nouvelle version.';
  }

  @override
  String get handoverKeysSubtitle => 'Type, nombre, inscription, remis oui/non';

  @override
  String get handoverLandlordLabel => 'Bailleur/Bailleuse';

  @override
  String get handoverLandlordSubtitle =>
      'Attestation unilatérale pour la déclaration au bureau des citoyens, préremplie à partir des données du procès-verbal (PDF)';

  @override
  String get handoverLandlordTitle => 'Attestation de logement du bailleur';

  @override
  String get handoverLedgerSubtitle =>
      'Registre local — aucun compte, aucun IBAN requis';

  @override
  String get handoverLedgerTitle => 'Dépôt de garantie et loyer';

  @override
  String get handoverListEmpty =>
      'Aucune remise pour le moment.\nCréez votre première remise — les pièces, compteurs et clés sont enregistrés étape par étape.';

  @override
  String get handoverListTitle => 'Remises';

  @override
  String get handoverLockedText =>
      'Cette remise ne peut plus être modifiée. Pour des corrections, veuillez créer une nouvelle version.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Relevés par compteur sur toutes les remises, avec différences de consommation et courbe';

  @override
  String get handoverMetersSubtitle =>
      'Électricité, gaz, eau, chauffage — avec contrôle de plausibilité';

  @override
  String get handoverMoveIn => 'Emménagement';

  @override
  String get handoverMoveOut => 'Déménagement (sortie)';

  @override
  String get handoverNew => 'Remise';

  @override
  String get handoverNewTitle => 'Nouvelle remise';

  @override
  String get handoverNewVersionSubtitle =>
      'Copie tout le contenu dans une nouvelle remise modifiable ; l\'ancienne version reste inchangée.';

  @override
  String get handoverNewVersionTitle => 'Créer une nouvelle version';

  @override
  String get handoverNoAddress => '(sans adresse)';

  @override
  String get handoverNoHandoverYet =>
      'Aucune remise disponible pour le moment.';

  @override
  String get handoverNoPreset => 'Aucun préréglage — pièces standard';

  @override
  String get handoverNotFound => 'Remise introuvable.';

  @override
  String get handoverNotesLabel => 'Remarques';

  @override
  String get handoverOpenHtmlTemplate =>
      'Ouvrir comme modèle HTML (avec export N/B)';

  @override
  String get handoverOpenStatus => 'ouvert';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Attention : $countString photos ne correspondent pas au hachage enregistré ou sont manquantes.',
      one:
          'Attention : 1 photo ne correspond pas au hachage enregistré ou est manquante.',
    );
    return '$_temp0 Le procès-verbal ne peut pas être considéré comme inchangé dans cet état.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Cette remise est signée et verrouillée. Le modèle crée un nouveau document ; l\'original reste inchangé.';

  @override
  String get handoverPdfRecheck => 'Vérifier à nouveau';

  @override
  String get handoverPdfSubtitle =>
      'Créer, vérifier et partager (avec chaîne de hachage)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Procès-verbal de remise – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF du procès-verbal';

  @override
  String get handoverPdfUnsignedBanner =>
      'Cette remise n\'est pas encore signée. Le PDF affiche « non signé » et aucune chaîne de hachage.';

  @override
  String get handoverPresetAdd => 'Préréglage';

  @override
  String get handoverPresetChooseHandover => 'Choisir une remise';

  @override
  String get handoverPresetCreate => 'Créer';

  @override
  String get handoverPresetCreateTitle => 'Créer un préréglage';

  @override
  String handoverPresetCreated(String name) {
    return 'Préréglage « $name » créé.';
  }

  @override
  String get handoverPresetDefaultName => 'Préréglage';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'Le préréglage « $name » sera supprimé. Les remises déjà créées restent inchangées.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Supprimer le préréglage ?';

  @override
  String get handoverPresetEditTitle => 'Modifier le préréglage';

  @override
  String get handoverPresetFromHandover => 'Créer à partir d\'une remise';

  @override
  String get handoverPresetFromSubtitle =>
      'Reprendre les pièces et compteurs d\'une remise';

  @override
  String get handoverPresetHelper =>
      'Préremplit les pièces et compteurs de la nouvelle remise';

  @override
  String get handoverPresetLabel => 'Préréglage du logement (facultatif)';

  @override
  String get handoverPresetManual => 'Créer manuellement';

  @override
  String get handoverPresetManualSubtitle => 'Saisir le nom et les pièces';

  @override
  String get handoverPresetMetersKept =>
      'Les compteurs du préréglage sont conservés. Le plus simple pour changer les compteurs est de passer par « Créer à partir d\'une remise ».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString compteurs',
      one: '1 compteur',
    );
    return '$_temp0 : $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Préréglage : $address';
  }

  @override
  String get handoverPresetNameLabel => 'Nom du préréglage';

  @override
  String get handoverPresetNameRequired => 'Veuillez saisir un nom.';

  @override
  String get handoverPresetNameStarLabel => 'Nom *';

  @override
  String get handoverPresetNameTitle => 'Nommer le préréglage';

  @override
  String get handoverPresetRoomsHint => 'Cuisine\nSalle de bain\nCouloir';

  @override
  String get handoverPresetRoomsLabel => 'Pièces (une par ligne)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pièces',
      one: '1 pièce',
    );
    return '$_temp0 : $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Aucun préréglage pour le moment.\nCréez un préréglage ou créez-en un à partir d\'une remise existante — les nouvelles remises seront alors préremplies d\'une simple touche.';

  @override
  String get handoverPresetsTitle => 'Préréglages de logement';

  @override
  String get handoverRoomsSubtitle =>
      'Vérifier pièce par pièce, enregistrer les défauts avec photos';

  @override
  String get handoverSaving => 'Enregistrement …';

  @override
  String get handoverSignedLocked => 'Signé et verrouillé';

  @override
  String get handoverSignedStatus => 'signé';

  @override
  String get handoverTenantLabel => 'Locataire';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Locataire : $tenant · Bailleur : $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Historique des preuves de tous les défauts de ce logement, de l\'emménagement à la sortie';

  @override
  String get handoverTitle => 'Remise';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Divergence trouvée : les données enregistrées ne correspondent plus au hachage du procès-verbal. Aucun hachage de composant n\'est disponible pour cette remise (données anciennes), l\'endroit ne peut donc pas être déterminé plus précisément.';

  @override
  String get handoverVerifyOperation => 'Vérification';

  @override
  String get handoverVerifySubtitle =>
      'Recalculer et comparer la chaîne de hachage et les hachages des photos';

  @override
  String get handoverVerifySuccess =>
      'Vérification réussie : la chaîne de hachage correspond.';

  @override
  String get handoverVerifyTitle => 'Vérifier le procès-verbal';

  @override
  String get healthAuditFailedFallback => 'L\'audit n\'a pas pu être exécuté.';

  @override
  String get healthDeleteAction => 'Supprimer …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fichier(s) sans entrée dans la base de données seront définitivement supprimés :\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nCette action est irréversible.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… et $countString autres';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Affiche d\'abord la liste des fichiers et ne les supprime qu\'après votre confirmation explicite dans la boîte de dialogue.';

  @override
  String get healthDeleteOrphansTitle => 'Supprimer les fichiers orphelins ?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Supprimer les fichiers orphelins ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Supprimer définitivement';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fichiers orphelins supprimés.',
      one: '1 fichier orphelin supprimé.',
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

    return '$deletedString supprimés, $failedString n\'ont pas pu être supprimés.';
  }

  @override
  String get healthNoResult => 'Aucun résultat d\'audit disponible.';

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

    return '$okString OK · $warningsString avertissement(s) · $errorsString erreurs. L\'audit est en lecture seule et ne modifie rien.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Résultat global : $label';
  }

  @override
  String get healthRepairNote =>
      'Uniquement sur votre action explicite — l\'audit lui-même ne répare ni ne supprime rien.';

  @override
  String get healthRepairSection => 'Actions de réparation';

  @override
  String get healthRerunTooltip => 'Relancer l\'audit';

  @override
  String get healthRescheduleAction => 'Replanifier';

  @override
  String get healthRescheduleFailedFallback =>
      'Les rappels n\'ont pas pu être replanifiés. Veuillez réessayer.';

  @override
  String get healthRescheduleSubtitle =>
      'Replanifie tous les rappels à partir de l\'inventaire actuel des données (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Les rappels ont été replanifiés. Remarque : les erreurs du plug-in de notification sont consignées en interne par la synchronisation des rappels et ne sont pas transmises comme exceptions — une erreur silencieuse du plug-in ne peut donc pas être affichée individuellement ici.';

  @override
  String get healthRescheduleTitle => 'Replanifier les rappels';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Avertissement';

  @override
  String get healthTitle => 'Audit de santé et de protection';

  @override
  String get htmlAddRow => 'Ajouter une ligne';

  @override
  String get htmlBack => 'Retour';

  @override
  String get htmlBlockDivider => 'Ligne de séparation';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titre $levelString';
  }

  @override
  String get htmlBlockList => 'Liste';

  @override
  String get htmlBlockNotEditable =>
      'Ce type de bloc est géré dans le formulaire et ne peut ici qu\'être déplacé ou supprimé.';

  @override
  String get htmlBlockPageBreak => 'Saut de page';

  @override
  String get htmlBlockParagraph => 'Paragraphe';

  @override
  String get htmlBlockSignature => 'Signature';

  @override
  String get htmlBlockTable => 'Tableau';

  @override
  String get htmlBlocksStale =>
      'Le formulaire a été modifié. Les blocs ci-dessous sont encore l\'ancien état.';

  @override
  String get htmlBwDescription =>
      'Noir et blanc strict : texte noir pur, surfaces blanches (en-têtes de tableau gris clair), lignes noires — pour une impression propre et un remplissage manuscrit.';

  @override
  String get htmlBwMode => 'Noir et blanc (impression)';

  @override
  String get htmlChangeKindChanged => 'modifié';

  @override
  String get htmlChangeKindNew => 'nouveau';

  @override
  String get htmlChangeKindRemoved => 'retiré';

  @override
  String get htmlClose => 'Fermer';

  @override
  String get htmlColorDescription =>
      'Aperçu en couleur comme dans le design du modèle. Pour les impressions sur des imprimantes N/B, le mode noir et blanc vaut la peine.';

  @override
  String get htmlColorMode => 'Couleur';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Colonne $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Veuillez encore compléter';

  @override
  String get htmlCreate => 'Créer';

  @override
  String get htmlDateFormatHint => 'JJ.MM.AAAA';

  @override
  String get htmlDeleteBlock => 'Supprimer le bloc';

  @override
  String get htmlDeleteRow => 'Supprimer la ligne';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bloc de texte $kind : $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label : $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Ce brouillon diffère du modèle vierge :\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Modifications par rapport au modèle';

  @override
  String get htmlDirectHint =>
      'Touchez un bloc pour modifier son texte. Les titres peuvent être convertis en paragraphes et inversement ; les blocs peuvent être déplacés, supprimés et nouvellement insérés.';

  @override
  String get htmlDocumentTitleLabel => 'Titre du document';

  @override
  String get htmlDraftNotFound => 'Ce brouillon n\'a pas été trouvé.';

  @override
  String get htmlDraftSaved => 'Brouillon enregistré.';

  @override
  String get htmlEditListTitle => 'Modifier la liste';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Modifier la ligne $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Modifier le tableau';

  @override
  String get htmlEditTextTitle => 'Modifier le texte';

  @override
  String get htmlExportAnyway => 'Exporter quand même';

  @override
  String get htmlInsertBlock => 'Insérer un bloc';

  @override
  String get htmlKindLabel => 'Type';

  @override
  String get htmlLegalHint =>
      'Aide à la formulation de cette application — pas de conseil juridique. Les échéances et exigences de forme découlent du contrat et de la loi.';

  @override
  String get htmlListHint => 'Un point par ligne';

  @override
  String htmlLoadFailed(String error) {
    return 'Le modèle n\'a pas pu être chargé.\n$error';
  }

  @override
  String get htmlMenuExport => 'Exporter le PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Créer le dossier de candidature';

  @override
  String get htmlMenuPreview => 'Aperçu PDF';

  @override
  String get htmlMenuShare => 'Partager le PDF';

  @override
  String get htmlMenuVault => 'Enregistrer le PDF dans le coffre-fort';

  @override
  String get htmlModeDesign => 'Design et N/B';

  @override
  String get htmlModeDirect => 'Direct';

  @override
  String get htmlModeForm => 'Formulaire';

  @override
  String get htmlMoveDown => 'Vers le bas';

  @override
  String get htmlMoveUp => 'Vers le haut';

  @override
  String get htmlNewHeading => 'Nouveau titre';

  @override
  String get htmlNewParagraph => 'Nouveau paragraphe';

  @override
  String get htmlNoRows => 'Aucune ligne pour le moment.';

  @override
  String get htmlNoSignatureHint =>
      'Aucune signature enregistrée — une ligne sera imprimée. Vous gérez les signatures dans le coffre-fort.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Ce modèle a été modifié depuis le dernier enregistrement de ce brouillon$versions. Votre brouillon reste inchangé — les champs nouveaux ou modifiés du modèle peuvent ne pas être visibles ici. L\'enregistrement réinitialise cette remarque.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (brouillon : version $draftVersion, modèle : version $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Choisir la date';

  @override
  String get htmlPortfolioBuildTitle => 'Créer le dossier de candidature';

  @override
  String get htmlPortfolioBuilding => 'Création en cours …';

  @override
  String get htmlPortfolioCertificates => 'Certificats du coffre-fort';

  @override
  String get htmlPortfolioCoverLetterLabel =>
      'Lettre de motivation (brouillon)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Page de garde (brouillon)';

  @override
  String get htmlPortfolioCreate => 'Créer le dossier';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Le dossier se trouve dans le coffre-fort ($pagesString pages) :\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dossier de candidature créé';

  @override
  String get htmlPortfolioImage => 'Image';

  @override
  String get htmlPortfolioIntro =>
      'Ordre : page de garde, lettre de motivation, ce CV, puis les certificats. Les certificats sont repris comme pages PDF (le texte est conservé) ou comme pages image — d\'autres formats (p. ex. DOCX) ne peuvent pas être intégrés et ne sont pas disponibles à la sélection.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'La sélection n\'a pas pu être chargée.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'Aucun document PDF ou image dans le coffre-fort.';

  @override
  String get htmlPortfolioNone => '— aucun —';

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
    return '\n\nNon repris :\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title : $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Le modèle « $id » est manquant.';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dossier de candidature — $title';
  }

  @override
  String get htmlRegenerate => 'Régénérer';

  @override
  String get htmlRow => 'Ligne';

  @override
  String get htmlSaveDraftTooltip => 'Enregistrer le brouillon';

  @override
  String get htmlSignatureHint =>
      'Choisir une signature enregistrée ou imprimer une ligne.';

  @override
  String get htmlSignatureLineOption => 'Ligne (sans image de signature)';

  @override
  String get htmlStayHere => 'Rester ici';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'En-tête : $cells';
  }

  @override
  String get htmlTemplateNotFound => 'Le modèle n\'a pas été trouvé.';

  @override
  String get htmlTemplateTitle => 'Modèle';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'Le modèle « $id » n\'est plus disponible.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Remarques sur le modèle : $warnings';
  }

  @override
  String get htmlTextLabel => 'Texte';

  @override
  String get htmlUnderstood => 'Compris';

  @override
  String get htmlVaultSavedText =>
      'Le PDF se trouve maintenant dans le coffre-fort et peut y être retravaillé avec les outils PDF (fusionner, signer, gérer les pages, masquer).';

  @override
  String get htmlVaultSavedTitle => 'Enregistré dans le coffre-fort';

  @override
  String get htmlViewInVault => 'Voir dans le coffre-fort';

  @override
  String get imageApplyCrop => 'Appliquer le recadrage';

  @override
  String get imageClearStrokes => 'Effacer les traits';

  @override
  String get imageCrop => 'Recadrer';

  @override
  String get imageDoneSave => 'Terminé — enregistrer';

  @override
  String get imageDragHint => 'Dessinez la zone avec le doigt ou la souris.';

  @override
  String get imageDraw => 'Dessiner';

  @override
  String get imageDrawHint =>
      'Dessinez sur l\'image avec le doigt ou la souris (rouge).';

  @override
  String get imageEditTitle => 'Modifier l\'image';

  @override
  String get imageLoadFailed => 'L\'image n\'a pas pu être chargée';

  @override
  String get imageNoChanges => 'Aucune modification.';

  @override
  String get imageReplace => 'Remplacer';

  @override
  String get imageReplaced => 'Image remplacée.';

  @override
  String get imageRotate => 'Pivoter';

  @override
  String get imageSaveAsNew => 'Enregistrer comme nouveau fichier';

  @override
  String get imageSaveBody =>
      'Enregistrer comme nouveau fichier crée un nouveau document dans le coffre-fort et l\'original reste inchangé. Remplacer écrase l\'original de manière irrévocable.';

  @override
  String get imageSaveTitle => 'Enregistrer l\'image modifiée';

  @override
  String get imageSavedAsNew => 'Enregistré comme nouveau document.';

  @override
  String get imageSaving => 'Enregistrement …';

  @override
  String get imageStrokeLabel => 'Trait :';

  @override
  String get imageStrokeMedium => 'Moyen';

  @override
  String get imageStrokeThick => 'Épais';

  @override
  String get imageStrokeThin => 'Fin';

  @override
  String imageTitleEdited(String title) {
    return '$title (modifié)';
  }

  @override
  String get inventoryCsvExported => 'CSV exporté.';

  @override
  String get inventoryCsvTooltip => 'Exporter en CSV';

  @override
  String get inventoryExportCancelled => 'Export annulé.';

  @override
  String get inventoryHtmlTooltip =>
      'Ouvrir comme modèle HTML (inventaire et liste de contrôle, impression N/B)';

  @override
  String inventoryIntro(String title) {
    return 'Inventaire de « $title » avec valeurs estimées — pour l\'assurance habitation ou déménagement. Les valeurs sont vos estimations, pas une évaluation.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString objets',
      one: '1 objet',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'chargement …';

  @override
  String get inventoryNoBoxes => 'Aucun carton disponible.';

  @override
  String get inventoryOverview => 'Aperçu';

  @override
  String get inventoryPdfPreview => 'Aperçu PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventaire et liste de contrôle – $title';
  }

  @override
  String get inventoryTitle => 'Inventaire d\'assurance';

  @override
  String get keysAdd => 'Clé';

  @override
  String get keysAddTitle => 'Ajouter une clé';

  @override
  String get keysAllHandedOver =>
      'Toutes les clés sont marquées comme remises — aucune ne manque pour une livraison ultérieure.';

  @override
  String keysDeleteMessage(String type) {
    return 'L\'entrée « $type » sera supprimée.';
  }

  @override
  String get keysDeleteTitle => 'Supprimer l\'entrée de clé ?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Livraison ultérieure de clés – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Documenter les clés manquantes (non remises) comme livraison ultérieure (modèle HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Documenter la livraison ultérieure';

  @override
  String get keysEmpty => 'Aucune clé enregistrée pour le moment.';

  @override
  String get keysHandedOver => 'remise';

  @override
  String get keysHandedOverLabel => 'Remise';

  @override
  String get keysLabelLabel => 'Inscription';

  @override
  String get keysNoLabel => 'sans inscription';

  @override
  String get keysNotHandedOver => 'non remise';

  @override
  String get keysQuantityLabel => 'Nombre';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Reçu de clés – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Reçu prérempli pour les clés remises (modèle HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Créer un reçu de clés';

  @override
  String get keysTitle => 'Répertoire des clés';

  @override
  String get keysTypeLabel => 'Type de clé';

  @override
  String get labelsDecreaseStartTooltip => 'Diminuer la position de départ';

  @override
  String get labelsIncreaseStartTooltip => 'Augmenter la position de départ';

  @override
  String get labelsLayoutCompact => 'Compact (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Mise en page :';

  @override
  String get labelsLayoutLarge => 'Grand (2 × 4)';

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
      other:
          '$countString étiquettes au début de la première feuille restent libres.',
      one: '1 étiquette au début de la première feuille reste libre.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Feuille restante : l\'impression commence à l\'étiquette';

  @override
  String get labelsListLayoutNote =>
      'Dans la mise en page en liste, il n\'y a pas d\'emplacements d\'étiquettes fixes — la position de départ n\'y est pas appliquée.';

  @override
  String get labelsNewSheetNote =>
      'Nouvelle feuille : l\'impression commence à la première étiquette.';

  @override
  String get labelsNoneUnprinted =>
      'Aucune étiquette non imprimée. Désactivez l\'interrupteur pour réimprimer toutes les étiquettes.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString sur $totalString cartons sur la feuille';
  }

  @override
  String get labelsOnlyUnprinted =>
      'Uniquement les étiquettes pas encore imprimées';

  @override
  String get labelsShareButton => 'Partager';

  @override
  String get labelsShareSubject => 'Étiquettes QR';

  @override
  String get labelsSheetSaved => 'Feuille d\'étiquettes enregistrée.';

  @override
  String get labelsSheetShared => 'La feuille d\'étiquettes a été partagée.';

  @override
  String get labelsTitle => 'Feuille d\'étiquettes QR';

  @override
  String get landlordAddressLabel => 'Adresse du logement *';

  @override
  String landlordDocTitle(String address) {
    return 'Attestation de logement du bailleur $address';
  }

  @override
  String get landlordFillAll =>
      'Veuillez remplir toutes les indications — l\'aperçu apparaîtra alors ici.';

  @override
  String get landlordLandlordLabel => 'Fournisseur du logement / bailleur *';

  @override
  String get landlordMoveInDateLabel => 'Date d\'emménagement';

  @override
  String get landlordSaveToVault => 'Enregistrer dans le coffre-fort';

  @override
  String get landlordSavedToVault => 'PDF enregistré dans le coffre-fort.';

  @override
  String get landlordSaving => 'Enregistrement en cours …';

  @override
  String get landlordTenantLabel => 'Personne qui emménage (locataire) *';

  @override
  String get ledgerAdd => 'Entrée';

  @override
  String get ledgerAmountLabel => 'Montant';

  @override
  String get ledgerBalance => 'Solde';

  @override
  String get ledgerDateLabel => 'Date';

  @override
  String ledgerDeleteMessage(String title) {
    return 'L\'entrée « $title » sera supprimée.';
  }

  @override
  String get ledgerDeleteTitle => 'Supprimer l\'entrée ?';

  @override
  String get ledgerDeposit => 'Dépôt de garantie';

  @override
  String get ledgerEmpty =>
      'Aucune entrée. Enregistrez ici le dépôt de garantie et les paiements de loyer — ils apparaissent dans le procès-verbal de remise.';

  @override
  String get ledgerEntryTitle => 'Entrée du registre';

  @override
  String get ledgerExpense => 'Dépense';

  @override
  String get ledgerIncoming => 'Entrée (recette)';

  @override
  String get ledgerInvalidAmount => 'Veuillez saisir un montant valide.';

  @override
  String get ledgerLocalNote =>
      'Registre purement local pour le dépôt de garantie et le loyer. Aucun paiement n\'a lieu et aucun IBAN n\'est requis.';

  @override
  String get ledgerNoteLabel => 'Note';

  @override
  String get ledgerRent => 'Loyer';

  @override
  String get ledgerTitleLabel => 'Désignation *';

  @override
  String get legalBackupText =>
      'Les sauvegardes sont chiffrées avec AES-256-GCM ; la clé est dérivée de votre mot de passe via PBKDF2 (210 000 itérations). Il n\'y a pas de récupération de mot de passe : mot de passe perdu = sauvegarde perdue.';

  @override
  String get legalBackupTitle => 'Sauvegarde et mot de passe';

  @override
  String get legalDeadlinesText =>
      'Toutes les échéances (p. ex. déclaration de changement d\'adresse au bureau des citoyens, délais de préavis, demande de réexpédition du courrier) sont des valeurs indicatives sans engagement. Les délais légaux peuvent varier selon le lieu, le contrat et le cas particulier — vérifiez-les localement et dans votre contrat. L\'application ne fournit pas de conseils juridiques.';

  @override
  String get legalDeadlinesTitle =>
      'Échéances dans la liste de contrôle, les documents et les abonnements';

  @override
  String get legalDepositRentText =>
      'Le registre du dépôt de garantie et des loyers est un enregistrement purement privé et local. Aucun paiement n\'a lieu via l\'application, aucun IBAN n\'est requis et aucun service de paiement n\'est intégré.';

  @override
  String get legalDepositRentTitle => 'Dépôt de garantie et loyer';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForme courte (sur chaque PDF de procès-verbal) : $shortText';
  }

  @override
  String get legalHandoverTitle => 'Procès-verbal de remise et signatures';

  @override
  String get legalHashChainText =>
      'Chaque procès-verbal signé contient une chaîne de hachage SHA-256. Elle rend détectables les modifications ultérieures des données enregistrées (vérification possible dans l\'application). Elle n\'empêche pas les modifications et ne remplace pas les procédures notariales ou administratives.';

  @override
  String get legalHashChainTitle => 'Chaîne de hachage';

  @override
  String get legalInventoryText =>
      'Les valeurs enregistrées dans l\'inventaire sont des estimations de l\'utilisateur. Elles ne constituent ni une évaluation ni un engagement d\'un assureur.';

  @override
  String get legalInventoryTitle =>
      'Inventaire d\'assurance et valeurs estimées';

  @override
  String get legalPrivacyText =>
      'UmzugTresor ne collecte aucune donnée, n\'exploite aucun serveur, n\'intègre aucun SDK tiers et ne dispose d\'aucune autorisation pour Internet ou l\'état du réseau. Toutes les données restent localement sur l\'appareil. Les exportations n\'ont lieu que lorsque vous les enregistrez ou les partagez activement via la boîte de dialogue système. La politique de confidentialité complète est jointe au projet sous docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Confidentialité';

  @override
  String get legalRedactionText =>
      'Le masquage fonctionne sur une base matricielle : la page est rendue sous forme d\'image, les zones choisies sont noircies au niveau des pixels, et le résultat est un nouveau PDF sans couche de texte. Le contenu masqué ne figure pas dans le résultat. L\'original reste inchangé sur l\'appareil — vérifiez toujours le résultat avant de le transmettre et ne transmettez jamais l\'original par erreur.';

  @override
  String get legalRedactionTitle => 'Masquage de PDF';

  @override
  String get legalRemindersText =>
      'Les rappels sont planifiés localement avec des alarmes approximatives (vers 09 h 00). Selon le fabricant de l\'appareil et l\'optimisation de la batterie, ils peuvent arriver en retard. Pour les échéances critiques, réglez également votre propre réveil.';

  @override
  String get legalRemindersTitle => 'Rappels';

  @override
  String get legalTitle => 'Mentions légales et remarques';

  @override
  String get metersAdd => 'Compteur';

  @override
  String get metersAddTitle => 'Ajouter un relevé de compteur';

  @override
  String get metersCheckTitle => 'Vérifier le relevé de compteur';

  @override
  String get metersConfirmValue => 'La valeur est correcte — enregistrer';

  @override
  String get metersCourseEmpty =>
      'Aucun relevé de compteur dans les remises de ce logement pour le moment.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Min $min · Max $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Valeur de départ';

  @override
  String get metersCourseTitle => 'Historique des compteurs';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Total $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nouveau relevé *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'Le nouveau relevé ($current) est INFÉRIEUR à l\'ancien relevé ($previous). C\'est inhabituel et peut indiquer une erreur de lecture ou de saisie.\n\nN\'enregistrez que si la valeur est vraiment correcte (p. ex. remplacement du compteur). L\'avertissement confirmé est indiqué dans le procès-verbal.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'Le relevé de compteur pour $type sera supprimé.';
  }

  @override
  String get metersDeleteTitle => 'Supprimer le relevé de compteur ?';

  @override
  String get metersEditTitle => 'Modifier le relevé de compteur';

  @override
  String get metersEmpty =>
      'Aucun relevé de compteur enregistré pour le moment.';

  @override
  String get metersInvalidReading =>
      'Veuillez saisir un nouveau relevé de compteur valide.';

  @override
  String get metersNoPhoto => 'Aucune photo';

  @override
  String get metersNumberLabel => 'Numéro de compteur';

  @override
  String metersNumberSuffix(String number) {
    return 'N° $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Ancien : $old · Nouveau : $current $unit';
  }

  @override
  String get metersPhotoButton => 'Photo';

  @override
  String get metersPhotoPresent => 'Photo disponible';

  @override
  String get metersPreviousLabel => 'Ancien relevé (facultatif)';

  @override
  String get metersTitle => 'Relevés de compteur';

  @override
  String get metersTypeElectricity => 'Électricité';

  @override
  String get metersTypeGas => 'Gaz';

  @override
  String get metersTypeHeating => 'Chauffage';

  @override
  String get metersTypeLabel => 'Type de compteur';

  @override
  String get metersTypeOther => 'Autre';

  @override
  String get metersTypeWaterCold => 'Eau froide';

  @override
  String get metersTypeWaterWarm => 'Eau chaude';

  @override
  String get metersUnitLabel => 'Unité';

  @override
  String get metersWarningLine => '⚠ Avertissement confirmé';

  @override
  String get moneyEnterAmount => 'Veuillez saisir un montant';

  @override
  String get moneyInvalidAmount => 'Montant non valide (p. ex. 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'Le montant ne doit pas être négatif';

  @override
  String get moreAboutText =>
      'Hors ligne d\'abord · sans compte · sans publicité · sans suivi. Toutes les données restent sur cet appareil ; l\'application n\'utilise Internet que pour la vérification des mises à jour.';

  @override
  String get moreBackupSubtitle =>
      'Créer ou restaurer une sauvegarde chiffrée .utvault';

  @override
  String get moreLegalSubtitle =>
      'Avis de responsabilité, échéances, confidentialité';

  @override
  String get moreSearchSubtitle =>
      'Rechercher dans tous les modules (local, FTS5)';

  @override
  String get moreSettingsSubtitle => 'Apparence, rappels, import de photos';

  @override
  String get moreStorageSubtitle =>
      'Voir la consommation de stockage et la vérification des fichiers';

  @override
  String get moreTemplatesSubtitle =>
      'CV, résiliations, facture et plus — choisir un design, remplir, enregistrer en PDF';

  @override
  String get moreTemplatesTitle => 'Modèles et CV';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nMontant : $amount';
  }

  @override
  String get moveCaseChangeButton => 'Changer';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'Le dossier « $title » sera définitivement supprimé avec ses entrées photo.';
  }

  @override
  String get moveCaseDeleteTitle => 'Supprimer le dossier ?';

  @override
  String get moveCaseDeleteTooltip => 'Supprimer le dossier';

  @override
  String get moveCaseFallbackTitle => 'Dossier';

  @override
  String get moveCaseLinkReceiptHint =>
      'Facultatif : lier la facture/le justificatif d\'achat';

  @override
  String get moveCaseNoLink => 'Aucun lien';

  @override
  String get moveCaseNoReceiptLinked => 'Aucun justificatif lié';

  @override
  String get moveCaseNotFound => 'Dossier introuvable.';

  @override
  String get moveCasePhotoImportFailed => 'La photo n\'a pas pu être importée';

  @override
  String get moveCasePhotoRemoveTooltip => 'Retirer la photo';

  @override
  String get moveCasePhotosLoadFailed =>
      'Les photos n\'ont pas pu être chargées';

  @override
  String get moveCasePickReceiptTitle => 'Choisir un justificatif';

  @override
  String get moveCaseSectionPhotos => 'Photos';

  @override
  String get moveCaseSectionReceipt => 'Justificatif d\'achat du coffre-fort';

  @override
  String get moveCaseStatusClosed => 'clôturé';

  @override
  String get moveCaseStatusInProgress => 'en cours de traitement';

  @override
  String get moveCaseStatusOpen => 'ouvert';

  @override
  String get moveCaseStatusResolved => 'résolu';

  @override
  String get moveCaseTypeDamage => 'Dommage';

  @override
  String get moveCaseTypeReturn => 'Retour';

  @override
  String get moveCaseVaultError => 'Le coffre-fort n\'a pas pu être chargé.';

  @override
  String get moveCaseVaultLoading => 'Chargement du coffre-fort …';

  @override
  String get moveCasesAddLabel => 'Dossier';

  @override
  String get moveCasesCreate => 'Créer';

  @override
  String get moveCasesCreateTitle => 'Créer un dossier';

  @override
  String get moveCasesEmpty =>
      'Aucun dossier pour le moment. Enregistrez ici les retours et les dommages — avec photos et justificatif d\'achat du coffre-fort.';

  @override
  String get moveCasesFieldAmount => 'Montant (facultatif)';

  @override
  String get moveCasesFieldDescription => 'Description';

  @override
  String get moveCasesFieldTitle => 'Titre *';

  @override
  String get moveCasesTitle => 'Retours et dommages';

  @override
  String get moveDetailBoxesSubtitle =>
      'Créer des cartons, enregistrer des objets, gérer les statuts';

  @override
  String get moveDetailBoxesTitle => 'Cartons';

  @override
  String get moveDetailCasesSubtitle =>
      'Dossiers avec photos, statut et justificatif d\'achat du coffre-fort';

  @override
  String get moveDetailChecklistSubtitle =>
      'Liste de contrôle de déménagement allemande avec échéances par rapport au jour du déménagement';

  @override
  String get moveDetailCostsSubtitle =>
      'Coûts du déménagement avec barre de progression du budget et justificatifs';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'Le déménagement « $title » sera définitivement supprimé avec tous les cartons, objets, points de la liste de contrôle et coûts.';
  }

  @override
  String get moveDetailDeleteTitle => 'Supprimer le déménagement ?';

  @override
  String get moveDetailFindSubtitle =>
      'Rechercher un objet — emplacement, pièce de destination et statut en un coup d\'œil';

  @override
  String get moveDetailFindTitle => 'Où est … ?';

  @override
  String moveDetailFromAddress(String address) {
    return 'De : $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Exporter l\'inventaire avec les valeurs estimées en PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'Feuille A4 avec repères de coupe en PDF';

  @override
  String get moveDetailMovingDayOpen => 'Jour du déménagement à définir';

  @override
  String get moveDetailScanSubtitle =>
      'Scanner l\'étiquette — le carton s\'ouvre directement (hors ligne)';

  @override
  String get moveDetailTitle => 'Déménagement';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Carton $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDémontage : $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Largeur de porte $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Saisissez un terme de recherche — la recherche s\'effectue dans les cartons, les objets et leurs notes (y compris largeur de porte, cage d\'escalier et démontage). Le tout hors ligne.';

  @override
  String get moveFindFieldLabel => 'Rechercher un objet, une pièce ou une note';

  @override
  String get moveFindHintExample =>
      'p. ex. perceuse, cuisine, cage d\'escalier';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Emplacement : ';

  @override
  String get moveFindNoRoom => 'aucune pièce de destination';

  @override
  String moveFindNotFound(String query) {
    return 'Rien trouvé pour « $query ».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Pièce de destination $room';
  }

  @override
  String get moveFindSearchFailed => 'La recherche n\'a pas pu être exécutée.';

  @override
  String moveFindStairs(String note) {
    return '\nCage d\'escalier/accès : $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Statut : $status';
  }

  @override
  String get moveFindTitle => 'Où est … ?';

  @override
  String get moveFormBudgetLabel => 'Budget (facultatif)';

  @override
  String get moveFormChecklistNote =>
      'Lors de la création, la liste de contrôle de déménagement allemande avec des échéances relatives au jour du déménagement est créée automatiquement.';

  @override
  String get moveFormEditTitle => 'Modifier le déménagement';

  @override
  String get moveFormInvalidAmount => 'Montant non valide';

  @override
  String get moveFormMovingDayLabel => 'Jour du déménagement';

  @override
  String get moveFormMovingDayUnset =>
      'Pas encore défini (les échéances de la liste de contrôle en ont besoin)';

  @override
  String get moveFormNewAddress => 'Nouvelle adresse';

  @override
  String get moveFormNewTitle => 'Nouveau déménagement';

  @override
  String get moveFormOldAddress => 'Ancienne adresse';

  @override
  String get moveFormSaving => 'Enregistrement …';

  @override
  String get moveFormTitleLabel => 'Titre *';

  @override
  String get moveFormTitleRequired => 'Veuillez saisir un titre';

  @override
  String get moveListAddLabel => 'Déménagement';

  @override
  String get moveListEmpty =>
      'Aucun déménagement pour le moment.\nCréez un déménagement — la liste de contrôle de déménagement allemande sera créée automatiquement avec les échéances.';

  @override
  String get moveListTitle => 'Déménagements';

  @override
  String moveListToAddress(String address) {
    return 'Vers : $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Jour du déménagement : $date';
  }

  @override
  String get moveMovingDayOpen => 'Jour du déménagement encore à définir';

  @override
  String get moveNotFound => 'Déménagement introuvable.';

  @override
  String get moveSectionStatus => 'Statut';

  @override
  String get moveStatusActive => 'Actif';

  @override
  String get moveStatusArchived => 'Archivé';

  @override
  String get moveStatusDone => 'Terminé';

  @override
  String get moveStatusPlanning => 'En planification';

  @override
  String get navHandover => 'Remise';

  @override
  String get navMore => 'Plus';

  @override
  String get navMove => 'Déménagement';

  @override
  String get navStart => 'Accueil';

  @override
  String get navVault => 'Coffre-fort';

  @override
  String get notifyChannelDescription =>
      'Rappels des échéances de résiliation et d\'expiration (local, sans serveur).';

  @override
  String get notifyChannelName => 'Rappels d\'échéances';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Échéance : $title';
  }

  @override
  String get notifyDepositBody =>
      'L\'échéance que vous avez fixée pour le remboursement du dépôt de garantie est atteinte — vérifiez l\'état.';

  @override
  String get notifyDepositTitle => 'Dépôt de garantie : remboursement dû';

  @override
  String get notifyExpiryBody =>
      'Le contrat/document expire bientôt — vérifiez-le maintenant.';

  @override
  String get notifyGuaranteeBody =>
      'La fin de garantie que vous avez saisie approche — indication personnelle, pas un conseil juridique.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garantie (indication personnelle) se termine : $title';
  }

  @override
  String get notifyNoticeBody =>
      'Le dernier jour de résiliation approche — vérifiez-le maintenant.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Résilier au plus tard : $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'L\'échéance que vous avez fixée pour le décompte des charges est atteinte — vérifiez l\'état.';

  @override
  String get notifyUtilitiesTitle => 'Décompte des charges : échéance';

  @override
  String get notifyWarrantyBody =>
      'La garantie saisie se termine bientôt — vérifiez-la maintenant.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'La garantie expire : $title';
  }

  @override
  String get offlineNote =>
      'Tout reste sur votre appareil — Internet uniquement pour la vérification des mises à jour, sans compte, sans publicité.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString jours',
      one: '1 jour',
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
      other: '$valueString mois',
      one: '1 mois',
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
      other: '$valueString semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor n\'a besoin ni de compte ni de cloud. Toutes les fonctions s\'exécutent sur cet appareil et toutes les données y restent. L\'application n\'utilise Internet que pour la vérification des mises à jour — un petit fichier de version, sans qu\'aucune donnée ne quitte votre appareil.';

  @override
  String get onboardingPage1Title => 'Hors ligne d\'abord';

  @override
  String get onboardingPage2Text =>
      'Procès-verbaux de remise avec chaîne de hachage et signatures, cartons avec étiquettes QR et scanner, liste de contrôle avec échéances — plus le coffre-fort pour les documents, les abonnements et la carte d\'urgence.';

  @override
  String get onboardingPage2Title => 'Remise, déménagement, coffre-fort';

  @override
  String get onboardingPage3Text =>
      'Comme rien n\'est stocké dans un cloud, vous sauvegardez vos données vous-même : sous forme de fichier .utvault chiffré avec votre mot de passe. Mot de passe perdu = sauvegarde perdue. Créez régulièrement une sauvegarde sous « Plus → Sauvegarde ».';

  @override
  String get onboardingPage3Title => 'La sauvegarde est votre responsabilité';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingWelcome => 'Bienvenue';

  @override
  String get pdfApply => 'Appliquer';

  @override
  String get pdfBackgroundLabel => 'Arrière-plan :';

  @override
  String get pdfBold => 'Gras';

  @override
  String get pdfColorBlack => 'Noir';

  @override
  String get pdfColorBlue => 'Bleu';

  @override
  String get pdfColorChoose => 'Choisir la couleur';

  @override
  String get pdfColorFieldLabel => 'Couleur';

  @override
  String get pdfColorGreen => 'Vert';

  @override
  String get pdfColorGrey => 'Gris';

  @override
  String get pdfColorLabel => 'Couleur :';

  @override
  String get pdfColorPicker => 'Sélecteur de couleur';

  @override
  String get pdfColorRed => 'Rouge';

  @override
  String get pdfColorSampled => 'Couleur prélevée sur la page.';

  @override
  String get pdfColorWhite => 'Blanc';

  @override
  String get pdfColorYellow => 'Jaune';

  @override
  String get pdfContinueToPlacement => 'Continuer vers le placement';

  @override
  String get pdfCoverApplied =>
      'Zone couverte (nouveau fichier de travail). Du texte ou une image peuvent maintenant être placés à cet endroit, ou le résultat exporté.';

  @override
  String get pdfCoverArea => 'Couvrir la zone';

  @override
  String get pdfCoverFailed => 'Échec de la couverture';

  @override
  String get pdfCoverImageHere => 'Placer l\'image ici';

  @override
  String get pdfCoverInfoBody =>
      'Le rectangle est peint en couleur. Le contenu en dessous reste contenu dans le fichier et copiable — pour le supprimer définitivement, veuillez utiliser « Masquer réellement ».';

  @override
  String get pdfCoverInfoTitle => 'Couvrir uniquement visuellement';

  @override
  String get pdfCoverPhotoHint =>
      'Remarque : sur des photos ou des motifs, la couverture peut être visible. Pour de tels endroits, « Masquer » est le choix le plus propre.';

  @override
  String get pdfCoverPlaceTextTitle => 'Placer du texte à cet endroit';

  @override
  String get pdfCoverTextHere => 'Placer le texte ici';

  @override
  String get pdfDragAreaHint => 'Dessinez la zone avec le doigt ou la souris :';

  @override
  String get pdfDuplicate => 'Dupliquer';

  @override
  String get pdfEditAddTextBlock => 'Ajouter un bloc de texte';

  @override
  String get pdfEditAllHidden => 'Tous les éléments sont masqués.';

  @override
  String get pdfEditApplyElements => 'Écrire les éléments sur la page';

  @override
  String get pdfEditApplyFailed => 'Échec de l\'application';

  @override
  String get pdfEditElementsHeading => 'Éléments (ordre de dessin) :';

  @override
  String get pdfEditElementsMode => 'Éléments';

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
      other: '$countString éléments',
      one: '1 élément',
    );
    return '$_temp0 écrit(s) sur la page $pageString (nouveau fichier).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'La police est reproduite aussi fidèlement que possible. La police d\'origine n\'est contenue que partiellement dans le fichier et ne peut pas être réutilisée exactement.';

  @override
  String get pdfEditInfoBody =>
      '« Modifier la ligne » : touchez une ligne de texte et remplacez-la visuellement — le texte d\'origine reste contenu dans le fichier et peut toujours être trouvé et copié ; la suppression définitive n\'est possible que via « Masquer ». « Éléments » : placer du nouveau texte, des images et des signatures sur la page. La signature est insérée comme image — pas de signature numérique (cryptographique).';

  @override
  String get pdfEditInfoTitle => 'Deux voies sur une page';

  @override
  String get pdfEditLineMode => 'Modifier la ligne';

  @override
  String get pdfEditLineReplaced =>
      'Ligne remplacée (nouveau fichier). Le texte d\'origine reste contenu dans le fichier et copiable.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lignes de texte détectées — touchez une ligne.',
      one: '1 ligne de texte détectée — touchez une ligne.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Un texte de remplacement plus long n\'est pas automatiquement renvoyé à la ligne comme dans Word. Vérifiez après le remplacement que tout tient sur la page.';

  @override
  String get pdfEditNewLineText => 'Nouveau texte de ligne';

  @override
  String get pdfEditNoLineHere => 'Aucune ligne de texte à cet endroit.';

  @override
  String get pdfEditNoTextLayer =>
      'Cette page n\'a pas de couche de texte (scan) — la modification de ligne n\'est pas possible, les éléments si.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original : $fontName → redessiné en $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'La page n\'a pas pu être chargée';

  @override
  String get pdfEditReplaceAction => 'Remplacer';

  @override
  String get pdfEditReplaceLineTitle => 'Remplacer la ligne (visuellement)';

  @override
  String get pdfEditShowLines => 'Afficher les lignes détectées';

  @override
  String get pdfEditTitle => 'Modifier la page';

  @override
  String get pdfEditToggleVisibility => 'Afficher/masquer';

  @override
  String get pdfEditUnknownFont => 'police inconnue';

  @override
  String get pdfEnterText => 'Veuillez saisir un texte.';

  @override
  String get pdfExportCancelled => 'Export annulé.';

  @override
  String get pdfExportCancelledShort => 'Annulé.';

  @override
  String get pdfExportCurrent => 'Exporter l\'état actuel';

  @override
  String get pdfExportCurrentSaved => 'État actuel enregistré.';

  @override
  String get pdfExportCurrentShared => 'L\'état actuel a été partagé.';

  @override
  String get pdfExportFileSaved => 'Fichier enregistré.';

  @override
  String get pdfExportFileShared => 'Le fichier a été partagé.';

  @override
  String get pdfExportNewPdfSaved => 'Nouveau PDF enregistré.';

  @override
  String get pdfExportNewPdfShared => 'Le nouveau PDF a été partagé.';

  @override
  String get pdfExportPdfSaved => 'PDF enregistré.';

  @override
  String get pdfExportPdfShared => 'Le PDF a été partagé.';

  @override
  String get pdfExportRedactedSaved => 'PDF masqué enregistré.';

  @override
  String get pdfExportRedactedShared => 'Le PDF masqué a été partagé.';

  @override
  String get pdfExportResult => 'Exporter le résultat';

  @override
  String get pdfExportResultInAppFolder =>
      'Le résultat se trouve dans le dossier de l\'application (export annulé).';

  @override
  String get pdfExportStampedSaved => 'PDF tamponné enregistré.';

  @override
  String get pdfExportStampedShared => 'Le PDF tamponné a été partagé.';

  @override
  String get pdfEyedropper => 'Pipette';

  @override
  String get pdfImage => 'Image';

  @override
  String get pdfItalic => 'Italique';

  @override
  String get pdfLine => 'Ligne';

  @override
  String get pdfLoadFailed => 'Le PDF n\'a pas pu être lu';

  @override
  String get pdfLock => 'Verrouiller';

  @override
  String get pdfMoveDown => 'Vers le bas';

  @override
  String get pdfMoveUp => 'Vers le haut';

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
      'Ce PDF ne contient ni annotations ni champs de formulaire.';

  @override
  String get pdfObjectsEmptyTitle => 'Aucun objet disponible';

  @override
  String get pdfObjectsFormFields => 'Champs de formulaire';

  @override
  String get pdfObjectsInfoBody =>
      'Les objets retirés sont vraiment absents du résultat (pas de peinture par-dessus). Les champs de formulaire n\'apparaissent pas en plus comme annotations — leur annotation widget est retirée avec le champ.';

  @override
  String get pdfObjectsInfoTitle => 'Annotations et champs de formulaire';

  @override
  String get pdfObjectsLoadFailed => 'Les objets n\'ont pas pu être lus';

  @override
  String get pdfObjectsRemoveConfirm => 'Retirer';

  @override
  String get pdfObjectsRemoveFailed => 'Échec du retrait';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objets seront retirés d\'une nouvelle copie de travail. L\'original reste inchangé.',
      one:
          '1 objet sera retiré d\'une nouvelle copie de travail. L\'original reste inchangé.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Retirer la sélection ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Retirer les objets ?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objets retirés (nouveau fichier de travail). Exportez le résultat si tout convient.',
      one:
          '1 objet retiré (nouveau fichier de travail). Exportez le résultat si tout convient.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Retirer des objets';

  @override
  String get pdfObjectsUnnamed => '(sans nom)';

  @override
  String get pdfPageColon => 'Page :';

  @override
  String get pdfPageLoadFailed => 'La page n\'a pas pu être rendue';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Appliquer l\'ordre';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString pages seront retirées de la copie de travail (l\'original reste inchangé).',
      one:
          '1 page sera retirée de la copie de travail (l\'original reste inchangé).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Supprimer la sélection';

  @override
  String get pdfPagesDeleteTitle => 'Supprimer les pages ?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages supprimées.',
      one: '1 page supprimée.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Supprimer, trier, pivoter et diviser les pages fonctionne de manière structurelle — le texte des pages reste du texte. Modifier le texte existant n\'est pas possible. L\'original reste inchangé ; exportez le résultat à la fin.';

  @override
  String get pdfPagesInfoTitle => 'Le texte est conservé';

  @override
  String get pdfPagesOrderApplied => 'Nouvel ordre appliqué.';

  @override
  String get pdfPagesRotateFirst => 'Pivoter (première sélection)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString pivotée de 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pages sélectionnées.',
      one: '1 page sélectionnée.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Diviser à la sélection';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Plage de pages $startString–$endString enregistrée comme fichier distinct.';
  }

  @override
  String get pdfPagesSplitShared => 'La plage a été partagée.';

  @override
  String get pdfPagesTapToSelect => 'Touchez les pages pour les sélectionner.';

  @override
  String get pdfPagesTitle => 'Gérer les pages';

  @override
  String get pdfPick => 'Sélectionner un PDF';

  @override
  String pdfPickOther(String name) {
    return 'Sélectionner un autre PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Placer une image';

  @override
  String get pdfPlaceTextTitle => 'Placer du texte';

  @override
  String get pdfPlacementApply => 'Placer et exporter comme nouveau PDF';

  @override
  String get pdfPlacementFailed => 'Échec du placement';

  @override
  String get pdfPlacementHint =>
      'Faites glisser l\'élément avec le doigt, redimensionnez-le avec la poignée d\'angle en bas à droite. L\'original reste inchangé — le résultat est un nouveau fichier.';

  @override
  String get pdfPlacementUnknownElement => 'Élément inconnu.';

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

    return 'Position : $xString × $yString pt · Largeur : $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Couvrir le rectangle en couleur, puis placer du texte/une image';

  @override
  String get pdfProCreatePdf => 'Créer un PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Composer des pages vierges (texte, image, formes) et les enregistrer dans le coffre-fort';

  @override
  String get pdfProCurrentDate => 'Date actuelle';

  @override
  String get pdfProEnterStampText =>
      'Veuillez d\'abord saisir un texte de tampon.';

  @override
  String get pdfProFavorites => 'Favoris';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Les favoris de tampon n\'ont pas pu être chargés';

  @override
  String get pdfProInfoBody =>
      'PDF Pro fonctionne de manière structurelle : le texte existant est conservé et copiable. Limite honnête : le texte existant ne peut être remplacé que visuellement (couvrir et réécrire) — le texte d\'origine reste alors contenu dans le fichier ; la suppression définitive n\'est possible que via le masquage matriciel. L\'original reste toujours inchangé.';

  @override
  String get pdfProInfoTitle => 'Véritable édition avec couche de texte';

  @override
  String get pdfProManagePagesSubtitle =>
      'Supprimer, réordonner, pivoter, diviser — avec aperçu';

  @override
  String get pdfProManageSignatures => 'Gérer les signatures enregistrées';

  @override
  String get pdfProManageSignaturesSubtitle => 'Créer, voir, supprimer';

  @override
  String get pdfProObjectsSubtitle =>
      'Lister et supprimer les annotations et champs de formulaire';

  @override
  String get pdfProPageEditor => 'Modifier la page (éditeur)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Toucher une ligne et la remplacer — ou placer du texte, des images et des signatures sur la page';

  @override
  String get pdfProPageNumbers => 'Numéros de page (« Page X sur Y »)';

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
    return 'Sélectionner un autre PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle =>
      'Photo ou image à partir d\'un fichier';

  @override
  String get pdfProPlaceSignature => 'Placer une signature enregistrée';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Insérer une signature réutilisable';

  @override
  String get pdfProPlaceStamp => 'Placer un tampon';

  @override
  String get pdfProPlaceStampSubtitle => 'Texte dans un cadre, rouge ou gris';

  @override
  String get pdfProPlaceTextSubtitle => 'Texte libre avec taille et couleur';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Rechercher du texte, le couvrir et le réécrire — le texte d\'origine reste contenu dans le fichier';

  @override
  String get pdfProSaveFavorite => 'Enregistrer comme favori';

  @override
  String get pdfProStampAction => 'Tamponner';

  @override
  String get pdfProStampAllTitle => 'Tamponner sur toutes les pages';

  @override
  String get pdfProStampPages => 'Tamponner les numéros de page / la date';

  @override
  String get pdfProStampPagesSubtitle =>
      'Sur toutes les pages, en bas au centre';

  @override
  String get pdfRectangle => 'Rectangle';

  @override
  String get pdfReplaceAnyway => 'Remplacer quand même';

  @override
  String get pdfReplaceApplyExport => 'Remplacer et exporter comme nouveau PDF';

  @override
  String get pdfReplaceBgSampled =>
      'Couleur d\'arrière-plan prélevée sur la page.';

  @override
  String get pdfReplaceCaseSensitive => 'Respecter la casse';

  @override
  String get pdfReplaceEnterQuery => 'Veuillez saisir un texte de recherche.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Veuillez saisir un texte de remplacement.';

  @override
  String get pdfReplaceFailed => 'Échec du remplacement';

  @override
  String get pdfReplaceFontNote =>
      'La police est reproduite aussi fidèlement que possible. La police d\'origine n\'est contenue que partiellement dans le fichier et ne peut pas être réutilisée exactement. Un texte de remplacement plus long n\'est pas automatiquement renvoyé à la ligne comme dans Word — vérifiez après le remplacement que tout tient sur la page.';

  @override
  String get pdfReplaceFontSizePositive =>
      'La taille de police doit être supérieure à 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString correspondances trouvées. Touchez une correspondance marquée pour la remplacer.',
      one:
          '1 correspondance trouvée. Touchez une correspondance marquée pour la remplacer.',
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
      other: '$countString correspondances sur cette page',
      one: '1 correspondance sur cette page',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'Le nouveau texte est écrit par-dessus l\'endroit couvert. Le texte d\'origine reste contenu dans le fichier et peut toujours être trouvé et copié. Pour supprimer définitivement du texte, utilisez « Masquer ».';

  @override
  String get pdfReplaceInfoTitle => 'Remplacement visuel';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Aucune correspondance pour « $query ».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Aucune correspondance pour « $query ». Remarque : la/les page(s) $pages n\'ont pas de couche de texte (scan) — la recherche n\'y est pas possible.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' La/les page(s) $pages n\'ont pas de couche de texte (scan) et n\'ont pas été parcourues.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nLe remplacement peut donc être visible dans le document. Remplacer quand même ?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'Le remplacement peut être visible';

  @override
  String get pdfReplaceReplacementLabel => 'Texte de remplacement';

  @override
  String get pdfReplaceSearchLabel => 'Texte de recherche';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Veuillez d\'abord sélectionner une correspondance.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Sélectionné : « $text » (page $pageString';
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
  String get pdfReplaceTitle => 'Remplacer le texte (visuellement)';

  @override
  String get pdfSaveSafTooltip => 'Enregistrer le PDF (SAF)';

  @override
  String get pdfSaved => 'PDF enregistré.';

  @override
  String get pdfSearchButton => 'Rechercher';

  @override
  String get pdfSearchFailed => 'Échec de la recherche';

  @override
  String pdfSelectedElement(String label) {
    return 'Sélectionné : $label';
  }

  @override
  String get pdfShareTooltip => 'Partager le PDF';

  @override
  String get pdfShared => 'Le PDF a été partagé.';

  @override
  String get pdfSignature => 'Signature';

  @override
  String get pdfSizePtLabel => 'Taille (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Taille : $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Touchez la page …';

  @override
  String get pdfText => 'Texte';

  @override
  String get pdfTextColorLabel => 'Couleur du texte :';

  @override
  String get pdfToolsCompress => 'Compresser le PDF';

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

    return 'Le résultat ($resultBytesString octets) n\'est pas plus petit que l\'original ($originalBytesString octets). Rien n\'a été exporté — l\'original reste le meilleur fichier.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Réencoder les pages comme images — honnêtement, avec comparaison des tailles';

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

    return 'Compressé : $originalBytesString → $resultBytesString octets.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Intégrer une signature';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Placer librement une signature enregistrée ou nouvelle sur la page (pas de signature qualifiée)';

  @override
  String get pdfToolsHowBody =>
      'Les pages sont traitées sur l\'appareil comme des images. Le résultat est un nouveau PDF sans couche de texte (les pages ne sont pas interrogeables) et sans les métadonnées de l\'original. L\'original reste toujours inchangé.';

  @override
  String get pdfToolsHowTitle => 'Comment fonctionnent les outils';

  @override
  String get pdfToolsMerge => 'Fusionner des PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Plusieurs PDF en un seul PDF dans l\'ordre choisi';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Fusionné : $countString PDF → nouveau fichier créé.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Placer du texte, des tampons et des images, gérer les pages — la couche de texte est conservée';

  @override
  String get pdfToolsProcessing =>
      'Traitement en cours — les grands PDF prennent un moment.';

  @override
  String get pdfToolsRedact => 'Masquer réellement (rédaction)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Les zones sont supprimées comme pixels — pas seulement peintes par-dessus';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Dessiner des signatures une fois et les utiliser aussi souvent que vous le souhaitez';

  @override
  String get pdfToolsSelectAtLeastTwo =>
      'Veuillez sélectionner au moins 2 PDF.';

  @override
  String get pdfToolsTitle => 'Outils PDF';

  @override
  String get pdfUnlock => 'Déverrouiller';

  @override
  String get redactApply => 'Appliquer';

  @override
  String get redactApplyExport => 'Masquer et exporter comme nouveau PDF';

  @override
  String get redactConfirmLabel => 'Masquer';

  @override
  String get redactConfirmMessage =>
      'Les zones marquées seront noircies durablement comme pixels sur une copie matricielle de la page. Le résultat est un nouveau PDF sans couche de texte ; l\'original reste inchangé. Vérifiez le résultat avant de le transmettre.';

  @override
  String get redactConfirmTitle => 'Masquer vraiment ?';

  @override
  String get redactDeleteProfileTooltip => 'Supprimer le profil';

  @override
  String get redactDragHint =>
      'Dessinez les zones avec le doigt ou la souris :';

  @override
  String get redactFailed => 'Échec du masquage';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zones',
      one: '1 zone',
    );
    return 'Les zones actuelles sur cette page seront remplacées par les $_temp0 du profil. Les profils sont indépendants de la page (coordonnées relatives) : sur des pages d\'un autre format, les zones sont relativement au même endroit, mais peuvent couvrir d\'autres contenus — vérifiez les marquages avant de masquer.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Appliquer le profil « $name » ?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'Le profil « $name » est endommagé';
  }

  @override
  String get redactProfileDeleteFailed => 'Le profil n\'a pas pu être supprimé';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Supprimer vraiment le profil « $name » ?';
  }

  @override
  String get redactProfileDeleteTitle => 'Supprimer le profil ?';

  @override
  String redactProfileEmpty(String name) {
    return 'Le profil « $name » n\'a aucune zone.';
  }

  @override
  String get redactProfileNameLabel =>
      'Nom du profil (p. ex. copie de pièce d\'identité)';

  @override
  String get redactProfileSaveFailed => 'Le profil n\'a pas pu être enregistré';

  @override
  String get redactProfileSaveTitle => 'Enregistrer le profil';

  @override
  String redactProfileSaved(String name) {
    return 'Profil « $name » enregistré.';
  }

  @override
  String get redactProfilesLoadFailed =>
      'Les profils n\'ont pas pu être chargés';

  @override
  String get redactProfilesNote =>
      'Les profils sont indépendants de la page (coordonnées relatives). L\'application remplace les zones de la page actuellement sélectionnée — toujours uniquement après confirmation.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zones',
      one: '1 zone',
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

    return 'Zone $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Désignation de la zone $indexString';
  }

  @override
  String get redactRemoveRegion => 'Retirer la zone';

  @override
  String get redactSaveRegionsAsProfile => 'Enregistrer les zones comme profil';

  @override
  String get redactSavedProfiles => 'Profils enregistrés';

  @override
  String get redactTitle => 'Masquer réellement';

  @override
  String get redactVerifyButton =>
      'Vérifier le masquage (contrôle de vérification)';

  @override
  String get redactVerifyCoveredTitle => 'Termes couverts dans l\'original :';

  @override
  String get redactVerifyFailed => 'Échec du contrôle de vérification';

  @override
  String get redactVerifyImportant =>
      'Important : le contrôle examine la couche de texte. Il ne peut pas voir ce qui resterait lisible dans l\'image elle-même — comparez la liste de termes ci-dessus avec l\'image du résultat avant de le transmettre.';

  @override
  String get redactVerifyNoText =>
      'Il n\'y avait pas de texte lisible sous les zones masquées (p. ex. scan sans couche de texte) — le contrôle de texte n\'a pu vérifier aucun terme. Vérifiez vous-même l\'image du résultat.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Couvert seulement partiellement — veuillez vérifier dans l\'image du résultat : $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Tous les termes couverts sont introuvables dans le résultat.';

  @override
  String get redactVerifyRasterNote =>
      'Le résultat est une image matricielle sans couche de texte — les termes n\'y sont ni interrogeables ni copiables.';

  @override
  String get redactVerifyTitle => 'Contrôle de vérification du masquage';

  @override
  String redactVerifyWarning(String terms) {
    return 'Avertissement : ces termes ont encore été trouvés dans le résultat : $terms';
  }

  @override
  String get redactWhyBody =>
      'Peindre simplement par-dessus laisse le texte dans le PDF — il reste copiable. Ici, la page est rendue comme image et les zones sont remplacées comme pixels. Prix : le résultat est un PDF image sans couche de texte et non interrogeable. L\'original reste toujours inchangé.';

  @override
  String get redactWhyTitle => 'Pourquoi le masquage matriciel ?';

  @override
  String get reminderAddButton => 'Ajouter un rappel';

  @override
  String get reminderAnchorContractEnd => 'Fin du contrat';

  @override
  String get reminderAnchorFieldLabel => 'Point de référence';

  @override
  String get reminderAnchorNoticeDay => 'Jour de résiliation';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset avant : $anchor → date d\'ancrage manquante';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset avant → rappel le $date';
  }

  @override
  String get reminderValueFieldLabel => 'Valeur';

  @override
  String get reminderWholeNumberError =>
      'Veuillez saisir un nombre entier à partir de 1.';

  @override
  String get roomsAdd => 'Pièce';

  @override
  String get roomsAddDefect => 'Ajouter un défaut';

  @override
  String get roomsAddTitle => 'Ajouter une pièce';

  @override
  String get roomsConditionDefect => 'Défauts';

  @override
  String get roomsConditionHeader => 'État';

  @override
  String roomsConditionLine(String condition) {
    return 'État : $condition';
  }

  @override
  String get roomsConditionOk => 'en ordre';

  @override
  String get roomsConditionOpen => 'ouvert';

  @override
  String get roomsConditionUninspected => 'non vérifié';

  @override
  String get roomsDefectCostHelper =>
      'Pour le décompte du dépôt de garantie lors de la sortie ; vide = non chiffré.';

  @override
  String get roomsDefectCostInvalid => 'Montant non valide (p. ex. 120,50)';

  @override
  String get roomsDefectCostLabel => 'Coûts de réparation (facultatif)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'Le défaut « $title » sera supprimé avec toutes les photos.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Supprimer le défaut ?';

  @override
  String get roomsDefectDeleteTooltip => 'Supprimer le défaut';

  @override
  String get roomsDefectDescLabel => 'Description';

  @override
  String get roomsDefectEditTitle => 'Modifier le défaut';

  @override
  String get roomsDefectTitleLabel => 'Désignation *';

  @override
  String get roomsDefectsHeader => 'Défauts';

  @override
  String get roomsDeleteRoom => 'Supprimer la pièce';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'La pièce « $name » sera supprimée avec tous les défauts et photos.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Supprimer la pièce ?';

  @override
  String get roomsEmpty => 'Aucune pièce disponible.';

  @override
  String get roomsNameLabel => 'Nom de la pièce';

  @override
  String get roomsNoDefects => 'Aucun défaut dans cette pièce.';

  @override
  String get roomsNotFound => 'Pièce introuvable.';

  @override
  String get roomsPhotoImportFailed => 'La photo n\'a pas pu être importée';

  @override
  String get roomsPhotosLoadFailed => 'Les photos n\'ont pas pu être chargées';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Coûts de réparation : $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Coûts de réparation : non chiffrés';

  @override
  String get roomsRoom => 'Pièce';

  @override
  String get roomsTitle => 'Pièces et défauts';

  @override
  String get save => 'Enregistrer';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Ce carton n\'a pas été trouvé (carton $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Code QR étranger (ne sera pas exécuté) :\n$code';
  }

  @override
  String get scanHint =>
      'Placez l\'étiquette d\'un carton dans le cadre — le carton s\'ouvre directement. Fonctionne entièrement hors ligne.';

  @override
  String get scanTitle => 'Scanner le code QR';

  @override
  String get scanTorchTooltip => 'Lampe torche';

  @override
  String get search => 'Recherche';

  @override
  String get searchBoxGone => 'Le carton n\'existe plus.';

  @override
  String get searchBoxItems => 'Contenu des cartons';

  @override
  String get searchBoxes => 'Cartons';

  @override
  String get searchChecklist => 'Liste de contrôle';

  @override
  String get searchDocuments => 'Documents';

  @override
  String get searchEmptyPrompt =>
      'Saisissez un terme de recherche pour parcourir tous les modules.';

  @override
  String get searchEntryGone => 'L\'entrée n\'existe plus.';

  @override
  String get searchFieldLabel => 'Rechercher';

  @override
  String get searchHandovers => 'Remises';

  @override
  String get searchHintExample =>
      'p. ex. robot de cuisine, contrat de location, changement d\'adresse …';

  @override
  String get searchLedger => 'Écritures';

  @override
  String get searchLocalNote =>
      'La recherche s\'effectue entièrement sur cet appareil (index FTS5). Aucune donnée n\'est envoyée.';

  @override
  String get searchNoDetailPage =>
      'Il n\'y a pas de page de détail pour ce résultat.';

  @override
  String searchNoResults(String query) {
    return 'Aucun résultat pour « $query ».';
  }

  @override
  String get searchOther => 'Autres';

  @override
  String get searchSubscriptions => 'Abonnements et contrats';

  @override
  String get searchTaskGone => 'La tâche n\'existe plus.';

  @override
  String get searchTemplateDrafts => 'Brouillons de modèles';

  @override
  String get seedItemBroadcastFee => 'Transférer la redevance audiovisuelle';

  @override
  String get seedItemCarInsurance =>
      'Réimmatriculer le véhicule (le cas échéant), changer l\'adresse auprès des assurances';

  @override
  String get seedItemDefrostFridge =>
      'Dégivrer le réfrigérateur, consommer les produits congelés';

  @override
  String get seedItemDepositReturn =>
      'Suivre le remboursement du dépôt de garantie de l\'ancien logement';

  @override
  String get seedItemDepositReturnDesc =>
      'À documenter dans le registre du dépôt de garantie de la remise.';

  @override
  String get seedItemHandoverProtocol =>
      'Procès-verbal de remise de l\'ancien et du nouveau logement avec photos + signature';

  @override
  String get seedItemInternet =>
      'Transférer ou souscrire à nouveau Internet/téléphone';

  @override
  String get seedItemKeyHandoverDates =>
      'Convenir des rendez-vous de remise des clés ancien/nouveau';

  @override
  String get seedItemLeaseSigned =>
      'Contrat de location du nouveau logement signé, dépôt de garantie clarifié';

  @override
  String get seedItemMailForwarding =>
      'Mettre en place une demande de réexpédition du courrier à la poste';

  @override
  String get seedItemMeterPhotos =>
      'Photographier les relevés de compteur de l\'ancien logement';

  @override
  String get seedItemMeterPhotosDesc =>
      'À enregistrer de préférence directement dans le module Remise.';

  @override
  String get seedItemMovers =>
      'Réserver une entreprise de déménagement/un transport ou organiser des aides';

  @override
  String get seedItemMovingDay =>
      'Jour du déménagement : compter les cartons, scanner les QR lors du chargement/déchargement';

  @override
  String get seedItemNamePlates =>
      'Plaques nominatives sur la sonnette/la boîte aux lettres, vérifier le logement pour d\'éventuels défauts';

  @override
  String get seedItemNotifyAddress =>
      'Informer l\'employeur, la caisse d\'assurance maladie et la banque de la nouvelle adresse';

  @override
  String get seedItemPackingSupplies =>
      'Se procurer cartons, emballage, étiquettes ; faire du tri';

  @override
  String get seedItemRegistration =>
      'Déclaration de changement d\'adresse au bureau des citoyens';

  @override
  String get seedItemRegistrationDesc =>
      'Délai habituel : 14 jours après l\'emménagement — veuillez vérifier localement.';

  @override
  String get seedItemStandingOrders =>
      'Vérifier les virements permanents et les abonnements pour la nouvelle adresse/les coûts';

  @override
  String get seedItemTerminateOld =>
      'Résilier l\'ancien logement dans les délais';

  @override
  String get seedItemTerminateOldDesc =>
      'Vérifiez le délai dans votre propre contrat de location.';

  @override
  String get seedItemUnpackInventory =>
      'Tous les cartons déballés ? Exporter l\'inventaire pour l\'assurance habitation';

  @override
  String get seedItemUtilities =>
      'Électricité/gaz : résilier l\'ancien, souscrire le nouveau';

  @override
  String get seedItemUtilitiesDesc =>
      'Noter les relevés de compteur le jour de la remise (module Remise).';

  @override
  String get seedKeyTypeBasement => 'Cave';

  @override
  String get seedKeyTypeFlat => 'Logement';

  @override
  String get seedKeyTypeFrontDoor => 'Porte d\'entrée';

  @override
  String get seedKeyTypeGarage => 'Garage';

  @override
  String get seedKeyTypeMailbox => 'Boîte aux lettres';

  @override
  String get seedKeyTypeOther => 'Autres';

  @override
  String get seedRoomBalcony => 'Balcon/Terrasse';

  @override
  String get seedRoomBasement => 'Cave';

  @override
  String get seedRoomBathroom => 'Salle de bain';

  @override
  String get seedRoomBedroom => 'Chambre';

  @override
  String get seedRoomGarage => 'Garage/Place de parking';

  @override
  String get seedRoomHallway => 'Couloir';

  @override
  String get seedRoomKidsRoom => 'Chambre d\'enfant';

  @override
  String get seedRoomKitchen => 'Cuisine';

  @override
  String get seedRoomLivingRoom => 'Séjour';

  @override
  String get seedRoomOffice => 'Bureau';

  @override
  String get seedRoomStorage => 'Débarras';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsBackupReminderSubtitle =>
      'Remarque si aucune sauvegarde n\'a jamais été créée ou aucune depuis plus de 30 jours.';

  @override
  String get settingsBackupReminderTitle =>
      'Rappel de sauvegarde sur l\'écran d\'accueil';

  @override
  String get settingsBrowserOpenFailed =>
      'Le navigateur n\'a pas pu être ouvert — veuillez ouvrir l\'adresse ci-dessus manuellement.';

  @override
  String get settingsCheckUpdates => 'Rechercher des mises à jour';

  @override
  String get settingsCopyDiagnostics => 'Copier les informations de diagnostic';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copie la version de l\'application et les informations de l\'appareil dans le presse-papiers. Rien n\'est envoyé automatiquement.';

  @override
  String get settingsDiagnosticsCopied => 'Informations de diagnostic copiées.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersion du schéma : $schemaString\nPlateforme : Android (hors ligne)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Bloque complètement la vérification des mises à jour : aucun accès à Internet n\'a lieu — pas même pour « Rechercher des mises à jour ».';

  @override
  String get settingsForceOfflineTitle => 'Forcer le mode hors ligne';

  @override
  String get settingsInstalledVersion => 'Version installée';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageHint =>
      'Langue de l\'interface de l\'application. « Langue du système » adopte la langue de votre appareil si elle est prise en charge, sinon l\'anglais.';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsOpenReleasePage => 'Ouvrir la page de version';

  @override
  String get settingsReminderLeadEmpty =>
      'Veuillez indiquer au moins un délai d\'anticipation valide.';

  @override
  String get settingsReminderLeadHelper =>
      'P. ex. « 14,3 » = 14 et 3 jours avant l\'échéance. Des alarmes approximatives sont utilisées (pas de réveil exact) ; les rappels arrivent vers 09 h 00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Veuillez indiquer uniquement des nombres entiers, séparés par des virgules — non enregistré.';

  @override
  String get settingsReminderLeadLabel =>
      'Délai d\'anticipation des rappels (jours, séparés par des virgules)';

  @override
  String get settingsReminderLeadSaved => 'Délai d\'anticipation enregistré.';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsSectionDiagnostics => 'Diagnostic';

  @override
  String get settingsSectionPhotos => 'Photos';

  @override
  String get settingsSectionReminders => 'Rappels';

  @override
  String get settingsSectionUpdates => 'Mises à jour';

  @override
  String get settingsStripExifSubtitle =>
      'Supprime notamment les positions GPS des photos importées. Modifiable par photo dans la boîte de dialogue d\'import.';

  @override
  String get settingsStripExifTitle =>
      'Supprimer les données EXIF à l\'import (par défaut)';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeSystem => 'Par défaut du système';

  @override
  String settingsUpdateAvailable(String version) {
    return 'La version $version est disponible';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'La version $version est disponible.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'La vérification des mises à jour est bloquée par le mode hors ligne forcé.';

  @override
  String get settingsUpdateCheckFailed =>
      'Vérification impossible pour le moment (pas de réseau ou serveur injoignable) — l\'application continue de fonctionner normalement hors ligne.';

  @override
  String get settingsUpdateInfoText =>
      'L\'application fonctionne entièrement hors ligne. Seule la vérification des mises à jour utilise Internet : elle télécharge un petit fichier de version et compare la version — aucune donnée de votre appareil n\'est envoyée. Vous téléchargez vous-même les mises à jour via la page de version ; l\'application n\'installe rien d\'elle-même.';

  @override
  String get settingsUpdateUpToDate => 'Vous êtes à jour.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Signer quand même';

  @override
  String get signBackToCheck => 'Retour à la vérification';

  @override
  String get signBothRequired =>
      'Les deux signatures sont requises (veuillez signer correctement, pas seulement toucher).';

  @override
  String get signChooseTitle => 'Choisir une signature';

  @override
  String get signClearSignature => 'Effacer la signature';

  @override
  String get signConfirmMessage =>
      'Après la signature, le procès-verbal est verrouillé et ne peut plus être modifié. La chaîne de hachage est gelée. Les corrections ne sont ensuite possibles que sous forme de nouvelle version.';

  @override
  String get signConfirmTitle => 'Signer la remise ?';

  @override
  String signCreatedOn(String date) {
    return 'Créée le $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'La signature « $name » sera supprimée avec ses fichiers. Les PDF déjà créés restent inchangés.';
  }

  @override
  String get signDeleteTitle => 'Supprimer la signature ?';

  @override
  String get signDeleteTooltip => 'Supprimer la signature';

  @override
  String get signDeleted => 'Signature supprimée.';

  @override
  String get signDisclaimerShort =>
      'Les signatures sont des signatures électroniques simples et non une signature électronique qualifiée selon eIDAS. La chaîne de hachage rend les modifications ultérieures détectables.';

  @override
  String get signDisclaimerTime =>
      'Remarque : les indications horaires proviennent de l\'horloge de l\'appareil et ne sont pas infalsifiables. Les signatures ne sont pas une signature électronique qualifiée selon eIDAS.';

  @override
  String get signDrawNew => 'Dessiner à nouveau';

  @override
  String get signDrawNewEllipsis => 'Dessiner à nouveau …';

  @override
  String get signDrawTitle => 'Dessiner une signature';

  @override
  String get signEmptyOrTooShort => 'La signature est vide ou trop courte.';

  @override
  String get signEmptyText =>
      'Aucune signature enregistrée pour le moment.\nDessinez une signature et utilisez-la aussi souvent que vous le souhaitez pour l\'intégrer dans des PDF.';

  @override
  String get signFileMissing => 'Fichier manquant !';

  @override
  String get signImageNote =>
      'La signature est insérée comme image. Ce n\'est pas une signature numérique (cryptographique).';

  @override
  String get signIncompleteText =>
      'Ces points manquent encore. Vous pouvez maintenant revenir à la vérification ou signer quand même en toute connaissance de cause.';

  @override
  String get signIncompleteTitle => 'Le procès-verbal est encore incomplet';

  @override
  String get signInfoBody =>
      'Dessinez une fois, placez sur des pages PDF aussi souvent que vous le souhaitez. Seul le dessin des traits (transparent) est enregistré — ce n\'est pas une signature électronique qualifiée selon eIDAS.';

  @override
  String get signInfoTitle => 'À quoi servent les signatures enregistrées ?';

  @override
  String get signIntro =>
      'Les deux parties signent directement sur l\'appareil. La chaîne de hachage est ensuite calculée et la remise est verrouillée.';

  @override
  String signLandlordSignature(String name) {
    return 'Signature du bailleur ($name)';
  }

  @override
  String get signNameHint => 'p. ex. Mon nom';

  @override
  String get signNameLabel => 'Nom de la signature';

  @override
  String get signNameRequired => 'Veuillez indiquer un nom pour la signature.';

  @override
  String get signNavSubtitleSigned =>
      'Vérifier les signatures et la chaîne de hachage';

  @override
  String get signNavSubtitleUnsigned =>
      'Le locataire et le bailleur signent, geler la chaîne de hachage';

  @override
  String get signNoneYetLong =>
      'Aucune signature enregistrée pour le moment — créez-en d\'abord une sous « Signatures enregistrées ».';

  @override
  String get signNoneYetShort =>
      'Aucune signature enregistrée pour le moment — créez-en d\'abord une.';

  @override
  String get signNowButton => 'Signer maintenant et verrouiller';

  @override
  String get signPadLabel => 'Signature';

  @override
  String get signPlaceTitle => 'Placer la signature';

  @override
  String get signRenderFailed => 'La signature n\'a pas pu être rendue.';

  @override
  String get signSaved => 'Signature enregistrée.';

  @override
  String get signSavedFile => 'Signature enregistrée (fichier SVG)';

  @override
  String get signSavedTitle => 'Signatures enregistrées';

  @override
  String get signSignedSubtitle => 'Cette remise est verrouillée.';

  @override
  String get signSignedTitle => 'Signé';

  @override
  String get signSigningButton => 'Signature en cours …';

  @override
  String get signSuccess => 'Remise signée et verrouillée.';

  @override
  String signTenantSignature(String name) {
    return 'Signature du locataire ($name)';
  }

  @override
  String get signTitle => 'Signer';

  @override
  String get signUndoStroke => 'Annuler le dernier trait';

  @override
  String get signViewTitle => 'Voir les signatures';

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
      other: '$charsString caractères',
      one: '1 caractère',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString mots',
      one: '1 mot',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString lignes',
      one: '1 ligne',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 caractère';

  @override
  String storageDeleteExportMessage(String name) {
    return '« $name » sera définitivement supprimé.';
  }

  @override
  String get storageDeleteExportTitle => 'Supprimer l\'export ?';

  @override
  String get storageDeleteExportTooltip => 'Supprimer l\'export';

  @override
  String storageDeleteFileMessage(String path) {
    return '« $path » sera définitivement supprimé. Cette action est irréversible.';
  }

  @override
  String get storageDeleteFileTitle => 'Supprimer le fichier ?';

  @override
  String get storageDeleteFileTooltip => 'Supprimer le fichier';

  @override
  String get storageEmptyReport => 'Aucun rapport disponible.';

  @override
  String get storageExportsSection => 'Exports';

  @override
  String get storageHealthSubtitle =>
      'Vérification étendue : base de données, index de recherche, fichiers, chaînes de hachage, autorisations, état des mises à jour et du mode hors ligne. En lecture seule ; réparations uniquement sur action explicite.';

  @override
  String get storageIntegrityError =>
      'Intégrité de la base de données : ERREUR';

  @override
  String get storageIntegrityNote =>
      'Vérifié avec PRAGMA integrity_check. En cas d\'erreurs, veuillez restaurer une sauvegarde à partir d\'un fichier intact.';

  @override
  String get storageIntegrityOk => 'Intégrité de la base de données : en ordre';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fichiers multimédias',
      one: '1 fichier multimédia',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Aucun fichier d\'export disponible.';

  @override
  String get storageNoOrphans => 'Aucun orphelin trouvé.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fichiers sans référence',
      one: '1 fichier sans référence',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Ces fichiers ne sont plus utilisés par aucune entrée. La suppression est définitive.';

  @override
  String get storageOrphansSection =>
      'Fichiers multimédias sans référence (orphelins)';

  @override
  String get storageTitle => 'Stockage et intégrité';

  @override
  String storageTotalSize(String size) {
    return 'Taille totale : $size';
  }

  @override
  String get subAddTitle => 'Ajouter un abonnement';

  @override
  String get subAmountLabel => 'Montant';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mois)';
  }

  @override
  String get subBillingLabel => 'Facturation';

  @override
  String subCancelBySuffix(String date) {
    return '\nRésilier jusqu\'au : $date';
  }

  @override
  String get subCycleHalfyearly => 'semestriel';

  @override
  String get subCycleMonthly => 'mensuel';

  @override
  String get subCycleQuarterly => 'trimestriel';

  @override
  String get subCycleWeekly => 'hebdomadaire';

  @override
  String get subCycleYearly => 'annuel';

  @override
  String get subDeadlinePassedSuffix => ' — échéance dépassée !';

  @override
  String subDeleteMessage(String title) {
    return 'L\'abonnement « $title » sera supprimé.';
  }

  @override
  String get subDeleteTitle => 'Supprimer l\'abonnement ?';

  @override
  String get subEditTitle => 'Modifier l\'abonnement';

  @override
  String get subEmpty =>
      'Aucun abonnement ou contrat enregistré.\nSaisissez vos contrats en cours pour garder un œil sur les coûts mensuels et annuels ainsi que sur les délais de préavis.';

  @override
  String get subFab => 'Abonnement';

  @override
  String subMarkCancelledMessage(String title) {
    return 'L\'abonnement « $title » sera marqué comme résilié et ne comptera plus dans la charge mensuelle.';
  }

  @override
  String get subMarkCancelledTitle => 'Marquer comme résilié ?';

  @override
  String get subMarkCancelledTooltip => 'Marquer comme résilié';

  @override
  String get subMonthlyTotalTitle => 'Charge mensuelle de tous les abonnements';

  @override
  String get subNextRenewalLabel => 'Prochain renouvellement / fin du contrat';

  @override
  String get subNotFound => 'Abonnement introuvable.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Résilier au plus tard le : $deadline (renouvellement : $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '« Résilier jusqu\'au » = renouvellement moins le délai de préavis.';

  @override
  String subPerYear(String amount) {
    return 'par an : $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projection : $monthly par mois · $yearly par an';
  }

  @override
  String get subProviderLabel => 'Fournisseur';

  @override
  String subRenewalSuffix(String date) {
    return '\nRenouvellement : $date';
  }

  @override
  String get subTitle => 'Abonnements et contrats';

  @override
  String get termAidCatAll => 'Tous';

  @override
  String get termAidCatBehoerde => 'Administrations et justificatifs';

  @override
  String get termAidCatGeld => 'Argent et dépôt de garantie';

  @override
  String get termAidCatUebergabe => 'Remise';

  @override
  String get termAidCatUmzug => 'Déménagement et logistique';

  @override
  String get termAidCatVertrag => 'Contrat et résiliation';

  @override
  String get termAidDisclaimer =>
      'Brève orientation pour le quotidien — pas de conseil juridique.';

  @override
  String get termAidEntrySubtitle =>
      'Termes techniques allemands traduits et brièvement expliqués';

  @override
  String get termAidExplanationLabel => 'Explication en allemand';

  @override
  String get termAidGermanLabel => 'Terme allemand';

  @override
  String get termAidIntro =>
      'Termes techniques allemands relatifs à la location et au déménagement — traduits et brièvement expliqués, afin que vous puissiez classer correctement lettres, contrats et documents.';

  @override
  String get termAidNoResults => 'Aucun terme trouvé.';

  @override
  String get termAidSearchHint => 'Rechercher un terme …';

  @override
  String get termAidTitle => 'Aide terminologique allemande';

  @override
  String tplAddEntry(String label) {
    return '$label : Ajouter une entrée';
  }

  @override
  String get tplAddItem => 'Ajouter un poste';

  @override
  String get tplAlignCenter => 'Centré';

  @override
  String get tplAlignLeft => 'À gauche';

  @override
  String get tplApply => 'Appliquer';

  @override
  String get tplChangeDesign => 'Changer de design';

  @override
  String get tplChoosePhoto => 'Choisir une photo';

  @override
  String get tplContinueToForm => 'Continuer vers le formulaire';

  @override
  String get tplContinueToText => 'Continuer vers le texte';

  @override
  String get tplCreatePdf => 'Créer le PDF';

  @override
  String get tplCustomRateHint => 'p. ex. 8,5';

  @override
  String get tplCustomRateLabel => 'Taux personnalisé (en pourcentage)';

  @override
  String get tplDesignIntro =>
      'Choisissez d\'abord un design. Vous pourrez le changer ultérieurement avec les mêmes données.';

  @override
  String get tplDocumentGone => 'Ce document n\'existe plus.';

  @override
  String get tplDocumentNotFound => 'Document introuvable';

  @override
  String get tplDocumentTextLabel => 'Texte du document (librement modifiable)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Entrée $numberString';
  }

  @override
  String get tplExport => 'Exporter';

  @override
  String get tplExportCancelled => 'Export annulé.';

  @override
  String get tplFillAtLeastOneItem => 'Veuillez remplir au moins un poste.';

  @override
  String tplFillField(String label) {
    return 'Veuillez remplir « $label ».';
  }

  @override
  String get tplFullTextNote =>
      'Le texte complet est toujours repris dans le PDF.';

  @override
  String get tplItemDescription => 'Description';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Poste $numberString';
  }

  @override
  String get tplItemQuantity => 'Quantité';

  @override
  String get tplItemUnitPrice => 'Prix unitaire';

  @override
  String get tplItems => 'Postes';

  @override
  String get tplPdfSaved => 'PDF enregistré.';

  @override
  String get tplPdfSavedToVault => 'PDF enregistré dans le coffre-fort.';

  @override
  String get tplPdfShared => 'Le PDF a été partagé.';

  @override
  String get tplPhotoTaken => 'Photo reprise.';

  @override
  String get tplRemoveEntry => 'Retirer l\'entrée';

  @override
  String get tplRemoveItem => 'Retirer le poste';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Champ obligatoire manquant : $label';
  }

  @override
  String get tplReset => 'Réinitialiser';

  @override
  String get tplSaveToVault => 'Enregistrer dans le coffre-fort';

  @override
  String get tplSaveToVaultAgain => 'Enregistrer à nouveau dans le coffre-fort';

  @override
  String get tplSavedInVaultBanner =>
      'Ce PDF est enregistré dans le coffre-fort.';

  @override
  String get tplShare => 'Partager';

  @override
  String get tplSmallBusinessNote =>
      'Petite entreprise (§ 19 UStG) : pas de TVA.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Formulaire';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Étape $stepString sur $totalString : $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Texte';

  @override
  String tplTotalsGross(String gross) {
    return 'Total : $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Net $net · TVA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Couleur d\'accent/de bandeau d\'en-tête';

  @override
  String get tplTypoBodyText => 'Texte courant';

  @override
  String get tplTypoBodyWeight => 'Graisse du texte';

  @override
  String get tplTypoCustomColorLabel =>
      'Couleur personnalisée (hex, p. ex. 37474F)';

  @override
  String get tplTypoDefault => 'Par défaut';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design : $name — les modifications sont enregistrées avec le brouillon.';
  }

  @override
  String get tplTypoFontFamily => 'Famille de polices';

  @override
  String get tplTypoFontSizeTotal => 'Taille de police globale';

  @override
  String get tplTypoHeaderAlign => 'Alignement de l\'en-tête';

  @override
  String get tplTypoHeadingLetterSpacing => 'Interlettrage des titres';

  @override
  String get tplTypoHeadingWeight => 'Graisse des titres';

  @override
  String get tplTypoHeadings => 'Titres';

  @override
  String get tplTypoLineSpacing => 'Interligne';

  @override
  String get tplTypoOverflowWarning =>
      'Remarque : la taille choisie est très grande. De longues sections peuvent donc déborder sur d\'autres pages ou dépasser dans les mises en page fixes (barre latérale/bandeau d\'en-tête) — l\'aperçu montre le résultat inchangé.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Couleur du texte';

  @override
  String get tplTypography => 'Typographie';

  @override
  String get tplWeightBold => 'Gras';

  @override
  String get tplWeightLight => 'Léger';

  @override
  String get tplWeightMedium => 'Moyen';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Fin';

  @override
  String get unitDays => 'Jours';

  @override
  String get unitMonths => 'Mois';

  @override
  String get unitWeeks => 'Semaines';

  @override
  String get vaultCategoryContract => 'Contrat';

  @override
  String get vaultCategoryIdCopy => 'Pièce d\'identité/copie';

  @override
  String get vaultCategoryInsurance => 'Assurance';

  @override
  String get vaultCategoryInvoice => 'Facture';

  @override
  String get vaultCategoryOther => 'Autres';

  @override
  String get vaultCategoryWarranty => 'Garantie';

  @override
  String get vaultCreateImportFile => 'Importer un fichier';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Placer un fichier existant (PDF, image, texte …) dans le coffre-fort';

  @override
  String get vaultCreateNewTextDoc => 'Nouveau document texte';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Écrire dans l\'éditeur — avec mise en forme, tableaux et images, modifiable à tout moment';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · résilier jusqu\'au $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · se termine le $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · rappel activé';

  @override
  String get vaultDocumentFab => 'Document';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Données d\'urgence en PDF imprimable';

  @override
  String get vaultEmptyCategory => 'Aucun document dans cette catégorie.';

  @override
  String get vaultEmptyDocuments =>
      'Aucun document dans le coffre-fort pour le moment.\nLes documents sont importés via la sélection de fichier et restent sur l\'appareil.';

  @override
  String get vaultFilterAll => 'Tous';

  @override
  String get vaultNotes => 'Notes';

  @override
  String get vaultNotificationsNotAllowed =>
      'Les notifications ne sont pas autorisées — l\'échéance reste visible dans l\'application, mais aucun rappel n\'arrivera.';

  @override
  String get vaultPdfToolsTile => 'Outils PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Fusionner, compresser, intégrer une signature, masquer réellement';

  @override
  String get vaultSaving => 'Enregistrement …';

  @override
  String get vaultShare => 'Partager';

  @override
  String get vaultStatus => 'Statut';

  @override
  String get vaultSubsTileSubtitle =>
      'Coûts mensuels/annuels et délais de préavis';

  @override
  String get vaultTitle => 'Coffre-fort et échéances';

  @override
  String get vaultTitleRequired => 'Veuillez saisir un titre';

  @override
  String get vaultUnitLabel => 'Unité';

  @override
  String get csvAddColumn => 'Ajouter une colonne';

  @override
  String get csvAddRow => 'Ajouter une ligne';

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

    return 'Cellule $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Supprimer la colonne';

  @override
  String get csvDeleteRow => 'Supprimer la ligne';

  @override
  String get csvEditorTitle => 'Éditeur de tableaux';

  @override
  String get csvExportCsv => 'Exporter en CSV';

  @override
  String get csvExportPdf => 'Exporter en PDF';

  @override
  String get csvFilterHint => 'Filtre (filtrer les lignes)';

  @override
  String get csvFormulaHint =>
      'Remarque : le contenu commençant par =, +, - ou @ est neutralisé en tant que texte lors de l\'exportation.';

  @override
  String get csvFormulaWarning =>
      'Certaines cellules commencent par =, +, - ou @. Lors de l\'enregistrement et de l\'exportation, elles sont neutralisées en tant que texte afin que les tableurs ne les exécutent pas comme des formules.';

  @override
  String get csvFormulaWarningTitle => 'Protection contre les formules active';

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

    return 'Séparateur : $delimiter · Encodage : $encoding · $rowsString lignes · $colsString colonnes';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'L\'aperçu est limité aux $countString premières lignes.';
  }

  @override
  String get csvSortAsc => 'Trier par ordre croissant';

  @override
  String get csvSortDesc => 'Trier par ordre décroissant';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Le tableau contient $cellsString cellules — l\'éditeur prend en charge au maximum $maxString cellules.';
  }

  @override
  String get docEditRaw => 'Modifier le texte brut';

  @override
  String get docFind => 'Rechercher';

  @override
  String get docFindHint => 'Texte de recherche';

  @override
  String get docFindNext => 'Suivant';

  @override
  String get docFindPrevious => 'Précédent';

  @override
  String get docNoMatches => 'Aucune correspondance';

  @override
  String get docReplace => 'Remplacer';

  @override
  String get docReplaceAll => 'Tout remplacer';

  @override
  String get docReplaceHint => 'Remplacement';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString remplacements effectués.';
  }

  @override
  String get docxStructExportDocx => 'Exporter en DOCX';

  @override
  String get docxStructExportPdf => 'Exporter en PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Titre $levelString';
  }

  @override
  String get docxStructHint =>
      'Touchez un bloc pour modifier son texte. La mise en forme et les images sont conservées.';

  @override
  String get docxStructListItem => 'Élément de liste';

  @override
  String get docxStructParagraph => 'Paragraphe';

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

    return 'Tableau ($rowsString lignes, $colsString colonnes)';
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

    return 'Cellule $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Éditeur de structure';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Le document contient $paragraphsString paragraphes — l\'éditeur de structure prend en charge au maximum $maxString paragraphes.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'Le fichier CSV contient un guillemet non fermé.';

  @override
  String get errTextOddUtf16Length =>
      'Le fichier texte est endommagé (nombre impair d\'octets pour UTF-16).';

  @override
  String get errZipEntryTooLarge =>
      'Une entrée de l\'archive est trop volumineuse.';

  @override
  String get errZipInvalid => 'L\'archive n\'est pas un ZIP valide.';

  @override
  String get errZipSuspiciousRatio =>
      'L\'archive présente un taux de compression suspect et a été rejetée.';

  @override
  String get errZipTooLarge => 'L\'archive est globalement trop volumineuse.';

  @override
  String get errZipTooManyEntries => 'L\'archive contient trop d\'entrées.';

  @override
  String get errZipUnsafeName =>
      'L\'archive contient un nom de fichier dangereux et a été rejetée.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Encodage : $encoding · Fin de ligne : $lineEnding · Version $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importé';

  @override
  String get extDocLegacyFormat =>
      'Cet ancien format (.doc/.odt) peut uniquement être stocké et partagé. Pour le modifier, convertissez-le d\'abord dans un format moderne (p. ex. DOCX).';

  @override
  String get extDocLegacyTitle => 'Ancien format — affichage uniquement';

  @override
  String get extDocOpenEditor => 'Ouvrir dans l\'éditeur (encodage conservé)';

  @override
  String get extDocProvenanceTitle => 'Origine';

  @override
  String get extDocReadFailed => 'Le fichier n\'a pas pu être lu.';

  @override
  String get extDocRedo => 'Rétablir';

  @override
  String get extDocSaveBackFailed =>
      'L\'enregistrement dans l\'original a échoué — la copie du coffre-fort a été enregistrée.';

  @override
  String get extDocSaveBackNoGrant =>
      'Aucune autorisation d\'écriture pour l\'original — la copie du coffre-fort a été enregistrée.';

  @override
  String get extDocSaveToOriginal => 'Enregistrer dans l\'original';

  @override
  String get extDocSavedToOriginal =>
      'Enregistré dans l\'original et dans le coffre-fort.';

  @override
  String get extDocTooLarge =>
      'Le fichier est trop volumineux pour être ouvert.';

  @override
  String get extDocTooLargeForEditor =>
      'Le fichier est trop volumineux pour l\'éditeur.';

  @override
  String get extDocUndo => 'Annuler';

  @override
  String get extDocUnsupported =>
      'Ce format peut uniquement être stocké et partagé.';

  @override
  String get extDocVersionLabel => 'Version';
}
