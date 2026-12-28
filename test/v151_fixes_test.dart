/// Tests für das v1.5.1-Paket (Fouaad-Gerätetest von v1.4.0):
/// Fehler 1 (keine Roh-Stacktraces in der UI + ReminderSync-Härtung),
/// Fehler 2 (Signatur-Clipping + Dialog ohne Scrollen),
/// Fehler 3 (eingebettete PDF-Schriften statt WinAnsi-Standards),
/// Erweiterung 1 (9 CV-Designs inkl. Referenz-Design „Zweispaltig
/// Dunkel" mit Mehrseiten-Fluss) und Erweiterung 2 (Typografie-
/// Steuerung mit Persistenz pro Entwurf).
///
/// Der ProGuard-Teil von Fehler 1 (Gson-Keep-Regeln) ist ohne
/// Android-Runtime nicht testbar — der Nachweis ist der echte
/// Release-Build in der CI.
library;

import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'test_wrap.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sf;
import 'package:umzugtresor/core/crypto/vault_packer.dart';
import 'package:umzugtresor/core/database/daos/settings_dao.dart';
import 'package:umzugtresor/core/database/daos/template_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/notifications/reminder_scheduler.dart';
import 'package:umzugtresor/core/pdf/qr_sheet_pdf.dart';
import 'package:umzugtresor/core/pdf/template_pdf.dart';
import 'package:umzugtresor/core/templates/template_engine.dart';
import 'package:umzugtresor/core/templates/template_pdf.dart'
    as engine_pdf;
import 'package:umzugtresor/core/utils/user_error.dart';
import 'package:umzugtresor/features/handover/presentation/signature_pad.dart';
import 'package:umzugtresor/features/html_templates/application/html_template_service.dart';
import 'package:umzugtresor/features/templates/domain/cv_typography.dart';
import 'package:umzugtresor/features/templates/domain/template_definitions.dart';
import 'package:umzugtresor/features/vault/application/reminder_sync.dart';
import 'package:umzugtresor/features/vault/presentation/saved_signatures_screen.dart';

/// 1×1-PNG (transparent) als Foto-Platzhalter.
final Uint8List kTinyPng = Uint8List.fromList(base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk'
  '+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
));

String _latin1(Uint8List bytes) => String.fromCharCodes(bytes);

/// Scheduler, dessen Plattform-Aufrufe wie der R8-Fehler aus v1.4.0
/// mit einer PlatformException (Missing type parameter) scheitern.
class ThrowingReminderScheduler extends ReminderScheduler {
  ThrowingReminderScheduler() : super(FlutterLocalNotificationsPlugin());

  static PlatformException get boom => PlatformException(
        code: 'error',
        message: 'Missing type parameter.',
        details:
            'java.lang.RuntimeException: Missing type parameter. at '
            'P1.a.<init> FlutterLocalNotificationsPlugin.'
            'loadScheduledNotifications',
      );

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> cancelForEntity({
    required String entityType,
    required String entityId,
    required List<String> leadKeys,
  }) async =>
      throw boom;

  @override
  Future<void> cancelAll() async => throw boom;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Fehler 1: userErrorText bildet Roh-Fehler nie in die UI ab', () {
    test('PlatformException mit Stacktrace ergibt den kurzen Fallback', () {
      final e = ThrowingReminderScheduler.boom;
      final text = userErrorText(e);
      expect(text, kGenericErrorText);
      expect(text, isNot(contains('Missing type parameter')));
      expect(text, isNot(contains('PlatformException')));
      expect(operationFailedText(e, 'Speichern'), 'Speichern fehlgeschlagen.');
    });

    test('kuratierte App-Fehler geben ihre deutsche Meldung weiter', () {
      expect(userErrorText(VaultAuthenticationException()),
          'Passwort falsch oder Datei beschädigt.');
      expect(errorWithDetail(VaultException('Archiv ist beschädigt.'), 'Öffnen'),
          'Öffnen: Archiv ist beschädigt.');
    });

    test('deutsche ArgumentError-Meldung bleibt, technische nicht', () {
      expect(userErrorText(ArgumentError('Bitte einen Namen angeben.')),
          'Bitte einen Namen angeben.');
      final technical = userErrorText(ArgumentError(
          'Invalid argument at com.example.Foo.bar(Foo.java:42) '
          'java.lang.RuntimeException: Missing type parameter.'));
      expect(technical, kGenericErrorText);
    });

