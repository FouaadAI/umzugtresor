/// Startbildschirm: aktiver Umzug mit Checklisten-Fortschritt, die
/// nächsten drei Fristen aus allen Modulen, letzte Übergabe und eine
/// Backup-Erinnerung, wenn noch nie oder seit über 30 Tagen kein Backup
/// erstellt wurde. Alles lokal, keine Netzabfragen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/settings_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../handover/presentation/handover_list_screen.dart';
import '../../move/presentation/move_list_screen.dart';
import '../../../core/utils/user_error.dart';

class _Deadline {
  const _Deadline(this.title, this.date, this.route);
  final String title;
  final DateTime date;
  final String route;
}

/// Die nächsten Fristen aus Checkliste, Dokumenten und Abos.
final upcomingDeadlinesProvider =
    FutureProvider<List<_Deadline>>((ref) async {
  final moveDao = ref.watch(moveDaoProvider);
  final vaultDao = ref.watch(vaultDaoProvider);
  final result = <_Deadline>[];

  final moves = await moveDao.watchMoves().first;
  for (final move in moves) {
    if (move.status == 'done' || move.status == 'archived') continue;
    final items = await moveDao.watchChecklist(move.id).first;
    for (final item in items) {
      if (item.isDone) continue;
      final due = moveDao.checklistDueDate(item, move);
      if (due != null) {
        result.add(_Deadline(
            item.title, due, '/move/${move.id}/checklist'));
      }
    }
  }

  final docs = await vaultDao.watchDocuments().first;
  for (final doc in docs) {
    if (doc.contractEndDate == null || doc.noticePeriodDays == null) continue;
    final end =
        DateTime.fromMillisecondsSinceEpoch(doc.contractEndDate!);
    result.add(_Deadline(
      'Kündigen: ${doc.title}',
      noticeDeadline(contractEnd: end, noticePeriodDays: doc.noticePeriodDays!),
      '/vault/doc/${doc.id}',
    ));
  }

  final subs = await vaultDao.activeSubscriptions();
  for (final sub in subs) {
    if (sub.nextRenewalDate == null || sub.noticePeriodDays == null) continue;
    final end =
        DateTime.fromMillisecondsSinceEpoch(sub.nextRenewalDate!);
    result.add(_Deadline(
      'Kündigen: ${sub.title}',
      noticeDeadline(contractEnd: end, noticePeriodDays: sub.noticePeriodDays!),
      '/vault/subs/${sub.id}',
    ));
  }

  result.sort((a, b) => a.date.compareTo(b.date));
  return result;
});

final lastBackupProvider = FutureProvider<int?>((ref) async {
  return ref.watch(settingsDaoProvider).getInt(SettingKeys.lastBackupAt);
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moves = ref.watch(movesProvider);
    final handovers = ref.watch(handoversProvider);
    final deadlines = ref.watch(upcomingDeadlinesProvider);
    final lastBackup = ref.watch(lastBackupProvider);
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text('UmzugTresor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Suche',
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Alles auf diesem Gerät — ohne Konto, ohne Netz.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          if (lastBackup.hasValue &&
              (lastBackup.valueOrNull == null ||
                  now.difference(DateTime.fromMillisecondsSinceEpoch(
                          lastBackup.valueOrNull!)) >
                      const Duration(days: 30)))
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: Text(lastBackup.valueOrNull == null
                    ? 'Noch kein Backup erstellt'
                    : 'Letztes Backup ist über 30 Tage alt'),
                subtitle: const Text(
                  'Ohne Backup sind deine Daten bei Geräteverlust weg. '
                  'Erstelle ein verschlüsseltes .utvault-Backup.',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/backup'),
              ),
            ),
          const SectionHeader('Aktiver Umzug'),
          moves.when(
            data: (list) {
              final active = list
                  .where((m) => m.status != 'done' && m.status != 'archived')
                  .toList();
              if (active.isEmpty) {
                return ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: const Text('Kein aktiver Umzug'),
                  subtitle: const Text('Lege einen Umzug an, um Kartons und '
                      'die Checkliste zu nutzen.'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/move'),
                );
              }
              final move = active.first;
              return _ActiveMoveCard(move: move);
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => ListTile(title: Text(errorWithDetail(e, 'Fehler'))),
          ),
          const SectionHeader('Nächste Fristen'),
          deadlines.when(
            data: (list) {
              final next = list.take(3).toList();
              if (next.isEmpty) {
                return const ListTile(
                  title: Text('Keine Fristen vorhanden.'),
                );
              }
              return Column(
                children: [
                  for (final d in next)
                    ListTile(
                      leading: Icon(
                        isOverdue(now, d.date)
                            ? Icons.warning_amber
                            : Icons.event_outlined,
                        color: isOverdue(now, d.date)
                            ? Theme.of(context).colorScheme.error
                            : null,
                      ),
                      title: Text(d.title),
                      subtitle: Text(
                          '${formatDateLabel(d.date)} · ${deadlineLabel(now, d.date)}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go(d.route),
                    ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => ListTile(title: Text(errorWithDetail(e, 'Fehler'))),
          ),
          const SectionHeader('Letzte Übergabe'),
          handovers.when(
            data: (list) {
              if (list.isEmpty) {
                return ListTile(
                  leading: const Icon(Icons.key_outlined),
                  title: const Text('Noch keine Übergabe'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/handover'),
                );
              }
              final h = list.first;
              final date =
                  DateTime.fromMillisecondsSinceEpoch(h.handoverDate);
              return ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text(
                    '${h.type == 'move_in' ? 'Einzug' : 'Auszug'} · ${h.propertyAddress}'),
                subtitle: Text(
                    '${formatDateLabel(date)}${h.signedAt != null ? ' · unterschrieben' : ''}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/handover/${h.id}'),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => ListTile(title: Text(errorWithDetail(e, 'Fehler'))),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.lock_outlined),
              title: Text('Tresor & Fristen'),
              subtitle: Text(
                  'Dokumente, Abos mit Kosten-Hochrechnung und die Notfallkarte '
                  'findest du im Tresor-Tab.'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveMoveCard extends ConsumerWidget {
  const _ActiveMoveCard({required this.move});
  final MoveRow move;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dao = ref.watch(moveDaoProvider);
    return FutureBuilder(
      future: dao.watchChecklist(move.id).first,
      builder: (context, snapshot) {
        final items = snapshot.data ?? const [];
        final done = items.where((i) => i.isDone).length;
        final target = move.targetDate == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(move.targetDate!);
        return Card(
          child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(move.title),
            subtitle: Text(
              '${target != null ? 'Umzugstag: ${formatDateLabel(target)}\n' : ''}'
              'Checkliste: $done von ${items.length} erledigt',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/move/${move.id}'),
          ),
        );
      },
    );
  }
}
