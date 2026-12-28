/// Freies Platzieren eines Elements auf einer PDF-Seite (v1.2,
/// Spezifikation §10.5/§10.7): Die Seite wird gerendert angezeigt, das
/// Element lässt sich per Drag verschieben und per Eckgriff skalieren.
/// Bilder behalten ihr Seitenverhältnis (kein Verzerren).
///
/// Zwei Ziele teilen sich diesen Screen:
/// - [PlacementTarget.rasterSignatur]: Signatur über das bestehende
///   Raster-Werkzeug einbetten (Ergebnis ohne Textlayer).
/// - [PlacementTarget.pdfPro]: Element über PDF Pro strukturell
///   einfügen (Textlayer bleibt erhalten) — Bild, Text oder Stempel.
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import '../../../core/utils/user_error.dart';

/// Wohin das platzierte Element beim Bestätigen geschrieben wird.
enum PlacementTarget { rasterSignatur, pdfPro }

/// Ein platzierbares Element: Bild (Signatur/Foto) oder Text/Stempel.
sealed class PlacementElement {
  const PlacementElement();
}

/// Bild-Element (PNG-Bytes + Seitenverhältnis Breite/Höhe).
class ImagePlacementElement extends PlacementElement {
  const ImagePlacementElement({required this.bytes, required this.aspect});

  final Uint8List bytes;

  /// Breite / Höhe des Bildes.
  final double aspect;
}

/// Text- oder Stempel-Element (nur für PDF Pro).
class TextPlacementElement extends PlacementElement {
  const TextPlacementElement({
    required this.text,
    required this.fontSize,
    required this.color,
    this.stamp = false,
    this.stampRed = true,
  });

  final String text;
  final double fontSize;
  final Color color;

  /// true = Text in Rahmen (Stempel), false = freier Text.
  final bool stamp;

  /// Stempelfarbe: rot (true) oder grau (false).
  final bool stampRed;
}

class PlacementScreen extends ConsumerStatefulWidget {
  const PlacementScreen({
    super.key,
    required this.pdfPath,
    required this.element,
    required this.target,
    required this.title,
  });

  final String pdfPath;
  final PlacementElement element;
  final PlacementTarget target;
  final String title;

  @override
  ConsumerState<PlacementScreen> createState() => _PlacementScreenState();
}

class _PlacementScreenState extends ConsumerState<PlacementScreen> {
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  bool _busy = false;
  String? _status;

  // Position/Größe relativ zur angezeigten Seite (0..1).
  double _left = 0.30;
  double _top = 0.40;
  double _widthRel = 0.35;
  double _fontSize = 14;

