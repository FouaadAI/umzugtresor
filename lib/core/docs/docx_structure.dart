/// DOCX-Strukturmodell (Spezifikation §10.8): liest ein DOCX als Folge
/// von Blöcken (Überschriften, Absätze, Listenpunkte, Tabellen) und
/// verknüpft jeden Block mit den Absatzindizes der Textebene in
/// `docx_text.dart` — reines Dart über `archive` (ZIP, gehärtet durch
/// `safe_zip.dart`) und `xml`, ohne Flutter/IO.
///
/// Die Absatzindizes entsprechen exakt denen von
/// [extractDocxParagraphs] (`w:p` in Dokumentreihenfolge), damit
/// Struktur und Ersetzen ([replaceDocxParagraphs]) auf denselben
/// Indizes arbeiten: Ein Absatz in einer Tabellenzelle hat hier wie
/// dort denselben Index.
///
/// Ehrliche Grenzen: Die Blöcke entstehen aus den direkten Kindern von
/// `w:body`; Absätze in anderen Containern auf Body-Ebene (z. B.
/// `w:sdt`) werden als normale Absätze/Listenpunkte/Überschriften
/// übernommen, damit kein Absatz ohne Block bleibt. Eine in einer
/// Tabellenzelle verschachtelte Tabelle bekommt keinen eigenen Block —
/// ihre Absätze zählen zur umgebenden Zelle. Die
/// Überschriften-Erkennung liest Absatz-Formatvorlage und Gliederungs-
/// ebene des Absatzes selbst; eine nur in `word/styles.xml` vererbte
/// Gliederungsebene wird nicht aufgelöst.
library;

import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import 'docx_text.dart';
import 'safe_zip.dart';

/// Art eines Blocks in der Dokumentstruktur.
enum DocxBlockKind { heading, paragraph, listItem, table }

/// Eine Tabellenzelle: die Absatzindizes ihres Inhalts in
/// Dokumentreihenfolge. Absätze einer in der Zelle verschachtelten
/// Tabelle zählen mit zur Zelle (siehe Bibliotheks-Dokumentation).
class DocxTableCell {
  const DocxTableCell({required this.paragraphIndices});

  /// Absatzindizes (wie in [extractDocxParagraphs]) in
  /// Dokumentreihenfolge; leer bei einer Zelle ohne Absatz.
  final List<int> paragraphIndices;
}

/// Eine Tabellenzeile aus ihren direkten `w:tc`-Zellen.
class DocxTableRow {
  const DocxTableRow({required this.cells});

  /// Zellen der Zeile in Dokumentreihenfolge.
  final List<DocxTableCell> cells;
}

/// Ein Block der Dokumentstruktur.
class DocxBlock {
  const DocxBlock({
    required this.kind,
    this.headingLevel,
    this.paragraphIndices = const [],
    this.tableRows,
  });

  /// Art des Blocks.
  final DocxBlockKind kind;

  /// Gliederungsebene 1..6, nur bei [DocxBlockKind.heading] gesetzt.
  final int? headingLevel;

  /// Absatzindizes des Blocks: genau ein Index bei Überschrift, Absatz
  /// und Listenpunkt; bei [DocxBlockKind.table] leer — die Indizes
  /// stehen dann in den Zellen von [tableRows].
  final List<int> paragraphIndices;

  /// Zeilen der Tabelle, nur bei [DocxBlockKind.table] gesetzt.
  final List<DocxTableRow>? tableRows;
}

/// Die geparste Struktur eines DOCX-Dokuments.
class DocxStructure {
  const DocxStructure({required this.blocks, required this.paragraphTexts});

  /// Blöcke in Dokumentreihenfolge.
  final List<DocxBlock> blocks;

  /// Absatztexte in Dokumentreihenfolge; der Index eines Absatzes in
  /// dieser Liste ist derselbe wie bei [extractDocxParagraphs] und in
  /// den [DocxBlock.paragraphIndices] der Blöcke.
  final List<String> paragraphTexts;

