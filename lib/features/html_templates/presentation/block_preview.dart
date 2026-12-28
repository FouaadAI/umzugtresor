/// Native Flutter-Vorschau der Engine-Blöcke (Spezifikation §10.12):
/// Zeigt dasselbe Block-Modell wie der PDF-Renderer — im Farb- oder
/// strikten Schwarz-Weiß-Modus —, ohne dass ein PDF erzeugt werden
/// muss. Reine Anzeige; Bearbeitung läuft über die Editor-Operationen
/// auf dem Block-Modell.
library;

import 'package:flutter/material.dart' hide TableCell;

import '../../../app/l10n_ext.dart';
import '../../../core/templates/block_model.dart';
import '../../../core/templates/template_css.dart';

class BlockPreview extends StatelessWidget {
  const BlockPreview({
    super.key,
    required this.blocks,
    required this.blackAndWhite,
  });

  final List<TemplateBlock> blocks;
  final bool blackAndWhite;

  @override
  Widget build(BuildContext context) {
    final effective = blackAndWhite ? applyBlackAndWhite(blocks) : blocks;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final block in effective) _BlockWidget(block: block),
        ],
      ),
    );
  }
}

Color _color(int argb) => Color(argb);

TextStyle _style(ResolvedStyle s, {double scale = 0.92}) {
  return TextStyle(
    fontSize: s.fontSizePt * scale,
    fontWeight: s.bold ? FontWeight.bold : FontWeight.normal,
    fontStyle: s.italic ? FontStyle.italic : FontStyle.normal,
    color: _color(s.colorArgb),
    height: s.lineHeight,
    fontFamily: switch (s.fontFamily) {
      TemplateFontFamily.serif => 'serif',
      TemplateFontFamily.mono => 'monospace',
      TemplateFontFamily.sans => null,
    },
  );
}

TextAlign _align(TemplateAlign a) => switch (a) {
      TemplateAlign.center => TextAlign.center,
      TemplateAlign.right => TextAlign.right,
      TemplateAlign.justify => TextAlign.justify,
      TemplateAlign.left => TextAlign.left,
    };

Widget _runsWidget(List<TextRun> runs, ResolvedStyle style) {
  return Text.rich(
    TextSpan(
      style: _style(style),
      children: [
        for (final run in runs)
          TextSpan(
            text: run.text,
            style: TextStyle(
              fontWeight: run.bold ? FontWeight.bold : FontWeight.normal,
              fontStyle: run.italic ? FontStyle.italic : FontStyle.normal,
            ),
          ),
      ],
    ),
    textAlign: _align(style.align),
  );
}

class _BlockWidget extends StatelessWidget {
  const _BlockWidget({required this.block});

  final TemplateBlock block;

  @override
  Widget build(BuildContext context) {
    final s = block.style;
    Widget child;
    switch (block) {
      case HeadingBlock b:
        child = _runsWidget(b.runs, b.style);
      case ParagraphBlock b:
        child = _runsWidget(b.runs, b.style);
      case ListBlock b:
        child = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < b.items.length; i++)
              Padding(
                padding: const EdgeInsets.only(left: 10, bottom: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 16,
                      child: Text(b.ordered ? '${i + 1}.' : '•',
                          style: _style(b.style)),
                    ),
                    Expanded(child: _runsWidget(b.items[i], b.style)),
                  ],
                ),
              ),
          ],
        );
      case TableBlock b:
        child = _TableWidget(block: b);
      case SignatureBlock b:
        child = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            const Divider(color: Colors.black, thickness: 0.75, height: 1),
            const SizedBox(height: 3),
            Text(b.label, style: _style(b.style, scale: 0.8)),
          ],
        );
      case DividerBlock _:
        child = Divider(
          color: s.borderColorArgb != null
              ? _color(s.borderColorArgb!)
              : Colors.grey,
          thickness: s.borderWidthPt > 0 ? s.borderWidthPt : 0.75,
        );
      case PageBreakBlock _:
        child = Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [
            const Expanded(child: Divider(color: Colors.blueGrey)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(context.l10n.htmlBlockPageBreak,
                  style:
                      const TextStyle(color: Colors.blueGrey, fontSize: 11)),
            ),
            const Expanded(child: Divider(color: Colors.blueGrey)),
          ]),
        );
    }
    if (s.backgroundArgb != null || s.paddingPt > 0) {
      child = Container(
        color: s.backgroundArgb != null ? _color(s.backgroundArgb!) : null,
        padding: EdgeInsets.all(s.paddingPt),
        child: child,
      );
    }
    return Padding(
      padding: EdgeInsets.only(top: s.marginTopPt, bottom: s.marginBottomPt),
      child: child,
    );
  }
}

class _TableWidget extends StatelessWidget {
  const _TableWidget({required this.block});

  final TableBlock block;

  @override
  Widget build(BuildContext context) {
    final borderColor = block.style.borderColorArgb != null
        ? _color(block.style.borderColorArgb!)
        : Colors.grey;
    final borderWidth =
        block.style.borderWidthPt > 0 ? block.style.borderWidthPt : 0.5;
    Widget cell(TableCell c, ResolvedStyle style, {bool header = false}) {
      return Container(
        color: header && block.headerStyle.backgroundArgb != null
            ? _color(block.headerStyle.backgroundArgb!)
            : null,
        padding: EdgeInsets.all(style.paddingPt > 0 ? style.paddingPt : 4),
        child: _runsWidget(
            c.runs, header ? style.copyWith(bold: true) : style),
      );
    }

    return Table(
      border: TableBorder.all(color: borderColor, width: borderWidth),
      children: [
        if (block.header.isNotEmpty)
          TableRow(children: [
            for (final c in block.header) cell(c, block.headerStyle, header: true),
          ]),
        for (final row in block.rows)
          TableRow(children: [
            for (var i = 0; i < block.columnCount; i++)
              if (i < row.length)
                cell(row[i], block.style)
              else
                const SizedBox(),
          ]),
      ],
    );
  }
}
