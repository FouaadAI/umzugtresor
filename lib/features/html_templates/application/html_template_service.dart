/// Anwendungs-Service der HTML-Vorlagen-Engine (Spezifikation §10.12):
/// lädt gebündelte und importierte Pakete, verwaltet Entwürfe in
/// `template_documents` (data_json trägt Werte + Block-Snapshot) und
/// pflegt den FTS5-Index. Alles lokal — der einzige „Netz"-Anteil der
/// App bleibt die Update-Prüfung (§13); die Engine lädt nichts nach.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

import '../../../core/database/daos/search_dao.dart';
import '../../../core/database/daos/template_dao.dart';
import '../../../core/database/database.dart';
import '../../../core/templates/block_model.dart';
import '../../../core/templates/template_engine.dart';
import '../../../core/templates/template_package_store.dart';

import '../../../core/utils/money.dart';
import '../../../core/utils/user_error.dart';

/// IDs der gebündelten Vorlagen-Pakete (§10.12): die fünf
/// Pflicht-Vorlagen plus die Kopfband-Variante des Lebenslaufs (§10.13).
const List<String> bundledTemplatePackageIds = [
  'uebergabe_protokoll',
  'umzug_inventar_checkliste',
  'lebenslauf_cv',
  'lebenslauf_cv_kopfband',
  'kuendigungsschreiben',
  'wohnungsbewerbung',
];

/// template_id-Präfix für Engine-Entwürfe in template_documents —
/// unterscheidet sie von den klassischen Vorlagen (§10.10).
const String htmlTemplateIdPrefix = 'html:';

/// design_id für Engine-Entwürfe (das „Design" ist das Paket-CSS).
const String htmlTemplateDesignId = 'html_engine';

/// FTS-Entitätstyp für Engine-Entwürfe.
const String htmlTemplateEntityType = 'template_doc';

/// Pakete, bei denen die UI einen ehrlichen Formulierungshilfe-Hinweis
/// zeigt (keine Rechtsberatung, keine Rechtsversprechen).
const Set<String> legalHintPackageIds = {
  'kuendigungsschreiben',
  'wohnungsbewerbung',
};

/// Ein bearbeitbarer Entwurf der HTML-Engine.
class HtmlTemplateDraft {
  HtmlTemplateDraft({
    this.docId,
    required this.packageId,
    required this.title,
    required this.values,
    this.blocks,
    this.blackAndWhite = false,
    this.vaultDocumentId,
  });

  /// ID in template_documents (null = noch nicht gespeichert).
  String? docId;
  final String packageId;
  String title;
  Map<String, Object?> values;

  /// Block-Snapshot aus dem Direkt-Modus; null = aus Werten rendern.
  List<TemplateBlock>? blocks;
  bool blackAndWhite;
  String? vaultDocumentId;

  Map<String, Object?> toDataJson() => {
        'engine': 'html',
        'packageId': packageId,
        'values': values,
        if (blocks != null) 'blocks': blocksToJson(blocks!),
        'renderMode': blackAndWhite ? 'bw' : 'color',
      };

  String encodeDataJson() => jsonEncode(toDataJson());

  /// Liest einen Entwurf aus einer template_documents-Zeile; null, wenn
  /// die Zeile kein Engine-Entwurf ist.
  static HtmlTemplateDraft? fromRow(TemplateDocumentRow row) {
    if (!row.templateId.startsWith(htmlTemplateIdPrefix)) return null;
    final Object? decoded;
    try {
      decoded = jsonDecode(row.dataJson);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, dynamic>) return null;
    final values = <String, Object?>{};
    final rawValues = decoded['values'];
    if (rawValues is Map<String, dynamic>) {
      rawValues.forEach((k, v) {
        if (v is List) {
          values[k] = v
              .whereType<Map>()
              .map((rowMap) => rowMap.map(
                  (rk, rv) => MapEntry(rk.toString(), rv?.toString() ?? '')))
              .toList();
        } else if (v is bool || v is String) {
          values[k] = v;
        } else if (v != null) {
          values[k] = v.toString();
        }
      });
    }
    return HtmlTemplateDraft(
      docId: row.id,
      packageId: row.templateId.substring(htmlTemplateIdPrefix.length),
      title: row.title,
      values: values,
      blocks:
          decoded['blocks'] != null ? blocksFromJson(decoded['blocks']) : null,
      blackAndWhite: decoded['renderMode'] == 'bw',
      vaultDocumentId: row.vaultDocumentId,
    );
  }

