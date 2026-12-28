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
        () => _error =
            'Die Datei ist keine gültige UTF-8-Textdatei und kann nicht '
            'bearbeitet werden.',
      );
    } catch (e) {
      setState(() => _error = errorWithDetail(e, 'Datei konnte nicht geladen werden'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final doc = _doc;
    if (doc == null) return;
    if (_controller.text == _original) {
      showMessage(context, 'Keine Änderungen.');
      return;
    }
    setState(() => _saving = true);
    try {
      final bytes = utf8.encode(_controller.text);
      await ref.read(documentFileServiceProvider).replaceBytes(doc, bytes);
      if (mounted) {
        showMessage(context, 'Datei gespeichert.');
        context.go('/vault/doc/${doc.id}/view');
      }
    } catch (e) {
      if (mounted) showMessage(context, operationFailedText(e, 'Speichern'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_doc?.title ?? 'Text bearbeiten'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined),
            tooltip: 'Speichern',
            onPressed: _saving || _doc == null ? null : _save,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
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
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Text des Dokuments',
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
              label: Text(_saving ? 'Speichern …' : 'Speichern'),
            ),
          ),
        ),
      ],
    );
  }
}
