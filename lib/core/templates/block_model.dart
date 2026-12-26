/// Block-Modell der Vorlagen-Engine (Spezifikation §10.12): Das
/// gerenderte Dokument ist eine Liste typisierter Blöcke. Der
/// Direkt-Bearbeitungsmodus arbeitet auf genau diesem Modell; Entwürfe
/// speichern es als JSON-Snapshot, der PDF-Renderer und die
/// Flutter-Vorschau lesen dieselben Blöcke. Reines Dart.
library;

import 'template_css.dart';

/// Ein Textlauf mit einfacher Inline-Formatierung.
class TextRun {
  const TextRun(this.text, {this.bold = false, this.italic = false});

  final String text;
  final bool bold;
  final bool italic;

  TextRun copyWith({String? text, bool? bold, bool? italic}) => TextRun(
        text ?? this.text,
        bold: bold ?? this.bold,
        italic: italic ?? this.italic,
      );

  Map<String, Object?> toJson() => {
        't': text,
        if (bold) 'b': true,
        if (italic) 'i': true,
      };

  factory TextRun.fromJson(Map<String, dynamic> json) => TextRun(
        json['t']?.toString() ?? '',
        bold: json['b'] == true,
        italic: json['i'] == true,
      );

  @override
  bool operator ==(Object other) =>
      other is TextRun &&
      other.text == text &&
      other.bold == bold &&
      other.italic == italic;

  @override
  int get hashCode => Object.hash(text, bold, italic);
}

String runsToPlainText(List<TextRun> runs) => runs.map((r) => r.text).join();

List<TextRun> runsFromJson(Object? raw) {
  if (raw is! List) return const [];
  return raw
      .whereType<Map<String, dynamic>>()
      .map(TextRun.fromJson)
      .toList(growable: false);
}

List<Map<String, Object?>> runsToJson(List<TextRun> runs) =>
    runs.map((r) => r.toJson()).toList();

/// Basis aller Blöcke. [id] ist innerhalb eines Dokuments stabil und
/// wird vom Editor zum gezielten Ändern verwendet.
sealed class TemplateBlock {
  const TemplateBlock({required this.id, required this.style});

  final String id;
  final ResolvedStyle style;

  /// Klartext des Blocks (für FTS5-Index und Titel-Ableitung).
  String get plainText;

  Map<String, Object?> toJson();

  TemplateBlock copyWithStyle(ResolvedStyle style);

  static TemplateBlock fromJson(Map<String, dynamic> json) {
    final style = resolvedStyleFromJson(
        json['style'] as Map<String, dynamic>? ?? const {});
    switch (json['type']) {
      case 'heading':
        return HeadingBlock(
          id: json['id']?.toString() ?? '',
          level: (json['level'] as num?)?.toInt() ?? 2,
          runs: runsFromJson(json['runs']),
          style: style,
        );
      case 'paragraph':
        return ParagraphBlock(
          id: json['id']?.toString() ?? '',
          runs: runsFromJson(json['runs']),
          style: style,
        );
      case 'table':
        return TableBlock(
          id: json['id']?.toString() ?? '',
          header: _cellsFromJson(json['header']),
          rows: (json['rows'] as List? ?? const [])
              .map(_cellsFromJson)
              .toList(),
          style: style,
          headerStyle: resolvedStyleFromJson(
              json['headerStyle'] as Map<String, dynamic>? ?? const {}),
        );
      case 'list':
        return ListBlock(
          id: json['id']?.toString() ?? '',
          ordered: json['ordered'] == true,
          items: (json['items'] as List? ?? const [])
              .map(runsFromJson)
              .toList(),
          style: style,
        );
      case 'signature':
        return SignatureBlock(
          id: json['id']?.toString() ?? '',
          fieldKey: json['fieldKey']?.toString() ?? '',
          label: json['label']?.toString() ?? '',
          style: style,
        );
      case 'divider':
        return DividerBlock(id: json['id']?.toString() ?? '', style: style);
      case 'pagebreak':
        return PageBreakBlock(id: json['id']?.toString() ?? '', style: style);
      default:
        throw FormatException(
            'Unbekannter Blocktyp: ${json['type']}');
    }
  }

  static List<TableCell> _cellsFromJson(Object? raw) {
    if (raw is! List) return const [];
    return raw.whereType<Map<String, dynamic>>().map((c) {
      return TableCell(
        runs: runsFromJson(c['runs']),
        align: _alignFromName(c['align']?.toString()),
        widthPercent: (c['w'] as num?)?.toDouble(),
      );
    }).toList();
  }
}

TemplateAlign _alignFromName(String? name) => switch (name) {
      'center' => TemplateAlign.center,
      'right' => TemplateAlign.right,
      'justify' => TemplateAlign.justify,
      _ => TemplateAlign.left,
    };

