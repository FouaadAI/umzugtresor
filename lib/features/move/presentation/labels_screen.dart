/// QR-Etikettenbogen: Auswahl der Kartons (alle oder nur ungedruckte),
/// PDF-Vorschau, Teilen/Speichern. Nach dem Export werden die Kartons
/// als gedruckt markiert.
library;

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/qr_sheet_pdf.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'boxes_screen.dart';

/// Anzeige-Label eines Etiketten-Layouts (die gespeicherte Enum bleibt).
String _qrSheetLayoutLabel(AppLocalizations l10n, QrSheetLayout layout) {
  switch (layout) {
    case QrSheetLayout.compact:
      return l10n.labelsLayoutCompact;
    case QrSheetLayout.large:
      return l10n.labelsLayoutLarge;
    case QrSheetLayout.list:
      return l10n.labelsLayoutList;
  }
}

class LabelsScreen extends ConsumerStatefulWidget {
  const LabelsScreen({super.key, required this.moveId});

  final String moveId;

  @override
  ConsumerState<LabelsScreen> createState() => _LabelsScreenState();
}

class _LabelsScreenState extends ConsumerState<LabelsScreen> {
  bool _onlyUnprinted = true;
  QrSheetLayout _layout = QrSheetLayout.compact;

  /// Restbogen (Paket 3): Anzahl frei zu lassender Etiketten am Anfang
  /// des ersten Bogens (nur Raster-Layouts; Liste ignoriert sie).
  int _startPosition = 0;
  Future<Uint8List>? _pdfFuture;
  List<String> _includedBoxIds = const [];
  Map<String, List<String>> _contentsByBoxId = const {};

  @override
  void initState() {
    super.initState();
    _loadContents();
  }

  /// Lädt die Gegenstände aller Kartons des Umzugs für den
  /// Inhalts-Klartext auf den Etiketten (Paket D5).
  Future<void> _loadContents() async {
    final items = await ref.read(moveDaoProvider).itemsOfMove(widget.moveId);
    if (!mounted) return;
    final byBox = <String, List<String>>{};
    for (final item in items) {
      final name = item.quantity > 1
          ? '${item.quantity}× ${item.name}'
          : item.name;
      byBox.putIfAbsent(item.boxId, () => []).add(name);
    }
    setState(() {
      _contentsByBoxId = byBox;
      _pdfFuture = null;
    });
  }

  Future<Uint8List> _buildPdf(List<BoxRow> boxes) async {
    final labels = boxes
        .map(
          (b) => QrLabelData(
            qrPayload: b.qrPayload,
            boxNumber: b.boxNumber,
            label: b.label,
            targetRoom: b.room,
            contents: _contentsByBoxId[b.id] ?? const [],
          ),
        )
        .toList();
    return buildQrLabelSheetPdf(
      labels,
      layout: _layout,
      startPosition: _startPosition,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final boxes = ref.watch(boxesProvider(widget.moveId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.labelsTitle)),
      body: AsyncValueView(
        value: boxes,
        emptyText: l10n.inventoryNoBoxes,
        data: (items) {
          final included = _onlyUnprinted
              ? items.where((b) => b.labelPrintedAt == null).toList()
              : items;
          return Column(
            children: [
              SwitchListTile(
                value: _onlyUnprinted,
                onChanged: (v) => setState(() {
                  _onlyUnprinted = v;
                  _pdfFuture = null;
                }),
                title: Text(l10n.labelsOnlyUnprinted),
                subtitle: Text(
                  l10n.labelsOnSheet(included.length, items.length),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(l10n.labelsLayoutLabel),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SegmentedButton<QrSheetLayout>(
                        segments: [
                          for (final layout in QrSheetLayout.values)
                            ButtonSegment(
                              value: layout,
                              label: Text(_qrSheetLayoutLabel(l10n, layout)),
                            ),
                        ],
                        selected: {_layout},
                        onSelectionChanged: (selection) => setState(() {
                          _layout = selection.first;
                          _pdfFuture = null;
                        }),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(child: Text(l10n.labelsLeftoverSheet)),
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      tooltip: l10n.labelsDecreaseStartTooltip,
                      onPressed: _startPosition <= 0
                          ? null
                          : () => setState(() {
                              _startPosition--;
                              _pdfFuture = null;
                            }),
                    ),
                    Text(
                      '${_startPosition + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      tooltip: l10n.labelsIncreaseStartTooltip,
                      onPressed: () => setState(() {
                        _startPosition++;
                        _pdfFuture = null;
                      }),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _layout == QrSheetLayout.list
                        ? l10n.labelsListLayoutNote
                        : _startPosition == 0
                        ? l10n.labelsNewSheetNote
                        : l10n.labelsLeftoverNote(_startPosition),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: included.isEmpty
                    ? Center(
                        child: Text(
                          l10n.labelsNoneUnprinted,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : PdfPreview(
                        build: (_) {
                          _includedBoxIds = included.map((b) => b.id).toList();
                          _pdfFuture ??= _buildPdf(included);
                          return _pdfFuture!;
                        },
                        canChangePageFormat: false,
                        canChangeOrientation: false,
                        canDebug: false,
                        pdfFileName: 'qr-etiketten.pdf',
                      ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: included.isEmpty
                              ? null
                              : () async {
                                  final bytes =
                                      await (_pdfFuture ?? _buildPdf(included));
                                  final mediaStore = ref.read(
                                    mediaStoreProvider,
                                  );
                                  final file = await mediaStore.writeAtomic(
                                    'exports/qr-etiketten-${widget.moveId}.pdf',
                                    bytes,
                                  );
                                  await shareFile(
                                    file.path,
                                    subject: l10n.labelsShareSubject,
                                  );
                                  await _markPrinted();
                                },
                          icon: const Icon(Icons.share_outlined),
                          label: Text(l10n.labelsShareButton),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: included.isEmpty
                              ? null
                              : () async {
                                  final bytes =
                                      await (_pdfFuture ?? _buildPdf(included));
                                  final mediaStore = ref.read(
                                    mediaStoreProvider,
                                  );
                                  final file = await mediaStore.writeAtomic(
                                    'exports/qr-etiketten-${widget.moveId}.pdf',
                                    bytes,
                                  );
                                  final outcome = await exportBytesViaSaf(
                                    fileName: 'qr-etiketten.pdf',
                                    bytes: bytes,
                                    fallbackSharePath: file.path,
                                  );
                                  await _markPrinted();
                                  if (context.mounted) {
                                    showMessage(context, switch (outcome) {
                                      ExportOutcome.saved =>
                                        l10n.labelsSheetSaved,
                                      ExportOutcome.shared =>
                                        l10n.labelsSheetShared,
                                      ExportOutcome.cancelled =>
                                        l10n.inventoryExportCancelled,
                                    });
                                  }
                                },
                          icon: const Icon(Icons.save_alt_outlined),
                          label: Text(l10n.save),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _markPrinted() async {
    final dao = ref.read(moveDaoProvider);
    for (final id in _includedBoxIds) {
      await dao.markLabelPrinted(id);
    }
  }
}
