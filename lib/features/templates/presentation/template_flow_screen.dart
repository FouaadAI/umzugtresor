/// Vorlagen-Ablauf (Spezifikation §10.10): 1) Design-Auswahl mit
/// Vorschau-Karten, 2) generisches Formular aus den Feld-Definitionen,
/// 3) bei Brief-Typen Text-Editor mit dem generierten Text, 4) Ergebnis
/// mit PDF-Vorschau, Teilen/Export, „Im Tresor speichern" und
/// „Design wechseln" mit denselben Daten.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:uuid/uuid.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/template_pdf.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../domain/template_definitions.dart';

/// Lädt ein gespeichertes Dokument und öffnet den Ablauf mit seinen Daten.
class TemplateDocScreen extends ConsumerWidget {
  const TemplateDocScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<TemplateDocumentRow?>(
      future: ref.read(templateDaoProvider).getDocument(id),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final doc = snapshot.data;
        if (doc == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Dokument nicht gefunden')),
            body: const Center(
              child: Text('Dieses Dokument existiert nicht mehr.'),
            ),
          );
        }
        final data = jsonDecode(doc.dataJson) as Map<String, dynamic>;
        return TemplateFlowScreen(
          typeId: doc.templateId,
          existingId: doc.id,
          initialDesignId: doc.designId,
          initialData: data,
          initialVaultDocumentId: doc.vaultDocumentId,
        );
      },
    );
  }
}

class TemplateFlowScreen extends ConsumerStatefulWidget {
  const TemplateFlowScreen({
    super.key,
    required this.typeId,
    this.existingId,
    this.initialDesignId,
    this.initialData,
    this.initialVaultDocumentId,
  });

  final String typeId;
  final String? existingId;
  final String? initialDesignId;
  final Map<String, dynamic>? initialData;
  final String? initialVaultDocumentId;

  @override
  ConsumerState<TemplateFlowScreen> createState() =>
      _TemplateFlowScreenState();
}

class _TemplateFlowScreenState extends ConsumerState<TemplateFlowScreen> {
  late final TemplateDefinition _def;
  int _step = 0;
  late String _designId;
  String? _docId;
  String? _vaultDocumentId;
  bool _savingToVault = false;

  final Map<String, TextEditingController> _controllers = {};
  final Map<String, TextEditingController> _customControllers = {};
  final Set<String> _customSelectActive = {};
  final Map<String, List<Map<String, TextEditingController>>> _entries = {};
  final List<Map<String, TextEditingController>> _items = [];
  final TextEditingController _textController = TextEditingController();
  Uint8List? _photoBytes;
  Future<Uint8List>? _pdfFuture;

  bool get _hasTextStep =>
      _def.kind == TemplateKind.letter ||
      _def.kind == TemplateKind.protocol ||
      _def.kind == TemplateKind.invitation ||
      _def.kind == TemplateKind.receipt;

  @override
  void initState() {
    super.initState();
    _def = templateById(widget.typeId);
    _designId = widget.initialDesignId ?? _def.designs.first.id;
    _docId = widget.existingId;
    _vaultDocumentId = widget.initialVaultDocumentId;
    final data = widget.initialData ?? const <String, dynamic>{};
    for (final field in _def.fields) {
      switch (field.type) {
        case TemplateFieldType.entries:
          _entries[field.key] = [
            for (final e in dataEntries(data, field.key))
              {
                for (final sub in field.entryFields)
                  sub.key: TextEditingController(text: e[sub.key] ?? ''),
              },
          ];
          if (_entries[field.key]!.isEmpty) _addEntry(field, silent: true);
        case TemplateFieldType.items:
          for (final item in invoiceItemsFromData(data)) {
            _items.add(_newItemControllers(
              description: item.description,
              quantity: formatQuantity(item.quantity),
              price: formatCentsDe(item.unitPriceCents),
            ));
          }
          if (_items.isEmpty) _items.add(_newItemControllers());
        default:
          _controllers[field.key] =
              TextEditingController(text: dataString(data, field.key));
          if (field.key == 'mwst_satz' &&
              _controllers[field.key]!.text.isEmpty) {
            _controllers[field.key]!.text = '19';
          }
          if (field.key == 'kleinunternehmer' &&
              _controllers[field.key]!.text.isEmpty) {
            _controllers[field.key]!.text = 'Nein';
          }
          // Auswahlfeld mit „Eigener Satz": Ein gespeicherter Wert
          // außerhalb der Vorgaben aktiviert das Zahlenfeld.
          if (field.type == TemplateFieldType.select &&
              field.options.contains(vatCustomOption)) {
            final stored = _controllers[field.key]!.text;
            if (stored.isNotEmpty && !field.options.contains(stored)) {
              _customSelectActive.add(field.key);
              _customControllers[field.key] =
                  TextEditingController(text: stored);
            }
          }
      }
    }
    if (data['dokumenttext'] is String &&
        (data['dokumenttext'] as String).isNotEmpty) {
      _textController.text = data['dokumenttext'] as String;
    }
    if (_def.kind == TemplateKind.cv) _loadPhoto();
  }

