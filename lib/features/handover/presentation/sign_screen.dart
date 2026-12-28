/// Unterschreiben: beide Signatur-Canvas, danach wird die Hashkette
/// berechnet und die Übergabe gesperrt. Bei bereits unterschriebenen
/// Übergaben werden Signaturen, Hash und Verifikation angezeigt.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import 'handover_detail_screen.dart';
import 'signature_pad.dart';
import '../../../core/utils/user_error.dart';

class SignScreen extends ConsumerStatefulWidget {
  const SignScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  ConsumerState<SignScreen> createState() => _SignScreenState();
}

class _SignScreenState extends ConsumerState<SignScreen> {
  final _tenantPad = SignaturePadController();
  final _landlordPad = SignaturePadController();
  final _tenantPadKey = GlobalKey<SignaturePadState>();
  final _landlordPadKey = GlobalKey<SignaturePadState>();
  bool _signing = false;

  @override
  void dispose() {
    _tenantPad.dispose();
    _landlordPad.dispose();
    super.dispose();
  }

  Future<void> _sign() async {
    final handover =
        ref.read(handoverDetailProvider(widget.handoverId)).valueOrNull;
    if (handover == null) return;
    if (!_tenantPad.isValid || !_landlordPad.isValid) {
      showMessage(
        context,
        context.l10n.signBothRequired,
      );
      return;
    }
    // Vollständigkeits-Check (Paket D3, §9.2): Warnungen werden vor Ort
    // gezeigt, solange man noch da ist — sie blockieren nicht hart, aber
    // der Nutzer entscheidet bewusst.
    final warnings =
        await ref.read(handoverServiceProvider).checkCompleteness(handover);
    if (!mounted) return;
    if (warnings.isNotEmpty) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.l10n.signIncompleteTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.signIncompleteText),
                const SizedBox(height: 12),
                for (final warning in warnings)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.warning_amber_outlined, size: 18),
                        const SizedBox(width: 8),
                        Expanded(child: Text(warning.message)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.signBackToCheck),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.signAnyway),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    }
    if (!mounted) return;
    // Canvas-Größe für das SVG aus dem Layout näherungsweise: Breite des
    // Bildschirms minus Padding; Höhe entspricht der Pad-Höhe (180).
    // Vor dem await gelesen, damit der Context nicht über die async-Lücke
    // hinweg verwendet wird.
    final width = MediaQuery.of(context).size.width - 32;
    final confirmed = await showConfirmDialog(
      context,
      title: context.l10n.signConfirmTitle,
      message: context.l10n.signConfirmMessage,
      confirmLabel: context.l10n.signTitle,
    );
    if (!confirmed) return;
    setState(() => _signing = true);
    try {
      final tenantSvg = _tenantPad.toSvg(width: width, height: 180);
      final landlordSvg = _landlordPad.toSvg(width: width, height: 180);
      final tenantPng = await _tenantPadKey.currentState?.toPngBytes();
      final landlordPng = await _landlordPadKey.currentState?.toPngBytes();
      await ref.read(handoverServiceProvider).sign(
            handover: handover,
            tenantSignatureSvg: tenantSvg,
            landlordSignatureSvg: landlordSvg,
            tenantSignaturePng: tenantPng,
            landlordSignaturePng: landlordPng,
          );
      if (mounted) {
        showMessage(context, context.l10n.signSuccess);
        ref.invalidate(handoverDetailProvider(widget.handoverId));
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.signTitle,
              l10n: context.l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _signing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.signTitle)),
      body: handover.when(
        data: (h) {
          if (h == null) {
            return Center(child: Text(l10n.handoverNotFound));
          }
          if (h.signedAt != null) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ListTile(
                  leading: const Icon(Icons.lock),
                  title: Text(l10n.signSignedTitle),
                  subtitle: Text(l10n.signSignedSubtitle),
                ),
                if (h.tenantSigPath != null)
                  _SignatureFilePreview(
                    title: l10n.signTenantSignature(h.tenantName),
                    path: mediaStore.resolve(h.tenantSigPath!),
                  ),
                if (h.landlordSigPath != null)
                  _SignatureFilePreview(
                    title: l10n.signLandlordSignature(h.landlordName),
                    path: mediaStore.resolve(h.landlordSigPath!),
                  ),
                const SizedBox(height: 12),
                SelectableText('prev_hash:\n${h.prevHash ?? '—'}'),
                const SizedBox(height: 8),
                SelectableText('chain_hash:\n${h.chainHash ?? '—'}'),
                const SizedBox(height: 16),
                Text(l10n.signDisclaimerTime),
              ],
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.signIntro,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              SignaturePad(
                key: _tenantPadKey,
                controller: _tenantPad,
                label: l10n.signTenantSignature(h.tenantName),
              ),
              const SizedBox(height: 20),
              SignaturePad(
                key: _landlordPadKey,
                controller: _landlordPad,
                label: l10n.signLandlordSignature(h.landlordName),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _signing ? null : _sign,
                icon: const Icon(Icons.draw),
                label: Text(_signing
                    ? l10n.signSigningButton
                    : l10n.signNowButton),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.signDisclaimerShort,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
            child: Text(errorWithDetail(e, l10n.commonError, l10n: l10n))),
      ),
    );
  }
}

class _SignatureFilePreview extends StatelessWidget {
  const _SignatureFilePreview({required this.title, required this.path});

  final String title;
  final String path;

  @override
  Widget build(BuildContext context) {
    final file = File(path);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 4),
        Container(
          height: 90,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(8),
          ),
          child: file.existsSync()
              ? Center(
                  child: Text(
                    context.l10n.signSavedFile,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              : Center(child: Text(context.l10n.signFileMissing)),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
