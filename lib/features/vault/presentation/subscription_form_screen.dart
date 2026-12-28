/// Abo/Vertrag anlegen oder bearbeiten, inkl. Kündigung vermerken.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/labels.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../application/reminder_sync.dart';
import '../domain/subscription_projection.dart';
import 'notice_reminders_field.dart';
import 'subscriptions_screen.dart';
import '../../../core/utils/user_error.dart';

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
  List<CustomReminderDraft> _reminderDrafts = [];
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
      showMessage(context, context.l10n.subNotFound);
      context.go('/vault/subs');
      return;
    }
    _existing = existing;
    // Benutzerdefinierte Erinnerungen laden (Abos: leer = aus, §12 v4).
    final customs = await ref
        .read(vaultDaoProvider)
        .customRemindersFor(reminderEntitySubscription, existing.id);
    _reminderDrafts = [
      for (final c in customs)
        (
          offsetValue: c.offsetValue,
          offsetUnit: c.offsetUnit,
          anchor: c.anchor,
        ),
    ];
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
      await dao.replaceCustomReminders(
        entityType: reminderEntitySubscription,
        entityId: saved.id,
        entries: _reminderDrafts,
      );
      final granted =
          await ref.read(reminderSyncProvider).syncSubscription(saved);
      if (!granted && mounted) {
        showMessage(context, context.l10n.vaultNotificationsNotAllowed);
      }
      if (mounted) context.go('/vault/subs');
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final cents = parseGermanAmountToCents(_amount.text);
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? l10n.subAddTitle : l10n.subEditTitle),
        actions: [
          if (_existing != null && !_existing!.isCancelled)
            IconButton(
              icon: const Icon(Icons.cancel_outlined),
              tooltip: l10n.subMarkCancelledTooltip,
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: l10n.subMarkCancelledTitle,
                  message: l10n.subMarkCancelledMessage(_existing!.title),
                  confirmLabel: l10n.docStatusCancelled,
                );
                if (!confirmed) return;
                final dao = ref.read(vaultDaoProvider);
                await dao.cancelSubscription(_existing!.id);
                // Gekündigte Abos erinnern nicht mehr: alle geplanten
                // Benachrichtigungen abräumen (§12).
                final cancelled = await dao.getSubscription(_existing!.id);
                if (cancelled != null) {
                  await ref
                      .read(reminderSyncProvider)
                      .syncSubscription(cancelled);
                }
                if (context.mounted) context.go('/vault/subs');
              },
            ),
          if (_existing != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.delete,
              onPressed: () async {
                final confirmed = await showConfirmDialog(
                  context,
                  title: l10n.subDeleteTitle,
                  message: l10n.subDeleteMessage(_existing!.title),
                );
                if (!confirmed) return;
                final dao = ref.read(vaultDaoProvider);
                final customs = await dao.customRemindersFor(
                    reminderEntitySubscription, _existing!.id);
                await dao.deleteSubscription(_existing!.id);
                await dao.deleteCustomRemindersFor(
                    reminderEntitySubscription, _existing!.id);
                await ref
                    .read(reminderSyncProvider)
                    .cancelSubscriptionReminders(_existing!.id, customs);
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
              decoration: InputDecoration(labelText: l10n.docTitleLabel),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.vaultTitleRequired : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _provider,
              decoration: InputDecoration(labelText: l10n.subProviderLabel),
            ),
            const SizedBox(height: 12),
            MoneyField(label: l10n.subAmountLabel, controller: _amount),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _cycle,
              decoration: InputDecoration(labelText: l10n.subBillingLabel),
              items: [
                for (final c in [
                  'weekly',
                  'monthly',
                  'quarterly',
                  'halfyearly',
                  'yearly'
                ])
                  DropdownMenuItem(
                    value: c,
                    child: Text(billingCycleLabelLocalized(l10n, c)),
                  ),
              ],
              onChanged: (v) => setState(() => _cycle = v ?? _cycle),
            ),
            if (cents != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.subProjection(
                    formatMoneyCents(
                        monthlyCostCents(amountCents: cents, billingCycle: _cycle),
                        l10n.localeName),
                    formatMoneyCents(
                        yearlyCostCents(amountCents: cents, billingCycle: _cycle),
                        l10n.localeName),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.subNextRenewalLabel),
              subtitle: Text(formatDate(_nextRenewal, l10n.localeName)),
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
                final picked = await pickDate(
                  context,
                  initial: _nextRenewal,
                  profile: DateRangeProfile.contract,
                );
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
                    decoration: InputDecoration(
                      labelText: l10n.docNoticePeriodLabel,
                      helperText: l10n.subNoticePeriodHelper,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 130,
                  child: DropdownButtonFormField<String>(
                    initialValue: _noticeUnit,
                    decoration: InputDecoration(labelText: l10n.vaultUnitLabel),
                    items: [
                      DropdownMenuItem(
                          value: 'days',
                          child: Text(noticePeriodUnitLabel(l10n, 'days'))),
                      DropdownMenuItem(
                          value: 'weeks',
                          child: Text(noticePeriodUnitLabel(l10n, 'weeks'))),
                      DropdownMenuItem(
                          value: 'months',
                          child: Text(noticePeriodUnitLabel(l10n, 'months'))),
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
                  l10n.subNoticeDeadlineLine(
                    formatDate(
                      noticeDeadline(
                          contractEnd: _nextRenewal!,
                          noticePeriodDays:
                              int.parse(_noticeDays.text.trim()),
                          noticePeriodUnit: _noticeUnit),
                      l10n.localeName,
                    ),
                    formatDate(_nextRenewal, l10n.localeName),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            NoticeRemindersField(
              reminders: _reminderDrafts,
              noticeDeadlineDate: _nextRenewal != null &&
                      int.tryParse(_noticeDays.text.trim()) != null
                  ? noticeDeadline(
                      contractEnd: _nextRenewal!,
                      noticePeriodDays: int.parse(_noticeDays.text.trim()),
                      noticePeriodUnit: _noticeUnit,
                    )
                  : null,
              contractEndDate: _nextRenewal,
              onChanged: (v) => setState(() => _reminderDrafts = v),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.vaultNotes),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? l10n.vaultSaving : l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
