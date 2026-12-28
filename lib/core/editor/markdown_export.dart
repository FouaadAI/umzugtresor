/// Markdown-Export für `.utdoc`-Dokumente (Paket F,
/// [DocumentExportPort]).
///
/// Die Abbildung ist fest definiert und per Test zugesichert:
/// - Titel (Option) als `#`-Überschrift vorangestellt.
/// - Überschriften 1–3 als `#`/`##`/`###`, Listen als `-`,
///   `1.`-Folge (je Gruppe neu nummeriert), `- [ ]` / `- [x]`,
///   Zitate mit `> `, Code-Blöcke als ```-Zaun.
/// - Inline: `**fett**`, `*kursiv*`, `~~durchgestrichen~~`,
///   `<u>unterstrichen</u>` (Markdown kennt kein Unterstreichen),
///   `` `Code` ``, `[Text](url)` für Links.
/// - Tabellen als Pipe-Tabellen (erste Zeile = Kopfzeile).
/// - Bilder als `![Alt](Pfad)` mit dem MediaStore-relativen Pfad.
/// Nicht abbildbar und daher bewusst weggelassen (im SPEC §10.19
/// benannt): Farben, Hintergrund, Schriftart/-größe, Ausrichtung,
/// Schreibrichtung, Kopfzellen-Markierung jenseits der ersten Zeile.
library;

import 'dart:convert';

import '../contracts/editor/editor_ports.dart';
import '../contracts/editor/rich_document.dart';
import 'export_common.dart';

class UtdocMarkdownExport implements DocumentExportPort {
  const UtdocMarkdownExport();

  @override
  DocumentExportFormat get format => DocumentExportFormat.markdown;

  @override
  String suggestedBaseName(RichDocument document) =>
      utdocSuggestedBaseName(document);

  @override
  Future<List<int>> export(
    RichDocument document, {
    DocumentExportOptions options = const DocumentExportOptions(),
  }) async {
    return utf8.encode(renderMarkdown(document, options: options));
  }

  /// Die exakte Markdown-Ausgabe (eine schließende Newline).
  String renderMarkdown(
    RichDocument document, {
    DocumentExportOptions options = const DocumentExportOptions(),
  }) {
    final chunks = <String>[];
    if (options.includeTitle && document.title.trim().isNotEmpty) {
      chunks.add('# ${document.title.trim()}');
    }
    var orderedCounter = 0;
    var previousWasListItem = false;
    for (final block in document.blocks) {
      if (block is TextBlock) {
        final kind = utdocListKind(block);
        if (kind == 'ordered') {
          orderedCounter++;
        } else {
          orderedCounter = 0;
        }
        final rendered = _renderTextBlock(block, orderedCounter);
        // Aufeinanderfolgende Listenpunkte bilden eine enge Liste
        // (einfache Newline), alle anderen Blöcke stehen frei.
        if (kind != null && previousWasListItem && chunks.isNotEmpty) {
          chunks[chunks.length - 1] = '${chunks.last}\n$rendered';
        } else {
          chunks.add(rendered);
        }
        previousWasListItem = kind != null;
      } else if (block is TableBlock) {
        orderedCounter = 0;
        previousWasListItem = false;
        chunks.add(_renderTable(block));
      } else if (block is ImageBlock) {
        orderedCounter = 0;
        previousWasListItem = false;
        chunks.add('![${block.alt}](${block.relativePath})');
      }
    }
    return '${chunks.join('\n\n')}\n';
  }

  String _renderTextBlock(TextBlock block, int orderedNumber) {
    final attrs = block.blockAttributes;
    if (attrs['code-block'] == true) {
      return '```\n${block.text}\n```';
    }
    final header = utdocHeaderLevel(block);
    if (header != null) {
      return '${'#' * header} ${_renderRuns(block)}';
    }
    final kind = utdocListKind(block);
    if (kind != null) {
      final indent = '  ' * utdocIndentLevel(block);
      final marker = switch (kind) {
        'bullet' => '- ',
        'ordered' => '$orderedNumber. ',
        'checked' => '- [x] ',
        'unchecked' => '- [ ] ',
        _ => '- ',
      };
      return '$indent$marker${_renderRuns(block)}';
    }
    if (attrs['blockquote'] == true) {
      return '> ${_renderRuns(block)}';
    }
    return _renderRuns(block);
  }

  String _renderRuns(TextBlock block) {
    return block.inlineRuns.map(_renderRun).join();
  }

  String _renderRun(TextRun run) {
    final attrs = run.attributes;
    if (attrs['code'] == true) {
      // Code kennt keine weitere Formatierung; Backticks im Text
      // werden über einen längeren Zaun abgesichert.
      final fence = run.text.contains('`') ? '``' : '`';
      return '$fence${run.text}$fence';
    }
    var out = _escapeText(run.text);
    final bold = attrs['bold'] == true;
    final italic = attrs['italic'] == true;
    if (bold && italic) {
      out = '***$out***';
    } else if (bold) {
      out = '**$out**';
    } else if (italic) {
      out = '*$out*';
    }
    if (attrs['strike'] == true) out = '~~$out~~';
    if (attrs['underline'] == true) out = '<u>$out</u>';
    final link = attrs['link'];
    if (link is String && link.isNotEmpty) {
      out = '[$out]($link)';
    }
    return out;
  }

  /// Maskiert die Zeichen, die im Fließtext Markdown-Bedeutung hätten.
  String _escapeText(String text) {
    return text
        .replaceAll('\\', '\\\\')
        .replaceAll('`', '\\`')
        .replaceAll('*', '\\*')
        .replaceAll('_', '\\_')
        .replaceAll('[', '\\[')
        .replaceAll(']', '\\]');
  }

  String _renderTable(TableBlock table) {
    String cell(String text) => text.replaceAll('|', '\\|');
    final lines = <String>[];
    final header = table.rows.first;
    lines.add('| ${header.map((c) => cell(c.text)).join(' | ')} |');
    lines.add('| ${List.filled(table.columnCount, '---').join(' | ')} |');
    for (final row in table.rows.skip(1)) {
      lines.add('| ${row.map((c) => cell(c.text)).join(' | ')} |');
    }
    return lines.join('\n');
  }
}
