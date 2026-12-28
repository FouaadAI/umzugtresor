/// Read-only-Ansicht eines [RichDocument] (Paket F): rendert Blöcke
/// als Flutter-Widgets — Überschriften, Absätze mit Inline-Läufen
/// (fett/kursiv/unterstrichen/durchgestrichen, Farbe, Hintergrund,
/// Größe, Schrift), Listen mit Markern, Zitate, Code-Blöcke,
/// Tabellen als Raster und Bilder aus dem MediaStore. Genutzt vom
/// Dokument-Viewer; der Editor nutzt seine eigene Fluss-Darstellung.
library;

import 'dart:io';

import 'package:flutter/material.dart';

import '../../../app/l10n_ext.dart';
import '../../../core/contracts/editor/rich_document.dart';
import '../../../core/editor/export_common.dart';

class RichDocumentView extends StatelessWidget {
  const RichDocumentView({
    super.key,
    required this.document,
    required this.resolveImagePath,
  });

  final RichDocument document;

  /// MediaStore-relativer Pfad → absoluter Dateipfad.
  final String Function(String relativePath) resolveImagePath;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    var orderedCounter = 0;
    for (final block in document.blocks) {
      if (block is TextBlock) {
        if (utdocListKind(block) == 'ordered') {
          orderedCounter++;
        } else {
          orderedCounter = 0;
        }
        children.add(_TextBlockView(block: block, orderedNumber: orderedCounter));
      } else if (block is TableBlock) {
        orderedCounter = 0;
        children.add(_TableView(table: block));
      } else if (block is ImageBlock) {
        orderedCounter = 0;
        children.add(_ImageView(block: block, resolvePath: resolveImagePath));
      }
    }
    if (children.isEmpty) {
      children.add(Text(context.l10n.docEmptyDocument));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          children[i],
        ],
      ],
    );
  }
}

class _TextBlockView extends StatelessWidget {
  const _TextBlockView({required this.block, required this.orderedNumber});

  final TextBlock block;
  final int orderedNumber;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final attrs = block.blockAttributes;
    final rtl = attrs['direction'] == 'rtl';
    final textDirection = rtl ? TextDirection.rtl : TextDirection.ltr;

    if (attrs['code-block'] == true) {
      return Container(
        width: double.infinity,
        color: theme.colorScheme.surfaceContainerHighest,
        padding: const EdgeInsets.all(8),
        child: Text(
          block.text,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
          textDirection: textDirection,
        ),
      );
    }

    final header = utdocHeaderLevel(block);
    if (header != null) {
      final style = switch (header) {
        1 => theme.textTheme.headlineSmall,
        2 => theme.textTheme.titleLarge,
        _ => theme.textTheme.titleMedium,
      };
      return Text.rich(
        _span(context, block, baseStyle: style),
        textDirection: textDirection,
      );
    }

    final kind = utdocListKind(block);
    if (kind != null) {
      final marker = switch (kind) {
        'bullet' => '•',
        'ordered' => '$orderedNumber.',
        'checked' => '☑',
        'unchecked' => '☐',
        _ => '•',
      };
      return Padding(
        padding: EdgeInsets.only(left: 16.0 * utdocIndentLevel(block)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: textDirection,
          children: [
            SizedBox(width: 22, child: Text(marker)),
            Expanded(
              child: Text.rich(
                _span(context, block),
                textDirection: textDirection,
              ),
            ),
          ],
        ),
      );
    }

    if (attrs['blockquote'] == true) {
      return Container(
        padding: const EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: theme.colorScheme.outline, width: 3),
          ),
        ),
        child: Text.rich(
          _span(
            context,
            block,
            baseStyle: theme.textTheme.bodyLarge?.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
          textDirection: textDirection,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(left: 16.0 * utdocIndentLevel(block)),
      child: Text.rich(
        _span(context, block),
        textAlign: switch (attrs['align']) {
          'center' => TextAlign.center,
          'right' => TextAlign.right,
          'justify' => TextAlign.justify,
          _ => rtl ? TextAlign.right : TextAlign.left,
        },
        textDirection: textDirection,
      ),
    );
  }

  InlineSpan _span(
    BuildContext context,
    TextBlock block, {
    TextStyle? baseStyle,
  }) {
    final base = baseStyle ?? Theme.of(context).textTheme.bodyLarge!;
    return TextSpan(
      children: [
        for (final run in block.inlineRuns) _runSpan(run, base),
      ],
    );
  }

  InlineSpan _runSpan(TextRun run, TextStyle base) {
    final attrs = run.attributes;
    final colorHex = normalizeHexColor(attrs['color']);
    final backgroundHex = normalizeHexColor(attrs['background']);
    final isLink = attrs['link'] is String &&
        (attrs['link'] as String).isNotEmpty;
    final decorations = <TextDecoration>[
      if (attrs['underline'] == true || isLink) TextDecoration.underline,
      if (attrs['strike'] == true) TextDecoration.lineThrough,
    ];
    return TextSpan(
      text: run.text,
      style: base.copyWith(
        fontWeight: attrs['bold'] == true ? FontWeight.bold : null,
        fontStyle: attrs['italic'] == true ? FontStyle.italic : null,
        fontFamily: attrs['code'] == true
            ? 'monospace'
            : switch (attrs['font']) {
                'serif' => 'serif',
                'monospace' => 'monospace',
                _ => null,
              },
        fontSize: attrs['size'] != null
            ? utdocFontSizePoints(attrs['size'], fallback: 14) + 2
            : null,
        color: isLink
            ? const Color(0xFF0563C1)
            : (colorHex != null
                  ? Color(int.parse('FF$colorHex', radix: 16))
                  : null),
        backgroundColor: backgroundHex != null
            ? Color(int.parse('FF$backgroundHex', radix: 16))
            : null,
        decoration: decorations.isEmpty
            ? null
            : TextDecoration.combine(decorations),
      ),
    );
  }
}

class _TableView extends StatelessWidget {
  const _TableView({required this.table});

  final TableBlock table;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Table(
      border: TableBorder.all(color: theme.colorScheme.outlineVariant),
      children: [
        for (var r = 0; r < table.rows.length; r++)
          TableRow(
            decoration: r == 0 && table.rows.first.any((c) => c.header)
                ? BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                  )
                : null,
            children: [
              for (final cell in table.rows[r])
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Text(
                    cell.text,
                    style: cell.header
                        ? theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          )
                        : theme.textTheme.bodyMedium,
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _ImageView extends StatelessWidget {
  const _ImageView({required this.block, required this.resolvePath});

  final ImageBlock block;
  final String Function(String relativePath) resolvePath;

  @override
  Widget build(BuildContext context) {
    final file = File(resolvePath(block.relativePath));
    if (!file.existsSync()) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.image_not_supported_outlined),
          title: Text(context.l10n.docImageMissing),
        ),
      );
    }
    return Image.file(
      file,
      semanticLabel: block.alt.isEmpty ? null : block.alt,
      errorBuilder: (context, error, stackTrace) => Card(
        child: ListTile(
          leading: const Icon(Icons.image_not_supported_outlined),
          title: Text(context.l10n.docImageCannotShow),
        ),
      ),
    );
  }
}
