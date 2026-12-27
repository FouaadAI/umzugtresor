/// Abschnitt „HTML-Vorlagen" auf dem Vorlagen-Startbildschirm
/// (Spezifikation §10.12): die Pakete der lokalen HTML/CSS-Engine
/// (gebündelt + importiert), die gespeicherten Engine-Entwürfe und der
/// ZIP-Import eigener Pakete. Alles offline; importierte Pakete werden
/// vor dem Ablegen vollständig geprüft (Schema + Sicherheitsgrenze).
library;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/templates/template_engine.dart';
import '../application/html_template_service.dart';
import '../../../core/utils/user_error.dart';

class HtmlTemplatesSection extends ConsumerStatefulWidget {
  const HtmlTemplatesSection({super.key});

  @override
  ConsumerState<HtmlTemplatesSection> createState() =>
      _HtmlTemplatesSectionState();
}

class _HtmlTemplatesSectionState extends ConsumerState<HtmlTemplatesSection> {
  Future<({List<TemplatePackage> packages, List<String> importErrors})>?
      _packagesFuture;
  bool _importing = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _packagesFuture =
        ref.read(htmlTemplateServiceProvider).listPackages();
  }

  Future<void> _importZip() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
      withData: true,
    );
    final file = result?.files.single;
    if (file?.bytes == null) return;
    setState(() => _importing = true);
    try {
      final package = await ref
          .read(htmlTemplateServiceProvider)
          .importPackageZip(file!.bytes!);
      if (!mounted) return;
      showMessage(context,
          'Vorlage „${package.title}" importiert und geprüft.');
      setState(_reload);
    } catch (e) {
      if (mounted) {
        showMessage(context, errorWithDetail(e, 'Import abgelehnt'));
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final allDocs = ref.watch(templateDocumentsProvider);
    final htmlDrafts = allDocs.valueOrNull
            ?.where((d) => d.templateId.startsWith(htmlTemplateIdPrefix))
            .toList() ??
        const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('HTML-Vorlagen (neue Engine)'),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Lokale HTML/CSS-Vorlagen mit Formular, Direkt-Bearbeitung '
            'und Schwarz-Weiß-Druckmodus. Kein Netz, keine externen '
            'Inhalte — Pakete werden beim Laden geprüft.',
          ),
        ),
        FutureBuilder(
          future: _packagesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Vorlagen konnten nicht geladen werden: '
                    '${snapshot.error}'),
              );
            }
            final data = snapshot.data!;
            return Column(
              children: [
                for (final error in data.importErrors)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    child: Text(error,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error)),
                  ),
                for (final package in data.packages)
                  Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: ListTile(
                      leading: const Icon(Icons.code_outlined),
                      title: Text(package.title),
                      subtitle: Text(
                        '${package.schema.description}'
                        '${package.source == 'import' ? '\nImportiertes Paket' : ''}',
                      ),
                      isThreeLine: package.schema.description.isNotEmpty,
                      trailing: package.source == 'import'
                          ? IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: 'Importiertes Paket löschen',
                              onPressed: () async {
                                final confirmed = await showConfirmDialog(
                                  context,
                                  title: 'Paket löschen?',
                                  message:
                                      '„${package.title}" wird entfernt. Gespeicherte Entwürfe bleiben bestehen, lassen sich aber ohne das Paket nicht mehr öffnen.',
                                );
                                if (!confirmed) return;
                                await ref
                                    .read(htmlTemplateServiceProvider)
                                    .deleteImportedPackage(package.id);
                                if (mounted) setState(_reload);
                              },
                            )
                          : const Icon(Icons.chevron_right),
                      onTap: () =>
                          context.go('/templates/html/${package.id}'),
                    ),
                  ),
              ],
            );
          },
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: OutlinedButton.icon(
            icon: _importing
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.file_upload_outlined),
            label: const Text('Eigenes Vorlagen-Paket importieren (ZIP)'),
            onPressed: _importing ? null : _importZip,
          ),
        ),
        if (htmlDrafts.isNotEmpty) ...[
          const SectionHeader('Meine HTML-Entwürfe'),
          for (final doc in htmlDrafts)
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: ListTile(
                leading: const Icon(Icons.article_outlined),
                title: Text(doc.title),
                subtitle: Text(
                  'HTML-Vorlage'
                  '${doc.vaultDocumentId != null ? ' · PDF im Tresor' : ''}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Entwurf löschen',
                  onPressed: () async {
                    final confirmed = await showConfirmDialog(
                      context,
                      title: 'Entwurf löschen?',
                      message: '„${doc.title}" wird gelöscht. Ein bereits '
                          'im Tresor gespeichertes PDF bleibt dort erhalten.',
                    );
                    if (!confirmed) return;
                    await ref.read(htmlTemplateServiceProvider).deleteDraft(
                          ref.read(templateDaoProvider),
                          ref.read(searchDaoProvider),
                          doc.id,
                        );
                  },
                ),
                onTap: () => context.go('/templates/html-draft/${doc.id}'),
              ),
            ),
        ],
      ],
    );
  }
}
