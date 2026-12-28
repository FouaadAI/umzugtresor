import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/core/pdf/comparison_pdf.dart';
import 'package:umzugtresor/core/pdf/handover_pdf.dart';
import 'package:umzugtresor/core/pdf/landlord_confirmation_pdf.dart';
import 'package:umzugtresor/core/pdf/qr_sheet_pdf.dart';
import 'package:umzugtresor/app/labels.dart';
import 'package:umzugtresor/core/utils/dates.dart';
import 'package:umzugtresor/l10n/generated/app_localizations_de.dart';
import 'package:umzugtresor/features/handover/domain/handover_comparison.dart';
import 'package:umzugtresor/features/handover/domain/handover_completeness.dart';

void main() {
  // Der zentrale Font-Service lädt Schriften per rootBundle (§10.13).
  TestWidgetsFlutterBinding.ensureInitialized();

  group('D1 Kündigungsfrist-Engine', () {
    test('Tage (Bestand) unverändert', () {
      expect(
        noticeDeadline(
          contractEnd: DateTime(2026, 6, 30),
          noticePeriodDays: 90,
        ),
        DateTime(2026, 4, 1),
      );
      expect(
        noticeDeadline(
          contractEnd: DateTime(2026, 6, 30),
          noticePeriodDays: 90,
          noticePeriodUnit: 'days',
        ),
        DateTime(2026, 4, 1),
      );
    });

    test('Wochen zählen 7 × Tage', () {
      expect(
        noticeDeadline(
          contractEnd: DateTime(2026, 6, 30),
          noticePeriodDays: 3,
          noticePeriodUnit: 'weeks',
        ),
        DateTime(2026, 6, 9),
      );
      expect(
        noticeDeadline(
          contractEnd: DateTime(2026, 1, 15),
          noticePeriodDays: 2,
          noticePeriodUnit: 'weeks',
        ),
        DateTime(2026, 1, 1),
      );
    });

    test(
      'Monate rechnen kalendarisch, Monatsende klemmt auf Monatsletzten',
      () {
        // 31.3. minus 1 Monat -> 28.2. (kein Schaltjahr)
        expect(
          noticeDeadline(
            contractEnd: DateTime(2026, 3, 31),
            noticePeriodDays: 1,
            noticePeriodUnit: 'months',
          ),
          DateTime(2026, 2, 28),
        );
        // 31.1. minus 1 Monat -> 31.12. des Vorjahres
        expect(
          noticeDeadline(
            contractEnd: DateTime(2026, 1, 31),
            noticePeriodDays: 1,
            noticePeriodUnit: 'months',
          ),
          DateTime(2025, 12, 31),
        );
        // 3 Monate zum Quartalsende
        expect(
          noticeDeadline(
            contractEnd: DateTime(2026, 12, 31),
            noticePeriodDays: 3,
            noticePeriodUnit: 'months',
          ),
          DateTime(2026, 9, 30),
        );
        // gleicher Tag, wenn er im Zielmonat existiert
        expect(
          noticeDeadline(
            contractEnd: DateTime(2026, 6, 15),
            noticePeriodDays: 2,
            noticePeriodUnit: 'months',
          ),
          DateTime(2026, 4, 15),
        );
      },
    );

    test('Schaltjahr: 29.2. und Februar-Klemmung', () {
      // 31.3.2024 minus 1 Monat -> 29.2.2024 (Schaltjahr)
      expect(
        noticeDeadline(
          contractEnd: DateTime(2024, 3, 31),
          noticePeriodDays: 1,
          noticePeriodUnit: 'months',
        ),
        DateTime(2024, 2, 29),
      );
      // 29.2.2024 minus 12 Monate -> 28.2.2023
      expect(
        noticeDeadline(
          contractEnd: DateTime(2024, 2, 29),
          noticePeriodDays: 12,
          noticePeriodUnit: 'months',
        ),
        DateTime(2023, 2, 28),
      );
      expect(
        subtractCalendarMonths(DateTime(2024, 2, 29), 1),
        DateTime(2024, 1, 29),
      );
    });

    test('überfällige Frist wird erkannt (auch bei Monaten)', () {
      final now = DateTime(2026, 5, 10);
      final deadline = noticeDeadline(
        contractEnd: DateTime(2026, 6, 1),
        noticePeriodDays: 1,
        noticePeriodUnit: 'months',
      );
      expect(deadline, DateTime(2026, 5, 1));
      expect(isOverdue(now, deadline), isTrue);
      expect(deadlineLabel(AppLocalizationsDe(), now, deadline), 'Frist verstrichen (vor 9 Tagen)');
    });

    test('gestaffelte Reihe und Einheiten-Labels', () {
      expect(noticeLeadDaysStaggered, [90, 60, 30, 14, 7, 1]);
      expect(noticePeriodUnitLabel(AppLocalizationsDe(), 'days'), 'Tage');
      expect(noticePeriodUnitLabel(AppLocalizationsDe(), 'weeks'), 'Wochen');
      expect(noticePeriodUnitLabel(AppLocalizationsDe(), 'months'), 'Monate');
    });
  });

  group('D2 Vergleich + Kautionsabrechnung', () {
    ComparisonHandoverInput handover(List<ComparisonRoomInput> rooms) =>
        ComparisonHandoverInput(rooms: rooms);

    test('Räume und Mängel werden gematcht und klassifiziert', () {
      final result = buildHandoverComparison(
        moveIn: handover([
          const ComparisonRoomInput(
            name: 'Küche',
            condition: 'defect',
            defects: [
              ComparisonDefectInput(title: 'Riss in der Wand'),
              ComparisonDefectInput(title: 'Fleck am Boden'),
            ],
          ),
          const ComparisonRoomInput(name: 'Bad', condition: 'ok'),
        ]),
        moveOut: handover([
          const ComparisonRoomInput(
            name: 'Küche',
            condition: 'defect',
            defects: [
              ComparisonDefectInput(
                title: 'Riss in der Wand',
                repairCostCents: 5000,
              ),
              ComparisonDefectInput(
                title: 'Kratzer an der Tür',
                repairCostCents: 12000,
              ),
              ComparisonDefectInput(title: 'Loch in der Wand'),
            ],
          ),
          const ComparisonRoomInput(name: 'Bad', condition: 'defect'),
        ]),
        depositCents: 150000,
      );
      final kitchen = result.rooms.firstWhere((r) => r.name == 'Küche');
      expect(kitchen.newDefects.map((d) => d.title), [
        'Kratzer an der Tür',
        'Loch in der Wand',
      ]);
      expect(kitchen.resolvedDefects.map((d) => d.title), ['Fleck am Boden']);
      expect(kitchen.unchangedDefects.map((d) => d.title), [
        'Riss in der Wand',
      ]);
      expect(kitchen.moveInCondition, 'defect');
      expect(kitchen.moveOutCondition, 'defect');
      // Nur neue Mängel zählen in die Abrechnung.
      expect(result.settlement.totalRepairCents, 12000);
      expect(result.settlement.newDefectCount, 2);
      expect(result.settlement.unpricedNewDefects, 1);
      expect(result.settlement.remainingCents, 138000);
      expect(result.settlement.isShortfall, isFalse);
    });

    test('Raum nur beim Einzug: Mängel gelten als behoben', () {
      final result = buildHandoverComparison(
        moveIn: handover([
          const ComparisonRoomInput(
            name: 'Keller',
            condition: 'defect',
            defects: [ComparisonDefectInput(title: 'Feuchtigkeit')],
          ),
        ]),
        moveOut: handover(const []),
        depositCents: 0,
      );
      expect(result.rooms.single.moveOutCondition, isNull);
      expect(result.allResolvedDefects.single.title, 'Feuchtigkeit');
      expect(result.settlement.totalRepairCents, 0);
    });

    test('negativer Rest wird als Nachforderung ausgewiesen', () {
      final result = buildHandoverComparison(
        moveIn: handover(const []),
        moveOut: handover([
          const ComparisonRoomInput(
            name: 'Wohnzimmer',
            condition: 'defect',
            defects: [
              ComparisonDefectInput(
                title: 'Parkett beschädigt',
                repairCostCents: 200000,
              ),
            ],
          ),
        ]),
        depositCents: 90000,
      );
      expect(result.settlement.remainingCents, -110000);
      expect(result.settlement.isShortfall, isTrue);
      expect(result.settlement.unpricedNewDefects, 0);
    });

    test('Matchen ist trim-/case-insensitiv', () {
      final result = buildHandoverComparison(
        moveIn: handover([
          const ComparisonRoomInput(
            name: ' Küche ',
            condition: 'defect',
            defects: [ComparisonDefectInput(title: 'riss')],
          ),
        ]),
        moveOut: handover([
          const ComparisonRoomInput(
            name: 'Küche',
            condition: 'defect',
            defects: [ComparisonDefectInput(title: 'Riss')],
          ),
        ]),
        depositCents: 0,
      );
      expect(result.allUnchangedDefects, hasLength(1));
      expect(result.allNewDefects, isEmpty);
    });

    test('Vergleichs-PDF wird erzeugt (Smoke)', () async {
      final comparison = buildHandoverComparison(
        moveIn: handover([
          const ComparisonRoomInput(name: 'Küche', condition: 'ok'),
        ]),
        moveOut: handover([
          const ComparisonRoomInput(
            name: 'Küche',
            condition: 'defect',
            defects: [
              ComparisonDefectInput(title: 'Kratzer', repairCostCents: 5000),
            ],
          ),
        ]),
        depositCents: 100000,
      );
      final bytes = await buildComparisonPdf(
        ComparisonPdfData(
          propertyAddress: 'Musterstraße 1, 10115 Berlin',
          tenantName: 'Max Mieter',
          landlordName: 'Lisa Vermieter',
          moveInDate: DateTime(2025, 1, 1),
          moveOutDate: DateTime(2026, 1, 1),
          comparison: comparison,
          createdAt: DateTime(2026, 1, 2),
        ),
      );
      expect(bytes.length, greaterThan(1000));
      expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
    });
  });

  group('D3 Vollständigkeits-Check', () {
    CompletenessHandoverInput complete() => const CompletenessHandoverInput(
      tenantName: 'Max Mieter',
      landlordName: 'Lisa Vermieter',
      rooms: [
        CompletenessRoomInput(
          name: 'Küche',
          condition: 'defect',
          defects: [CompletenessDefectInput(title: 'Riss', photoCount: 2)],
        ),
      ],
      meters: [
        CompletenessMeterInput(
          typeLabel: 'Strom',
          meterNumber: '12345',
          hasReading: true,
        ),
      ],
      keyCount: 3,
    );

    test('vollständige Übergabe erzeugt keine Warnungen', () {
      expect(checkHandoverCompleteness(complete()), isEmpty);
    });

    test('jeder Warnfall wird gemeldet', () {
      final warnings = checkHandoverCompleteness(
        const CompletenessHandoverInput(
          tenantName: '',
          landlordName: ' ',
          rooms: [
            CompletenessRoomInput(
              name: 'Bad',
              condition: 'uninspected',
              defects: [
                CompletenessDefectInput(title: 'Sprung', photoCount: 0),
              ],
            ),
          ],
          meters: [
            CompletenessMeterInput(
              typeLabel: 'Gas',
              meterNumber: '',
              hasReading: false,
            ),
          ],
          keyCount: 0,
        ),
      );
      final categories = warnings.map((w) => w.category).toList();
      expect(categories, contains('room_uninspected'));
      expect(categories, contains('defect_photo'));
      expect(categories.where((c) => c == 'meter'), hasLength(2));
      expect(categories, contains('keys'));
      expect(categories.where((c) => c == 'party'), hasLength(2));
      expect(warnings.length, 7);
    });

    test('keine Räume wird gemeldet', () {
      final warnings = checkHandoverCompleteness(
        const CompletenessHandoverInput(
          tenantName: 'A',
          landlordName: 'B',
          rooms: [],
          meters: [],
          keyCount: 1,
        ),
      );
      expect(warnings.single.category, 'rooms');
    });
  });

  group('D5 QR-Etiketten-Klartext', () {
    test('erste Inhalte werden als Komma-Liste gezeigt', () {
      expect(labelContentsPreview(['Teller', 'Gläser']), 'Teller, Gläser');
      expect(labelContentsPreview(const []), '');
      expect(labelContentsPreview([' ', '']), '');
    });

    test('weitere Gegenstände werden gezählt', () {
      expect(
        labelContentsPreview(['A', 'B', 'C', 'D', 'E']),
        'A, B, C +2 weitere',
      );
    });

    test('lange Listen werden gekürzt', () {
      final text = labelContentsPreview([
        'Sehr langer Gegenstandsname Nummer eins',
        'Zweiter Gegenstand',
      ], maxLength: 30);
      expect(text.length, lessThanOrEqualTo(30));
      expect(text.endsWith('…'), isTrue);
    });

    test('Etikettenbogen in allen Layouts (Smoke)', () async {
      const labels = [
        QrLabelData(
          qrPayload: 'UT1:123e4567-e89b-12d3-a456-426614174000:1',
          boxNumber: 1,
          label: 'Küche',
          targetRoom: 'Küche',
          contents: ['Teller', 'Gläser', 'Töpfe', 'Pfannen'],
        ),
      ];
      for (final layout in QrSheetLayout.values) {
        final bytes = await buildQrLabelSheetPdf(labels, layout: layout);
        expect(
          ascii.decode(bytes.sublist(0, 5)),
          '%PDF-',
          reason: 'Layout $layout',
        );
        expect(bytes.length, greaterThan(500));
      }
    });
  });

  group('D6 Foto-Beweisregister', () {
    test('SHA-256 wird für die Darstellung gekürzt', () {
      final full = 'a' * 64;
      expect(shortenSha256(full), '${'a' * 16}…');
      expect(shortenSha256('kurz'), 'kurz');
    });

    test('Protokoll-PDF mit Register-Einträgen wird erzeugt (Smoke)', () async {
      final bytes = await buildHandoverPdf(
        HandoverPdfData(
          typeLabel: 'Auszug',
          propertyAddress: 'Musterstraße 1, 10115 Berlin',
          handoverDate: DateTime(2026, 1, 1),
          landlordName: 'Lisa Vermieter',
          tenantName: 'Max Mieter',
          rooms: const [],
          meters: const [],
          keys: const [],
          ledgerEntries: const [],
          tenantSignaturePng: null,
          landlordSignaturePng: null,
          signedAt: null,
          prevHashHex: '00',
          chainHashHex: '11',
          createdAt: DateTime(2026, 1, 1),
          evidenceRegister: [
            HandoverPdfEvidenceEntry(
              capturedAt: DateTime(2026, 1, 1, 10, 30),
              sha256: 'b' * 64,
              assignment: 'Raum Küche — Mangel Riss',
              kindLabel: 'Mangelfoto',
            ),
            HandoverPdfEvidenceEntry(
              capturedAt: DateTime(2026, 1, 1, 10, 35),
              sha256: 'c' * 64,
              assignment: 'Zähler Strom (Nr. 12345)',
              kindLabel: 'Zählerfoto',
            ),
          ],
        ),
      );
      expect(bytes.length, greaterThan(1000));
      expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
    });
  });

  group('D7 Wohnungsgeberbestätigung', () {
    test('PDF wird erzeugt (Smoke)', () async {
      final bytes = await buildLandlordConfirmationPdf(
        LandlordConfirmationData(
          landlordName: 'Lisa Vermieter',
          tenantName: 'Max Mieter',
          propertyAddress: 'Musterstraße 1, 10115 Berlin',
          moveInDate: DateTime(2026, 1, 1),
        ),
      );
      expect(bytes.length, greaterThan(500));
      expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
    });
  });
}
