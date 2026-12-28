/// Echte Schwärzung (Redaction): PDF wählen, Seite rendern, Rechtecke
/// per Ziehen markieren und die Seite als Rasterbild mit dauerhaft
/// geschwärzten Pixeln als neues PDF speichern. Das Original bleibt
/// unverändert; das Ergebnis hat keinen Textlayer.
library;

import 'dart:io';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/daos/pdf_studio_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/export/saf_export.dart';
import '../../../core/pdf/pdf_raster_tools.dart';
import '../application/pdf_tools_service.dart';
import '../domain/redaction_profile.dart';
import '../domain/redaction_verification.dart';
import '../../../core/utils/user_error.dart';

class RedactScreen extends ConsumerStatefulWidget {
  const RedactScreen({super.key});

  @override
  ConsumerState<RedactScreen> createState() => _RedactScreenState();
}

class _RedactScreenState extends ConsumerState<RedactScreen> {
  String? _path;
  int _pageCount = 0;
  int _page = 1;
  RenderedPage? _rendered;
  bool _busy = false;
  String? _status;
  final List<RelativeRect> _rects = [];

  /// Bezeichnung je Bereich (parallel zu [_rects]), für Profile.
  final List<TextEditingController> _labelControllers = [];
  Offset? _dragStart;
  Offset? _dragCurrent;
  Size _canvasSize = Size.zero;

  // Redaktions-Profile (Paket 3).
  List<RedactionProfileRow> _profiles = [];

  // Prüfcheck (Paket 3): Momentaufnahme des letzten Schwärzungs-
  // vorgangs, gegen die das Ergebnis geprüft werden kann.
  ({String originalPath, int page, List<RelativeRect> rects, String resultPath})?
      _lastRedaction;
  RedactionVerification? _verification;

  @override
  void initState() {
    super.initState();
    _loadProfiles();
  }

