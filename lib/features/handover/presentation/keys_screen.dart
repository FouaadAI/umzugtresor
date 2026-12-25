/// Schlüsselverzeichnis einer Übergabe.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/database/seed.dart';
import 'handover_detail_screen.dart';

final keysProvider =
    StreamProvider.family<List<KeyInventoryRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchKeys(handoverId);
});

class KeysScreen extends ConsumerWidget {
  const KeysScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final keys = ref.watch(keysProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Schlüsselverzeichnis')),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showKeyDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Schlüssel'),
            ),
      body: AsyncValueView<List<KeyInventoryRow>>(
        value: keys,
        emptyText: 'Noch keine Schlüssel erfasst.',
        onRetry: () => ref.invalidate(keysProvider(handoverId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final k = items[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text('${k.keyType} × ${k.quantity}'),
                subtitle: Text(
                  '${k.label.isNotEmpty ? k.label : 'ohne Beschriftung'} · '
                  '${k.handedOver ? 'übergeben' : 'nicht übergeben'}',
                ),
                trailing: locked
                    ? Icon(k.handedOver
                        ? Icons.check_circle_outline
                        : Icons.cancel_outlined)
                    : Switch(
                        value: k.handedOver,
                        onChanged: (v) async {
                          await ref
                              .read(handoverDaoProvider)
                              .updateKey(k.copyWith(handedOver: v));
                        },
                      ),
                onLongPress: locked
                    ? null
                    : () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: 'Schlüsseleintrag löschen?',
                          message:
                              'Der Eintrag „${k.keyType}“ wird gelöscht.',
                        );
                        if (confirmed) {
                          await ref.read(handoverDaoProvider).deleteKey(k.id);
                        }
                      },
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _showKeyDialog(BuildContext context, WidgetRef ref) async {
    var keyType = keyTypeSuggestions.first;
    final quantityController = TextEditingController(text: '1');
    final labelController = TextEditingController();
    var handedOver = true;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Schlüssel hinzufügen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: keyType,
                  decoration: const InputDecoration(labelText: 'Schlüsseltyp'),
                  items: [
                    for (final t in keyTypeSuggestions)
                      DropdownMenuItem(value: t, child: Text(t)),
                  ],
                  onChanged: (v) => setState(() => keyType = v ?? keyType),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Anzahl'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: labelController,
                  decoration:
                      const InputDecoration(labelText: 'Beschriftung'),
                ),
                SwitchListTile(
                  value: handedOver,
                  onChanged: (v) => setState(() => handedOver = v),
                  title: const Text('Übergeben'),
                  contentPadding: EdgeInsets.zero,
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
      ),
    );
    if (saved != true) return;
    final quantity = int.tryParse(quantityController.text.trim()) ?? 1;
    await ref.read(handoverDaoProvider).addKey(
          handoverId: handoverId,
          keyType: keyType,
          quantity: quantity < 1 ? 1 : quantity,
          label: labelController.text.trim(),
          handedOver: handedOver,
        );
  }
}
