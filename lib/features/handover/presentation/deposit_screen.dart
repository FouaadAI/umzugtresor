/// Kautions-Safe (Paket 3): Kaution je Übergabe mit Betrag, Zahlungs-
/// und Rückzahlungsstatus, beiden Fristen und verknüpften
/// Tresor-Dokumenten. Erinnerungen an die Fristen laufen über
/// ReminderSync (Einstellungs-Vorläufe); diese Seite pflegt nur die
/// Daten. Die Fristen sind eigene Angaben des Nutzers — die App gibt
/// keine Rechtsberatung und behauptet keine gesetzlichen Fristen.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/money.dart';
import '../../../core/utils/user_error.dart';
import '../domain/deposit_deadline.dart';
import 'handover_detail_screen.dart';

final depositsProvider =
    StreamProvider.family<List<DepositRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchDeposits(handoverId);
});

final depositDocumentsProvider =
    StreamProvider.family<List<DepositDocumentRow>, String>((ref, depositId) {
  return ref.watch(handoverDaoProvider).watchDepositDocuments(depositId);
});

final vaultDocumentsForDepositProvider =
    StreamProvider<List<VaultDocumentRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchDocuments();
});

const depositPaymentStatuses = {
  'open': 'offen',
  'partial': 'teilweise gezahlt',
  'paid': 'vollständig gezahlt',
};

const depositReturnStatuses = {
  'open': 'offen',
  'partial': 'teilweise zurückgezahlt',
  'returned': 'vollständig zurückgezahlt',
  'withheld': 'einbehalten',
};

