/// Kartonliste eines Umzugs mit QR-Vorschau und Status.
/// Paket 3: „Sofort öffnen"-Badge + Filter und Raum-Packquote.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../domain/packing_progress.dart';

final boxesProvider = StreamProvider.family<List<BoxRow>, String>((
  ref,
  moveId,
) {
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

class BoxesScreen extends ConsumerStatefulWidget {
  const BoxesScreen({super.key, required this.moveId});

  final String moveId;

  @override
  ConsumerState<BoxesScreen> createState() => _BoxesScreenState();
}

class _BoxesScreenState extends ConsumerState<BoxesScreen> {
  bool _onlyOpenFirst = false;

  @override
  Widget build(BuildContext context) {
    final boxes = ref.watch(boxesProvider(widget.moveId));
    return Scaffold(
      appBar: AppBar(title: const Text('Kartons')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final dao = ref.read(moveDaoProvider);
          final box = await dao.createBox(moveId: widget.moveId);
          // In die Suche aufnehmen
          await ref
              .read(searchDaoProvider)
              .indexEntity(
                entityType: 'box',
                entityId: box.id,
                title: 'Karton ${box.boxNumber}',
                body: '${box.label} ${box.room}',
              );
          if (context.mounted) {
            context.go('/move/${widget.moveId}/boxes/${box.id}');
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Karton'),
      ),
      body: AsyncValueView<List<BoxRow>>(
        value: boxes,
        emptyText:
            'Noch keine Kartons. Lege den ersten Karton an — '
            'die Nummer und der QR-Code werden automatisch vergeben.',
        onRetry: () => ref.invalidate(boxesProvider(widget.moveId)),
        data: (all) {
          final items = _onlyOpenFirst
              ? all.where((b) => b.openFirst).toList()
              : all;
          return Column(
            children: [
              _PackingProgressSection(boxes: all),
              SwitchListTile(
                value: _onlyOpenFirst,
                onChanged: (v) => setState(() => _onlyOpenFirst = v),
                title: const Text('Nur Sofort-öffnen-Kartons'),
                subtitle: Text(
                  _onlyOpenFirst
                      ? '${items.length} von ${all.length} Kartons'
                      : 'Kartons anzeigen, die am Ziel zuerst geöffnet werden',
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'Keine Sofort-öffnen-Kartons markiert. Die '
                            'Markierung wird im Karton gesetzt.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : ListView.builder(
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
                              title: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Karton ${box.boxNumber}'
                                      '${box.label.isNotEmpty ? ' — ${box.label}' : ''}',
                                    ),
                                  ),
                                  if (box.openFirst)
                                    const Chip(
                                      avatar: Icon(
                                        Icons.priority_high,
                                        size: 16,
                                      ),
                                      label: Text('Sofort öffnen'),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                ],
                              ),
                              subtitle: Text(
                                '${box.room.isNotEmpty ? 'Ziel: ${box.room} · ' : ''}'
                                '${boxStatusLabel(box.status)}',
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.go(
                                '/move/${widget.moveId}/boxes/${box.id}',
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Raum-Packquote: je Zielraum gepackte/versiegelte Kartons von gesamt
/// mit Prozentbalken (reine Berechnung in domain/packing_progress.dart).
class _PackingProgressSection extends StatelessWidget {
  const _PackingProgressSection({required this.boxes});

  final List<BoxRow> boxes;

  @override
  Widget build(BuildContext context) {
    if (boxes.isEmpty) return const SizedBox.shrink();
    final progress = computeRoomPackingProgress([
      for (final b in boxes) PackingBoxInput(room: b.room, status: b.status),
    ]);
    return ExpansionTile(
      title: const Text('Packquote je Zielraum'),
      subtitle: Text(
        '${progress.fold<int>(0, (s, r) => s + r.packed)} von '
        '${progress.fold<int>(0, (s, r) => s + r.total)} Kartons gepackt',
      ),
      children: [
        for (final room in progress)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(room.room)),
                    Text(
                      '${room.packed}/${room.total} · '
                      '${room.percent.toStringAsFixed(0)} %',
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                LinearProgressIndicator(value: room.fraction),
              ],
            ),
          ),
      ],
    );
  }
}
