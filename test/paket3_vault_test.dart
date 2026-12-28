import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:umzugtresor/core/database/daos/settings_dao.dart';
import 'package:umzugtresor/core/database/daos/template_dao.dart';
import 'package:umzugtresor/core/database/daos/vault_dao.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/notifications/reminder_scheduler.dart';
import 'package:umzugtresor/core/pdf/emergency_pdf.dart';
import 'package:umzugtresor/features/vault/application/reminder_sync.dart';
import 'package:umzugtresor/features/vault/domain/document_links.dart';
import 'package:umzugtresor/core/utils/user_message.dart';

/// Scheduler-Doppel wie in reminders_test.dart / paket3_foundation_test.dart:
/// hält die geplanten Benachrichtigungen als `entityType|entityId|key`
/// und zusätzlich die Titel der Planungs-Aufrufe.
class _FakeReminderScheduler extends ReminderScheduler {
  _FakeReminderScheduler() : super(FlutterLocalNotificationsPlugin());

  final Set<String> active = {};
  final List<String> titles = [];
  bool permissionGranted = true;

  static String _key(String entityType, String entityId, String key) =>
      '$entityType|$entityId|$key';

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<void> scheduleDeadline({
    required ReminderRequest request,
    required List<int> leadDays,
  }) async {
    titles.add(request.title);
    for (final lead in leadDays) {
      active.add(_key(request.entityType, request.entityId,
          ReminderScheduler.leadDaysKey(lead)));
    }
  }

  @override
  Future<void> scheduleReminderDates({
    required ReminderRequest request,
    required Map<String, DateTime> datesByKey,
  }) async {
    titles.add(request.title);
    for (final key in datesByKey.keys) {
      active.add(_key(request.entityType, request.entityId, key));
    }
  }

  @override
  Future<void> cancelForEntity({
    required String entityType,
    required String entityId,
    required List<String> leadKeys,
  }) async {
    for (final key in leadKeys) {
      active.remove(_key(entityType, entityId, key));
    }
  }

  @override
  Future<void> cancelAll() async => active.clear();
}

