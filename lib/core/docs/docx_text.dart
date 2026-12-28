/// DOCX-Textebene (Spezifikation §10.8): Absätze aus `word/document.xml`
/// lesen und Textänderungen in die Run-Struktur zurückschreiben — reines
/// Dart über `archive` (ZIP) und `xml`, ohne Flutter/IO, damit die Logik
/// im Harness unit-testbar ist.
///
/// Ehrliche Grenzen (stehen auch in der UI): Der geänderte Text eines
/// Absatzes wird in den ersten Run (`w:t`) geschrieben, die übrigen
/// `w:t`-Knoten des Absatzes werden geleert — die Formatierung des
/// ersten Runs bleibt, wechselnde Formatierungen innerhalb des Absatzes
/// gehen für den ersetzten Text verloren. Tabellen, Bilder und alle
/// anderen ZIP-Einträge bleiben unverändert erhalten, sind aber nicht
/// editierbar. Vor dem Speichern wird das Ergebnis erneut geparst und
/// gegen die gewünschten Absatztexte geprüft (Validierung).
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

/// Dateiname des Hauptdokuments innerhalb einer DOCX-Datei.
const String docxDocumentEntry = 'word/document.xml';

/// Fehler beim Lesen oder Schreiben einer DOCX-Datei.
class DocxTextException implements Exception {
  DocxTextException(this.message, {this.messageKey, this.messageArgs = const {}});
  final String message;

  /// Optionaler l10n-Meldungsschlüssel (§10.20).
  final String? messageKey;
  final Map<String, Object> messageArgs;
  @override
  String toString() => 'DocxTextException: $message';
}

bool _isWordElement(XmlElement element, String local) =>
    element.name.local == local && element.name.prefix == 'w';

List<XmlElement> _paragraphs(XmlDocument document) {
  return document.descendants
      .whereType<XmlElement>()
      .where((e) => _isWordElement(e, 'p'))
      .toList();
}

List<XmlElement> _textNodes(XmlElement paragraph) {
  return paragraph.descendants
      .whereType<XmlElement>()
      .where((e) => _isWordElement(e, 't'))
      .toList();
}

String _paragraphText(XmlElement paragraph) {
  return _textNodes(paragraph).map((t) => t.innerText).join();
}

XmlDocument _parseDocumentXml(List<int> docxBytes) {
  final Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(docxBytes, verify: true);
  } catch (_) {
    throw DocxTextException(
      'Die Datei ist kein gültiges DOCX (ZIP defekt).',
      messageKey: 'errDocxInvalidZip',
    );
  }
  ArchiveFile? entry;
  for (final file in archive) {
    if (file.isFile && file.name == docxDocumentEntry) {
      entry = file;
      break;
    }
  }
  if (entry == null) {
    throw DocxTextException(
      'Die Datei ist kein gültiges DOCX ($docxDocumentEntry fehlt).',
      messageKey: 'errDocxMissingEntry',
      messageArgs: {'entry': docxDocumentEntry},
    );
  }
  try {
    return XmlDocument.parse(utf8.decode(entry.content as List<int>));
  } catch (_) {
    throw DocxTextException(
      'Das DOCX-Dokument konnte nicht gelesen werden.',
      messageKey: 'errDocxUnreadable',
    );
  }
}

/// Extrahiert die Absatztexte einer DOCX-Datei in Dokumentreihenfolge.
/// Absätze ohne Text (z. B. nur Bilder) erscheinen als leerer String,
/// damit die Indizes stabil zur Ersetzungs-Funktion passen.
List<String> extractDocxParagraphs(List<int> docxBytes) {
  final document = _parseDocumentXml(docxBytes);
  return _paragraphs(document).map(_paragraphText).toList();
}

/// Setzt `xml:space="preserve"` an einem `w:t`-Knoten, wenn der Text
/// führende oder folgende Leerzeichen hat (sonst würden sie von
/// Word/LibreOffice beim Anzeigen abgeschnitten).
void _applySpacePreserve(XmlElement textNode, String text) {
  final needsPreserve =
      text.startsWith(' ') || text.endsWith(' ') || text.contains('\t');
  final existing = textNode.attributes
      .where((a) => a.name.local == 'space' && a.name.prefix == 'xml')
      .toList();
  if (needsPreserve && existing.isEmpty) {
    textNode.attributes.add(XmlAttribute(XmlName('space', 'xml'), 'preserve'));
  } else if (!needsPreserve) {
    for (final attr in existing) {
      textNode.attributes.remove(attr);
    }
  }
}