  /// Klartext für den FTS5-Index: Titel + Feldwerte + Blocktexte.
  String plainTextForIndex(TemplatePackage package) {
    final parts = <String>[title];
    for (final field in package.schema.fields) {
      final v = values[field.key];
      if (v is String && v.trim().isNotEmpty) parts.add(v);
      if (v is List) {
        for (final row in v) {
          if (row is Map) parts.add(row.values.join(' '));
        }
      }
    }
    if (blocks != null) parts.add(blocksToPlainText(blocks!));
    return parts.join('\n');
  }
}

class HtmlTemplateService {
  HtmlTemplateService({Future<String> Function(String path)? assetReader})
      : _assetReader = assetReader ?? rootBundle.loadString;

  final Future<String> Function(String path) _assetReader;
  ImportedTemplateStore? _store;

  Future<ImportedTemplateStore> _importStore() async {
    if (_store != null) return _store!;
    final docs = await getApplicationDocumentsDirectory();
    return _store =
        ImportedTemplateStore(Directory('${docs.path}/html_templates'));
  }

  /// Lädt ein gebündeltes Paket aus den Assets.
  Future<TemplatePackage> loadBundled(String id) async {
    final base = 'assets/templates/$id';
    return loadPackageFromFiles(
      html: await _assetReader('$base/$templateHtmlFileName'),
      css: await _assetReader('$base/$templateCssFileName'),
      schemaJson: await _assetReader('$base/$templateSchemaFileName'),
      source: 'asset',
    );
  }

  /// Lädt ein Paket — gebündelt zuerst, sonst aus dem Import-Speicher.
  Future<TemplatePackage?> loadPackage(String id) async {
    if (bundledTemplatePackageIds.contains(id)) return loadBundled(id);
    return (await _importStore()).loadPackage(id);
  }

  /// Alle verfügbaren Pakete: gebündelte plus importierte. Fehlerhafte
  /// Importe werden mit ihrem Grund gemeldet statt still verschluckt.
  Future<({List<TemplatePackage> packages, List<String> importErrors})>
      listPackages() async {
    final packages = <TemplatePackage>[];
    for (final id in bundledTemplatePackageIds) {
      packages.add(await loadBundled(id));
    }
    final errors = <String>[];
    final store = await _importStore();
    for (final id in await store.listPackageIds()) {
      try {
        final pkg = await store.loadPackage(id);
        if (pkg != null) packages.add(pkg);
      } catch (e) {
        errors.add('Importierte Vorlage "$id" wurde abgelehnt: ${userErrorText(e)}');
      }
    }
    return (packages: packages, importErrors: errors);
  }

  /// Importiert ein Paket aus ZIP-Bytes: erst vollständig prüfen
  /// (Schema + Sicherheitsgrenze), dann ablegen. Wirft mit Grund.
  Future<TemplatePackage> importPackageZip(Uint8List bytes) async {
    final files = extractPackageZip(bytes);
    final package = loadPackageFromFiles(
      html: files.html,
      css: files.css,
      schemaJson: files.schemaJson,
      source: 'import',
    );
    if (bundledTemplatePackageIds.contains(package.id)) {
      throw FormatException(
          'Die ID "${package.id}" ist bereits eine gebündelte Vorlage und kann nicht überschrieben werden.');
    }
    await (await _importStore()).savePackage(
      package.id,
      html: files.html,
      css: files.css,
      schemaJson: files.schemaJson,
    );
    return package;
  }

  Future<void> deleteImportedPackage(String id) async {
    await (await _importStore()).deletePackage(id);
  }

  // ------------------------------------------------------------ Entwürfe

  /// Speichert einen Entwurf (anlegen oder aktualisieren) und pflegt
  /// den FTS5-Index mit dem extrahierten Klartext.
  Future<HtmlTemplateDraft> saveDraft(
    TemplateDao dao,
    SearchDao searchDao,
    TemplatePackage package,
    HtmlTemplateDraft draft,
  ) async {
    if (draft.docId == null) {
      final row = await dao.createDocument(
        templateId: '$htmlTemplateIdPrefix${draft.packageId}',
        designId: htmlTemplateDesignId,
        title: draft.title,
        dataJson: draft.encodeDataJson(),
      );
      draft.docId = row.id;
    } else {
      final existing = await dao.getDocument(draft.docId!);
      if (existing == null) {
        throw StateError('Der Entwurf existiert nicht mehr.');
      }
      await dao.updateDocument(existing.copyWith(
        title: draft.title,
        dataJson: draft.encodeDataJson(),
      ));
    }
    await searchDao.indexEntity(
      entityType: htmlTemplateEntityType,
      entityId: draft.docId!,
      title: draft.title,
      body: draft.plainTextForIndex(package),
    );
    return draft;
  }

