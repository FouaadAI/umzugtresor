/// Adapter zwischen dem `.utdoc`-Modell und dem Delta des Editors
/// (Paket F). Dies ist — neben dem Editor-Screen — die einzige Stelle
/// der App, die flutter_quill kennt; die übrige App spricht
/// ausschließlich über [RichDocument] und die Editor-Ports.
///
/// Übersetzungen:
/// - Modell → Quill: Die Modell-Delta-Sicht (ein Op je Absatz,
///   Attribute gemischt) wird in die Editor-Schreibweise zerlegt
///   (Lauf-Ops mit Inline-Attributen, Umbruch-Op mit Block-
///   Attributen). Custom-Embeds (`utdocTable` / `utdocImage`) reisen
///   im Editor-Delta als JSON-String (Konvention von
///   `CustomBlockEmbed`), im Modell als Map.
/// - Quill → Modell: Umkehrung; Embed-Strings werden wieder zu Maps.
///   Fremde Embeds (z. B. das Standard-Bild-Embed des Editors) lehnt
///   das Modell mit [FormatException] ab — der Editor bietet sie
///   nicht an.
library;

import 'dart:convert';

import 'package:flutter_quill/quill_delta.dart';

import '../contracts/editor/rich_document.dart';

/// Embed-Typ der eigenen Tabellen im Editor-Delta.
const String kUtdocTableEmbedType = 'utdocTable';

/// Embed-Typ der eigenen Bilder im Editor-Delta.
const String kUtdocImageEmbedType = 'utdocImage';

/// Baut das Editor-Delta eines Dokuments.
Delta richDocumentToQuillDelta(RichDocument document) {
  final ops = <Map<String, dynamic>>[];
  for (final op in document.toDelta()) {
    final insert = op['insert'];
    final rawAttributes = op['attributes'];
    final attributes = rawAttributes is Map
        ? rawAttributes.map((k, v) => MapEntry(k.toString(), v))
        : const <String, dynamic>{};
    if (insert is String) {
      final inline = inlineAttributesOf(attributes);
      final block = blockAttributesOf(attributes);
      final segments = insert.split('\n');
      for (var i = 0; i < segments.length; i++) {
        if (i > 0) {
          ops.add({
            'insert': '\n',
            if (block.isNotEmpty) 'attributes': block,
          });
        }
        final segment = segments[i];
        if (segment.isNotEmpty) {
          ops.add({
            'insert': segment,
            if (inline.isNotEmpty) 'attributes': inline,
          });
        }
      }
    } else if (insert is Map) {
      final key = insert.keys.single.toString();
      ops.add({
        'insert': {key: jsonEncode(insert[key])},
      });
    }
  }
  if (ops.isEmpty) {
    ops.add(const {'insert': '\n'});
  }
  return Delta.fromJson(ops);
}

/// Liest ein Dokument aus einem Editor-Delta.
RichDocument quillDeltaToRichDocument(Delta delta, {required String title}) {
  final ops = <Map<String, dynamic>>[];
  for (final raw in delta.toJson()) {
    final op = Map<String, dynamic>.from(raw as Map);
    final insert = op['insert'];
    if (insert is Map) {
      op['insert'] = _normalizeEmbed(Map<String, dynamic>.from(insert));
    }
    ops.add(op);
  }
  return RichDocument.fromDelta(ops, title: title);
}

/// Custom-Embed-Werte kommen aus dem Editor als JSON-Strings; das
/// Modell erwartet Maps. Die `custom`-Hüllform des Editors wird
/// ebenfalls aufgelöst.
Map<String, dynamic> _normalizeEmbed(Map<String, dynamic> insert) {
  if (insert.length == 1 && insert.containsKey('custom')) {
    final raw = insert['custom'];
    if (raw is String) {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return _normalizeEmbed(Map<String, dynamic>.from(decoded));
      }
    }
  }
  final normalized = <String, dynamic>{};
  insert.forEach((key, value) {
    if (value is String &&
        (key == kUtdocTableEmbedType || key == kUtdocImageEmbedType)) {
      final decoded = jsonDecode(value);
      normalized[key] = decoded is Map
          ? Map<String, dynamic>.from(decoded)
          : value;
    } else {
      normalized[key] = value;
    }
  });
  return normalized;
}

/// Serialisiert einen [TableBlock] in die Embed-Daten des Editors
/// (JSON-String der Zeilen-Struktur).
String tableBlockToEmbedData(TableBlock table) {
  final op = table.toDeltaOp();
  final insert = op['insert'] as Map;
  return jsonEncode(insert[kUtdocTableEmbedType]);
}

/// Liest einen [TableBlock] aus den Embed-Daten des Editors.
TableBlock tableBlockFromEmbedData(String data) {
  final decoded = jsonDecode(data);
  if (decoded is! Map) {
    throw const FormatException('Tabellen-Embed ohne Zeilen-Struktur.');
  }
  return TableBlock.fromJson(Map<String, dynamic>.from(decoded));
}

/// Serialisiert einen [ImageBlock] in die Embed-Daten des Editors.
String imageBlockToEmbedData(ImageBlock block) {
  final op = block.toDeltaOp();
  final insert = op['insert'] as Map;
  return jsonEncode(insert[kUtdocImageEmbedType]);
}

/// Liest einen [ImageBlock] aus den Embed-Daten des Editors.
ImageBlock imageBlockFromEmbedData(String data) {
  final decoded = jsonDecode(data);
  if (decoded is! Map) {
    throw const FormatException('Bild-Embed ohne Pfad-Struktur.');
  }
  return ImageBlock.fromJson(Map<String, dynamic>.from(decoded));
}