class DepositScreen extends ConsumerWidget {
  const DepositScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deposits = ref.watch(depositsProvider(handoverId));
    return Scaffold(
      appBar: AppBar(title: const Text('Kautions-Safe')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Kaution'),
      ),
      body: Column(
        children: [
          const Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Fristen sind eigene Angaben'),
              subtitle: Text(
                'Die hier eingetragenen Fristen stammen von dir. Die App '
                'erinnert nur daran — sie prüft keine Rechtslage und gibt '
                'keine Rechtsberatung.',
              ),
              isThreeLine: true,
            ),
          ),
          Expanded(
            child: AsyncValueView<List<DepositRow>>(
              value: deposits,
              emptyText: 'Noch keine Kaution erfasst.\n'
                  'Lege Betrag, Zahlungsstand und deine Fristen an — '
                  'die App erinnert dich daran.',
              onRetry: () => ref.invalidate(depositsProvider(handoverId)),
              data: (items) {
                final deadline = nextDepositDeadline(items);
                return ListView(
                  children: [
                    if (deadline != null)
                      ListTile(
                        leading: Icon(
                          deadline.isOverdue
                              ? Icons.warning_amber_outlined
                              : Icons.alarm_outlined,
                          color: deadline.isOverdue
                              ? Theme.of(context).colorScheme.error
                              : null,
                        ),
                        title: const Text('Nächste Frist'),
                        subtitle: Text(depositDeadlineLabel(deadline)),
                      ),
                    for (final deposit in items)
                      _DepositTile(
                        deposit: deposit,
                        onTap: () => _openForm(context, ref, existing: deposit),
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

  Future<void> _openForm(
    BuildContext context,
    WidgetRef ref, {
    DepositRow? existing,
  }) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => DepositFormScreen(
        handoverId: handoverId,
        existing: existing,
      ),
    ));
  }
}

class _DepositTile extends ConsumerWidget {
  const _DepositTile({required this.deposit, required this.onTap});

  final DepositRow deposit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final links = ref.watch(depositDocumentsProvider(deposit.id));
    final linkCount = links.valueOrNull?.length ?? 0;
    return Card(
      child: ListTile(
        leading: const Icon(Icons.savings_outlined),
        title: Text('Kaution: ${formatCentsDeWithCurrency(deposit.amountCents)}'),
        subtitle: Text(
          'Zahlung: ${depositPaymentStatuses[deposit.paymentStatus] ?? deposit.paymentStatus}'
          '${deposit.paidCents != null ? ' (${formatCentsDeWithCurrency(deposit.paidCents!)})' : ''}\n'
          'Rückzahlung: ${depositReturnStatuses[deposit.returnStatus] ?? deposit.returnStatus}'
          '${deposit.returnedCents != null ? ' (${formatCentsDeWithCurrency(deposit.returnedCents!)})' : ''}'
          '${deposit.returnDueDate != null ? '\nRückzahlung bis: ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(deposit.returnDueDate!))}' : ''}'
          '${deposit.utilitiesDueDate != null ? '\nNebenkostenabrechnung bis: ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(deposit.utilitiesDueDate!))}' : ''}'
          '${linkCount > 0 ? '\nVerknüpfte Dokumente: $linkCount' : ''}'
          '${deposit.notes.isNotEmpty ? '\n${deposit.notes}' : ''}',
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

/// Formular für eine Kaution (Anlegen/Bearbeiten/Löschen).
class DepositFormScreen extends ConsumerStatefulWidget {
  const DepositFormScreen({super.key, required this.handoverId, this.existing});

  final String handoverId;
  final DepositRow? existing;

  @override
  ConsumerState<DepositFormScreen> createState() => _DepositFormScreenState();
}

class _DepositFormScreenState extends ConsumerState<DepositFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amount;
  late final TextEditingController _paid;
  late final TextEditingController _returned;
  late final TextEditingController _notes;
  late String _paymentStatus;
  late String _returnStatus;
  DateTime? _returnDue;
  DateTime? _utilitiesDue;
  Set<String> _selectedDocIds = {};
  bool _docsLoaded = false;
  bool _saving = false;

  DepositRow? get _existing => widget.existing;

  @override
  void initState() {
    super.initState();
    final e = _existing;
    _amount = TextEditingController(text: moneyControllerText(e?.amountCents));
    _paid = TextEditingController(text: moneyControllerText(e?.paidCents));
    _returned =
        TextEditingController(text: moneyControllerText(e?.returnedCents));
    _notes = TextEditingController(text: e?.notes ?? '');
    _paymentStatus = e?.paymentStatus ?? 'open';
    _returnStatus = e?.returnStatus ?? 'open';
    _returnDue = e?.returnDueDate != null
        ? DateTime.fromMillisecondsSinceEpoch(e!.returnDueDate!)
        : null;
    _utilitiesDue = e?.utilitiesDueDate != null
        ? DateTime.fromMillisecondsSinceEpoch(e!.utilitiesDueDate!)
        : null;
    if (e != null) _loadDocs(e.id);
  }

  Future<void> _loadDocs(String depositId) async {
    final ids = await ref.read(handoverDaoProvider).linkedDocumentIds(depositId);
    if (!mounted) return;
    setState(() {
      _selectedDocIds = ids.toSet();
      _docsLoaded = true;
    });
  }

  @override
  void dispose() {
    _amount.dispose();
    _paid.dispose();
    _returned.dispose();
    _notes.dispose();
    super.dispose();
  }

  String? _optionalMoneyValidator(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final cents = parseGermanAmountToCents(value);
    if (cents == null) return 'Kein gültiger Betrag (z. B. 12,50)';
    if (cents < 0) return 'Betrag darf nicht negativ sein';
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final dao = ref.read(handoverDaoProvider);
    try {
      final amountCents = parseGermanAmountToCents(_amount.text)!;
      final paidCents = _paid.text.trim().isEmpty
          ? null
          : parseGermanAmountToCents(_paid.text);
      final returnedCents = _returned.text.trim().isEmpty
          ? null
          : parseGermanAmountToCents(_returned.text);
      DepositRow saved;
      if (_existing == null) {
        saved = await dao.createDeposit(
          handoverId: widget.handoverId,
          amountCents: amountCents,
          paymentStatus: _paymentStatus,
          paidCents: paidCents,
          returnStatus: _returnStatus,
          returnedCents: returnedCents,
          returnDueDate: _returnDue,
          utilitiesDueDate: _utilitiesDue,
          notes: _notes.text.trim(),
        );
      } else {
        final updated = _existing!.copyWith(
          amountCents: amountCents,
          paymentStatus: _paymentStatus,
          paidCents: Value(paidCents),
          returnStatus: _returnStatus,
          returnedCents: Value(returnedCents),
          returnDueDate: Value(_returnDue?.millisecondsSinceEpoch),
          utilitiesDueDate: Value(_utilitiesDue?.millisecondsSinceEpoch),
          notes: _notes.text.trim(),
        );
        await dao.updateDeposit(updated);
        saved = updated;
      }
      await dao.setDepositDocuments(saved.id, _selectedDocIds.toList());
      await ref.read(reminderSyncProvider).syncDeposit(saved);
      if (mounted) {
        showMessage(context, 'Kaution gespeichert.');
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final deposit = _existing!;
    final confirmed = await showConfirmDialog(
      context,
      title: 'Kaution löschen?',
      message: 'Der Kautions-Eintrag über '
          '${formatCentsDeWithCurrency(deposit.amountCents)} wird mit '
          'seinen Dokument-Verknüpfungen gelöscht. Die verknüpften '
          'Dokumente selbst bleiben im Tresor erhalten.',
    );
    if (!confirmed) return;
    try {
      await ref.read(handoverDaoProvider).deleteDeposit(deposit.id);
      await ref.read(reminderSyncProvider).cancelDepositReminders(deposit.id);
      if (mounted) {
        showMessage(context, 'Kaution gelöscht.');
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Löschen'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final documents = ref.watch(vaultDocumentsForDepositProvider);
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Kaution anlegen' : 'Kaution bearbeiten'),
        actions: [
          if (_existing != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Löschen',
              onPressed: _delete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (handover.valueOrNull != null)
              Text(
                'Übergabe: ${handover.valueOrNull!.propertyAddress}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 12),
            MoneyField(label: 'Kautionsbetrag *', controller: _amount),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _paymentStatus,
              decoration: const InputDecoration(labelText: 'Zahlungsstatus'),
              items: [
                for (final e in depositPaymentStatuses.entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: (v) =>
                  setState(() => _paymentStatus = v ?? _paymentStatus),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _paid,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Gezahlter Betrag (optional)',
                suffixText: '€',
              ),
              validator: _optionalMoneyValidator,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _returnStatus,
              decoration:
                  const InputDecoration(labelText: 'Rückzahlungsstatus'),
              items: [
                for (final e in depositReturnStatuses.entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: (v) =>
                  setState(() => _returnStatus = v ?? _returnStatus),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _returned,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Zurückgezahlter Betrag (optional)',
                suffixText: '€',
              ),
              validator: _optionalMoneyValidator,
            ),
            const SizedBox(height: 12),
            _DateTile(
              label: 'Frist Rückzahlung (eigene Angabe)',
              date: _returnDue,
              onChanged: (d) => setState(() => _returnDue = d),
            ),
            _DateTile(
              label: 'Frist Nebenkostenabrechnung (eigene Angabe)',
              date: _utilitiesDue,
              onChanged: (d) => setState(() => _utilitiesDue = d),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notizen'),
            ),
            const SectionHeader('Verknüpfte Tresor-Dokumente'),
            documents.when(
              data: (docs) {
                if (docs.isEmpty) {
                  return const Text(
                    'Keine Dokumente im Tresor. Lege z. B. die '
                    'Kautionsquittung zuerst im Tresor an.',
                  );
                }
                return Column(
                  children: [
                    for (final doc in docs)
                      CheckboxListTile(
                        value: _selectedDocIds.contains(doc.id),
                        onChanged: (_existing == null || _docsLoaded)
                            ? (v) => setState(() {
                                  if (v == true) {
                                    _selectedDocIds.add(doc.id);
                                  } else {
                                    _selectedDocIds.remove(doc.id);
                                  }
                                })
                            : null,
                        title: Text(doc.title),
                        subtitle: Text(doc.category),
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                      ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text(userErrorText(e)),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hinweis: Fristen sind deine eigenen Angaben. Die App '
              'erinnert nur daran und gibt keine Rechtsberatung.',
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Speichern …' : 'Speichern'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.date,
    required this.onChanged,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(date == null ? 'nicht gesetzt' : formatDateLabel(date)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (date != null)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: 'Frist entfernen',
              onPressed: () => onChanged(null),
            ),
          const Icon(Icons.calendar_month),
        ],
      ),
      onTap: () async {
        final picked = await pickDate(context, initial: date);
        if (picked != null) onChanged(picked);
      },
    );
  }
}
