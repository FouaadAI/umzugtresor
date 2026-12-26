/// Verwaltung der gespeicherten Signaturen (v1.2, Spezifikation §10.5):
/// Liste, Anlegen (zeichnen + benennen) und Löschen mit Bestätigung —
/// die Dateien werden mitgelöscht. Signaturen sind wiederverwendbar für
/// das Einbetten-Werkzeug und PDF Pro.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../handover/presentation/signature_pad.dart';

final savedSignaturesProvider =
    StreamProvider<List<SavedSignatureRow>>((ref) {
  return ref.watch(signatureDaoProvider).watchSignatures();
});

class SavedSignaturesScreen extends ConsumerWidget {
  const SavedSignaturesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatures = ref.watch(savedSignaturesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Gespeicherte Signaturen')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showCreateSignatureDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Neu zeichnen'),
      ),
      body: AsyncValueView<List<SavedSignatureRow>>(
        value: signatures,
        emptyText: 'Noch keine Signatur gespeichert.\n'
            'Zeichne eine Signatur und verwende sie beliebig oft zum '
            'Einbetten in PDFs.',
        data: (rows) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Wofür sind gespeicherte Signaturen?'),
                subtitle: Text(
                  'Einmal zeichnen, beliebig oft auf PDF-Seiten platzieren. '
                  'Gespeichert wird nur die Strichzeichnung (transparent) — '
                  'das ist keine qualifizierte elektronische Signatur '
                  'nach eIDAS.',
                ),
              ),
            ),
            const SizedBox(height: 8),
            for (final row in rows)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.draw_outlined),
                  title: Text(row.name),
                  subtitle: Text(
                    'Erstellt am '
                    '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(row.createdAt))}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Signatur löschen',
                    onPressed: () => _delete(context, ref, row),
                  ),
                ),
              ),
            const SizedBox(height: 72),
          ],
        ),
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    SavedSignatureRow row,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Signatur löschen?',
      message: 'Die Signatur „${row.name}" wird mit ihren Dateien '
          'gelöscht. Bereits erstellte PDFs bleiben unverändert.',
      confirmLabel: 'Löschen',
    );
    if (!ok) return;
    await ref.read(signatureServiceProvider).deleteSignature(row);
    if (context.mounted) showMessage(context, 'Signatur gelöscht.');
  }
}

/// Dialog zum Zeichnen und Benennen einer neuen Signatur. Gibt die
/// gespeicherte Signatur zurück oder null bei Abbruch. Wird auch vom
/// Einbetten-Flow genutzt („neu zeichnen" statt auswählen).
Future<SavedSignatureRow?> showCreateSignatureDialog(
  BuildContext context,
  WidgetRef ref,
) async {
  final controller = SignaturePadController();
  final padKey = GlobalKey<SignaturePadState>();
  final nameController = TextEditingController();
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Signatur zeichnen'),
      content: SizedBox(
        width: 340,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SignaturePad(
                key: padKey,
                controller: controller,
                label: 'Unterschrift',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name der Signatur',
                  hintText: 'z. B. Mein Name',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Speichern'),
        ),
      ],
    ),
  );
  if (confirmed != true) {
    controller.dispose();
    nameController.dispose();
    return null;
  }
  if (!controller.isValid) {
    controller.dispose();
    nameController.dispose();
    if (context.mounted) {
      showMessage(context, 'Die Signatur ist leer oder zu kurz.');
    }
    return null;
  }
  final name = nameController.text.trim();
  if (name.isEmpty) {
    controller.dispose();
    nameController.dispose();
    if (context.mounted) {
      showMessage(context, 'Bitte einen Namen für die Signatur angeben.');
    }
    return null;
  }
  final padState = padKey.currentState;
  final png = await padState?.toTransparentPngBytes();
  final size = padKey.currentContext?.size ?? const Size(340, 180);
  final svg = controller.toSvg(width: size.width, height: size.height);
  controller.dispose();
  nameController.dispose();
  if (png == null) {
    if (context.mounted) {
      showMessage(context, 'Die Signatur konnte nicht gerendert werden.');
    }
    return null;
  }
  final row = await ref.read(signatureServiceProvider).saveSignature(
        name: name,
        svg: svg,
        transparentPng: png,
      );
  if (context.mounted) showMessage(context, 'Signatur gespeichert.');
  return row;
}
