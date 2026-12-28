/// Seiten verwalten (PDF Pro, Spezifikation §10.7): Thumbnails aller
/// Seiten, Auswahl per Tippen, dann Löschen, Reihenfolge per Auf/Ab,
/// Rotieren oder Teilen an der Auswahl. Anwenden läuft über den
/// PdfProService — der Textlayer bleibt erhalten, das Original bleibt
/// unverändert, jede Anwendung erzeugt eine neue Arbeitsdatei.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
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
      setState(() => _status =
          errorWithDetail(e, context.l10n.pdfLoadFailed, l10n: context.l10n));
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
        ExportOutcome.saved => context.l10n.pdfExportPdfSaved,
        ExportOutcome.shared => context.l10n.pdfExportPdfShared,
        ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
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
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.commonError,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<int> get _selectedPages =>
      _selectedPositions.map((pos) => _order[pos]).toList()..sort();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pdfPagesTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.pdfPagesInfoTitle),
              subtitle: Text(context.l10n.pdfPagesInfoBody),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _selectedPositions.isEmpty
                ? context.l10n.pdfPagesTapToSelect
                : context.l10n.pdfPagesSelected(_selectedPositions.length),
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
                        Text(context.l10n.pdfPageNumber(page)),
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
                label: Text(context.l10n.pdfMoveUp),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.length != 1
                    ? null
                    : _moveSelectedDown,
                icon: const Icon(Icons.arrow_downward),
                label: Text(context.l10n.pdfMoveDown),
              ),
              OutlinedButton.icon(
                onPressed: _busy || !_orderChanged ? null : _applyOrder,
                icon: const Icon(Icons.sort),
                label: Text(context.l10n.pdfPagesApplyOrder),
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
                          context.l10n.pdfPagesRotated(_selectedPages.first),
                        ),
                icon: const Icon(Icons.rotate_right),
                label: Text(context.l10n.pdfPagesRotateFirst),
              ),
              OutlinedButton.icon(
                onPressed: _busy || _selectedPositions.isEmpty
                    ? null
                    : _splitAtSelection,
                icon: const Icon(Icons.call_split),
                label: Text(context.l10n.pdfPagesSplitAtSelection),
              ),
              FilledButton.icon(
                onPressed: _busy || _selectedPositions.isEmpty
                    ? null
                    : _deleteSelected,
                icon: const Icon(Icons.delete_outline),
                label: Text(context.l10n.pdfPagesDeleteSelection),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : () => _exportWorking('pdf-seiten.pdf'),
            icon: const Icon(Icons.save_alt),
            label: Text(context.l10n.pdfExportCurrent),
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
      context.l10n.pdfPagesOrderApplied,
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
            context.l10n.pdfPagesSplitSaved(end, start),
          ExportOutcome.shared => context.l10n.pdfPagesSplitShared,
          ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.commonError,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteSelected() async {
    final l10n = context.l10n;
    final pages = _selectedPages;
    final ok = await showConfirmDialog(
      context,
      title: l10n.pdfPagesDeleteTitle,
      message: l10n.pdfPagesDeleteMessage(pages.length),
      confirmLabel: l10n.delete,
    );
    if (!ok) return;
    await _run(
      () => ref.read(pdfProServiceProvider).deletePages(
            absolutePath: _workingPath,
            pages: pages,
          ),
      l10n.pdfPagesDeleted(pages.length),
    );
  }
}