class HeadingBlock extends TemplateBlock {
  const HeadingBlock({
    required super.id,
    required this.level,
    required this.runs,
    required super.style,
  });

  /// 1–4.
  final int level;
  final List<TextRun> runs;

  @override
  String get plainText => runsToPlainText(runs);

  @override
  Map<String, Object?> toJson() => {
        'type': 'heading',
        'id': id,
        'level': level,
        'runs': runsToJson(runs),
        'style': resolvedStyleToJson(style),
      };

  @override
  HeadingBlock copyWithStyle(ResolvedStyle style) =>
      HeadingBlock(id: id, level: level, runs: runs, style: style);

  HeadingBlock copyWith({int? level, List<TextRun>? runs}) => HeadingBlock(
        id: id,
        level: level ?? this.level,
        runs: runs ?? this.runs,
        style: style,
      );
}

class ParagraphBlock extends TemplateBlock {
  const ParagraphBlock({
    required super.id,
    required this.runs,
    required super.style,
  });

  final List<TextRun> runs;

  @override
  String get plainText => runsToPlainText(runs);

  @override
  Map<String, Object?> toJson() => {
        'type': 'paragraph',
        'id': id,
        'runs': runsToJson(runs),
        'style': resolvedStyleToJson(style),
      };

  @override
  ParagraphBlock copyWithStyle(ResolvedStyle style) =>
      ParagraphBlock(id: id, runs: runs, style: style);

  ParagraphBlock copyWith({List<TextRun>? runs}) =>
      ParagraphBlock(id: id, runs: runs ?? this.runs, style: style);
}

/// Eine Tabellenzelle.
class TableCell {
  const TableCell({
    required this.runs,
    this.align = TemplateAlign.left,
    this.widthPercent,
  });

  final List<TextRun> runs;
  final TemplateAlign align;
  final double? widthPercent;

  String get plainText => runsToPlainText(runs);

  Map<String, Object?> toJson() => {
        'runs': runsToJson(runs),
        if (align != TemplateAlign.left) 'align': align.name,
        if (widthPercent != null) 'w': widthPercent,
      };

  TableCell copyWith({List<TextRun>? runs}) => TableCell(
        runs: runs ?? this.runs,
        align: align,
        widthPercent: widthPercent,
      );
}

class TableBlock extends TemplateBlock {
  const TableBlock({
    required super.id,
    required this.header,
    required this.rows,
    required super.style,
    required this.headerStyle,
  });

  /// Kopfzellen (leer = keine Kopfzeile).
  final List<TableCell> header;
  final List<List<TableCell>> rows;
  final ResolvedStyle headerStyle;

  int get columnCount =>
      rows.fold(header.length, (m, r) => r.length > m ? r.length : m);

  @override
  String get plainText => [
        for (final c in header) c.plainText,
        for (final row in rows) ...row.map((c) => c.plainText),
      ].join(' ');

  @override
  Map<String, Object?> toJson() => {
        'type': 'table',
        'id': id,
        'header': header.map((c) => c.toJson()).toList(),
        'rows': rows.map((r) => r.map((c) => c.toJson()).toList()).toList(),
        'style': resolvedStyleToJson(style),
        'headerStyle': resolvedStyleToJson(headerStyle),
      };

  @override
  TableBlock copyWithStyle(ResolvedStyle style) => TableBlock(
      id: id, header: header, rows: rows, style: style, headerStyle: headerStyle);

  TableBlock copyWith({
    List<TableCell>? header,
    List<List<TableCell>>? rows,
  }) =>
      TableBlock(
        id: id,
        header: header ?? this.header,
        rows: rows ?? this.rows,
        style: style,
        headerStyle: headerStyle,
      );
}

class ListBlock extends TemplateBlock {
  const ListBlock({
    required super.id,
    required this.ordered,
    required this.items,
    required super.style,
  });

  final bool ordered;
  final List<List<TextRun>> items;

  @override
  String get plainText => items.map(runsToPlainText).join(' ');

  @override
  Map<String, Object?> toJson() => {
        'type': 'list',
        'id': id,
        'ordered': ordered,
        'items': items.map(runsToJson).toList(),
        'style': resolvedStyleToJson(style),
      };

  @override
  ListBlock copyWithStyle(ResolvedStyle style) => ListBlock(
      id: id, ordered: ordered, items: items, style: style);

  ListBlock copyWith({List<List<TextRun>>? items}) => ListBlock(
      id: id, ordered: ordered, items: items ?? this.items, style: style);
}

/// Unterschriftsbereich: Linie, Beschriftung, optional eingebettetes
/// Signaturbild (wird beim PDF-Export über [fieldKey] aufgelöst).
class SignatureBlock extends TemplateBlock {
  const SignatureBlock({
    required super.id,
    required this.fieldKey,
    required this.label,
    required super.style,
  });

