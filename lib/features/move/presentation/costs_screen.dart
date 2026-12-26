/// Umzugskosten-Ledger mit Budget-Fortschrittsbalken und Belegfotos
/// (Ledger-Scope "move", refId = moveId).
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import 'move_list_screen.dart';

final moveCostsProvider =
    StreamProvider.family<List<LedgerEntryRow>, String>((ref, moveId) {
  return ref.watch(ledgerDaoProvider).watchEntries(scope: 'move', refId: moveId);
});

class CostsScreen extends ConsumerWidget {
  const CostsScreen({super.key, required this.moveId});

  final String moveId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(moveCostsProvider(moveId));
    final move = ref.watch(moveDetailProvider(moveId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Kosten & Budget')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addEntry(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Kosten'),
      ),
      body: AsyncValueView<List<LedgerEntryRow>>(
        value: entries,
        emptyText: 'Noch keine Kosten erfasst. Umzugskosten hier eintragen — '
            'mit Belegfoto, wenn vorhanden.',
        onRetry: () => ref.invalidate(moveCostsProvider(moveId)),
        data: (items) {
          final expenses = items
              .where((e) => e.amountCents < 0)
              .fold<int>(0, (s, e) => s - e.amountCents);
          final income = items
              .where((e) => e.amountCents > 0)
              .fold<int>(0, (s, e) => s + e.amountCents);
          final budget = move.valueOrNull?.budgetCents;
          final progress = budget != null && budget > 0
              ? (expenses / budget).clamp(0.0, 1.0)
              : null;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ausgaben gesamt: ${formatCentsDeWithCurrency(expenses)}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (income > 0)
                      Text('Eingänge: ${formatCentsDeWithCurrency(income)}'),
                    if (budget != null) ...[
                      const SizedBox(height: 8),
                      Text('Budget: ${formatCentsDeWithCurrency(budget)}'),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(value: progress),
                      if (expenses > budget)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'Budget überschritten um '
                            '${formatCentsDeWithCurrency(expenses - budget)}',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                    ] else
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'Kein Budget gesetzt — im Umzug ein Budget eintragen, '
                          'um den Fortschrittsbalken zu sehen.',
                        ),
                      ),
                  ],
                ),
              ),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final e = items[index];
                    return ListTile(
                      leading: e.receiptPath != null
                          ? Image.file(
                              File(mediaStore.resolve(e.receiptPath!
                                  .replaceFirst(
                                      'media/', 'media/thumbs/'))),
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.receipt_long_outlined),
                            )
                          : const Icon(Icons.receipt_long_outlined),
                      title: Text(e.title),
                      subtitle: Text(
                        formatDateLabel(
                            DateTime.fromMillisecondsSinceEpoch(e.entryDate)),
                      ),
                      trailing: Text(
                        formatCentsDeWithCurrency(e.amountCents),
                        style: TextStyle(
                          color: e.amountCents < 0
                              ? Theme.of(context).colorScheme.error
                              : null,
                        ),
                      ),
                      onLongPress: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: 'Eintrag löschen?',
                          message: 'Der Eintrag „${e.title}“ wird gelöscht.',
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
    );
  }

  Future<void> _addEntry(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var date = DateTime.now();
    String? receiptPath;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Kosten eintragen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                    labelText: 'Betrag (Ausgabe)',
                    suffixText: '€',
                  ),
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
                Row(
                  children: [
                    const Icon(Icons.receipt_long_outlined),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(receiptPath != null
                          ? 'Belegfoto vorhanden'
                          : 'Kein Belegfoto'),
                    ),
                    TextButton(
                      onPressed: () async {
                        final stripExif = ref
                                .read(stripExifSettingProvider)
                                .valueOrNull ??
                            true;
                        final imported = await ref
                            .read(photoImportServiceProvider)
                            .importFromPicker(stripExif: stripExif);
                        if (imported != null) {
                          setState(() => receiptPath = imported.relativePath);
                        }
                      },
                      child: const Text('Beleg'),
                    ),
                  ],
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
      if (context.mounted) {
        showMessage(context, 'Bitte gültigen Betrag eingeben.');
      }
      return;
    }
    final entry = await ref.read(ledgerDaoProvider).addEntry(
          scope: 'move',
          refId: moveId,
          title: titleController.text.trim(),
          amountCents: -cents.abs(),
          entryDate: date,
          receiptPath: receiptPath,
        );
    await ref.read(searchDaoProvider).indexEntity(
          entityType: 'ledger',
          entityId: entry.id,
          title: entry.title,
          body: entry.notes,
        );
  }
}
