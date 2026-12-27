# Architektur: HTML/CSS-Vorlagen-Engine (v1.5.0)

> Dieses Dokument hält die **Architekturentscheidung** zur lokalen
> HTML/CSS-Vorlagen- & Editor-Engine fest (Begründung, Vergleich,
> verworfene Alternativen). Die verbindliche Produktspezifikation
> bleibt `docs/SPEC.md` (dort §10.12); dieses Dokument ergänzt sie um
> das „Warum", ohne eigene abweichende Regeln einzuführen.

## Entscheidung in einem Satz

Die Engine rendert HTML/CSS-Vorlagen **ohne WebView und ohne neue
Dependency**: Ein eigener, eingeschränkter HTML-Parser und eine
CSS-Teilmenge überführen jede Vorlage in ein internes, nativ
darstellbares **Blockmodell**, aus dem die App-Vorschau (Flutter) und
der PDF-Export (vorhandenes `pdf`-Paket hinter der Schnittstelle
`TemplatePdfRenderer`) gespeist werden — Schema, Sanitizing und
Schwarz-Weiß-Regeln sind reines Dart und vollständig testbar.

## Bausteine

| Schicht | Datei(en) | Aufgabe |
|---|---|---|
| Schema | `lib/core/templates/template_schema.dart` | Paket-Schema parsen/validieren (Feldtypen, Pflicht, Optionen, Spalten, `min`/`max`), Werte gegen das Schema prüfen |
| Sanitizing | `lib/core/templates/html_sanitizer.dart` | Eigener toleranter HTML-Parser; Sicherheitsgrenze (Ablehnung/Bereinigung, siehe SPEC §10.12) |
| CSS | `lib/core/templates/template_css.dart` | Eingeschränkter CSS-Parser (Element-/Klassen-Selektoren, `@media print`, `@page`, lokales `@font-face`), Kaskade, `ResolvedStyle`, strikte B/W-Transformation |
| Blockmodell | `lib/core/templates/block_model.dart` | Überschrift/Absatz/Tabelle/Liste/Signatur/Trennlinie/Seitenumbruch; Live-Edit-Operationen; JSON-Snapshot; Klartext für FTS5 |
| Engine | `lib/core/templates/template_engine.dart` | Paket laden (Schema + Sanitizing + CSS), Platzhalter ersetzen, `data-repeat`-Tabellen, Signatur-Blöcke, Warnungen statt stiller Fehler |
| Renderer | `lib/core/templates/template_pdf.dart` | `PwTemplatePdfRenderer` hinter `TemplatePdfRenderer`: A4-Mehrseiter, Fußzeile, Signaturbilder, B/W-Option |
| Pakete | `lib/core/templates/template_package_store.dart`, `assets/templates/<id>/` | ZIP-Extraktion (Dateien dürfen in einem Unterordner liegen), Import-Store im lokalen App-Speicher |
| App-Schicht | `lib/features/html_templates/` | Service (Entwürfe in `template_documents`, FTS5-Index, Vorbelegungen aus Übergabe/Umzug), Editor mit drei Modi, native Block-Vorschau, Vorlagen-Home-Sektion |

## Vergleich: gewählter Weg vs. Alternativen

Bewertungskriterien (harte Grenzen des Projekts): 100 % offline und
netzfrei erzwingbar; kein Tracking/keine Analytics; Renderer darf
keine Navigation/kein Netz auslösen können; Testbarkeit der Logik;
Aufwand/Lizenz; Qualität der PDF-Ausgabe (A4, Ränder, Umbrüche, B/W).

### Gewählt: lokale HTML/CSS-Vorlagen + eigenes Blockmodell

- **Netzfreiheit by construction:** Es gibt keine Komponente, die
  eine URL laden könnte — der Parser lehnt externe Referenzen ab,
  bevor irgendetwas gerendert wird. Das ist stärker als eine
  Laufzeit-Sperre (CSP o. Ä.), weil es nichts zu umgehen gibt.
- **Testbarkeit:** Schema, Sanitizing, CSS/B&W und Block-Operationen
  sind reines Dart ohne Plattformkanäle — die Engine-Tests decken sie
  ab; seit Paket 2 (v1.6.0) prüft ein automatischer Katalog-Test alle
  58 gebündelten Pakete (Dateien, Schema, Sicherheitsgrenze, Rendern,
  S/W-PDF, Rechts-Hinweise, Registrierung) bei jedem Lauf mit.
- **Ein Modell, zwei Ausgabekanäle:** Vorschau (nativ, schnell,
  barrierearm) und PDF teilen sich das Blockmodell — was man sieht,
  ist was gedruckt wird, ohne WebView-Rendering dazwischen.
- **Erweiterbarkeit:** Neue Pakete sind Dateien, kein Code; der
  Renderer ist hinter einer Schnittstelle austauschbar.
- **Preis:** Die CSS-Teilmenge ist bewusst klein (keine
  Nachfahren-Selektoren, kein `colspan`); die PDF-Schriften sind seit
  v1.5.1 die eingebetteten Schriften der zentralen Schrift-Strategie
  (SPEC §10.13) — die frühere WinAnsi-Grenze ist damit behoben,
  arabisches Shaping/RTL bleibt eine Grenze des `pdf`-Pakets.

### Verworfen: WebView-basiertes Rendering (z. B. `printing.convertHtml`, `flutter_widget_from_html`, InAppWebView)

