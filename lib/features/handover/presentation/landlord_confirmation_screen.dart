/// Wohnungsgeberbestätigung (Paket D7, Spezifikation §10.9): Die vier
/// Angaben (Wohnungsgeber, Mieter, Adresse, Einzugsdatum) kommen aus der
/// Einzugs-Übergabe, werden hier geprüft/editiert und als einseitiges
/// PDF erzeugt — Vorschau, Teilen, SAF-Export und Ablage im Tresor.
library;

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/landlord_confirmation_pdf.dart';
import '../../../core/utils/dates.dart';
import 'handover_detail_screen.dart';
import '../../../core/utils/user_error.dart';

class LandlordConfirmationScreen extends ConsumerStatefulWidget {
  const LandlordConfirmationScreen({super.key, required this.handoverId});

  final String handoverId;

  @override
  ConsumerState<LandlordConfirmationScreen> createState() =>
      _LandlordConfirmationScreenState();
}

class _LandlordConfirmationScreenState
    extends ConsumerState<LandlordConfirmationScreen> {
  final _landlord = TextEditingController();
  final _tenant = TextEditingController();
  final _address = TextEditingController();
  DateTime? _moveInDate;
  bool _loaded = false;
  bool _savingToVault = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _landlord.dispose();
    _tenant.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final handover = await ref
        .read(handoverDaoProvider)
        .getHandover(widget.handoverId);
    if (!mounted) return;
    if (handover == null) {
      showMessage(context, context.l10n.handoverNotFound);
      Navigator.of(context).pop();
      return;
    }
    _landlord.text = handover.landlordName;
    _tenant.text = handover.tenantName;
    _address.text = handover.propertyAddress;
    _moveInDate = DateTime.fromMillisecondsSinceEpoch(handover.handoverDate);
    setState(() => _loaded = true);
  }

  LandlordConfirmationData _data() => LandlordConfirmationData(
    landlordName: _landlord.text.trim(),
    tenantName: _tenant.text.trim(),
    propertyAddress: _address.text.trim(),
    moveInDate: _moveInDate ?? DateTime.now(),
  );

  bool get _isValid =>
      _landlord.text.trim().isNotEmpty &&
      _tenant.text.trim().isNotEmpty &&
      _address.text.trim().isNotEmpty &&
      _moveInDate != null;

  Future<void> _saveToVault() async {
    final l10n = context.l10n;
    setState(() => _savingToVault = true);
    try {
      final bytes = await buildLandlordConfirmationPdf(_data());
      final mediaStore = ref.read(mediaStoreProvider);
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final relPath = mediaStore.mediaRelativePath('wohnungsgeber-$id', 'pdf');
      await mediaStore.writeAtomic(relPath, bytes);
      await ref
          .read(vaultDaoProvider)
          .addDocument(
            title: l10n.landlordDocTitle(_address.text.trim()),
            category: 'other',
            filePath: relPath,
            fileSha256: sha256.convert(bytes).toString(),
            mimeType: 'application/pdf',
            fileSizeBytes: bytes.length,
          );
      if (mounted) showMessage(context, l10n.landlordSavedToVault);
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, l10n.save, l10n: l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _savingToVault = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final handover = ref.watch(handoverDetailProvider(widget.handoverId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.handoverLandlordTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: l10n.pdfShareTooltip,
            onPressed: !_loaded || !_isValid
                ? null
                : () async {
                    final bytes = await buildLandlordConfirmationPdf(_data());
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/wohnungsgeberbestaetigung-${widget.handoverId}.pdf',
                      bytes,
                    );
                    await shareFile(
                      file.path,
                      subject: 'Wohnungsgeberbestätigung',
                    );
                  },
          ),
          IconButton(
            icon: const Icon(Icons.save_alt_outlined),
            tooltip: l10n.pdfSaveSafTooltip,
            onPressed: !_loaded || !_isValid
                ? null
                : () async {
                    final bytes = await buildLandlordConfirmationPdf(_data());
                    final mediaStore = ref.read(mediaStoreProvider);
                    final file = await mediaStore.writeAtomic(
                      'exports/wohnungsgeberbestaetigung-${widget.handoverId}.pdf',
                      bytes,
                    );
                    final outcome = await exportBytesViaSaf(
                      fileName: 'wohnungsgeberbestaetigung.pdf',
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
      body: !_loaded || handover.valueOrNull == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _tenant,
                        decoration: InputDecoration(
                          labelText: l10n.landlordTenantLabel,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _address,
                        decoration: InputDecoration(
                          labelText: l10n.landlordAddressLabel,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _landlord,
                        decoration: InputDecoration(
                          labelText: l10n.landlordLandlordLabel,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.landlordMoveInDateLabel),
                        subtitle:
                            Text(formatDate(_moveInDate, l10n.localeName)),
                        trailing: const Icon(Icons.calendar_month),
                        onTap: () async {
                          final picked = await pickDate(
                            context,
                            initial: _moveInDate,
                          );
                          if (picked != null) {
                            setState(() => _moveInDate = picked);
                          }
                        },
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          onPressed: _isValid && !_savingToVault
                              ? _saveToVault
                              : null,
                          icon: const Icon(Icons.lock_outline),
                          label: Text(
                            _savingToVault
                                ? l10n.landlordSaving
                                : l10n.landlordSaveToVault,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: !_isValid
                      ? Center(
                          child: Text(
                            l10n.landlordFillAll,
                            textAlign: TextAlign.center,
                          ),
                        )
                      : PdfPreview(
                          build: (_) => buildLandlordConfirmationPdf(_data()),
                          canChangePageFormat: false,
                          canChangeOrientation: false,
                          canDebug: false,
                          pdfFileName: 'wohnungsgeberbestaetigung.pdf',
                        ),
                ),
              ],
            ),
    );
  }
}
