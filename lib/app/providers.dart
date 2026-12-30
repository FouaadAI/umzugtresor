/// Zentrale Riverpod-Provider: Datenbank, Medienablage, DAOs und Services.
/// In Tests über ProviderScope.overrides ersetzbar (Spezifikation §4.1).
library;

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../core/contracts/editor/editor_ports.dart';
import '../core/database/daos/external_document_dao.dart';
import '../core/database/daos/handover_dao.dart';
import '../core/database/daos/ledger_dao.dart';
import '../core/database/daos/move_dao.dart';
import '../core/database/daos/search_dao.dart';
import '../core/database/daos/settings_dao.dart';
import '../core/database/daos/signature_dao.dart';
import '../core/database/daos/template_dao.dart';
import '../core/database/daos/vault_dao.dart';
import '../core/database/database.dart';
import '../core/editor/docx_export.dart';
import '../core/editor/markdown_export.dart';
import '../core/editor/pdf_export.dart';
import '../core/external/external_document_channel.dart';
import '../core/contracts/l10n/term_aid.dart';
import '../core/l10n/app_locales.dart';
import '../core/l10n/asset_term_aid_port.dart';
import '../core/media/media_store.dart';
import '../core/media/photo_import_service.dart';
import '../core/notifications/reminder_scheduler.dart';
import '../core/update/update_service.dart';
import '../l10n/generated/app_localizations.dart';
import '../features/documents/application/document_edit_service.dart';
import '../features/documents/application/external_document_router.dart';
import '../features/handover/application/handover_service.dart';
import '../features/html_templates/application/html_template_service.dart';
import '../features/settings/application/backup_service.dart';
import '../features/vault/application/document_file_service.dart';
import '../features/vault/application/reminder_sync.dart';
import '../features/vault/application/pdf_tools_service.dart';
import '../features/vault/application/pdf_pro_service.dart';
import '../features/vault/application/utdoc_store.dart';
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

