/// PDF Studio (Paket C, Spezifikation §10.7): Text VISUELL ersetzen.
/// Treffer werden per Textextraktion gefunden und auf der gerenderten
/// Seite markiert; das alte Wort wird mit einem Rechteck in der
/// gewählten Hintergrundfarbe abgedeckt und der Ersatztext mit
/// extrahierter Größe/Stil neu gezeichnet. Ehrliche Grenze (steht
/// auch als Hinweis in der UI): Der Originaltext bleibt in der Datei
/// enthalten und durchsuchbar — endgültiges Entfernen geht nur über
/// die Raster-Schwärzung. Das Original bleibt immer unverändert.
library;

import 'dart:io';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import 'pdf_studio_color.dart';

class PdfReplaceTextScreen extends ConsumerStatefulWidget {
  const PdfReplaceTextScreen({super.key, required this.pdfPath});

  final String pdfPath;

  @override
  ConsumerState<PdfReplaceTextScreen> createState() =>
      _PdfReplaceTextScreenState();
}

class _PdfReplaceTextScreenState extends ConsumerState<PdfReplaceTextScreen> {
  final _searchController = TextEditingController();
  final _replacementController = TextEditingController();
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  ({double widthPt, double heightPt, int rotationDegrees})? _pageInfo;
  List<PdfTextHit> _hits = [];
  PdfTextHit? _selected;
  Color _coverColor = Colors.white;
  bool _eyedropper = false;
  bool _busy = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _replacementController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final count =
          await ref.read(pdfProServiceProvider).pageCount(widget.pdfPath);
      setState(() => _pageCount = count);
      await _render(1);
    } catch (e) {
      setState(() => _status = 'PDF konnte nicht gelesen werden: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _render(int page) async {
    setState(() => _busy = true);
    try {
      final tools = ref.read(pdfToolsServiceProvider);
      final rendered = await tools.renderPage(widget.pdfPath, page,
          dpi: mergeDpi);
      final info =
          await ref.read(pdfProServiceProvider).pageInfo(widget.pdfPath, page);
      setState(() {
        _page = page;
        _rendered = rendered;
        _pageInfo = info;
        _selected = null;
      });
    } catch (e) {
      setState(() => _status = 'Seite konnte nicht gerendert werden: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _search() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() => _status = 'Bitte einen Suchtext eingeben.');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final hits = await ref.read(pdfProServiceProvider).findTextMatches(
            absolutePath: widget.pdfPath,
            query: query,
          );
      setState(() => _hits = hits);
      if (hits.isEmpty) {
        setState(() => _status = 'Kein Treffer für „$query".');
        return;
      }
      final onPage = hits.where((h) => h.pageNumber == _page).toList();
      if (onPage.isEmpty) {
        await _render(hits.first.pageNumber);
        if (!mounted) return;
        setState(() => _selected = hits.first);
      } else {
        setState(() => _selected = onPage.first);
      }
      setState(() =>
          _status = '${hits.length} Treffer gefunden. Tippe auf einen '
              'markierten Treffer, um ihn zu ersetzen.');
    } catch (e) {
      setState(() => _status = 'Suche fehlgeschlagen: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<PdfTextHit> get _hitsOnPage =>
      _hits.where((h) => h.pageNumber == _page).toList();

  Future<void> _sampleAt(Offset local, Size canvas) async {
    final rendered = _rendered;
    if (rendered == null || canvas.width <= 0 || canvas.height <= 0) return;
    final x = (local.dx / canvas.width * rendered.widthPx).round();
    final y = (local.dy / canvas.height * rendered.heightPx).round();
    final color = await samplePngPixel(rendered.pngBytes, x, y);
    if (color != null && mounted) {
      setState(() {
        _coverColor = color;
        _eyedropper = false;
        _status = 'Hintergrundfarbe aus der Seite übernommen.';
      });
    }
  }

  Future<void> _pickColor() async {
    final color =
        await showPdfStudioColorPicker(context, initial: _coverColor);
    if (color != null && mounted) {
      setState(() => _coverColor = color);
    }
  }

  Future<void> _apply() async {
    final hit = _selected;
    final replacement = _replacementController.text.trim();
    if (hit == null) {
      setState(() => _status = 'Bitte zuerst einen Treffer auswählen.');
      return;
    }
    if (replacement.isEmpty) {
      setState(() => _status = 'Bitte einen Ersatztext eingeben.');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfProServiceProvider).replaceTextVisually(
            absolutePath: widget.pdfPath,
            hit: hit,
            replacement: replacement,
            coverColor: _coverColor,
          );
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: 'pdf-ersetzt.pdf',
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => 'Neues PDF gespeichert.',
          ExportOutcome.shared => 'Neues PDF wurde geteilt.',
          ExportOutcome.cancelled =>
            'Ergebnis liegt im App-Ordner (Export abgebrochen).',
        };
      });
    } catch (e) {
      setState(() => _status = 'Ersetzen fehlgeschlagen: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    final info = _pageInfo;
    return Scaffold(
      appBar: AppBar(title: const Text('Text ersetzen (visuell)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.warning_amber_outlined),
              title: Text('Visuelles Ersetzen'),
              subtitle: Text(
                'Visuelles Ersetzen — der Originaltext bleibt in der '
                'Datei enthalten und durchsuchbar. Zum endgültigen '
                'Entfernen bitte Schwärzen nutzen.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Suchtext',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _busy ? null : _search,
                child: const Text('Suchen'),
              ),
            ],
          ),
          if (_pageCount > 0) ...[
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
                const SizedBox(width: 16),
                Text('${_hitsOnPage.length} Treffer auf dieser Seite'),
              ],
            ),
          ],
          if (rendered != null && info != null) ...[
            const SizedBox(height: 8),
            LayoutBuilder(
              builder: (context, constraints) {
                final canvasW = constraints.maxWidth;
                final canvasH =
                    canvasW * rendered.heightPx / rendered.widthPx;
                final canvasSize = Size(canvasW, canvasH);
                return GestureDetector(
                  onTapDown: _eyedropper
                      ? (d) => _sampleAt(d.localPosition, canvasSize)
                      : null,
                  child: SizedBox(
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
                        for (final hit in _hitsOnPage)
                          Builder(
                            builder: (context) {
                              // hit.bounds liegen im gespeicherten
                              // Seitenraum; die Vorschau zeigt die
                              // gedrehte Seite — erst in den
                              // Anzeige-Raum drehen, dann relativieren.
                              final displayRect = storedRectToDisplayRect(
                                storedRect: hit.bounds,
                                pageWidthPt: info.widthPt,
                                pageHeightPt: info.heightPt,
                                rotationDegrees: info.rotationDegrees,
                              );
                              final rel = extractedRectToRelative(
                                displayRect: displayRect,
                                pageWidthPt: info.widthPt,
                                pageHeightPt: info.heightPt,
                                rotationDegrees: info.rotationDegrees,
                              );
                              final selected = hit == _selected;
                              return Positioned(
                                left: rel.left * canvasW,
                                top: rel.top * canvasH,
                                width: rel.width * canvasW,
                                height: rel.height * canvasH,
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _selected = hit),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primary
                                              .withValues(alpha: 0.35)
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        width: selected ? 2 : 1,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
          if (_selected != null) ...[
            const SizedBox(height: 12),
            Text(
              'Ausgewählt: „${_selected!.text}" '
              '(Seite ${_selected!.pageNumber}'
              '${_selected!.fontSize > 0 ? ', ${_selected!.fontSize.toStringAsFixed(1)} pt' : ''}'
              '${_selected!.fontName.isNotEmpty ? ', ${_selected!.fontName}' : ''})',
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _replacementController,
              decoration: const InputDecoration(
                labelText: 'Ersatztext',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Hintergrund:'),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: _coverColor),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _busy ? null : _pickColor,
                  child: const Text('Farbwähler'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: _busy
                      ? null
                      : () => setState(() => _eyedropper = !_eyedropper),
                  icon: const Icon(Icons.colorize_outlined),
                  label: Text(_eyedropper ? 'Tippe die Seite an …' : 'Pipette'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _busy ? null : _apply,
              icon: const Icon(Icons.find_replace_outlined),
              label: const Text('Ersetzen und als neues PDF exportieren'),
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
