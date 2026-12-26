/// Kaution & Miete zur Übergabe: lokales Ledger (Scopes deposit + rent).
/// Rein lokal — keine IBAN, kein Zahlungsdienst.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final deposit = ref.watch(handoverDepositProvider(handoverId));
    final rent = ref.watch(handoverRentProvider(handoverId));
    final AsyncValue<List<LedgerEntryRow>> entries =
        deposit.hasValue && rent.hasValue
            ? AsyncValue.data(
                combineHandoverLedger(deposit.value!, rent.value!))
            : deposit.isLoading || rent.isLoading
                ? const AsyncValue.loading()
                : AsyncValue.error(
                    deposit.error ?? rent.error ?? 'Unbekannter Fehler',
                    StackTrace.current,
                  );
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Kaution & Miete')),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showEntryDialog(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Eintrag'),
            ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Rein lokales Kassenbuch für Kaution und Miete. Es findet '
              'keine Zahlung statt und es wird keine IBAN benötigt.',
            ),
          ),
          Expanded(
            child: AsyncValueView<List<LedgerEntryRow>>(
              value: entries,
              emptyText: 'Keine Einträge. Kaution und Mietzahlungen hier '
                  'festhalten — sie erscheinen im Übergabeprotokoll.',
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
                      title: const Text('Saldo'),
                      trailing: Text(
                        formatCentsDeWithCurrency(sum),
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
                              '${e.scope == 'deposit' ? 'Kaution' : 'Miete'} · '
                              '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(e.entryDate))}'
                              '${e.notes.isNotEmpty ? '\n${e.notes}' : ''}',
                            ),
                            trailing: Text(
                              formatCentsDeWithCurrency(e.amountCents),
                            ),
                            onLongPress: locked
                                ? null
                                : () async {
                                    final confirmed =
                                        await showConfirmDialog(
                                      context,
                                      title: 'Eintrag löschen?',
                                      message:
                                          'Der Eintrag „${e.title}“ wird gelöscht.',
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
          title: const Text('Ledger-Eintrag'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'deposit', label: Text('Kaution')),
                    ButtonSegment(value: 'rent', label: Text('Miete')),
                  ],
                  selected: {scope},
                  onSelectionChanged: (s) => setState(() => scope = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration:
                      const InputDecoration(labelText: 'Bezeichnung *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Betrag',
                    suffixText: '€',
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Eingang')),
                    ButtonSegment(value: true, label: Text('Ausgabe')),
                  ],
                  selected: {isExpense},
                  onSelectionChanged: (s) =>
                      setState(() => isExpense = s.first),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Datum'),
                  subtitle: Text(formatDateLabel(date)),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: () async {
                    final picked = await pickDate(
                      context,
                      initial: date,
                      profile: DateRangeProfile.birthOrPast,
                    );
                    if (picked != null) setState(() => date = picked);
                  },
                ),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(labelText: 'Notiz'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Speichern'),
            ),
          ],
        ),
      ),
    );
    if (saved != true || titleController.text.trim().isEmpty) return;
    final cents = parseGermanAmountToCents(amountController.text);
    if (cents == null) {
      if (context.mounted) showMessage(context, 'Bitte gültigen Betrag eingeben.');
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