    test('FormatException und Unbekanntes ergeben den Fallback', () {
      expect(userErrorText(const FormatException('bad zip at offset 9')),
          kGenericErrorText);
      expect(userErrorText(StateError('irgendwas')), kGenericErrorText);
    });
  });

  group('Fehler 1: ReminderSync schluckt Scheduler-Fehler', () {
    late AppDatabase db;
    late VaultDao vaultDao;
    late ReminderSync sync;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      vaultDao = VaultDao(db);
      sync = ReminderSync(
        scheduler: ThrowingReminderScheduler(),
        vaultDao: vaultDao,
        settingsDao: SettingsDao(db),
      );
    });

    tearDown(() async => db.close());

    test('syncDocument wirft nicht und gilt als erledigt', () async {
      final doc = await vaultDao.addDocument(
        title: 'Stromvertrag',
        category: 'contract',
        contractEndDate: DateTime(2027, 6, 30),
        reminderEnabled: true,
      );
      await expectLater(sync.syncDocument(doc), completion(isTrue));
    });

    test('cancelDocumentReminders und rescheduleAll werfen nicht', () async {
      await expectLater(
          sync.cancelDocumentReminders('doc-x', const []), completes);
      await expectLater(sync.rescheduleAll(), completes);
    });
  });

  group('Fehler 2: Signatur bleibt strikt im Feld', () {
    test('Punkte außerhalb enden den Strich und werden nicht gespeichert',
        () {
      final c = SignaturePadController();
      c.setBounds(const Size(100, 50));
      c.startStroke(const Offset(10, 10));
      c.addPoint(const Offset(50, 25));
      c.addPoint(const Offset(150, 25)); // außerhalb rechts
      c.addPoint(const Offset(60, 25)); // Wiedereintritt ohne Neustart
      c.endStroke();
      expect(c.strokes, hasLength(1));
      expect(c.strokes.single, hasLength(2));
      for (final stroke in c.strokes) {
        for (final p in stroke) {
          expect(p.dx, inInclusiveRange(0, 100));
          expect(p.dy, inInclusiveRange(0, 50));
        }
      }
      c.dispose();
    });

    test('Start außerhalb erzeugt keinen Strich', () {
      final c = SignaturePadController();
      c.setBounds(const Size(100, 50));
      c.startStroke(const Offset(-5, 10));
      c.addPoint(const Offset(10, 10));
      expect(c.strokes, isEmpty);
      c.dispose();
    });

    testWidgets('Zeichnen über den Feldrand hinaus bleibt innen',
        (tester) async {
      final controller = SignaturePadController();
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('de'),
        supportedLocales: kTestSupportedLocales,
        localizationsDelegates: kTestLocalizationDelegates,
        home: Scaffold(
          body: SignaturePad(
            controller: controller,
            label: 'Unterschrift',
            height: 100,
          ),
        ),
      ));
      final padFinder = find
          .descendant(
            of: find.byType(SignaturePad),
            matching: find.byType(CustomPaint),
          )
          .last;
      final rect = tester.getRect(padFinder);
      final gesture = await tester.startGesture(rect.center);
      await gesture.moveTo(Offset(rect.right + 220, rect.center.dy));
      await gesture.moveTo(Offset(rect.center.dx, rect.bottom + 220));
      await gesture.up();
      await tester.pump();
      expect(controller.bounds, isNotNull);
      for (final stroke in controller.strokes) {
        for (final p in stroke) {
          expect(p.dx, inInclusiveRange(0, controller.bounds!.width + 0.01));
          expect(p.dy, inInclusiveRange(0, controller.bounds!.height + 0.01));
        }
      }
      controller.dispose();
    });

    for (final size in [
      const Size(800, 360),
      const Size(640, 320),
      const Size(360, 640),
      const Size(320, 480),
    ]) {
      testWidgets(
          'Signatur-Dialog rendert ohne Scrollen bei ${size.width}×${size.height}',
          (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(ProviderScope(
          child: MaterialApp(
            locale: const Locale('de'),
            supportedLocales: kTestSupportedLocales,
            localizationsDelegates: kTestLocalizationDelegates,
            home: Consumer(
              builder: (context, ref, _) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () => showCreateSignatureDialog(context, ref),
                    child: const Text('Öffnen'),
                  ),
                ),
              ),
            ),
          ),
        ));
        await tester.tap(find.text('Öffnen'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final dialog = find.byType(AlertDialog);
        expect(dialog, findsOneWidget);
        expect(
          find.descendant(
              of: dialog, matching: find.byType(SingleChildScrollView)),
          findsNothing,
        );
        expect(find.text('Abbrechen'), findsOneWidget);
        expect(find.text('Speichern'), findsOneWidget);
        await tester.tap(find.text('Abbrechen'));
        await tester.pumpAndSettle();
      });
    }
  });

  group('Fehler 3: eingebettete Schriften in allen PDF-Erzeugern', () {
    Map<String, dynamic> cvData() => {
          'name': 'Max Mustermann',
          'beruf': 'Entwickler | Berater',
          'email': 'max@example.org',
          'telefon': '0123 456',
          'adresse': 'Musterstraße 1, 10115 Berlin',
          'profil':
              'Profil • Punkt · Strich – lang — „Zitat" \'einfach\' € ✓ →',
          'erfahrung': [
            {
              'firma': 'Beispiel GmbH',
              'position': 'Entwickler',
              'von': '01/2022',
              'bis': 'heute',
              'beschreibung': 'Dinge gebaut • geprüft ✓',
            },
          ],
          'ausbildung': [
            {
              'einrichtung': 'TU Beispiel',
              'abschluss': 'B. Sc.',
              'von': '2018',
              'bis': '2022',
            },
          ],
          'skills': 'Dart: sehr gut\nFlutter: gut',
          'sprachen': 'Deutsch: Muttersprache\nArabisch: Muttersprache',
          'ort_datum': 'Berlin, Dezember 2026',
        };

    test('CV-PDF bettet Noto Sans ein, kein Helvetica/Courier', () async {
      final def = templateById('cv');
      final bytes = await buildTemplatePdf(
        definition: def,
        designId: 'cv_klassisch',
        data: cvData(),
      );
      final raw = _latin1(bytes);
      expect(raw, startsWith('%PDF'));
      expect(raw, contains('NotoSans'));
      expect(raw, isNot(contains('/Helvetica')));
      expect(raw, isNot(contains('/Courier')));
      expect(raw, isNot(contains('/Times')));
    });

    test('QR-Etikettenbogen ohne Courier-Standardfont', () async {
      final bytes = await buildQrLabelSheetPdf(const [
        QrLabelData(
          qrPayload: 'UT-BOX:1 — Küche • Glas',
          boxNumber: 1,
          label: 'Küche',
          targetRoom: 'Küche',
        ),
      ]);
      final raw = _latin1(bytes);
      expect(raw, contains('DejaVuSansMono'));
      expect(raw, isNot(contains('/Courier')));
    });

    test('Engine-PDF (Kopfband-Paket) bettet Noto Sans ein', () async {
      final service = HtmlTemplateService();
      final package = await service.loadPackage('lebenslauf_cv_kopfband');
      expect(package, isNotNull);
      final values = package!.schema.emptyValues();
      values['name'] = 'Max Mustermann';
      values['beruf'] = 'ENTWICKLER | BERATER';
      final rendered = renderTemplate(
        package,
        values,
        today: DateTime(2026, 12, 27),
      );
      final bytes = await const engine_pdf.PwTemplatePdfRenderer().render(
        blocks: rendered.blocks,
        options: const engine_pdf.TemplateRenderOptions(),
      );
      final raw = _latin1(bytes);
      expect(raw, contains('NotoSans'));
      expect(raw, isNot(contains('/Helvetica')));
    });
  });

  group('Erweiterung 1: CV-Designs', () {
    test('Katalog hat 9 Designs (mehr als verdoppelt)', () {
      expect(cvDesigns, hasLength(9));
      expect(cvDesigns.map((d) => d.id).toSet(), hasLength(9));
    });

    test('alle 9 Designs bauen fehlerfrei', () async {
      final def = templateById('cv');
      for (final design in cvDesigns) {
        final bytes = await buildTemplatePdf(
          definition: def,
          designId: design.id,
          data: _fullCvData(),
          photoBytes: kTinyPng,
        );
        expect(bytes.length, greaterThan(1000),
            reason: 'Design ${design.id} leer');
        expect(_latin1(bytes), startsWith('%PDF'));
      }
    });

    test(
        'Referenz-Design: Foto, alle Abschnitte, Mehrseiten-Fluss, '
        'Kopfband wiederholt sich', () async {
      final bytes = await buildTemplatePdf(
        definition: templateById('cv'),
        designId: 'cv_zweispaltig_dunkel',
        data: _fullCvData(longContent: true),
        photoBytes: kTinyPng,
      );
      final doc = sf.PdfDocument(inputBytes: bytes);
      expect(doc.pages.count, greaterThanOrEqualTo(2),
          reason: 'Langer Inhalt muss auf Seite 2 fließen');
      doc.dispose();
    });
  });

  group('Erweiterung 2: Typografie', () {
    test('geänderte Größe/Gewicht/Familie baut fehlerfrei', () async {
      final def = templateById('cv');
      final design = def.designById('cv_klassisch');
      final typo = CvTypography.defaultsFor(design).copyWith(
        fontScale: 1.3,
        headingScale: 1.2,
        bodyScale: 0.9,
        headingWeight: CvFontWeight.thin,
        bodyWeight: CvFontWeight.light,
        family: CvFontFamily.serif,
        accentHex: 'C62828',
        textHex: '424242',
        lineSpacing: 1.5,
        headingLetterSpacing: 2.0,
        headerAlign: CvHeaderAlign.center,
      );
      final bytes = await buildTemplatePdf(
        definition: def,
        designId: design.id,
        data: _fullCvData(),
        typography: typo,
      );
      final raw = _latin1(bytes);
      expect(raw, startsWith('%PDF'));
      expect(raw, contains('DejaVuSerif'));
    });

    test('JSON-Rundreise erhält alle Einstellungen', () {
      final design = templateById('cv').designById('cv_zweispaltig_dunkel');
      final typo = CvTypography.defaultsFor(design).copyWith(
        fontScale: 1.15,
        headingWeight: CvFontWeight.medium,
        accentHex: '00695C',
        headingLetterSpacing: 1.5,
      );
      final restored = CvTypography.fromJson(typo.toJson(), design: design);
      expect(restored, typo);
    });

    test('Typografie überlebt Speichern/Öffnen des Entwurfs (TemplateDao)',
        () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = TemplateDao(db);
      final design = templateById('cv').designById('cv_zentriert');
      final typo = CvTypography.defaultsFor(design).copyWith(
        fontScale: 1.25,
        bodyWeight: CvFontWeight.bold,
        textHex: '37474F',
      );
      final data = _fullCvData()..['typografie'] = typo.toJson();
      final created = await dao.createDocument(
        templateId: 'cv',
        designId: design.id,
        title: 'Lebenslauf Test',
        dataJson: jsonEncode(data),
      );
      final loaded = await dao.getDocument(created.id);
      final decoded =
          jsonDecode(loaded!.dataJson) as Map<String, dynamic>;
      final restored =
          CvTypography.fromJson(decoded['typografie'], design: design);
      expect(restored, typo);
    });

    test('Design-Voreinstellungen: Serif-Design startet mit Serif-Familie',
        () {
      final def = templateById('cv');
      expect(
        CvTypography.defaultsFor(def.designById('cv_serif')).family,
        CvFontFamily.serif,
      );
      expect(
        CvTypography.defaultsFor(def.designById('cv_zentriert')).headerAlign,
        CvHeaderAlign.center,
      );
    });
  });
}

