/// DOCX-Struktur-Editor (Spezifikation §10.21): Zeigt das Dokument
/// als Blockliste (Überschriften, Absätze, Listen, Tabellen) aus dem
/// sicheren ZIP/XML-Parser und schreibt Textänderungen über die
/// bestehende Run-Struktur zurück (docx_text.dart). Export als DOCX
/// (Rückschreiben) oder PDF (Block-Rendering mit der zentralen
/// Schrift-Strategie). Ergänzt den flachen Absatz-Editor (§10.8),
/// ersetzt ihn nicht.
library;

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/document_format.dart';
import '../../../core/docs/docx_structure.dart';
import '../../../core/docs/docx_text.dart';
import '../../../core/docs/safe_zip.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_fonts.dart';
import '../../../core/utils/user_error.dart';
import '../application/document_edit_service.dart';

class DocxStructureScreen extends ConsumerStatefulWidget {
  const DocxStructureScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<DocxStructureScreen> createState() =>
      _DocxStructureScreenState();
}

class _DocxStructureScreenState extends ConsumerState<DocxStructureScreen> {
  VaultDocumentRow? _doc;
  ExternalDocumentRow? _external;
  Uint8List? _originalBytes;
  DocxStructure? _structure;

  /// Absatzindex → neuer Text (noch nicht gespeichert).
  final Map<int, String> _edits = {};
  String? _error;
  bool _loading = true;
  bool _saving = false;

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
      final structure = parseDocxStructure(bytes);
      if (structure.paragraphTexts.length >
          DocumentOpenLimits.maxDocxParagraphs) {
        setState(() => _error = context.l10n.docxStructTooLarge(
              structure.paragraphTexts.length,
              DocumentOpenLimits.maxDocxParagraphs,
            ));
        return;
      }
      final external =
          await ref.read(externalDocumentDaoProvider).byDocumentId(doc.id);
      setState(() {
        _doc = doc;
        _external = external;
        _originalBytes = bytes;
        _structure = structure;
      });
    } on ZipGuardException catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docFileLoadFailed,
          l10n: context.l10n));
    } on DocxTextException catch (e) {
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

  String _textOf(int paragraphIndex) =>
      _edits[paragraphIndex] ??
      _structure!.paragraphTexts[paragraphIndex];

  String _blockText(DocxBlock block) => block.paragraphIndices
      .map(_textOf)
      .join('\n');

  Future<void> _editParagraphs(
    List<int> indices, {
    required String title,
  }) async {
    final l10n = context.l10n;
    final value = await showDialog<String>(
      context: context,
      builder: (context) => _ParagraphEditDialog(
        title: title,
        initialValue: indices.map(_textOf).join('\n'),
        cancelLabel: l10n.cancel,
        saveLabel: l10n.save,
      ),
    );
    if (value == null) return;
    // Mehrere Absätze in einer Zelle/einem Block: Der neue Text landet
    // im ersten Absatz, die übrigen werden geleert (Semantik von
    // docx_text.dart — Formatierung des ersten Runs bleibt).
    setState(() {
      for (var i = 0; i < indices.length; i++) {
        _edits[indices[i]] = i == 0 ? value : '';
      }
    });
  }

  Uint8List _currentBytes() {
    if (_edits.isEmpty) return _originalBytes!;
    return replaceDocxParagraphs(_originalBytes!, _edits);
  }

  Future<void> _save({required bool toOriginal}) async {
    final doc = _doc;
    if (doc == null) return;
    setState(() => _saving = true);
    final l10n = context.l10n;
    try {
      final bytes = _currentBytes();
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
          plainText: [
            for (var i = 0; i < _structure!.paragraphTexts.length; i++)
              _edits[i] ?? _structure!.paragraphTexts[i],
          ].join('\n'),
        );
        if (mounted) showMessage(context, l10n.docFileSaved);
      }
      if (mounted) {
        setState(() {
          _originalBytes = bytes;
          _structure = parseDocxStructure(bytes);
          _edits.clear();
        });
      }
    } on DocxTextException catch (e) {
      if (mounted) {
        showMessage(
          context,
          errorWithDetail(e, l10n.save, l10n: l10n),
        );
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

  Future<void> _export({required bool asPdf}) async {
    final doc = _doc;
    if (doc == null) return;
    final l10n = context.l10n;
    try {
      final baseName = doc.title.replaceAll(RegExp(r'\.[^.]+$'), '');
      final List<int> bytes;
      final String fileName;
      if (asPdf) {
        bytes = await _buildPdfBytes();
        fileName = '$baseName.pdf';
      } else {
        bytes = _currentBytes();
        fileName = '$baseName.docx';
      }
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

  Future<List<int>> _buildPdfBytes() async {
    final fonts = await PdfFonts.load();
    final structure = _structure!;
    final pdf = pw.Document();
    final theme = pw.ThemeData.withFont(
      base: fonts.notoRegular,
      bold: fonts.notoBold,
      italic: fonts.notoItalic,
      fontFallback: [fonts.fallbackRegular],
    );
    pw.Widget blockWidget(DocxBlock block) {
      switch (block.kind) {
        case DocxBlockKind.heading:
          final level = block.headingLevel ?? 1;
          return pw.Padding(
            padding: const pw.EdgeInsets.only(top: 10, bottom: 4),
            child: pw.Text(
              _blockText(block),
              style: pw.TextStyle(
                fontSize: 20 - (level - 1) * 2.5,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          );
        case DocxBlockKind.listItem:
          return pw.Padding(
            padding: const pw.EdgeInsets.only(left: 14, bottom: 3),
            child: pw.Text('• ${_blockText(block)}'),
          );
        case DocxBlockKind.paragraph:
          return pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 6),
            child: pw.Text(_blockText(block)),
          );
        case DocxBlockKind.table:
          final rows = block.tableRows ?? const [];
          return pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.TableHelper.fromTextArray(
              data: [
                for (final row in rows)
                  [
                    for (final cell in row.cells)
                      cell.paragraphIndices.map(_textOf).join('\n'),
                  ],
              ],
              cellStyle: const pw.TextStyle(fontSize: 10),
            ),
          );
      }
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: theme,
        build: (context) => [
          for (final block in structure.blocks) blockWidget(block),
        ],
      ),
    );
    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(_doc?.title ?? l10n.docxStructTitle),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.ios_share_outlined),
            tooltip: l10n.docExportTooltip,
            onSelected: (value) {
              if (value == 'docx') _export(asPdf: false);
              if (value == 'pdf') _export(asPdf: true);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'docx',
                child: Text(l10n.docxStructExportDocx),
              ),
              PopupMenuItem(
                value: 'pdf',
                child: Text(l10n.docxStructExportPdf),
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
    final structure = _structure!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.docxStructHint,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: structure.blocks.length,
            itemBuilder: (context, i) => _buildBlock(structure.blocks[i]),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Row(
              children: [
                if (_external?.canWriteBack == true)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _saving ? null : () => _save(toOriginal: true),
                      icon: const Icon(Icons.upload_file_outlined),
                      label: Text(l10n.extDocSaveToOriginal),
                    ),
                  ),
                if (_external?.canWriteBack == true)
                  const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _saving ? null : () => _save(toOriginal: false),
                    icon: const Icon(Icons.save_outlined),
                    label: Text(_saving ? l10n.vaultSaving : l10n.save),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBlock(DocxBlock block) {
    final theme = Theme.of(context);
    switch (block.kind) {
      case DocxBlockKind.heading:
        final level = block.headingLevel ?? 1;
        return ListTile(
          leading: const Icon(Icons.title),
          title: Text(
            _blockText(block),
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 20 - (level - 1) * 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(context.l10n.docxStructHeading(level)),
          onTap: () => _editParagraphs(
            block.paragraphIndices,
            title: context.l10n.docxStructHeading(level),
          ),
        );
      case DocxBlockKind.listItem:
        return ListTile(
          leading: const Icon(Icons.format_list_bulleted),
          title: Text(_blockText(block)),
          onTap: () => _editParagraphs(
            block.paragraphIndices,
            title: context.l10n.docxStructListItem,
          ),
        );
      case DocxBlockKind.paragraph:
        return ListTile(
          leading: const Icon(Icons.notes),
          title: Text(_blockText(block)),
          onTap: () => _editParagraphs(
            block.paragraphIndices,
            title: context.l10n.docxStructParagraph,
          ),
        );
      case DocxBlockKind.table:
        final rows = block.tableRows ?? const [];
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: const Icon(Icons.table_chart_outlined),
                title: Text(
                  context.l10n.docxStructTable(
                    rows.length,
                    rows.isEmpty ? 0 : rows.first.cells.length,
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: [
                    for (var c = 0;
                        c < (rows.isEmpty ? 0 : rows.first.cells.length);
                        c++)
                      DataColumn(label: Text('${c + 1}')),
                  ],
                  rows: [
                    for (var r = 0; r < rows.length; r++)
                      DataRow(
                        cells: [
                          for (var c = 0; c < rows[r].cells.length; c++)
                            DataCell(
                              Text(
                                rows[r]
                                    .cells[c]
                                    .paragraphIndices
                                    .map(_textOf)
                                    .join('\n'),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              onTap: () => _editParagraphs(
                                rows[r].cells[c].paragraphIndices,
                                title: context.l10n
                                    .docxStructCell(r + 1, c + 1),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
    }
  }
}

/// Absatz-Dialog mit eigenem Controller-Lebenszyklus: Der Controller
/// wird erst im dispose() dieses Widgets freigegeben — also wenn die
/// Dialog-Route wirklich aus dem Baum entfernt ist (ein Dispose direkt
/// nach `await showDialog` liefe noch in die Schließ-Animation).
class _ParagraphEditDialog extends StatefulWidget {
  const _ParagraphEditDialog({
    required this.title,
    required this.initialValue,
    required this.cancelLabel,
    required this.saveLabel,
  });

  final String title;
  final String initialValue;
  final String cancelLabel;
  final String saveLabel;

  @override
  State<_ParagraphEditDialog> createState() => _ParagraphEditDialogState();
}

class _ParagraphEditDialogState extends State<_ParagraphEditDialog> {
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
      content: SizedBox(
        width: double.maxFinite,
        child: TextField(
          controller: _controller,
          autofocus: true,
          maxLines: 10,
          minLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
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
