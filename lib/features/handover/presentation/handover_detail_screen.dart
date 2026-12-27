/// Detailansicht einer Übergabe: Einstieg in Räume, Zähler, Schlüssel,
/// Kaution/Miete, Unterschreiben und PDF. Gesperrte Übergaben zeigen den
/// Sperrstatus und bieten Verifikation + neue Version an.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/user_error.dart';
import '../application/handover_service.dart';
import '../domain/deposit_deadline.dart';
import 'deposit_screen.dart';

final handoverDetailProvider =
    StreamProvider.family<HandoverRow?, String>((ref, id) {
  final dao = ref.watch(handoverDaoProvider);
  return dao.watchHandovers().map(
        (list) => list.where((h) => h.id == id).firstOrNull,
      );
});

class HandoverDetailScreen extends ConsumerWidget {
  const HandoverDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(handoverDetailProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Übergabe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Bearbeiten',
            onPressed: () => context.go('/handover/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Löschen',
            onPressed: () async {
              final h = async.valueOrNull;
              if (h == null) return;
              final confirmed = await showConfirmDialog(
                context,
                title: 'Übergabe löschen?',
                message:
                    'Die Übergabe „${h.propertyAddress}“ wird mit allen Räumen, '
                    'Mängeln, Fotos, Zählerständen und Schlüsseln endgültig '
                    'gelöscht. Das kann nicht rückgängig gemacht werden.',
              );
              if (!confirmed) return;
              await ref.read(handoverDaoProvider).deleteHandover(id);
              if (context.mounted) context.go('/handover');
            },
          ),
        ],
      ),
      body: AsyncValueView<HandoverRow?>(
        value: async,
        emptyText: 'Übergabe nicht gefunden.',
        data: (h) {
          if (h == null) {
            return const Center(child: Text('Übergabe nicht gefunden.'));
          }
          final signed = h.signedAt != null;
          return ListView(
            children: [
              ListTile(
                leading: Icon(h.type == 'move_in' ? Icons.login : Icons.logout),
                title: Text(
                  h.propertyAddress.isEmpty ? '(ohne Adresse)' : h.propertyAddress,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  '${h.type == 'move_in' ? 'Einzug' : 'Auszug'} · '
                  '${formatDateLabel(DateTime.fromMillisecondsSinceEpoch(h.handoverDate))}\n'
                  'Mieter/in: ${h.tenantName.isEmpty ? '—' : h.tenantName} · '
                  'Vermieter/in: ${h.landlordName.isEmpty ? '—' : h.landlordName}',
                ),
                isThreeLine: true,
              ),
              if (signed)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.lock),
                    title: const Text('Unterschrieben und gesperrt'),
                    subtitle: Text(
                      'Hash: ${h.chainHash}\n'
                      'Änderungen sind nur als neue Version möglich.',
                    ),
                    isThreeLine: true,
                  ),
                ),
              const Divider(),
              _NavTile(
                icon: Icons.meeting_room_outlined,
                title: 'Räume & Mängel',
                subtitle: 'Raum für Raum prüfen, Mängel mit Fotos erfassen',
                onTap: () => context.go('/handover/$id/rooms'),
              ),
              _NavTile(
                icon: Icons.speed_outlined,
                title: 'Zählerstände',
                subtitle: 'Strom, Gas, Wasser, Heizung — mit Plausibilitätsprüfung',
                onTap: () => context.go('/handover/$id/meters'),
              ),
              _NavTile(
                icon: Icons.key_outlined,
                title: 'Schlüsselverzeichnis',
                subtitle: 'Typ, Anzahl, Beschriftung, übergeben ja/nein',
                onTap: () => context.go('/handover/$id/keys'),
              ),
              _NavTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Kaution & Miete',
                subtitle: 'Lokales Ledger — kein Konto, keine IBAN nötig',
                onTap: () => context.go('/handover/$id/ledger'),
              ),
              _NavTile(
                icon: Icons.savings_outlined,
                title: 'Kautions-Safe',
                subtitle:
                    'Betrag, Zahlungs-/Rückzahlungsstand, eigene Fristen '
                    'und verknüpfte Dokumente',
                onTap: () => context.go('/handover/$id/deposit'),
              ),
              _DepositDeadlineTile(handoverId: id),
              _NavTile(
                icon: Icons.timeline_outlined,
                title: 'Mängel-Timeline',
                subtitle:
                    'Beweis-Verlauf aller Mängel dieser Wohnung über '
                    'Einzug und Auszug hinweg',
                onTap: () => context.go('/handover/$id/defects-timeline'),
              ),
              _NavTile(
                icon: Icons.show_chart_outlined,
                title: 'Zähler-Verlauf',
                subtitle:
                    'Ablesungen je Zähler über alle Übergaben, mit '
                    'Verbrauchsdifferenzen und Kurve',
                onTap: () => context.go('/handover/$id/meter-course'),
              ),
              _NavTile(
                icon: Icons.draw_outlined,
                title: signed ? 'Unterschriften ansehen' : 'Unterschreiben',
                subtitle: signed
                    ? 'Signaturen und Hashkette prüfen'
                    : 'Mieter/in und Vermieter/in unterschreiben, Hashkette einfrieren',
                onTap: () => context.go('/handover/$id/sign'),
              ),
              _NavTile(
                icon: Icons.picture_as_pdf_outlined,
                title: 'Protokoll-PDF',
                subtitle: 'Erstellen, prüfen und teilen (mit Hashkette)',
                onTap: () => context.go('/handover/$id/pdf'),
              ),
              if (h.type == 'move_out')
                _NavTile(
                  icon: Icons.compare_arrows_outlined,
                  title: 'Vergleich + Kaution',
                  subtitle:
                      'Einzug gegen Auszug vergleichen, Reparaturkosten '
                      'gegen die Kaution abrechnen (PDF)',
                  onTap: () => context.go('/handover/$id/compare'),
                ),
              if (h.type == 'move_in')
                _NavTile(
                  icon: Icons.badge_outlined,
                  title: 'Wohnungsgeberbestätigung',
                  subtitle:
                      'Einseitige Bestätigung für die Anmeldung beim '
                      'Bürgeramt, aus den Protokolldaten vorbefüllt (PDF)',
                  onTap: () =>
                      context.go('/handover/$id/landlord-confirmation'),
                ),
              if (signed) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.fact_check_outlined),
                  title: const Text('Protokoll prüfen'),
                  subtitle: const Text(
                    'Hashkette und Foto-Hashes neu berechnen und vergleichen',
                  ),
                  onTap: () async {
                    final service = ref.read(handoverServiceProvider);
                    try {
                      final result = await service.verifyDetailed(h);
                      if (!context.mounted) return;
                      if (result.matches) {
                        showMessage(
                          context,
                          'Prüfung erfolgreich: Die Hashkette stimmt überein.',
                        );
                        return;
                      }
                      if (!result.hasComponentHashes) {
                        // Altbestand ohne Komponenten-Hashes: ehrlich
                        // nur das Gesamtergebnis, keine Lokalisierung.
                        showMessage(
                          context,
                          'Abweichung gefunden: Die gespeicherten Daten '
                          'stimmen nicht mehr mit dem Protokoll-Hash '
                          'überein. Für diese Übergabe liegen keine '
                          'Komponenten-Hashes vor (Altbestand), daher '
                          'kann die Stelle nicht genauer bestimmt werden.',
                        );
                        return;
                      }
                      await _showDeviations(context, h.id, result);
                    } catch (e) {
                      if (context.mounted) {
                        showMessage(context, operationFailedText(e, 'Prüfung'));
                      }
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.copy_outlined),
                  title: const Text('Neue Version erstellen'),
                  subtitle: const Text(
                    'Kopiert alle Inhalte in eine neue, bearbeitbare Übergabe; '
                    'die alte Version bleibt unverändert erhalten.',
                  ),
                  onTap: () async {
                    final dao = ref.read(handoverDaoProvider);
                    final created = await dao.createNewVersion(h);
                    if (context.mounted) {
                      context.go('/handover/${created.id}');
                    }
                  },
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Zeigt die abweichenden Komponenten als antippbare Liste; ein Tipp
/// springt zur betroffenen Stelle (Raum, Mangel-Raum, Zähler, Schlüssel).
Future<void> _showDeviations(
  BuildContext context,
  String handoverId,
  ComponentVerification result,
) async {
  final picked = await showDialog<DeviatingComponent>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Abweichung gefunden'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Diese Komponenten stimmen nicht mehr mit dem Stand bei '
              'der Unterschrift überein. Tippe auf eine Komponente, um '
              'zur Stelle zu springen:',
            ),
            const SizedBox(height: 8),
            for (final component in result.deviatingComponents)
              ListTile(
                leading: const Icon(Icons.warning_amber_outlined),
                title: Text(component.label),
                subtitle: Text(component.componentKey),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).pop(component),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Schließen'),
        ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  final key = picked.componentKey;
  if (key.startsWith('room:') && picked.targetId != null) {
    context.go('/handover/$handoverId/rooms/${picked.targetId}');
  } else if (key.startsWith('defect:') && picked.roomId != null) {
    context.go('/handover/$handoverId/rooms/${picked.roomId}');
  } else if (key.startsWith('meter:')) {
    context.go('/handover/$handoverId/meters');
  } else if (key == 'keys') {
    context.go('/handover/$handoverId/keys');
  } else {
    context.go('/handover/$handoverId/sign');
  }
}

/// Merkposten (Paket 3): nächste offene Kautions-Frist dieser Übergabe
/// als Zeile — reine Anzeige, Erinnerungen laufen über ReminderSync.
class _DepositDeadlineTile extends ConsumerWidget {
  const _DepositDeadlineTile({required this.handoverId});

  final String handoverId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deposits = ref.watch(depositsProvider(handoverId));
    final info = deposits.valueOrNull == null
        ? null
        : nextDepositDeadline(deposits.valueOrNull!);
    if (info == null) return const SizedBox.shrink();
    return ListTile(
      leading: Icon(
        info.isOverdue ? Icons.warning_amber_outlined : Icons.alarm_outlined,
        color: info.isOverdue ? Theme.of(context).colorScheme.error : null,
      ),
      title: const Text('Merkposten Kaution'),
      subtitle: Text(depositDeadlineLabel(info)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.go('/handover/$handoverId/deposit'),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
