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

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/user_error.dart';
import '../domain/document_links.dart';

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
          _error = errorWithDetail(e, 'Verknüpfungen konnten nicht '
              'geladen werden');
          _loading = false;
        });
      }
    }
  }

  String _titleOf(String documentId) {
    for (final doc in _allDocs) {
      if (doc.id == documentId) return doc.title;
    }
    return 'Gelöschtes Dokument';
  }

  Future<void> _addLink() async {
    final candidates = [
      for (final doc in _allDocs)
        if (doc.id != widget.id) doc,
    ];
    if (candidates.isEmpty) {
      showMessage(
        context,
        'Es gibt noch kein zweites Dokument im Tresor, mit dem dieses '
        'Dokument verknüpft werden könnte.',
      );
      return;
    }
    String targetId = candidates.first.id;
    String relation = documentLinkRelationRelated;
    final labelController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Verknüpfung anlegen'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: targetId,
                  decoration: const InputDecoration(
                    labelText: 'Verweist auf Dokument',
                  ),
                  items: [
                    for (final doc in candidates)
                      DropdownMenuItem(value: doc.id, child: Text(doc.title)),
                  ],
                  onChanged: (v) =>
                      setDialogState(() => targetId = v ?? targetId),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: relation,
                  decoration: const InputDecoration(labelText: 'Art'),
                  items: [
                    for (final r in documentLinkRelations)
                      DropdownMenuItem(
                        value: r,
                        child: Text(documentLinkRelationLabel(r)),
                      ),
                  ],
                  onChanged: (v) =>
                      setDialogState(() => relation = v ?? relation),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: labelController,
                  decoration: const InputDecoration(
                    labelText: 'Bezeichnung (optional)',
                    hintText: 'z. B. Nachtrag Nr. 2',
                  ),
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
              child: const Text('Verknüpfen'),
            ),
          ],
        ),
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
        showMessage(context, operationFailedText(e, 'Verknüpfen'));
      }
    }
  }

  Future<void> _deleteLink(DocumentLinkRow link) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Verknüpfung löschen?',
      message: 'Die Verknüpfung wird entfernt. Die Dokumente selbst '
          'bleiben im Tresor.',
    );
    if (!confirmed) return;
    try {
      await ref.read(vaultDaoProvider).deleteDocumentLink(link.id);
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
        appBar: AppBar(title: const Text('Vertrags-Stammbaum')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(_error ?? 'Dokument nicht gefunden.'),
          ),
        ),
      );
    }
    final linksAsync =
        ref.watch(_linksProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: const Text('Vertrags-Stammbaum')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addLink,
        icon: const Icon(Icons.add_link),
        label: const Text('Verknüpfung'),
      ),
      body: AsyncValueView<List<DocumentLinkRow>>(
        value: linksAsync,
        emptyText: 'Noch keine Verknüpfungen.\nVerknüpfe dieses Dokument '
            'z. B. mit seinem Nachtrag, der zugehörigen Kündigung oder '
            'einer Rechnung.',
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
                  subtitle: const Text(
                    'Der Stammbaum zeigt, welche Dokumente zusammenhängen '
                    '— z. B. Vertrag, Nachtrag, Kündigung und Rechnung.',
                  ),
                ),
              ),
              if (groups.outgoing.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Verweist auf',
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
                  'Wird verwiesen von',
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
    final relationText = documentLinkRelationLabel(link.relation);
    return Card(
      child: ListTile(
        leading: Icon(directionIcon),
        title: Text(_titleOf(otherId)),
        subtitle: Text(
          link.label.isEmpty ? relationText : '$relationText · ${link.label}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.link_off_outlined),
          tooltip: 'Verknüpfung löschen',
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
