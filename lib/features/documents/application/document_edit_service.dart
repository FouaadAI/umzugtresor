/// Speicher-Dienst der Dokument-Editoren (Dokument- & Tabellen-Paket,
/// Spezifikation §10.21): Schreibt neue Bytes in das Tresor-Dokument
/// (atomar, Hash/Größe aktualisiert, §7.3) und vermerkt bei extern
/// geöffneten Dokumenten den neuen Versionsstand. Zusätzlich das
/// ausdrückliche Zurückschreiben in die Quell-URI („Im Original
/// speichern"), wenn ein Schreib-Grant besteht.
library;

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

import '../../../core/database/daos/external_document_dao.dart';
import '../../../core/database/daos/search_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/external/external_document_channel.dart';
import '../../../core/media/media_store.dart';
import '../../vault/application/document_file_service.dart';

/// Ergebnis eines Zurückschreib-Versuchs.
enum SaveBackResult {
  /// Bytes stehen in der Quell-URI und in der Tresor-Kopie.
  saved,

  /// Kein Schreib-Grant (mehr) — Tresor-Kopie wurde trotzdem
  /// gespeichert, das Original ist unverändert.
  noGrant,

  /// Schreiben fehlgeschlagen — Tresor-Kopie wurde trotzdem
  /// gespeichert, das Original ist unverändert.
  failed,
}

class DocumentEditService {
  DocumentEditService({
    required this.fileService,
    required this.externalDao,
    required this.channel,
    required this.mediaStore,
    required this.searchDao,
  });

  final DocumentFileService fileService;
  final ExternalDocumentDao externalDao;
  final ExternalDocumentChannel channel;
  final MediaStore mediaStore;
  final SearchDao searchDao;

  /// Speichert [bytes] als neuen Stand des Tresor-Dokuments und
  /// vermerkt bei externen Dokumenten eine Version (Herkunft `edited`).
  /// [plainText] aktualisiert zusätzlich den FTS-Index (Textformate).
  Future<VaultDocumentRow> saveToVault(
    VaultDocumentRow doc,
    List<int> bytes, {
    String? plainText,
  }) async {
    final updated = await fileService.replaceBytes(doc, bytes);
    await _recordVersion(doc, bytes, 'edited');
    if (plainText != null) {
      try {
        await searchDao.indexEntity(
          entityType: 'document',
          entityId: doc.id,
          title: doc.title,
          body: plainText,
        );
      } catch (_) {
        // Index ist Komfort, kein Speicher-Bestandteil.
      }
    }
    return updated;
  }

  /// Schreibt [bytes] in die Quell-URI zurück und übernimmt denselben
  /// Stand in die Tresor-Kopie (Version, Herkunft `saved_back`). Die
  /// Tresor-Kopie wird in JEDEM Fall gespeichert — schlägt das
  /// Zurückschreiben fehl, geht keine Änderung verloren.
  Future<SaveBackResult> saveToOriginal(
    VaultDocumentRow doc,
    List<int> bytes,
  ) async {
    final external = await externalDao.byDocumentId(doc.id);
    if (external == null || !external.canWriteBack) {
      await saveToVault(doc, bytes);
      return SaveBackResult.noGrant;
    }
    final tempFile = File(
      p.join(mediaStore.exportsDir.path, 'saveback-${doc.id}.tmp'),
    );
    try {
      await tempFile.writeAsBytes(bytes, flush: true);
      await channel.writeBackToUri(
        uri: external.sourceUri,
        localPath: tempFile.path,
      );
    } on ExternalDocumentChannelException {
      await saveToVault(doc, bytes);
      return SaveBackResult.failed;
    } catch (_) {
      await saveToVault(doc, bytes);
      return SaveBackResult.failed;
    } finally {
      try {
        await tempFile.delete();
      } catch (_) {
        // Temp-Datei im Export-Verzeichnis ist unkritisch.
      }
    }
    await fileService.replaceBytes(doc, bytes);
    await _recordVersion(doc, bytes, 'saved_back');
    return SaveBackResult.saved;
  }

  Future<void> _recordVersion(
    VaultDocumentRow doc,
    List<int> bytes,
    String origin,
  ) async {
    final external = await externalDao.byDocumentId(doc.id);
    if (external == null) return;
    await externalDao.recordSave(
      external.id,
      sha256: sha256.convert(bytes).toString(),
      sizeBytes: bytes.length,
      origin: origin,
    );
  }
}
