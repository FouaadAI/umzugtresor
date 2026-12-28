/// Vorlagen-Galerie (Spezifikation §10.10, §10.12, §10.18):
/// Klassische Vorlagen und Pakete der HTML-Engine erscheinen seit
/// v1.8.1 in denselben Fachgebieten (gallery_categories.dart); die
/// Engine-Herkunft zeigt ein HTML-Badge an der Karte statt einer
/// getrennten Sektion, Restfälle landen in „Sonstiges". Darunter:
/// „Meine Dokumente" (klassische Entwürfe) und „Meine HTML-Entwürfe".
///
/// Scroll-Stabilität (§10.18): Die Liste trägt einen
/// [PageStorageKey], damit die Position das Verlassen und
/// Zurückkehren überlebt; die Pakete werden einmalig im State
/// geladen (kein Future-Neuaufbau bei Rebuilds) und jede Karte/jede
/// Überschrift hat einen stabilen [ValueKey], damit
/// Provider-Aktualisierungen (z. B. neue Entwürfe) die Identität der
/// Einträge — und damit die Scroll-Position — nicht verschieben.
library;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/templates/template_engine.dart';
import '../../../core/utils/user_error.dart';
import '../../html_templates/application/html_template_service.dart';
import '../domain/gallery_categories.dart';
import '../domain/template_definitions.dart';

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

