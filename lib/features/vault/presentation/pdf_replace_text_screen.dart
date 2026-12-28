/// PDF Studio (Paket C, Spezifikation §10.7; Suche v1.4): Text
/// VISUELL ersetzen. Treffer liefert der eigene Suchindex (findet
/// Phrasen auch über Fragment-Grenzen, Skia/CID-Fall); das alte
/// Wort/die alte Zeile wird mit einem Rechteck in der gewählten
/// Hintergrundfarbe abgedeckt und der Ersatztext mit extrahierter
/// Größe/Stil und gematchter Schrift-Kategorie neu gezeichnet.
/// Hintergrund- und Textfarbe werden aus dem Seiten-Raster
/// abgetastet und sind per Farbwähler korrigierbar. Ehrliche
/// Grenze (steht auch als Hinweis in der UI): Der Originaltext
/// bleibt in der Datei enthalten und durchsuchbar — endgültiges
/// Entfernen geht nur über die Raster-Schwärzung. Das Original
/// bleibt immer unverändert.
library;

import 'dart:io';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_pro_planner.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import '../domain/replacement_homogeneity.dart';
import 'pdf_studio_color.dart';
import '../../../core/utils/user_error.dart';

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
  final _fontSizeController = TextEditingController();
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  ({double widthPt, double heightPt, int rotationDegrees})? _pageInfo;
  List<PdfTextHit> _hits = [];
  PdfTextHit? _selected;
  Color _coverColor = Colors.white;
  Color _textColor = Colors.black;

  /// Beim Auswählen eines Treffers aus dem Seiten-Raster abgetastete
  /// Original-Textfarbe (dunkelste Farbe der Zeile) als ARGB. Der
  /// Extraktor liefert keine Textfarbe — ohne erfolgreiche Abtastung
  /// bleibt das Feld null und der Farbteil der Homogenitäts-Prüfung
  /// wird ehrlich ausgelassen.
  int? _originalTextColorArgb;
  bool _bold = false;
  bool _italic = false;
  bool _caseSensitive = false;
  bool _backgroundUniform = true;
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
    _fontSizeController.dispose();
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
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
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
      setState(() => _status = errorWithDetail(e, 'Seite konnte nicht gerendert werden'));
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
      final result = await ref.read(pdfProServiceProvider).searchDocument(
            absolutePath: widget.pdfPath,
            query: query,
            caseSensitive: _caseSensitive,
          );
      final hits = result.hits;
      setState(() => _hits = hits);
      if (hits.isEmpty) {
        setState(() => _status = result.pagesWithoutTextLayer.isEmpty
            ? 'Kein Treffer für „$query".'
            : 'Kein Treffer für „$query". Hinweis: Seite(n) '
                '${result.pagesWithoutTextLayer.join(', ')} haben '
                'keinen Textlayer (Scan) — dort kann nicht gesucht '
                'werden.');
        return;
      }
      final onPage = hits.where((h) => h.pageNumber == _page).toList();
      if (onPage.isEmpty) {
        await _render(hits.first.pageNumber);
        if (!mounted) return;
        _selectHit(hits.first);
      } else {
        _selectHit(onPage.first);
      }
      setState(() =>
          _status = '${hits.length} Treffer gefunden. Tippe auf einen '
              'markierten Treffer, um ihn zu ersetzen.'
              '${result.pagesWithoutTextLayer.isEmpty ? '' : ' Seite(n) '
                  '${result.pagesWithoutTextLayer.join(', ')} haben '
                  'keinen Textlayer (Scan) und wurden nicht durchsucht.'}');
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Suche fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Wählt einen Treffer aus und belegt die Editor-Felder vor:
  /// Schriftgröße/Stil aus der Extraktion, Hintergrundfarbe als
  /// Ring-Median um die Zeile und Textfarbe als dunkelste Farbe in
  /// der Zeile (beides aus dem Seiten-Raster abgetastet, per
  /// Farbwähler korrigierbar).
  void _selectHit(PdfTextHit hit) {
    var cover = _coverColor;
    var text = _textColor;
    var uniform = true;
    int? sampledTextArgb;
    final rendered = _rendered;
    final info = _pageInfo;
    if (rendered != null && info != null && hit.pageNumber == _page) {
      final stored = hit.lineBounds ?? hit.bounds;
      final displayRect = storedRectToDisplayRect(
        storedRect: stored,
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
      final relativeRect = RelativeRect(
        left: rel.left,
        top: rel.top,
        width: rel.width,
        height: rel.height,
      );
      try {
        final ring = sampleRingColor(rendered.pngBytes, relativeRect);
        cover = Color(ring.argb);
        uniform = ring.uniform;
        sampledTextArgb = sampleDarkestColor(rendered.pngBytes, relativeRect);
        text = Color(sampledTextArgb ?? 0xFF000000);
      } catch (_) {
        // Abtastung ist ein Vorschlagswert — schlägt sie fehl,
        // bleiben die bisherigen Farben (Weiß/Schwarz-Standard).
        sampledTextArgb = null;
      }
    }
    setState(() {
      _selected = hit;
      _coverColor = cover;
      _textColor = text;
      _originalTextColorArgb = sampledTextArgb;
      _backgroundUniform = uniform;
      _bold = hit.bold;
      _italic = hit.italic;
      _fontSizeController.text =
          (hit.fontSize > 0 ? hit.fontSize : hit.bounds.height)
              .toStringAsFixed(1);
    });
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
    final fontSize = double.tryParse(
            _fontSizeController.text.replaceAll(',', '.')) ??
        (hit.fontSize > 0 ? hit.fontSize : hit.bounds.height);
    if (fontSize <= 0) {
      setState(() => _status = 'Die Schriftgröße muss größer als 0 sein.');
      return;
    }
    // Homogenitäts-Warnung (Paket 3): Weicht der Ersatz stark vom
    // Original ab (Größenverhältnis außerhalb [0.8, 1.25] oder
    // Farbhelligkeits-Differenz > 0.35), vorher warnen — mit
    // „Trotzdem ersetzen", kein hartes Blockieren. Beim
    // Wort-Ersetzen (ohne Zeilen-Kontext) zeichnet der Service immer
    // mit Originalgröße in Schwarz; geprüft wird dann ehrlich genau
    // das (Größe unverändert, Farbe Schwarz).
    final originalFontSize =
        hit.fontSize > 0 ? hit.fontSize : hit.bounds.height;
    final isLineReplace = hit.lineBounds != null;
    final homogeneity = evaluateReplacementHomogeneity(
      originalFontSize: originalFontSize,
      newFontSize: isLineReplace ? fontSize : originalFontSize,
      originalColorArgb: _originalTextColorArgb,
      newColorArgb:
          (isLineReplace ? _textColor : Colors.black).toARGB32(),
    );
    if (homogeneity.hasWarning) {
      final proceed = await confirmReplacementHomogeneity(context, homogeneity);
      if (!proceed || !mounted) return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final service = ref.read(pdfProServiceProvider);
      final result = hit.lineBounds != null
          ? await service.replaceLineVisually(
              absolutePath: widget.pdfPath,
              pageNumber: hit.pageNumber,
              lineBounds: hit.lineBounds!,
              replacement: replacement,
              coverColor: _coverColor,
              textColor: _textColor,
              fontSize: fontSize,
              fontFamily: composeFontFamilyForExtractedName(hit.fontName),
              bold: _bold,
              italic: _italic,
            )
          : await service.replaceTextVisually(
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
      setState(() => _status = errorWithDetail(e, 'Ersetzen fehlgeschlagen'));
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
                'Der neue Text wird über die abgedeckte Stelle '
                'geschrieben. Der ursprüngliche Text bleibt in der '
                'Datei enthalten und kann weiterhin gefunden und '
                'kopiert werden. Um Text endgültig zu entfernen, '
                'nutze „Schwärzen".',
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
          CheckboxListTile(
            value: _caseSensitive,
            onChanged: _busy
                ? null
                : (v) => setState(() => _caseSensitive = v ?? false),
            title: const Text('Groß-/Kleinschreibung beachten'),
            dense: true,
            contentPadding: EdgeInsets.zero,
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
                          for (final storedRect in hit.lineRects.isEmpty
                              ? [hit.bounds]
                              : hit.lineRects)
                            Builder(
                              builder: (context) {
                                // Die Bounds liegen im gespeicherten
                                // Seitenraum; die Vorschau zeigt die
                                // gedrehte Seite — erst in den
                                // Anzeige-Raum drehen, dann relativieren.
                                final displayRect = storedRectToDisplayRect(
                                  storedRect: storedRect,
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
                                    onTap: () => _selectHit(hit),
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
            const SizedBox(height: 4),
            const Text(
              'Die Schrift wird so ähnlich wie möglich nachgebildet. '
              'Die Originalschrift ist in der Datei nur teilweise '
              'enthalten und kann nicht exakt wiederverwendet werden. '
              'Längerer Ersatztext wird nicht automatisch umgebrochen '
              'wie in Word — prüfe nach dem Ersetzen, ob alles auf die '
              'Seite passt.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _replacementController,
              decoration: const InputDecoration(
                labelText: 'Ersatztext',
                border: OutlineInputBorder(),
              ),
              minLines: 1,
              maxLines: 4,
            ),
            // Transparenz (§10.18): Bei langem Ersatztext den
            // vollen Umfang zeigen.
            LiveTextStats(controller: _replacementController, minChars: 80),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 110,
                  child: TextField(
                    controller: _fontSizeController,
                    decoration: const InputDecoration(
                      labelText: 'Größe (pt)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 12),
                FilterChip(
                  label: const Text('Fett'),
                  selected: _bold,
                  onSelected: _busy
                      ? null
                      : (v) => setState(() => _bold = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Kursiv'),
                  selected: _italic,
                  onSelected: _busy
                      ? null
                      : (v) => setState(() => _italic = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Textfarbe:'),
                const SizedBox(width: 12),
                PdfStudioColorSwatch(color: _textColor),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () async {
                          final color = await showPdfStudioColorPicker(
                            context,
                            initial: _textColor,
                          );
                          if (color != null && mounted) {
                            setState(() => _textColor = color);
                          }
                        },
                  child: const Text('Farbwähler'),
                ),
              ],
            ),
            const SizedBox(height: 8),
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
            if (!_backgroundUniform) ...[
              const SizedBox(height: 8),
              const Text(
                'Hinweis: Über Fotos oder Mustern kann die Abdeckung '
                'sichtbar sein. Für solche Stellen ist „Schwärzen" die '
                'sauberere Wahl.',
                style: TextStyle(fontSize: 12),
              ),
            ],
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
