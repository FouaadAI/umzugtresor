/// Formular: Umzug anlegen oder bearbeiten.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Anzeige-Label eines Umzug-Status (gespeicherte Konstante bleibt englisch).
String moveStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'active':
      return l10n.moveStatusActive;
    case 'done':
      return l10n.moveStatusDone;
    case 'archived':
      return l10n.moveStatusArchived;
    default:
      return l10n.moveStatusPlanning;
  }
}

class MoveFormScreen extends ConsumerStatefulWidget {
  const MoveFormScreen({super.key, this.id});

  final String? id;

  @override
  ConsumerState<MoveFormScreen> createState() => _MoveFormScreenState();
}

class _MoveFormScreenState extends ConsumerState<MoveFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _oldAddress = TextEditingController();
  final _newAddress = TextEditingController();
  final _budget = TextEditingController();
  DateTime? _targetDate;
  String _status = 'planning';
  MoveRow? _existing;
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
    final existing = await ref.read(moveDaoProvider).getMove(widget.id!);
    if (!mounted) return;
    if (existing == null) {
      showMessage(context, context.l10n.moveNotFound);
      context.go('/move');
      return;
    }
    _existing = existing;
    _title.text = existing.title;
    _oldAddress.text = existing.oldAddress;
    _newAddress.text = existing.newAddress;
    _budget.text = moneyControllerText(existing.budgetCents);
    _status = existing.status;
    _targetDate = existing.targetDate != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.targetDate!)
        : null;
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _title.dispose();
    _oldAddress.dispose();
    _newAddress.dispose();
    _budget.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final dao = ref.read(moveDaoProvider);
    try {
      final budgetCents = _budget.text.trim().isEmpty
          ? null
          : parseGermanAmountToCents(_budget.text);
      if (_existing == null) {
        final created = await dao.createMove(
          title: _title.text.trim(),
          targetDate: _targetDate,
          oldAddress: _oldAddress.text.trim(),
          newAddress: _newAddress.text.trim(),
          budgetCents: budgetCents,
          seedL10n: context.l10n,
        );
        if (mounted) context.go('/move/${created.id}');
      } else {
        await dao.updateMove(
          _existing!.copyWith(
            title: _title.text.trim(),
            targetDate: Value(_targetDate?.millisecondsSinceEpoch),
            oldAddress: _oldAddress.text.trim(),
            newAddress: _newAddress.text.trim(),
            budgetCents: Value(budgetCents),
            status: _status,
          ),
        );
        if (mounted) context.go('/move/${_existing!.id}');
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _existing == null ? l10n.moveFormNewTitle : l10n.moveFormEditTitle,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: InputDecoration(labelText: l10n.moveFormTitleLabel),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.moveFormTitleRequired
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _oldAddress,
              decoration: InputDecoration(labelText: l10n.moveFormOldAddress),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _newAddress,
              decoration: InputDecoration(labelText: l10n.moveFormNewAddress),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.moveFormMovingDayLabel),
              subtitle: Text(
                _targetDate == null
                    ? l10n.moveFormMovingDayUnset
                    : formatDate(_targetDate, l10n.localeName),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_targetDate != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _targetDate = null),
                    ),
                  const Icon(Icons.calendar_month),
                ],
              ),
              onTap: () async {
                final picked = await pickDate(
                  context,
                  initial: _targetDate,
                  profile: DateRangeProfile.event,
                );
                if (picked != null) setState(() => _targetDate = picked);
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _budget,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.moveFormBudgetLabel,
                suffixText: '€',
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                return parseGermanAmountToCents(v) == null
                    ? l10n.moveFormInvalidAmount
                    : null;
              },
            ),
            if (_existing != null) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: InputDecoration(labelText: l10n.moveSectionStatus),
                items: [
                  for (final s in ['planning', 'active', 'done', 'archived'])
                    DropdownMenuItem(
                      value: s,
                      child: Text(moveStatusLabel(l10n, s)),
                    ),
                ],
                onChanged: (v) => setState(() => _status = v ?? _status),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? l10n.moveFormSaving : l10n.save),
            ),
            if (_existing == null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  l10n.moveFormChecklistNote,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
