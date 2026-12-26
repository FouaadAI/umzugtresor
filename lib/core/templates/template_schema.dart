/// JSON-Schema einer HTML-Vorlage (Spezifikation §10.12): beschreibt die
/// Formularfelder, aus denen der Formular-Modus seine Eingaben dynamisch
/// erzeugt, und validiert Werte vor dem Rendern. Reines Dart (kein
/// Flutter-Import), damit Schema-Parsing und -Validierung vollständig
/// unit-testbar sind.
///
/// Format (schema.json eines Vorlagen-Pakets):
/// {
///   "id": "uebergabe_protokoll",
///   "title": "Übergabeprotokoll",
///   "version": 1,
///   "fields": [
///     {"key": "adresse", "label": "Objektadresse", "type": "text",
///      "required": true, "hint": "..."},
///     {"key": "datum", "label": "Datum", "type": "date"},
///     {"key": "zaehler", "label": "Zählerstand", "type": "number",
///      "unit": "kWh"},
///     {"key": "art", "label": "Art", "type": "select",
///      "options": ["Einzug", "Auszug"]},
///     {"key": "raeume", "label": "Räume", "type": "table",
///      "columns": [
///        {"key": "raum", "label": "Raum"},
///        {"key": "zustand", "label": "Zustand"}
///      ]},
///     {"key": "mieter_signatur", "label": "Unterschrift Mieter",
///      "type": "signature"}
///   ]
/// }
library;

import 'dart:convert';

/// Feldtypen des Formular-Modus (§10.12). `counter` ist ein Zahlenfeld
/// mit Schrittweite/Einheit (Zählerstände), `signature` verweist auf eine
/// gespeicherte Signatur der App (Referenz, kein Bild im JSON).
enum TemplateFieldType {
  text,
  multiline,
  date,
  number,
  counter,
  select,
  boolean,
  table,
  signature,
}

TemplateFieldType? templateFieldTypeFromName(String name) {
  for (final t in TemplateFieldType.values) {
    if (t.name == name) return t;
  }
  return null;
}

/// Eine Spalte eines Tabellenfelds.
class TemplateColumnDef {
  const TemplateColumnDef({required this.key, required this.label});

  final String key;
  final String label;
}

/// Ein Formularfeld aus schema.json.
class TemplateFieldDef {
  const TemplateFieldDef({
    required this.key,
    required this.label,
    required this.type,
    this.required = false,
    this.hint,
    this.unit,
    this.options = const [],
    this.columns = const [],
    this.defaultValue,
    this.min,
    this.max,
  });

  final String key;
  final String label;
  final TemplateFieldType type;
  final bool required;
  final String? hint;

  /// Einheit bei Zahlen-/Zählerfeldern (Anzeige, z. B. „kWh", „m³").
  final String? unit;

  /// Auswahloptionen bei [TemplateFieldType.select].
  final List<String> options;

  /// Spalten bei [TemplateFieldType.table].
  final List<TemplateColumnDef> columns;

  /// Optionaler Vorbelegungswert aus dem Schema (String oder bool).
  final Object? defaultValue;

  /// Optionale Grenzen für Zahlen-/Zählerfelder (aus „min"/„max" im
  /// Schema). Werden in der Werteprüfung und an den Steppern des
  /// Formulars durchgesetzt; ohne Angabe gibt es keine Grenze.
  final double? min;
  final double? max;

  TemplateColumnDef? columnByKey(String key) {
    for (final c in columns) {
      if (c.key == key) return c;
    }
    return null;
  }
}

/// Geparstes, validiertes Schema eines Vorlagen-Pakets.
class TemplateSchema {
  const TemplateSchema({
    required this.id,
    required this.title,
    required this.version,
    required this.fields,
    this.description = '',
    this.category = '',
  });

  final String id;
  final String title;
  final int version;
  final String description;
  final String category;
  final List<TemplateFieldDef> fields;

