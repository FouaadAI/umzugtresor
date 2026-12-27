/// Formular: Übergabe anlegen oder bearbeiten (nur solange nicht
/// unterschrieben). Pflichtfelder: Typ, Adresse, Datum.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/user_error.dart';
import 'handover_presets_screen.dart';

class HandoverFormScreen extends ConsumerStatefulWidget {
  const HandoverFormScreen({super.key, this.id});

  /// null = neu anlegen, sonst bearbeiten.
  final String? id;

  @override
  ConsumerState<HandoverFormScreen> createState() => _HandoverFormScreenState();
}

class _HandoverFormScreenState extends ConsumerState<HandoverFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _address = TextEditingController();
  final _landlord = TextEditingController();
  final _tenant = TextEditingController();
  final _notes = TextEditingController();
  String _type = 'move_in';
  String? _presetId;
  DateTime _date = DateTime.now();
  HandoverRow? _existing;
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
    final dao = ref.read(handoverDaoProvider);
    final existing = await dao.getHandover(widget.id!);
    if (!mounted) return;
    if (existing == null) {
      showMessage(context, 'Übergabe nicht gefunden.');
      context.go('/handover');
      return;
    }
    _existing = existing;
    _type = existing.type;
    _address.text = existing.propertyAddress;
    _landlord.text = existing.landlordName;
    _tenant.text = existing.tenantName;
    _notes.text = existing.notes;
    _date = DateTime.fromMillisecondsSinceEpoch(existing.handoverDate);
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _address.dispose();
    _landlord.dispose();
    _tenant.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final dao = ref.read(handoverDaoProvider);
    try {
      if (_existing == null) {
        final created = await dao.createHandover(
          type: _type,
          propertyAddress: _address.text.trim(),
          handoverDate: _date,
          landlordName: _landlord.text.trim(),
          tenantName: _tenant.text.trim(),
          notes: _notes.text.trim(),
        );
        // Gewähltes Wohnungs-Preset (Paket 3): Räume + Zähler der neuen
        // Übergabe vorbefüllen (ersetzt die Standardräume).
        if (_presetId != null) {
          final preset = await dao.getPreset(_presetId!);
          if (preset != null) {
            await dao.applyPresetToHandover(
              handover: created,
              preset: preset,
            );
          }
        }
        if (mounted) context.go('/handover/${created.id}');
      } else {
        await dao.updateHandover(_existing!.copyWith(
          type: _type,
          propertyAddress: _address.text.trim(),
          handoverDate: _date.millisecondsSinceEpoch,
          landlordName: _landlord.text.trim(),
          tenantName: _tenant.text.trim(),
          notes: _notes.text.trim(),
        ));
        if (mounted) context.go('/handover/${_existing!.id}');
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
    final locked = _existing?.signedAt != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Neue Übergabe' : 'Übergabe bearbeiten'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (locked)
              const Card(
                child: ListTile(
                  leading: Icon(Icons.lock),
                  title: Text('Unterschrieben und gesperrt'),
                  subtitle: Text(
                    'Diese Übergabe kann nicht mehr geändert werden. '
                    'Für Korrekturen bitte eine neue Version erstellen.',
                  ),
                ),
              ),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'move_in', label: Text('Einzug')),
                ButtonSegment(value: 'move_out', label: Text('Auszug')),
              ],
              selected: {_type},
              onSelectionChanged: locked
                  ? null
                  : (s) => setState(() => _type = s.first),
            ),
            const SizedBox(height: 16),
            if (_existing == null) ...[
              Consumer(
                builder: (context, ref, _) {
                  final presets = ref.watch(handoverPresetsProvider);
                  final items = presets.valueOrNull ?? const <HandoverPresetRow>[];
                  if (items.isEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DropdownButtonFormField<String?>(
                      initialValue: _presetId,
                      decoration: const InputDecoration(
                        labelText: 'Wohnungs-Preset (optional)',
                        helperText:
                            'Füllt Räume und Zähler der neuen Übergabe vor',
                      ),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('Kein Preset — Standardräume'),
                        ),
                        for (final p in items)
                          DropdownMenuItem<String?>(
                            value: p.id,
                            child: Text(p.name),
                          ),
                      ],
                      onChanged: (v) => setState(() => _presetId = v),
                    ),
                  );
                },
              ),
            ],
            TextFormField(
              controller: _address,
              enabled: !locked,
              decoration: const InputDecoration(
                labelText: 'Adresse der Wohnung *',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Bitte Adresse eingeben' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _tenant,
              enabled: !locked,
              decoration: const InputDecoration(labelText: 'Mieter/in'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _landlord,
              enabled: !locked,
              decoration: const InputDecoration(labelText: 'Vermieter/in'),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Datum der Übergabe'),
              subtitle: Text(formatDateLabel(_date)),
              trailing: const Icon(Icons.calendar_month),
              onTap: locked
                  ? null
                  : () async {
                      final picked = await pickDate(
                        context,
                        initial: _date,
                        profile: DateRangeProfile.event,
                      );
                      if (picked != null) setState(() => _date = picked);
                    },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              enabled: !locked,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Anmerkungen'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: (locked || _saving) ? null : _save,
              child: Text(_saving ? 'Speichern …' : 'Speichern'),
            ),
          ],
        ),
      ),
    );
  }
}
