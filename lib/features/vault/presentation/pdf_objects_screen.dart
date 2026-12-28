/// PDF Studio (Paket C, Spezifikation §10.7): Objekte entfernen.
/// Listet die Annotationen (je Seite) und Formularfelder eines PDFs
/// und entfernt die ausgewählten strukturell über die Engine
/// (`page.annotations.remove` / `form.fields.remove`). Ergebnis ist
/// immer eine neue Datei; das Original bleibt unverändert. Nach dem
/// Entfernen wird die Liste aus der neuen Arbeitsdatei neu geladen.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../application/pdf_pro_service.dart';
import '../../../core/utils/user_error.dart';

class PdfObjectsScreen extends ConsumerStatefulWidget {
  const PdfObjectsScreen({super.key, required this.pdfPath});

  final String pdfPath;

  @override
  ConsumerState<PdfObjectsScreen> createState() => _PdfObjectsScreenState();
}

class _PdfObjectsScreenState extends ConsumerState<PdfObjectsScreen> {
  late String _workingPath;
  PdfRemovableObjects? _objects;
  final Set<PdfAnnotationInfo> _selectedAnnotations = {};
  final Set<PdfFormFieldInfo> _selectedFields = {};
  bool _busy = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    _workingPath = widget.pdfPath;
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final objects = await ref
          .read(pdfProServiceProvider)
          .listRemovableObjects(_workingPath);
      setState(() {
        _objects = objects;
        _selectedAnnotations.clear();
        _selectedFields.clear();
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfObjectsLoadFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  int get _selectedCount =>
      _selectedAnnotations.length + _selectedFields.length;

  Future<void> _removeSelected() async {
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.pdfObjectsRemoveTitle,
      message: context.l10n.pdfObjectsRemoveMessage(_selectedCount),
      confirmLabel: context.l10n.pdfObjectsRemoveConfirm,
    );
    if (!ok) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfProServiceProvider).removeObjects(
            absolutePath: _workingPath,
            annotations: _selectedAnnotations.toList(),
            formFields: _selectedFields.toList(),
          );
      setState(() {
        _workingPath = result.path;
        _status = context.l10n.pdfObjectsRemoved(_selectedCount);
      });
      await _load();
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfObjectsRemoveFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final bytes = await File(_workingPath).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: 'pdf-objekte.pdf',
      bytes: bytes,
      fallbackSharePath: _workingPath,
    );
    if (!mounted) return;
    setState(() {
      _status = switch (outcome) {
        ExportOutcome.saved => context.l10n.pdfExportNewPdfSaved,
        ExportOutcome.shared => context.l10n.pdfExportNewPdfShared,
        ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final objects = _objects;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pdfObjectsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.pdfObjectsInfoTitle),
              subtitle: Text(context.l10n.pdfObjectsInfoBody),
            ),
          ),
          const SizedBox(height: 12),
          if (objects != null && objects.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(context.l10n.pdfObjectsEmptyTitle),
                subtitle: Text(context.l10n.pdfObjectsEmptyBody),
              ),
            ),
          if (objects != null && objects.annotations.isNotEmpty) ...[
            Text(
              context.l10n.pdfObjectsAnnotations,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            for (final annotation in objects.annotations)
              CheckboxListTile(
                value: _selectedAnnotations.contains(annotation),
                onChanged: _busy
                    ? null
                    : (v) => setState(() {
                          if (v ?? false) {
                            _selectedAnnotations.add(annotation);
                          } else {
                            _selectedAnnotations.remove(annotation);
                          }
                        }),
                title: Text(
                  context.l10n.pdfObjectsAnnotationPage(
                    annotation.pageNumber,
                    annotation.typeName,
                  ),
                ),
                subtitle: annotation.text.isEmpty
                    ? null
                    : Text(annotation.text),
              ),
          ],
          if (objects != null && objects.formFields.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.pdfObjectsFormFields,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            for (final field in objects.formFields)
              CheckboxListTile(
                value: _selectedFields.contains(field),
                onChanged: _busy
                    ? null
                    : (v) => setState(() {
                          if (v ?? false) {
                            _selectedFields.add(field);
                          } else {
                            _selectedFields.remove(field);
                          }
                        }),
                title: Text(
                  field.name.isEmpty
                      ? context.l10n.pdfObjectsUnnamed
                      : field.name,
                ),
                subtitle: Text(field.typeName),
              ),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy || _selectedCount == 0 ? null : _removeSelected,
            icon: const Icon(Icons.delete_outline),
            label: Text(context.l10n.pdfObjectsRemoveSelection(_selectedCount)),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _busy ? null : _export,
            icon: const Icon(Icons.save_alt),
            label: Text(context.l10n.pdfExportCurrent),
          ),
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_status != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_status!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