  @override
  void dispose() {
    for (final controller in _labelControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _loadProfiles() async {
    try {
      final profiles =
          await ref.read(pdfStudioDaoProvider).allRedactionProfiles();
      if (mounted) setState(() => _profiles = profiles);
    } catch (e) {
      if (mounted) {
        setState(() => _status = errorWithDetail(
              e,
              context.l10n.redactProfilesLoadFailed,
              l10n: context.l10n,
            ));
      }
    }
  }

  void _clearRects() {
    _rects.clear();
    for (final controller in _labelControllers) {
      controller.dispose();
    }
    _labelControllers.clear();
  }

  void _addRect(RelativeRect rect) {
    _rects.add(rect);
    _labelControllers.add(
      TextEditingController(
          text: context.l10n.redactRegionDefault(_rects.length)),
    );
  }

  void _removeRectAt(int index) {
    _rects.removeAt(index);
    _labelControllers.removeAt(index).dispose();
  }

  List<RedactionRegion> get _currentRegions => [
        for (var i = 0; i < _rects.length; i++)
          RedactionRegion(
            left: _rects[i].left,
            top: _rects[i].top,
            width: _rects[i].width,
            height: _rects[i].height,
            label: _labelControllers[i].text.trim(),
          ),
      ];

  Future<void> _saveProfile() async {
    if (_rects.isEmpty) return;
    final nameController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.redactProfileSaveTitle),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: context.l10n.redactProfileNameLabel,
            border: const OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    final name = nameController.text.trim();
    nameController.dispose();
    if (confirmed != true || name.isEmpty || !mounted) return;
    try {
      await ref.read(pdfStudioDaoProvider).addRedactionProfile(
            name: name,
            regions: _currentRegions,
          );
      await _loadProfiles();
      if (mounted) {
        setState(
            () => _status = context.l10n.redactProfileSaved(name));
      }
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.redactProfileSaveFailed,
            l10n: context.l10n,
          ));
    }
  }

  Future<void> _applyProfile(RedactionProfileRow profile) async {
    final List<RedactionRegion> regions;
    try {
      regions = ref.read(pdfStudioDaoProvider).regionsOf(profile);
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.redactProfileCorrupt(profile.name),
            l10n: context.l10n,
          ));
      return;
    }
    if (regions.isEmpty) {
      setState(() =>
          _status = context.l10n.redactProfileEmpty(profile.name));
      return;
    }
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.redactProfileApplyTitle(profile.name),
      message:
          context.l10n.redactProfileApplyMessage(regions.length),
      confirmLabel: context.l10n.redactApply,
    );
    if (!ok || !mounted) return;
    setState(() {
      _clearRects();
      for (final region in regions) {
        _addRect(RelativeRect(
          left: region.left,
          top: region.top,
          width: region.width,
          height: region.height,
        ).normalized());
        if (region.label.isNotEmpty) {
          _labelControllers.last.text = region.label;
        }
      }
      _verification = null;
    });
  }

  Future<void> _deleteProfile(RedactionProfileRow profile) async {
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.redactProfileDeleteTitle,
      message: context.l10n.redactProfileDeleteMessage(profile.name),
      confirmLabel: context.l10n.delete,
    );
    if (!ok) return;
    try {
      await ref.read(pdfStudioDaoProvider).deleteRedactionProfile(profile.id);
      await _loadProfiles();
    } catch (e) {
      if (mounted) {
        setState(() => _status = errorWithDetail(
              e,
              context.l10n.redactProfileDeleteFailed,
              l10n: context.l10n,
            ));
      }
    }
  }

  Future<void> _runVerification() async {
    final last = _lastRedaction;
    if (last == null) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfProServiceProvider).verifyRedaction(
            originalPath: last.originalPath,
            pageNumber: last.page,
            rects: last.rects,
            resultPath: last.resultPath,
          );
      setState(() => _verification = result);
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.redactVerifyFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickPdf() async {
    final file = await pickSingleFile(allowedExtensions: ['pdf']);
    if (file == null) return;
    setState(() {
      _busy = true;
      _status = null;
      _clearRects();
      _lastRedaction = null;
      _verification = null;
    });
    try {
      final service = ref.read(pdfToolsServiceProvider);
      final count = await service.pageCount(file);
      setState(() {
        _path = file;
        _pageCount = count;
        _page = 1;
      });
      await _render(1);
    } catch (e) {
      setState(() => _status =
          errorWithDetail(e, context.l10n.pdfLoadFailed, l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _render(int page) async {
    final path = _path;
    if (path == null) return;
    setState(() {
      _busy = true;
      _clearRects();
    });
    try {
      final rendered = await ref
          .read(pdfToolsServiceProvider)
          .renderPage(path, page, dpi: redactionDpi);
      setState(() {
        _page = page;
        _rendered = rendered;
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.pdfPageLoadFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  RelativeRect _toRelative(Offset a, Offset b) {
    final w = _canvasSize.width;
    final h = _canvasSize.height;
    if (w <= 0 || h <= 0) {
      return const RelativeRect(left: 0, top: 0, width: 0, height: 0);
    }
    final left = (a.dx < b.dx ? a.dx : b.dx) / w;
    final top = (a.dy < b.dy ? a.dy : b.dy) / h;
    final width = (a.dx - b.dx).abs() / w;
    final height = (a.dy - b.dy).abs() / h;
    return RelativeRect(left: left, top: top, width: width, height: height)
        .normalized();
  }

  Future<void> _apply() async {
    final path = _path;
    if (path == null || _rects.isEmpty) return;
    final ok = await showConfirmDialog(
      context,
      title: context.l10n.redactConfirmTitle,
      message: context.l10n.redactConfirmMessage,
      confirmLabel: context.l10n.redactConfirmLabel,
    );
    if (!ok) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final result = await ref.read(pdfToolsServiceProvider).redactPage(
            absolutePath: path,
            pageNumber: _page,
            rects: List.of(_rects),
          );
      _lastRedaction = (
        originalPath: path,
        page: _page,
        rects: List.of(_rects),
        resultPath: result.path,
      );
      _verification = null;
      final bytes = await File(result.path).readAsBytes();
      final outcome = await exportBytesViaSaf(
        fileName: 'geschwaerzt.pdf',
        bytes: bytes,
        fallbackSharePath: result.path,
      );
      setState(() {
        _status = switch (outcome) {
          ExportOutcome.saved => context.l10n.pdfExportRedactedSaved,
          ExportOutcome.shared => context.l10n.pdfExportRedactedShared,
          ExportOutcome.cancelled =>
            context.l10n.pdfExportResultInAppFolder,
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(
            e,
            context.l10n.redactFailed,
            l10n: context.l10n,
          ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.redactTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.redactWhyTitle),
              subtitle: Text(context.l10n.redactWhyBody),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(_path == null
                ? context.l10n.pdfPick
                : context.l10n.pdfPickOther(_path!.split('/').last)),
          ),
          if (_path != null && _pageCount > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Text(context.l10n.pdfPageColon),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: _page,
                  items: [
                    for (var i = 1; i <= _pageCount; i++)
                      DropdownMenuItem(value: i, child: Text('$i')),
                  ],
                  onChanged: _busy
                      ? null
                      : (v) {
                          if (v != null) _render(v);
                        },
                ),
                const Spacer(),
                Text(context.l10n.redactRectCount(_rects.length)),
              ],
            ),
          ],
          if (rendered != null) ...[
            const SizedBox(height: 8),
            Text(context.l10n.redactDragHint),
            const SizedBox(height: 8),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height =
                    width * rendered.heightPx / rendered.widthPx;
                _canvasSize = Size(width, height);
                return GestureDetector(
                  onPanStart: (d) => setState(() {
                    _dragStart = d.localPosition;
                    _dragCurrent = d.localPosition;
                  }),
                  onPanUpdate: (d) =>
                      setState(() => _dragCurrent = d.localPosition),
                  onPanEnd: (_) {
                    if (_dragStart != null && _dragCurrent != null) {
                      final rect = _toRelative(_dragStart!, _dragCurrent!);
                      if (rect.width > 0.005 && rect.height > 0.005) {
                        setState(() => _addRect(rect));
                      }
                    }
                    setState(() {
                      _dragStart = null;
                      _dragCurrent = null;
                    });
                  },
                  child: Stack(
                    children: [
                      Image.memory(
                        rendered.pngBytes,
                        width: width,
                        height: height,
                        fit: BoxFit.fill,
                      ),
                      for (final rect in _rects)
                        Positioned(
                          left: rect.left * width,
                          top: rect.top * height,
                          width: rect.width * width,
                          height: rect.height * height,
                          child: Container(color: Colors.black),
                        ),
                      if (_dragStart != null && _dragCurrent != null)
                        Positioned(
                          left: (_dragStart!.dx < _dragCurrent!.dx
                              ? _dragStart!.dx
                              : _dragCurrent!.dx),
                          top: (_dragStart!.dy < _dragCurrent!.dy
                              ? _dragStart!.dy
                              : _dragCurrent!.dy),
                          width: (_dragStart!.dx - _dragCurrent!.dx).abs(),
                          height: (_dragStart!.dy - _dragCurrent!.dy).abs(),
                          child: Container(
                            color: Colors.black.withValues(alpha: 0.6),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < _rects.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Icon(Icons.crop_square),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _labelControllers[i],
                            decoration: InputDecoration(
                              labelText:
                                  context.l10n.redactRegionLabel(i + 1),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.l10n.redactRegionCoords(
                              (_rects[i].height * 100).toStringAsFixed(0),
                              (_rects[i].width * 100).toStringAsFixed(0),
                              (_rects[i].left * 100).toStringAsFixed(0),
                              (_rects[i].top * 100).toStringAsFixed(0),
                            ),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: context.l10n.redactRemoveRegion,
                      onPressed: () => setState(() => _removeRectAt(i)),
                    ),
                  ],
                ),
              ),
            FilledButton.icon(
              onPressed: _busy || _rects.isEmpty ? null : _apply,
              icon: const Icon(Icons.format_color_fill),
              label: Text(context.l10n.redactApplyExport),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy || _rects.isEmpty ? null : _saveProfile,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: Text(context.l10n.redactSaveRegionsAsProfile),
            ),
          ],
          if (_profiles.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              context.l10n.redactSavedProfiles,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              context.l10n.redactProfilesNote,
              style: const TextStyle(fontSize: 12),
            ),
            for (final profile in _profiles)
              ListTile(
                dense: true,
                leading: const Icon(Icons.bookmark_outline),
                title: Text(profile.name),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: _busy || _path == null
                          ? null
                          : () => _applyProfile(profile),
                      child: Text(context.l10n.redactApply),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: context.l10n.redactDeleteProfileTooltip,
                      onPressed: _busy ? null : () => _deleteProfile(profile),
                    ),
                  ],
                ),
              ),
          ],
          if (_lastRedaction != null) ...[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _busy ? null : _runVerification,
              icon: const Icon(Icons.verified_outlined),
              label: Text(context.l10n.redactVerifyButton),
            ),
            if (_verification != null) ...[
              const SizedBox(height: 8),
              _VerificationCard(verification: _verification!),
            ],
          ],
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

/// Anzeige des Redaktions-Prüfchecks: ehrlich getrennt nach
/// Textebene (geprüft) und Bildebene (muss der Nutzer selbst
/// kontrollieren — dafür die Begriffsliste zum Abgleich).
class _VerificationCard extends StatelessWidget {
  const _VerificationCard({required this.verification});

  final RedactionVerification verification;

  @override
  Widget build(BuildContext context) {
    final v = verification;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  v.passed
                      ? Icons.check_circle_outline
                      : Icons.warning_amber_outlined,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.redactVerifyTitle,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (v.coveredTerms.isEmpty)
              Text(context.l10n.redactVerifyNoText)
            else if (v.passed)
              Text(context.l10n.redactVerifyPassed)
            else
              Text(
                context.l10n.redactVerifyWarning(v.stillFoundTerms.join(', ')),
              ),
            if (!v.resultHasTextLayer && v.coveredTerms.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(context.l10n.redactVerifyRasterNote),
            ],
            if (v.coveredTerms.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                context.l10n.redactVerifyCoveredTitle,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(v.coveredTerms.join(', ')),
            ],
            if (v.partiallyCoveredTerms.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                context.l10n.redactVerifyPartial(
                    v.partiallyCoveredTerms.join(', ')),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              context.l10n.redactVerifyImportant,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