- `printing.convertHtml` nutzt auf Android die Plattform-WebView:
  eine vollwertige Browser-Engine im Prozess — Netz-/Navigations-
  fläche müsste per Plattform-Code abgeriegelt werden und wäre in
  Unit-Tests nicht prüfbar. Das widerspricht der harten Grenze
  „Renderer blockt Netz/Navigation strikt" als *garantierbare*
  Eigenschaft.
- HTML-Widget-Bibliotheken ziehen große Dependency-Bäume nach sich,
  rendern aber kein druckfertiges A4-PDF (Seitenumbrüche, `@page`,
  `@media print` nur teilweise) — der Exportweg müsste trotzdem
  selbst gebaut werden.
- Ergebnis: mehr Angriffsfläche, weniger Kontrolle, schlechtere
  Testbarkeit — bei keinem Qualitätsgewinn für die fünf
  Dokumenttypen dieser App.

### Verworfen: externe „Word-PDF"-Bibliotheken für die Vorlagen-Engine

- **Syncfusion (`syncfusion_flutter_pdf`, vorhanden):** stark für
  strukturelles PDF-Editieren (§10.7) und Textmessung (§10.11), aber
  kein HTML/CSS-Renderer — es besitzt kein Layout-Modell für
  fließende Dokumente mit Tabellen und Druckregeln.
- **`pdf_document` (Spike zu v1.4.0):** strukturelles Text-Ersetzen
  in bestehenden PDFs; am echten Skia/CID-Testdokument gescheitert
  (Matcher komponiert Einzel-Glyphen-Läufe nicht) und ohnehin kein
  Vorlagen-Renderer. Für diesen Zweck nicht geeignet.
- **MuPDF/iText u. a.:** AGPL-/kommerzielle Lizenz bzw. native
  Schwergewichte — unvereinbar mit dem freien, offline
  reproduzierbaren Build dieses Projekts.
- Das vorhandene `pdf`-Paket (`pw`) dagegen ist reines Dart,
  lizenzsauber, bereits im Projekt verankert und reicht für das
  Blockmodell vollständig aus — es rendert hinter der Schnittstelle,
  nicht als Architektur.

## Sicherheitsgrenze (Kurzfassung, verbindlich SPEC §10.12)

Abgelehnt werden u. a.: `<script>`, `<link>`, `<form>`, `<iframe>`,
Medien-/SVG-Tags, `on*`-Handler, jede externe Referenz (Schema oder
`//`) in Attributen, `@import` und externe `url()` im CSS. Bereinigt
werden unbekannte Tags (neutrale Container), `<style>`-Blöcke,
Inline-Styles und `<img>`. Geprüft wird beim ZIP-Import **und** bei
jedem Laden eines Pakets; Schriften nur lokal (`@font-face` mit
lokaler Quelle, Abbildung auf die eingebetteten Schriften, §10.13).

## Datenhaltung

Kein neues DB-Schema: Entwürfe liegen in `template_documents`
(`template_id = 'html:<paket_id>'`, `design_id = 'html_engine'`,
`data_json` = `{engine, packageId, values, blocks?, renderMode}`).
Der extrahierte Klartext wird über den bestehenden `SearchDao` in
der FTS5-Tabelle indexiert (`entity_type = 'template_doc'`). Das
abgeleitete PDF geht über die bestehenden Wege in den Tresor
(`vault_documents`) und ist dort mit den PDF-Werkzeugen (§10.4,
§10.5, §10.7) weiterbearbeitbar. Exporte laufen ausschließlich über
SAF/Share-Sheet.

## Bekannte Grenzen

- Eingebettete Schriften (seit v1.5.1, §10.13): • · – — „ " ' ' € ✓ →
  rendern korrekt; arabisches Shaping/RTL ist in diesem PDF-Renderer
  weiterhin nicht darstellbar (Glyphen unverbunden).
- CSS-Teilmenge: keine Nachfahren-Selektoren, Inline-Formatierung
  nur Fett/Kursiv, kein `colspan`; `page-break-inside: avoid` wird
  geparst, vom Mehrseiten-Renderer nicht garantiert.
- Diese Grenzen sind bewusst dokumentiert statt versteckt; wer mehr
  braucht (echter Word-Editor inkl. arabischer Schrift), nutzt das
  dafür vorgesehene Paket F.

## Verträge für Folgepakete (`lib/core/contracts/`, Paket 4)

`lib/core/contracts/` enthält abhängigkeitsfreie Schnittstellen-Verträge für noch nicht gebaute Folgepakete: `editor/` (Dokument-Modell `RichDocument`/`TableBlock`, `UtdocStore`, `DocumentExportPort` für Paket F), `ocr/` (`OcrPort`, hOCR-artiges `OcrResult`-Modell) und `l10n/` (`TermAidEntry`, `TermAidPort` für die Begriffshilfe). Regeln: Verträge sind reines Dart ohne Flutter-/Paket-Imports (Ausnahme: `dart:typed_data` im OCR-Eingabetyp), sie werden von keinem App-Code importiert, und ihre Modelle sind die einzigen getesteten Teile. Wer ein Folgepaket baut, implementiert die Ports gegen die bestehenden Muster (VaultDao/MediaStore für Ablage, `pdf_fonts.dart` für PDF-Exporte, `saf_export.dart` für die Auslieferung, `user_error.dart` für Fehlertexte) statt neue Wege einzuführen. Verbindliche Fassung: SPEC §10.17.
