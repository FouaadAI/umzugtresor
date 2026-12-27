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
                      final result = await service.verify(h);
                      if (!context.mounted) return;
                      showMessage(
                        context,
                        result.matches
                            ? 'Prüfung erfolgreich: Die Hashkette stimmt überein.'
                            : 'Abweichung gefunden: Die gespeicherten Daten '
                                'stimmen nicht mehr mit dem Protokoll-Hash überein.',
                      );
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
