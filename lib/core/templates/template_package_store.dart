/// Paket-Ablage der Vorlagen-Engine (Spezifikation §10.12): Gebündelte
/// Pakete liegen in assets/templates/ je Paket-ID, importierte im
/// lokalen App-Speicher (Verzeichnis je Paket-ID). Import erfolgt als
/// ZIP mit template.html, style.css und schema.json; jedes Paket wird
/// vor dem Speichern vollständig geladen und geprüft (Schema +
/// Sicherheitsgrenze) — ein abgelehntes Paket wird nie abgelegt.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import 'template_engine.dart';

/// Dateinamen eines Pakets.
const String templateHtmlFileName = 'template.html';
const String templateCssFileName = 'style.css';
const String templateSchemaFileName = 'schema.json';

/// Extrahiert die drei Paketdateien aus ZIP-Bytes (Dateien dürfen in
/// einem gemeinsamen Unterordner liegen). Wirft [FormatException] mit
/// Grund, wenn etwas fehlt oder das Archiv ungültig ist.
({String html, String css, String schemaJson}) extractPackageZip(
    Uint8List bytes) {
  final Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(bytes);
  } catch (e) {
    throw FormatException('Keine gültige ZIP-Datei: $e');
  }
  String? html;
  String? css;
  String? schemaJson;
  for (final file in archive.files) {
    if (!file.isFile) continue;
    final base = file.name.split('/').last.toLowerCase();
    final text = utf8.decode(file.content, allowMalformed: false);
    switch (base) {
      case templateHtmlFileName:
        html = text;
      case templateCssFileName:
        css = text;
      case templateSchemaFileName:
        schemaJson = text;
    }
  }
  final missing = <String>[
    if (html == null) templateHtmlFileName,
    if (css == null) templateCssFileName,
    if (schemaJson == null) templateSchemaFileName,
  ];
  if (missing.isNotEmpty) {
    throw FormatException(
        'Im ZIP fehlen: ${missing.join(', ')}. Ein Vorlagen-Paket braucht alle drei Dateien.');
  }
  return (html: html!, css: css!, schemaJson: schemaJson!);
}

/// Lädt und prüft ein Paket aus Dateiinhalten (wirft bei Schema- oder
/// Sicherheitsfehlern — Aufrufer zeigt den Grund an).
TemplatePackage loadPackageFromFiles({
  required String html,
  required String css,
  required String schemaJson,
  required String source,
}) {
  return TemplatePackage.load(
    html: html,
    css: css,
    schemaJson: schemaJson,
    source: source,
  );
}

/// Verzeichnis-basierte Ablage importierter Pakete.
class ImportedTemplateStore {
  ImportedTemplateStore(this.root);

  /// Wurzelverzeichnis (z. B. AppDocs/html_templates).
  final Directory root;

  Directory _dirFor(String id) => Directory('${root.path}/$id');

  /// Speichert ein geprüftes Paket (Inhalte werden unverändert
  /// abgelegt; die Prüfung passiert in [loadPackageFromFiles] davor).
  Future<void> savePackage(
    String id, {
    required String html,
    required String css,
    required String schemaJson,
  }) async {
    final dir = _dirFor(id);
    await dir.create(recursive: true);
    await File('${dir.path}/$templateHtmlFileName').writeAsString(html);
    await File('${dir.path}/$templateCssFileName').writeAsString(css);
    await File('${dir.path}/$templateSchemaFileName').writeAsString(schemaJson);
  }

  /// Lädt ein importiertes Paket; null, wenn es nicht (mehr) existiert.
  /// Wirft, wenn die abgelegten Dateien die Prüfung nicht bestehen.
  Future<TemplatePackage?> loadPackage(String id) async {
    final dir = _dirFor(id);
    final htmlFile = File('${dir.path}/$templateHtmlFileName');
    if (!await htmlFile.exists()) return null;
    return loadPackageFromFiles(
      html: await htmlFile.readAsString(),
      css: await File('${dir.path}/$templateCssFileName').readAsString(),
      schemaJson:
          await File('${dir.path}/$templateSchemaFileName').readAsString(),
      source: 'import',
    );
  }

  /// Alle importierten Paket-IDs (Verzeichnisse mit template.html).
  Future<List<String>> listPackageIds() async {
    if (!await root.exists()) return const [];
    final ids = <String>[];
    await for (final entity in root.list()) {
      if (entity is Directory) {
        if (await File('${entity.path}/$templateHtmlFileName').exists()) {
          ids.add(entity.uri.pathSegments
              .where((s) => s.isNotEmpty)
              .last);
        }
      }
    }
    ids.sort();
    return ids;
  }

  Future<void> deletePackage(String id) async {
    final dir = _dirFor(id);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
}
