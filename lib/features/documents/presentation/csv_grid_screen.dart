/// CSV-/Tabellen-Editor (Spezifikation §10.21): Grid mit Zell-,
/// Zeilen- und Spalten-Bearbeitung, Sortieren, Filtern, Undo/Redo
/// und Export als CSV (mit Formel-Neutralisierung, OWASP) oder PDF.
/// Erkanntes Trennzeichen und Kodierung der Ausgangsdatei bleiben
/// beim Speichern erhalten.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/csv_document.dart';
import '../../../core/docs/document_format.dart';
import '../../../core/docs/text_codec.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_fonts.dart';
import '../../../core/utils/user_error.dart';
import '../application/document_edit_service.dart';

class CsvGridScreen extends ConsumerStatefulWidget {
  const CsvGridScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<CsvGridScreen> createState() => _CsvGridScreenState();
}

class _CsvGridScreenState extends ConsumerState<CsvGridScreen> {
  VaultDocumentRow? _doc;
  ExternalDocumentRow? _external;
  CsvTable? _table;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  String _filter = '';

  final List<List<List<String>>> _undoStack = [];
  final List<List<List<String>>> _redoStack = [];

  List<List<String>> get _rows => _table!.rows;

  int get _columnCount => _table?.columnCount ?? 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final bytes = await service.readBytes(doc);
      if (bytes.length > DocumentOpenLimits.maxEditableTextBytes) {
        setState(() => _error = context.l10n.extDocTooLargeForEditor);
        return;
      }
      final table = parseCsvBytes(bytes);
      final cells = table.rows.fold<int>(0, (sum, r) => sum + r.length);
      if (cells > DocumentOpenLimits.maxCsvCells) {
        setState(() => _error = context.l10n.csvTooManyCells(
              cells,
              DocumentOpenLimits.maxCsvCells,
            ));
        return;
      }
      final external =
          await ref.read(externalDocumentDaoProvider).byDocumentId(doc.id);
      setState(() {
        _doc = doc;
        _external = external;
        _table = table;
      });
    } on CsvException catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docFileLoadFailed,
          l10n: context.l10n));
    } on TextCodecException catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docFileLoadFailed,
          l10n: context.l10n));
    } catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docFileLoadFailed,
          l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // ------------------------------------------------------------ Undo
  List<List<String>> _snapshot() =>
      _rows.map((r) => List<String>.of(r)).toList();

  void _pushUndo() {
    _undoStack.add(_snapshot());
    if (_undoStack.length > 100) _undoStack.removeAt(0);
    _redoStack.clear();
  }

  void _undo() {
    if (_undoStack.isEmpty) return;
    _redoStack.add(_snapshot());
    setState(() => _table!.rows = _undoStack.removeLast());
  }

  void _redo() {
    if (_redoStack.isEmpty) return;
    _undoStack.add(_snapshot());
    setState(() => _table!.rows = _redoStack.removeLast());
  }

  // ------------------------------------------------------------ Edit
  String _cellAt(int row, int col) =>
      col < _rows[row].length ? _rows[row][col] : '';

  void _setCell(int row, int col, String value) {
    _pushUndo();
    setState(() {
      final r = _rows[row];
      while (r.length <= col) {
        r.add('');
      }
      r[col] = value;
    });
  }

  Future<void> _editCell(int row, int col) async {
    final l10n = context.l10n;
    final value = await showDialog<String>(
      context: context,
      builder: (context) => _CellEditDialog(
        title: l10n.csvCellTitle(row + 1, col + 1),
        initialValue: _cellAt(row, col),
        formulaHint: l10n.csvFormulaHint,
        cancelLabel: l10n.cancel,
        saveLabel: l10n.save,
      ),
    );
    if (value != null && value != _cellAt(row, col)) {
      _setCell(row, col, value);
    }
  }

  void _addRow() {
    _pushUndo();
    setState(() => _rows.add(List<String>.filled(_columnCount, '')));
  }

  void _deleteRow(int row) {
    _pushUndo();
    setState(() => _rows.removeAt(row));
  }

  void _addColumn() {
    _pushUndo();
    setState(() {
      for (final r in _rows) {
        r.add('');
      }
      if (_rows.isEmpty) _rows.add(['']);
    });
  }

  void _deleteColumn(int col) {
    _pushUndo();
    setState(() {
      for (final r in _rows) {
        if (col < r.length) r.removeAt(col);
      }
    });
  }

  void _sortBy(int col, {required bool ascending}) {
    _pushUndo();
    setState(() {
      int compare(String a, String b) {
        final na = num.tryParse(a.replaceAll(',', '.'));
        final nb = num.tryParse(b.replaceAll(',', '.'));
        if (na != null && nb != null) return na.compareTo(nb);
        return a.toLowerCase().compareTo(b.toLowerCase());
      }

      _rows.sort((a, b) {
        final av = col < a.length ? a[col] : '';
        final bv = col < b.length ? b[col] : '';
        return ascending ? compare(av, bv) : compare(bv, av);
      });
    });
  }

  // ------------------------------------------------------------ Save/Export
  CsvTable _currentTable() => CsvTable(
        rows: _snapshot(),
        delimiter: _table!.delimiter,
        encoding: _table!.encoding,
        hadBom: _table!.hadBom,
        lineEnding: _table!.lineEnding,
      );

  Future<void> _save({required bool toOriginal}) async {
    final doc = _doc;
    if (doc == null) return;
    setState(() => _saving = true);
    final l10n = context.l10n;
    try {
      final bytes = serializeCsvBytes(_currentTable());
      final service = ref.read(documentEditServiceProvider);
      if (toOriginal) {
        final result = await service.saveToOriginal(doc, bytes);
        if (mounted) {
          showMessage(
            context,
            switch (result) {
              SaveBackResult.saved => l10n.extDocSavedToOriginal,
              SaveBackResult.noGrant => l10n.extDocSaveBackNoGrant,
              SaveBackResult.failed => l10n.extDocSaveBackFailed,
            },
          );
        }
      } else {
        await service.saveToVault(
          doc,
          bytes,
          plainText: _rows.map((r) => r.join(' ')).join('\n'),
        );
        if (mounted) showMessage(context, l10n.docFileSaved);
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, l10n.save, l10n: l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _exportCsv() async {
    final doc = _doc;
    if (doc == null) return;
    final l10n = context.l10n;
    try {
      final bytes = serializeCsvBytes(_currentTable());
      final baseName = doc.title.replaceAll(RegExp(r'\.csv$'), '');
      final fileName = '$baseName.csv';
      final fallback = await ref
          .read(mediaStoreProvider)
          .writeAtomic('exports/$fileName', bytes);
      final outcome = await exportBytesViaSaf(
        fileName: fileName,
        bytes: bytes,
        fallbackSharePath: fallback.path,
      );
      if (mounted) {
        showMessage(
          context,
          switch (outcome) {
            ExportOutcome.saved => l10n.docExportSaved(fileName),
            ExportOutcome.shared => l10n.docExportShared(fileName),
            ExportOutcome.cancelled => l10n.docExportCancelled,
          },
        );
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, l10n.docExportOperation, l10n: l10n),
        );
      }
    }
  }

  Future<void> _exportPdf() async {
    final doc = _doc;
    if (doc == null) return;
    final l10n = context.l10n;
    try {
      final fonts = await PdfFonts.load();
      final pdf = pw.Document();
      final data = _snapshot();
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          theme: pw.ThemeData.withFont(
            base: fonts.notoRegular,
            bold: fonts.notoBold,
            fontFallback: [fonts.fallbackRegular],
          ),
          build: (context) => [
            pw.TableHelper.fromTextArray(
              data: data,
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              cellStyle: const pw.TextStyle(fontSize: 9),
              headerDecoration: const pw.BoxDecoration(
                color: PdfColors.grey300,
              ),
            ),
          ],
        ),
      );
      final bytes = await pdf.save();
      final baseName = doc.title.replaceAll(RegExp(r'\.[^.]+$'), '');
      final fileName = '$baseName.pdf';
      final fallback = await ref
          .read(mediaStoreProvider)
          .writeAtomic('exports/$fileName', bytes);
      final outcome = await exportBytesViaSaf(
        fileName: fileName,
        bytes: bytes,
        fallbackSharePath: fallback.path,
      );
      if (mounted) {
        showMessage(
          context,
          switch (outcome) {
            ExportOutcome.saved => l10n.docExportSaved(fileName),
            ExportOutcome.shared => l10n.docExportShared(fileName),
            ExportOutcome.cancelled => l10n.docExportCancelled,
          },
        );
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, l10n.docExportOperation, l10n: l10n),
        );
      }
    }
  }

  bool get _hasFormulaCells =>
      _rows.any((r) => r.any(isFormulaCell));

  /// Anzeige-Indizes nach Filter (Zeilen mit Treffer in irgendeiner Zelle).
  List<int> get _visibleRowIndices {
    if (_filter.isEmpty) {
      return List.generate(_rows.length, (i) => i);
    }
    final needle = _filter.toLowerCase();
    return [
      for (var i = 0; i < _rows.length; i++)
        if (_rows[i].any((c) => c.toLowerCase().contains(needle))) i,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(_doc?.title ?? l10n.csvEditorTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.undo),
            tooltip: l10n.extDocUndo,
            onPressed: _undoStack.isEmpty ? null : _undo,
          ),
          IconButton(
            icon: const Icon(Icons.redo),
            tooltip: l10n.extDocRedo,
            onPressed: _redoStack.isEmpty ? null : _redo,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.ios_share_outlined),
            tooltip: l10n.docExportTooltip,
            onSelected: (value) {
              if (value == 'csv') _exportCsv();
              if (value == 'pdf') _exportPdf();
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'csv',
                child: Text(l10n.csvExportCsv),
              ),
              PopupMenuItem(
                value: 'pdf',
                child: Text(l10n.csvExportPdf),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: l10n.save,
            onPressed: _saving || _doc == null ? null : () => _save(toOriginal: false),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final l10n = context.l10n;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(_error!, textAlign: TextAlign.center),
        ),
      );
    }
    final table = _table!;
    final visible = _visibleRowIndices;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    isDense: true,
                    prefixIcon: const Icon(Icons.filter_alt_outlined),
                    hintText: l10n.csvFilterHint,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() => _filter = v),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.csvMetaInfo(
                  table.delimiter == '\t' ? 'Tab' : table.delimiter,
                  TextCodec.encodingLabel(table.encoding),
                  _rows.length,
                  _columnCount,
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        if (_hasFormulaCells)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.security_outlined),
                title: Text(l10n.csvFormulaWarningTitle),
                subtitle: Text(l10n.csvFormulaWarning),
              ),
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderRow(),
                  for (final rowIndex in visible)
                    _buildDataRow(rowIndex),
                ],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _addRow,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.csvAddRow),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: _addColumn,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.csvAddColumn),
                  ),
                  const SizedBox(width: 24),
                  if (_external?.canWriteBack == true)
                    OutlinedButton.icon(
                      onPressed:
                          _saving ? null : () => _save(toOriginal: true),
                      icon: const Icon(Icons.upload_file_outlined),
                      label: Text(l10n.extDocSaveToOriginal),
                    ),
                  if (_external?.canWriteBack == true)
                    const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: _saving ? null : () => _save(toOriginal: false),
                    icon: const Icon(Icons.save_outlined),
                    label: Text(_saving ? l10n.vaultSaving : l10n.save),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderRow() {
    final l10n = context.l10n;
    return Row(
      children: [
        const SizedBox(width: 56),
        for (var col = 0; col < _columnCount; col++)
          Container(
            width: 176,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${col + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_upward, size: 16),
                  tooltip: l10n.csvSortAsc,
                  onPressed: () => _sortBy(col, ascending: true),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_downward, size: 16),
                  tooltip: l10n.csvSortDesc,
                  onPressed: () => _sortBy(col, ascending: false),
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, size: 16),
                  tooltip: l10n.csvDeleteColumn,
                  onPressed: () => _deleteColumn(col),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildDataRow(int rowIndex) {
    final l10n = context.l10n;
    return Row(
      children: [
        SizedBox(
          width: 56,
          child: Row(
            children: [
              Expanded(child: Text('${rowIndex + 1}')),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline, size: 16),
                tooltip: l10n.csvDeleteRow,
                onPressed: () => _deleteRow(rowIndex),
              ),
            ],
          ),
        ),
        for (var col = 0; col < _columnCount; col++)
          InkWell(
            onTap: () => _editCell(rowIndex, col),
            child: Container(
              width: 176,
              constraints: const BoxConstraints(minHeight: 40),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                color: isFormulaCell(_cellAt(rowIndex, col))
                    ? Theme.of(context).colorScheme.errorContainer
                    : null,
              ),
              child: Text(
                _cellAt(rowIndex, col),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
      ],
    );
  }
}

/// Zellen-Dialog mit eigenem Controller-Lebenszyklus: Der Controller
/// wird erst im dispose() dieses Widgets freigegeben — also wenn die
/// Dialog-Route wirklich aus dem Baum entfernt ist (ein Dispose direkt
/// nach `await showDialog` liefe noch in die Schließ-Animation).
class _CellEditDialog extends StatefulWidget {
  const _CellEditDialog({
    required this.title,
    required this.initialValue,
    required this.formulaHint,
    required this.cancelLabel,
    required this.saveLabel,
  });

  final String title;
  final String initialValue;
  final String formulaHint;
  final String cancelLabel;
  final String saveLabel;

  @override
  State<_CellEditDialog> createState() => _CellEditDialogState();
}

class _CellEditDialogState extends State<_CellEditDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 4,
        minLines: 1,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          helperText:
              isFormulaCell(_controller.text) ? widget.formulaHint : null,
        ),
        onChanged: (_) => setState(() {}),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(widget.saveLabel),
        ),
      ],
    );
  }
}
