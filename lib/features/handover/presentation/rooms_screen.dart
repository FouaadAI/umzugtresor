/// Räume einer Übergabe: Standardräume sind vorgesät, eigene Räume können
/// ergänzt werden. Zustand je Raum: in Ordnung / Mängel / nicht geprüft.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import 'handover_detail_screen.dart';

final roomsProvider =
    StreamProvider.family<List<HandoverRoomRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchRooms(handoverId);
});

String roomConditionLabel(String condition) {
  switch (condition) {
    case 'ok':
      return 'in Ordnung';
    case 'defect':
      return 'Mängel';
    default:
      return 'nicht geprüft';
  }
}

IconData roomConditionIcon(String condition) {
  switch (condition) {
    case 'ok':
      return Icons.check_circle_outline;
    case 'defect':
      return Icons.warning_amber_outlined;
    default:
      return Icons.help_outline;
  }
}

class RoomsScreen extends ConsumerWidget {
  const RoomsScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rooms = ref.watch(roomsProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Räume & Mängel')),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _addRoom(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Raum'),
            ),
      body: AsyncValueView<List<HandoverRoomRow>>(
        value: rooms,
        emptyText: 'Keine Räume vorhanden.',
        onRetry: () => ref.invalidate(roomsProvider(handoverId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final room = items[index];
            return Card(
              child: ListTile(
                leading: Icon(roomConditionIcon(room.condition)),
                title: Text(room.name),
                subtitle: Text(
                  'Zustand: ${roomConditionLabel(room.condition)}'
                  '${room.notes.isNotEmpty ? '\n${room.notes}' : ''}',
                ),
                isThreeLine: room.notes.isNotEmpty,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go(
                  '/handover/$handoverId/rooms/${room.id}',
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _addRoom(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final handover = ref.read(handoverDetailProvider(handoverId)).valueOrNull;
    if (handover == null) return;
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Raum hinzufügen'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Raumname'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Hinzufügen'),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;
    await ref
        .read(handoverDaoProvider)
        .addRoom(handover: handover, name: name);
  }
}
