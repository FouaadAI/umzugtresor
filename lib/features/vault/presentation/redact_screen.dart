/// Echte Schwärzung (Redaction): PDF wählen, Seite rendern, Rechtecke
/// per Ziehen markieren und die Seite als Rasterbild mit dauerhaft
/// geschwärzten Pixeln als neues PDF speichern. Das Original bleibt
/// unverändert; das Ergebnis hat keinen Textlayer.
library;

import 'dart:io';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import '../../../core/utils/user_error.dart';

class RedactScreen extends ConsumerStatefulWidget {
  const RedactScreen({super.key});

  @override
  ConsumerState<RedactScreen> createState() => _RedactScreenState();
}

class _RedactScreenState extends ConsumerState<RedactScreen> {
  String? _path;
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  bool _busy = false;
  String? _status;
  final List<RelativeRect> _rects = [];
  Offset? _dragStart;
  Offset? _dragCurrent;
  Size _canvasSize = Size.zero;

  Future<void> _pickPdf() async {
    final file = await pickSingleFile(allowedExtensions: ['pdf']);
    if (file == null) return;
    setState(() {
      _busy = true;
      _status = null;
      _rects.clear();
    });
    try {
      final service = ref.read(pdfToolsServiceProvider);
      final count = await service.pageCount(file);
      setState(() {
        _path = file;
        _pageCount = count;
        _page = 1;
      });
      await _render(1);
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _render(int page) async {
    final path = _path;
    if (path == null) return;
    setState(() {
      _busy = true;
      _rects.clear();
    });
    try {
      final rendered = await ref
          .read(pdfToolsServiceProvider)
          .renderPage(path, page, dpi: redactionDpi);
      setState(() {
        _page = page;
        _rendered = rendered;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Seite konnte nicht gerendert werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  RelativeRect _toRelative(Offset a, Offset b) {
    final w = _canvasSize.width;
    final h = _canvasSize.height;
    if (w <= 0 || h <= 0) {
      return const RelativeRect(left: 0, top: 0, width: 0, height: 0);
    }
    final left = (a.dx < b.dx ? a.dx : b.dx) / w;
    final top = (a.dy < b.dy ? a.dy : b.dy) / h;
    final width = (a.dx - b.dx).abs() / w;
    final height = (a.dy - b.dy).abs() / h;
    return RelativeRect(left: left, top: top, width: width, height: height)
        .normalized();
  }

  Future<void> _apply() async {
    final path = _path;
    if (path == null || _rects.isEmpty) return;
    final ok = await showConfirmDialog(
      context,
      title: 'Wirklich schwärzen?',
      message: 'Die markierten Bereiche werden auf einer Rasterkopie der '
          'Seite dauerhaft als Pixel geschwärzt. Das Ergebnis ist ein neues '
          'PDF ohne Textlayer; das Original bleibt unverändert. '
          'Prüfe das Ergebnis vor dem Weitergeben.',
      confirmLabel: 'Schwärzen',
    );
    if (!ok) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfToolsServiceProvider).redactPage(
            absolutePath: path,
            pageNumber: _page,
            rects: List.of(_rects),
          );
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: 'geschwaerzt.pdf',
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => 'Geschwärztes PDF gespeichert.',
          ExportOutcome.shared => 'Geschwärztes PDF wurde geteilt.',
          ExportOutcome.cancelled =>
            'Ergebnis liegt im App-Ordner (Export abgebrochen).',
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Schwärzung fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: const Text('Echt schwärzen')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Warum Raster-Schwärzung?'),
              subtitle: Text(
                'Einfaches Übermalen lässt den Text im PDF zurück — er '
                'bleibt kopierbar. Hier wird die Seite als Bild gerendert '
                'und die Bereiche werden als Pixel ersetzt. Preis: Das '
                'Ergebnis ist ein Bild-PDF ohne Textlayer und nicht '
                'durchsuchbar. Das Original bleibt immer unverändert.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(_path == null
                ? 'PDF auswählen'
                : 'Andere PDF auswählen (${_path!.split('/').last})'),
          ),
          if (_path != null && _pageCount > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Seite:'),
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
                const Spacer(),
                Text('${_rects.length} Bereich(e)'),
              ],
            ),
          ],
          if (rendered != null) ...[
            const SizedBox(height: 8),
            const Text(
              'Bereiche mit dem Finger oder der Maus aufziehen:',
            ),
            const SizedBox(height: 8),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height =
                    width * rendered.heightPx / rendered.widthPx;
                _canvasSize = Size(width, height);
                return GestureDetector(
                  onPanStart: (d) => setState(() {
                    _dragStart = d.localPosition;
                    _dragCurrent = d.localPosition;
                  }),
                  onPanUpdate: (d) =>
                      setState(() => _dragCurrent = d.localPosition),
                  onPanEnd: (_) {
                    if (_dragStart != null && _dragCurrent != null) {
                      final rect = _toRelative(_dragStart!, _dragCurrent!);
                      if (rect.width > 0.005 && rect.height > 0.005) {
                        setState(() => _rects.add(rect));
                      }
                    }
                    setState(() {
                      _dragStart = null;
                      _dragCurrent = null;
                    });
                  },
                  child: Stack(
                    children: [
                      Image.memory(
                        rendered.pngBytes,
                        width: width,
                        height: height,
                        fit: BoxFit.fill,
                      ),
                      for (final rect in _rects)
                        Positioned(
                          left: rect.left * width,
                          top: rect.top * height,
                          width: rect.width * width,
                          height: rect.height * height,
                          child: Container(color: Colors.black),
                        ),
                      if (_dragStart != null && _dragCurrent != null)
                        Positioned(
                          left: (_dragStart!.dx < _dragCurrent!.dx
                              ? _dragStart!.dx
                              : _dragCurrent!.dx),
                          top: (_dragStart!.dy < _dragCurrent!.dy
                              ? _dragStart!.dy
                              : _dragCurrent!.dy),
                          width: (_dragStart!.dx - _dragCurrent!.dx).abs(),
                          height: (_dragStart!.dy - _dragCurrent!.dy).abs(),
                          child: Container(
                            color: Colors.black.withValues(alpha: 0.6),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < _rects.length; i++)
              ListTile(
                dense: true,
                leading: const Icon(Icons.crop_square),
                title: Text('Bereich ${i + 1}'),
                subtitle: Text(
                  'x ${(_rects[i].left * 100).toStringAsFixed(0)} %, '
                  'y ${(_rects[i].top * 100).toStringAsFixed(0)} %, '
                  '${(_rects[i].width * 100).toStringAsFixed(0)} % × '
                  '${(_rects[i].height * 100).toStringAsFixed(0)} %',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Bereich entfernen',
                  onPressed: () => setState(() => _rects.removeAt(i)),
                ),
              ),
            FilledButton.icon(
              onPressed: _busy || _rects.isEmpty ? null : _apply,
              icon: const Icon(Icons.format_color_fill),
              label: const Text('Schwärzen und als neues PDF exportieren'),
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
}
