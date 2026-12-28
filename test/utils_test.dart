import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/app/labels.dart';
import 'package:umzugtresor/core/utils/dates.dart';
import 'package:umzugtresor/l10n/generated/app_localizations_de.dart';
import 'package:umzugtresor/core/utils/money.dart';
import 'package:umzugtresor/core/utils/qr_payload.dart';
import 'package:umzugtresor/core/utils/signature_svg.dart';
import 'package:umzugtresor/core/utils/validation.dart';

final _de = AppLocalizationsDe();

void main() {
  group('money', () {
    test('formatiert Cent deutsch', () {
      expect(formatCentsDe(123456), '1.234,56');
      expect(formatCentsDe(0), '0,00');
      expect(formatCentsDe(-1230), '-12,30');
      expect(formatCentsDeWithCurrency(500), '5,00 €');
    });

    test('3 x 0,10 € ergibt exakt 0,30 € (Integer-Cent)', () {
      final ten = parseGermanAmountToCents('0,10')!;
      expect(ten * 3, 30);
      expect(formatCentsDe(ten * 3), '0,30');
    });

    test('parst deutsche und punktierte Beträge', () {
      expect(parseGermanAmountToCents('1.234,56'), 123456);
      expect(parseGermanAmountToCents('1234,56'), 123456);
      expect(parseGermanAmountToCents('1234.56'), 123456);
      expect(parseGermanAmountToCents('42'), 4200);
      expect(parseGermanAmountToCents('-12,30'), -1230);
      expect(parseGermanAmountToCents('12,50 €'), 1250);
      expect(parseGermanAmountToCents('abc'), isNull);
      expect(parseGermanAmountToCents(''), isNull);
    });
  });

  group('dates', () {
    test('Checklisten-Fälligkeit über Monats- und Jahresgrenze', () {
      expect(checklistDueDate(DateTime(2026, 1, 31), 1), DateTime(2026, 2, 1));
      expect(
          checklistDueDate(DateTime(2025, 12, 31), 7), DateTime(2026, 1, 7));
      expect(checklistDueDate(DateTime(2026, 3, 1), -30),
          DateTime(2026, 1, 30));
    });

    test('Schaltjahr: 29. Februar wird korrekt überquert', () {
      expect(checklistDueDate(DateTime(2024, 2, 28), 1),
          DateTime(2024, 2, 29));
      expect(checklistDueDate(DateTime(2023, 2, 28), 1), DateTime(2023, 3, 1));
    });

    test('Kündigungsfrist = Vertragsende minus Fristtage', () {
      expect(
        noticeDeadline(contractEnd: DateTime(2026, 6, 30), noticePeriodDays: 90),
        DateTime(2026, 4, 1),
      );
    });

    test('Datumsbereiche: Geburtsdatum 1998 in birthOrPast und Default', () {
      final now = DateTime(2026, 12, 26);
      final birth = dateRangeForProfile(DateRangeProfile.birthOrPast, now);
      expect(birth.firstDate, DateTime(1900));
      expect(birth.lastDate, DateTime(2026, 12, 26));
      // Fouaads Geburtsdatum (vor dem alten −5-Jahre-Bereich) ist wählbar.
      final geburtstag = DateTime(1998, 1, 10);
      expect(geburtstag.isBefore(birth.firstDate), isFalse);
      expect(geburtstag.isAfter(birth.lastDate), isFalse);
      expect(clampToDateRange(geburtstag, birth.firstDate, birth.lastDate),
          geburtstag);
      // Seed-Geburtsdatum der Vorlagen (1990-05-12) ebenso.
      final seed = DateTime(1990, 5, 12);
      expect(clampToDateRange(seed, birth.firstDate, birth.lastDate), seed);
      final standard = dateRangeForProfile(null, now);
      expect(standard.firstDate, DateTime(1900));
      expect(standard.lastDate, DateTime(2076, 12, 26));
      expect(clampToDateRange(geburtstag, standard.firstDate, standard.lastDate),
          geburtstag);
    });

    test('Datumsbereiche: Vertragsende 2075 liegt in contract (now=2026)',
        () {
      final range =
          dateRangeForProfile(DateRangeProfile.contract, DateTime(2026, 6, 15));
      expect(range.firstDate, DateTime(2000));
      expect(range.lastDate, DateTime(2076, 6, 15));
      final ende = DateTime(2075, 3, 1);
      expect(clampToDateRange(ende, range.firstDate, range.lastDate), ende);
    });

    test('Datumsbereiche: event-Grenzen relativ zu festem now', () {
      final range =
          dateRangeForProfile(DateRangeProfile.event, DateTime(2026, 6, 15));
      expect(range.firstDate, DateTime(1976, 6, 15));
      expect(range.lastDate, DateTime(2076, 6, 15));
    });

    test('Datumsbereiche: Clamp zieht initial in den Bereich', () {
      final first = DateTime(1900);
      final last = DateTime(2026, 12, 26);
      expect(clampToDateRange(DateTime(1850, 5, 1), first, last), first);
      expect(clampToDateRange(DateTime(2030, 1, 1), first, last), last);
      // Innerhalb bleibt das Datum (auf Tagesebene) unverändert.
      expect(clampToDateRange(DateTime(2000, 7, 4, 23, 59), first, last),
          DateTime(2000, 7, 4));
    });

    test('deadlineLabel ohne negative Tagesanzeige', () {
      final now = DateTime(2026, 5, 10);
      expect(deadlineLabel(_de, now, DateTime(2026, 5, 10)), 'heute fällig');
      expect(deadlineLabel(_de, now, DateTime(2026, 5, 11)), 'morgen fällig');
      expect(deadlineLabel(_de, now, DateTime(2026, 5, 15)), 'in 5 Tagen fällig');
      expect(deadlineLabel(_de, now, DateTime(2026, 5, 8)),
          'Frist verstrichen (vor 2 Tagen)');
      expect(isOverdue(now, DateTime(2026, 5, 9)), isTrue);
      expect(isOverdue(now, DateTime(2026, 5, 10)), isFalse);
    });
  });

  group('meter plausibility', () {
    test('sinkender Stand braucht Bestätigung', () {
      expect(
        checkMeterReading(previousValue: 100, currentValue: 90),
        MeterCheckResult.decreasedNeedsConfirmation,
      );
    });

    test('gleicher oder steigender Stand ist plausibel', () {
      expect(checkMeterReading(previousValue: 100, currentValue: 100),
          MeterCheckResult.plausible);
      expect(checkMeterReading(previousValue: 100, currentValue: 101.5),
          MeterCheckResult.plausible);
      expect(checkMeterReading(previousValue: null, currentValue: 5),
          MeterCheckResult.plausible);
    });

    test('parseMeterValue akzeptiert Komma und Punkt', () {
      expect(parseMeterValue('1234,5'), 1234.5);
      expect(parseMeterValue('1234.5'), 1234.5);
      expect(parseMeterValue('1.234,5'), 1234.5);
      expect(parseMeterValue('x'), isNull);
    });
  });

  group('qr payload', () {
    const uuid = '123e4567-e89b-12d3-a456-426614174000';

    test('build/parse roundtrip', () {
      final payload = buildBoxQrPayload(boxId: uuid, boxNumber: 7);
      expect(payload, 'UT1:$uuid:7');
      final parsed = parseBoxQrPayload(payload);
      expect(parsed?.boxId, uuid);
      expect(parsed?.boxNumber, 7);
    });

    test('fremde und kaputte Codes werden abgelehnt', () {
      expect(parseBoxQrPayload('https://example.org'), isNull);
      expect(parseBoxQrPayload('UT1:not-a-uuid:3'), isNull);
      expect(parseBoxQrPayload('UT1:$uuid:0'), isNull);
      expect(parseBoxQrPayload(''), isNull);
    });

    test('build wirft bei ungültiger UUID und Nummer < 1', () {
      expect(() => buildBoxQrPayload(boxId: 'x', boxNumber: 1),
          throwsArgumentError);
      expect(() => buildBoxQrPayload(boxId: uuid, boxNumber: 0),
          throwsArgumentError);
    });
  });

  group('signature validity', () {
    test('echte Unterschrift ist gültig', () {
      final strokes = [
        [const SignaturePoint(0, 0), const SignaturePoint(30, 40)],
      ];
      expect(isSignatureValid(strokes), isTrue);
      expect(buildSignatureSvg(strokes, width: 100, height: 50),
          contains('<svg'));
    });

    test('einzelner Punkt oder kurze Striche sind ungültig', () {
      expect(isSignatureValid(const []), isFalse);
      expect(
          isSignatureValid([
            [const SignaturePoint(1, 1)]
          ]),
          isFalse);
      expect(
          isSignatureValid([
            [const SignaturePoint(0, 0), const SignaturePoint(2, 2)]
          ]),
          isFalse);
    });
  });

  group('backup password', () {
    test('mindestens 10 Zeichen', () {
      expect(validateBackupPassword('kurz'), isNotNull);
      expect(validateBackupPassword('lang-genug-123'), isNull);
    });

    test('Stärke steigt mit Länge und Zeichenklassen', () {
      expect(passwordStrength('aaaaaaaaaa'), lessThan(4));
      expect(passwordStrength('Abcd1234!efghij'), 4);
    });
  });
}
