/// Kartonliste eines Umzugs mit QR-Vorschau und Status.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';

final boxesProvider =
    StreamProvider.family<List<BoxRow>, String>((ref, moveId) {
  return ref.watch(moveDaoProvider).watchBoxes(moveId);
});

String boxStatusLabel(String status) {
  switch (status) {
    case 'sealed':
      return 'verschlossen';
    case 'transit':
      return 'im Transport';
    case 'unpacked':
      return 'ausgepackt';
    default:
      return 'wird gepackt';
  }
}

class BoxesScreen extends ConsumerWidget {
  const BoxesScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boxes = ref.watch(boxesProvider(moveId));
    return Scaffold(
      appBar: AppBar(title: const Text('Kartons')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final dao = ref.read(moveDaoProvider);
          final box = await dao.createBox(moveId: moveId);
          // In die Suche aufnehmen
          await ref.read(searchDaoProvider).indexEntity(
                entityType: 'box',
                entityId: box.id,
                title: 'Karton ${box.boxNumber}',
                body: '${box.label} ${box.room}',
              );
          if (context.mounted) {
            context.go('/move/$moveId/boxes/${box.id}');
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Karton'),
      ),
      body: AsyncValueView<List<BoxRow>>(
        value: boxes,
        emptyText: 'Noch keine Kartons. Lege den ersten Karton an — '
            'die Nummer und der QR-Code werden automatisch vergeben.',
        onRetry: () => ref.invalidate(boxesProvider(moveId)),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final box = items[index];
            return Card(
              child: ListTile(
                leading: QrImageView(
                  data: box.qrPayload,
                  version: QrVersions.auto,
                  size: 44,
                ),
                title: Text(
                  'Karton ${box.boxNumber}'
                  '${box.label.isNotEmpty ? ' — ${box.label}' : ''}',
                ),
                subtitle: Text(
                  '${box.room.isNotEmpty ? 'Ziel: ${box.room} · ' : ''}'
                  '${boxStatusLabel(box.status)}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    context.go('/move/$moveId/boxes/${box.id}'),
              ),
            );
          },
        ),
      ),
    );
  }
}
