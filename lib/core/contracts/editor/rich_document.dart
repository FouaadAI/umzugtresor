/// Dokument-Modell für den späteren Word-artigen Editor (Paket F,
/// Schnittstellen-Vorbereitung in Paket 4 — vorbereitet, nicht gebaut).
///
/// Das Modell ist reines Dart ohne Flutter- und ohne Paket-Abhängigkeit
/// und ist bewusst Delta-nah gehalten: Ein Dokument ist eine geordnete
/// Folge von Blöcken. Textblöcke tragen Text plus ein Attribut-Map
/// (Schlüssel/Werte im Stil der Delta-Attribute, z. B. `bold`, `header`,
/// `list`), Tabellen sind ein eigener Block-Typ ([TableBlock]) und
/// werden in der Delta-Sicht als Custom-Embed (`utdocTable`)
/// serialisiert — genau so wird Paket F sie in das Delta-JSON einer
/// `.utdoc`-Datei einbetten.
///
/// Dieses Modell ist die gemeinsame Sprache zwischen Editor,
/// [UtdocStore] und den Export-Ports; es enthält keine Editor-Logik,
/// keine Auswahl-/Cursor-Zustände und keine Undo-Historie — das bleibt
/// Paket F vorbehalten.
library;

import 'dart:convert';

/// Format-Kennung des `.utdoc`-Containers (JSON).
const String kUtdocFormat = 'utdoc';

/// Aktuelle Formatversion des `.utdoc`-Containers. Paket F erhöht sie
/// nur bei inkompatiblen Modelländerungen.
const int kUtdocFormatVersion = 1;

/// Ein Block eines [RichDocument]. Jeder Block kennt seine JSON-Form
/// (mit `type`-Diskriminator) und seine Delta-Sicht ([toDeltaOp]).
abstract class RichBlock {
  const RichBlock();

  /// Diskriminator in der JSON-Form (`text`, `table`).
  String get type;

  /// JSON-Form dieses Blocks (inkl. `type`).
  Map<String, dynamic> toJson();

  /// Ein Delta-Op (`insert`, ggf. `attributes`) für diesen Block.
  Map<String, dynamic> toDeltaOp();

  /// Liest einen Block aus seiner JSON-Form. Wirft eine
  /// [FormatException] bei unbekanntem `type` oder falscher Struktur.
  factory RichBlock.fromJson(Map<String, dynamic> json) {
    final type = json['type'];
    if (type == TextBlock.blockType) return TextBlock.fromJson(json);
    if (type == TableBlock.blockType) return TableBlock.fromJson(json);
    throw FormatException('Unbekannter Block-Typ: $type');
  }

  /// Liest einen Block aus einem Delta-Op. Text-Ops werden zu
  /// [TextBlock], das Custom-Embed `utdocTable` zu [TableBlock].
  /// Wirft eine [FormatException] bei anderen Ops (z. B. Bild-Embeds —
  /// die definiert erst Paket F).
  factory RichBlock.fromDeltaOp(Map<String, dynamic> op) {
    final insert = op['insert'];
    if (insert is String) {
      final attributes = op['attributes'];
      return TextBlock(
        text: insert.endsWith('\n')
            ? insert.substring(0, insert.length - 1)
            : insert,
        attributes: attributes is Map
            ? attributes.map((k, v) => MapEntry(k.toString(), v))
            : const {},
      );
    }
    if (insert is Map && insert['utdocTable'] is Map) {
      return TableBlock.fromJson(
        Map<String, dynamic>.from(insert['utdocTable'] as Map),
      );
    }
    throw FormatException('Nicht unterstütztes Delta-Op: $op');
  }
}

/// Ein Textblock: ein Absatz (ohne Zeilenumbruch am Ende; der Umbruch
/// ist in der Delta-Sicht implizit) plus Delta-artige Attribute.
class TextBlock extends RichBlock {
  const TextBlock({required this.text, this.attributes = const {}});

  static const String blockType = 'text';

  /// Absatztext ohne abschließenden Zeilenumbruch.
  final String text;

  /// Delta-artige Attribute (z. B. `{'bold': true}`, `{'header': 1}`,
  /// `{'list': 'bullet'}`). Werte müssen JSON-skalare Werte sein.
  final Map<String, dynamic> attributes;

  @override
  String get type => blockType;

  @override
  Map<String, dynamic> toJson() => {
    'type': blockType,
    'text': text,
    if (attributes.isNotEmpty) 'attributes': attributes,
  };

  @override
  Map<String, dynamic> toDeltaOp() => {
    'insert': '$text\n',
    if (attributes.isNotEmpty) 'attributes': attributes,
  };

