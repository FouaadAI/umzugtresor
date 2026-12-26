/// Abo/Vertrag anlegen oder bearbeiten, inkl. Kündigung vermerken.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../domain/subscription_projection.dart';

class SubscriptionFormScreen extends ConsumerStatefulWidget {
  const SubscriptionFormScreen({super.key, this.id});

  final String? id;

  @override
  ConsumerState<SubscriptionFormScreen> createState() =>
      _SubscriptionFormScreenState();
}

class _SubscriptionFormScreenState
    extends ConsumerState<SubscriptionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _provider = TextEditingController();
  final _amount = TextEditingController();
  final _noticeDays = TextEditingController();
  final _notes = TextEditingController();
  String _cycle = 'monthly';
  String _noticeUnit = 'days';
  DateTime? _nextRenewal;
  SubscriptionRow? _existing;
  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (widget.id == null) {
      setState(() => _loaded = true);
      return;
    }
    final existing =
        await ref.read(vaultDaoProvider).getSubscription(widget.id!);
    if (!mounted) return;
    if (existing == null) {
      showMessage(context, 'Abo nicht gefunden.');
      context.go('/vault/subs');
      return;
    }
    _existing = existing;
    _title.text = existing.title;
    _provider.text = existing.provider;
    _amount.text = moneyControllerText(existing.amountCents);
    _noticeDays.text = existing.noticePeriodDays?.toString() ?? '';
    _noticeUnit = existing.noticePeriodUnit;
    _notes.text = existing.notes;
    _cycle = existing.billingCycle;
    _nextRenewal = existing.nextRenewalDate != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.nextRenewalDate!)
        : null;
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _title.dispose();
    _provider.dispose();
    _amount.dispose();
    _noticeDays.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final cents = parseGermanAmountToCents(_amount.text);
    if (cents == null) return;
    setState(() => _saving = true);
    final dao = ref.read(vaultDaoProvider);
    final noticeDays = int.tryParse(_noticeDays.text.trim());
    try {
      SubscriptionRow saved;
      if (_existing == null) {
        saved = await dao.addSubscription(
          title: _title.text.trim(),
          amountCents: cents,
          provider: _provider.text.trim(),
          billingCycle: _cycle,
          nextRenewalDate: _nextRenewal,
          noticePeriodDays: noticeDays,
          noticePeriodUnit: _noticeUnit,
          notes: _notes.text.trim(),
        );
      } else {
        saved = _existing!.copyWith(
          title: _title.text.trim(),
          provider: _provider.text.trim(),
          amountCents: cents,
          billingCycle: _cycle,
          nextRenewalDate: Value(_nextRenewal?.millisecondsSinceEpoch),
          noticePeriodDays: Value(noticeDays),
          noticePeriodUnit: _noticeUnit,
          notes: _notes.text.trim(),
        );
        await dao.updateSubscription(saved);
      }
      await ref.read(searchDaoProvider).indexEntity(
            entityType: 'subscription',
            entityId: saved.id,
            title: saved.title,
            body: '${saved.provider} ${saved.notes}',
          );
      if (mounted) context.go('/vault/subs');
    } catch (e) {
      if (mounted) showMessage(context, 'Speichern fehlgeschlagen: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final cents = parseGermanAmountToCents(_amount.text);
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Abo hinzufügen' : 'Abo bearbeiten'),
        actions: [
          if (_existing != null && !_existing!.isCancelled)
            IconButton(
              icon: const Icon(Icons.cancel_outlined),
              tooltip: 'Als gekündigt markieren',
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: 'Als gekündigt markieren?',
                  message:
                      'Das Abo „${_existing!.title}“ wird als gekündigt '
                      'markiert und zählt nicht mehr zur Monatsbelastung.',
                  confirmLabel: 'Gekündigt',
                );
                if (!confirmed) return;
                await ref
                    .read(vaultDaoProvider)
                    .cancelSubscription(_existing!.id);
                if (context.mounted) context.go('/vault/subs');
              },
            ),
          if (_existing != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Löschen',
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: 'Abo löschen?',
                  message: 'Das Abo „${_existing!.title}“ wird gelöscht.',
                );
                if (!confirmed) return;
                await ref
                    .read(vaultDaoProvider)
                    .deleteSubscription(_existing!.id);
                await ref.read(searchDaoProvider).removeEntity(
                      entityType: 'subscription',
                      entityId: _existing!.id,
                    );
                if (context.mounted) context.go('/vault/subs');
              },
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Titel *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Bitte Titel eingeben' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _provider,
              decoration: const InputDecoration(labelText: 'Anbieter'),
            ),
            const SizedBox(height: 12),
            MoneyField(label: 'Betrag', controller: _amount),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _cycle,
              decoration: const InputDecoration(labelText: 'Abrechnung'),
              items: [
                for (final c in ['monthly', 'quarterly', 'yearly'])
                  DropdownMenuItem(
                    value: c,
                    child: Text(billingCycleLabel(c)),
                  ),
              ],
              onChanged: (v) => setState(() => _cycle = v ?? _cycle),
            ),
            if (cents != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Hochrechnung: ${formatCentsDeWithCurrency(monthlyCostCents(amountCents: cents, billingCycle: _cycle))} pro Monat · '
                  '${formatCentsDeWithCurrency(yearlyCostCents(amountCents: cents, billingCycle: _cycle))} pro Jahr',
                ),
              ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Nächste Verlängerung / Vertragsende'),
              subtitle: Text(formatDateLabel(_nextRenewal)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_nextRenewal != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _nextRenewal = null),
                    ),
                  const Icon(Icons.calendar_month),
                ],
              ),
              onTap: () async {
                final picked =
                    await pickDate(context, initial: _nextRenewal);
                if (picked != null) setState(() => _nextRenewal = picked);
              },
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _noticeDays,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Kündigungsfrist',
                      helperText:
                          '„Kündigen bis“ = Verlängerung minus Frist.',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 130,
                  child: DropdownButtonFormField<String>(
                    initialValue: _noticeUnit,
                    decoration: const InputDecoration(labelText: 'Einheit'),
                    items: const [
                      DropdownMenuItem(value: 'days', child: Text('Tage')),
                      DropdownMenuItem(
                          value: 'weeks', child: Text('Wochen')),
                      DropdownMenuItem(
                          value: 'months', child: Text('Monate')),
                    ],
                    onChanged: (v) =>
                        setState(() => _noticeUnit = v ?? _noticeUnit),
                  ),
                ),
              ],
            ),
            if (_nextRenewal != null &&
                int.tryParse(_noticeDays.text.trim()) != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Kündigung spätestens am: '
                  '${formatDateLabel(noticeDeadline(contractEnd: _nextRenewal!, noticePeriodDays: int.parse(_noticeDays.text.trim()), noticePeriodUnit: _noticeUnit))} '
                  '(Verlängerung: ${formatDateLabel(_nextRenewal)})',
                ),
              ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notizen'),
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
