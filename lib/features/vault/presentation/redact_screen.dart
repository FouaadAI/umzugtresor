/// Echte Schwärzung (Redaction): PDF wählen, Seite rendern, Rechtecke
/// per Ziehen markieren und die Seite als Rasterbild mit dauerhaft
/// geschwärzten Pixeln als neues PDF speichern. Das Original bleibt
/// unverändert; das Ergebnis hat keinen Textlayer.
library;

import 'dart:io';

import 'package:flutter/material.dart' hide RelativeRect;
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
        setState(() => _status =
            errorWithDetail(e, 'Profile konnten nicht geladen werden'));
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
      TextEditingController(text: 'Bereich ${_rects.length}'),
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
        title: const Text('Profil speichern'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'Profilname (z. B. Ausweiskopie)',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Speichern'),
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
        setState(() => _status = 'Profil „$name" gespeichert.');
      }
    } catch (e) {
      setState(() =>
          _status = errorWithDetail(e, 'Profil konnte nicht gespeichert werden'));
    }
  }

  Future<void> _applyProfile(RedactionProfileRow profile) async {
    final List<RedactionRegion> regions;
    try {
      regions = ref.read(pdfStudioDaoProvider).regionsOf(profile);
    } catch (e) {
      setState(() => _status =
          errorWithDetail(e, 'Profil „${profile.name}" ist beschädigt'));
      return;
    }
    if (regions.isEmpty) {
      setState(() => _status = 'Profil „${profile.name}" hat keine Bereiche.');
      return;
    }
    final ok = await showConfirmDialog(
      context,
      title: 'Profil „${profile.name}" anwenden?',
      message: 'Die aktuellen Bereiche auf dieser Seite werden durch '
          'die ${regions.length} Bereich(e) des Profils ersetzt. '
          'Profile sind seitenunabhängig (relative Koordinaten): Auf '
          'Seiten mit anderem Format liegen die Bereiche relativ '
          'gleich, decken aber möglicherweise andere Inhalte ab — '
          'prüfe die Markierungen vor dem Schwärzen.',
      confirmLabel: 'Anwenden',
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
      title: 'Profil löschen?',
      message: 'Profil „${profile.name}" wirklich löschen?',
      confirmLabel: 'Löschen',
    );
    if (!ok) return;
    try {
      await ref.read(pdfStudioDaoProvider).deleteRedactionProfile(profile.id);
      await _loadProfiles();
    } catch (e) {
      if (mounted) {
        setState(() => _status =
            errorWithDetail(e, 'Profil konnte nicht gelöscht werden'));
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
      setState(() => _status = errorWithDetail(e, 'Prüfcheck fehlgeschlagen'));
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
      setState(() => _status = errorWithDetail(e, 'PDF konnte nicht gelesen werden'));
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
      setState(() => _status = errorWithDetail(e, 'Seite konnte nicht gerendert werden'));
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
      title: 'Wirklich schwärzen?',
      message: 'Die markierten Bereiche werden auf einer Rasterkopie der '
          'Seite dauerhaft als Pixel geschwärzt. Das Ergebnis ist ein neues '
          'PDF ohne Textlayer; das Original bleibt unverändert. '
          'Prüfe das Ergebnis vor dem Weitergeben.',
      confirmLabel: 'Schwärzen',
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
          ExportOutcome.saved => 'Geschwärztes PDF gespeichert.',
          ExportOutcome.shared => 'Geschwärztes PDF wurde geteilt.',
          ExportOutcome.cancelled =>
            'Ergebnis liegt im App-Ordner (Export abgebrochen).',
        };
      });
    } catch (e) {
      setState(() => _status = errorWithDetail(e, 'Schwärzung fehlgeschlagen'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rendered = _rendered;
    return Scaffold(
      appBar: AppBar(title: const Text('Echt schwärzen')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Warum Raster-Schwärzung?'),
              subtitle: Text(
                'Einfaches Übermalen lässt den Text im PDF zurück — er '
                'bleibt kopierbar. Hier wird die Seite als Bild gerendert '
                'und die Bereiche werden als Pixel ersetzt. Preis: Das '
                'Ergebnis ist ein Bild-PDF ohne Textlayer und nicht '
                'durchsuchbar. Das Original bleibt immer unverändert.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(_path == null
                ? 'PDF auswählen'
                : 'Andere PDF auswählen (${_path!.split('/').last})'),
          ),
          if (_path != null && _pageCount > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Seite:'),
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
                Text('${_rects.length} Bereich(e)'),
              ],
            ),
          ],
          if (rendered != null) ...[
            const SizedBox(height: 8),
            const Text(
              'Bereiche mit dem Finger oder der Maus aufziehen:',
            ),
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
                              labelText: 'Bezeichnung Bereich ${i + 1}',
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'x ${(_rects[i].left * 100).toStringAsFixed(0)} %, '
                            'y ${(_rects[i].top * 100).toStringAsFixed(0)} %, '
                            '${(_rects[i].width * 100).toStringAsFixed(0)} % × '
                            '${(_rects[i].height * 100).toStringAsFixed(0)} %',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Bereich entfernen',
                      onPressed: () => setState(() => _removeRectAt(i)),
                    ),
                  ],
                ),
              ),
            FilledButton.icon(
              onPressed: _busy || _rects.isEmpty ? null : _apply,
              icon: const Icon(Icons.format_color_fill),
              label: const Text('Schwärzen und als neues PDF exportieren'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy || _rects.isEmpty ? null : _saveProfile,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: const Text('Bereiche als Profil speichern'),
            ),
          ],
          if (_profiles.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Text(
              'Gespeicherte Profile',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Profile sind seitenunabhängig (relative Koordinaten). '
              'Anwenden ersetzt die Bereiche der aktuell gewählten '
              'Seite — immer erst nach Bestätigung.',
              style: TextStyle(fontSize: 12),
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
                      child: const Text('Anwenden'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Profil löschen',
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
              label: const Text('Schwärzung prüfen (Prüfcheck)'),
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
                const Expanded(
                  child: Text(
                    'Prüfcheck der Schwärzung',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (v.coveredTerms.isEmpty)
              const Text(
                'Unter den geschwärzten Bereichen lag kein lesbarer '
                'Text (z. B. Scan ohne Textlayer) — der Text-Check '
                'konnte keine Begriffe prüfen. Kontrolliere das '
                'Ergebnisbild selbst.',
              )
            else if (v.passed)
              const Text(
                'Alle abgedeckten Begriffe sind im Ergebnis nicht '
                'mehr auffindbar.',
              )
            else
              Text(
                'Warnung: Diese Begriffe wurden im Ergebnis noch '
                'gefunden: ${v.stillFoundTerms.join(', ')}',
              ),
            if (!v.resultHasTextLayer && v.coveredTerms.isNotEmpty) ...[
              const SizedBox(height: 4),
              const Text(
                'Das Ergebnis ist ein Rasterbild ohne Textlayer — '
                'Begriffe sind dort nicht durchsuchbar oder kopierbar.',
              ),
            ],
            if (v.coveredTerms.isNotEmpty) ...[
              const SizedBox(height: 8),
              const Text(
                'Im Original abgedeckte Begriffe:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(v.coveredTerms.join(', ')),
            ],
            if (v.partiallyCoveredTerms.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Nur teilweise abgedeckt — bitte im Ergebnisbild '
                'kontrollieren: ${v.partiallyCoveredTerms.join(', ')}',
              ),
            ],
            const SizedBox(height: 8),
            const Text(
              'Wichtig: Der Check prüft die Textebene. Was auf dem '
              'Bild selbst lesbar bliebe, kann er nicht sehen — '
              'gleiche die Begriffsliste oben mit dem Ergebnisbild '
              'ab, bevor du es weitergibst.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
