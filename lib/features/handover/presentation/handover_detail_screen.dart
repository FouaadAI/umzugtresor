/// Detailansicht einer Übergabe: Einstieg in Räume, Zähler, Schlüssel,
/// Kaution/Miete, Unterschreiben und PDF. Gesperrte Übergaben zeigen den
/// Sperrstatus und bieten Verifikation + neue Version an.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/dates.dart';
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
    final l10n = context.l10n;
    final async = ref.watch(handoverDetailProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.handoverTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.edit,
            onPressed: () => context.go('/handover/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.delete,
            onPressed: () async {
              final h = async.valueOrNull;
              if (h == null) return;
              final confirmed = await showConfirmDialog(
                context,
                title: l10n.handoverDeleteTitle,
                message: l10n.handoverDeleteMessage(h.propertyAddress),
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
        emptyText: l10n.handoverNotFound,
        data: (h) {
          if (h == null) {
            return Center(child: Text(l10n.handoverNotFound));
          }
          final signed = h.signedAt != null;
          return ListView(
            children: [
              ListTile(
                leading: Icon(h.type == 'move_in' ? Icons.login : Icons.logout),
                title: Text(
                  h.propertyAddress.isEmpty
                      ? l10n.handoverNoAddress
                      : h.propertyAddress,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  '${h.type == 'move_in' ? l10n.handoverMoveIn : l10n.handoverMoveOut} · '
                  '${formatDate(DateTime.fromMillisecondsSinceEpoch(h.handoverDate), l10n.localeName)}\n'
                  '${l10n.handoverTenantLine(h.landlordName.isEmpty ? '—' : h.landlordName, h.tenantName.isEmpty ? '—' : h.tenantName)}',
                ),
                isThreeLine: true,
              ),
              if (signed)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.lock),
                    title: Text(l10n.handoverSignedLocked),
                    subtitle: Text(
                      l10n.handoverHashChanges(h.chainHash ?? ''),
                    ),
                    isThreeLine: true,
                  ),
                ),
              const Divider(),
              _NavTile(
                icon: Icons.meeting_room_outlined,
                title: l10n.roomsTitle,
                subtitle: l10n.handoverRoomsSubtitle,
                onTap: () => context.go('/handover/$id/rooms'),
              ),
              _NavTile(
                icon: Icons.speed_outlined,
                title: l10n.metersTitle,
                subtitle: l10n.handoverMetersSubtitle,
                onTap: () => context.go('/handover/$id/meters'),
              ),
              _NavTile(
                icon: Icons.key_outlined,
                title: l10n.keysTitle,
                subtitle: l10n.handoverKeysSubtitle,
                onTap: () => context.go('/handover/$id/keys'),
              ),
              _NavTile(
                icon: Icons.account_balance_wallet_outlined,
                title: l10n.handoverLedgerTitle,
                subtitle: l10n.handoverLedgerSubtitle,
                onTap: () => context.go('/handover/$id/ledger'),
              ),
              _NavTile(
                icon: Icons.savings_outlined,
                title: l10n.depositTitle,
                subtitle: l10n.handoverDepositSubtitle,
                onTap: () => context.go('/handover/$id/deposit'),
              ),
              _DepositDeadlineTile(handoverId: id),
              _NavTile(
                icon: Icons.timeline_outlined,
                title: l10n.defectsTimelineTitle,
                subtitle: l10n.handoverTimelineSubtitle,
                onTap: () => context.go('/handover/$id/defects-timeline'),
              ),
              _NavTile(
                icon: Icons.show_chart_outlined,
                title: l10n.metersCourseTitle,
                subtitle: l10n.handoverMeterCourseSubtitle,
                onTap: () => context.go('/handover/$id/meter-course'),
              ),
              _NavTile(
                icon: Icons.draw_outlined,
                title: signed ? l10n.signViewTitle : l10n.signTitle,
                subtitle: signed
                    ? l10n.signNavSubtitleSigned
                    : l10n.signNavSubtitleUnsigned,
                onTap: () => context.go('/handover/$id/sign'),
              ),
              _NavTile(
                icon: Icons.picture_as_pdf_outlined,
                title: l10n.handoverPdfTitle,
                subtitle: l10n.handoverPdfSubtitle,
                onTap: () => context.go('/handover/$id/pdf'),
              ),
              if (h.type == 'move_out')
                _NavTile(
                  icon: Icons.compare_arrows_outlined,
                  title: l10n.handoverCompareTitle,
                  subtitle: l10n.handoverCompareSubtitle,
                  onTap: () => context.go('/handover/$id/compare'),
                ),
              if (h.type == 'move_in')
                _NavTile(
                  icon: Icons.badge_outlined,
                  title: l10n.handoverLandlordTitle,
                  subtitle: l10n.handoverLandlordSubtitle,
                  onTap: () =>
                      context.go('/handover/$id/landlord-confirmation'),
                ),
              if (signed) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.fact_check_outlined),
                  title: Text(l10n.handoverVerifyTitle),
                  subtitle: Text(l10n.handoverVerifySubtitle),
                  onTap: () async {
                    final service = ref.read(handoverServiceProvider);
                    try {
                      final result = await service.verifyDetailed(h);
                      if (!context.mounted) return;
                      if (result.matches) {
                        showMessage(
                          context,
                          l10n.handoverVerifySuccess,
                        );
                        return;
                      }
                      if (!result.hasComponentHashes) {
                        // Altbestand ohne Komponenten-Hashes: ehrlich
                        // nur das Gesamtergebnis, keine Lokalisierung.
                        showMessage(
                          context,
                          l10n.handoverVerifyMismatchLegacy,
                        );
                        return;
                      }
                      await _showDeviations(context, h.id, result);
                    } catch (e) {
                      if (context.mounted) {
                        showMessage(
                          context,
                          operationFailedText(
                            e,
                            l10n.handoverVerifyOperation,
                            l10n: l10n,
                          ),
                        );
                      }
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.copy_outlined),
                  title: Text(l10n.handoverNewVersionTitle),
                  subtitle: Text(l10n.handoverNewVersionSubtitle),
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
      title: Text(context.l10n.handoverDeviationsTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.handoverDeviationsText),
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
          child: Text(context.l10n.handoverClose),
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
    final l10n = context.l10n;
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
      title: Text(l10n.depositMemoTitle),
      subtitle: Text(depositDeadlineLabelLocalized(l10n, info)),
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
