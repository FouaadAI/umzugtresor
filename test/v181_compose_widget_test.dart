/// Reparatur-Runde v1.8.1 (Spezifikation §10.18): Widget-Tests für
/// die Textfeld-Transparenz in „PDF erstellen" (Punkt a).
///
/// Ein langer eingefügter Text zeigt im Eingabe-Dialog live seine
/// Kennzahlen plus den Hinweis, dass immer der vollständige Text
/// übernommen und exportiert wird; in der Element-Liste steht der
/// Umfang als Untertitel; die Auswahl-Info zeigt Zeichen/Wörter,
/// die umbrochenen Zeilen, eine Seiten-Schätzung und eine
/// aufklappbare Volltext-Vorschau.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'test_wrap.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umzugtresor/features/vault/presentation/pdf_compose_screen.dart';

void main() {
  testWidgets('PDF erstellen: Zähler, Export-Hinweis und Volltext-Vorschau '
      'für lange Texte (§10.18a)', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          locale: Locale('de'),
          supportedLocales: kTestSupportedLocales,
          localizationsDelegates: kTestLocalizationDelegates,
          home: PdfComposeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Textblock-Dialog öffnen und einen langen Text einfügen
    // (100 × „Wort " = 500 Zeichen, 100 Wörter, 1 Zeile).
    await tester.tap(find.text('Textblock'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    final dialogField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(dialogField.first, 'Wort ' * 100);
    await tester.pump();
    expect(find.text('500 Zeichen · 100 Wörter · 1 Zeile'), findsOneWidget);
    expect(
      find.textContaining('Es wird immer der vollständige Text '
          'übernommen und exportiert'),
      findsOneWidget,
    );

    // Übernehmen → das Element erscheint in der Liste, der Umfang
    // steht als Untertitel unter dem gekürzten Titel. (Der Dialog
    // trimmt den Text beim Übernehmen: 499 statt 500 Zeichen.)
    await tester.tap(find.text('Übernehmen'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('499 Zeichen · 100 Wörter · 1 Zeile'), findsWidgets);

    // Element auswählen → Auswahl-Info mit Umbruch-/Seiten-Schätzung
    // und aufklappbarer Volltext-Vorschau.
    await tester.tap(find.ancestor(
      of: find.text('Text: Wort Wort Wort Wort Wort…'),
      matching: find.byType(ListTile),
    ));
    await tester.pumpAndSettle();
    expect(find.textContaining('umbrochene Zeilen'), findsOneWidget);
    expect(find.textContaining('füllt ca.'), findsOneWidget);
    expect(find.text('Volltext anzeigen'), findsOneWidget);
    expect(find.byType(SelectableText), findsNothing);

    await tester.tap(find.text('Volltext anzeigen'));
    await tester.pumpAndSettle();
    final selectable = tester.widget<SelectableText>(
      find.byType(SelectableText),
    );
    expect(selectable.data, ('Wort ' * 100).trim());
    expect(find.text('Weniger anzeigen'), findsOneWidget);
  });
}