/// Dezentes Badge für Einträge der HTML-Engine (§10.18): Die
/// Herkunft ist an der Karte ablesbar, ohne dass die Galerie in
/// zwei Listen zerfällt. Duplikate zu klassischen Vorlagen (z. B.
/// „Einladung", „Besprechungsprotokoll") sind so klar unterscheidbar.
class HtmlBadge extends StatelessWidget {
  const HtmlBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'HTML',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: scheme.onSecondaryContainer,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class TemplatesHomeScreen extends ConsumerStatefulWidget {
  const TemplatesHomeScreen({super.key});

  @override
  ConsumerState<TemplatesHomeScreen> createState() =>
      _TemplatesHomeScreenState();
}

class _TemplatesHomeScreenState extends ConsumerState<TemplatesHomeScreen> {
  List<TemplatePackage> _packages = const [];
  List<String> _importErrors = const [];
  bool _packagesLoading = true;
  Object? _packagesError;
  bool _importing = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    setState(() {
      _packagesLoading = true;
      _packagesError = null;
    });
    try {
      final data =
          await ref.read(htmlTemplateServiceProvider).listPackages();
      if (!mounted) return;
      setState(() {
        _packages = data.packages;
        _importErrors = data.importErrors;
        _packagesLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _packagesError = e;
        _packagesLoading = false;
      });
    }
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
          context.l10n.galleryImportSuccess(package.title));
      await _reload();
    } catch (e) {
      if (mounted) {
        showMessage(context,
              errorWithDetail(e, context.l10n.galleryImportRejected,
                  l10n: context.l10n));
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  Widget _classicCard(TemplateDefinition def) {
    return Card(
      key: ValueKey('classic-${def.id}'),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Icon(templateIcon(def.iconName)),
        title: Text(def.title),
        subtitle: Text(
            '${def.description}\n${context.l10n.galleryDesignCount(def.designs.length)}'),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go('/templates/${def.id}'),
      ),
    );
  }

  Widget _packageCard(TemplatePackage package) {
    final isImport = package.source == 'import';
    return Card(
      key: ValueKey('package-${package.id}'),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: const Icon(Icons.code_outlined),
        title: Row(
          children: [
            Expanded(child: Text(package.title)),
            const SizedBox(width: 8),
            const HtmlBadge(),
          ],
        ),
        subtitle: Text(
          '${package.schema.description}'
          '${isImport ? '\n${context.l10n.galleryImportedPackage}' : ''}',
        ),
        isThreeLine: package.schema.description.isNotEmpty,
        trailing: isImport
            ? IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: context.l10n.galleryDeletePackageTooltip,
                onPressed: () async {
                  final confirmed = await showConfirmDialog(
                    context,
                    title: context.l10n.galleryDeletePackageTitle,
                    message: context.l10n
                        .galleryDeletePackageMessage(package.title),
                  );
                  if (!confirmed) return;
                  await ref
                      .read(htmlTemplateServiceProvider)
                      .deleteImportedPackage(package.id);
                  if (mounted) await _reload();
                },
              )
            : const Icon(Icons.chevron_right),
        onTap: () => context.go('/templates/html/${package.id}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myDocs = ref.watch(templateDocumentsProvider);

    // Zusammengeführte Fachgebiete: klassische Vorlagen und
    // Engine-Pakete je Kategorie, innerhalb der Kategorie nach
    // Titel sortiert.
    final classicByCategory = <String, List<TemplateDefinition>>{};
    for (final def in templateDefinitions) {
      classicByCategory
          .putIfAbsent(galleryCategoryForClassic(def.category), () => [])
          .add(def);
    }
    final packagesByCategory = <String, List<TemplatePackage>>{};
    for (final package in _packages) {
      packagesByCategory
          .putIfAbsent(
            galleryCategoryForPackage(
              id: package.id,
              category: package.schema.category,
            ),
            () => [],
          )
          .add(package);
    }

    final children = <Widget>[
      Padding(
        key: const ValueKey('gallery-intro'),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(context.l10n.galleryIntro),
      ),
      if (_packagesLoading)
        const Padding(
          key: ValueKey('gallery-loading'),
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        ),
      if (_packagesError != null)
        Padding(
          key: const ValueKey('gallery-load-error'),
          padding: const EdgeInsets.all(16),
          child: Text(
            errorWithDetail(_packagesError!, context.l10n.galleryLoadFailed,
                l10n: context.l10n),
          ),
        ),
      for (final error in _importErrors)
        Padding(
          key: ValueKey('gallery-import-error-$error'),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          child: Text(
            error,
            style:
                TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
    ];

    for (final category in galleryCategories) {
      final entries = <(String, Widget)>[
        for (final def in classicByCategory[category] ?? const [])
          (def.title, _classicCard(def)),
        for (final package in packagesByCategory[category] ?? const [])
          (package.title, _packageCard(package)),
      ]..sort((a, b) => a.$1.toLowerCase().compareTo(b.$1.toLowerCase()));
      if (entries.isEmpty) continue;
      children.add(
        SectionHeader(galleryAreaLabel(context.l10n, category),
            key: ValueKey('gallery-cat-$category')),
      );
      children.addAll(entries.map((e) => e.$2));
    }

    children.add(
      Padding(
        key: const ValueKey('gallery-import'),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: OutlinedButton.icon(
          icon: _importing
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.file_upload_outlined),
          label: Text(context.l10n.galleryImportZip),
          onPressed: _importing ? null : _importZip,
        ),
      ),
    );

    children.add(
      SectionHeader(context.l10n.galleryMyDocuments,
          key: const ValueKey('gallery-my-docs')),
    );
    children.add(
      myDocs.when(
        data: (allDocs) {
          // Engine-Entwürfe (§10.12) erscheinen in der eigenen
          // Sektion unten, nicht in dieser klassischen Liste.
          final docs = allDocs
              .where((d) => !d.templateId.startsWith(htmlTemplateIdPrefix))
              .toList();
          if (docs.isEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(context.l10n.galleryNoDocuments),
            );
          }
          return Column(
            children: [
              for (final doc in docs)
                Card(
                  key: ValueKey('doc-${doc.id}'),
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: Icon(templateIcon(
                        templateById(doc.templateId).iconName)),
                    title: Text(doc.title),
                    subtitle: Text(
                      '${context.l10n.galleryDocSubtitle(templateById(doc.templateId).designById(doc.designId).name, templateById(doc.templateId).title)}'
                      '${doc.vaultDocumentId != null ? context.l10n.galleryInVaultSuffix : ''}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: context.l10n.galleryDeleteDocumentTooltip,
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: context.l10n.galleryDeleteDocumentTitle,
                          message: context.l10n
                              .galleryDeleteDocumentMessage(doc.title),
                        );
                        if (!confirmed) return;
                        await ref
                            .read(templateDaoProvider)
                            .deleteDocument(doc.id);
                        if (context.mounted) {
                          showMessage(context, context.l10n.galleryDocumentDeleted);
                        }
                      },
                    ),
                    onTap: () => context.go('/templates/doc/${doc.id}'),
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
          child: Text(errorWithDetail(e, context.l10n.galleryLoadError,
              l10n: context.l10n)),
        ),
      ),
    );

    final htmlDrafts = myDocs.valueOrNull
            ?.where((d) => d.templateId.startsWith(htmlTemplateIdPrefix))
            .toList() ??
        const [];
    if (htmlDrafts.isNotEmpty) {
      children.add(
        SectionHeader(context.l10n.galleryMyHtmlDrafts,
            key: const ValueKey('gallery-my-html-docs')),
      );
      for (final doc in htmlDrafts) {
        children.add(
          Card(
            key: ValueKey('html-doc-${doc.id}'),
            margin:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.article_outlined),
              title: Text(doc.title),
              subtitle: Text(
                '${context.l10n.galleryHtmlTemplate}'
                '${doc.vaultDocumentId != null ? context.l10n.galleryHtmlVaultSuffix : ''}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: context.l10n.galleryDeleteDraftTooltip,
                onPressed: () async {
                  final confirmed = await showConfirmDialog(
                    context,
                    title: context.l10n.galleryDeleteDraftTitle,
                    message: context.l10n
                        .galleryDeleteDocumentMessage(doc.title),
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
        );
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.galleryTitle)),
      body: ListView(
        // PageStorageKey: sichert die Scroll-Position, falls die
        // Liste innerhalb derselben Route neu aufgebaut wird. Beim
        // Öffnen einer Vorlage bleibt diese Route im Stack liegen
        // (go_router), State und Position bleiben dadurch ohnehin
        // erhalten; stabile ValueKeys an allen Karten verhindern,
        // dass Provider-Rebuilds die Position verschieben (§10.18).
        key: const PageStorageKey<String>('templates-home-list'),
        padding: const EdgeInsets.only(bottom: 24),
        children: children,
      ),
    );
  }
}
