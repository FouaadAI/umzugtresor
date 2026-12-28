/// Abo- & Vertragsübersicht mit Monats-/Jahres-Hochrechnung und
/// Kündigungsfristen (kündigen bis = Verlängerungsdatum − Frist).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/subscription_projection.dart';

final subscriptionsProvider = StreamProvider<List<SubscriptionRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchSubscriptions();
});

/// Lokalisierte Bezeichnung des Abrechnungszyklus (Anzeige zu
/// [billingCycleLabel] aus der Domain-Schicht, §10.20).
String billingCycleLabelLocalized(AppLocalizations l10n, String billingCycle) {
  switch (billingCycle) {
    case 'weekly':
      return l10n.subCycleWeekly;
    case 'monthly':
      return l10n.subCycleMonthly;
    case 'quarterly':
      return l10n.subCycleQuarterly;
    case 'halfyearly':
      return l10n.subCycleHalfyearly;
    case 'yearly':
      return l10n.subCycleYearly;
    default:
      return billingCycle;
  }
}

class SubscriptionsScreen extends ConsumerWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final subs = ref.watch(subscriptionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.subTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/vault/subs/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.subFab),
      ),
      body: AsyncValueView<List<SubscriptionRow>>(
        value: subs,
        emptyText: l10n.subEmpty,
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
                  title: Text(l10n.subMonthlyTotalTitle),
                  subtitle: Text(
                    l10n.subPerYear(
                        formatMoneyCents(monthlyTotal * 12, l10n.localeName)),
                  ),
                  trailing: Text(
                    formatMoneyCents(monthlyTotal, l10n.localeName),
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
                          '${formatMoneyCents(s.amountCents, l10n.localeName)} '
                          '${billingCycleLabelLocalized(l10n, s.billingCycle)} '
                          '${l10n.subApproxPerMonth(formatMoneyCents(monthly, l10n.localeName))}'
                          '${s.nextRenewalDate != null ? l10n.subRenewalSuffix(formatDate(DateTime.fromMillisecondsSinceEpoch(s.nextRenewalDate!), l10n.localeName)) : ''}'
                          '${deadline != null ? '${l10n.subCancelBySuffix(formatDate(deadline, l10n.localeName))}${overdueDeadline ? l10n.subDeadlinePassedSuffix : ''}' : ''}',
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
