/// Notfallkarte: Formular für die Singleton-Karte + PDF-Export/-Vorschau.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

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
    await _save();
    final bytes = await buildEmergencyContactsPdf(_data());
    final mediaStore = ref.read(mediaStoreProvider);
    final file = await mediaStore.writeAtomic(
      'exports/notfallkarte-nur-kontakte.pdf',
      bytes,
    );
    await shareFile(file.path, subject: 'Notfallkarte — Nur Notkontakte');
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
    if (mounted) showMessage(context, 'Notfallkarte gespeichert.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notfallkarte'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'PDF teilen',
            onPressed: () async {
              await _save();
              final bytes = await buildEmergencyCardPdf(_data());
              final mediaStore = ref.read(mediaStoreProvider);
              final file = await mediaStore.writeAtomic(
                'exports/notfallkarte.pdf',
                bytes,
              );
              await shareFile(file.path, subject: 'Notfallkarte');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Bearbeiten')),
              ButtonSegment(value: true, label: Text('PDF-Vorschau')),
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
                      const Card(
                        child: ListTile(
                          leading: Icon(Icons.warning_amber_outlined),
                          title: Text('Sensible Daten'),
                          subtitle: Text(
                            'Die Notfallkarte enthält Gesundheitsdaten. '
                            'Sie bleibt auf dem Gerät — teile das PDF nur '
                            'bewusst mit vertrauenswürdigen Personen.',
                          ),
                        ),
                      ),
                      _field(_fullName, 'Name'),
                      _field(_bloodType, 'Blutgruppe'),
                      _field(_allergies, 'Allergien / Unverträglichkeiten'),
                      _field(_medications, 'Medikamente'),
                      _field(_contact1, 'Notfallkontakt 1 (Name, Telefon)'),
                      _field(_contact2, 'Notfallkontakt 2 (Name, Telefon)'),
                      _field(_insurance, 'Krankenversicherung'),
                      _field(_policyNumber, 'Versichertennummer'),
                      _field(_notes, 'Weitere Hinweise'),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _save,
                        child: const Text('Speichern'),
                      ),
                      const SizedBox(height: 24),
                      const Card(
                        child: ListTile(
                          leading: Icon(Icons.contacts_outlined),
                          title: Text('Export: Nur Notkontakte'),
                          subtitle: Text(
                            'Erzeugt eine reduzierte Karte zum Teilen, '
                            'die ausschließlich Name und die beiden '
                            'Notkontakte enthält — keine Blutgruppe, '
                            'keine Medikamente, keine '
                            'Versicherungsdaten.',
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _shareContactsOnly,
                        icon: const Icon(Icons.share_outlined),
                        label: const Text(
                          'Nur Notkontakte als PDF teilen',
                        ),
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
