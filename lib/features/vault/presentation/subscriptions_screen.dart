/// Abo- & Vertragsübersicht mit Monats-/Jahres-Hochrechnung und
/// Kündigungsfristen (kündigen bis = Verlängerungsdatum − Frist).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../domain/subscription_projection.dart';

final subscriptionsProvider = StreamProvider<List<SubscriptionRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchSubscriptions();
});

class SubscriptionsScreen extends ConsumerWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subs = ref.watch(subscriptionsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Abos & Verträge')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/vault/subs/new'),
        icon: const Icon(Icons.add),
        label: const Text('Abo'),
      ),
      body: AsyncValueView<List<SubscriptionRow>>(
        value: subs,
        emptyText: 'Keine Abos oder Verträge erfasst.\nTrage deine '
            'laufenden Verträge ein, um Monats- und Jahreskosten sowie '
            'Kündigungsfristen im Blick zu behalten.',
        onRetry: () => ref.invalidate(subscriptionsProvider),
        data: (items) {
          final monthlyTotal = items.fold<int>(
            0,
            (sum, s) => sum + monthlyCostCents(
              amountCents: s.amountCents,
              billingCycle: s.billingCycle,
            ),
          );
          return Column(
            children: [
              Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  leading: const Icon(Icons.calculate_outlined),
                  title: const Text('Monatsbelastung aller Abos'),
                  subtitle: Text(
                    'pro Jahr: ${formatCentsDeWithCurrency(monthlyTotal * 12)}',
                  ),
                  trailing: Text(
                    formatCentsDeWithCurrency(monthlyTotal),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final s = items[index];
                    final monthly = monthlyCostCents(
                      amountCents: s.amountCents,
                      billingCycle: s.billingCycle,
                    );
                    final deadline = s.nextRenewalDate != null &&
                            s.noticePeriodDays != null
                        ? noticeDeadline(
                            contractEnd: DateTime.fromMillisecondsSinceEpoch(
                                s.nextRenewalDate!),
                            noticePeriodDays: s.noticePeriodDays!,
                            noticePeriodUnit: s.noticePeriodUnit,
                          )
                        : null;
                    final overdueDeadline = deadline != null &&
                        isOverdue(DateTime.now(), deadline);
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.subscriptions_outlined),
                        title: Text(s.title),
                        subtitle: Text(
                          '${s.provider.isNotEmpty ? '${s.provider} · ' : ''}'
                          '${formatCentsDeWithCurrency(s.amountCents)} '
                          '${billingCycleLabel(s.billingCycle)} '
                          '(≈ ${formatCentsDeWithCurrency(monthly)}/Monat)'
                          '${s.nextRenewalDate != null ? '\nVerlängerung: ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(s.nextRenewalDate!))}' : ''}'
                          '${deadline != null ? '\nKündigen bis: ${formatDateLabel(deadline)}${overdueDeadline ? ' — Frist verstrichen!' : ''}' : ''}',
                        ),
                        isThreeLine: s.nextRenewalDate != null,
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.go('/vault/subs/${s.id}'),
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
