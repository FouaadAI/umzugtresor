/// Karton-Detail: Stammdaten, großer QR-Code, Gegenstände mit
/// Schätzwerten, Statuswechsel und Löschen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import 'boxes_screen.dart';

final boxItemsProvider =
    StreamProvider.family<List<BoxItemRow>, String>((ref, boxId) {
  return ref.watch(moveDaoProvider).watchItems(boxId);
});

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
                await ref.read(searchDaoProvider).removeEntity(
                      entityType: 'box',
                      entityId: boxId,
                    );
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
                        .updateBox(box.copyWith(status: s.first));
                  },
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
                              '${item.estimatedValueCents != null ? ' · Schätzwert: ${formatCentsDeWithCurrency(item.estimatedValueCents!)}' : ''}'
                              '${item.notes.isNotEmpty ? '\n${item.notes}' : ''}',
                            ),
                            trailing: IconButton(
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
                                }
                              },
                            ),
                          ),
                        ListTile(
                          title: const Text('Summe Schätzwerte'),
                          trailing: Text(
                            formatCentsDeWithCurrency(total),
                            style:
                                Theme.of(context).textTheme.titleMedium,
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

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    final quantityController = TextEditingController(text: '1');
    final valueController = TextEditingController();
    final notesController = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Gegenstand hinzufügen'),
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
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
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
            child: const Text('Hinzufügen'),
          ),
        ],
      ),
    );
    if (saved != true || nameController.text.trim().isEmpty) return;
    final item = await ref.read(moveDaoProvider).addItem(
          boxId: boxId,
          name: nameController.text.trim(),
          quantity: int.tryParse(quantityController.text.trim()) ?? 1,
          estimatedValueCents: valueController.text.trim().isEmpty
              ? null
              : parseGermanAmountToCents(valueController.text),
          notes: notesController.text.trim(),
        );
    await ref.read(searchDaoProvider).indexEntity(
          entityType: 'box_item',
          entityId: item.id,
          title: item.name,
          body: item.notes,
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
              await ref.read(moveDaoProvider).updateBox(widget.box.copyWith(
                    label: _label.text.trim(),
                    room: _room.text.trim(),
                    notes: _notes.text.trim(),
                  ));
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
