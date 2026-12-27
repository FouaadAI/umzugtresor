/// Versicherungsinventar: Übersicht aller Kartons mit Schätzwerten und
/// PDF-/CSV-Export für die Hausrat-/Umzugsversicherung.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/csv_exporter.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/inventory_pdf.dart';
import '../../html_templates/application/html_template_service.dart';
import '../../html_templates/presentation/html_template_editor_screen.dart';
import '../../../core/utils/money.dart';
import 'boxes_screen.dart';
import 'move_list_screen.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key, required this.moveId});

  final String moveId;

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  bool _showPdf = false;

  /// Öffnet Inventar + Checkliste in der HTML-Vorlagen-Engine
  /// (§10.12) — dort mit Formular, Direkt-Bearbeitung und
  /// Schwarz-Weiß-Druckansicht weiterbearbeitbar.
  Future<void> _openAsHtmlTemplate() async {
    final dao = ref.read(moveDaoProvider);
    final move = await dao.getMove(widget.moveId);
    if (move == null || !mounted) return;
    final boxes = await dao.watchBoxes(widget.moveId).first;
    final itemsByBoxId = <String, List<BoxItemRow>>{};
    for (final box in boxes) {
      itemsByBoxId[box.id] = await dao.watchItems(box.id).first;
    }
    final checklist = await dao.watchChecklist(widget.moveId).first;
    if (!mounted) return;
    unawaited(
      context.push(
        '/templates/html/umzug_inventar_checkliste',
        extra: HtmlTemplatePrefill(
          values: moveTemplateValues(
            move: move,
            boxes: boxes,
            itemsByBoxId: itemsByBoxId,
            checklist: checklist,
          ),
          title: 'Inventar & Checkliste – ${move.title}',
        ),
      ),
    );
  }

  Future<InventoryData> _loadData() async {
    final dao = ref.read(moveDaoProvider);
    final move = await dao.getMove(widget.moveId);
    final boxes = await dao.watchBoxes(widget.moveId).first;
    final boxData = <InventoryBoxData>[];
    for (final box in boxes) {
      final items = await dao.watchItems(box.id).first;
      boxData.add(
        InventoryBoxData(
          boxNumber: box.boxNumber,
          label: box.label,
          targetRoom: box.room,
          items: items
              .map(
                (i) => InventoryItemData(
                  name: i.name,
                  quantity: i.quantity,
                  estimatedValueCents: i.estimatedValueCents,
                ),
              )
              .toList(),
        ),
      );
    }
    return InventoryData(
      moveTitle: move?.title ?? 'Umzug',
      boxes: boxData,
      createdAt: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final boxes = ref.watch(boxesProvider(widget.moveId));
    final move = ref.watch(moveDetailProvider(widget.moveId));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Versicherungsinventar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.code_outlined),
            tooltip:
                'Als HTML-Vorlage öffnen (Inventar & Checkliste, S/W-Druck)',
            onPressed: _openAsHtmlTemplate,
          ),
          IconButton(
            icon: const Icon(Icons.table_view_outlined),
            tooltip: 'Als CSV exportieren',
            onPressed: () async {
              final data = await _loadData();
              final rows = <List<String>>[
                [
                  'Karton',
                  'Gegenstand',
                  'Menge',
                  'Schätzwert',
                  'Summe',
                  'Betrag (Cent)',
                ],
                for (final box in data.boxes)
                  for (final item in box.items)
                    [
                      '${box.boxNumber}',
                      item.name,
                      '${item.quantity}',
                      item.estimatedValueCents != null
                          ? formatCentsDe(item.estimatedValueCents!)
                          : '',
                      formatCentsDe(item.lineTotalCents),
                      '${item.lineTotalCents}',
                    ],
                [
                  'Gesamt',
                  '',
                  '',
                  '',
                  formatCentsDe(data.grandTotalCents),
                  '${data.grandTotalCents}',
                ],
              ];
              final bytes = buildCsvBytes(rows);
              final mediaStore = ref.read(mediaStoreProvider);
              final file = await mediaStore.writeAtomic(
                'exports/inventar-${widget.moveId}.csv',
                bytes,
              );
              final outcome = await exportBytesViaSaf(
                fileName: 'inventar.csv',
                bytes: bytes,
                fallbackSharePath: file.path,
              );
              if (context.mounted) {
                showMessage(
                  context,
                  outcome == ExportOutcome.cancelled
                      ? 'Export abgebrochen.'
                      : 'CSV exportiert.',
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Inventar von „${move.valueOrNull?.title ?? ''}“ mit '
              'Schätzwerten — für die Hausrat- oder Umzugsversicherung. '
              'Die Werte sind deine Schätzungen, keine Bewertung.',
            ),
          ),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Übersicht')),
              ButtonSegment(value: true, label: Text('PDF-Vorschau')),
            ],
            selected: {_showPdf},
            onSelectionChanged: (s) => setState(() => _showPdf = s.first),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _showPdf
                ? PdfPreview(
                    build: (_) async => buildInventoryPdf(await _loadData()),
                    canChangePageFormat: false,
                    canChangeOrientation: false,
                    canDebug: false,
                    pdfFileName: 'inventar.pdf',
                  )
                : AsyncValueView<List<BoxRow>>(
                    value: boxes,
                    emptyText: 'Keine Kartons vorhanden.',
                    data: (items) => ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final box = items[index];
                        final itemsAsync = ref.watch(
                          boxItemsListProvider(box.id),
                        );
                        return ListTile(
                          title: Text(
                            'Karton ${box.boxNumber}'
                            '${box.label.isNotEmpty ? ' — ${box.label}' : ''}',
                          ),
                          subtitle: Text(
                            itemsAsync.when(
                              data: (list) {
                                final total = list.fold<int>(
                                  0,
                                  (s, i) =>
                                      s +
                                      (i.estimatedValueCents ?? 0) * i.quantity,
                                );
                                return '${list.length} Gegenstände · '
                                    '${formatCentsDeWithCurrency(total)}';
                              },
                              loading: () => 'lädt …',
                              error: (_, __) => 'Fehler',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Hilfs-Provider: Gegenstände eines Kartons (für die Inventar-Übersicht).
final boxItemsListProvider = StreamProvider.family<List<BoxItemRow>, String>((
  ref,
  boxId,
) {
  return ref.watch(moveDaoProvider).watchItems(boxId);
});
