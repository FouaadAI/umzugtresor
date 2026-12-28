/// DOCX-Texteditor (v1.2, Spezifikation §10.8): Die Absätze des
/// Word-Dokuments werden als Textfelder angeboten. Speichern schreibt
/// geänderte Texte über die reine Logik in core/docs/docx_text.dart in
/// die Run-Struktur zurück (Validierung durch erneutes Parsen inklusive)
/// und ersetzt die Datei atomar samt Hash-/Größen-Aktualisierung (§7.3).
///
/// Ehrliche Grenze: Die Formatierung des ersten Runs eines Absatzes
/// bleibt erhalten; Tabellen und Bilder bleiben unverändert im Dokument,
/// sind aber nicht editierbar.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/database/database.dart';
import '../../../core/docs/docx_text.dart';
import '../../../core/utils/user_error.dart';

class DocxEditScreen extends ConsumerStatefulWidget {
  const DocxEditScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<DocxEditScreen> createState() => _DocxEditScreenState();
}

class _DocxEditScreenState extends ConsumerState<DocxEditScreen> {
  final List<TextEditingController> _controllers = [];
  List<String> _original = const [];
  VaultDocumentRow? _doc;
  List<int>? _originalBytes;
  String? _error;
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final service = ref.read(documentFileServiceProvider);
      final doc = await service.loadDocument(widget.id);
      final bytes = await service.readBytes(doc);
      final paragraphs = extractDocxParagraphs(bytes);
      setState(() {
        _doc = doc;
        _originalBytes = bytes;
        _original = paragraphs;
        _controllers
          ..clear()
          ..addAll(paragraphs.map((t) => TextEditingController(text: t)));
      });
    } on DocxTextException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = errorWithDetail(e, 'Dokument konnte nicht geladen werden'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final doc = _doc;
    final originalBytes = _originalBytes;
    if (doc == null || originalBytes == null) return;
    final replacements = <int, String>{};
    for (var i = 0; i < _controllers.length; i++) {
      if (_controllers[i].text != _original[i]) {
        replacements[i] = _controllers[i].text;
      }
    }
    if (replacements.isEmpty) {
      showMessage(context, 'Keine Änderungen.');
      return;
    }
    setState(() => _saving = true);
    try {
      final newBytes = replaceDocxParagraphs(originalBytes, replacements);
      await ref.read(documentFileServiceProvider).replaceBytes(doc, newBytes);
      if (mounted) {
        showMessage(context, 'Dokument gespeichert.');
        context.go('/vault/doc/${doc.id}/view');
      }
    } on DocxTextException catch (e) {
      if (mounted) {
        showMessage(context, 'Speichern fehlgeschlagen: ${e.message}');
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
        title: Text(_doc?.title ?? 'Word-Text bearbeiten'),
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
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Textebene des Word-Dokuments'),
            subtitle: Text(
              'Geänderter Text übernimmt die Formatierung des ersten '
              'Absatz-Abschnitts (Run). Tabellen und Bilder bleiben '
              'unverändert erhalten, sind aber nicht editierbar. Vor dem '
              'Speichern prüft die App das Ergebnis durch erneutes Lesen.',
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < _controllers.length; i++) ...[
          TextField(
            controller: _controllers[i],
            maxLines: null,
            decoration: InputDecoration(
              labelText: 'Absatz ${i + 1}',
              border: const OutlineInputBorder(),
              hintText: _original[i].isEmpty
                  ? 'Leerer Absatz — hier Text einfügen möglich'
                  : null,
            ),
          ),
          // Transparenz (§10.18): Bei langen Absätzen den Umfang
          // zeigen (kurze Absätze bleiben ohne Zusatzzeile).
          LiveTextStats(controller: _controllers[i], minChars: 120),
          const SizedBox(height: 12),
        ],
        FilledButton.icon(
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.save_outlined),
          label: Text(_saving ? 'Speichern …' : 'Speichern'),
        ),
      ],
    );
  }
}
