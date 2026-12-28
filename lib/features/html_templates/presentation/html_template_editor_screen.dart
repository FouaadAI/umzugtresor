/// Editor der HTML-Vorlagen-Engine (Spezifikation §10.12) mit den drei
/// Modi: Formular (Felder aus schema.json), Direkt (Blöcke live
/// bearbeiten) und Design & S/W (Farbvorschau ↔ striktes Schwarz-Weiß
/// für den Druck). Entwürfe liegen in template_documents (Werte +
/// Block-Snapshot), das PDF entsteht lokal über die Engine und wird
/// per Teilen/SAF exportiert oder im Tresor abgelegt — von dort greifen
/// die PDF-Werkzeuge (Zusammenführen, Signieren, Schwärzen) wie bei
/// jedem anderen Tresor-Dokument.
library;

import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';
import 'package:uuid/uuid.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/templates/block_model.dart';
import '../../../core/templates/template_css.dart';
import '../../../core/templates/template_engine.dart';
import '../../../core/templates/template_pdf.dart';
import '../../../core/templates/template_schema.dart';
import '../../../core/utils/text_stats.dart';
import '../application/draft_diff.dart';
import '../application/html_template_service.dart';
import 'block_preview.dart';
import 'portfolio_dialog.dart';
import '../../../core/utils/user_error.dart';

/// Vorbelegung aus einem Modul (Übergabe/Umzug), per go_router-`extra`
/// an den Editor übergeben.
class HtmlTemplatePrefill {
  const HtmlTemplatePrefill({required this.values, this.title});

  final Map<String, Object?> values;
  final String? title;
}

class HtmlTemplateEditorScreen extends ConsumerStatefulWidget {
  const HtmlTemplateEditorScreen({
    super.key,
    this.packageId,
    this.draftId,
    this.prefill,
  });

  final String? packageId;
  final String? draftId;
  final HtmlTemplatePrefill? prefill;

  @override
  ConsumerState<HtmlTemplateEditorScreen> createState() =>
      _HtmlTemplateEditorScreenState();
}

enum _EditorMode { form, direct, design }

