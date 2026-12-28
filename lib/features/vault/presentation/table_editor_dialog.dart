/// Tabellen-Editor (Paket F, §10.19): Zellen des eigenen
/// [TableBlock] in einem Raster bearbeiten — Text je Zelle, Zeilen
/// und Spalten hinzufügen/entfernen, erste Zeile als Kopfzeile
/// markieren. Die Tabellen-Invariante (alle Zeilen gleich breit)
/// hält der Dialog konstruktiv; der [TableBlock]-Konstruktor prüft
/// sie beim Übernehmen erneut.
library;

import 'package:flutter/material.dart' hide TableCell;

import '../../../app/l10n_ext.dart';
import '../../../core/contracts/editor/rich_document.dart';

/// Zeigt den Tabellen-Editor und gibt die bearbeitete Tabelle oder
/// `null` bei Abbruch zurück.
Future<TableBlock?> showTableEditorDialog(
  BuildContext context,
  TableBlock initial,
) {
  return showDialog<TableBlock>(
    context: context,
    builder: (context) => TableEditorDialog(initial: initial),
  );
}

class TableEditorDialog extends StatefulWidget {
  const TableEditorDialog({super.key, required this.initial});

  final TableBlock initial;

  @override
  State<TableEditorDialog> createState() => _TableEditorDialogState();
}

class _TableEditorDialogState extends State<TableEditorDialog> {
  late List<List<TextEditingController>> _cells;
  late List<List<bool>> _headers;

  @override
  void initState() {
    super.initState();
    _cells = [
      for (final row in widget.initial.rows)
        [for (final cell in row) TextEditingController(text: cell.text)],
    ];
    _headers = [
      for (final row in widget.initial.rows)
        [for (final cell in row) cell.header],
    ];
  }

  @override
  void dispose() {
    for (final row in _cells) {
      for (final controller in row) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  int get _columns => _cells.first.length;

  bool get _firstRowIsHeader =>
      _headers.first.every((header) => header);

  void _addRow() {
    setState(() {
      _cells.add([
        for (var i = 0; i < _columns; i++) TextEditingController(),
      ]);
      _headers.add(List.filled(_columns, false));
    });
  }

  void _removeRow(int index) {
    if (_cells.length <= 1) return;
    setState(() {
      for (final controller in _cells.removeAt(index)) {
        controller.dispose();
      }
      _headers.removeAt(index);
    });
  }

  void _addColumn() {
    setState(() {
      for (final row in _cells) {
        row.add(TextEditingController());
      }
      for (final row in _headers) {
        row.add(false);
      }
    });
  }

  void _removeColumn(int index) {
    if (_columns <= 1) return;
    setState(() {
      for (final row in _cells) {
        row.removeAt(index).dispose();
      }
      for (final row in _headers) {
        row.removeAt(index);
      }
    });
  }

  void _setFirstRowHeader(bool value) {
    setState(() {
      for (var i = 0; i < _columns; i++) {
        _headers[0][i] = value;
      }
    });
  }

  void _apply() {
    final table = TableBlock(
      rows: [
        for (var r = 0; r < _cells.length; r++)
          [
            for (var c = 0; c < _columns; c++)
              TableCell(text: _cells[r][c].text, header: _headers[r][c]),
          ],
      ],
    );
    Navigator.of(context).pop(table);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.docTableEditTitle),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.docTableFirstRowHeader),
                value: _firstRowIsHeader,
                onChanged: _setFirstRowHeader,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Spalten-Löschköpfe.
                    Row(
                      children: [
                        const SizedBox(width: 40),
                        for (var c = 0; c < _columns; c++)
                          SizedBox(
                            width: 148,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  size: 18,
                                ),
                                tooltip: l10n.docTableRemoveColumn(c + 1),
                                onPressed: _columns <= 1
                                    ? null
                                    : () => _removeColumn(c),
                              ),
                            ),
                          ),
                      ],
                    ),
                    for (var r = 0; r < _cells.length; r++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 40,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  size: 18,
                                ),
                                tooltip: l10n.docTableRemoveRow(r + 1),
                                onPressed: _cells.length <= 1
                                    ? null
                                    : () => _removeRow(r),
                              ),
                            ),
                            for (var c = 0; c < _columns; c++)
                              SizedBox(
                                width: 148,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: TextField(
                                    controller: _cells[r][c],
                                    decoration: InputDecoration(
                                      border: const OutlineInputBorder(),
                                      isDense: true,
                                      hintText: r == 0
                                          ? l10n.docTableHeaderHint
                                          : l10n.docTableCellHint,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _addRow,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.docTableAddRow),
                  ),
                  OutlinedButton.icon(
                    onPressed: _addColumn,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.docTableAddColumn),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _apply,
          child: Text(l10n.docTableApply),
        ),
      ],
    );
  }
}
