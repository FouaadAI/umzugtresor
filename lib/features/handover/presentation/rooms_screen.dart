/// Räume einer Übergabe: Standardräume sind vorgesät, eigene Räume können
/// ergänzt werden. Zustand je Raum: in Ordnung / Mängel / nicht geprüft.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'handover_detail_screen.dart';

final roomsProvider =
    StreamProvider.family<List<HandoverRoomRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchRooms(handoverId);
});

String roomConditionLabel(AppLocalizations l10n, String condition) {
  switch (condition) {
    case 'ok':
      return l10n.roomsConditionOk;
    case 'defect':
      return l10n.roomsConditionDefect;
    default:
      return l10n.roomsConditionUninspected;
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
    final l10n = context.l10n;
    final rooms = ref.watch(roomsProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.roomsTitle)),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _addRoom(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.roomsAdd),
            ),
      body: AsyncValueView<List<HandoverRoomRow>>(
        value: rooms,
        emptyText: l10n.roomsEmpty,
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
                  '${l10n.roomsConditionLine(roomConditionLabel(l10n, room.condition))}'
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
        title: Text(context.l10n.roomsAddTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: context.l10n.roomsNameLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(controller.text.trim()),
            child: Text(context.l10n.add),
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
