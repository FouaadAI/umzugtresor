/// Vergleich + Kaution: erzeugt den Vergleichsbericht (Einzug gegen
/// Auszug, mit Kautionsabrechnung) als PDF — Vorschau, Teilen und
/// SAF-Export wie beim Protokoll-PDF (Paket D2, Spezifikation §10.1).
library;

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/comparison_pdf.dart';
import 'handover_detail_screen.dart';
import '../../../core/utils/user_error.dart';

class HandoverCompareScreen extends ConsumerStatefulWidget {
  const HandoverCompareScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  ConsumerState<HandoverCompareScreen> createState() =>
      _HandoverCompareScreenState();
}

class _HandoverCompareScreenState extends ConsumerState<HandoverCompareScreen> {
  Future<Uint8List>? _pdfFuture;
  bool _noMoveIn = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    try {
      final handover = await ref
          .read(handoverDaoProvider)
          .getHandover(widget.handoverId);
      if (handover == null) {
        if (mounted) setState(() => _error = context.l10n.handoverNotFound);
        return;
      }
      final data = await ref
          .read(handoverServiceProvider)
          .buildComparisonPdfData(handover);
      if (!mounted) return;
      if (data == null) {
        setState(() => _noMoveIn = true);
        return;
      }
      setState(() => _pdfFuture = buildComparisonPdf(data));
    } catch (e) {
      if (mounted) {
        setState(() => _error =
            errorWithDetail(e, context.l10n.handoverCompareFailed, l10n: context.l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.handoverCompareTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: l10n.pdfShareTooltip,
            onPressed: _pdfFuture == null
                ? null
                : () async {
                    final bytes = await _pdfFuture!;
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/vergleich-kaution-${widget.handoverId}.pdf',
                      bytes,
                    );
                    await shareFile(
                      file.path,
                      subject: 'Vergleich Einzug/Auszug mit Kautionsabrechnung',
                    );
                  },
          ),
          IconButton(
            icon: const Icon(Icons.save_alt_outlined),
            tooltip: l10n.pdfSaveSafTooltip,
            onPressed: _pdfFuture == null
                ? null
                : () async {
                    final bytes = await _pdfFuture!;
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/vergleich-kaution-${widget.handoverId}.pdf',
                      bytes,
                    );
                    final outcome = await exportBytesViaSaf(
                      fileName: 'vergleich-kaution.pdf',
                      bytes: bytes,
                      fallbackSharePath: file.path,
                    );
                    if (context.mounted) {
                      showMessage(context, switch (outcome) {
                        ExportOutcome.saved => context.l10n.pdfSaved,
                        ExportOutcome.shared => context.l10n.pdfShared,
                        ExportOutcome.cancelled =>
                          context.l10n.pdfExportCancelled,
                      });
                    }
                  },
          ),
        ],
      ),
      body: _error != null
          ? Center(child: Text(_error!))
          : _noMoveIn
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.handoverCompareNoMoveIn,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : Column(
              children: [
                if (handover.valueOrNull != null)
                  MaterialBanner(
                    content: Text(l10n.handoverCompareBanner),
                    leading: const Icon(Icons.info_outline),
                    actions: const [SizedBox.shrink()],
                  ),
                Expanded(
                  child: _pdfFuture == null
                      ? const Center(child: CircularProgressIndicator())
                      : PdfPreview(
                          build: (_) => _pdfFuture!,
                          canChangePageFormat: false,
                          canChangeOrientation: false,
                          canDebug: false,
                          pdfFileName: 'vergleich-kaution.pdf',
                        ),
                ),
              ],
            ),
    );
  }
}