  @override
  void initState() {
    super.initState();
    final element = widget.element;
    if (element is TextPlacementElement) {
      _fontSize = element.fontSize;
    }
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final service = ref.read(pdfToolsServiceProvider);
      final count = await service.pageCount(widget.pdfPath);
      setState(() => _pageCount = count);
      await _render(1);
    } catch (e) {
      setState(() => _status =
          errorWithDetail(e, context.l10n.pdfLoadFailed, l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _render(int page) async {
    setState(() => _busy = true);
    try {
      final rendered = await ref
          .read(pdfToolsServiceProvider)
          .renderPage(widget.pdfPath, page, dpi: mergeDpi);
      setState(() {
        _page = page;
        _rendered = rendered;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfPageLoadFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Höhe des Elements in Punkten, passend zum Elementtyp.
  double _elementHeightPt(RenderedPage rendered) {
    final element = widget.element;
    if (element is ImagePlacementElement) {
      return relativeHeightForAspect(
            relWidth: _widthRel,
            imageAspect: element.aspect,
            pageWidthPt: rendered.widthPt,
            pageHeightPt: rendered.heightPt,
          ) *
          rendered.heightPt;
    }
    final text = element as TextPlacementElement;
    return _fontSize * (text.stamp ? 2.4 : 1.4);
  }

  /// Breite des Elements in Punkten (Text wird vermessen).
  double _elementWidthPt(RenderedPage rendered) {
    final element = widget.element;
    if (element is ImagePlacementElement) {
      return _widthRel * rendered.widthPt;
    }
    final text = element as TextPlacementElement;
    final painter = TextPainter(
      text: TextSpan(
        text: text.text,
        style: TextStyle(fontSize: _fontSize, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.width + (text.stamp ? 28 : 4);
  }

  Future<void> _apply() async {
    final l10n = context.l10n;
    final rendered = _rendered;
    if (rendered == null) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final heightRel = _elementHeightPt(rendered) / rendered.heightPt;
      final widthRel = _elementWidthPt(rendered) / rendered.widthPt;
      final File result;
      final String exportName;
      if (widget.target == PlacementTarget.rasterSignatur) {
        final image = widget.element as ImagePlacementElement;
        result = await ref.read(pdfToolsServiceProvider).embedSignature(
              absolutePath: widget.pdfPath,
              pageNumber: _page,
              signaturePng: image.bytes,
              target: RelativeRect(
                left: _left,
                top: _top,
                width: widthRel,
                height: heightRel,
              ),
            );
        exportName = 'signiert.pdf';
      } else {
        final pro = ref.read(pdfProServiceProvider);
        final info = await pro.pageInfo(widget.pdfPath, _page);
        final rect = relativeRectToPoints(
          relLeft: _left,
          relTop: _top,
          relWidth: widthRel,
          relHeight: heightRel,
          pageWidthPt: info.widthPt,
          pageHeightPt: info.heightPt,
          rotationDegrees: info.rotationDegrees,
        );
        final element = widget.element;
        if (element is ImagePlacementElement) {
          result = await pro.drawImage(
            absolutePath: widget.pdfPath,
            pageNumber: _page,
            imageBytes: element.bytes,
            rect: rect,
          );
        } else if (element is TextPlacementElement && element.stamp) {
          result = await pro.drawStamp(
            absolutePath: widget.pdfPath,
            pageNumber: _page,
            text: element.text,
            rect: rect,
            red: element.stampRed,
          );
        } else if (element is TextPlacementElement) {
          result = await pro.drawText(
            absolutePath: widget.pdfPath,
            pageNumber: _page,
            text: element.text,
            rect: rect,
            fontSize: _fontSize,
            color: element.color,
          );
        } else {
          throw StateError(l10n.pdfPlacementUnknownElement);
        }
        exportName = 'pdf-pro.pdf';
      }
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: exportName,
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => l10n.pdfExportNewPdfSaved,
          ExportOutcome.shared => l10n.pdfExportNewPdfShared,
          ExportOutcome.cancelled =>
            l10n.pdfExportResultInAppFolder,
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            l10n.pdfPlacementFailed,
            l10n: l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(context.l10n.pdfPlacementHint),
          if (_pageCount > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Text(context.l10n.pdfPageColon),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: _page,
                  items: [
                    for (var i = 1; i <= _pageCount; i++)
                      DropdownMenuItem(value: i, child: Text('$i')),
                  ],
                  onChanged: _busy
                      ? null
                      : (v) {
                          if (v != null) _render(v);
                        },
                ),
              ],
            ),
          ],
          if (rendered != null) ...[
            const SizedBox(height: 8),
            LayoutBuilder(
              builder: (context, constraints) {
                final canvasW = constraints.maxWidth;
                final canvasH = canvasW * rendered.heightPx / rendered.widthPx;
                final scale = canvasW / rendered.widthPt;
                final elemW = _elementWidthPt(rendered) * scale;
                final elemH = _elementHeightPt(rendered) * scale;
                return SizedBox(
                  width: canvasW,
                  height: canvasH,
                  child: Stack(
                    children: [
                      Image.memory(
                        rendered.pngBytes,
                        width: canvasW,
                        height: canvasH,
                        fit: BoxFit.fill,
                      ),
                      Positioned(
                        left: _left * canvasW,
                        top: _top * canvasH,
                        width: elemW,
                        height: elemH,
                        child: GestureDetector(
                          onPanUpdate: (d) {
                            setState(() {
                              _left = (_left + d.delta.dx / canvasW).clamp(
                                  0.0, 1.0 - elemW / canvasW);
                              _top = (_top + d.delta.dy / canvasH).clamp(
                                  0.0, 1.0 - elemH / canvasH);
                            });
                          },
                          child: Stack(
                            children: [
                              Positioned.fill(child: _elementPreview(scale)),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: GestureDetector(
                                  onPanUpdate: (d) =>
                                      _scaleBy(d.delta.dx, canvasW, elemW),
                                  child: Container(
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.open_in_full,
                                      size: 14,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _busy ? null : _apply,
              icon: const Icon(Icons.check),
              label: Text(context.l10n.pdfPlacementApply),
            ),
          ],
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_status != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_status!),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _scaleBy(double dx, double canvasW, double currentElemW) {
    final rendered = _rendered;
    if (rendered == null || currentElemW <= 0) return;
    setState(() {
      final element = widget.element;
      if (element is TextPlacementElement) {
        final factor = (currentElemW + dx) / currentElemW;
        _fontSize = (_fontSize * factor).clamp(6.0, 200.0);
      } else {
        _widthRel =
            ((_widthRel * canvasW + dx) / canvasW).clamp(0.05, 1.0 - _left);
      }
    });
  }

  Widget _elementPreview(double scale) {
    final element = widget.element;
    if (element is ImagePlacementElement) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.primary),
        ),
        child: Image.memory(element.bytes, fit: BoxFit.fill),
      );
    }
    final text = element as TextPlacementElement;
    if (text.stamp) {
      final color = text.stampRed ? Colors.red.shade800 : Colors.grey.shade700;
      return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
        ),
        child: Text(
          text.text,
          style: TextStyle(
            fontSize: _fontSize * scale,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      );
    }
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.primary),
      ),
      child: Text(
        text.text,
        style: TextStyle(fontSize: _fontSize * scale, color: text.color),
      ),
    );
  }
}
