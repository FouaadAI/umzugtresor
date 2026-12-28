/// Liste aller Umzüge.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';

final movesProvider = StreamProvider<List<MoveRow>>((ref) {
  return ref.watch(moveDaoProvider).watchMoves();
});

final moveDetailProvider = StreamProvider.family<MoveRow?, String>((ref, id) {
  return ref
      .watch(moveDaoProvider)
      .watchMoves()
      .map((list) => list.where((m) => m.id == id).firstOrNull);
});

class MoveListScreen extends ConsumerWidget {
  const MoveListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final moves = ref.watch(movesProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moveListTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: l10n.search,
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/move/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.moveListAddLabel),
      ),
      body: AsyncValueView<List<MoveRow>>(
        value: moves,
        emptyText: l10n.moveListEmpty,
        onRetry: () => ref.invalidate(movesProvider),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final m = items[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.local_shipping_outlined),
                title: Text(m.title),
                subtitle: Text(
                  '${m.targetDate != null ? l10n.moveMovingDay(formatDate(DateTime.fromMillisecondsSinceEpoch(m.targetDate!), l10n.localeName)) : l10n.moveMovingDayOpen}'
                  '${m.newAddress.isNotEmpty ? '\n${l10n.moveListToAddress(m.newAddress)}' : ''}',
                ),
                isThreeLine: m.newAddress.isNotEmpty,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/move/${m.id}'),
              ),
            );
          },
        ),
      ),
    );
  }
}
