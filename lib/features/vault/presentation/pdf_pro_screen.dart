/// PDF Pro (v1.2, Spezifikation §10.7): bestehende PDFs echt editieren —
/// Text, Stempel, Bilder und gespeicherte Signaturen frei platzieren,
/// Seiten verwalten, Seitenzahlen/Datum stempeln. Der Textlayer bleibt
/// erhalten; das Original bleibt immer unverändert.
library;

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/pdf_studio_dao.dart';
import '../../../core/database/database.dart';
import '../domain/stamp_favorite.dart';
import '../../../core/export/saf_export.dart';
import 'pdf_compose_screen.dart';
import 'pdf_cover_screen.dart';
import 'pdf_objects_screen.dart';
import 'pdf_page_editor_screen.dart';
import 'pdf_pages_screen.dart';
import 'pdf_replace_text_screen.dart';
import 'placement_screen.dart';
import 'saved_signatures_screen.dart';
import '../../../core/utils/user_error.dart';

class PdfProScreen extends ConsumerStatefulWidget {
  const PdfProScreen({super.key});

  @override
  ConsumerState<PdfProScreen> createState() => _PdfProScreenState();
}

class _PdfProScreenState extends ConsumerState<PdfProScreen> {
  String? _path;
  int _pageCount = 0;
  bool _busy = false;
  String? _status;

  /// Stempel-Favoriten (Paket 3): Text + Farbe, wiederverwendbar.
  List<StampFavoriteRow> _stampFavorites = [];

  @override
  void initState() {
    super.initState();
    _loadStampFavorites();
  }

  Future<void> _loadStampFavorites() async {
    try {
      final favorites =
          await ref.read(pdfStudioDaoProvider).allStampFavorites();
      if (mounted) setState(() => _stampFavorites = favorites);
    } catch (e) {
      if (mounted) {
        setState(() => _status =
            errorWithDetail(e, 'Stempel-Favoriten konnten nicht geladen werden'));
      }
    }
  }

