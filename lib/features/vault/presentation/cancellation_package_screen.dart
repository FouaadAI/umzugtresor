/// Kündigungs-Paket zu einem Vertrag (Paket 3): schnürt den Vertrag,
/// einen vorhandenen Kündigung-Entwurf aus dem Vorlagen-System und den
/// Versandnachweis (Datum, Weg, Sendungsnummer als Freitext, Status)
/// zu einem Vorgang.
///
/// Ehrlichkeit: Die App versendet nichts. Der Versandnachweis ist die
/// eigene Dokumentation des Nutzers darüber, wie er die Kündigung
/// selbst auf den Weg gebracht hat.
library;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/user_error.dart';

/// Status-Werte der Spalte `cancellation_packages.status`.
const List<(String, String)> cancellationPackageStatuses = [
  ('draft', 'Entwurf'),
  ('sent', 'Versendet'),
  ('acknowledged', 'Bestätigt'),
  ('cancelled', 'Abgebrochen'),
];

/// Versandwege der Spalte `cancellation_packages.sent_via`.
const List<(String, String)> cancellationPackageSentVia = [
  ('', 'Noch nicht versendet'),
  ('post', 'Post'),
  ('email', 'E-Mail'),
  ('portal', 'Online-Portal'),
  ('personal', 'Persönlich übergeben'),
];

String _statusLabel(String status) {
  for (final (value, label) in cancellationPackageStatuses) {
    if (value == status) return label;
  }
  return status;
}

String _sentViaLabel(String sentVia) {
  for (final (value, label) in cancellationPackageSentVia) {
    if (value == sentVia) return label;
  }
  return sentVia;
}

/// Erkennt Kündigung-Entwürfe im Vorlagen-System an ihrer Vorlagen-ID.
bool _isCancellationTemplate(TemplateDocumentRow doc) =>
    doc.templateId.startsWith('kuendigung');

class CancellationPackageScreen extends ConsumerStatefulWidget {
  const CancellationPackageScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<CancellationPackageScreen> createState() =>
      _CancellationPackageScreenState();
}