  /// Verbindet die Texte der angegebenen Absätze mit `'\n'`.
  /// Ungültige Indizes werfen eine [RangeError] der Liste.
  String textOfParagraphs(List<int> indices) {
    return indices.map((index) => paragraphTexts[index]).join('\n');
  }
}

bool _isWordElement(XmlElement element, String local) =>
    element.name.local == local && element.name.prefix == 'w';

/// Wert eines `w:`-Attributs (z. B. `w:val`), oder `null`.
String? _wordAttribute(XmlElement element, String local) {
  for (final attribute in element.attributes) {
    if (attribute.name.local == local && attribute.name.prefix == 'w') {
      return attribute.value;
    }
  }
  return null;
}

/// Direkte `w:`-Kind-Elemente mit dem angegebenen lokalen Namen.
List<XmlElement> _wordChildren(XmlElement element, String local) {
  return element.children
      .whereType<XmlElement>()
      .where((e) => _isWordElement(e, local))
      .toList();
}

/// Alle `w:p`-Nachfahren in Dokumentreihenfolge — dieselbe Reihenfolge
/// wie die Absätze in `docx_text.dart`.
List<XmlElement> _paragraphsOf(XmlNode node) {
  return node.descendants
      .whereType<XmlElement>()
      .where((e) => _isWordElement(e, 'p'))
      .toList();
}

/// Absatztext wie `_paragraphText` in `docx_text.dart` (dort privat,
/// daher hier identisch nachgebaut): alle `w:t` des Absatzes verbunden.
String _paragraphText(XmlElement paragraph) {
  return paragraph.descendants
      .whereType<XmlElement>()
      .where((e) => _isWordElement(e, 't'))
      .map((t) => t.innerText)
      .join();
}

/// `Heading<Ziffer>` (Word englisch) bzw. `Überschrift<Ziffer>`
/// (Word deutsch), jeweils mit optionalem Leerzeichen vor der Ziffer.
final RegExp _headingStylePattern = RegExp(r'^(?:Heading|Überschrift)\s*(\d+)');

int _clampHeadingLevel(int level) => level < 1 ? 1 : (level > 6 ? 6 : level);

/// Gliederungsebene eines Absatzes oder `null`, wenn er keine
/// Überschrift ist: zuerst die Absatz-Formatvorlage
/// (`w:pPr/w:pStyle`), danach `w:outlineLvl` (0-basiert → Ebene + 1).
int? _headingLevelOf(XmlElement paragraph) {
  final properties = _wordChildren(paragraph, 'pPr');
  if (properties.isEmpty) return null;
  final pPr = properties.first;
  final styles = _wordChildren(pPr, 'pStyle');
  if (styles.isNotEmpty) {
    final value = _wordAttribute(styles.first, 'val');
    final match = value == null ? null : _headingStylePattern.firstMatch(value);
    if (match != null) {
      return _clampHeadingLevel(int.parse(match.group(1)!));
    }
  }
  final outlineLevels = _wordChildren(pPr, 'outlineLvl');
  if (outlineLevels.isNotEmpty) {
    final value = _wordAttribute(outlineLevels.first, 'val');
    final parsed = value == null ? null : int.tryParse(value);
    if (parsed != null) {
      return _clampHeadingLevel(parsed + 1);
    }
  }
  return null;
}

/// Ob der Absatz eine Nummerierung trägt (`w:pPr/w:numPr` vorhanden).
bool _isListItem(XmlElement paragraph) {
  final properties = _wordChildren(paragraph, 'pPr');
  if (properties.isEmpty) return false;
  return _wordChildren(properties.first, 'numPr').isNotEmpty;
}

/// Baut den Block zu einem einzelnen Absatz mit dem gegebenen Index.
/// Überschrift schlägt Liste: Ein nummerierter Absatz mit
/// Überschriften-Formatvorlage bleibt eine Überschrift.
DocxBlock _blockForParagraph(XmlElement paragraph, int index) {
  final headingLevel = _headingLevelOf(paragraph);
  if (headingLevel != null) {
    return DocxBlock(
      kind: DocxBlockKind.heading,
      headingLevel: headingLevel,
      paragraphIndices: [index],
    );
  }
  if (_isListItem(paragraph)) {
    return DocxBlock(kind: DocxBlockKind.listItem, paragraphIndices: [index]);
  }
  return DocxBlock(kind: DocxBlockKind.paragraph, paragraphIndices: [index]);
}

