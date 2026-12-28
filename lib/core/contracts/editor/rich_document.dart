/// Dokument-Modell für den Word-artigen Editor (Paket F; als Vertrag
/// in Paket 4 vorbereitet, in Paket F gebaut).
///
/// Das Modell ist reines Dart ohne Flutter- und ohne Paket-Abhängigkeit
/// und ist bewusst Delta-nah gehalten: Ein Dokument ist eine geordnete
/// Folge von Blöcken. Textblöcke tragen Absätze mit Inline-Läufen
/// ([TextRun], je Lauf eigene Inline-Attribute wie `bold` oder `color`)
/// plus Block-Attributen (`header`, `list`, `align` …), Tabellen sind
/// ein eigener Block-Typ ([TableBlock]) und Bilder ein eigener
/// Block-Typ ([ImageBlock]); beide werden in der Delta-Sicht als
/// Custom-Embeds (`utdocTable` / `utdocImage`) serialisiert — genau so
/// bettet Paket F sie in das Delta-JSON einer `.utdoc`-Datei ein.
///
/// Dieses Modell ist die gemeinsame Sprache zwischen Editor,
/// [UtdocStore] und den Export-Ports; es enthält keine Editor-Logik,
/// keine Auswahl-/Cursor-Zustände und keine Undo-Historie — das bleibt
/// der Editor-Implementierung in Paket F vorbehalten.
library;

import 'dart:convert';

/// Format-Kennung des `.utdoc`-Containers (JSON).
const String kUtdocFormat = 'utdoc';

/// Aktuelle Formatversion des `.utdoc`-Containers. Paket F erhöht sie
/// nur bei inkompatiblen Modelländerungen.
const int kUtdocFormatVersion = 1;

/// Inline-Attributschlüssel (wirken auf Textläufe innerhalb eines
/// Absatzes, Delta-Semantik von Paket F).
const Set<String> inlineAttributeKeys = {
  'bold',
  'italic',
  'underline',
  'strike',
  'color',
  'background',
  'size',
  'font',
  'link',
  'code',
  'script',
};

/// Block-Attributschlüssel (wirken auf den ganzen Absatz; sie stehen
/// in der Delta-Sicht auf dem Zeilenumbruch-Op).
const Set<String> blockAttributeKeys = {
  'header',
  'list',
  'align',
  'direction',
  'indent',
  'blockquote',
  'code-block',
  'line-height',
};

/// Die Inline-Teilmenge einer Attribut-Map (neue Map, Eingabe bleibt).
Map<String, dynamic> inlineAttributesOf(Map<String, dynamic> attributes) => {
  for (final entry in attributes.entries)
    if (inlineAttributeKeys.contains(entry.key)) entry.key: entry.value,
};

/// Die Block-Teilmenge einer Attribut-Map (neue Map, Eingabe bleibt).
Map<String, dynamic> blockAttributesOf(Map<String, dynamic> attributes) => {
  for (final entry in attributes.entries)
    if (blockAttributeKeys.contains(entry.key)) entry.key: entry.value,
};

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
    if (type == ImageBlock.blockType) return ImageBlock.fromJson(json);
    throw FormatException('Unbekannter Block-Typ: $type');
  }

  /// Liest einen Block aus einem Delta-Op. Text-Ops werden zu
  /// [TextBlock], die Custom-Embeds `utdocTable` / `utdocImage` zu
  /// [TableBlock] / [ImageBlock]. Wirft eine [FormatException] bei
  /// anderen Ops (z. B. fremde Embeds, die das Format nicht kennt).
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
    if (insert is Map && insert['utdocImage'] is Map) {
      return ImageBlock.fromJson(
        Map<String, dynamic>.from(insert['utdocImage'] as Map),
      );
    }
    throw FormatException('Nicht unterstütztes Delta-Op: $op');
  }
}

/// Ein Inline-Lauf eines [TextBlock]: zusammenhängender Text mit
/// einheitlichen Inline-Attributen (z. B. ein fett gedrucktes Wort
/// mitten im Satz). Block-Attribute stehen nicht am Lauf, sondern am
/// [TextBlock].
class TextRun {
  const TextRun(this.text, [this.attributes = const {}]);

  /// Lauftext (ohne Zeilenumbruch; der Absatz endet am Block).
  final String text;

