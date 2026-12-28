/// Karton-Detail: Stammdaten, großer QR-Code, Gegenstände mit
/// Schätzwerten, Statuswechsel und Löschen.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'boxes_screen.dart';

final boxItemsProvider = StreamProvider.family<List<BoxItemRow>, String>((
  ref,
  boxId,
) {
  return ref.watch(moveDaoProvider).watchItems(boxId);
});

/// Statusverlauf einer Entität: Schlüssel (entityType, entityId).
final statusHistoryProvider =
    StreamProvider.family<
      List<StatusHistoryRow>,
      ({String entityType, String entityId})
    >((ref, key) {
      return ref
          .watch(moveDaoProvider)
          .watchStatusHistory(key.entityType, key.entityId);
    });

String itemStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'unpacked':
      return l10n.boxItemStatusUnpacked;
    case 'damaged':
      return l10n.boxItemStatusDamaged;
    case 'missing':
      return l10n.boxItemStatusMissing;
    default:
      return l10n.boxItemStatusPacked;
  }
}

const itemStatusValues = ['packed', 'unpacked', 'damaged', 'missing'];

/// FTS-Body eines Gegenstands: Notizen plus Zugangsnotizen (Türbreite,
/// Treppenhaus, Demontage), damit „Wo ist X?" sie findet (Paket 3).
String boxItemSearchBody(BoxItemRow item) {
  return [
    item.notes,
    if (item.doorWidthCm != null) 'Türbreite ${item.doorWidthCm} cm',
    item.stairsNote,
    item.disassemblyNote,
  ].where((s) => s.trim().isNotEmpty).join(' ');
}

String _historyTimeLabel(int millis, String localeTag) {
  final d = DateTime.fromMillisecondsSinceEpoch(millis);
  return '${formatDate(d, localeTag)} ${DateFormat.Hm(localeTag).format(d)}';
}

/// Einblendbarer Statusverlauf (neueste zuerst) für Karton oder Item.
class StatusHistoryView extends ConsumerWidget {
  const StatusHistoryView({
    super.key,
    required this.entityType,
    required this.entityId,
    required this.labelFor,
  });

  final String entityType;
  final String entityId;
  final String Function(AppLocalizations l10n, String status) labelFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final history = ref.watch(
      statusHistoryProvider((entityType: entityType, entityId: entityId)),
    );
    return history.when(
      data: (entries) => entries.isEmpty
          ? ListTile(title: Text(l10n.boxHistoryEmpty))
          : Column(
              children: [
                for (final e in entries)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.history, size: 20),
                    title: Text(
                      '${e.fromStatus == null ? '—' : labelFor(l10n, e.fromStatus!)}'
                      ' → ${labelFor(l10n, e.toStatus)}',
                    ),
                    subtitle: Text(
                      '${_historyTimeLabel(e.createdAt, l10n.localeName)}'
                      '${e.note.isNotEmpty ? ' · ${e.note}' : ''}',
                    ),
                  ),
              ],
            ),
      loading: () => ListTile(title: Text(l10n.boxHistoryLoading)),
      error: (e, _) => ListTile(title: Text(l10n.boxHistoryError)),
    );
  }
}

class BoxDetailScreen extends ConsumerWidget {
  const BoxDetailScreen({super.key, required this.moveId, required this.boxId});

