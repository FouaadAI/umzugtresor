/// Verwaltung der gespeicherten Signaturen (v1.2, Spezifikation §10.5):
/// Liste, Anlegen (zeichnen + benennen) und Löschen mit Bestätigung —
/// die Dateien werden mitgelöscht. Signaturen sind wiederverwendbar für
/// das Einbetten-Werkzeug und PDF Pro.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../core/utils/dates.dart';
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
      appBar: AppBar(title: Text(context.l10n.signSavedTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showCreateSignatureDialog(context, ref),
        icon: const Icon(Icons.add),
        label: Text(context.l10n.signDrawNew),
      ),
      body: AsyncValueView<List<SavedSignatureRow>>(
        value: signatures,
        emptyText: context.l10n.signEmptyText,
        data: (rows) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(context.l10n.signInfoTitle),
                subtitle: Text(context.l10n.signInfoBody),
              ),
            ),
            const SizedBox(height: 8),
            for (final row in rows)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.draw_outlined),
                  title: Text(row.name),
                  subtitle: Text(
                    context.l10n.signCreatedOn(
                      formatDate(
                        DateTime.fromMillisecondsSinceEpoch(row.createdAt),
                        context.l10n.localeName,
                      ),
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: context.l10n.signDeleteTooltip,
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
      title: context.l10n.signDeleteTitle,
      message: context.l10n.signDeleteMessage(row.name),
      confirmLabel: context.l10n.delete,
    );
    if (!ok) return;
    await ref.read(signatureServiceProvider).deleteSignature(row);
    if (context.mounted) {
      showMessage(context, context.l10n.signDeleted);
    }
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
      final l10n = context.l10n;
      final nameField = TextField(
        controller: nameController,
        decoration: InputDecoration(
          labelText: l10n.signNameLabel,
          hintText: l10n.signNameHint,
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
                  label: l10n.signPadLabel,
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
                label: l10n.signPadLabel,
                height: fieldHeight,
              ),
              const SizedBox(height: 12),
              nameField,
            ],
          ),
        );
      }
      return AlertDialog(
        title: Text(l10n.signDrawTitle),
        content: content,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.save),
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
      showMessage(context, context.l10n.signEmptyOrTooShort);
    }
    return null;
  }
  final name = nameController.text.trim();
  if (name.isEmpty) {
    controller.dispose();
    nameController.dispose();
    if (context.mounted) {
      showMessage(context, context.l10n.signNameRequired);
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
      showMessage(context, context.l10n.signRenderFailed);
    }
    return null;
  }
  final row = await ref.read(signatureServiceProvider).saveSignature(
        name: name,
        svg: svg,
        transparentPng: png,
      );
  if (context.mounted) {
    showMessage(context, context.l10n.signSaved);
  }
  return row;
}