  Map<String, TextEditingController> _newItemControllers({
    String description = '',
    String quantity = '1',
    String price = '',
  }) =>
      {
        'beschreibung': TextEditingController(text: description),
        'menge': TextEditingController(text: quantity),
        'einzelpreis': TextEditingController(text: price),
      };

  void _addEntry(TemplateFieldDef field, {bool silent = false}) {
    _entries[field.key]!.add({
      for (final sub in field.entryFields)
        sub.key: TextEditingController(),
    });
    if (!silent) setState(() {});
  }

  Future<void> _loadPhoto() async {
    final path = _controllers['foto_pfad']?.text.trim() ?? '';
    if (path.isEmpty) return;
    try {
      final bytes = await ref.read(mediaStoreProvider).readBytes(path);
      if (mounted) setState(() => _photoBytes = Uint8List.fromList(bytes));
    } catch (_) {
      // Foto fehlt: CV wird ohne Foto exportiert, kein Absturz.
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    for (final list in _entries.values) {
      for (final entry in list) {
        for (final c in entry.values) {
          c.dispose();
        }
      }
    }
    for (final item in _items) {
      for (final c in item.values) {
        c.dispose();
      }
    }
    for (final c in _customControllers.values) {
      c.dispose();
    }
    _textController.dispose();
    super.dispose();
  }

  Map<String, dynamic> _collectData() {
    final data = <String, dynamic>{};
    for (final field in _def.fields) {
      switch (field.type) {
        case TemplateFieldType.entries:
          data[field.key] = [
            for (final entry in _entries[field.key]!)
              {
                for (final sub in field.entryFields)
                  sub.key: entry[sub.key]!.text.trim(),
              },
          ]..removeWhere(
              (e) => e.values.every((v) => v.isEmpty));
        case TemplateFieldType.items:
          data[field.key] = [
            for (final item in _items)
              {
                'beschreibung': item['beschreibung']!.text.trim(),
                'menge': double.tryParse(
                        item['menge']!.text.trim().replaceAll(',', '.')) ??
                    1,
                'einzelpreis_cents': parseGermanAmountToCents(
                        item['einzelpreis']!.text.trim()) ??
                    0,
              },
          ]..removeWhere((e) => (e['beschreibung'] as String).isEmpty);
        default:
          data[field.key] = _controllers[field.key]!.text.trim();
      }
    }
    if (_hasTextStep && _textController.text.isNotEmpty) {
      data['dokumenttext'] = _textController.text;
    }
    return data;
  }

  String _titleFor(Map<String, dynamic> data) {
    final name = dataString(data, 'name');
    if (_def.id == 'cv' && name.isNotEmpty) return 'Lebenslauf $name';
    final nummer = dataString(data, 'rechnungsnummer');
    if (nummer.isNotEmpty) return '${_def.title} $nummer';
    return _def.title;
  }

  bool _validateForm() {
    final data = _collectData();
    for (final field in _def.fields) {
      if (!field.required) continue;
      if (field.type == TemplateFieldType.items) {
        if (invoiceItemsFromData(data).isEmpty) {
          showMessage(context, 'Bitte mindestens eine Position ausfüllen.');
          return false;
        }
      } else if (field.type == TemplateFieldType.entries) {
        if (dataEntries(data, field.key).isEmpty) {
          showMessage(context, 'Bitte „${field.label}" ausfüllen.');
          return false;
        }
      } else if (dataString(data, field.key).isEmpty) {
        showMessage(context, 'Pflichtfeld fehlt: ${field.label}');
        return false;
      }
    }
    return true;
  }

  Future<void> _goToResult() async {
    if (!_validateForm()) return;
    final data = _collectData();
    if (_hasTextStep) {
      data['dokumenttext'] = _textController.text;
    }
    // Dokument persistieren (anlegen oder aktualisieren), damit es in
    // „Meine Dokumente" weiterbearbeitet werden kann.
    final dao = ref.read(templateDaoProvider);
    final title = _titleFor(data);
    if (_docId == null) {
      final created = await dao.createDocument(
        templateId: _def.id,
        designId: _designId,
        title: title,
        dataJson: jsonEncode(data),
      );
      _docId = created.id;
    } else {
      final existing = await dao.getDocument(_docId!);
      if (existing != null) {
        await dao.updateDocument(existing.copyWith(
          designId: _designId,
          title: title,
          dataJson: jsonEncode(data),
        ));
      }
    }
    if (!mounted) return;
    setState(() {
      _pdfFuture = buildTemplatePdf(
        definition: _def,
        designId: _designId,
        data: data,
        editedText: _hasTextStep ? _textController.text : null,
        photoBytes: _photoBytes,
      );
      _step = _hasTextStep ? 3 : 2;
    });
  }

  void _nextFromDesign() => setState(() => _step = 1);

  void _nextFromForm() {
    if (!_validateForm()) return;
    if (_hasTextStep) {
      if (_textController.text.isEmpty) {
        _textController.text =
            generateDocumentText(_def, _collectData());
      }
      setState(() => _step = 2);
    } else {
      _goToResult();
    }
  }

  Future<void> _pickPhoto() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    final file = result?.files.single;
    if (file?.bytes == null) return;
    final id = const Uuid().v4();
    final ext = (file!.extension ?? 'jpg').toLowerCase();
    final relPath =
        ref.read(mediaStoreProvider).mediaRelativePath(id, ext);
    await ref.read(mediaStoreProvider).writeAtomic(relPath, file.bytes!);
    if (!mounted) return;
    setState(() {
      _controllers['foto_pfad']!.text = relPath;
      _photoBytes = file.bytes;
    });
    showMessage(context, 'Foto übernommen.');
  }

