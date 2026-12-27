/// Vorlagen-Engine (Spezifikation §10.12): Lädt ein Vorlagen-Paket
/// (template.html + style.css + schema.json), prüft es gegen die
/// Sicherheitsgrenze und rendert es mit Formulardaten in das
/// Block-Modell. Reines Dart — kein Flutter, kein Netz, keine
/// Plattformaufrufe. Der PDF-Renderer liegt hinter der schmalen
/// Schnittstelle in template_pdf.dart und liest nur noch Blöcke.
library;

import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'block_model.dart';
import 'html_sanitizer.dart';
import 'template_css.dart';
import 'template_schema.dart';

/// Ein geladenes, geprüftes Vorlagen-Paket.
class TemplatePackage {
  TemplatePackage._({
    required this.schema,
    required this.sanitizedHtml,
    required this.stylesheet,
    required this.source,
    required this.warnings,
    required this.contentHash,
  });

  final TemplateSchema schema;

  /// SHA-256 über die drei Rohdateien des Pakets (HTML, CSS, Schema).
  /// Entwürfe merken sich diesen Hash beim Speichern; weicht er später
  /// ab, hat sich die Vorlage seitdem geändert („Veraltet"-Hinweis).
  final String contentHash;

  /// Bereinigter HTML-Baum (Ausgangspunkt jedes Renderns).
  final SanitizedHtml sanitizedHtml;
  final TemplateStylesheet stylesheet;

  /// Herkunft: 'asset' (gebündelt) oder 'import' (lokaler App-Speicher).
  final String source;

  /// Nicht-blockierende Hinweise aus Sanitizing/CSS-Prüfung.
  final List<String> warnings;

  String get id => schema.id;
  String get title => schema.title;

  /// Lädt ein Paket aus den drei Dateiinhalten. Wirft
  /// [TemplateSchemaException] bei Schemafehlern und
  /// [TemplateSecurityException] bei Verstößen gegen die
  /// Sicherheitsgrenze — ein Paket wird nie still verändert geladen,
  /// ohne dass die Bereinigung in [warnings] sichtbar wäre.
  factory TemplatePackage.load({
    required String html,
    required String css,
    required String schemaJson,
    required String source,
  }) {
    final schema = TemplateSchema.parse(schemaJson);
    final sanitized = sanitizeTemplateHtml(html);
    final stylesheet = TemplateStylesheet.parse(css);
    return TemplatePackage._(
      schema: schema,
      sanitizedHtml: sanitized,
      stylesheet: stylesheet,
      source: source,
      warnings: [...sanitized.warnings, ...stylesheet.warnings],
      contentHash: sha256
          .convert(utf8.encode('$html\u0000$css\u0000$schemaJson'))
          .toString(),
    );
  }
}

/// Ergebnis eines Render-Laufs: Blöcke plus Hinweise (z. B. unbekannte
/// Platzhalter, fehlende Tabellenfelder).
class TemplateRenderResult {
  const TemplateRenderResult({required this.blocks, required this.warnings});

  final List<TemplateBlock> blocks;
  final List<String> warnings;
}

/// Platzhalter-Muster {{schluessel}} in Textknoten.
final RegExp _placeholderPattern = RegExp(r'\{\{\s*([a-zA-Z0-9_]+)\s*\}\}');

/// Rendert ein Paket mit [values] (Schema-Werte) in Blöcke.
/// [today] ist injizierbar (Tests) und füllt {{__today__}}.
TemplateRenderResult renderTemplate(
  TemplatePackage package,
  Map<String, Object?> values, {
  DateTime? today,
}) {
  final renderer = _BlockRenderer(package, values, today ?? DateTime.now());
  final blocks = renderer.renderNodes(package.sanitizedHtml.children, null);
  return TemplateRenderResult(blocks: blocks, warnings: renderer.warnings);
}

