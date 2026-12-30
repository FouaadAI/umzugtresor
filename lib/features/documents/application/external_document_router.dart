/// Zentraler Router für extern geöffnete Dokumente (Dokument- &
/// Tabellen-Paket, Spezifikation §10.21): Nimmt Intents der nativen
/// Brücke entgegen (Kaltstart und laufende Intents), kopiert den
/// Inhalt in den Tresor, erkennt das Format, vermerkt Herkunft +
/// Version in der DB und meldet das Ergebnis an die App-Schicht,
/// die damit navigiert. Alle Fehler verlassen den Router nur als
/// feste Codes — die UI zeigt kurze lokalisierte Texte, nie Details.
library;

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/daos/external_document_dao.dart';
import '../../../core/database/daos/search_dao.dart';
import '../../../core/database/daos/vault_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/document_format.dart';
import '../../../core/docs/docx_text.dart';
import '../../../core/docs/text_codec.dart';
import '../../../core/external/external_document_channel.dart';
import '../../../core/media/media_store.dart';

/// Ergebnis eines Öffnen-Vorgangs.
class ExternalOpenOutcome {
  const ExternalOpenOutcome._({
    this.document,
    this.external,
    this.format,
    this.errorCode,
  });

  factory ExternalOpenOutcome.opened(
    VaultDocumentRow document,
    ExternalDocumentRow external,
    ExternalDocumentFormat format,
  ) =>
      ExternalOpenOutcome._(
        document: document,
        external: external,
        format: format,
      );

  factory ExternalOpenOutcome.failed(String errorCode) =>
      ExternalOpenOutcome._(errorCode: errorCode);

  /// Das angelegte Tresor-Dokument (null bei Fehler).
  final VaultDocumentRow? document;

  /// Der Herkunfts-Eintrag (null bei Fehler).
  final ExternalDocumentRow? external;

  /// Das erkannte Format (null bei Fehler).
  final ExternalDocumentFormat? format;

  /// Fester Fehler-Code (too_large, not_found, denied, io,
  /// unsupported) — nie ein Klartext-Detail.
  final String? errorCode;

  bool get isError => errorCode != null;
}

class ExternalDocumentRouter {
  ExternalDocumentRouter({
    required this.channel,
    required this.vaultDao,
    required this.externalDao,
    required this.mediaStore,
    required this.searchDao,
  });

  final ExternalDocumentChannel channel;
  final VaultDao vaultDao;
  final ExternalDocumentDao externalDao;
  final MediaStore mediaStore;
  final SearchDao searchDao;

  static const _uuid = Uuid();

  /// Verarbeitet einen Intent vollständig: kopieren, erkennen,
  /// ablegen, Herkunft vermerken. Fehler → [ExternalOpenOutcome.failed]
  /// mit sanitisiertem Code (keine Ausnahme nach außen).
  Future<ExternalOpenOutcome> handleIntent(
    ExternalDocumentIntent intent,
  ) async {
    final ExternalDocumentContent content;
    try {
      content = await channel.readIntentDocument(intent);
    } on ExternalDocumentChannelException catch (e) {
      return ExternalOpenOutcome.failed(e.code);
    } catch (_) {
      return ExternalOpenOutcome.failed('io');
    }

    try {
      final cacheFile = File(content.localPath);
      final bytes = await cacheFile.readAsBytes();
      final header = bytes.length > 8 ? bytes.sublist(0, 8) : bytes;
      final format = detectExternalFormat(
        fileName: content.displayName,
        mimeType: content.mimeType,
        headerBytes: header,
      );
      final ext = storageExtensionFor(format, fileName: content.displayName);
      final title = content.displayName.isNotEmpty
          ? content.displayName
          : 'Externes Dokument.$ext';
      final mime = content.mimeType.isNotEmpty
          ? content.mimeType
          : mimeTypeForFormat(format, ext: ext);
      final digest = sha256.convert(bytes).toString();

      final relPath =
          mediaStore.mediaRelativePath('doc-${_uuid.v4()}', ext);
      await mediaStore.writeAtomic(relPath, bytes);
      final VaultDocumentRow doc;
      try {
        doc = await vaultDao.addDocument(
          title: title,
          filePath: relPath,
          fileSha256: digest,
          mimeType: mime,
          fileSizeBytes: bytes.length,
        );
      } catch (_) {
        // DB fehlgeschlagen → Datei nicht verwaist zurücklassen (§7.3).
        try {
          await File(mediaStore.resolve(relPath)).delete();
        } catch (_) {
          // Aufräum-Lauf in den Einstellungen findet die Waise.
        }
        rethrow;
      }
      final external = await externalDao.recordImport(
        documentId: doc.id,
        sourceUri: intent.uri,
        displayName: content.displayName,
        mimeType: mime,
        format: externalFormatDbValue(format),
        sizeBytes: bytes.length,
        sha256: digest,
        canWriteBack: content.canWriteBack,
      );
      await _indexText(doc, format, bytes);
      return ExternalOpenOutcome.opened(doc, external, format);
    } catch (_) {
      return ExternalOpenOutcome.failed('io');
    } finally {
      // Cache-Kopie der Brücke immer aufräumen (Inhalt liegt im Tresor).
      try {
        await File(content.localPath).delete();
      } catch (_) {
        // Nicht kritisch: Cache-Verzeichnis des Systems.
      }
    }
  }

  /// Textformate zusätzlich in den FTS-Index aufnehmen (Titel + Text),
  /// damit extern geöffnete Dokumente wie alle anderen durchsuchbar
  /// sind. Fehler hier sind nicht kritisch und werden verschluckt.
  Future<void> _indexText(
    VaultDocumentRow doc,
    ExternalDocumentFormat format,
    List<int> bytes,
  ) async {
    try {
      String? body;
      switch (format) {
        case ExternalDocumentFormat.txt:
        case ExternalDocumentFormat.markdown:
        case ExternalDocumentFormat.csv:
          if (bytes.length <= DocumentOpenLimits.maxEditableTextBytes) {
            body = TextCodec.decode(bytes).text;
          }
        case ExternalDocumentFormat.docx:
          body = extractDocxParagraphs(bytes).join('\n');
        case ExternalDocumentFormat.pdf:
        case ExternalDocumentFormat.legacy:
        case ExternalDocumentFormat.other:
          body = null;
      }
      await searchDao.indexEntity(
        entityType: 'document',
        entityId: doc.id,
        title: doc.title,
        body: body ?? '',
      );
    } catch (_) {
      // Index ist Komfort — das Dokument ist längst sicher abgelegt.
    }
  }
}
