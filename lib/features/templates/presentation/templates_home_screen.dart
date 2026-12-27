/// Vorlagen-Galerie (Spezifikation §10.10): Karten je Dokumenttyp plus
/// Abschnitt „Meine Dokumente" mit den gespeicherten Vorlagen-Dokumenten.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../html_templates/application/html_template_service.dart'
    show htmlTemplateIdPrefix;
import '../../html_templates/presentation/html_templates_section.dart';
import '../domain/template_definitions.dart';
import '../../../core/utils/user_error.dart';

/// Material-Icon zu einem Icon-Namen aus der Registry.
IconData templateIcon(String name) {
  switch (name) {
    case 'contact_page':
      return Icons.contact_page_outlined;
    case 'mail':
      return Icons.mail_outline;
    case 'home':
      return Icons.home_outlined;
    case 'description':
      return Icons.description_outlined;
    case 'groups':
      return Icons.groups_outlined;
    case 'work':
      return Icons.work_outline;
    case 'assignment_ind':
      return Icons.assignment_ind_outlined;
    case 'receipt_long':
      return Icons.receipt_long_outlined;
    case 'request_quote':
      return Icons.request_quote_outlined;
    case 'receipt':
      return Icons.receipt_outlined;
    case 'celebration':
      return Icons.celebration_outlined;
    case 'fact_check':
      return Icons.fact_check_outlined;
    default:
      return Icons.article_outlined;
  }
}

class TemplatesHomeScreen extends ConsumerWidget {
  const TemplatesHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myDocs = ref.watch(templateDocumentsProvider);
    final categories = <String, List<TemplateDefinition>>{};
    for (final def in templateDefinitions) {
      categories.putIfAbsent(def.category, () => []).add(def);
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Vorlagen & Designs')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              'Erst ein Design wählen, dann das Formular ausfüllen — '
              'der Text ist danach frei editierbar. Alles bleibt offline '
              'auf diesem Gerät.',
            ),
          ),
          // HTML-Vorlagen-Engine (§10.12) mit eigenen Entwürfen.
          const HtmlTemplatesSection(),
          for (final entry in categories.entries) ...[
            SectionHeader(entry.key),
            for (final def in entry.value)
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: Icon(templateIcon(def.iconName)),
                  title: Text(def.title),
                  subtitle: Text(
                      '${def.description}\n${def.designs.length} Designs'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/templates/${def.id}'),
                ),
              ),
          ],
          const SectionHeader('Meine Dokumente'),
          myDocs.when(
            data: (allDocs) {
              // Engine-Entwürfe (§10.12) erscheinen in der HTML-Sektion
              // oben, nicht in dieser klassischen Liste.
              final docs = allDocs
                  .where((d) => !d.templateId.startsWith(htmlTemplateIdPrefix))
                  .toList();
              if (docs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Noch keine Dokumente. Wähle oben eine '
                      'Vorlage, um das erste zu erstellen.'),
                );
              }
              return Column(
                children: [
                  for (final doc in docs)
                    Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      child: ListTile(
                        leading: Icon(templateIcon(
                            templateById(doc.templateId).iconName)),
                        title: Text(doc.title),
                        subtitle: Text(
                          '${templateById(doc.templateId).title} · '
                          'Design: ${templateById(doc.templateId).designById(doc.designId).name}'
                          '${doc.vaultDocumentId != null ? ' · im Tresor gespeichert' : ''}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Dokument löschen',
                          onPressed: () async {
                            final confirmed = await showConfirmDialog(
                              context,
                              title: 'Dokument löschen?',
                              message: '„${doc.title}" wird gelöscht. Ein '
                                  'bereits im Tresor gespeichertes PDF '
                                  'bleibt dort erhalten.',
                            );
                            if (!confirmed) return;
                            await ref
                                .read(templateDaoProvider)
                                .deleteDocument(doc.id);
                            if (context.mounted) {
                              showMessage(context, 'Dokument gelöscht.');
                            }
                          },
                        ),
                        onTap: () =>
                            context.go('/templates/doc/${doc.id}'),
                      ),
                    ),
                ],
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text(errorWithDetail(e, 'Fehler beim Laden')),
            ),
          ),
        ],
      ),
    );
  }
}