  Future<void> deleteDraft(
      TemplateDao dao, SearchDao searchDao, String docId) async {
    await dao.deleteDocument(docId);
    await searchDao.removeEntity(
        entityType: htmlTemplateEntityType, entityId: docId);
  }
}

// ---------------------------------------------------------------------------
// Prefill: Modul-Daten in Engine-Werte übersetzen (rein, testbar)
// ---------------------------------------------------------------------------

String _isoDate(int millis) {
  final d = DateTime.fromMillisecondsSinceEpoch(millis);
  return '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}

String roomConditionLabel(String condition) => switch (condition) {
      'ok' => 'In Ordnung',
      'defect' => 'Mangel',
      _ => 'Nicht geprüft',
    };

/// Werte für `uebergabe_protokoll` aus einer Übergabe (Modul Übergabe).
Map<String, Object?> handoverTemplateValues({
  required HandoverRow handover,
  required List<HandoverRoomRow> rooms,
  required Map<String, List<HandoverDefectRow>> defectsByRoomId,
  required List<MeterReadingRow> meters,
  required List<KeyInventoryRow> keys,
}) {
  return {
    'art': handover.type == 'move_out' ? 'Auszug' : 'Einzug',
    'objekt_adresse': handover.propertyAddress,
    'uebergabedatum': _isoDate(handover.handoverDate),
    'mieter_name': handover.tenantName,
    'vermieter_name': handover.landlordName,
    'raeume': [
      for (final room in rooms)
        {
          'raum': room.name,
          'zustand': roomConditionLabel(room.condition),
          'anmerkungen': [
            if (room.notes.trim().isNotEmpty) room.notes.trim(),
            for (final d in defectsByRoomId[room.id] ?? const [])
              '${d.title}${d.description.trim().isEmpty ? '' : ': ${d.description.trim()}'}',
          ].join('\n'),
        },
    ],
    'zaehler': [
      for (final m in meters)
        {
          'art': m.type,
          'nummer': m.meterNumber,
          'stand': m.currentValue == m.currentValue.roundToDouble()
              ? m.currentValue.toStringAsFixed(0)
              : m.currentValue.toString(),
          'einheit': m.unit,
        },
    ],
    'schluessel': [
      for (final k in keys)
        {
          'bezeichnung':
              k.label.trim().isEmpty ? k.keyType : '${k.keyType} — ${k.label}',
          'anzahl': '${k.quantity}',
        },
    ],
    'notizen': handover.notes,
    'unterschrift_mieter': '',
    'unterschrift_vermieter': '',
  };
}

/// Werte für `umzug_inventar_checkliste` aus einem Umzug (Modul Umzug):
/// Kartons mit Gegenständen und Schätzwerten plus Checkliste mit
/// Fristen (Fälligkeitsdatum aus Ziel-Datum + Offset, wie im Modul).
Map<String, Object?> moveTemplateValues({
  required MoveRow move,
  required List<BoxRow> boxes,
  required Map<String, List<BoxItemRow>> itemsByBoxId,
  required List<ChecklistItemRow> checklist,
}) {
  String boxValue(BoxRow box) {
    final items = itemsByBoxId[box.id] ?? const [];
    final cents = items.fold<int>(
        0, (sum, i) => sum + (i.estimatedValueCents ?? 0) * i.quantity);
    return cents > 0 ? formatCentsDe(cents) : '';
  }

  String boxContent(BoxRow box) {
    final items = itemsByBoxId[box.id] ?? const [];
    if (items.isEmpty) return box.label;
    final names = items
        .map((i) => i.quantity > 1 ? '${i.name} (${i.quantity}×)' : i.name)
        .join(', ');
    return box.label.trim().isEmpty ? names : '${box.label}: $names';
  }

  return {
    'umzugstitel': move.title,
    'von_adresse': move.oldAddress,
    'nach_adresse': move.newAddress,
    'umzugsdatum': move.targetDate != null ? _isoDate(move.targetDate!) : '',
    'kartons': [
      for (final box in boxes)
        {
          'nr': '${box.boxNumber}',
          'bezeichnung': boxContent(box),
          'raum': box.room,
          'wert': boxValue(box),
        },
    ],
    'aufgaben': [
      for (final item in checklist)
        {
          'aufgabe': item.title,
          'frist': item.dueDateOverride != null
              ? _isoDate(item.dueDateOverride!)
              : (move.targetDate != null
                  ? _isoDate(move.targetDate! +
                      item.daysOffset * Duration.millisecondsPerDay)
                  : ''),
          'status': item.isDone ? 'Erledigt' : 'Offen',
        },
    ],
    'bemerkungen': '',
  };
}
