/// Kaution & Miete zur Übergabe: lokales Ledger (Scopes deposit + rent).
/// Rein lokal — keine IBAN, kein Zahlungsdienst.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import 'handover_detail_screen.dart';

final handoverDepositProvider =
    StreamProvider.family<List<LedgerEntryRow>, String>((ref, handoverId) {
  return ref
      .watch(ledgerDaoProvider)
      .watchEntries(scope: 'deposit', refId: handoverId);
});

final handoverRentProvider =
    StreamProvider.family<List<LedgerEntryRow>, String>((ref, handoverId) {
  return ref
      .watch(ledgerDaoProvider)
      .watchEntries(scope: 'rent', refId: handoverId);
});

/// Kombiniert Kaution- und Miet-Einträge einer Übergabe (neueste zuerst).
List<LedgerEntryRow> combineHandoverLedger(
  List<LedgerEntryRow> deposit,
  List<LedgerEntryRow> rent,
) {
  return [...deposit, ...rent]
    ..sort((a, b) => b.entryDate.compareTo(a.entryDate));
}

class HandoverLedgerScreen extends ConsumerWidget {
  const HandoverLedgerScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final deposit = ref.watch(handoverDepositProvider(handoverId));
    final rent = ref.watch(handoverRentProvider(handoverId));
    final AsyncValue<List<LedgerEntryRow>> entries =
        deposit.hasValue && rent.hasValue
            ? AsyncValue.data(
                combineHandoverLedger(deposit.value!, rent.value!))
            : deposit.isLoading || rent.isLoading
                ? const AsyncValue.loading()
                : AsyncValue.error(
                    deposit.error ?? rent.error ?? l10n.commonError,
                    StackTrace.current,
                  );
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.handoverLedgerTitle)),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showEntryDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.ledgerAdd),
            ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l10n.ledgerLocalNote),
          ),
          Expanded(
            child: AsyncValueView<List<LedgerEntryRow>>(
              value: entries,
              emptyText: l10n.ledgerEmpty,
              onRetry: () {
                ref.invalidate(handoverDepositProvider(handoverId));
                ref.invalidate(handoverRentProvider(handoverId));
              },
              data: (items) {
                final sum = items.fold<int>(
                    0, (s, e) => s + e.amountCents);
                return Column(
                  children: [
                    ListTile(
                      title: Text(l10n.ledgerBalance),
                      trailing: Text(
                        formatMoneyCents(sum, l10n.localeName),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final e = items[index];
                          return ListTile(
                            leading: Icon(
                              e.amountCents >= 0
                                  ? Icons.arrow_downward
                                  : Icons.arrow_upward,
                            ),
                            title: Text(e.title),
                            subtitle: Text(
                              '${e.scope == 'deposit' ? l10n.ledgerDeposit : l10n.ledgerRent} · '
                              '${formatDate(DateTime.fromMillisecondsSinceEpoch(e.entryDate), l10n.localeName)}'
                              '${e.notes.isNotEmpty ? '\n${e.notes}' : ''}',
                            ),
                            trailing: Text(
                              formatMoneyCents(e.amountCents, l10n.localeName),
                            ),
                            onLongPress: locked
                                ? null
                                : () async {
                                    final confirmed =
                                        await showConfirmDialog(
                                      context,
                                      title: l10n.ledgerDeleteTitle,
                                      message:
                                          l10n.ledgerDeleteMessage(e.title),
                                    );
                                    if (confirmed) {
                                      await ref
                                          .read(ledgerDaoProvider)
                                          .deleteEntry(e.id);
                                    }
                                  },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showEntryDialog(BuildContext context, WidgetRef ref) async {
    var scope = 'deposit';
    var isExpense = false;
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    var date = DateTime.now();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(context.l10n.ledgerEntryTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                        value: 'deposit',
                        label: Text(context.l10n.ledgerDeposit)),
                    ButtonSegment(
                        value: 'rent', label: Text(context.l10n.ledgerRent)),
                  ],
                  selected: {scope},
                  onSelectionChanged: (s) => setState(() => scope = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration:
                      InputDecoration(labelText: context.l10n.ledgerTitleLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: context.l10n.ledgerAmountLabel,
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(
                        value: false, label: Text(context.l10n.ledgerIncoming)),
                    ButtonSegment(
                        value: true, label: Text(context.l10n.ledgerExpense)),
                  ],
                  selected: {isExpense},
                  onSelectionChanged: (s) =>
                      setState(() => isExpense = s.first),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.l10n.ledgerDateLabel),
                  subtitle: Text(
                      formatDate(date, context.l10n.localeName)),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: () async {
                    final picked = await pickDate(
                      context,
                      initial: date,
                    );
                    if (picked != null) setState(() => date = picked);
                  },
                ),
                TextField(
                  controller: notesController,
                  decoration:
                      InputDecoration(labelText: context.l10n.ledgerNoteLabel),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.save),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) {
        showMessage(context, context.l10n.ledgerInvalidAmount);
      }
      return;
    }
    await ref.read(ledgerDaoProvider).addEntry(
          scope: scope,
          refId: handoverId,
          title: titleController.text.trim(),
          amountCents: isExpense ? -cents.abs() : cents.abs(),
          entryDate: date,
          notes: notesController.text.trim(),
        );
  }
}