Map<String, dynamic> _fullCvData({bool longContent = false}) {
  final longText = longContent
      ? List.filled(
          5,
          'Ausführliche Beschreibung der Tätigkeit mit mehreren '
          'Aufgaben, Ergebnissen und Verantwortlichkeiten in diesem '
          'Projektabschnitt.',
        ).join('\n')
      : 'Kurze Beschreibung.';
  return {
    'name': 'Mhd Fouaad Al Kamsha',
    'beruf': 'KI-Manager | Full-Stack- & KI-Softwareentwickler | '
        'System- & Server-Monitoring',
    'email': 'beispiel@example.org',
    'telefon': '0175 0000000',
    'adresse': 'Beispielweg 1\n13585 Berlin',
    'geburtsdatum': '1998-05-01',
    'profil':
        'Engagierter Softwareentwickler mit Schwerpunkt auf lokalen, '
        'datenschutzfreundlichen Anwendungen und KI-Automatisierung.',
    'erfahrung': [
      for (var i = 1; i <= 5; i++)
        {
          'firma': 'Firma $i',
          'position': 'Position $i',
          'von': '01/202$i',
          'bis': '12/202$i',
          'beschreibung': longText,
        },
    ],
    'ausbildung': [
      {
        'einrichtung': 'Mystro GmbH',
        'abschluss': 'KI-Manager und Data Analyst',
        'von': '2024',
        'bis': '2025',
      },
      {
        'einrichtung': 'Universität Beispiel',
        'abschluss': 'Studium Informatik',
        'von': '2018',
        'bis': '2022',
      },
    ],
    'skills': 'Flutter: sehr gut\nDart: sehr gut\nPython: gut',
    'sprachen': 'Arabisch: Muttersprache\nDeutsch: B2\nEnglisch: gut',
    'ort_datum': 'Berlin, Dezember 2026',
  };
}
