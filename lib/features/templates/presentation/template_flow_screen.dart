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

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/template_pdf.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../domain/cv_typography.dart';
import '../domain/template_definitions.dart';
import '../../../core/utils/user_error.dart';

/// Lokalisierte Anzeige eines Schriftgewichts (§10.20); die
/// Enum-Labels in cv_typography.dart bleiben die internen Werte.
String cvFontWeightLabel(AppLocalizations l10n, CvFontWeight weight) =>
    switch (weight) {
      CvFontWeight.thin => l10n.tplWeightThin,
      CvFontWeight.light => l10n.tplWeightLight,
      CvFontWeight.regular => l10n.tplWeightRegular,
      CvFontWeight.medium => l10n.tplWeightMedium,
      CvFontWeight.bold => l10n.tplWeightBold,
    };

/// Lokalisierte Anzeige der Kopf-Ausrichtung (§10.20).
String cvHeaderAlignLabel(AppLocalizations l10n, CvHeaderAlign align) =>
    switch (align) {
      CvHeaderAlign.left => l10n.tplAlignLeft,
      CvHeaderAlign.center => l10n.tplAlignCenter,
    };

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
            appBar: AppBar(title: Text(context.l10n.tplDocumentNotFound)),
            body: Center(
              child: Text(context.l10n.tplDocumentGone),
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
  late CvTypography _typo;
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
    _typo = CvTypography.fromJson(
      data['typografie'],
      design: _def.designById(_designId),
    );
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
    if (_def.kind == TemplateKind.cv) {
      // Typografie pro Entwurf speichern (§10.13), damit sie beim
      // erneuten Öffnen erhalten bleibt.
      data['typografie'] = _typo.toJson();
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
          showMessage(context, context.l10n.tplFillAtLeastOneItem);
          return false;
        }
      } else if (field.type == TemplateFieldType.entries) {
        if (dataEntries(data, field.key).isEmpty) {
          showMessage(context, context.l10n.tplFillField(field.label));
          return false;
        }
      } else if (dataString(data, field.key).isEmpty) {
        showMessage(context, context.l10n.tplRequiredFieldMissing(field.label));
        return false;
      }
    }
    return true;
  }

  Future<void> _goToResult() async {
    if (!_validateForm()) return;
    await _persistAndBuild();
  }

  /// Persistiert den Entwurf (anlegen oder aktualisieren) und baut die
  /// PDF-Vorschau neu. Wird vom Ergebnis-Schritt und nach einer
  /// Typografie-Änderung genutzt.
  Future<void> _persistAndBuild() async {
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
        typography: _def.kind == TemplateKind.cv ? _typo : null,
      );
      _step = _hasTextStep ? 3 : 2;
    });
  }

  /// Designwechsel setzt die Typografie auf die Voreinstellungen des
  /// neuen Designs zurück (§10.13).
  void _selectDesign(String designId) {
    if (designId == _designId) return;
    setState(() {
      _designId = designId;
      if (_def.kind == TemplateKind.cv) {
        _typo = CvTypography.defaultsFor(_def.designById(designId));
      }
    });
  }

  Future<void> _editTypography() async {
    final result = await showModalBottomSheet<CvTypography>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _CvTypoSheet(
        design: _def.designById(_designId),
        initial: _typo,
      ),
    );
    if (result == null || !mounted) return;
    setState(() => _typo = result);
    await _persistAndBuild();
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
    showMessage(context, context.l10n.tplPhotoTaken);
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
      showMessage(context, context.l10n.tplPdfSavedToVault);
    } catch (e) {
      if (mounted) {
        showMessage(context,
          operationFailedText(e, context.l10n.save, l10n: context.l10n));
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
        ExportOutcome.saved => context.l10n.tplPdfSaved,
        ExportOutcome.shared => context.l10n.tplPdfShared,
        ExportOutcome.cancelled => context.l10n.tplExportCancelled,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = _hasTextStep
        ? [l10n.tplStepDesign, l10n.tplStepForm, l10n.tplStepText, l10n.tplStepPdf]
        : [l10n.tplStepDesign, l10n.tplStepForm, l10n.tplStepPdf];
    return Scaffold(
      appBar: AppBar(
        title: Text(_def.title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              l10n.tplStepIndicator(steps[_step], _step + 1, steps.length),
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
        _selectDesign(v);
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(context.l10n.tplDesignIntro),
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
                onTap: () => _selectDesign(design.id),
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
            child: Text(context.l10n.tplContinueToForm),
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
              child: Text(context.l10n.tplStepDesign),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _nextFromForm,
                child: Text(_hasTextStep
                    ? context.l10n.tplContinueToText
                    : context.l10n.tplCreatePdf),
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
                          Expanded(child: Text(context.l10n.tplEntryNumber(i + 1))),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: context.l10n.tplRemoveEntry,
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
              label: Text(context.l10n.tplAddEntry(field.label)),
            ),
          ],
        );
      case TemplateFieldType.items:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(context.l10n.tplItems),
            for (var i = 0; i < _items.length; i++)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(context.l10n.tplItemNumber(i + 1))),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: context.l10n.tplRemoveItem,
                            onPressed: _items.length <= 1
                                ? null
                                : () => setState(() => _items.removeAt(i)),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _items[i]['beschreibung'],
                        decoration: InputDecoration(
                            labelText: context.l10n.tplItemDescription),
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
                              decoration: InputDecoration(
                                  labelText: context.l10n.tplItemQuantity),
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
                              decoration: InputDecoration(
                                  labelText: context.l10n.tplItemUnitPrice,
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
              label: Text(context.l10n.tplAddItem),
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
              decoration: InputDecoration(
                labelText: context.l10n.tplCustomRateLabel,
                hintText: context.l10n.tplCustomRateHint,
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
                    label: Text(context.l10n.tplChoosePhoto),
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
        title: Text(context.l10n.tplTotalsSummary(
            formatMoneyCents(totals.netCents, context.l10n.localeName),
            formatMoneyCents(totals.vatCents, context.l10n.localeName))),
        subtitle: Text(totals.smallBusiness
            ? context.l10n.tplSmallBusinessNote
            : context.l10n.tplTotalsGross(formatMoneyCents(
                totals.grossCents, context.l10n.localeName))),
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
              decoration: InputDecoration(
                labelText: context.l10n.tplDocumentTextLabel,
                alignLabelWithHint: true,
              ),
            ),
          ),
        ),
        // Transparenz (§10.18): Umfang des Dokumenttexts zeigen und
        // klar sagen, dass er vollständig übernommen wird.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LiveTextStats(controller: _textController),
              Text(
                context.l10n.tplFullTextNote,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              OutlinedButton(
                onPressed: () => setState(() => _step = 1),
                child: Text(context.l10n.tplStepForm),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _goToResult,
                  child: Text(context.l10n.tplCreatePdf),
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
          MaterialBanner(
            content: Text(context.l10n.tplSavedInVaultBanner),
            leading: const Icon(Icons.lock_outline),
            actions: const [SizedBox.shrink()],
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
                label: Text(context.l10n.tplShare),
              ),
              OutlinedButton.icon(
                onPressed: _exportPdf,
                icon: const Icon(Icons.save_alt_outlined),
                label: Text(context.l10n.tplExport),
              ),
              OutlinedButton.icon(
                onPressed: _savingToVault ? null : _saveToVault,
                icon: const Icon(Icons.lock_outline),
                label: Text(_vaultDocumentId == null
                    ? context.l10n.tplSaveToVault
                    : context.l10n.tplSaveToVaultAgain),
              ),
              OutlinedButton.icon(
                onPressed: () => setState(() => _step = 0),
                icon: const Icon(Icons.palette_outlined),
                label: Text(context.l10n.tplChangeDesign),
              ),
              if (_def.kind == TemplateKind.cv)
                OutlinedButton.icon(
                  onPressed: _editTypography,
                  icon: const Icon(Icons.text_fields_outlined),
                  label: Text(context.l10n.tplTypography),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Typografie-Einstellungen des CV-Builders (§10.13): Größen-Skalen,
/// echte Schriftgewichte, Familie, Akzent-/Textfarbe (Palette + freie
/// Hex-Wahl), Zeilenabstand, Überschriften-Laufweite und Kopf-
/// Ausrichtung. Die Regler begrenzen auf den Bereich, in dem die
/// Layouts sauber bleiben; bei großen Skalen warnt das Blatt ehrlich
/// vor Überlauf/Mehrseiten-Effekten statt still abzuschneiden.
class _CvTypoSheet extends StatefulWidget {
  const _CvTypoSheet({required this.design, required this.initial});

  final TemplateDesign design;
  final CvTypography initial;

  @override
  State<_CvTypoSheet> createState() => _CvTypoSheetState();
}

class _CvTypoSheetState extends State<_CvTypoSheet> {
  late CvTypography _value;
  late final TextEditingController _accentHexController;
  late final TextEditingController _textHexController;

  @override
  void initState() {
    super.initState();
    _value = widget.initial;
    _accentHexController =
        TextEditingController(text: widget.initial.accentHex ?? '');
    _textHexController =
        TextEditingController(text: widget.initial.textHex ?? '');
  }

  @override
  void dispose() {
    _accentHexController.dispose();
    _textHexController.dispose();
    super.dispose();
  }

  bool get _overflowRisk =>
      _value.fontScale *
          (_value.headingScale > _value.bodyScale
              ? _value.headingScale
              : _value.bodyScale) >
      1.25;

  void _applyHex(String raw, {required bool accent}) {
    final v = raw.trim().replaceAll('#', '').toUpperCase();
    if (v.isEmpty) {
      setState(() => _value = accent
          ? _value.copyWith(clearAccent: true)
          : _value.copyWith(clearText: true));
      return;
    }
    if (!RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(v)) return;
    setState(() => _value = accent
        ? _value.copyWith(accentHex: v)
        : _value.copyWith(textHex: v));
  }

  Widget _colorRow({
    required String label,
    required bool isAccent,
    required List<String> palette,
    required String? selected,
    required String fallbackHex,
    required void Function(String? hex) onPick,
    required TextEditingController hexController,
  }) {
    final effective = selected ?? fallbackHex;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final hex in palette)
              GestureDetector(
                onTap: () {
                  hexController.text = hex;
                  onPick(hex);
                },
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Color(int.parse('FF$hex', radix: 16)),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: effective == hex
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outlineVariant,
                      width: effective == hex ? 3 : 1,
                    ),
                  ),
                ),
              ),
            TextButton(
              onPressed: () {
                hexController.clear();
                onPick(null);
              },
              child: Text(context.l10n.tplTypoDefault),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: hexController,
          decoration: InputDecoration(
            labelText: context.l10n.tplTypoCustomColorLabel,
            isDense: true,
          ),
          onChanged: (v) => _applyHex(v, accent: isAccent),
        ),
      ],
    );
  }

  Widget _slider({
    required String label,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String display,
    required void Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleSmall),
            Text(display),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: (v) => setState(() => onChanged(v)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    String pct(double v) => '${(v * 100).round()} %';
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.tplTypography,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(context.l10n.tplTypoDesignNote(widget.design.name)),
            const SizedBox(height: 12),
            _slider(
              label: context.l10n.tplTypoFontSizeTotal,
              value: _value.fontScale,
              min: 0.7,
              max: 1.4,
              divisions: 14,
              display: pct(_value.fontScale),
              onChanged: (v) => _value = _value.copyWith(fontScale: v),
            ),
            _slider(
              label: context.l10n.tplTypoHeadings,
              value: _value.headingScale,
              min: 0.7,
              max: 1.5,
              divisions: 16,
              display: pct(_value.headingScale),
              onChanged: (v) => _value = _value.copyWith(headingScale: v),
            ),
            _slider(
              label: context.l10n.tplTypoBodyText,
              value: _value.bodyScale,
              min: 0.7,
              max: 1.5,
              divisions: 16,
              display: pct(_value.bodyScale),
              onChanged: (v) => _value = _value.copyWith(bodyScale: v),
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<CvFontWeight>(
                    initialValue: _value.headingWeight,
                    decoration: InputDecoration(
                        labelText: context.l10n.tplTypoHeadingWeight),
                    items: [
                      for (final w in CvFontWeight.values)
                        DropdownMenuItem(
                            value: w,
                            child: Text(cvFontWeightLabel(context.l10n, w))),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        setState(() => _value =
                            _value.copyWith(headingWeight: v));
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<CvFontWeight>(
                    initialValue: _value.bodyWeight,
                    decoration:
                        InputDecoration(labelText: context.l10n.tplTypoBodyWeight),
                    items: [
                      for (final w in CvFontWeight.values)
                        DropdownMenuItem(
                            value: w,
                            child: Text(cvFontWeightLabel(context.l10n, w))),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        setState(
                            () => _value = _value.copyWith(bodyWeight: v));
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<CvFontFamily>(
              initialValue: _value.family,
              decoration: InputDecoration(labelText: context.l10n.tplTypoFontFamily),
              items: [
                for (final f in CvFontFamily.values)
                  DropdownMenuItem(value: f, child: Text(f.label)),
              ],
              onChanged: (v) {
                if (v != null) {
                  setState(() => _value = _value.copyWith(family: v));
                }
              },
            ),
            const SizedBox(height: 16),
            _colorRow(
              label: context.l10n.tplTypoAccentColor,
              isAccent: true,
              palette: CvTypography.accentPalette,
              selected: _value.accentHex,
              fallbackHex: widget.design.accentHex,
              onPick: (hex) => setState(() => _value = hex == null
                  ? _value.copyWith(clearAccent: true)
                  : _value.copyWith(accentHex: hex)),
              hexController: _accentHexController,
            ),
            const SizedBox(height: 16),
            _colorRow(
              label: context.l10n.tplTypoTextColor,
              isAccent: false,
              palette: CvTypography.textPalette,
              selected: _value.textHex,
              fallbackHex: '212121',
              onPick: (hex) => setState(() => _value = hex == null
                  ? _value.copyWith(clearText: true)
                  : _value.copyWith(textHex: hex)),
              hexController: _textHexController,
            ),
            const SizedBox(height: 8),
            _slider(
              label: context.l10n.tplTypoLineSpacing,
              value: _value.lineSpacing,
              min: 1.0,
              max: 1.7,
              divisions: 14,
              display: _value.lineSpacing.toStringAsFixed(2),
              onChanged: (v) => _value = _value.copyWith(lineSpacing: v),
            ),
            _slider(
              label: context.l10n.tplTypoHeadingLetterSpacing,
              value: _value.headingLetterSpacing,
              min: 0,
              max: 3,
              divisions: 12,
              display: context.l10n.tplTypoPtValue(_value.headingLetterSpacing.toStringAsFixed(1)),
              onChanged: (v) =>
                  _value = _value.copyWith(headingLetterSpacing: v),
            ),
            const SizedBox(height: 4),
            Text(context.l10n.tplTypoHeaderAlign,
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            SegmentedButton<CvHeaderAlign>(
              segments: [
                for (final a in CvHeaderAlign.values)
                  ButtonSegment(
                      value: a,
                      label: Text(cvHeaderAlignLabel(context.l10n, a))),
              ],
              selected: {_value.headerAlign},
              onSelectionChanged: (sel) => setState(
                  () => _value = _value.copyWith(headerAlign: sel.first)),
            ),
            if (_overflowRisk) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.tplTypoOverflowWarning,
                style: TextStyle(
                    color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                TextButton(
                  onPressed: () => setState(() {
                    _value =
                        CvTypography.defaultsFor(widget.design);
                    _accentHexController.clear();
                    _textHexController.clear();
                  }),
                  child: Text(context.l10n.tplReset),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.l10n.cancel),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(_value),
                  child: Text(context.l10n.tplApply),
                ),
              ],
            ),
          ],
        ),
      ),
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
    if (designId == 'cv_zweispaltig_dunkel') {
      sketch = Column(
        children: [
          Container(
            height: 18,
            color: accent,
            child: Row(
              children: [
                const SizedBox(width: 4),
                Container(
                  width: 11,
                  height: 11,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Column(children: [line, line, line])),
              Container(width: 1, height: 30, color: accent),
              const SizedBox(width: 4),
              Expanded(
                  flex: 2, child: Column(children: [line, line, line])),
            ],
          ),
        ],
      );
    } else if (designId == 'cv_sidebar_hell') {
      sketch = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 64,
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Column(
              children: [
                const SizedBox(height: 4),
                Container(
                  width: 12,
                  height: 12,
                  decoration:
                      BoxDecoration(shape: BoxShape.circle, color: accent),
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Expanded(child: Column(children: [line, line, line, line])),
        ],
      );
    } else if (designId == 'cv_zeitstrahl') {
      sketch = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(width: 5, height: 5, color: accent),
              Container(width: 1, height: 26, color: accent),
              Container(width: 5, height: 5, color: accent),
              Container(width: 1, height: 20, color: accent),
            ],
          ),
          const SizedBox(width: 6),
          Expanded(child: Column(children: [line, line, line, line])),
        ],
      );
    } else if (designId == 'cv_zentriert') {
      sketch = Column(
        children: [
          Container(
            width: 13,
            height: 13,
            decoration:
                BoxDecoration(shape: BoxShape.circle, color: accent),
          ),
          const SizedBox(height: 4),
          Container(height: 5, width: 40, color: accent),
          const SizedBox(height: 3),
          Container(height: 2, color: accent),
          const SizedBox(height: 5),
          line,
          line,
        ],
      );
    } else if (designId == 'cv_modern') {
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
