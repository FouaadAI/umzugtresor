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
      if (mounted) setState(() => _resultText = errorWithDetail(e, 'Fehler'));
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
        ExportOutcome.saved => 'Datei gespeichert.',
        ExportOutcome.shared => 'Datei wurde geteilt.',
        ExportOutcome.cancelled => 'Abgebrochen.',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(pdfToolsServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('PDF-Werkzeuge')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('So arbeiten die Werkzeuge'),
              subtitle: Text(
                'Seiten werden auf dem Gerät als Bilder verarbeitet. Das '
                'Ergebnis ist ein neues PDF ohne Textlayer (Seiten sind '
                'nicht durchsuchbar) und ohne Metadaten des Originals. '
                'Das Original bleibt immer unverändert.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.merge_type),
            title: const Text('PDFs zusammenführen'),
            subtitle:
                const Text('Mehrere PDFs in gewählter Reihenfolge zu einem PDF'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () => _run(() async {
                      final files =
                          await pickMultipleFiles(allowedExtensions: ['pdf']);
                      if (files.length < 2) {
                        return 'Bitte mindestens 2 PDFs auswählen.';
                      }
                      final result = await service.mergePdfs(files);
                      await _exportResult(result.path, 'zusammengefuehrt.pdf');
                      return 'Zusammengeführt: ${files.length} PDFs → neue Datei erstellt.';
                    }),
          ),
          ListTile(
            leading: const Icon(Icons.compress),
            title: const Text('PDF komprimieren'),
            subtitle: const Text(
              'Seiten als Bilder neu kodieren — ehrlich mit Größenvergleich',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () => _run(() async {
                      final file =
                          await pickSingleFile(allowedExtensions: ['pdf']);
                      if (file == null) return 'Abgebrochen.';
                      final result = await service.compressPdf(file);
                      if (result.resultBytes >= result.originalBytes) {
                        return 'Das Ergebnis (${result.resultBytes} Bytes) ist '
                            'nicht kleiner als das Original '
                            '(${result.originalBytes} Bytes). Es wurde nichts '
                            'exportiert — das Original bleibt die bessere Datei.';
                      }
                      await _exportResult(result.file.path, 'komprimiert.pdf');
                      return 'Komprimiert: ${result.originalBytes} → '
                          '${result.resultBytes} Bytes.';
                    }),
          ),
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: const Text('Signatur einbetten'),
            subtitle: const Text(
              'Gespeicherte oder neue Signatur frei auf der Seite '
              'platzieren (keine qualifizierte Signatur)',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy ? null : _embedSignatureFlow,
          ),
          ListTile(
            leading: const Icon(Icons.format_color_fill),
            title: const Text('Echt schwärzen (Redaction)'),
            subtitle: const Text(
              'Bereiche werden als Pixel entfernt — nicht nur übermalt',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools/redact'),
          ),
          ListTile(
            leading: const Icon(Icons.edit_document),
            title: const Text('PDF Pro'),
            subtitle: const Text(
              'Text, Stempel und Bilder platzieren, Seiten verwalten — '
              'der Textlayer bleibt erhalten',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/tools/pro'),
          ),
          ListTile(
            leading: const Icon(Icons.draw),
            title: const Text('Gespeicherte Signaturen'),
            subtitle: const Text(
              'Signaturen einmal zeichnen und beliebig oft verwenden',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/vault/signatures'),
          ),
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
            const Center(
              child:
                  Text('Wird verarbeitet — große PDFs brauchen einen Moment.'),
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
          title: 'Signatur platzieren',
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
        title: const Text('Signatur wählen'),
        children: [
          for (final sig in saved)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop('id:${sig.id}'),
              child: Text(sig.name),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop('new'),
            child: const Text('Neu zeichnen …'),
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
