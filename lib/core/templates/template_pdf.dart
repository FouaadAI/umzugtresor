/// PDF-Renderer der Vorlagen-Engine (Spezifikation §10.12): Blöcke →
/// A4-PDF über das vorhandene `pdf`-Paket — dieselbe Engine wie alle
/// anderen App-PDFs, kein WebView, kein Netz. Die Schnittstelle ist
/// bewusst schmal ([TemplatePdfRenderer]), damit Schema-, Sanitizing-
/// und Block-Logik unabhängig vom Renderer testbar bleiben.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../pdf/pdf_common.dart';
import '../pdf/pdf_fonts.dart';
import 'block_model.dart';
import 'template_css.dart';

/// Optionen eines Render-Laufs.
class TemplateRenderOptions {
  const TemplateRenderOptions({
    this.blackAndWhite = false,
    this.pageMarginPt = 42,
    this.footerNote = 'UmzugTresor — lokal erstellt, ohne Server',
  });

  /// Strikter Schwarz-Weiß-/Druck-Modus (Regeln in template_css.dart).
  final bool blackAndWhite;

  /// Seitenrand in Punkt (aus @page der Vorlage oder Standard 42 pt).
  final double pageMarginPt;
  final String footerNote;
}

/// Schmale Renderer-Schnittstelle der Engine.
abstract class TemplatePdfRenderer {
  Future<Uint8List> render({
    required List<TemplateBlock> blocks,
    required TemplateRenderOptions options,

    /// Signaturbilder je Feld-Schlüssel (PNG/JPEG-Bytes aus den
    /// gespeicherten Signaturen); ohne Bild wird eine Linie gerendert.
    Map<String, Uint8List> signatureImages = const {},
  });
}

/// Standard-Renderer auf Basis des `pdf`-Pakets.
class PwTemplatePdfRenderer implements TemplatePdfRenderer {
  const PwTemplatePdfRenderer();