/// Liest `word/document.xml` aus dem sicherheitsgeprüften Archiv und
/// parst es. Fehler wie in `docx_text.dart`: fehlender Eintrag →
/// `errDocxMissingEntry`, defektes XML → `errDocxUnreadable`
/// (jeweils [DocxTextException]).
XmlDocument _parseDocumentXml(Archive archive) {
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

/// Parst die Blockstruktur einer DOCX-Datei.
///
/// Die Bytes laufen zuerst durch [readZipSafely] — ein defektes oder
/// unsicheres Archiv wirft eine [ZipGuardException], bevor XML geparst
/// wird. Die vergebenen Absatzindizes decken jeden Absatz des
/// Dokuments genau einmal ab (per assert geprüft) und stimmen mit
/// [extractDocxParagraphs] überein.
DocxStructure parseDocxStructure(List<int> docxBytes) {
  final archive = readZipSafely(docxBytes);
  final document = _parseDocumentXml(archive);

  final allParagraphs = _paragraphsOf(document);
  final paragraphTexts = allParagraphs.map(_paragraphText).toList();
  // Position jedes Absatz-Elements in der globalen Reihenfolge. Die
  // Identität (nicht die Gleichheit) entscheidet, damit zwei textgleiche
  // Absätze nicht denselben Index bekommen.
  final indexOfParagraph = <XmlElement, int>{};
  for (var i = 0; i < allParagraphs.length; i++) {
    indexOfParagraph[allParagraphs[i]] = i;
  }

  XmlElement? body;
  final roots = document.children.whereType<XmlElement>();
  for (final root in roots) {
    final bodies = _wordChildren(root, 'body');
    if (bodies.isNotEmpty) {
      body = bodies.first;
      break;
    }
  }
  if (body == null) {
    throw DocxTextException(
      'Das DOCX-Dokument konnte nicht gelesen werden.',
      messageKey: 'errDocxUnreadable',
    );
  }

  final blocks = <DocxBlock>[];
  var assignedCount = 0;
  for (final child in body.children.whereType<XmlElement>()) {
    if (_isWordElement(child, 'p')) {
      final index = indexOfParagraph[child]!;
      blocks.add(_blockForParagraph(child, index));
      assignedCount++;
    } else if (_isWordElement(child, 'tbl')) {
      final rows = <DocxTableRow>[];
      for (final rowElement in _wordChildren(child, 'tr')) {
        final cells = <DocxTableCell>[];
        for (final cellElement in _wordChildren(rowElement, 'tc')) {
          // Alle w:p-Nachfahren der Zelle in Dokumentreihenfolge —
          // direkte Kinder wie Absätze verschachtelter Tabellen.
          final indices = _paragraphsOf(cellElement)
              .map((p) => indexOfParagraph[p]!)
              .toList();
          cells.add(DocxTableCell(paragraphIndices: indices));
          assignedCount += indices.length;
        }
        rows.add(DocxTableRow(cells: cells));
      }
      blocks.add(DocxBlock(kind: DocxBlockKind.table, tableRows: rows));
    } else {
      // Anderer Body-Container (z. B. w:sdt, w:sectPr): Absätze darin
      // werden als eigene Blöcke übernommen, damit die Indexdeckung
      // vollständig bleibt; Elemente ohne Absätze (w:sectPr) entfallen.
      for (final paragraph in _paragraphsOf(child)) {
        final index = indexOfParagraph[paragraph]!;
        blocks.add(_blockForParagraph(paragraph, index));
        assignedCount++;
      }
    }
  }
  assert(
    assignedCount == paragraphTexts.length,
    'DocxStructure: $assignedCount von ${paragraphTexts.length} '
    'Absätzen wurden Blöcken zugeordnet.',
  );
  return DocxStructure(blocks: blocks, paragraphTexts: paragraphTexts);
}