  /// Inline-Attribute dieses Laufs (nur Schlüssel aus
  /// [inlineAttributeKeys], z. B. `{'bold': true}`, `{'color': '#c00000'}`).
  final Map<String, dynamic> attributes;

  Map<String, dynamic> toJson() => {
    'text': text,
    if (attributes.isNotEmpty) 'attributes': attributes,
  };

  factory TextRun.fromJson(Map<String, dynamic> json) {
    final text = json['text'];
    if (text is! String) {
      throw const FormatException('TextRun ohne Text.');
    }
    final attributes = json['attributes'];
    return TextRun(
      text,
      attributes is Map
          ? attributes.map((k, v) => MapEntry(k.toString(), v))
          : const {},
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TextRun &&
      other.text == text &&
      _deepEquals(other.attributes, attributes);

  @override
  int get hashCode => Object.hash(text, _deepHash(attributes));

  @override
  String toString() => 'TextRun("$text", $attributes)';
}

/// Ein Textblock: ein Absatz (ohne Zeilenumbruch am Ende; der Umbruch
/// ist in der Delta-Sicht implizit).
///
/// Zwei Formen, die über ihre kanonische Sicht ([inlineRuns] +
/// [blockAttributes]) gleich sind:
/// - **Einfach** (Paket-4-Form): [text] plus eine gemeinsame
///   Attribut-Map [attributes], die Inline- und Block-Schlüssel
///   gemischt tragen darf. [runs] ist `null`.
/// - **Lauf-Form** (Paket F): [runs] hält die Inline-Läufe des Absatzes
///   (gemischte Formatierung im Satz); [attributes] trägt dann nur
///   Block-Attribute und [text] ist die Verkettung der Lauftexte.
class TextBlock extends RichBlock {
  const TextBlock({required this.text, this.attributes = const {}})
    : runs = null;

  const TextBlock._rich({
    required this.text,
    required this.attributes,
    required this.runs,
  });

  /// Absatz mit Inline-Läufen (Paket F). [attributes] darf nur
  /// Block-Schlüssel tragen — Inline-Schlüssel gehören an die Läufe
  /// und werden mit [ArgumentError] abgelehnt statt still verschoben.
  factory TextBlock.rich({
    required List<TextRun> runs,
    Map<String, dynamic> attributes = const {},
  }) {
    if (runs.isEmpty) {
      throw ArgumentError('Ein TextBlock braucht mindestens einen Lauf.');
    }
    for (final key in attributes.keys) {
      if (inlineAttributeKeys.contains(key)) {
        throw ArgumentError(
          'Inline-Attribut "$key" gehört an einen TextRun, nicht an den Block.',
        );
      }
    }
    return TextBlock._rich(
      text: runs.map((run) => run.text).join(),
      attributes: attributes,
      runs: List.unmodifiable(runs),
    );
  }

  static const String blockType = 'text';

  /// Absatztext ohne abschließenden Zeilenumbruch. In der Lauf-Form
  /// die Verkettung aller Lauftexte.
  final String text;

  /// Attribute des Blocks. In der einfachen Form Delta-artige
  /// Attribute gemischt (z. B. `{'bold': true}`, `{'header': 1}`,
  /// `{'list': 'bullet'}`); in der Lauf-Form nur Block-Attribute.
  /// Werte müssen JSON-skalare Werte sein.
  final Map<String, dynamic> attributes;

  /// Inline-Läufe des Absatzes oder `null` in der einfachen Form.
  final List<TextRun>? runs;

  /// Die Inline-Läufe in kanonischer Sicht: in der einfachen Form ein
  /// einziger Lauf mit den Inline-Attributen aus [attributes].
  List<TextRun> get inlineRuns =>
      runs ?? [TextRun(text, inlineAttributesOf(attributes))];

  /// Die Block-Attribute in kanonischer Sicht: in der einfachen Form
  /// die Block-Teilmenge von [attributes], sonst [attributes] selbst.
  Map<String, dynamic> get blockAttributes =>
      runs == null ? blockAttributesOf(attributes) : attributes;

  @override
  String get type => blockType;

  @override
  Map<String, dynamic> toJson() {
    final currentRuns = runs;
    if (currentRuns == null) {
      return {
        'type': blockType,
        'text': text,
        if (attributes.isNotEmpty) 'attributes': attributes,
      };
    }
    return {
      'type': blockType,
      'runs': [for (final run in currentRuns) run.toJson()],
      if (attributes.isNotEmpty) 'attributes': attributes,
    };
  }

  @override
  Map<String, dynamic> toDeltaOp() => {
    'insert': '$text\n',
    if (attributes.isNotEmpty) 'attributes': attributes,
  };

  factory TextBlock.fromJson(Map<String, dynamic> json) {
    final runsJson = json['runs'];
    if (runsJson is List) {
      final runs = [
        for (final run in runsJson)
          TextRun.fromJson(Map<String, dynamic>.from(run as Map)),
      ];
      final text = json['text'];
      if (text is String && text != runs.map((r) => r.text).join()) {
        throw const FormatException(
          'TextBlock: "text" widerspricht den Läufen ("runs").',
        );
      }
      final attributes = json['attributes'];
      return TextBlock.rich(
        runs: runs,
        attributes: attributes is Map
            ? attributes.map((k, v) => MapEntry(k.toString(), v))
            : const {},
      );
    }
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
      _deepEquals(other.blockAttributes, blockAttributes) &&
      _deepEquals(other.inlineRuns, inlineRuns);

  @override
  int get hashCode =>
      Object.hash(text, _deepHash(blockAttributes), _deepHash(inlineRuns));

  @override
  String toString() => runs == null
      ? 'TextBlock("$text", $attributes)'
      : 'TextBlock.rich($runs, $attributes)';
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

/// Ein Bild-Block (Paket F): Das Bild selbst liegt als Datei im
/// MediaStore; der Block trägt nur den relativen Pfad (Ablage-Regel
/// §7: nie ein BLOB im Dokument), einen Alternativtext und — wenn beim
/// Einfügen ermittelbar — die Pixelmaße als Anzeige-Hinweis.
class ImageBlock extends RichBlock {
  const ImageBlock({
    required this.relativePath,
    this.alt = '',
    this.width,
    this.height,
  });

  static const String blockType = 'image';

  /// MediaStore-relativer Pfad der Bilddatei.
  final String relativePath;

  /// Alternativtext (Barrierefreiheit, Markdown-Export).
  final String alt;

  /// Bildbreite in Pixeln, falls bekannt.
  final int? width;

  /// Bildhöhe in Pixeln, falls bekannt.
  final int? height;

  @override
  String get type => blockType;

  @override
  Map<String, dynamic> toJson() => {
    'type': blockType,
    'path': relativePath,
    if (alt.isNotEmpty) 'alt': alt,
    if (width != null) 'width': width,
    if (height != null) 'height': height,
  };

  /// Delta-Sicht: Das Bild reist als ein Custom-Embed-Op
  /// (`utdocImage`) plus abschließender Zeilenumbruch.
  @override
  Map<String, dynamic> toDeltaOp() => {
    'insert': {'utdocImage': _embedJson()},
  };

  Map<String, dynamic> _embedJson() => {
    'path': relativePath,
    if (alt.isNotEmpty) 'alt': alt,
    if (width != null) 'width': width,
    if (height != null) 'height': height,
  };

  factory ImageBlock.fromJson(Map<String, dynamic> json) {
    final path = json['path'];
    if (path is! String || path.isEmpty) {
      throw const FormatException('ImageBlock ohne Pfad.');
    }
    final alt = json['alt'];
    final width = json['width'];
    final height = json['height'];
    return ImageBlock(
      relativePath: path,
      alt: alt is String ? alt : '',
      width: width is num ? width.toInt() : null,
      height: height is num ? height.toInt() : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ImageBlock &&
      other.relativePath == relativePath &&
      other.alt == alt &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(relativePath, alt, width, height);

  @override
  String toString() => 'ImageBlock($relativePath)';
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

  /// Nur die Bildblöcke des Dokuments, in Reihenfolge.
  Iterable<ImageBlock> get imageBlocks => blocks.whereType<ImageBlock>();

  /// Reiner Fließtext aller Textblöcke und Tabellenzellen (für Suche,
  /// Vorschau und Exporte ohne Formatierung). Bilder tragen ihren
  /// Alternativtext bei, sofern einer gesetzt ist.
  String get plainText {
    final parts = <String>[];
    for (final block in blocks) {
      if (block is TextBlock) parts.add(block.text);
      if (block is TableBlock) {
        for (final row in block.rows) {
          parts.add(row.map((cell) => cell.text).join('\t'));
        }
      }
      if (block is ImageBlock && block.alt.isNotEmpty) parts.add(block.alt);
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

  /// Delta-Sicht: Liste der Ops aller Blöcke. Textblöcke in der
  /// Lauf-Form zerfallen in ihre Lauf-Ops plus ein Umbruch-Op mit den
  /// Block-Attributen; Tabellen und Bilder erscheinen als Embed-Ops
  /// (`utdocTable` / `utdocImage`) plus eigenem Zeilenumbruch-Op,
  /// damit die Blockfolge im Delta verlustfrei bleibt.
  List<Map<String, dynamic>> toDelta() => [
    for (final block in blocks) ...[
      if (block is TextBlock && block.runs != null) ...[
        for (final run in block.runs!)
          {
            'insert': run.text,
            if (run.attributes.isNotEmpty) 'attributes': run.attributes,
          },
        {
          'insert': '\n',
          if (block.attributes.isNotEmpty) 'attributes': block.attributes,
        },
      ] else
        block.toDeltaOp(),
      if (block is TableBlock || block is ImageBlock) const {'insert': '\n'},
    ],
  ];

  /// Baut ein Dokument aus Delta-Ops ([toDelta] ist die Umkehrung).
  ///
  /// Der Parser versteht beide Delta-Schreibweisen: die Modell-Form
  /// (ein Op je Absatz, Text und Umbruch gemeinsam, Attribute gemischt
  /// am selben Op) und die Editor-Form (Lauf-Ops mit Inline-Attributen,
  /// Umbruch als eigenes Op mit den Block-Attributen). Absätze mit
  /// genau einem Lauf werden in die einfache [TextBlock]-Form
  /// kanonisiert, Absätze mit mehreren Läufen in die Lauf-Form — so
  /// sind Hin- und Rückweg für beide Schreibweisen verlustfrei.
  factory RichDocument.fromDelta(
    List<Map<String, dynamic>> ops, {
    String title = '',
  }) {
    final blocks = <RichBlock>[];
    var runs = <TextRun>[];
    var paragraphOpen = false;
    var afterEmbed = false;

    void closeParagraph(Map<String, dynamic> newlineAttributes) {
      final blockAttributes = blockAttributesOf(newlineAttributes);
      if (runs.isEmpty) {
        blocks.add(TextBlock(text: '', attributes: blockAttributes));
      } else if (runs.length == 1) {
        blocks.add(
          TextBlock(
            text: runs.single.text,
            attributes: {...runs.single.attributes, ...blockAttributes},
          ),
        );
      } else {
        blocks.add(TextBlock.rich(runs: runs, attributes: blockAttributes));
      }
      runs = <TextRun>[];
      paragraphOpen = false;
    }

    for (final op in ops) {
      var insert = op['insert'];
      final rawAttributes = op['attributes'];
      final attributes = rawAttributes is Map
          ? rawAttributes.map((k, v) => MapEntry(k.toString(), v))
          : const <String, dynamic>{};
      if (insert is String) {
        // Der Zeilenumbruch direkt nach einem Embed gehört zum Embed
        // (Editor-Deltas verschmelzen ihn ggf. mit folgendem Text zu
        // einem Op — nur das erste Zeichen wird verworfen).
        if (afterEmbed && attributes.isEmpty && insert.startsWith('\n')) {
          insert = insert.substring(1);
          afterEmbed = false;
          if (insert.isEmpty) continue;
        }
        afterEmbed = false;
        if (insert.isEmpty) continue;
        final segments = insert.split('\n');
        for (var i = 0; i < segments.length; i++) {
          if (i > 0) closeParagraph(attributes);
          final segment = segments[i];
          if (segment.isNotEmpty) {
            runs.add(TextRun(segment, inlineAttributesOf(attributes)));
            paragraphOpen = true;
          }
        }
      } else if (insert is Map) {
        // Ein Embed bildet einen eigenen Block; ein noch offener
        // Absatz wird vorher ohne Block-Attribute geschlossen.
        if (runs.isNotEmpty || paragraphOpen) closeParagraph(const {});
        afterEmbed = false;
        blocks.add(RichBlock.fromDeltaOp(op));
        afterEmbed = true;
      } else {
        throw FormatException('Nicht unterstütztes Delta-Op: $op');
      }
    }
    if (runs.isNotEmpty || paragraphOpen) closeParagraph(const {});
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