  Future<void> _saveToVault() async {
    if (_pdfFuture == null || _docId == null) return;
    setState(() => _savingToVault = true);
    try {
      final bytes = await _pdfFuture!;
      final mediaStore = ref.read(mediaStoreProvider);
      final id = const Uuid().v4();
      final relPath = mediaStore.mediaRelativePath(id, 'pdf');
      await mediaStore.writeAtomic(relPath, bytes);
      final vaultDoc = await ref.read(vaultDaoProvider).addDocument(
            title: _titleFor(_collectData()),
            category: 'other',
            filePath: relPath,
            fileSha256: sha256.convert(bytes).toString(),
            mimeType: 'application/pdf',
            fileSizeBytes: bytes.length,
          );
      await ref
          .read(templateDaoProvider)
          .setVaultDocumentId(_docId!, vaultDoc.id);
      if (!mounted) return;
      setState(() => _vaultDocumentId = vaultDoc.id);
      showMessage(context, 'PDF im Tresor gespeichert.');
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Speichern fehlgeschlagen: $e');
      }
    } finally {
      if (mounted) setState(() => _savingToVault = false);
    }
  }

  Future<void> _sharePdf() async {
    if (_pdfFuture == null) return;
    final bytes = await _pdfFuture!;
    final file = await ref.read(mediaStoreProvider).writeAtomic(
          'exports/vorlage-${_def.id}.pdf',
          bytes,
        );
    await shareFile(file.path, subject: _def.title);
  }

  Future<void> _exportPdf() async {
    if (_pdfFuture == null) return;
    final bytes = await _pdfFuture!;
    final file = await ref.read(mediaStoreProvider).writeAtomic(
          'exports/vorlage-${_def.id}.pdf',
          bytes,
        );
    final outcome = await exportBytesViaSaf(
      fileName: 'vorlage-${_def.id}.pdf',
      bytes: bytes,
      fallbackSharePath: file.path,
    );
    if (!mounted) return;
    showMessage(
      context,
      switch (outcome) {
        ExportOutcome.saved => 'PDF gespeichert.',
        ExportOutcome.shared => 'PDF wurde geteilt.',
        ExportOutcome.cancelled => 'Export abgebrochen.',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final steps = _hasTextStep
        ? ['Design', 'Formular', 'Text', 'PDF']
        : ['Design', 'Formular', 'PDF'];
    return Scaffold(
      appBar: AppBar(
        title: Text(_def.title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              'Schritt ${_step + 1} von ${steps.length}: ${steps[_step]}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ),
      body: switch (_step) {
        0 => _buildDesignStep(),
        1 => _buildFormStep(),
        2 => _hasTextStep ? _buildTextStep() : _buildResultStep(),
        _ => _buildResultStep(),
      },
    );
  }

  // -------------------------------------------------------------- Schritt 1
  Widget _buildDesignStep() {
    return RadioGroup<String>(
      groupValue: _designId,
      onChanged: (v) {
        if (v == null) return;
        setState(() => _designId = v);
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Wähle zuerst ein Design. Du kannst es später mit '
              'denselben Daten wechseln.'),
          if (_def.legalHint) ...[
            const SizedBox(height: 12),
            const Card(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text(templateLegalHintText),
              ),
            ),
          ],
          const SizedBox(height: 12),
          for (final design in _def.designs)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: _designId == design.id
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outlineVariant,
                  width: _designId == design.id ? 2 : 1,
                ),
              ),
              child: InkWell(
                onTap: () => setState(() => _designId = design.id),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      DesignMiniature(designId: design.id, defId: _def.id),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(design.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            Text(design.description),
                          ],
                        ),
                      ),
                      Radio<String>(
                        value: design.id,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          FilledButton(
            onPressed: _nextFromDesign,
            child: const Text('Weiter zum Formular'),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------- Schritt 2
  Widget _buildFormStep() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final field in _def.fields) ...[
          _buildField(field),
          const SizedBox(height: 12),
        ],
        if (_def.kind == TemplateKind.invoice)
          _buildTotalsPreview(),
        Row(
          children: [
            OutlinedButton(
              onPressed: () => setState(() => _step = 0),
              child: const Text('Design'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _nextFromForm,
                child: Text(_hasTextStep
                    ? 'Weiter zum Text'
                    : 'PDF erstellen'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildField(TemplateFieldDef field) {
    switch (field.type) {
      case TemplateFieldType.entries:
        final entries = _entries[field.key]!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(field.label),
            for (var i = 0; i < entries.length; i++)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Eintrag ${i + 1}')),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: 'Eintrag entfernen',
                            onPressed: entries.length <= 1
                                ? null
                                : () => setState(() => entries.removeAt(i)),
                          ),
                        ],
                      ),
                      for (final sub in field.entryFields) ...[
                        TextField(
                          controller: entries[i][sub.key],
                          maxLines:
                              sub.type == TemplateFieldType.multiline ? 3 : 1,
                          decoration: InputDecoration(labelText: sub.label),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ],
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: () => _addEntry(field),
              icon: const Icon(Icons.add),
              label: Text('${field.label}: Eintrag hinzufügen'),
            ),
          ],
        );
      case TemplateFieldType.items:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader('Positionen'),
            for (var i = 0; i < _items.length; i++)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Position ${i + 1}')),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: 'Position entfernen',
                            onPressed: _items.length <= 1
                                ? null
                                : () => setState(() => _items.removeAt(i)),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _items[i]['beschreibung'],
                        decoration: const InputDecoration(
                            labelText: 'Beschreibung'),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _items[i]['menge'],
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              decoration: const InputDecoration(
                                  labelText: 'Menge'),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _items[i]['einzelpreis'],
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              decoration: const InputDecoration(
                                  labelText: 'Einzelpreis',
                                  suffixText: '€'),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: () =>
                  setState(() => _items.add(_newItemControllers())),
              icon: const Icon(Icons.add),
              label: const Text('Position hinzufügen'),
            ),
          ],
        );
      case TemplateFieldType.select:
        final controller = _controllers[field.key]!;
        final hasCustom = field.options.contains(vatCustomOption);
        final customActive =
            hasCustom && _customSelectActive.contains(field.key);
        final dropdown = DropdownButtonFormField<String>(
          initialValue: customActive
              ? vatCustomOption
              : (controller.text.isEmpty ? null : controller.text),
          decoration: InputDecoration(
            labelText: field.required ? '${field.label} *' : field.label,
          ),
          items: [
            for (final option in field.options)
              DropdownMenuItem(value: option, child: Text(option)),
          ],
          onChanged: (v) {
            if (v == null) return;
            setState(() {
              if (hasCustom && v == vatCustomOption) {
                // „Eigener Satz": Zahlenfeld einblenden; der dort
                // eingegebene Wert wird gespeichert und verwendet.
                _customSelectActive.add(field.key);
                final custom = _customControllers.putIfAbsent(
                    field.key, () => TextEditingController());
                controller.text = custom.text;
              } else {
                _customSelectActive.remove(field.key);
                controller.text = v;
              }
            });
          },
        );
        if (!customActive) return dropdown;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            dropdown,
            const SizedBox(height: 8),
            TextField(
              controller: _customControllers[field.key],
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Eigener Satz (in Prozent)',
                hintText: 'z. B. 8,5',
              ),
              onChanged: (v) => controller.text = v,
            ),
          ],
        );
      case TemplateFieldType.date:
        final controller = _controllers[field.key]!;
        return TextField(
          controller: controller,
          readOnly: true,
          decoration: InputDecoration(
            labelText: field.required ? '${field.label} *' : field.label,
            hintText: field.hint,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
          ),
          onTap: () async {
            final parsed = DateTime.tryParse(controller.text);
            final picked = await pickDate(
              context,
              initial: parsed,
              profile: field.key == 'geburtsdatum'
                  ? DateRangeProfile.birthOrPast
                  : DateRangeProfile.contract,
            );
            if (picked != null) {
              setState(() => controller.text =
                  '${picked.year.toString().padLeft(4, '0')}-'
                  '${picked.month.toString().padLeft(2, '0')}-'
                  '${picked.day.toString().padLeft(2, '0')}');
            }
          },
        );
      default:
        final isPhoto = field.key == 'foto_pfad';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controllers[field.key],
              maxLines: field.type == TemplateFieldType.multiline ? 4 : 1,
              decoration: InputDecoration(
                labelText:
                    field.required ? '${field.label} *' : field.label,
                hintText: field.hint,
              ),
            ),
            if (isPhoto) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickPhoto,
                    icon: const Icon(Icons.photo_outlined),
                    label: const Text('Foto auswählen'),
                  ),
                  if (_photoBytes != null) ...[
                    const SizedBox(width: 12),
                    Image.memory(_photoBytes!,
                        width: 40, height: 52, fit: BoxFit.cover),
                  ],
                ],
              ),
            ],
          ],
        );
    }
  }

  Widget _buildTotalsPreview() {
    final totals = invoiceTotalsFromData(_collectData());
    return Card(
      child: ListTile(
        title: Text(
            'Netto ${formatCentsDeWithCurrency(totals.netCents)} · '
            'MwSt. ${formatCentsDeWithCurrency(totals.vatCents)}'),
        subtitle: Text(totals.smallBusiness
            ? 'Kleinunternehmer (§ 19 UStG): keine MwSt.'
            : 'Gesamt: ${formatCentsDeWithCurrency(totals.grossCents)}'),
      ),
    );
  }

  // -------------------------------------------------------------- Schritt 3
  Widget _buildTextStep() {
    return Column(
      children: [
        if (_def.legalHint)
          const MaterialBanner(
            content: Text(templateLegalHintText),
            leading: Icon(Icons.info_outline),
            actions: [SizedBox.shrink()],
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _textController,
              expands: true,
              maxLines: null,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                labelText: 'Dokumenttext (frei editierbar)',
                alignLabelWithHint: true,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              OutlinedButton(
                onPressed: () => setState(() => _step = 1),
                child: const Text('Formular'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _goToResult,
                  child: const Text('PDF erstellen'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------- Schritt 4
  Widget _buildResultStep() {
    return Column(
      children: [
        if (_vaultDocumentId != null)
          const MaterialBanner(
            content: Text('Dieses PDF ist im Tresor gespeichert.'),
            leading: Icon(Icons.lock_outline),
            actions: [SizedBox.shrink()],
          ),
        Expanded(
          child: _pdfFuture == null
              ? const Center(child: CircularProgressIndicator())
              : PdfPreview(
                  build: (format) => _pdfFuture!,
                  canChangePageFormat: false,
                  canChangeOrientation: false,
                  canDebug: false,
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: _sharePdf,
                icon: const Icon(Icons.share_outlined),
                label: const Text('Teilen'),
              ),
              OutlinedButton.icon(
                onPressed: _exportPdf,
                icon: const Icon(Icons.save_alt_outlined),
                label: const Text('Exportieren'),
              ),
              OutlinedButton.icon(
                onPressed: _savingToVault ? null : _saveToVault,
                icon: const Icon(Icons.lock_outline),
                label: Text(_vaultDocumentId == null
                    ? 'Im Tresor speichern'
                    : 'Erneut im Tresor speichern'),
              ),
              OutlinedButton.icon(
                onPressed: () => setState(() => _step = 0),
                icon: const Icon(Icons.palette_outlined),
                label: const Text('Design wechseln'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Stilisierte Miniatur eines Designs (keine PDF-Vorschau): Kopfbalken,
/// Sidebar oder Titelblock je nach Design, in der Akzentfarbe.
class DesignMiniature extends StatelessWidget {
  const DesignMiniature({super.key, required this.designId, required this.defId});

  final String designId;
  final String defId;

  @override
  Widget build(BuildContext context) {
    final design = templateById(defId).designById(designId);
    final accent = Color(
        int.parse('FF${design.accentHex}', radix: 16));
    final line = Container(
      height: 3,
      margin: const EdgeInsets.only(bottom: 3),
      color: Theme.of(context).colorScheme.outlineVariant,
    );
    Widget sketch;
    if (designId == 'cv_modern') {
      sketch = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 22, height: 64, color: accent),
          const SizedBox(width: 5),
          Expanded(child: Column(children: [line, line, line, line])),
        ],
      );
    } else if (designId == 'cv_kompakt') {
      sketch = Column(
        children: [
          Container(height: 10, color: accent),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(child: Column(children: [line, line, line])),
              const SizedBox(width: 5),
              Expanded(child: Column(children: [line, line, line])),
            ],
          ),
        ],
      );
    } else if (designId.contains('modern') ||
        designId == 'cv_kreativ' ||
        designId == 'einladung_modern') {
      sketch = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 16, width: double.infinity, color: accent),
          const SizedBox(height: 5),
          line,
          line,
          line,
        ],
      );
    } else if (designId == 'einladung_festlich') {
      sketch = Container(
        decoration: BoxDecoration(
          border: Border.all(color: accent, width: 1.5),
        ),
        padding: const EdgeInsets.all(6),
        child: Column(children: [
          Container(height: 8, width: 40, color: accent),
          const SizedBox(height: 5),
          line,
          line,
        ]),
      );
    } else if (designId == 'einladung_minimal') {
      sketch = Column(children: [
        const SizedBox(height: 10),
        Container(height: 6, width: 44, color: accent),
        const SizedBox(height: 8),
        line,
        line,
      ]);
    } else {
      sketch = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 5, width: 44, color: accent),
          const SizedBox(height: 3),
          Container(height: 2, color: accent),
          const SizedBox(height: 5),
          line,
          line,
          line,
        ],
      );
    }
    return Container(
      width: 76,
      height: 76,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(6),
      ),
      child: sketch,
    );
  }
}
