/// Unterschreiben: beide Signatur-Canvas, danach wird die Hashkette
/// berechnet und die Übergabe gesperrt. Bei bereits unterschriebenen
/// Übergaben werden Signaturen, Hash und Verifikation angezeigt.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
        'Beide Unterschriften werden benötigt (bitte richtig unterschreiben, '
        'nicht nur antippen).',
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
          title: const Text('Protokoll ist noch unvollständig'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Diese Punkte fehlen noch. Sie können jetzt zurück zur '
                  'Prüfung oder bewusst trotzdem unterschreiben.',
                ),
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
              child: const Text('Zurück zur Prüfung'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Trotzdem unterschreiben'),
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
      title: 'Übergabe unterschreiben?',
      message:
          'Nach dem Unterschreiben ist das Protokoll gesperrt und kann nicht '
          'mehr geändert werden. Die Hashkette wird eingefroren. Korrekturen '
          'sind danach nur als neue Version möglich.',
      confirmLabel: 'Unterschreiben',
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
        showMessage(context, 'Übergabe unterschrieben und gesperrt.');
        ref.invalidate(handoverDetailProvider(widget.handoverId));
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Unterschreiben'));
    } finally {
      if (mounted) setState(() => _signing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    final mediaStore = ref.watch(mediaStoreProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Unterschreiben')),
      body: handover.when(
        data: (h) {
          if (h == null) {
            return const Center(child: Text('Übergabe nicht gefunden.'));
          }
          if (h.signedAt != null) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const ListTile(
                  leading: Icon(Icons.lock),
                  title: Text('Unterschrieben'),
                  subtitle: Text('Diese Übergabe ist gesperrt.'),
                ),
                if (h.tenantSigPath != null)
                  _SignatureFilePreview(
                    title: 'Unterschrift Mieter/in (${h.tenantName})',
                    path: mediaStore.resolve(h.tenantSigPath!),
                  ),
                if (h.landlordSigPath != null)
                  _SignatureFilePreview(
                    title: 'Unterschrift Vermieter/in (${h.landlordName})',
                    path: mediaStore.resolve(h.landlordSigPath!),
                  ),
                const SizedBox(height: 12),
                SelectableText('prev_hash:\n${h.prevHash ?? '—'}'),
                const SizedBox(height: 8),
                SelectableText('chain_hash:\n${h.chainHash ?? '—'}'),
                const SizedBox(height: 16),
                const Text(
                  'Hinweis: Zeitangaben stammen von der Geräteuhr und sind '
                  'nicht fälschungssicher. Die Unterschriften sind keine '
                  'qualifizierte elektronische Signatur nach eIDAS.',
                ),
              ],
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Beide Parteien unterschreiben direkt auf dem Gerät. '
                'Danach wird die Hashkette berechnet und die Übergabe '
                'gesperrt.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              SignaturePad(
                key: _tenantPadKey,
                controller: _tenantPad,
                label: 'Unterschrift Mieter/in (${h.tenantName})',
              ),
              const SizedBox(height: 20),
              SignaturePad(
                key: _landlordPadKey,
                controller: _landlordPad,
                label: 'Unterschrift Vermieter/in (${h.landlordName})',
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _signing ? null : _sign,
                icon: const Icon(Icons.draw),
                label: Text(_signing
                    ? 'Wird unterschrieben …'
                    : 'Jetzt unterschreiben und sperren'),
              ),
              const SizedBox(height: 12),
              const Text(
                'Die Unterschriften sind einfache elektronische Signaturen '
                'und keine qualifizierte elektronische Signatur nach eIDAS. '
                'Die Hashkette macht nachträgliche Änderungen erkennbar.',
                style: TextStyle(fontSize: 12),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(errorWithDetail(e, 'Fehler'))),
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
                    'Signatur gespeichert (SVG-Datei)',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              : const Center(child: Text('Datei fehlt!')),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
