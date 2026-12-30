/// Text-/Markdown-Editor des Dokument- & Tabellen-Pakets
/// (Spezifikation §10.21): Lädt die Datei über den [TextCodec] —
/// die erkannte Kodierung (UTF-8/UTF-16/Latin-1) und die Zeilenenden
/// bleiben beim Speichern erhalten, statt wie bisher still auf UTF-8
/// zu wechseln. Mit Suche/Ersetzen, Undo/Redo, Markdown-Vorschau
/// (strikt offline wie im Viewer) und — bei extern geöffneten
/// Dokumenten mit Schreib-Grant — „Im Original speichern".
library;

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/document_format.dart';
import '../../../core/docs/text_codec.dart';
import '../../../core/utils/user_error.dart';
import '../application/document_edit_service.dart';

class ExternalTextEditorScreen extends ConsumerStatefulWidget {
  const ExternalTextEditorScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ExternalTextEditorScreen> createState() =>
      _ExternalTextEditorScreenState();
}

class _ExternalTextEditorScreenState
    extends ConsumerState<ExternalTextEditorScreen> {
  final _controller = TextEditingController();
  final _undoController = UndoHistoryController();
  final _findController = TextEditingController();
  final _replaceController = TextEditingController();

  VaultDocumentRow? _doc;
  ExternalDocumentRow? _external;
  DecodedText? _decoded;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  bool _showFind = false;
  bool _showPreview = false;
  int _matchCount = 0;
  int _matchIndex = -1;

  bool get _isMarkdown {
    final doc = _doc;
    if (doc == null) return false;
    final ext = doc.filePath?.split('.').last.toLowerCase() ?? '';
    return doc.mimeType == 'text/markdown' || ext == 'md' || ext == 'markdown';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    _undoController.dispose();
    _findController.dispose();
    _replaceController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final bytes = await service.readBytes(doc);
      if (bytes.length > DocumentOpenLimits.maxEditableTextBytes) {
        setState(() => _error = context.l10n.extDocTooLargeForEditor);
        return;
      }
      final decoded = TextCodec.decode(bytes);
      final external =
          await ref.read(externalDocumentDaoProvider).byDocumentId(doc.id);
      setState(() {
        _doc = doc;
        _external = external;
        _decoded = decoded;
        _controller.text = decoded.text;
      });
    } on TextCodecException catch (e) {
      setState(
        () => _error = errorWithDetail(
          e,
          context.l10n.docFileLoadFailed,
          l10n: context.l10n,
        ),
      );
    } catch (e) {
      setState(
        () => _error = errorWithDetail(
          e,
          context.l10n.docFileLoadFailed,
          l10n: context.l10n,
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<int> _currentBytes() {
    final decoded = _decoded!;
    return TextCodec.encode(decoded, _controller.text);
  }

  Future<void> _save({required bool toOriginal}) async {
    final doc = _doc;
    if (doc == null || _decoded == null) return;
    setState(() => _saving = true);
    final l10n = context.l10n;
    try {
      final bytes = _currentBytes();
      final service = ref.read(documentEditServiceProvider);
      if (toOriginal) {
        final result = await service.saveToOriginal(doc, bytes);
        if (mounted) {
          showMessage(
            context,
            switch (result) {
              SaveBackResult.saved => l10n.extDocSavedToOriginal,
              SaveBackResult.noGrant => l10n.extDocSaveBackNoGrant,
              SaveBackResult.failed => l10n.extDocSaveBackFailed,
            },
          );
        }
      } else {
        await service.saveToVault(doc, bytes, plainText: _controller.text);
        if (mounted) showMessage(context, l10n.docFileSaved);
      }
      if (mounted) {
        final external =
            await ref.read(externalDocumentDaoProvider).byDocumentId(doc.id);
        setState(() => _external = external);
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, l10n.save, l10n: l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ------------------------------------------------------------ Suche
  List<int> _matchStarts() {
    final query = _findController.text;
    if (query.isEmpty) return const [];
    final text = _controller.text;
    final starts = <int>[];
    var from = 0;
    while (true) {
      final index = text.indexOf(query, from);
      if (index < 0) break;
      starts.add(index);
      from = index + query.length;
    }
    return starts;
  }

  void _refreshMatches({bool jumpToFirst = false}) {
    final starts = _matchStarts();
    setState(() {
      _matchCount = starts.length;
      _matchIndex = starts.isEmpty ? -1 : (jumpToFirst ? 0 : _matchIndex);
      if (_matchIndex >= starts.length) {
        _matchIndex = starts.isEmpty ? -1 : 0;
      }
    });
    if (starts.isNotEmpty && _matchIndex >= 0) {
      _selectMatch(starts[_matchIndex]);
    }
  }

  void _selectMatch(int start) {
    final length = _findController.text.length;
    _controller.selection = TextSelection(
      baseOffset: start,
      extentOffset: start + length,
    );
  }

  void _findNext({required bool forward}) {
    final starts = _matchStarts();
    if (starts.isEmpty) {
      _refreshMatches();
      return;
    }
    var next = _matchIndex;
    next = forward
        ? (next + 1) % starts.length
        : (next - 1 + starts.length) % starts.length;
    setState(() {
      _matchCount = starts.length;
      _matchIndex = next;
    });
    _selectMatch(starts[next]);
  }

  void _replaceOne() {
    final query = _findController.text;
    if (query.isEmpty) return;
    final selection = _controller.selection;
    final text = _controller.text;
    if (selection.isValid &&
        selection.start >= 0 &&
        selection.end <= text.length &&
        text.substring(selection.start, selection.end) == query) {
      final replacement = _replaceController.text;
      final updated = text.replaceRange(
        selection.start,
        selection.end,
        replacement,
      );
      _controller.value = TextEditingValue(
        text: updated,
        selection: TextSelection.collapsed(
          offset: selection.start + replacement.length,
        ),
      );
    }
    _refreshMatches(jumpToFirst: true);
  }

  void _replaceAll() {
    final query = _findController.text;
    if (query.isEmpty) return;
    final count = _matchStarts().length;
    if (count == 0) {
      _refreshMatches();
      return;
    }
    final updated = _controller.text.replaceAll(
      query,
      _replaceController.text,
    );
    _controller.value = TextEditingValue(
      text: updated,
      selection: const TextSelection.collapsed(offset: 0),
    );
    _refreshMatches();
    showMessage(context, context.l10n.docReplacedCount(count));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = _doc;
    final decoded = _decoded;
    return Scaffold(
      appBar: AppBar(
        title: Text(doc?.title ?? l10n.docEditText),
        actions: [
          ValueListenableBuilder<UndoHistoryValue>(
            valueListenable: _undoController,
            builder: (context, value, child) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.undo),
                  tooltip: l10n.extDocUndo,
                  onPressed: value.canUndo ? _undoController.undo : null,
                ),
                IconButton(
                  icon: const Icon(Icons.redo),
                  tooltip: l10n.extDocRedo,
                  onPressed: value.canRedo ? _undoController.redo : null,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: l10n.docFind,
            onPressed: doc == null
                ? null
                : () => setState(() => _showFind = !_showFind),
          ),
          if (_isMarkdown)
            IconButton(
              icon: Icon(
                _showPreview ? Icons.edit_outlined : Icons.preview_outlined,
              ),
              tooltip: _showPreview ? l10n.docEditRaw : l10n.docPreview,
              onPressed: () => setState(() => _showPreview = !_showPreview),
            ),
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: l10n.save,
            onPressed: _saving || doc == null ? null : () => _save(toOriginal: false),
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: doc == null || decoded == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.extDocEncodingInfo(
                        TextCodec.encodingLabel(decoded.encoding),
                        decoded.lineEnding == '\r\n' ? 'CRLF' : 'LF',
                        _external?.currentVersion ?? 1,
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed:
                                _saving ? null : () => _save(toOriginal: false),
                            icon: const Icon(Icons.save_outlined),
                            label: Text(_saving ? l10n.vaultSaving : l10n.save),
                          ),
                        ),
                        if (_external?.canWriteBack == true) ...[
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _saving
                                  ? null
                                  : () => _save(toOriginal: true),
                              icon: const Icon(Icons.upload_file_outlined),
                              label: Text(l10n.extDocSaveToOriginal),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildBody() {
    final l10n = context.l10n;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(_error!, textAlign: TextAlign.center),
        ),
      );
    }
    if (_showPreview && _isMarkdown) {
      // Vorschau strikt offline wie im Viewer (§10.8): Links werden
      // nicht geöffnet, Netz-Bilder nicht geladen.
      return Markdown(
        data: _controller.text,
        padding: const EdgeInsets.all(16),
        onTapLink: (linkText, href, title) {
          showMessage(context, l10n.docLinksNotOpened);
        },
        imageBuilder: (uri, title, alt) => Card(
          child: ListTile(
            leading: const Icon(Icons.image_not_supported_outlined),
            title: Text(
              alt == null || alt.isEmpty ? l10n.docImageFallbackTitle : alt,
            ),
            subtitle: Text(l10n.docImageNotLoaded),
          ),
        ),
      );
    }
    return Column(
      children: [
        if (_showFind) _buildFindBar(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              undoController: _undoController,
              expands: true,
              maxLines: null,
              minLines: null,
              textAlignVertical: TextAlignVertical.top,
              style: const TextStyle(fontFamily: 'monospace'),
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: l10n.docTextHint,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: LiveTextStats(controller: _controller),
          ),
        ),
      ],
    );
  }

  Widget _buildFindBar() {
    final l10n = context.l10n;
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _findController,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.docFindHint,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => _refreshMatches(),
                    onSubmitted: (_) => _refreshMatches(jumpToFirst: true),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _findController.text.isEmpty
                      ? ''
                      : (_matchCount == 0
                          ? l10n.docNoMatches
                          : '${_matchIndex + 1}/$_matchCount'),
                ),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_up),
                  tooltip: l10n.docFindPrevious,
                  onPressed: () => _findNext(forward: false),
                ),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_down),
                  tooltip: l10n.docFindNext,
                  onPressed: () => _findNext(forward: true),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _replaceController,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.docReplaceHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _replaceOne,
                  child: Text(l10n.docReplace),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _replaceAll,
                  child: Text(l10n.docReplaceAll),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
