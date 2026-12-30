/// Tor für „Öffnen mit…"-Intents (Spezifikation §10.21): Sitzt in der
/// App-Shell, nimmt den Kaltstart-Intent einmalig und laufende Intents
/// per Stream entgegen, lässt den [ExternalDocumentRouter] das
/// Dokument ablegen und navigiert je nach Format in den passenden
/// Editor/Viewer. Fehler erscheinen als kurze lokalisierte Meldung —
/// nie als Detail oder Stacktrace.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/docs/document_format.dart';
import '../../../core/external/external_document_channel.dart';
import '../application/external_document_router.dart';

class ExternalIntentGate extends ConsumerStatefulWidget {
  const ExternalIntentGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ExternalIntentGate> createState() =>
      _ExternalIntentGateState();
}

class _ExternalIntentGateState extends ConsumerState<ExternalIntentGate> {
  StreamSubscription<ExternalDocumentIntent>? _subscription;
  bool _processing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _takeInitial();
      _subscribe();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> _takeInitial() async {
    try {
      final intent =
          await ref.read(externalDocumentChannelProvider).takeInitialIntent();
      if (intent != null && mounted) {
        await _process(intent);
      }
    } catch (_) {
      // Brücke nicht verfügbar (Tests/Desktop): kein Intent.
    }
  }

  void _subscribe() {
    try {
      _subscription = ref
          .read(externalDocumentChannelProvider)
          .intents
          .listen(
            (intent) => _process(intent),
            onError: (_) {
              // Stream-Fehler der Brücke sind nicht nutzersichtbar.
            },
          );
    } catch (_) {
      // Keine native Seite (Tests/Desktop) — Gate bleibt passiv.
    }
  }

  Future<void> _process(ExternalDocumentIntent intent) async {
    if (_processing) return;
    _processing = true;
    try {
      final outcome =
          await ref.read(externalDocumentRouterProvider).handleIntent(intent);
      if (!mounted) return;
      final l10n = context.l10n;
      if (outcome.isError) {
        showMessage(
          context,
          outcome.errorCode == 'too_large'
              ? l10n.extDocTooLarge
              : l10n.extDocReadFailed,
        );
        return;
      }
      final doc = outcome.document!;
      final format = outcome.format!;
      switch (format) {
        case ExternalDocumentFormat.txt:
        case ExternalDocumentFormat.markdown:
          context.go('/vault/doc/${doc.id}/text-edit');
        case ExternalDocumentFormat.csv:
          context.go('/vault/doc/${doc.id}/csv-edit');
        case ExternalDocumentFormat.docx:
          context.go('/vault/doc/${doc.id}/struct-edit');
        case ExternalDocumentFormat.pdf:
          context.go('/vault/doc/${doc.id}/view');
        case ExternalDocumentFormat.legacy:
          context.go('/vault/doc/${doc.id}/view');
          showMessage(context, l10n.extDocLegacyFormat);
        case ExternalDocumentFormat.other:
          context.go('/vault/doc/${doc.id}/view');
          showMessage(context, l10n.extDocUnsupported);
      }
    } finally {
      _processing = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
