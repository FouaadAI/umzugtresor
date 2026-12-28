/// PDF-Export für `.utdoc`-Dokumente (Paket F, [DocumentExportPort]).
///
/// Baut auf der zentralen Schriftstrategie der App (§10.13,
/// `pdf_fonts.dart`): eingebettete Noto-/DejaVu-Schriften statt
/// WinAnsi-Standardschriften, echte Fett-/Kursiv-Schnitte. Läufe
/// werden zu TextSpans (fett, kursiv, unter-/durchgestrichen, Farbe,
/// Hintergrund, Größe, Schriftfamilie, Hoch-/Tiefstellung, Code),
/// Überschriften/Listen/Zitate/Code-Blöcke/Ausrichtung/RTL werden als
/// Absatz-Eigenschaften umgesetzt, Tabellen als echte PDF-Tabellen
/// mit Kopfzeile, Bilder eingebettet.
///
/// Ehrliche Grenze (§10.13): Das `pdf`-Paket formt keine verbundene
/// arabische Schrift (kein Shaping) — arabische Glyphen erscheinen
/// unverbunden und links-nach-rechts. Links werden als blau
/// unterstrichener Text dargestellt, aber nicht als klickbare
/// Annotation hinterlegt.
library;

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../contracts/editor/editor_ports.dart';
import '../contracts/editor/rich_document.dart';
import '../pdf/pdf_fonts.dart';
import 'export_common.dart';

class UtdocPdfExport implements DocumentExportPort {
  const UtdocPdfExport({this.imageResolver});

  /// Bild-Bytes zum MediaStore-Pfad (für eingebettete Bilder).
  final UtdocImageBytesResolver? imageResolver;

  @override
  DocumentExportFormat get format => DocumentExportFormat.pdf;

  @override
  String suggestedBaseName(RichDocument document) =>
      utdocSuggestedBaseName(document);