/// Ersetzt die Texte der angegebenen Absätze (Index → neuer Text) und
/// gibt die neu verpackte DOCX-Datei zurück. Alle anderen ZIP-Einträge
/// werden byte-genau übernommen. Das Ergebnis wird vor der Rückgabe
/// erneut geparst und gegen die Soll-Texte geprüft; schlägt die Prüfung
/// fehl, wird eine [DocxTextException] geworfen statt einer defekten
/// Datei.
Uint8List replaceDocxParagraphs(
  List<int> docxBytes,
  Map<int, String> replacements,
) {
  if (replacements.isEmpty) {
    return Uint8List.fromList(docxBytes);
  }
  final Archive sourceArchive;
  try {
    sourceArchive = ZipDecoder().decodeBytes(docxBytes, verify: true);
  } catch (_) {
    throw DocxTextException(
      'Die Datei ist kein gültiges DOCX (ZIP defekt).',
      messageKey: 'errDocxInvalidZip',
    );
  }
  final document = _parseDocumentXml(docxBytes);
  final paragraphs = _paragraphs(document);
  for (final index in replacements.keys) {
    if (index < 0 || index >= paragraphs.length) {
      throw DocxTextException(
        'Absatz ${index + 1} existiert nicht (${paragraphs.length} Absätze).',
        messageKey: 'errDocxParagraphMissing',
        messageArgs: {'index': index + 1, 'total': paragraphs.length},
      );
    }
  }
  replacements.forEach((index, newText) {
    final paragraph = paragraphs[index];
    final textNodes = _textNodes(paragraph);
    if (textNodes.isEmpty) {
      if (newText.isEmpty) return;
      // Absatz ohne Run (z. B. leerer Absatz): neuen Run mit einem
      // w:t-Knoten anlegen; Formatierung gibt es hier nicht zu erhalten.
      final textElement = XmlElement(XmlName('t', 'w'), [], [XmlText(newText)]);
      _applySpacePreserve(textElement, newText);
      paragraph.children.add(XmlElement(XmlName('r', 'w'), [], [textElement]));
      return;
    }
    final first = textNodes.first;
    first.innerText = newText;
    _applySpacePreserve(first, newText);
    for (final extra in textNodes.skip(1)) {
      extra.innerText = '';
      _applySpacePreserve(extra, '');
    }
  });
  final newDocumentXml = utf8.encode(document.toXmlString());

  final outArchive = Archive();
  var replacedEntry = false;
  for (final file in sourceArchive) {
    if (!file.isFile) continue;
    if (file.name == docxDocumentEntry) {
      outArchive.addFile(
        ArchiveFile(file.name, newDocumentXml.length, newDocumentXml),
      );
      replacedEntry = true;
    } else {
      final content = file.content as List<int>;
      outArchive.addFile(ArchiveFile(file.name, content.length, content));
    }
  }
  if (!replacedEntry) {
    throw DocxTextException(
      'Die Datei ist kein gültiges DOCX ($docxDocumentEntry fehlt).',
      messageKey: 'errDocxMissingEntry',
      messageArgs: {'entry': docxDocumentEntry},
    );
  }
  final encoded = ZipEncoder().encode(outArchive);
  final result = Uint8List.fromList(encoded);

  // Validierung durch erneutes Parsen: Jeder ersetzte Absatz muss den
  // neuen Text tragen, alle anderen ihren bisherigen.
  final before = _paragraphs(_parseDocumentXml(docxBytes))
      .map(_paragraphText)
      .toList();
  final after = extractDocxParagraphs(result);
  if (after.length != before.length) {
    throw DocxTextException(
      'Validierung fehlgeschlagen: Absatzanzahl hat sich geändert.',
      messageKey: 'errDocxValidationCountChanged',
    );
  }
  for (var i = 0; i < after.length; i++) {
    final expected = replacements[i] ?? before[i];
    if (after[i] != expected) {
      throw DocxTextException(
        'Validierung fehlgeschlagen: Absatz ${i + 1} wurde nicht korrekt geschrieben.',
        messageKey: 'errDocxValidationParagraph',
        messageArgs: {'index': i + 1},
      );
    }
  }
  return result;
}