  @override
  Future<Uint8List> render({
    required List<TemplateBlock> blocks,
    required TemplateRenderOptions options,
    Map<String, Uint8List> signatureImages = const {},
  }) async {
    final effective =
        options.blackAndWhite ? applyBlackAndWhite(blocks) : blocks;
    final fonts = await PdfFonts.load();
    final doc = pw.Document(theme: fonts.theme);
    final widgets = <pw.Widget>[];
    for (final block in effective) {
      widgets.addAll(_blockWidgets(block, signatureImages, fonts));
    }
    if (widgets.isEmpty) {
      widgets.add(pw.Text(''));
    }
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(options.pageMarginPt),
        footer: pdfFooter,
        build: (_) => widgets,
      ),
    );
    return doc.save();
  }

  /// Familien-Abbildung auf die eingebetteten Schriften (§10.13):
  /// sans → Noto Sans, serif → DejaVu Serif, mono → DejaVu Sans Mono.
  pw.Font _font(
      PdfFontSet fonts, TemplateFontFamily family, bool bold, bool italic) {
    final mapped = switch (family) {
      TemplateFontFamily.serif => PdfFontFamily.dejavuSerif,
      TemplateFontFamily.mono => PdfFontFamily.dejavuMono,
      TemplateFontFamily.sans => PdfFontFamily.notoSans,
    };
    return fonts.resolve(mapped,
        weight: bold ? PdfFontWeightLevel.bold : PdfFontWeightLevel.regular,
        italic: italic);
  }

  pw.TextStyle _textStyle(PdfFontSet fonts, ResolvedStyle style,
      {bool? bold, bool? italic, double? fontSize}) {
    final b = bold ?? style.bold;
    final i = italic ?? style.italic;
    return pw.TextStyle(
      font: _font(fonts, style.fontFamily, b, i),
      fontFallback: fonts.fallbackFonts,
      fontSize: fontSize ?? style.fontSizePt,
      color: PdfColor.fromInt(style.colorArgb),
      lineSpacing: (style.lineHeight - 1) * (fontSize ?? style.fontSizePt),
      decoration: style.underline
          ? pw.TextDecoration.underline
          : pw.TextDecoration.none,
    );
  }

  pw.TextAlign _align(TemplateAlign align) => switch (align) {
        TemplateAlign.center => pw.TextAlign.center,
        TemplateAlign.right => pw.TextAlign.right,
        TemplateAlign.justify => pw.TextAlign.justify,
        TemplateAlign.left => pw.TextAlign.left,
      };

  pw.Widget _runsWidget(PdfFontSet fonts, List<TextRun> runs, ResolvedStyle style) {
    return pw.RichText(
      textAlign: _align(style.align),
      text: pw.TextSpan(
        style: _textStyle(fonts, style),
        children: [
          for (final run in runs)
            pw.TextSpan(
              text: run.text,
              style: _textStyle(fonts, style, bold: run.bold, italic: run.italic),
            ),
        ],
      ),
    );
  }

  pw.Widget _withBlockChrome(pw.Widget child, ResolvedStyle style) {
    var widget = child;
    if (style.backgroundArgb != null || style.paddingPt > 0) {
      widget = pw.Container(
        color: style.backgroundArgb != null
            ? PdfColor.fromInt(style.backgroundArgb!)
            : null,
        padding: pw.EdgeInsets.all(style.paddingPt),
        child: widget,
      );
    }
    if (style.marginTopPt > 0 || style.marginBottomPt > 0) {
      widget = pw.Padding(
        padding: pw.EdgeInsets.only(
            top: style.marginTopPt, bottom: style.marginBottomPt),
        child: widget,
      );
    }
    return widget;
  }

  List<pw.Widget> _blockWidgets(TemplateBlock block,
      Map<String, Uint8List> signatureImages, PdfFontSet fonts) {
    switch (block) {
      case HeadingBlock b:
        return [_withBlockChrome(_runsWidget(fonts, b.runs, b.style), b.style)];
      case ParagraphBlock b:
        return [_withBlockChrome(_runsWidget(fonts, b.runs, b.style), b.style)];
      case ListBlock b:
        final items = <pw.Widget>[];
        for (var i = 0; i < b.items.length; i++) {
          items.add(pw.Padding(
            padding: const pw.EdgeInsets.only(left: 12, bottom: 2),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  width: 14,
                  child: pw.Text(b.ordered ? '${i + 1}.' : '•',
                      style: _textStyle(fonts, b.style)),
                ),
                pw.Expanded(child: _runsWidget(fonts, b.items[i], b.style)),
              ],
            ),
          ));
        }
        return [
          _withBlockChrome(pw.Column(children: items), b.style),
        ];
      case TableBlock b:
        return [_withBlockChrome(_tableWidget(fonts, b), b.style)];
      case SignatureBlock b:
        final image = signatureImages[b.fieldKey];
        return [
          _withBlockChrome(
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (image != null)
                  pw.SizedBox(
                    height: 34,
                    child: pw.Image(pw.MemoryImage(image),
                        fit: pw.BoxFit.contain),
                  )
                else
                  pw.SizedBox(height: 34),
                pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(
                      bottom: pw.BorderSide(width: 0.75),
                    ),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 3),
                  child: pw.Text(
                    b.label,
                    style: _textStyle(fonts, b.style, fontSize: 8.5),
                  ),
                ),
              ],
            ),
            b.style,
          ),
        ];
      case DividerBlock b:
        return [
          _withBlockChrome(
            pw.Divider(
              thickness: b.style.borderWidthPt > 0 ? b.style.borderWidthPt : 0.75,
              color: PdfColor.fromInt(b.style.borderColorArgb ?? 0xFF9E9E9E),
            ),
            b.style,
          ),
        ];
      case PageBreakBlock _:
        return [pw.NewPage()];
    }
  }

  pw.Widget _tableWidget(PdfFontSet fonts, TableBlock block) {
    final columnCount = block.columnCount;
    if (columnCount == 0) return pw.SizedBox();
    final widths = <int, pw.TableColumnWidth>{};
    if (block.header.isNotEmpty) {
      for (var i = 0; i < block.header.length; i++) {
        final pct = block.header[i].widthPercent;
        if (pct != null && pct > 0) {
          widths[i] = pw.FractionColumnWidth(pct / 100);
        }
      }
    }
    final borderColor = PdfColor.fromInt(
        block.style.borderColorArgb ?? 0xFF9E9E9E);
    final borderWidth =
        block.style.borderWidthPt > 0 ? block.style.borderWidthPt : 0.5;

    pw.Widget cellWidget(TableCell cell, ResolvedStyle style) {
      return pw.Padding(
        padding: pw.EdgeInsets.all(style.paddingPt > 0 ? style.paddingPt : 4),
        child: _runsWidget(
            fonts, cell.runs, style.copyWith(align: cell.align)),
      );
    }

    final rows = <pw.TableRow>[];
    if (block.header.isNotEmpty) {
      rows.add(pw.TableRow(
        decoration: block.headerStyle.backgroundArgb != null
            ? pw.BoxDecoration(
                color: PdfColor.fromInt(block.headerStyle.backgroundArgb!))
            : null,
        children: [
          for (final cell in block.header)
            cellWidget(
                cell,
                block.headerStyle.copyWith(
                    bold: true, align: cell.align)),
        ],
      ));
    }
    for (final row in block.rows) {
      rows.add(pw.TableRow(
        children: [
          for (var i = 0; i < columnCount; i++)
            if (i < row.length)
              cellWidget(row[i], block.style)
            else
              pw.SizedBox(),
        ],
      ));
    }
    return pw.Table(
      border: pw.TableBorder.all(color: borderColor, width: borderWidth),
      columnWidths: widths,
      children: rows,
    );
  }
}
