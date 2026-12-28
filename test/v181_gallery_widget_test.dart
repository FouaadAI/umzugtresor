// v1.8.1 (§10.18): Galerie — (b) Fachgebiete-Zusammenführung mit
// HTML-Badge und „Sonstiges" für Fremd-Pakete; (c) Scroll-Position
// bleibt über Provider-Rebuilds stabil und über das Öffnen einer
// Vorlage mit Rückkehr (die Galerie-Route bleibt dabei im Stack —
// genau Fouaads Szenario aus dem Gerätetest).
//
// Hinweis zum Harness: Der echte `templateDocumentsProvider` hängt an
// Drift-`watchDocuments()`; dessen Stream-Mechanik hinterlässt im
// Fake-Async-Zone des Widget-Tests einen ausstehenden Timer (die
// Invariante „Timer still pending" schlägt fehl, obwohl alle
// Zusicherungen bestehen). Deshalb wird der Provider hier durch
// einen kontrollierten Stream ersetzt — die Rebuild-Mechanik, um
// die es in (c) geht (StreamProvider-Emission → Consumer-Rebuild),
// bleibt exakt dieselbe.
import 'dart:async';
import 'dart:math' as math;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'test_wrap.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/app/providers.dart';
import 'package:umzugtresor/core/database/database.dart';
import 'package:umzugtresor/core/templates/template_engine.dart';
import 'package:umzugtresor/features/html_templates/application/html_template_service.dart';
import 'package:umzugtresor/features/templates/presentation/templates_home_screen.dart';

class _FakeHtmlService extends HtmlTemplateService {
  _FakeHtmlService(this._packages);

  final List<TemplatePackage> _packages;

  @override
  Future<({List<TemplatePackage> packages, List<String> importErrors})>
      listPackages() async =>
          (packages: _packages, importErrors: const <String>[]);
}

TemplatePackage _pkg(String id, String title, String category,
    {String source = 'asset'}) {
  return TemplatePackage.load(
    html: '<p>{{text}}</p>',
    css: '',
    schemaJson: '{"id":"$id","title":"$title","category":"$category",'
        '"fields":[{"key":"text","label":"Text","type":"multiline"}]}',
    source: source,
  );
}

List<TemplatePackage> _testPackages() => [
      _pkg('lebenslauf_cv', 'Lebenslauf (HTML-Vorlage)', 'Bewerbung & Beruf'),
      _pkg('uebergabe_protokoll', 'Übergabeprotokoll (HTML)', 'Übergabe'),
      _pkg('einladung', 'Einladung (HTML-Vorlage)', 'Finanzen & Alltag'),
      _pkg('fremd_paket', 'Fremd-Paket', 'Exotisch', source: 'import'),
    ];

StreamController<List<TemplateDocumentRow>> _docsController(
    WidgetTester tester) {
  final controller =
      StreamController<List<TemplateDocumentRow>>.broadcast();
  addTearDown(controller.close);
  return controller;
}

List<Override> _overrides(
  AppDatabase db,
  StreamController<List<TemplateDocumentRow>> docs, {
  List<TemplatePackage>? packages,
}) =>
    [
      databaseProvider.overrideWithValue(db),
      htmlTemplateServiceProvider
          .overrideWithValue(_FakeHtmlService(packages ?? _testPackages())),
      templateDocumentsProvider.overrideWith((ref) => docs.stream),
    ];

Future<void> _pumpGallery(
  WidgetTester tester, {
  required AppDatabase db,
  required StreamController<List<TemplateDocumentRow>> docs,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(db, docs),
      child: MaterialApp(
          locale: const Locale('de'),
          supportedLocales: kTestSupportedLocales,
          localizationsDelegates: kTestLocalizationDelegates,
          home: const TemplatesHomeScreen(),
        ),
    ),
  );
  docs.add(const []);
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Finder _listScrollable() => find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );

ScrollPosition _listPosition(WidgetTester tester) =>
    tester.state<ScrollableState>(_listScrollable()).position;