/// Formatiert einen Feldwert für die Textersetzung: Daten werden als
/// TT.MM.JJJJ ausgegeben, Boolean als Ja/Nein, Zahlen unverändert
/// (Einheiten stehen im Formular bzw. im Vorlagentext).
String formatValueForTemplate(TemplateFieldDef? field, Object? value) {
  if (value == null) return '';
  if (value is bool) return value ? 'Ja' : 'Nein';
  final s = value.toString();
  if (field?.type == TemplateFieldType.date) {
    final iso = DateTime.tryParse(s);
    if (iso != null) {
      return '${iso.day.toString().padLeft(2, '0')}.'
          '${iso.month.toString().padLeft(2, '0')}.${iso.year}';
    }
  }
  return s;
}

class _BlockRenderer {
  _BlockRenderer(this.package, this.values, this.today);

  final TemplatePackage package;
  final Map<String, Object?> values;
  final DateTime today;
  final List<String> warnings = [];
  int _idCounter = 0;

  String _nextId() => 'b${++_idCounter}';

  String substitute(String text, {Map<String, String>? rowContext}) {
    return text.replaceAllMapped(_placeholderPattern, (m) {
      final key = m.group(1)!;
      if (key == '__today__') {
        return '${today.day.toString().padLeft(2, '0')}.'
            '${today.month.toString().padLeft(2, '0')}.${today.year}';
      }
      if (rowContext != null && rowContext.containsKey(key)) {
        return rowContext[key]!;
      }
      final field = package.schema.fieldByKey(key);
      if (field == null) {
        warnings.add('Unbekannter Platzhalter "{{$key}}" in der Vorlage.');
        return m.group(0)!;
      }
      if (field.type == TemplateFieldType.table ||
          field.type == TemplateFieldType.signature) {
        return '';
      }
      return formatValueForTemplate(field, values[key]);
    });
  }

  List<String> _classes(HtmlNode node) {
    final raw = node.attributes['class'] ?? '';
    return raw.split(RegExp(r'\s+')).where((c) => c.isNotEmpty).toList();
  }

  ResolvedStyle _style(HtmlNode node, ResolvedStyle? inherited) =>
      package.stylesheet.resolve(node.tag ?? 'div', _classes(node),
          inherited: inherited);

  List<TemplateBlock> renderNodes(
      List<HtmlNode> nodes, ResolvedStyle? inherited) {
    final blocks = <TemplateBlock>[];
    for (final node in nodes) {
      blocks.addAll(_renderNode(node, inherited));
    }
    return blocks;
  }

  List<TemplateBlock> _renderNode(HtmlNode node, ResolvedStyle? inherited) {
    if (node.isText) {
      final text = (node.text ?? '').trim();
      if (text.isEmpty) return const [];
      final style = inherited ?? const ResolvedStyle();
      return [
        ParagraphBlock(
            id: _nextId(), runs: [TextRun(substitute(text))], style: style),
      ];
    }
    final tag = node.tag!;
    final style = _style(node, inherited);

    // Signaturbereich hat Vorrang vor der Container-Behandlung.
    final signatureKey = node.attributes['data-signature'];
    if (signatureKey != null) {
      final field = package.schema.fieldByKey(signatureKey);
      final label = node.attributes['data-label'] ??
          (node.plainText.trim().isNotEmpty
              ? substitute(node.plainText.trim())
              : null) ??
          field?.label ??
          'Unterschrift';
      return [
        SignatureBlock(
            id: _nextId(), fieldKey: signatureKey, label: label, style: style),
      ];
    }

    if (style.pageBreakBefore) {
      return [
        PageBreakBlock(id: _nextId(), style: style),
        ..._renderContent(node, tag, style),
      ];
    }
    return _renderContent(node, tag, style);
  }