class _CancellationPackageScreenState
    extends ConsumerState<CancellationPackageScreen> {
  VaultDocumentRow? _doc;
  List<TemplateDocumentRow> _templates = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final doc =
          await ref.read(vaultDaoProvider).getDocument(widget.id);
      final templates =
          await ref.read(templateDaoProvider).allDocuments();
      if (!mounted) return;
      setState(() {
        _doc = doc;
        // Kündigung-Entwürfe zuerst, dann alle übrigen Vorlagen-
        // Dokumente (der Nutzer entscheidet, was er verknüpft).
        _templates = [
          ...templates.where(_isCancellationTemplate),
          ...templates.where((t) => !_isCancellationTemplate(t)),
        ];
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = errorWithDetail(
              e, 'Kündigungs-Pakete konnten nicht geladen werden');
          _loading = false;
        });
      }
    }
  }

  String? _templateTitle(String? templateDocumentId) {
    if (templateDocumentId == null) return null;
    for (final t in _templates) {
      if (t.id == templateDocumentId) return t.title;
    }
    return null; // Entwurf wurde gelöscht (FK SET NULL räumt die ID ab).
  }

  Future<void> _createPackage() async {
    String? templateId =
        _templates.isEmpty ? null : _templates.first.id;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Kündigungs-Paket anlegen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_templates.isEmpty)
                  const Text(
                    'Noch kein Kündigung-Entwurf vorhanden. Lege zuerst '
                    'im Vorlagen-Bereich eine Kündigung an — das Paket '
                    'kann auch ohne Entwurf angelegt und später '
                    'verknüpft werden.',
                  )
                else
                  DropdownButtonFormField<String?>(
                    initialValue: templateId,
                    decoration: const InputDecoration(
                      labelText: 'Kündigung (Vorlagen-Entwurf)',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('Ohne Entwurf'),
                      ),
                      for (final t in _templates)
                        DropdownMenuItem<String?>(
                          value: t.id,
                          child: Text(
                            _isCancellationTemplate(t)
                                ? t.title
                                : '${t.title} (andere Vorlage)',
                          ),
                        ),
                    ],
                    onChanged: (v) =>
                        setDialogState(() => templateId = v),
                  ),
                const SizedBox(height: 12),
                const Text(
                  'Die App versendet die Kündigung nicht — das Paket '
                  'dokumentiert nur deinen eigenen Versand.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Abbrechen'),
            ),
            if (_templates.isEmpty)
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(false);
                  context.go('/templates');
                },
                child: const Text('Zum Vorlagen-Bereich'),
              ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Anlegen'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref.read(vaultDaoProvider).addCancellationPackage(
            documentId: widget.id,
            templateDocumentId: templateId,
          );
    } catch (e) {
      if (mounted) {
        showMessage(context, operationFailedText(e, 'Anlegen'));
      }
    }
  }

  Future<void> _editPackage(CancellationPackageRow pkg) async {
    String status = pkg.status;
    String sentVia = pkg.sentVia;
    String? templateId = pkg.templateDocumentId;
    DateTime? sentDate = pkg.sentDate != null
        ? DateTime.fromMillisecondsSinceEpoch(pkg.sentDate!)
        : null;
    final trackingController =
        TextEditingController(text: pkg.trackingNumber);
    final notesController = TextEditingController(text: pkg.notes);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Kündigungs-Paket bearbeiten'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String?>(
                  initialValue: templateId,
                  decoration: const InputDecoration(
                    labelText: 'Kündigung (Vorlagen-Entwurf)',
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('Ohne Entwurf'),
                    ),
                    for (final t in _templates)
                      DropdownMenuItem<String?>(
                        value: t.id,
                        child: Text(t.title),
                      ),
                  ],
                  onChanged: (v) =>
                      setDialogState(() => templateId = v),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: [
                    for (final (value, label)
                        in cancellationPackageStatuses)
                      DropdownMenuItem(value: value, child: Text(label)),
                  ],
                  onChanged: (v) =>
                      setDialogState(() => status = v ?? status),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: sentVia,
                  decoration:
                      const InputDecoration(labelText: 'Versandweg'),
                  items: [
                    for (final (value, label)
                        in cancellationPackageSentVia)
                      DropdownMenuItem(value: value, child: Text(label)),
                  ],
                  onChanged: (v) =>
                      setDialogState(() => sentVia = v ?? sentVia),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Versanddatum'),
                  subtitle: Text(formatDateLabel(sentDate)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (sentDate != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () =>
                              setDialogState(() => sentDate = null),
                        ),
                      const Icon(Icons.calendar_month),
                    ],
                  ),
                  onTap: () async {
                    final picked =
                        await pickDate(context, initial: sentDate);
                    if (picked != null) {
                      setDialogState(() => sentDate = picked);
                    }
                  },
                ),
                TextField(
                  controller: trackingController,
                  decoration: const InputDecoration(
                    labelText: 'Sendungsnummer (Freitext, optional)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Notizen'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Speichern'),
            ),
          ],
        ),
      ),
    );
    final tracking = trackingController.text.trim();
    final notes = notesController.text.trim();
    trackingController.dispose();
    notesController.dispose();
    if (confirmed != true || !mounted) return;
    try {
      await ref.read(vaultDaoProvider).updateCancellationPackage(
            pkg.copyWith(
              templateDocumentId: Value(templateId),
              status: status,
              sentDate: Value(sentDate?.millisecondsSinceEpoch),
              sentVia: sentVia,
              trackingNumber: tracking,
              notes: notes,
            ),
          );
    } catch (e) {
      if (mounted) {
        showMessage(context, operationFailedText(e, 'Speichern'));
      }
    }
  }

  Future<void> _deletePackage(CancellationPackageRow pkg) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Kündigungs-Paket löschen?',
      message: 'Das Paket mit seinem Versandnachweis wird gelöscht. '
          'Vertrag und Kündigung-Entwurf bleiben erhalten.',
    );
    if (!confirmed) return;
    try {
      await ref.read(vaultDaoProvider).deleteCancellationPackage(pkg.id);
    } catch (e) {
      if (mounted) {
        showMessage(context, operationFailedText(e, 'Löschen'));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null || _doc == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kündigungs-Paket')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(_error ?? 'Dokument nicht gefunden.'),
          ),
        ),
      );
    }
    final packagesAsync = ref.watch(_packagesProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: const Text('Kündigungs-Paket')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createPackage,
        icon: const Icon(Icons.add),
        label: const Text('Paket'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text('Zu: ${_doc!.title}'),
                subtitle: const Text(
                  'Die App versendet nichts. Das Paket dokumentiert nur '
                  'deinen eigenen Versand der Kündigung — Entwurf, '
                  'Versandweg, Datum und Sendungsnummer an einem Ort.',
                ),
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () => context.go('/templates'),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Neue Kündigung im Vorlagen-Bereich '
                'erstellen'),
          ),
          Expanded(
            child: AsyncValueView<List<CancellationPackageRow>>(
              value: packagesAsync,
              emptyText: 'Noch kein Kündigungs-Paket zu diesem Vertrag.',
              data: (packages) => ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  for (final pkg in packages) _packageTile(pkg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _packageTile(CancellationPackageRow pkg) {
    final templateTitle = _templateTitle(pkg.templateDocumentId);
    final lines = <String>[
      'Status: ${_statusLabel(pkg.status)}',
      if (pkg.templateDocumentId != null)
        'Kündigung: ${templateTitle ?? 'Entwurf wurde gelöscht'}',
      if (pkg.sentVia.isNotEmpty)
        'Versand: ${_sentViaLabel(pkg.sentVia)}'
            '${pkg.sentDate != null ? ' am ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(pkg.sentDate!))}' : ''}',
      if (pkg.trackingNumber.isNotEmpty)
        'Sendungsnummer: ${pkg.trackingNumber}',
      if (pkg.notes.isNotEmpty) pkg.notes,
    ];
    return Card(
      child: ListTile(
        leading: const Icon(Icons.mark_email_read_outlined),
        title: Text(_statusLabel(pkg.status)),
        subtitle: Text(lines.skip(1).join('\n')),
        trailing: PopupMenuButton<String>(
          onSelected: (action) {
            if (action == 'edit') _editPackage(pkg);
            if (action == 'delete') _deletePackage(pkg);
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'edit', child: Text('Bearbeiten')),
            PopupMenuItem(value: 'delete', child: Text('Löschen')),
          ],
        ),
        onTap: () => _editPackage(pkg),
      ),
    );
  }
}

final _packagesProvider =
    StreamProvider.family<List<CancellationPackageRow>, String>((ref, id) {
  return ref.watch(vaultDaoProvider).watchCancellationPackagesForDocument(id);
});