class _HtmlTemplateEditorScreenState
    extends ConsumerState<HtmlTemplateEditorScreen> {
  final _renderer = const PwTemplatePdfRenderer();

  TemplatePackage? _package;
  HtmlTemplateDraft? _draft;
  String? _loadError;
  _EditorMode _mode = _EditorMode.form;
  bool _blocksStale = false;
  bool _busy = false;

  final _titleController = TextEditingController();
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, TextEditingController> _cellControllers = {};
  List<SavedSignatureRow> _signatures = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleController.dispose();
    for (final c in _controllers.values) {
      c.dispose();
    }
    for (final c in _cellControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(htmlTemplateServiceProvider);
      HtmlTemplateDraft draft;
      TemplatePackage? package;
      if (widget.draftId != null) {
        final row =
            await ref.read(templateDaoProvider).getDocument(widget.draftId!);
        final parsed = row == null ? null : HtmlTemplateDraft.fromRow(row);
        if (parsed == null) {
          throw StateError('Dieser Entwurf wurde nicht gefunden.');
        }
        draft = parsed;
        package = await service.loadPackage(draft.packageId);
        if (package == null) {
          throw StateError(
              'Die Vorlage "${draft.packageId}" ist nicht mehr verfügbar.');
        }
      } else {
        package = await service.loadPackage(widget.packageId!);
        if (package == null) {
          throw StateError('Die Vorlage wurde nicht gefunden.');
        }
        draft = HtmlTemplateDraft(
          packageId: package.id,
          title: widget.prefill?.title ?? package.title,
          values: package.schema.emptyValues(),
        );
        if (widget.prefill != null) {
          draft.values.addAll(widget.prefill!.values);
        }
      }
      _signatures = await ref.read(signatureDaoProvider).allSignatures();
      if (!mounted) return;
      setState(() {
        _package = package;
        _draft = draft;
        _titleController.text = draft.title;
        _initControllers();
      });
    } catch (e) {
      if (mounted) setState(() => _loadError = userErrorText(e));
    }
  }

  void _initControllers() {
    final schema = _package!.schema;
    for (final field in schema.fields) {
      switch (field.type) {
        case TemplateFieldType.table:
        case TemplateFieldType.boolean:
        case TemplateFieldType.select:
        case TemplateFieldType.signature:
          break;
        case TemplateFieldType.date:
          _controllers[field.key] = TextEditingController(
              text: _displayDate(_draft!.values[field.key]?.toString() ?? ''));
        default:
          _controllers[field.key] = TextEditingController(
              text: _draft!.values[field.key]?.toString() ?? '');
      }
    }
  }

  String _displayDate(String raw) {
    final iso = DateTime.tryParse(raw);
    if (iso != null && raw.contains('-')) {
      return formatDateLabel(iso);
    }
    return raw;
  }

  // ------------------------------------------------------------ Werte

  Map<String, Object?> _collectValues() {
    final values = Map<String, Object?>.of(_draft!.values);
    for (final entry in _controllers.entries) {
      values[entry.key] = entry.value.text.trim();
    }
    return values;
  }

  void _onFormChanged() {
    _draft!.values = _collectValues();
    if (_draft!.blocks != null) {
      setState(() => _blocksStale = true);
    }
  }

  List<TemplateBlock> _ensureBlocks() {
    final draft = _draft!;
    if (draft.blocks == null || _blocksStale) {
      final result = renderTemplate(_package!, _collectValues());
      draft.blocks = result.blocks;
      _blocksStale = false;
    }
    return draft.blocks!;
  }

  // ------------------------------------------------------------ Bauen

  @override
  Widget build(BuildContext context) {
    if (_loadError != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Vorlage')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Die Vorlage konnte nicht geladen werden.\n$_loadError'),
          ),
        ),
      );
    }
    if (_package == null || _draft == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final package = _package!;
    return Scaffold(
      appBar: AppBar(
        title: Text(package.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: 'Entwurf speichern',
            onPressed: _busy ? null : _saveDraft,
          ),
          PopupMenuButton<String>(
            onSelected: _onMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'preview', child: Text('PDF-Vorschau')),
              const PopupMenuItem(value: 'share', child: Text('PDF teilen')),
              const PopupMenuItem(
                  value: 'export', child: Text('PDF exportieren (SAF)')),
              const PopupMenuItem(
                  value: 'vault', child: Text('PDF im Tresor speichern')),
              if (_package!.id.startsWith('lebenslauf'))
                const PopupMenuItem(
                    value: 'mappe', child: Text('Bewerbungsmappe bauen')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (legalHintPackageIds.contains(package.id))
            const MaterialBanner(
              content: Text(
                'Formulierungshilfe dieser App — keine Rechtsberatung. '
                'Fristen und Formvorgaben ergeben sich aus Vertrag und Gesetz.',
              ),
              leading: Icon(Icons.info_outline),
              actions: [SizedBox.shrink()],
            ),
          if (draftPackageChanged(_draft!, package))
            MaterialBanner(
              content: Text(
                'Diese Vorlage wurde seit dem letzten Speichern dieses '
                'Entwurfs geändert${_draft!.packageVersion != null ? ' (Entwurf: Version ${_draft!.packageVersion}, Vorlage: Version ${package.schema.version})' : ''}. '
                'Dein Entwurf bleibt unverändert — neue oder geänderte '
                'Felder der Vorlage sind hier möglicherweise nicht '
                'sichtbar. Speichern setzt diesen Hinweis zurück.',
              ),
              leading: const Icon(Icons.update_outlined),
              actions: const [SizedBox.shrink()],
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: SegmentedButton<_EditorMode>(
              segments: const [
                ButtonSegment(
                    value: _EditorMode.form,
                    icon: Icon(Icons.edit_note_outlined),
                    label: Text('Formular')),
                ButtonSegment(
                    value: _EditorMode.direct,
                    icon: Icon(Icons.text_fields_outlined),
                    label: Text('Direkt')),
                ButtonSegment(
                    value: _EditorMode.design,
                    icon: Icon(Icons.contrast_outlined),
                    label: Text('Design & S/W')),
              ],
              selected: {_mode},
              onSelectionChanged: (selection) {
                setState(() {
                  _mode = selection.first;
                  if (_mode != _EditorMode.form) _ensureBlocks();
                });
              },
            ),
          ),
          if (package.warnings.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                'Hinweise zur Vorlage: ${package.warnings.join(' ')}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          Expanded(
            child: switch (_mode) {
              _EditorMode.form => _buildForm(),
              _EditorMode.direct => _buildDirectEditor(),
              _EditorMode.design => _buildDesign(),
            },
          ),
        ],
      ),
    );
  }

  void _onMenuAction(String action) {
    switch (action) {
      case 'preview':
        _showPdfPreview();
      case 'share':
        _sharePdf();
      case 'export':
        _exportPdf();
      case 'vault':
        _saveToVault();
      case 'mappe':
        _buildPortfolio();
    }
  }

  /// Zeigt vor einem Export die Änderungsübersicht des Entwurfs
  /// gegenüber der Vorlage (Paket 2). Ohne Änderungen geht es ohne
  /// Dialog weiter; sonst entscheidet der Nutzer.
  Future<bool> _confirmExportDiff() async {
    final values = _collectValues();
    final fieldChanges = draftFieldChanges(_package!, values);
    final blockChanges = _draft!.blocks == null
        ? const <DraftBlockChange>[]
        : draftBlockChanges(_package!, values, _ensureBlocks());
    if (fieldChanges.isEmpty && blockChanges.isEmpty) return true;
    final lines = <String>[
      for (final c in fieldChanges) '• ${c.label}: ${c.before} → ${c.after}',
      for (final c in blockChanges)
        '• Textblock ${c.kind.toLowerCase()}: ${c.after.isEmpty ? c.before : c.after}',
    ];
    final proceed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Änderungen gegenüber der Vorlage'),
        content: SingleChildScrollView(
          child: Text(
            'Dieser Entwurf weicht von der leeren Vorlage ab:\n\n'
            '${lines.join('\n')}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Zurück'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Trotzdem exportieren'),
          ),
        ],
      ),
    );
    return proceed == true;
  }

  /// Bewerbungsmappe aus diesem Lebenslauf-Entwurf bauen (Paket 2).
  Future<void> _buildPortfolio() async {
    if (!_validateForExport()) return;
    if (_draft!.docId == null) await _saveDraft();
    if (!mounted) return;
    await showPortfolioDialog(
      context: context,
      cvDraft: _draft!,
      cvPackage: _package!,
      buildCvPdf: _buildPdfBytes,
    );
  }

  // ------------------------------------------------------- Formular

  Widget _buildForm() {
    final schema = _package!.schema;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(
            labelText: 'Titel des Dokuments',
            border: OutlineInputBorder(),
          ),
          onChanged: (v) => _draft!.title = v,
        ),
        const SizedBox(height: 8),
        for (final field in schema.fields) _buildField(field),
      ],
    );
  }

  Widget _buildField(TemplateFieldDef field) {
    final draft = _draft!;
    switch (field.type) {
      case TemplateFieldType.table:
        return _buildTableField(field);
      case TemplateFieldType.boolean:
        return SwitchListTile(
          title: Text(field.label),
          subtitle: field.hint != null ? Text(field.hint!) : null,
          value: draft.values[field.key] == true,
          onChanged: (v) => setState(() {
            draft.values[field.key] = v;
            _onFormChanged();
          }),
        );
      case TemplateFieldType.select:
        final current = draft.values[field.key]?.toString() ?? '';
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: DropdownButtonFormField<String>(
            initialValue: field.options.contains(current) ? current : null,
            decoration: InputDecoration(
              labelText: field.label,
              border: const OutlineInputBorder(),
              helperText: field.hint,
            ),
            items: [
              if (!field.required)
                const DropdownMenuItem(value: '', child: Text('—')),
              for (final o in field.options)
                DropdownMenuItem(value: o, child: Text(o)),
            ],
            onChanged: (v) => setState(() {
              draft.values[field.key] = v ?? '';
              _onFormChanged();
            }),
          ),
        );
      case TemplateFieldType.signature:
        final current = draft.values[field.key]?.toString() ?? '';
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: DropdownButtonFormField<String>(
            initialValue: _signatures.any((s) => s.id == current)
                ? current
                : '',
            decoration: InputDecoration(
              labelText: field.label,
              border: const OutlineInputBorder(),
              helperText: _signatures.isEmpty
                  ? 'Keine gespeicherte Signatur — es wird eine Linie gedruckt. Signaturen verwaltest du im Tresor.'
                  : 'Gespeicherte Signatur wählen oder Linie drucken.',
            ),
            items: [
              const DropdownMenuItem(
                  value: '', child: Text('Linie (ohne Signaturbild)')),
              for (final s in _signatures)
                DropdownMenuItem(value: s.id, child: Text(s.name)),
            ],
            onChanged: (v) => setState(() {
              draft.values[field.key] = v ?? '';
              _onFormChanged();
            }),
          ),
        );
      case TemplateFieldType.date:
        final controller = _controllers[field.key]!;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: field.label,
                    border: const OutlineInputBorder(),
                    hintText: 'TT.MM.JJJJ',
                    helperText: field.hint,
                    suffixText: field.unit,
                  ),
                  onChanged: (_) => _onFormChanged(),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.calendar_month_outlined),
                tooltip: 'Datum wählen',
                onPressed: () async {
                  final parsed = DateTime.tryParse(
                      controller.text.split('.').reversed.join('-'));
                  final picked = await pickDate(context,
                      initial: parsed ?? DateTime.now());
                  if (picked == null) return;
                  controller.text = formatDateLabel(picked);
                  _onFormChanged();
                  setState(() {});
                },
              ),
            ],
          ),
        );
      case TemplateFieldType.counter:
      case TemplateFieldType.number:
        final controller = _controllers[field.key]!;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: field.label,
                    border: const OutlineInputBorder(),
                    helperText: field.hint,
                    suffixText: field.unit,
                  ),
                  onChanged: (_) => _onFormChanged(),
                ),
              ),
              if (field.type == TemplateFieldType.counter) ...[
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => _stepCounter(field, controller, -1),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => _stepCounter(field, controller, 1),
                ),
              ],
            ],
          ),
        );
      default:
        final controller = _controllers[field.key]!;
        final isMultiline = field.type == TemplateFieldType.multiline;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: controller,
                maxLines: isMultiline ? 4 : 1,
                decoration: InputDecoration(
                  labelText: field.label,
                  border: const OutlineInputBorder(),
                  helperText: field.hint,
                  suffixText: field.unit,
                ),
                onChanged: (_) => _onFormChanged(),
              ),
              // Transparenz (§10.18): Mehrzeilige Formularfelder
              // zeigen bei langen Texten ihren vollen Umfang.
              if (isMultiline)
                LiveTextStats(controller: controller, minChars: 80),
            ],
          ),
        );
    }
  }

  void _stepCounter(
      TemplateFieldDef field, TextEditingController controller, int delta) {
    final current = int.tryParse(controller.text.trim()) ?? 0;
    var next = current + delta;
    // Untergrenze aus dem Schema („min"), sonst 0 — Zähler werden
    // nicht negativ. Obergrenze nur, wenn das Schema eine setzt.
    final lower = field.min?.round() ?? 0;
    if (next < lower) next = lower;
    if (field.max != null && next > field.max!.round()) {
      next = field.max!.round();
    }
    controller.text = '$next';
    _onFormChanged();
    setState(() {});
  }

  Widget _buildTableField(TemplateFieldDef field) {
    final rows = _tableRows(field.key);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(field.label,
                    style: Theme.of(context).textTheme.titleSmall),
              ),
              TextButton.icon(
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Zeile'),
                onPressed: () => setState(() {
                  rows.add({
                    for (final c in field.columns) c.key: '',
                  });
                  _draft!.values[field.key] = rows;
                  _onFormChanged();
                }),
              ),
            ],
          ),
          if (field.hint != null)
            Text(field.hint!,
                style: Theme.of(context).textTheme.bodySmall),
          for (var r = 0; r < rows.length; r++)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    for (final col in field.columns)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: TextField(
                          controller:
                              _cellController(field.key, rows[r], col.key),
                          decoration: InputDecoration(
                            labelText: col.label,
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                          onChanged: (v) {
                            rows[r][col.key] = v;
                            _draft!.values[field.key] = rows;
                            _onFormChanged();
                          },
                        ),
                      ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text('Zeile löschen'),
                        onPressed: () => setState(() {
                          rows.removeAt(r);
                          _draft!.values[field.key] = rows;
                          _onFormChanged();
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (rows.isEmpty)
            const Text('Noch keine Zeilen.'),
        ],
      ),
    );
  }

  List<Map<String, String>> _tableRows(String fieldKey) {
    final raw = _draft!.values[fieldKey];
    if (raw is List<Map<String, String>>) return raw;
    final converted = <Map<String, String>>[
      if (raw is List)
        for (final row in raw)
          if (row is Map)
            row.map((k, v) => MapEntry(k.toString(), v?.toString() ?? '')),
    ];
    _draft!.values[fieldKey] = converted;
    return converted;
  }

  TextEditingController _cellController(
      String fieldKey, Map<String, String> row, String colKey) {
    final key = '$fieldKey#${identityHashCode(row)}#$colKey';
    return _cellControllers.putIfAbsent(
        key, () => TextEditingController(text: row[colKey] ?? ''));
  }

  // ------------------------------------------------------- Direkt-Modus

  Widget _buildDirectEditor() {
    final blocks = _ensureBlocks();
    return Column(
      children: [
        if (_blocksStale)
          MaterialBanner(
            content: const Text(
              'Das Formular wurde geändert. Die Blöcke unten sind noch '
              'der alte Stand.',
            ),
            leading: const Icon(Icons.info_outline),
            actions: [
              TextButton(
                onPressed: () => setState(() {
                  _draft!.blocks = null;
                  _ensureBlocks();
                }),
                child: const Text('Neu erzeugen'),
              ),
            ],
          ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Text(
                  'Tippe auf einen Block, um seinen Text zu ändern. '
                  'Überschriften lassen sich in Absätze umwandeln und '
                  'umgekehrt; Blöcke können verschoben, gelöscht und '
                  'neu eingefügt werden.',
                ),
              ),
              for (var i = 0; i < blocks.length; i++)
                _blockCard(blocks, i),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Block einfügen'),
                onPressed: () => _insertBlock(blocks.length),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _blockCard(List<TemplateBlock> blocks, int index) {
    final block = blocks[index];
    final (icon, typeLabel) = switch (block) {
      HeadingBlock b => (Icons.title, 'Überschrift ${b.level}'),
      ParagraphBlock _ => (Icons.subject, 'Absatz'),
      TableBlock _ => (Icons.table_chart_outlined, 'Tabelle'),
      ListBlock _ => (Icons.list, 'Liste'),
      SignatureBlock _ => (Icons.draw_outlined, 'Unterschrift'),
      DividerBlock _ => (Icons.horizontal_rule, 'Trennlinie'),
      PageBreakBlock _ => (Icons.insert_page_break_outlined, 'Seitenumbruch'),
    };
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(icon),
        title: Text(typeLabel),
        // Die Vorschau ist gekürzt; der volle Umfang steht als
        // Kennzahlen-Zeile darunter (§10.18) — nichts geht verloren.
        subtitle: block.plainText.isEmpty
            ? const Text('—')
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    block.plainText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    formatTextStats(block.plainText),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_upward, size: 20),
              tooltip: 'Nach oben',
              onPressed: index == 0
                  ? null
                  : () => _applyBlocks(moveBlock(blocks, block.id, -1)),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_downward, size: 20),
              tooltip: 'Nach unten',
              onPressed: index >= blocks.length - 1
                  ? null
                  : () => _applyBlocks(moveBlock(blocks, block.id, 1)),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 20),
              tooltip: 'Block löschen',
              onPressed: () => _applyBlocks(removeBlock(blocks, block.id)),
            ),
          ],
        ),
        onTap: () => _editBlock(blocks, block),
      ),
    );
  }

  void _applyBlocks(List<TemplateBlock> blocks) {
    setState(() => _draft!.blocks = blocks);
  }

  Future<void> _editBlock(
      List<TemplateBlock> blocks, TemplateBlock block) async {
    switch (block) {
      case HeadingBlock b:
        await _editTextBlock(blocks, b.id,
            initialText: b.plainText, initialLevel: b.level);
      case ParagraphBlock b:
        await _editTextBlock(blocks, b.id,
            initialText: b.plainText, initialLevel: 0);
      case TableBlock b:
        await _editTableBlock(blocks, b);
      case ListBlock b:
        final controller =
            TextEditingController(text: b.items.map(runsToPlainText).join('\n'));
        final result = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Liste bearbeiten'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: controller,
                  maxLines: 10,
                  decoration: const InputDecoration(
                    hintText: 'Ein Punkt pro Zeile',
                    border: OutlineInputBorder(),
                  ),
                ),
                LiveTextStats(controller: controller),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Abbrechen'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, controller.text),
                child: const Text('Übernehmen'),
              ),
            ],
          ),
        );
        if (result == null) return;
        final items = result
            .split('\n')
            .map((line) => [TextRun(line)])
            .toList();
        _applyBlocks(blocks.map((x) {
          return x.id == b.id ? b.copyWith(items: items) : x;
        }).toList());
      default:
        showMessage(context,
            'Dieser Blocktyp wird im Formular gepflegt und kann hier nur verschoben oder gelöscht werden.');
    }
  }

  Future<void> _editTextBlock(
    List<TemplateBlock> blocks,
    String blockId, {
    required String initialText,
    required int initialLevel,
  }) async {
    final controller = TextEditingController(text: initialText);
    var level = initialLevel;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Text bearbeiten'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                initialValue: level,
                decoration: const InputDecoration(
                  labelText: 'Art',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Absatz')),
                  DropdownMenuItem(value: 1, child: Text('Überschrift 1')),
                  DropdownMenuItem(value: 2, child: Text('Überschrift 2')),
                  DropdownMenuItem(value: 3, child: Text('Überschrift 3')),
                ],
                onChanged: (v) =>
                    setDialogState(() => level = v ?? level),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Text',
                  border: OutlineInputBorder(),
                ),
              ),
              // Transparenz (§10.18): Umfang live zeigen.
              Align(
                alignment: Alignment.centerLeft,
                child: LiveTextStats(controller: controller),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Übernehmen'),
            ),
          ],
        ),
      ),
    );
    if (saved != true) return;
    var updated = editBlockText(blocks, blockId, controller.text);
    updated = editBlockKind(updated, blockId, level);
    _applyBlocks(updated);
  }

  Future<void> _editTableBlock(
      List<TemplateBlock> blocks, TableBlock block) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tabelle bearbeiten'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              if (block.header.isNotEmpty)
                ListTile(
                  dense: true,
                  title: Text(
                    'Kopf: ${block.header.map((c) => c.plainText).join(' | ')}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              for (var r = 0; r < block.rows.length; r++)
                ListTile(
                  dense: true,
                  title: Text(
                      block.rows[r].map((c) => c.plainText).join(' | ')),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: () async {
                    Navigator.pop(context);
                    await _editTableRow(blocks, block, r);
                  },
                ),
            ],
          ),
        ),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Zeile hinzufügen'),
            onPressed: () {
              Navigator.pop(context);
              _applyBlocks(addTableRow(blocks, block.id));
            },
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }

  Future<void> _editTableRow(
      List<TemplateBlock> blocks, TableBlock block, int rowIndex) async {
    final row = block.rows[rowIndex];
    final controllers = [
      for (final cell in row) TextEditingController(text: cell.plainText),
    ];
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Zeile ${rowIndex + 1} bearbeiten'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var c = 0; c < row.length; c++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TextField(
                    controller: controllers[c],
                    decoration: InputDecoration(
                      labelText: block.header.isNotEmpty &&
                              c < block.header.length
                          ? block.header[c].plainText
                          : 'Spalte ${c + 1}',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, 'delete'),
            child: const Text('Zeile löschen'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, 'save'),
            child: const Text('Übernehmen'),
          ),
        ],
      ),
    );
    if (result == 'delete') {
      _applyBlocks(removeTableRow(blocks, block.id, rowIndex));
    } else if (result == 'save') {
      var updated = blocks;
      for (var c = 0; c < row.length; c++) {
        updated = setTableCellText(
            updated, block.id, rowIndex, c, controllers[c].text);
      }
      _applyBlocks(updated);
    }
    for (final c in controllers) {
      c.dispose();
    }
  }

  Future<void> _insertBlock(int index) async {
    final kind = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Block einfügen'),
        children: [
          for (final (value, label) in [
            ('paragraph', 'Absatz'),
            ('heading', 'Überschrift'),
            ('divider', 'Trennlinie'),
            ('pagebreak', 'Seitenumbruch'),
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, value),
              child: Text(label),
            ),
        ],
      ),
    );
    if (kind == null) return;
    final blocks = _ensureBlocks();
    final id = 'e${DateTime.now().microsecondsSinceEpoch}';
    const style = ResolvedStyle();
    final TemplateBlock block = switch (kind) {
      'heading' => HeadingBlock(
          id: id, level: 2, runs: const [TextRun('Neue Überschrift')], style: style),
      'divider' => DividerBlock(id: id, style: style),
      'pagebreak' => PageBreakBlock(id: id, style: style),
      _ => ParagraphBlock(
          id: id, runs: const [TextRun('Neuer Absatz')], style: style),
    };
    _applyBlocks(insertBlock(blocks, index, block));
  }

  // ------------------------------------------------------- Design & S/W

  Widget _buildDesign() {
    final draft = _draft!;
    final blocks = _ensureBlocks();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                  value: false,
                  icon: Icon(Icons.palette_outlined),
                  label: Text('Farbe')),
              ButtonSegment(
                  value: true,
                  icon: Icon(Icons.print_outlined),
                  label: Text('Schwarz-Weiß (Druck)')),
            ],
            selected: {draft.blackAndWhite},
            onSelectionChanged: (selection) =>
                setState(() => draft.blackAndWhite = selection.first),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            draft.blackAndWhite
                ? 'Striktes Schwarz-Weiß: Text reines Schwarz, Flächen '
                    'weiß (Tabellenköpfe hellgrau), Linien schwarz — für '
                    'sauberen Ausdruck und handschriftliches Ausfüllen.'
                : 'Farbvorschau wie im Design der Vorlage. Für Ausdrucke '
                    'auf S/W-Druckern lohnt der Schwarz-Weiß-Modus.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: BlockPreview(
                blocks: blocks, blackAndWhite: draft.blackAndWhite),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ Aktionen

  Future<void> _saveDraft() async {
    final draft = _draft!;
    draft.title = _titleController.text.trim().isEmpty
        ? _package!.title
        : _titleController.text.trim();
    draft.values = _collectValues();
    setState(() => _busy = true);
    try {
      await ref.read(htmlTemplateServiceProvider).saveDraft(
            ref.read(templateDaoProvider),
            ref.read(searchDaoProvider),
            _package!,
            draft,
          );
      if (mounted) showMessage(context, 'Entwurf gespeichert.');
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Prüft die Werte gegen das Schema; zeigt Probleme und gibt false
  /// zurück, wenn der Export nicht starten soll.
  bool _validateForExport() {
    final errors = _package!.schema.validateValues(_collectValues());
    if (errors.isEmpty) return true;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bitte noch vervollständigen'),
        content: SingleChildScrollView(
          child: Text(errors.map((e) => '• $e').join('\n')),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Verstanden'),
          ),
        ],
      ),
    );
    return false;
  }

  Future<Map<String, Uint8List>> _signatureImages() async {
    final images = <String, Uint8List>{};
    final blocks = _ensureBlocks();
    final mediaStore = ref.read(mediaStoreProvider);
    for (final block in blocks) {
      if (block is! SignatureBlock) continue;
      final signatureId = _draft!.values[block.fieldKey]?.toString() ?? '';
      if (signatureId.isEmpty) continue;
      final signature =
          await ref.read(signatureDaoProvider).getSignature(signatureId);
      if (signature == null) continue;
      try {
        final bytes = await mediaStore.readBytes(signature.pngPath);
        images[block.fieldKey] = Uint8List.fromList(bytes);
      } catch (_) {
        // Fehlende Signaturdatei: Linie statt Bild (ehrlicher Hinweis
        // unten im PDF ist die Beschriftung des Signaturfelds).
      }
    }
    return images;
  }

  Future<Uint8List> _buildPdfBytes() async {
    final blocks = _ensureBlocks();
    final images = await _signatureImages();
    return _renderer.render(
      blocks: blocks,
      options: TemplateRenderOptions(
        blackAndWhite: _draft!.blackAndWhite,
        pageMarginPt: _package!.stylesheet.pageMarginPt ?? 42,
      ),
      signatureImages: images,
    );
  }

  String get _pdfFileName =>
      'vorlage-${_package!.id}-${_draft!.docId ?? 'neu'}.pdf';

  Future<void> _showPdfPreview() async {
    if (!_validateForExport()) return;
    final bytesFuture = _buildPdfBytes();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(_package!.title)),
          body: PdfPreview(
            build: (_) => bytesFuture,
            canChangePageFormat: false,
            canChangeOrientation: false,
            canDebug: false,
            pdfFileName: _pdfFileName,
          ),
        ),
      ),
    );
  }

  Future<void> _sharePdf() async {
    if (!_validateForExport()) return;
    if (!await _confirmExportDiff()) return;
    final bytes = await _buildPdfBytes();
    final file = await ref
        .read(mediaStoreProvider)
        .writeAtomic('exports/$_pdfFileName', bytes);
    await shareFile(file.path, subject: _draft!.title);
  }

  Future<void> _exportPdf() async {
    if (!_validateForExport()) return;
    if (!await _confirmExportDiff()) return;
    final bytes = await _buildPdfBytes();
    final file = await ref
        .read(mediaStoreProvider)
        .writeAtomic('exports/$_pdfFileName', bytes);
    final outcome = await exportBytesViaSaf(
      fileName: _pdfFileName,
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

  Future<void> _saveToVault() async {
    if (!_validateForExport()) return;
    if (!await _confirmExportDiff()) return;
    setState(() => _busy = true);
    try {
      if (_draft!.docId == null) await _saveDraft();
      final bytes = await _buildPdfBytes();
      final mediaStore = ref.read(mediaStoreProvider);
      final id = const Uuid().v4();
      final relPath = mediaStore.mediaRelativePath(id, 'pdf');
      await mediaStore.writeAtomic(relPath, bytes);
      final vaultDoc = await ref.read(vaultDaoProvider).addDocument(
            title: _draft!.title,
            category: 'other',
            filePath: relPath,
            fileSha256: sha256.convert(bytes).toString(),
            mimeType: 'application/pdf',
            fileSizeBytes: bytes.length,
          );
      await ref
          .read(templateDaoProvider)
          .setVaultDocumentId(_draft!.docId!, vaultDoc.id);
      _draft!.vaultDocumentId = vaultDoc.id;
      if (!mounted) return;
      final openVault = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Im Tresor gespeichert'),
          content: const Text(
            'Das PDF liegt jetzt im Tresor und kann dort mit den '
            'PDF-Werkzeugen weiterbearbeitet werden (zusammenführen, '
            'signieren, Seiten verwalten, schwärzen).',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hier bleiben'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Im Tresor ansehen'),
            ),
          ],
        ),
      );
      if (openVault == true && mounted) {
        context.go('/vault/doc/${vaultDoc.id}/view');
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