  Future<void> _pickPdf() async {
    final file = await pickSingleFile(allowedExtensions: ['pdf']);
    if (file == null) return;
    setState(() => _busy = true);
    try {
      final count = await ref.read(pdfProServiceProvider).pageCount(file);
      setState(() {
        _path = file;
        _pageCount = count;
        _status = null;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<double> _imageAspect(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final aspect = frame.image.width / frame.image.height;
    frame.image.dispose();
    codec.dispose();
    return aspect;
  }

  void _openPlacement(PlacementElement element, String title) {
    final path = _path;
    if (path == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PlacementScreen(
          pdfPath: path,
          element: element,
          target: PlacementTarget.pdfPro,
          title: title,
        ),
      ),
    );
  }

  Future<void> _placeText() async {
    final result = await _textDialog(
      title: 'Text platzieren',
      withColor: true,
    );
    if (result == null) return;
    _openPlacement(
      TextPlacementElement(
        text: result.text,
        fontSize: result.fontSize,
        color: result.color,
      ),
      'Text platzieren',
    );
  }

  Future<void> _placeStamp() async {
    final result = await _stampDialog();
    if (result == null) return;
    _openPlacement(
      TextPlacementElement(
        text: result.text,
        fontSize: 14,
        color: Colors.black,
        stamp: true,
        stampRed: result.stampRed,
      ),
      'Stempel platzieren',
    );
  }

  /// Stempel-Dialog mit Favoriten-Leiste (Paket 3): Gespeicherte
  /// Stempel (Text + Farbe) antippen zum Übernehmen, aktuellen
  /// Stempel als Favorit speichern, Favorit per ✕ am Chip löschen.
  /// Die Engine kennt nur Rot/Grau — Favoriten speichern genau diese
  /// beiden ARGB-Werte (siehe domain/stamp_favorite.dart).
  Future<({String text, bool stampRed})?> _stampDialog() async {
    final controller = TextEditingController();
    var stampRed = true;
    var favorites = _stampFavorites;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Stempel platzieren'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(labelText: 'Text'),
                  autofocus: true,
                ),
                const SizedBox(height: 12),
                DropdownButton<bool>(
                  value: stampRed,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: true, child: Text('Rot')),
                    DropdownMenuItem(value: false, child: Text('Grau')),
                  ],
                  onChanged: (v) => setState(() => stampRed = v ?? true),
                ),
                if (favorites.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Favoriten',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      for (final favorite in favorites)
                        InputChip(
                          avatar: CircleAvatar(
                            backgroundColor: Color(favorite.colorValue),
                          ),
                          label: Text(favorite.stampText),
                          onPressed: () => setState(() {
                            controller.text = favorite.stampText;
                            stampRed =
                                stampFavoriteIsRed(favorite.colorValue);
                          }),
                          onDeleted: () async {
                            await ref
                                .read(pdfStudioDaoProvider)
                                .deleteStampFavorite(favorite.id);
                            await _loadStampFavorites();
                            setState(() => favorites = _stampFavorites);
                          },
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    final text = controller.text.trim();
                    if (text.isEmpty) {
                      messenger
                        ..hideCurrentSnackBar()
                        ..showSnackBar(const SnackBar(
                          content: Text(
                              'Bitte zuerst einen Stempeltext eingeben.'),
                        ));
                      return;
                    }
                    await ref.read(pdfStudioDaoProvider).addStampFavorite(
                          stampText: text,
                          colorValue: stampArgbFor(red: stampRed),
                        );
                    await _loadStampFavorites();
                    setState(() => favorites = _stampFavorites);
                  },
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: const Text('Als Favorit speichern'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Weiter zur Platzierung'),
            ),
          ],
        ),
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (confirmed != true) return null;
    if (text.isEmpty) {
      if (mounted) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Bitte einen Text eingeben.')),
          );
      }
      return null;
    }
    return (text: text, stampRed: stampRed);
  }

  Future<({String text, double fontSize, Color color, bool stampRed})?>
      _textDialog({required String title, bool withColor = false}) async {
    final controller = TextEditingController();
    var fontSize = 14.0;
    var color = Colors.black;
    var stampRed = true;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(labelText: 'Text'),
                  autofocus: true,
                ),
                if (withColor) ...[
                  const SizedBox(height: 12),
                  DropdownButton<Color>(
                    value: color,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                          value: Colors.black, child: Text('Schwarz')),
                      DropdownMenuItem(
                          value: Colors.blue, child: Text('Blau')),
                      DropdownMenuItem(
                          value: Colors.red, child: Text('Rot')),
                      DropdownMenuItem(
                          value: Colors.grey, child: Text('Grau')),
                    ],
                    onChanged: (v) => setState(() => color = v ?? color),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Größe: ${fontSize.round()}'),
                      Expanded(
                        child: Slider(
                          value: fontSize,
                          min: 8,
                          max: 200,
                          divisions: 192,
                          onChanged: (v) => setState(() => fontSize = v),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  const SizedBox(height: 12),
                  DropdownButton<bool>(
                    value: stampRed,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: true, child: Text('Rot')),
                      DropdownMenuItem(value: false, child: Text('Grau')),
                    ],
                    onChanged: (v) => setState(() => stampRed = v ?? true),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Weiter zur Platzierung'),
            ),
          ],
        ),
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (confirmed != true) return null;
    if (text.isEmpty) {
      if (mounted) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Bitte einen Text eingeben.')),
          );
      }
      return null;
    }
    return (text: text, fontSize: fontSize, color: color, stampRed: stampRed);
  }

  Future<void> _placeImage() async {
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    _openPlacement(
      ImagePlacementElement(bytes: bytes, aspect: aspect),
      'Bild platzieren',
    );
  }

  Future<void> _placeSavedSignature() async {
    final signatures =
        await ref.read(signatureDaoProvider).allSignatures();
    if (!mounted) return;
    if (signatures.isEmpty) {
      showMessage(
        context,
        'Noch keine Signatur gespeichert — lege zuerst eine an.',
      );
      return;
    }
    final chosen = await showDialog<SavedSignatureRow>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Signatur wählen'),
        children: [
          for (final sig in signatures)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(sig),
              child: Text(sig.name),
            ),
        ],
      ),
    );
    if (chosen == null) return;
    final bytes =
        await ref.read(signatureServiceProvider).loadPngBytes(chosen);
    final aspect = await _imageAspect(bytes);
    _openPlacement(
      ImagePlacementElement(bytes: bytes, aspect: aspect),
      'Signatur platzieren',
    );
  }

  Future<void> _stampAll() async {
    var pageNumbers = true;
    var dateStamp = false;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Auf alle Seiten stempeln'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CheckboxListTile(
                value: pageNumbers,
                onChanged: (v) => setState(() => pageNumbers = v ?? false),
                title: const Text('Seitenzahlen („Seite X von Y")'),
              ),
              CheckboxListTile(
                value: dateStamp,
                onChanged: (v) => setState(() => dateStamp = v ?? false),
                title: const Text('Aktuelles Datum'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Stempeln'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true || _path == null) return;
    setState(() => _busy = true);
    try {
      final result = await ref.read(pdfProServiceProvider).stampAllPages(
            absolutePath: _path!,
            pageNumbers: pageNumbers,
            dateStamp: dateStamp,
          );
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: 'pdf-nummeriert.pdf',
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => 'Gestempeltes PDF gespeichert.',
          ExportOutcome.shared => 'Gestempeltes PDF wurde geteilt.',
          ExportOutcome.cancelled => 'Export abgebrochen.',
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Fehler'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasPdf = _path != null;
    return Scaffold(
      appBar: AppBar(title: const Text('PDF Pro')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Echtes Editieren mit Textlayer'),
              subtitle: Text(
                'PDF Pro arbeitet strukturell: Vorhandener Text bleibt '
                'erhalten und kopierbar. Ehrliche Grenze: Bestehenden '
                'Text kann man nur visuell ersetzen (abdecken und neu '
                'schreiben) — der Originaltext bleibt dabei in der Datei '
                'enthalten; endgültiges Entfernen geht nur über die '
                'Raster-Schwärzung. Das Original bleibt immer '
                'unverändert.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(_path == null
                ? 'PDF auswählen'
                : 'Andere PDF auswählen (${_path!.split('/').last}, '
                    '$_pageCount Seite(n))'),
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.text_fields),
            title: const Text('Text platzieren'),
            subtitle: const Text('Freier Text mit Größe und Farbe'),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeText,
          ),
          ListTile(
            leading: const Icon(Icons.approval_outlined),
            title: const Text('Stempel platzieren'),
            subtitle: const Text('Text in Rahmen, rot oder grau'),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeStamp,
          ),
          ListTile(
            leading: const Icon(Icons.image_outlined),
            title: const Text('Bild platzieren'),
            subtitle: const Text('Foto oder Bild aus einer Datei'),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeImage,
          ),
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: const Text('Gespeicherte Signatur platzieren'),
            subtitle: const Text('Wiederverwendbare Signatur einfügen'),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeSavedSignature,
          ),
          ListTile(
            leading: const Icon(Icons.edit_document),
            title: const Text('Seite bearbeiten (Editor)'),
            subtitle: const Text(
              'Zeile antippen und ersetzen — oder Text, Bilder und '
              'Signaturen auf die Seite legen',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => PdfPageEditorScreen(pdfPath: _path!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.find_replace_outlined),
            title: const Text('Text ersetzen (visuell)'),
            subtitle: const Text(
              'Text suchen, abdecken und neu schreiben — Originaltext '
              'bleibt in der Datei enthalten',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => PdfReplaceTextScreen(pdfPath: _path!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.format_color_fill_outlined),
            title: const Text('Bereich abdecken'),
            subtitle: const Text(
              'Rechteck farbig abdecken, danach Text/Bild platzieren',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => PdfCoverScreen(pdfPath: _path!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.delete_sweep_outlined),
            title: const Text('Objekte entfernen'),
            subtitle: const Text(
              'Annotationen und Formularfelder auflisten und löschen',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => PdfObjectsScreen(pdfPath: _path!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.note_add_outlined),
            title: const Text('PDF erstellen'),
            subtitle: const Text(
              'Leere Seiten komponieren (Text, Bild, Formen) und im '
              'Tresor speichern',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => const PdfComposeScreen(),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.auto_stories_outlined),
            title: const Text('Seiten verwalten'),
            subtitle: const Text(
              'Löschen, umsortieren, rotieren, teilen — mit Vorschau',
            ),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => PdfPagesScreen(pdfPath: _path!),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.format_list_numbered),
            title: const Text('Seitenzahlen / Datum stempeln'),
            subtitle: const Text('Auf alle Seiten, unten mittig'),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _stampAll,
          ),
          ListTile(
            leading: const Icon(Icons.draw),
            title: const Text('Gespeicherte Signaturen verwalten'),
            subtitle: const Text('Anlegen, ansehen, löschen'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => const SavedSignaturesScreen(),
              ),
            ),
          ),
          if (_busy) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_status != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_status!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