/// Springt schrittweise nach unten, bis [target] gebaut ist (die
/// Liste baut träge — entfernte Karten existieren vorher nicht).
Future<void> _reveal(WidgetTester tester, Finder target) async {
  final position = _listPosition(tester);
  for (var i = 0; i < 80 && target.evaluate().isEmpty; i++) {
    position.jumpTo(math.min(position.pixels + 500, position.maxScrollExtent));
    await tester.pump();
  }
  expect(target, findsWidgets, reason: 'Ziel wurde nicht erreicht');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // Realistische Geräte-Geometrie (1080×2400 physisch, DPR 3.0 →
    // 360×800 logisch): Die Galerie ist damit wie auf einem echten
    // Telefon eine lange, scrollbare Liste.
    final binding = TestWidgetsFlutterBinding.instance;
    binding.platformDispatcher.views.first.physicalSize =
        const Size(1080, 2400);
    binding.platformDispatcher.views.first.devicePixelRatio = 3.0;
  });

  testWidgets('Galerie: Fachgebiete, HTML-Badge und „Sonstiges" (§10.18b)',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpGallery(tester, db: db, docs: _docsController(tester));

    // Die alte getrennte Engine-Sektion existiert nicht mehr; das
    // erste Fachgebiet steht oben und trägt klassische wie
    // Engine-Vorlagen.
    expect(find.text('HTML-Vorlagen (neue Engine)'), findsNothing);
    expect(find.text('Beruf & Bewerbung'), findsOneWidget);

    // Paket-Karte im ersten Fachgebiet: HTML-Badge vorhanden.
    await _reveal(tester, find.text('Lebenslauf (HTML-Vorlage)'));
    final cvCard = find.ancestor(
      of: find.text('Lebenslauf (HTML-Vorlage)'),
      matching: find.byType(Card),
    );
    expect(cvCard, findsOneWidget);
    expect(
      find.descendant(of: cvCard, matching: find.byType(HtmlBadge)),
      findsOneWidget,
    );

    // Duplikat „Einladung": klassische Karte ohne Badge direkt neben
    // der Engine-Karte mit Badge — im selben Fachgebiet.
    await _reveal(tester, find.text('Privat & Feiern'));
    expect(find.text('Privat & Feiern'), findsOneWidget);
    await _reveal(tester, find.text('Einladung (HTML-Vorlage)'));
    final classicCard = find.ancestor(
      of: find.text('Einladung'),
      matching: find.byType(Card),
    );
    expect(classicCard, findsOneWidget);
    expect(
      find.descendant(of: classicCard, matching: find.byType(HtmlBadge)),
      findsNothing,
    );
    final packageCard = find.ancestor(
      of: find.text('Einladung (HTML-Vorlage)'),
      matching: find.byType(Card),
    );
    expect(packageCard, findsOneWidget);
    expect(
      find.descendant(of: packageCard, matching: find.byType(HtmlBadge)),
      findsOneWidget,
    );

    // Fremd-Paket mit unbekannter Kategorie landet unter „Sonstiges"
    // (unterhalb der Überschrift).
    await _reveal(tester, find.text('Fremd-Paket'));
    expect(find.text('Sonstiges'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Fremd-Paket')).dy,
      greaterThan(tester.getTopLeft(find.text('Sonstiges')).dy),
    );
  });

  testWidgets('Scroll-Position überlebt ein Provider-Update (§10.18c)',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final docs = _docsController(tester);
    await _pumpGallery(tester, db: db, docs: docs);

    final position = _listPosition(tester);
    position.jumpTo(600);
    await tester.pump();
    expect(position.pixels, 600);

    // Ein neuer Entwurf ändert den „Meine Dokumente"-Provider → die
    // Liste baut neu. Die Position darf NICHT auf 0 springen.
    docs.add(const [
      TemplateDocumentRow(
        id: 'doc-1',
        templateId: 'cv',
        designId: 'klassisch',
        title: 'Mein Lebenslauf',
        dataJson: '{}',
        createdAt: 0,
        updatedAt: 0,
      ),
    ]);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(_listPosition(tester).pixels, 600);

    // Gegenprobe: Der Rebuild hat wirklich stattgefunden — der neue
    // Entwurf ist am Listenende (Sektion „Meine Dokumente") da.
    final after = _listPosition(tester);
    after.jumpTo(after.maxScrollExtent);
    await tester.pump();
    expect(find.text('Mein Lebenslauf'), findsOneWidget);
  });

  testWidgets(
      'Scroll-Position bleibt nach Vorlage-Öffnen und Zurück erhalten (§10.18c)',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await _pumpGallery(tester, db: db, docs: _docsController(tester));

    // Echte Wischgeste: Die Position entsteht wie bei Fouaad durch
    // Scrollen, nicht durch jumpTo.
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    final before = _listPosition(tester).pixels;
    expect(before, greaterThan(400));

    // Vorlage öffnen (Detail-Route ÜBER der Galerie — die Galerie
    // bleibt im Stack, wie bei go_router) und zurückkehren: Die
    // Position darf nicht auf 0 springen. (Befund am Rande: Eine
    // komplett neu aufgebaute Route bekäme ihre Position NICHT aus
    // PageStorage zurück — jede Route besitzt einen eigenen
    // PageStorage-Bucket, der mit ihr verworfen wird. Deshalb ist
    // das Liegenbleiben im Stack der tragende Mechanismus.)
    final galleryContext = tester.element(find.byType(TemplatesHomeScreen));
    unawaited(Navigator.of(galleryContext).push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('Detailseite')),
      ),
    ));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('Detailseite'), findsOneWidget);

    Navigator.of(galleryContext).pop();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(_listPosition(tester).pixels, closeTo(before, 1));
  });
}
