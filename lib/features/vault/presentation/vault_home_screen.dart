/// Tresor-Start: Dokumentenliste mit Kategorien, Einstieg in Abos,
/// Notfallkarte und PDF-Werkzeuge.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';

final documentsProvider = StreamProvider<List<VaultDocumentRow>>((ref) {
  return ref.watch(vaultDaoProvider).watchDocuments();
});

String documentCategoryLabel(String category) {
  switch (category) {
    case 'contract':
      return 'Vertrag';
    case 'insurance':
      return 'Versicherung';
    case 'id_copy':
      return 'Ausweis/Kopie';
    case 'invoice':
      return 'Rechnung';
    case 'warranty':
      return 'Garantie';
    default:
      return 'Sonstiges';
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
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.upload_file_outlined),
              title: const Text('Datei importieren'),
              subtitle: const Text(
                'Bestehende Datei (PDF, Bild, Text …) in den Tresor legen',
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                context.go('/vault/doc/new');
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_note_outlined),
              title: const Text('Neues Textdokument'),
              subtitle: const Text(
                'Im Editor schreiben — mit Formatierung, Tabellen und '
                'Bildern, jederzeit wieder bearbeitbar',
              ),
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
    final documents = ref.watch(documentsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tresor & Fristen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Suche',
            onPressed: () => context.go('/search'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateSheet,
        icon: const Icon(Icons.add),
        label: const Text('Dokument'),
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
                    label: const Text('Alle'),
                    selected: _categoryFilter == null,
                    onSelected: (_) => setState(() => _categoryFilter = null),
                  ),
                ),
                for (final c in documentCategories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(documentCategoryLabel(c)),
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
              emptyText: 'Noch keine Dokumente im Tresor.\nDokumente werden '
                  'per Dateiauswahl importiert und bleiben auf dem Gerät.',
              onRetry: () => ref.invalidate(documentsProvider),
              data: (items) {
                final filtered = _categoryFilter == null
                    ? items
                    : items.where((d) => d.category == _categoryFilter).toList();
                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Keine Dokumente in dieser Kategorie.'),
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
                          '${documentCategoryLabel(doc.category)}'
                          '${doc.contractEndDate != null ? ' · endet ${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(doc.contractEndDate!))}' : ''}'
                          '${deadline != null ? ' · kündigen bis ${formatDateLabel(deadline)}' : ''}'
                          '${doc.reminderEnabled ? ' · Erinnerung an' : ''}',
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
            title: const Text('Abos & Verträge'),
            subtitle: const Text('Monats-/Jahreskosten und Kündigungsfristen'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/subs'),
          ),
          ListTile(
            leading: const Icon(Icons.emergency_outlined),
            title: const Text('Notfallkarte'),
            subtitle: const Text('Notfalldaten als druckbares PDF'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/emergency'),
          ),
          ListTile(
            leading: const Icon(Icons.picture_as_pdf_outlined),
            title: const Text('PDF-Werkzeuge'),
            subtitle: const Text(
              'Zusammenführen, komprimieren, Signatur einbetten, echt schwärzen',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools'),
          ),
        ],
      ),
    );
  }
}
