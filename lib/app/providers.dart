/// Zentrale Riverpod-Provider: Datenbank, Medienablage, DAOs und Services.
/// In Tests über ProviderScope.overrides ersetzbar (Spezifikation §4.1).
library;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/daos/handover_dao.dart';
import '../core/database/daos/ledger_dao.dart';
import '../core/database/daos/move_dao.dart';
import '../core/database/daos/search_dao.dart';
import '../core/database/daos/settings_dao.dart';
import '../core/database/daos/signature_dao.dart';
import '../core/database/daos/template_dao.dart';
import '../core/database/daos/vault_dao.dart';
import '../core/database/database.dart';
import '../core/media/media_store.dart';
import '../core/media/photo_import_service.dart';
import '../core/notifications/reminder_scheduler.dart';
import '../features/handover/application/handover_service.dart';
import '../features/settings/application/backup_service.dart';
import '../features/vault/application/document_file_service.dart';
import '../features/vault/application/reminder_sync.dart';
import '../features/vault/application/pdf_tools_service.dart';
import '../features/vault/application/pdf_pro_service.dart';
import '../features/vault/application/signature_service.dart';

/// Die geöffnete App-Datenbank (wird in main() gesetzt).
final databaseProvider = Provider<AppDatabase>((ref) {
  throw StateError('databaseProvider muss in main() überschrieben werden.');
});

/// Die Medienablage (wird in main() gesetzt).
final mediaStoreProvider = Provider<MediaStore>((ref) {
  throw StateError('mediaStoreProvider muss in main() überschrieben werden.');
});

final moveDaoProvider = Provider<MoveDao>(
  (ref) => MoveDao(ref.watch(databaseProvider)),
);

final handoverDaoProvider = Provider<HandoverDao>(
  (ref) => HandoverDao(ref.watch(databaseProvider)),
);

final vaultDaoProvider = Provider<VaultDao>(
  (ref) => VaultDao(ref.watch(databaseProvider)),
);

final ledgerDaoProvider = Provider<LedgerDao>(
  (ref) => LedgerDao(ref.watch(databaseProvider)),
);

final searchDaoProvider = Provider<SearchDao>(
  (ref) => SearchDao(ref.watch(databaseProvider)),
);

final signatureDaoProvider = Provider<SignatureDao>(
  (ref) => SignatureDao(ref.watch(databaseProvider)),
);

final templateDaoProvider = Provider<TemplateDao>(
  (ref) => TemplateDao(ref.watch(databaseProvider)),
);

/// Gespeicherte Vorlagen-Dokumente (§10.10), neueste zuerst.
final templateDocumentsProvider =
    StreamProvider<List<TemplateDocumentRow>>((ref) {
  return ref.watch(templateDaoProvider).watchDocuments();
});

final settingsDaoProvider = Provider<SettingsDao>(
  (ref) => SettingsDao(ref.watch(databaseProvider)),
);

final handoverServiceProvider = Provider<HandoverService>(
  (ref) => HandoverService(
    dao: ref.watch(handoverDaoProvider),
    ledgerDao: ref.watch(ledgerDaoProvider),
    mediaStore: ref.watch(mediaStoreProvider),
  ),
);

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(
    db: ref.watch(databaseProvider),
    mediaStore: ref.watch(mediaStoreProvider),
  ),
);

final documentFileServiceProvider = Provider<DocumentFileService>(
  (ref) => DocumentFileService(
    mediaStore: ref.watch(mediaStoreProvider),
    dao: ref.watch(vaultDaoProvider),
  ),
);

final pdfToolsServiceProvider = Provider<PdfToolsService>(
  (ref) => PdfToolsService(mediaStore: ref.watch(mediaStoreProvider)),
);

final pdfProServiceProvider = Provider<PdfProService>(
  (ref) => PdfProService(mediaStore: ref.watch(mediaStoreProvider)),
);

final signatureServiceProvider = Provider<SignatureService>(
  (ref) => SignatureService(
    dao: ref.watch(signatureDaoProvider),
    mediaStore: ref.watch(mediaStoreProvider),
  ),
);

final photoImportServiceProvider = Provider<PhotoImportService>(
  (ref) => PhotoImportService(ref.watch(mediaStoreProvider)),
);

final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => ReminderScheduler(FlutterLocalNotificationsPlugin()),
);

/// Gemeinsamer Erinnerungs-Abgleich für Dokumente und Abos (§12, v4).
final reminderSyncProvider = Provider<ReminderSync>(
  (ref) => ReminderSync(
    scheduler: ref.watch(reminderSchedulerProvider),
    vaultDao: ref.watch(vaultDaoProvider),
    settingsDao: ref.watch(settingsDaoProvider),
  ),
);

/// Theme-Modus aus den Einstellungen: system | light | dark.
final themeModeSettingProvider = StreamProvider<String?>((ref) {
  return ref.watch(settingsDaoProvider).watch(SettingKeys.themeMode);
});

/// EXIF-Strip-Standard aus den Einstellungen (Standard: an).
final stripExifSettingProvider = StreamProvider<bool>((ref) async* {
  final dao = ref.watch(settingsDaoProvider);
  yield await dao.getBool(SettingKeys.stripExif, defaultValue: true);
  yield* dao
      .watch(SettingKeys.stripExif)
      .map((v) => v == null ? true : (v == 'true' || v == '1'));
});
