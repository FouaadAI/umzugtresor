/// Seiten verwalten (PDF Pro, Spezifikation §10.7): Thumbnails aller
/// Seiten, Auswahl per Tippen, dann Löschen, Reihenfolge per Auf/Ab,
/// Rotieren oder Teilen an der Auswahl. Anwenden läuft über den
/// PdfProService — der Textlayer bleibt erhalten, das Original bleibt
/// unverändert, jede Anwendung erzeugt eine neue Arbeitsdatei.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../../../core/utils/user_error.dart';

class PdfPagesScreen extends ConsumerStatefulWidget {
  const PdfPagesScreen({super.key, required this.pdfPath});

  final String pdfPath;

  @override
  ConsumerState<PdfPagesScreen> createState() => _PdfPagesScreenState();
}

class _PdfPagesScreenState extends ConsumerState<PdfPagesScreen> {
  late String _workingPath;
  int _pageCount = 0;

  /// Aktuelle Reihenfolge: Position (0-basiert) -> Seitenzahl der
  /// Arbeitsdatei (1-basiert). Wird bei jeder angewandten Operation
  /// wieder auf die Identität zurückgesetzt.
  List<int> _order = [];
  final Set<int> _selectedPositions = {};
  final Map<int, RenderedPage> _thumbs = {};
  bool _busy = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    _workingPath = widget.pdfPath;
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final count =
          await ref.read(pdfProServiceProvider).pageCount(_workingPath);
      setState(() {
        _pageCount = count;
        _order = [for (var i = 1; i <= count; i++) i];
        _selectedPositions.clear();
        _thumbs.clear();
      });
      for (var i = 1; i <= count; i++) {
        final thumb = await ref
            .read(pdfToolsServiceProvider)
            .renderPage(_workingPath, i, dpi: 40);
        if (!mounted) return;
        setState(() => _thumbs[i] = thumb);
      }
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _applyResult(File result, String message) async {
    setState(() {
      _workingPath = result.path;
      _status = message;
    });
    await _load();
  }

  Future<void> _exportWorking(String fileName) async {
    final bytes = await File(_workingPath).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: fileName,
      bytes: bytes,
      fallbackSharePath: _workingPath,
    );
    if (!mounted) return;
    setState(() {
      _status = switch (outcome) {
        ExportOutcome.saved => 'PDF gespeichert.',
        ExportOutcome.shared => 'PDF wurde geteilt.',
        ExportOutcome.cancelled => 'Export abgebrochen.',
      };
    });
  }

  Future<void> _run(Future<File> Function() action, String message) async {
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await action();
      await _applyResult(result, message);
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Fehler'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<int> get _selectedPages =>
      _selectedPositions.map((pos) => _order[pos]).toList()..sort();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seiten verwalten')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Text bleibt erhalten'),
              subtitle: Text(
                'Seiten löschen, sortieren, rotieren und teilen arbeitet '
                'strukturell — der Text der Seiten bleibt Text. '
                'Bestehenden Text ändern geht nicht. Das Original bleibt '
                'unverändert; exportiere am Ende das Ergebnis.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _selectedPositions.isEmpty
                ? 'Seiten antippen zum Auswählen.'
                : '${_selectedPositions.length} Seite(n) ausgewählt.',
          ),
          const SizedBox(height: 8),
          if (_pageCount > 0)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.78,
              ),
              itemCount: _order.length,
              itemBuilder: (context, position) {
                final page = _order[position];
                final selected = _selectedPositions.contains(position);
                final thumb = _thumbs[page];
                return InkWell(
                  onTap: _busy
                      ? null
                      : () => setState(() {
                            if (selected) {
                              _selectedPositions.remove(position);
                            } else {
                              _selectedPositions.add(position);
                            }
                          }),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.outline,
                        width: selected ? 3 : 1,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: thumb == null
                              ? const Center(
                                  child: CircularProgressIndicator())
                              : Image.memory(thumb.pngBytes,
                                  fit: BoxFit.contain),
                        ),
                        Text('Seite $page'),
                      ],
                    ),
                  ),
                );
              },
            ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.length != 1
                    ? null
                    : _moveSelectedUp,
                icon: const Icon(Icons.arrow_upward),
                label: const Text('Nach oben'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.length != 1
                    ? null
                    : _moveSelectedDown,
                icon: const Icon(Icons.arrow_downward),
                label: const Text('Nach unten'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || !_orderChanged ? null : _applyOrder,
                icon: const Icon(Icons.sort),
                label: const Text('Reihenfolge anwenden'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.isEmpty
                    ? null
                    : () => _run(
                          () => ref.read(pdfProServiceProvider).rotatePage(
                                absolutePath: _workingPath,
                                pageNumber: _selectedPages.first,
                                degrees: 90,
                              ),
                          'Seite ${_selectedPages.first} um 90° gedreht.',
                        ),
                icon: const Icon(Icons.rotate_right),
                label: const Text('Rotieren (erste Auswahl)'),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.isEmpty
                    ? null
                    : _splitAtSelection,
                icon: const Icon(Icons.call_split),
                label: const Text('Teilen an Auswahl'),
              ),
              FilledButton.icon(
                onPressed: _busy || _selectedPositions.isEmpty
                    ? null
                    : _deleteSelected,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Auswahl löschen'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : () => _exportWorking('pdf-seiten.pdf'),
            icon: const Icon(Icons.save_alt),
            label: const Text('Aktuellen Stand exportieren'),
          ),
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

  bool get _orderChanged {
    for (var i = 0; i < _order.length; i++) {
      if (_order[i] != i + 1) return true;
    }
    return false;
  }

  void _moveSelectedUp() {
    final pos = _selectedPositions.first;
    if (pos <= 0) return;
    setState(() {
      final tmp = _order[pos - 1];
      _order[pos - 1] = _order[pos];
      _order[pos] = tmp;
      _selectedPositions
        ..clear()
        ..add(pos - 1);
    });
  }

  void _moveSelectedDown() {
    final pos = _selectedPositions.first;
    if (pos >= _order.length - 1) return;
    setState(() {
      final tmp = _order[pos + 1];
      _order[pos + 1] = _order[pos];
      _order[pos] = tmp;
      _selectedPositions
        ..clear()
        ..add(pos + 1);
    });
  }

  Future<void> _applyOrder() async {
    await _run(
      () => ref.read(pdfProServiceProvider).reorderPages(
            absolutePath: _workingPath,
            newOrder: List.of(_order),
          ),
      'Neue Reihenfolge übernommen.',
    );
  }

  Future<void> _splitAtSelection() async {
    final positions = _selectedPositions.toList()..sort();
    final start = positions.first + 1;
    final end = positions.last + 1;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfProServiceProvider).splitPages(
            absolutePath: _workingPath,
            startPage: start,
            endPage: end,
          );
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: 'pdf-teil.pdf',
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved =>
            'Bereich Seite $start–$end als eigene Datei gespeichert.',
          ExportOutcome.shared => 'Bereich wurde geteilt.',
          ExportOutcome.cancelled => 'Export abgebrochen.',
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Fehler'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteSelected() async {
    final pages = _selectedPages;
    final ok = await showConfirmDialog(
      context,
      title: 'Seiten löschen?',
      message: '${pages.length} Seite(n) werden aus der Arbeitskopie '
          'entfernt (Original bleibt unverändert).',
      confirmLabel: 'Löschen',
    );
    if (!ok) return;
    await _run(
      () => ref.read(pdfProServiceProvider).deletePages(
            absolutePath: _workingPath,
            pages: pages,
          ),
      '${pages.length} Seite(n) gelöscht.',
    );
  }
}
