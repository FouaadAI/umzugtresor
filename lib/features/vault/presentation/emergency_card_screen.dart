/// Notfallkarte: Formular für die Singleton-Karte + PDF-Export/-Vorschau.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/emergency_pdf.dart';

class EmergencyCardScreen extends ConsumerStatefulWidget {
  const EmergencyCardScreen({super.key});

  @override
  ConsumerState<EmergencyCardScreen> createState() =>
      _EmergencyCardScreenState();
}

class _EmergencyCardScreenState extends ConsumerState<EmergencyCardScreen> {
  final _fullName = TextEditingController();
  final _bloodType = TextEditingController();
  final _allergies = TextEditingController();
  final _medications = TextEditingController();
  final _contact1 = TextEditingController();
  final _contact2 = TextEditingController();
  final _insurance = TextEditingController();
  final _policyNumber = TextEditingController();
  final _notes = TextEditingController();
  bool _loaded = false;
  bool _showPdf = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final card = await ref.read(vaultDaoProvider).getEmergencyCard();
    if (!mounted) return;
    if (card != null) {
      _fullName.text = card.fullName;
      _bloodType.text = card.bloodType;
      _allergies.text = card.allergies;
      _medications.text = card.medications;
      _contact1.text = card.emergencyContact1;
      _contact2.text = card.emergencyContact2;
      _insurance.text = card.healthInsurance;
      _policyNumber.text = card.policyNumber;
      _notes.text = card.notes;
    }
    setState(() => _loaded = true);
  }

  @override
  void dispose() {
    for (final c in [
      _fullName,
      _bloodType,
      _allergies,
      _medications,
      _contact1,
      _contact2,
      _insurance,
      _policyNumber,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  EmergencyCardData _data() => EmergencyCardData(
        fullName: _fullName.text.trim(),
        bloodType: _bloodType.text.trim(),
        allergies: _allergies.text.trim(),
        medications: _medications.text.trim(),
        emergencyContact1: _contact1.text.trim(),
        emergencyContact2: _contact2.text.trim(),
        healthInsurance: _insurance.text.trim(),
        policyNumber: _policyNumber.text.trim(),
        notes: _notes.text.trim(),
      );

  /// Export „Nur Notkontakte": schlanke Karte mit ausschließlich
  /// Name + Notkontakten — keine Gesundheits-/Versicherungsdaten.
  Future<void> _shareContactsOnly() async {
    final l10n = context.l10n;
    await _save();
    final bytes = await buildEmergencyContactsPdf(_data());
    final mediaStore = ref.read(mediaStoreProvider);
    final file = await mediaStore.writeAtomic(
      'exports/notfallkarte-nur-kontakte.pdf',
      bytes,
    );
    await shareFile(file.path,
        subject: l10n.emergencyContactsOnlySubject);
  }

  Future<void> _save() async {
    final d = _data();
    await ref.read(vaultDaoProvider).saveEmergencyCard(
          fullName: d.fullName,
          bloodType: d.bloodType,
          allergies: d.allergies,
          medications: d.medications,
          emergencyContact1: d.emergencyContact1,
          emergencyContact2: d.emergencyContact2,
          healthInsurance: d.healthInsurance,
          policyNumber: d.policyNumber,
          notes: d.notes,
        );
    if (mounted) showMessage(context, context.l10n.emergencySaved);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.emergencyTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: l10n.emergencySharePdfTooltip,
            onPressed: () async {
              await _save();
              final bytes = await buildEmergencyCardPdf(_data());
              final mediaStore = ref.read(mediaStoreProvider);
              final file = await mediaStore.writeAtomic(
                'exports/notfallkarte.pdf',
                bytes,
              );
              await shareFile(file.path, subject: l10n.emergencyTitle);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(l10n.edit)),
              ButtonSegment(value: true, label: Text(l10n.emergencyPdfPreviewTab)),
            ],
            selected: {_showPdf},
            onSelectionChanged: (s) => setState(() => _showPdf = s.first),
          ),
          Expanded(
            child: _showPdf
                ? PdfPreview(
                    build: (_) => buildEmergencyCardPdf(_data()),
                    canChangePageFormat: false,
                    canChangeOrientation: false,
                    canDebug: false,
                    pdfFileName: 'notfallkarte.pdf',
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.warning_amber_outlined),
                          title: Text(l10n.emergencySensitiveTitle),
                          subtitle: Text(l10n.emergencySensitiveText),
                        ),
                      ),
                      _field(_fullName, l10n.emergencyNameLabel),
                      _field(_bloodType, l10n.emergencyBloodTypeLabel),
                      _field(_allergies, l10n.emergencyAllergiesLabel),
                      _field(_medications, l10n.emergencyMedicationsLabel),
                      _field(_contact1, l10n.emergencyContact1Label),
                      _field(_contact2, l10n.emergencyContact2Label),
                      _field(_insurance, l10n.emergencyInsuranceLabel),
                      _field(_policyNumber, l10n.emergencyPolicyNumberLabel),
                      _field(_notes, l10n.emergencyNotesLabel),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _save,
                        child: Text(l10n.save),
                      ),
                      const SizedBox(height: 24),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.contacts_outlined),
                          title: Text(l10n.emergencyContactsOnlyTitle),
                          subtitle: Text(l10n.emergencyContactsOnlyText),
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _shareContactsOnly,
                        icon: const Icon(Icons.share_outlined),
                        label: Text(l10n.emergencyShareContactsOnly),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
