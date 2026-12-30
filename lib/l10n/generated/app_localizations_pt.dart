// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get add => 'Adicionar';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Em $countString entrega(s) não existem hashes de componentes (dados antigos) — aí aplica-se apenas o resultado global da cadeia.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Componente(s) divergente(s): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Entrega $label ($id): a cadeia NÃO coincide.';
  }

  @override
  String get auditChainNone =>
      'Não existem entregas assinadas — nada a verificar.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Todas as $totalString entrega(s) assinada(s) verificadas (o hash da cadeia e, quando existem, os hashes dos componentes coincidem).';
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

    return '$okString de $totalString entrega(s) assinada(s) verificadas, $failuresString com divergência/erro. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Existem $countString entrega(s) assinada(s), mas a verificação não estava disponível neste contexto.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Entrega $id: verificação falhou ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'Não foi possível executar a verificação de integridade ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Adicionalmente, $countString violação(ões) de chave estrangeira (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check não devolveu resultado.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (literalmente). PRAGMA foreign_key_check: sem violações. Versão do esquema $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Restaure uma cópia de segurança a partir de um ficheiro intacto.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check reportou: $violations';
  }

  @override
  String get auditFilesClean =>
      'Sem ficheiros órfãos e sem ficheiros em falta.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString registo(s) da base de dados sem ficheiro (em falta): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ficheiro(s) órfão(s) sem registo na base de dados. ';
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

    return '$onDiskString ficheiro(s) na pasta multimédia, $referencedString caminhos referenciados, $thumbnailsString miniatura(s) (derivadas, sem referência própria). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString linha(s) do índice remetem para registos que já não existem (resultados de pesquisa desatualizados possíveis).';
  }

  @override
  String get auditFtsIntegrityError =>
      'O comando FTS5 «integrity-check» reportou um erro.';

  @override
  String get auditFtsIntegrityOk =>
      'O comando FTS5 «integrity-check» foi executado com sucesso (estrutura interna do índice OK).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'O comando FTS5 «integrity-check» não é suportado pela versão de SQLite incluída — em vez disso, foi verificada a comparação de referências abaixo.';

  @override
  String get auditFtsMissing =>
      'A tabela FTS5 «search_index» não existe — a pesquisa de texto completo recorre à pesquisa LIKE, mais lenta.';

  @override
  String get auditFtsNoDangling =>
      'Nenhuma linha do índice remete para registos eliminados.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Linhas do índice: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Todos os $totalString ficheiros com hash guardado foram verificados (não foi necessária redução por amostragem).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ficheiro(s) NÃO coincidem com o hash guardado ou estão em falta: $list';
  }

  @override
  String get auditHashesNone =>
      'Não existem ficheiros com SHA-256 guardado — nada a verificar.';

  @override
  String get auditHashesOkSuffix => 'Todos os hashes verificados coincidem.';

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

    return 'Amostra de $checkedString ficheiros (de $totalString ficheiros com hash guardado; limitação a $limitString por motivos de desempenho, seleção por ordem de caminho — os restantes $restString ficheiros não fizeram parte da amostra).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«Forçar o modo offline» está ATIVADO: a verificação de atualizações está completamente bloqueada, não ocorre qualquer acesso à Internet.';

  @override
  String get auditOfflineNotForced =>
      '«Forçar o modo offline» está DESATIVADO: a única utilização de rede da aplicação continua a ser a verificação de atualizações opcional; todas as funções trabalham offline.';

  @override
  String get auditPermBootPurpose =>
      'Reagendar lembretes após o reinício do dispositivo.';

  @override
  String get auditPermCameraPurpose => 'Leitura QR e fotografias na aplicação.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString permissões estão declaradas no manifesto. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Apenas para a verificação de atualizações (pequeno ficheiro de versão).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'Não verificável individualmente em tempo de execução (sem mecanismo disponível) — apenas declarada.';

  @override
  String get auditPermNotificationsPurpose => 'Lembretes locais de prazos.';

  @override
  String get auditPermRuntimeDenied =>
      'Estado em tempo de execução: NÃO concedida.';

  @override
  String get auditPermRuntimeGranted =>
      'Estado em tempo de execução: concedida.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Estado em tempo de execução não consultável aqui.';

  @override
  String get auditPermRuntimeUnknown =>
      'Estado em tempo de execução não determinável.';

  @override
  String get auditPermVibratePurpose => 'Vibração nas notificações.';

  @override
  String get auditReasonHashDiffers => 'O hash diverge';

  @override
  String get auditReasonMissing => 'Ficheiro em falta';

  @override
  String get auditReasonUnreadable => 'ilegível';

  @override
  String get auditSourceDefectPhoto => 'Fotografia de defeito';

  @override
  String get auditSourceMeterPhoto => 'Fotografia do contador';

  @override
  String get auditSourceMoveCasePhoto => 'Fotografia de devolução/dano';

  @override
  String get auditSourceSignature => 'Assinatura guardada (SVG)';

  @override
  String get auditSourceVaultDocument => 'Documento do cofre';

  @override
  String get auditTitleDbIntegrity => 'Integridade da base de dados';

  @override
  String get auditTitleFileHashes => 'Hashes de ficheiros (SHA-256)';

  @override
  String get auditTitleFiles => 'Comparação de ficheiros';

  @override
  String get auditTitleFts => 'Índice de pesquisa (FTS5)';

  @override
  String get auditTitleHashChain => 'Cadeia de hash das entregas assinadas';

  @override
  String get auditTitleOfflineMode => 'Modo offline';

  @override
  String get auditTitlePermissions => 'Permissões';

  @override
  String get auditTitleUpdateCheck => 'Última verificação de atualizações';

  @override
  String get auditUpdateNotStored =>
      'Não guardado: atualmente, a aplicação não guarda permanentemente a hora e o resultado da verificação de atualizações — o resultado só é visível durante a sessão atual nas Definições («Procurar atualizações»). Por isso, uma hora anterior não pode, honestamente, ser apresentada.';

  @override
  String get backup => 'Cópia de segurança';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString registos',
      one: '1 registo',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Confirme abaixo: palavra-passe perdida = cópia de segurança perdida.';

  @override
  String get backupContinue => 'Continuar';

  @override
  String get backupContinueWithout => 'Continuar sem';

  @override
  String get backupCreateFull => 'Criar cópia de segurança completa encriptada';

  @override
  String get backupCreatePartial =>
      'Criar cópia de segurança parcial encriptada';

  @override
  String get backupEnterPasswordFirst =>
      'Introduza primeiro a palavra-passe da cópia de segurança.';

  @override
  String get backupExportCancelled =>
      'A cópia de segurança está na pasta da aplicação (exportação cancelada).';

  @override
  String get backupFailed => 'A cópia de segurança falhou';

  @override
  String get backupFreeSpaceNote =>
      'Antes de criar, verifique se há espaço livre suficiente no destino — o espaço livre não pode ser consultado de forma fiável a partir da aplicação.';

  @override
  String get backupFromNewerVersion =>
      'Esta cópia de segurança provém de uma versão mais recente da aplicação. Atualize primeiro a aplicação — nada foi alterado.';

  @override
  String get backupFullSelectionNote =>
      'Todas as áreas selecionadas: será criada uma cópia de segurança completa.';

  @override
  String get backupLoadingOverview => 'A ler o inventário …';

  @override
  String get backupLossCheckbox =>
      'Sei que, se perder a palavra-passe, a cópia de segurança fica definitivamente perdida.';

  @override
  String get backupNoCloudText =>
      'O UmzugTresor não guarda nada em servidores. A cópia de segurança encriptada é a única salvaguarda. Sem a palavra-passe, ninguém consegue abrir a cópia de segurança — nem mesmo o apoio ao cliente. Palavra-passe perdida = cópia de segurança perdida.';

  @override
  String get backupNoCloudTitle => 'Sem cópia de segurança na nuvem';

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

    return '$area: $recordsString registos, $mediaString ficheiros multimédia ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Base de dados: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Espaço estimado necessário para a seleção: $size (estimativa)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Espaço estimado necessário para a seleção: $size (estimativa, limite superior — uma cópia parcial é geralmente mais pequena)';
  }

  @override
  String get backupOverviewLoadFailed =>
      'Não foi possível carregar a vista geral';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versão da aplicação $appVersion · Esquema da base de dados $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'As áreas $areas foram restauradas a partir da cópia de segurança. Todas as outras áreas permanecem inalteradas. Não é necessário reiniciar a aplicação.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Restauro parcial concluído';

  @override
  String get backupPartialSelectionNote =>
      'Cópia parcial: apenas as áreas selecionadas entram na cópia de segurança; ao restaurar, todas as outras áreas permanecem inalteradas.';

  @override
  String get backupPasswordLabel =>
      'Palavra-passe da cópia de segurança (mín. 10 caracteres)';

  @override
  String get backupPasswordRepeatLabel => 'Repetir a palavra-passe';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Força da palavra-passe: $strengthString de 4';
  }

  @override
  String get backupPasswordsMismatch => 'As palavras-passe não coincidem.';

  @override
  String get backupPickFile =>
      'Escolher o ficheiro de cópia de segurança e ver a pré-visualização';

  @override
  String get backupRestoreAborted => 'Restauro cancelado — nada foi alterado.';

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

    return 'Mudanças: $movesString, Documentos: $documentsString, Ficheiros multimédia: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Os seus dados atuais não foram substituídos.';

  @override
  String get backupRestoreDoneMessage =>
      'Feche agora completamente a aplicação e reinicie-a, para que a base de dados restaurada seja aberta.';

  @override
  String get backupRestoreDoneTitle => 'Restauro concluído';

  @override
  String get backupRestoreFullNote =>
      'Os dados atuais são primeiro guardados na pasta da aplicação e depois substituídos pela cópia de segurança. ';

  @override
  String get backupRestoreFullTitle => 'Restaurar a cópia de segurança?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Criada em $createdAt\nVersão da aplicação $appVersion, Esquema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Nota: continua sem cópia de segurança de segurança.';

  @override
  String get backupRestoreOperation => 'Restauro';

  @override
  String get backupRestorePartialNote =>
      'Apenas as áreas incluídas serão substituídas; todos os outros dados permanecem inalterados. ';

  @override
  String get backupRestorePartialTitle => 'Restaurar a cópia parcial?';

  @override
  String get backupRestorePasswordLabel =>
      'Palavra-passe da cópia de segurança';

  @override
  String get backupRestoreSafetyOffer =>
      'Antes, é oferecida uma cópia de segurança de segurança do inventário atual.';

  @override
  String get backupRestoreScopeFull => 'Cópia completa';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Âmbito: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Cópia parcial ($areas)';
  }

  @override
  String get backupRestoreSection => 'Restaurar cópia de segurança';

  @override
  String get backupSafetyCreated =>
      'Foi criada na pasta da aplicação uma cópia de segurança de segurança do inventário atual.';

  @override
  String get backupSafetyPasswordLabel =>
      'Palavra-passe da cópia de segurança de segurança';

  @override
  String get backupSafetyText =>
      'Antes do restauro, o inventário atual pode ser guardado como uma cópia completa separada (nome de ficheiro com „sicherheit“). Assim, o restauro pode ser anulado.';

  @override
  String get backupSafetyTitle => 'Criar cópia de segurança de segurança?';

  @override
  String get backupSaveAndContinue => 'Guardar e continuar';

  @override
  String get backupSaved =>
      'Cópia de segurança guardada. Guarde o ficheiro e a palavra-passe separadamente e em local seguro.';

  @override
  String get backupSelectAreaRequired => 'Selecione pelo menos uma área.';

  @override
  String get backupShared => 'A cópia de segurança foi partilhada.';

  @override
  String get backupSignatureNote =>
      'Nota sobre a assinatura: a própria aplicação não consegue saber de forma fiável se esta instalação é uma versão de teste ou uma versão assinada regularmente. Se esta instalação ainda for uma versão de teste, uma versão posterior assinada regularmente não pode ser simplesmente instalada por cima — nesse caso, crie primeiro uma cópia de segurança, desinstale a versão antiga e restaure a cópia na nova versão.';

  @override
  String get backupStep1Overview => 'Passo 1: Vista geral';

  @override
  String get backupStep2Areas => 'Passo 2: Escolher áreas';

  @override
  String get backupStep3Password => 'Passo 3: Palavra-passe';

  @override
  String get backupStep4Create => 'Passo 4: Criar e exportar';

  @override
  String get backupTitle => 'Cópia de segurança e restauro';

  @override
  String get backupUnderstood => 'Compreendido';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Palavra-passe errada ou ficheiro danificado — nada foi alterado.';

  @override
  String get boxAddItem => 'Adicionar objeto';

  @override
  String boxDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString objetos',
      one: '1 objeto',
    );
    return 'A caixa será eliminada definitivamente com $_temp0. O número da caixa não será reutilizado.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Eliminar a caixa $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Eliminar a caixa';

  @override
  String get boxHistoryEmpty =>
      'Ainda não foram registadas alterações de estado.';

  @override
  String get boxHistoryError => 'Não foi possível carregar o histórico.';

  @override
  String get boxHistoryLoading => 'A carregar o histórico …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» será removido da caixa.';
  }

  @override
  String get boxItemDeleteTitle => 'Eliminar o objeto?';

  @override
  String get boxItemDeleteTooltip => 'Eliminar o objeto';

  @override
  String boxItemDisassembly(String note) {
    return '\nDesmontagem: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Desmontagem (opcional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nLargura da porta: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Largura da porta (cm, opcional)';

  @override
  String get boxItemEditTitle => 'Editar objeto';

  @override
  String get boxItemEditTooltip => 'Editar objeto';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Valor estimado: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Histórico de estado';

  @override
  String get boxItemNameLabel => 'Nome *';

  @override
  String get boxItemNotesLabel => 'Nota';

  @override
  String get boxItemQuantityLabel => 'Quantidade';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Quantidade: $quantityString · Estado: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nEscadas/Acesso: $note';
  }

  @override
  String get boxItemStairsLabel => 'Escadas / Acesso (opcional)';

  @override
  String get boxItemStatusDamaged => 'danificado';

  @override
  String get boxItemStatusMissing => 'em falta';

  @override
  String get boxItemStatusPacked => 'embalado';

  @override
  String get boxItemStatusUnpacked => 'desembalado';

  @override
  String get boxItemValueLabel => 'Valor estimado (opcional)';

  @override
  String get boxItemsEmpty => 'Ainda não há objetos nesta caixa.';

  @override
  String get boxItemsTotalLabel => 'Total dos valores estimados';

  @override
  String get boxLabelField => 'Etiqueta';

  @override
  String get boxNotFound => 'Caixa não encontrada.';

  @override
  String get boxNotesField => 'Notas';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Caixa $numberString';
  }

  @override
  String get boxOpenFirst => 'Abrir primeiro';

  @override
  String get boxOpenFirstHint =>
      'Esta caixa é necessária primeiro no destino (emblema na lista de caixas).';

  @override
  String get boxRoomField => 'Divisão de destino';

  @override
  String get boxSaveButton => 'Guardar a caixa';

  @override
  String get boxSavedMessage => 'Caixa guardada.';

  @override
  String get boxSectionItems => 'Objetos';

  @override
  String get boxSegPacking => 'Embalar';

  @override
  String get boxSegSealed => 'Fechada';

  @override
  String get boxSegTransit => 'Transporte';

  @override
  String get boxSegUnpacked => 'Desembalada';

  @override
  String get boxStatusHistoryTitle => 'Histórico de estado da caixa';

  @override
  String get boxStatusPacking => 'a ser embalada';

  @override
  String get boxStatusSealed => 'fechada';

  @override
  String get boxStatusTransit => 'em transporte';

  @override
  String get boxStatusUnpacked => 'desembalada';

  @override
  String boxTargetPrefix(String room) {
    return 'Destino: $room';
  }

  @override
  String get boxTitle => 'Caixa';

  @override
  String get boxesAddLabel => 'Caixa';

  @override
  String get boxesEmpty =>
      'Ainda não há caixas. Crie a primeira caixa — o número e o código QR são atribuídos automaticamente.';

  @override
  String get boxesNoOpenFirst =>
      'Nenhuma caixa marcada para abrir primeiro. A marcação é feita na caixa.';

  @override
  String get boxesOnlyOpenFirst => 'Apenas caixas para abrir primeiro';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString de $totalString caixas';
  }

  @override
  String get boxesOpenFirstHint =>
      'Mostrar as caixas que são abertas primeiro no destino';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString de $totalString caixas embaladas';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Taxa de embalagem por divisão de destino';

  @override
  String get boxesTitle => 'Caixas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelPkgCreateAction => 'Criar';

  @override
  String get cancelPkgCreateTitle => 'Criar pacote de rescisão';

  @override
  String get cancelPkgDeleteMessage =>
      'O pacote será eliminado com o seu comprovativo de envio. O contrato e o rascunho de rescisão permanecem intactos.';

  @override
  String get cancelPkgDeleteTitle => 'Eliminar o pacote de rescisão?';

  @override
  String get cancelPkgDraftDeleted => 'O rascunho foi eliminado';

  @override
  String get cancelPkgEditTitle => 'Editar o pacote de rescisão';

  @override
  String get cancelPkgEmpty =>
      'Ainda não há nenhum pacote de rescisão para este contrato.';

  @override
  String get cancelPkgFab => 'Pacote';

  @override
  String cancelPkgForTitle(String title) {
    return 'Para: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Ir para a área de Modelos';

  @override
  String get cancelPkgIntro =>
      'A aplicação não envia nada. O pacote apenas documenta o seu próprio envio da rescisão — rascunho, meio de envio, data e número de seguimento num só lugar.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Rescisão: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Envio: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Número de seguimento: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'Não foi possível carregar os pacotes de rescisão';

  @override
  String get cancelPkgNewTemplateAction =>
      'Criar nova rescisão na área de Modelos';

  @override
  String get cancelPkgNoDraft =>
      'Ainda não existe nenhum rascunho de rescisão. Crie primeiro uma rescisão na área de Modelos — o pacote também pode ser criado sem rascunho e associado mais tarde.';

  @override
  String get cancelPkgNoSendNote =>
      'A aplicação não envia a rescisão — o pacote apenas documenta o seu próprio envio.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (outro modelo)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Data de envio';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' em $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'E-mail';

  @override
  String get cancelPkgSentViaLabel => 'Meio de envio';

  @override
  String get cancelPkgSentViaNone => 'Ainda não enviado';

  @override
  String get cancelPkgSentViaPersonal => 'Entregue pessoalmente';

  @override
  String get cancelPkgSentViaPortal => 'Portal online';

  @override
  String get cancelPkgSentViaPost => 'Correio';

  @override
  String get cancelPkgStatusAcknowledged => 'Confirmado';

  @override
  String get cancelPkgStatusCancelled => 'Cancelado';

  @override
  String get cancelPkgStatusDraft => 'Rascunho';

  @override
  String get cancelPkgStatusSent => 'Enviado';

  @override
  String get cancelPkgTemplateLabel => 'Rescisão (rascunho de modelo)';

  @override
  String get cancelPkgTitle => 'Pacote de rescisão';

  @override
  String get cancelPkgTrackingLabel =>
      'Número de seguimento (texto livre, opcional)';

  @override
  String get cancelPkgWithoutDraft => 'Sem rascunho';

  @override
  String get checklistAddTask => 'Tarefa';

  @override
  String get checklistCategoryAdmin => 'Autoridades e registo';

  @override
  String get checklistCategoryContracts => 'Contratos';

  @override
  String get checklistCategoryFinance => 'Finanças';

  @override
  String get checklistCategoryHome => 'Casa e embalagem';

  @override
  String get checklistCategoryOther => 'Outros';

  @override
  String get checklistCustomTaskTitle => 'Tarefa própria';

  @override
  String get checklistDisclaimer =>
      'Os prazos (p. ex., registo de morada) são valores de orientação habituais e variam consoante o município — verifique localmente. Não é aconselhamento jurídico.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · vence em $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'Não existem tarefas.';

  @override
  String get checklistFieldCategory => 'Categoria';

  @override
  String get checklistFieldDescription => 'Descrição';

  @override
  String get checklistFieldOffsetHelper =>
      'p. ex., -14 = 14 dias antes, 7 = depois';

  @override
  String get checklistFieldOffsetLabel => 'Dias relativos ao dia da mudança';

  @override
  String get checklistFieldTitle => 'Título *';

  @override
  String get checklistNoMovingDay =>
      'Sem dia da mudança definido — os prazos são mostrados sem data. Introduza o dia da mudança na mudança.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Desvio $daysString dias';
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

    return 'Progresso: $doneString de $totalString';
  }

  @override
  String get checklistTitle => 'Lista de verificação';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Erro';

  @override
  String get commonGenericError =>
      'Infelizmente, não funcionou. Tente novamente.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation falhou.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation falhou: $detail';
  }

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonShowFullText => 'Mostrar texto completo';

  @override
  String get commonShowLess => 'Mostrar menos';

  @override
  String commonSomethingWrong(String error) {
    return 'Algo correu mal.\n$error';
  }

  @override
  String get composeAddPage => 'Adicionar página';

  @override
  String get composeCreateAndSave => 'Criar o PDF e guardar no cofre';

  @override
  String get composeCreateFailed => 'A criação falhou';

  @override
  String composeCreated(int count, String hash) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas',
      one: '1 página',
    );
    return 'PDF criado e guardado no cofre ($_temp0, SHA-256: $hash). Pode ser aberto através da lista de documentos no visualizador.';
  }

  @override
  String get composeDeleteElement => 'Eliminar o elemento';

  @override
  String get composeDeletePage => 'Eliminar a página';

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
      other: '$countString elementos',
      one: '1 elemento',
    );
    return 'A página $pageString com $_temp0 será removida da composição.';
  }

  @override
  String get composeDeletePageTitle => 'Eliminar a página?';

  @override
  String get composeEditText => 'Editar o texto';

  @override
  String get composeElementsHeading =>
      'Elementos da página (ordem de desenho):';

  @override
  String get composeEnterTitle => 'Introduza um título.';

  @override
  String get composeExportExtra => 'Exportar adicionalmente o PDF criado';

  @override
  String get composeExportExtraSaved => 'PDF guardado adicionalmente.';

  @override
  String composeFillsPages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas',
      one: '1 página',
    );
    return 'preenche aprox. $_temp0 deste formato com este tamanho de letra';
  }

  @override
  String get composeFormatLabel => 'Formato:';

  @override
  String get composeFullTextExported => 'É sempre exportado o texto completo.';

  @override
  String get composeFullTextNote =>
      'É sempre adotado e exportado o texto completo — com textos longos, o campo mostra apenas um excerto.';

  @override
  String get composeLandscape => 'Horizontal';

  @override
  String get composeMoveUpDraw => 'Mover para cima (desenhar por cima)';

  @override
  String get composeNewPdf => 'Novo PDF';

  @override
  String get composeNoElements => 'Ainda não há elementos — adicione acima.';

  @override
  String get composeOverflowWarning =>
      'Aviso: o bloco de texto ultrapassa a margem inferior da página. A exportação desenha-o tal como foi introduzido — verifique a posição ou o tamanho.';

  @override
  String get composePageBack => 'Página para trás';

  @override
  String get composePageForward => 'Página para a frente';

  @override
  String get composePortrait => 'Vertical';

  @override
  String get composeRedo => 'Refazer';

  @override
  String get composeTextBlock => 'Bloco de texto';

  @override
  String get composeTextMultilineLabel => 'Texto (várias linhas possíveis)';

  @override
  String composeTextPreview(String preview) {
    return 'Texto: $preview';
  }

  @override
  String get composeTitleInVault => 'Título no cofre';

  @override
  String get composeToggleVisibility =>
      'Mostrar/ocultar (elementos ocultos não são exportados)';

  @override
  String get composeUndo => 'Anular';

  @override
  String get composeWrapNote =>
      'O texto é quebrado dentro do bloco. O que é determinante é a quebra do tipo de letra do PDF na exportação — a pré-visualização pode divergir ligeiramente.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString linhas quebradas',
      one: '1 linha quebrada',
    );
    return 'aprox. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Registar custo';

  @override
  String get costsAddItem => 'Adicionar item';

  @override
  String get costsAddLabel => 'Custo';

  @override
  String costsBudget(String amount) {
    return 'Orçamento: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Orçamento excedido em $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (Diferença: B − A)';
  }

  @override
  String get costsCompareLoading => 'A carregar a comparação …';

  @override
  String get costsCompareTitle => 'Comparar cenários';

  @override
  String get costsCreate => 'Criar';

  @override
  String get costsCreateScenario => 'Criar cenário';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'O registo «$title» será eliminado.';
  }

  @override
  String get costsDeleteEntryTitle => 'Eliminar o registo?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'O cenário «$name» será eliminado com todos os itens.';
  }

  @override
  String get costsDeleteScenarioTitle => 'Eliminar o cenário?';

  @override
  String get costsDeleteScenarioTooltip => 'Eliminar o cenário';

  @override
  String get costsEmpty =>
      'Ainda não foram registados custos. Registe aqui os custos da mudança — com fotografia do recibo, se existir.';

  @override
  String get costsFieldAmount => 'Montante (despesa)';

  @override
  String get costsFieldAmountPlain => 'Montante';

  @override
  String get costsFieldDate => 'Data';

  @override
  String get costsFieldKind => 'Tipo';

  @override
  String get costsFieldName => 'Nome *';

  @override
  String get costsFieldTitle => 'Designação *';

  @override
  String costsIncome(String amount) {
    return 'Entradas: $amount';
  }

  @override
  String get costsInvalidAmount => 'Introduza um montante válido.';

  @override
  String get costsItemDeleteTooltip => 'Eliminar o item';

  @override
  String get costsItemsError => 'Não foi possível carregar os itens.';

  @override
  String get costsLoading => 'A carregar …';

  @override
  String get costsNoBudget =>
      'Sem orçamento definido — introduza um orçamento na mudança para ver a barra de progresso.';

  @override
  String get costsNoReceipt => 'Sem fotografia do recibo';

  @override
  String get costsOnlyInA => 'apenas em A';

  @override
  String get costsOnlyInB => 'apenas em B';

  @override
  String get costsReceiptButton => 'Recibo';

  @override
  String get costsReceiptPresent => 'Fotografia do recibo disponível';

  @override
  String get costsScenarioA => 'Cenário A';

  @override
  String get costsScenarioAlternative => 'Cenário alternativo';

  @override
  String get costsScenarioB => 'Cenário B';

  @override
  String get costsScenarioEstimate => 'Orçamento de custos';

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
      other: '$countString cenários',
      one: '1 cenário',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Comparar orçamento, fatura e alternativas';

  @override
  String get costsScenariosTitle => 'Cenários de custos';

  @override
  String get costsSumLabel => 'Total';

  @override
  String get costsTitle => 'Custos e orçamento';

  @override
  String costsTotalExpenses(String amount) {
    return 'Despesas totais: $amount';
  }

  @override
  String get costsTotalLabel => 'Total';

  @override
  String get customRemindersBody =>
      'Notificações locais antes do dia da rescisão ou do fim do contrato. Vazio = sem lembretes próprios.';

  @override
  String get customRemindersEmpty => 'Sem lembretes próprios.';

  @override
  String get customRemindersTitle => 'Lembretes próprios';

  @override
  String get dashboardActiveMove => 'Mudança ativa';

  @override
  String get dashboardBackupOld =>
      'A última cópia de segurança tem mais de 30 dias';

  @override
  String get dashboardBackupWarning =>
      'Sem uma cópia de segurança, os seus dados perdem-se se perder o dispositivo. Crie uma cópia de segurança .utvault encriptada.';

  @override
  String dashboardCancelDeadline(String title) {
    return 'Rescindir: $title';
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

    return 'Lista de verificação: $doneString de $totalString concluídas';
  }

  @override
  String get dashboardLastHandover => 'Última entrega';

  @override
  String dashboardMovingDay(String date) {
    return 'Dia da mudança: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Próximos prazos';

  @override
  String get dashboardNoActiveMove => 'Sem mudança ativa';

  @override
  String get dashboardNoActiveMoveHint =>
      'Crie uma mudança para usar as caixas e a lista de verificação.';

  @override
  String get dashboardNoBackupYet =>
      'Ainda não foi criada nenhuma cópia de segurança';

  @override
  String get dashboardNoDeadlines => 'Sem prazos.';

  @override
  String get dashboardNoHandover => 'Ainda sem entrega';

  @override
  String get dashboardSignedSuffix => ' · assinado';

  @override
  String get dashboardTagline =>
      'Tudo neste dispositivo — sem conta, sem rede.';

  @override
  String get dashboardVaultCardText =>
      'Encontra documentos, subscrições com projeção de custos e o cartão de emergência no separador Cofre.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'vence em $daysString dias';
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
      other: 'Prazo expirado (há $daysString dias)',
      one: 'Prazo expirado (há 1 dia)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'vence hoje';

  @override
  String get deadlineTomorrow => 'vence amanhã';

  @override
  String get defectsFirstRecorded => 'registado pela primeira vez';

  @override
  String get defectsHeader => 'Defeitos ao longo do tempo';

  @override
  String get defectsNoPhotos => 'Sem fotografias';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString registos',
      one: '1 registo',
    );
    return '$_temp0, primeiro em $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Fotografia $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Estado da divisão: $condition · Gravidade: $severity';
  }

  @override
  String get defectsRoomConditionsHeader =>
      'Estados das divisões ao longo do tempo';

  @override
  String get defectsSeverityMajor => 'grave';

  @override
  String get defectsSeverityMinor => 'ligeiro';

  @override
  String get defectsTimelineEmpty => 'Sem defeitos nas entregas deste imóvel.';

  @override
  String get defectsTimelineTitle => 'Cronologia dos defeitos';

  @override
  String get delete => 'Eliminar';

  @override
  String get depositAdd => 'Caução';

  @override
  String get depositAmountLabel => 'Montante da caução *';

  @override
  String get depositCreateTitle => 'Criar caução';

  @override
  String get depositDeadlineKindReturn => 'Devolução da caução';

  @override
  String get depositDeadlineKindUtilities => 'Acerto das despesas adicionais';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Os prazos aqui registados são da sua autoria. A aplicação apenas os lembra — não verifica nenhuma situação jurídica e não presta aconselhamento jurídico.';

  @override
  String get depositDeadlinesOwnTitle => 'Os prazos são indicações suas';

  @override
  String depositDeleteMessage(String amount) {
    return 'O registo da caução de $amount será eliminado com as suas associações a documentos. Os documentos associados em si permanecem no cofre.';
  }

  @override
  String get depositDeleteTitle => 'Eliminar a caução?';

  @override
  String get depositDeleted => 'Caução eliminada.';

  @override
  String get depositEditTitle => 'Editar a caução';

  @override
  String get depositEmpty =>
      'Ainda não foi registada nenhuma caução.\nCrie o montante, o estado do pagamento e os seus prazos — a aplicação irá lembrá-lo.';

  @override
  String depositHandoverLine(String address) {
    return 'Entrega: $address';
  }

  @override
  String get depositHint =>
      'Nota: os prazos são indicações suas. A aplicação apenas os lembra e não presta aconselhamento jurídico.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Documentos associados: $countString';
  }

  @override
  String get depositLinkedDocsHeader => 'Documentos do cofre associados';

  @override
  String get depositMemoTitle => 'Nota de caução';

  @override
  String get depositNextDeadline => 'Próximo prazo';

  @override
  String get depositNoVaultDocs =>
      'Sem documentos no cofre. Crie primeiro, p. ex., o recibo da caução no cofre.';

  @override
  String get depositNotSet => 'não definido';

  @override
  String get depositNotesLabel => 'Notas';

  @override
  String depositOverdueDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'em atraso há $daysString dias',
      one: 'em atraso há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Montante pago (opcional)';

  @override
  String depositPaymentLine(String status) {
    return 'Pagamento: $status';
  }

  @override
  String get depositPaymentOpen => 'em aberto';

  @override
  String get depositPaymentPaid => 'pago na totalidade';

  @override
  String get depositPaymentPartial => 'parcialmente pago';

  @override
  String get depositPaymentStatusLabel => 'Estado do pagamento';

  @override
  String get depositRemoveDeadline => 'Remover o prazo';

  @override
  String get depositReturnDueLabel =>
      'Data limite de devolução (indicação sua)';

  @override
  String depositReturnDueLine(String date) {
    return 'Devolução até: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Devolução: $status';
  }

  @override
  String get depositReturnOpen => 'em aberto';

  @override
  String get depositReturnPartial => 'parcialmente devolvida';

  @override
  String get depositReturnReturned => 'devolvida na totalidade';

  @override
  String get depositReturnStatusLabel => 'Estado da devolução';

  @override
  String get depositReturnWithheld => 'retida';

  @override
  String get depositReturnedAmountLabel => 'Montante devolvido (opcional)';

  @override
  String get depositSaved => 'Caução guardada.';

  @override
  String depositTileTitle(String amount) {
    return 'Caução: $amount';
  }

  @override
  String get depositTitle => 'Cofre da caução';

  @override
  String get depositUtilitiesDueLabel =>
      'Data limite do acerto das despesas adicionais (indicação sua)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Acerto das despesas adicionais até: $date';
  }

  @override
  String get diffValueNo => 'Não';

  @override
  String diffValueRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString linhas',
      one: '1 linha',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'selecionado';

  @override
  String get diffValueYes => 'Sim';

  @override
  String get docAddTitle => 'Adicionar documento';

  @override
  String get docAddedLabel => 'Adicionado';

  @override
  String get docCategory => 'Categoria';

  @override
  String get docContractEndLabel => 'Fim do contrato / data de expiração';

  @override
  String docDeleteMessage(String title) {
    return 'O documento «$title» e o seu ficheiro serão eliminados do cofre.';
  }

  @override
  String get docDeleteTitle => 'Eliminar o documento?';

  @override
  String get docDocxSaved => 'Documento guardado.';

  @override
  String get docDocxTextLevelText =>
      'O texto alterado adota a formatação da primeira secção do parágrafo (run). Tabelas e imagens permanecem inalteradas, mas não são editáveis. Antes de guardar, a aplicação verifica o resultado lendo-o novamente.';

  @override
  String get docDocxTextLevelTitle => 'Nível de texto do documento Word';

  @override
  String get docDocxViewSubtitle =>
      'São mostrados os parágrafos do documento. Através de «Editar texto» (ícone de lápis no topo) pode alterar os textos dos parágrafos; tabelas e imagens permanecem inalteradas, mas não são editáveis.';

  @override
  String get docDocxViewTitle => 'Vista de texto do documento Word';

  @override
  String get docEditImage => 'Editar a imagem';

  @override
  String get docEditInEditorTooltip => 'Editar no editor';

  @override
  String get docEditMetadataTooltip => 'Editar os metadados';

  @override
  String get docEditText => 'Editar o texto';

  @override
  String get docEditWordText => 'Editar o texto do Word';

  @override
  String get docEmptyDocument => '(Documento vazio)';

  @override
  String get docEmptyParagraphHint =>
      'Parágrafo vazio — é possível inserir texto aqui';

  @override
  String get docExportAsDocx => 'Exportar como DOCX';

  @override
  String get docExportAsMarkdown => 'Exportar como Markdown';

  @override
  String get docExportAsPdf => 'Exportar como PDF';

  @override
  String get docExportCancelled => 'Exportação cancelada.';

  @override
  String get docExportOperation => 'Exportação';

  @override
  String docExportSaved(String fileName) {
    return 'Exportação guardada: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'A exportação será partilhada: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportar';

  @override
  String get docFallbackTitle => 'Documento';

  @override
  String get docFileLoadFailed => 'Não foi possível carregar o ficheiro';

  @override
  String get docFileReplaced => 'Ficheiro substituído';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Ficheiro substituído: $size';
  }

  @override
  String get docFileSaved => 'Ficheiro guardado.';

  @override
  String get docGuaranteeHint =>
      'Nota: a data de garantia é uma indicação/estimativa sua. A aplicação não conhece a situação jurídica do seu caso concreto — isto não é aconselhamento jurídico nem um prazo verificado.';

  @override
  String get docGuaranteeUntilLabel => 'A garantia termina em (indicação sua)';

  @override
  String get docImageCannotShow => 'A imagem não pode ser apresentada';

  @override
  String get docImageFallbackTitle => 'Imagem';

  @override
  String get docImageMissing => 'Imagem em falta na pasta da aplicação';

  @override
  String get docImageNotLoaded =>
      'Esta imagem não é carregada (sem imagens de rede na aplicação).';

  @override
  String get docImportAnyFile =>
      'Importar qualquer ficheiro (apenas guardar/partilhar)';

  @override
  String get docImportFileLabel => 'Importar ficheiro (PDF/imagem/texto/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'O ficheiro não é um ficheiro de texto UTF-8 válido e não pode ser editado.';

  @override
  String get docInvalidUtf8View =>
      'O ficheiro não é um ficheiro de texto UTF-8 válido e não pode ser apresentado.';

  @override
  String get docLinkCreateAction => 'Associar';

  @override
  String get docLinkCreateTitle => 'Criar associação';

  @override
  String get docLinkDeleteMessage =>
      'A associação será removida. Os documentos em si permanecem no cofre.';

  @override
  String get docLinkDeleteTitle => 'Eliminar a associação?';

  @override
  String get docLinkDeleteTooltip => 'Eliminar a associação';

  @override
  String get docLinkDeletedDocument => 'Documento eliminado';

  @override
  String get docLinkFab => 'Associação';

  @override
  String get docLinkKindLabel => 'Tipo';

  @override
  String get docLinkLabelHint => 'p. ex., Aditamento n.º 2';

  @override
  String get docLinkLabelOptional => 'Designação (opcional)';

  @override
  String get docLinkLoadFailed => 'Não foi possível carregar as associações';

  @override
  String get docLinkNoSecondDocument =>
      'Ainda não existe um segundo documento no cofre ao qual este documento possa ser associado.';

  @override
  String get docLinkRelationCancellation => 'Rescisão';

  @override
  String get docLinkRelationInvoice => 'Fatura';

  @override
  String get docLinkRelationRelated => 'Outra referência';

  @override
  String get docLinkRelationSupplement => 'Aditamento / complemento';

  @override
  String get docLinkTargetLabel => 'Remete para o documento';

  @override
  String get docLinksEmpty =>
      'Ainda não há associações.\nAssocie este documento, p. ex., ao seu aditamento, à rescisão correspondente ou a uma fatura.';

  @override
  String get docLinksIncoming => 'É referenciado por';

  @override
  String get docLinksIntro =>
      'A árvore genealógica mostra quais documentos estão relacionados — p. ex., contrato, aditamento, rescisão e fatura.';

  @override
  String get docLinksNotOpened =>
      'As ligações não são abertas — a aplicação funciona totalmente offline.';

  @override
  String get docLinksOutgoing => 'Remete para';

  @override
  String get docLinksTitle => 'Árvore genealógica do contrato';

  @override
  String get docLinksTooltip => 'Árvore genealógica do contrato (associações)';

  @override
  String get docLoadFailed => 'Não foi possível carregar o documento';

  @override
  String get docMimeTypeLabel => 'Tipo de ficheiro';

  @override
  String get docModifiedLabel => 'Última alteração';

  @override
  String get docNextPage => 'Página seguinte';

  @override
  String get docNoChanges => 'Sem alterações.';

  @override
  String get docNoPreviewSubtitle =>
      'O ficheiro está guardado no cofre (com hash e tamanho) e pode ser partilhado ou aberto noutra aplicação através do menu de partilha.';

  @override
  String get docNoPreviewTitle =>
      'Não há pré-visualização para este tipo de ficheiro';

  @override
  String get docNotFound => 'Documento não encontrado.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Rescindir até: $deadline (fim do contrato: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Antes do fim do contrato, na unidade escolhida.';

  @override
  String get docNoticePeriodLabel => 'Prazo de pré-aviso';

  @override
  String get docOcrHelper =>
      'Cole aqui o texto do documento para que a pesquisa de texto completo o encontre. O reconhecimento automático de texto (OCR) virá numa versão posterior — precisa de um modelo incluído, porque a aplicação não usa a Internet para essas funções.';

  @override
  String get docOcrLabel => 'Texto reconhecido (opcional)';

  @override
  String get docOpenInRichEditorTooltip => 'Abrir no editor de texto rico';

  @override
  String docPageOf(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Página $pageString de $totalString';
  }

  @override
  String get docPageRenderFailed => 'Não foi possível renderizar a página';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Parágrafo $indexString';
  }

  @override
  String get docPrevPage => 'Página anterior';

  @override
  String get docPreview => 'Pré-visualização';

  @override
  String get docRawText => 'Texto bruto';

  @override
  String get docReminderActivate => 'Ativar o lembrete';

  @override
  String get docReminderSubtitle =>
      'Notificação local antes do prazo (predefinição 14 e 3 dias antes, alterável nas Definições). Aplica-se com as mesmas antecedências também à data de garantia.';

  @override
  String get docRichReadError =>
      'Não foi possível ler o documento de texto rico.';

  @override
  String get docShareOpenOtherApp => 'Partilhar / abrir noutra aplicação';

  @override
  String get docShow => 'Mostrar';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Tamanho';

  @override
  String get docStatusActive => 'Ativo';

  @override
  String get docStatusArchived => 'Arquivado';

  @override
  String get docStatusCancelled => 'Rescindido';

  @override
  String get docStatusHelper =>
      'Documentos rescindidos e arquivados já não acionam lembretes.';

  @override
  String get docTableAddColumn => 'Coluna';

  @override
  String get docTableAddRow => 'Linha';

  @override
  String get docTableApply => 'Aplicar';

  @override
  String get docTableCellHint => 'Célula';

  @override
  String get docTableEditTitle => 'Editar a tabela';

  @override
  String get docTableFirstRowHeader =>
      'A primeira linha é a linha de cabeçalho';

  @override
  String get docTableHeaderHint => 'Cabeçalho';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remover a coluna $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Remover a linha $indexString';
  }

  @override
  String get docTextHint => 'Texto do documento';

  @override
  String get docTitleLabel => 'Título *';

  @override
  String get docTitlePlain => 'Título';

  @override
  String get docUnknown => 'desconhecido';

  @override
  String get docWarrantyUntilLabel => 'A garantia termina em';

  @override
  String get done => 'Concluído';

  @override
  String get edit => 'Editar';

  @override
  String editorCharCountNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString caracteres',
      one: '1 carácter',
    );
    return '$_temp0 · É sempre adotado e exportado o texto completo.';
  }

  @override
  String get editorConvertNote =>
      'O texto é adotado na totalidade e guardado como novo documento de texto rico — o original permanece inalterado.';

  @override
  String get editorDiscard => 'Rejeitar';

  @override
  String get editorDiscardBody => 'O documento foi alterado, mas não guardado.';

  @override
  String get editorDiscardTitle => 'Rejeitar as alterações?';

  @override
  String get editorEditDocument => 'Editar o documento';

  @override
  String get editorEditTable => 'Editar a tabela';

  @override
  String get editorExportDocx => 'Exportar como DOCX';

  @override
  String get editorExportMarkdown => 'Exportar como Markdown';

  @override
  String get editorExportOp => 'Exportação';

  @override
  String get editorExportPdf => 'Exportar como PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Exportação guardada: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'A exportação será partilhada: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportar';

  @override
  String get editorFontHuge => 'Muito grande';

  @override
  String get editorFontLarge => 'Grande';

  @override
  String get editorFontMonospace => 'Largura fixa';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Pequeno';

  @override
  String get editorImageMissing => 'Imagem em falta na pasta da aplicação';

  @override
  String get editorImageNotDisplayable => 'A imagem não pode ser apresentada';

  @override
  String get editorImageUnreadable => 'Não foi possível ler a imagem';

  @override
  String get editorInsertImage => 'Inserir imagem';

  @override
  String get editorInsertTable => 'Inserir tabela';

  @override
  String get editorKeepEditing => 'Continuar a editar';

  @override
  String get editorLinksOffline =>
      'As ligações não são abertas — a aplicação funciona totalmente offline.';

  @override
  String get editorLoadFailed => 'Não foi possível carregar o documento';

  @override
  String get editorNewDocument => 'Novo documento';

  @override
  String get editorNotRichText =>
      'Este documento não é um documento de texto rico ou foi eliminado.';

  @override
  String get editorNotUtf8 =>
      'O ficheiro não é um ficheiro de texto UTF-8 válido e não pode ser convertido.';

  @override
  String get editorOpenInEditor => 'Abrir no editor';

  @override
  String get editorPlaceholder => 'Escrever texto …';

  @override
  String get editorSaved => 'Documento guardado.';

  @override
  String get editorSaving => 'A guardar …';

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
  String get editorTableUnreadable => 'Não foi possível ler a tabela';

  @override
  String get editorTitleLabel => 'Título';

  @override
  String get emergencyAllergiesLabel => 'Alergias / intolerâncias';

  @override
  String get emergencyBloodTypeLabel => 'Grupo sanguíneo';

  @override
  String get emergencyContact1Label =>
      'Contacto de emergência 1 (nome, telefone)';

  @override
  String get emergencyContact2Label =>
      'Contacto de emergência 2 (nome, telefone)';

  @override
  String get emergencyContactsOnlySubject =>
      'Cartão de emergência — apenas contactos de emergência';

  @override
  String get emergencyContactsOnlyText =>
      'Cria um cartão reduzido para partilha que contém apenas o nome e os dois contactos de emergência — sem grupo sanguíneo, sem medicamentos, sem dados de seguro.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Exportação: apenas contactos de emergência';

  @override
  String get emergencyInsuranceLabel => 'Seguro de saúde';

  @override
  String get emergencyMedicationsLabel => 'Medicamentos';

  @override
  String get emergencyNameLabel => 'Nome';

  @override
  String get emergencyNotesLabel => 'Outras notas';

  @override
  String get emergencyPdfPreviewTab => 'Pré-visualização do PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Número de segurado';

  @override
  String get emergencySaved => 'Cartão de emergência guardado.';

  @override
  String get emergencySensitiveText =>
      'O cartão de emergência contém dados de saúde. Fica no dispositivo — partilhe o PDF apenas conscientemente com pessoas de confiança.';

  @override
  String get emergencySensitiveTitle => 'Dados sensíveis';

  @override
  String get emergencyShareContactsOnly =>
      'Partilhar apenas os contactos de emergência como PDF';

  @override
  String get emergencySharePdfTooltip => 'Partilhar o PDF';

  @override
  String get emergencyTitle => 'Cartão de emergência';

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

    return 'A cópia de segurança provém de uma versão mais recente da aplicação (esquema $backupVersionString, suportado: $supportedVersionString). Atualize primeiro a aplicação.';
  }

  @override
  String get errCropEmpty => 'A área de recorte está vazia.';

  @override
  String get errDocxInvalidZip =>
      'O ficheiro não é um DOCX válido (ZIP defeituoso).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'O ficheiro não é um DOCX válido (falta $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'O parágrafo $indexString não existe ($totalString parágrafos).';
  }

  @override
  String get errDocxUnreadable => 'Não foi possível ler o documento DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Validação falhou: o número de parágrafos alterou-se.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validação falhou: o parágrafo $indexString não foi escrito corretamente.';
  }

  @override
  String get errElementOutsidePage => 'Um elemento está fora da página.';

  @override
  String get errElementSizeInvalid => 'Um elemento não tem um tamanho válido.';

  @override
  String get errFontSizePositive =>
      'O tamanho da letra tem de ser maior do que 0.';

  @override
  String get errHandoverNotSigned => 'Esta entrega não está assinada.';

  @override
  String get errImageAspectInvalid => 'A proporção da imagem é inválida.';

  @override
  String get errImageUnreadable =>
      'Não foi possível ler a imagem (formato desconhecido ou defeituoso).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Verificação de integridade falhou: $countString fotografia(s) não correspondem ao hash guardado. O auto não será assinado.';
  }

  @override
  String get errLinkCycle =>
      'Esta ligação criaria um ciclo na árvore genealógica do contrato e é, por isso, rejeitada.';

  @override
  String get errLinkDocumentsMissing =>
      'Ambos os documentos da ligação têm de existir no cofre.';

  @override
  String get errLinkDuplicate => 'Esta ligação já existe.';

  @override
  String get errLinkSelfReference =>
      'Um documento não pode remeter para si próprio.';

  @override
  String get errLinkUnknownRelation => 'Tipo de ligação desconhecido.';

  @override
  String get errMergeMinTwo => 'Para juntar são necessários pelo menos 2 PDFs.';

  @override
  String get errNoPagesToMerge => 'Sem páginas para juntar.';

  @override
  String get errNoRedactAreas => 'Não foram indicadas áreas de ocultação.';

  @override
  String get errPageSizeInvalid => 'O tamanho da página é inválido.';

  @override
  String get errPasswordTooShort =>
      'A palavra-passe tem de ter pelo menos 10 caracteres.';

  @override
  String get errSelectArea => 'Selecione pelo menos uma área.';

  @override
  String get errSelectObjects => 'Selecione pelo menos um objeto.';

  @override
  String get errSignatureNameRequired => 'Indique um nome para a assinatura.';

  @override
  String get errVaultAuth => 'Palavra-passe errada ou ficheiro danificado.';

  @override
  String get errVaultChecksumMismatch =>
      'A soma de verificação do conteúdo da cópia de segurança não coincide.';

  @override
  String get errVaultContentDamaged =>
      'O conteúdo da cópia de segurança está danificado.';

  @override
  String get errVaultFileTooShort =>
      'O ficheiro é demasiado curto para uma cópia de segurança .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'O cabeçalho da cópia de segurança está danificado.';

  @override
  String get errVaultInvalidFile => 'Não é um ficheiro .utvault válido.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Versão de formato desconhecida $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Procedimento KDF desconhecido: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Profissão e candidaturas';

  @override
  String get galleryAreaHousing => 'Habitação e entrega';

  @override
  String get galleryAreaLegal => 'Direito e procurações';

  @override
  String get galleryAreaMoney => 'Dinheiro e negócios';

  @override
  String get galleryAreaMoving => 'Mudança';

  @override
  String get galleryAreaOther => 'Outros';

  @override
  String get galleryAreaPrivate => 'Privado e celebrações';

  @override
  String get galleryAreaTerminations => 'Rescisões';

  @override
  String get galleryAreaWork => 'Trabalho e organização';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» será eliminado. Um PDF já guardado no cofre permanece lá.';
  }

  @override
  String get galleryDeleteDocumentTitle => 'Eliminar o documento?';

  @override
  String get galleryDeleteDocumentTooltip => 'Eliminar o documento';

  @override
  String get galleryDeleteDraftTitle => 'Eliminar o rascunho?';

  @override
  String get galleryDeleteDraftTooltip => 'Eliminar o rascunho';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» será removido. Os rascunhos guardados permanecem, mas já não podem ser abertos sem o pacote.';
  }

  @override
  String get galleryDeletePackageTitle => 'Eliminar o pacote?';

  @override
  String get galleryDeletePackageTooltip => 'Eliminar o pacote importado';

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
  String get galleryDocumentDeleted => 'Documento eliminado.';

  @override
  String get galleryHtmlTemplate => 'Modelo HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF no cofre';

  @override
  String get galleryImportRejected => 'Importação rejeitada';

  @override
  String galleryImportSuccess(String title) {
    return 'Modelo «$title» importado e verificado.';
  }

  @override
  String get galleryImportZip => 'Importar um pacote de modelos próprio (ZIP)';

  @override
  String get galleryImportedPackage => 'Pacote importado';

  @override
  String get galleryInVaultSuffix => ' · guardado no cofre';

  @override
  String get galleryIntro =>
      'Escolha primeiro um design e depois preencha o formulário — o texto pode depois ser editado livremente. Tudo fica offline neste dispositivo. Os registos com emblema HTML são modelos do motor HTML local (formulário, edição direta e modo de impressão a preto e branco).';

  @override
  String get galleryLoadError => 'Erro ao carregar';

  @override
  String get galleryLoadFailed => 'Não foi possível carregar os modelos';

  @override
  String get galleryMyDocuments => 'Os meus documentos';

  @override
  String get galleryMyHtmlDrafts => 'Os meus rascunhos HTML';

  @override
  String get galleryNoDocuments =>
      'Ainda não há documentos. Escolha acima um modelo para criar o primeiro.';

  @override
  String get galleryTitle => 'Modelos e designs';

  @override
  String get handoverAddressLabel => 'Morada do imóvel *';

  @override
  String get handoverAddressRequired => 'Introduza a morada';

  @override
  String get handoverClose => 'Fechar';

  @override
  String get handoverCompareBanner =>
      'O relatório compara divisões e defeitos da entrada com esta saída e compensa os custos de reparação de novos defeitos com a caução (livro, área Caução).';

  @override
  String get handoverCompareFailed => 'A comparação falhou';

  @override
  String get handoverCompareNoMoveIn =>
      'Não foi encontrada nenhuma entrega de entrada para esta entrega de saída (mesma mudança ou mesma morada). Registe primeiro a entrega de entrada.';

  @override
  String get handoverCompareSubtitle =>
      'Comparar entrada com saída, compensar custos de reparação com a caução (PDF)';

  @override
  String get handoverCompareTitle => 'Comparação + caução';

  @override
  String get handoverDateLabel => 'Data da entrega';

  @override
  String handoverDeleteMessage(String address) {
    return 'A entrega «$address» será eliminada definitivamente com todas as divisões, defeitos, fotografias, leituras de contadores e chaves. Isto não pode ser anulado.';
  }

  @override
  String get handoverDeleteTitle => 'Eliminar a entrega?';

  @override
  String get handoverDepositSubtitle =>
      'Montante, estado de pagamento/devolução, prazos próprios e documentos associados';

  @override
  String get handoverDeviationsText =>
      'Estes componentes já não coincidem com o estado no momento da assinatura. Toque num componente para saltar para esse ponto:';

  @override
  String get handoverDeviationsTitle => 'Divergência encontrada';

  @override
  String get handoverEditTitle => 'Editar a entrega';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nAlterações apenas são possíveis como nova versão.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Tipo, número, identificação, entregue sim/não';

  @override
  String get handoverLandlordLabel => 'Senhorio';

  @override
  String get handoverLandlordSubtitle =>
      'Confirmação unilateral para o registo no serviço de atendimento ao cidadão, pré-preenchida a partir dos dados do auto (PDF)';

  @override
  String get handoverLandlordTitle => 'Confirmação de residência do senhorio';

  @override
  String get handoverLedgerSubtitle =>
      'Livro local — sem conta, sem IBAN necessário';

  @override
  String get handoverLedgerTitle => 'Caução e renda';

  @override
  String get handoverListEmpty =>
      'Ainda não há nenhuma entrega.\nCrie a sua primeira entrega — divisões, contadores e chaves são registados passo a passo.';

  @override
  String get handoverListTitle => 'Entregas';

  @override
  String get handoverLockedText =>
      'Esta entrega já não pode ser alterada. Para correções, crie uma nova versão.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Leituras por contador em todas as entregas, com diferenças de consumo e gráfico';

  @override
  String get handoverMetersSubtitle =>
      'Eletricidade, gás, água, aquecimento — com verificação de plausibilidade';

  @override
  String get handoverMoveIn => 'Entrada';

  @override
  String get handoverMoveOut => 'Saída';

  @override
  String get handoverNew => 'Entrega';

  @override
  String get handoverNewTitle => 'Nova entrega';

  @override
  String get handoverNewVersionSubtitle =>
      'Copia todo o conteúdo para uma nova entrega editável; a versão antiga permanece inalterada.';

  @override
  String get handoverNewVersionTitle => 'Criar nova versão';

  @override
  String get handoverNoAddress => '(sem morada)';

  @override
  String get handoverNoHandoverYet => 'Ainda não existe nenhuma entrega.';

  @override
  String get handoverNoPreset => 'Sem predefinição — divisões padrão';

  @override
  String get handoverNotFound => 'Entrega não encontrada.';

  @override
  String get handoverNotesLabel => 'Observações';

  @override
  String get handoverOpenHtmlTemplate =>
      'Abrir como modelo HTML (com exportação a P/B)';

  @override
  String get handoverOpenStatus => 'em aberto';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Atenção: $countString fotografias não coincidem com o hash guardado ou estão em falta.',
      one:
          'Atenção: 1 fotografia não coincide com o hash guardado ou está em falta.',
    );
    return '$_temp0 O auto não pode, assim, ser considerado inalterado.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Esta entrega está assinada e bloqueada. O modelo cria um novo documento; o original permanece inalterado.';

  @override
  String get handoverPdfRecheck => 'Verificar novamente';

  @override
  String get handoverPdfSubtitle =>
      'Criar, verificar e partilhar (com cadeia de hash)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Auto de entrega – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF do auto';

  @override
  String get handoverPdfUnsignedBanner =>
      'Esta entrega ainda não está assinada. O PDF mostra «não assinado» e nenhuma cadeia de hash.';

  @override
  String get handoverPresetAdd => 'Predefinição';

  @override
  String get handoverPresetChooseHandover => 'Escolher a entrega';

  @override
  String get handoverPresetCreate => 'Criar';

  @override
  String get handoverPresetCreateTitle => 'Criar predefinição';

  @override
  String handoverPresetCreated(String name) {
    return 'Predefinição «$name» criada.';
  }

  @override
  String get handoverPresetDefaultName => 'Predefinição';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'A predefinição «$name» será eliminada. As entregas já criadas permanecem inalteradas.';
  }

  @override
  String get handoverPresetDeleteTitle => 'Eliminar a predefinição?';

  @override
  String get handoverPresetEditTitle => 'Editar a predefinição';

  @override
  String get handoverPresetFromHandover => 'Criar a partir de uma entrega';

  @override
  String get handoverPresetFromSubtitle =>
      'Adotar divisões e contadores de uma entrega';

  @override
  String get handoverPresetHelper =>
      'Pré-preenche as divisões e os contadores da nova entrega';

  @override
  String get handoverPresetLabel => 'Predefinição de imóvel (opcional)';

  @override
  String get handoverPresetManual => 'Criar manualmente';

  @override
  String get handoverPresetManualSubtitle => 'Introduzir nome e divisões';

  @override
  String get handoverPresetMetersKept =>
      'Os contadores da predefinição são mantidos. A forma mais fácil de alterar contadores é através de «Criar a partir de uma entrega».';

  @override
  String handoverPresetMetersLine(int count, String meters) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString contadores',
      one: '1 contador',
    );
    return '$_temp0: $meters';
  }

  @override
  String handoverPresetNameFrom(String address) {
    return 'Predefinição: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Nome da predefinição';

  @override
  String get handoverPresetNameRequired => 'Introduza um nome.';

  @override
  String get handoverPresetNameStarLabel => 'Nome *';

  @override
  String get handoverPresetNameTitle => 'Dar nome à predefinição';

  @override
  String get handoverPresetRoomsHint => 'Cozinha\nCasa de banho\nCorredor';

  @override
  String get handoverPresetRoomsLabel => 'Divisões (uma por linha)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString divisões',
      one: '1 divisão',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Ainda não há predefinições.\nCrie uma predefinição ou crie uma a partir de uma entrega existente — as novas entregas são então pré-preenchidas com um toque.';

  @override
  String get handoverPresetsTitle => 'Predefinições de imóvel';

  @override
  String get handoverRoomsSubtitle =>
      'Verificar divisão a divisão, registar defeitos com fotografias';

  @override
  String get handoverSaving => 'A guardar …';

  @override
  String get handoverSignedLocked => 'Assinada e bloqueada';

  @override
  String get handoverSignedStatus => 'assinada';

  @override
  String get handoverTenantLabel => 'Inquilino';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Inquilino: $tenant · Senhorio: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Histórico de provas de todos os defeitos deste imóvel, entre a entrada e a saída';

  @override
  String get handoverTitle => 'Entrega';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Divergência encontrada: os dados guardados já não coincidem com o hash do auto. Para esta entrega não existem hashes de componentes (dados antigos), pelo que o ponto não pode ser determinado com mais precisão.';

  @override
  String get handoverVerifyOperation => 'Verificação';

  @override
  String get handoverVerifySubtitle =>
      'Recalcular e comparar a cadeia de hash e os hashes das fotografias';

  @override
  String get handoverVerifySuccess =>
      'Verificação com sucesso: a cadeia de hash coincide.';

  @override
  String get handoverVerifyTitle => 'Verificar o auto';

  @override
  String get healthAuditFailedFallback =>
      'Não foi possível executar a auditoria.';

  @override
  String get healthDeleteAction => 'Eliminar …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ficheiro(s) sem registo na base de dados serão eliminados definitivamente:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nIsto não pode ser anulado.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… e mais $countString';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Lista primeiro os ficheiros e só elimina após a sua confirmação expressa no diálogo.';

  @override
  String get healthDeleteOrphansTitle => 'Eliminar ficheiros órfãos?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Eliminar ficheiros órfãos ($countString)';
  }

  @override
  String get healthDeletePermanently => 'Eliminar definitivamente';

  @override
  String healthDeletedMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ficheiros órfãos eliminados.',
      one: '1 ficheiro órfão eliminado.',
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

    return '$deletedString eliminados, $failedString não puderam ser eliminados.';
  }

  @override
  String get healthNoResult => 'Nenhum resultado de auditoria disponível.';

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

    return '$okString OK · $warningsString aviso(s) · $errorsString erros. A auditoria é apenas de leitura e não altera nada.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Resultado global: $label';
  }

  @override
  String get healthRepairNote =>
      'Apenas mediante a sua ação expressa — a própria auditoria não repara nem elimina nada.';

  @override
  String get healthRepairSection => 'Ações de reparação';

  @override
  String get healthRerunTooltip => 'Executar a auditoria novamente';

  @override
  String get healthRescheduleAction => 'Reagendar';

  @override
  String get healthRescheduleFailedFallback =>
      'Não foi possível reagendar os lembretes. Tente novamente.';

  @override
  String get healthRescheduleSubtitle =>
      'Reagenda todos os lembretes a partir do inventário de dados atual (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Os lembretes foram reagendados. Nota: os erros do plug-in de notificações são registados internamente pela sincronização de lembretes e não são transmitidos como exceções — um erro silencioso do plug-in não pode, por isso, ser apresentado individualmente aqui.';

  @override
  String get healthRescheduleTitle => 'Reagendar lembretes';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Aviso';

  @override
  String get healthTitle => 'Auditoria de saúde e proteção';

  @override
  String get htmlAddRow => 'Adicionar linha';

  @override
  String get htmlBack => 'Voltar';

  @override
  String get htmlBlockDivider => 'Linha divisória';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Título $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Este tipo de bloco é mantido no formulário e aqui só pode ser movido ou eliminado.';

  @override
  String get htmlBlockPageBreak => 'Quebra de página';

  @override
  String get htmlBlockParagraph => 'Parágrafo';

  @override
  String get htmlBlockSignature => 'Assinatura';

  @override
  String get htmlBlockTable => 'Tabela';

  @override
  String get htmlBlocksStale =>
      'O formulário foi alterado. Os blocos abaixo são ainda o estado antigo.';

  @override
  String get htmlBwDescription =>
      'Preto e branco estrito: texto em preto puro, áreas brancas (cabeçalhos de tabela em cinzento claro), linhas pretas — para uma impressão limpa e preenchimento manual.';

  @override
  String get htmlBwMode => 'Preto e branco (impressão)';

  @override
  String get htmlChangeKindChanged => 'alterado';

  @override
  String get htmlChangeKindNew => 'novo';

  @override
  String get htmlChangeKindRemoved => 'removido';

  @override
  String get htmlClose => 'Fechar';

  @override
  String get htmlColorDescription =>
      'Pré-visualização a cores como no design do modelo. Para impressões em impressoras P/B, vale a pena o modo a preto e branco.';

  @override
  String get htmlColorMode => 'Cor';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Coluna $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Complete ainda';

  @override
  String get htmlCreate => 'Criar';

  @override
  String get htmlDateFormatHint => 'DD.MM.AAAA';

  @override
  String get htmlDeleteBlock => 'Eliminar o bloco';

  @override
  String get htmlDeleteRow => 'Eliminar a linha';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bloco de texto $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Este rascunho diverge do modelo vazio:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Alterações face ao modelo';

  @override
  String get htmlDirectHint =>
      'Toque num bloco para alterar o seu texto. Títulos podem ser convertidos em parágrafos e vice-versa; os blocos podem ser movidos, eliminados e inseridos de novo.';

  @override
  String get htmlDocumentTitleLabel => 'Título do documento';

  @override
  String get htmlDraftNotFound => 'Este rascunho não foi encontrado.';

  @override
  String get htmlDraftSaved => 'Rascunho guardado.';

  @override
  String get htmlEditListTitle => 'Editar a lista';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Editar a linha $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Editar a tabela';

  @override
  String get htmlEditTextTitle => 'Editar o texto';

  @override
  String get htmlExportAnyway => 'Exportar na mesma';

  @override
  String get htmlInsertBlock => 'Inserir o bloco';

  @override
  String get htmlKindLabel => 'Tipo';

  @override
  String get htmlLegalHint =>
      'Ajuda de redação desta aplicação — não é aconselhamento jurídico. Prazos e requisitos formais resultam do contrato e da lei.';

  @override
  String get htmlListHint => 'Um ponto por linha';

  @override
  String htmlLoadFailed(String error) {
    return 'Não foi possível carregar o modelo.\n$error';
  }

  @override
  String get htmlMenuExport => 'Exportar o PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Criar o dossiê de candidatura';

  @override
  String get htmlMenuPreview => 'Pré-visualização do PDF';

  @override
  String get htmlMenuShare => 'Partilhar o PDF';

  @override
  String get htmlMenuVault => 'Guardar o PDF no cofre';

  @override
  String get htmlModeDesign => 'Design e P/B';

  @override
  String get htmlModeDirect => 'Direto';

  @override
  String get htmlModeForm => 'Formulário';

  @override
  String get htmlMoveDown => 'Mover para baixo';

  @override
  String get htmlMoveUp => 'Mover para cima';

  @override
  String get htmlNewHeading => 'Novo título';

  @override
  String get htmlNewParagraph => 'Novo parágrafo';

  @override
  String get htmlNoRows => 'Ainda não há linhas.';

  @override
  String get htmlNoSignatureHint =>
      'Sem assinatura guardada — será impressa uma linha. Gere as assinaturas no cofre.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Este modelo foi alterado desde o último armazenamento deste rascunho$versions. O seu rascunho permanece inalterado — campos novos ou alterados do modelo podem não ser visíveis aqui. Guardar repõe esta nota.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (rascunho: versão $draftVersion, modelo: versão $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Escolher a data';

  @override
  String get htmlPortfolioBuildTitle => 'Criar o dossiê de candidatura';

  @override
  String get htmlPortfolioBuilding => 'A criar …';

  @override
  String get htmlPortfolioCertificates => 'Certificados do cofre';

  @override
  String get htmlPortfolioCoverLetterLabel =>
      'Carta de apresentação (rascunho)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Folha de rosto (rascunho)';

  @override
  String get htmlPortfolioCreate => 'Criar o dossiê';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'O dossiê está no cofre ($pagesString páginas):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Dossiê de candidatura criado';

  @override
  String get htmlPortfolioImage => 'Imagem';

  @override
  String get htmlPortfolioIntro =>
      'Ordem: folha de rosto, carta de apresentação, este currículo, depois os certificados. Os certificados são adotados como páginas PDF (o texto é preservado) ou como páginas de imagem — outros formatos (p. ex., DOCX) não podem ser incorporados e não estão disponíveis para seleção.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'Não foi possível carregar a seleção.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs => 'Sem documentos PDF ou de imagem no cofre.';

  @override
  String get htmlPortfolioNone => '— nenhum —';

  @override
  String htmlPortfolioPartLine(int count, String label) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '• $label — $countString páginas',
      one: '• $label — 1 página',
    );
    return '$_temp0';
  }

  @override
  String get htmlPortfolioPdf => 'PDF';

  @override
  String htmlPortfolioSkipped(String lines) {
    return '\n\nNão adotados:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Falta o modelo «$id».';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Dossiê de candidatura — $title';
  }

  @override
  String get htmlRegenerate => 'Gerar de novo';

  @override
  String get htmlRow => 'Linha';

  @override
  String get htmlSaveDraftTooltip => 'Guardar o rascunho';

  @override
  String get htmlSignatureHint =>
      'Escolher uma assinatura guardada ou imprimir uma linha.';

  @override
  String get htmlSignatureLineOption => 'Linha (sem imagem de assinatura)';

  @override
  String get htmlStayHere => 'Ficar aqui';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Cabeçalho: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'O modelo não foi encontrado.';

  @override
  String get htmlTemplateTitle => 'Modelo';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'O modelo «$id» já não está disponível.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Notas sobre o modelo: $warnings';
  }

  @override
  String get htmlTextLabel => 'Texto';

  @override
  String get htmlUnderstood => 'Compreendido';

  @override
  String get htmlVaultSavedText =>
      'O PDF está agora no cofre e pode aí ser editado com as ferramentas PDF (juntar, assinar, gerir páginas, ocultar).';

  @override
  String get htmlVaultSavedTitle => 'Guardado no cofre';

  @override
  String get htmlViewInVault => 'Ver no cofre';

  @override
  String get imageApplyCrop => 'Aplicar o recorte';

  @override
  String get imageClearStrokes => 'Apagar os traços';

  @override
  String get imageCrop => 'Recortar';

  @override
  String get imageDoneSave => 'Concluído — guardar';

  @override
  String get imageDragHint => 'Desenhe a área com o dedo ou o rato.';

  @override
  String get imageDraw => 'Desenhar';

  @override
  String get imageDrawHint =>
      'Desenhe sobre a imagem com o dedo ou o rato (vermelho).';

  @override
  String get imageEditTitle => 'Editar a imagem';

  @override
  String get imageLoadFailed => 'Não foi possível carregar a imagem';

  @override
  String get imageNoChanges => 'Sem alterações.';

  @override
  String get imageReplace => 'Substituir';

  @override
  String get imageReplaced => 'Imagem substituída.';

  @override
  String get imageRotate => 'Rodar';

  @override
  String get imageSaveAsNew => 'Guardar como novo ficheiro';

  @override
  String get imageSaveBody =>
      'Guardar como novo ficheiro cria um novo documento no cofre e o original permanece inalterado. Substituir sobrescreve o original de forma irrevogável.';

  @override
  String get imageSaveTitle => 'Guardar a imagem editada';

  @override
  String get imageSavedAsNew => 'Guardado como novo documento.';

  @override
  String get imageSaving => 'A guardar …';

  @override
  String get imageStrokeLabel => 'Traço:';

  @override
  String get imageStrokeMedium => 'Médio';

  @override
  String get imageStrokeThick => 'Grosso';

  @override
  String get imageStrokeThin => 'Fino';

  @override
  String imageTitleEdited(String title) {
    return '$title (editado)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportado.';

  @override
  String get inventoryCsvTooltip => 'Exportar como CSV';

  @override
  String get inventoryExportCancelled => 'Exportação cancelada.';

  @override
  String get inventoryHtmlTooltip =>
      'Abrir como modelo HTML (inventário e lista de verificação, impressão a P/B)';

  @override
  String inventoryIntro(String title) {
    return 'Inventário de «$title» com valores estimados — para o seguro do recheio da casa ou da mudança. Os valores são as suas estimativas, não uma avaliação.';
  }

  @override
  String inventoryItemCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString objetos',
      one: '1 objeto',
    );
    return '$_temp0';
  }

  @override
  String get inventoryLoading => 'a carregar …';

  @override
  String get inventoryNoBoxes => 'Não existem caixas.';

  @override
  String get inventoryOverview => 'Vista geral';

  @override
  String get inventoryPdfPreview => 'Pré-visualização do PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventário e lista de verificação – $title';
  }

  @override
  String get inventoryTitle => 'Inventário de seguro';

  @override
  String get keysAdd => 'Chave';

  @override
  String get keysAddTitle => 'Adicionar chave';

  @override
  String get keysAllHandedOver =>
      'Todas as chaves estão marcadas como entregues — não falta nenhuma para entrega posterior.';

  @override
  String keysDeleteMessage(String type) {
    return 'O registo «$type» será eliminado.';
  }

  @override
  String get keysDeleteTitle => 'Eliminar o registo da chave?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Entrega posterior de chaves – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Documentar chaves em falta (não entregues) como entrega posterior (modelo HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Documentar a entrega posterior';

  @override
  String get keysEmpty => 'Ainda não foram registadas chaves.';

  @override
  String get keysHandedOver => 'entregue';

  @override
  String get keysHandedOverLabel => 'Entregue';

  @override
  String get keysLabelLabel => 'Identificação';

  @override
  String get keysNoLabel => 'sem identificação';

  @override
  String get keysNotHandedOver => 'não entregue';

  @override
  String get keysQuantityLabel => 'Número';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Recibo das chaves – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Recibo pré-preenchido das chaves entregues (modelo HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Criar o recibo das chaves';

  @override
  String get keysTitle => 'Registo de chaves';

  @override
  String get keysTypeLabel => 'Tipo de chave';

  @override
  String get labelsDecreaseStartTooltip => 'Diminuir a posição inicial';

  @override
  String get labelsIncreaseStartTooltip => 'Aumentar a posição inicial';

  @override
  String get labelsLayoutCompact => 'Compacto (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Layout:';

  @override
  String get labelsLayoutLarge => 'Grande (2 × 4)';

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
      other: '$countString etiquetas no início da primeira folha ficam livres.',
      one: '1 etiqueta no início da primeira folha fica livre.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Folha restante: a impressão começa na etiqueta';

  @override
  String get labelsListLayoutNote =>
      'No layout de lista não há posições fixas de etiquetas — a posição inicial não é aplicada aí.';

  @override
  String get labelsNewSheetNote =>
      'Nova folha: a impressão começa na primeira etiqueta.';

  @override
  String get labelsNoneUnprinted =>
      'Sem etiquetas por imprimir. Desative o interruptor para imprimir todas as etiquetas novamente.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString de $totalString caixas na folha';
  }

  @override
  String get labelsOnlyUnprinted => 'Apenas etiquetas ainda não impressas';

  @override
  String get labelsShareButton => 'Partilhar';

  @override
  String get labelsShareSubject => 'Etiquetas QR';

  @override
  String get labelsSheetSaved => 'Folha de etiquetas guardada.';

  @override
  String get labelsSheetShared => 'A folha de etiquetas foi partilhada.';

  @override
  String get labelsTitle => 'Folha de etiquetas QR';

  @override
  String get landlordAddressLabel => 'Morada do imóvel *';

  @override
  String landlordDocTitle(String address) {
    return 'Confirmação de residência do senhorio $address';
  }

  @override
  String get landlordFillAll =>
      'Preencha todos os dados — a pré-visualização aparecerá então aqui.';

  @override
  String get landlordLandlordLabel =>
      'Senhorio / pessoa que disponibiliza a habitação *';

  @override
  String get landlordMoveInDateLabel => 'Data da entrada';

  @override
  String get landlordSaveToVault => 'Guardar no cofre';

  @override
  String get landlordSavedToVault => 'PDF guardado no cofre.';

  @override
  String get landlordSaving => 'A guardar …';

  @override
  String get landlordTenantLabel => 'Pessoa que se muda (inquilino) *';

  @override
  String get ledgerAdd => 'Registo';

  @override
  String get ledgerAmountLabel => 'Montante';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Data';

  @override
  String ledgerDeleteMessage(String title) {
    return 'O registo «$title» será eliminado.';
  }

  @override
  String get ledgerDeleteTitle => 'Eliminar o registo?';

  @override
  String get ledgerDeposit => 'Caução';

  @override
  String get ledgerEmpty =>
      'Sem registos. Registe aqui a caução e os pagamentos de renda — aparecem no auto de entrega.';

  @override
  String get ledgerEntryTitle => 'Registo do livro';

  @override
  String get ledgerExpense => 'Despesa';

  @override
  String get ledgerIncoming => 'Entrada';

  @override
  String get ledgerInvalidAmount => 'Introduza um montante válido.';

  @override
  String get ledgerLocalNote =>
      'Livro puramente local para caução e renda. Não é efetuado qualquer pagamento e não é necessário IBAN.';

  @override
  String get ledgerNoteLabel => 'Nota';

  @override
  String get ledgerRent => 'Renda';

  @override
  String get ledgerTitleLabel => 'Designação *';

  @override
  String get legalBackupText =>
      'As cópias de segurança são encriptadas com AES-256-GCM; a chave é derivada da sua palavra-passe através de PBKDF2 (210.000 iterações). Não existe recuperação de palavra-passe: palavra-passe perdida = cópia de segurança perdida.';

  @override
  String get legalBackupTitle => 'Cópia de segurança e palavra-passe';

  @override
  String get legalDeadlinesText =>
      'Todos os prazos (p. ex., registo de morada na junta/serviço de atendimento ao cidadão, prazos de pré-aviso, pedido de reexpedição de correio) são valores de orientação não vinculativos. Os prazos legais podem variar consoante o local, o contrato e o caso concreto — verifique localmente e no seu contrato. A aplicação não presta aconselhamento jurídico.';

  @override
  String get legalDeadlinesTitle =>
      'Prazos na lista de verificação, documentos e subscrições';

  @override
  String get legalDepositRentText =>
      'O livro de caução e rendas é um registo puramente privado e local. Não é efetuado qualquer pagamento através da aplicação, não é necessário IBAN e não está integrado nenhum serviço de pagamento.';

  @override
  String get legalDepositRentTitle => 'Caução e renda';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma abreviada (em cada PDF do auto): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Auto de entrega e assinaturas';

  @override
  String get legalHashChainText =>
      'Cada auto assinado contém uma cadeia de hash SHA-256. Esta torna detetáveis alterações posteriores aos dados registados (verificação possível na aplicação). Não impede alterações e não substitui procedimentos notariais ou oficiais.';

  @override
  String get legalHashChainTitle => 'Cadeia de hash';

  @override
  String get legalInventoryText =>
      'Os valores registados no inventário são estimativas do utilizador. Não são uma avaliação nem uma promessa de uma seguradora.';

  @override
  String get legalInventoryTitle => 'Inventário de seguro e valores estimados';

  @override
  String get legalPrivacyText =>
      'O UmzugTresor não recolhe dados, não opera servidores, não integra SDKs de terceiros e não tem permissão para Internet ou estado da rede. Todos os dados permanecem localmente no dispositivo. As exportações só ocorrem quando as guarda ou partilha ativamente através do diálogo do sistema. A política de privacidade completa acompanha o projeto em docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privacidade';

  @override
  String get legalRedactionText =>
      'A ocultação funciona com base em raster: a página é renderizada como imagem, as áreas escolhidas são ocultadas como píxeis e o resultado é um novo PDF sem camada de texto. O conteúdo ocultado não está incluído no resultado. O original permanece inalterado no dispositivo — verifique sempre o resultado antes de o transmitir e nunca transmita o original por engano.';

  @override
  String get legalRedactionTitle => 'Ocultação em PDF';

  @override
  String get legalRemindersText =>
      'Os lembretes são agendados localmente com alarmes não exatos (por volta das 09:00). Consoante o fabricante do dispositivo e a otimização da bateria, podem chegar atrasados. Para prazos críticos, defina também um alarme próprio.';

  @override
  String get legalRemindersTitle => 'Lembretes';

  @override
  String get legalTitle => 'Questões legais e notas';

  @override
  String get metersAdd => 'Contador';

  @override
  String get metersAddTitle => 'Adicionar leitura do contador';

  @override
  String get metersCheckTitle => 'Verificar a leitura do contador';

  @override
  String get metersConfirmValue => 'O valor está correto — guardar';

  @override
  String get metersCourseEmpty =>
      'Ainda não há leituras de contadores nas entregas deste imóvel.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Mín $min · Máx $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Valor inicial';

  @override
  String get metersCourseTitle => 'Histórico do contador';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Total $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nova leitura *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'A nova leitura ($current) é INFERIOR à leitura antiga ($previous). Isto é invulgar e pode indicar um erro de leitura ou de introdução.\n\nGuarde apenas se o valor estiver realmente correto (p. ex., substituição do contador). O aviso confirmado é indicado no auto.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'A leitura do contador de $type será eliminada.';
  }

  @override
  String get metersDeleteTitle => 'Eliminar a leitura do contador?';

  @override
  String get metersEditTitle => 'Editar a leitura do contador';

  @override
  String get metersEmpty =>
      'Ainda não foram registadas leituras de contadores.';

  @override
  String get metersInvalidReading =>
      'Introduza uma nova leitura do contador válida.';

  @override
  String get metersNoPhoto => 'Sem fotografia';

  @override
  String get metersNumberLabel => 'Número do contador';

  @override
  String metersNumberSuffix(String number) {
    return 'N.º $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Antiga: $old · Nova: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Fotografia';

  @override
  String get metersPhotoPresent => 'Fotografia disponível';

  @override
  String get metersPreviousLabel => 'Leitura antiga (opcional)';

  @override
  String get metersTitle => 'Leituras dos contadores';

  @override
  String get metersTypeElectricity => 'Eletricidade';

  @override
  String get metersTypeGas => 'Gás';

  @override
  String get metersTypeHeating => 'Aquecimento';

  @override
  String get metersTypeLabel => 'Tipo de contador';

  @override
  String get metersTypeOther => 'Outro';

  @override
  String get metersTypeWaterCold => 'Água fria';

  @override
  String get metersTypeWaterWarm => 'Água quente';

  @override
  String get metersUnitLabel => 'Unidade';

  @override
  String get metersWarningLine => '⚠ O aviso foi confirmado';

  @override
  String get moneyEnterAmount => 'Introduza um montante';

  @override
  String get moneyInvalidAmount => 'Montante inválido (p. ex., 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'O montante não pode ser negativo';

  @override
  String get moreAboutText =>
      'Offline-first · sem conta · sem publicidade · sem rastreio. Todos os dados ficam neste dispositivo; a aplicação só usa a Internet para a verificação de atualizações.';

  @override
  String get moreBackupSubtitle =>
      'Criar ou restaurar uma cópia de segurança .utvault encriptada';

  @override
  String get moreLegalSubtitle =>
      'Notas de responsabilidade, prazos, privacidade';

  @override
  String get moreSearchSubtitle =>
      'Pesquisar em todos os módulos (local, FTS5)';

  @override
  String get moreSettingsSubtitle =>
      'Design, lembretes, importação de fotografias';

  @override
  String get moreStorageSubtitle =>
      'Ver o uso de armazenamento e a verificação de ficheiros';

  @override
  String get moreTemplatesSubtitle =>
      'Currículo, rescisões, fatura e mais — escolher design, preencher, guardar como PDF';

  @override
  String get moreTemplatesTitle => 'Modelos e currículo';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nMontante: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Alterar';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'O processo «$title» será eliminado definitivamente com os seus registos fotográficos.';
  }

  @override
  String get moveCaseDeleteTitle => 'Eliminar o processo?';

  @override
  String get moveCaseDeleteTooltip => 'Eliminar o processo';

  @override
  String get moveCaseFallbackTitle => 'Processo';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opcional: associar fatura/recibo de compra';

  @override
  String get moveCaseNoLink => 'Sem associação';

  @override
  String get moveCaseNoReceiptLinked => 'Sem recibo associado';

  @override
  String get moveCaseNotFound => 'Processo não encontrado.';

  @override
  String get moveCasePhotoImportFailed =>
      'Não foi possível importar a fotografia';

  @override
  String get moveCasePhotoRemoveTooltip => 'Remover a fotografia';

  @override
  String get moveCasePhotosLoadFailed =>
      'Não foi possível carregar as fotografias';

  @override
  String get moveCasePickReceiptTitle => 'Escolher o recibo';

  @override
  String get moveCaseSectionPhotos => 'Fotografias';

  @override
  String get moveCaseSectionReceipt => 'Recibo de compra do cofre';

  @override
  String get moveCaseStatusClosed => 'encerrado';

  @override
  String get moveCaseStatusInProgress => 'em curso';

  @override
  String get moveCaseStatusOpen => 'aberto';

  @override
  String get moveCaseStatusResolved => 'resolvido';

  @override
  String get moveCaseTypeDamage => 'Dano';

  @override
  String get moveCaseTypeReturn => 'Devolução';

  @override
  String get moveCaseVaultError => 'Não foi possível carregar o cofre.';

  @override
  String get moveCaseVaultLoading => 'A carregar o cofre …';

  @override
  String get moveCasesAddLabel => 'Processo';

  @override
  String get moveCasesCreate => 'Criar';

  @override
  String get moveCasesCreateTitle => 'Criar processo';

  @override
  String get moveCasesEmpty =>
      'Ainda não há processos. Registe aqui devoluções e danos — com fotografias e o recibo de compra do cofre.';

  @override
  String get moveCasesFieldAmount => 'Montante (opcional)';

  @override
  String get moveCasesFieldDescription => 'Descrição';

  @override
  String get moveCasesFieldTitle => 'Título *';

  @override
  String get moveCasesTitle => 'Devoluções e danos';

  @override
  String get moveDetailBoxesSubtitle =>
      'Criar caixas, registar objetos, manter o estado';

  @override
  String get moveDetailBoxesTitle => 'Caixas';

  @override
  String get moveDetailCasesSubtitle =>
      'Processos com fotografias, estado e recibo de compra do cofre';

  @override
  String get moveDetailChecklistSubtitle =>
      'Lista de verificação de mudança alemã com prazos relativos ao dia da mudança';

  @override
  String get moveDetailCostsSubtitle =>
      'Custos da mudança com barra de progresso do orçamento e recibos';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'A mudança «$title» será eliminada definitivamente com todas as caixas, objetos, itens da lista de verificação e custos.';
  }

  @override
  String get moveDetailDeleteTitle => 'Eliminar a mudança?';

  @override
  String get moveDetailFindSubtitle =>
      'Procurar um objeto — localização, divisão de destino e estado num relance';

  @override
  String get moveDetailFindTitle => 'Onde está …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'De: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Exportar o inventário com valores estimados como PDF';

  @override
  String get moveDetailLabelsSubtitle =>
      'Folha A4 com marcas de corte como PDF';

  @override
  String get moveDetailMovingDayOpen => 'Dia da mudança em aberto';

  @override
  String get moveDetailScanSubtitle =>
      'Ler a etiqueta — a caixa abre diretamente (offline)';

  @override
  String get moveDetailTitle => 'Mudança';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Caixa $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDesmontagem: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Largura da porta $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Introduza um termo de pesquisa — a pesquisa abrange caixas, objetos e as suas notas (incluindo largura da porta, escadas e desmontagem). Tudo offline.';

  @override
  String get moveFindFieldLabel => 'Procurar objeto, divisão ou nota';

  @override
  String get moveFindHintExample => 'p. ex., berbequim, cozinha, escadas';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Localização: ';

  @override
  String get moveFindNoRoom => 'sem divisão de destino';

  @override
  String moveFindNotFound(String query) {
    return 'Nada encontrado para «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Divisão de destino $room';
  }

  @override
  String get moveFindSearchFailed => 'Não foi possível executar a pesquisa.';

  @override
  String moveFindStairs(String note) {
    return '\nEscadas/Acesso: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Estado: $status';
  }

  @override
  String get moveFindTitle => 'Onde está …?';

  @override
  String get moveFormBudgetLabel => 'Orçamento (opcional)';

  @override
  String get moveFormChecklistNote =>
      'Ao criar, a lista de verificação de mudança alemã com prazos relativos ao dia da mudança é criada automaticamente.';

  @override
  String get moveFormEditTitle => 'Editar a mudança';

  @override
  String get moveFormInvalidAmount => 'Montante inválido';

  @override
  String get moveFormMovingDayLabel => 'Dia da mudança';

  @override
  String get moveFormMovingDayUnset =>
      'Ainda não definido (os prazos da lista de verificação precisam dele)';

  @override
  String get moveFormNewAddress => 'Nova morada';

  @override
  String get moveFormNewTitle => 'Nova mudança';

  @override
  String get moveFormOldAddress => 'Morada antiga';

  @override
  String get moveFormSaving => 'A guardar …';

  @override
  String get moveFormTitleLabel => 'Título *';

  @override
  String get moveFormTitleRequired => 'Introduza um título';

  @override
  String get moveListAddLabel => 'Mudança';

  @override
  String get moveListEmpty =>
      'Ainda não há nenhuma mudança.\nCrie uma mudança — a lista de verificação de mudança alemã é criada automaticamente com prazos.';

  @override
  String get moveListTitle => 'Mudanças';

  @override
  String moveListToAddress(String address) {
    return 'Para: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Dia da mudança: $date';
  }

  @override
  String get moveMovingDayOpen => 'Dia da mudança ainda em aberto';

  @override
  String get moveNotFound => 'Mudança não encontrada.';

  @override
  String get moveSectionStatus => 'Estado';

  @override
  String get moveStatusActive => 'Ativa';

  @override
  String get moveStatusArchived => 'Arquivada';

  @override
  String get moveStatusDone => 'Concluída';

  @override
  String get moveStatusPlanning => 'Em planeamento';

  @override
  String get navHandover => 'Entrega';

  @override
  String get navMore => 'Mais';

  @override
  String get navMove => 'Mudança';

  @override
  String get navStart => 'Início';

  @override
  String get navVault => 'Cofre';

  @override
  String get notifyChannelDescription =>
      'Lembretes de prazos de rescisão e de expiração (local, sem servidor).';

  @override
  String get notifyChannelName => 'Lembretes de prazos';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Prazo: $title';
  }

  @override
  String get notifyDepositBody =>
      'Foi atingido o prazo definido por si para a devolução da caução — verifique o estado.';

  @override
  String get notifyDepositTitle => 'Caução: devolução devida';

  @override
  String get notifyExpiryBody =>
      'O contrato/documento expira em breve — verifique agora.';

  @override
  String get notifyGuaranteeBody =>
      'O fim da garantia que registou aproxima-se — indicação sua, não é aconselhamento jurídico.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Garantia (indicação sua) termina: $title';
  }

  @override
  String get notifyNoticeBody =>
      'O último dia para a rescisão aproxima-se — verifique agora.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Rescindir até: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Foi atingido o prazo definido por si para o acerto das despesas adicionais — verifique o estado.';

  @override
  String get notifyUtilitiesTitle => 'Acerto das despesas adicionais: prazo';

  @override
  String get notifyWarrantyBody =>
      'A garantia registada termina em breve — verifique agora.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'A garantia expira: $title';
  }

  @override
  String get offlineNote =>
      'Tudo fica no seu dispositivo — Internet apenas para a verificação de atualizações, sem conta, sem publicidade.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString dias',
      one: '1 dia',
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
      other: '$valueString meses',
      one: '1 mês',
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
      other: '$valueString semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingPage1Text =>
      'O UmzugTresor não precisa de conta nem de nuvem. Todas as funções correm neste dispositivo e todos os dados ficam aqui. A aplicação só usa a Internet para a verificação de atualizações — um pequeno ficheiro de versão, sem que dados saiam do seu dispositivo.';

  @override
  String get onboardingPage1Title => 'Offline-first';

  @override
  String get onboardingPage2Text =>
      'Autos de entrega com cadeia de hash e assinaturas, caixas com etiquetas QR e leitor, lista de verificação com prazos — mais o cofre para documentos, subscrições e o cartão de emergência.';

  @override
  String get onboardingPage2Title => 'Entrega, mudança, cofre';

  @override
  String get onboardingPage3Text =>
      'Como nada está numa nuvem, é o utilizador quem protege os seus dados: como um ficheiro .utvault encriptado com a sua palavra-passe. Palavra-passe perdida = cópia de segurança perdida. Crie regularmente uma cópia de segurança em «Mais → Cópia de segurança».';

  @override
  String get onboardingPage3Title =>
      'A cópia de segurança é da sua responsabilidade';

  @override
  String get onboardingSkip => 'Ignorar';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingWelcome => 'Bem-vindo';

  @override
  String get pdfApply => 'Aplicar';

  @override
  String get pdfBackgroundLabel => 'Fundo:';

  @override
  String get pdfBold => 'Negrito';

  @override
  String get pdfColorBlack => 'Preto';

  @override
  String get pdfColorBlue => 'Azul';

  @override
  String get pdfColorChoose => 'Escolher a cor';

  @override
  String get pdfColorFieldLabel => 'Cor';

  @override
  String get pdfColorGreen => 'Verde';

  @override
  String get pdfColorGrey => 'Cinzento';

  @override
  String get pdfColorLabel => 'Cor:';

  @override
  String get pdfColorPicker => 'Seletor de cor';

  @override
  String get pdfColorRed => 'Vermelho';

  @override
  String get pdfColorSampled => 'Cor recolhida da página.';

  @override
  String get pdfColorWhite => 'Branco';

  @override
  String get pdfColorYellow => 'Amarelo';

  @override
  String get pdfContinueToPlacement => 'Continuar para a colocação';

  @override
  String get pdfCoverApplied =>
      'Área coberta (novo ficheiro de trabalho). Agora pode colocar texto ou uma imagem neste ponto, ou exportar o resultado.';

  @override
  String get pdfCoverArea => 'Cobrir a área';

  @override
  String get pdfCoverFailed => 'A cobertura falhou';

  @override
  String get pdfCoverImageHere => 'Colocar a imagem aqui';

  @override
  String get pdfCoverInfoBody =>
      'O retângulo é pintado por cima com cor. O conteúdo por baixo permanece no ficheiro e pode ser copiado — para o remover definitivamente, use «Ocultar verdadeiramente».';

  @override
  String get pdfCoverInfoTitle => 'Cobrir apenas visualmente';

  @override
  String get pdfCoverPhotoHint =>
      'Nota: sobre fotografias ou padrões, a cobertura pode ser visível. Para esses pontos, «Ocultar» é a escolha mais limpa.';

  @override
  String get pdfCoverPlaceTextTitle => 'Colocar texto neste ponto';

  @override
  String get pdfCoverTextHere => 'Colocar texto aqui';

  @override
  String get pdfDragAreaHint => 'Desenhe a área com o dedo ou o rato:';

  @override
  String get pdfDuplicate => 'Duplicar';

  @override
  String get pdfEditAddTextBlock => 'Adicionar bloco de texto';

  @override
  String get pdfEditAllHidden => 'Todos os elementos estão ocultos.';

  @override
  String get pdfEditApplyElements => 'Escrever os elementos na página';

  @override
  String get pdfEditApplyFailed => 'A aplicação falhou';

  @override
  String get pdfEditElementsHeading => 'Elementos (ordem de desenho):';

  @override
  String get pdfEditElementsMode => 'Elementos';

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
      other: '$countString elementos',
      one: '1 elemento',
    );
    return '$_temp0 escrito(s) na página $pageString (novo ficheiro).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'O tipo de letra é recriado o mais fielmente possível. O tipo de letra original está apenas parcialmente contido no ficheiro e não pode ser reutilizado exatamente.';

  @override
  String get pdfEditInfoBody =>
      '«Editar linha»: toque numa linha de texto e substitua-a visualmente — o texto original permanece no ficheiro e pode continuar a ser encontrado e copiado; a remoção definitiva só é possível através de «Ocultar». «Elementos»: coloque novo texto, imagens e assinaturas na página. A assinatura é inserida como imagem — não é uma assinatura digital (criptográfica).';

  @override
  String get pdfEditInfoTitle => 'Duas vias numa página';

  @override
  String get pdfEditLineMode => 'Editar linha';

  @override
  String get pdfEditLineReplaced =>
      'Linha substituída (novo ficheiro). O texto original permanece no ficheiro e pode ser copiado.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString linhas de texto detetadas — toque numa linha.',
      one: '1 linha de texto detetada — toque numa linha.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Textos de substituição mais longos não são quebrados automaticamente como no Word. Após a substituição, verifique se tudo cabe na página.';

  @override
  String get pdfEditNewLineText => 'Novo texto da linha';

  @override
  String get pdfEditNoLineHere => 'Sem linha de texto neste ponto.';

  @override
  String get pdfEditNoTextLayer =>
      'Esta página não tem camada de texto (digitalização) — a edição de linhas não é possível, a de elementos sim.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → redesenhado como $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'Não foi possível carregar a página';

  @override
  String get pdfEditReplaceAction => 'Substituir';

  @override
  String get pdfEditReplaceLineTitle => 'Substituir a linha (visualmente)';

  @override
  String get pdfEditShowLines => 'Mostrar as linhas detetadas';

  @override
  String get pdfEditTitle => 'Editar a página';

  @override
  String get pdfEditToggleVisibility => 'Mostrar/ocultar';

  @override
  String get pdfEditUnknownFont => 'tipo de letra desconhecido';

  @override
  String get pdfEnterText => 'Introduza um texto.';

  @override
  String get pdfExportCancelled => 'Exportação cancelada.';

  @override
  String get pdfExportCancelledShort => 'Cancelada.';

  @override
  String get pdfExportCurrent => 'Exportar o estado atual';

  @override
  String get pdfExportCurrentSaved => 'Estado atual guardado.';

  @override
  String get pdfExportCurrentShared => 'O estado atual foi partilhado.';

  @override
  String get pdfExportFileSaved => 'Ficheiro guardado.';

  @override
  String get pdfExportFileShared => 'O ficheiro foi partilhado.';

  @override
  String get pdfExportNewPdfSaved => 'Novo PDF guardado.';

  @override
  String get pdfExportNewPdfShared => 'O novo PDF foi partilhado.';

  @override
  String get pdfExportPdfSaved => 'PDF guardado.';

  @override
  String get pdfExportPdfShared => 'O PDF foi partilhado.';

  @override
  String get pdfExportRedactedSaved => 'PDF ocultado guardado.';

  @override
  String get pdfExportRedactedShared => 'O PDF ocultado foi partilhado.';

  @override
  String get pdfExportResult => 'Exportar o resultado';

  @override
  String get pdfExportResultInAppFolder =>
      'O resultado está na pasta da aplicação (exportação cancelada).';

  @override
  String get pdfExportStampedSaved => 'PDF carimbado guardado.';

  @override
  String get pdfExportStampedShared => 'O PDF carimbado foi partilhado.';

  @override
  String get pdfEyedropper => 'Conta-gotas';

  @override
  String get pdfImage => 'Imagem';

  @override
  String get pdfItalic => 'Itálico';

  @override
  String get pdfLine => 'Linha';

  @override
  String get pdfLoadFailed => 'Não foi possível ler o PDF';

  @override
  String get pdfLock => 'Bloquear';

  @override
  String get pdfMoveDown => 'Mover para baixo';

  @override
  String get pdfMoveUp => 'Mover para cima';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Página $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotações';

  @override
  String get pdfObjectsEmptyBody =>
      'Este PDF não contém anotações nem campos de formulário.';

  @override
  String get pdfObjectsEmptyTitle => 'Não existem objetos';

  @override
  String get pdfObjectsFormFields => 'Campos de formulário';

  @override
  String get pdfObjectsInfoBody =>
      'Os objetos removidos desaparecem verdadeiramente no resultado (sem pintar por cima). Os campos de formulário não aparecem adicionalmente como anotações — a sua anotação de widget é removida com o campo.';

  @override
  String get pdfObjectsInfoTitle => 'Anotações e campos de formulário';

  @override
  String get pdfObjectsLoadFailed => 'Não foi possível ler os objetos';

  @override
  String get pdfObjectsRemoveConfirm => 'Remover';

  @override
  String get pdfObjectsRemoveFailed => 'A remoção falhou';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objetos serão removidos de uma nova cópia de trabalho. O original permanece inalterado.',
      one:
          '1 objeto será removido de uma nova cópia de trabalho. O original permanece inalterado.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Remover a seleção ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => 'Remover os objetos?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objetos removidos (novo ficheiro de trabalho). Exporte o resultado, se estiver tudo bem.',
      one:
          '1 objeto removido (novo ficheiro de trabalho). Exporte o resultado, se estiver tudo bem.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Remover objetos';

  @override
  String get pdfObjectsUnnamed => '(sem nome)';

  @override
  String get pdfPageColon => 'Página:';

  @override
  String get pdfPageLoadFailed => 'Não foi possível renderizar a página';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Página $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Aplicar a ordem';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString páginas serão removidas da cópia de trabalho (o original permanece inalterado).',
      one:
          '1 página será removida da cópia de trabalho (o original permanece inalterado).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Eliminar a seleção';

  @override
  String get pdfPagesDeleteTitle => 'Eliminar as páginas?';

  @override
  String pdfPagesDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas eliminadas.',
      one: '1 página eliminada.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesInfoBody =>
      'Eliminar, ordenar, rodar e dividir páginas funciona estruturalmente — o texto das páginas permanece texto. Alterar texto existente não é possível. O original permanece inalterado; no fim, exporte o resultado.';

  @override
  String get pdfPagesInfoTitle => 'O texto é preservado';

  @override
  String get pdfPagesOrderApplied => 'Nova ordem adotada.';

  @override
  String get pdfPagesRotateFirst => 'Rodar (primeira seleção)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Página $pageString rodada 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas selecionadas.',
      one: '1 página selecionada.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Dividir na seleção';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Intervalo páginas $startString–$endString guardado como ficheiro separado.';
  }

  @override
  String get pdfPagesSplitShared => 'O intervalo foi partilhado.';

  @override
  String get pdfPagesTapToSelect => 'Toque nas páginas para selecionar.';

  @override
  String get pdfPagesTitle => 'Gerir páginas';

  @override
  String get pdfPick => 'Selecionar o PDF';

  @override
  String pdfPickOther(String name) {
    return 'Selecionar outro PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Colocar a imagem';

  @override
  String get pdfPlaceTextTitle => 'Colocar texto';

  @override
  String get pdfPlacementApply => 'Colocar e exportar como novo PDF';

  @override
  String get pdfPlacementFailed => 'A colocação falhou';

  @override
  String get pdfPlacementHint =>
      'Arraste o elemento com o dedo, ajuste a escala no canto inferior direito. O original permanece inalterado — o resultado é um novo ficheiro.';

  @override
  String get pdfPlacementUnknownElement => 'Elemento desconhecido.';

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

    return 'Posição: $xString × $yString pt · Largura: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Cobrir o retângulo com cor, depois colocar texto/imagem';

  @override
  String get pdfProCreatePdf => 'Criar o PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Compor páginas em branco (texto, imagem, formas) e guardar no cofre';

  @override
  String get pdfProCurrentDate => 'Data atual';

  @override
  String get pdfProEnterStampText => 'Introduza primeiro um texto de carimbo.';

  @override
  String get pdfProFavorites => 'Favoritos';

  @override
  String get pdfProFavoritesLoadFailed =>
      'Não foi possível carregar os favoritos de carimbos';

  @override
  String get pdfProInfoBody =>
      'O PDF Pro funciona estruturalmente: o texto existente é preservado e pode ser copiado. Limite honesto: o texto existente só pode ser substituído visualmente (cobrir e reescrever) — o texto original permanece, nesse caso, no ficheiro; a remoção definitiva só é possível através da ocultação por raster. O original permanece sempre inalterado.';

  @override
  String get pdfProInfoTitle => 'Edição verdadeira com camada de texto';

  @override
  String get pdfProManagePagesSubtitle =>
      'Eliminar, reordenar, rodar, dividir — com pré-visualização';

  @override
  String get pdfProManageSignatures => 'Gerir as assinaturas guardadas';

  @override
  String get pdfProManageSignaturesSubtitle => 'Criar, ver, eliminar';

  @override
  String get pdfProObjectsSubtitle =>
      'Listar e eliminar anotações e campos de formulário';

  @override
  String get pdfProPageEditor => 'Editar a página (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Toque numa linha e substitua-a — ou coloque texto, imagens e assinaturas na página';

  @override
  String get pdfProPageNumbers => 'Números de página («Página X de Y»)';

  @override
  String pdfProPickOtherPages(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas',
      one: '1 página',
    );
    return 'Selecionar outro PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Fotografia ou imagem de um ficheiro';

  @override
  String get pdfProPlaceSignature => 'Colocar a assinatura guardada';

  @override
  String get pdfProPlaceSignatureSubtitle =>
      'Inserir uma assinatura reutilizável';

  @override
  String get pdfProPlaceStamp => 'Colocar o carimbo';

  @override
  String get pdfProPlaceStampSubtitle =>
      'Texto numa moldura, vermelho ou cinzento';

  @override
  String get pdfProPlaceTextSubtitle => 'Texto livre com tamanho e cor';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Procurar texto, cobrir e reescrever — o texto original permanece no ficheiro';

  @override
  String get pdfProSaveFavorite => 'Guardar como favorito';

  @override
  String get pdfProStampAction => 'Carimbar';

  @override
  String get pdfProStampAllTitle => 'Carimbar em todas as páginas';

  @override
  String get pdfProStampPages => 'Carimbar números de página / data';

  @override
  String get pdfProStampPagesSubtitle =>
      'Em todas as páginas, em baixo ao centro';

  @override
  String get pdfRectangle => 'Retângulo';

  @override
  String get pdfReplaceAnyway => 'Substituir na mesma';

  @override
  String get pdfReplaceApplyExport => 'Substituir e exportar como novo PDF';

  @override
  String get pdfReplaceBgSampled => 'Cor de fundo recolhida da página.';

  @override
  String get pdfReplaceCaseSensitive => 'Distinguir maiúsculas/minúsculas';

  @override
  String get pdfReplaceEnterQuery => 'Introduza um texto de pesquisa.';

  @override
  String get pdfReplaceEnterReplacement =>
      'Introduza um texto de substituição.';

  @override
  String get pdfReplaceFailed => 'A substituição falhou';

  @override
  String get pdfReplaceFontNote =>
      'O tipo de letra é recriado o mais fielmente possível. O tipo de letra original está apenas parcialmente contido no ficheiro e não pode ser reutilizado exatamente. Textos de substituição mais longos não são quebrados automaticamente como no Word — após a substituição, verifique se tudo cabe na página.';

  @override
  String get pdfReplaceFontSizePositive =>
      'O tamanho da letra tem de ser maior do que 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString correspondências encontradas. Toque numa correspondência assinalada para a substituir.',
      one:
          '1 correspondência encontrada. Toque numa correspondência assinalada para a substituir.',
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
      other: '$countString correspondências nesta página',
      one: '1 correspondência nesta página',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'O novo texto é escrito sobre o ponto coberto. O texto original permanece no ficheiro e pode continuar a ser encontrado e copiado. Para remover texto definitivamente, use «Ocultar».';

  @override
  String get pdfReplaceInfoTitle => 'Substituição visual';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Sem correspondência para «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Sem correspondência para «$query». Nota: a(s) página(s) $pages não têm camada de texto (digitalização) — aí não é possível pesquisar.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' A(s) página(s) $pages não têm camada de texto (digitalização) e não foram pesquisadas.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nA substituição pode, por isso, ser percetível no documento. Substituir na mesma?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'A substituição pode ser percetível';

  @override
  String get pdfReplaceReplacementLabel => 'Texto de substituição';

  @override
  String get pdfReplaceSearchLabel => 'Texto de pesquisa';

  @override
  String get pdfReplaceSelectHitFirst =>
      'Selecione primeiro uma correspondência.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Selecionado: «$text» (página $pageString';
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
  String get pdfReplaceTitle => 'Substituir o texto (visualmente)';

  @override
  String get pdfSaveSafTooltip => 'Guardar o PDF (SAF)';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String get pdfSearchButton => 'Pesquisar';

  @override
  String get pdfSearchFailed => 'A pesquisa falhou';

  @override
  String pdfSelectedElement(String label) {
    return 'Selecionado: $label';
  }

  @override
  String get pdfShareTooltip => 'Partilhar o PDF';

  @override
  String get pdfShared => 'O PDF foi partilhado.';

  @override
  String get pdfSignature => 'Assinatura';

  @override
  String get pdfSizePtLabel => 'Tamanho (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Tamanho: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Toque na página …';

  @override
  String get pdfText => 'Texto';

  @override
  String get pdfTextColorLabel => 'Cor do texto:';

  @override
  String get pdfToolsCompress => 'Comprimir o PDF';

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

    return 'O resultado ($resultBytesString bytes) não é mais pequeno do que o original ($originalBytesString bytes). Nada foi exportado — o original continua a ser o melhor ficheiro.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Recodificar as páginas como imagens — honestamente, com comparação de tamanhos';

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

    return 'Comprimido: $originalBytesString → $resultBytesString bytes.';
  }

  @override
  String get pdfToolsEmbedSignature => 'Incorporar a assinatura';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Colocar livremente na página uma assinatura guardada ou nova (não é uma assinatura qualificada)';

  @override
  String get pdfToolsHowBody =>
      'As páginas são processadas no dispositivo como imagens. O resultado é um novo PDF sem camada de texto (as páginas não são pesquisáveis) e sem os metadados do original. O original permanece sempre inalterado.';

  @override
  String get pdfToolsHowTitle => 'Como funcionam as ferramentas';

  @override
  String get pdfToolsMerge => 'Juntar PDFs';

  @override
  String get pdfToolsMergeSubtitle =>
      'Vários PDFs num só PDF, pela ordem escolhida';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Juntados: $countString PDFs → novo ficheiro criado.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Colocar texto, carimbos e imagens, gerir páginas — a camada de texto é preservada';

  @override
  String get pdfToolsProcessing =>
      'A processar — PDFs grandes demoram um momento.';

  @override
  String get pdfToolsRedact => 'Ocultar verdadeiramente (redação)';

  @override
  String get pdfToolsRedactSubtitle =>
      'As áreas são removidas como píxeis — não apenas pintadas por cima';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Desenhar assinaturas uma vez e usá-las as vezes que quiser';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Selecione pelo menos 2 PDFs.';

  @override
  String get pdfToolsTitle => 'Ferramentas PDF';

  @override
  String get pdfUnlock => 'Desbloquear';

  @override
  String get redactApply => 'Aplicar';

  @override
  String get redactApplyExport => 'Ocultar e exportar como novo PDF';

  @override
  String get redactConfirmLabel => 'Ocultar';

  @override
  String get redactConfirmMessage =>
      'As áreas assinaladas serão ocultadas permanentemente como píxeis numa cópia raster da página. O resultado é um novo PDF sem camada de texto; o original permanece inalterado. Verifique o resultado antes de o transmitir.';

  @override
  String get redactConfirmTitle => 'Ocultar verdadeiramente?';

  @override
  String get redactDeleteProfileTooltip => 'Eliminar o perfil';

  @override
  String get redactDragHint => 'Desenhe as áreas com o dedo ou o rato:';

  @override
  String get redactFailed => 'A ocultação falhou';

  @override
  String redactProfileApplyMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString áreas',
      one: '1 área',
    );
    return 'As áreas atuais nesta página serão substituídas pelas $_temp0 do perfil. Os perfis são independentes da página (coordenadas relativas): em páginas com outro formato, as áreas ficam relativamente no mesmo lugar, mas podem cobrir conteúdos diferentes — verifique as marcações antes de ocultar.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return 'Aplicar o perfil «$name»?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'O perfil «$name» está danificado';
  }

  @override
  String get redactProfileDeleteFailed => 'Não foi possível eliminar o perfil';

  @override
  String redactProfileDeleteMessage(String name) {
    return 'Eliminar verdadeiramente o perfil «$name»?';
  }

  @override
  String get redactProfileDeleteTitle => 'Eliminar o perfil?';

  @override
  String redactProfileEmpty(String name) {
    return 'O perfil «$name» não tem áreas.';
  }

  @override
  String get redactProfileNameLabel =>
      'Nome do perfil (p. ex., cópia do documento de identificação)';

  @override
  String get redactProfileSaveFailed => 'Não foi possível guardar o perfil';

  @override
  String get redactProfileSaveTitle => 'Guardar o perfil';

  @override
  String redactProfileSaved(String name) {
    return 'Perfil «$name» guardado.';
  }

  @override
  String get redactProfilesLoadFailed => 'Não foi possível carregar os perfis';

  @override
  String get redactProfilesNote =>
      'Os perfis são independentes da página (coordenadas relativas). Aplicar substitui as áreas da página atualmente selecionada — sempre apenas após confirmação.';

  @override
  String redactRectCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString áreas',
      one: '1 área',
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

    return 'Área $indexString';
  }

  @override
  String redactRegionLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Designação da área $indexString';
  }

  @override
  String get redactRemoveRegion => 'Remover a área';

  @override
  String get redactSaveRegionsAsProfile => 'Guardar as áreas como perfil';

  @override
  String get redactSavedProfiles => 'Perfis guardados';

  @override
  String get redactTitle => 'Ocultar verdadeiramente';

  @override
  String get redactVerifyButton =>
      'Verificar a ocultação (verificação de controlo)';

  @override
  String get redactVerifyCoveredTitle => 'Termos cobertos no original:';

  @override
  String get redactVerifyFailed => 'A verificação de controlo falhou';

  @override
  String get redactVerifyImportant =>
      'Importante: a verificação examina a camada de texto. Não consegue ver o que permaneceria legível na própria imagem — compare a lista de termos acima com a imagem do resultado antes de o transmitir.';

  @override
  String get redactVerifyNoText =>
      'Sob as áreas ocultadas não havia texto legível (p. ex., digitalização sem camada de texto) — a verificação de texto não pôde verificar nenhum termo. Verifique você mesmo a imagem do resultado.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Apenas parcialmente coberto — verifique na imagem do resultado: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Todos os termos cobertos já não podem ser encontrados no resultado.';

  @override
  String get redactVerifyRasterNote =>
      'O resultado é uma imagem raster sem camada de texto — os termos aí não são pesquisáveis nem copiáveis.';

  @override
  String get redactVerifyTitle => 'Verificação de controlo da ocultação';

  @override
  String redactVerifyWarning(String terms) {
    return 'Aviso: estes termos foram ainda encontrados no resultado: $terms';
  }

  @override
  String get redactWhyBody =>
      'Pintar simplesmente por cima deixa o texto no PDF — continua copiável. Aqui, a página é renderizada como imagem e as áreas são substituídas como píxeis. Preço: o resultado é um PDF de imagem sem camada de texto e não é pesquisável. O original permanece sempre inalterado.';

  @override
  String get redactWhyTitle => 'Porquê a ocultação por raster?';

  @override
  String get reminderAddButton => 'Adicionar lembrete';

  @override
  String get reminderAnchorContractEnd => 'Fim do contrato';

  @override
  String get reminderAnchorFieldLabel => 'Ponto de referência';

  @override
  String get reminderAnchorNoticeDay => 'Dia da rescisão';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset antes de $anchor → falta a data de referência';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset antes → lembrete em $date';
  }

  @override
  String get reminderValueFieldLabel => 'Valor';

  @override
  String get reminderWholeNumberError =>
      'Introduza um número inteiro a partir de 1.';

  @override
  String get roomsAdd => 'Divisão';

  @override
  String get roomsAddDefect => 'Adicionar defeito';

  @override
  String get roomsAddTitle => 'Adicionar divisão';

  @override
  String get roomsConditionDefect => 'Defeitos';

  @override
  String get roomsConditionHeader => 'Estado';

  @override
  String roomsConditionLine(String condition) {
    return 'Estado: $condition';
  }

  @override
  String get roomsConditionOk => 'em ordem';

  @override
  String get roomsConditionOpen => 'em aberto';

  @override
  String get roomsConditionUninspected => 'não verificado';

  @override
  String get roomsDefectCostHelper =>
      'Para o acerto da caução na saída; vazio = não quantificado.';

  @override
  String get roomsDefectCostInvalid => 'Montante inválido (p. ex., 120,50)';

  @override
  String get roomsDefectCostLabel => 'Custos de reparação (opcional)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'O defeito «$title» será eliminado com todas as fotografias.';
  }

  @override
  String get roomsDefectDeleteTitle => 'Eliminar o defeito?';

  @override
  String get roomsDefectDeleteTooltip => 'Eliminar o defeito';

  @override
  String get roomsDefectDescLabel => 'Descrição';

  @override
  String get roomsDefectEditTitle => 'Editar o defeito';

  @override
  String get roomsDefectTitleLabel => 'Designação *';

  @override
  String get roomsDefectsHeader => 'Defeitos';

  @override
  String get roomsDeleteRoom => 'Eliminar a divisão';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'A divisão «$name» será eliminada com todos os defeitos e fotografias.';
  }

  @override
  String get roomsDeleteRoomTitle => 'Eliminar a divisão?';

  @override
  String get roomsEmpty => 'Não existem divisões.';

  @override
  String get roomsNameLabel => 'Nome da divisão';

  @override
  String get roomsNoDefects => 'Sem defeitos nesta divisão.';

  @override
  String get roomsNotFound => 'Divisão não encontrada.';

  @override
  String get roomsPhotoImportFailed => 'Não foi possível importar a fotografia';

  @override
  String get roomsPhotosLoadFailed =>
      'Não foi possível carregar as fotografias';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Custos de reparação: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Custos de reparação: não quantificados';

  @override
  String get roomsRoom => 'Divisão';

  @override
  String get roomsTitle => 'Divisões e defeitos';

  @override
  String get save => 'Guardar';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Esta caixa não foi encontrada (caixa $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Código QR externo (não será executado):\n$code';
  }

  @override
  String get scanHint =>
      'Coloque a etiqueta de uma caixa na moldura — a caixa abre diretamente. Funciona completamente offline.';

  @override
  String get scanTitle => 'Ler o código QR';

  @override
  String get scanTorchTooltip => 'Lanterna';

  @override
  String get search => 'Pesquisa';

  @override
  String get searchBoxGone => 'A caixa já não existe.';

  @override
  String get searchBoxItems => 'Conteúdo das caixas';

  @override
  String get searchBoxes => 'Caixas';

  @override
  String get searchChecklist => 'Lista de verificação';

  @override
  String get searchDocuments => 'Documentos';

  @override
  String get searchEmptyPrompt =>
      'Introduza um termo de pesquisa para pesquisar em todos os módulos.';

  @override
  String get searchEntryGone => 'O registo já não existe.';

  @override
  String get searchFieldLabel => 'Pesquisar';

  @override
  String get searchHandovers => 'Entregas';

  @override
  String get searchHintExample =>
      'p. ex., robot de cozinha, contrato de arrendamento, registo de morada …';

  @override
  String get searchLedger => 'Movimentos';

  @override
  String get searchLocalNote =>
      'A pesquisa decorre inteiramente neste dispositivo (índice FTS5). Não são enviados dados.';

  @override
  String get searchNoDetailPage =>
      'Não existe página de detalhes para este resultado.';

  @override
  String searchNoResults(String query) {
    return 'Sem resultados para “$query”.';
  }

  @override
  String get searchOther => 'Outros';

  @override
  String get searchSubscriptions => 'Subscrições e contratos';

  @override
  String get searchTaskGone => 'A tarefa já não existe.';

  @override
  String get searchTemplateDrafts => 'Rascunhos de modelos';

  @override
  String get seedItemBroadcastFee =>
      'Registar a taxa de radiodifusão na nova morada';

  @override
  String get seedItemCarInsurance =>
      'Registar o automóvel na nova morada (se aplicável), alterar a morada nas seguradoras';

  @override
  String get seedItemDefrostFridge =>
      'Descongelar o frigorífico, consumir os congelados';

  @override
  String get seedItemDepositReturn =>
      'Acompanhar a devolução da caução do imóvel antigo';

  @override
  String get seedItemDepositReturnDesc =>
      'Documentar no livro da caução da entrega.';

  @override
  String get seedItemHandoverProtocol =>
      'Auto de entrega do imóvel antigo e do novo, com fotografias e assinatura';

  @override
  String get seedItemInternet =>
      'Transferir ou contratar de novo Internet/telefone';

  @override
  String get seedItemKeyHandoverDates =>
      'Marcar as datas de entrega das chaves (antigo/novo)';

  @override
  String get seedItemLeaseSigned =>
      'Contrato de arrendamento do novo imóvel assinado, caução esclarecida';

  @override
  String get seedItemMailForwarding =>
      'Ativar o pedido de reexpedição de correio nos correios';

  @override
  String get seedItemMeterPhotos =>
      'Fotografar as leituras dos contadores do imóvel antigo';

  @override
  String get seedItemMeterPhotosDesc =>
      'De preferência, registar diretamente no módulo Entrega.';

  @override
  String get seedItemMovers =>
      'Reservar empresa de mudanças/transporte ou organizar ajudantes';

  @override
  String get seedItemMovingDay =>
      'Dia da mudança: contar as caixas, leitura QR ao carregar/descarregar';

  @override
  String get seedItemNamePlates =>
      'Placas com o nome na campainha/caixa de correio, verificar defeitos no imóvel';

  @override
  String get seedItemNotifyAddress =>
      'Informar empregador, seguro de saúde e banco da nova morada';

  @override
  String get seedItemPackingSupplies =>
      'Obter caixas, material de embalagem e etiquetas; destralhar';

  @override
  String get seedItemRegistration =>
      'Registo de morada no serviço de atendimento ao cidadão';

  @override
  String get seedItemRegistrationDesc =>
      'Prazo habitual: 14 dias após a entrada — verifique localmente.';

  @override
  String get seedItemStandingOrders =>
      'Verificar ordens permanentes e subscrições quanto à nova morada/custos';

  @override
  String get seedItemTerminateOld =>
      'Rescindir o imóvel antigo dentro do prazo';

  @override
  String get seedItemTerminateOldDesc =>
      'Verificar o prazo no próprio contrato de arrendamento.';

  @override
  String get seedItemUnpackInventory =>
      'Todas as caixas desempacotadas? Exportar o inventário para o seguro do recheio da casa';

  @override
  String get seedItemUtilities =>
      'Eletricidade/gás: cancelar o antigo, registar o novo';

  @override
  String get seedItemUtilitiesDesc =>
      'Anotar as leituras dos contadores no dia da entrega (módulo Entrega).';

  @override
  String get seedKeyTypeBasement => 'Cave';

  @override
  String get seedKeyTypeFlat => 'Apartamento';

  @override
  String get seedKeyTypeFrontDoor => 'Porta de entrada';

  @override
  String get seedKeyTypeGarage => 'Garagem';

  @override
  String get seedKeyTypeMailbox => 'Caixa de correio';

  @override
  String get seedKeyTypeOther => 'Outros';

  @override
  String get seedRoomBalcony => 'Varanda/Terraço';

  @override
  String get seedRoomBasement => 'Cave';

  @override
  String get seedRoomBathroom => 'Casa de banho';

  @override
  String get seedRoomBedroom => 'Quarto';

  @override
  String get seedRoomGarage => 'Garagem/Lugar de estacionamento';

  @override
  String get seedRoomHallway => 'Corredor';

  @override
  String get seedRoomKidsRoom => 'Quarto das crianças';

  @override
  String get seedRoomKitchen => 'Cozinha';

  @override
  String get seedRoomLivingRoom => 'Sala de estar';

  @override
  String get seedRoomOffice => 'Escritório';

  @override
  String get seedRoomStorage => 'Arrecadação';

  @override
  String get seedRoomWc => 'WC';

  @override
  String get settings => 'Definições';

  @override
  String get settingsBackupReminderSubtitle =>
      'Nota se nunca foi criada uma cópia de segurança ou se não foi criada nenhuma há mais de 30 dias.';

  @override
  String get settingsBackupReminderTitle =>
      'Lembrete de cópia de segurança no ecrã inicial';

  @override
  String get settingsBrowserOpenFailed =>
      'Não foi possível abrir o navegador — aceda manualmente ao endereço acima.';

  @override
  String get settingsCheckUpdates => 'Procurar atualizações';

  @override
  String get settingsCopyDiagnostics => 'Copiar informações de diagnóstico';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copia a versão da aplicação e informações do dispositivo para a área de transferência. Nada é enviado automaticamente.';

  @override
  String get settingsDiagnosticsCopied =>
      'Informações de diagnóstico copiadas.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (Build $buildString)\nVersão do esquema: $schemaString\nPlataforma: Android (offline)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Bloqueia completamente a verificação de atualizações: não ocorre qualquer acesso à Internet — nem mesmo em «Procurar atualizações».';

  @override
  String get settingsForceOfflineTitle => 'Forçar o modo offline';

  @override
  String get settingsInstalledVersion => 'Versão instalada';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageHint =>
      'Idioma da interface da aplicação. «Idioma do sistema» adota o idioma do seu dispositivo, se for suportado, caso contrário inglês.';

  @override
  String get settingsLanguageSystem => 'Idioma do sistema';

  @override
  String get settingsOpenReleasePage => 'Abrir a página da versão';

  @override
  String get settingsReminderLeadEmpty =>
      'Introduza pelo menos uma antecedência válida.';

  @override
  String get settingsReminderLeadHelper =>
      'P. ex., «14,3» = 14 e 3 dias antes do prazo. São usados alarmes não exatos (sem despertador exato); os lembretes chegam por volta das 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Introduza apenas números inteiros, separados por vírgulas — não guardado.';

  @override
  String get settingsReminderLeadLabel =>
      'Antecedência do lembrete (dias, separados por vírgulas)';

  @override
  String get settingsReminderLeadSaved => 'Antecedência guardada.';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsSectionDiagnostics => 'Diagnóstico';

  @override
  String get settingsSectionPhotos => 'Fotografias';

  @override
  String get settingsSectionReminders => 'Lembretes';

  @override
  String get settingsSectionUpdates => 'Atualizações';

  @override
  String get settingsStripExifSubtitle =>
      'Remove, entre outros, posições GPS de fotografias importadas. Pode ser alterado por fotografia no diálogo de importação.';

  @override
  String get settingsStripExifTitle =>
      'Remover dados EXIF na importação (predefinição)';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeSystem => 'Predefinição do sistema';

  @override
  String settingsUpdateAvailable(String version) {
    return 'A versão $version está disponível';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'A versão $version está disponível.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'A verificação de atualizações está bloqueada pelo modo offline forçado.';

  @override
  String get settingsUpdateCheckFailed =>
      'Verificação não possível de momento (sem rede ou servidor inacessível) — a aplicação continua a funcionar normalmente offline.';

  @override
  String get settingsUpdateInfoText =>
      'A aplicação funciona totalmente offline. Apenas a verificação de atualizações usa a Internet: descarrega um pequeno ficheiro de versão e compara a versão — não são enviados dados do seu dispositivo. As atualizações são descarregadas por si através da página da versão; a aplicação não instala nada sozinha.';

  @override
  String get settingsUpdateUpToDate => 'Está atualizado.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (Build $buildString)';
  }

  @override
  String get signAnyway => 'Assinar na mesma';

  @override
  String get signBackToCheck => 'Voltar à verificação';

  @override
  String get signBothRequired =>
      'São necessárias ambas as assinaturas (assine devidamente, não apenas toque).';

  @override
  String get signChooseTitle => 'Escolher a assinatura';

  @override
  String get signClearSignature => 'Apagar a assinatura';

  @override
  String get signConfirmMessage =>
      'Após a assinatura, o auto fica bloqueado e já não pode ser alterado. A cadeia de hash é congelada. Correções só são então possíveis como nova versão.';

  @override
  String get signConfirmTitle => 'Assinar a entrega?';

  @override
  String signCreatedOn(String date) {
    return 'Criada em $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'A assinatura «$name» será eliminada com os seus ficheiros. Os PDFs já criados permanecem inalterados.';
  }

  @override
  String get signDeleteTitle => 'Eliminar a assinatura?';

  @override
  String get signDeleteTooltip => 'Eliminar a assinatura';

  @override
  String get signDeleted => 'Assinatura eliminada.';

  @override
  String get signDisclaimerShort =>
      'As assinaturas são assinaturas eletrónicas simples e não uma assinatura eletrónica qualificada ao abrigo do eIDAS. A cadeia de hash torna detetáveis alterações posteriores.';

  @override
  String get signDisclaimerTime =>
      'Nota: as indicações de hora provêm do relógio do dispositivo e não são à prova de falsificação. As assinaturas não são uma assinatura eletrónica qualificada ao abrigo do eIDAS.';

  @override
  String get signDrawNew => 'Desenhar de novo';

  @override
  String get signDrawNewEllipsis => 'Desenhar de novo …';

  @override
  String get signDrawTitle => 'Desenhar a assinatura';

  @override
  String get signEmptyOrTooShort =>
      'A assinatura está vazia ou é demasiado curta.';

  @override
  String get signEmptyText =>
      'Ainda não há nenhuma assinatura guardada.\nDesenhe uma assinatura e use-a as vezes que quiser para incorporar em PDFs.';

  @override
  String get signFileMissing => 'Ficheiro em falta!';

  @override
  String get signImageNote =>
      'A assinatura é inserida como imagem. Não é uma assinatura digital (criptográfica).';

  @override
  String get signIncompleteText =>
      'Estes pontos ainda estão em falta. Pode agora voltar à verificação ou assinar conscientemente na mesma.';

  @override
  String get signIncompleteTitle => 'O auto ainda está incompleto';

  @override
  String get signInfoBody =>
      'Desenhe uma vez, coloque em páginas PDF as vezes que quiser. Apenas o desenho dos traços (transparente) é guardado — não é uma assinatura eletrónica qualificada ao abrigo do eIDAS.';

  @override
  String get signInfoTitle => 'Para que servem as assinaturas guardadas?';

  @override
  String get signIntro =>
      'Ambas as partes assinam diretamente no dispositivo. Em seguida, a cadeia de hash é calculada e a entrega é bloqueada.';

  @override
  String signLandlordSignature(String name) {
    return 'Assinatura do senhorio ($name)';
  }

  @override
  String get signNameHint => 'p. ex., O meu nome';

  @override
  String get signNameLabel => 'Nome da assinatura';

  @override
  String get signNameRequired => 'Indique um nome para a assinatura.';

  @override
  String get signNavSubtitleSigned => 'Verificar assinaturas e cadeia de hash';

  @override
  String get signNavSubtitleUnsigned =>
      'Inquilino e senhorio assinam, congelar a cadeia de hash';

  @override
  String get signNoneYetLong =>
      'Ainda não há nenhuma assinatura guardada — crie primeiro uma em «Assinaturas guardadas».';

  @override
  String get signNoneYetShort =>
      'Ainda não há nenhuma assinatura guardada — crie primeiro uma.';

  @override
  String get signNowButton => 'Assinar agora e bloquear';

  @override
  String get signPadLabel => 'Assinatura';

  @override
  String get signPlaceTitle => 'Colocar a assinatura';

  @override
  String get signRenderFailed => 'Não foi possível renderizar a assinatura.';

  @override
  String get signSaved => 'Assinatura guardada.';

  @override
  String get signSavedFile => 'Assinatura guardada (ficheiro SVG)';

  @override
  String get signSavedTitle => 'Assinaturas guardadas';

  @override
  String get signSignedSubtitle => 'Esta entrega está bloqueada.';

  @override
  String get signSignedTitle => 'Assinada';

  @override
  String get signSigningButton => 'A assinar …';

  @override
  String get signSuccess => 'Entrega assinada e bloqueada.';

  @override
  String signTenantSignature(String name) {
    return 'Assinatura do inquilino ($name)';
  }

  @override
  String get signTitle => 'Assinar';

  @override
  String get signUndoStroke => 'Anular o último traço';

  @override
  String get signViewTitle => 'Ver as assinaturas';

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
      other: '$charsString caracteres',
      one: '1 carácter',
    );
    String _temp1 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$wordsString palavras',
      one: '1 palavra',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString linhas',
      one: '1 linha',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 caracteres';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» será eliminado definitivamente.';
  }

  @override
  String get storageDeleteExportTitle => 'Eliminar a exportação?';

  @override
  String get storageDeleteExportTooltip => 'Eliminar a exportação';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» será eliminado definitivamente. Isto não pode ser anulado.';
  }

  @override
  String get storageDeleteFileTitle => 'Eliminar o ficheiro?';

  @override
  String get storageDeleteFileTooltip => 'Eliminar o ficheiro';

  @override
  String get storageEmptyReport => 'Nenhum relatório disponível.';

  @override
  String get storageExportsSection => 'Exportações';

  @override
  String get storageHealthSubtitle =>
      'Verificação alargada: base de dados, índice de pesquisa, ficheiros, cadeias de hash, permissões, estado de atualização e offline. Apenas de leitura; reparações apenas mediante ação expressa.';

  @override
  String get storageIntegrityError => 'Integridade da base de dados: ERRO';

  @override
  String get storageIntegrityNote =>
      'Verificado com PRAGMA integrity_check. Em caso de erros, restaure uma cópia de segurança a partir de um ficheiro intacto.';

  @override
  String get storageIntegrityOk => 'Integridade da base de dados: OK';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ficheiros multimédia',
      one: '1 ficheiro multimédia',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'Sem ficheiros de exportação.';

  @override
  String get storageNoOrphans => 'Não foram encontrados órfãos.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ficheiros sem referência',
      one: '1 ficheiro sem referência',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Estes ficheiros já não são usados por nenhum registo. A eliminação é definitiva.';

  @override
  String get storageOrphansSection =>
      'Ficheiros multimédia sem referência (órfãos)';

  @override
  String get storageTitle => 'Armazenamento e integridade';

  @override
  String storageTotalSize(String size) {
    return 'Tamanho total: $size';
  }

  @override
  String get subAddTitle => 'Adicionar subscrição';

  @override
  String get subAmountLabel => 'Montante';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mês)';
  }

  @override
  String get subBillingLabel => 'Faturação';

  @override
  String subCancelBySuffix(String date) {
    return '\nRescindir até: $date';
  }

  @override
  String get subCycleHalfyearly => 'semestral';

  @override
  String get subCycleMonthly => 'mensal';

  @override
  String get subCycleQuarterly => 'trimestral';

  @override
  String get subCycleWeekly => 'semanal';

  @override
  String get subCycleYearly => 'anual';

  @override
  String get subDeadlinePassedSuffix => ' — prazo expirado!';

  @override
  String subDeleteMessage(String title) {
    return 'A subscrição «$title» será eliminada.';
  }

  @override
  String get subDeleteTitle => 'Eliminar a subscrição?';

  @override
  String get subEditTitle => 'Editar a subscrição';

  @override
  String get subEmpty =>
      'Sem subscrições ou contratos registados.\nRegiste os seus contratos atuais para acompanhar os custos mensais e anuais e os prazos de pré-aviso.';

  @override
  String get subFab => 'Subscrição';

  @override
  String subMarkCancelledMessage(String title) {
    return 'A subscrição «$title» será marcada como rescindida e deixará de contar para o encargo mensal.';
  }

  @override
  String get subMarkCancelledTitle => 'Marcar como rescindida?';

  @override
  String get subMarkCancelledTooltip => 'Marcar como rescindida';

  @override
  String get subMonthlyTotalTitle => 'Encargo mensal de todas as subscrições';

  @override
  String get subNextRenewalLabel => 'Próxima renovação / fim do contrato';

  @override
  String get subNotFound => 'Subscrição não encontrada.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Rescindir até: $deadline (renovação: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Rescindir até» = renovação menos o prazo de pré-aviso.';

  @override
  String subPerYear(String amount) {
    return 'por ano: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Projeção: $monthly por mês · $yearly por ano';
  }

  @override
  String get subProviderLabel => 'Fornecedor';

  @override
  String subRenewalSuffix(String date) {
    return '\nRenovação: $date';
  }

  @override
  String get subTitle => 'Subscrições e contratos';

  @override
  String get termAidCatAll => 'Todos';

  @override
  String get termAidCatBehoerde => 'Autoridades e comprovativos';

  @override
  String get termAidCatGeld => 'Dinheiro e caução';

  @override
  String get termAidCatUebergabe => 'Entrega';

  @override
  String get termAidCatUmzug => 'Mudança e logística';

  @override
  String get termAidCatVertrag => 'Contrato e rescisão';

  @override
  String get termAidDisclaimer =>
      'Orientação breve para o dia a dia — não é aconselhamento jurídico.';

  @override
  String get termAidEntrySubtitle =>
      'Termos técnicos alemães traduzidos e explicados brevemente';

  @override
  String get termAidExplanationLabel => 'Explicação em alemão';

  @override
  String get termAidGermanLabel => 'Termo alemão';

  @override
  String get termAidIntro =>
      'Termos técnicos alemães sobre arrendamento e mudança — traduzidos e explicados brevemente, para poder classificar corretamente cartas, contratos e documentos.';

  @override
  String get termAidNoResults => 'Nenhum termo encontrado.';

  @override
  String get termAidSearchHint => 'Procurar um termo …';

  @override
  String get termAidTitle => 'Ajuda de termos em alemão';

  @override
  String tplAddEntry(String label) {
    return '$label: Adicionar registo';
  }

  @override
  String get tplAddItem => 'Adicionar item';

  @override
  String get tplAlignCenter => 'Centrado';

  @override
  String get tplAlignLeft => 'Esquerda';

  @override
  String get tplApply => 'Aplicar';

  @override
  String get tplChangeDesign => 'Alterar o design';

  @override
  String get tplChoosePhoto => 'Escolher a fotografia';

  @override
  String get tplContinueToForm => 'Continuar para o formulário';

  @override
  String get tplContinueToText => 'Continuar para o texto';

  @override
  String get tplCreatePdf => 'Criar o PDF';

  @override
  String get tplCustomRateHint => 'p. ex., 8,5';

  @override
  String get tplCustomRateLabel => 'Taxa própria (em percentagem)';

  @override
  String get tplDesignIntro =>
      'Escolha primeiro um design. Pode alterá-lo mais tarde com os mesmos dados.';

  @override
  String get tplDocumentGone => 'Este documento já não existe.';

  @override
  String get tplDocumentNotFound => 'Documento não encontrado';

  @override
  String get tplDocumentTextLabel => 'Texto do documento (livremente editável)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Registo $numberString';
  }

  @override
  String get tplExport => 'Exportar';

  @override
  String get tplExportCancelled => 'Exportação cancelada.';

  @override
  String get tplFillAtLeastOneItem => 'Preencha pelo menos um item.';

  @override
  String tplFillField(String label) {
    return 'Preencha «$label».';
  }

  @override
  String get tplFullTextNote => 'É sempre adotado o texto completo para o PDF.';

  @override
  String get tplItemDescription => 'Descrição';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Item $numberString';
  }

  @override
  String get tplItemQuantity => 'Quantidade';

  @override
  String get tplItemUnitPrice => 'Preço unitário';

  @override
  String get tplItems => 'Itens';

  @override
  String get tplPdfSaved => 'PDF guardado.';

  @override
  String get tplPdfSavedToVault => 'PDF guardado no cofre.';

  @override
  String get tplPdfShared => 'O PDF foi partilhado.';

  @override
  String get tplPhotoTaken => 'Fotografia adotada.';

  @override
  String get tplRemoveEntry => 'Remover o registo';

  @override
  String get tplRemoveItem => 'Remover o item';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Campo obrigatório em falta: $label';
  }

  @override
  String get tplReset => 'Repor';

  @override
  String get tplSaveToVault => 'Guardar no cofre';

  @override
  String get tplSaveToVaultAgain => 'Guardar novamente no cofre';

  @override
  String get tplSavedInVaultBanner => 'Este PDF está guardado no cofre.';

  @override
  String get tplShare => 'Partilhar';

  @override
  String get tplSmallBusinessNote => 'Pequena empresa (§ 19 UStG): sem IVA.';

  @override
  String get tplStepDesign => 'Design';

  @override
  String get tplStepForm => 'Formulário';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Passo $stepString de $totalString: $name';
  }

  @override
  String get tplStepPdf => 'PDF';

  @override
  String get tplStepText => 'Texto';

  @override
  String tplTotalsGross(String gross) {
    return 'Total: $gross';
  }

  @override
  String tplTotalsSummary(String net, String vat) {
    return 'Líquido $net · IVA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Cor de destaque/faixa de cabeçalho';

  @override
  String get tplTypoBodyText => 'Texto corrido';

  @override
  String get tplTypoBodyWeight => 'Peso do texto';

  @override
  String get tplTypoCustomColorLabel => 'Cor própria (hex, p. ex., 37474F)';

  @override
  String get tplTypoDefault => 'Predefinição';

  @override
  String tplTypoDesignNote(String name) {
    return 'Design: $name — as alterações são guardadas com o rascunho.';
  }

  @override
  String get tplTypoFontFamily => 'Família tipográfica';

  @override
  String get tplTypoFontSizeTotal => 'Tamanho da letra global';

  @override
  String get tplTypoHeaderAlign => 'Alinhamento do cabeçalho';

  @override
  String get tplTypoHeadingLetterSpacing =>
      'Espaçamento das letras dos títulos';

  @override
  String get tplTypoHeadingWeight => 'Peso dos títulos';

  @override
  String get tplTypoHeadings => 'Títulos';

  @override
  String get tplTypoLineSpacing => 'Espaçamento entre linhas';

  @override
  String get tplTypoOverflowWarning =>
      'Nota: o tamanho escolhido é muito grande. Secções longas podem, por isso, passar para páginas adicionais ou transbordar em layouts fixos (barra lateral/faixa de cabeçalho) — a pré-visualização mostra o resultado inalterado.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Cor do texto';

  @override
  String get tplTypography => 'Tipografia';

  @override
  String get tplWeightBold => 'Negrito';

  @override
  String get tplWeightLight => 'Leve';

  @override
  String get tplWeightMedium => 'Médio';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Fino';

  @override
  String get unitDays => 'Dias';

  @override
  String get unitMonths => 'Meses';

  @override
  String get unitWeeks => 'Semanas';

  @override
  String get vaultCategoryContract => 'Contrato';

  @override
  String get vaultCategoryIdCopy => 'Documento de identificação/cópia';

  @override
  String get vaultCategoryInsurance => 'Seguro';

  @override
  String get vaultCategoryInvoice => 'Fatura';

  @override
  String get vaultCategoryOther => 'Outros';

  @override
  String get vaultCategoryWarranty => 'Garantia';

  @override
  String get vaultCreateImportFile => 'Importar ficheiro';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Colocar um ficheiro existente (PDF, imagem, texto …) no cofre';

  @override
  String get vaultCreateNewTextDoc => 'Novo documento de texto';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Escrever no editor — com formatação, tabelas e imagens, editável a qualquer momento';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · rescindir até $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · termina em $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · lembrete ativado';

  @override
  String get vaultDocumentFab => 'Documento';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Dados de emergência como PDF imprimível';

  @override
  String get vaultEmptyCategory => 'Sem documentos nesta categoria.';

  @override
  String get vaultEmptyDocuments =>
      'Ainda não há documentos no cofre.\nOs documentos são importados através da seleção de ficheiros e ficam no dispositivo.';

  @override
  String get vaultFilterAll => 'Todos';

  @override
  String get vaultNotes => 'Notas';

  @override
  String get vaultNotificationsNotAllowed =>
      'As notificações não são permitidas — o prazo permanece visível na aplicação, mas não chegará nenhum lembrete.';

  @override
  String get vaultPdfToolsTile => 'Ferramentas PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Juntar, comprimir, incorporar assinatura, ocultar verdadeiramente';

  @override
  String get vaultSaving => 'A guardar …';

  @override
  String get vaultShare => 'Partilhar';

  @override
  String get vaultStatus => 'Estado';

  @override
  String get vaultSubsTileSubtitle =>
      'Custos mensais/anuais e prazos de pré-aviso';

  @override
  String get vaultTitle => 'Cofre e prazos';

  @override
  String get vaultTitleRequired => 'Introduza um título';

  @override
  String get vaultUnitLabel => 'Unidade';

  @override
  String get csvAddColumn => 'Adicionar coluna';

  @override
  String get csvAddRow => 'Adicionar linha';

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

    return 'Célula $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Eliminar coluna';

  @override
  String get csvDeleteRow => 'Eliminar linha';

  @override
  String get csvEditorTitle => 'Editor de tabelas';

  @override
  String get csvExportCsv => 'Exportar como CSV';

  @override
  String get csvExportPdf => 'Exportar como PDF';

  @override
  String get csvFilterHint => 'Filtro (filtrar linhas)';

  @override
  String get csvFormulaHint =>
      'Nota: O conteúdo que começa com =, +, - ou @ é neutralizado como texto na exportação.';

  @override
  String get csvFormulaWarning =>
      'Algumas células começam com =, +, - ou @. Ao guardar e exportar, são neutralizadas como texto para que os programas de folhas de cálculo não as executem como fórmulas.';

  @override
  String get csvFormulaWarningTitle => 'Proteção de fórmulas ativa';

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

    return 'Delimitador: $delimiter · Codificação: $encoding · $rowsString linhas · $colsString colunas';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'A pré-visualização está limitada às primeiras $countString linhas.';
  }

  @override
  String get csvSortAsc => 'Ordenar ascendente';

  @override
  String get csvSortDesc => 'Ordenar descendente';

  @override
  String csvTooManyCells(int cells, int max) {
    final intl.NumberFormat cellsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cellsString = cellsNumberFormat.format(cells);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'A tabela tem $cellsString células — o editor suporta no máximo $maxString células.';
  }

  @override
  String get docEditRaw => 'Editar texto bruto';

  @override
  String get docFind => 'Procurar';

  @override
  String get docFindHint => 'Texto de pesquisa';

  @override
  String get docFindNext => 'Seguinte';

  @override
  String get docFindPrevious => 'Anterior';

  @override
  String get docNoMatches => 'Sem correspondências';

  @override
  String get docReplace => 'Substituir';

  @override
  String get docReplaceAll => 'Substituir tudo';

  @override
  String get docReplaceHint => 'Substituição';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString substituições efetuadas.';
  }

  @override
  String get docxStructExportDocx => 'Exportar como DOCX';

  @override
  String get docxStructExportPdf => 'Exportar como PDF';

  @override
  String docxStructHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Título $levelString';
  }

  @override
  String get docxStructHint =>
      'Toque num bloco para editar o respetivo texto. A formatação e as imagens são preservadas.';

  @override
  String get docxStructListItem => 'Item de lista';

  @override
  String get docxStructParagraph => 'Parágrafo';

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

    return 'Tabela ($rowsString linhas, $colsString colunas)';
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

    return 'Célula $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Editor de estrutura';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'O documento tem $paragraphsString parágrafos — o editor de estrutura suporta no máximo $maxString parágrafos.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'O ficheiro CSV contém uma aspa não fechada.';

  @override
  String get errTextOddUtf16Length =>
      'O ficheiro de texto está danificado (número ímpar de bytes para UTF-16).';

  @override
  String get errZipEntryTooLarge =>
      'Uma entrada no arquivo é demasiado grande.';

  @override
  String get errZipInvalid => 'O arquivo não é um ZIP válido.';

  @override
  String get errZipSuspiciousRatio =>
      'O arquivo tem uma taxa de compressão suspeita e foi rejeitado.';

  @override
  String get errZipTooLarge => 'O arquivo é demasiado grande no total.';

  @override
  String get errZipTooManyEntries => 'O arquivo contém demasiadas entradas.';

  @override
  String get errZipUnsafeName =>
      'O arquivo contém um nome de ficheiro inseguro e foi rejeitado.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Codificação: $encoding · Fim de linha: $lineEnding · Versão $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importado';

  @override
  String get extDocLegacyFormat =>
      'Este formato antigo (.doc/.odt) só pode ser guardado e partilhado. Para o editar, converta-o primeiro para um formato moderno (por ex., DOCX).';

  @override
  String get extDocLegacyTitle => 'Formato antigo — apenas visualização';

  @override
  String get extDocOpenEditor => 'Abrir no editor (codificação preservada)';

  @override
  String get extDocProvenanceTitle => 'Origem';

  @override
  String get extDocReadFailed => 'Não foi possível ler o ficheiro.';

  @override
  String get extDocRedo => 'Refazer';

  @override
  String get extDocSaveBackFailed =>
      'Falha ao guardar de volta no original — a cópia do cofre foi guardada.';

  @override
  String get extDocSaveBackNoGrant =>
      'Sem permissão de escrita para o original — a cópia do cofre foi guardada.';

  @override
  String get extDocSaveToOriginal => 'Guardar no original';

  @override
  String get extDocSavedToOriginal => 'Guardado no original e no cofre.';

  @override
  String get extDocTooLarge => 'O ficheiro é demasiado grande para abrir.';

  @override
  String get extDocTooLargeForEditor =>
      'O ficheiro é demasiado grande para o editor.';

  @override
  String get extDocUndo => 'Anular';

  @override
  String get extDocUnsupported =>
      'Este formato só pode ser guardado e partilhado.';

  @override
  String get extDocVersionLabel => 'Versão';
}
