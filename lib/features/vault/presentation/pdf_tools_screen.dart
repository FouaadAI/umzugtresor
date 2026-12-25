/// PDF-Werkzeuge: Zusammenführen, Komprimieren und Signatur einbetten.
/// Alle Werkzeuge arbeiten lokal; Originale bleiben unverändert, die
/// Ergebnisse sind neue Dateien, deren Seiten Bilder ohne Textlayer sind
/// (das wird in der UI offen gesagt). Schwärzen hat einen eigenen Screen.
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../../handover/presentation/signature_pad.dart';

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
      if (mounted) setState(() => _resultText = 'Fehler: $e');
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
              'Unterschrift zeichnen und auf einer Seite platzieren '
              '(keine qualifizierte Signatur)',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () async {
                    final file =
                        await pickSingleFile(allowedExtensions: ['pdf']);
                    if (file == null) return;
                    if (!context.mounted) return;
                    final signature = await _captureSignature(context);
                    if (signature == null) return;
                    final pageCount = await service.pageCount(file);
                    if (!context.mounted) return;
                    final page = await _askPage(context, pageCount);
                    if (page == null) return;
                    await _run(() async {
                      final result = await service.embedSignature(
                        absolutePath: file,
                        pageNumber: page,
                        signaturePng: signature,
                        target: const RelativeRect(
                          left: 0.55,
                          top: 0.82,
                          width: 0.35,
                          height: 0.10,
                        ),
                      );
                      await _exportResult(result.path, 'signiert.pdf');
                      return 'Signatur auf Seite $page eingebettet '
                          '(unten rechts). Hinweis: keine qualifizierte '
                          'elektronische Signatur nach eIDAS.';
                    });
                  },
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

  Future<Uint8List?> _captureSignature(BuildContext context) async {
    final controller = SignaturePadController();
    final padKey = GlobalKey<SignaturePadState>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unterschrift zeichnen'),
        content: SizedBox(
          width: 320,
          child: SignaturePad(
            key: padKey,
            controller: controller,
            label: 'Unterschrift',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Übernehmen'),
          ),
        ],
      ),
    );
    if (confirmed != true || !controller.isValid) {
      controller.dispose();
      return null;
    }
    final png = await padKey.currentState?.toPngBytes();
    controller.dispose();
    return png;
  }

  Future<int?> _askPage(BuildContext context, int pageCount) async {
    var page = 1;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Auf welcher Seite?'),
          content: DropdownButton<int>(
            value: page,
            isExpanded: true,
            items: [
              for (var i = 1; i <= pageCount; i++)
                DropdownMenuItem(value: i, child: Text('Seite $i')),
            ],
            onChanged: (v) => setState(() => page = v ?? page),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Weiter'),
            ),
          ],
        ),
      ),
    );
    return confirmed == true ? page : null;
  }
}