String _pdfText(Uint8List bytes) {
  final doc = PdfDocument(inputBytes: bytes);
  try {
    // Der Extraktor trennt Wörter/Zeilen mit \r\n — auf Leerzeichen
    // normalisieren, damit Mehrwort-Angaben als Ganzes prüfbar sind.
    return PdfTextExtractor(doc)
        .extractText()
        .replaceAll(RegExp(r'\s+'), ' ');
  } finally {
    doc.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late VaultDao dao;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    dao = VaultDao(db);
  });
  tearDown(() async => db.close());

  group('DocumentLinks (DAO)', () {
    test('Anlegen, Nachbarn in beide Richtungen laden, Löschen', () async {
      final a = await dao.addDocument(title: 'Mietvertrag');
      final b = await dao.addDocument(title: 'Nachtrag 1');
      final c = await dao.addDocument(title: 'Rechnung Kaution');

      final link = await dao.addDocumentLink(
        fromDocumentId: a.id,
        toDocumentId: b.id,
        relation: documentLinkRelationSupplement,
        label: 'Nachtrag Nr. 1',
      );
      await dao.addDocumentLink(
        fromDocumentId: a.id,
        toDocumentId: c.id,
        relation: documentLinkRelationInvoice,
      );

      final forA = await dao.linksForDocument(a.id);
      expect(forA, hasLength(2));
      final forB = await dao.linksForDocument(b.id);
      expect(forB, hasLength(1));
      expect(forB.single.fromDocumentId, a.id);
      expect(forB.single.relation, documentLinkRelationSupplement);
      expect(forB.single.label, 'Nachtrag Nr. 1');

      await dao.deleteDocumentLink(link.id);
      expect(await dao.linksForDocument(a.id), hasLength(1));
      expect(await dao.linksForDocument(b.id), isEmpty);
    });

    test('Selbstverweis wird abgelehnt', () async {
      final a = await dao.addDocument(title: 'Vertrag');
      await expectLater(
        dao.addDocumentLink(fromDocumentId: a.id, toDocumentId: a.id),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errLinkSelfReference')),
      );
      expect(await dao.allDocumentLinks(), isEmpty);
    });

    test('Zyklus wird abgelehnt (A→B→C, dann C→A)', () async {
      final a = await dao.addDocument(title: 'A');
      final b = await dao.addDocument(title: 'B');
      final c = await dao.addDocument(title: 'C');
      await dao.addDocumentLink(fromDocumentId: a.id, toDocumentId: b.id);
      await dao.addDocumentLink(fromDocumentId: b.id, toDocumentId: c.id);
      await expectLater(
        dao.addDocumentLink(fromDocumentId: c.id, toDocumentId: a.id),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errLinkCycle')),
      );
      // Auch C→B wäre ein Kreis (B→C→B) und wird abgelehnt.
      await expectLater(
        dao.addDocumentLink(fromDocumentId: c.id, toDocumentId: b.id),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errLinkCycle')),
      );
      expect(await dao.allDocumentLinks(), hasLength(2));
    });

    test('Dublette (gleiche Richtung + Relation) wird abgelehnt', () async {
      final a = await dao.addDocument(title: 'A');
      final b = await dao.addDocument(title: 'B');
      await dao.addDocumentLink(
        fromDocumentId: a.id,
        toDocumentId: b.id,
        relation: documentLinkRelationInvoice,
      );
      await expectLater(
        dao.addDocumentLink(
          fromDocumentId: a.id,
          toDocumentId: b.id,
          relation: documentLinkRelationInvoice,
        ),
        throwsA(isA<UserMessageException>()
            .having((e) => e.key, 'key', 'errLinkDuplicate')),
      );
      // Andere Relation auf dasselbe Ziel ist dagegen zulässig.
      await dao.addDocumentLink(
        fromDocumentId: a.id,
        toDocumentId: b.id,
        relation: documentLinkRelationRelated,
      );
      expect(await dao.allDocumentLinks(), hasLength(2));
    });

    test('Dokument löschen entfernt seine Verknüpfungen (Cascade)',
        () async {
      final a = await dao.addDocument(title: 'A');
      final b = await dao.addDocument(title: 'B');
      await dao.addDocumentLink(fromDocumentId: a.id, toDocumentId: b.id);
      await dao.deleteDocument(a.id);
      expect(await dao.allDocumentLinks(), isEmpty);
    });
  });

  group('Stammbaum-Gruppierung (Domain)', () {
    const edges = [
      DocumentLinkEdge(
          id: '1', fromDocumentId: 'a', toDocumentId: 'b', relation: 'supplement'),
      DocumentLinkEdge(
          id: '2', fromDocumentId: 'a', toDocumentId: 'c', relation: 'invoice'),
      DocumentLinkEdge(
          id: '3', fromDocumentId: 'd', toDocumentId: 'a', relation: 'cancellation'),
      DocumentLinkEdge(
          id: '4', fromDocumentId: 'x', toDocumentId: 'y', relation: 'related'),
    ];

    test('gruppiert in „verweist auf" und „wird verwiesen von"', () {
      final groups = groupDocumentLinks('a', edges);
      expect(groups.outgoing.map((e) => e.id), ['1', '2']);
      expect(groups.incoming.map((e) => e.id), ['3']);
      expect(groups.isEmpty, isFalse);
      expect(groupDocumentLinks('z', edges).isEmpty, isTrue);
    });

    test('Erreichbarkeit ist zyklus-sicher', () {
      const cyclic = [
        DocumentLinkEdge(
            id: '1', fromDocumentId: 'a', toDocumentId: 'b', relation: 'related'),
        DocumentLinkEdge(
            id: '2', fromDocumentId: 'b', toDocumentId: 'a', relation: 'related'),
        DocumentLinkEdge(
            id: '3', fromDocumentId: 'b', toDocumentId: 'c', relation: 'related'),
      ];
      expect(reachableDocumentIds('a', cyclic), {'b', 'c'});
      // b→a bei bestehendem a→b wäre ein 2er-Kreis → Ablehnung.
      expect(
        documentLinkRejection(
          fromDocumentId: 'b',
          toDocumentId: 'a',
          relation: 'invoice',
          existing: cyclic.sublist(0, 1),
        ),
        isNotNull,
      );
      // b→c schließt bei nur a→b keinen Kreis → erlaubt.
      expect(
        documentLinkRejection(
          fromDocumentId: 'b',
          toDocumentId: 'c',
          relation: 'invoice',
          existing: cyclic.sublist(0, 1),
        ),
        isNull,
      );
    });
  });

  group('CancellationPackages (DAO)', () {
    test('CRUD inkl. Versandnachweis-Feldern', () async {
      final doc = await dao.addDocument(title: 'Stromvertrag');
      final pkg = await dao.addCancellationPackage(documentId: doc.id);
      expect(pkg.status, 'draft');
      expect(pkg.templateDocumentId, isNull);

      final sentDate = DateTime(2026, 12, 20);
      await dao.updateCancellationPackage(pkg.copyWith(
        status: 'sent',
        sentDate: Value(sentDate.millisecondsSinceEpoch),
        sentVia: 'post',
        trackingNumber: 'RR123456789DE',
        notes: 'Einschreiben Einwurf',
      ));
      final loaded =
          await dao.cancellationPackagesForDocument(doc.id);
      expect(loaded, hasLength(1));
      expect(loaded.single.status, 'sent');
      expect(loaded.single.sentVia, 'post');
      expect(loaded.single.trackingNumber, 'RR123456789DE');
      expect(loaded.single.sentDate, sentDate.millisecondsSinceEpoch);

      await dao.deleteCancellationPackage(pkg.id);
      expect(await dao.cancellationPackagesForDocument(doc.id), isEmpty);
    });

    test('Template-Löschung setzt templateDocumentId auf NULL (SET NULL)',
        () async {
      final doc = await dao.addDocument(title: 'Fitnessstudio');
      final template = await TemplateDao(db).createDocument(
        templateId: 'kuendigung_vertrag',
        designId: 'standard',
        title: 'Kündigung Fitnessstudio',
        dataJson: '{}',
      );
      final pkg = await dao.addCancellationPackage(
        documentId: doc.id,
        templateDocumentId: template.id,
      );
      expect(pkg.templateDocumentId, template.id);

      await TemplateDao(db).deleteDocument(template.id);
      final loaded = await dao.getCancellationPackage(pkg.id);
      expect(loaded, isNotNull);
      expect(loaded!.templateDocumentId, isNull);
    });

    test('Vertrag löschen entfernt seine Pakete (Cascade)', () async {
      final doc = await dao.addDocument(title: 'Internetvertrag');
      await dao.addCancellationPackage(documentId: doc.id);
      await dao.deleteDocument(doc.id);
      expect(
        await db.select(db.cancellationPackages).get(),
        isEmpty,
      );
    });
  });

  group('Garantie-/Gewährleistungs-Erinnerungen', () {
    late _FakeReminderScheduler scheduler;
    late ReminderSync sync;

    setUp(() {
      scheduler = _FakeReminderScheduler();
      sync = ReminderSync(
        scheduler: scheduler,
        vaultDao: dao,
        settingsDao: SettingsDao(db),
      );
    });

    DateTime future() => DateTime.now().add(const Duration(days: 60));

    test('Nur warrantyUntil: Garantie-Reihe wird geplant, keine '
        'Vertragsende-Reihe', () async {
      final doc = await dao.addDocument(
        title: 'Waschmaschine',
        warrantyUntil: future(),
        reminderEnabled: true,
      );
      expect(await sync.syncDocument(doc), isTrue);
      expect(
        scheduler.active,
        containsAll([
          'document_warranty|${doc.id}|14_days',
          'document_warranty|${doc.id}|3_days',
        ]),
      );
      expect(
        scheduler.active.where((k) => k.startsWith('document|')),
        isEmpty,
      );
      expect(
        scheduler.titles,
        contains('Garantie läuft aus: Waschmaschine'),
      );
    });

    test('Nur guaranteeUntil: Gewährleistungs-Reihe mit ehrlichem Titel',
        () async {
      final doc = await dao.addDocument(
        title: 'Sofa',
        guaranteeUntil: future(),
        reminderEnabled: true,
      );
      await sync.syncDocument(doc);
      expect(
        scheduler.active,
        containsAll([
          'document_guarantee|${doc.id}|14_days',
          'document_guarantee|${doc.id}|3_days',
        ]),
      );
      expect(
        scheduler.titles,
        contains('Gewährleistung (eigene Angabe) endet: Sofa'),
      );
    });

    test('Vertragsende + Garantie: beide Reihen werden geplant', () async {
      final doc = await dao.addDocument(
        title: 'Handyvertrag',
        contractEndDate: future(),
        warrantyUntil: future(),
        reminderEnabled: true,
      );
      await sync.syncDocument(doc);
      expect(scheduler.active,
          contains('document|${doc.id}|14_days'));
      expect(scheduler.active,
          contains('document_warranty|${doc.id}|14_days'));
    });

    test('Inaktives Dokument: nichts wird geplant', () async {
      final doc = await dao.addDocument(
        title: 'Alter Vertrag',
        warrantyUntil: future(),
        guaranteeUntil: future(),
        reminderEnabled: true,
      );
      final cancelled = doc.copyWith(status: 'cancelled');
      await sync.syncDocument(cancelled);
      expect(scheduler.active, isEmpty);

      final noReminder = await dao.addDocument(
        title: 'Ohne Erinnerung',
        warrantyUntil: future(),
        reminderEnabled: false,
      );
      await sync.syncDocument(noReminder);
      expect(scheduler.active, isEmpty);
    });

    test('cancelDocumentReminders räumt Garantie-/Gewährleistungs-'
        'Reihen ab', () async {
      final doc = await dao.addDocument(
        title: 'Fernseher',
        warrantyUntil: future(),
        guaranteeUntil: future(),
        reminderEnabled: true,
      );
      await sync.syncDocument(doc);
      expect(scheduler.active, isNotEmpty);
      await sync.cancelDocumentReminders(doc.id, const []);
      expect(scheduler.active, isEmpty);
    });

    test('Erneutes syncDocument nach Entfernen des Datums räumt ab',
        () async {
      final doc = await dao.addDocument(
        title: 'Laptop',
        warrantyUntil: future(),
        reminderEnabled: true,
      );
      await sync.syncDocument(doc);
      expect(scheduler.active, isNotEmpty);
      final cleared = doc.copyWith(warrantyUntil: const Value(null));
      await sync.syncDocument(cleared);
      expect(scheduler.active, isEmpty);
    });

    test('documentsWithReminders + rescheduleAll verlieren Garantie-'
        'Dokumente ohne Vertragsende nicht', () async {
      final doc = await dao.addDocument(
        title: 'Kühlschrank',
        warrantyUntil: future(),
        reminderEnabled: true,
      );
      final listed = await dao.documentsWithReminders();
      expect(listed.map((d) => d.id), contains(doc.id));

      await sync.rescheduleAll();
      expect(
        scheduler.active,
        contains('document_warranty|${doc.id}|14_days'),
      );
    });
  });

  group('ICE-Export „Nur Notkontakte"', () {
    const data = EmergencyCardData(
      fullName: 'Fouaad Testperson',
      bloodType: 'ABpositivGeheim',
      allergies: 'ErdnussAllergieGeheim',
      medications: 'MedikamentGeheim',
      emergencyContact1: 'Max Muster 0123456789',
      emergencyContact2: 'Erika Muster 0987654321',
      healthInsurance: 'VersicherungGeheim',
      policyNumber: 'PolicenNrGeheim',
      notes: 'NotizGeheim',
    );

    test('Reduzierte Karte enthält Kontakte, aber keine Gesundheitsdaten',
        () async {
      final bytes = await buildEmergencyContactsPdf(data);
      final text = _pdfText(bytes);
      expect(text, contains('Max Muster'));
      expect(text, contains('Erika Muster'));
      expect(text, contains('Fouaad Testperson'));
      expect(text, contains('Nur Notkontakte'));
      expect(text, isNot(contains('ABpositivGeheim')));
      expect(text, isNot(contains('ErdnussAllergieGeheim')));
      expect(text, isNot(contains('MedikamentGeheim')));
      expect(text, isNot(contains('VersicherungGeheim')));
      expect(text, isNot(contains('PolicenNrGeheim')));
      expect(text, isNot(contains('NotizGeheim')));
    });

    test('Vollständige Karte enthält weiterhin alle Angaben', () async {
      final bytes = await buildEmergencyCardPdf(data);
      final text = _pdfText(bytes);
      expect(text, contains('Max Muster'));
      expect(text, contains('ABpositivGeheim'));
      expect(text, contains('MedikamentGeheim'));
    });
  });
}
