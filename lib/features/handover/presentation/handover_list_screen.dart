/// Liste aller Übergaben mit Status (offen/unterschrieben).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';

final handoversProvider = StreamProvider<List<HandoverRow>>((ref) {
  return ref.watch(handoverDaoProvider).watchHandovers();
});

class HandoverListScreen extends ConsumerWidget {
  const HandoverListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final handovers = ref.watch(handoversProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Übergaben'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home_work_outlined),
            tooltip: 'Wohnungs-Presets',
            onPressed: () => context.go('/handover/presets'),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Suche',
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/handover/new'),
        icon: const Icon(Icons.add),
        label: const Text('Übergabe'),
      ),
      body: AsyncValueView<List<HandoverRow>>(
        value: handovers,
        emptyText: 'Noch keine Übergabe.\n'
            'Lege deine erste Übergabe an — Räume, Zähler und Schlüssel '
            'werden Schritt für Schritt erfasst.',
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
                      ? '(ohne Adresse)'
                      : h.propertyAddress,
                ),
                subtitle: Text(
                  '${h.type == 'move_in' ? 'Einzug' : 'Auszug'} · '
                  '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(h.handoverDate))} · '
                  '${signed ? 'unterschrieben' : 'offen'}',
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