/// HTML-Vorlagen-Engine (§10.12): Pakete, Entwürfe, FTS-Pflege.
final htmlTemplateServiceProvider = Provider<HtmlTemplateService>(
  (ref) => HtmlTemplateService(),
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

/// Herkunfts-/Versions-Metadaten extern geöffneter Dokumente (§10.21).
final externalDocumentDaoProvider = Provider<ExternalDocumentDao>(
  (ref) => ExternalDocumentDao(ref.watch(databaseProvider)),
);

/// Native „Öffnen mit…"-Brücke (§10.21). In Tests durch einen Fake
/// ersetzbar; ohne native Seite (Desktop) bleibt sie passiv.
final externalDocumentChannelProvider = Provider<ExternalDocumentChannel>(
  (ref) => MethodChannelExternalDocuments(),
);

/// Zentraler Router für extern geöffnete Dokumente (§10.21).
final externalDocumentRouterProvider = Provider<ExternalDocumentRouter>(
  (ref) => ExternalDocumentRouter(
    channel: ref.watch(externalDocumentChannelProvider),
    vaultDao: ref.watch(vaultDaoProvider),
    externalDao: ref.watch(externalDocumentDaoProvider),
    mediaStore: ref.watch(mediaStoreProvider),
    searchDao: ref.watch(searchDaoProvider),
  ),
);

/// Speicher-Dienst der Dokument-Editoren (§10.21): Tresor-Kopie +
/// Versionsvermerk + optionales Zurückschreiben in die Quell-URI.
final documentEditServiceProvider = Provider<DocumentEditService>(
  (ref) => DocumentEditService(
    fileService: ref.watch(documentFileServiceProvider),
    externalDao: ref.watch(externalDocumentDaoProvider),
    channel: ref.watch(externalDocumentChannelProvider),
    mediaStore: ref.watch(mediaStoreProvider),
    searchDao: ref.watch(searchDaoProvider),
  ),
);

/// Rich-Text-Dokumente (Paket F, §10.19): Speicher-Port auf
/// VaultDao/MediaStore inkl. Suchindex-Pflege.
final utdocStoreProvider = Provider<UtdocStore>(
  (ref) => VaultUtdocStore(
    dao: ref.watch(vaultDaoProvider),
    mediaStore: ref.watch(mediaStoreProvider),
    searchDao: ref.watch(searchDaoProvider),
  ),
);

/// Die drei Dokument-Exporte von Paket F (PDF/DOCX/Markdown) mit
/// Bild-Auflösung über den MediaStore.
final utdocExportPortsProvider = Provider<List<DocumentExportPort>>((ref) {
  final mediaStore = ref.watch(mediaStoreProvider);
  Future<List<int>?> resolveImage(String relativePath) async {
    if (!await mediaStore.exists(relativePath)) return null;
    return mediaStore.readBytes(relativePath);
  }

  return [
    UtdocPdfExport(imageResolver: resolveImage),
    UtdocDocxExport(imageResolver: resolveImage),
    const UtdocMarkdownExport(),
  ];
});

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
/// Die Benachrichtigungstexte folgen der aufgelösten UI-Sprache
/// (§10.20): der Provider hört auf [appLocalizationsProvider] und
/// reicht neue Texte an die Sync-Instanz weiter.
final reminderSyncProvider = Provider<ReminderSync>(
  (ref) {
    final sync = ReminderSync(
      scheduler: ref.watch(reminderSchedulerProvider),
      vaultDao: ref.watch(vaultDaoProvider),
      settingsDao: ref.watch(settingsDaoProvider),
    );
    final current = ref.read(appLocalizationsProvider).valueOrNull;
    if (current != null) sync.setLocalizations(current);
    ref.listen(appLocalizationsProvider, (previous, next) {
      next.whenData(sync.setLocalizations);
    });
    return sync;
  },
);

/// Theme-Modus aus den Einstellungen: system | light | dark.
final themeModeSettingProvider = StreamProvider<String?>((ref) {
  return ref.watch(settingsDaoProvider).watch(SettingKeys.themeMode);
});

/// Der Update-Checker — der einzige Netzwerk-Zugriff der App
/// (Spezifikation §13). Lädt nur die kleine Versionsdatei; jeder
/// Fehler endet im Checker als [UpdateCheckFailed], nie als Ausnahme.
final updateCheckerProvider = Provider<UpdateChecker>((ref) {
  return UpdateChecker(
    currentVersion: currentAppVersion(),
    offlineForced: () async {
      final dao = ref.read(settingsDaoProvider);
      return dao.getBool(SettingKeys.forceOffline, defaultValue: false);
    },
    fetchJson: (url) async {
      final response = await http.get(url);
      if (response.statusCode != 200) {
        throw StateError('HTTP ${response.statusCode}');
      }
      return response.body;
    },
  );
});

/// Ergebnis der letzten Update-Prüfung mit verfügbarer neuer Version
/// (null = kein Hinweis). Wird beim Start still befüllt und von den
/// Einstellungen für den Hinweis + die manuelle Prüfung genutzt.
final availableUpdateProvider = StateProvider<UpdateInfo?>((ref) => null);

/// Stille Update-Prüfung beim App-Start: läuft einmal pro Sitzung im
/// Hintergrund, blockiert nichts und zeigt bei Fehlern nichts an —
/// nur ein gefundenes Update landet in [availableUpdateProvider].
final startupUpdateCheckProvider = FutureProvider<void>((ref) async {
  try {
    final result = await ref.read(updateCheckerProvider).check();
    if (result is UpdateAvailable) {
      ref.read(availableUpdateProvider.notifier).state = result.info;
    }
  } catch (_) {
    // Bewusst verschluckt: Die App hängt nie vom Netz ab (§13).
  }
});

/// EXIF-Strip-Standard aus den Einstellungen (Standard: an).
final stripExifSettingProvider = StreamProvider<bool>((ref) async* {
  final dao = ref.watch(settingsDaoProvider);
  yield await dao.getBool(SettingKeys.stripExif, defaultValue: true);
  yield* dao
      .watch(SettingKeys.stripExif)
      .map((v) => v == null ? true : (v == 'true' || v == '1'));
});

/// Manuell gewählte App-Sprache (§10.20): leer/fehlend = System.
final languageSettingProvider = StreamProvider<String?>((ref) {
  return ref.watch(settingsDaoProvider).watch(SettingKeys.appLanguage);
});

/// Die effektive Locale der App: manuelle Wahl vor Geräte-Sprache
/// vor Englisch (nie ein Mix, §10.17/§10.20).
final appLocaleProvider = Provider<Locale>((ref) {
  final setting = ref.watch(languageSettingProvider).valueOrNull;
  final device = WidgetsBinding.instance.platformDispatcher.locale;
  return resolveAppLocale(settingValue: setting, deviceLocale: device);
});

/// Die Übersetzungen zur effektiven Locale für Code ohne
/// BuildContext (Erinnerungen, Seed, Services). Lädt über die
/// generierte Delegate — vollständig offline.
final appLocalizationsProvider = FutureProvider<AppLocalizations>((ref) {
  final locale = ref.watch(appLocaleProvider);
  return AppLocalizations.delegate.load(locale);
});

/// Begriffshilfe Deutsch (§10.17/§10.20): kuratierte Fachbegriffe,
/// rein lokal aus dem App-Asset geladen.
final termAidPortProvider = Provider<TermAidPort>((ref) {
  return AssetTermAidPort();
});

/// Begriffshilfe-Einträge einer Zielsprache (für den
/// Begriffshilfe-Screen; leere Suche = alle Einträge der Sprache).
final termAidEntriesForLanguageProvider =
    FutureProvider.family<List<TermAidEntry>, String>((ref, language) {
      return ref
          .watch(termAidPortProvider)
          .search(targetLanguage: language, query: '');
    });
