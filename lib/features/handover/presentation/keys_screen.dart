/// Schlüsselverzeichnis einer Übergabe.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/database/seed.dart';
import '../../../core/database/seed_text.dart';
import '../../html_templates/presentation/html_template_editor_screen.dart';
import 'handover_detail_screen.dart';

final keysProvider =
    StreamProvider.family<List<KeyInventoryRow>, String>((ref, handoverId) {
  return ref.watch(handoverDaoProvider).watchKeys(handoverId);
});

class KeysScreen extends ConsumerWidget {
  const KeysScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final keys = ref.watch(keysProvider(handoverId));
    final handover = ref.watch(handoverDetailProvider(handoverId));
    final locked = handover.valueOrNull?.signedAt != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.keysTitle)),
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showKeyDialog(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.keysAdd),
            ),
      body: AsyncValueView<List<KeyInventoryRow>>(
        value: keys,
        emptyText: l10n.keysEmpty,
        onRetry: () => ref.invalidate(keysProvider(handoverId)),
        data: (items) => ListView.builder(
          itemCount: items.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              // Geführte Aktionen (Paket 3): Quittung / Nachlieferung
              // öffnen den HTML-Vorlagen-Editor vorbefüllt — dieselbe
              // Engine wie an den anderen Stellen der App.
              return Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.receipt_long_outlined),
                    title: Text(context.l10n.keysReceiptTitle),
                    subtitle: Text(context.l10n.keysReceiptSubtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openKeyTemplate(context, ref, delivery: false),
                  ),
                  ListTile(
                    leading: const Icon(Icons.key_outlined),
                    title: Text(context.l10n.keysDeliveryTitle),
                    subtitle: Text(context.l10n.keysDeliverySubtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openKeyTemplate(context, ref, delivery: true),
                  ),
                  const Divider(),
                ],
              );
            }
            final k = items[index - 1];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text('${k.keyType} × ${k.quantity}'),
                subtitle: Text(
                  '${k.label.isNotEmpty ? k.label : context.l10n.keysNoLabel} · '
                  '${k.handedOver ? context.l10n.keysHandedOver : context.l10n.keysNotHandedOver}',
                ),
                trailing: locked
                    ? Icon(k.handedOver
                        ? Icons.check_circle_outline
                        : Icons.cancel_outlined)
                    : Switch(
                        value: k.handedOver,
                        onChanged: (v) async {
                          await ref
                              .read(handoverDaoProvider)
                              .updateKey(k.copyWith(handedOver: v));
                        },
                      ),
                onLongPress: locked
                    ? null
                    : () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: context.l10n.keysDeleteTitle,
                          message: context.l10n.keysDeleteMessage(k.keyType),
                        );
                        if (confirmed) {
                          await ref.read(handoverDaoProvider).deleteKey(k.id);
                        }
                      },
              ),
            );
          },
        ),
      ),
    );
  }

  String _isoDate(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Öffnet den HTML-Vorlagen-Editor mit dem Schlüssel-Paket
  /// (`schluesselquittung` bzw. `schluessel_nachlieferung`), vorbefüllt
  /// mit den Schlüssel- und Übergabedaten — wie die anderen
  /// Vorlagen-Aufrufer der App (z. B. Protokoll-PDF-Screen).
  Future<void> _openKeyTemplate(
    BuildContext context,
    WidgetRef ref, {
    required bool delivery,
  }) async {
    final handover = ref.read(handoverDetailProvider(handoverId)).valueOrNull;
    if (handover == null) return;
    final keys = await ref.read(handoverDaoProvider).keysOf(handoverId);
    if (!context.mounted) return;
    final relevant =
        delivery ? keys.where((k) => !k.handedOver).toList() : keys;
    if (relevant.isEmpty) {
      showMessage(
        context,
        delivery
            ? context.l10n.keysAllHandedOver
            : context.l10n.keysEmpty,
      );
      return;
    }
    List<Map<String, String>> rows() => [
          for (final k in relevant)
            {
              'bezeichnung':
                  k.label.trim().isEmpty ? k.keyType : '${k.keyType} — ${k.label}',
              'anzahl': '${k.quantity}',
              'schluesselnummer': '',
            },
        ];
    // Beim Einzug übergibt der Vermieter an den Mieter, beim Auszug
    // umgekehrt.
    final giver =
        handover.type == 'move_in' ? handover.landlordName : handover.tenantName;
    final receiver =
        handover.type == 'move_in' ? handover.tenantName : handover.landlordName;
    final today = _isoDate(DateTime.now());
    if (delivery) {
      unawaited(context.push(
        '/templates/html/schluessel_nachlieferung',
        extra: HtmlTemplatePrefill(
          values: {
            'protokoll_datum': _isoDate(
                DateTime.fromMillisecondsSinceEpoch(handover.handoverDate)),
            'wohnung_adresse': handover.propertyAddress,
            'nachgelieferte_schluessel': rows(),
            'uebergeber_name': giver,
            'empfaenger_name': receiver,
            'ort': '',
            'datum': today,
          },
          title: context.l10n.keysDeliveryDocTitle(handover.propertyAddress),
        ),
      ));
    } else {
      unawaited(context.push(
        '/templates/html/schluesselquittung',
        extra: HtmlTemplatePrefill(
          values: {
            'wohnung_adresse': handover.propertyAddress,
            'uebergeber_name': giver,
            'empfaenger_name': receiver,
            'schluessel': rows(),
            'ort': '',
            'datum': today,
          },
          title: context.l10n.keysReceiptDocTitle(handover.propertyAddress),
        ),
      ));
    }
  }

  Future<void> _showKeyDialog(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    var keyType = keyTypeSuggestionKeys.first;
    final quantityController = TextEditingController(text: '1');
    final labelController = TextEditingController();
    var handedOver = true;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(context.l10n.keysAddTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: keyType,
                  decoration:
                      InputDecoration(labelText: context.l10n.keysTypeLabel),
                  items: [
                    for (final t in keyTypeSuggestionKeys)
                      DropdownMenuItem(
                          value: t, child: Text(seedText(context.l10n, t))),
                  ],
                  onChanged: (v) => setState(() => keyType = v ?? keyType),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration:
                      InputDecoration(labelText: context.l10n.keysQuantityLabel),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: labelController,
                  decoration:
                      InputDecoration(labelText: context.l10n.keysLabelLabel),
                ),
                SwitchListTile(
                  value: handedOver,
                  onChanged: (v) => setState(() => handedOver = v),
                  title: Text(context.l10n.keysHandedOverLabel),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.add),
            ),
          ],
        ),
      ),
    );
    if (saved != true) return;
    final quantity = int.tryParse(quantityController.text.trim()) ?? 1;
    await ref.read(handoverDaoProvider).addKey(
          handoverId: handoverId,
          // Gespeichert wird der in der aktiven Sprache aufgelöste Text
          // (Seed-Schlüssel nur als Auswahl-Vorschlag, §10.20).
          keyType: seedText(l10n, keyType),
          quantity: quantity < 1 ? 1 : quantity,
          label: labelController.text.trim(),
          handedOver: handedOver,
        );
  }
}
