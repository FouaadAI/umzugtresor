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

import '../../../app/l10n_ext.dart';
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
        setState(() => _status = errorWithDetail(
              e,
              context.l10n.pdfProFavoritesLoadFailed,
              l10n: context.l10n,
            ));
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
      setState(() => _status =
          errorWithDetail(e, context.l10n.pdfLoadFailed, l10n: context.l10n));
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
    final l10n = context.l10n;
    final result = await _textDialog(
      title: l10n.pdfPlaceTextTitle,
      withColor: true,
    );
    if (result == null) return;
    _openPlacement(
      TextPlacementElement(
        text: result.text,
        fontSize: result.fontSize,
        color: result.color,
      ),
      l10n.pdfPlaceTextTitle,
    );
  }

  Future<void> _placeStamp() async {
    final l10n = context.l10n;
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
      l10n.pdfProPlaceStamp,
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
          title: Text(context.l10n.pdfProPlaceStamp),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: controller,
                  decoration:
                      InputDecoration(labelText: context.l10n.pdfText),
                  autofocus: true,
                ),
                const SizedBox(height: 12),
                DropdownButton<bool>(
                  value: stampRed,
                  isExpanded: true,
                  items: [
                    DropdownMenuItem(
                        value: true, child: Text(context.l10n.pdfColorRed)),
                    DropdownMenuItem(
                        value: false, child: Text(context.l10n.pdfColorGrey)),
                  ],
                  onChanged: (v) => setState(() => stampRed = v ?? true),
                ),
                if (favorites.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.pdfProFavorites,
                    style: const TextStyle(fontWeight: FontWeight.bold),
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
                        ..showSnackBar(SnackBar(
                          content:
                              Text(context.l10n.pdfProEnterStampText),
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
                  label: Text(context.l10n.pdfProSaveFavorite),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.pdfContinueToPlacement),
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
            SnackBar(content: Text(context.l10n.pdfEnterText)),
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
                  decoration:
                      InputDecoration(labelText: context.l10n.pdfText),
                  autofocus: true,
                ),
                if (withColor) ...[
                  const SizedBox(height: 12),
                  DropdownButton<Color>(
                    value: color,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(
                          value: Colors.black,
                          child: Text(context.l10n.pdfColorBlack)),
                      DropdownMenuItem(
                          value: Colors.blue,
                          child: Text(context.l10n.pdfColorBlue)),
                      DropdownMenuItem(
                          value: Colors.red,
                          child: Text(context.l10n.pdfColorRed)),
                      DropdownMenuItem(
                          value: Colors.grey,
                          child: Text(context.l10n.pdfColorGrey)),
                    ],
                    onChanged: (v) => setState(() => color = v ?? color),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(context.l10n.pdfSizeValue(fontSize.round())),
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
                    items: [
                      DropdownMenuItem(
                          value: true,
                          child: Text(context.l10n.pdfColorRed)),
                      DropdownMenuItem(
                          value: false,
                          child: Text(context.l10n.pdfColorGrey)),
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
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.pdfContinueToPlacement),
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
            SnackBar(content: Text(context.l10n.pdfEnterText)),
          );
      }
      return null;
    }
    return (text: text, fontSize: fontSize, color: color, stampRed: stampRed);
  }

  Future<void> _placeImage() async {
    final l10n = context.l10n;
    final file = await pickSingleFile(allowedExtensions: ['png', 'jpg', 'jpeg']);
    if (file == null) return;
    final bytes = await File(file).readAsBytes();
    final aspect = await _imageAspect(bytes);
    _openPlacement(
      ImagePlacementElement(bytes: bytes, aspect: aspect),
      l10n.pdfPlaceImageTitle,
    );
  }

  Future<void> _placeSavedSignature() async {
    final l10n = context.l10n;
    final signatures =
        await ref.read(signatureDaoProvider).allSignatures();
    if (!mounted) return;
    if (signatures.isEmpty) {
      showMessage(context, l10n.signNoneYetShort);
      return;
    }
    final chosen = await showDialog<SavedSignatureRow>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.signChooseTitle),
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
      l10n.signPlaceTitle,
    );
  }

  Future<void> _stampAll() async {
    var pageNumbers = true;
    var dateStamp = false;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(context.l10n.pdfProStampAllTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CheckboxListTile(
                value: pageNumbers,
                onChanged: (v) => setState(() => pageNumbers = v ?? false),
                title: Text(context.l10n.pdfProPageNumbers),
              ),
              CheckboxListTile(
                value: dateStamp,
                onChanged: (v) => setState(() => dateStamp = v ?? false),
                title: Text(context.l10n.pdfProCurrentDate),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.pdfProStampAction),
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
          ExportOutcome.saved => context.l10n.pdfExportStampedSaved,
          ExportOutcome.shared => context.l10n.pdfExportStampedShared,
          ExportOutcome.cancelled => context.l10n.pdfExportCancelled,
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.commonError,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasPdf = _path != null;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.pdfToolsPro)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.pdfProInfoTitle),
              subtitle: Text(context.l10n.pdfProInfoBody),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(_path == null
                ? context.l10n.pdfPick
                : context.l10n.pdfProPickOtherPages(
                    _pageCount,
                    _path!.split('/').last,
                  )),
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.text_fields),
            title: Text(context.l10n.pdfPlaceTextTitle),
            subtitle: Text(context.l10n.pdfProPlaceTextSubtitle),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeText,
          ),
          ListTile(
            leading: const Icon(Icons.approval_outlined),
            title: Text(context.l10n.pdfProPlaceStamp),
            subtitle: Text(context.l10n.pdfProPlaceStampSubtitle),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeStamp,
          ),
          ListTile(
            leading: const Icon(Icons.image_outlined),
            title: Text(context.l10n.pdfPlaceImageTitle),
            subtitle: Text(context.l10n.pdfProPlaceImageSubtitle),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeImage,
          ),
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: Text(context.l10n.pdfProPlaceSignature),
            subtitle: Text(context.l10n.pdfProPlaceSignatureSubtitle),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _placeSavedSignature,
          ),
          ListTile(
            leading: const Icon(Icons.edit_document),
            title: Text(context.l10n.pdfProPageEditor),
            subtitle: Text(context.l10n.pdfProPageEditorSubtitle),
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
            title: Text(context.l10n.pdfReplaceTitle),
            subtitle: Text(context.l10n.pdfProReplaceTextSubtitle),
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
            title: Text(context.l10n.pdfCoverArea),
            subtitle: Text(context.l10n.pdfProCoverSubtitle),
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
            title: Text(context.l10n.pdfObjectsTitle),
            subtitle: Text(context.l10n.pdfProObjectsSubtitle),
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
            title: Text(context.l10n.pdfProCreatePdf),
            subtitle: Text(context.l10n.pdfProCreatePdfSubtitle),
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
            title: Text(context.l10n.pdfPagesTitle),
            subtitle: Text(context.l10n.pdfProManagePagesSubtitle),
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
            title: Text(context.l10n.pdfProStampPages),
            subtitle: Text(context.l10n.pdfProStampPagesSubtitle),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasPdf && !_busy,
            onTap: _stampAll,
          ),
          ListTile(
            leading: const Icon(Icons.draw),
            title: Text(context.l10n.pdfProManageSignatures),
            subtitle: Text(context.l10n.pdfProManageSignaturesSubtitle),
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
