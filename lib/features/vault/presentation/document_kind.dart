/// Typ-Erkennung für Tresor-Dokumente (Viewer/Editoren, §10.8): aus
/// MIME-Typ und Dateiendung, damit auch ältere Einträge ohne gepflegten
/// MIME-Typ richtig angezeigt werden.
library;

import 'package:path/path.dart' as p;

import '../../../core/database/database.dart';

/// Anzeigbarer Dokumenttyp im Viewer.
enum DocumentKind { pdf, image, markdown, text, csv, docx, utdoc, other }

/// Dateiendung (klein, ohne Punkt) aus dem gespeicherten Pfad.
String documentExtension(VaultDocumentRow doc) {
  final path = doc.filePath;
  if (path == null || path.isEmpty) return '';
  return p.extension(path).replaceFirst('.', '').toLowerCase();
}

/// Bestimmt den Dokumenttyp für Viewer und Editor-Einstiege.
DocumentKind documentKindOf(VaultDocumentRow doc) {
  final ext = documentExtension(doc);
  final mime = doc.mimeType.toLowerCase();
  if (mime == 'application/x-utdoc' || ext == 'utdoc') {
    return DocumentKind.utdoc;
  }
  if (mime == 'application/pdf' || ext == 'pdf') return DocumentKind.pdf;
  if (mime ==
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document' ||
      ext == 'docx') {
    return DocumentKind.docx;
  }
  if (mime == 'text/markdown' || ext == 'md' || ext == 'markdown') {
    return DocumentKind.markdown;
  }
  if (mime == 'text/csv' ||
      mime == 'text/comma-separated-values' ||
      mime == 'text/tab-separated-values' ||
      ext == 'csv' ||
      ext == 'tsv') {
    return DocumentKind.csv;
  }
  if (mime.startsWith('text/') || ext == 'txt') return DocumentKind.text;
  if (mime.startsWith('image/') ||
      const {'jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'}.contains(ext)) {
    return DocumentKind.image;
  }
  return DocumentKind.other;
}

/// Ob der Bild-Editor dieses Bild bearbeiten kann (PNG/JPEG — nur diese
/// Formate schreibt die Editor-Logik wieder korrekt zurück).
bool isEditableImage(VaultDocumentRow doc) {
  if (documentKindOf(doc) != DocumentKind.image) return false;
  final ext = documentExtension(doc);
  final mime = doc.mimeType.toLowerCase();
  return const {'jpg', 'jpeg', 'png'}.contains(ext) ||
      mime == 'image/jpeg' ||
      mime == 'image/png';
}

/// Ob der Text-/MD-Editor für dieses Dokument angeboten wird.
bool isEditableText(VaultDocumentRow doc) {
  final kind = documentKindOf(doc);
  return kind == DocumentKind.markdown || kind == DocumentKind.text;
}

/// Ob der CSV-Tabellen-Editor (§10.21) für dieses Dokument gilt.
bool isCsvDocument(VaultDocumentRow doc) =>
    documentKindOf(doc) == DocumentKind.csv;

/// Ob dieses Dokument ein Rich-Text-Dokument (`.utdoc`, Paket F) ist.
bool isRichDocument(VaultDocumentRow doc) =>
    documentKindOf(doc) == DocumentKind.utdoc;
