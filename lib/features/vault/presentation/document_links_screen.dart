/// Vertrags-Stammbaum eines Dokuments (Paket 3): zeigt die
/// Verknüpfungen in beide Richtungen — „verweist auf" und „wird
/// verwiesen von" —, erlaubt das Anlegen neuer Verknüpfungen
/// (Dokument-Auswahl, Relation, optionales Label) und das Löschen.
/// Selbstverweise und Zyklen lehnt die Domain-Logik ab; die
/// Begründung wird dem Nutzer gezeigt.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/user_error.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/document_links.dart';

/// Lokalisierte Anzeige einer Verknüpfungs-Relation (Anzeige zu
/// [documentLinkRelationLabel] aus der Domain-Schicht, §10.20).
String documentLinkRelationLabelLocalized(
    AppLocalizations l10n, String relation) {
  switch (relation) {
    case documentLinkRelationSupplement:
      return l10n.docLinkRelationSupplement;
    case documentLinkRelationCancellation:
      return l10n.docLinkRelationCancellation;
    case documentLinkRelationInvoice:
      return l10n.docLinkRelationInvoice;
    case documentLinkRelationRelated:
      return l10n.docLinkRelationRelated;
    default:
      return relation;
  }
}

class DocumentLinksScreen extends ConsumerStatefulWidget {
  const DocumentLinksScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<DocumentLinksScreen> createState() =>
      _DocumentLinksScreenState();
}

class _DocumentLinksScreenState extends ConsumerState<DocumentLinksScreen> {
  VaultDocumentRow? _doc;
  List<VaultDocumentRow> _allDocs = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final dao = ref.read(vaultDaoProvider);
      final doc = await dao.getDocument(widget.id);
      final all = await dao.watchDocuments().first;
      if (!mounted) return;
      setState(() {
        _doc = doc;
        _allDocs = all;
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = errorWithDetail(
              e, context.l10n.docLinkLoadFailed,
              l10n: context.l10n);
          _loading = false;
        });
      }
    }
  }

  String _titleOf(String documentId) {
    for (final doc in _allDocs) {
      if (doc.id == documentId) return doc.title;
    }
    return context.l10n.docLinkDeletedDocument;
  }

  Future<void> _addLink() async {
    final candidates = [
      for (final doc in _allDocs)
        if (doc.id != widget.id) doc,
    ];
    if (candidates.isEmpty) {
      showMessage(context, context.l10n.docLinkNoSecondDocument);
      return;
    }
    String targetId = candidates.first.id;
    String relation = documentLinkRelationRelated;
    final labelController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final l10n = context.l10n;
          return AlertDialog(
            title: Text(l10n.docLinkCreateTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: targetId,
                    decoration: InputDecoration(
                      labelText: l10n.docLinkTargetLabel,
                    ),
                    items: [
                      for (final doc in candidates)
                        DropdownMenuItem(
                            value: doc.id, child: Text(doc.title)),
                    ],
                    onChanged: (v) =>
                        setDialogState(() => targetId = v ?? targetId),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: relation,
                    decoration: InputDecoration(labelText: l10n.docLinkKindLabel),
                    items: [
                      for (final r in documentLinkRelations)
                        DropdownMenuItem(
                          value: r,
                          child: Text(
                              documentLinkRelationLabelLocalized(l10n, r)),
                        ),
                    ],
                    onChanged: (v) =>
                        setDialogState(() => relation = v ?? relation),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: labelController,
                    decoration: InputDecoration(
                      labelText: l10n.docLinkLabelOptional,
                      hintText: l10n.docLinkLabelHint,
                    ),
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
                child: Text(l10n.docLinkCreateAction),
              ),
            ],
          );
        },
      ),
    );
    final label = labelController.text.trim();
    labelController.dispose();
    if (confirmed != true || !mounted) return;
    try {
      await ref.read(vaultDaoProvider).addDocumentLink(
            fromDocumentId: widget.id,
            toDocumentId: targetId,
            relation: relation,
            label: label,
          );
    } on ArgumentError catch (e) {
      if (mounted) showMessage(context, '${e.message}');
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.docLinkCreateAction,
              l10n: context.l10n),
        );
      }
    }
  }

  Future<void> _deleteLink(DocumentLinkRow link) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.docLinkDeleteTitle,
      message: l10n.docLinkDeleteMessage,
    );
    if (!confirmed) return;
    try {
      await ref.read(vaultDaoProvider).deleteDocumentLink(link.id);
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
        appBar: AppBar(title: Text(l10n.docLinksTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(_error ?? l10n.docNotFound),
          ),
        ),
      );
    }
    final linksAsync =
        ref.watch(_linksProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.docLinksTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addLink,
        icon: const Icon(Icons.add_link),
        label: Text(l10n.docLinkFab),
      ),
      body: AsyncValueView<List<DocumentLinkRow>>(
        value: linksAsync,
        emptyText: l10n.docLinksEmpty,
        data: (links) {
          final groups = groupDocumentLinks(
            widget.id,
            [
              for (final row in links)
                DocumentLinkEdge(
                  id: row.id,
                  fromDocumentId: row.fromDocumentId,
                  toDocumentId: row.toDocumentId,
                  relation: row.relation,
                  label: row.label,
                ),
            ],
          );
          final byId = {for (final row in links) row.id: row};
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.account_tree_outlined),
                  title: Text(_doc!.title),
                  subtitle: Text(l10n.docLinksIntro),
                ),
              ),
              if (groups.outgoing.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.docLinksOutgoing,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                for (final edge in groups.outgoing)
                  _linkTile(
                    context,
                    link: byId[edge.id]!,
                    otherId: edge.toDocumentId,
                    directionIcon: Icons.arrow_outward,
                  ),
              ],
              if (groups.incoming.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.docLinksIncoming,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                for (final edge in groups.incoming)
                  _linkTile(
                    context,
                    link: byId[edge.id]!,
                    otherId: edge.fromDocumentId,
                    directionIcon: Icons.subdirectory_arrow_right,
                  ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _linkTile(
    BuildContext context, {
    required DocumentLinkRow link,
    required String otherId,
    required IconData directionIcon,
  }) {
    final l10n = context.l10n;
    final relationText =
        documentLinkRelationLabelLocalized(l10n, link.relation);
    return Card(
      child: ListTile(
        leading: Icon(directionIcon),
        title: Text(_titleOf(otherId)),
        subtitle: Text(
          link.label.isEmpty ? relationText : '$relationText · ${link.label}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.link_off_outlined),
          tooltip: l10n.docLinkDeleteTooltip,
          onPressed: () => _deleteLink(link),
        ),
        onTap: () => context.go('/vault/doc/$otherId/view'),
      ),
    );
  }
}

final _linksProvider =
    StreamProvider.family<List<DocumentLinkRow>, String>((ref, id) {
  return ref.watch(vaultDaoProvider).watchLinksForDocument(id);
});
