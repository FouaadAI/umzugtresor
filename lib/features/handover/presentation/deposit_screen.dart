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

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';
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

const depositPaymentStatusKeys = ['open', 'partial', 'paid'];

const depositReturnStatusKeys = ['open', 'partial', 'returned', 'withheld'];

/// Lokalisierte Anzeige eines Kautions-Zahlungsstatus (gespeichert
/// bleiben die Schlüssel `open`/`partial`/`paid`).
String depositPaymentStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'partial':
      return l10n.depositPaymentPartial;
    case 'paid':
      return l10n.depositPaymentPaid;
    case 'open':
      return l10n.depositPaymentOpen;
    default:
      return status;
  }
}

/// Lokalisierte Anzeige eines Kautions-Rückzahlungsstatus
/// (gespeichert bleiben die Schlüssel `open`/`partial`/`returned`/
/// `withheld`).
String depositReturnStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'partial':
      return l10n.depositReturnPartial;
    case 'returned':
      return l10n.depositReturnReturned;
    case 'withheld':
      return l10n.depositReturnWithheld;
    case 'open':
      return l10n.depositReturnOpen;
    default:
      return status;
  }
}

/// Lokalisierte Anzeigezeile zum Kautions-Merkposten (ersetzt in der UI
/// das deutsche `depositDeadlineLabel` der Domain-Schicht, das für
/// Tests/Dokumente unverändert bleibt).
String depositDeadlineLabelLocalized(
  AppLocalizations l10n,
  DepositDeadlineInfo info,
) {
  final date = DateTime.fromMillisecondsSinceEpoch(info.dateMillis);
  final when = info.daysFromNow == 0
      ? l10n.deadlineToday
      : info.daysFromNow == 1
          ? l10n.deadlineTomorrow
          : info.daysFromNow > 1
              ? l10n.deadlineInDays(info.daysFromNow)
              : l10n.depositOverdueDays(-info.daysFromNow);
  final kind = info.kind == 'return'
      ? l10n.depositDeadlineKindReturn
      : l10n.depositDeadlineKindUtilities;
  return l10n.depositDeadlineLine(
    formatDate(date, l10n.localeName),
    kind,
    when,
  );
}

class DepositScreen extends ConsumerWidget {
  const DepositScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final deposits = ref.watch(depositsProvider(handoverId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.depositTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.depositAdd),
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l10n.depositDeadlinesOwnTitle),
              subtitle: Text(l10n.depositDeadlinesOwnText),
              isThreeLine: true,
            ),
          ),
          Expanded(
            child: AsyncValueView<List<DepositRow>>(
              value: deposits,
              emptyText: l10n.depositEmpty,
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
                        title: Text(l10n.depositNextDeadline),
                        subtitle:
                            Text(depositDeadlineLabelLocalized(l10n, deadline)),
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
    final l10n = context.l10n;
    final links = ref.watch(depositDocumentsProvider(deposit.id));
    final linkCount = links.valueOrNull?.length ?? 0;
    return Card(
      child: ListTile(
        leading: const Icon(Icons.savings_outlined),
        title: Text(l10n.depositTileTitle(
            formatMoneyCents(deposit.amountCents, l10n.localeName))),
        subtitle: Text(
          '${l10n.depositPaymentLine(depositPaymentStatusLabel(l10n, deposit.paymentStatus))}'
          '${deposit.paidCents != null ? ' (${formatMoneyCents(deposit.paidCents!, l10n.localeName)})' : ''}\n'
          '${l10n.depositReturnLine(depositReturnStatusLabel(l10n, deposit.returnStatus))}'
          '${deposit.returnedCents != null ? ' (${formatMoneyCents(deposit.returnedCents!, l10n.localeName)})' : ''}'
          '${deposit.returnDueDate != null ? '\n${l10n.depositReturnDueLine(formatDate(DateTime.fromMillisecondsSinceEpoch(deposit.returnDueDate!), l10n.localeName))}' : ''}'
          '${deposit.utilitiesDueDate != null ? '\n${l10n.depositUtilitiesDueLine(formatDate(DateTime.fromMillisecondsSinceEpoch(deposit.utilitiesDueDate!), l10n.localeName))}' : ''}'
          '${linkCount > 0 ? '\n${l10n.depositLinkedDocs(linkCount)}' : ''}'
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
    if (cents == null) return context.l10n.moneyInvalidAmount;
    if (cents < 0) return context.l10n.moneyNegativeNotAllowed;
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
        showMessage(context, context.l10n.depositSaved);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.save, l10n: context.l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final deposit = _existing!;
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.depositDeleteTitle,
      message: l10n.depositDeleteMessage(
          formatMoneyCents(deposit.amountCents, l10n.localeName)),
    );
    if (!confirmed) return;
    try {
      await ref.read(handoverDaoProvider).deleteDeposit(deposit.id);
      await ref.read(reminderSyncProvider).cancelDepositReminders(deposit.id);
      if (mounted) {
        showMessage(context, context.l10n.depositDeleted);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.delete, l10n: context.l10n),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final documents = ref.watch(vaultDocumentsForDepositProvider);
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: Text(
            _existing == null ? l10n.depositCreateTitle : l10n.depositEditTitle),
        actions: [
          if (_existing != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.delete,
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
                l10n.depositHandoverLine(handover.valueOrNull!.propertyAddress),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 12),
            MoneyField(label: l10n.depositAmountLabel, controller: _amount),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _paymentStatus,
              decoration: InputDecoration(labelText: l10n.depositPaymentStatusLabel),
              items: [
                for (final status in depositPaymentStatusKeys)
                  DropdownMenuItem(
                    value: status,
                    child: Text(depositPaymentStatusLabel(l10n, status)),
                  ),
              ],
              onChanged: (v) =>
                  setState(() => _paymentStatus = v ?? _paymentStatus),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _paid,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.depositPaidAmountLabel,
                suffixText: '€',
              ),
              validator: _optionalMoneyValidator,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _returnStatus,
              decoration:
                  InputDecoration(labelText: l10n.depositReturnStatusLabel),
              items: [
                for (final status in depositReturnStatusKeys)
                  DropdownMenuItem(
                    value: status,
                    child: Text(depositReturnStatusLabel(l10n, status)),
                  ),
              ],
              onChanged: (v) =>
                  setState(() => _returnStatus = v ?? _returnStatus),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _returned,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.depositReturnedAmountLabel,
                suffixText: '€',
              ),
              validator: _optionalMoneyValidator,
            ),
            const SizedBox(height: 12),
            _DateTile(
              label: l10n.depositReturnDueLabel,
              date: _returnDue,
              onChanged: (d) => setState(() => _returnDue = d),
            ),
            _DateTile(
              label: l10n.depositUtilitiesDueLabel,
              date: _utilitiesDue,
              onChanged: (d) => setState(() => _utilitiesDue = d),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.depositNotesLabel),
            ),
            SectionHeader(l10n.depositLinkedDocsHeader),
            documents.when(
              data: (docs) {
                if (docs.isEmpty) {
                  return Text(l10n.depositNoVaultDocs);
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
              error: (e, _) => Text(userErrorText(e, l10n: l10n)),
            ),
            const SizedBox(height: 8),
            Text(l10n.depositHint),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? l10n.handoverSaving : l10n.save),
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
    final l10n = context.l10n;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(date == null
          ? l10n.depositNotSet
          : formatDate(date, l10n.localeName)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (date != null)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: l10n.depositRemoveDeadline,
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
