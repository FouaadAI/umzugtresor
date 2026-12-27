/// Umzug-Detail: Einstieg in Kartons, Scan, Checkliste, Kosten,
/// Etiketten und Inventar.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import 'move_list_screen.dart';

class MoveDetailScreen extends ConsumerWidget {
  const MoveDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(moveDetailProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Umzug'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Bearbeiten',
            onPressed: () => context.go('/move/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Löschen',
            onPressed: () async {
              final m = async.valueOrNull;
              if (m == null) return;
              final confirmed = await showConfirmDialog(
                context,
                title: 'Umzug löschen?',
                message:
                    'Der Umzug „${m.title}“ wird mit allen Kartons, '
                    'Gegenständen, Checklistenpunkten und Kosten endgültig '
                    'gelöscht.',
              );
              if (!confirmed) return;
              await ref.read(moveDaoProvider).deleteMove(id);
              if (context.mounted) context.go('/move');
            },
          ),
        ],
      ),
      body: AsyncValueView<MoveRow?>(
        value: async,
        emptyText: 'Umzug nicht gefunden.',
        data: (m) {
          if (m == null) {
            return const Center(child: Text('Umzug nicht gefunden.'));
          }
          return ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.local_shipping_outlined),
                title: Text(
                  m.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  '${m.targetDate != null ? 'Umzugstag: ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(m.targetDate!))}' : 'Umzugstag offen'}'
                  '${m.oldAddress.isNotEmpty ? '\nVon: ${m.oldAddress}' : ''}'
                  '${m.newAddress.isNotEmpty ? '\nNach: ${m.newAddress}' : ''}',
                ),
                isThreeLine: true,
              ),
              const Divider(),
              _Tile(
                icon: Icons.inventory_2_outlined,
                title: 'Kartons',
                subtitle:
                    'Kartons anlegen, Gegenstände erfassen, Status pflegen',
                onTap: () => context.go('/move/$id/boxes'),
              ),
              _Tile(
                icon: Icons.search,
                title: 'Wo ist …?',
                subtitle:
                    'Gegenstand suchen — Standort, Zielraum und Status auf einen Blick',
                onTap: () => context.go('/move/$id/find'),
              ),
              _Tile(
                icon: Icons.assignment_return_outlined,
                title: 'Retouren & Schäden',
                subtitle:
                    'Vorgänge mit Fotos, Status und Kaufbeleg aus dem Tresor',
                onTap: () => context.go('/move/$id/cases'),
              ),
              _Tile(
                icon: Icons.qr_code_scanner,
                title: 'QR-Code scannen',
                subtitle:
                    'Etikett scannen — der Karton öffnet sich direkt (offline)',
                onTap: () => context.go('/move/$id/scan'),
              ),
              _Tile(
                icon: Icons.checklist,
                title: 'Checkliste',
                subtitle: 'Deutsche Umzugscheckliste mit Fristen zum Umzugstag',
                onTap: () => context.go('/move/$id/checklist'),
              ),
              _Tile(
                icon: Icons.payments_outlined,
                title: 'Kosten & Budget',
                subtitle:
                    'Umzugskosten mit Budget-Fortschrittsbalken und Belegen',
                onTap: () => context.go('/move/$id/costs'),
              ),
              _Tile(
                icon: Icons.print_outlined,
                title: 'QR-Etikettenbogen',
                subtitle: 'A4-Bogen mit Schneidemarkierungen als PDF',
                onTap: () => context.go('/move/$id/labels'),
              ),
              _Tile(
                icon: Icons.shield_outlined,
                title: 'Versicherungsinventar',
                subtitle: 'Inventar mit Schätzwerten als PDF exportieren',
                onTap: () => context.go('/move/$id/inventory'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
