/// Verlustfreie Brücke zwischen einfachen Textdokumenten und dem
/// Rich-Text-Modell (Paket F): Beim Öffnen eines TXT-/MD-Dokuments im
/// Editor wird jede Zeile ein Absatz; der Fließtext des Ergebnisses
/// ([RichDocument.plainText]) ist zeilenweise identisch zum Ausgangs-
/// text. Gespeichert wird die Bearbeitung als neues `.utdoc` — das
/// Original bleibt unverändert.
library;

import '../contracts/editor/rich_document.dart';

/// Wandelt reinen Text in ein [RichDocument]: eine Zeile = ein
/// [TextBlock] ohne Attribute. Ein abschließender Zeilenumbruch
/// erzeugt keinen zusätzlichen Leer-Absatz (er beendet nur die letzte
/// Zeile); ein leerer Text ergibt einen leeren Absatz.
RichDocument textToRichDocument(String text, {required String title}) {
  var lines = text.split('\n');
  if (lines.length > 1 && lines.last.isEmpty) {
    lines = lines.sublist(0, lines.length - 1);
  }
  return RichDocument(
    title: title,
    blocks: [
      for (final line in lines)
        TextBlock(
          text: line.endsWith('\r')
              ? line.substring(0, line.length - 1)
              : line,
        ),
    ],
  );
}
