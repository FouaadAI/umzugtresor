/// Liste aller Übergaben mit Status (offen/unterschrieben).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';

final handoversProvider = StreamProvider<List<HandoverRow>>((ref) {
  return ref.watch(handoverDaoProvider).watchHandovers();
});

class HandoverListScreen extends ConsumerWidget {
  const HandoverListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final handovers = ref.watch(handoversProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.handoverListTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.home_work_outlined),
            tooltip: l10n.handoverPresetsTitle,
            onPressed: () => context.go('/handover/presets'),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: l10n.search,
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/handover/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.handoverNew),
      ),
      body: AsyncValueView<List<HandoverRow>>(
        value: handovers,
        emptyText: l10n.handoverListEmpty,
        onRetry: () => ref.invalidate(handoversProvider),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final h = items[index];
            final signed = h.signedAt != null;
            return Card(
              child: ListTile(
                leading: Icon(
                  h.type == 'move_in' ? Icons.login : Icons.logout,
                ),
                title: Text(
                  h.propertyAddress.isEmpty
                      ? l10n.handoverNoAddress
                      : h.propertyAddress,
                ),
                subtitle: Text(
                  '${h.type == 'move_in' ? l10n.handoverMoveIn : l10n.handoverMoveOut} · '
                  '${formatDate(DateTime.fromMillisecondsSinceEpoch(h.handoverDate), l10n.localeName)} · '
                  '${signed ? l10n.handoverSignedStatus : l10n.handoverOpenStatus}',
                ),
                trailing: Icon(
                  signed ? Icons.lock : Icons.edit_outlined,
                  color: signed
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                onTap: () => context.go('/handover/${h.id}'),
              ),
            );
          },
        ),
      ),
    );
  }
}