  factory TextBlock.fromJson(Map<String, dynamic> json) {
    final text = json['text'];
    if (text is! String) {
      throw const FormatException('TextBlock ohne Text.');
    }
    final attributes = json['attributes'];
    return TextBlock(
      text: text,
      attributes: attributes is Map
          ? attributes.map((k, v) => MapEntry(k.toString(), v))
          : const {},
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TextBlock &&
      other.text == text &&
      _deepEquals(other.attributes, attributes);

  @override
  int get hashCode => Object.hash(text, _deepHash(attributes));

  @override
  String toString() => 'TextBlock("$text", $attributes)';
}

/// Eine Zelle einer [TableBlock]-Tabelle.
class TableCell {
  const TableCell({required this.text, this.header = false});

  /// Zelleninhalt als einfacher Text. Rich-Text in Zellen ist eine
  /// Entscheidung von Paket F und hier bewusst nicht modelliert.
  final String text;

  /// Ob die Zelle eine Kopfzelle ist (erste Zeile / erste Spalte).
  final bool header;

  Map<String, dynamic> toJson() => {'text': text, if (header) 'header': true};

  factory TableCell.fromJson(Map<String, dynamic> json) {
    final text = json['text'];
    if (text is! String) {
      throw const FormatException('TableCell ohne Text.');
    }
    return TableCell(text: text, header: json['header'] == true);
  }

  @override
  bool operator ==(Object other) =>
      other is TableCell && other.text == text && other.header == header;

  @override
  int get hashCode => Object.hash(text, header);

  @override
  String toString() => 'TableCell("$text", header: $header)';
}

/// Ein Tabellen-Block: eigener Block-Typ im Modell (Paket F baut darauf
/// seinen eigenen TableBlock für den Editor auf, weil das
/// Delta-Standardmodell keine Tabellen kennt).
///
/// Invariante: Alle Zeilen haben gleich viele Zellen. Der Konstruktor
/// erzwingt sie mit einer [ArgumentError] — keine stillen Reparaturen.
class TableBlock extends RichBlock {
  TableBlock({required List<List<TableCell>> rows})
    : rows = List.unmodifiable(rows.map(List<TableCell>.unmodifiable)) {
    if (rows.isEmpty) {
      throw ArgumentError('Eine Tabelle braucht mindestens eine Zeile.');
    }
    final width = rows.first.length;
    if (width == 0) {
      throw ArgumentError('Eine Tabelle braucht mindestens eine Spalte.');
    }
    if (rows.any((row) => row.length != width)) {
      throw ArgumentError('Alle Tabellenzeilen brauchen gleich viele Zellen.');
    }
  }

  static const String blockType = 'table';

  /// Zeilen × Zellen, unveränderlich.
  final List<List<TableCell>> rows;

  int get columnCount => rows.first.length;
  int get rowCount => rows.length;

  @override
  String get type => blockType;

  @override
  Map<String, dynamic> toJson() => {
    'type': blockType,
    'rows': [
      for (final row in rows) [for (final cell in row) cell.toJson()],
    ],
  };

  /// Delta-Sicht: Die Tabelle reist als ein Custom-Embed-Op
  /// (`utdocTable`) plus abschließender Zeilenumbruch.
  @override
  Map<String, dynamic> toDeltaOp() => {
    'insert': {'utdocTable': _embedJson()},
  };

  Map<String, dynamic> _embedJson() => {
    'rows': [
      for (final row in rows) [for (final cell in row) cell.toJson()],
    ],
  };

  factory TableBlock.fromJson(Map<String, dynamic> json) {
    final rows = json['rows'];
    if (rows is! List) {
      throw const FormatException('TableBlock ohne Zeilenliste.');
    }
    return TableBlock(
      rows: [
        for (final row in rows)
          [
            for (final cell in (row as List))
              TableCell.fromJson(Map<String, dynamic>.from(cell as Map)),
          ],
      ],
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TableBlock && _deepEquals(other.rows, rows);

  @override
  int get hashCode => _deepHash(rows);

  @override
  String toString() => 'TableBlock(${rowCount}x$columnCount)';
}

/// Ein vollständiges Rich-Text-Dokument (`.utdoc`-Inhalt).
///
/// [toJson] ist die Container-Form (Format, Version, Titel, Blöcke),
/// [toDelta] / [RichDocument.fromDelta] die reine Delta-Sicht der
/// Blöcke, wie Paket F sie an den Editor übergibt.
class RichDocument {
  RichDocument({
    required this.title,
    required List<RichBlock> blocks,
    this.formatVersion = kUtdocFormatVersion,
  }) : blocks = List.unmodifiable(blocks);

  /// Dokumenttitel (Anzeige- und Dateinamen-Basis im Tresor).
  final String title;

  /// Geordnete Blöcke, unveränderlich.
  final List<RichBlock> blocks;

  /// Formatversion, mit der das Dokument gelesen/geschrieben wird.
  final int formatVersion;

  /// Nur die Textblöcke des Dokuments, in Reihenfolge.
  Iterable<TextBlock> get textBlocks => blocks.whereType<TextBlock>();

  /// Nur die Tabellenblöcke des Dokuments, in Reihenfolge.
  Iterable<TableBlock> get tableBlocks => blocks.whereType<TableBlock>();

  /// Reiner Fließtext aller Textblöcke und Tabellenzellen (für Suche,
  /// Vorschau und Exporte ohne Formatierung).
  String get plainText {
    final parts = <String>[];
    for (final block in blocks) {
      if (block is TextBlock) parts.add(block.text);
      if (block is TableBlock) {
        for (final row in block.rows) {
          parts.add(row.map((cell) => cell.text).join('\t'));
        }
      }
    }
    return parts.join('\n');
  }

  Map<String, dynamic> toJson() => {
    'format': kUtdocFormat,
    'version': formatVersion,
    'title': title,
    'blocks': [for (final block in blocks) block.toJson()],
  };

  /// Serialisiert das Dokument als JSON-String (`.utdoc`-Dateiinhalt).
  String encode() => jsonEncode(toJson());

  factory RichDocument.fromJson(Map<String, dynamic> json) {
    final format = json['format'];
    if (format != null && format != kUtdocFormat) {
      throw FormatException('Kein $kUtdocFormat-Dokument: $format');
    }
    final version = json['version'];
    if (version is num && version > kUtdocFormatVersion) {
      throw FormatException(
        'Dokumentversion $version ist neuer als unterstützt '
        '($kUtdocFormatVersion).',
      );
    }
    final blocks = json['blocks'];
    if (blocks is! List) {
      throw const FormatException('Dokument ohne Blockliste.');
    }
    final title = json['title'];
    return RichDocument(
      title: title is String ? title : '',
      formatVersion: version is num ? version.toInt() : kUtdocFormatVersion,
      blocks: [
        for (final block in blocks)
          RichBlock.fromJson(Map<String, dynamic>.from(block as Map)),
      ],
    );
  }

  /// Liest ein Dokument aus einem `.utdoc`-JSON-String.
  factory RichDocument.decode(String source) =>
      RichDocument.fromJson(jsonDecode(source) as Map<String, dynamic>);

  /// Delta-Sicht: Liste der Ops aller Blöcke. Tabellen erscheinen als
  /// `utdocTable`-Embed plus eigenem Zeilenumbruch-Op, damit die
  /// Blockfolge im Delta verlustfrei bleibt.
  List<Map<String, dynamic>> toDelta() => [
    for (final block in blocks) ...[
      block.toDeltaOp(),
      if (block is TableBlock) const {'insert': '\n'},
    ],
  ];

  /// Baut ein Dokument aus Delta-Ops ([toDelta] ist die Umkehrung).
  factory RichDocument.fromDelta(
    List<Map<String, dynamic>> ops, {
    String title = '',
  }) {
    final blocks = <RichBlock>[];
    for (final op in ops) {
      final insert = op['insert'];
      // Der Zeilenumbruch nach einem Tabellen-Embed gehört zur Tabelle.
      if (insert == '\n' && blocks.lastOrNull is TableBlock) continue;
      blocks.add(RichBlock.fromDeltaOp(op));
    }
    return RichDocument(title: title, blocks: blocks);
  }

  @override
  bool operator ==(Object other) =>
      other is RichDocument &&
      other.title == title &&
      other.formatVersion == formatVersion &&
      _deepEquals(other.blocks, blocks);

  @override
  int get hashCode => Object.hash(title, formatVersion, _deepHash(blocks));

  @override
  String toString() => 'RichDocument("$title", ${blocks.length} Blöcke)';
}

/// Strukturelle Gleichheit für Listen/Maps/Skalare (JSON-nahe Werte
/// und die Modell-Objekte mit eigenem `==`).
bool _deepEquals(Object? a, Object? b) {
  if (identical(a, b)) return true;
  if (a is List && b is List) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!_deepEquals(a[i], b[i])) return false;
    }
    return true;
  }
  if (a is Map && b is Map) {
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (!b.containsKey(key) || !_deepEquals(a[key], b[key])) return false;
    }
    return true;
  }
  return a == b;
}

int _deepHash(Object? value) {
  if (value is List) return Object.hashAll(value.map(_deepHash));
  if (value is Map) {
    return Object.hashAllUnordered(
      value.entries.map((e) => Object.hash(e.key, _deepHash(e.value))),
    );
  }
  return value.hashCode;
}
