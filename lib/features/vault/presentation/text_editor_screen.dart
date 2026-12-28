/// Text-/Markdown-Editor (v1.2, Spezifikation §10.8): Datei als UTF-8
/// laden, mehrzeilig bearbeiten, atomar speichern — danach werden
/// SHA-256 und Dateigröße in der DB aktualisiert (§7.3). Dateien, die
/// kein gültiges UTF-8 sind, werden mit verständlichem Fehler abgelehnt
/// statt still beschädigt zu werden.
library;

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/utils/user_error.dart';

class TextEditorScreen extends ConsumerStatefulWidget {
  const TextEditorScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<TextEditorScreen> createState() => _TextEditorScreenState();
}

class _TextEditorScreenState extends ConsumerState<TextEditorScreen> {
  final _controller = TextEditingController();
  VaultDocumentRow? _doc;
  String? _error;
  bool _loading = true;
  bool _saving = false;
  String _original = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final bytes = await service.readBytes(doc);
      final text = utf8.decode(bytes);
      setState(() {
        _doc = doc;
        _original = text;
        _controller.text = text;
      });
    } on FormatException {
      setState(
        () => _error = context.l10n.docInvalidUtf8Edit,
      );
    } catch (e) {
      setState(() => _error = errorWithDetail(
          e, context.l10n.docFileLoadFailed,
          l10n: context.l10n));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final doc = _doc;
    if (doc == null) return;
    if (_controller.text == _original) {
      showMessage(context, context.l10n.docNoChanges);
      return;
    }
    setState(() => _saving = true);
    try {
      final bytes = utf8.encode(_controller.text);
      await ref.read(documentFileServiceProvider).replaceBytes(doc, bytes);
      if (mounted) {
        showMessage(context, context.l10n.docFileSaved);
        context.go('/vault/doc/${doc.id}/view');
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          context,
          operationFailedText(e, context.l10n.save, l10n: context.l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(_doc?.title ?? l10n.docEditText),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: l10n.save,
            onPressed: _saving || _doc == null ? null : _save,
          ),
        ],
      ),
      body: _buildBody(),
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
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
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
        // Transparenz (§10.18): Umfang der Datei live zeigen.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: LiveTextStats(controller: _controller),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.save_outlined),
              label: Text(_saving ? l10n.vaultSaving : l10n.save),
            ),
          ),
        ),
      ],
    );
  }
}