  List<TemplateBlock> _renderContent(
      HtmlNode node, String tag, ResolvedStyle style) {
    switch (tag) {
      case 'h1':
      case 'h2':
      case 'h3':
      case 'h4':
        return [
          HeadingBlock(
            id: _nextId(),
            level: int.parse(tag.substring(1)),
            runs: _inlineRuns(node, style, bold: true),
            style: style,
          ),
        ];
      case 'p':
      case 'small':
        final runs = _inlineRuns(node, style);
        if (runsToPlainText(runs).trim().isEmpty) return const [];
        return [ParagraphBlock(id: _nextId(), runs: runs, style: style)];
      case 'hr':
        return [DividerBlock(id: _nextId(), style: style)];
      case 'br':
        return const [];
      case 'ul':
      case 'ol':
        final items = <List<TextRun>>[];
        for (final child in node.children) {
          if (child.tag == 'li') {
            items.add(_inlineRuns(child, _style(child, style)));
          }
        }
        if (items.isEmpty) return const [];
        return [
          ListBlock(
              id: _nextId(),
              ordered: tag == 'ol',
              items: items,
              style: style),
        ];
      case 'table':
        final table = _renderTable(node, style);
        return table == null ? const [] : [table];
      default:
        // Container (div, section, article, header, footer, thead/tbody
        // außerhalb von Tabellen u. a.): Kinder als Blöcke übernehmen;
        // reine Inline-Inhalte werden zu einem Absatz zusammengefasst.
        if (_hasOnlyInlineChildren(node)) {
          final runs = _inlineRuns(node, style);
          if (runsToPlainText(runs).trim().isEmpty) return const [];
          return [ParagraphBlock(id: _nextId(), runs: runs, style: style)];
        }
        return renderNodes(node.children, style);
    }
  }

  bool _hasOnlyInlineChildren(HtmlNode node) {
    const blockTags = {
      'h1', 'h2', 'h3', 'h4', 'p', 'div', 'section', 'article', 'header',
      'footer', 'ul', 'ol', 'table', 'hr',
    };
    return node.children.every((c) => c.isText || !blockTags.contains(c.tag));
  }

  /// Baut Textläufe aus den Inline-Kindern eines Elements. strong/b und
  /// em/i setzen Fett/Kursiv, span/a werden stilistisch aufgelöst,
  /// <br> wird zum Zeilenumbruch im Lauf.
  List<TextRun> _inlineRuns(HtmlNode node, ResolvedStyle style,
      {bool bold = false, bool italic = false}) {
    final runs = <TextRun>[];
    void addRun(String text, bool b, bool i) {
      if (text.isEmpty) return;
      final substituted = substitute(text);
      if (substituted.isEmpty) return;
      if (runs.isNotEmpty &&
          runs.last.bold == b &&
          runs.last.italic == i) {
        final last = runs.removeLast();
        runs.add(TextRun(last.text + substituted, bold: b, italic: i));
      } else {
        runs.add(TextRun(substituted, bold: b, italic: i));
      }
    }

    void walk(HtmlNode n, bool b, bool i) {
      if (n.isText) {
        addRun(n.text ?? '', b, i);
        return;
      }
      switch (n.tag) {
        case 'strong':
        case 'b':
          for (final c in n.children) {
            walk(c, true, i);
          }
        case 'em':
        case 'i':
          for (final c in n.children) {
            walk(c, b, true);
          }
        case 'br':
          addRun('\n', b, i);
        default:
          final childStyle = _style(n, style);
          for (final c in n.children) {
            walk(c, b || childStyle.bold, i || childStyle.italic);
          }
      }
    }

    for (final child in node.children) {
      walk(child, bold || style.bold && node.tag == 'th', italic);
    }
    return runs;
  }

