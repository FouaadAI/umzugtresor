/// Tresor-Start: Dokumentenliste mit Kategorien, Einstieg in Abos,
/// Notfallkarte und PDF-Werkzeuge.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
import '../../../l10n/generated/app_localizations.dart';

final documentsProvider = StreamProvider<List<VaultDocumentRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchDocuments();
});

String documentCategoryLabel(AppLocalizations l10n, String category) {
  switch (category) {
    case 'contract':
      return l10n.vaultCategoryContract;
    case 'insurance':
      return l10n.vaultCategoryInsurance;
    case 'id_copy':
      return l10n.vaultCategoryIdCopy;
    case 'invoice':
      return l10n.vaultCategoryInvoice;
    case 'warranty':
      return l10n.vaultCategoryWarranty;
    default:
      return l10n.vaultCategoryOther;
  }
}

const documentCategories = [
  'contract',
  'insurance',
  'id_copy',
  'invoice',
  'warranty',
  'other',
];

class VaultHomeScreen extends ConsumerStatefulWidget {
  const VaultHomeScreen({super.key});

  @override
  ConsumerState<VaultHomeScreen> createState() => _VaultHomeScreenState();
}

class _VaultHomeScreenState extends ConsumerState<VaultHomeScreen> {
  String? _categoryFilter;

  /// Anlage-Auswahl: Datei importieren (Bestand) oder ein neues
  /// Rich-Text-Dokument im Editor schreiben (Paket F).
  void _showCreateSheet() {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.upload_file_outlined),
              title: Text(l10n.vaultCreateImportFile),
              subtitle: Text(l10n.vaultCreateImportFileSubtitle),
              onTap: () {
                Navigator.of(sheetContext).pop();
                context.go('/vault/doc/new');
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_note_outlined),
              title: Text(l10n.vaultCreateNewTextDoc),
              subtitle: Text(l10n.vaultCreateNewTextDocSubtitle),
              onTap: () {
                Navigator.of(sheetContext).pop();
                context.go('/vault/doc/rich/new');
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final documents = ref.watch(documentsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.vaultTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: l10n.search,
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateSheet,
        icon: const Icon(Icons.add),
        label: Text(l10n.vaultDocumentFab),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(l10n.vaultFilterAll),
                    selected: _categoryFilter == null,
                    onSelected: (_) => setState(() => _categoryFilter = null),
                  ),
                ),
                for (final c in documentCategories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(documentCategoryLabel(l10n, c)),
                      selected: _categoryFilter == c,
                      onSelected: (_) => setState(() => _categoryFilter = c),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncValueView<List<VaultDocumentRow>>(
              value: documents,
              emptyText: l10n.vaultEmptyDocuments,
              onRetry: () => ref.invalidate(documentsProvider),
              data: (items) {
                final filtered = _categoryFilter == null
                    ? items
                    : items.where((d) => d.category == _categoryFilter).toList();
                if (filtered.isEmpty) {
                  return Center(
                    child: Text(l10n.vaultEmptyCategory),
                  );
                }
                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final doc = filtered[index];
                    final deadline = doc.contractEndDate != null &&
                            doc.noticePeriodDays != null
                        ? noticeDeadline(
                            contractEnd: DateTime.fromMillisecondsSinceEpoch(
                                doc.contractEndDate!),
                            noticePeriodDays: doc.noticePeriodDays!,
                            noticePeriodUnit: doc.noticePeriodUnit,
                          )
                        : null;
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.description_outlined),
                        title: Text(doc.title),
                        subtitle: Text(
                          '${documentCategoryLabel(l10n, doc.category)}'
                          '${doc.contractEndDate != null ? l10n.vaultDocEndsSuffix(formatDate(DateTime.fromMillisecondsSinceEpoch(doc.contractEndDate!), l10n.localeName)) : ''}'
                          '${deadline != null ? l10n.vaultDocCancelBySuffix(formatDate(deadline, l10n.localeName)) : ''}'
                          '${doc.reminderEnabled ? l10n.vaultDocReminderOnSuffix : ''}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.go('/vault/doc/${doc.id}/view'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.subscriptions_outlined),
            title: Text(l10n.subTitle),
            subtitle: Text(l10n.vaultSubsTileSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/subs'),
          ),
          ListTile(
            leading: const Icon(Icons.emergency_outlined),
            title: Text(l10n.emergencyTitle),
            subtitle: Text(l10n.vaultEmergencyTileSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/emergency'),
          ),
          ListTile(
            leading: const Icon(Icons.picture_as_pdf_outlined),
            title: Text(l10n.vaultPdfToolsTile),
            subtitle: Text(l10n.vaultPdfToolsTileSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools'),
          ),
        ],
      ),
    );
  }
}