  final String fieldKey;
  final String label;

  @override
  String get plainText => label;

  @override
  Map<String, Object?> toJson() => {
        'type': 'signature',
        'id': id,
        'fieldKey': fieldKey,
        'label': label,
        'style': resolvedStyleToJson(style),
      };

  @override
  SignatureBlock copyWithStyle(ResolvedStyle style) => SignatureBlock(
      id: id, fieldKey: fieldKey, label: label, style: style);
}

class DividerBlock extends TemplateBlock {
  const DividerBlock({required super.id, required super.style});

  @override
  String get plainText => '';

  @override
  Map<String, Object?> toJson() =>
      {'type': 'divider', 'id': id, 'style': resolvedStyleToJson(style)};

  @override
  DividerBlock copyWithStyle(ResolvedStyle style) =>
      DividerBlock(id: id, style: style);
}

class PageBreakBlock extends TemplateBlock {
  const PageBreakBlock({required super.id, required super.style});

  @override
  String get plainText => '';

  @override
  Map<String, Object?> toJson() =>
      {'type': 'pagebreak', 'id': id, 'style': resolvedStyleToJson(style)};

  @override
  PageBreakBlock copyWithStyle(ResolvedStyle style) =>
      PageBreakBlock(id: id, style: style);
}

// ---------------------------------------------------------------------------
// ResolvedStyle ⇄ JSON (Entwurf-Snapshots)
// ---------------------------------------------------------------------------

Map<String, Object?> resolvedStyleToJson(ResolvedStyle s) => {
      'fs': s.fontSizePt,
      if (s.bold) 'b': true,
      if (s.italic) 'i': true,
      if (s.underline) 'u': true,
      'c': s.colorArgb,
      if (s.backgroundArgb != null) 'bg': s.backgroundArgb,
      if (s.align != TemplateAlign.left) 'al': s.align.name,
      if (s.fontFamily != TemplateFontFamily.sans) 'ff': s.fontFamily.name,
      'lh': s.lineHeight,
      'mt': s.marginTopPt,
      'mb': s.marginBottomPt,
      'pd': s.paddingPt,
      if (s.borderColorArgb != null) 'bc': s.borderColorArgb,
      'bw': s.borderWidthPt,
      if (s.pageBreakBefore) 'pb': true,
      if (s.avoidBreakInside) 'ab': true,
      if (s.columnWidthPercent != null) 'cw': s.columnWidthPercent,
    };

ResolvedStyle resolvedStyleFromJson(Map<String, dynamic> json) {
  return ResolvedStyle(
    fontSizePt: (json['fs'] as num?)?.toDouble() ?? 11,
    bold: json['b'] == true,
    italic: json['i'] == true,
    underline: json['u'] == true,
    colorArgb: (json['c'] as num?)?.toInt() ?? 0xFF000000,
    backgroundArgb: (json['bg'] as num?)?.toInt(),
    align: _alignFromName(json['al']?.toString()),
    fontFamily: switch (json['ff']?.toString()) {
      'serif' => TemplateFontFamily.serif,
      'mono' => TemplateFontFamily.mono,
      _ => TemplateFontFamily.sans,
    },
    lineHeight: (json['lh'] as num?)?.toDouble() ?? 1.35,
    marginTopPt: (json['mt'] as num?)?.toDouble() ?? 0,
    marginBottomPt: (json['mb'] as num?)?.toDouble() ?? 6,
    paddingPt: (json['pd'] as num?)?.toDouble() ?? 0,
    borderColorArgb: (json['bc'] as num?)?.toInt(),
    borderWidthPt: (json['bw'] as num?)?.toDouble() ?? 0,
    pageBreakBefore: json['pb'] == true,
    avoidBreakInside: json['ab'] == true,
    columnWidthPercent: (json['cw'] as num?)?.toDouble(),
  );
}

// ---------------------------------------------------------------------------
// Live-Edit-Operationen (rein, unveränderlich — Direkt-Bearbeitungsmodus)
// ---------------------------------------------------------------------------

/// Ersetzt den Text eines Überschriften-/Absatz-Blocks durch einen
/// einzelnen Lauf (Formatierung des ersten Laufs bleibt erhalten).
List<TemplateBlock> editBlockText(
    List<TemplateBlock> blocks, String blockId, String newText) {
  return blocks.map((b) {
    if (b.id != blockId) return b;
    final runs = [TextRun(newText)];
    return switch (b) {
      HeadingBlock h => h.copyWith(runs: runs),
      ParagraphBlock p => p.copyWith(runs: runs),
      _ => b,
    };
  }).toList();
}

