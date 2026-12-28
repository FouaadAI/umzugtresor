/// Umzug-Detail: Einstieg in Kartons, Scan, Checkliste, Kosten,
/// Etiketten und Inventar.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import 'move_list_screen.dart';

class MoveDetailScreen extends ConsumerWidget {
  const MoveDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(moveDetailProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moveDetailTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.edit,
            onPressed: () => context.go('/move/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.delete,
            onPressed: () async {
              final m = async.valueOrNull;
              if (m == null) return;
              final confirmed = await showConfirmDialog(
                context,
                title: l10n.moveDetailDeleteTitle,
                message: l10n.moveDetailDeleteMessage(m.title),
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
        emptyText: l10n.moveNotFound,
        data: (m) {
          if (m == null) {
            return Center(child: Text(l10n.moveNotFound));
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
                  '${m.targetDate != null ? l10n.moveMovingDay(formatDate(DateTime.fromMillisecondsSinceEpoch(m.targetDate!), l10n.localeName)) : l10n.moveDetailMovingDayOpen}'
                  '${m.oldAddress.isNotEmpty ? '\n${l10n.moveDetailFromAddress(m.oldAddress)}' : ''}'
                  '${m.newAddress.isNotEmpty ? '\n${l10n.moveListToAddress(m.newAddress)}' : ''}',
                ),
                isThreeLine: true,
              ),
              const Divider(),
              _Tile(
                icon: Icons.inventory_2_outlined,
                title: l10n.moveDetailBoxesTitle,
                subtitle: l10n.moveDetailBoxesSubtitle,
                onTap: () => context.go('/move/$id/boxes'),
              ),
              _Tile(
                icon: Icons.search,
                title: l10n.moveDetailFindTitle,
                subtitle: l10n.moveDetailFindSubtitle,
                onTap: () => context.go('/move/$id/find'),
              ),
              _Tile(
                icon: Icons.assignment_return_outlined,
                title: l10n.moveCasesTitle,
                subtitle: l10n.moveDetailCasesSubtitle,
                onTap: () => context.go('/move/$id/cases'),
              ),
              _Tile(
                icon: Icons.qr_code_scanner,
                title: l10n.scanTitle,
                subtitle: l10n.moveDetailScanSubtitle,
                onTap: () => context.go('/move/$id/scan'),
              ),
              _Tile(
                icon: Icons.checklist,
                title: l10n.checklistTitle,
                subtitle: l10n.moveDetailChecklistSubtitle,
                onTap: () => context.go('/move/$id/checklist'),
              ),
              _Tile(
                icon: Icons.payments_outlined,
                title: l10n.costsTitle,
                subtitle: l10n.moveDetailCostsSubtitle,
                onTap: () => context.go('/move/$id/costs'),
              ),
              _Tile(
                icon: Icons.print_outlined,
                title: l10n.labelsTitle,
                subtitle: l10n.moveDetailLabelsSubtitle,
                onTap: () => context.go('/move/$id/labels'),
              ),
              _Tile(
                icon: Icons.shield_outlined,
                title: l10n.inventoryTitle,
                subtitle: l10n.moveDetailInventorySubtitle,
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
