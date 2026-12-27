/// Karton-Detail: Stammdaten, großer QR-Code, Gegenstände mit
/// Schätzwerten, Statuswechsel und Löschen.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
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

String itemStatusLabel(String status) {
  switch (status) {
    case 'unpacked':
      return 'ausgepackt';
    case 'damaged':
      return 'beschädigt';
    case 'missing':
      return 'fehlt';
    default:
      return 'gepackt';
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

String _historyTimeLabel(int millis) {
  final d = DateTime.fromMillisecondsSinceEpoch(millis);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}.${two(d.month)}.${d.year} ${two(d.hour)}:${two(d.minute)}';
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
  final String Function(String status) labelFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(
      statusHistoryProvider((entityType: entityType, entityId: entityId)),
    );
    return history.when(
      data: (entries) => entries.isEmpty
          ? const ListTile(
              title: Text('Noch keine Statusänderungen protokolliert.'),
            )
          : Column(
              children: [
                for (final e in entries)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.history, size: 20),
                    title: Text(
                      '${e.fromStatus == null ? '—' : labelFor(e.fromStatus!)}'
                      ' → ${labelFor(e.toStatus)}',
                    ),
                    subtitle: Text(
                      '${_historyTimeLabel(e.createdAt)}'
                      '${e.note.isNotEmpty ? ' · ${e.note}' : ''}',
                    ),
                  ),
              ],
            ),
      loading: () => const ListTile(title: Text('Verlauf wird geladen …')),
      error: (e, _) =>
          const ListTile(title: Text('Verlauf konnte nicht geladen werden.')),
    );
  }
}

class BoxDetailScreen extends ConsumerWidget {
  const BoxDetailScreen({super.key, required this.moveId, required this.boxId});

  final String moveId;
  final String boxId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boxes = ref.watch(boxesProvider(moveId));
    final box = boxes.valueOrNull?.where((b) => b.id == boxId).firstOrNull;
    final items = ref.watch(boxItemsProvider(boxId));
    return Scaffold(
      appBar: AppBar(
        title: Text(box != null ? 'Karton ${box.boxNumber}' : 'Karton'),
        actions: [
          if (box != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Karton löschen',
              onPressed: () async {
                final count = items.valueOrNull?.length ?? 0;
                final confirmed = await showConfirmDialog(
                  context,
                  title: 'Karton ${box.boxNumber} löschen?',
                  message:
                      'Der Karton wird mit $count Gegenstand/Gegenständen '
                      'endgültig gelöscht. Die Kartonnummer wird nicht '
                      'wiederverwendet.',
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
          ? const Center(child: Text('Karton nicht gefunden.'))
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
                  title: const Text('Sofort öffnen'),
                  subtitle: const Text(
                    'Dieser Karton wird am Ziel zuerst gebraucht '
                    '(Badge in der Kartonliste).',
                  ),
                ),
                const SectionHeader('Status'),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'packing', label: Text('Packen')),
                    ButtonSegment(value: 'sealed', label: Text('Zu')),
                    ButtonSegment(value: 'transit', label: Text('Transport')),
                    ButtonSegment(value: 'unpacked', label: Text('Ausgepackt')),
                  ],
                  selected: {box.status},
                  onSelectionChanged: (s) async {
                    await ref
                        .read(moveDaoProvider)
                        .setBoxStatus(box.id, s.first);
                  },
                ),
                ExpansionTile(
                  title: const Text('Statusverlauf des Kartons'),
                  children: [
                    StatusHistoryView(
                      entityType: 'box',
                      entityId: box.id,
                      labelFor: boxStatusLabel,
                    ),
                  ],
                ),
                const SectionHeader('Gegenstände'),
                AsyncValueView<List<BoxItemRow>>(
                  value: items,
                  emptyText: 'Noch keine Gegenstände in diesem Karton.',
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
                              'Menge: ${item.quantity}'
                              ' · Status: ${itemStatusLabel(item.status)}'
                              '${item.estimatedValueCents != null ? ' · Schätzwert: ${formatCentsDeWithCurrency(item.estimatedValueCents!)}' : ''}'
                              '${item.notes.isNotEmpty ? '\n${item.notes}' : ''}'
                              '${item.doorWidthCm != null ? '\nTürbreite: ${item.doorWidthCm} cm' : ''}'
                              '${item.stairsNote.isNotEmpty ? '\nTreppenhaus/Zugang: ${item.stairsNote}' : ''}'
                              '${item.disassemblyNote.isNotEmpty ? '\nDemontage: ${item.disassemblyNote}' : ''}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.history),
                                  tooltip: 'Statusverlauf',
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
                                  tooltip: 'Gegenstand bearbeiten',
                                  onPressed: () =>
                                      _editItem(context, ref, item),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: 'Gegenstand löschen',
                                  onPressed: () async {
                                    final confirmed = await showConfirmDialog(
                                      context,
                                      title: 'Gegenstand löschen?',
                                      message:
                                          '„${item.name}“ wird aus dem Karton entfernt.',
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
                          title: const Text('Summe Schätzwerte'),
                          trailing: Text(
                            formatCentsDeWithCurrency(total),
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
                  label: const Text('Gegenstand hinzufügen'),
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
            existing == null
                ? 'Gegenstand hinzufügen'
                : 'Gegenstand bearbeiten',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Name *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Menge'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: valueController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Schätzwert (optional)',
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(labelText: 'Notiz'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: [
                    for (final s in itemStatusValues)
                      DropdownMenuItem(
                        value: s,
                        child: Text(itemStatusLabel(s)),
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
                  decoration: const InputDecoration(
                    labelText: 'Türbreite (cm, optional)',
                    suffixText: 'cm',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stairsController,
                  decoration: const InputDecoration(
                    labelText: 'Treppenhaus / Zugang (optional)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: disassemblyController,
                  decoration: const InputDecoration(
                    labelText: 'Demontage (optional)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(existing == null ? 'Hinzufügen' : 'Speichern'),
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
    return Column(
      children: [
        TextField(
          controller: _label,
          decoration: const InputDecoration(labelText: 'Label'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _room,
          decoration: const InputDecoration(labelText: 'Zielraum'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _notes,
          decoration: const InputDecoration(labelText: 'Notizen'),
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
                showMessage(context, 'Karton gespeichert.');
              }
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Karton speichern'),
          ),
        ),
      ],
    );
  }
}