  TemplateFieldDef? fieldByKey(String key) {
    for (final f in fields) {
      if (f.key == key) return f;
    }
    return null;
  }

  /// Parst und validiert schema.json. Wirft [TemplateSchemaException]
  /// mit allen gefundenen Problemen (nicht nur dem ersten), damit ein
  /// fehlerhaftes importiertes Paket ehrlich abgelehnt werden kann.
  factory TemplateSchema.parse(String jsonText) {
    final Object? decoded;
    try {
      decoded = jsonDecode(jsonText);
    } on FormatException catch (e) {
      throw TemplateSchemaException(['schema.json ist kein gültiges JSON: ${e.message}']);
    }
    if (decoded is! Map<String, dynamic>) {
      throw const TemplateSchemaException(
          ['schema.json muss ein JSON-Objekt sein.']);
    }
    final errors = <String>[];
    final id = decoded['id'];
    if (id is! String || id.isEmpty) {
      errors.add('Feld "id" fehlt oder ist leer.');
    } else if (!RegExp(r'^[a-z0-9_]+$').hasMatch(id)) {
      errors.add(
          'Feld "id" darf nur Kleinbuchstaben, Ziffern und "_" enthalten: "$id".');
    }
    final title = decoded['title'];
    if (title is! String || title.isEmpty) {
      errors.add('Feld "title" fehlt oder ist leer.');
    }
    var version = 1;
    final rawVersion = decoded['version'];
    if (rawVersion != null) {
      if (rawVersion is int && rawVersion >= 1) {
        version = rawVersion;
      } else {
        errors.add('Feld "version" muss eine ganze Zahl ≥ 1 sein.');
      }
    }
    final fields = <TemplateFieldDef>[];
    final rawFields = decoded['fields'];
    if (rawFields is! List || rawFields.isEmpty) {
      errors.add('Feld "fields" fehlt oder ist leer.');
    } else {
      final seenKeys = <String>{};
      for (var i = 0; i < rawFields.length; i++) {
        final raw = rawFields[i];
        final where = 'fields[$i]';
        if (raw is! Map<String, dynamic>) {
          errors.add('$where muss ein Objekt sein.');
          continue;
        }
        final key = raw['key'];
        if (key is! String || key.isEmpty) {
          errors.add('$where: "key" fehlt oder ist leer.');
          continue;
        }
        if (!RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(key)) {
          errors.add(
              '$where: "key" muss mit einem Kleinbuchstaben beginnen und darf nur [a-z0-9_] enthalten: "$key".');
          continue;
        }
        if (!seenKeys.add(key)) {
          errors.add('$where: doppelter Feld-Schlüssel "$key".');
          continue;
        }
        final label = raw['label'];
        if (label is! String || label.isEmpty) {
          errors.add('$where ("$key"): "label" fehlt oder ist leer.');
          continue;
        }
        final typeName = raw['type'];
        final type =
            typeName is String ? templateFieldTypeFromName(typeName) : null;
        if (type == null) {
          errors.add(
              '$where ("$key"): unbekannter "type": ${jsonEncode(typeName)}. Erlaubt: ${TemplateFieldType.values.map((t) => t.name).join(', ')}.');
          continue;
        }
        final options = <String>[];
        if (type == TemplateFieldType.select) {
          final rawOptions = raw['options'];
          if (rawOptions is! List || rawOptions.isEmpty) {
            errors.add(
                '$where ("$key"): Auswahlfeld braucht eine nicht-leere "options"-Liste.');
          } else {
            for (final o in rawOptions) {
              if (o is String && o.isNotEmpty) {
                options.add(o);
              } else {
                errors.add(
                    '$where ("$key"): Option ist kein nicht-leerer String: ${jsonEncode(o)}.');
              }
            }
          }
        }
        final columns = <TemplateColumnDef>[];
        if (type == TemplateFieldType.table) {
          final rawColumns = raw['columns'];
          if (rawColumns is! List || rawColumns.isEmpty) {
            errors.add(
                '$where ("$key"): Tabellenfeld braucht eine nicht-leere "columns"-Liste.');
          } else {
            final seenCols = <String>{};
            for (final c in rawColumns) {
              if (c is! Map<String, dynamic>) {
                errors.add('$where ("$key"): Spalte muss ein Objekt sein.');
                continue;
              }
              final ck = c['key'];
              final cl = c['label'];
              if (ck is! String ||
                  !RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(ck) ||
                  cl is! String ||
                  cl.isEmpty) {
                errors.add(
                    '$where ("$key"): Spalte braucht gültiges "key" und "label".');
                continue;
              }
              if (!seenCols.add(ck)) {
                errors.add('$where ("$key"): doppelte Spalte "$ck".');
                continue;
              }
              columns.add(TemplateColumnDef(key: ck, label: cl));
            }
          }
        }
        double? minValue;
        double? maxValue;
        if (type == TemplateFieldType.number ||
            type == TemplateFieldType.counter) {
          final rawMin = raw['min'];
          final rawMax = raw['max'];
          if (rawMin != null && rawMin is! num) {
            errors.add('$where ("$key"): "min" muss eine Zahl sein.');
          } else if (rawMin != null) {
            minValue = rawMin.toDouble();
          }
          if (rawMax != null && rawMax is! num) {
            errors.add('$where ("$key"): "max" muss eine Zahl sein.');
          } else if (rawMax != null) {
            maxValue = rawMax.toDouble();
          }
          if (minValue != null && maxValue != null && minValue > maxValue) {
            errors.add('$where ("$key"): "min" ist größer als "max".');
          }
        }
        fields.add(TemplateFieldDef(
          key: key,
          label: label,
          type: type,
          required: raw['required'] == true,
          hint: raw['hint'] is String ? raw['hint'] as String : null,
          unit: raw['unit'] is String ? raw['unit'] as String : null,
          options: options,
          columns: columns,
          defaultValue: raw['default'],
          min: minValue,
          max: maxValue,
        ));
      }
    }
    if (errors.isNotEmpty) throw TemplateSchemaException(errors);
    return TemplateSchema(
      id: id as String,
      title: title as String,
      version: version,
      description:
          decoded['description'] is String ? decoded['description'] as String : '',
      category: decoded['category'] is String ? decoded['category'] as String : '',
      fields: fields,
    );
  }

