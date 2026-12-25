import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/export/csv_exporter.dart';
import 'package:umzugtresor/features/vault/domain/subscription_projection.dart';

void main() {
  group('csv exporter', () {
    test('Semikolon, Anführungszeichen und Zeilenumbruch werden escaped', () {
      final csv = buildCsv([
        ['Titel', 'Betrag'],
        ['Karton; groß', '-12,30'],
        ['Er sagte "Hallo"', '1,00'],
        ['Zeile1\nZeile2', '2,00'],
      ]);
      final lines = csv.split('\r\n');
      expect(lines[1], '"Karton; groß";-12,30');
      expect(lines[2], '"Er sagte ""Hallo""";1,00');
      expect(csv.contains('"Zeile1\nZeile2"'), isTrue);
    });

    test('Bytes haben UTF-8-BOM und Umlaute bleiben lesbar', () {
      final bytes = buildCsvBytes([
        ['Übergabe', 'Größe']
      ]);
      expect(bytes.sublist(0, 3), [0xEF, 0xBB, 0xBF]);
      expect(utf8.decode(bytes.sublist(3)), contains('Übergabe'));
    });

    test('escapeCsvField lässt einfache Felder unverändert', () {
      expect(escapeCsvField('einfach'), 'einfach');
      expect(escapeCsvField('mit,Komma'), 'mit,Komma');
      expect(escapeCsvField('mit;Semikolon'), '"mit;Semikolon"');
    });
  });

  group('subscription projection', () {
    test('monthly bleibt unverändert', () {
      expect(
          monthlyCostCents(amountCents: 999, billingCycle: 'monthly'), 999);
      expect(yearlyCostCents(amountCents: 999, billingCycle: 'monthly'),
          999 * 12);
    });

    test('quarterly wird kaufmännisch gerundet', () {
      // 1000 / 3 = 333.33 -> 333; 1001/3 = 333.67 -> 334
      expect(
          monthlyCostCents(amountCents: 1000, billingCycle: 'quarterly'), 333);
      expect(
          monthlyCostCents(amountCents: 1001, billingCycle: 'quarterly'), 334);
      expect(
          monthlyCostCents(amountCents: 1002, billingCycle: 'quarterly'), 334);
    });

    test('yearly: Jahreswert = gerundete Monatsbelastung x 12', () {
      final monthly =
          monthlyCostCents(amountCents: 12000, billingCycle: 'yearly');
      expect(monthly, 1000);
      expect(yearlyCostCents(amountCents: 12000, billingCycle: 'yearly'),
          monthly * 12);
    });

    test('unbekannter Zyklus wirft', () {
      expect(() => cycleMonths('weekly'), throwsArgumentError);
    });
  });
}