  @override
  Future<List<int>> export(
    RichDocument document, {
    DocumentExportOptions options = const DocumentExportOptions(),
  }) async {
    final fonts = await PdfFonts.load();
    final imageBytes = <ImageBlock, Uint8List>{};
    for (final block in document.imageBlocks) {
      final resolver = imageResolver;
      if (resolver == null) {
        throw StateError(
          'Bild „${block.relativePath}" kann ohne Bildquelle nicht '
          'exportiert werden.',
        );
      }
      final bytes = await resolver(block.relativePath);
      if (bytes == null) {
        throw StateError(
          'Die Bilddatei „${block.relativePath}" fehlt im App-Ordner.',
        );
      }
      imageBytes[block] = Uint8List.fromList(bytes);
    }

    final pageFormat = switch (options.pageSize) {
      DocumentPageSize.a4 => PdfPageFormat.a4,
      DocumentPageSize.a5 => PdfPageFormat.a5,
      DocumentPageSize.letter => PdfPageFormat.letter,
    };
    final pdf = pw.Document(
      title: document.title,
      theme: fonts.theme,
    );
    final widgets = <pw.Widget>[];
    if (options.includeTitle && document.title.trim().isNotEmpty) {
      widgets.add(
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 14),
          child: pw.Text(
            document.title.trim(),
            style: pw.TextStyle(
              font: fonts.notoBold,
              fontSize: 20,
              color: PdfColor.fromHex('#223748'),
            ),
          ),
        ),
      );
    }
    var orderedCounter = 0;
    for (final block in document.blocks) {
      if (block is TextBlock) {
        if (utdocListKind(block) == 'ordered') {
          orderedCounter++;
        } else {
          orderedCounter = 0;
        }
        widgets.add(_textBlock(block, fonts, orderedCounter));
      } else if (block is TableBlock) {
        orderedCounter = 0;
        widgets.add(_table(block, fonts));
      } else if (block is ImageBlock) {
        orderedCounter = 0;
        widgets.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Image(
              pw.MemoryImage(imageBytes[block]!),
              width: block.width?.toDouble(),
              fit: pw.BoxFit.contain,
            ),
          ),
        );
      }
    }
    pdf.addPage(
      pw.MultiPage(
        pageFormat: pageFormat,
        margin: const pw.EdgeInsets.all(48),
        build: (context) => widgets,
      ),
    );
    return pdf.save();
  }

  pw.Widget _textBlock(TextBlock block, PdfFontSet fonts, int orderedNumber) {
    final attrs = block.blockAttributes;
    final rtl = attrs['direction'] == 'rtl';
    final direction = rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;

    if (attrs['code-block'] == true) {
      return pw.Container(
        width: double.infinity,
        color: PdfColor.fromHex('#F2F2F2'),
        padding: const pw.EdgeInsets.all(6),
        margin: const pw.EdgeInsets.only(bottom: 8),
        child: pw.Text(
          block.text,
          style: pw.TextStyle(font: fonts.monoRegular, fontSize: 9.5),
          textDirection: direction,
        ),
      );
    }

    final header = utdocHeaderLevel(block);
    if (header != null) {
      final size = switch (header) {
        1 => 17.0,
        2 => 14.5,
        _ => 12.5,
      };
      return pw.Padding(
        padding: pw.EdgeInsets.only(top: header == 1 ? 12 : 10, bottom: 5),
        child: pw.RichText(
          textDirection: direction,
          text: pw.TextSpan(
            children: [
              for (final run in block.inlineRuns)
                _span(run, fonts, baseSize: size, forceBold: true),
            ],
          ),
        ),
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
      return pw.Padding(
        padding: pw.EdgeInsets.only(
          left: 14.0 * (utdocIndentLevel(block) + 1),
          bottom: 3,
        ),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 16,
              child: pw.Text(
                marker,
                style: pw.TextStyle(font: fonts.notoRegular, fontSize: 11),
                textDirection: direction,
              ),
            ),
            pw.Expanded(
              child: pw.RichText(
                textDirection: direction,
                text: pw.TextSpan(
                  children: [
                    for (final run in block.inlineRuns) _span(run, fonts),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (attrs['blockquote'] == true) {
      return pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 8),
        padding: const pw.EdgeInsets.only(left: 10),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            left: pw.BorderSide(color: PdfColors.grey600, width: 2),
          ),
        ),
        child: pw.RichText(
          textDirection: direction,
          text: pw.TextSpan(
            children: [
              for (final run in block.inlineRuns)
                _span(run, fonts, forceItalic: true),
            ],
          ),
        ),
      );
    }

    return pw.Padding(
      padding: pw.EdgeInsets.only(
        left: 14.0 * utdocIndentLevel(block),
        bottom: 6,
      ),
      child: pw.RichText(
        textAlign: switch (attrs['align']) {
          'center' => pw.TextAlign.center,
          'right' => pw.TextAlign.right,
          'justify' => pw.TextAlign.justify,
          _ => rtl ? pw.TextAlign.right : pw.TextAlign.left,
        },
        textDirection: direction,
        text: pw.TextSpan(
          children: [for (final run in block.inlineRuns) _span(run, fonts)],
        ),
      ),
    );
  }

  pw.TextSpan _span(
    TextRun run,
    PdfFontSet fonts, {
    double baseSize = 11,
    bool forceBold = false,
    bool forceItalic = false,
  }) {
    final attrs = run.attributes;
    final isCode = attrs['code'] == true;
    final family = isCode
        ? PdfFontFamily.dejavuMono
        : switch (attrs['font']) {
            'serif' => PdfFontFamily.dejavuSerif,
            'monospace' => PdfFontFamily.dejavuMono,
            _ => PdfFontFamily.notoSans,
          };
    final bold = forceBold || attrs['bold'] == true;
    final italic = forceItalic || attrs['italic'] == true;
    final colorHex = normalizeHexColor(attrs['color']);
    final backgroundHex = normalizeHexColor(attrs['background']);
    final isLink = attrs['link'] is String &&
        (attrs['link'] as String).isNotEmpty;
    final decorations = <pw.TextDecoration>[
      if (attrs['underline'] == true || isLink)
        pw.TextDecoration.underline,
      if (attrs['strike'] == true) pw.TextDecoration.lineThrough,
    ];
    return pw.TextSpan(
      text: run.text,
      style: pw.TextStyle(
        font: fonts.resolve(
          family,
          weight: bold
              ? PdfFontWeightLevel.bold
              : PdfFontWeightLevel.regular,
          italic: italic,
        ),
        fontSize: utdocFontSizePoints(attrs['size'], fallback: baseSize),
        color: isLink
            ? PdfColor.fromHex('#0563c1')
            : (colorHex != null ? PdfColor.fromHex(colorHex) : null),
        background: backgroundHex != null
            ? pw.BoxDecoration(color: PdfColor.fromHex(backgroundHex))
            : null,
        decoration: decorations.isEmpty
            ? null
            : pw.TextDecoration.combine(decorations),
      ),
    );
  }

  pw.Widget _table(TableBlock table, PdfFontSet fonts) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey500, width: 0.5),
        children: [
          for (var r = 0; r < table.rows.length; r++)
            pw.TableRow(
              decoration: r == 0 &&
                      table.rows.first.any((cell) => cell.header)
                  ? const pw.BoxDecoration(color: PdfColors.grey300)
                  : null,
              children: [
                for (final cell in table.rows[r])
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(5),
                    child: pw.Text(
                      cell.text,
                      style: pw.TextStyle(
                        font: cell.header
                            ? fonts.notoBold
                            : fonts.notoRegular,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
