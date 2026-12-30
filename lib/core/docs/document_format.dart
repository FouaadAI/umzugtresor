/// Format-Erkennung und Schutzgrenzen für extern geöffnete Dokumente
/// (Dokument- & Tabellen-Paket, Spezifikation §10.21): reines Dart,
/// ohne Flutter/IO, damit die Logik im Harness unit-testbar ist.
///
/// Die Grenzen hier sind Schutzgrenzen mit benanntem Grund (Speicher-
/// schutz beim Öffnen fremder Dateien) — sie begrenzen NICHT die
/// Ablage im Tresor: Was zu groß zum Bearbeiten ist, wird trotzdem
/// gespeichert und kann angesehen/geteilt werden. Die Tresor-Ablage
/// selbst bleibt ohne Größenlimit (§7.1).
library;

/// Erkennbares Format eines externen Dokuments.
enum ExternalDocumentFormat {
  txt,
  markdown,
  csv,
  docx,
  pdf,

  /// Bekanntes, aber nicht unterstütztes Altformat (.doc/.odt): Die UI
  /// warnt ehrlich, statt eine kaputte Darstellung zu versuchen.
  legacy,

  /// Alles andere: nur als Container im Tresor (speichern/teilen).
  other,
}

/// Schutzgrenzen der Öffnen-/Bearbeiten-Pipeline (§10.21).
abstract final class DocumentOpenLimits {
  /// Maximale Größe beim Kopieren einer content://-URI in den
  /// App-Cache (native Seite erzwingt denselben Wert): Schutz gegen
  /// Endlos-/Riesenströme fremder Apps; orientiert an der Archiv-
  /// Grenze des Backups (§8: 200 MB je Eintrag).
  static const int maxIntentCopyBytes = 200 * 1024 * 1024;

  /// Textformate (TXT/MD/CSV) werden bis zu dieser Größe in den Editor
  /// geladen; darüber bleibt es bei Ansicht/Ablage (Speicherschutz —
  /// der Editor hält Text + Undo-Stapel mehrfach im RAM).
  static const int maxEditableTextBytes = 16 * 1024 * 1024;

  /// Obergrenze für Zellen im CSV-Grid-Editor (Speicherschutz).
  static const int maxCsvCells = 200000;

  /// Obergrenze für Absätze im DOCX-Struktur-Editor.
  static const int maxDocxParagraphs = 20000;
}

const Map<ExternalDocumentFormat, String> _formatDbValues = {
  ExternalDocumentFormat.txt: 'txt',
  ExternalDocumentFormat.markdown: 'md',
  ExternalDocumentFormat.csv: 'csv',
  ExternalDocumentFormat.docx: 'docx',
  ExternalDocumentFormat.pdf: 'pdf',
  ExternalDocumentFormat.legacy: 'legacy',
  ExternalDocumentFormat.other: 'other',
};

/// DB-Wert des Formats (Spalte `external_documents.format`).
String externalFormatDbValue(ExternalDocumentFormat format) =>
    _formatDbValues[format]!;

/// Format aus dem DB-Wert (unbekannt → [ExternalDocumentFormat.other]).
ExternalDocumentFormat externalFormatFromDbValue(String value) {
  for (final entry in _formatDbValues.entries) {
    if (entry.value == value) return entry.key;
  }
  return ExternalDocumentFormat.other;
}

/// Dateiendung (klein, ohne Punkt) aus einem Anzeigenamen.
String fileExtensionOf(String? fileName) {
  if (fileName == null) return '';
  final dot = fileName.lastIndexOf('.');
  if (dot < 0 || dot == fileName.length - 1) return '';
  return fileName.substring(dot + 1).toLowerCase();
}

