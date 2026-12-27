/// Ports (Schnittstellen-Verträge) für Paket F, den Word-artigen
/// Editor — Schnittstellen-Vorbereitung in Paket 4: vorbereitet,
/// nicht gebaut.
///
/// Diese Datei enthält ausschließlich abstrakte Verträge und kleine
/// Wertetypen. Es gibt bewusst KEINE Implementierung in diesem Paket:
/// Paket F implementiert [UtdocStore] auf Basis von VaultDao /
/// MediaStore und [DocumentExportPort] auf Basis der zentralen
/// PDF-Schriftstrategie (`lib/core/pdf/pdf_fonts.dart`) bzw. der
/// bestehenden DOCX-/Markdown-Wege. Nichts hier ist in der App
/// verdrahtet.
library;

import 'rich_document.dart';

/// Verweis auf ein im Tresor abgelegtes `.utdoc`-Dokument.
///
/// Die Verknüpfung läuft über die Dokument-ID des VaultDao
/// (`vault_documents.id`); [relativePath] ist der relative Pfad der
/// `.utdoc`-Datei im MediaStore (nie ein absoluter Pfad, nie ein BLOB
/// in der Datenbank — bestehende Ablage-Regel, Spezifikation §7).
class UtdocRef {
  const UtdocRef({
    required this.vaultDocumentId,
    required this.relativePath,
    required this.title,
  });

  /// ID des zugehörigen Datensatzes in `vault_documents`.
  final String vaultDocumentId;

  /// Relativer Pfad der `.utdoc`-Datei (MediaStore-relativ).
  final String relativePath;

  /// Titel des Dokuments zum Zeitpunkt der Ablage.
  final String title;

  Map<String, dynamic> toJson() => {
    'vaultDocumentId': vaultDocumentId,
    'relativePath': relativePath,
    'title': title,
  };

  factory UtdocRef.fromJson(Map<String, dynamic> json) {
    final id = json['vaultDocumentId'];
    final path = json['relativePath'];
    final title = json['title'];
    if (id is! String || path is! String) {
      throw const FormatException('UtdocRef ohne ID oder Pfad.');
    }
    return UtdocRef(
      vaultDocumentId: id,
      relativePath: path,
      title: title is String ? title : '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is UtdocRef &&
      other.vaultDocumentId == vaultDocumentId &&
      other.relativePath == relativePath &&
      other.title == title;

  @override
  int get hashCode => Object.hash(vaultDocumentId, relativePath, title);

  @override
  String toString() => 'UtdocRef($vaultDocumentId, $relativePath)';
}

/// Speicher-Port für `.utdoc`-Dokumente im Tresor.
///
/// Paket F implementiert diesen Vertrag; die Implementierung legt die
/// Datei atomar über den MediaStore ab und pflegt den Datensatz über
/// den VaultDao (Titel, Kategorie, SHA-256, Größe — wie bei anderen
/// Tresor-Dokumenten). Löschen entfernt Datei und Datensatz.
abstract interface class UtdocStore {
  /// Speichert [document] als `.utdoc`. Mit [vaultDocumentId] wird ein
  /// bestehendes Dokument überschrieben, ohne ID ein neues angelegt.
  /// Gibt den Verweis auf die Ablage zurück.
  Future<UtdocRef> save(RichDocument document, {String? vaultDocumentId});

  /// Lädt das Dokument zur Vault-Dokument-ID oder gibt `null` zurück,
  /// wenn es kein (oder kein `.utdoc`-)Dokument mit dieser ID gibt.
  Future<RichDocument?> load(String vaultDocumentId);

  /// Lädt ein Dokument direkt über seinen MediaStore-relativen Pfad
  /// (z. B. beim Öffnen aus einem Backup). Wirft bei fehlender Datei.
  Future<RichDocument> loadByRelativePath(String relativePath);

  /// Verweis zur Vault-Dokument-ID oder `null`, ohne den Inhalt zu
  /// laden (Listen-/Vorschau-Wege).
  Future<UtdocRef?> refFor(String vaultDocumentId);

  /// Ob unter [vaultDocumentId] ein `.utdoc`-Dokument liegt.
  Future<bool> exists(String vaultDocumentId);

  /// Löscht Datei und Vault-Datensatz. Gibt `false` zurück, wenn es
  /// kein solches Dokument gab.
  Future<bool> delete(String vaultDocumentId);
}

/// Zielformate der Dokument-Exporte von Paket F.
enum DocumentExportFormat {
  /// PDF (Schriftstrategie aus `lib/core/pdf/pdf_fonts.dart`).
  pdf('pdf'),

  /// Word-Dokument (.docx).
  docx('docx'),

  /// Markdown (.md).
  markdown('md');

  const DocumentExportFormat(this.fileExtension);

  /// Dateiendung ohne Punkt.
  final String fileExtension;
}

/// Optionen eines Dokument-Exports. Bewusst klein: Format-spezifische
/// Einstellungen führt Paket F ein, wenn der Export gebaut wird.
class DocumentExportOptions {
  const DocumentExportOptions({
    this.includeTitle = true,
    this.pageSize = DocumentPageSize.a4,
  });

  /// Ob der Dokumenttitel als Überschrift vorangestellt wird.
  final bool includeTitle;

  /// Papierformat (nur für PDF/DOCX wirksam; Markdown ignoriert es).
  final DocumentPageSize pageSize;
}

/// Papierformate, die die Export-Ports von Anfang an kennen.
enum DocumentPageSize { a4, a5, letter }

/// Export-Port: erzeugt aus einem [RichDocument] die Datei-Bytes
/// eines Zielformats. Die Auslieferung an den Nutzer (SAF/Share) ist
/// nicht Teil dieses Vertrags — sie läuft über das bestehende
/// Export-Muster (`lib/core/export/saf_export.dart`).
abstract interface class DocumentExportPort {
  /// Das Format, das diese Implementierung erzeugt.
  DocumentExportFormat get format;

  /// Vorgeschlagener Dateiname (ohne Endung) für [document].
  String suggestedBaseName(RichDocument document);

  /// Erzeugt die vollständigen Datei-Bytes des Exports.
  Future<List<int>> export(
    RichDocument document, {
    DocumentExportOptions options = const DocumentExportOptions(),
  });
}
