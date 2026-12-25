/// Protokoll-PDF: Integritätsprüfung, Vorschau (printing), Teilen und
/// SAF-Export. Vor der Erzeugung werden Foto-Hashes geprüft; Abweichungen
/// werden deutlich angezeigt (Spezifikation §7.3).
library;

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/handover_pdf.dart';
import '../application/handover_service.dart';
import 'handover_detail_screen.dart';

class HandoverPdfScreen extends ConsumerStatefulWidget {
  const HandoverPdfScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  ConsumerState<HandoverPdfScreen> createState() => _HandoverPdfScreenState();
}

class _HandoverPdfScreenState extends ConsumerState<HandoverPdfScreen> {
  Future<Uint8List>? _pdfFuture;
  IntegrityReport? _integrity;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    final handover =
        await ref.read(handoverDaoProvider).getHandover(widget.handoverId);
    if (handover == null) return;
    final service = ref.read(handoverServiceProvider);
    final integrity = await service.checkIntegrity(handover);
    if (!mounted) return;
    setState(() {
      _integrity = integrity;
      _pdfFuture = () async {
        final data = await service.buildPdfData(handover);
        return buildHandoverPdf(data);
      }();
    });
  }

  @override
  Widget build(BuildContext context) {
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Protokoll-PDF'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'PDF teilen',
            onPressed: _pdfFuture == null
                ? null
                : () async {
                    final bytes = await _pdfFuture!;
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/uebergabeprotokoll-${widget.handoverId}.pdf',
                      bytes,
                    );
                    await shareFile(file.path,
                        subject: 'Übergabeprotokoll');
                  },
          ),
          IconButton(
            icon: const Icon(Icons.save_alt_outlined),
            tooltip: 'PDF speichern (SAF)',
            onPressed: _pdfFuture == null
                ? null
                : () async {
                    final bytes = await _pdfFuture!;
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/uebergabeprotokoll-${widget.handoverId}.pdf',
                      bytes,
                    );
                    final outcome = await exportBytesViaSaf(
                      fileName: 'uebergabeprotokoll.pdf',
                      bytes: bytes,
                      fallbackSharePath: file.path,
                    );
                    if (context.mounted) {
                      showMessage(
                        context,
                        switch (outcome) {
                          ExportOutcome.saved => 'PDF gespeichert.',
                          ExportOutcome.shared => 'PDF wurde geteilt.',
                          ExportOutcome.cancelled => 'Export abgebrochen.',
                        },
                      );
                    }
                  },
          ),
        ],
      ),
      body: Column(
        children: [
          if (_integrity != null && !_integrity!.isClean)
            MaterialBanner(
              content: Text(
                'Achtung: ${_integrity!.mismatchedPaths.length} Foto(s) '
                'stimmen nicht mit dem gespeicherten Hash überein oder '
                'fehlen. Das Protokoll kann so nicht als unverändert '
                'gelten.',
              ),
              leading: const Icon(Icons.warning_amber),
              actions: [
                TextButton(
                  onPressed: _prepare,
                  child: const Text('Erneut prüfen'),
                ),
              ],
            ),
          if (handover.valueOrNull?.signedAt == null)
            const MaterialBanner(
              content: Text(
                'Diese Übergabe ist noch nicht unterschrieben. Das PDF '
                'zeigt „nicht unterschrieben“ und keine Hashkette.',
              ),
              leading: Icon(Icons.info_outline),
              actions: [SizedBox.shrink()],
            ),
          Expanded(
            child: _pdfFuture == null
                ? const Center(child: CircularProgressIndicator())
                : PdfPreview(
                    build: (_) => _pdfFuture!,
                    canChangePageFormat: false,
                    canChangeOrientation: false,
                    canDebug: false,
                    pdfFileName: 'uebergabeprotokoll.pdf',
                  ),
          ),
        ],
      ),
    );
  }
}