  /// Leere Werte im Format der Engine: String-Felder '', Tabellen [],
  /// Boolean false — vorbelegt mit den Schema-Defaults, soweit vorhanden.
  Map<String, Object?> emptyValues() {
    final values = <String, Object?>{};
    for (final f in fields) {
      switch (f.type) {
        case TemplateFieldType.table:
          values[f.key] = <Map<String, String>>[];
        case TemplateFieldType.boolean:
          values[f.key] = f.defaultValue == true;
        default:
          values[f.key] = f.defaultValue is String ? f.defaultValue : '';
      }
    }
    return values;
  }

  /// Validiert einen Werte-Satz gegen das Schema. Liefert alle Probleme
  /// als lesbare Meldungen (leere Liste = gültig). Unbekannte Schlüssel
  /// sind ein Fehler — so bleibt ein Entwurf ehrlich zum Schema.
  List<String> validateValues(Map<String, Object?> values) {
    final errors = <String>[];
    for (final key in values.keys) {
      if (fieldByKey(key) == null) {
        errors.add('Unbekanntes Feld "$key" (nicht im Schema).');
      }
    }
    for (final f in fields) {
      final v = values[f.key];
      switch (f.type) {
        case TemplateFieldType.table:
          if (v == null) {
            if (f.required) errors.add('Pflichtfeld fehlt: ${f.label}.');
            break;
          }
          if (v is! List) {
            errors.add('Feld "${f.label}" muss eine Tabelle (Liste) sein.');
            break;
          }
          if (f.required && v.isEmpty) {
            errors.add('Pflichtfeld fehlt: ${f.label} (mindestens eine Zeile).');
          }
          for (var r = 0; r < v.length; r++) {
            final row = v[r];
            if (row is! Map) {
              errors.add('Feld "${f.label}", Zeile ${r + 1}: keine Zeilen-Map.');
              continue;
            }
            for (final colKey in row.keys) {
              if (f.columnByKey(colKey.toString()) == null) {
                errors.add(
                    'Feld "${f.label}", Zeile ${r + 1}: unbekannte Spalte "$colKey".');
              }
            }
          }
        case TemplateFieldType.boolean:
          if (v != null && v is! bool) {
            errors.add('Feld "${f.label}" muss wahr/falsch sein.');
          }
          if (f.required && v != true) {
            errors.add('Pflichtfeld fehlt: ${f.label}.');
          }
        case TemplateFieldType.number:
        case TemplateFieldType.counter:
          final s = v?.toString().trim() ?? '';
          if (s.isEmpty) {
            if (f.required) errors.add('Pflichtfeld fehlt: ${f.label}.');
          } else {
            // Deutsche Schreibweise (Komma/Tausenderpunkt) und
            // Punktschreibweise sind beide erlaubt.
            final parsed = s.contains(',')
                ? double.tryParse(s.replaceAll('.', '').replaceAll(',', '.'))
                : double.tryParse(s) ??
                    double.tryParse(
                        s.replaceAll('.', '').replaceAll(',', '.'));
            if (parsed == null) {
              errors.add('Feld "${f.label}" ist keine Zahl: "$s".');
            } else {
              if (f.min != null && parsed < f.min!) {
                errors.add('Feld "${f.label}" muss mindestens '
                    '${_formatBound(f.min!)} sein.');
              }
              if (f.max != null && parsed > f.max!) {
                errors.add('Feld "${f.label}" darf höchstens '
                    '${_formatBound(f.max!)} sein.');
              }
            }
          }
        case TemplateFieldType.date:
          final s = v?.toString().trim() ?? '';
          if (s.isEmpty) {
            if (f.required) errors.add('Pflichtfeld fehlt: ${f.label}.');
          } else if (!_looksLikeDate(s)) {
            errors.add(
                'Feld "${f.label}" ist kein Datum (TT.MM.JJJJ oder JJJJ-MM-TT): "$s".');
          }
        case TemplateFieldType.select:
          final s = v?.toString().trim() ?? '';
          if (s.isEmpty) {
            if (f.required) errors.add('Pflichtfeld fehlt: ${f.label}.');
          } else if (!f.options.contains(s)) {
            errors.add(
                'Feld "${f.label}": Wert "$s" ist keine der erlaubten Optionen.');
          }
        default:
          final s = v?.toString().trim() ?? '';
          if (f.required && s.isEmpty) {
            errors.add('Pflichtfeld fehlt: ${f.label}.');
          }
      }
    }
    return errors;
  }

  /// Grenze ohne überflüssige Nachkommastellen („0" statt „0.0").
  static String _formatBound(double value) =>
      value == value.roundToDouble()
          ? value.toInt().toString()
          : value.toString().replaceAll('.', ',');

  static bool _looksLikeDate(String s) {
    if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s)) {
      return DateTime.tryParse(s) != null;
    }
    final m = RegExp(r'^(\d{1,2})\.(\d{1,2})\.(\d{4})$').firstMatch(s);
    if (m == null) return false;
    final d = int.parse(m.group(1)!);
    final mo = int.parse(m.group(2)!);
    final y = int.parse(m.group(3)!);
    if (mo < 1 || mo > 12 || d < 1 || d > 31) return false;
    final dt = DateTime(y, mo, d);
    return dt.day == d && dt.month == mo && dt.year == y;
  }
}

/// Fehler beim Parsen/Validieren eines Vorlagen-Schemas.
class TemplateSchemaException implements Exception {
  const TemplateSchemaException(this.errors);

  final List<String> errors;

  @override
  String toString() => 'TemplateSchemaException: ${errors.join(' ')}';
}
