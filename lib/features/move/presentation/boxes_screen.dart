/// Kartonliste eines Umzugs mit QR-Vorschau und Status.
/// Paket 3: „Sofort öffnen"-Badge + Filter und Raum-Packquote.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/packing_progress.dart';

final boxesProvider = StreamProvider.family<List<BoxRow>, String>((
  ref,
  moveId,
) {
  return ref.watch(moveDaoProvider).watchBoxes(moveId);
});

String boxStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'sealed':
      return l10n.boxStatusSealed;
    case 'transit':
      return l10n.boxStatusTransit;
    case 'unpacked':
      return l10n.boxStatusUnpacked;
    default:
      return l10n.boxStatusPacking;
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
    final l10n = context.l10n;
    final boxes = ref.watch(boxesProvider(widget.moveId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.boxesTitle)),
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
                title: l10n.boxNumberTitle(box.boxNumber),
                body: '${box.label} ${box.room}',
              );
          if (context.mounted) {
            context.go('/move/${widget.moveId}/boxes/${box.id}');
          }
        },
        icon: const Icon(Icons.add),
        label: Text(l10n.boxesAddLabel),
      ),
      body: AsyncValueView<List<BoxRow>>(
        value: boxes,
        emptyText: l10n.boxesEmpty,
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
                title: Text(l10n.boxesOnlyOpenFirst),
                subtitle: Text(
                  _onlyOpenFirst
                      ? l10n.boxesOpenFirstCount(items.length, all.length)
                      : l10n.boxesOpenFirstHint,
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            l10n.boxesNoOpenFirst,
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
                                      '${l10n.boxNumberTitle(box.boxNumber)}'
                                      '${box.label.isNotEmpty ? ' — ${box.label}' : ''}',
                                    ),
                                  ),
                                  if (box.openFirst)
                                    Chip(
                                      avatar: const Icon(
                                        Icons.priority_high,
                                        size: 16,
                                      ),
                                      label: Text(l10n.boxOpenFirst),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                ],
                              ),
                              subtitle: Text(
                                '${box.room.isNotEmpty ? '${l10n.boxTargetPrefix(box.room)} · ' : ''}'
                                '${boxStatusLabel(l10n, box.status)}',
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
    final l10n = context.l10n;
    final progress = computeRoomPackingProgress([
      for (final b in boxes) PackingBoxInput(room: b.room, status: b.status),
    ]);
    return ExpansionTile(
      title: Text(l10n.boxesPackingProgressTitle),
      subtitle: Text(
        l10n.boxesPackingProgressSubtitle(
          progress.fold<int>(0, (s, r) => s + r.packed),
          progress.fold<int>(0, (s, r) => s + r.total),
        ),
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