/// Wandelt einen Absatz in eine Überschrift der Stufe [level] (1–4)
/// oder zurück in einen Absatz (level 0).
List<TemplateBlock> editBlockKind(
    List<TemplateBlock> blocks, String blockId, int level) {
  return blocks.map((b) {
    if (b.id != blockId) return b;
    if (level <= 0) {
      return switch (b) {
        HeadingBlock h =>
          ParagraphBlock(id: h.id, runs: h.runs, style: h.style),
        _ => b,
      };
    }
    final clamped = level.clamp(1, 4);
    return switch (b) {
      ParagraphBlock p => HeadingBlock(
          id: p.id, level: clamped, runs: p.runs, style: p.style),
      HeadingBlock h => h.copyWith(level: clamped),
      _ => b,
    };
  }).toList();
}

/// Fügt einen Block an Position [index] ein (geklemmt).
List<TemplateBlock> insertBlock(
    List<TemplateBlock> blocks, int index, TemplateBlock block) {
  final out = List<TemplateBlock>.of(blocks);
  out.insert(index.clamp(0, out.length), block);
  return out;
}

/// Entfernt einen Block.
List<TemplateBlock> removeBlock(List<TemplateBlock> blocks, String blockId) =>
    blocks.where((b) => b.id != blockId).toList();

/// Verschiebt einen Block um [delta] Positionen (−1 = nach oben).
List<TemplateBlock> moveBlock(
    List<TemplateBlock> blocks, String blockId, int delta) {
  final idx = blocks.indexWhere((b) => b.id == blockId);
  if (idx < 0) return blocks;
  final target = (idx + delta).clamp(0, blocks.length - 1);
  if (target == idx) return blocks;
  final out = List<TemplateBlock>.of(blocks);
  final block = out.removeAt(idx);
  out.insert(target, block);
  return out;
}

/// Hängt eine leere Zeile an eine Tabelle an.
List<TemplateBlock> addTableRow(List<TemplateBlock> blocks, String blockId) {
  return blocks.map((b) {
    if (b.id != blockId || b is! TableBlock) return b;
    final cols = b.columnCount;
    final row = List<TableCell>.generate(
        cols, (_) => const TableCell(runs: [TextRun('')]));
    return b.copyWith(rows: [...b.rows, row]);
  }).toList();
}

/// Entfernt die Tabellenzeile [rowIndex].
List<TemplateBlock> removeTableRow(
    List<TemplateBlock> blocks, String blockId, int rowIndex) {
  return blocks.map((b) {
    if (b.id != blockId || b is! TableBlock) return b;
    if (rowIndex < 0 || rowIndex >= b.rows.length) return b;
    final rows = List<List<TableCell>>.of(b.rows)..removeAt(rowIndex);
    return b.copyWith(rows: rows);
  }).toList();
}

/// Setzt den Text einer Tabellenzelle.
List<TemplateBlock> setTableCellText(List<TemplateBlock> blocks,
    String blockId, int rowIndex, int colIndex, String text) {
  return blocks.map((b) {
    if (b.id != blockId || b is! TableBlock) return b;
    if (rowIndex < 0 || rowIndex >= b.rows.length) return b;
    final rows = b.rows.map((r) => List<TableCell>.of(r)).toList();
    if (colIndex < 0 || colIndex >= rows[rowIndex].length) return b;
    rows[rowIndex][colIndex] =
        rows[rowIndex][colIndex].copyWith(runs: [TextRun(text)]);
    return b.copyWith(rows: rows);
  }).toList();
}

/// Wendet die strikten S/W-Regeln auf alle Blöcke an (Druck-Modus).
List<TemplateBlock> applyBlackAndWhite(List<TemplateBlock> blocks) {
  return blocks.map((b) {
    if (b is TableBlock) {
      return TableBlock(
        id: b.id,
        header: b.header,
        rows: b.rows,
        style: b.style.toBlackAndWhite(),
        headerStyle: b.headerStyle.toBlackAndWhite(isTableHeader: true),
      );
    }
    return b.copyWithStyle(b.style.toBlackAndWhite());
  }).toList();
}

/// Gesamter Klartext eines Dokuments (FTS5-Index, Titel-Ableitung).
String blocksToPlainText(List<TemplateBlock> blocks) => blocks
    .map((b) => b.plainText)
    .where((t) => t.trim().isNotEmpty)
    .join('\n');

/// Serialisiert ein ganzes Dokument (Entwurf-Snapshot).
List<Map<String, Object?>> blocksToJson(List<TemplateBlock> blocks) =>
    blocks.map((b) => b.toJson()).toList();

/// Liest einen Entwurf-Snapshot zurück.
List<TemplateBlock> blocksFromJson(Object? raw) {
  if (raw is! List) return const [];
  return raw
      .whereType<Map<String, dynamic>>()
      .map(TemplateBlock.fromJson)
      .toList();
}
