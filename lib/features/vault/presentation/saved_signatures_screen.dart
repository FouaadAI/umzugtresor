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
    builder: (context) {
      // Kein Scrollen im Dialog (v1.5.1, Fehler 2/§10.6): Das Layout
      // passt sich der verfügbaren Höhe an — im Querformat breit mit
      // Namensfeld daneben, im Hochformat gestapelt. Kopf- und
      // Buttonzeilen bleiben immer sichtbar, das Signaturfeld bekommt
      // den restlichen Platz (Mindesthöhe 96).
      final media = MediaQuery.of(context);
      final landscape = media.orientation == Orientation.landscape;
      final availW = media.size.width - 80; // Dialog-Außenabstände
      final nameField = TextField(
        controller: nameController,
        decoration: const InputDecoration(
          labelText: 'Name der Signatur',
          hintText: 'z. B. Mein Name',
        ),
      );
      // Die Konstanten sind an echten Dialog-Maßen kalibriert
      // (Widget-Tests in test/v151_fixes_test.dart): verfügbarer
      // Inhalt = Bildschirmhöhe − 216 (Querformat) bzw. − 288
      // (Hochformat, dort plus Namensfeld und Abstand im Stapel).
      final Widget content;
      if (landscape) {
        final fieldHeight = (media.size.height - 264).clamp(48.0, 260.0);
        content = SizedBox(
          width: availW < 640 ? availW : 640,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SignaturePad(
                  key: padKey,
                  controller: controller,
                  label: 'Unterschrift',
                  height: fieldHeight,
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(width: 180, child: nameField),
            ],
          ),
        );
      } else {
        final fieldHeight = (media.size.height - 412).clamp(64.0, 200.0);
        content = SizedBox(
          width: availW < 380 ? availW : 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SignaturePad(
                key: padKey,
                controller: controller,
                label: 'Unterschrift',
                height: fieldHeight,
              ),
              const SizedBox(height: 12),
              nameField,
            ],
          ),
        );
      }
      return AlertDialog(
        title: const Text('Signatur zeichnen'),
        content: content,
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
      );
    },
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
  // SVG-Maße aus den Feldgrenzen des Controllers (stabile Quelle,
  // unabhängig vom Dialog-Layout).
  final size =
      controller.bounds ?? padKey.currentContext?.size ?? const Size(340, 180);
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