  TableBlock? _renderTable(HtmlNode node, ResolvedStyle style) {
    List<HtmlNode> rowsOf(HtmlNode parent) => parent.children
        .where((c) => c.tag == 'tr')
        .toList(growable: false);

    final headerRows = <HtmlNode>[];
    final bodySections = <HtmlNode>[];
    for (final child in node.children) {
      if (child.tag == 'thead') headerRows.addAll(rowsOf(child));
      if (child.tag == 'tbody' || child.tag == 'tfoot') bodySections.add(child);
      if (child.tag == 'tr') bodySections.add(child);
    }

    List<TableCell> cellsOf(HtmlNode tr, {required bool header}) {
      final cells = <TableCell>[];
      for (final cell in tr.children) {
        if (cell.tag != 'td' && cell.tag != 'th') continue;
        final cellStyle = _style(cell, style);
        cells.add(TableCell(
          runs: _inlineRuns(cell, cellStyle),
          align: cellStyle.align,
          widthPercent: cellStyle.columnWidthPercent,
        ));
      }
      return cells;
    }

    final rows = <List<TableCell>>[];
    var header = headerRows.isEmpty
        ? const <TableCell>[]
        : cellsOf(headerRows.first, header: true);
    var headerStyle = headerRows.isEmpty
        ? TemplateStylesheet.uaDefaults('th')
        : _style(
            headerRows.first.children
                .firstWhere((c) => c.tag == 'th' || c.tag == 'td',
                    orElse: () => headerRows.first),
            style);

    /// Tabellen ohne <thead>: Die erste Zeile wird zum Kopf, wenn sie
    /// ausschließlich aus <th>-Zellen besteht (gültiges HTML, bei
    /// importierten Paketen üblich) — sonst erschiene sie doppelt
    /// (als Kopf-Ersatz UND als normale Zeile) bzw. der Kopf fehlte.
    bool tryConsumeHeader(HtmlNode tr) {
      if (header.isNotEmpty || rows.isNotEmpty) return false;
      final cells = tr.children
          .where((c) => c.tag == 'td' || c.tag == 'th')
          .toList();
      if (cells.isEmpty || cells.any((c) => c.tag != 'th')) return false;
      header = cellsOf(tr, header: true);
      headerStyle = _style(cells.first, style);
      return true;
    }

    void addRepeatRows(HtmlNode prototypeTr, String fieldKey) {
      final field = package.schema.fieldByKey(fieldKey);
      final raw = values[fieldKey];
      if (field == null || field.type != TemplateFieldType.table) {
        warnings.add(
            'data-repeat="$fieldKey" verweist auf kein Tabellenfeld des Schemas.');
        return;
      }
      if (raw is! List) {
        if (raw != null) {
          warnings.add('Tabellenfeld "$fieldKey" enthält keine Zeilenliste.');
        }
        return;
      }
      for (final rawRow in raw) {
        if (rawRow is! Map) continue;
        final context = <String, String>{
          for (final e in rawRow.entries)
            e.key.toString(): formatValueForTemplate(null, e.value),
        };
        final cells = <TableCell>[];
        for (final cell in prototypeTr.children) {
          if (cell.tag != 'td' && cell.tag != 'th') continue;
          final cellStyle = _style(cell, style);
          final text = substitute(cell.plainText, rowContext: context);
          cells.add(TableCell(
            runs: [TextRun(text)],
            align: cellStyle.align,
            widthPercent: cellStyle.columnWidthPercent,
          ));
        }
        rows.add(cells);
      }
    }

    for (final section in bodySections) {
      if (section.tag == 'tr') {
        final repeat = section.attributes['data-repeat'];
        if (repeat != null) {
          addRepeatRows(section, repeat);
        } else if (!tryConsumeHeader(section)) {
          rows.add(cellsOf(section, header: false));
        }
        continue;
      }
      final sectionRepeat = section.attributes['data-repeat'];
      final sectionRows = rowsOf(section);
      if (sectionRepeat != null) {
        if (sectionRows.isNotEmpty) {
          var prototype = sectionRows.first;
          if (tryConsumeHeader(prototype)) {
            if (sectionRows.length < 2) continue;
            prototype = sectionRows[1];
          }
          addRepeatRows(prototype, sectionRepeat);
        }
      } else {
        for (final tr in sectionRows) {
          final repeat = tr.attributes['data-repeat'];
          if (repeat != null) {
            addRepeatRows(tr, repeat);
          } else if (!tryConsumeHeader(tr)) {
            rows.add(cellsOf(tr, header: false));
          }
        }
      }
    }

    if (header.isEmpty && rows.isEmpty) return null;
    return TableBlock(
      id: _nextId(),
      header: header,
      rows: rows,
      style: style,
      headerStyle: headerStyle,
    );
  }
}
