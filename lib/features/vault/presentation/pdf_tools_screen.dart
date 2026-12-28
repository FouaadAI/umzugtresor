/// PDF-Werkzeuge: Zusammenführen, Komprimieren und Signatur einbetten.
/// Alle Werkzeuge arbeiten lokal; Originale bleiben unverändert, die
/// Ergebnisse der Raster-Werkzeuge sind neue Dateien, deren Seiten
/// Bilder ohne Textlayer sind (das wird in der UI offen gesagt).
/// Schwärzen hat einen eigenen Screen, PDF Pro (mit Textlayer) ebenfalls.
library;

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import 'placement_screen.dart';
import 'saved_signatures_screen.dart';
import '../../../core/utils/user_error.dart';

class PdfToolsScreen extends ConsumerStatefulWidget {
  const PdfToolsScreen({super.key});

  @override
  ConsumerState<PdfToolsScreen> createState() => _PdfToolsScreenState();
}

class _PdfToolsScreenState extends ConsumerState<PdfToolsScreen> {
  bool _busy = false;
  String? _resultText;

  Future<void> _run(Future<String> Function() action) async {
    setState(() {
      _busy = true;
      _resultText = null;
    });
    try {
      final text = await action();
      if (mounted) setState(() => _resultText = text);
    } catch (e) {
      if (mounted) {
        setState(() => _resultText =
            errorWithDetail(e, context.l10n.commonError, l10n: context.l10n));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportResult(String absolutePath, String fileName) async {
    final bytes = await File(absolutePath).readAsBytes();
    final outcome = await exportBytesViaSaf(
      fileName: fileName,
      bytes: bytes,
      fallbackSharePath: absolutePath,
    );
    if (!mounted) return;
    showMessage(
      context,
      switch (outcome) {
        ExportOutcome.saved => context.l10n.pdfExportFileSaved,
        ExportOutcome.shared => context.l10n.pdfExportFileShared,
        ExportOutcome.cancelled => context.l10n.pdfExportCancelledShort,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final service = ref.watch(pdfToolsServiceProvider);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pdfToolsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.pdfToolsHowTitle),
              subtitle: Text(context.l10n.pdfToolsHowBody),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.merge_type),
            title: Text(context.l10n.pdfToolsMerge),
            subtitle: Text(context.l10n.pdfToolsMergeSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () => _run(() async {
                      final files =
                          await pickMultipleFiles(allowedExtensions: ['pdf']);
                      if (files.length < 2) {
                        return l10n.pdfToolsSelectAtLeastTwo;
                      }
                      final result = await service.mergePdfs(files);
                      await _exportResult(result.path, 'zusammengefuehrt.pdf');
                      return l10n.pdfToolsMerged(files.length);
                    }),
          ),
          ListTile(
            leading: const Icon(Icons.compress),
            title: Text(context.l10n.pdfToolsCompress),
            subtitle: Text(context.l10n.pdfToolsCompressSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () => _run(() async {
                      final file =
                          await pickSingleFile(allowedExtensions: ['pdf']);
                      if (file == null) {
                        return l10n.pdfExportCancelledShort;
                      }
                      final result = await service.compressPdf(file);
                      if (result.resultBytes >= result.originalBytes) {
                        return l10n.pdfToolsCompressNotSmaller(
                          result.originalBytes,
                          result.resultBytes,
                        );
                      }
                      await _exportResult(result.file.path, 'komprimiert.pdf');
                      return l10n.pdfToolsCompressed(
                        result.originalBytes,
                        result.resultBytes,
                      );
                    }),
          ),
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: Text(context.l10n.pdfToolsEmbedSignature),
            subtitle: Text(context.l10n.pdfToolsEmbedSignatureSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy ? null : _embedSignatureFlow,
          ),
          ListTile(
            leading: const Icon(Icons.format_color_fill),
            title: Text(context.l10n.pdfToolsRedact),
            subtitle: Text(context.l10n.pdfToolsRedactSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools/redact'),
          ),
          ListTile(
            leading: const Icon(Icons.edit_document),
            title: Text(context.l10n.pdfToolsPro),
            subtitle: Text(context.l10n.pdfToolsProSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools/pro'),
          ),
          ListTile(
            leading: const Icon(Icons.draw),
            title: Text(context.l10n.signSavedTitle),
            subtitle: Text(context.l10n.pdfToolsSavedSignaturesSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/signatures'),
          ),
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
            Center(
              child: Text(context.l10n.pdfToolsProcessing),
            ),
          ],
          if (_resultText != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(_resultText!),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Flow „Signatur einbetten": PDF wählen -> gespeicherte Signatur
  /// wählen oder neu zeichnen -> frei auf der Seiten-Vorschau platzieren
  /// (Platzierungs-Screen, keine hart codierte Position mehr).
  Future<void> _embedSignatureFlow() async {
    final file = await pickSingleFile(allowedExtensions: ['pdf']);
    if (file == null) return;
    if (!mounted) return;
    final signature = await _chooseSignature();
    if (signature == null) return;
    final bytes =
        await ref.read(signatureServiceProvider).loadPngBytes(signature);
    final aspect = await _imageAspect(bytes);
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PlacementScreen(
          pdfPath: file,
          element: ImagePlacementElement(bytes: bytes, aspect: aspect),
          target: PlacementTarget.rasterSignatur,
          title: context.l10n.signPlaceTitle,
        ),
      ),
    );
  }

  Future<SavedSignatureRow?> _chooseSignature() async {
    final saved = await ref.read(signatureDaoProvider).allSignatures();
    if (!mounted) return null;
    if (saved.isEmpty) {
      return showCreateSignatureDialog(context, ref);
    }
    final action = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l10n.signChooseTitle),
        children: [
          for (final sig in saved)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop('id:${sig.id}'),
              child: Text(sig.name),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop('new'),
            child: Text(context.l10n.signDrawNewEllipsis),
          ),
        ],
      ),
    );
    if (!mounted) return null;
    if (action == 'new') {
      return showCreateSignatureDialog(context, ref);
    }
    if (action != null && action.startsWith('id:')) {
      final id = action.substring(3);
      for (final sig in saved) {
        if (sig.id == id) return sig;
      }
    }
    return null;
  }

  Future<double> _imageAspect(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final aspect = frame.image.width / frame.image.height;
    frame.image.dispose();
    codec.dispose();
    return aspect;
  }
}
