/// Protokoll-PDF: Integritätsprüfung, Vorschau (printing), Teilen und
/// SAF-Export. Vor der Erzeugung werden Foto-Hashes geprüft; Abweichungen
/// werden deutlich angezeigt (Spezifikation §7.3).
library;

import 'dart:typed_data';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/database/database.dart';
import '../../../core/pdf/handover_pdf.dart';
import '../../html_templates/application/html_template_service.dart';
import '../../html_templates/presentation/html_template_editor_screen.dart';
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

  /// Öffnet das Protokoll in der HTML-Vorlagen-Engine (§10.12):
  /// Vorlagenauswahl ist dort das Übergabeprotokoll-Paket, der Export
  /// kann in Farbe oder strikt Schwarz-Weiß erfolgen. Es entsteht ein
  /// neues, eigenständiges Dokument — ein unterschriebenes Protokoll
  /// bleibt davon unberührt und gesperrt (neue Version nur über den
  /// bestehenden Versionsweg mit neuer Hashkette, §9.3).
  Future<void> _openAsHtmlTemplate(HandoverRow? handover) async {
    if (handover == null) return;
    final dao = ref.read(handoverDaoProvider);
    final rooms = await dao.roomsOf(handover.id);
    final defectsByRoomId = <String, List<HandoverDefectRow>>{};
    for (final room in rooms) {
      defectsByRoomId[room.id] = await dao.defectsOf(room.id);
    }
    final meters = await dao.metersOf(handover.id);
    final keys = await dao.keysOf(handover.id);
    if (!mounted) return;
    if (handover.signedAt != null) {
      showMessage(
        context,
        context.l10n.handoverPdfLockedNote,
      );
    }
    unawaited(context.push(
      '/templates/html/uebergabe_protokoll',
      extra: HtmlTemplatePrefill(
        values: handoverTemplateValues(
          handover: handover,
          rooms: rooms,
          defectsByRoomId: defectsByRoomId,
          meters: meters,
          keys: keys,
        ),
        title: context.l10n
            .handoverPdfTemplateTitle(handover.propertyAddress),
      ),
    ));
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
    final l10n = context.l10n;
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.handoverPdfTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.code_outlined),
            tooltip: l10n.handoverOpenHtmlTemplate,
            onPressed: () => _openAsHtmlTemplate(handover.valueOrNull),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: l10n.pdfShareTooltip,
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
            tooltip: l10n.pdfSaveSafTooltip,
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
                          ExportOutcome.saved => context.l10n.pdfSaved,
                          ExportOutcome.shared => context.l10n.pdfShared,
                          ExportOutcome.cancelled =>
                            context.l10n.pdfExportCancelled,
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
                l10n.handoverPdfIntegrityWarning(
                    _integrity!.mismatchedPaths.length),
              ),
              leading: const Icon(Icons.warning_amber),
              actions: [
                TextButton(
                  onPressed: _prepare,
                  child: Text(l10n.handoverPdfRecheck),
                ),
              ],
            ),
          if (handover.valueOrNull?.signedAt == null)
            MaterialBanner(
              content: Text(l10n.handoverPdfUnsignedBanner),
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
                    pdfFileName: 'uebergabeprotokoll.pdf',
                  ),
          ),
        ],
      ),
    );
  }
}
