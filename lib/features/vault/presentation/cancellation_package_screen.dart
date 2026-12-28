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

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Status-Werte der Spalte `cancellation_packages.status`
/// (gespeicherte Konstanten; Anzeige über
/// [cancellationPackageStatusLabel]).
const List<String> cancellationPackageStatusValues = [
  'draft',
  'sent',
  'acknowledged',
  'cancelled',
];

/// Versandwege der Spalte `cancellation_packages.sent_via`
/// (gespeicherte Konstanten; Anzeige über
/// [cancellationPackageSentViaLabel]).
const List<String> cancellationPackageSentViaValues = [
  '',
  'post',
  'email',
  'portal',
  'personal',
];

/// Lokalisierte Anzeige eines Paket-Status (§10.20).
String cancellationPackageStatusLabel(AppLocalizations l10n, String status) {
  switch (status) {
    case 'draft':
      return l10n.cancelPkgStatusDraft;
    case 'sent':
      return l10n.cancelPkgStatusSent;
    case 'acknowledged':
      return l10n.cancelPkgStatusAcknowledged;
    case 'cancelled':
      return l10n.cancelPkgStatusCancelled;
    default:
      return status;
  }
}

/// Lokalisierte Anzeige eines Versandwegs (§10.20).
String cancellationPackageSentViaLabel(AppLocalizations l10n, String sentVia) {
  switch (sentVia) {
    case '':
      return l10n.cancelPkgSentViaNone;
    case 'post':
      return l10n.cancelPkgSentViaPost;
    case 'email':
      return l10n.cancelPkgSentViaEmail;
    case 'portal':
      return l10n.cancelPkgSentViaPortal;
    case 'personal':
      return l10n.cancelPkgSentViaPersonal;
    default:
      return sentVia;
  }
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
              e, context.l10n.cancelPkgLoadFailed,
              l10n: context.l10n);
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
        builder: (context, setDialogState) {
          final l10n = context.l10n;
          return AlertDialog(
            title: Text(l10n.cancelPkgCreateTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_templates.isEmpty)
                    Text(l10n.cancelPkgNoDraft)
                  else
                    DropdownButtonFormField<String?>(
                      initialValue: templateId,
                      decoration: InputDecoration(
                        labelText: l10n.cancelPkgTemplateLabel,
                      ),
                      items: [
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(l10n.cancelPkgWithoutDraft),
                        ),
                        for (final t in _templates)
                          DropdownMenuItem<String?>(
                            value: t.id,
                            child: Text(
                              _isCancellationTemplate(t)
                                  ? t.title
                                  : l10n.cancelPkgOtherTemplateSuffix(t.title),
                            ),
                          ),
                      ],
                      onChanged: (v) =>
                          setDialogState(() => templateId = v),
                    ),
                  const SizedBox(height: 12),
                  Text(l10n.cancelPkgNoSendNote),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.cancel),
              ),
              if (_templates.isEmpty)
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop(false);
                    context.go('/templates');
                  },
                  child: Text(l10n.cancelPkgGoToTemplates),
                ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.cancelPkgCreateAction),
              ),
            ],
          );
        },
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
        showMessage(
          context,
          operationFailedText(e, context.l10n.cancelPkgCreateAction,
              l10n: context.l10n),
        );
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
        builder: (context, setDialogState) {
          final l10n = context.l10n;
          return AlertDialog(
            title: Text(l10n.cancelPkgEditTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String?>(
                    initialValue: templateId,
                    decoration: InputDecoration(
                      labelText: l10n.cancelPkgTemplateLabel,
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.cancelPkgWithoutDraft),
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
                    decoration: InputDecoration(labelText: l10n.vaultStatus),
                    items: [
                      for (final value in cancellationPackageStatusValues)
                        DropdownMenuItem(
                          value: value,
                          child: Text(
                              cancellationPackageStatusLabel(l10n, value)),
                        ),
                    ],
                    onChanged: (v) =>
                        setDialogState(() => status = v ?? status),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: sentVia,
                    decoration:
                        InputDecoration(labelText: l10n.cancelPkgSentViaLabel),
                    items: [
                      for (final value in cancellationPackageSentViaValues)
                        DropdownMenuItem(
                          value: value,
                          child: Text(
                              cancellationPackageSentViaLabel(l10n, value)),
                        ),
                    ],
                    onChanged: (v) =>
                        setDialogState(() => sentVia = v ?? sentVia),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.cancelPkgSentDateLabel),
                    subtitle:
                        Text(formatDate(sentDate, l10n.localeName)),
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
                    decoration: InputDecoration(
                      labelText: l10n.cancelPkgTrackingLabel,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesController,
                    maxLines: 3,
                    decoration:
                        InputDecoration(labelText: l10n.vaultNotes),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.save),
              ),
            ],
          );
        },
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
        showMessage(
          context,
          operationFailedText(e, context.l10n.save, l10n: context.l10n),
        );
      }
    }
  }

  Future<void> _deletePackage(CancellationPackageRow pkg) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.cancelPkgDeleteTitle,
      message: l10n.cancelPkgDeleteMessage,
    );
    if (!confirmed) return;
    try {
      await ref.read(vaultDaoProvider).deleteCancellationPackage(pkg.id);
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.delete, l10n: context.l10n),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null || _doc == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.cancelPkgTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(_error ?? l10n.docNotFound),
          ),
        ),
      );
    }
    final packagesAsync = ref.watch(_packagesProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.cancelPkgTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createPackage,
        icon: const Icon(Icons.add),
        label: Text(l10n.cancelPkgFab),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.cancelPkgForTitle(_doc!.title)),
                subtitle: Text(l10n.cancelPkgIntro),
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () => context.go('/templates'),
            icon: const Icon(Icons.description_outlined),
            label: Text(l10n.cancelPkgNewTemplateAction),
          ),
          Expanded(
            child: AsyncValueView<List<CancellationPackageRow>>(
              value: packagesAsync,
              emptyText: l10n.cancelPkgEmpty,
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
    final l10n = context.l10n;
    final templateTitle = _templateTitle(pkg.templateDocumentId);
    final lines = <String>[
      if (pkg.templateDocumentId != null)
        l10n.cancelPkgLineCancellation(
            templateTitle ?? l10n.cancelPkgDraftDeleted),
      if (pkg.sentVia.isNotEmpty)
        '${l10n.cancelPkgLineSent(cancellationPackageSentViaLabel(l10n, pkg.sentVia))}'
            '${pkg.sentDate != null ? l10n.cancelPkgSentOnSuffix(formatDate(DateTime.fromMillisecondsSinceEpoch(pkg.sentDate!), l10n.localeName)) : ''}',
      if (pkg.trackingNumber.isNotEmpty)
        l10n.cancelPkgLineTracking(pkg.trackingNumber),
      if (pkg.notes.isNotEmpty) pkg.notes,
    ];
    return Card(
      child: ListTile(
        leading: const Icon(Icons.mark_email_read_outlined),
        title: Text(cancellationPackageStatusLabel(l10n, pkg.status)),
        subtitle: Text(lines.join('\n')),
        trailing: PopupMenuButton<String>(
          onSelected: (action) {
            if (action == 'edit') _editPackage(pkg);
            if (action == 'delete') _deletePackage(pkg);
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
            PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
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