/// Bestimmt das Format aus Dateiname, MIME-Typ und (falls vorhanden)
/// den ersten Bytes der Datei. Reihenfolge: eindeutige Endung schlägt
/// MIME, MIME schlägt Magic Bytes — eine `.csv`-Datei mit falschem
/// MIME-Typ bleibt so eine CSV.
ExternalDocumentFormat detectExternalFormat({
  String? fileName,
  String? mimeType,
  List<int>? headerBytes,
}) {
  final ext = fileExtensionOf(fileName);
  switch (ext) {
    case 'txt':
    case 'text':
    case 'log':
      return ExternalDocumentFormat.txt;
    case 'md':
    case 'markdown':
      return ExternalDocumentFormat.markdown;
    case 'csv':
    case 'tsv':
      return ExternalDocumentFormat.csv;
    case 'docx':
      return ExternalDocumentFormat.docx;
    case 'pdf':
      return ExternalDocumentFormat.pdf;
    case 'doc':
    case 'odt':
      return ExternalDocumentFormat.legacy;
  }
  final mime = (mimeType ?? '').toLowerCase();
  switch (mime) {
    case 'text/plain':
      return ExternalDocumentFormat.txt;
    case 'text/markdown':
    case 'text/x-markdown':
      return ExternalDocumentFormat.markdown;
    case 'text/csv':
    case 'text/comma-separated-values':
    case 'text/tab-separated-values':
      return ExternalDocumentFormat.csv;
    case 'application/vnd.openxmlformats-officedocument.wordprocessingml.document':
      return ExternalDocumentFormat.docx;
    case 'application/pdf':
      return ExternalDocumentFormat.pdf;
    case 'application/msword':
    case 'application/vnd.oasis.opendocument.text':
      return ExternalDocumentFormat.legacy;
  }
  if (headerBytes != null && headerBytes.length >= 4) {
    // %PDF
    if (headerBytes[0] == 0x25 &&
        headerBytes[1] == 0x50 &&
        headerBytes[2] == 0x44 &&
        headerBytes[3] == 0x46) {
      return ExternalDocumentFormat.pdf;
    }
    // OLE2-Container (altes .doc)
    if (headerBytes[0] == 0xD0 &&
        headerBytes[1] == 0xCF &&
        headerBytes[2] == 0x11 &&
        headerBytes[3] == 0xE0) {
      return ExternalDocumentFormat.legacy;
    }
  }
  return ExternalDocumentFormat.other;
}

/// MIME-Typ für die Tresor-Ablage je Format (Anzeige/Teilen).
String mimeTypeForFormat(ExternalDocumentFormat format, {String ext = ''}) {
  switch (format) {
    case ExternalDocumentFormat.txt:
      return 'text/plain';
    case ExternalDocumentFormat.markdown:
      return 'text/markdown';
    case ExternalDocumentFormat.csv:
      return 'text/csv';
    case ExternalDocumentFormat.docx:
      return 'application/vnd.openxmlformats-officedocument.'
          'wordprocessingml.document';
    case ExternalDocumentFormat.pdf:
      return 'application/pdf';
    case ExternalDocumentFormat.legacy:
      return ext == 'odt'
          ? 'application/vnd.oasis.opendocument.text'
          : 'application/msword';
    case ExternalDocumentFormat.other:
      return 'application/octet-stream';
  }
}

/// Dateiendung für die Tresor-Ablage (aus dem Anzeigenamen, sonst je
/// Format ein sinnvoller Default).
String storageExtensionFor(
  ExternalDocumentFormat format, {
  String? fileName,
}) {
  final ext = fileExtensionOf(fileName);
  if (ext.isNotEmpty && ext.length <= 8) return ext;
  switch (format) {
    case ExternalDocumentFormat.txt:
      return 'txt';
    case ExternalDocumentFormat.markdown:
      return 'md';
    case ExternalDocumentFormat.csv:
      return 'csv';
    case ExternalDocumentFormat.docx:
      return 'docx';
    case ExternalDocumentFormat.pdf:
      return 'pdf';
    case ExternalDocumentFormat.legacy:
      return 'doc';
    case ExternalDocumentFormat.other:
      return 'bin';
  }
}
