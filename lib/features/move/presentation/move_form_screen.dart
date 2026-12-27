/// Formular: Umzug anlegen oder bearbeiten.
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
import '../../../core/utils/user_error.dart';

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
      showMessage(context, 'Umzug nicht gefunden.');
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
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Neuer Umzug' : 'Umzug bearbeiten'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Titel *'),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Bitte Titel eingeben'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _oldAddress,
              decoration: const InputDecoration(labelText: 'Alte Adresse'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _newAddress,
              decoration: const InputDecoration(labelText: 'Neue Adresse'),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Umzugstag'),
              subtitle: Text(
                _targetDate == null
                    ? 'Noch nicht festgelegt (Checklisten-Fristen brauchen ihn)'
                    : formatDateLabel(_targetDate),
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
              decoration: const InputDecoration(
                labelText: 'Budget (optional)',
                suffixText: '€',
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                return parseGermanAmountToCents(v) == null
                    ? 'Kein gültiger Betrag'
                    : null;
              },
            ),
            if (_existing != null) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(
                    value: 'planning',
                    child: Text('In Planung'),
                  ),
                  DropdownMenuItem(value: 'active', child: Text('Aktiv')),
                  DropdownMenuItem(value: 'done', child: Text('Abgeschlossen')),
                  DropdownMenuItem(
                    value: 'archived',
                    child: Text('Archiviert'),
                  ),
                ],
                onChanged: (v) => setState(() => _status = v ?? _status),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Speichern …' : 'Speichern'),
            ),
            if (_existing == null)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  'Beim Anlegen wird die deutsche Umzugscheckliste mit '
                  'relativen Fristen zum Umzugstag automatisch erstellt.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