  final String moveId;
  final String boxId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final boxes = ref.watch(boxesProvider(moveId));
    final box = boxes.valueOrNull?.where((b) => b.id == boxId).firstOrNull;
    final items = ref.watch(boxItemsProvider(boxId));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          box != null ? l10n.boxNumberTitle(box.boxNumber) : l10n.boxTitle,
        ),
        actions: [
          if (box != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.boxDeleteTooltip,
              onPressed: () async {
                final count = items.valueOrNull?.length ?? 0;
                final confirmed = await showConfirmDialog(
                  context,
                  title: l10n.boxDeleteTitle(box.boxNumber),
                  message: l10n.boxDeleteMessage(count),
                );
                if (!confirmed) return;
                await ref.read(moveDaoProvider).deleteBox(boxId);
                await ref
                    .read(searchDaoProvider)
                    .removeEntity(entityType: 'box', entityId: boxId);
                if (context.mounted) Navigator.of(context).pop();
              },
            ),
        ],
      ),
      body: box == null
          ? Center(child: Text(l10n.boxNotFound))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: QrImageView(
                    data: box.qrPayload,
                    version: QrVersions.auto,
                    size: 170,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                  ),
                ),
                Center(
                  child: Text(
                    box.qrPayload,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: 16),
                _BoxForm(box: box),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: box.openFirst,
                  onChanged: (v) =>
                      ref.read(moveDaoProvider).setBoxOpenFirst(box.id, v),
                  title: Text(l10n.boxOpenFirst),
                  subtitle: Text(l10n.boxOpenFirstHint),
                ),
                SectionHeader(l10n.moveSectionStatus),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'packing',
                      label: Text(l10n.boxSegPacking),
                    ),
                    ButtonSegment(
                      value: 'sealed',
                      label: Text(l10n.boxSegSealed),
                    ),
                    ButtonSegment(
                      value: 'transit',
                      label: Text(l10n.boxSegTransit),
                    ),
                    ButtonSegment(
                      value: 'unpacked',
                      label: Text(l10n.boxSegUnpacked),
                    ),
                  ],
                  selected: {box.status},
                  onSelectionChanged: (s) async {
                    await ref
                        .read(moveDaoProvider)
                        .setBoxStatus(box.id, s.first);
                  },
                ),
                ExpansionTile(
                  title: Text(l10n.boxStatusHistoryTitle),
                  children: [
                    StatusHistoryView(
                      entityType: 'box',
                      entityId: box.id,
                      labelFor: boxStatusLabel,
                    ),
                  ],
                ),
                SectionHeader(l10n.boxSectionItems),
                AsyncValueView<List<BoxItemRow>>(
                  value: items,
                  emptyText: l10n.boxItemsEmpty,
                  data: (list) {
                    final total = list.fold<int>(
                      0,
                      (sum, item) =>
                          sum + (item.estimatedValueCents ?? 0) * item.quantity,
                    );
                    return Column(
                      children: [
                        for (final item in list)
                          ListTile(
                            title: Text(item.name),
                            subtitle: Text(
                              '${l10n.boxItemQuantityStatus(item.quantity, itemStatusLabel(l10n, item.status))}'
                              '${item.estimatedValueCents != null ? l10n.boxItemEstimatedValue(formatMoneyCents(item.estimatedValueCents!, l10n.localeName)) : ''}'
                              '${item.notes.isNotEmpty ? '\n${item.notes}' : ''}'
                              '${item.doorWidthCm != null ? l10n.boxItemDoorWidth(item.doorWidthCm!) : ''}'
                              '${item.stairsNote.isNotEmpty ? l10n.boxItemStairs(item.stairsNote) : ''}'
                              '${item.disassemblyNote.isNotEmpty ? l10n.boxItemDisassembly(item.disassemblyNote) : ''}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.history),
                                  tooltip: l10n.boxItemHistoryTooltip,
                                  onPressed: () => showModalBottomSheet<void>(
                                    context: context,
                                    builder: (context) => SafeArea(
                                      child: SingleChildScrollView(
                                        child: StatusHistoryView(
                                          entityType: 'box_item',
                                          entityId: item.id,
                                          labelFor: itemStatusLabel,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined),
                                  tooltip: l10n.boxItemEditTooltip,
                                  onPressed: () =>
                                      _editItem(context, ref, item),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: l10n.boxItemDeleteTooltip,
                                  onPressed: () async {
                                    final confirmed = await showConfirmDialog(
                                      context,
                                      title: l10n.boxItemDeleteTitle,
                                      message: l10n.boxItemDeleteMessage(
                                        item.name,
                                      ),
                                    );
                                    if (confirmed) {
                                      await ref
                                          .read(moveDaoProvider)
                                          .deleteItem(item.id);
                                      await ref
                                          .read(searchDaoProvider)
                                          .removeEntity(
                                            entityType: 'box_item',
                                            entityId: item.id,
                                          );
                                    }
                                  },
                                ),
                              ],
                            ),
                            onTap: () => _editItem(context, ref, item),
                          ),
                        ListTile(
                          title: Text(l10n.boxItemsTotalLabel),
                          trailing: Text(
                            formatMoneyCents(total, l10n.localeName),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: () => _addItem(context, ref),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.boxAddItem),
                ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Future<void> _addItem(BuildContext context, WidgetRef ref) =>
      _itemDialog(context, ref, null);

  Future<void> _editItem(
    BuildContext context,
    WidgetRef ref,
    BoxItemRow existing,
  ) => _itemDialog(context, ref, existing);

  /// Anlegen/Bearbeiten eines Gegenstands inkl. Status und
  /// Möbel-/Zugangsnotizen (Türbreite, Treppenhaus, Demontage, Paket 3).
  /// Statusänderungen laufen über [MoveDao.setItemStatus] und landen
  /// damit im Statusverlauf.
  Future<void> _itemDialog(
    BuildContext context,
    WidgetRef ref,
    BoxItemRow? existing,
  ) async {
    final l10n = context.l10n;
    final nameController = TextEditingController(text: existing?.name ?? '');
    final quantityController = TextEditingController(
      text: '${existing?.quantity ?? 1}',
    );
    final valueController = TextEditingController(
      text: existing?.estimatedValueCents != null
          ? formatCentsDe(existing!.estimatedValueCents!)
          : '',
    );
    final notesController = TextEditingController(text: existing?.notes ?? '');
    final doorController = TextEditingController(
      text: existing?.doorWidthCm?.toString() ?? '',
    );
    final stairsController = TextEditingController(
      text: existing?.stairsNote ?? '',
    );
    final disassemblyController = TextEditingController(
      text: existing?.disassemblyNote ?? '',
    );
    var status = existing?.status ?? 'packed';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            existing == null ? l10n.boxAddItem : l10n.boxItemEditTitle,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  decoration: InputDecoration(labelText: l10n.boxItemNameLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.boxItemQuantityLabel,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: valueController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.boxItemValueLabel,
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  decoration: InputDecoration(labelText: l10n.boxItemNotesLabel),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: status,
                  decoration: InputDecoration(labelText: l10n.moveSectionStatus),
                  items: [
                    for (final s in itemStatusValues)
                      DropdownMenuItem(
                        value: s,
                        child: Text(itemStatusLabel(l10n, s)),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => status = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: doorController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.boxItemDoorWidthLabel,
                    suffixText: 'cm',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stairsController,
                  decoration: InputDecoration(
                    labelText: l10n.boxItemStairsLabel,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: disassemblyController,
                  decoration: InputDecoration(
                    labelText: l10n.boxItemDisassemblyLabel,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(existing == null ? l10n.add : l10n.save),
            ),
          ],
        ),
      ),
    );
    if (saved != true || nameController.text.trim().isEmpty) return;
    final dao = ref.read(moveDaoProvider);
    final doorWidth = int.tryParse(doorController.text.trim());
    final BoxItemRow item;
    if (existing == null) {
      item = await dao.addItem(
        boxId: boxId,
        name: nameController.text.trim(),
        quantity: int.tryParse(quantityController.text.trim()) ?? 1,
        estimatedValueCents: valueController.text.trim().isEmpty
            ? null
            : parseGermanAmountToCents(valueController.text),
        notes: notesController.text.trim(),
      );
      // addItem kennt die Paket-3-Felder nicht: in einem Schritt nachziehen.
      await dao.updateItem(
        item.copyWith(
          doorWidthCm: Value(doorWidth),
          stairsNote: stairsController.text.trim(),
          disassemblyNote: disassemblyController.text.trim(),
        ),
      );
    } else {
      item = existing;
      await dao.updateItem(
        existing.copyWith(
          name: nameController.text.trim(),
          quantity: int.tryParse(quantityController.text.trim()) ?? 1,
          estimatedValueCents: valueController.text.trim().isEmpty
              ? const Value(null)
              : Value(parseGermanAmountToCents(valueController.text)),
          notes: notesController.text.trim(),
          doorWidthCm: Value(doorWidth),
          stairsNote: stairsController.text.trim(),
          disassemblyNote: disassemblyController.text.trim(),
        ),
      );
    }
    // Statuswechsel protokolliert (Transaktion inkl. Historie).
    if (status != (existing?.status ?? 'packed')) {
      await dao.setItemStatus(item.id, status);
    }
    final fresh = await dao.getItem(item.id) ?? item;
    await ref
        .read(searchDaoProvider)
        .indexEntity(
          entityType: 'box_item',
          entityId: fresh.id,
          title: fresh.name,
          body: boxItemSearchBody(fresh),
        );
  }
}

class _BoxForm extends ConsumerStatefulWidget {
  const _BoxForm({required this.box});

  final BoxRow box;

  @override
  ConsumerState<_BoxForm> createState() => _BoxFormState();
}

class _BoxFormState extends ConsumerState<_BoxForm> {
  late final TextEditingController _label;
  late final TextEditingController _room;
  late final TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    _label = TextEditingController(text: widget.box.label);
    _room = TextEditingController(text: widget.box.room);
    _notes = TextEditingController(text: widget.box.notes);
  }

  @override
  void dispose() {
    _label.dispose();
    _room.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        TextField(
          controller: _label,
          decoration: InputDecoration(labelText: l10n.boxLabelField),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _room,
          decoration: InputDecoration(labelText: l10n.boxRoomField),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _notes,
          decoration: InputDecoration(labelText: l10n.boxNotesField),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () async {
              await ref
                  .read(moveDaoProvider)
                  .updateBox(
                    widget.box.copyWith(
                      label: _label.text.trim(),
                      room: _room.text.trim(),
                      notes: _notes.text.trim(),
                    ),
                  );
              if (context.mounted) {
                showMessage(context, context.l10n.boxSavedMessage);
              }
            },
            icon: const Icon(Icons.save_outlined),
            label: Text(l10n.boxSaveButton),
          ),
        ),
      ],
    );
  }
}
