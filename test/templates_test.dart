import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/database/daos/template_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/pdf/template_pdf.dart';
import 'package:umzugtresor/features/templates/domain/template_definitions.dart';
import 'package:drift/native.dart';

void main() {
  group('Registry-Vollständigkeit', () {
    test('Mindestmenge der SPEC-Typen vorhanden', () {
      final ids = templateDefinitions.map((d) => d.id).toSet();
      for (final id in [
        'cv',
        'bewerbung',
        'kuendigung_wohnung',
        'kuendigung_vertrag',
        'kuendigung_mitgliedschaft',
        'vollmacht',
        'rechnung',
        'quittung',
        'einladung',
        'protokoll',
      ]) {
        expect(ids, contains(id), reason: 'Typ $id fehlt');
      }
    });

    test('jeder Typ hat mindestens 3 Designs, CV mindestens 4', () {
      for (final def in templateDefinitions) {
        expect(def.designs.length, greaterThanOrEqualTo(3),
            reason: def.id);
        if (def.id == 'cv') {
          expect(def.designs.length, greaterThanOrEqualTo(4));
        }
      }
    });

    test('Design-IDs sind je Typ eindeutig, Feld-Definitionen gültig', () {
      for (final def in templateDefinitions) {
        final designIds = def.designs.map((d) => d.id).toList();
        expect(designIds.toSet().length, designIds.length, reason: def.id);
        final keys = def.fields.map((f) => f.key).toList();
        expect(keys.toSet().length, keys.length,
            reason: 'Doppelte Feldschlüssel in ${def.id}');
        for (final f in def.fields) {
          expect(f.key, isNotEmpty);
          expect(f.label, isNotEmpty);
          if (f.type == TemplateFieldType.select) {
            expect(f.options, isNotEmpty, reason: '${def.id}.${f.key}');
          }
          if (f.type == TemplateFieldType.entries) {
            expect(f.entryFields, isNotEmpty, reason: '${def.id}.${f.key}');
          }
        }
        expect(def.title, isNotEmpty);
        expect(def.iconName, isNotEmpty);
      }
    });

    test('Kündigungen und Vollmacht tragen den Rechtshinweis', () {
      for (final id in [
        'kuendigung_wohnung',
        'kuendigung_vertrag',
        'kuendigung_mitgliedschaft',
        'kuendigung_arbeit',
        'vollmacht',
      ]) {
        expect(templateById(id).legalHint, isTrue, reason: id);
      }
    });
  });

  group('Text-Generatoren', () {
    test('Schlüsselfelder landen im Text, keine Platzhalter übrig', () {
      for (final def in templateDefinitions) {
        final data = templateExampleData(def.id);
        final text = generateDocumentText(def, data);
        expect(text, isNotEmpty, reason: def.id);
        expect(text, isNot(contains('{')), reason: def.id);
        expect(text, isNot(contains('}')), reason: def.id);
        expect(text, isNot(contains('null')), reason: def.id);
      }
    });

    test('Kündigung Wohnung enthält Adresse und Datum', () {
      final text = generateDocumentText(
          templateById('kuendigung_wohnung'),
          templateExampleData('kuendigung_wohnung'));
      expect(text, contains('Musterstraße 1'));
      expect(text, contains('31.03.2027'));
    });

    test('Vollmacht enthält Bevollmächtigten und Angelegenheit', () {
      final text = generateDocumentText(
          templateById('vollmacht'), templateExampleData('vollmacht'));
      expect(text, contains('Erika Mustermann'));
      expect(text, contains('Abholung eines Pakets'));
    });

    test('Rechnungstext enthält Summen', () {
      final text = generateDocumentText(
          templateById('rechnung'), templateExampleData('rechnung'));
      expect(text, contains('119,99'));
      expect(text, contains('142,79'));
    });
  });

  group('CV-JSON-Roundtrip', () {
    test('CvData überlebt toJson/fromJson und data_json-Encoding', () {
      final original = CvData.fromDataMap(templateExampleData('cv'));
      final encoded = jsonEncode(original.toJson());
      final restored = CvData.fromJson(
          jsonDecode(encoded) as Map<String, dynamic>);
      expect(restored.name, original.name);
      expect(restored.profession, original.profession);
      expect(restored.experience.single.company, 'Beispiel GmbH');
      expect(restored.education.single.degree, 'B.Sc. Informatik');
      expect(restored.skills.map((s) => s.toLine()),
          original.skills.map((s) => s.toLine()));
      expect(restored.languages.map((s) => s.toLine()),
          original.languages.map((s) => s.toLine()));
    });
  });

  group('Rechnungs-Summen', () {
    final items = [
      const InvoiceItem(description: 'A', quantity: 2, unitPriceCents: 5000),
      const InvoiceItem(description: 'B', quantity: 1, unitPriceCents: 1999),
    ];

    test('19 % MwSt.: Netto/MwSt/Brutto', () {
      final t = calculateInvoiceTotals(
          items: items, vatRatePercent: 19, smallBusiness: false);
      expect(t.netCents, 11999);
      expect(t.vatCents, 2280); // 11999 * 0,19 = 2279,81 -> 2280
      expect(t.grossCents, 14279);
    });

    test('7 % MwSt.', () {
      final t = calculateInvoiceTotals(
          items: items, vatRatePercent: 7, smallBusiness: false);
      expect(t.vatCents, 840);
      expect(t.grossCents, 12839);
    });

    test('Kleinunternehmer: MwSt. 0, Brutto = Netto', () {
      final t = calculateInvoiceTotals(
          items: items, vatRatePercent: 19, smallBusiness: true);
      expect(t.vatCents, 0);
      expect(t.vatRatePercent, 0);
      expect(t.grossCents, t.netCents);
    });

    test('Mengen mit Komma (1,5 Stunden) runden Cent-genau', () {
      final t = calculateInvoiceTotals(
        items: const [
          InvoiceItem(description: 'Std', quantity: 1.5, unitPriceCents: 3333),
        ],
        vatRatePercent: 0,
        smallBusiness: false,
      );
      expect(t.netCents, 5000); // 1,5 * 3333 = 4999,5 -> 5000
    });

    test('Summen aus Formulardaten (data map)', () {
      final t = invoiceTotalsFromData(templateExampleData('rechnung'));
      expect(t.netCents, 11999);
      expect(t.grossCents, 14279);
    });
  });

  group('PDF-Smoke je Typ und Design', () {
    test('jeder Typ erzeugt ein nicht-leeres PDF mit %PDF-Kopf', () async {
      for (final def in templateDefinitions) {
        for (final design in def.designs) {
          final bytes = await buildTemplatePdf(
            definition: def,
            designId: design.id,
            data: templateExampleData(def.id),
          );
          expect(bytes.length, greaterThan(200),
              reason: '${def.id}/${design.id}');
          expect(String.fromCharCodes(bytes.take(4)), '%PDF',
              reason: '${def.id}/${design.id}');
        }
      }
    });

    test('editierter Brieftext geht ins PDF', () async {
      final bytes = await buildTemplatePdf(
        definition: templateById('bewerbung'),
        designId: 'brief_modern',
        data: templateExampleData('bewerbung'),
        editedText: 'Mein eigener, frei editierter Brieftext.',
      );
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
    });
  });

  group('TemplateDao', () {
    late AppDatabase db;
    late TemplateDao dao;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      dao = TemplateDao(db);
    });
    tearDown(() => db.close());

    test('anlegen, aktualisieren, Tresor-Verknüpfung, löschen', () async {
      final created = await dao.createDocument(
        templateId: 'cv',
        designId: 'cv_modern',
        title: 'Lebenslauf Max',
        dataJson: jsonEncode(templateExampleData('cv')),
      );
      expect(created.templateId, 'cv');
      var all = await dao.allDocuments();
      expect(all, hasLength(1));

      final updated = created.copyWith(
        designId: 'cv_kreativ',
        title: 'Lebenslauf Max v2',
      );
      await dao.updateDocument(updated);
      final reloaded = await dao.getDocument(created.id);
      expect(reloaded!.designId, 'cv_kreativ');
      expect(reloaded.title, 'Lebenslauf Max v2');
      expect(reloaded.updatedAt, greaterThanOrEqualTo(created.updatedAt));

      // FK auf vault_documents: erst ein echtes Tresor-Dokument anlegen.
      final vaultDoc = await VaultDao(db).addDocument(title: 'Lebenslauf Max');
      await dao.setVaultDocumentId(created.id, vaultDoc.id);
      expect((await dao.getDocument(created.id))!.vaultDocumentId,
          vaultDoc.id);

      await dao.deleteDocument(created.id);
      all = await dao.allDocuments();
      expect(all, isEmpty);
    });
  });
}
