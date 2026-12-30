// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get add => 'Añadir';

  @override
  String get appTitle => 'UmzugTresor & Editor';

  @override
  String auditChainComponentNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' En $countString entrega(s) no hay hashes de componentes (datos antiguos): ahí solo vale el resultado global de la cadena.';
  }

  @override
  String auditChainDeviating(String list) {
    return ' Componente(s) divergente(s): $list.';
  }

  @override
  String auditChainFailureEntry(String id, String label) {
    return 'Entrega $label ($id): la cadena NO coincide.';
  }

  @override
  String get auditChainNone => 'No hay entregas firmadas: nada que comprobar.';

  @override
  String auditChainOk(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Las $totalString entrega(s) firmada(s) verificadas (el hash de la cadena y, donde los hay, los hashes de componentes coinciden).';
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

    return '$okString de $totalString entrega(s) firmada(s) verificadas, $failuresString con divergencia/error. $list';
  }

  @override
  String auditChainUnavailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hay $countString entrega(s) firmada(s), pero la verificación no estaba disponible en este contexto.';
  }

  @override
  String auditChainVerifyFailed(String error, String id) {
    return 'Entrega $id: verificación fallida ($error).';
  }

  @override
  String auditDbFailed(String error) {
    return 'No se ha podido ejecutar la comprobación de integridad ($error).';
  }

  @override
  String auditDbFkNote(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return ' Además, $countString infracción(es) de clave externa (PRAGMA foreign_key_check).';
  }

  @override
  String get auditDbNoResult =>
      'PRAGMA integrity_check no ha dado ningún resultado.';

  @override
  String auditDbOk(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'PRAGMA integrity_check: «ok» (literal). PRAGMA foreign_key_check: sin infracciones. Versión del esquema $versionString.';
  }

  @override
  String get auditDbRestoreHint =>
      ' Restaura una copia desde un archivo intacto.';

  @override
  String auditDbViolations(String violations) {
    return 'PRAGMA integrity_check ha informado: $violations';
  }

  @override
  String get auditFilesClean => 'Sin archivos huérfanos ni archivos faltantes.';

  @override
  String auditFilesMissing(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString entrada(s) de la base de datos sin archivo (faltantes): $list';
  }

  @override
  String auditFilesOrphans(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString archivo(s) huérfano(s) sin entrada en la base de datos. ';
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

    return '$onDiskString archivo(s) en la carpeta multimedia, $referencedString rutas referenciadas, $thumbnailsString miniatura(s) (derivadas, sin referencia propia). ';
  }

  @override
  String auditFtsDangling(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fila(s) del índice remiten a registros que ya no existen (posibles resultados de búsqueda obsoletos).';
  }

  @override
  String get auditFtsIntegrityError =>
      'El comando FTS5 «integrity-check» ha informado de un error.';

  @override
  String get auditFtsIntegrityOk =>
      'El comando FTS5 «integrity-check» se ha ejecutado correctamente (estructura interna del índice correcta).';

  @override
  String get auditFtsIntegrityUnsupported =>
      'El comando FTS5 «integrity-check» no es compatible con la versión de SQLite incluida: en su lugar se ha comprobado la comparación de referencias de abajo.';

  @override
  String get auditFtsMissing =>
      'La tabla FTS5 «search_index» no existe: la búsqueda de texto completo recurre a la búsqueda LIKE, más lenta.';

  @override
  String get auditFtsNoDangling =>
      'Ninguna fila del índice remite a registros eliminados.';

  @override
  String auditFtsRows(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Filas del índice: $countString.';
  }

  @override
  String auditHashesAllChecked(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Se han comprobado los $totalString archivos con hash guardado (no ha hecho falta ninguna reducción por muestreo).';
  }

  @override
  String auditHashesMismatch(int count, String list) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString archivo(s) NO coinciden con el hash guardado o faltan: $list';
  }

  @override
  String get auditHashesNone =>
      'No hay archivos con SHA-256 guardado: nada que comprobar.';

  @override
  String get auditHashesOkSuffix => 'Todos los hashes comprobados coinciden.';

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

    return 'Muestra de $checkedString archivos (de $totalString archivos con hash guardado; limitación a $limitString por motivos de rendimiento, selección en orden de ruta: los $restString archivos restantes no formaron parte de la muestra).';
  }

  @override
  String auditMismatchEntry(String label, String path, String reason) {
    return '$path ($label: $reason)';
  }

  @override
  String get auditOfflineForced =>
      '«Forzar el modo sin conexión» está ACTIVADO: la comprobación de actualizaciones está bloqueada por completo, no se produce ningún acceso a internet.';

  @override
  String get auditOfflineNotForced =>
      '«Forzar el modo sin conexión» está DESACTIVADO: el único uso de red de la app sigue siendo la comprobación opcional de actualizaciones; todas las funciones trabajan sin conexión.';

  @override
  String get auditPermBootPurpose =>
      'Reprogramar los recordatorios tras reiniciar el dispositivo.';

  @override
  String get auditPermCameraPurpose => 'Escaneo QR y fotos en la app.';

  @override
  String auditPermDetailHead(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString permisos están declarados en el manifiesto. ';
  }

  @override
  String get auditPermInternetPurpose =>
      'Solo para la comprobación de actualizaciones (pequeño archivo de versión).';

  @override
  String auditPermLine(String name, String purpose, String runtime) {
    return '$name: $purpose $runtime';
  }

  @override
  String get auditPermNotCheckable =>
      'No comprobable individualmente en tiempo de ejecución (no hay mecanismo disponible): solo declarado.';

  @override
  String get auditPermNotificationsPurpose =>
      'Recordatorios locales de plazos.';

  @override
  String get auditPermRuntimeDenied =>
      'Estado en tiempo de ejecución: NO concedido.';

  @override
  String get auditPermRuntimeGranted =>
      'Estado en tiempo de ejecución: concedido.';

  @override
  String get auditPermRuntimeNotQueryable =>
      'Estado en tiempo de ejecución no consultable aquí.';

  @override
  String get auditPermRuntimeUnknown =>
      'Estado en tiempo de ejecución no determinable.';

  @override
  String get auditPermVibratePurpose => 'Vibración en las notificaciones.';

  @override
  String get auditReasonHashDiffers => 'El hash difiere';

  @override
  String get auditReasonMissing => 'Falta el archivo';

  @override
  String get auditReasonUnreadable => 'no legible';

  @override
  String get auditSourceDefectPhoto => 'Foto de desperfecto';

  @override
  String get auditSourceMeterPhoto => 'Foto del contador';

  @override
  String get auditSourceMoveCasePhoto => 'Foto de devolución/daños';

  @override
  String get auditSourceSignature => 'Firma guardada (SVG)';

  @override
  String get auditSourceVaultDocument => 'Documento de la caja fuerte';

  @override
  String get auditTitleDbIntegrity => 'Integridad de la base de datos';

  @override
  String get auditTitleFileHashes => 'Hashes de archivos (SHA-256)';

  @override
  String get auditTitleFiles => 'Comparación de archivos';

  @override
  String get auditTitleFts => 'Índice de búsqueda (FTS5)';

  @override
  String get auditTitleHashChain => 'Cadena de hashes de entregas firmadas';

  @override
  String get auditTitleOfflineMode => 'Modo sin conexión';

  @override
  String get auditTitlePermissions => 'Permisos';

  @override
  String get auditTitleUpdateCheck => 'Última comprobación de actualizaciones';

  @override
  String get auditUpdateNotStored =>
      'No guardado: actualmente la app no guarda de forma permanente el momento ni el resultado de la comprobación de actualizaciones; el resultado solo es visible durante la sesión en curso en los ajustes («Buscar actualizaciones»). Por tanto, un momento anterior no puede mostrarse honestamente.';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String backupAreaRecords(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString registros',
      one: '1 registro',
    );
    return '$_temp0';
  }

  @override
  String get backupConfirmLossRequired =>
      'Confirma abajo: contraseña perdida = copia perdida.';

  @override
  String get backupContinue => 'Continuar';

  @override
  String get backupContinueWithout => 'Continuar sin ello';

  @override
  String get backupCreateFull => 'Crear copia de seguridad completa cifrada';

  @override
  String get backupCreatePartial => 'Crear copia de seguridad parcial cifrada';

  @override
  String get backupEnterPasswordFirst =>
      'Introduce primero la contraseña de la copia.';

  @override
  String get backupExportCancelled =>
      'La copia está en la carpeta de la app (exportación cancelada).';

  @override
  String get backupFailed => 'La copia de seguridad ha fallado';

  @override
  String get backupFreeSpaceNote =>
      'Antes de crearla, comprueba que haya suficiente espacio libre en el destino: el espacio libre no se puede consultar de forma fiable desde la app.';

  @override
  String get backupFromNewerVersion =>
      'Esta copia procede de una versión más reciente de la app. Actualiza primero la app: no se ha cambiado nada.';

  @override
  String get backupFullSelectionNote =>
      'Todas las áreas seleccionadas: se creará una copia completa.';

  @override
  String get backupLoadingOverview => 'Leyendo el inventario …';

  @override
  String get backupLossCheckbox =>
      'Lo sé: si pierdo la contraseña, la copia se perderá definitivamente.';

  @override
  String get backupNoCloudText =>
      'UmzugTresor no guarda nada en servidores. La copia cifrada es la única salvaguarda. Sin la contraseña, nadie puede abrir la copia, ni siquiera el soporte. Contraseña perdida = copia perdida.';

  @override
  String get backupNoCloudTitle => 'Sin copia en la nube';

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

    return '$area: $recordsString registros, $mediaString archivos multimedia ($size)';
  }

  @override
  String backupOverviewDatabase(String size) {
    return 'Base de datos: $size';
  }

  @override
  String backupOverviewEstimateFull(String size) {
    return 'Espacio estimado necesario para la selección: $size (estimación)';
  }

  @override
  String backupOverviewEstimatePartial(String size) {
    return 'Espacio estimado necesario para la selección: $size (estimación, límite superior: una copia parcial suele ser más pequeña)';
  }

  @override
  String get backupOverviewLoadFailed => 'No se ha podido cargar el resumen';

  @override
  String backupOverviewVersion(String appVersion, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Versión de la app $appVersion · Esquema de base de datos $schemaString';
  }

  @override
  String backupPartialRestoreDoneMessage(String areas) {
    return 'Las áreas $areas se han restaurado desde la copia. Todas las demás áreas no han cambiado. No es necesario reiniciar la app.';
  }

  @override
  String get backupPartialRestoreDoneTitle => 'Restauración parcial completada';

  @override
  String get backupPartialSelectionNote =>
      'Copia parcial: solo las áreas seleccionadas entran en la copia; al restaurar, todas las demás áreas permanecen sin cambios.';

  @override
  String get backupPasswordLabel =>
      'Contraseña de la copia (mín. 10 caracteres)';

  @override
  String get backupPasswordRepeatLabel => 'Repetir contraseña';

  @override
  String backupPasswordStrength(int strength) {
    final intl.NumberFormat strengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String strengthString = strengthNumberFormat.format(strength);

    return 'Seguridad de la contraseña: $strengthString de 4';
  }

  @override
  String get backupPasswordsMismatch => 'Las contraseñas no coinciden.';

  @override
  String get backupPickFile => 'Elegir archivo de copia y ver la vista previa';

  @override
  String get backupRestoreAborted =>
      'Restauración cancelada: no se ha cambiado nada.';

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

    return 'Mudanzas: $movesString, documentos: $documentsString, archivos multimedia: $mediaString';
  }

  @override
  String get backupRestoreDataKept =>
      'Los datos anteriores no se han sustituido.';

  @override
  String get backupRestoreDoneMessage =>
      'Cierra ahora la app por completo y vuelve a abrirla para que se abra la base de datos restaurada.';

  @override
  String get backupRestoreDoneTitle => 'Restauración completada';

  @override
  String get backupRestoreFullNote =>
      'Los datos actuales se guardarán antes en la carpeta de la app y luego se sustituirán por la copia. ';

  @override
  String get backupRestoreFullTitle => '¿Restaurar la copia de seguridad?';

  @override
  String backupRestoreMeta(String appVersion, String createdAt, int schema) {
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'Creada el $createdAt\nVersión de la app $appVersion, esquema $schemaString';
  }

  @override
  String get backupRestoreNoSafetyNote =>
      'Nota: se continuará sin copia de seguridad previa.';

  @override
  String get backupRestoreOperation => 'Restauración';

  @override
  String get backupRestorePartialNote =>
      'Solo se sustituirán las áreas incluidas; todos los demás datos permanecerán sin cambios. ';

  @override
  String get backupRestorePartialTitle => '¿Restaurar la copia parcial?';

  @override
  String get backupRestorePasswordLabel => 'Contraseña de la copia';

  @override
  String get backupRestoreSafetyOffer =>
      'Antes se ofrecerá una copia de seguridad del inventario actual.';

  @override
  String get backupRestoreScopeFull => 'Copia completa';

  @override
  String backupRestoreScopeLine(String scope) {
    return 'Alcance: $scope';
  }

  @override
  String backupRestoreScopePartial(String areas) {
    return 'Copia parcial ($areas)';
  }

  @override
  String get backupRestoreSection => 'Restaurar copia de seguridad';

  @override
  String get backupSafetyCreated =>
      'Se ha creado una copia de seguridad del inventario actual en la carpeta de la app.';

  @override
  String get backupSafetyPasswordLabel =>
      'Contraseña para la copia de seguridad previa';

  @override
  String get backupSafetyText =>
      'Antes de la restauración, el inventario actual puede guardarse como copia completa propia (nombre de archivo con «sicherheit»). Así se puede deshacer la restauración.';

  @override
  String get backupSafetyTitle => '¿Crear copia de seguridad previa?';

  @override
  String get backupSaveAndContinue => 'Guardar y continuar';

  @override
  String get backupSaved =>
      'Copia guardada. Guarda el archivo y la contraseña por separado y en un lugar seguro.';

  @override
  String get backupSelectAreaRequired => 'Selecciona al menos un área.';

  @override
  String get backupShared => 'La copia se ha compartido.';

  @override
  String get backupSignatureNote =>
      'Nota sobre la firma: la propia app no puede saber con fiabilidad si esta instalación es una versión de prueba o una versión firmada normalmente. Si esta instalación aún es una versión de prueba, una versión posterior firmada normalmente no podrá instalarse simplemente encima: crea primero una copia, desinstala la versión antigua y restaura la copia en la versión nueva.';

  @override
  String get backupStep1Overview => 'Paso 1: Resumen';

  @override
  String get backupStep2Areas => 'Paso 2: Elegir áreas';

  @override
  String get backupStep3Password => 'Paso 3: Contraseña';

  @override
  String get backupStep4Create => 'Paso 4: Crear y exportar';

  @override
  String get backupTitle => 'Copia de seguridad y restauración';

  @override
  String get backupUnderstood => 'Entendido';

  @override
  String get backupWrongPasswordOrCorrupt =>
      'Contraseña incorrecta o archivo dañado: no se ha cambiado nada.';

  @override
  String get boxAddItem => 'Añadir objeto';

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
    return 'La caja se eliminará definitivamente con $_temp0. El número de caja no se reutilizará.';
  }

  @override
  String boxDeleteTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '¿Eliminar la caja $numberString?';
  }

  @override
  String get boxDeleteTooltip => 'Eliminar caja';

  @override
  String get boxHistoryEmpty => 'Aún no se han registrado cambios de estado.';

  @override
  String get boxHistoryError => 'No se ha podido cargar el historial.';

  @override
  String get boxHistoryLoading => 'Cargando el historial …';

  @override
  String boxItemDeleteMessage(String name) {
    return '«$name» se quitará de la caja.';
  }

  @override
  String get boxItemDeleteTitle => '¿Eliminar el objeto?';

  @override
  String get boxItemDeleteTooltip => 'Eliminar objeto';

  @override
  String boxItemDisassembly(String note) {
    return '\nDesmontaje: $note';
  }

  @override
  String get boxItemDisassemblyLabel => 'Desmontaje (opcional)';

  @override
  String boxItemDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '\nAncho de puerta: $widthString cm';
  }

  @override
  String get boxItemDoorWidthLabel => 'Ancho de puerta (cm, opcional)';

  @override
  String get boxItemEditTitle => 'Editar objeto';

  @override
  String get boxItemEditTooltip => 'Editar objeto';

  @override
  String boxItemEstimatedValue(String value) {
    return ' · Valor estimado: $value';
  }

  @override
  String get boxItemHistoryTooltip => 'Historial de estado';

  @override
  String get boxItemNameLabel => 'Nombre *';

  @override
  String get boxItemNotesLabel => 'Nota';

  @override
  String get boxItemQuantityLabel => 'Cantidad';

  @override
  String boxItemQuantityStatus(int quantity, String status) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return 'Cantidad: $quantityString · Estado: $status';
  }

  @override
  String boxItemStairs(String note) {
    return '\nEscalera/acceso: $note';
  }

  @override
  String get boxItemStairsLabel => 'Escalera / acceso (opcional)';

  @override
  String get boxItemStatusDamaged => 'dañado';

  @override
  String get boxItemStatusMissing => 'falta';

  @override
  String get boxItemStatusPacked => 'embalado';

  @override
  String get boxItemStatusUnpacked => 'desembalado';

  @override
  String get boxItemValueLabel => 'Valor estimado (opcional)';

  @override
  String get boxItemsEmpty => 'Aún no hay objetos en esta caja.';

  @override
  String get boxItemsTotalLabel => 'Suma de valores estimados';

  @override
  String get boxLabelField => 'Etiqueta';

  @override
  String get boxNotFound => 'Caja no encontrada.';

  @override
  String get boxNotesField => 'Notas';

  @override
  String boxNumberTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Caja $numberString';
  }

  @override
  String get boxOpenFirst => 'Abrir primero';

  @override
  String get boxOpenFirstHint =>
      'Esta caja se necesitará primero en el destino (distintivo en la lista de cajas).';

  @override
  String get boxRoomField => 'Habitación de destino';

  @override
  String get boxSaveButton => 'Guardar caja';

  @override
  String get boxSavedMessage => 'Caja guardada.';

  @override
  String get boxSectionItems => 'Objetos';

  @override
  String get boxSegPacking => 'Embalar';

  @override
  String get boxSegSealed => 'Cerrada';

  @override
  String get boxSegTransit => 'Transporte';

  @override
  String get boxSegUnpacked => 'Desembalada';

  @override
  String get boxStatusHistoryTitle => 'Historial de estado de la caja';

  @override
  String get boxStatusPacking => 'embalándose';

  @override
  String get boxStatusSealed => 'sellada';

  @override
  String get boxStatusTransit => 'en transporte';

  @override
  String get boxStatusUnpacked => 'desembalada';

  @override
  String boxTargetPrefix(String room) {
    return 'Destino: $room';
  }

  @override
  String get boxTitle => 'Caja';

  @override
  String get boxesAddLabel => 'Caja';

  @override
  String get boxesEmpty =>
      'Aún no hay cajas. Crea la primera caja: el número y el código QR se asignan automáticamente.';

  @override
  String get boxesNoOpenFirst =>
      'No hay cajas marcadas como «abrir primero». La marca se pone en la caja.';

  @override
  String get boxesOnlyOpenFirst => 'Solo cajas de «abrir primero»';

  @override
  String boxesOpenFirstCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$shownString de $totalString cajas';
  }

  @override
  String get boxesOpenFirstHint =>
      'Mostrar las cajas que se abrirán primero en el destino';

  @override
  String boxesPackingProgressSubtitle(int packed, int total) {
    final intl.NumberFormat packedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String packedString = packedNumberFormat.format(packed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$packedString de $totalString cajas embaladas';
  }

  @override
  String get boxesPackingProgressTitle =>
      'Porcentaje embalado por habitación de destino';

  @override
  String get boxesTitle => 'Cajas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelPkgCreateAction => 'Crear';

  @override
  String get cancelPkgCreateTitle => 'Crear paquete de rescisión';

  @override
  String get cancelPkgDeleteMessage =>
      'El paquete se eliminará con su justificante de envío. El contrato y el borrador de rescisión se conservan.';

  @override
  String get cancelPkgDeleteTitle => '¿Eliminar el paquete de rescisión?';

  @override
  String get cancelPkgDraftDeleted => 'El borrador se ha eliminado';

  @override
  String get cancelPkgEditTitle => 'Editar paquete de rescisión';

  @override
  String get cancelPkgEmpty =>
      'Aún no hay ningún paquete de rescisión para este contrato.';

  @override
  String get cancelPkgFab => 'Paquete';

  @override
  String cancelPkgForTitle(String title) {
    return 'Para: $title';
  }

  @override
  String get cancelPkgGoToTemplates => 'Ir al área de plantillas';

  @override
  String get cancelPkgIntro =>
      'La app no envía nada. El paquete solo documenta tu propio envío de la rescisión: borrador, vía de envío, fecha y número de seguimiento en un solo lugar.';

  @override
  String cancelPkgLineCancellation(String title) {
    return 'Rescisión: $title';
  }

  @override
  String cancelPkgLineSent(String via) {
    return 'Envío: $via';
  }

  @override
  String cancelPkgLineTracking(String number) {
    return 'Número de seguimiento: $number';
  }

  @override
  String get cancelPkgLoadFailed =>
      'No se han podido cargar los paquetes de rescisión';

  @override
  String get cancelPkgNewTemplateAction =>
      'Crear una nueva rescisión en el área de plantillas';

  @override
  String get cancelPkgNoDraft =>
      'Aún no hay ningún borrador de rescisión. Crea primero una rescisión en el área de plantillas: el paquete también puede crearse sin borrador y vincularse después.';

  @override
  String get cancelPkgNoSendNote =>
      'La app no envía la rescisión: el paquete solo documenta tu propio envío.';

  @override
  String cancelPkgOtherTemplateSuffix(String title) {
    return '$title (otra plantilla)';
  }

  @override
  String get cancelPkgSentDateLabel => 'Fecha de envío';

  @override
  String cancelPkgSentOnSuffix(String date) {
    return ' el $date';
  }

  @override
  String get cancelPkgSentViaEmail => 'Correo electrónico';

  @override
  String get cancelPkgSentViaLabel => 'Vía de envío';

  @override
  String get cancelPkgSentViaNone => 'Aún no enviado';

  @override
  String get cancelPkgSentViaPersonal => 'Entregado en persona';

  @override
  String get cancelPkgSentViaPortal => 'Portal en línea';

  @override
  String get cancelPkgSentViaPost => 'Correo postal';

  @override
  String get cancelPkgStatusAcknowledged => 'Confirmado';

  @override
  String get cancelPkgStatusCancelled => 'Cancelado';

  @override
  String get cancelPkgStatusDraft => 'Borrador';

  @override
  String get cancelPkgStatusSent => 'Enviado';

  @override
  String get cancelPkgTemplateLabel => 'Rescisión (borrador de plantilla)';

  @override
  String get cancelPkgTitle => 'Paquete de rescisión';

  @override
  String get cancelPkgTrackingLabel =>
      'Número de seguimiento (texto libre, opcional)';

  @override
  String get cancelPkgWithoutDraft => 'Sin borrador';

  @override
  String get checklistAddTask => 'Tarea';

  @override
  String get checklistCategoryAdmin => 'Administraciones y registro';

  @override
  String get checklistCategoryContracts => 'Contratos';

  @override
  String get checklistCategoryFinance => 'Finanzas';

  @override
  String get checklistCategoryHome => 'Vivienda y embalaje';

  @override
  String get checklistCategoryOther => 'Otros';

  @override
  String get checklistCustomTaskTitle => 'Tarea propia';

  @override
  String get checklistDisclaimer =>
      'Los plazos (p. ej., el cambio de domicilio) son valores orientativos habituales y varían según el municipio: compruébalos localmente. No es asesoramiento jurídico.';

  @override
  String checklistDue(String date, String deadline) {
    return ' · vence el $date ($deadline)';
  }

  @override
  String get checklistEmpty => 'No hay tareas.';

  @override
  String get checklistFieldCategory => 'Categoría';

  @override
  String get checklistFieldDescription => 'Descripción';

  @override
  String get checklistFieldOffsetHelper =>
      'p. ej., -14 = 14 días antes, 7 = después';

  @override
  String get checklistFieldOffsetLabel => 'Días respecto al día de la mudanza';

  @override
  String get checklistFieldTitle => 'Título *';

  @override
  String get checklistNoMovingDay =>
      'Sin día de mudanza fijado: los plazos se muestran sin fecha. Introduce el día de mudanza en la mudanza.';

  @override
  String checklistOffset(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return ' · Desplazamiento $daysString días';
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

    return 'Progreso: $doneString de $totalString';
  }

  @override
  String get checklistTitle => 'Lista de tareas';

  @override
  String commonBaseWithDetail(String base, String detail) {
    return '$base: $detail';
  }

  @override
  String get commonError => 'Error';

  @override
  String get commonGenericError =>
      'Lamentablemente, eso no ha funcionado. Inténtalo de nuevo.';

  @override
  String commonOperationFailed(String operation) {
    return '$operation ha fallado.';
  }

  @override
  String commonOperationFailedDetail(String detail, String operation) {
    return '$operation ha fallado: $detail';
  }

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonShowFullText => 'Mostrar texto completo';

  @override
  String get commonShowLess => 'Mostrar menos';

  @override
  String commonSomethingWrong(String error) {
    return 'Algo ha salido mal.\n$error';
  }

  @override
  String get composeAddPage => 'Añadir página';

  @override
  String get composeCreateAndSave =>
      'Crear el PDF y guardarlo en la caja fuerte';

  @override
  String get composeCreateFailed => 'La creación ha fallado';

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
    return 'PDF creado y guardado en la caja fuerte ($_temp0, SHA-256: $hash). Puede abrirse en el visor desde la lista de documentos.';
  }

  @override
  String get composeDeleteElement => 'Eliminar elemento';

  @override
  String get composeDeletePage => 'Eliminar página';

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
    return 'La página $pageString con $_temp0 se quitará de la composición.';
  }

  @override
  String get composeDeletePageTitle => '¿Eliminar la página?';

  @override
  String get composeEditText => 'Editar texto';

  @override
  String get composeElementsHeading =>
      'Elementos de la página (orden de dibujo):';

  @override
  String get composeEnterTitle => 'Introduce un título.';

  @override
  String get composeExportExtra => 'Exportar además el PDF creado';

  @override
  String get composeExportExtraSaved => 'PDF guardado además.';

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
    return 'llena aprox. $_temp0 de este formato con este tamaño de fuente';
  }

  @override
  String get composeFormatLabel => 'Formato:';

  @override
  String get composeFullTextExported => 'Siempre se exporta el texto completo.';

  @override
  String get composeFullTextNote =>
      'Siempre se adopta y exporta el texto completo: con textos largos, el campo solo muestra un fragmento.';

  @override
  String get composeLandscape => 'Horizontal';

  @override
  String get composeMoveUpDraw => 'Hacia arriba (dibujar encima)';

  @override
  String get composeNewPdf => 'Nuevo PDF';

  @override
  String get composeNoElements => 'Aún no hay elementos: añádelos arriba.';

  @override
  String get composeOverflowWarning =>
      'Aviso: el bloque de texto se sale del borde inferior de la página. La exportación lo dibujará tal como se introdujo: comprueba la posición o el tamaño.';

  @override
  String get composePageBack => 'Página hacia atrás';

  @override
  String get composePageForward => 'Página hacia delante';

  @override
  String get composePortrait => 'Vertical';

  @override
  String get composeRedo => 'Rehacer';

  @override
  String get composeTextBlock => 'Bloque de texto';

  @override
  String get composeTextMultilineLabel => 'Texto (puede tener varias líneas)';

  @override
  String composeTextPreview(String preview) {
    return 'Texto: $preview';
  }

  @override
  String get composeTitleInVault => 'Título en la caja fuerte';

  @override
  String get composeToggleVisibility =>
      'Mostrar/ocultar (los elementos ocultos no se exportan)';

  @override
  String get composeUndo => 'Deshacer';

  @override
  String get composeWrapNote =>
      'El texto se ajusta dentro del bloque. El ajuste vinculante es el de la fuente del PDF al exportar: la vista previa puede diferir mínimamente.';

  @override
  String composeWrappedLines(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString líneas ajustadas',
      one: '1 línea ajustada',
    );
    return 'aprox. $_temp0';
  }

  @override
  String get costsAddEntryTitle => 'Registrar coste';

  @override
  String get costsAddItem => 'Añadir partida';

  @override
  String get costsAddLabel => 'Costes';

  @override
  String costsBudget(String amount) {
    return 'Presupuesto: $amount';
  }

  @override
  String costsBudgetExceeded(String amount) {
    return 'Presupuesto superado en $amount';
  }

  @override
  String costsCompareHeader(String nameA, String nameB) {
    return '$nameA → $nameB (diferencia: B − A)';
  }

  @override
  String get costsCompareLoading => 'Cargando la comparación …';

  @override
  String get costsCompareTitle => 'Comparar escenarios';

  @override
  String get costsCreate => 'Crear';

  @override
  String get costsCreateScenario => 'Crear escenario';

  @override
  String costsDeleteEntryMessage(String title) {
    return 'La entrada «$title» se eliminará.';
  }

  @override
  String get costsDeleteEntryTitle => '¿Eliminar la entrada?';

  @override
  String costsDeleteScenarioMessage(String name) {
    return 'El escenario «$name» se eliminará con todas sus partidas.';
  }

  @override
  String get costsDeleteScenarioTitle => '¿Eliminar el escenario?';

  @override
  String get costsDeleteScenarioTooltip => 'Eliminar escenario';

  @override
  String get costsEmpty =>
      'Aún no se han registrado costes. Introduce aquí los costes de la mudanza, con foto del recibo si la hay.';

  @override
  String get costsFieldAmount => 'Importe (gasto)';

  @override
  String get costsFieldAmountPlain => 'Importe';

  @override
  String get costsFieldDate => 'Fecha';

  @override
  String get costsFieldKind => 'Tipo';

  @override
  String get costsFieldName => 'Nombre *';

  @override
  String get costsFieldTitle => 'Denominación *';

  @override
  String costsIncome(String amount) {
    return 'Ingresos: $amount';
  }

  @override
  String get costsInvalidAmount => 'Introduce un importe válido.';

  @override
  String get costsItemDeleteTooltip => 'Eliminar partida';

  @override
  String get costsItemsError => 'No se han podido cargar las partidas.';

  @override
  String get costsLoading => 'Cargando …';

  @override
  String get costsNoBudget =>
      'Sin presupuesto fijado: introduce un presupuesto en la mudanza para ver la barra de progreso.';

  @override
  String get costsNoReceipt => 'Sin foto del recibo';

  @override
  String get costsOnlyInA => 'solo en A';

  @override
  String get costsOnlyInB => 'solo en B';

  @override
  String get costsReceiptButton => 'Recibo';

  @override
  String get costsReceiptPresent => 'Hay foto del recibo';

  @override
  String get costsScenarioA => 'Escenario A';

  @override
  String get costsScenarioAlternative => 'Escenario alternativo';

  @override
  String get costsScenarioB => 'Escenario B';

  @override
  String get costsScenarioEstimate => 'Presupuesto';

  @override
  String get costsScenarioInvoice => 'Factura';

  @override
  String costsScenariosCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString escenarios',
      one: '1 escenario',
    );
    return '$_temp0';
  }

  @override
  String get costsScenariosSubtitleEmpty =>
      'Comparar presupuesto, factura y alternativas';

  @override
  String get costsScenariosTitle => 'Escenarios de costes';

  @override
  String get costsSumLabel => 'Suma';

  @override
  String get costsTitle => 'Costes y presupuesto';

  @override
  String costsTotalExpenses(String amount) {
    return 'Gastos totales: $amount';
  }

  @override
  String get costsTotalLabel => 'Total';

  @override
  String get customRemindersBody =>
      'Notificaciones locales antes del día de rescisión o del fin del contrato. Vacío = sin recordatorios propios.';

  @override
  String get customRemindersEmpty => 'Sin recordatorios propios.';

  @override
  String get customRemindersTitle => 'Recordatorios propios';

  @override
  String get dashboardActiveMove => 'Mudanza activa';

  @override
  String get dashboardBackupOld =>
      'La última copia de seguridad tiene más de 30 días';

  @override
  String get dashboardBackupWarning =>
      'Sin copia de seguridad, tus datos se perderán si pierdes el dispositivo. Crea una copia de seguridad cifrada .utvault.';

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

    return 'Lista de tareas: $doneString de $totalString completadas';
  }

  @override
  String get dashboardLastHandover => 'Última entrega';

  @override
  String dashboardMovingDay(String date) {
    return 'Día de la mudanza: $date';
  }

  @override
  String get dashboardNextDeadlines => 'Próximos plazos';

  @override
  String get dashboardNoActiveMove => 'Sin mudanza activa';

  @override
  String get dashboardNoActiveMoveHint =>
      'Crea una mudanza para usar las cajas y la lista de tareas.';

  @override
  String get dashboardNoBackupYet =>
      'Aún no se ha creado ninguna copia de seguridad';

  @override
  String get dashboardNoDeadlines => 'No hay plazos.';

  @override
  String get dashboardNoHandover => 'Aún no hay ninguna entrega';

  @override
  String get dashboardSignedSuffix => ' · firmado';

  @override
  String get dashboardTagline =>
      'Todo en este dispositivo: sin cuenta, sin red.';

  @override
  String get dashboardVaultCardText =>
      'Los documentos, las suscripciones con proyección de costes y la tarjeta de emergencia están en la pestaña Caja fuerte.';

  @override
  String deadlineInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'vence en $daysString días';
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
      other: 'Plazo vencido (hace $daysString días)',
      one: 'Plazo vencido (hace 1 día)',
    );
    return '$_temp0';
  }

  @override
  String get deadlineToday => 'vence hoy';

  @override
  String get deadlineTomorrow => 'vence mañana';

  @override
  String get defectsFirstRecorded => 'registrado por primera vez';

  @override
  String get defectsHeader => 'Desperfectos en el tiempo';

  @override
  String get defectsNoPhotos => 'Sin fotos';

  @override
  String defectsOccurrences(int count, String date) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString registros',
      one: '1 registro',
    );
    return '$_temp0, primero el $date';
  }

  @override
  String defectsPhotoLine(String date, String hash) {
    return 'Foto $date · Hash $hash…';
  }

  @override
  String defectsRoomConditionLine(String condition, String severity) {
    return 'Estado de la habitación: $condition · Gravedad: $severity';
  }

  @override
  String get defectsRoomConditionsHeader =>
      'Estados de las habitaciones en el tiempo';

  @override
  String get defectsSeverityMajor => 'considerable';

  @override
  String get defectsSeverityMinor => 'leve';

  @override
  String get defectsTimelineEmpty =>
      'Sin desperfectos en las entregas de esta vivienda.';

  @override
  String get defectsTimelineTitle => 'Cronología de desperfectos';

  @override
  String get delete => 'Eliminar';

  @override
  String get depositAdd => 'Fianza';

  @override
  String get depositAmountLabel => 'Importe de la fianza *';

  @override
  String get depositCreateTitle => 'Crear fianza';

  @override
  String get depositDeadlineKindReturn => 'Devolución de la fianza';

  @override
  String get depositDeadlineKindUtilities =>
      'Liquidación de gastos adicionales';

  @override
  String depositDeadlineLine(String date, String kind, String when) {
    return '$kind: $date ($when)';
  }

  @override
  String get depositDeadlinesOwnText =>
      'Los plazos aquí registrados proceden de ti. La app solo te los recuerda: no comprueba ninguna situación jurídica ni ofrece asesoramiento jurídico.';

  @override
  String get depositDeadlinesOwnTitle => 'Los plazos son datos propios';

  @override
  String depositDeleteMessage(String amount) {
    return 'La entrada de fianza de $amount se eliminará con sus vínculos a documentos. Los documentos vinculados en sí permanecerán en la caja fuerte.';
  }

  @override
  String get depositDeleteTitle => '¿Eliminar la fianza?';

  @override
  String get depositDeleted => 'Fianza eliminada.';

  @override
  String get depositEditTitle => 'Editar fianza';

  @override
  String get depositEmpty =>
      'Aún no se ha registrado ninguna fianza.\nCrea el importe, el estado de pago y tus plazos: la app te los recordará.';

  @override
  String depositHandoverLine(String address) {
    return 'Entrega: $address';
  }

  @override
  String get depositHint =>
      'Nota: los plazos son tus propios datos. La app solo te los recuerda y no ofrece asesoramiento jurídico.';

  @override
  String depositLinkedDocs(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Documentos vinculados: $countString';
  }

  @override
  String get depositLinkedDocsHeader =>
      'Documentos vinculados de la caja fuerte';

  @override
  String get depositMemoTitle => 'Apunte de fianza';

  @override
  String get depositNextDeadline => 'Próximo plazo';

  @override
  String get depositNoVaultDocs =>
      'No hay documentos en la caja fuerte. Crea primero, p. ej., el recibo de la fianza en la caja fuerte.';

  @override
  String get depositNotSet => 'no fijado';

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
      other: 'vencido desde hace $daysString días',
      one: 'vencido desde hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get depositPaidAmountLabel => 'Importe pagado (opcional)';

  @override
  String depositPaymentLine(String status) {
    return 'Pago: $status';
  }

  @override
  String get depositPaymentOpen => 'pendiente';

  @override
  String get depositPaymentPaid => 'pagado por completo';

  @override
  String get depositPaymentPartial => 'pagado parcialmente';

  @override
  String get depositPaymentStatusLabel => 'Estado del pago';

  @override
  String get depositRemoveDeadline => 'Quitar plazo';

  @override
  String get depositReturnDueLabel =>
      'Fecha límite de devolución (dato propio)';

  @override
  String depositReturnDueLine(String date) {
    return 'Devolución hasta el: $date';
  }

  @override
  String depositReturnLine(String status) {
    return 'Devolución: $status';
  }

  @override
  String get depositReturnOpen => 'pendiente';

  @override
  String get depositReturnPartial => 'devuelta parcialmente';

  @override
  String get depositReturnReturned => 'devuelta por completo';

  @override
  String get depositReturnStatusLabel => 'Estado de la devolución';

  @override
  String get depositReturnWithheld => 'retenida';

  @override
  String get depositReturnedAmountLabel => 'Importe devuelto (opcional)';

  @override
  String get depositSaved => 'Fianza guardada.';

  @override
  String depositTileTitle(String amount) {
    return 'Fianza: $amount';
  }

  @override
  String get depositTitle => 'Caja de la fianza';

  @override
  String get depositUtilitiesDueLabel =>
      'Fecha límite de la liquidación de gastos adicionales (dato propio)';

  @override
  String depositUtilitiesDueLine(String date) {
    return 'Liquidación de gastos adicionales hasta el: $date';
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
      other: '$countString líneas',
      one: '1 línea',
    );
    return '$_temp0';
  }

  @override
  String get diffValueSelected => 'seleccionado';

  @override
  String get diffValueYes => 'Sí';

  @override
  String get docAddTitle => 'Añadir documento';

  @override
  String get docAddedLabel => 'Añadido';

  @override
  String get docCategory => 'Categoría';

  @override
  String get docContractEndLabel => 'Fin del contrato / fecha de vencimiento';

  @override
  String docDeleteMessage(String title) {
    return 'El documento «$title» y su archivo se eliminarán de la caja fuerte.';
  }

  @override
  String get docDeleteTitle => '¿Eliminar el documento?';

  @override
  String get docDocxSaved => 'Documento guardado.';

  @override
  String get docDocxTextLevelText =>
      'El texto modificado adopta el formato de la primera sección del párrafo (run). Las tablas y las imágenes se conservan sin cambios, pero no son editables. Antes de guardar, la app comprueba el resultado leyéndolo de nuevo.';

  @override
  String get docDocxTextLevelTitle => 'Nivel de texto del documento de Word';

  @override
  String get docDocxViewSubtitle =>
      'Se muestran los párrafos del documento. Con «Editar texto» (símbolo de lápiz arriba) puedes cambiar los textos de los párrafos; las tablas y las imágenes se conservan sin cambios, pero no son editables.';

  @override
  String get docDocxViewTitle => 'Vista de texto del documento de Word';

  @override
  String get docEditImage => 'Editar imagen';

  @override
  String get docEditInEditorTooltip => 'Editar en el editor';

  @override
  String get docEditMetadataTooltip => 'Editar metadatos';

  @override
  String get docEditText => 'Editar texto';

  @override
  String get docEditWordText => 'Editar texto de Word';

  @override
  String get docEmptyDocument => '(Documento vacío)';

  @override
  String get docEmptyParagraphHint =>
      'Párrafo vacío: aquí se puede insertar texto';

  @override
  String get docExportAsDocx => 'Exportar como DOCX';

  @override
  String get docExportAsMarkdown => 'Exportar como Markdown';

  @override
  String get docExportAsPdf => 'Exportar como PDF';

  @override
  String get docExportCancelled => 'Exportación cancelada.';

  @override
  String get docExportOperation => 'Exportación';

  @override
  String docExportSaved(String fileName) {
    return 'Exportación guardada: $fileName';
  }

  @override
  String docExportShared(String fileName) {
    return 'La exportación se compartirá: $fileName';
  }

  @override
  String get docExportTooltip => 'Exportar';

  @override
  String get docFallbackTitle => 'Documento';

  @override
  String get docFileLoadFailed => 'No se ha podido cargar el archivo';

  @override
  String get docFileReplaced => 'Archivo sustituido';

  @override
  String docFileReplacedWithSize(String size) {
    return 'Archivo sustituido: $size';
  }

  @override
  String get docFileSaved => 'Archivo guardado.';

  @override
  String get docGuaranteeHint =>
      'Nota: la fecha de garantía legal es tu propio dato/estimación. La app no conoce la situación jurídica de tu caso concreto: no es asesoramiento jurídico ni un plazo comprobado.';

  @override
  String get docGuaranteeUntilLabel =>
      'La garantía legal termina el (dato propio)';

  @override
  String get docImageCannotShow => 'La imagen no puede mostrarse';

  @override
  String get docImageFallbackTitle => 'Imagen';

  @override
  String get docImageMissing => 'Falta la imagen en la carpeta de la app';

  @override
  String get docImageNotLoaded =>
      'Esta imagen no se carga (no hay imágenes de red en la app).';

  @override
  String get docImportAnyFile =>
      'Importar cualquier archivo (solo guardar/compartir)';

  @override
  String get docImportFileLabel => 'Importar archivo (PDF/imagen/texto/DOCX)';

  @override
  String get docInvalidUtf8Edit =>
      'El archivo no es un archivo de texto UTF-8 válido y no puede editarse.';

  @override
  String get docInvalidUtf8View =>
      'El archivo no es un archivo de texto UTF-8 válido y no puede mostrarse.';

  @override
  String get docLinkCreateAction => 'Vincular';

  @override
  String get docLinkCreateTitle => 'Crear vínculo';

  @override
  String get docLinkDeleteMessage =>
      'El vínculo se quitará. Los documentos en sí permanecerán en la caja fuerte.';

  @override
  String get docLinkDeleteTitle => '¿Eliminar el vínculo?';

  @override
  String get docLinkDeleteTooltip => 'Eliminar vínculo';

  @override
  String get docLinkDeletedDocument => 'Documento eliminado';

  @override
  String get docLinkFab => 'Vínculo';

  @override
  String get docLinkKindLabel => 'Tipo';

  @override
  String get docLinkLabelHint => 'p. ej., anexo n.º 2';

  @override
  String get docLinkLabelOptional => 'Denominación (opcional)';

  @override
  String get docLinkLoadFailed => 'No se han podido cargar los vínculos';

  @override
  String get docLinkNoSecondDocument =>
      'Aún no hay un segundo documento en la caja fuerte con el que vincular este documento.';

  @override
  String get docLinkRelationCancellation => 'Rescisión';

  @override
  String get docLinkRelationInvoice => 'Factura';

  @override
  String get docLinkRelationRelated => 'Otra relación';

  @override
  String get docLinkRelationSupplement => 'Anexo / suplemento';

  @override
  String get docLinkTargetLabel => 'Remite al documento';

  @override
  String get docLinksEmpty =>
      'Aún no hay vínculos.\nVincula este documento, p. ej., con su anexo, la rescisión correspondiente o una factura.';

  @override
  String get docLinksIncoming => 'Recibe referencias de';

  @override
  String get docLinksIntro =>
      'El árbol muestra qué documentos están relacionados: p. ej., contrato, anexo, rescisión y factura.';

  @override
  String get docLinksNotOpened =>
      'Los enlaces no se abren: la app funciona por completo sin conexión.';

  @override
  String get docLinksOutgoing => 'Remite a';

  @override
  String get docLinksTitle => 'Árbol de contratos';

  @override
  String get docLinksTooltip => 'Árbol de contratos (vínculos)';

  @override
  String get docLoadFailed => 'No se ha podido cargar el documento';

  @override
  String get docMimeTypeLabel => 'Tipo de archivo';

  @override
  String get docModifiedLabel => 'Última modificación';

  @override
  String get docNextPage => 'Página siguiente';

  @override
  String get docNoChanges => 'Sin cambios.';

  @override
  String get docNoPreviewSubtitle =>
      'El archivo está guardado en la caja fuerte (con hash y tamaño) y puede compartirse o abrirse en otra app mediante el menú Compartir.';

  @override
  String get docNoPreviewTitle =>
      'No hay vista previa para este tipo de archivo';

  @override
  String get docNotFound => 'Documento no encontrado.';

  @override
  String docNoticeDeadlineLine(String contractEnd, String deadline) {
    return 'Rescisión a más tardar el: $deadline (fin del contrato: $contractEnd)';
  }

  @override
  String get docNoticePeriodHelper =>
      'Antes del fin del contrato, en la unidad elegida.';

  @override
  String get docNoticePeriodLabel => 'Plazo de preaviso';

  @override
  String get docOcrHelper =>
      'Pega aquí el texto del documento para que la búsqueda de texto completo lo encuentre. El reconocimiento automático de texto (OCR) llegará en una versión posterior: necesita un modelo incluido, porque la app no usa internet para estas funciones.';

  @override
  String get docOcrLabel => 'Texto reconocido (opcional)';

  @override
  String get docOpenInRichEditorTooltip =>
      'Abrir en el editor de texto enriquecido';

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
  String get docPageRenderFailed => 'La página no ha podido renderizarse';

  @override
  String docParagraphLabel(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Párrafo $indexString';
  }

  @override
  String get docPrevPage => 'Página anterior';

  @override
  String get docPreview => 'Vista previa';

  @override
  String get docRawText => 'Texto sin formato';

  @override
  String get docReminderActivate => 'Activar recordatorio';

  @override
  String get docReminderSubtitle =>
      'Notificación local antes del plazo (por defecto, 14 y 3 días antes, modificable en los ajustes). Con los mismos adelantos vale también para la fecha de garantía comercial y de garantía legal.';

  @override
  String get docRichReadError =>
      'No se ha podido leer el documento de texto enriquecido.';

  @override
  String get docShareOpenOtherApp => 'Compartir / abrir en otra app';

  @override
  String get docShow => 'Mostrar';

  @override
  String docSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get docSizeLabel => 'Tamaño';

  @override
  String get docStatusActive => 'Activo';

  @override
  String get docStatusArchived => 'Archivado';

  @override
  String get docStatusCancelled => 'Rescindido';

  @override
  String get docStatusHelper =>
      'Los documentos rescindidos y archivados ya no activan recordatorios.';

  @override
  String get docTableAddColumn => 'Columna';

  @override
  String get docTableAddRow => 'Fila';

  @override
  String get docTableApply => 'Aplicar';

  @override
  String get docTableCellHint => 'Celda';

  @override
  String get docTableEditTitle => 'Editar tabla';

  @override
  String get docTableFirstRowHeader => 'La primera fila es la fila de cabecera';

  @override
  String get docTableHeaderHint => 'Cabecera';

  @override
  String docTableRemoveColumn(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Quitar la columna $indexString';
  }

  @override
  String docTableRemoveRow(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Quitar la fila $indexString';
  }

  @override
  String get docTextHint => 'Texto del documento';

  @override
  String get docTitleLabel => 'Título *';

  @override
  String get docTitlePlain => 'Título';

  @override
  String get docUnknown => 'desconocido';

  @override
  String get docWarrantyUntilLabel => 'La garantía termina el';

  @override
  String get done => 'Hecho';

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
    return '$_temp0 · Siempre se adopta y exporta el texto completo.';
  }

  @override
  String get editorConvertNote =>
      'El texto se adopta por completo y se guarda como un nuevo documento de texto enriquecido: el original permanece sin cambios.';

  @override
  String get editorDiscard => 'Descartar';

  @override
  String get editorDiscardBody =>
      'El documento se ha modificado, pero no se ha guardado.';

  @override
  String get editorDiscardTitle => '¿Descartar los cambios?';

  @override
  String get editorEditDocument => 'Editar documento';

  @override
  String get editorEditTable => 'Editar tabla';

  @override
  String get editorExportDocx => 'Exportar como DOCX';

  @override
  String get editorExportMarkdown => 'Exportar como Markdown';

  @override
  String get editorExportOp => 'Exportación';

  @override
  String get editorExportPdf => 'Exportar como PDF';

  @override
  String editorExportSaved(String fileName) {
    return 'Exportación guardada: $fileName';
  }

  @override
  String editorExportShared(String fileName) {
    return 'La exportación se compartirá: $fileName';
  }

  @override
  String get editorExportTooltip => 'Exportar';

  @override
  String get editorFontHuge => 'Muy grande';

  @override
  String get editorFontLarge => 'Grande';

  @override
  String get editorFontMonospace => 'Monoespaciada';

  @override
  String get editorFontSerif => 'Serif';

  @override
  String get editorFontSmall => 'Pequeña';

  @override
  String get editorImageMissing => 'Falta la imagen en la carpeta de la app';

  @override
  String get editorImageNotDisplayable => 'La imagen no puede mostrarse';

  @override
  String get editorImageUnreadable => 'No se ha podido leer la imagen';

  @override
  String get editorInsertImage => 'Insertar imagen';

  @override
  String get editorInsertTable => 'Insertar tabla';

  @override
  String get editorKeepEditing => 'Seguir editando';

  @override
  String get editorLinksOffline =>
      'Los enlaces no se abren: la app funciona por completo sin conexión.';

  @override
  String get editorLoadFailed => 'No se ha podido cargar el documento';

  @override
  String get editorNewDocument => 'Nuevo documento';

  @override
  String get editorNotRichText =>
      'Este documento no es un documento de texto enriquecido o se ha eliminado.';

  @override
  String get editorNotUtf8 =>
      'El archivo no es un archivo de texto UTF-8 válido y no puede convertirse.';

  @override
  String get editorOpenInEditor => 'Abrir en el editor';

  @override
  String get editorPlaceholder => 'Escribir texto …';

  @override
  String get editorSaved => 'Documento guardado.';

  @override
  String get editorSaving => 'Guardando …';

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

    return 'Tabla $rowsString×$colsString';
  }

  @override
  String get editorTableUnreadable => 'No se ha podido leer la tabla';

  @override
  String get editorTitleLabel => 'Título';

  @override
  String get emergencyAllergiesLabel => 'Alergias / intolerancias';

  @override
  String get emergencyBloodTypeLabel => 'Grupo sanguíneo';

  @override
  String get emergencyContact1Label =>
      'Contacto de emergencia 1 (nombre, teléfono)';

  @override
  String get emergencyContact2Label =>
      'Contacto de emergencia 2 (nombre, teléfono)';

  @override
  String get emergencyContactsOnlySubject =>
      'Tarjeta de emergencia — Solo contactos de emergencia';

  @override
  String get emergencyContactsOnlyText =>
      'Crea una tarjeta reducida para compartir que contiene exclusivamente el nombre y los dos contactos de emergencia: sin grupo sanguíneo, sin medicamentos, sin datos del seguro.';

  @override
  String get emergencyContactsOnlyTitle =>
      'Exportación: solo contactos de emergencia';

  @override
  String get emergencyInsuranceLabel => 'Seguro de enfermedad';

  @override
  String get emergencyMedicationsLabel => 'Medicamentos';

  @override
  String get emergencyNameLabel => 'Nombre';

  @override
  String get emergencyNotesLabel => 'Otras indicaciones';

  @override
  String get emergencyPdfPreviewTab => 'Vista previa del PDF';

  @override
  String get emergencyPolicyNumberLabel => 'Número de asegurado';

  @override
  String get emergencySaved => 'Tarjeta de emergencia guardada.';

  @override
  String get emergencySensitiveText =>
      'La tarjeta de emergencia contiene datos de salud. Permanece en el dispositivo: comparte el PDF solo conscientemente con personas de confianza.';

  @override
  String get emergencySensitiveTitle => 'Datos sensibles';

  @override
  String get emergencyShareContactsOnly =>
      'Compartir solo los contactos de emergencia como PDF';

  @override
  String get emergencySharePdfTooltip => 'Compartir PDF';

  @override
  String get emergencyTitle => 'Tarjeta de emergencia';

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

    return 'La copia de seguridad procede de una versión más reciente de la app (esquema $backupVersionString, compatible: $supportedVersionString). Actualiza primero la app.';
  }

  @override
  String get errCropEmpty => 'El área de recorte está vacía.';

  @override
  String get errDocxInvalidZip =>
      'El archivo no es un DOCX válido (ZIP dañado).';

  @override
  String errDocxMissingEntry(String entry) {
    return 'El archivo no es un DOCX válido (falta $entry).';
  }

  @override
  String errDocxParagraphMissing(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'El párrafo $indexString no existe ($totalString párrafos).';
  }

  @override
  String get errDocxUnreadable => 'No se ha podido leer el documento DOCX.';

  @override
  String get errDocxValidationCountChanged =>
      'Validación fallida: el número de párrafos ha cambiado.';

  @override
  String errDocxValidationParagraph(int index) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);

    return 'Validación fallida: el párrafo $indexString no se escribió correctamente.';
  }

  @override
  String get errElementOutsidePage => 'Un elemento está fuera de la página.';

  @override
  String get errElementSizeInvalid => 'Un elemento no tiene un tamaño válido.';

  @override
  String get errFontSizePositive => 'El tamaño de fuente debe ser mayor que 0.';

  @override
  String get errHandoverNotSigned => 'Esta entrega no está firmada.';

  @override
  String get errImageAspectInvalid =>
      'La relación de aspecto de la imagen no es válida.';

  @override
  String get errImageUnreadable =>
      'No se ha podido leer la imagen (formato desconocido o dañado).';

  @override
  String errIntegrityCheckFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Comprobación de integridad fallida: $countString foto(s) no coinciden con el hash guardado. El acta no se firmará.';
  }

  @override
  String get errLinkCycle =>
      'Este vínculo crearía un círculo en el árbol de contratos y, por tanto, se rechaza.';

  @override
  String get errLinkDocumentsMissing =>
      'Ambos documentos del vínculo deben estar en la caja fuerte.';

  @override
  String get errLinkDuplicate => 'Este vínculo ya existe.';

  @override
  String get errLinkSelfReference =>
      'Un documento no puede referirse a sí mismo.';

  @override
  String get errLinkUnknownRelation => 'Tipo de vínculo desconocido.';

  @override
  String get errMergeMinTwo => 'Para combinar se necesitan al menos 2 PDF.';

  @override
  String get errNoPagesToMerge => 'No hay páginas para combinar.';

  @override
  String get errNoRedactAreas => 'No se han indicado áreas de tachado.';

  @override
  String get errPageSizeInvalid => 'El tamaño de página no es válido.';

  @override
  String get errPasswordTooShort =>
      'La contraseña debe tener al menos 10 caracteres.';

  @override
  String get errSelectArea => 'Selecciona al menos un área.';

  @override
  String get errSelectObjects => 'Selecciona al menos un objeto.';

  @override
  String get errSignatureNameRequired => 'Introduce un nombre para la firma.';

  @override
  String get errVaultAuth => 'Contraseña incorrecta o archivo dañado.';

  @override
  String get errVaultChecksumMismatch =>
      'La suma de comprobación del contenido de la copia no coincide.';

  @override
  String get errVaultContentDamaged =>
      'El contenido de la copia de seguridad está dañado.';

  @override
  String get errVaultFileTooShort =>
      'El archivo es demasiado corto para una copia .utvault.';

  @override
  String get errVaultHeaderDamaged =>
      'La cabecera de la copia de seguridad está dañada.';

  @override
  String get errVaultInvalidFile => 'No es un archivo .utvault válido.';

  @override
  String errVaultUnknownFormatVersion(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Versión de formato desconocida $versionString.';
  }

  @override
  String errVaultUnknownKdf(String kdfType) {
    return 'Procedimiento KDF desconocido: $kdfType';
  }

  @override
  String get galleryAreaCareer => 'Profesión y candidaturas';

  @override
  String get galleryAreaHousing => 'Vivienda y entrega';

  @override
  String get galleryAreaLegal => 'Derecho y poderes';

  @override
  String get galleryAreaMoney => 'Dinero y negocios';

  @override
  String get galleryAreaMoving => 'Mudanza';

  @override
  String get galleryAreaOther => 'Otros';

  @override
  String get galleryAreaPrivate => 'Privado y celebraciones';

  @override
  String get galleryAreaTerminations => 'Rescisiones';

  @override
  String get galleryAreaWork => 'Trabajo y organización';

  @override
  String galleryDeleteDocumentMessage(String title) {
    return '«$title» se eliminará. Un PDF ya guardado en la caja fuerte se conservará allí.';
  }

  @override
  String get galleryDeleteDocumentTitle => '¿Eliminar el documento?';

  @override
  String get galleryDeleteDocumentTooltip => 'Eliminar documento';

  @override
  String get galleryDeleteDraftTitle => '¿Eliminar el borrador?';

  @override
  String get galleryDeleteDraftTooltip => 'Eliminar borrador';

  @override
  String galleryDeletePackageMessage(String title) {
    return '«$title» se quitará. Los borradores guardados se conservan, pero ya no podrán abrirse sin el paquete.';
  }

  @override
  String get galleryDeletePackageTitle => '¿Eliminar el paquete?';

  @override
  String get galleryDeletePackageTooltip => 'Eliminar el paquete importado';

  @override
  String galleryDesignCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString diseños',
      one: '1 diseño',
    );
    return '$_temp0';
  }

  @override
  String galleryDocSubtitle(String designName, String templateTitle) {
    return '$templateTitle · Diseño: $designName';
  }

  @override
  String get galleryDocumentDeleted => 'Documento eliminado.';

  @override
  String get galleryHtmlTemplate => 'Plantilla HTML';

  @override
  String get galleryHtmlVaultSuffix => ' · PDF en la caja fuerte';

  @override
  String get galleryImportRejected => 'Importación rechazada';

  @override
  String galleryImportSuccess(String title) {
    return 'Plantilla «$title» importada y comprobada.';
  }

  @override
  String get galleryImportZip =>
      'Importar un paquete de plantillas propio (ZIP)';

  @override
  String get galleryImportedPackage => 'Paquete importado';

  @override
  String get galleryInVaultSuffix => ' · guardado en la caja fuerte';

  @override
  String get galleryIntro =>
      'Primero elige un diseño y luego rellena el formulario: después, el texto podrá editarse libremente. Todo permanece sin conexión en este dispositivo. Las entradas con distintivo HTML son plantillas del motor HTML local (formulario, edición directa y modo de impresión en blanco y negro).';

  @override
  String get galleryLoadError => 'Error al cargar';

  @override
  String get galleryLoadFailed => 'No se han podido cargar las plantillas';

  @override
  String get galleryMyDocuments => 'Mis documentos';

  @override
  String get galleryMyHtmlDrafts => 'Mis borradores HTML';

  @override
  String get galleryNoDocuments =>
      'Aún no hay documentos. Elige arriba una plantilla para crear el primero.';

  @override
  String get galleryTitle => 'Plantillas y diseños';

  @override
  String get handoverAddressLabel => 'Dirección de la vivienda *';

  @override
  String get handoverAddressRequired => 'Introduce la dirección';

  @override
  String get handoverClose => 'Cerrar';

  @override
  String get handoverCompareBanner =>
      'El informe compara las habitaciones y los desperfectos de la entrada con esta salida y liquida los costes de reparación de los desperfectos nuevos contra la fianza (registro, área Fianza).';

  @override
  String get handoverCompareFailed => 'La comparación ha fallado';

  @override
  String get handoverCompareNoMoveIn =>
      'Para esta entrega de salida no se ha encontrado ninguna entrega de entrada (misma mudanza o misma dirección). Registra primero la entrega de entrada.';

  @override
  String get handoverCompareSubtitle =>
      'Comparar entrada con salida, liquidar los costes de reparación contra la fianza (PDF)';

  @override
  String get handoverCompareTitle => 'Comparación + fianza';

  @override
  String get handoverDateLabel => 'Fecha de la entrega';

  @override
  String handoverDeleteMessage(String address) {
    return 'La entrega «$address» se eliminará definitivamente con todas las habitaciones, desperfectos, fotos, lecturas de contadores y llaves. Esto no se puede deshacer.';
  }

  @override
  String get handoverDeleteTitle => '¿Eliminar la entrega?';

  @override
  String get handoverDepositSubtitle =>
      'Importe, estado de pago/devolución, plazos propios y documentos vinculados';

  @override
  String get handoverDeviationsText =>
      'Estos componentes ya no coinciden con el estado en el momento de la firma. Toca un componente para saltar a su lugar:';

  @override
  String get handoverDeviationsTitle => 'Divergencia encontrada';

  @override
  String get handoverEditTitle => 'Editar entrega';

  @override
  String handoverHashChanges(String hash) {
    return 'Hash: $hash\nLos cambios solo son posibles como nueva versión.';
  }

  @override
  String get handoverKeysSubtitle =>
      'Tipo, cantidad, rotulación, entregada sí/no';

  @override
  String get handoverLandlordLabel => 'Arrendador/a';

  @override
  String get handoverLandlordSubtitle =>
      'Confirmación unilateral para el registro en el ayuntamiento (Bürgeramt), prerrellenada con los datos del acta (PDF)';

  @override
  String get handoverLandlordTitle =>
      'Confirmación de residencia del arrendador';

  @override
  String get handoverLedgerSubtitle =>
      'Registro local: sin cuenta, sin IBAN necesario';

  @override
  String get handoverLedgerTitle => 'Fianza y alquiler';

  @override
  String get handoverListEmpty =>
      'Aún no hay ninguna entrega.\nCrea tu primera entrega: las habitaciones, los contadores y las llaves se registran paso a paso.';

  @override
  String get handoverListTitle => 'Entregas';

  @override
  String get handoverLockedText =>
      'Esta entrega ya no puede modificarse. Para correcciones, crea una nueva versión.';

  @override
  String get handoverMeterCourseSubtitle =>
      'Lecturas por contador en todas las entregas, con diferencias de consumo y curva';

  @override
  String get handoverMetersSubtitle =>
      'Electricidad, gas, agua, calefacción, con comprobación de plausibilidad';

  @override
  String get handoverMoveIn => 'Entrada';

  @override
  String get handoverMoveOut => 'Salida';

  @override
  String get handoverNew => 'Entrega';

  @override
  String get handoverNewTitle => 'Nueva entrega';

  @override
  String get handoverNewVersionSubtitle =>
      'Copia todo el contenido en una entrega nueva y editable; la versión antigua permanece sin cambios.';

  @override
  String get handoverNewVersionTitle => 'Crear nueva versión';

  @override
  String get handoverNoAddress => '(sin dirección)';

  @override
  String get handoverNoHandoverYet => 'Aún no hay ninguna entrega.';

  @override
  String get handoverNoPreset => 'Sin preajuste: habitaciones estándar';

  @override
  String get handoverNotFound => 'Entrega no encontrada.';

  @override
  String get handoverNotesLabel => 'Observaciones';

  @override
  String get handoverOpenHtmlTemplate =>
      'Abrir como plantilla HTML (con exportación en B/N)';

  @override
  String get handoverOpenStatus => 'abierta';

  @override
  String handoverPdfIntegrityWarning(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Atención: $countString fotos no coinciden con el hash guardado o faltan.',
      one: 'Atención: 1 foto no coincide con el hash guardado o falta.',
    );
    return '$_temp0 El acta no puede considerarse inalterada así.';
  }

  @override
  String get handoverPdfLockedNote =>
      'Esta entrega está firmada y bloqueada. La plantilla crea un documento nuevo; el original permanece sin cambios.';

  @override
  String get handoverPdfRecheck => 'Volver a comprobar';

  @override
  String get handoverPdfSubtitle =>
      'Crear, comprobar y compartir (con cadena de hashes)';

  @override
  String handoverPdfTemplateTitle(String address) {
    return 'Acta de entrega – $address';
  }

  @override
  String get handoverPdfTitle => 'PDF del acta';

  @override
  String get handoverPdfUnsignedBanner =>
      'Esta entrega aún no está firmada. El PDF muestra «no firmado» y ninguna cadena de hashes.';

  @override
  String get handoverPresetAdd => 'Preajuste';

  @override
  String get handoverPresetChooseHandover => 'Elegir entrega';

  @override
  String get handoverPresetCreate => 'Crear';

  @override
  String get handoverPresetCreateTitle => 'Crear preajuste';

  @override
  String handoverPresetCreated(String name) {
    return 'Preajuste «$name» creado.';
  }

  @override
  String get handoverPresetDefaultName => 'Preajuste';

  @override
  String handoverPresetDeleteMessage(String name) {
    return 'El preajuste «$name» se eliminará. Las entregas ya creadas permanecerán sin cambios.';
  }

  @override
  String get handoverPresetDeleteTitle => '¿Eliminar el preajuste?';

  @override
  String get handoverPresetEditTitle => 'Editar preajuste';

  @override
  String get handoverPresetFromHandover => 'Crear desde una entrega';

  @override
  String get handoverPresetFromSubtitle =>
      'Adoptar las habitaciones y los contadores de una entrega';

  @override
  String get handoverPresetHelper =>
      'Prerrellena las habitaciones y los contadores de la nueva entrega';

  @override
  String get handoverPresetLabel => 'Preajuste de vivienda (opcional)';

  @override
  String get handoverPresetManual => 'Crear manualmente';

  @override
  String get handoverPresetManualSubtitle => 'Introducir nombre y habitaciones';

  @override
  String get handoverPresetMetersKept =>
      'Los contadores del preajuste se conservan. Los contadores se cambian más fácilmente mediante «Crear desde una entrega».';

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
    return 'Preajuste: $address';
  }

  @override
  String get handoverPresetNameLabel => 'Nombre del preajuste';

  @override
  String get handoverPresetNameRequired => 'Introduce un nombre.';

  @override
  String get handoverPresetNameStarLabel => 'Nombre *';

  @override
  String get handoverPresetNameTitle => 'Nombrar el preajuste';

  @override
  String get handoverPresetRoomsHint => 'Cocina\nBaño\nPasillo';

  @override
  String get handoverPresetRoomsLabel => 'Habitaciones (una por línea)';

  @override
  String handoverPresetRoomsLine(int count, String rooms) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString habitaciones',
      one: '1 habitación',
    );
    return '$_temp0: $rooms';
  }

  @override
  String get handoverPresetsEmpty =>
      'Aún no hay preajustes.\nCrea un preajuste o crea uno desde una entrega existente: las entregas nuevas se prerrellenarán con él con un toque.';

  @override
  String get handoverPresetsTitle => 'Preajustes de vivienda';

  @override
  String get handoverRoomsSubtitle =>
      'Revisar habitación por habitación, registrar desperfectos con fotos';

  @override
  String get handoverSaving => 'Guardando …';

  @override
  String get handoverSignedLocked => 'Firmada y bloqueada';

  @override
  String get handoverSignedStatus => 'firmada';

  @override
  String get handoverTenantLabel => 'Inquilino/a';

  @override
  String handoverTenantLine(String landlord, String tenant) {
    return 'Inquilino/a: $tenant · Arrendador/a: $landlord';
  }

  @override
  String get handoverTimelineSubtitle =>
      'Historial probatorio de todos los desperfectos de esta vivienda entre la entrada y la salida';

  @override
  String get handoverTitle => 'Entrega';

  @override
  String get handoverVerifyMismatchLegacy =>
      'Divergencia encontrada: los datos guardados ya no coinciden con el hash del acta. Para esta entrega no hay hashes de componentes (datos antiguos), por lo que no se puede determinar el lugar con más precisión.';

  @override
  String get handoverVerifyOperation => 'Comprobación';

  @override
  String get handoverVerifySubtitle =>
      'Recalcular y comparar la cadena de hashes y los hashes de las fotos';

  @override
  String get handoverVerifySuccess =>
      'Comprobación correcta: la cadena de hashes coincide.';

  @override
  String get handoverVerifyTitle => 'Comprobar el acta';

  @override
  String get healthAuditFailedFallback =>
      'No se ha podido ejecutar la auditoría.';

  @override
  String get healthDeleteAction => 'Eliminar …';

  @override
  String healthDeleteOrphansIntro(int count, String listed) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString archivo(s) sin entrada en la base de datos se eliminarán definitivamente:\n\n$listed';
  }

  @override
  String get healthDeleteOrphansIrreversible =>
      '\n\nEsto no se puede deshacer.';

  @override
  String healthDeleteOrphansMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '\n… y $countString más';
  }

  @override
  String get healthDeleteOrphansSubtitle =>
      'Enumera antes los archivos y solo los elimina tras tu confirmación expresa en el diálogo.';

  @override
  String get healthDeleteOrphansTitle => '¿Eliminar archivos huérfanos?';

  @override
  String healthDeleteOrphansTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Eliminar archivos huérfanos ($countString)';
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
      other: '$countString archivos huérfanos eliminados.',
      one: '1 archivo huérfano eliminado.',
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

    return '$deletedString eliminados, $failedString no se han podido eliminar.';
  }

  @override
  String get healthNoResult => 'No hay resultado de auditoría disponible.';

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

    return '$okString OK · $warningsString aviso(s) · $errorsString errores. La auditoría es de solo lectura y no cambia nada.';
  }

  @override
  String healthOverallTitle(String label) {
    return 'Resultado global: $label';
  }

  @override
  String get healthRepairNote =>
      'Solo mediante tu acción expresa: la auditoría en sí no repara ni elimina nada.';

  @override
  String get healthRepairSection => 'Acciones de reparación';

  @override
  String get healthRerunTooltip => 'Volver a ejecutar la auditoría';

  @override
  String get healthRescheduleAction => 'Reprogramar';

  @override
  String get healthRescheduleFailedFallback =>
      'No se han podido reprogramar los recordatorios. Inténtalo de nuevo.';

  @override
  String get healthRescheduleSubtitle =>
      'Reprograma todos los recordatorios a partir del inventario actual de datos (ReminderSync.rescheduleAll).';

  @override
  String get healthRescheduleSuccess =>
      'Los recordatorios se han reprogramado. Nota: los errores del complemento de notificaciones los registra internamente la sincronización de recordatorios y no se transmiten como excepción, por lo que un error silencioso del complemento no puede mostrarse aquí individualmente.';

  @override
  String get healthRescheduleTitle => 'Reprogramar recordatorios';

  @override
  String get healthStatusOk => 'OK';

  @override
  String get healthStatusWarning => 'Aviso';

  @override
  String get healthTitle => 'Auditoría de salud y protección';

  @override
  String get htmlAddRow => 'Añadir fila';

  @override
  String get htmlBack => 'Atrás';

  @override
  String get htmlBlockDivider => 'Línea divisoria';

  @override
  String htmlBlockHeading(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'Encabezado $levelString';
  }

  @override
  String get htmlBlockList => 'Lista';

  @override
  String get htmlBlockNotEditable =>
      'Este tipo de bloque se mantiene en el formulario y aquí solo puede moverse o eliminarse.';

  @override
  String get htmlBlockPageBreak => 'Salto de página';

  @override
  String get htmlBlockParagraph => 'Párrafo';

  @override
  String get htmlBlockSignature => 'Firma';

  @override
  String get htmlBlockTable => 'Tabla';

  @override
  String get htmlBlocksStale =>
      'El formulario ha cambiado. Los bloques de abajo aún son el estado anterior.';

  @override
  String get htmlBwDescription =>
      'Blanco y negro estricto: texto en negro puro, superficies blancas (cabeceras de tabla en gris claro), líneas negras, para una impresión limpia y para rellenar a mano.';

  @override
  String get htmlBwMode => 'Blanco y negro (impresión)';

  @override
  String get htmlChangeKindChanged => 'modificado';

  @override
  String get htmlChangeKindNew => 'nuevo';

  @override
  String get htmlChangeKindRemoved => 'eliminado';

  @override
  String get htmlClose => 'Cerrar';

  @override
  String get htmlColorDescription =>
      'Vista previa en color como en el diseño de la plantilla. Para impresiones en impresoras B/N merece la pena el modo en blanco y negro.';

  @override
  String get htmlColorMode => 'Color';

  @override
  String htmlColumnLabel(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Columna $numberString';
  }

  @override
  String get htmlCompleteTitle => 'Completa aún lo siguiente';

  @override
  String get htmlCreate => 'Crear';

  @override
  String get htmlDateFormatHint => 'DD.MM.AAAA';

  @override
  String get htmlDeleteBlock => 'Eliminar bloque';

  @override
  String get htmlDeleteRow => 'Eliminar fila';

  @override
  String htmlDiffBlockLine(String kind, String text) {
    return '• Bloque de texto $kind: $text';
  }

  @override
  String htmlDiffFieldLine(String after, String before, String label) {
    return '• $label: $before → $after';
  }

  @override
  String htmlDiffIntro(String lines) {
    return 'Este borrador difiere de la plantilla vacía:\n\n$lines';
  }

  @override
  String get htmlDiffTitle => 'Cambios respecto a la plantilla';

  @override
  String get htmlDirectHint =>
      'Toca un bloque para cambiar su texto. Los encabezados pueden convertirse en párrafos y viceversa; los bloques pueden moverse, eliminarse e insertarse de nuevo.';

  @override
  String get htmlDocumentTitleLabel => 'Título del documento';

  @override
  String get htmlDraftNotFound => 'Este borrador no se ha encontrado.';

  @override
  String get htmlDraftSaved => 'Borrador guardado.';

  @override
  String get htmlEditListTitle => 'Editar lista';

  @override
  String htmlEditRowTitle(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Editar la fila $numberString';
  }

  @override
  String get htmlEditTableTitle => 'Editar tabla';

  @override
  String get htmlEditTextTitle => 'Editar texto';

  @override
  String get htmlExportAnyway => 'Exportar de todos modos';

  @override
  String get htmlInsertBlock => 'Insertar bloque';

  @override
  String get htmlKindLabel => 'Tipo';

  @override
  String get htmlLegalHint =>
      'Ayuda de redacción de esta app: no es asesoramiento jurídico. Los plazos y los requisitos formales se derivan del contrato y de la ley.';

  @override
  String get htmlListHint => 'Un punto por línea';

  @override
  String htmlLoadFailed(String error) {
    return 'No se ha podido cargar la plantilla.\n$error';
  }

  @override
  String get htmlMenuExport => 'Exportar PDF (SAF)';

  @override
  String get htmlMenuPortfolio => 'Crear carpeta de candidatura';

  @override
  String get htmlMenuPreview => 'Vista previa del PDF';

  @override
  String get htmlMenuShare => 'Compartir PDF';

  @override
  String get htmlMenuVault => 'Guardar el PDF en la caja fuerte';

  @override
  String get htmlModeDesign => 'Diseño y B/N';

  @override
  String get htmlModeDirect => 'Directo';

  @override
  String get htmlModeForm => 'Formulario';

  @override
  String get htmlMoveDown => 'Hacia abajo';

  @override
  String get htmlMoveUp => 'Hacia arriba';

  @override
  String get htmlNewHeading => 'Nuevo encabezado';

  @override
  String get htmlNewParagraph => 'Nuevo párrafo';

  @override
  String get htmlNoRows => 'Aún no hay filas.';

  @override
  String get htmlNoSignatureHint =>
      'Sin firma guardada: se imprimirá una línea. Las firmas se gestionan en la caja fuerte.';

  @override
  String htmlPackageChanged(String versions) {
    return 'Esta plantilla ha cambiado desde la última vez que se guardó este borrador$versions. Tu borrador permanece sin cambios: los campos nuevos o modificados de la plantilla puede que no sean visibles aquí. Guardar restablece este aviso.';
  }

  @override
  String htmlPackageChangedVersions(
    String draftVersion,
    String templateVersion,
  ) {
    return ' (borrador: versión $draftVersion, plantilla: versión $templateVersion)';
  }

  @override
  String get htmlPickDateTooltip => 'Elegir fecha';

  @override
  String get htmlPortfolioBuildTitle => 'Crear carpeta de candidatura';

  @override
  String get htmlPortfolioBuilding => 'Creando …';

  @override
  String get htmlPortfolioCertificates => 'Certificados de la caja fuerte';

  @override
  String get htmlPortfolioCoverLetterLabel =>
      'Carta de presentación (borrador)';

  @override
  String get htmlPortfolioCoverSheetLabel => 'Portada (borrador)';

  @override
  String get htmlPortfolioCreate => 'Crear carpeta';

  @override
  String htmlPortfolioCreatedText(int pages, String parts) {
    final intl.NumberFormat pagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'La carpeta está en la caja fuerte ($pagesString páginas):\n\n$parts';
  }

  @override
  String get htmlPortfolioCreatedTitle => 'Carpeta de candidatura creada';

  @override
  String get htmlPortfolioImage => 'Imagen';

  @override
  String get htmlPortfolioIntro =>
      'Orden: portada, carta de presentación, este currículum y después los certificados. Los certificados se adoptan como páginas PDF (el texto se conserva) o como páginas de imagen; otros formatos (p. ej., DOCX) no pueden incrustarse y no están disponibles para elegir.';

  @override
  String htmlPortfolioLoadFailed(String error) {
    return 'No se ha podido cargar la selección.\n$error';
  }

  @override
  String get htmlPortfolioNoDocs =>
      'No hay documentos PDF ni de imagen en la caja fuerte.';

  @override
  String get htmlPortfolioNone => '— ninguno —';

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
    return '\n\nNo adoptados:\n$lines';
  }

  @override
  String htmlPortfolioSkippedLine(String reason, String title) {
    return '• $title: $reason';
  }

  @override
  String htmlPortfolioTemplateMissing(String id) {
    return 'Falta la plantilla «$id».';
  }

  @override
  String htmlPortfolioVaultTitle(String title) {
    return 'Carpeta de candidatura — $title';
  }

  @override
  String get htmlRegenerate => 'Generar de nuevo';

  @override
  String get htmlRow => 'Fila';

  @override
  String get htmlSaveDraftTooltip => 'Guardar borrador';

  @override
  String get htmlSignatureHint =>
      'Elige una firma guardada o imprime una línea.';

  @override
  String get htmlSignatureLineOption => 'Línea (sin imagen de firma)';

  @override
  String get htmlStayHere => 'Quedarse aquí';

  @override
  String htmlTableHeaderLine(String cells) {
    return 'Cabecera: $cells';
  }

  @override
  String get htmlTemplateNotFound => 'La plantilla no se ha encontrado.';

  @override
  String get htmlTemplateTitle => 'Plantilla';

  @override
  String htmlTemplateUnavailable(String id) {
    return 'La plantilla «$id» ya no está disponible.';
  }

  @override
  String htmlTemplateWarnings(String warnings) {
    return 'Avisos sobre la plantilla: $warnings';
  }

  @override
  String get htmlTextLabel => 'Texto';

  @override
  String get htmlUnderstood => 'Entendido';

  @override
  String get htmlVaultSavedText =>
      'El PDF está ahora en la caja fuerte y puede seguir editándose allí con las herramientas PDF (combinar, firmar, gestionar páginas, tachar).';

  @override
  String get htmlVaultSavedTitle => 'Guardado en la caja fuerte';

  @override
  String get htmlViewInVault => 'Ver en la caja fuerte';

  @override
  String get imageApplyCrop => 'Aplicar recorte';

  @override
  String get imageClearStrokes => 'Borrar trazos';

  @override
  String get imageCrop => 'Recortar';

  @override
  String get imageDoneSave => 'Hecho: guardar';

  @override
  String get imageDragHint => 'Traza el área con el dedo o el ratón.';

  @override
  String get imageDraw => 'Dibujar';

  @override
  String get imageDrawHint =>
      'Dibuja con el dedo o el ratón sobre la imagen (rojo).';

  @override
  String get imageEditTitle => 'Editar imagen';

  @override
  String get imageLoadFailed => 'No se ha podido cargar la imagen';

  @override
  String get imageNoChanges => 'Sin cambios.';

  @override
  String get imageReplace => 'Sustituir';

  @override
  String get imageReplaced => 'Imagen sustituida.';

  @override
  String get imageRotate => 'Girar';

  @override
  String get imageSaveAsNew => 'Guardar como archivo nuevo';

  @override
  String get imageSaveBody =>
      'Guardar como archivo nuevo crea un documento nuevo en la caja fuerte y el original permanece sin cambios. Sustituir sobrescribe el original de forma irrevocable.';

  @override
  String get imageSaveTitle => 'Guardar la imagen editada';

  @override
  String get imageSavedAsNew => 'Guardado como documento nuevo.';

  @override
  String get imageSaving => 'Guardando …';

  @override
  String get imageStrokeLabel => 'Trazo:';

  @override
  String get imageStrokeMedium => 'Medio';

  @override
  String get imageStrokeThick => 'Grueso';

  @override
  String get imageStrokeThin => 'Fino';

  @override
  String imageTitleEdited(String title) {
    return '$title (editada)';
  }

  @override
  String get inventoryCsvExported => 'CSV exportado.';

  @override
  String get inventoryCsvTooltip => 'Exportar como CSV';

  @override
  String get inventoryExportCancelled => 'Exportación cancelada.';

  @override
  String get inventoryHtmlTooltip =>
      'Abrir como plantilla HTML (inventario y lista de tareas, impresión en B/N)';

  @override
  String inventoryIntro(String title) {
    return 'Inventario de «$title» con valores estimados, para el seguro del hogar o de la mudanza. Los valores son tus estimaciones, no una valoración.';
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
  String get inventoryLoading => 'cargando …';

  @override
  String get inventoryNoBoxes => 'No hay cajas.';

  @override
  String get inventoryOverview => 'Resumen';

  @override
  String get inventoryPdfPreview => 'Vista previa del PDF';

  @override
  String inventoryTemplateTitle(String title) {
    return 'Inventario y lista de tareas – $title';
  }

  @override
  String get inventoryTitle => 'Inventario para el seguro';

  @override
  String get keysAdd => 'Llaves';

  @override
  String get keysAddTitle => 'Añadir llave';

  @override
  String get keysAllHandedOver =>
      'Todas las llaves están marcadas como entregadas: no falta ninguna por entregar posteriormente.';

  @override
  String keysDeleteMessage(String type) {
    return 'La entrada «$type» se eliminará.';
  }

  @override
  String get keysDeleteTitle => '¿Eliminar la entrada de llave?';

  @override
  String keysDeliveryDocTitle(String address) {
    return 'Entrega posterior de llaves – $address';
  }

  @override
  String get keysDeliverySubtitle =>
      'Documentar las llaves faltantes (no entregadas) como entrega posterior (plantilla HTML, PDF)';

  @override
  String get keysDeliveryTitle => 'Documentar la entrega posterior';

  @override
  String get keysEmpty => 'Aún no se han registrado llaves.';

  @override
  String get keysHandedOver => 'entregada';

  @override
  String get keysHandedOverLabel => 'Entregada';

  @override
  String get keysLabelLabel => 'Rotulación';

  @override
  String get keysNoLabel => 'sin rotulación';

  @override
  String get keysNotHandedOver => 'no entregada';

  @override
  String get keysQuantityLabel => 'Cantidad';

  @override
  String keysReceiptDocTitle(String address) {
    return 'Recibo de llaves – $address';
  }

  @override
  String get keysReceiptSubtitle =>
      'Recibo prerrellenado de las llaves entregadas (plantilla HTML, PDF)';

  @override
  String get keysReceiptTitle => 'Crear recibo de llaves';

  @override
  String get keysTitle => 'Registro de llaves';

  @override
  String get keysTypeLabel => 'Tipo de llave';

  @override
  String get labelsDecreaseStartTooltip => 'Reducir la posición inicial';

  @override
  String get labelsIncreaseStartTooltip => 'Aumentar la posición inicial';

  @override
  String get labelsLayoutCompact => 'Compacto (3 × 7)';

  @override
  String get labelsLayoutLabel => 'Diseño:';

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
      other:
          '$countString etiquetas al principio de la primera hoja quedan libres.',
      one: '1 etiqueta al principio de la primera hoja queda libre.',
    );
    return '$_temp0';
  }

  @override
  String get labelsLeftoverSheet =>
      'Hoja restante: la impresión empieza en la etiqueta';

  @override
  String get labelsListLayoutNote =>
      'En el diseño de lista no hay posiciones fijas de etiquetas: la posición inicial no se aplica ahí.';

  @override
  String get labelsNewSheetNote =>
      'Hoja nueva: la impresión empieza en la primera etiqueta.';

  @override
  String get labelsNoneUnprinted =>
      'No hay etiquetas sin imprimir. Desactiva el interruptor para volver a imprimir todas las etiquetas.';

  @override
  String labelsOnSheet(int included, int total) {
    final intl.NumberFormat includedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String includedString = includedNumberFormat.format(included);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$includedString de $totalString cajas en la hoja';
  }

  @override
  String get labelsOnlyUnprinted => 'Solo etiquetas aún no impresas';

  @override
  String get labelsShareButton => 'Compartir';

  @override
  String get labelsShareSubject => 'Etiquetas QR';

  @override
  String get labelsSheetSaved => 'Hoja de etiquetas guardada.';

  @override
  String get labelsSheetShared => 'La hoja de etiquetas se ha compartido.';

  @override
  String get labelsTitle => 'Hoja de etiquetas QR';

  @override
  String get landlordAddressLabel => 'Dirección de la vivienda *';

  @override
  String landlordDocTitle(String address) {
    return 'Confirmación de residencia del arrendador $address';
  }

  @override
  String get landlordFillAll =>
      'Rellena todos los datos: la vista previa aparecerá aquí.';

  @override
  String get landlordLandlordLabel => 'Arrendador / arrendador/a *';

  @override
  String get landlordMoveInDateLabel => 'Fecha de la entrada';

  @override
  String get landlordSaveToVault => 'Guardar en la caja fuerte';

  @override
  String get landlordSavedToVault => 'PDF guardado en la caja fuerte.';

  @override
  String get landlordSaving => 'Guardando …';

  @override
  String get landlordTenantLabel => 'Persona que entra (inquilino/a) *';

  @override
  String get ledgerAdd => 'Entrada';

  @override
  String get ledgerAmountLabel => 'Importe';

  @override
  String get ledgerBalance => 'Saldo';

  @override
  String get ledgerDateLabel => 'Fecha';

  @override
  String ledgerDeleteMessage(String title) {
    return 'La entrada «$title» se eliminará.';
  }

  @override
  String get ledgerDeleteTitle => '¿Eliminar la entrada?';

  @override
  String get ledgerDeposit => 'Fianza';

  @override
  String get ledgerEmpty =>
      'Sin entradas. Registra aquí la fianza y los pagos del alquiler: aparecerán en el acta de entrega.';

  @override
  String get ledgerEntryTitle => 'Entrada del registro';

  @override
  String get ledgerExpense => 'Gasto';

  @override
  String get ledgerIncoming => 'Ingreso';

  @override
  String get ledgerInvalidAmount => 'Introduce un importe válido.';

  @override
  String get ledgerLocalNote =>
      'Libro de caja puramente local para la fianza y el alquiler. No se realiza ningún pago y no se necesita ningún IBAN.';

  @override
  String get ledgerNoteLabel => 'Nota';

  @override
  String get ledgerRent => 'Alquiler';

  @override
  String get ledgerTitleLabel => 'Denominación *';

  @override
  String get legalBackupText =>
      'Las copias están cifradas con AES-256-GCM; la clave se deriva de tu contraseña mediante PBKDF2 (210.000 iteraciones). No hay recuperación de contraseña: contraseña perdida = copia perdida.';

  @override
  String get legalBackupTitle => 'Copia de seguridad y contraseña';

  @override
  String get legalDeadlinesText =>
      'Todos los plazos (p. ej., cambio de domicilio en el ayuntamiento, plazos de preaviso, solicitud de reenvío de correo) son valores orientativos no vinculantes. Los plazos legales pueden variar según el lugar, el contrato y el caso concreto: compruébalos localmente y en el contrato. La app no ofrece asesoramiento jurídico.';

  @override
  String get legalDeadlinesTitle =>
      'Plazos en la lista de tareas, los documentos y las suscripciones';

  @override
  String get legalDepositRentText =>
      'El registro de fianza y alquiler es una anotación puramente privada y local. No se realiza ningún pago a través de la app, no se necesita ningún IBAN y no se integra ningún servicio de pago.';

  @override
  String get legalDepositRentTitle => 'Fianza y alquiler';

  @override
  String legalHandoverText(String longText, String shortText) {
    return '$longText\n\nForma abreviada (en cada PDF del acta): $shortText';
  }

  @override
  String get legalHandoverTitle => 'Acta de entrega y firmas';

  @override
  String get legalHashChainText =>
      'Cada acta firmada contiene una cadena de hashes SHA-256. Hace reconocibles las modificaciones posteriores de los datos registrados (comprobación posible en la app). No impide las modificaciones ni sustituye procedimientos notariales o administrativos.';

  @override
  String get legalHashChainTitle => 'Cadena de hashes';

  @override
  String get legalInventoryText =>
      'Los valores registrados en el inventario son estimaciones del usuario. No son una valoración ni una promesa de una aseguradora.';

  @override
  String get legalInventoryTitle =>
      'Inventario para el seguro y valores estimados';

  @override
  String get legalPrivacyText =>
      'UmzugTresor no recopila datos, no opera servidores, no integra SDK de terceros y no tiene permiso de internet ni de estado de red. Todos los datos permanecen localmente en el dispositivo. Las exportaciones solo se realizan cuando las guardas o compartes activamente mediante el diálogo del sistema. La política de privacidad completa se incluye en el proyecto en docs/privacy-policy.html.';

  @override
  String get legalPrivacyTitle => 'Privacidad';

  @override
  String get legalRedactionText =>
      'El tachado funciona por rasterización: la página se renderiza como imagen, las áreas elegidas se tachan como píxeles y el resultado es un PDF nuevo sin capa de texto. El contenido tachado no está en el resultado. El original permanece sin cambios en el dispositivo: comprueba siempre el resultado antes de compartirlo y nunca compartas el original por error.';

  @override
  String get legalRedactionTitle => 'Tachado de PDF';

  @override
  String get legalRemindersText =>
      'Los recordatorios se programan localmente con alarmas inexactas (hacia las 09:00). Según el fabricante del dispositivo y la optimización de batería, pueden llegar con retraso. Para plazos críticos, pon además tu propia alarma.';

  @override
  String get legalRemindersTitle => 'Recordatorios';

  @override
  String get legalTitle => 'Información legal y avisos';

  @override
  String get metersAdd => 'Contador';

  @override
  String get metersAddTitle => 'Añadir lectura del contador';

  @override
  String get metersCheckTitle => 'Comprobar la lectura del contador';

  @override
  String get metersConfirmValue => 'El valor es correcto: guardar';

  @override
  String get metersCourseEmpty =>
      'Aún no hay lecturas en las entregas de esta vivienda.';

  @override
  String metersCourseMinMax(String max, String min, String unit) {
    return 'Mín. $min · Máx. $max $unit';
  }

  @override
  String get metersCourseStartValue => 'Valor inicial';

  @override
  String get metersCourseTitle => 'Evolución de los contadores';

  @override
  String metersCourseTotal(String delta, String unit) {
    return 'Total $delta $unit';
  }

  @override
  String get metersCurrentLabel => 'Nueva lectura *';

  @override
  String metersDecreasedMessage(String current, String previous) {
    return 'La nueva lectura ($current) es MENOR que la lectura anterior ($previous). Esto es inusual y puede indicar un error de lectura o de introducción.\n\nGuárdala solo si el valor es realmente correcto (p. ej., cambio de contador). El aviso confirmado se mostrará en el acta.';
  }

  @override
  String metersDeleteMessage(String type) {
    return 'La lectura del contador de $type se eliminará.';
  }

  @override
  String get metersDeleteTitle => '¿Eliminar la lectura del contador?';

  @override
  String get metersEditTitle => 'Editar lectura del contador';

  @override
  String get metersEmpty => 'Aún no se han registrado lecturas de contadores.';

  @override
  String get metersInvalidReading =>
      'Introduce una nueva lectura del contador válida.';

  @override
  String get metersNoPhoto => 'Sin foto';

  @override
  String get metersNumberLabel => 'Número del contador';

  @override
  String metersNumberSuffix(String number) {
    return 'N.º $number';
  }

  @override
  String metersOldNewLine(String current, String old, String unit) {
    return 'Anterior: $old · Nueva: $current $unit';
  }

  @override
  String get metersPhotoButton => 'Foto';

  @override
  String get metersPhotoPresent => 'Hay foto';

  @override
  String get metersPreviousLabel => 'Lectura anterior (opcional)';

  @override
  String get metersTitle => 'Lecturas de los contadores';

  @override
  String get metersTypeElectricity => 'Electricidad';

  @override
  String get metersTypeGas => 'Gas';

  @override
  String get metersTypeHeating => 'Calefacción';

  @override
  String get metersTypeLabel => 'Tipo de contador';

  @override
  String get metersTypeOther => 'Otro';

  @override
  String get metersTypeWaterCold => 'Agua fría';

  @override
  String get metersTypeWaterWarm => 'Agua caliente';

  @override
  String get metersUnitLabel => 'Unidad';

  @override
  String get metersWarningLine => '⚠ Aviso confirmado';

  @override
  String get moneyEnterAmount => 'Introduce un importe';

  @override
  String get moneyInvalidAmount => 'Importe no válido (p. ej., 12,50)';

  @override
  String get moneyNegativeNotAllowed => 'El importe no puede ser negativo';

  @override
  String get moreAboutText =>
      'Sin conexión primero · sin cuenta · sin publicidad · sin seguimiento. Todos los datos permanecen en este dispositivo; la app solo usa internet para la comprobación de actualizaciones.';

  @override
  String get moreBackupSubtitle =>
      'Crear o restaurar una copia cifrada .utvault';

  @override
  String get moreLegalSubtitle =>
      'Avisos de responsabilidad, plazos, privacidad';

  @override
  String get moreSearchSubtitle => 'Buscar en todos los módulos (local, FTS5)';

  @override
  String get moreSettingsSubtitle =>
      'Diseño, recordatorios, importación de fotos';

  @override
  String get moreStorageSubtitle =>
      'Ver el consumo de almacenamiento y la comprobación de archivos';

  @override
  String get moreTemplatesSubtitle =>
      'Currículum, rescisiones, facturas y más: elige diseño, rellena y guarda como PDF';

  @override
  String get moreTemplatesTitle => 'Plantillas y currículum';

  @override
  String moreVersionTitle(String version) {
    return 'UmzugTresor $version';
  }

  @override
  String moveCaseAmountLine(String amount) {
    return '\nImporte: $amount';
  }

  @override
  String get moveCaseChangeButton => 'Cambiar';

  @override
  String moveCaseDeleteMessage(String title) {
    return 'El caso «$title» se eliminará definitivamente con sus entradas de fotos.';
  }

  @override
  String get moveCaseDeleteTitle => '¿Eliminar el caso?';

  @override
  String get moveCaseDeleteTooltip => 'Eliminar caso';

  @override
  String get moveCaseFallbackTitle => 'Caso';

  @override
  String get moveCaseLinkReceiptHint =>
      'Opcional: vincular factura/recibo de compra';

  @override
  String get moveCaseNoLink => 'Sin vínculo';

  @override
  String get moveCaseNoReceiptLinked => 'Sin recibo vinculado';

  @override
  String get moveCaseNotFound => 'Caso no encontrado.';

  @override
  String get moveCasePhotoImportFailed => 'No se ha podido importar la foto';

  @override
  String get moveCasePhotoRemoveTooltip => 'Quitar foto';

  @override
  String get moveCasePhotosLoadFailed => 'No se han podido cargar las fotos';

  @override
  String get moveCasePickReceiptTitle => 'Elegir recibo';

  @override
  String get moveCaseSectionPhotos => 'Fotos';

  @override
  String get moveCaseSectionReceipt => 'Recibo de compra de la caja fuerte';

  @override
  String get moveCaseStatusClosed => 'cerrado';

  @override
  String get moveCaseStatusInProgress => 'en curso';

  @override
  String get moveCaseStatusOpen => 'abierto';

  @override
  String get moveCaseStatusResolved => 'resuelto';

  @override
  String get moveCaseTypeDamage => 'Daño';

  @override
  String get moveCaseTypeReturn => 'Devolución';

  @override
  String get moveCaseVaultError => 'No se ha podido cargar la caja fuerte.';

  @override
  String get moveCaseVaultLoading => 'Cargando la caja fuerte …';

  @override
  String get moveCasesAddLabel => 'Caso';

  @override
  String get moveCasesCreate => 'Crear';

  @override
  String get moveCasesCreateTitle => 'Crear caso';

  @override
  String get moveCasesEmpty =>
      'Aún no hay casos. Registra aquí devoluciones y daños, con fotos y el recibo de compra de la caja fuerte.';

  @override
  String get moveCasesFieldAmount => 'Importe (opcional)';

  @override
  String get moveCasesFieldDescription => 'Descripción';

  @override
  String get moveCasesFieldTitle => 'Título *';

  @override
  String get moveCasesTitle => 'Devoluciones y daños';

  @override
  String get moveDetailBoxesSubtitle =>
      'Crear cajas, registrar objetos, mantener el estado';

  @override
  String get moveDetailBoxesTitle => 'Cajas';

  @override
  String get moveDetailCasesSubtitle =>
      'Casos con fotos, estado y recibo de compra de la caja fuerte';

  @override
  String get moveDetailChecklistSubtitle =>
      'Lista de tareas de mudanza alemana con plazos respecto al día de la mudanza';

  @override
  String get moveDetailCostsSubtitle =>
      'Costes de la mudanza con barra de progreso del presupuesto y recibos';

  @override
  String moveDetailDeleteMessage(String title) {
    return 'La mudanza «$title» se eliminará definitivamente con todas las cajas, objetos, puntos de la lista y costes.';
  }

  @override
  String get moveDetailDeleteTitle => '¿Eliminar la mudanza?';

  @override
  String get moveDetailFindSubtitle =>
      'Buscar un objeto: ubicación, habitación de destino y estado de un vistazo';

  @override
  String get moveDetailFindTitle => '¿Dónde está …?';

  @override
  String moveDetailFromAddress(String address) {
    return 'Desde: $address';
  }

  @override
  String get moveDetailInventorySubtitle =>
      'Exportar el inventario con valores estimados como PDF';

  @override
  String get moveDetailLabelsSubtitle => 'Hoja A4 con marcas de corte como PDF';

  @override
  String get moveDetailMovingDayOpen => 'Día de mudanza pendiente';

  @override
  String get moveDetailScanSubtitle =>
      'Escanear la etiqueta: la caja se abre directamente (sin conexión)';

  @override
  String get moveDetailTitle => 'Mudanza';

  @override
  String moveFindBoxStatus(String status) {
    return ' · Caja $status';
  }

  @override
  String moveFindDisassembly(String note) {
    return '\nDesmontaje: $note';
  }

  @override
  String moveFindDoorWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return ' · Ancho de puerta $widthString cm';
  }

  @override
  String get moveFindEmptyPrompt =>
      'Introduce un término: se busca en cajas, objetos y sus notas (también ancho de puerta, escalera y desmontaje). Todo sin conexión.';

  @override
  String get moveFindFieldLabel => 'Buscar objeto, habitación o nota';

  @override
  String get moveFindHintExample => 'p. ej., taladro, cocina, escalera';

  @override
  String moveFindItemLine(String name, int quantity) {
    final intl.NumberFormat quantityNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String quantityString = quantityNumberFormat.format(quantity);

    return '$name (×$quantityString)';
  }

  @override
  String get moveFindLocationLabel => 'Ubicación: ';

  @override
  String get moveFindNoRoom => 'sin habitación de destino';

  @override
  String moveFindNotFound(String query) {
    return 'Nada encontrado para «$query».';
  }

  @override
  String moveFindRoom(String room) {
    return 'Habitación de destino $room';
  }

  @override
  String get moveFindSearchFailed => 'No se ha podido realizar la búsqueda.';

  @override
  String moveFindStairs(String note) {
    return '\nEscalera/acceso: $note';
  }

  @override
  String moveFindStatusLine(String status) {
    return 'Estado: $status';
  }

  @override
  String get moveFindTitle => '¿Dónde está …?';

  @override
  String get moveFormBudgetLabel => 'Presupuesto (opcional)';

  @override
  String get moveFormChecklistNote =>
      'Al crearla se genera automáticamente la lista de tareas de mudanza alemana con plazos relativos al día de la mudanza.';

  @override
  String get moveFormEditTitle => 'Editar mudanza';

  @override
  String get moveFormInvalidAmount => 'Importe no válido';

  @override
  String get moveFormMovingDayLabel => 'Día de la mudanza';

  @override
  String get moveFormMovingDayUnset =>
      'Aún no fijado (los plazos de la lista lo necesitan)';

  @override
  String get moveFormNewAddress => 'Dirección nueva';

  @override
  String get moveFormNewTitle => 'Nueva mudanza';

  @override
  String get moveFormOldAddress => 'Dirección antigua';

  @override
  String get moveFormSaving => 'Guardando …';

  @override
  String get moveFormTitleLabel => 'Título *';

  @override
  String get moveFormTitleRequired => 'Introduce un título';

  @override
  String get moveListAddLabel => 'Mudanza';

  @override
  String get moveListEmpty =>
      'Aún no hay ninguna mudanza.\nCrea una mudanza: la lista de tareas alemana se creará automáticamente con plazos.';

  @override
  String get moveListTitle => 'Mudanzas';

  @override
  String moveListToAddress(String address) {
    return 'A: $address';
  }

  @override
  String moveMovingDay(String date) {
    return 'Día de la mudanza: $date';
  }

  @override
  String get moveMovingDayOpen => 'Día de mudanza aún pendiente';

  @override
  String get moveNotFound => 'Mudanza no encontrada.';

  @override
  String get moveSectionStatus => 'Estado';

  @override
  String get moveStatusActive => 'Activa';

  @override
  String get moveStatusArchived => 'Archivada';

  @override
  String get moveStatusDone => 'Completada';

  @override
  String get moveStatusPlanning => 'En planificación';

  @override
  String get navHandover => 'Entrega';

  @override
  String get navMore => 'Más';

  @override
  String get navMove => 'Mudanza';

  @override
  String get navStart => 'Inicio';

  @override
  String get navVault => 'Caja fuerte';

  @override
  String get notifyChannelDescription =>
      'Recordatorios de plazos de rescisión y vencimiento (locales, sin servidor).';

  @override
  String get notifyChannelName => 'Recordatorios de plazos';

  @override
  String notifyDeadlineTitle(String title) {
    return 'Plazo: $title';
  }

  @override
  String get notifyDepositBody =>
      'Se ha alcanzado el plazo que fijaste para la devolución de la fianza: comprueba el estado.';

  @override
  String get notifyDepositTitle => 'Fianza: devolución vencida';

  @override
  String get notifyExpiryBody =>
      'Un contrato/documento está a punto de vencer: compruébalo ahora.';

  @override
  String get notifyGuaranteeBody =>
      'Se acerca el fin de la garantía legal que registraste: dato propio, no es asesoramiento jurídico.';

  @override
  String notifyGuaranteeTitle(String title) {
    return 'Fin de la garantía legal (dato propio): $title';
  }

  @override
  String get notifyNoticeBody =>
      'Se acerca el último día de rescisión: compruébalo ahora.';

  @override
  String notifyNoticeTitle(String title) {
    return 'Rescisión a más tardar: $title';
  }

  @override
  String get notifyUtilitiesBody =>
      'Se ha alcanzado el plazo que fijaste para la liquidación de gastos adicionales: comprueba el estado.';

  @override
  String get notifyUtilitiesTitle => 'Liquidación de gastos adicionales: plazo';

  @override
  String get notifyWarrantyBody =>
      'La garantía registrada termina pronto: compruébalo ahora.';

  @override
  String notifyWarrantyTitle(String title) {
    return 'La garantía vence: $title';
  }

  @override
  String get offlineNote =>
      'Todo permanece en tu dispositivo: internet solo para la comprobación de actualizaciones, sin cuenta, sin publicidad.';

  @override
  String offsetDays(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$valueString días',
      one: '1 día',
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
      one: '1 mes',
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
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingPage1Text =>
      'UmzugTresor no necesita cuenta ni nube. Todas las funciones se ejecutan en este dispositivo y todos los datos permanecen aquí. La app solo usa internet para la comprobación de actualizaciones: un pequeño archivo de versión, sin que ningún dato salga de tu dispositivo.';

  @override
  String get onboardingPage1Title => 'Sin conexión primero';

  @override
  String get onboardingPage2Text =>
      'Actas de entrega con cadena de hashes y firmas, cajas con etiquetas QR y escáner, lista de tareas con plazos, además de la caja fuerte para documentos, suscripciones y la tarjeta de emergencia.';

  @override
  String get onboardingPage2Title => 'Entrega, mudanza, caja fuerte';

  @override
  String get onboardingPage3Text =>
      'Como nada está en una nube, tú mismo proteges tus datos: como archivo cifrado .utvault con tu contraseña. Contraseña perdida = copia perdida. Crea copias con regularidad en «Más → Copia de seguridad».';

  @override
  String get onboardingPage3Title => 'La copia de seguridad es tu tarea';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingWelcome => 'Bienvenido';

  @override
  String get pdfApply => 'Aplicar';

  @override
  String get pdfBackgroundLabel => 'Fondo:';

  @override
  String get pdfBold => 'Negrita';

  @override
  String get pdfColorBlack => 'Negro';

  @override
  String get pdfColorBlue => 'Azul';

  @override
  String get pdfColorChoose => 'Elegir color';

  @override
  String get pdfColorFieldLabel => 'Color';

  @override
  String get pdfColorGreen => 'Verde';

  @override
  String get pdfColorGrey => 'Gris';

  @override
  String get pdfColorLabel => 'Color:';

  @override
  String get pdfColorPicker => 'Selector de color';

  @override
  String get pdfColorRed => 'Rojo';

  @override
  String get pdfColorSampled => 'Color tomado de la página.';

  @override
  String get pdfColorWhite => 'Blanco';

  @override
  String get pdfColorYellow => 'Amarillo';

  @override
  String get pdfContinueToPlacement => 'Continuar a la colocación';

  @override
  String get pdfCoverApplied =>
      'Área cubierta (nuevo archivo de trabajo). Ahora puede colocarse texto o una imagen en ese lugar o exportarse el resultado.';

  @override
  String get pdfCoverArea => 'Cubrir área';

  @override
  String get pdfCoverFailed => 'Cubrir ha fallado';

  @override
  String get pdfCoverImageHere => 'Colocar la imagen aquí';

  @override
  String get pdfCoverInfoBody =>
      'El rectángulo se pintará con color. El contenido de debajo seguirá en el archivo y podrá copiarse: para eliminarlo definitivamente, usa «Tachar de verdad».';

  @override
  String get pdfCoverInfoTitle => 'Solo cubrir visualmente';

  @override
  String get pdfCoverPhotoHint =>
      'Nota: sobre fotos o patrones, la cobertura puede ser visible. Para esos lugares, «Tachar» es la opción más limpia.';

  @override
  String get pdfCoverPlaceTextTitle => 'Colocar texto en este lugar';

  @override
  String get pdfCoverTextHere => 'Colocar el texto aquí';

  @override
  String get pdfDragAreaHint => 'Traza el área con el dedo o el ratón:';

  @override
  String get pdfDuplicate => 'Duplicar';

  @override
  String get pdfEditAddTextBlock => 'Añadir bloque de texto';

  @override
  String get pdfEditAllHidden => 'Todos los elementos están ocultos.';

  @override
  String get pdfEditApplyElements => 'Escribir los elementos en la página';

  @override
  String get pdfEditApplyFailed => 'Aplicar ha fallado';

  @override
  String get pdfEditElementsHeading => 'Elementos (orden de dibujo):';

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
      other: '$countString elementos escritos',
      one: '1 elemento escrito',
    );
    return '$_temp0 en la página $pageString (archivo nuevo).';
  }

  @override
  String get pdfEditFontApproxNote =>
      'La fuente se reproducirá lo más parecida posible. La fuente original solo está parcialmente en el archivo y no puede reutilizarse con exactitud.';

  @override
  String get pdfEditInfoBody =>
      '«Editar línea»: toca una línea de texto y sustitúyela visualmente; el texto original seguirá en el archivo y podrá seguir buscándose y copiándose; la eliminación definitiva solo es posible mediante «Tachar». «Elementos»: coloca texto nuevo, imágenes y firmas en la página. La firma se inserta como imagen: no es una firma digital (criptográfica).';

  @override
  String get pdfEditInfoTitle => 'Dos vías en una página';

  @override
  String get pdfEditLineMode => 'Editar línea';

  @override
  String get pdfEditLineReplaced =>
      'Línea sustituida (archivo nuevo). El texto original seguirá en el archivo y podrá copiarse.';

  @override
  String pdfEditLinesDetected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString líneas de texto detectadas: toca una línea.',
      one: '1 línea de texto detectada: toca una línea.',
    );
    return '$_temp0';
  }

  @override
  String get pdfEditLongerTextNote =>
      'Un texto de sustitución más largo no se ajusta automáticamente como en Word. Comprueba tras sustituir si todo cabe en la página.';

  @override
  String get pdfEditNewLineText => 'Nuevo texto de línea';

  @override
  String get pdfEditNoLineHere => 'No hay línea de texto en este lugar.';

  @override
  String get pdfEditNoTextLayer =>
      'Esta página no tiene capa de texto (escaneo): la edición de líneas no es posible, los elementos sí.';

  @override
  String pdfEditOriginalFont(String family, String fontName) {
    return 'Original: $fontName → redibujada como $family.';
  }

  @override
  String get pdfEditPageLoadFailed => 'La página no ha podido cargarse';

  @override
  String get pdfEditReplaceAction => 'Sustituir';

  @override
  String get pdfEditReplaceLineTitle => 'Sustituir línea (visualmente)';

  @override
  String get pdfEditShowLines => 'Mostrar las líneas detectadas';

  @override
  String get pdfEditTitle => 'Editar página';

  @override
  String get pdfEditToggleVisibility => 'Mostrar/ocultar';

  @override
  String get pdfEditUnknownFont => 'fuente desconocida';

  @override
  String get pdfEnterText => 'Introduce un texto.';

  @override
  String get pdfExportCancelled => 'Exportación cancelada.';

  @override
  String get pdfExportCancelledShort => 'Cancelado.';

  @override
  String get pdfExportCurrent => 'Exportar el estado actual';

  @override
  String get pdfExportCurrentSaved => 'Estado actual guardado.';

  @override
  String get pdfExportCurrentShared => 'El estado actual se ha compartido.';

  @override
  String get pdfExportFileSaved => 'Archivo guardado.';

  @override
  String get pdfExportFileShared => 'El archivo se ha compartido.';

  @override
  String get pdfExportNewPdfSaved => 'Nuevo PDF guardado.';

  @override
  String get pdfExportNewPdfShared => 'El nuevo PDF se ha compartido.';

  @override
  String get pdfExportPdfSaved => 'PDF guardado.';

  @override
  String get pdfExportPdfShared => 'El PDF se ha compartido.';

  @override
  String get pdfExportRedactedSaved => 'PDF tachado guardado.';

  @override
  String get pdfExportRedactedShared => 'El PDF tachado se ha compartido.';

  @override
  String get pdfExportResult => 'Exportar el resultado';

  @override
  String get pdfExportResultInAppFolder =>
      'El resultado está en la carpeta de la app (exportación cancelada).';

  @override
  String get pdfExportStampedSaved => 'PDF sellado guardado.';

  @override
  String get pdfExportStampedShared => 'El PDF sellado se ha compartido.';

  @override
  String get pdfEyedropper => 'Cuentagotas';

  @override
  String get pdfImage => 'Imagen';

  @override
  String get pdfItalic => 'Cursiva';

  @override
  String get pdfLine => 'Línea';

  @override
  String get pdfLoadFailed => 'El PDF no ha podido leerse';

  @override
  String get pdfLock => 'Bloquear';

  @override
  String get pdfMoveDown => 'Hacia abajo';

  @override
  String get pdfMoveUp => 'Hacia arriba';

  @override
  String pdfObjectsAnnotationPage(int page, String type) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$type · Página $pageString';
  }

  @override
  String get pdfObjectsAnnotations => 'Anotaciones';

  @override
  String get pdfObjectsEmptyBody =>
      'Este PDF no contiene anotaciones ni campos de formulario.';

  @override
  String get pdfObjectsEmptyTitle => 'No hay objetos';

  @override
  String get pdfObjectsFormFields => 'Campos de formulario';

  @override
  String get pdfObjectsInfoBody =>
      'Los objetos eliminados desaparecen de verdad del resultado (sin pintar encima). Los campos de formulario no aparecen además como anotaciones: su anotación de widget se elimina con el campo.';

  @override
  String get pdfObjectsInfoTitle => 'Anotaciones y campos de formulario';

  @override
  String get pdfObjectsLoadFailed => 'No se han podido leer los objetos';

  @override
  String get pdfObjectsRemoveConfirm => 'Eliminar';

  @override
  String get pdfObjectsRemoveFailed => 'Eliminar ha fallado';

  @override
  String pdfObjectsRemoveMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objetos se eliminarán de una nueva copia de trabajo. El original permanece sin cambios.',
      one:
          '1 objeto se eliminará de una nueva copia de trabajo. El original permanece sin cambios.',
    );
    return '$_temp0';
  }

  @override
  String pdfObjectsRemoveSelection(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Eliminar la selección ($countString)';
  }

  @override
  String get pdfObjectsRemoveTitle => '¿Eliminar los objetos?';

  @override
  String pdfObjectsRemoved(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString objetos eliminados (nuevo archivo de trabajo). Exporta el resultado si todo está bien.',
      one:
          '1 objeto eliminado (nuevo archivo de trabajo). Exporta el resultado si todo está bien.',
    );
    return '$_temp0';
  }

  @override
  String get pdfObjectsTitle => 'Eliminar objetos';

  @override
  String get pdfObjectsUnnamed => '(sin nombre)';

  @override
  String get pdfPageColon => 'Página:';

  @override
  String get pdfPageLoadFailed => 'La página no ha podido renderizarse';

  @override
  String pdfPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Página $pageString';
  }

  @override
  String get pdfPagesApplyOrder => 'Aplicar el orden';

  @override
  String pdfPagesDeleteMessage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString páginas se eliminarán de la copia de trabajo (el original permanece sin cambios).',
      one:
          '1 página se eliminará de la copia de trabajo (el original permanece sin cambios).',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesDeleteSelection => 'Eliminar la selección';

  @override
  String get pdfPagesDeleteTitle => '¿Eliminar las páginas?';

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
      'Eliminar, ordenar, girar y dividir páginas funciona estructuralmente: el texto de las páginas sigue siendo texto. No se puede cambiar el texto existente. El original permanece sin cambios; exporta el resultado al final.';

  @override
  String get pdfPagesInfoTitle => 'El texto se conserva';

  @override
  String get pdfPagesOrderApplied => 'Nuevo orden aplicado.';

  @override
  String get pdfPagesRotateFirst => 'Girar (primera selección)';

  @override
  String pdfPagesRotated(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Página $pageString girada 90°.';
  }

  @override
  String pdfPagesSelected(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString páginas seleccionadas.',
      one: '1 página seleccionada.',
    );
    return '$_temp0';
  }

  @override
  String get pdfPagesSplitAtSelection => 'Dividir en la selección';

  @override
  String pdfPagesSplitSaved(int end, int start) {
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);

    return 'Intervalo de páginas $startString–$endString guardado como archivo propio.';
  }

  @override
  String get pdfPagesSplitShared => 'El intervalo se ha compartido.';

  @override
  String get pdfPagesTapToSelect => 'Toca las páginas para seleccionarlas.';

  @override
  String get pdfPagesTitle => 'Gestionar páginas';

  @override
  String get pdfPick => 'Seleccionar PDF';

  @override
  String pdfPickOther(String name) {
    return 'Seleccionar otro PDF ($name)';
  }

  @override
  String get pdfPlaceImageTitle => 'Colocar imagen';

  @override
  String get pdfPlaceTextTitle => 'Colocar texto';

  @override
  String get pdfPlacementApply => 'Colocar y exportar como nuevo PDF';

  @override
  String get pdfPlacementFailed => 'La colocación ha fallado';

  @override
  String get pdfPlacementHint =>
      'Arrastra el elemento con el dedo y ajústalo con el asa de la esquina inferior derecha. El original permanece sin cambios: el resultado es un archivo nuevo.';

  @override
  String get pdfPlacementUnknownElement => 'Elemento desconocido.';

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

    return 'Posición: $xString × $yString pt · Ancho: $widthString pt';
  }

  @override
  String get pdfProCoverSubtitle =>
      'Cubrir el rectángulo con color y colocar después texto/imagen';

  @override
  String get pdfProCreatePdf => 'Crear PDF';

  @override
  String get pdfProCreatePdfSubtitle =>
      'Componer páginas vacías (texto, imagen, formas) y guardarlas en la caja fuerte';

  @override
  String get pdfProCurrentDate => 'Fecha actual';

  @override
  String get pdfProEnterStampText => 'Introduce primero un texto de sello.';

  @override
  String get pdfProFavorites => 'Favoritos';

  @override
  String get pdfProFavoritesLoadFailed =>
      'No se han podido cargar los sellos favoritos';

  @override
  String get pdfProInfoBody =>
      'PDF Pro funciona estructuralmente: el texto existente se conserva y puede copiarse. Límite honesto: el texto existente solo puede sustituirse visualmente (cubrir y reescribir); el texto original seguirá en el archivo; la eliminación definitiva solo es posible mediante el tachado por rasterización. El original siempre permanece sin cambios.';

  @override
  String get pdfProInfoTitle => 'Edición real con capa de texto';

  @override
  String get pdfProManagePagesSubtitle =>
      'Eliminar, reordenar, girar, dividir, con vista previa';

  @override
  String get pdfProManageSignatures => 'Gestionar las firmas guardadas';

  @override
  String get pdfProManageSignaturesSubtitle => 'Crear, ver, eliminar';

  @override
  String get pdfProObjectsSubtitle =>
      'Enumerar y eliminar anotaciones y campos de formulario';

  @override
  String get pdfProPageEditor => 'Editar página (editor)';

  @override
  String get pdfProPageEditorSubtitle =>
      'Tocar una línea y sustituirla, o colocar texto, imágenes y firmas en la página';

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
    return 'Seleccionar otro PDF ($name, $_temp0)';
  }

  @override
  String get pdfProPlaceImageSubtitle => 'Foto o imagen desde un archivo';

  @override
  String get pdfProPlaceSignature => 'Colocar la firma guardada';

  @override
  String get pdfProPlaceSignatureSubtitle => 'Insertar una firma reutilizable';

  @override
  String get pdfProPlaceStamp => 'Colocar sello';

  @override
  String get pdfProPlaceStampSubtitle => 'Texto en marco, rojo o gris';

  @override
  String get pdfProPlaceTextSubtitle => 'Texto libre con tamaño y color';

  @override
  String get pdfProReplaceTextSubtitle =>
      'Buscar texto, cubrirlo y reescribirlo: el texto original seguirá en el archivo';

  @override
  String get pdfProSaveFavorite => 'Guardar como favorito';

  @override
  String get pdfProStampAction => 'Sellar';

  @override
  String get pdfProStampAllTitle => 'Sellar en todas las páginas';

  @override
  String get pdfProStampPages => 'Sellar números de página / fecha';

  @override
  String get pdfProStampPagesSubtitle =>
      'En todas las páginas, abajo en el centro';

  @override
  String get pdfRectangle => 'Rectángulo';

  @override
  String get pdfReplaceAnyway => 'Sustituir de todos modos';

  @override
  String get pdfReplaceApplyExport => 'Sustituir y exportar como nuevo PDF';

  @override
  String get pdfReplaceBgSampled => 'Color de fondo tomado de la página.';

  @override
  String get pdfReplaceCaseSensitive => 'Distinguir mayúsculas y minúsculas';

  @override
  String get pdfReplaceEnterQuery => 'Introduce un texto de búsqueda.';

  @override
  String get pdfReplaceEnterReplacement => 'Introduce un texto de sustitución.';

  @override
  String get pdfReplaceFailed => 'La sustitución ha fallado';

  @override
  String get pdfReplaceFontNote =>
      'La fuente se reproducirá lo más parecida posible. La fuente original solo está parcialmente en el archivo y no puede reutilizarse con exactitud. Un texto de sustitución más largo no se ajusta automáticamente como en Word: comprueba tras sustituir si todo cabe en la página.';

  @override
  String get pdfReplaceFontSizePositive =>
      'El tamaño de fuente debe ser mayor que 0.';

  @override
  String pdfReplaceFound(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString resultados encontrados. Toca un resultado marcado para sustituirlo.',
      one:
          '1 resultado encontrado. Toca un resultado marcado para sustituirlo.',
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
      other: '$countString resultados en esta página',
      one: '1 resultado en esta página',
    );
    return '$_temp0';
  }

  @override
  String get pdfReplaceInfoBody =>
      'El texto nuevo se escribirá sobre el lugar cubierto. El texto original seguirá en el archivo y podrá seguir buscándose y copiándose. Para eliminar texto definitivamente, usa «Tachar».';

  @override
  String get pdfReplaceInfoTitle => 'Sustitución visual';

  @override
  String pdfReplaceNoHit(String query) {
    return 'Sin resultados para «$query».';
  }

  @override
  String pdfReplaceNoHitScan(String pages, String query) {
    return 'Sin resultados para «$query». Nota: la(s) página(s) $pages no tienen capa de texto (escaneo): ahí no se puede buscar.';
  }

  @override
  String pdfReplaceNotSearchedSuffix(String pages) {
    return ' La(s) página(s) $pages no tienen capa de texto (escaneo) y no se han buscado.';
  }

  @override
  String pdfReplaceNoticeableBody(String warnings) {
    return '$warnings\n\nPor ello, la sustitución puede notarse en el documento. ¿Sustituir de todos modos?';
  }

  @override
  String get pdfReplaceNoticeableTitle => 'La sustitución podría notarse';

  @override
  String get pdfReplaceReplacementLabel => 'Texto de sustitución';

  @override
  String get pdfReplaceSearchLabel => 'Texto de búsqueda';

  @override
  String get pdfReplaceSelectHitFirst => 'Selecciona primero un resultado.';

  @override
  String pdfReplaceSelectedBase(int page, String text) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Seleccionado: «$text» (página $pageString';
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
  String get pdfReplaceTitle => 'Sustituir texto (visualmente)';

  @override
  String get pdfSaveSafTooltip => 'Guardar PDF (SAF)';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String get pdfSearchButton => 'Buscar';

  @override
  String get pdfSearchFailed => 'La búsqueda ha fallado';

  @override
  String pdfSelectedElement(String label) {
    return 'Seleccionado: $label';
  }

  @override
  String get pdfShareTooltip => 'Compartir PDF';

  @override
  String get pdfShared => 'El PDF se ha compartido.';

  @override
  String get pdfSignature => 'Firma';

  @override
  String get pdfSizePtLabel => 'Tamaño (pt)';

  @override
  String pdfSizeValue(int size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Tamaño: $sizeString';
  }

  @override
  String get pdfTapPageHint => 'Toca la página …';

  @override
  String get pdfText => 'Texto';

  @override
  String get pdfTextColorLabel => 'Color del texto:';

  @override
  String get pdfToolsCompress => 'Comprimir PDF';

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

    return 'El resultado ($resultBytesString bytes) no es más pequeño que el original ($originalBytesString bytes). No se ha exportado nada: el original sigue siendo el mejor archivo.';
  }

  @override
  String get pdfToolsCompressSubtitle =>
      'Recodificar las páginas como imágenes, con comparación honesta de tamaños';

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
  String get pdfToolsEmbedSignature => 'Incrustar firma';

  @override
  String get pdfToolsEmbedSignatureSubtitle =>
      'Colocar libremente una firma guardada o nueva en la página (no es una firma cualificada)';

  @override
  String get pdfToolsHowBody =>
      'Las páginas se procesan en el dispositivo como imágenes. El resultado es un PDF nuevo sin capa de texto (las páginas no son buscables) y sin los metadatos del original. El original siempre permanece sin cambios.';

  @override
  String get pdfToolsHowTitle => 'Así funcionan las herramientas';

  @override
  String get pdfToolsMerge => 'Combinar PDF';

  @override
  String get pdfToolsMergeSubtitle =>
      'Varios PDF en el orden elegido en un solo PDF';

  @override
  String pdfToolsMerged(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Combinados: $countString PDF → archivo nuevo creado.';
  }

  @override
  String get pdfToolsPro => 'PDF Pro';

  @override
  String get pdfToolsProSubtitle =>
      'Colocar texto, sellos e imágenes, gestionar páginas: la capa de texto se conserva';

  @override
  String get pdfToolsProcessing =>
      'Procesando: los PDF grandes necesitan un momento.';

  @override
  String get pdfToolsRedact => 'Tachar de verdad (redacción)';

  @override
  String get pdfToolsRedactSubtitle =>
      'Las áreas se eliminan como píxeles, no solo se pintan encima';

  @override
  String get pdfToolsSavedSignaturesSubtitle =>
      'Dibujar firmas una vez y usarlas cuantas veces quieras';

  @override
  String get pdfToolsSelectAtLeastTwo => 'Selecciona al menos 2 PDF.';

  @override
  String get pdfToolsTitle => 'Herramientas PDF';

  @override
  String get pdfUnlock => 'Desbloquear';

  @override
  String get redactApply => 'Aplicar';

  @override
  String get redactApplyExport => 'Tachar y exportar como nuevo PDF';

  @override
  String get redactConfirmLabel => 'Tachar';

  @override
  String get redactConfirmMessage =>
      'Las áreas marcadas se tacharán de forma permanente como píxeles en una copia rasterizada de la página. El resultado es un PDF nuevo sin capa de texto; el original permanece sin cambios. Comprueba el resultado antes de compartirlo.';

  @override
  String get redactConfirmTitle => '¿Tachar de verdad?';

  @override
  String get redactDeleteProfileTooltip => 'Eliminar perfil';

  @override
  String get redactDragHint => 'Traza las áreas con el dedo o el ratón:';

  @override
  String get redactFailed => 'El tachado ha fallado';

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
    return 'Las áreas actuales de esta página se sustituirán por las $_temp0 del perfil. Los perfiles son independientes de la página (coordenadas relativas): en páginas con otro formato, las áreas estarán relativamente en el mismo lugar, pero puede que cubran otros contenidos: comprueba las marcas antes de tachar.';
  }

  @override
  String redactProfileApplyTitle(String name) {
    return '¿Aplicar el perfil «$name»?';
  }

  @override
  String redactProfileCorrupt(String name) {
    return 'El perfil «$name» está dañado';
  }

  @override
  String get redactProfileDeleteFailed => 'El perfil no ha podido eliminarse';

  @override
  String redactProfileDeleteMessage(String name) {
    return '¿Eliminar de verdad el perfil «$name»?';
  }

  @override
  String get redactProfileDeleteTitle => '¿Eliminar el perfil?';

  @override
  String redactProfileEmpty(String name) {
    return 'El perfil «$name» no tiene áreas.';
  }

  @override
  String get redactProfileNameLabel =>
      'Nombre del perfil (p. ej., copia del documento de identidad)';

  @override
  String get redactProfileSaveFailed => 'El perfil no ha podido guardarse';

  @override
  String get redactProfileSaveTitle => 'Guardar perfil';

  @override
  String redactProfileSaved(String name) {
    return 'Perfil «$name» guardado.';
  }

  @override
  String get redactProfilesLoadFailed => 'No se han podido cargar los perfiles';

  @override
  String get redactProfilesNote =>
      'Los perfiles son independientes de la página (coordenadas relativas). Aplicarlos sustituye las áreas de la página seleccionada actualmente, siempre solo tras confirmación.';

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

    return 'Denominación del área $indexString';
  }

  @override
  String get redactRemoveRegion => 'Quitar área';

  @override
  String get redactSaveRegionsAsProfile => 'Guardar las áreas como perfil';

  @override
  String get redactSavedProfiles => 'Perfiles guardados';

  @override
  String get redactTitle => 'Tachar de verdad';

  @override
  String get redactVerifyButton => 'Comprobar el tachado (verificación)';

  @override
  String get redactVerifyCoveredTitle => 'Términos cubiertos en el original:';

  @override
  String get redactVerifyFailed => 'La verificación ha fallado';

  @override
  String get redactVerifyImportant =>
      'Importante: la comprobación verifica la capa de texto. No puede ver lo que seguiría siendo legible en la propia imagen: compara la lista de términos de arriba con la imagen del resultado antes de compartirlo.';

  @override
  String get redactVerifyNoText =>
      'Bajo las áreas tachadas no había texto legible (p. ej., escaneo sin capa de texto): la comprobación de texto no ha podido verificar ningún término. Controla tú mismo la imagen del resultado.';

  @override
  String redactVerifyPartial(String terms) {
    return 'Solo cubierto parcialmente: compruébalo en la imagen del resultado: $terms';
  }

  @override
  String get redactVerifyPassed =>
      'Todos los términos cubiertos ya no se encuentran en el resultado.';

  @override
  String get redactVerifyRasterNote =>
      'El resultado es una imagen rasterizada sin capa de texto: ahí los términos no son buscables ni copiables.';

  @override
  String get redactVerifyTitle => 'Verificación del tachado';

  @override
  String redactVerifyWarning(String terms) {
    return 'Aviso: estos términos aún se han encontrado en el resultado: $terms';
  }

  @override
  String get redactWhyBody =>
      'Pintar simplemente encima deja el texto en el PDF: sigue pudiendo copiarse. Aquí la página se renderiza como imagen y las áreas se sustituyen como píxeles. Precio: el resultado es un PDF de imagen sin capa de texto y no buscable. El original siempre permanece sin cambios.';

  @override
  String get redactWhyTitle => '¿Por qué tachar por rasterización?';

  @override
  String get reminderAddButton => 'Añadir recordatorio';

  @override
  String get reminderAnchorContractEnd => 'Fin del contrato';

  @override
  String get reminderAnchorFieldLabel => 'Punto de referencia';

  @override
  String get reminderAnchorNoticeDay => 'Día de rescisión';

  @override
  String reminderBeforeAnchorMissingDate(String anchor, String offset) {
    return '$offset antes del $anchor → falta la fecha de referencia';
  }

  @override
  String reminderChipText(String date, String offset) {
    return '$offset antes → recordatorio el $date';
  }

  @override
  String get reminderValueFieldLabel => 'Valor';

  @override
  String get reminderWholeNumberError =>
      'Introduce un número entero a partir de 1.';

  @override
  String get roomsAdd => 'Habitación';

  @override
  String get roomsAddDefect => 'Añadir desperfecto';

  @override
  String get roomsAddTitle => 'Añadir habitación';

  @override
  String get roomsConditionDefect => 'Desperfectos';

  @override
  String get roomsConditionHeader => 'Estado';

  @override
  String roomsConditionLine(String condition) {
    return 'Estado: $condition';
  }

  @override
  String get roomsConditionOk => 'en orden';

  @override
  String get roomsConditionOpen => 'abierto';

  @override
  String get roomsConditionUninspected => 'no revisado';

  @override
  String get roomsDefectCostHelper =>
      'Para la liquidación de la fianza en la salida; vacío = no cuantificado.';

  @override
  String get roomsDefectCostInvalid => 'Importe no válido (p. ej., 120,50)';

  @override
  String get roomsDefectCostLabel => 'Costes de reparación (opcional)';

  @override
  String roomsDefectDeleteMessage(String title) {
    return 'El desperfecto «$title» se eliminará con todas sus fotos.';
  }

  @override
  String get roomsDefectDeleteTitle => '¿Eliminar el desperfecto?';

  @override
  String get roomsDefectDeleteTooltip => 'Eliminar desperfecto';

  @override
  String get roomsDefectDescLabel => 'Descripción';

  @override
  String get roomsDefectEditTitle => 'Editar desperfecto';

  @override
  String get roomsDefectTitleLabel => 'Denominación *';

  @override
  String get roomsDefectsHeader => 'Desperfectos';

  @override
  String get roomsDeleteRoom => 'Eliminar habitación';

  @override
  String roomsDeleteRoomMessage(String name) {
    return 'La habitación «$name» se eliminará con todos sus desperfectos y fotos.';
  }

  @override
  String get roomsDeleteRoomTitle => '¿Eliminar la habitación?';

  @override
  String get roomsEmpty => 'No hay habitaciones.';

  @override
  String get roomsNameLabel => 'Nombre de la habitación';

  @override
  String get roomsNoDefects => 'Sin desperfectos en esta habitación.';

  @override
  String get roomsNotFound => 'Habitación no encontrada.';

  @override
  String get roomsPhotoImportFailed => 'No se ha podido importar la foto';

  @override
  String get roomsPhotosLoadFailed => 'No se han podido cargar las fotos';

  @override
  String roomsRepairCostLine(String amount) {
    return 'Costes de reparación: $amount';
  }

  @override
  String get roomsRepairCostUnknown => 'Costes de reparación: no cuantificados';

  @override
  String get roomsRoom => 'Habitación';

  @override
  String get roomsTitle => 'Habitaciones y desperfectos';

  @override
  String get save => 'Guardar';

  @override
  String scanBoxNotFound(int boxNumber) {
    final intl.NumberFormat boxNumberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String boxNumberString = boxNumberNumberFormat.format(boxNumber);

    return 'Esta caja no se ha encontrado (caja $boxNumberString).';
  }

  @override
  String scanForeignCode(String code) {
    return 'Código QR ajeno (no se ejecutará):\n$code';
  }

  @override
  String get scanHint =>
      'Mantén la etiqueta de una caja dentro del marco: la caja se abre directamente. Funciona por completo sin conexión.';

  @override
  String get scanTitle => 'Escanear código QR';

  @override
  String get scanTorchTooltip => 'Linterna';

  @override
  String get search => 'Buscar';

  @override
  String get searchBoxGone => 'La caja ya no existe.';

  @override
  String get searchBoxItems => 'Contenido de las cajas';

  @override
  String get searchBoxes => 'Cajas';

  @override
  String get searchChecklist => 'Lista de tareas';

  @override
  String get searchDocuments => 'Documentos';

  @override
  String get searchEmptyPrompt =>
      'Introduce un término para buscar en todos los módulos.';

  @override
  String get searchEntryGone => 'La entrada ya no existe.';

  @override
  String get searchFieldLabel => 'Buscar';

  @override
  String get searchHandovers => 'Entregas';

  @override
  String get searchHintExample =>
      'p. ej., robot de cocina, contrato de alquiler, cambio de domicilio …';

  @override
  String get searchLedger => 'Movimientos';

  @override
  String get searchLocalNote =>
      'La búsqueda se realiza por completo en este dispositivo (índice FTS5). No se envía ningún dato.';

  @override
  String get searchNoDetailPage => 'Este resultado no tiene página de detalle.';

  @override
  String searchNoResults(String query) {
    return 'Sin resultados para «$query».';
  }

  @override
  String get searchOther => 'Otros';

  @override
  String get searchSubscriptions => 'Suscripciones y contratos';

  @override
  String get searchTaskGone => 'La tarea ya no existe.';

  @override
  String get searchTemplateDrafts => 'Borradores de plantillas';

  @override
  String get seedItemBroadcastFee =>
      'Cambiar el domicilio de la tasa de radiodifusión';

  @override
  String get seedItemCarInsurance =>
      'Cambiar el domicilio del vehículo (si lo hay), modificar la dirección en los seguros';

  @override
  String get seedItemDefrostFridge =>
      'Descongelar el frigorífico, consumir los alimentos congelados';

  @override
  String get seedItemDepositReturn =>
      'Hacer seguimiento de la devolución de la fianza de la vivienda antigua';

  @override
  String get seedItemDepositReturnDesc =>
      'Documentarlo en el registro de fianza de la entrega.';

  @override
  String get seedItemHandoverProtocol =>
      'Acta de entrega de la vivienda antigua y la nueva con fotos y firma';

  @override
  String get seedItemInternet =>
      'Cambiar el domicilio de internet/teléfono o contratarlo de nuevo';

  @override
  String get seedItemKeyHandoverDates =>
      'Acordar las fechas de entrega de llaves antigua/nueva';

  @override
  String get seedItemLeaseSigned =>
      'Contrato de alquiler de la vivienda nueva firmado, fianza aclarada';

  @override
  String get seedItemMailForwarding =>
      'Contratar la solicitud de reenvío de correo en Correos';

  @override
  String get seedItemMeterPhotos =>
      'Fotografiar las lecturas de los contadores de la vivienda antigua';

  @override
  String get seedItemMeterPhotosDesc =>
      'Lo mejor es registrarlas directamente en el módulo de entrega.';

  @override
  String get seedItemMovers =>
      'Reservar empresa de mudanzas/transporte u organizar ayudantes';

  @override
  String get seedItemMovingDay =>
      'Día de la mudanza: contar cajas, escaneo QR al cargar/descargar';

  @override
  String get seedItemNamePlates =>
      'Placas con el nombre en el timbre/buzón, revisar la vivienda en busca de desperfectos';

  @override
  String get seedItemNotifyAddress =>
      'Informar de la nueva dirección a la empresa, la mutua y el banco';

  @override
  String get seedItemPackingSupplies =>
      'Conseguir cajas, embalaje y etiquetas; hacer limpieza';

  @override
  String get seedItemRegistration =>
      'Cambio de domicilio en el ayuntamiento (Bürgeramt)';

  @override
  String get seedItemRegistrationDesc =>
      'Plazo habitual: 14 días tras la entrada; compruébalo localmente.';

  @override
  String get seedItemStandingOrders =>
      'Revisar órdenes permanentes y suscripciones con la nueva dirección/costes';

  @override
  String get seedItemTerminateOld =>
      'Rescindir la vivienda antigua dentro del plazo';

  @override
  String get seedItemTerminateOldDesc =>
      'Comprueba el plazo en tu propio contrato de alquiler.';

  @override
  String get seedItemUnpackInventory =>
      '¿Todas las cajas desembaladas? Exportar el inventario para el seguro del hogar';

  @override
  String get seedItemUtilities =>
      'Electricidad/gas: baja en la antigua, alta en la nueva';

  @override
  String get seedItemUtilitiesDesc =>
      'Anota las lecturas de los contadores el día de la entrega (módulo de entrega).';

  @override
  String get seedKeyTypeBasement => 'Sótano';

  @override
  String get seedKeyTypeFlat => 'Vivienda';

  @override
  String get seedKeyTypeFrontDoor => 'Puerta principal';

  @override
  String get seedKeyTypeGarage => 'Garaje';

  @override
  String get seedKeyTypeMailbox => 'Buzón';

  @override
  String get seedKeyTypeOther => 'Otros';

  @override
  String get seedRoomBalcony => 'Balcón/terraza';

  @override
  String get seedRoomBasement => 'Sótano';

  @override
  String get seedRoomBathroom => 'Baño';

  @override
  String get seedRoomBedroom => 'Dormitorio';

  @override
  String get seedRoomGarage => 'Garaje/plaza de aparcamiento';

  @override
  String get seedRoomHallway => 'Pasillo';

  @override
  String get seedRoomKidsRoom => 'Habitación infantil';

  @override
  String get seedRoomKitchen => 'Cocina';

  @override
  String get seedRoomLivingRoom => 'Salón';

  @override
  String get seedRoomOffice => 'Despacho';

  @override
  String get seedRoomStorage => 'Trastero';

  @override
  String get seedRoomWc => 'Aseo';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsBackupReminderSubtitle =>
      'Aviso cuando nunca se ha creado una copia o han pasado más de 30 días desde la última.';

  @override
  String get settingsBackupReminderTitle =>
      'Recordatorio de copia en la pantalla de inicio';

  @override
  String get settingsBrowserOpenFailed =>
      'No se ha podido abrir el navegador: accede manualmente a la dirección de arriba.';

  @override
  String get settingsCheckUpdates => 'Buscar actualizaciones';

  @override
  String get settingsCopyDiagnostics => 'Copiar información de diagnóstico';

  @override
  String get settingsCopyDiagnosticsSubtitle =>
      'Copia la versión de la app y la información del dispositivo en el portapapeles. No se envía nada automáticamente.';

  @override
  String get settingsDiagnosticsCopied => 'Información de diagnóstico copiada.';

  @override
  String settingsDiagnosticsInfo(int build, int schema, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);
    final intl.NumberFormat schemaNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String schemaString = schemaNumberFormat.format(schema);

    return 'UmzugTresor $version (compilación $buildString)\nVersión del esquema: $schemaString\nPlataforma: Android (sin conexión)';
  }

  @override
  String get settingsForceOfflineSubtitle =>
      'Bloquea por completo la comprobación de actualizaciones: no se produce ningún acceso a internet, tampoco con «Buscar actualizaciones».';

  @override
  String get settingsForceOfflineTitle => 'Forzar el modo sin conexión';

  @override
  String get settingsInstalledVersion => 'Versión instalada';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageHint =>
      'Idioma de la interfaz de la app. «Idioma del sistema» adopta el idioma de tu dispositivo si es compatible; si no, inglés.';

  @override
  String get settingsLanguageSystem => 'Idioma del sistema';

  @override
  String get settingsOpenReleasePage => 'Abrir la página de la versión';

  @override
  String get settingsReminderLeadEmpty =>
      'Introduce al menos un adelanto válido.';

  @override
  String get settingsReminderLeadHelper =>
      'P. ej., «14,3» = 14 y 3 días antes del plazo. Se usan alarmas inexactas (no un despertador exacto); los recordatorios llegan hacia las 09:00.';

  @override
  String get settingsReminderLeadInvalid =>
      'Introduce solo números enteros separados por comas: no se ha guardado.';

  @override
  String get settingsReminderLeadLabel =>
      'Adelanto del recordatorio (días, separados por comas)';

  @override
  String get settingsReminderLeadSaved => 'Adelanto guardado.';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsSectionDiagnostics => 'Diagnóstico';

  @override
  String get settingsSectionPhotos => 'Fotos';

  @override
  String get settingsSectionReminders => 'Recordatorios';

  @override
  String get settingsSectionUpdates => 'Actualizaciones';

  @override
  String get settingsStripExifSubtitle =>
      'Elimina, entre otros, las posiciones GPS de las fotos importadas. Puede cambiarse por foto en el diálogo de importación.';

  @override
  String get settingsStripExifTitle =>
      'Eliminar datos EXIF al importar (predeterminado)';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String settingsUpdateAvailable(String version) {
    return 'La versión $version está disponible';
  }

  @override
  String settingsUpdateAvailableMessage(String version) {
    return 'La versión $version está disponible.';
  }

  @override
  String get settingsUpdateBlockedOffline =>
      'La comprobación de actualizaciones está bloqueada por el modo sin conexión forzado.';

  @override
  String get settingsUpdateCheckFailed =>
      'Comprobación no posible ahora mismo (sin red o servidor inalcanzable): la app sigue funcionando sin conexión con normalidad.';

  @override
  String get settingsUpdateInfoText =>
      'La app funciona por completo sin conexión. Solo la comprobación de actualizaciones usa internet: descarga un pequeño archivo de versión y compara la versión; no se envía ningún dato de tu dispositivo. Las actualizaciones las descargas tú mismo desde la página de la versión; la app no instala nada por sí sola.';

  @override
  String get settingsUpdateUpToDate => 'Estás al día.';

  @override
  String settingsVersionBuild(int build, String version) {
    final intl.NumberFormat buildNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String buildString = buildNumberFormat.format(build);

    return '$version (compilación $buildString)';
  }

  @override
  String get signAnyway => 'Firmar de todos modos';

  @override
  String get signBackToCheck => 'Volver a la revisión';

  @override
  String get signBothRequired =>
      'Se necesitan ambas firmas (firma correctamente, no te limites a tocar).';

  @override
  String get signChooseTitle => 'Elegir firma';

  @override
  String get signClearSignature => 'Borrar firma';

  @override
  String get signConfirmMessage =>
      'Tras firmar, el acta quedará bloqueada y ya no podrá modificarse. La cadena de hashes se congelará. Después, las correcciones solo serán posibles como nueva versión.';

  @override
  String get signConfirmTitle => '¿Firmar la entrega?';

  @override
  String signCreatedOn(String date) {
    return 'Creada el $date';
  }

  @override
  String signDeleteMessage(String name) {
    return 'La firma «$name» se eliminará con sus archivos. Los PDF ya creados permanecerán sin cambios.';
  }

  @override
  String get signDeleteTitle => '¿Eliminar la firma?';

  @override
  String get signDeleteTooltip => 'Eliminar firma';

  @override
  String get signDeleted => 'Firma eliminada.';

  @override
  String get signDisclaimerShort =>
      'Las firmas son firmas electrónicas simples y no una firma electrónica cualificada según eIDAS. La cadena de hashes hace reconocibles las modificaciones posteriores.';

  @override
  String get signDisclaimerTime =>
      'Nota: las indicaciones de hora proceden del reloj del dispositivo y no son a prueba de falsificaciones. Las firmas no son una firma electrónica cualificada según eIDAS.';

  @override
  String get signDrawNew => 'Dibujar una nueva';

  @override
  String get signDrawNewEllipsis => 'Dibujar una nueva …';

  @override
  String get signDrawTitle => 'Dibujar firma';

  @override
  String get signEmptyOrTooShort => 'La firma está vacía o es demasiado corta.';

  @override
  String get signEmptyText =>
      'Aún no hay ninguna firma guardada.\nDibuja una firma y úsala cuantas veces quieras para incrustarla en PDF.';

  @override
  String get signFileMissing => '¡Falta el archivo!';

  @override
  String get signImageNote =>
      'La firma se insertará como imagen. No es una firma digital (criptográfica).';

  @override
  String get signIncompleteText =>
      'Aún faltan estos puntos. Puedes volver ahora a la revisión o firmar de todos modos conscientemente.';

  @override
  String get signIncompleteTitle => 'El acta aún está incompleta';

  @override
  String get signInfoBody =>
      'Dibújala una vez y colócala cuantas veces quieras en páginas PDF. Solo se guarda el dibujo de trazos (transparente): no es una firma electrónica cualificada según eIDAS.';

  @override
  String get signInfoTitle => '¿Para qué sirven las firmas guardadas?';

  @override
  String get signIntro =>
      'Ambas partes firman directamente en el dispositivo. Después se calculará la cadena de hashes y la entrega quedará bloqueada.';

  @override
  String signLandlordSignature(String name) {
    return 'Firma del arrendador/a ($name)';
  }

  @override
  String get signNameHint => 'p. ej., mi nombre';

  @override
  String get signNameLabel => 'Nombre de la firma';

  @override
  String get signNameRequired => 'Introduce un nombre para la firma.';

  @override
  String get signNavSubtitleSigned =>
      'Comprobar las firmas y la cadena de hashes';

  @override
  String get signNavSubtitleUnsigned =>
      'El inquilino/a y el arrendador/a firman, congelar la cadena de hashes';

  @override
  String get signNoneYetLong =>
      'Aún no hay ninguna firma guardada: crea primero una en «Firmas guardadas».';

  @override
  String get signNoneYetShort =>
      'Aún no hay ninguna firma guardada: crea primero una.';

  @override
  String get signNowButton => 'Firmar ahora y bloquear';

  @override
  String get signPadLabel => 'Firma';

  @override
  String get signPlaceTitle => 'Colocar firma';

  @override
  String get signRenderFailed => 'La firma no ha podido renderizarse.';

  @override
  String get signSaved => 'Firma guardada.';

  @override
  String get signSavedFile => 'Firma guardada (archivo SVG)';

  @override
  String get signSavedTitle => 'Firmas guardadas';

  @override
  String get signSignedSubtitle => 'Esta entrega está bloqueada.';

  @override
  String get signSignedTitle => 'Firmado';

  @override
  String get signSigningButton => 'Firmando …';

  @override
  String get signSuccess => 'Entrega firmada y bloqueada.';

  @override
  String signTenantSignature(String name) {
    return 'Firma del inquilino/a ($name)';
  }

  @override
  String get signTitle => 'Firmar';

  @override
  String get signUndoStroke => 'Deshacer el último trazo';

  @override
  String get signViewTitle => 'Ver las firmas';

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
      other: '$wordsString palabras',
      one: '1 palabra',
    );
    String _temp2 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$linesString líneas',
      one: '1 línea',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get statsZeroChars => '0 caracteres';

  @override
  String storageDeleteExportMessage(String name) {
    return '«$name» se eliminará definitivamente.';
  }

  @override
  String get storageDeleteExportTitle => '¿Eliminar la exportación?';

  @override
  String get storageDeleteExportTooltip => 'Eliminar exportación';

  @override
  String storageDeleteFileMessage(String path) {
    return '«$path» se eliminará definitivamente. Esto no se puede deshacer.';
  }

  @override
  String get storageDeleteFileTitle => '¿Eliminar el archivo?';

  @override
  String get storageDeleteFileTooltip => 'Eliminar archivo';

  @override
  String get storageEmptyReport => 'No hay informe disponible.';

  @override
  String get storageExportsSection => 'Exportaciones';

  @override
  String get storageHealthSubtitle =>
      'Comprobación avanzada: base de datos, índice de búsqueda, archivos, cadenas de hashes, permisos, estado de actualización y sin conexión. De solo lectura; reparaciones solo mediante acción expresa.';

  @override
  String get storageIntegrityError => 'Integridad de la base de datos: ERROR';

  @override
  String get storageIntegrityNote =>
      'Comprobado con PRAGMA integrity_check. Si hay errores, restaura una copia desde un archivo intacto.';

  @override
  String get storageIntegrityOk => 'Integridad de la base de datos: correcta';

  @override
  String storageMediaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString archivos multimedia',
      one: '1 archivo multimedia',
    );
    return '$_temp0';
  }

  @override
  String get storageNoExports => 'No hay archivos de exportación.';

  @override
  String get storageNoOrphans => 'No se han encontrado huérfanos.';

  @override
  String storageOrphanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString archivos sin referencia',
      one: '1 archivo sin referencia',
    );
    return '$_temp0';
  }

  @override
  String get storageOrphanNote =>
      'Estos archivos ya no los usa ninguna entrada. Eliminarlos es definitivo.';

  @override
  String get storageOrphansSection =>
      'Archivos multimedia sin referencia (huérfanos)';

  @override
  String get storageTitle => 'Almacenamiento e integridad';

  @override
  String storageTotalSize(String size) {
    return 'Tamaño total: $size';
  }

  @override
  String get subAddTitle => 'Añadir suscripción';

  @override
  String get subAmountLabel => 'Importe';

  @override
  String subApproxPerMonth(String amount) {
    return '(≈ $amount/mes)';
  }

  @override
  String get subBillingLabel => 'Facturación';

  @override
  String subCancelBySuffix(String date) {
    return '\nRescindir hasta el: $date';
  }

  @override
  String get subCycleHalfyearly => 'semestral';

  @override
  String get subCycleMonthly => 'mensual';

  @override
  String get subCycleQuarterly => 'trimestral';

  @override
  String get subCycleWeekly => 'semanal';

  @override
  String get subCycleYearly => 'anual';

  @override
  String get subDeadlinePassedSuffix => ' — ¡plazo vencido!';

  @override
  String subDeleteMessage(String title) {
    return 'La suscripción «$title» se eliminará.';
  }

  @override
  String get subDeleteTitle => '¿Eliminar la suscripción?';

  @override
  String get subEditTitle => 'Editar suscripción';

  @override
  String get subEmpty =>
      'No hay suscripciones ni contratos registrados.\nIntroduce tus contratos en curso para tener a la vista los costes mensuales y anuales y los plazos de preaviso.';

  @override
  String get subFab => 'Suscripción';

  @override
  String subMarkCancelledMessage(String title) {
    return 'La suscripción «$title» se marcará como rescindida y ya no contará en la carga mensual.';
  }

  @override
  String get subMarkCancelledTitle => '¿Marcar como rescindida?';

  @override
  String get subMarkCancelledTooltip => 'Marcar como rescindida';

  @override
  String get subMonthlyTotalTitle => 'Carga mensual de todas las suscripciones';

  @override
  String get subNextRenewalLabel => 'Próxima renovación / fin del contrato';

  @override
  String get subNotFound => 'Suscripción no encontrada.';

  @override
  String subNoticeDeadlineLine(String deadline, String renewal) {
    return 'Rescisión a más tardar el: $deadline (renovación: $renewal)';
  }

  @override
  String get subNoticePeriodHelper =>
      '«Rescindir hasta» = renovación menos plazo.';

  @override
  String subPerYear(String amount) {
    return 'por año: $amount';
  }

  @override
  String subProjection(String monthly, String yearly) {
    return 'Proyección: $monthly al mes · $yearly al año';
  }

  @override
  String get subProviderLabel => 'Proveedor';

  @override
  String subRenewalSuffix(String date) {
    return '\nRenovación: $date';
  }

  @override
  String get subTitle => 'Suscripciones y contratos';

  @override
  String get termAidCatAll => 'Todos';

  @override
  String get termAidCatBehoerde => 'Administraciones y justificantes';

  @override
  String get termAidCatGeld => 'Dinero y fianza';

  @override
  String get termAidCatUebergabe => 'Entrega';

  @override
  String get termAidCatUmzug => 'Mudanza y logística';

  @override
  String get termAidCatVertrag => 'Contrato y rescisión';

  @override
  String get termAidDisclaimer =>
      'Orientación breve para el día a día: no es asesoramiento jurídico.';

  @override
  String get termAidEntrySubtitle =>
      'Términos técnicos alemanes traducidos y explicados brevemente';

  @override
  String get termAidExplanationLabel => 'Explicación en alemán';

  @override
  String get termAidGermanLabel => 'Término alemán';

  @override
  String get termAidIntro =>
      'Términos técnicos alemanes sobre alquiler y mudanzas, traducidos y explicados brevemente, para que puedas clasificar correctamente cartas, contratos y documentos.';

  @override
  String get termAidNoResults => 'No se ha encontrado ningún término.';

  @override
  String get termAidSearchHint => 'Buscar término …';

  @override
  String get termAidTitle => 'Ayuda de términos en alemán';

  @override
  String tplAddEntry(String label) {
    return '$label: añadir entrada';
  }

  @override
  String get tplAddItem => 'Añadir partida';

  @override
  String get tplAlignCenter => 'Centrado';

  @override
  String get tplAlignLeft => 'Izquierda';

  @override
  String get tplApply => 'Aplicar';

  @override
  String get tplChangeDesign => 'Cambiar de diseño';

  @override
  String get tplChoosePhoto => 'Elegir foto';

  @override
  String get tplContinueToForm => 'Continuar al formulario';

  @override
  String get tplContinueToText => 'Continuar al texto';

  @override
  String get tplCreatePdf => 'Crear PDF';

  @override
  String get tplCustomRateHint => 'p. ej., 8,5';

  @override
  String get tplCustomRateLabel => 'Tipo propio (en porcentaje)';

  @override
  String get tplDesignIntro =>
      'Elige primero un diseño. Puedes cambiarlo después con los mismos datos.';

  @override
  String get tplDocumentGone => 'Este documento ya no existe.';

  @override
  String get tplDocumentNotFound => 'Documento no encontrado';

  @override
  String get tplDocumentTextLabel =>
      'Texto del documento (libremente editable)';

  @override
  String tplEntryNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Entrada $numberString';
  }

  @override
  String get tplExport => 'Exportar';

  @override
  String get tplExportCancelled => 'Exportación cancelada.';

  @override
  String get tplFillAtLeastOneItem => 'Rellena al menos una partida.';

  @override
  String tplFillField(String label) {
    return 'Rellena «$label».';
  }

  @override
  String get tplFullTextNote =>
      'Siempre se adopta el texto completo en el PDF.';

  @override
  String get tplItemDescription => 'Descripción';

  @override
  String tplItemNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Partida $numberString';
  }

  @override
  String get tplItemQuantity => 'Cantidad';

  @override
  String get tplItemUnitPrice => 'Precio unitario';

  @override
  String get tplItems => 'Partidas';

  @override
  String get tplPdfSaved => 'PDF guardado.';

  @override
  String get tplPdfSavedToVault => 'PDF guardado en la caja fuerte.';

  @override
  String get tplPdfShared => 'El PDF se ha compartido.';

  @override
  String get tplPhotoTaken => 'Foto adoptada.';

  @override
  String get tplRemoveEntry => 'Quitar entrada';

  @override
  String get tplRemoveItem => 'Quitar partida';

  @override
  String tplRequiredFieldMissing(String label) {
    return 'Falta un campo obligatorio: $label';
  }

  @override
  String get tplReset => 'Restablecer';

  @override
  String get tplSaveToVault => 'Guardar en la caja fuerte';

  @override
  String get tplSaveToVaultAgain => 'Guardar de nuevo en la caja fuerte';

  @override
  String get tplSavedInVaultBanner =>
      'Este PDF está guardado en la caja fuerte.';

  @override
  String get tplShare => 'Compartir';

  @override
  String get tplSmallBusinessNote => 'Pequeña empresa (§ 19 UStG): sin IVA.';

  @override
  String get tplStepDesign => 'Diseño';

  @override
  String get tplStepForm => 'Formulario';

  @override
  String tplStepIndicator(String name, int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Paso $stepString de $totalString: $name';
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
    return 'Neto $net · IVA $vat';
  }

  @override
  String get tplTypoAccentColor => 'Color de acento/banda de cabecera';

  @override
  String get tplTypoBodyText => 'Texto corrido';

  @override
  String get tplTypoBodyWeight => 'Grosor del texto';

  @override
  String get tplTypoCustomColorLabel => 'Color propio (hex, p. ej., 37474F)';

  @override
  String get tplTypoDefault => 'Estándar';

  @override
  String tplTypoDesignNote(String name) {
    return 'Diseño: $name — los cambios se guardan con el borrador.';
  }

  @override
  String get tplTypoFontFamily => 'Familia de fuentes';

  @override
  String get tplTypoFontSizeTotal => 'Tamaño de fuente total';

  @override
  String get tplTypoHeaderAlign => 'Alineación de la cabecera';

  @override
  String get tplTypoHeadingLetterSpacing => 'Interletraje de los encabezados';

  @override
  String get tplTypoHeadingWeight => 'Grosor de los encabezados';

  @override
  String get tplTypoHeadings => 'Encabezados';

  @override
  String get tplTypoLineSpacing => 'Interlineado';

  @override
  String get tplTypoOverflowWarning =>
      'Nota: el tamaño elegido es muy grande. Por ello, las secciones largas pueden fluir a más páginas o desbordarse en diseños fijos (barra lateral/banda de cabecera): la vista previa muestra el resultado sin cambios.';

  @override
  String tplTypoPtValue(String value) {
    return '$value pt';
  }

  @override
  String get tplTypoTextColor => 'Color del texto';

  @override
  String get tplTypography => 'Tipografía';

  @override
  String get tplWeightBold => 'Negrita';

  @override
  String get tplWeightLight => 'Ligero';

  @override
  String get tplWeightMedium => 'Medio';

  @override
  String get tplWeightRegular => 'Normal';

  @override
  String get tplWeightThin => 'Fino';

  @override
  String get unitDays => 'Días';

  @override
  String get unitMonths => 'Meses';

  @override
  String get unitWeeks => 'Semanas';

  @override
  String get vaultCategoryContract => 'Contrato';

  @override
  String get vaultCategoryIdCopy => 'Documento de identidad/copia';

  @override
  String get vaultCategoryInsurance => 'Seguro';

  @override
  String get vaultCategoryInvoice => 'Factura';

  @override
  String get vaultCategoryOther => 'Otros';

  @override
  String get vaultCategoryWarranty => 'Garantía';

  @override
  String get vaultCreateImportFile => 'Importar archivo';

  @override
  String get vaultCreateImportFileSubtitle =>
      'Guardar un archivo existente (PDF, imagen, texto …) en la caja fuerte';

  @override
  String get vaultCreateNewTextDoc => 'Nuevo documento de texto';

  @override
  String get vaultCreateNewTextDocSubtitle =>
      'Escribir en el editor, con formato, tablas e imágenes, editable en cualquier momento';

  @override
  String vaultDocCancelBySuffix(String date) {
    return ' · rescindir hasta el $date';
  }

  @override
  String vaultDocEndsSuffix(String date) {
    return ' · termina el $date';
  }

  @override
  String get vaultDocReminderOnSuffix => ' · recordatorio activado';

  @override
  String get vaultDocumentFab => 'Documento';

  @override
  String get vaultEmergencyTileSubtitle =>
      'Datos de emergencia como PDF imprimible';

  @override
  String get vaultEmptyCategory => 'No hay documentos en esta categoría.';

  @override
  String get vaultEmptyDocuments =>
      'Aún no hay documentos en la caja fuerte.\nLos documentos se importan mediante el selector de archivos y permanecen en el dispositivo.';

  @override
  String get vaultFilterAll => 'Todos';

  @override
  String get vaultNotes => 'Notas';

  @override
  String get vaultNotificationsNotAllowed =>
      'Las notificaciones no están permitidas: el plazo seguirá visible en la app, pero no llegará ningún recordatorio.';

  @override
  String get vaultPdfToolsTile => 'Herramientas PDF';

  @override
  String get vaultPdfToolsTileSubtitle =>
      'Combinar, comprimir, incrustar firma, tachar de verdad';

  @override
  String get vaultSaving => 'Guardando …';

  @override
  String get vaultShare => 'Compartir';

  @override
  String get vaultStatus => 'Estado';

  @override
  String get vaultSubsTileSubtitle =>
      'Costes mensuales/anuales y plazos de preaviso';

  @override
  String get vaultTitle => 'Caja fuerte y plazos';

  @override
  String get vaultTitleRequired => 'Introduce un título';

  @override
  String get vaultUnitLabel => 'Unidad';

  @override
  String get csvAddColumn => 'Añadir columna';

  @override
  String get csvAddRow => 'Añadir fila';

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

    return 'Celda $rowString, $colString';
  }

  @override
  String get csvDeleteColumn => 'Eliminar columna';

  @override
  String get csvDeleteRow => 'Eliminar fila';

  @override
  String get csvEditorTitle => 'Editor de tablas';

  @override
  String get csvExportCsv => 'Exportar como CSV';

  @override
  String get csvExportPdf => 'Exportar como PDF';

  @override
  String get csvFilterHint => 'Filtro (filtrar filas)';

  @override
  String get csvFormulaHint =>
      'Nota: El contenido que comienza con =, +, - o @ se neutraliza como texto al exportar.';

  @override
  String get csvFormulaWarning =>
      'Algunas celdas comienzan con =, +, - o @. Al guardar y exportar, se neutralizan como texto para que los programas de hojas de cálculo no las ejecuten como fórmulas.';

  @override
  String get csvFormulaWarningTitle => 'Protección de fórmulas activa';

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

    return 'Separador: $delimiter · Codificación: $encoding · $rowsString filas · $colsString columnas';
  }

  @override
  String csvPreviewTruncated(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'La vista previa está limitada a las primeras $countString filas.';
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

    return 'La tabla tiene $cellsString celdas — el editor admite como máximo $maxString celdas.';
  }

  @override
  String get docEditRaw => 'Editar texto en bruto';

  @override
  String get docFind => 'Buscar';

  @override
  String get docFindHint => 'Texto de búsqueda';

  @override
  String get docFindNext => 'Siguiente';

  @override
  String get docFindPrevious => 'Anterior';

  @override
  String get docNoMatches => 'Sin coincidencias';

  @override
  String get docReplace => 'Reemplazar';

  @override
  String get docReplaceAll => 'Reemplazar todo';

  @override
  String get docReplaceHint => 'Reemplazo';

  @override
  String docReplacedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Se realizaron $countString reemplazos.';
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

    return 'Encabezado $levelString';
  }

  @override
  String get docxStructHint =>
      'Toca un bloque para editar su texto. El formato y las imágenes se conservan.';

  @override
  String get docxStructListItem => 'Elemento de lista';

  @override
  String get docxStructParagraph => 'Párrafo';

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

    return 'Tabla ($rowsString filas, $colsString columnas)';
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

    return 'Celda $rowString, $colString';
  }

  @override
  String get docxStructTitle => 'Editor de estructura';

  @override
  String docxStructTooLarge(int paragraphs, int max) {
    final intl.NumberFormat paragraphsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String paragraphsString = paragraphsNumberFormat.format(paragraphs);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'El documento tiene $paragraphsString párrafos — el editor de estructura admite como máximo $maxString párrafos.';
  }

  @override
  String get errCsvUnclosedQuote =>
      'El archivo CSV contiene una comilla sin cerrar.';

  @override
  String get errTextOddUtf16Length =>
      'El archivo de texto está dañado (número impar de bytes para UTF-16).';

  @override
  String get errZipEntryTooLarge =>
      'Una entrada del archivo es demasiado grande.';

  @override
  String get errZipInvalid => 'El archivo no es un ZIP válido.';

  @override
  String get errZipSuspiciousRatio =>
      'El archivo tiene una relación de compresión sospechosa y fue rechazado.';

  @override
  String get errZipTooLarge => 'El archivo es demasiado grande en total.';

  @override
  String get errZipTooManyEntries => 'El archivo contiene demasiadas entradas.';

  @override
  String get errZipUnsafeName =>
      'El archivo contiene un nombre de archivo no seguro y fue rechazado.';

  @override
  String extDocEncodingInfo(String encoding, String lineEnding, int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Codificación: $encoding · Fin de línea: $lineEnding · Versión $versionString';
  }

  @override
  String get extDocImportedLabel => 'Importado';

  @override
  String get extDocLegacyFormat =>
      'Este formato antiguo (.doc/.odt) solo puede almacenarse y compartirse. Para editarlo, conviértelo primero a un formato moderno (p. ej., DOCX).';

  @override
  String get extDocLegacyTitle => 'Formato antiguo — solo visualización';

  @override
  String get extDocOpenEditor =>
      'Abrir en el editor (se conserva la codificación)';

  @override
  String get extDocProvenanceTitle => 'Origen';

  @override
  String get extDocReadFailed => 'No se pudo leer el archivo.';

  @override
  String get extDocRedo => 'Rehacer';

  @override
  String get extDocSaveBackFailed =>
      'No se pudo guardar en el original — se guardó la copia de la caja fuerte.';

  @override
  String get extDocSaveBackNoGrant =>
      'Sin permiso de escritura para el original — se guardó la copia de la caja fuerte.';

  @override
  String get extDocSaveToOriginal => 'Guardar en el original';

  @override
  String get extDocSavedToOriginal =>
      'Guardado en el original y en la caja fuerte.';

  @override
  String get extDocTooLarge => 'El archivo es demasiado grande para abrirlo.';

  @override
  String get extDocTooLargeForEditor =>
      'El archivo es demasiado grande para el editor.';

  @override
  String get extDocUndo => 'Deshacer';

  @override
  String get extDocUnsupported =>
      'Este formato solo puede almacenarse y compartirse.';

  @override
  String get extDocVersionLabel => 'Versión';
}
