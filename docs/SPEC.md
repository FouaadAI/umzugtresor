# UmzugTresor — Master-Implementierungsplan, Master-Prompt & Spickzettel

**Version:** 1.14 · **Plattform:** Android (Flutter/Dart) · **Prinzip:** Offline-first, kein Backend, kein Konto, keine Werbung, kein Tracking; **`INTERNET`-Permission nur für die Update-Prüfung** (§13)

> Dieses Dokument ist die verbindliche Spezifikation. Teil A beschreibt das Produkt und die Architektur, Teil B ist der kopierbare Master-Prompt für einen Coding-Agenten, Teil C enthält Spickzettel, Checklisten und Vorlagen. Wo dieses Dokument und eine spätere Idee sich widersprechen, gilt: erst die Nicht-Verhandelbar-Liste (§1), dann der Scope-Schnitt (§3), dann der Rest.

> **Konsolidierung (25.12.2026):** Diese Datei (`docs/SPEC.md`) ist die **einzige verbindliche Spezifikationsquelle** im Repository. Sie vereint den Master-Plan (Teil A–C) mit der früheren `docs/ARCHITECTURE.md`, deren Inhalt als **Anhang D** übernommen wurde; die separate Datei wurde entfernt, damit keine widersprüchlichen Doppelquellen entstehen. Daneben existieren nur noch Auslieferungsdokumente, keine weiteren Spezifikationen: `docs/privacy-policy.html` (Datenschutzerklärung) und `docs/PLAY_STORE_SUBMISSION.md` (Play-Einreichung). **Ergänzung (26.12.2026, v1.5.0):** `docs/ARCHITECTURE.md` existiert wieder — ausschließlich als Entscheidungsdokument zur HTML-Vorlagen-Engine (Architekturvergleich, §10.12); es enthält keine eigenen Regeln und verweist für alles Verbindliche auf diese SPEC.
>
> **Änderungen in Version 1.14 (Dokument- & Tabellen-Paket, 30.12.2026):** Vollständiges modulares Dokument- & Tabellen-System (§10.21): Android-„Öffnen mit…" (ACTION_VIEW/ACTION_EDIT für TXT, MD, CSV, DOCX, PDF) über eine native Brücke in `MainActivity.kt` und einen zentralen `ExternalDocumentRouter` (Kaltstart + laufende Intents), striktes Error-Sanitizing (nur feste Fehler-Codes), Schutzlimits nur für die Öffnen-/Editier-Pipeline (Intent-Kopie 200 MB, editierbarer Text 16 MB, CSV-Grid 200.000 Zellen, DOCX 20.000 Absätze — die Tresor-Ablage selbst bleibt limitfrei, §7.1); kodierungserhaltender TXT-/MD-Editor (UTF-8/UTF-16/Latin-1, BOM/Zeilenenden bleiben, Suche/Ersetzen, Undo/Redo, Speichern in den Tresor oder zurück in die Quell-URI); CSV-Grid-Editor (Delimiter-/Encoding-Erkennung, Sort/Filter, Undo/Redo, OWASP-Formula-Neutralisierung, CSV-/PDF-Export); DOCX-Struktur-Editor auf sicherem ZIP-Leser (Zip-Slip-/Zip-Bomb-Grenzen) und Strukturmodell (Überschriften/Absätze/Listen/Tabellen), Export als DOCX/PDF; ehrliche Legacy-Warnung für .doc/.odt. DB-Schema-Version 6 (§6.4): zwei additive, guard-gesicherte Tabellen (`external_documents`, `external_document_versions`) für Herkunfts-/Versions-Metadaten; Bestand, Hash-Ketten und alle bestehenden Features unverändert. Keine neuen Abhängigkeiten, keine neuen Permissions, keine Workflow-Änderung. App-Version bleibt 2.0.0+13 (Release ordnet Fouaad separat an).
>
> **Änderungen in Version 1.13 (Sprachen-Paket, v2.0.0, 28.12.2026):** Die App ist vollständig mehrsprachig (§10.20): 24 Sprachen (Deutsch als Quelle; Englisch, Arabisch, Bulgarisch, Griechisch, Spanisch, Persisch, Französisch, Kroatisch, Italienisch, Georgisch, Kurdisch (Kurmandschi), Niederländisch, Polnisch, Portugiesisch, Rumänisch, Russisch, Serbisch (Latein), Albanisch, Tschechisch, Türkisch, Ukrainisch, Ungarisch, Vietnamesisch), alle 1.754 UI-Strings über ARB/gen-l10n angebunden und je Sprache vollständig übersetzt (Paritäts- und Platzhalter-Tests), Locale-Auflösung nach §10.17 (Gerätesprache → sonst Englisch, manuelle Wahl in den Einstellungen gewinnt, nie ein Sprachmix), RTL für Arabisch/Persisch, lokalisierte Erinnerungs-Texte, Seed-Inhalte (Checkliste, Räume, Schlüsselarten) in der aktiven Sprache und eine Begriffshilfe mit 34 deutschen Fachbegriffen (deutsches Original + Übersetzung + Erklärung in allen 24 Sprachen). Ehrliche Grenze (§10.20): Die Dokument-Schicht bleibt Deutsch (erzeugte PDFs, die 58 Vorlagen-Pakete, HTML-Dokumente — deutsche Amtspapiere), ebenso die Import-Validierung der deutschen Vorlagen-Pakete und das deutsche Betrags-Eingabeformat; die Anzeige von Datum/Zahl/Geld folgt der UI-Locale. Neuer sichtbarer App-Name „UmzugTresor & Editor" (Android-Label + In-App-Titel; applicationId unverändert, Updates installieren weiter in-place). Keine DB-Migration (Schema bleibt 5). App-Version 2.0.0+13.
>
> **Änderungen in Version 1.12 (Paket F, v1.9.0, 28.12.2026):** Der in §10.17 vorbereitete Word-artige Editor ist gebaut (§10.19): Rich-Text-Editor auf `flutter_quill` exakt 11.5.0 (nur über den Adapter `lib/core/editor/quill_adapter.dart` angefasst), `.utdoc`-Format v1 mit Inline-Läufen (`TextRun`) und eigenem `TableBlock` als erstklassigem Block, Ablage im Tresor über den `UtdocStore`-Port (atomar, mit FTS-Index), Exporte nach PDF (Schriftstrategie §10.13), DOCX (eigener OOXML-Schreiber) und Markdown (exakte Abbildung) — je mit Referenz-Test. Dazu der Gerätetest-Bugfix aus v1.8.1: „PDF erstellen" stürzte bei Zeichen außerhalb der WinAnsi-Tabelle der Standardschriften (z. B. Emoji) im verbindlichen Umbruch ab; die Messung ist jetzt zeichenfest, ein Surrogat-Schutz verhindert halbe Emojis in Umbruchzeilen, und der vermeintlich verschwundene zweite Button ist aufgeklärt (er erscheint seit jeher erst nach erfolgreicher Erstellung — mit dem Fehler also nie). Keine DB-Migration (Schema bleibt 5). App-Version 1.9.0+12.
>
> **Änderungen in Version 1.11 (Reparatur-Runde, v1.8.1, 28.12.2026):** Drei Befunde aus Fouaads v1.8.0-Gerätetest behoben (§10.18), ohne neue Features und ohne DB-Migration (Schema bleibt 5). (1) **Textfeld-Transparenz:** Lange Texte wirkten in Feldern und Listen abgeschnitten, obwohl das PDF den vollen Text enthielt (reine Anzeige-Illusion, kein Datenverlust). Neu: Live-Zähler (Zeichen/Wörter/Zeilen, `lib/core/utils/text_stats.dart` + `LiveTextStats`) an allen Flächen mit langem Fließtext — Textblock-Dialog und Auswahl-Info von „PDF erstellen" (dort zusätzlich umbrochene Zeilen, als „ca." gekennzeichnete Seiten-Schätzung und aufklappbare Volltext-Vorschau), Dokumenttext-Schritt der klassischen Vorlagen, Direkt-Bearbeitung der HTML-Engine (Block-Karten mit Kennzahlen-Zeile, Bearbeiten-Dialoge, mehrzeilige Formularfelder), TXT/MD- und DOCX-Editor (lange Absätze), Ersatztext- und Textblock-Flächen des PDF-Studios. Überall steht der ehrliche Satz, dass immer der vollständige Text übernommen und exportiert wird. Kurze strukturierte Eingaben (Adressen, Notizen) erhalten bewusst keinen Zähler. (2) **Vorlagen & Designs sortiert:** Klassische Vorlagen und die 58 Engine-Pakete erscheinen jetzt in denselben neun Fachgebieten (`gallery_categories.dart`: Beruf & Bewerbung, Wohnen & Übergabe, Umzug, Kündigungen, Recht & Vollmachten, Geld & Geschäft, Privat & Feiern, Arbeit & Organisation, Sonstiges); die getrennte „HTML-Vorlagen (neue Engine)"-Sektion und der unbenannte Block oben entfallen. Die Engine-Herkunft zeigt ein HTML-Badge an der Paket-Karte; die Duplikate „Einladung" und „Besprechungsprotokoll" stehen neben ihren klassischen Zwillingen im selben Fachgebiet und sind per Badge und `<>`-Symbol unterscheidbar. Importierte Pakete mit unbekannter Kategorie landen in „Sonstiges". Innerhalb eines Fachgebiets wird nach Titel sortiert. (3) **Scroll-Sprung behoben:** Die Pakete werden einmalig im State geladen statt per FutureBuilder-Teilbaum (dessen Aufklappen die Inhalte darunter verschob), alle Karten/Überschriften haben stabile `ValueKey`s, damit Provider-Rebuilds (z. B. neuer Entwurf) die Element-Identität und damit die Scroll-Position nicht verschieben, und die Liste trägt einen `PageStorageKey` für Neuaufbauten innerhalb der Route; Widget-Tests mit echten Wischgesten belegen den Positions-Erhalt über ein Provider-Update und über Vorlage-Öffnen-und-Zurück (die Route bleibt dabei im Stack). Ehrlicher Restbefund: Eine komplett neu aufgebaute Galerie-Route (eigener PageStorage-Bucket je Route) startet weiterhin oben — Details in §10.18. App-Version 1.8.1+11.
>
> **Änderungen in Version 1.10 (Paket 4, v1.8.0, 27.12.2026):** Backup, Diagnose, CI-Vorbereitung und Schnittstellen-Vorbereitung (§10.17). DB-Schema-Version bleibt 5 (keine Migration nötig). (1) **Backup-Wizard + Teil-Backup:** geführter Ablauf (Übersicht mit App-/Schema-Version, Datensätzen je Bereich und ehrlich beschrifteter Bedarfsschätzung aus echten Dateigrößen → Bereichsauswahl → Passwort → Erstellen/Export). Backups tragen im Manifest `scope` (`full`/`partial`) und `areas`; Teil-Backups enthalten nur die gewählten Bereiche (Übergabe/Umzug/Tresor/Einstellungen) und ihr Restore ersetzt in einer Transaktion ausschließlich diese Bereiche — andere Bereiche bleiben unangetastet; alte Backups ohne `scope`-Feld gelten als Voll-Backups (abwärtskompatibel). Vor jedem Restore bietet der Wizard aktiv ein Sicherheits-Backup des Bestands an. Ehrliche Grenzen: Die Signatur-Art der Installation (Test- vs. Release-Keystore) kann die App nicht erkennen — der Wizard zeigt einen allgemeinen Hinweis statt einer Behauptung; freier Speicher ist plattformseitig nicht abfragbar und wird nicht geraten. (2) **Gesundheits- & Schutz-Audit:** kombinierter Screen mit acht Prüfpunkten und ehrlichem Ergebnis je Punkt (DB-Integrität wörtlich + Fremdschlüssel, FTS5-Konsistenz inkl. Verweis-Abgleich, Dateien-Abgleich mit Waisen/fehlenden Dateien, Hashketten-Verifikation aller signierten Übergaben, SHA-256-Stichprobe mit offen genannter Stichproben-Grenze, Berechtigungs-Übersicht — Laufzeit-Status nur für Benachrichtigungen echt prüfbar, Offline-Modus). Der letzte Update-Check wird derzeit nicht gespeichert; der Audit sagt das offen, statt einen Zeitpunkt zu erfinden. Reparaturen nur, wo sicher: Erinnerungen neu planen und verwaiste Dateien nach Auflistung + Bestätigung löschen; der Audit selbst ist rein lesend. (3) **CI-/Gate-Audit (nur lokal vorbereitet, NICHT veröffentlicht):** Die lokalen Workflow-Dateien wurden an den dokumentierten Soll-Zustand (§15.1) angeglichen (Gate mit INTERNET-Pflicht und den drei verbotenen Permissions, Split-APKs) und um Gradle-Caching (`cache: gradle`) ergänzt; vor einem späteren Einspielen müssen die Live-Dateien auf GitHub gegengelesen werden, weil der Live-Stand weitere Schritte enthält. Neu als App-Test: `test/paket4_manifest_invariants_test.dart` zurrt die AndroidManifest-Invarianten fest (INTERNET deklariert, ACCESS_NETWORK_STATE per `tools:node="remove"` entfernt, kein Cleartext, kein MANAGE_EXTERNAL_STORAGE/REQUEST_INSTALL_PACKAGES, allowBackup aus). (4) **Schnittstellen-Vorbereitung (vorbereitet, nicht gebaut):** Verträge unter `lib/core/contracts/` für Paket F (Editor), OCR und Lokalisierung/Begriffshilfe — Details und ehrliche Grenzen in §10.17. App-Version 1.8.0+10.
>
> **Änderungen in Version 1.9 (Paket 3, v1.7.0, 27.12.2026):** Modul-Erweiterungen in allen vier Bereichen (§10.16) und DB-Schema-Version 5 (§6.4). (1) **Übergabe:** Kautions-Safe je Übergabe (Betrag/Zahl-/Rückzahlstatus in Cent, verknüpfte Tresor-Dokumente, Fristen-Erinnerungen für Kaution-Rückzahlung und Nebenkostenabrechnung über das bestehende Reminder-System — die Fristen sind eigene Angaben ohne Rechtsversprechen, Merkposten-Zeile im Detail); Mängel-Timeline („Beweis-Diff") über die zusammengehörigen Übergaben einer Wohnung mit Foto-Zuständen und Zustandsverlauf; Zähler-Verlaufskurve (eigene Linienzeichnung, Verbrauchsdifferenzen); geführter Schlüssel-Flow auf den HTML-Paketen `schluesselquittung`/`schluessel_nachlieferung`; Wohnungs-Presets (Räume + Standard-Zähler); Hash-Siegel mit Komponenten-Hashes — die Verifikation benennt die abweichende Komponente und springt dorthin (Altbestand ohne Komponenten-Hashes erhält ehrlich nur das Gesamtergebnis). (2) **Umzug:** „Wo ist X?" mit Standort und Status-Historie (jede Statusänderung an Karton/Item wird transaktional protokolliert), „Sofort-öffnen"-Markierung mit Badge/Filter, Raum-Packquote, strukturierte Möbel-/Zugangsnotizen (Türbreite/Treppenhaus/Demontage, FTS-durchsuchbar), Retouren-/Schadensakte mit Fotos und Tresor-Kaufbeleg, QR-Etiketten mit wählbarer Startposition (Restbogen; Listen-Layout ehrlich ausgenommen), Kosten-Szenarien mit Gegenüberstellung (Voranschlag vs. Rechnung, Differenzen je Position). (3) **Tresor & Notfall:** Vertrags-Stammbaum (gerichtete Dokument-Verknüpfungen mit Zyklus-Schutz), Kündigungs-Paket mit Versandnachweis als eigener Dokumentation (die App versendet nichts), Garantie-/Gewährleistungs-Erinnerungen (Gewährleistung ausdrücklich als eigene Angabe/Schätzung gekennzeichnet), ICE-Export „Nur Notkontakte" (reduzierte Karte ohne Gesundheits-/Versicherungsdaten). (4) **PDF-Studio:** Redaktions-Prüfcheck (im Original unter den Rechtecken liegende Begriffe werden im Ergebnis gesucht; ehrlicher Hinweis: geprüft wird die Textebene, das Raster-Ergebnis hat keinen Textlayer), Homogenitäts-Warnung beim visuellen Ersetzen (dokumentierte Schwellen: Größenverhältnis außerhalb [0,8; 1,25] oder Leuchtdichte-Differenz > 0,35; Warnung statt Blockieren; die Original-Textfarbe ist eine Raster-Abtastung, weil der Extraktor keine Farbe liefert), Stempel-Favoriten und Schwärzungs-Profile (Anwenden nur nach Bestätigung). Schema v5: 13 neue Tabellen + Spalten an `boxes`/`box_items`/`vault_documents`, reine Ergänzungen ohne Bestandsänderung; Migrationstests migrieren echte Fixtures v1–v4 auf v5. App-Version 1.7.0+9.
>
> **Änderungen in Version 1.8 (Paket 2, v1.6.0, 27.12.2026):** Engine-Härtung plus Vorlagen-Katalog-Ausbau (§10.15). (1) **Katalog: 58 gebündelte Pakete** (vorher 6) in fünf Kategorien — CV & Bewerbung 16, Wohnen/Übergabe/Kaution 15, Verträge/Kündigungen/Vollmachten 11, Umzug/Logistik/Checklisten 9, Finanzen/Nachweise/Alltag 7. Jedes Paket ist eigenständig und vollständig ausgearbeitet (keine Platzhalter-Texte, keine Doppel-Leichen); rechts-nahe Pakete tragen im Dokument den Hinweis „Formulierungshilfe — keine Rechtsberatung" und erscheinen zusätzlich mit dem Editor-Banner (`legalHintPackageIds`); Selbstauskunft und Anschreiben bewusst ohne IBAN-Feld/-Zwang. Ein **automatischer Katalog-Test** (`test/template_catalog_test.dart`) prüft bei jedem Lauf alle Pakete: Anzahl ≥ 50 mit Kategorie-Mindestzahlen, drei Dateien vorhanden, Schema gültig, Sanitizer/CSS ohne Befund, Rendern + striktes S/W-PDF fehlerfrei, Rechts-Hinweis in rechts-nahen Paketen, Registrierung in `bundledTemplatePackageIds` und pubspec-Assets synchron. (2) **Sanitizer-Härtung:** `isExternalReference` erkennt jetzt auch verschleierte Schemata — ein Doppelpunkt vor dem ersten Pfad-/Anker-Trenner gilt immer als Schema-Versuch (fängt z. B. `java<Tab>script:`); Tests mit bösartigen Fixtures (Entity-kodierte und Tab-verschleierte `javascript:`-URLs, `data:`-URLs, Meta-Refresh, Object/SVG/Form, CSS-`url()` mit Schema) belegen die Ablehnung bei Import UND Laden. (3) **„Veraltet"-Banner:** `TemplatePackage.contentHash` (SHA-256 über die drei Rohdateien) wird beim Speichern in den Entwurf gestempelt (`packageHash`/`packageVersion` in `data_json`, keine DB-Migration); weicht der Hash beim Öffnen ab, zeigt der Editor einen ehrlichen Hinweis-Banner — der Entwurf bleibt unverändert, Speichern setzt den Hinweis zurück; Alt-Entwürfe ohne Stempel gelten nicht als veraltet. (4) **Draft-Diff vor Export:** Vor Teilen/SAF-Export/Tresor-Ablage zeigt der Editor eine Änderungsübersicht gegenüber der Vorlage (geänderte Felder mit Vorher/Nachher-Anzeige — Tabellen als Zeilenzahl, Signaturen nur als „ausgewählt", nie die Signatur-ID — plus geänderte/neue/entfernte Textblöcke aus dem Direkt-Modus); ohne Änderungen kein Dialog. (5) **Bewerbungsmappe:** Aus einem Lebenslauf-Entwurf entsteht eine kombinierte PDF (Reihenfolge: Deckblatt-Entwurf, Anschreiben-Entwurf, Lebenslauf, ausgewählte Tresor-Dokumente als Zeugnisse) — PDF-Anhänge seitenweise mit erhaltenem Textlayer (Syncfusion-Vorlagentechnik wie im PDF-Studio), Bilder als A4-Seiten; nicht lesbare Anhänge werden im Ergebnis mit Grund genannt statt still ausgelassen, andere Formate (z. B. DOCX) stehen ehrlich nicht zur Auswahl; die Mappe wird als neues Dokument im Tresor abgelegt. App-Version 1.6.0+8. DB-Schema-Version bleibt 4.
>
> **Änderungen in Version 1.7 (v1.5.1-Paket, Geräte-Feedback + CV-Ausbau, 27.12.2026):** Drei Fehler aus Fouaads v1.4.0-Gerätetest behoben und der CV-Builder deutlich ausgebaut. (1) **Fehler 1 — Roh-Stacktrace beim Speichern:** `flutter_local_notifications` scheiterte im Release-Build beim Laden geplanter Benachrichtigungen mit „Missing type parameter", weil R8 die Gson-Generics entfernte; der Datensatz war gespeichert, das Formular zeigte aber den PlatformException-Volltext. Fix dreistufig: die offiziellen Gson-Keep-Regeln des Plugins (Version 18.0.1, wörtlich aus dessen Beispiel) in `android/app/proguard-rules.pro` plus `res/raw/keep.xml` für das Benachrichtigungs-Icon; `ReminderSync` fängt Scheduler-/Plugin-Fehler jetzt zentral ab (nur internes Log — Erinnerungen sind Komfort, der Datensatz ist längst gespeichert); zentrale Fehlertext-Abbildung `userErrorText` (§10.14) für alle UI-Stellen — kuratierte deutsche App-Meldungen bleiben, alles Technische wird auf kurze Fallback-Texte abgebildet. Der ProGuard-Teil ist nur im echten Release-Build verifizierbar (CI-Release-Build ist der Nachweis). (2) **Fehler 2 — Signatur-Dialog:** Striche liefen über das Feld hinaus und der Dialog scrollte im Querformat. Der `SignaturePadController` kennt jetzt die Feldgrenzen: Punkte außerhalb enden den Strich und werden nie gespeichert, der Painter clippt hart auf die Feldfläche; der Dialog scrollt nie mehr (Querformat breit mit Namensfeld daneben, Feldhöhe an echten Dialog-Maßen kalibriert, Buttons immer sichtbar). Gilt für alle Signatur-Stellen (gespeicherte Signaturen, Übergabe-Signatur, PDF-Platzierung nutzt dieselben gespeicherten Bilder). (3) **Fehler 3 — PDF-Zeichen als Kästchen:** zentrale Schrift-Strategie (§10.13): Noto Sans (echte Gewichte Thin/Light/Regular/Medium/Bold + Italics, OFL) und DejaVu (Serif/Mono/Sans-Fallback, DejaVu-Lizenz) als Assets gebündelt (ca. 8,3 MB) und in **alle** `pdf`-Paket-Erzeuger eingebettet (CV/Vorlagen, Übergabe, Vergleich, Inventar, Wohnungsgeberbestätigung, Notfallkarte, QR-Bögen inkl. Barcode-Text, Vorlagen-Engine); • · – — „ " ' ' € ✓ → ◆ rendern korrekt. (4) **CV-Ausbau:** 9 statt 4 Designs — neu: „Zweispaltig Dunkel" (Referenz-Design nach Fouaads Canva-Bewerbung: dunkles Kopfband auf jeder Seite, rundes Foto und Titel auf Seite 1, Name darunter, zwei Spalten mit Trennlinie und Rauten, Abschlusszeile Ort/Datum + Unterschrift), „Sidebar Hell", „Serif Klassisch", „Zeitstrahl", „Zentriert"; dazu das Engine-Paket `lebenslauf_cv_kopfband` als sechste gebündelte Vorlage (ohne Foto, Kopfband über Inhaltsbreite — ehrliche Abweichungen in §10.13). Neues optionales CV-Feld `ort_datum`. (5) **Typografie-Steuerung** im CV-Builder (§10.13): globale/Überschriften-/Text-Skalen, echte Gewichte für Überschriften und Text getrennt, Familie (Noto Sans/Serif), Akzent-/Kopfband-Farbe (Palette + freie Hex-Wahl), Textfarbe, Zeilenabstand, Überschriften-Laufweite, Kopfausrichtung — pro Entwurf in `template_documents.data_json` unter `typografie` gespeichert (keine DB-Migration), Designwechsel setzt auf Design-Voreinstellungen zurück, Überlauf-Warnung statt stillem Abschneiden. App-Version 1.5.1+7. DB-Schema-Version bleibt 4.
>
> **Änderungen in Version 1.6 (v1.5.0-Paket, HTML-Vorlagen-Engine, 26.12.2026):** Neue lokale HTML/CSS-Vorlagen- & Editor-Engine als eigene Engine im Projekt (§10.12; Architekturvergleich in `docs/ARCHITECTURE.md`): Vorlagen-Pakete (`template.html` + `style.css` + `schema.json`) unter `assets/templates/<id>/`, per ZIP in den lokalen App-Speicher importierbar; strikte Sanitizing-Grenze (keine Scripts, keine externen URLs/Fonts/Links, keine Event-Handler — Ablehnung oder Bereinigung mit Vermerk, Prüfung bei Import UND bei jedem Laden); drei Modi überall (Formular aus dem Schema inkl. Tabellen/Signaturen und neuer `min`/`max`-Validierung, Direkt-Bearbeitung der gerenderten Blöcke, Design- & Schwarz-Weiß-Modus mit strikten B/W-Regeln und A4-@page-Rändern); 5 Pflicht-Vorlagen (Übergabeprotokoll, Umzug-Inventar & Checkliste, Lebenslauf DE/EN, Kündigung ohne Rechtsversprechen, Wohnungsbewerbung ohne IBAN-Feld); Integration in Übergabe (Vorbelegung aus Protokolldaten, S/W-Export; Signatur-Sperre und Hashkette unverändert §9), Umzug (Inventar/Checkliste vorbelegt), Vorlagen-Home (Engine-Sektion, Entwürfe, ZIP-Import) und Tresor (PDF ablegen → PDF-Werkzeuge §10.4/§10.5/§10.7); Entwürfe als JSON/HTML-Snapshot in `template_documents` (keine DB-Migration) mit FTS5-Indexierung des Klartexts (Suche findet sie als „Vorlagen-Entwürfe"). Renderer-Entscheidung: kein WebView — eigener eingeschränkter HTML-Parser + CSS-Teilmenge → internes Blockmodell → PDF über das vorhandene `pdf`-Paket hinter der Schnittstelle `TemplatePdfRenderer`; Schema/Sanitizing/B&W/Logik sind reines Dart und voll getestet (32 neue Tests, Suite 237). **Mitgefunden und behoben:** `HandoverService.sign` hashte `signedAt` mit Mikrosekunden, `verify` rekonstruiert aus gespeicherten Millisekunden — die Kette einer real unterschriebenen Übergabe ließ sich nie verifizieren; `sign` rundet jetzt auf Millisekunden (Test in `test/html_template_handover_chain_test.dart`). Engine-Tabellen ohne `<thead>` übernehmen die erste reine `<th>`-Zeile als Kopf. Die Engine ist komplett netzfrei; die Update-Regel (§13) bleibt unberührt. App-Version 1.5.0+6. DB-Schema-Version bleibt 4.
> **Änderungen in Version 1.5 (v1.4.0-Paket, PDF-Editor, 26.12.2026):** Drei Pakete nach Fouaads v1.2.0-PDF-Test (Suche fand „Hardware Notes" in einem Chromium/Skia-Export nicht; Ersetzen nur visuell; Creator unbrauchbar). Grundlage: Forschungsbericht `research/umzugtresor-pdf-editor-2026-12-26.md`. (1) **Robuste Volltextsuche** (§10.7): eigener seitenweiter Suchindex über dem Glyphen-Strom (`extractTextLines` → Wörter → Glyphen; `lib/core/pdf/pdf_search_index.dart`) mit Normalisierung (Whitespace-Kollaps inkl. NBSP, Ligaturen-Expansion, weiche Trennstriche/ZW-Zeichen entfernt), Leerzeichen-Entscheidung per Abstands-Heuristik (Lücke > 15 % der Schriftgröße, geklemmt 1–6 pt — so bleibt „Hard"+"ware" ein Wort und „Hardware Notes" bekommt sein Leerzeichen), Glyphen ohne Text (Type-3-/Symbol-Runs) übersprungen, zwei Index-Varianten (Extraktor-Reihenfolge + geometrisch sortiert) mit Dedupe über die Glyphen-Menge; Treffer als Union-Rects pro Zeile mit Metadaten (Größe/Fett/Kursiv/Schriftname aus den Treffer-Glyphen). Syncfusion `findText` läuft nur noch als Gegenprobe (Treffer ohne Bounds-Überschneidung werden ergänzt). Seiten ohne Textlayer werden explizit gemeldet statt still leer. Option „Groß-/Kleinschreibung beachten". (2) **Tap-a-line + einheitlicher Seiten-Editor** (§10.7/§10.11): neuer Bildschirm „Seite bearbeiten (Editor)" mit zwei Modi — Zeile antippen (Hit-Test über den Suchindex) öffnet den Zeilen-Editor mit vorbefüllten Metadaten (Text, Größe, Stil, Schrift-Kategorie aus dem Extractor-Namen; Deckfarbe per Ring-Median-Sampling um die Zeile, Textfarbe per Dunkelst-Sampling in der Zeile, beides per Farbpicker korrigierbar), Anwenden = Abdecken + Neuzeichnen inkl. Umbruch mehrzeiliger Ersatztexte; Elemente-Modus legt Text/Bild/Signatur/Rechteck/Linie als Overlay auf bestehende Seiten (ziehen, Eckgriff-Skalierung, Z-Reihenfolge, Ausblenden, Duplizieren, Sperren, Undo/Redo) und wendet sie per `applyElementsToPage` an. Ehrliche Hinweise an allen Stellen: Original bleibt extrahierbar (echtes Entfernen nur per Schwärzen), Schrift ist nie das Original, längerer Ersatztext kann überstehen. (3) **Creator-Ausbau** (§10.11): „PDF erstellen" nutzt dasselbe Element-Modell — mehrzeilige umbrechende Textblöcke (Vorschau per TextPainter, **verbindlicher** Export-Umbruch per Syncfusion `measureString` im Service), Schriftfamilien (Helvetica/Times/Courier) + Fett/Kursiv, Signatur-Elemente aus den gespeicherten Signaturen (mit Hinweis „keine digitale Signatur"), Z-Reihenfolge, Sichtbarkeit, Sperre, Duplizieren, Undo/Redo über unveränderliche Snapshots, Positions-/Größen-Anzeige in pt, Überlauf-Warnung statt Cap. Schriftgrößen sind in Editoren nicht mehr willkürlich begrenzt (nur > 0; Gesten-Klemmen sind reine Bedien-Hilfen). Der isolierte `pdf_document`-Spike (strukturelles Ersetzen inkl. Type0/Identity-H) wurde getrennt geprüft und **nicht** in die App übernommen — Urteil und Belege liegen beim Spike. App-Version 1.4.0+5. DB-Schema-Version bleibt 4.
> **Änderungen in Version 1.4 (v1.3.0-Paket, Limit-Review + Fouaad-Entscheide 26.12.2026):** Zwei Pakete. (1) **Limit-Bündel** — alle willkürlichen Grenzen aus der Limit-Review entfernt: Einzugsdatum (Wohnungsgeberbestätigung), Ledger- und Kosten-Datum nutzen das weite Default-Datumsprofil statt `birthOrPast`; Profil `event` auf −50/+50 Jahre geweitet (§11.3); die stille 0–365-Filterung der Erinnerungs-Vorlauf-Tage in den Einstellungen ist entfernt (Werte werden wie eingegeben übernommen, nicht parsebare Eingaben geben sichtbare Rückmeldung); Abo-Zyklen um `weekly` (52 Zahlungen/Jahr) und `halfyearly` (2/Jahr) ergänzt (Anhang C7); MwSt.-Sätze um 16 % ergänzt plus freie numerische Eingabe („Eigener Satz", wird wie eingegeben verwendet, auch dezimal, §10.10); PDF-Schriftgrößen-Obergrenzen von 48/96 pt auf 200 pt angehoben (PDF Pro, PDF erstellen, Platzierung); Zählertyp „Sonstiger" (`other`) ergänzt; **Beweisfotos ohne Qualitätsverlust** — das Original wird unverändert gespeichert (keine 1600-px-Verkleinerung, kein JPEG-q82-Re-Encode; JPEG/PNG byte-identisch, andere Formate in voller Auflösung mit Qualität 100 nach JPEG gewandelt, weil nur JPEG/PNG in PDFs einbettbar ist; EXIF-Entfernung bleibt Nutzer-Einstellung und kodiert dann in voller Auflösung mit Qualität 100; das 300-px-Thumbnail bleibt eine separate Ableitung, §7.1); **Datei-Import ohne Größenlimit** (die 50-MB-Ablehnung im Dokument-Import ist entfernt; die Backup-Restore-Limits 200 MB/2 GB in §8 bleiben als Archiv-Schutz bestehen); Treffer-Markierung im PDF Studio auf rotierten Seiten korrigiert (Extraktor-Bounds werden per `storedRectToDisplayRect` in den Anzeige-Raum gedreht, §10.7). (2) **Internet nur für Updates** (Fouaad-Entscheid, ersetzt die bisherige Zero-Network-Regel N2): Die App erhält die `INTERNET`-Permission ausschließlich für die Update-Prüfung — ein isolierter Update-Service (`lib/core/update/`) lädt eine kleine Versionsdatei (`https://offria.sy/umzugtresor/version.json`), vergleicht die Version und zeigt in den Einstellungen einen dezenten Hinweis mit Link zur Release-Seite. Leitprinzip: **Die App darf nie vom Internet abhängen** — kein Blockieren beim Start, kein Zwang, bei Fehler/Offline still weiter (höchstens dezenter Hinweis in den Einstellungen), kein In-App-Download, keine Installation durch die App, kein `REQUEST_INSTALL_PACKAGES`, kein `ACCESS_NETWORK_STATE`. Alle anderen Funktionen bleiben vollständig offline; alle Texte (README, Datenschutzerklärung, Play-Texte, Onboarding) sagen ehrlich „Internet nur für die Update-Prüfung" statt „gar kein Internet". Das CI-Permission-Gate prüft: `INTERNET` muss vorhanden sein, verbotene Permissions (`ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE`, `REQUEST_INSTALL_PACKAGES`) lassen den Build fehlschlagen, und die vollständige Permission-Liste wird ins Lauf-Log ausgegeben und gesichtet — eine strikte Allowlist-Prüfung jeder einzelnen Permission findet nicht statt (§15.1/N2). App-Version 1.3.0+4. DB-Schema-Version bleibt 4.
> **Änderungen in Version 1.3 (v1.2.0-Paket, Fouaad-Feedback 26.12.2026):** Vier Pakete aus Fouaads erstem v1.1.0-Test: (A) DatePicker-Bereichsprofile — der einzige DatePicker der App (`pickDate`) begrenzt die Auswahl nicht mehr pauschal auf −5/+15 Jahre; je Feldtyp gelten Profile (Geburt/Vergangenheit 1900..heute, Vertrag 2000..heute+50 Jahre, Ereignis −10/+20 Jahre), `initialDate` wird immer in den Bereich geklemmt (§11.3). (B) Benutzerdefinierte Kündigungs-Erinnerungen für Dokumente **und** Abos (Schema v4, Tabelle `custom_reminders`, §6.2/§6.4/§12): Wert × Einheit (Tage/Wochen/Monate) × Bezugspunkt (Kündigungstag/Vertragsende) frei wählbar; die feste Staffel 90/60/30/14/7/1 ist jetzt editierbare Vorbelegung; Neu-Planung aller Erinnerungen bei jedem App-Start (`rescheduleAll`). (C) PDF Studio (§10.7): Text visuell ersetzen (mit ehrlichem Hinweis — Originaltext bleibt in der Datei), Bereiche farbig abdecken, Annotationen/Formularfelder entfernen, plus „PDF erstellen" als Kompositions-Modus (§10.11). (D) App-Icon neu aufbereitet: Motiv freigestellt auf Schild-Navy `#223748` (Hintergrund-XML + alle Launcher-Größen), damit es in der Launcher-Maske nicht mehr angeschnitten wirkt. App-Version 1.2.0+3. DB-Schema-Version 4.
> **Änderungen in Version 1.2 (Erweiterung, Fouaad-Entscheid 26.12.2026):** Große Erweiterung in fünf Arbeitspaketen (§3.6): (A) Unterschrift transparent, gespeichert/wiederverwendbar und frei per Drag auf der Seiten-Vorschau platzierbar (§10.5); (B) PDF Pro — echtes Editieren bestehender PDFs mit Textlayer-Erhalt über `syncfusion_flutter_pdf` (Text/Stempel/Bilder platzieren, Seiten teilen/löschen/umsortieren/rotieren, §10.7), Raster-Werkzeuge bleiben für Redaction; (C) alle Dateitypen — Tresor-Dokument-Viewer, MD-/TXT-Import + Editor + Vorschau (`flutter_markdown_plus`), Bild-Editor, DOCX-Textebene über `xml`+`archive` (§10.8); (D) Wettbewerber-Features: Kündigungsfrist-Engine mit gestaffelten Erinnerungen (§12), Einzug-vs.-Auszug-Vergleich + Kautionsabrechnung (§10.1), Vollständigkeits-Check vor dem Signieren (§9.2), QR-Etikettenbögen mit Klartext (§10.2), Foto-Beweisregister im Protokoll (§10.1), Wohnungsgeberbestätigung aus Protokolldaten (§10.9); (E) Vorlagen & Designs — Dokumentvorlagen mit Design-Auswahl vor dem Schreiben, CV-Builder mit mindestens 4 Designs (§10.10). DB-Schema-Version 3 (§6.2/§6.4). **Verworfen nach Allowlist-Prüfung (§4.3):** `google_mlkit_text_recognition` (Zähler-OCR) — Google dokumentiert Diagnostics-/Usage-Analytics des SDKs (verletzt N4) und es besteht ein belegtes Risiko, dass `INTERNET` über die transitive Transport-Kette ins gemergte Manifest gelangt (verletzt N2); `pdf_manipulator` (Build-Hook lädt natives Binary nach — nicht reproduzierbar/offline in CI); `flutter_markdown` (eingestellt). Fouaad hat externe Libraries ausdrücklich erlaubt (auch viele, App-Größe egal) — die Nicht-Verhandelbar-Liste (§1) bleibt davon unberührt.
>
> **Änderungen in Version 1.1 (Spec-Patches, 25.12.2026):** Sechs bestätigte Lücken geschlossen und im Code umgesetzt (DB-Schema-Version 2): (1) `boxes.label_printed_at` in §6.2 nachgetragen (im Code bereits vorhanden); (2) globaler UNIQUE-Index auf `boxes.qr_payload` (§6.2); (3) `handovers.tenant_sig_sha256`/`landlord_sig_sha256` als eigene Spalten (§6.2/§9.2); (4) `handovers.supersedes_handover_id` mit FK ON DELETE SET NULL (§6.2/§9.3); (5) `vault_documents.status`/`cancelled_at` (§6.2/§12); (6) GitHub-Pages-Aktivierung als Pflichtschritt dokumentiert (§17.1).

## Inhaltsverzeichnis

- [1. Nicht verhandelbar](#1-nicht-verhandelbar)
- [2. Produktdefinition](#2-produktdefinition)
- [3. Scope-Schnitt: v1, v1.1, v2, nie](#3-scope-schnitt-v1-v11-v2-nie)
- [4. Architektur](#4-architektur)
- [5. Projektstruktur](#5-projektstruktur)
- [6. Datenbankschema (Drift/SQLite)](#6-datenbankschema-driftsqlite)
- [7. Medien-Pipeline](#7-medien-pipeline)
- [8. Kryptografie & Backup (.utvault)](#8-kryptografie--backup-utvault)
- [9. Hashkette des Übergabeprotokolls](#9-hashkette-des-übergabeprotokolls)
- [10. PDF-Engine](#10-pdf-engine)
- [11. UI, Navigation, Barrierefreiheit](#11-ui-navigation-barrierefreiheit)
- [12. Benachrichtigungen](#12-benachrichtigungen)
- [13. Berechtigungen](#13-berechtigungen)
- [14. Android-Konfiguration](#14-android-konfiguration)
- [15. CI/CD mit GitHub Actions](#15-cicd-mit-github-actions)
- [16. Tests & Qualitätssicherung](#16-tests--qualitätssicherung)
- [17. Google Play: Einreichung & Compliance](#17-google-play-einreichung--compliance)
- [18. Sicherheit, Datenschutz, Recht](#18-sicherheit-datenschutz-recht)
- [19. Akzeptanzkriterien (Definition of Done)](#19-akzeptanzkriterien-definition-of-done)
- [20. Risiken, offene Entscheidungen, Fallbacks](#20-risiken-offene-entscheidungen-fallbacks)
- [Teil B: Master-Prompt (Copy & Paste)](#teil-b-master-prompt-copy--paste)
- [Teil C: Spickzettel](#teil-c-spickzettel)
- [Anhang: Seed-Daten](#anhang-seed-daten)
- [Anhang D: Architektur-Übersicht](#anhang-d-architektur-übersicht)

---

# Teil A — Spezifikation

## 1. Nicht verhandelbar

Diese Punkte sind Abnahmekriterien, keine Wünsche. Ein Build, der einen davon verletzt, ist fehlerhaft — auch wenn alles andere funktioniert.

| # | Regel | Prüfmethode |
|---|---|---|
| N1 | Kein Backend, keine Server-API, keine Cloud-DB, kein Sync; der einzige HTTP-Client der App dient der Update-Prüfung (§13) und überträgt keine Nutzerdaten | Code-Review: HTTP-Zugriff ausschließlich in `lib/core/update/` (plus Verdrahtung in `lib/app/providers.dart`) |
| N2 | `INTERNET`-Permission nur für die Update-Prüfung; keine `ACCESS_NETWORK_STATE`-Permission, auch nicht durch Plugins eingeschleust; neue Permissions nur mit Begründung in §13/Anhang D | CI: `aapt2 dump permissions` auf der Release-APK (§15.1): Build bricht ab, wenn `INTERNET` fehlt oder eine der verbotenen Permissions (`ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE`, `REQUEST_INSTALL_PACKAGES`) auftaucht; die vollständige Permission-Liste wird ins Lauf-Log ausgegeben und gesichtet — eine strikte Allowlist-Prüfung jeder einzelnen Permission findet nicht statt |
| N3 | Kein Login, keine Registrierung, kein Konto | UI-Review |
| N4 | Keine Analytics-, Crash-Reporting-, Ad- oder Attribution-SDKs | `pubspec.lock`-Review gegen Allowlist (§4.3) |
| N5 | Keine Werbung, keine In-App-Käufe, keine Paywall, keine Limits (Kartons, Dokumente, PDFs unbegrenzt) | Produkt-Review |
| N6 | Voll funktionsfähig im Flugmodus, ab dem ersten Start, ohne Modell-Download | Manueller Test: frische Installation im Flugmodus |
| N7 | Alle Exporte nur über Storage Access Framework (SAF) oder Share-Sheet; kein `MANAGE_EXTERNAL_STORAGE`, kein breiter Speicherzugriff | Manifest-Review |
| N8 | Keine Platzhalter, keine Stubs, keine `TODO` in Kernpfaden | `grep -rn "TODO\|FIXME\|UnimplementedError" lib/` muss leer sein (Ausnahmen nur mit Issue-Nummer im Kommentar) |
| N9 | Kein falsches Rechtsversprechen: keine „fälschungssichere" Signatur, keine eIDAS-Behauptung, keine Rechtsberatung | Text-Review aller UI-/PDF-/Store-Texte |
| N10 | Datenverlust ist der schlimmste Fehler: jede destruktive Aktion braucht Bestätigung + Undo oder Backup-Hinweis | QA-Checkliste §16.4 |

**Konsequenz von N2/N6, oft übersehen:** Jede Abhängigkeit, die zur Laufzeit etwas für den Betrieb herunterlädt (ML-Modelle, Fonts, Kartenkacheln, Remote-Config), ist verboten. Fonts werden als Assets gebündelt, OCR-Modelle ebenfalls oder OCR entfällt (siehe §4.3 und §20). Google-Fonts-Paket mit Runtime-Fetch ist verboten; Schriftdateien liegen in `assets/fonts/`. Einzige Ausnahme ist die Update-Prüfung (§13): Sie lädt eine kleine Versionsdatei, ist strikt optional und ihr Ausfall ändert nichts an der Funktion der App.

## 2. Produktdefinition

### 2.1 Ein Satz

UmzugTresor begleitet einen Wohnungswechsel von der Kündigung bis zur Kaution und bleibt danach als lokales Miet-, Dokumenten- und Fristenbuch nützlich — komplett auf dem Gerät, ohne Konto; Internet nutzt die App ausschließlich für die Update-Prüfung (§13).

### 2.2 Die drei Module

| Modul | Kernfrage | Kernobjekte | Hauptexport |
|---|---|---|---|
| **Übergabe** | „Was war der Zustand bei Ein-/Auszug?" | Übergabe, Räume, Mängel, Zähler, Schlüssel, Signaturen, Ledger | Übergabeprotokoll-PDF mit Hashkette |
| **Umzug** | „Wo ist was, was ist noch zu tun, was hat es gekostet?" | Umzug, Kartons, Gegenstände, Checkliste, Kosten | QR-Etikettenbogen (A4), Versicherungsinventar-PDF, CSV |
| **Tresor & Fristen** | „Welche Verträge/Dokumente laufen wann aus?" | Dokumente, Abos/Verträge, Notfallkarte | Notfallkarten-PDF, geschwärztes PDF, CSV |

Gemeinsame Basis: eine SQLite-Datenbank, ein Medienordner, ein Ledger, eine Suche, ein verschlüsseltes Backup. Die Module sind keine drei Apps in einer Hülle — ein Umzug verknüpft seine Übergaben, Kartons, Checkliste und Kosten; ein Vertrag verknüpft sein Dokument und seine Ledger-Einträge.

### 2.3 Zielpersonen und ihre Jobs

- **Mieterin/Mieter beim Wechsel** (primär): Protokoll mit Vermieter vor Ort ausfüllen, Fotos machen, beide unterschreiben, PDF sofort teilen — ohne Konto, auch im Keller ohne Empfang.
- **Person mit vielen Verträgen** (sekundär): Kündigungsfristen sehen, bevor sie verstreichen; Monatsbelastung durch Abos kennen.
- **Datenschutzbewusste Nutzer** (differenzierend): Sie prüfen Berechtigungen. Das Verkaufsargument ist Ehrlichkeit: Die einzige Netzwerk-Permission (`INTERNET`) dient nur der Update-Prüfung, es gibt kein Tracking und keine Datenübertragung — so steht es in Store-Text und Onboarding.

### 2.4 Kern-Journeys (müssen ohne Hilfe gelingen)

1. **Übergabe in 15 Minuten:** App öffnen → Übergabe anlegen (Typ, Adresse, Namen) → Räume durchgehen, Mängel + Fotos → Zählerstände + Fotos → Schlüssel → beide unterschreiben → PDF erzeugen → per Share-Sheet an Vermieter senden. Kein Schritt darf Netz, Konto oder Zahlung verlangen.
2. **Karton packen:** Karton anlegen (Nummer automatisch) → Gegenstände erfassen → QR-Etikett drucken/kleben → später scannen → Karton öffnet sich direkt.
3. **Frist retten:** Vertrag mit Enddatum + Kündigungsfrist erfassen → App zeigt „kündigen bis"-Datum → lokale Erinnerung X Tage vorher → Kündigung vermerken.
4. **Gerätewechsel:** Backup mit Passwort exportieren → auf neuem Gerät importieren → alle Daten inkl. Fotos vorhanden, Integrität geprüft.

### 2.5 Was die App bewusst nicht ist

Kein Zahlungsdienst, kein Banking (keine IBAN-Pflicht, kein Kontozugriff), kein Cloud-Speicher, kein Messenger, keine Rechtsberatung, kein Ersatz für eine qualifizierte elektronische Signatur, keine Hausverwaltung für Vermieter mit vielen Einheiten (v1 ist mieterseitig; Vermieter unterschreibt nur mit).

## 3. Scope-Schnitt: v1, v1.1, v2, nie

Der größte Projektrisikofaktor ist Umfang, nicht Technik. Deshalb wird in dieser Reihenfolge gebaut und jede Stufe ist für sich veröffentlichbar.

### 3.1 v1.0 — der veröffentlichbare Kern

- Übergabe komplett: Räume, Mängel mit Fotos, Zähler mit Plausibilitätswarnung, Schlüssel, Signatur-Canvas (Mieter + Vermieter), Protokoll-PDF mit Hashkette und Rechtshinweis.
- Kartons unbegrenzt mit Gegenständen, QR-Generierung, QR-Scanner, A4-Etikettenbogen, Inventar-PDF + CSV.
- DE-Checkliste mit relativen Fristen, eigene Aufgaben.
- Kosten-/Kautions-Ledger mit Budgetbalken und Belegfotos.
- Dokumenten-Vault (Import per SAF, Kategorien, Fristen, Erinnerungen), Abo-Übersicht mit Hochrechnung, Notfallkarte + PDF.
- Volltextsuche (FTS5) über Titel, Notizen, OCR-Text (falls OCR aktiv), Gegenstandsnamen.
- PDF-Werkzeuge: Merge, echte Raster-Redaction, Signatur einbetten. Komprimieren nur, wenn es ohne Qualitätslüge geht (siehe §10.5).
- Verschlüsseltes Backup/Restore (`.utvault`), CSV-Exporte.
- Einstellungen: Speicherverbrauch, Backup, Rechtstexte, App-Version.
- GitHub-Actions-CI mit Permission-Gate, signierte APK + AAB, Play-Store-Material.

### 3.2 v1.1 — nach erstem Feedback

- OCR-Indexierung (nur gebündeltes Modell, siehe §4.3), Dokumenten-Scan mit Kantenerkennung falls offline möglich.
- Mehrere Umzüge parallel archivieren/klonen, Vorlagen für Räume.
- Englische Lokalisierung zusätzlich zu Deutsch.
- Widget „nächste Frist" (lokal, ohne Netz).

### 3.3 v2 — nur bei nachgewiesener Nachfrage

- Verschlüsselung der lokalen DB/Medien at rest mit Geräte-Keystore-Schlüssel (siehe §18.2 — bewusst nicht v1, weil Schlüsselverlust = Datenverlust).
- NFC-Etiketten als QR-Alternative, Drucker-Direktdruck.

### 3.4 Nie (Scope-Grenze, auch bei Nutzeranfragen)

Cloud-Sync, Konten, Teilen über Server, Werbung/IAP, Banking-Anbindung, Vermieter-Portal, KI-Chat mit Cloud-Modell, Standort-Tracking. Begründung steht in Anhang D, damit die Grenze nicht bei jeder Anfrage neu verhandelt wird.

### 3.5 Reihenfolge der Umsetzung (Milestones)

| MS | Inhalt | Fertig, wenn |
|---|---|---|
| M0 | Projektgerüst, Manifest ohne INTERNET, CI mit Permission-Gate, leere App baut signiert | CI grün, APK installierbar |
| M1 | Drift-Schema + DAOs + Seed + Migrationstest | CRUD-Tests grün |
| M2 | Core: Krypto-Vault, Hashkette, Bild-Pipeline, CSV | Roundtrip-Tests grün |
| M3 | Modul Übergabe inkl. PDF | Journey 1 manuell durchspielbar |
| M4 | Modul Umzug inkl. QR + Etiketten | Journey 2 durchspielbar |
| M5 | Modul Tresor inkl. Redaction + Erinnerungen | Journey 3 durchspielbar |
| M6 | Backup/Restore, Suche, Einstellungen, Politur, A11y | Journey 4 durchspielbar |
| M7 | Store-Material, Privacy Policy, Release-Build, Tester-Phase | §17-Checkliste abgehakt |

Jeder Milestone endet mit einem Commit und einem kurzen Statusbericht (was geht, was fehlt, welche Tests laufen). Nicht alles auf einmal bauen und am Ende debuggen.

### 3.6 Erweiterung v1.2 — Fouaad-Entscheid 26.12.2026

Nach dem Test von v1.0.0 hat Fouaad die App auf Paid-App-Niveau und darüber gehoben wissen wollen — bei unverändertem Prinzip (§1): kostenlos, 100 % offline, keine `INTERNET`-Permission, kein Tracking. Externe Libraries sind ausdrücklich erlaubt, sofern sie die Allowlist-Prüfung (§4.3) bestehen. Fünf Arbeitspakete, alle in einem Bau:

- **A — Unterschrift (§10.5):** Transparenz-Fix (Strich-PNG mit Alpha statt weißem Kasten), gespeicherte/wiederverwendbare Signaturen (Tabelle `saved_signatures`), freies Platzieren per Drag + Skalieren auf der gerenderten Seiten-Vorschau. Die hart codierte Position „unten rechts" entfällt. Protokoll-Layout (Mieter links/Vermieter rechts) bleibt.
- **B — PDF Pro (§10.7):** Bestehende PDFs echt editieren (Textlayer bleibt): Text, Stempel, Bilder frei platzieren; Seiten teilen (Split), löschen, umsortieren, rotieren; Seitenzahlen-/Datums-Stempel. Engine: `syncfusion_flutter_pdf` (§4.3, mit Auflagen). Redaction bleibt Raster (§10.4), weil Schwärzen nur als Pixel-Ersatz ehrlich ist.
- **C — Alle Dateien (§10.8):** Tresor-Dokument-Viewer (PDF-Seiten blättern, Bild mit Zoom, Text/MD-Ansicht), Import zusätzlich MD/TXT und generische Dateien (Container: speichern/teilen), MD-/TXT-Editor (Speichern mit Hash-/Größen-Aktualisierung nach §7.3), MD-Vorschau, Bild-Editor (Zuschneiden, Rotieren, Zeichnen/Beschriften), DOCX-Textebene (Ansicht + Textbearbeitung über `xml`, §10.8 — Formatierung bleibt, soweit die Run-Struktur es hergibt; kein Fake-Editor für nicht Tragfähiges).
- **D — Wettbewerber-Features:** (1) Kündigungsfrist-Engine (§12): letzter Kündigungstag getrennt vom Verlängerungsdatum, Fristen in Tagen/Wochen/Monaten, gestaffelte Erinnerungen 90/60/30/14/7/1 Tage. (2) Einzug-vs.-Auszug-Vergleich je Raum mit Differenzliste + Kautionsabrechnung (Reparaturkosten je Mangel, Tabelle `handover_defects.repair_cost_cents`) als PDF (§10.1). (3) Vollständigkeits-Check vor dem Signieren (§9.2). (4) Zähler-OCR: **verworfen** (ML-Kit-Prüfung, §4.3) — stattdessen bleibt die manuelle Erfassung mit Foto; kein Ersatzversprechen. (5) QR-Etikettenbögen mit Klartext (Nummer, Zielraum, erste Inhalte) in mehreren Layouts (§10.2). (6) Foto-Beweisregister im Übergabe-PDF: Aufnahmezeit + SHA-256 je Foto (§10.1). (7) Wohnungsgeberbestätigung aus den Einzugs-Protokolldaten (§10.9).
- **E — Vorlagen & Designs (§10.10):** Vorlagen-Galerie für Alltags-Dokumente (Auswahl per Web-Recherche belegt, Liste in §10.10): erst Design wählen (mindestens 3 Designs pro Haupttyp), dann Formular, dann Text frei editieren, Export als PDF und/oder im Tresor speichern. CV-Builder als Flaggschiff mit mindestens 4 Lebenslauf-Designs.

DB-Schema-Version 3 (§6.4): `saved_signatures`, `template_documents`, `notice_period_unit` an `vault_documents`/`subscriptions`, `repair_cost_cents` an `handover_defects`.

## 4. Architektur

### 4.1 Schichten

```text
UI (Screens, Widgets)            lib/features/<modul>/presentation/
  │  liest State, sendet Intents
State (Riverpod-Provider)        lib/features/<modul>/application/
  │  orchestriert, validiert Eingaben
Domain (Modelle, Regeln)         lib/features/<modul>/domain/ + lib/core/
  │  reine Dart-Logik, ohne Flutter/IO wo möglich
Daten (Drift-DAOs, Dateien)      lib/core/database/, lib/core/media/
```

Regeln:

- Widgets rufen nie direkt DAOs oder Dateien auf — immer über Provider/Services.
- Domain-Logik (Plausibilität, Fristenrechnung, Hochrechnung, Hashkette, CSV-Escaping) ist reines Dart und ohne Widget-Testbar.
- Jeder schreibende Vorgang, der DB + Datei betrifft, läuft als ein Service-Aufruf mit definierter Fehlerbehandlung (§7.3).
- Kein globaler Singleton-Zoo: Abhängigkeiten kommen aus Riverpod-Providern, in Tests überschreibbar (`ProviderScope(overrides: …)`).

### 4.2 Navigation

`go_router` mit deklarativen Routen, Deep-Link-fähigen Pfaden (für QR-Öffnung und Benachrichtigungs-Taps), Shell-Route mit Bottom-Navigation für die vier Bereiche: **Übergabe · Umzug · Tresor · Mehr** (Suche, Einstellungen, Backup). Routentabelle in §11.2. Zurück-Verhalten: Formulare mit ungespeicherten Änderungen zeigen einen Verwerfen-Dialog; nie still verwerfen.

### 4.3 Abhängigkeiten (Allowlist)

Jede Abhängigkeit muss drei Fragen bestehen: Braucht sie Netz? Bringt sie Tracking mit? Wird sie gepflegt? Versionen werden beim Bauen auf die dann aktuelle stabile Version gepinnt und `pubspec.lock` eingecheckt; keine `any`-Constraints in Kernpaketen.

| Zweck | Kandidat | Anmerkung / Risiko |
|---|---|---|
| State/DI | `flutter_riverpod` | Standard, offline unkritisch |
| Routing | `go_router` | — |
| DB | `drift` + `sqlite3_flutter_libs` + `path_provider` | FTS5 muss in der gebündelten SQLite enthalten sein — per Test verifizieren, nicht annehmen |
| Codegen | `drift_dev`, `build_runner` (dev) | Generierte Dateien einchecken, damit CI ohne Codegen-Überraschung baut |
| IDs | `uuid` | UUIDv4 für alle Entitäten |
| Krypto | `cryptography` (AES-GCM, PBKDF2) oder `pointycastle` | Argon2id-Verfügbarkeit prüfen; Entscheidung in §8.2 |
| Hash | `crypto` (SHA-256) | — |
| PDF erzeugen | `pdf` + `printing` (nur Vorschau/Teilen) | Fonts als Assets einbetten |
| PDF lesen/rendern | `pdfrx` oder `pdfx` | Für Redaction-Rasterung; Lizenz und Wartung prüfen |
| QR erzeugen | `qr_flutter` | — |
| QR scannen | `mobile_scanner` | Kamera-Permission nur beim Scannen; prüft, ob es INTERNET einschleust → CI-Gate |
| Bilder | `image` (reines Dart, Isolate-tauglich) | Kompression/Thumbnail/EXIF-Strip |
| Auswahl/Export | `file_picker` (SAF) + `share_plus` | Kein breiter Speicherzugriff |
| Erinnerungen | `flutter_local_notifications` + `timezone` | Inexact alarms, kein `SCHEDULE_EXACT_ALARM` (§12) |
| Signatur | eigene Canvas-Implementierung | Kein Paket nötig; Punkte → SVG-Pfad (§10.6) |
| OCR (v1.1) | nur gebündeltes Modell | **Warnung:** ML-Kit-Varianten über Play Services laden Modelle nach → verletzt N2/N6. Entweder Modell als Asset bündeln (APK-Größe!) oder OCR streichen. Niemals stillschweigend einbauen. **Stand v1.2: gestrichen** — `google_mlkit_text_recognition` nutzt zwar das gebündelte Modell, aber Google dokumentiert für das ML-Kit-SDK Diagnostics-/Usage-Analytics (verletzt N4) und die transitive Transport-Kette kann `INTERNET` ins gemergte Manifest ziehen (verletzt N2). Verworfen, siehe §3.6 Paket D(4). |
| PDF editieren (v1.2) | `syncfusion_flutter_pdf` (Version **33.2.13** exakt gepinnt, SDK-kompatibel zu Flutter 3.35.1/Dart 3.9) | Kommerzielles Package, reines Dart (kein natives Manifest, keine Permissions). **Auflagen:** (1) Community License wird vor dem Store-Release von Fouaad beantragt (Einzelperson, kostenlose App — Schwellen erfüllt; ohne Key/Popup/Watermark ab v18.3, Lizenz ist rein rechtlich). (2) Nur Dokument-Laden/Modifizieren/Speichern nutzen; die transitiven `http`-Bestandteile von `syncfusion_flutter_core` werden nicht aufgerufen — bewusste, hier dokumentierte Ausnahme zur N1-Formulierung „kein HTTP-Client im Graph": maßgeblich bleibt, dass die einzige Netzfunktion der App die Update-Prüfung ist (§13, Stand v1.4) und das aapt2-Gate (N2, §15.1) wacht darüber: Der Build bricht ab, wenn `INTERNET` fehlt oder eine verbotene Permission (`ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE`, `REQUEST_INSTALL_PACKAGES`) auftaucht; die vollständige Permission-Liste wird ins Lauf-Log ausgegeben und gesichtet — eine strikte Allowlist-Prüfung jeder einzelnen Permission findet nicht statt. (3) Nach Integration Textlayer-Erhalt an einer echten PDF verifizieren. (4) **Versionskorrektur 26.12.2026:** Zuerst war 35.2.12 gepinnt; CI #31 und Release #29 (Head `990d965`) scheiterten im Schritt „Dependencies laden" am `xml`-Konflikt. Belege (pub.dev-API, 26.12.2026): Ab 34.x (geprüft: 34.2.9, 35.1.46, 35.2.12) verlangt das Paket `xml >=7.0.1 <8.0.0`; `xml` 7.0.1 verlangt Dart `^3.11.0` — mit CI-Dart 3.9.0 nicht auflösbar. Neueste auflösbare Version ist 33.2.13 (`sdk ^3.7.0`, `flutter >=3.35.1`, `xml >=6.5.0 <7.0.0`) — exakt der Downgrade-Vorschlag des Pub-Solvers. Die im Code genutzten APIs (`PdfDocument`, `PdfPage.rotation`/`createTemplate`, `PdfGraphics.drawString/drawRectangle/drawImage/drawPdfTemplate`, `PdfPageCollection`, `PdfMargins.all`, `PdfStandardFont(style:)`, `PdfBitmap`, `PdfStringFormat`) sind gegen die 33.2.x-API-Dokumentation auf pub.dev geprüft: alle unverändert vorhanden, keine Code-Anpassung nötig. |
| Markdown-Vorschau (v1.2) | `flutter_markdown_plus` | Gepflegter Nachfolger des eingestellten `flutter_markdown` (verworfen: discontinued). Reines Dart-Rendering; Image-Builder/Link-Handler so verdrahten, dass keine Netz-URLs geladen oder geöffnet werden (nur lokale Dateien/Assets). |
| DOCX-Textebene (v1.2) | `xml` **^6.6.1** + `archive` (vorhanden) | Reines Dart, MIT, exzellent gepflegt. Für `word/document.xml` parsen/mutieren/serialisieren (§10.8). Die 7.x-Linie ist vorerst nicht nutzbar: `xml` 7.0.1 verlangt Dart `^3.11.0` (pub.dev-API, 26.12.2026), die CI fährt Dart 3.9.0 — ^6.6.1 bleibt daher auch die Obergrenze für `syncfusion_flutter_pdf` (siehe Zeile „PDF editieren", Auflage 4). |
| Verworfen (v1.2) | `pdf_manipulator`, `markdown_widget`, `gpt_markdown` | `pdf_manipulator`: Build-Hook lädt natives Binary zur Build-Zeit nach (nicht reproduzierbar, Provenienz ungeprüft) — Beobachtungsliste. `markdown_widget`: seit > 1 Jahr kein Release. `gpt_markdown`: für Streaming-KI-Output gebaut, unnötig breite Dependency-Kette inkl. `http`. |
| Formatierung | `intl` (de_DE) | Datum/Währung; keine Netz-Locale |

| Update-Prüfung (v1.4) | `http` **^1.5.0** | Reines Dart, kein Tracking. **Einzige erlaubte Nutzung:** der UpdateChecker in `lib/core/update/` (Abruf der Versionsdatei, §13). Jede andere Nutzung von `http` im Code ist verboten. 1.5.0 verlangt Dart `^3.4.0` — mit der CI (Dart 3.9.0) auflösbar (pub.dev-API, 26.12.2026). |
| Release-Seite öffnen (v1.4) | `url_launcher` **^6.3.2** | Öffnet nur die Release-Seite im Browser (Update-Hinweis in den Einstellungen). Kein Download durch die App. Verlangt Dart `^3.6.0` / Flutter ≥ 3.27 — CI-kompatibel (pub.dev-API, 26.12.2026). |

Verboten: `dio`, Firebase jeglicher Art, `google_fonts` (Runtime-Fetch), Analytics/Crash-Pakete, Werbe-SDKs, `geolocator`, Kontakte-/Kalender-Pakete. (`http` ist seit v1.4 ausschließlich für die Update-Prüfung erlaubt, siehe Tabelle.)

### 4.4 Fehler- und Ladezustände

Jeder Screen kennt vier Zustände: Laden (Skeleton/Spinner nur bei > 300 ms), Inhalt, Leer (mit Erklärung + primärer Aktion), Fehler (verständlicher Text + Wiederholen + Details für Bugreport). Fehlertexte auf Deutsch, ohne Stacktrace für Nutzer; technische Details nur in einem kopierbaren Diagnosebereich in den Einstellungen (kein automatisches Senden).

### 4.5 Lokalisierung und Formate

v1: Deutsch (`de-DE`) vollständig, alle Strings in ARB-Dateien (`flutter_localizations`), keine hartcodierten UI-Texte. Währung EUR, Beträge intern immer **Cent als Integer** (nie `double` für Geld), Anzeige `1.234,56 €`. Datum `TT.MM.JJJJ`, intern ISO-8601 UTC in der DB, Anzeige in Geräte-Zeitzone. Dezimaltrennzeichen bei Zählerständen: Komma und Punkt beide akzeptieren, normalisiert speichern.

## 5. Projektstruktur

```text
umzugtresor/
├── .github/workflows/
│   ├── ci.yml                    # Push/PR: analyze, test, Debug-Build, Permission-Gate
│   └── android_release.yml       # Tag v*: signierte APK + AAB, GitHub Release
├── android/
│   ├── app/build.gradle.kts      # Target API 36, Min SDK 24, R8, Signing via ENV
│   ├── app/src/main/AndroidManifest.xml
│   ├── app/src/main/res/xml/file_paths.xml
│   └── key.properties.example
├── assets/fonts/                 # gebündelte Schriften (Lizenzdatei daneben)
├── docs/
│   ├── SPEC.md                   # DIE verbindliche Spezifikation (Teil A–C + Anhang D)
│   ├── privacy-policy.html       # GitHub Pages, Pflicht-URL für Play Console
│   └── PLAY_STORE_SUBMISSION.md
├── fastlane/metadata/android/de-DE/
│   ├── title.txt  short_description.txt  full_description.txt
│   ├── changelogs/default.txt
│   └── images/                   # Icon, Feature-Grafik, Screenshots
├── lib/
│   ├── main.dart                 # Bootstrap: DB öffnen, ProviderScope, Fehlerzone
│   ├── app/                      # router.dart, theme.dart, app.dart
│   ├── core/
│   │   ├── crypto/               # kdf.dart, vault_packer.dart, hash_chain.dart
│   │   ├── database/             # database.dart, tables.dart, daos/, seed.dart, migrations
│   │   ├── media/                # image_pipeline.dart, media_store.dart, exif.dart
│   │   ├── pdf/                  # handover_pdf.dart, qr_sheet_pdf.dart, emergency_pdf.dart,
│   │   │                         # inventory_pdf.dart, pdf_merge.dart, pdf_redaction.dart
│   │   ├── ocr/                  # v1.1, sonst leer/entfernt — kein Stub
│   │   ├── notifications/        # reminder_scheduler.dart
│   │   ├── export/               # csv_exporter.dart, saf_export.dart
│   │   └── utils/                # money.dart, dates.dart, validation.dart
│   ├── features/
│   │   ├── handover/             # presentation/ application/ domain/
│   │   ├── move/
│   │   ├── vault/
│   │   ├── search/
│   │   └── settings/
│   └── l10n/                     # app_de.arb
├── test/                         # unit/, widget/, golden/ (sparsam)
├── integration_test/             # Journey-Tests auf Emulator
├── analysis_options.yaml         # strenge Lints, keine Warnungen im CI
├── pubspec.yaml / pubspec.lock
└── README.md
```

Konventionen: Dateinamen `snake_case`, ein öffentlicher Typ pro Datei (Ausnahmen: kleine zusammengehörige Modelle), generierte Drift-Dateien `*.g.dart` eingecheckt und per `.gitattributes` als generiert markiert. Keine Datei über ~600 Zeilen ohne Begründung — große Dateien waren die Wartungsfalle; lieber früh teilen.

## 6. Datenbankschema (Drift/SQLite)

### 6.1 Grundsätze

- Primärschlüssel überall UUID (Text). Zeitstempel ISO-8601 UTC (Text) oder Unix-Millis — eine Konvention wählen und durchhalten: **Unix-Millis (Integer)** für Sortierung, Anzeige formatiert.
- Geld: `*_cents` Integer. Booleans: Integer 0/1 via Drift-Bool.
- Dateien (Fotos, PDFs, Signaturen) **nicht** als BLOB in SQLite, sondern im App-Dateisystem unter `media/<uuid>.<ext>`, referenziert über relativen Pfad + SHA-256. Thumbnails unter `media/thumbs/<uuid>.jpg`.
- Fremdschlüssel mit `ON DELETE CASCADE` dort, wo Kinder ohne Eltern sinnlos sind (Räume→Übergabe, Gegenstände→Karton); `SET NULL` bei optionalen Verknüpfungen (Dokument↔Abo).
- Jede Tabelle mit `created_at`/`updated_at`, wo Bearbeitung möglich ist.
- Indizes auf alle FK-Spalten und auf `entry_date`, `next_renewal_date`, `contract_end_date`, `target_date`.

### 6.2 Tabellen

**moves** — `id`, `title`, `target_date` (Millis, nullable bis festgelegt), `old_address`, `new_address`, `budget_cents` (nullable), `currency` (Default `EUR`), `status` (`planning|active|done|archived`), `created_at`, `updated_at`

**boxes** — `id`, `move_id` FK, `box_number` (Integer, eindeutig je Umzug: Unique-Index `(move_id, box_number)`), `label`, `room` (Zielraum, Freitext mit Vorschlägen), `status` (`packing|sealed|transit|unpacked`), `qr_payload` (`UT1:<uuid>:<box_number>`), `label_printed_at` (Integer Unix-Millis, nullable — Zeitpunkt des letzten Etikettendrucks, vgl. §10.2), `notes`, `created_at`, `updated_at`. **Globaler UNIQUE-Index auf `qr_payload`**: Der Payload enthält die Karton-UUID und ist damit weltweit eindeutig; der Index macht die Scanner-Suche zu einem direkten Lookup — der Offline-QR-Scanner findet einen Karton sofort und ohne vorherige Umzugsauswahl und öffnet ihn in seinem eigenen Umzug.

**box_items** — `id`, `box_id` FK, `name`, `quantity` (Default 1), `estimated_value_cents` (nullable), `photo_path` (nullable), `notes`, `created_at`, `updated_at`

**checklist_items** — `id`, `move_id` FK, `title`, `description`, `category` (`admin|contracts|home|finance|other`), `days_offset` (Integer relativ zu `target_date`, z. B. −14, 0, +14), `due_date_override` (nullable, schlägt Offset), `is_done`, `done_at`, `is_custom`, `sort_order`

**handovers** — `id`, `move_id` FK nullable, `type` (`move_in|move_out`), `property_address`, `handover_date`, `landlord_name`, `tenant_name`, `tenant_sig_path`, `landlord_sig_path` (SVG-Dateien im Medienordner), `tenant_sig_sha256`, `landlord_sig_sha256` (Text, nullable — SHA-256 der Signaturdateien, beim Unterschreiben berechnet und eingefroren, analog `photo_sha256` bei defect_photos/meter_readings, §9.2), `signed_at` (nullable), `prev_hash`, `chain_hash`, `supersedes_handover_id` (Text, nullable, FK auf `handovers.id`, ON DELETE SET NULL — Verweis auf die ersetzte Version, §9.3), `notes`, `created_at`, `updated_at`
> Signaturen als Datei statt Inline-SVG-Text: hält die DB klein, Hash über Dateibytes ist eindeutig. Nach dem Unterschreiben ist die Übergabe **gesperrt** (read-only); Änderungen erzeugen eine neue Version mit neuer Hashkette, die alte bleibt erhalten (siehe §9.3).

**handover_rooms** — `id`, `handover_id` FK, `name`, `condition` (`ok|defect|uninspected`), `notes`, `sort_order`

**handover_defects** — `id`, `room_id` FK, `title`, `description`, `severity` (`minor|major`), `repair_cost_cents` (Integer, nullable — geschätzte Reparaturkosten für die Kautionsabrechnung, v1.2 §10.1), `created_at` · Fotos über **defect_photos** (`id`, `defect_id` FK, `photo_path`, `photo_sha256`, `caption`, `sort_order`) statt JSON-Liste — abfragbar, löschbar, integritätsprüfbar.

**meter_readings** — `id`, `handover_id` FK, `type` (`electricity|gas|water_cold|water_warm|heating`), `meter_number`, `previous_value` (Real, nullable), `current_value` (Real), `unit` (`kWh|m3`), `photo_path`, `photo_sha256`, `warning_acknowledged` (Bool), `notes`

**keys_inventory** — `id`, `handover_id` FK, `key_type` (Freitext + Vorschläge: Wohnung, Haustür, Briefkasten, Keller, Garage), `quantity`, `label`, `handed_over` (Bool)

**ledger_entries** — `id`, `scope` (`move|deposit|rent|subscription|other`), `ref_id` (nullable, lose Referenz ohne FK, weil polymorph), `title`, `amount_cents` (negativ = Ausgabe, positiv = Eingang), `entry_date`, `receipt_path` (nullable), `notes`, `created_at`, `updated_at`

**vault_documents** — `id`, `title`, `category` (`contract|insurance|id_copy|invoice|warranty|other`), `file_path`, `file_sha256`, `mime_type`, `file_size_bytes`, `is_encrypted` (Bool, v1 immer false — Feld für v2 reserviert, UI verspricht nichts), `ocr_text` (nullable), `status` (`active|cancelled|archived`, Default `active`), `cancelled_at` (Integer Unix-Millis, nullable — Kündigungszeitpunkt, gesetzt nur bei `status = cancelled`), `contract_end_date` (nullable), `notice_period_days` (nullable), `notice_period_unit` (`days|weeks|months`, Default `days` — Einheit zu `notice_period_days`, v1.2 §12), `reminder_enabled` (Bool), `notes`, `created_at`, `updated_at`. Nur Dokumente mit `status = active` lösen Erinnerungen aus; gekündigte/archivierte Verträge bleiben ohne weitere Benachrichtigungen (§12).

**subscriptions** — `id`, `provider`, `title`, `amount_cents`, `billing_cycle` (`weekly|monthly|quarterly|halfyearly|yearly`, `weekly`/`halfyearly` seit v1.4), `next_renewal_date`, `notice_period_days` (nullable), `notice_period_unit` (`days|weeks|months`, Default `days`, v1.2), `linked_document_id` FK nullable, `is_cancelled`, `cancelled_at`, `notes`, `created_at`, `updated_at`

**saved_signatures** (v1.2) — `id`, `name`, `svg_path` (Signatur als SVG-Datei im Medienordner), `png_path` (transparentes Strich-PNG mit Alpha fürs Einbetten), `sha256` (über die SVG-Datei), `created_at`. Wiederverwendbare Signaturen des Nutzers für das Einbetten-Werkzeug (§10.5); das Übergabeprotokoll nutzt weiterhin seine eigenen, an die Übergabe gebundenen Signaturen (§10.6).

**custom_reminders** (v1.3, Schema v4) — `id`, `entity_type` (`document|subscription`), `entity_id`, `offset_value` (Integer), `offset_unit` (`days|weeks|months`, Default `days`), `anchor` (`notice_deadline|contract_end`, Default `notice_deadline`), `created_at`. Benutzerdefinierte Erinnerungen je Dokument/Abo (§12); bewusst ohne FK (polymorphe Referenz wie `ledger_entries.ref_id`).

**template_documents** (v1.2) — `id`, `template_id` (Kennung der Vorlage, z. B. `cv`, `kuendigung_wohnung`), `design_id` (gewähltes Design), `title`, `data_json` (Formulardaten als JSON, damit das Dokument jederzeit weiterbearbeitet werden kann), `vault_document_id` FK nullable (das erzeugte PDF im Tresor), `created_at`, `updated_at`. Vorlagen-System §10.10.

**emergency_card** — Singleton (`id` = `singleton`), `full_name`, `blood_type`, `allergies`, `medications`, `emergency_contact_1`, `emergency_contact_2`, `health_insurance`, `policy_number`, `notes`, `updated_at`

**app_settings** — `key` (PK), `value` (Text): Theme, Erinnerungs-Vorlauf, EXIF-Strip-Default, Onboarding-gesehen, Schema-/Seed-Version. Keine Secrets hier ablegen.

### 6.3 Volltextsuche (FTS5)

Virtuelle Tabelle `search_index` (FTS5) über: Dokumenttitel + OCR-Text + Notizen, Gegenstandsname, Kartonlabel/-raum, Checklisten-Titel, Ledger-Titel. Synchronisation per Drift-Triggern oder explizit im DAO bei jedem Schreibvorgang — explizit ist testbarer; dann aber konsequent in einer Transaktion mit dem Hauptdatensatz. Suche mit `MATCH` + Prefix (`wort*`), Treffer nach Typ gruppiert anzeigen, Tippen öffnet das Objekt. Diakritika: FTS5-Tokenizer `unicode61 remove_diacritics 2`, damit „Kündigung" auch über „Kundigung" gefunden wird. **Testpflicht:** Ein Integrationstest beweist, dass FTS5 in der gebündelten SQLite auf dem Zielgerät existiert; falls nicht, Fallback `LIKE`-Suche (langsamer, aber funktional) statt Absturz.

### 6.4 Migrationen

`schemaVersion` startet bei 1. Jede Änderung: Version +1, Migrationsschritt, Test mit alter DB-Datei (Fixture) → neue Version, Daten bleiben. Nie Tabellen droppen ohne Backup-Pfad. Vor jeder Migration (ab v2) automatisches DB-Backup in `backups/pre-migration-<version>.db`, aufbewahrt für die letzten 2 Migrationen. **Aktueller Stand: Version 6** — v6 (Dokument- & Tabellen-Paket, §10.21) ergänzt ausschließlich die beiden Tabellen `external_documents` (Herkunft extern geöffneter Dokumente: Quell-URI, Anzeigename, MIME, Format, Größe, SHA-256, Rückschreib-Recht, aktuelle Version, Import-/Bearbeitungszeit) und `external_document_versions` (je Version Herkunft `imported`/`edited`/`saved_back`, SHA-256, Größe) — beide per Existenz-Guard idempotent angelegt (`tableExists`), FK auf `vault_documents`/`external_documents` mit ON DELETE CASCADE, keine Bestandstabelle berührt; der Migrationstest migriert eine echte v5-Fixture-DB (inkl. Teilzustand mit bereits vorhandenen Tabellen) und prüft Datenerhalt und Cascade. v5 (Paket 3, v1.7.0) ergänzt 13 Tabellen (`deposits`, `deposit_documents`, `handover_presets`, `handover_component_hashes`, `status_history`, `move_cases`, `move_case_photos`, `cost_scenarios`, `cost_scenario_items`, `document_links`, `cancellation_packages`, `redaction_profiles`, `stamp_favorites`) sowie die Spalten `open_first` an `boxes`, `status`/`door_width_cm`/`stairs_note`/`disassembly_note` an `box_items` und `warranty_until`/`guarantee_until` an `vault_documents` — reine Ergänzungen mit Defaults, keine Bestandsdaten berührt; der Migrationstest migriert eine echte v4-Fixture-DB und prüft Datenerhalt und Defaults, die älteren Fixture-Tests (v1–v3) laufen bis v5 durch. v4 (v1.3) ergänzt nur die Tabelle `custom_reminders` (reines `createTable`, keine Bestandsdaten berührt); der Migrationstest migriert eine echte v3-Fixture-DB und prüft Datenerhalt. v3 (Erweiterung §3.6) ergänzt die Tabellen `saved_signatures` und `template_documents`, die Spalte `notice_period_unit` an `vault_documents` und `subscriptions` sowie `repair_cost_cents` an `handover_defects`; der Migrationstest migriert eine echte v2-Fixture-DB und prüft Datenerhalt und Defaults. v2 ergänzt den globalen UNIQUE-Index auf `boxes.qr_payload`, die Signatur-Hash-Spalten (`tenant_sig_sha256`/`landlord_sig_sha256`) und `supersedes_handover_id` inkl. FK an `handovers` (Spaltenumbenennung `previous_version_id` → `supersedes_handover_id` plus Tabellen-Rebuild, weil SQLite FKs nicht per ALTER an bestehende Spalten hängen kann) sowie `status`/`cancelled_at` an `vault_documents`; der Migrationstest migriert eine echte v1-Fixture-DB und prüft Datenerhalt, Index und FK-Verhalten (ON DELETE SET NULL).

### 6.5 Seed-Daten

Beim Anlegen eines Umzugs: Checkliste aus Anhang A (mit Offsets), Standardräume für Übergaben (Anhang B). Seed ist Code (`seed.dart`), keine externe Datei, und wird nur einmal je Umzug/Übergabe eingefügt — danach gehört er dem Nutzer (änder-/löschbar, kein Re-Seed bei App-Update).

## 7. Medien-Pipeline

### 7.1 Import

Quellen: Kamera (über System-Kamera-App per Intent oder In-App-Vorschau nur für QR), Galerie/SAF-Picker, Dokumenten-Import (PDF/Bild). Verarbeitung immer in einem Isolate (`compute`), nie auf dem UI-Thread:

1. Datei in App-Ordner kopieren (Original wird nie verändert).
2. Bilder: Das Original wird **unverändert in voller Auflösung und Qualität** gespeichert (seit v1.4; davor 1600 px / JPEG-Qualität 82) — JPEG/PNG byte-identisch, andere Formate (z. B. WebP/GIF) in voller Auflösung mit JPEG-Qualität 100 gewandelt, weil nur JPEG/PNG in PDFs einbettbar ist. **EXIF entfernen** bleibt eine Nutzer-Einstellung (Default an, in Einstellungen abschaltbar — Standortdaten in Übergabefotos sind ein echtes Risiko beim Teilen); sie ist der einzige Grund für einen Re-Encode und kodiert dann in voller Auflösung mit Qualität 100. EXIF-Orientierung wird für Anzeige-Maße und Thumbnail angewandt. Thumbnail **300 px** als separate Ableitung erzeugen.
3. SHA-256 über die gespeicherte Datei berechnen und in der DB ablegen.
4. PDFs unverändert übernehmen, aber Seitenzahl/Größe prüfen; beschädigte PDFs mit klarer Fehlermeldung ablehnen statt später abzustürzen.

Grenzen: **Kein Größenlimit beim Datei-Import** (seit v1.4 — die Datei bleibt auf dem eigenen Gerät; die früheren 50 MB Ablehnung sind entfernt). Warnung bei < 200 MB freiem Speicher, Anzeige des Gesamtverbrauchs in den Einstellungen. 50+ Fotos in einer Übergabe dürfen weder OOM noch Ruckeln verursachen: Listen zeigen nur Thumbnails, Vollbilder lazy. (Die Restore-Limits des Backup-Archivs in §8 — 200 MB je Eintrag, 2 GB gesamt — sind davon unberührt: Archiv-Schutz gegen defekte/manipulierte Backups.)

### 7.2 Anzeige und Teilen

Vollbild-Ansicht mit Zoom, Wischen zwischen Fotos eines Mangels. Teilen einzelner Fotos/PDFs über Share-Sheet mit `FileProvider`-URI (nie `file://`). Vor dem Teilen eines Protokolls: Vorschau des fertigen PDFs, damit der Nutzer sieht, was er sendet.

### 7.3 Konsistenz DB ↔ Dateien

- Schreiben: erst Datei vollständig schreiben (Temp-Datei + atomares Rename), dann DB-Eintrag in Transaktion. Schlägt die DB fehl, Temp-Datei löschen.
- Löschen: erst DB-Eintrag, dann Datei; verwaiste Dateien findet ein Aufräum-Lauf in den Einstellungen („Speicher prüfen": verwaiste Dateien, fehlende Dateien, Hash-Abweichungen melden, Löschen nur nach Bestätigung).
- Integritätsprüfung: Hash-Abgleich für Protokollfotos vor PDF-Erzeugung; Abweichung = deutliche Warnung im PDF-Vorlauf und in der UI, kein stilles Weiterarbeiten.

## 8. Kryptografie & Backup (.utvault)

### 8.1 Bedrohungsmodell (ehrlich)

Das Backup schützt vor: Mitlesen der exportierten Datei (Cloud-Ablage des Nutzers, verlorener USB-Stick, weitergeleitete Datei). Es schützt **nicht** vor: entsperrtem Gerät, Malware auf dem Gerät, schwachem Passwort (Brute Force offline möglich — deshalb starke KDF), vergessenem Passwort (**keine Wiederherstellung möglich** — das muss die UI vor dem Export unmissverständlich sagen, mit Bestätigungs-Checkbox).

### 8.2 Verfahren

- **KDF:** Argon2id bevorzugt (Speicher ≥ 64 MiB, Iterationen ≥ 3, Parallelität 1, Salt 16 Byte zufällig), falls die gewählte Library es auf Android zuverlässig liefert; sonst PBKDF2-HMAC-SHA256 mit **≥ 210.000** Iterationen (höher, wenn die Geräteperformance es erlaubt; Ziel: ~0,5–1 s Ableitungszeit auf Mittelklasse-Gerät). Entscheidung + Parameter werden im Manifest gespeichert, damit künftige Versionen alte Backups lesen können.
- **Verschlüsselung:** AES-256-GCM, Schlüssel 32 Byte aus KDF, Nonce 12 Byte zufällig je Backup (nie wiederverwenden), Auth-Tag 16 Byte. Zusätzliche authentifizierte Daten (AAD) = Manifest-Header, damit Metadaten nicht unbemerkt geändert werden können.
- **Zufall:** ausschließlich kryptografisch sicherer Zufall (`Random.secure()` / Library-Standard), nie `Random()` ohne Seed-Sicherheit.
- **Passwort:** Mindestlänge 10 Zeichen, Stärkemesser, keine Speicherung des Passworts oder Schlüssels auf dem Gerät, Schlüssel nach Gebrauch aus dem Speicher verwerfen (soweit Dart es zulässt — keine falschen Versprechen über Memory-Wiping in GC-Sprachen).

### 8.3 Dateiformat

```text
.utvault  =  [Header-Manifest als JSON, UTF-8, längenpräfixiert]
             [AES-256-GCM-Ciphertext des ZIP-Payloads inkl. Tag]
ZIP-Payload enthält:
  manifest.json     schema_version, app_version, created_at (ISO-8601),
                    kdf {type, salt_b64, iterations/memory}, nonce_b64,
                    payload_sha256 (über unverschlüsseltes ZIP), counts {…}
  database.sqlite   konsistenter Snapshot (VACUUM INTO / Backup-API)
  media/…           alle Mediendateien mit relativen Pfaden
```

Der Snapshot muss konsistent sein: keine halb geschriebene DB sichern (Drift-Transaktion/`VACUUM INTO` verwenden, nicht die Live-Datei kopieren, während geschrieben wird). Dateiname-Vorschlag: `umzugtresor-backup-2026-12-22.utvault`.

### 8.4 Restore (atomar, mit Rollback)

1. Datei wählen (SAF), Manifest lesen, Version prüfen (neuere `schema_version` als App → abbrechen mit Update-Hinweis, nichts anfassen).
2. Passwort abfragen, Schlüssel ableiten, entschlüsseln; GCM-Tag-Fehler = „Passwort falsch oder Datei beschädigt" (nicht unterscheiden — das wäre ein Orakel).
3. `payload_sha256` und Dateihashes prüfen, ZIP auf Path-Traversal prüfen (keine `../`-Einträge, keine absoluten Pfade, Größenlimits gegen Zip-Bomben).
4. In ein **Temp-Verzeichnis** entpacken, DB dort öffnen und Integrität prüfen (`PRAGMA integrity_check`, erwartete Tabellen).
5. Erst dann: aktuelle Daten in `backups/pre-restore-<zeitstempel>/` sichern, Temp als neue Datenbasis übernehmen, App-Zustand neu laden.
6. Bei jedem Fehler vor Schritt 5: Temp löschen, Bestand unverändert, verständliche Fehlermeldung.
7. UI warnt vorher: „Restore ersetzt alle aktuellen Daten." Mit Anzeige, was im Backup ist (Datum, Anzahl Umzüge/Dokumente/Fotos) und was aktuell vorhanden ist.

Zusätzlich: unverschlüsselter CSV-Export je Bereich (Ledger, Kartons/Inventar, Abos) für Tabellenkalkulation — klar als unverschlüsselt gekennzeichnet. CSV: UTF-8 mit BOM (Excel), Semikolon-Trenner für deutsches Excel, korrektes Quoting (Testfälle §16), Beträge als Dezimal mit Komma plus separate Cent-Spalte für Maschinenlesbarkeit.

## 9. Hashkette des Übergabeprotokolls

### 9.1 Zweck und Grenze

Die Hashkette macht nachträgliche Änderungen am Protokoll **erkennbar**, sie macht das Protokoll nicht fälschungssicher und ersetzt keine qualifizierte elektronische Signatur nach eIDAS. Genau so steht es im PDF und in der App (N9). Zeitstempel stammen von der Geräteuhr und können falsch sein — auch das steht im PDF.

### 9.2 Kanonische Berechnung

Damit ein Hash reproduzierbar ist, wird exakt definiert, was gehasht wird:

```text
kanonisch(übergabe) = JSON mit sortierten Schlüsseln, UTF-8, ohne Leerzeichen,
  Felder: id, type, property_address, handover_date, landlord_name, tenant_name,
          räume[] (name, condition, notes, mängel[] (title, description, severity,
          foto_sha256[] sortiert)), zähler[] (type, meter_number, previous, current,
          unit, foto_sha256), schlüssel[] (key_type, quantity, label, handed_over),
          signatur_sha256_mieter, signatur_sha256_vermieter, signed_at
chain_hash = SHA-256( prev_hash_bytes || UTF-8(kanonisch) )
```

- `signatur_sha256_mieter`/`signatur_sha256_vermieter` sind die Werte der Spalten `tenant_sig_sha256`/`landlord_sig_sha256` (§6.2): Sie werden beim Unterschreiben aus den Signaturdateien berechnet, als Spalten eingefroren und von der Verifikation bevorzugt aus der Spalte gelesen (Nachberechnung aus der Datei nur für Altbestand ohne Spaltenwert) — exakt wie `foto_sha256` bei Mängeln und Zählern.
- `prev_hash` = `chain_hash` der vorherigen unterschriebenen Übergabe desselben Umzugs (Einzug → Auszug), sonst 32 Nullbytes.
- Zahlen kanonisch formatieren (feste Dezimaldarstellung), `null` explizit, keine Locale-Formatierung im Hash-Input.
- Der Hash wird beim Unterschreiben berechnet und eingefroren; das PDF zeigt ihn vollständig (monospace, umbrechbar) plus einen QR-Code mit `UT-HASH:<chain_hash>`, damit ein Ausdruck gegen die App geprüft werden kann.
- Verifikation in der App: „Protokoll prüfen" berechnet neu und zeigt Übereinstimmung oder Abweichung je Bereich (Fotos, Zähler, Text) — Abweichung wird erklärt, nicht nur rot markiert.
- **Vollständigkeits-Check vor dem Signieren (v1.2, Paket D3):** Vor dem Unterschreiben prüft die App die Übergabe und warnt vor Ort, solange man noch da ist: Raum ohne Prüfung (`uninspected`), Mangel ohne Foto, Zähler ohne Stand oder ohne Nummer, fehlende Schlüssel-Einträge, fehlende Partei-Namen. Die Warnliste erscheint als Dialog mit „Trotzdem unterschreiben" und „Zurück zur Prüfung" — sie blockiert nicht hart (bewusste Entscheidung des Nutzers bleibt möglich), aber nichts fehlt mehr still. Die Prüfung ist reine Logik über den geladenen Datensatz (testbar ohne UI).

### 9.3 Versionierung statt Überschreiben

Unterschriebene Übergaben sind unveränderlich. Korrektur = „Neue Version erstellen": kopiert Inhalte, verweist auf Vorgänger (`prev_hash` = Hash der Vorgängerversion, `supersedes_handover_id` = ID der Vorgängerversion als echter Fremdschlüssel auf `handovers.id` mit ON DELETE SET NULL — wird der Vorgänger gelöscht, bleibt die neue Version bestehen und der Verweis leert sich), alte Version bleibt lesbar und exportierbar. Anzeige in der App: „Ersetzt Version vom …" mit Datum der Vorgängerversion. So bleibt die Kette lückenlos und niemand kann behaupten, die App habe still etwas geändert.

## 10. PDF-Engine

Alle PDFs: A4, eingebettete Schrift, Seitenzahlen „Seite X von Y", Erstellungsdatum, App-Name in der Fußzeile. Erzeugung in einem Isolate bei großen Protokollen mit Fortschrittsanzeige; Abbruch möglich.

### 10.1 Übergabeprotokoll

Deckblatt (Typ Ein-/Auszug, Adresse, Datum, Parteien), Raumübersicht als Tabelle (Raum, Zustand, Mängelanzahl), je Raum Mängel mit Fotos (max. 2 pro Seite, Bildunterschrift mit Raum + Mangel), Zählertabelle (Typ, Nummer, alt, neu, Einheit, Foto-Verweis; übernommene Plausibilitätswarnung wird ausgewiesen), Schlüsselverzeichnis, Ledger-Auszug (Kaution/Miete, falls vorhanden), Signaturseite (beide Unterschriften als Bild, Name, Datum), letzte Seite: Hashkette (prev/chain), QR-Code, Rechtshinweis-Block (§18.3). Leere Bereiche werden als „keine Einträge" ausgewiesen, nicht weggelassen — ein Protokoll darf keine stillen Lücken haben.

**v1.2 — Foto-Beweisregister (Paket D6):** Das Protokoll erhält zusätzlich ein Beweisregister aller Fotos (Mängel- und Zählerfotos): je Foto Aufnahmezeit (`created_at`), SHA-256 (`photo_sha256`) und Zuordnung (Raum/Mangel bzw. Zähler). Das Register ist Teil des PDFs (eigener Abschnitt nach den Mängeln), damit Zeit und Fingerabdruck jedes Beweisfotos im Dokument selbst prüfbar sind.

**v1.2 — Vergleich + Kautionsabrechnung (Paket D2):** Zu einer Auszugs-Übergabe kann ein Vergleich mit der verknüpften Einzugs-Übergabe erzeugt werden (Verknüpfung über `move_id` bzw. Adresse/Vorgänger-Kette): je Raum Gegenüberstellung (Zustand/Mängel Einzug vs. Auszug) mit Differenzliste (neu entstandene Mängel, behobene Mängel, unverändert). Die Kautionsabrechnung summiert je neuem Mangel die hinterlegten Reparaturkosten (`handover_defects.repair_cost_cents`), verrechnet sie mit der Kaution aus dem Ledger (scope `deposit`) und weist den Restbetrag aus — als eigener PDF-Bericht (Stack wie §10.1). Fehlende Kosten bleiben als „nicht beziffert" sichtbar statt still 0 €.

### 10.2 QR-Etikettenbogen

A4, Raster z. B. 3 × 7 Etiketten (70 × 40 mm) oder 2 × 4 groß; je Etikett: QR (`UT1:<uuid>:<box_number>`), große Kartonnummer, Label, Zielraum, Schneidemarkierungen. Auswahl: alle Kartons eines Umzugs oder nur noch nicht gedruckte (Flag `label_printed_at` an `boxes` ergänzen). QR-Fehlerkorrekturstufe M, Mindestgröße 25 mm, damit billige Scanner und schlechtes Licht noch funktionieren. **v1.2 (Paket D5):** Jedes Etikett trägt zusätzlich Klartext, der ohne App lesbar ist: Kartonnummer, Zielraum und die ersten Inhalte (Gegenstandsnamen, gekürzt). Mehrere Layouts wählbar (kompakt 3 × 7, groß 2 × 4, Listenlayout A4 mit einer Zeile je Karton inkl. Inhalts-Klartext) — Druck über den bestehenden Teilen-/Druckweg.

### 10.3 Versicherungsinventar & Notfallkarte

Inventar: je Karton Gegenstände mit Menge und Schätzwert, Summen je Karton und gesamt, Fotos als Anhang optional, Hinweis „Schätzwerte des Nutzers, keine Bewertung". Notfallkarte: eine Seite (plus optional Scheckkarten-Format 85 × 55 mm doppelt auf A4), große Schrift, nur ausgefüllte Felder, Warnhinweis, dass die Karte sensible Daten enthält.

### 10.4 Echte Redaction (Schwärzen)

Ablauf, ohne Abkürzung:

1. PDF öffnen, Seite als Bild rendern (mind. 200 dpi, bei kleinen Schriften 300 dpi).
2. Nutzer zieht Rechtecke über die Seite (Touch, mit Zoom, Rechtecke verschieb-/löschbar, Liste der Bereiche).
3. In den Rechtecken werden die Pixel dauerhaft schwarz gesetzt — auf dem Bitmap, nicht als Overlay.
4. Gerasterte Seite wird als neue PDF-Seite **ohne Textlayer** gespeichert; nicht bearbeitete Seiten dürfen ihren Text behalten, aber Metadaten (Titel, Autor, XMP) werden aus dem Ergebnis entfernt.
5. Ergebnis als neue Datei speichern (Original nie überschreiben), Dateiname mit Suffix `-geschwaerzt`.
6. UI erklärt den Unterschied zu bloßem Übermalen in einem Satz und warnt: geschwärzte Bereiche sind unwiderruflich weg, Rest der Seite ist ein Bild (nicht durchsuchbar).

Testpflicht: Nach Redaction darf der geschwärzte Text weder per Textextraktion noch per Suche im Ergebnis auffindbar sein; ein Test mit bekanntem Geheimtext beweist das.

### 10.5 Merge, Signatur einbetten, Komprimieren

Merge: Reihenfolge per Drag-and-Drop, Seitenzahl je Quelle anzeigen, Ergebnis prüfen. Signatur einbetten: gespeicherte Signatur als Bild auf gewählter Seite/Position platzieren, mit Hinweis, dass das keine qualifizierte Signatur ist. **v1.2 (Paket A):** Die Signatur wird als transparentes Strich-PNG (Alpha) gerendert — kein weißer Kasten; Signaturen sind gespeichert und wiederverwendbar (`saved_signatures`, §6.2): einmal zeichnen, benennen, beliebig oft verwenden. Die Platzierung erfolgt frei per Drag + Skalieren auf der gerenderten Seiten-Vorschau (gleiches Interaktionsmuster wie Redaction, §10.4) — keine hart codierte Position. Das Seitenverhältnis der Signatur bleibt beim Skalieren erhalten (kein Verzerren). Komprimieren: nur als ehrliche Bild-Neukodierung gerasterter Seiten mit Qualitätswahl und Vorher/Nachher-Größe; wenn das Ergebnis größer wird, das sagen und das Original behalten. Keine Funktion versprechen, die die Library nicht hergibt — lieber streichen als vortäuschen.

### 10.6 Signatur-Canvas

Freihand-Zeichnen mit Strichglättung, Rückgängig, Löschen, Linienbreite konstant. Export als SVG (Pfaddaten, skalierbar) + PNG-Rendering fürs PDF. Leere Signatur kann nicht gespeichert werden; Mindeststrichlänge gegen versehentliches Tippen. Signatur wird mit Zeitstempel und Name verknüpft und geht in die Hashkette ein (§9.2). **v1.2:** Zusätzlich rendert das Pad ein transparentes Strich-PNG (nur die Striche auf Alpha, ohne den weißen Pad-Hintergrund) für das freie Einbetten (§10.5) und für gespeicherte Signaturen (`saved_signatures`).

### 10.7 PDF Pro — echtes Editieren mit Textlayer (v1.2, Paket B)

Engine: `syncfusion_flutter_pdf` (§4.3, Auflagen dort). Das Dokument wird strukturell geladen, verändert und gespeichert — vorhandener Text bleibt Text (extrahierbar/selektierbar), es wird nichts gerastert. Funktionen: Text mit Schriftgröße/Farbe an freier Position auf eine Seite zeichnen; Stempel (Text in Rahmen, z. B. „Bezahlt", „Kopie", Freitext) platzieren; Bilder (Foto, gespeicherte Signatur) platzieren/skalieren; Seiten teilen (Split in zwei Dateien oder Bereich exportieren), löschen, umsortieren, rotieren; Seitenzahlen- und Datums-Stempel auf alle Seiten. Platzierung von Text/Stempel/Bild nutzt dieselbe Vorschau-Interaktion wie §10.5 (Seite gerendert anzeigen, Element ziehen, dann in PDF-Koordinaten umrechnen und strukturell einfügen). Ergebnis ist immer eine neue Datei; Originale werden nie überschrieben. **Grenzen, die die UI ehrlich benennt:** Bestehenden Text inhaltlich umschreiben kann die Engine nicht zuverlässig (kein „Text im PDF ändern"-Versprechen); dafür gibt es die Textebene bei DOCX (§10.8) und die Raster-Werkzeuge. Redaction bleibt ausschließlich Raster (§10.4).

**PDF Studio (v1.3):** Drei weitere Werkzeuge auf derselben Engine. (1) **Text visuell ersetzen:** Treffer aus der Volltextsuche (siehe v1.4-Absatz unten) werden auf der gerenderten Seite markiert; das alte Wort/die alte Zeile wird mit einem Rechteck in wählbarer Farbe (Pipette aus dem Seiten-Render + Farbwähler, Standard Weiß) abgedeckt und der Ersatztext in extrahierter Größe/Stil neu gezeichnet. **Ehrliche Grenze (Pflicht-Hinweis in der UI):** Das ist ein rein visueller Eingriff — es wird **nicht** in den Content-Stream eingegriffen, der Originaltext bleibt in der Datei enthalten, extrahierbar und durchsuchbar; endgültiges Entfernen geht nur per Schwärzen (§10.4). **Kein Reflow** (Ersatz steht ab der Originalposition, Folgezeilen rücken nicht nach) und **kein echtes Font-Matching** eingebetteter Schriften (seit v1.4 wird die Schrift-Kategorie des Originals — Helvetica/Times/Courier — übernommen, nie die eingebettete Originalschrift selbst; die Textfarbe liefert der Extraktor nicht, sie wird seit v1.4 aus dem Seiten-Render gesampelt und ist per Farbwähler korrigierbar). Die Bounds-Umrechnung berücksichtigt Seitenrotation und CropBox; der Extraktor liefert Zeichen-Bounds im **gespeicherten (ungeroteten)** Seiten-Raum, die Umrechnung in den Anzeige-Raum läuft über `storedRectToDisplayRect` (Planner-Modell ist verbindlich). **Scan-PDFs ohne Textlayer** liefern keine Treffer und werden in der Suche ausdrücklich als solche benannt — Bearbeitung dort nur über den Raster-Pfad (§10.4/§10.5) bzw. den Elemente-Modus des Seiten-Editors. (2) **Bereich abdecken:** Rechteck per Drag ziehen (Muster §10.4), farbig füllen; optional danach Text/Bild an gleicher Stelle platzieren (§10.5-Platzierung). (3) **Objekte entfernen:** Annotationen und Formularfelder auflisten und gezielt löschen (`annotations.remove`/`form.fields.remove`); Widget-Annotationen gehören zu ihren Formularfeldern und verschwinden mit ihnen.

**Suche + Seiten-Editor (v1.4):** Die Volltextsuche läuft über einen eigenen seitenweiten Suchindex (`lib/core/pdf/pdf_search_index.dart`, reines Dart): Der Glyphen-Strom aus `extractTextLines` (Zeilen → Wörter → Glyphen) wird normalisiert (Whitespace-Kollaps inkl. NBSP, Ligaturen expandiert, weiche Trennstriche und Zero-Width-Zeichen entfernt, case-insensitive per Rune längenerhaltend) und mit Zeichen→Bounds-Mapping durchsucht. Ob zwischen zwei Glyphen ein Leerzeichen steht, entscheidet eine Abstands-Heuristik (horizontale Lücke > 15 % der Schriftgröße des vorherigen Elements, auf 1–6 pt geklemmt; Überlappungen zählen nie) — damit werden TJ-gesplittete Wörter („Hard"+"ware") ohne falsches Leerzeichen verbunden und abstand-getrennte Wörter („Hardware Notes" im Chromium/Skia-Export) korrekt getrennt; Glyphen ohne Text (Type-3-/Symbol-Runs) werden übersprungen und können eine Zeile nicht vergiften. Zwei Varianten (Extraktor-Reihenfolge und geometrisch sortiert) werden aufgebaut und über die Glyphen-Menge dedupliziert; Treffer sind Union-Rects pro Zeile mit Metadaten (Median-Größe, Mehrheits-Stil, häufigster Schriftname). Syncfusion `findText` dient nur als Gegenprobe (Treffer ohne nennenswerte Bounds-Überschneidung werden mit den alten Wort-Metadaten ergänzt). Der **Seiten-Editor** („Seite bearbeiten (Editor)", Bearbeiten-Modus des einheitlichen Editors) bietet Tap-a-line: Zeile auf der gerenderten Seite antippen (Hit-Test `pdfLineAtPoint` über denselben Index, Toleranz 4 pt, max. Abstand 18 pt — reine UX-Toleranzen) → Editor mit vorbefülltem Text, Größe, Stil, Schrift-Kategorie und gesampelten Farben (Deckfarbe = Ring-Median um die Zeile, Textfarbe = Median der dunkelsten 10 % Pixel in der Zeile; Nicht-Uniformität des Hintergrunds wird erkannt und mit Warnung benannt). Anwenden = Zeile abdecken + Ersatz neu zeichnen (`replaceLineVisually`, mehrzeiliger Ersatz wird mit dem Export-Umbruch umgebrochen, Zeilenhöhe 1,25 × Größe, ab der Oberkante der Originalzeile; Überstand über den Zeilenbereich wird in der UI benannt). Der Elemente-Modus legt dieselben Element-Typen wie §10.11 als Overlay auf bestehende Seiten (`applyElementsToPage`) — mit Z-Reihenfolge, Ausblenden, Duplizieren, Sperren und Undo/Redo. Jede Anwendung erzeugt eine neue Arbeitsdatei; das Original bleibt unverändert.

### 10.8 Alle Dateitypen — Viewer und Editoren (v1.2, Paket C)

Der Tresor bekommt einen Dokument-Viewer: PDF (Seiten per pdfx blättern/zoomen), Bild (Zoom), Text/Markdown (Ansicht + gerenderte Vorschau), DOCX (Textansicht aus der XML-Ebene), sonstige Dateien (Metadaten + Teilen/Öffnen extern). Import zusätzlich: `md`, `txt`, `docx` und generische Dateien als Container (speichern, Hash, teilen — ohne Inhaltsversprechen). Editoren:
- **MD/TXT:** Volltext-Editor; Speichern schreibt die Datei atomar neu und aktualisiert `file_sha256`/`file_size_bytes` (§7.3). MD-Vorschau über `flutter_markdown_plus` (§4.3; Netz-Bilder/Links werden nicht geladen/geöffnet).
- **Bild:** Zuschneiden (Drag-Rechteck), Rotieren, Zeichnen/Beschriften auf dem Bild (Canvas wie §10.6); Ergebnis als neue Datei (Original bleibt) oder Ersetzen mit Hash-Aktualisierung — der Nutzer wählt.
- **DOCX:** Echte Textbearbeitung auf der XML-Ebene (`word/document.xml` via `xml`+`archive`): Absätze werden als editierbare Textabschnitte angeboten; geänderter Text wird in die Run-Struktur zurückgeschrieben (`w:t`, `xml:space="preserve"` bei Rand-Leerzeichen). **Ehrliche Grenze:** Läuft ein logischer Text über viele Runs mit wechselnder Formatierung, wird der Abschnitt als Ganzes ersetzt und die Formatierung des ersten Runs übernommen; Tabellen/Bilder im Dokument bleiben unverändert erhalten, sind aber nicht editierbar. Was sich nicht sicher zurückschreiben lässt, wird als „nur Ansicht" markiert — kein stilles Zerstören des Dokuments (Arbeitskopie + Validierung durch erneutes Parsen vor dem Speichern).

### 10.9 Wohnungsgeberbestätigung (v1.2, Paket D7)

Aus einer Einzugs-Übergabe (§10.1) wird auf Knopfdruck eine Wohnungsgeberbestätigung als PDF erzeugt: Vermieter/Wohnungsgeber, Mieter, Adresse, Einzugsdatum — vorausgefüllt aus den Protokolldaten, vor dem Export editierbar. Gleicher PDF-Stack wie §10.1, Ablage als Dokument im Tresor möglich.

### 10.10 Vorlagen & Designs (v1.2, Paket E)

Prinzip: **Erst Design wählen, dann schreiben.** Für jeden Dokumenttyp zeigt die Galerie mindestens 3 Designs als Vorschau-Karten; der Nutzer wählt, füllt ein Formular, kann den erzeugten Text danach frei editieren (Textansicht) und exportiert als PDF (Stack aus §10) und/oder speichert das Dokument im Tresor. Die Formulardaten bleiben in `template_documents` (§6.2) gespeichert, damit jedes Dokument später weiterbearbeitet und in einem anderen Design neu exportiert werden kann. Alle Designs sind lokale Daten/Code — keine Runtime-Downloads, keine Web-Templates.

Umgesetzte Dokumenttypen (Auswahl per Web-Recherche zu Alltags-Dokumenten im deutschen Kontext belegt; die Recherche-Notiz liegt dem Bau bei): Lebenslauf (CV-Builder, Flaggschiff, **mindestens 4 Designs**: klassisch, modern, kompakt, kreativ — Stammdaten, Erfahrung, Ausbildung, Skills, Foto optional, Vorschau vor Export), Bewerbungsanschreiben, Kündigung Wohnung, Kündigung Vertrag (allgemein), Kündigung Mitgliedschaft/Verein, Vollmacht (allgemein), Rechnung (Kleinunternehmer/Freelancer, ohne Steuerberatung — mit Pflichtfeld-Hinweisen), Quittung, Einladung, Sitzungs-/Besprechungsprotokoll. Weitere Typen dürfen ergänzt werden, wenn sie demselben Muster folgen (Designs + Formular + editierbarer Text + PDF). Rechtliche Vorlagen sind Formulierungshilfen, keine Rechtsberatung — das sagt die UI bei Kündigung/Vollmacht in einem Satz. Bestehende Generatoren (Übergabeprotokoll §10.1, Wohnungsgeberbestätigung §10.9) behalten ihr Verhalten; sie werden nicht zwangsweise ins Vorlagen-Prinzip überführt, solange das ihr Format sprengen würde.

### 10.11 PDF erstellen (v1.3; Editor-Ausbau v1.4)

Kompositions-Modus im PDF Studio und Erstellen-Modus des einheitlichen Editors (der Bearbeiten-Modus für bestehende Seiten ist der Seiten-Editor in §10.7): Aus leeren Seiten (A4 595×842 pt oder Letter 612×792 pt, Hoch-/Querformat) wird ein neues PDF gebaut. Elemente — Textblock, Bild, Signatur, Rechteck, Linie — werden per Drag platziert und per Eckgriff skaliert (gleiches Interaktionsmuster wie §10.5); eine Elementliste pro Seite erlaubt Reihenfolge ändern (Z-Reihenfolge), Ausblenden, Duplizieren und Löschen; Seiten lassen sich hinzufügen, entfernen und sortieren (Logik aus §10.7-Seitenverwaltung); Undo/Redo läuft über unveränderliche Snapshots der Komposition. Textblöcke sind mehrzeilig mit echtem Umbruch: Die Vorschau bricht per TextPainter um, **verbindlich** ist der Export-Umbruch des PdfProService (Syncfusion `measureString` über `layoutComposeTextLines` — geteilt mit dem Seiten-Editor); die Texthöhe im Export folgt diesem Umbruch. Textblöcke tragen Schriftfamilie (Helvetica/Times/Courier), Fett/Kursiv, Farbe und Größe ohne willkürliche Obergrenze (nur > 0; der Größen-Slider ist eine Bedien-Hilfe, die Direkteingabe ist maßgeblich); läuft ein Block über den Seitenrand, warnt die UI statt zu kappen — der Export zeichnet wie eingegeben. Signaturen kommen aus den gespeicherten Signaturen (§10.5) und werden als Bild eingefügt (UI-Hinweis: keine digitale Signatur). Export erzeugt ein neues strukturelles PdfDocument (Text bleibt Text) und legt es als Dokument mit SHA-256 im Tresor ab (§7.3); zusätzlich ist ein Export per Teilen möglich. Es gibt bewusst keinen WYSIWYG-Textfluss über Seiten hinweg und keine nachträgliche Bearbeitung der Komposition nach dem Export — das erzeugte PDF wird danach mit den Werkzeugen aus §10.7/§10.4 weiterbearbeitet.

### 10.12 HTML-Vorlagen-Engine (v1.5, eigene Engine)

Lokale HTML/CSS-Vorlagen mit eigenem Editor — bewusst als **eigene Engine im Projekt** gebaut, nicht als externe „Word-PDF"-Bibliothek und nicht per WebView (Begründung und verworfene Alternativen: `docs/ARCHITECTURE.md`). Die Engine ist vollständig netzfrei; die `INTERNET`-Permission bleibt allein der Update-Prüfung vorbehalten (§13).

**Paket-Format.** Ein Vorlagen-Paket ist ein Verzeichnis `assets/templates/<vorlage_id>/` (gebündelt) bzw. ein gleich aufgebauter Ordner im lokalen App-Speicher (importiert) mit genau drei Dateien: `template.html` (Inhalt mit `{{feld}}`-Platzhaltern, `data-repeat="<tabellenfeld>"` an Tabellenzeilen/-abschnitten, `data-signature="<signaturfeld>"` an Signatur-Blöcken), `style.css` (eingeschränkte CSS-Teilmenge: Element-/Klassen-Selektoren, `@media print`, `@page`-Rand, `@font-face` nur mit lokaler Quelle) und `schema.json` (Felder mit `key`, `label`, `type` — text, multiline, date, number, counter, select, boolean, table, signature — plus `required`, `hint`, `unit`, `options`, `columns`, `default`, `min`/`max` bei Zahlen). Gebündelt: `uebergabe_protokoll` (Ein-/Auszug, Räume, Zähler, Schlüssel, Signaturen), `umzug_inventar_checkliste` (Kartons, Wertinventar, Fristen), `lebenslauf_cv` (tabellarisch/modern, Abschnittsüberschriften als Felder — so DE/EN umschaltbar, druckoptimiert), `kuendigungsschreiben` (Mietvertrag/Abo/Dienstleistung, sachlich-neutral, ausdrücklicher Hinweis „Formulierungshilfe — keine Rechtsberatung", keine Rechtsversprechen), `wohnungsbewerbung` (Anschreiben + Selbstauskunft, bewusst **ohne** IBAN-/Kontodaten-Feld). Seit v1.5.1 zusätzlich gebündelt: `lebenslauf_cv_kopfband` (Engine-Variante des CV-Designs „Zweispaltig Dunkel", §10.13). Eigene Pakete kommen per ZIP (über SAF/Dateiauswahl) dazu; der Import prüft vollständig, **bevor** etwas abgelegt wird, und verweigert IDs gebündelter Pakete.

**Sicherheitsgrenze (Sanitizing).** Vorlagen sind Daten, kein Code: Der eigene Parser lehnt Pakete ab bei `<script>`, `<iframe>`, `<object>`, `<embed>`, `<form>`, `<base>`, `<link>`, `<meta>`, `<title>`, Frames, Applets, Medien-Tags, `<svg>`/`<math>`, Formular-Elementen, `on*`-Event-Handlern und **jeder** externen Referenz (jedes URL-Schema oder `//`) in beliebigen Attributen sowie `@import`/externen `url()` im CSS. Bereinigt (entfernt, mit Vermerk in den Paket-Warnungen) werden unbekannte Tags (bleiben neutrale Container), `<style>`-Blöcke, Inline-`style`-Attribute und `<img>` (Bilder kommen nie aus der Vorlage). Die Prüfung läuft beim Import **und bei jedem Laden** — nichts Ungeprüftes wird je gerendert. Schriften ausschließlich über gebündelte Assets/`@font-face` mit lokaler Quelle; der Renderer bildet Familien auf die eingebetteten Schriften ab (serif→DejaVu Serif, mono→DejaVu Sans Mono, sonst Noto Sans, §10.13) — es wird nichts nachgeladen.

**Drei Modi** (Editor `HtmlTemplateEditorScreen`, Routen `/templates/html/:packageId` und `/templates/html-draft/:docId`): (a) **Formular-Modus** — Felder werden dynamisch aus `schema.json` erzeugt (Text, Mehrzeilig, Datum per `pickDate` mit Anzeige TT.MM.JJJJ, Zahl/Zähler mit Steppern und Schema-`min`/`max`, Auswahl, Ja/Nein-Schalter, Tabellen als Zeilen-Karten mit Spaltenfeldern, Signatur-Auswahl aus den gespeicherten Signaturen); (b) **Direkt-Bearbeitung** — die gerenderten Blöcke (Überschrift/Absatz/Tabelle/Liste/Signatur/Trennlinie/Seitenumbruch) lassen sich antippen und ändern: Text bearbeiten, Überschrift↔Absatz wandeln, Tabellenzeilen/-zellen pflegen, Blöcke einfügen, verschieben, löschen; Formularänderungen markieren den Blockstand als veraltet (Neuerzeugung per Banner); (c) **Design- & S/W-Modus** — Farbvorschau ↔ striktes Schwarz-Weiß als reine Stil-Transformation: Text reines Schwarz, Flächen Weiß (Tabellenköpfe hellgrau `0xFFDFDFDF`), Linien schwarz mit mindestens 0,5 pt, Typografie unverändert; dazu `@media print`-Regeln der Vorlage und A4-Ausgabe mit `@page`-Rand (Standard 42 pt) und Seitenumbruch-Blöcken. Die Vorschau im Editor ist native Flutter-Darstellung desselben Blockmodells — kein WebView.

**Rendering.** Sanitized HTML + Werte → internes Blockmodell (`lib/core/templates/`) → PDF über die schmale Schnittstelle `TemplatePdfRenderer` (Implementierung: vorhandenes `pdf`-Paket, A4-Mehrseiter mit Fußzeile wie §10.1; Signaturbilder aus den gespeicherten Signaturen, sonst Signaturlinie mit Beschriftung). Schema-Validierung, Sanitizing, CSS-/B&W-Regeln und Block-Operationen sind reines Dart und vollständig getestet; nur der PDF-Renderer ist plattformnah. Tabellen ohne `<thead>` übernehmen die erste reine `<th>`-Zeile als Kopf. Platzhalter, die kein Schemafeld treffen, bleiben sichtbar und werden als Warnung gemeldet (kein stilles Verschlucken); Datumswerte werden als TT.MM.JJJJ ausgegeben, Ja/Nein-Felder als „Ja"/„Nein", `{{__today__}}` ist das Erstellungsdatum.

**Integration.** *Übergabe:* Aus dem Protokoll-PDF-Bildschirm öffnet sich die Vorlage `uebergabe_protokoll` vorbelegt (Art, Adresse, Parteien, Räume mit Zuständen und Mängeln, Zähler, Schlüssel) inkl. S/W-Export; es entsteht ein neues, eigenständiges Dokument — ein unterschriebenes Protokoll bleibt gesperrt, Korrekturen laufen weiter ausschließlich über die neue Version mit neuer Hashkette (§9.3, `prev_hash → chain_hash`). *Umzug:* Aus dem Versicherungsinventar öffnet sich `umzug_inventar_checkliste` vorbelegt (Kartons mit Inhalten und Schätzwerten, Summen, Checkliste mit Fälligkeiten) inkl. S/W-Druckansicht. *Tresor & Vorlagen/CV:* Entwürfe sind wiederbearbeitbar gespeichert — als JSON-Snapshot (Werte + optional bearbeitete Blöcke + Farb-/S/W-Modus) in `template_documents` mit `template_id = 'html:<paket_id>'` (keine DB-Migration; die klassische Vorlagenliste filtert sie heraus, die Engine zeigt sie in ihrer eigenen Sektion) — und der extrahierte Klartext wird per FTS5 indexiert (`entity_type = 'template_doc'`, in der Suche als „Vorlagen-Entwürfe" antippbar). Das abgeleitete PDF lässt sich per Teilen/SAF exportieren oder **im Tresor speichern** — von dort geht es nahtlos in die PDF-Werkzeuge (Zusammenführen, Signatur einbetten, Seiten verwalten, echte Raster-Redaction §10.4/§10.5/§10.7). *Rechtliches:* Kündigung und Bewerbung sind Formulierungshilfen ohne Rechtsversprechen; im Editor erscheint für diese Pakete ein entsprechender Hinweis.

**Ehrliche Grenzen.** Die PDF-Ausgabe nutzt seit v1.5.1 die eingebetteten Schriften (§10.13) — die früheren WinAnsi-Kästchen (✓, → u. a.) sind damit behoben. Bleibende Grenzen dieses Renderers: arabische Schrift wird nicht geformt (kein Text-Shaping/RTL im `pdf`-Paket; Glyphen erscheinen unverbunden) — dafür bleibt der Word-Editor (Paket F) bzw. der klassische Weg zuständig. Die CSS-Teilmenge kennt keine Nachfahren-Selektoren und keine `colspan`-Tabellen; `page-break-inside: avoid` wird geparst, vom Mehrseiten-Renderer aber nicht garantiert.

### 10.13 Zentrale PDF-Schrift-Strategie, CV-Designs und Typografie-Steuerung (v1.5.1)

**Schrift-Strategie.** Alle mit dem `pdf`-Paket erzeugten Dokumente nutzen ausschließlich als Assets gebündelte, einbettbare TTF-Schriften (zentraler Dienst `lib/core/pdf/pdf_fonts.dart`, Lädt einmalig und cached) — die eingebauten WinAnsi-Standardschriften des Pakets (Helvetica/Times/Courier) werden nirgends mehr verwendet, auch nicht für Barcode-Begleittexte (das `BarcodeWidget` erhält die eingebettete Mono-Schrift als TextStyle) und nicht in der Vorlagen-Engine (Familien-Abbildung: sans→Noto Sans, serif→DejaVu Serif, mono→DejaVu Sans Mono). Damit rendern u. a. • · – — „ " ' ' € ✓ → ◆ korrekt statt als Kästchen. Familien: **Noto Sans** (SIL Open Font License 1.1) mit echten Gewichten Thin, Light, Regular, Medium, Bold plus Italic/Light Italic/Bold Italic — „dünn bis fett" wird echt gerendert, nicht synthetisch; **DejaVu Serif** und **DejaVu Sans Mono** (je Regular/Bold/Italic/Bold Italic) sowie **DejaVu Sans** (Regular/Bold) als Glyphen-Fallback per `fontFallback`, weil Einzelzeichen wie ✓, → und ◆ in Noto Sans fehlen (DejaVu-Lizenz, Lizenztexte in `assets/fonts/`). Gesamtgröße der Schrift-Assets ca. 8,3 MB — bewusst in Kauf genommen (Qualität vor Dateigröße, keine willkürliche Begrenzung). Nicht umgestellt ist die Syncfusion-Engine des PDF Studio (`PdfStandardFont`, eigene Schriftwelt des PDF-Pro-Services) — sie bearbeitet bestehende PDFs und ist von der Kästchen-Problematik der `pdf`-Paket-Erzeuger getrennt zu betrachten. Der Raster-PDF-Builder (Seiten als Bilder) enthält keinen Text und braucht keine Schrift.

**CV-Designs (9).** Der CV-Builder (§10.10) bietet neun vollständig gerenderte Designs: Klassisch, Modern, Kompakt, Kreativ (Bestand) plus neu „Zweispaltig Dunkel" (Referenz-Design nach einer realen Canva-Bewerbung: dunkles blaugraues Kopfband über die volle Breite auf **jeder** Seite; auf Seite 1 rundes Foto links im Band und der Titel rechts in Großbuchstaben mit „|"-Trennern, der Name groß darunter; zweispaltiger Körper — links Kontakt/Mein Profil/Kenntnisse/Sprachen, rechts Berufserfahrung/Ausbildung — mit Trennlinie und Rauten-Markern; Abschlusszeile mit Ort/Datum aus dem neuen optionalen Feld `ort_datum` links und Unterschriftslinie mit Name rechts; Inhalte fließen auf Folgeseiten, das Kopfband wiederholt sich dort ohne Foto/Name), „Sidebar Hell" (helle Sidebar, rundes Foto), „Serif Klassisch" (Serif-Familie, gesperrte Überschriften), „Zeitstrahl" (Einträge an einer Linie mit Rauten) und „Zentriert" (zentrierter Kopf, rundes Foto). Die Erfahrung wird im Kopfband-Design in Zweier-Gruppen auf Spalten-Segmente verteilt, damit kein Segment die Seitenhöhe sprengt. Als Engine-Variante (§10.12) ist das Kopfband-Design zusätzlich als Paket `lebenslauf_cv_kopfband` gebündelt — mit ehrlichen Abweichungen: kein Foto (die Engine bettet keine Bilder ein), Kopfband über die Inhaltsbreite statt bis zum Papierrand, nur obere Raute an der Trennlinie.

**Typografie-Steuerung.** Im CV-Builder (Ergebnis-Schritt, „Typografie") stellt der Nutzer pro Design ein: globale Schriftgrößen-Skala (0,7–1,4) plus getrennte Skalen für Überschriften und Fließtext (je 0,7–1,5), Schriftgewicht für Überschriften und Text getrennt (Dünn/Leicht/Normal/Mittel/Fett — echte Dateien), Schriftfamilie (Noto Sans oder DejaVu Serif), Akzent-/Kopfband-Farbe aus kuratierter Palette plus freier Hex-Wahl, Textfarbe (Palette + Hex), Zeilenabstand (1,0–1,7), Buchstaben-Laufweite der Überschriften (0–3 pt) und Kopfausrichtung (links/zentriert), wo das Design sie zulässt. Die Regler-Bereiche sind Bedien-Hilfen, keine Daten-Limits: Der Builder akzeptiert jeden positiven Wert; bei großen Skalen warnt die UI ehrlich vor Überlauf/Mehrseiten-Effekten statt still abzuschneiden. Einstellungen werden pro Entwurf in `template_documents.data_json` unter dem Schlüssel `typografie` gespeichert (keine DB-Migration) und beim erneuten Öffnen wiederhergestellt; ein Designwechsel setzt sie auf die Voreinstellungen des neuen Designs zurück (Akzent = Designfarbe, Serif-Design startet mit Serif-Familie, gesperrte Designs mit Laufweite).

**Ehrliche Grenzen.** (a) Echte Kapitälchen als Font-Feature kann das `pdf`-Paket nicht — angenähert über Großschreibung plus Laufweite. (b) Dünne/mittlere Gewichte (Thin/Light/Medium) existieren nur in Noto Sans; bei Serif/Mono werden sie auf Regular abgebildet, Fett bleibt echt; Medium-Italic fällt auf Italic zurück. (c) Arabische Glyphen sind in den Schriften enthalten, werden aber unverbunden und links-nach-rechts gesetzt (kein Text-Shaping/RTL im `pdf`-Paket). (d) Feste Spalten-Layouts (Sidebar-/Kopfband-Designs) können bei einem einzelnen extrem langen Abschnitt die Seitenhöhe sprengen; die Typografie-Skala ist dann das ehrliche Gegenmittel (kleiner stellen), ein stilles Abschneiden findet nicht statt. (e) Die Engine-Variante des Kopfband-Designs kennt kein Foto und kein vollflächiges Kopfband (siehe oben).

### 10.14 Nutzer-sichtbare Fehlertexte und Benachrichtigungs-Härtung (v1.5.1)

**Regel.** Rohe Exception-Texte und Stacktraces dürfen dem Nutzer nie als Fehlermeldung angezeigt werden (Anlass: v1.4.0 zeigte beim Speichern einen PlatformException-Volltext, obwohl der Datensatz gespeichert war). Die zentrale Abbildung `userErrorText` (`lib/core/utils/user_error.dart`) gilt für alle Snackbars, Dialoge, Banner und Statuszeilen: kuratierte App-Fehler mit eigener deutscher Meldung (`VaultException`, `DocxTextException`, `ImageProcessingException`, `ImageEditException`, Listen-Fehler der Vorlagen-Engine, deutsche Validierungs-`ArgumentError`) geben ihre Meldung unverändert weiter; alles andere — insbesondere PlatformException-Texte, Format-/Datei-/Netzwerkfehler — wird auf einen kurzen Fallback-Text abgebildet („Das hat leider nicht geklappt. Bitte versuche es erneut." bzw. vorgangsbezogen „<Vorgang> fehlgeschlagen."). Der technische Fehler wird nur intern geloggt (debugPrint), nie angezeigt. Bewusst ehrliche Detailtexte der App (z. B. Syncfusion-/Editor-Hinweise, die der Nutzer zum Handeln braucht) bleiben unberührt.

**Benachrichtigungen.** Zwei Schutzschichten gegen den Release-Build-Fehler „Missing type parameter" von `flutter_local_notifications` (R8 entfernte die Gson-Generics): (1) die offiziellen Gson-Keep-Regeln des Plugins (18.0.1, wörtlich aus dessen Beispiel) in `android/app/proguard-rules.pro` plus `android/app/src/main/res/raw/keep.xml` für das Benachrichtigungs-Icon — verifizierbar nur im echten Release-Build (CI). (2) `ReminderSync` fängt Scheduler-/Plugin-Fehler zentral ab und loggt sie nur intern: Erinnerungen sind eine Komfort-Funktion; ein Fehler beim Planen/Stornieren darf weder das Speichern als fehlgeschlagen erscheinen lassen noch andere Entitäten beim Neu-Planen (`rescheduleAll`) blockieren.

### 10.15 Paket 2: Katalog-Ausbau, Engine-Härtung, Bewerbungsmappe (v1.6.0)

**Katalog.** Die Engine (§10.12) bündelt jetzt 58 Pakete in fünf Kategorien: *CV & Bewerbung* (16: sieben weitere Lebenslauf-Designs als Engine-Pakete — Klassisch, Modern, Kompakt, Kreativ, Tech/Engineering, Junior/Quereinstieg, Akademisch — dazu ein zweisprachiger CV DE/EN mit gepflegten Überschriften-Feldern beider Sprachen, Anschreiben Wohnung und Job, Initiativbewerbung, Mieterselbstauskunft ohne IBAN-Feld, Deckblatt für die Bewerbungsmappe), *Wohnen/Übergabe/Kaution* (15: Einzugs- und Auszugsprotokoll mit eigenen Schwerpunkten neben dem allgemeinen Übergabeprotokoll, Wohnungsgeberbestätigung als Entwurf, Mängelanzeige, Fristsetzung, Übergabe-Vollmacht, Kautionsrückforderung, Nebenkosten-Prüfschreiben, Schlüsselquittung und -Nachlieferung, Hausordnungs-Bestätigung, Schönheitsreparaturen-Checkliste, Untermiet-Anfrage, Nachmieter-Vorschlag), *Verträge/Kündigungen/Vollmachten* (11: spezialisierte Kündigungen für Mietvertrag, Abo/Streaming, Mobilfunk/Internet, Fitnessstudio, Versicherung und Mitgliedschaft, Sonderkündigung, Widerruf, allgemeine Vollmacht, Vorsorgevollmacht als ausdrücklich gekennzeichneter Entwurf), *Umzug/Logistik/Checklisten* (9: Inventar- & Wertliste, Karton-Inhaltsblatt, Helfer-Plan, Transport-/LKW-Checkliste, Halteverbot-Antrag als Behörden-Entwurf, Schadens-/Retourenprotokoll, Ummelde-Checkliste, Nachsende-/Adressänderungsliste) und *Finanzen/Nachweise/Alltag* (7: Rechnung für Kleinunternehmer/Freelancer mit §-19-UStG-Satz, Quittung, neutrale Zahlungserinnerung, Ratenzahlungsvereinbarung, privater Darlehens-/Leihschein, Besprechungsprotokoll, Einladung). Verbindlich für alle Pakete: vollständige, sofort nutzbare Inhalte (keine Platzhalter-Texte), eigener Zweck und eigene Felder je Paket, strikte Offline-Sicherheitsgrenze des §10.12, S/W-Druckfähigkeit; rechts-nahe Pakete tragen den Hinweis „Formulierungshilfe dieser App — keine Rechtsberatung" im Dokument selbst und lösen das Editor-Banner aus (`legalHintPackageIds`). Der automatische Katalog-Test (`test/template_catalog_test.dart`) erzwingt Anzahl (≥ 50 gesamt, Mindestzahlen je Kategorie), Dateivollständigkeit, Schema-Gültigkeit, Sanitizer-/CSS-Freiheit von Befunden, fehlerfreies Rendern inkl. S/W-PDF, den Rechts-Hinweis und die synchrone Registrierung (`bundledTemplatePackageIds`, pubspec-Assets) bei jedem Testlauf.

**Härtung.** (a) *Sanitizer:* Die externe-Referenz-Prüfung erkennt neben regulären URL-Schemata und `//` auch verschleierte Schemata (Doppelpunkt vor dem ersten `/`-, `#`- oder `?`-Trenner — fängt u. a. durch Tabulator/Steuerzeichen gebrochene `javascript:`-Namen); bösartige Fixtures belegen die Ablehnung bei Import und bei jedem Laden (HTML wie CSS). (b) *Veraltet-Erkennung:* Jedes geladene Paket trägt einen Inhalts-Hash (SHA-256 über `template.html` + `style.css` + `schema.json`); der Service stempelt Hash und Schema-Version beim Speichern in den Entwurf. Ändert sich ein gebündeltes oder importiertes Paket danach, zeigt der Editor einen „Veraltet"-Banner mit Versionsangaben — der Entwurf selbst wird nie still verändert; erneutes Speichern übernimmt den neuen Stand als Referenz. Alt-Entwürfe ohne Stempel lösen keinen Hinweis aus. (c) *Draft-Diff:* Vor jedem echten Export (Teilen, SAF, Tresor) fasst ein Dialog die Abweichungen des Entwurfs von der leeren Vorlage zusammen — Formularfelder mit Anzeige-Werten (Daten deutsch formatiert, Tabellen als Zeilenzahl, Signaturen nur als „ausgewählt" — die interne Signatur-ID erscheint nie) und im Direkt-Modus geänderte/neue/entfernte Textblöcke (positionsweiser Klartext-Vergleich gegen ein frisches Rendering). Ohne Abweichungen erscheint kein Dialog.

**Bewerbungsmappe.** Aus jedem Lebenslauf-Entwurf (Menü „Bewerbungsmappe bauen") entsteht eine kombinierte PDF in fester Reihenfolge: optionaler Deckblatt-Entwurf (Paket `deckblatt_bewerbungsmappe`), optionaler Anschreiben-Entwurf (`anschreiben_job`/`initiativbewerbung`), der Lebenslauf selbst, danach die im Dialog ausgewählten Tresor-Dokumente als Zeugnisse. PDF-Anhänge werden seitenweise als Vorlage übernommen (Textlayer bleibt erhalten, Technik wie PDF-Studio §10.7), Bild-Dokumente als A4-Seiten mit Rand eingebettet. Ehrliche Grenzen: Andere Formate (DOCX, Markdown u. a.) lassen sich nicht seitengetreu einbetten und stehen nicht zur Auswahl; Anhänge, die sich nicht lesen lassen, werden im Ergebnis-Dialog mit Grund aufgelistet statt still ausgelassen; ein unlesbarer Lebenslauf bricht den Vorgang mit ehrlicher Meldung ab. Die Mappe wird als neues Tresor-Dokument abgelegt (das Original bleibt unverändert) und lässt sich von dort mit den PDF-Werkzeugen weiterbearbeiten.

### 10.16 Paket 3: Modul-Erweiterungen (v1.7.0, Schema v5)

**Übergabe.** *Kautions-Safe* (`deposits` + `deposit_documents`): je Übergabe Betrag, Zahlungs- und Rückzahlungsstatus (Beträge in Cent, Teilbeträge optional), verknüpfte Tresor-Dokumente und zwei selbst gesetzte Fristen (Kaution-Rückzahlung, Nebenkostenabrechnung). Die Erinnerungen laufen über das bestehende Reminder-System (feste Enddatum-Reihe aus den Einstellungen; Entitätstypen `deposit`/`deposit_utilities`, `ReminderSync.syncDeposit`); die UI kennzeichnet die Fristen ausdrücklich als eigene Angaben ohne Rechtsberatung und zeigt die nächste offene Frist als Merkposten im Übergabe-Detail. *Mängel-Timeline:* chronologische „Beweis-Diff"-Ansicht über alle zusammengehörigen Übergaben einer Wohnung (gleiche `moveId` oder Adresse, über `supersedes_handover_id` geschlossen); Gruppierung wie im Vergleich (Raum + Titel), je Mangel die Foto-Zustände mit Zeitpunkten und die Raum-Zustandsänderungen als Verlauf. *Zähler-Verlauf:* alle Ablesungen eines Zählers (Typ + Zählernummer) über die Übergaben hinweg, mit Verbrauchsdifferenzen und eigener Liniendiagramm-Zeichnung (`CustomPainter`, keine Chart-Abhängigkeit). *Schlüssel-Flow:* geführte Aktionen im Schlüssel-Screen öffnen die HTML-Pakete `schluesselquittung`/`schluessel_nachlieferung` vorbefüllt (keine Engine-Duplizierung); die Spalte `schluesselnummer` hat keine App-Datenquelle und wird im Editor ausgefüllt. *Wohnungs-Presets* (`handover_presets`, Räume/Zähler als JSON): Verwaltung, Erstellung aus einer bestehenden Übergabe und Vorbefüllung neuer Übergaben; Preset-Zähler starten mit Stand 0 (Pflichtfeld) und werden im Zähler-Screen mit dem echten Stand erfasst. *Hash-Siegel mit Sprung:* Beim Signieren speichert die App zusätzlich Komponenten-Hashes (`handover_component_hashes`; Schlüssel `header`, `room:<id>`, `defect:<id>`, `meter:<id>`, `keys`, `signatures`) über dieselben kanonischen Bausteine wie die Kette. `verifyDetailed` meldet abweichende Komponenten mit Label und Ziel; die Detail-Ansicht springt per Tipp zur Stelle. Altbestand ohne Komponenten-Hashes erhält ehrlich nur das Gesamtergebnis.

**Umzug.** *„Wo ist X?" + Status-Historie* (`status_history`): Statuswechsel an Kartons und Items laufen über `MoveDao.setBoxStatus`/`setItemStatus` und schreiben in derselben Transaktion einen Historien-Eintrag (von → nach, Zeitstempel); die lokale Suche zeigt Standort (Karton, Zielraum, Status) und je Entität den Verlauf. *Sofort-öffnen* (`boxes.open_first`): Badge in der Liste, Filter in der Kartonübersicht. *Raum-Packquote:* reine Berechnung je Zielraum (gepackt = Karton hat den Pack-Status verlassen: `sealed`/`transit`/`unpacked`), Prozentbalken in der Kartonübersicht. *Zugangsnotizen* (`box_items.door_width_cm`/`stairs_note`/`disassembly_note` + eigener Item-Status): strukturierte Felder am Item, Teil des FTS-Bodys. *Retouren-/Schadensakte* (`move_cases` + `move_case_photos`): eigener Vorgangstyp mit Fotos (Ablauf wie bei Mangel-Fotos), Status und optionalem Kaufbeleg aus dem Tresor (FK mit SET NULL). *QR-Etiketten:* `buildQrLabelSheetPdf` kennt eine Startposition (Restbogen) für die Raster-Layouts; das Listen-Layout nimmt sie ehrlich nicht an (Hinweis in der UI). *Kosten-Szenarien* (`cost_scenarios` + Positionen): mehrere Szenarien je Umzug (Arten `estimate`/`invoice`/`alternative`), Gegenüberstellung zweier Szenarien mit Label-Matching (getrimmt, case-insensitiv, Dubletten summiert) und Differenzen je Position und gesamt.

**Tresor & Notfall.** *Vertrags-Stammbaum* (`document_links`): gerichtete Verknüpfungen zwischen Dokumenten (Relationen `supplement`/`cancellation`/`invoice`/`related`); Selbstverweise, Dubletten und Zyklen werden von der Domain-Logik abgelehnt; die Ansicht zeigt beide Richtungen gruppiert und navigiert per Tipp. *Kündigungs-Paket* (`cancellation_packages`): schnürt Vertrag, eine Kündigung aus dem Vorlagen-System und den Versandnachweis (Datum, Weg, Sendungsnummer als Freitext, Status) zu einem Vorgang; die App versendet nichts — der Nachweis ist ausdrücklich eigene Dokumentation. *Garantie/Gewährleistung:* `vault_documents.warranty_until`/`guarantee_until` mit eigenen Erinnerungs-Reihen (Entitätstypen `document_warranty`/`document_guarantee`, gleiche Einstellungs-Vorläufe; laufen unabhängig vom Vertragsende, `documentsWithReminders` deckt auch Dokumente ohne Vertragsende ab). Die Gewährleistung ist überall als eigene Angabe/Schätzung ohne Rechtsberatung gekennzeichnet. *ICE „Nur Notkontakte":* zweiter Export-Weg der Notfallkarte, der ausschließlich Name und die hinterlegten Notkontakte enthält (keine Gesundheits-/Versicherungsdaten) und so beschriftet ist; der Voll-Export bleibt unverändert.

**PDF-Studio.** *Redaktions-Prüfcheck:* Nach dem Schwärzen bestimmt die App die Wörter der Original-Seite, deren Bounds von den Schwärzungs-Rechtecken abgedeckt werden (reine Abdeckungs-Logik, Schwelle 0,5; Summe mehrerer Rechtecke bei 1,0 gekappt — Überlappungen können den Anteil leicht überschätzen, nie unterschätzen), und sucht nur diese Begriffe im Ergebnis-PDF. Das Ergebnis wird ehrlich angezeigt (gefundene Begriffe als Warnung, nur teilweise abgedeckte gesondert zur Bildkontrolle); die UI benennt ausdrücklich, dass der Check die Textebene prüft und das Raster-Ergebnis keinen Textlayer besitzt. *Homogenitäts-Warnung:* Reine Prüf-Funktion mit dokumentierten Schwellen — Schriftgrößen-Verhältnis außerhalb [0,8; 1,25] oder Leuchtdichte-Differenz (WCAG relative Luminanz) > 0,35 löst vor dem Anwenden eine Warnung mit „Trotzdem ersetzen" aus (kein Blockieren). Ehrliche Metadaten-Lage: Der Syncfusion-Extraktor liefert keine Textfarbe; die Original-Farbe wird wie bisher aus dem Seiten-Raster abgetastet (dunkelste Zeilenfarbe) und ist als Abtastung benannt; ohne Abtastung entfällt der Farbvergleich. *Stempel-Favoriten* (`stamp_favorites`) und *Schwärzungs-Profile* (`redaction_profiles`, Regionen als relative JSON-Rechtecke mit Labels): Favoriten übernehmen Text + Farbe im Stempel-Dialog (die Engine kennt nur Rot/Grau — der gespeicherte Farbwert bildet exakt das ab); Profile werden in der Schwärzung gespeichert und nur nach ausdrücklicher Bestätigung angewendet, mit Hinweis auf die Format-Unabhängigkeit relativer Koordinaten.

### 10.17 Paket 4: Backup-Wizard, Gesundheits-Audit, CI-Vorbereitung, Schnittstellen (v1.8.0)

**Backup-Wizard + Teil-Backup.** Der Backup-Screen ist ein geführter Wizard: (1) *Übersicht* — App-Version (`appVersionName`), Schema-Version, Datensatz-Zählungen je Bereich und eine Bedarfsschätzung. Die Schätzung ist eine reine Funktion (`estimateBackupBytes`): logische DB-Größe (`page_count × page_size`) plus echte Media-Dateigrößen der gewählten Bereiche plus Container-Puffer (4 KB + 2 %); sie ist in der UI als Schätzung beschriftet, bei Teil-Backups als Obergrenze (der DB-Anteil geht mit voller Größe ein). (2) *Bereiche* — Voll-Backup oder Teil-Backup über die Bereichs-Zuordnung `BackupArea` (Übergabe: handovers inkl. Räume/Defekte/Fotos/Zähler/Schlüssel/Kaution/Presets/Komponenten-Hashes; Umzug: moves inkl. Kartons/Items/Checkliste/Status-Historie/Vorgänge/Kosten-Szenarien; Tresor: vault_documents, Abos, Vorlagen-Dokumente, eigene Erinnerungen, Notfallkarten, Signaturen, Dokument-Verknüpfungen, Kündigungs-Pakete, Ledger, Schwärzungs-Profile, Stempel-Favoriten; Einstellungen: app_settings; `deposit_documents` nur, wenn Übergabe UND Tresor gewählt sind). (3) *Passwort* wie bisher. (4) *Erstellen & Export* über SAF/Share wie bisher. **Teil-Backup-Verfahren:** VACUUM-INTO-Snapshot, in der Snapshot-Kopie werden die Tabellen nicht gewählter Bereiche in einer Transaktion geleert, bereichsübergreifende Verweise neutralisiert (`handovers.move_id`, `move_cases.linked_document_id` → NULL) und FTS-Einträge entfernter Bereiche gelöscht; verpackt werden nur Medien, die von den gewählten Tabellen referenziert werden (inkl. Thumbnails). **Manifest:** `scope: 'full'|'partial'` und `areas: […]` zusätzlich zu den bisherigen Feldern; `counts.areas` zählt Datensätze je Bereich. Manifest ohne `scope` (Alt-Backups) = `full`. **Teil-Restore:** Staging-Integritätsprüfung wie bisher; die Bereichs-Medien werden atomar je Datei geschrieben, danach ersetzt EINE Transaktion auf der Live-Datenbank ausschließlich die enthaltenen Bereiche (Tabellen kinder-zuerst löschen, eltern-zuerst aus dem Staging einfügen, nur gemeinsame Spalten; FTS-Einträge der Bereiche aus dem Backup; hängende Verweise danach bereinigt); Bereichs-Medien, die das Backup nicht enthält, werden gelöscht. Kein DB-Schließen, kein Neustart nötig. Ehrliche Grenze: Schlägt die DB-Transaktion nach dem Medien-Schreiben fehl, bleibt der DB-Bestand unverändert, aber gleichnamige Mediendateien können bereits den Backup-Inhalt tragen und neue Dateien als Waisen zurückbleiben (der Gesundheits-Audit weist Waisen aus). Der Voll-Restore läuft unverändert über den bisherigen atomaren Pfad. **Sicherheits-Backup:** Vor jedem Restore (voll oder Teil) bietet ein Dialog aktiv ein Voll-Backup des aktuellen Bestands an (`createSafetyBackup`, Dateiname mit `sicherheit`-Marker, eigenes Passwort); „Ohne fortfahren" ist möglich und wird sichtbar als Verzicht vermerkt, „Abbrechen" lässt alles unverändert. **Nicht erkennbar, ehrlich benannt:** Die App kann ihre Signatur-Art nicht feststellen (kein PackageInfo-Plugin, kein Plattform-Kanal) — der Wizard zeigt den allgemeinen Hinweis, dass ein Wechsel von einer Test- zu einer echt signierten Installation eine Deinstallation erfordert und vorher ein Backup nötig ist. Freier Speicher ist mit `dart:io` nicht portabel abfragbar; der Wizard weist allgemein auf genügend freien Speicher hin, statt Werte zu raten.

**Gesundheits- & Schutz-Audit** (`health_audit_service.dart` + Screen, Einstieg im Speicher-Screen). Acht Prüfpunkte, jeder mit Status (OK/Warnung/Fehler) und Detail aus echten Befunden: (1) *DB-Integrität* — `PRAGMA integrity_check` wörtlich (jede Zeile muss „ok" lauten) plus `PRAGMA foreign_key_check` und Schema-Version. (2) *FTS5-Konsistenz* — die FTS-Tabelle `search_index`: Existenz, Zeilenzahl, FTS5-`integrity-check` (mit ehrlichem Fallback-Text, falls die SQLite-Version es nicht hergibt) und ein Verweis-Abgleich (Index-Zeilen ohne Basis-Datensatz zählen als Geistereinträge → Warnung); bewusst KEIN naiver Zählvergleich Basis↔Index, weil nicht jede Entität indexiert sein muss. (3) *Dateien-Abgleich* — alle Pfad-Spalten der Tabellen gegen `MediaStore.listMediaRelativePaths()`; Thumbnails gelten als abgeleitet (keine Waisen); verwaiste Dateien = Warnung, fehlende Dateien = Fehler, jeweils Gesamtzahl plus bis zu 10 Beispiele (reine Anzeige-Kürzung). (4) *Hashkette* — alle signierten Übergaben über das vorhandene `verifyDetailed` (Ketten- + Komponenten-Hashes, Abweichung mit Komponenten-Label; Altbestand ohne Komponenten-Hashes wird vermerkt). (5) *Datei-Hashes* — SHA-256-Abgleich einer deterministischen Stichprobe von höchstens 50 Dateien über alle Tabellen mit gespeichertem Hash; die Begrenzung ist eine Performance-Entscheidung und wird im Detailtext als „Stichprobe von N von M" offengelegt. (6) *Berechtigungen* — die fünf deklarierten Permissions des Manifests mit Zweck; ein Laufzeit-Status wird nur für POST_NOTIFICATIONS angezeigt (echter Mechanismus von `flutter_local_notifications`), alle anderen ehrlich als „nur deklariert, zur Laufzeit nicht einzeln prüfbar" (die Liste ist ein kommentierter Spiegel des Manifests, kein Laufzeit-Parsing). (7) *Letzter Update-Check* — **offener Punkt:** Zeitpunkt/Ergebnis eines Checks werden derzeit nirgends gespeichert (die Update-Sektion hält sie nur im Sitzungs-State); der Audit meldet das als Warnung, statt einen Zeitpunkt zu erfinden. Eine Persistenz ist eine eigene, kleine Folgeänderung an Update-Service/Einstellungen. (8) *Offline-Modus* — `force_offline` an/aus mit Erklärung. **Reparatur-Aktionen** gibt es genau zwei: „Erinnerungen neu planen" (`rescheduleAll()`; Ergebnis ehrlich — die Sync loggt Plugin-Fehler seit v1.5.1 intern, Einzelfehler sind daher nicht ausweisbar) und „Verwaiste Dateien löschen" (vollständige Anzahl + Beispiele im Bestätigungsdialog, Löschen erst nach Bestätigung, Ergebnis getrennt nach gelöscht/fehlgeschlagen, danach Audit-Neulauf). Der Audit selbst verändert nichts.

**CI-/Gate-Audit (lokal vorbereitet, nicht veröffentlicht).** Befund: Die im Arbeitsbaum liegenden Dateien `.github/workflows/ci.yml` und `android_release.yml` entsprachen NICHT dem dokumentierten Live-Stand — ihr Gate verbot INTERNET (Stand vor v1.3.0), REQUEST_INSTALL_PACKAGES fehlte in der Verbotsliste, und `android_release.yml` baute lokal eine Universal-APK statt der Split-APKs. Vorbereitet (lokal) wurde: Angleichung beider Gates an §15.1 (volle Permission-Liste ins Log; INTERNET-Pflicht mit expliziter Ausgabe; ACCESS_NETWORK_STATE, MANAGE_EXTERNAL_STORAGE und REQUEST_INSTALL_PACKAGES je APK explizit als abwesend ausgegeben und erzwungen; in `android_release.yml` Schleife über alle drei Split-APKs; ehrlich benannt: die AAB prüft das Gate nicht, weil aapt2 keine Bundles dumpen kann — sie entsteht aus demselben gemergten Manifest), Split-APK-Build und -Release-Pfade in `android_release.yml`, sowie als echte Verbesserung `cache: gradle` bei `actions/setup-java` in beiden Workflows (Gradle-Dependencies + Wrapper waren der einzige uncachedte große Block; Flutter-SDK- und Pub-Cache deckt `flutter-action` mit `cache: true` bereits ab; der Cache-Key hängt an den Gradle-Dateien, Restrisiko bei reinen `pubspec.lock`-Änderungen ist dokumentiert). **Warnung:** Vor einem späteren Einspielen MÜSSEN die Live-Dateien auf GitHub gegengelesen werden — der Live-Stand enthält zusätzliche Schritte (u. a. Speicherplatz-Freigabe, Wegwerf-Keystore-Fallback, andere Action-SHAs), die ein blindes Überschreiben zurückdrehen würde. Zwei `env:`-Zeilen mit historisch fehlendem schließenden `}}` (je eine in beiden Dateien) wurden bewusst unverändert gelassen (GitHub wertet sie tolerant aus; die Läufe sind grün). **App-seitiger Manifest-Test:** `test/paket4_manifest_invariants_test.dart` liest `android/app/src/main/AndroidManifest.xml` und zurrt fest: INTERNET deklariert (nicht entfernt), ACCESS_NETWORK_STATE mit `tools:node="remove"`, `usesCleartextTraffic="false"`, `allowBackup="false"`, kein MANAGE_EXTERNAL_STORAGE und kein REQUEST_INSTALL_PACKAGES als uses-permission.

### 10.18 Reparatur-Runde: Text-Transparenz, Galerie-Sortierung, Scroll-Stabilität (v1.8.1)

**Anlass.** Fouaads Gerätetest der v1.8.0 (Flugmodus-Checkliste, 27.12.2026) fand keine Blocker, aber drei UX-Befunde, die alle per Screenshot belegt sind: (1) Lange eingefügte Texte wirkten im Textfeld von „PDF erstellen" und in der Element-Liste abgeschnitten, obwohl das exportierte PDF den vollständigen Text enthielt. (2) „Vorlagen & Designs" mischte zwei Welten: Engine-Pakete standen teils in einem unbenannten Block oben, teils in der eigenen Sektion „HTML-Vorlagen (neue Engine)", klassische Vorlagen in Fachgebieten. (3) Die lange Galerie-Liste sprang beim Scrollen aus der Mitte an den Anfang. Diese Runde behebt nur diese drei Punkte; keine neuen Features, keine DB-Migration (Schema bleibt 5).

**Text-Transparenz (a).** Grundsatz: An jeder Fläche, an der langer Fließtext entsteht oder geprüft wird, ist der wahre Umfang sichtbar und es steht ehrlich dabei, dass immer der vollständige Text übernommen und exportiert wird. Bausteine: `lib/core/utils/text_stats.dart` (reines Dart: Zeichen als Codepoints, Wörter, Zeilen, deutsche Tausender-Gruppierung, Seiten-Schätzung als reines Verhältnis) und zwei Widgets in `lib/app/widgets.dart` — `LiveTextStats` (Live-Zähler unter einem Feld, optional erst ab einer Mindestlänge) und `ExpandableTextPreview` (gekürzte Vorschau mit „Volltext anzeigen" in scrollbar begrenztem Bereich). Angewandt auf: Textblock-Dialog von „PDF erstellen" (Zähler + Export-Hinweis), dessen Element-Liste (Umfang als Untertitel unter dem gekürzten Titel) und Auswahl-Info (Kennzahlen, umbrochene Zeilen per TextPainter-Metrik, Seiten-Schätzung als „ca." gekennzeichnet — Verhältnis aus Zeilenhöhe des Exports (Faktor 1,25) und Seitenhöhe, keine Layout-Simulation — plus Volltext-Vorschau); Dokumenttext-Schritt der klassischen Vorlagen (Zähler + Übernahme-Hinweis); HTML-Engine-Editor: Block-Karten im Direkt-Modus zeigen unter der gekürzten Vorschau eine Kennzahlen-Zeile, die Bearbeiten-Dialoge für Text- und Listen-Blöcke zeigen den Zähler, mehrzeilige Formularfelder zeigen ihn ab 80 Zeichen; TXT/MD-Editor (Zähler über dem Speichern-Knopf); DOCX-Editor (Zähler an Absätzen ab 120 Zeichen); PDF-Studio: Textblock-Dialog des Seiten-Editors und Ersatztext-Feld der Ersetzen-Ansicht (ab 80 Zeichen). Bewusst ohne Zähler bleiben kurze strukturierte Eingaben (Adressen, Datums-, Geld- und Notizfelder) — dort entsteht die Illusion nicht. Belegt durch `test/v181_repairs_test.dart` (Kennzahlen) und `test/v181_compose_widget_test.dart` (Dialog → Liste → Auswahl-Info → Volltext).

**Galerie-Sortierung (b).** `lib/features/templates/domain/gallery_categories.dart` definiert die neun Fachgebiete in Anzeige-Reihenfolge (Beruf & Bewerbung; Wohnen & Übergabe; Umzug; Kündigungen; Recht & Vollmachten; Geld & Geschäft; Privat & Feiern; Arbeit & Organisation; Sonstiges zuletzt) und die Zuordnung beider Welten: Klassische Kategorien sind bereits Fachgebiete (Unbekanntes → Sonstiges); die Paket-Kategorien der schema.json („Bewerbung & Beruf", „Wohnen & Übergabe", „Übergabe", „Umzug", „Verträge & Kündigung", „Finanzen & Alltag", „Briefe") werden abgebildet, innerhalb gemischter Paket-Kategorien entscheidet die Paket-ID (Vollmachten/Widerruf → Recht & Vollmachten; Besprechungsprotokoll → Arbeit & Organisation; Einladung → Privat & Feiern; Kündigungsschreiben → Kündigungen). Importierte Pakete mit fremder oder leerer Kategorie landen in „Sonstiges". Die Galerie rendert je Fachgebiet klassische Karten und Paket-Karten gemeinsam, nach Titel sortiert; Paket-Karten tragen das `<>`-Symbol und ein HTML-Badge (`HtmlBadge`), damit die Duplikate „Einladung" und „Besprechungsprotokoll" (je einmal klassisch, einmal Engine) klar unterscheidbar sind — beide bleiben bestehen. Die bisherige `HtmlTemplatesSection` (eigene Sektion mit FutureBuilder) ist in den Startbildschirm integriert und als Datei entfernt; der ZIP-Import und die Entwurfs-Sektionen („Meine Dokumente", „Meine HTML-Entwürfe") bleiben unverändert am Listenende. Ein Unit-Test liest alle 58 echten schema.json-Dateien und zurrt fest, dass kein gebündeltes Paket in „Sonstiges" fällt; ein Widget-Test prüft Fachgebiete, Badge und die Sonstiges-Einsortierung eines Fremd-Pakets.

**Scroll-Stabilität (c).** Ursachen im alten Aufbau: Die Galerie war eine zustandslose Liste, deren zweiter Block (die Engine-Sektion) seine 58 Karten erst nach einem Future einblendete — der Inhalt unterhalb verschob sich beim Aufklappen; die Pakete wurden bei jedem Build neu geladen statt einmalig gehalten; und die Kinder trugen keine stabilen Keys, sodass Provider-Rebuilds die Element-Zuordnung verschieben konnten. Fix: Der Startbildschirm ist jetzt stateful und lädt die Pakete genau einmal in seinen State (kein FutureBuilder-Teilbaum mehr), und jede Überschrift/Karte hat einen stabilen `ValueKey` (Fachgebiet bzw. `classic-<id>`/`package-<id>`/`doc-<id>`); die Liste trägt zusätzlich einen `PageStorageKey('templates-home-list')`, der die Position sichert, falls die Liste innerhalb derselben Route neu aufgebaut wird. `test/v181_gallery_widget_test.dart` belegt die beiden tragenden Fälle mit echten Wischgesten: Die Position bleibt über ein Provider-Update (neuer Entwurf → Stream-Rebuild) exakt erhalten, und sie bleibt erhalten, wenn eine Vorlage geöffnet und zurückgekehrt wird — die Galerie-Route bleibt dabei (wie in der App per go_router) im Stack liegen, State und Scroll-Position leben weiter. **Ehrlicher Restbefund aus der Ursachen-Untersuchung:** PageStorage allein könnte eine verworfene Route NICHT retten — jede Route besitzt einen eigenen PageStorage-Bucket (`routes.dart`), der mit der Route verworfen wird; eine von Grund auf neu aufgebaute Galerie-Route (z. B. nach Prozess-Neustart) startet daher weiterhin oben. Der Sprung „aus der Mitte an den Anfang" im laufenden Betrieb — Fouaads Befund — ist durch die drei Fixe oben behoben und per Test belegt.

### 10.19 Paket F: Rich-Text-Editor & Export-Suite (v1.9.0) + Gerätetest-Bugfix „PDF erstellen"

**Editor (Baustein 1+2).** Der in §10.17 vorbereitete Vertrag ist implementiert: `flutter_quill` ist **exakt auf 11.5.0 gepinnt** (11.6.0 verlangt Dart ≥ 3.12; die App fährt Dart 3.9/Flutter 3.35.1) und wird **ausschließlich** von `lib/core/editor/quill_adapter.dart` und dem Editor-Screen angefasst — der Rest der App arbeitet nur mit dem Vertragsmodell `RichDocument` und den Ports aus `lib/core/contracts/editor/`. Das Modell wurde additiv erweitert, das Format bleibt **utdoc v1**: Absätze tragen optional Inline-Läufe (`TextRun` mit eigenen Attributen je Lauf); die kanonische Gleichheit sorgt dafür, dass die Altform (ein Attributsatz je Absatz) und die Lauf-Form desselben Inhalts gleich sind. Tabellen sind erstklassige Blöcke (`TableBlock`, im Delta als `utdocTable`-Embed); ihre Zellen bleiben bewusst **reiner Text** (Vertrags-Entscheidung aus Paket 4, keine Mini-Deltas in Zellen). Bilder sind Blöcke (`ImageBlock`, `utdocImage`-Embed, MediaStore-relativer Pfad). Fremde Embeds lehnt der Parser ab statt sie still zu schlucken. Der Verlustfrei-Beweis läuft über JSON- und Delta-Roundtrips (`test/paket_f_model_test.dart`, 14 Tests, inkl. editorförmigem Delta mit String-Embeds und `{'custom': …}`-Hülle).

**Ablage (Baustein 4).** `VaultUtdocStore` (Port `UtdocStore`) schreibt die `.utdoc`-Datei atomar über den MediaStore (`media/<uuid>.utdoc`), legt den Vault-Datensatz mit SHA-256/Größe/MIME `application/x-utdoc` an und indexiert den Klartext in der FTS-Suche (`entityType 'document'`). Leerer Titel wird zu „Neues Dokument". Verdrahtung: Tresor-Start → „Neues Textdokument" (Bottom-Sheet neben „Datei importieren"), Routen `/vault/doc/rich/new`, `/vault/doc/:id/rich-edit`, `/vault/doc/:id/rich-convert` (§11.2); der Dokument-Viewer zeigt utdoc-Dokumente gerendert (`RichDocumentView`), bietet Bearbeiten und die drei Exporte an, und bestehende TXT-/Markdown-Dokumente lassen sich per „Im Rich-Text-Editor öffnen" verlustfrei konvertieren (das Original bleibt unverändert; gespeichert wird erst beim Speichern im Editor als neues utdoc-Dokument). Der Editor selbst: Titel, Werkzeugleiste (Fett/Kursiv/Unterstrichen/Durchgestrichen/Code, Überschriften, Listen inkl. Checkboxen, Zitat, Codeblock, Einrückung, Ausrichtung + Textrichtung, Links mit Offline-Hinweis beim Antippen, Farben), eigene Buttons für Bild- und Tabellen-Einfügung, Tabellen-Dialog (Zellenraster, Zeilen/Spalten hinzufügen/entfernen, Kopfzeile), Zeichen-Zähler mit dem Ehrlichkeits-Satz aus §10.18, Verwerfen-Dialog bei ungespeicherten Änderungen (PopScope). Die Quill-Lokalisierung wird lokal im Screen eingebunden (`FlutterQuillLocalizations`), die App bleibt bis v2.1.0 deutsch.

**Exporte (Baustein 3).** Drei Ports hinter `DocumentExportPort`, Auslieferung per SAF/Share wie überall: **Markdown** (`UtdocMarkdownExport`) mit exakt festgeschriebener Abbildung (Titel als `#`, Überschriften, `**`/`*`/`<u>`/~~/Code/Links inline, enge Listen mit eigener Nummerierung je Gruppe, `- [ ]`/`- [x]`, `>`-Zitat, Code-Zaun, Pipe-Tabellen mit erster Zeile als Kopf, `![alt](pfad)`) — der Test prüft die Ausgabe zeichenexakt. **DOCX** (`UtdocDocxExport`) ist ein eigener OOXML-Schreiber (`archive` + `xml`): echte Styles (Title/Heading 1–3/Quote), `numbering.xml` mit Bullet- und Dezimal-Definitionen (eigene numId je Listengruppe), echte `w:tbl`-Tabellen mit Kopfzeilen-Schattierung, Hyperlinks als echte Relationen, Bilder eingebettet (WebP wird per `image`-Paket nach PNG gewandelt); ein fehlendes Bild bricht mit ehrlicher deutscher Fehlermeldung ab statt still zu fehlen. **PDF** (`UtdocPdfExport`) läuft über das `pdf`-Paket mit der Schriftstrategie aus §10.13 (Noto/DejaVu, Glyphen-Fallback), Spannweiten mit Fett/Kursiv/Unterstrichen/Durchgestrichen/Farbe/Hintergrund/Größe/Schrift, Listen-Markern (•/n./☑/☐), Zitat-Balken, Codeblock auf Grau, Tabellen mit grauer Kopfzeile, Formate A4/A5/Letter. **Ehrliche Grenzen:** Die PDF-Ausgabe formt keine verbundene arabische Schrift (§10.13); Tabellen-Zellen sind auch in allen Exporten reiner Text (Absatz-Attribute der Zelle wirken, keine verschachtelten Blöcke). Belegt durch `test/paket_f_export_test.dart` (11 Tests: Markdown exakt, DOCX per XML-Inhalt, PDF per Textauffindbarkeit über den app-eigenen Extraktor), `test/paket_f_store_test.dart` (6 Tests), `test/paket_f_editor_widget_test.dart` (Screen-Fluss mit Store-Fake am Port — echtes Datei-IO vollendet in der Fake-Async-Zone von Widget-Tests nicht) und `test/paket_f_save_chain_test.dart` (echte Kette Controller → Modell → VaultUtdocStore → Laden in der echten Ereignisschleife).

**Gerätetest-Bugfix „PDF erstellen" (Zusatz in v1.9.0).** Fouaads v1.8.1-Test: Ein langer deutscher Text (1.793 Zeichen) mit Emoji (🎉) und `**` ließ „PDF erstellen und im Tresor speichern" mit „Erstellen fehlgeschlagen" abbrechen; nichts wurde gespeichert. **Ursache (per Reproduktion bewiesen):** Der verbindliche Umbruch misst mit `PdfStandardFont.measureString`; die Standardschriften kennen nur die WinAnsi-Zeichentabelle und **werfen** für jedes andere Zeichen ein ArgumentError (konkret: Code 55324, die obere Surrogat-Hälfte von 🎉; ebenso betroffen u. a. ✓, →, ł, ř, ő). Der Fehler saß im ersten Schritt des Create-Pfads (`layoutComposeTextLines` über `_toSpecElement`), vor jeder Zeichnung. **Kein v1.8.1-Regress:** Die betroffenen Code-Stellen sind an den Tags v1.8.0 und v1.8.1 identisch (per Connector verglichen); der Kompositions-Modus trägt die Schwäche seit v1.2.0. **Fix:** `PdfProService._measureStandardFontText` misst eine zeichenfeste Kopie — jedes nicht darstellbare Zeichen zählt für die Breite wie ein „?" (ein Emoji einmal, nicht pro Surrogat-Hälfte); die Unterstützungs-Prüfung läuft einmal je Rune gegen eine Probe-Schrift und wird gecacht. Dieselbe Messung nutzen alle drei Umbruch-Stellen (Komposition, Export-Zeichnung, „Zeile visuell ersetzen"). Zusätzlich trennt `wrapComposeText` beim zeichenweisen Bruch nie ein Surrogat-Paar. **Ehrliche Grenze:** Die Standardschriften können solche Zeichen auch beim Zeichnen nicht darstellen — Syncfusion lässt sie im erzeugten PDF aus (der Ausgangstext in der App bleibt unverändert; im PDF-Textlayer fehlen diese Zeichen). Wer Emoji & Co. im PDF braucht, nutzt den Rich-Text-Editor (Paket F) mit der eingebetteten Schriftstrategie. **Zweiter Button:** Die Tag-Archäologie (v1.2.0, v1.4.0, v1.8.0, v1.8.1) zeigt: In diesem Screen gab es nie einen zweiten, immer sichtbaren Button — „Erstelltes PDF zusätzlich exportieren" (SAF in einen Geräteordner, sonst Teilen) erscheint seit v1.2.0 erst **nach** erfolgreicher Erstellung. Mit dem Fehler oben schlug Fouaads Erstellung fehl, also erschien der Button nie; er war nicht entfernt worden. Mit dem Fix erscheint er wieder wie vorgesehen. Belegt durch `test/v190_compose_bugfix_test.dart` (3 Tests: exakter Gerätefall über den ganzen Create-Pfad inkl. Tresor-Ablage und Textlayer-Prüfung, Emoji-Ersatztext in „Zeile visuell ersetzen", Surrogat-Schutz im Umbruch).

### 10.20 Sprachen-Paket: vollständige Lokalisierung in 24 Sprachen (v2.0.0)

**Umfang und Sprachensatz.** Die App ist vollständig lokalisiert (Umsetzung des in §10.17 angelegten Konzepts; die dortige Formulierung „die App bleibt bis v2.1.0 deutsch" in §10.19 ist durch die Umplanung vom 28.12.2026 überholt — das Sprachen-Paket wurde auf v2.0.0 vorgezogen, OCR folgt als v2.1.0). Finaler Satz von **24 Sprachen**: Deutsch (Quelle/Template) + Englisch, Arabisch, Bulgarisch, Griechisch, Spanisch, Persisch, Französisch, Kroatisch, Italienisch, Georgisch, Kurdisch (Kurmandschi, Lateinschrift), Niederländisch, Polnisch, Portugiesisch, Rumänisch, Russisch, Serbisch (Lateinschrift, `sr_Latn`), Albanisch, Tschechisch, Türkisch, Ukrainisch, Ungarisch, Vietnamesisch. Auswahlgrund: die größten in Deutschland lebenden Sprachgruppen mit Umzugs-/Mietalltag in Deutschland. Jede Sprache ist **vollständig** übersetzt (Parity wird maschinell erzwungen, s. u.) — keine Teilübersetzung, kein stiller Rückfall auf Deutsch innerhalb einer Sprache, keine Sprachmischung in einer Locale. Arabisch und Persisch laufen mit RTL-Layout (Directionality über die Flutter-Lokalisierung).

**Pflege-Architektur.** Die Wahrheit liegt in JSON-Tabellen unter `tool/l10n/` (`de.json` + `parts/de_*.json` je Bereich, `meta.json` + `parts/meta_*.json` für Platzhalter, je Zielsprache eine `<code>.json`). Der Generator `tool/l10n/build_arb.py` erzeugt daraus die ARB-Dateien (`lib/l10n/app_<code>.arb`), prüft **hart**: identische Schlüsselmenge je Sprache, keine leeren Werte, keine doppelten Schlüssel über Teil-Tabellen; für Serbisch erzeugt er zusätzlich die von gen-l10n verlangte Basisdatei `app_sr.arb` als Spiegel von `app_sr_Latn.arb` (Serbisch wird ausschließlich lateinisch gepflegt). `flutter gen-l10n` erzeugt die Klassen unter `lib/l10n/generated/` (`nullable-getter: false`). Platzhalter sind ICU (Plurale als ICU-Plural, Zahlen mit `decimalPattern`-Format, damit Gruppierung lokalisiert ist); die generierten Methoden sortieren Parameter alphabetisch — Aufrufstellen folgen dem. Datums-, Zahlen- und Geldanzeigen laufen über `intl` in der UI-Locale (`formatDate`/`formatDateLong`, `formatMoneyCents`); intern bleiben Beträge Integer-Cents und Daten unverändert.

**Auflösung und Auswahl.** Setting `app_language` ('' = System). `resolveAppLocale` (`lib/core/l10n/app_locales.dart`): manuelle Wahl schlägt Gerätesprache; Gerätesprache wird nur übernommen, wenn sie unterstützt wird (Skript-Code wird bevorzugt exakt getroffen, z. B. `sr_Latn`); sonst Englisch — nie ein Mix. Die Einstellungen bieten einen eigenen Abschnitt „Sprache" (System + alle 24 Sprachen mit Eigennamen, unübersetzt). Der sichtbare App-Name ist ab dieser Version **„UmzugTresor & Editor"** (Android-Label und App-Titel, in allen Locales gleich); die applicationId bleibt unverändert, Updates installieren weiter in-place.

**Abgrenzung (bewusst und ehrlich).** Lokalisiert ist die gesamte App-UI inklusive nutzersichtbarer Service-Meldungen (Erinnerungs-Benachrichtigungen inkl. Kanaltexten, Gesundheits-Audit, Fehlertexte über das schlüsselbasierte `UserMessageException`-/`messageKey`-System in `lib/core/utils/user_message.dart` und `user_error.dart`) sowie die Seed-Inhalte (Checkliste, Standardräume, Schlüsseltypen, Zielräume — sie werden über stabile Schlüssel in der beim Erstellen aktiven Sprache eingefügt; bereits angelegte Einträge gehören dem Nutzer und bleiben unverändert, §6.5). **Die Dokument-Schicht bleibt Deutsch:** erzeugte PDFs, die 58 Vorlagen-Pakete und die Dokumente der HTML-Engine sind deutsches Behörden-/Vertragspapier; die UI um sie herum ist vollständig lokalisiert, und die PDF-Shaping-Grenze aus §10.13 bleibt unverändert offen benannt. Die Validierungs-Meldungen der Vorlagen-Engine beim Paket-Import (Schema-/Sanitizer-Listen) bleiben in dieser Version Deutsch — sie beziehen sich auf die deutschen Dokument-Pakete; als offener Punkt vermerkt. Eingabe-Parser für Beträge (`parseGermanAmountToCents`) akzeptieren weiterhin das deutsche Format (Anzeige ist lokalisiert).

**Erinnerungen.** Benachrichtigungstitel/-texte und die Kanaltexte folgen der UI-Sprache (`ReminderSync.setLocalizations`, gespeist aus `appLocalizationsProvider`; der Bootstrap in `main.dart` löst die Sprache vor dem ersten Neuplanen auf). Ein Sprachwechsel plant alle Erinnerungen in der neuen Sprache neu. Android übernimmt geänderte Kanaltexte nur, solange der Kanal noch nicht existiert (Systemvorgabe) — die Benachrichtigungsinhalte selbst wechseln sofort.

**Begriffshilfe Deutsch (§10.17 umgesetzt).** `AssetTermAidPort` implementiert den vorbereiteten `TermAidPort` gegen die gebündelte, rein lokale Datei `assets/l10n/term_aid.json` (erzeugt aus `tool/l10n/term_aid/` per `build_term_aid.py`, mit Vollständigkeitsprüfung über alle Sprachen). 34 kuratierte Fachbegriffe (u. a. Kaution, Wohnungsgeberbestätigung, Übergabeprotokoll, Kündigungsfrist, Mietschuldenfreiheitsbescheinigung) mit deutscher Erklärung sowie Übersetzung + Kontextsatz in jeder der 23 Zielsprachen. Der Screen (`/settings/term-aid`, Einstieg in den Einstellungen) zeigt in fremdsprachiger UI die Übersetzung groß, den deutschen Originalbegriff ausgezeichnet dazu und den Kontextsatz; die deutsche Erklärung bleibt als Referenz einsehbar. Fehlende Einträge werden nie erfunden — der Port liefert nur Kuratiertes.

**Belege.** Parity- und Vollständigkeitstests über alle ARB-Dateien (gleiche Schlüsselmenge, keine leeren Werte, Platzhalter-Konsistenz), ein Kein-Hartcodiert-Scan über `lib/app` und alle `presentation`-Verzeichnisse mit dokumentierter Allowlist für die Dokument-Schicht, Widget-Tests in Arabisch (RTL-Richtung + Kern-Screens ohne Exceptions), Englisch und Georgisch, Term-Aid-Tests (Vollständigkeit, Lookup, Suche), Locale-Auflösungs-Tests und ein Seed-Lokalisierungs-Test (Checkliste/Räume werden in der aktiven Sprache eingefügt). Keine DB-Migration (Schema bleibt 5). App-Version 2.0.0+13.

## Schnittstellen-Vorbereitung Paket F, OCR, Lokalisierung (Paket 4, vorbereitet — nicht gebaut)

Paket 4 legt unter `lib/core/contracts/` die Verträge für drei Folgepakete an. Diese Verträge sind **vorbereitet, nicht gebaut**: Es gibt keine Implementierungen, keine neuen Dependencies und keine Verdrahtung in der App. Getestet sind nur die reinen Dart-Modelle (`test/paket4_interfaces_test.dart`).

**Paket F (Word-artiger Editor, später):** Geplant sind flutter_quill exakt 11.5.0, das Dateiformat `.utdoc` (Delta-JSON) und ein eigener TableBlock, weil das Delta-Standardmodell keine Tabellen kennt. Vorbereitet sind: das Dokument-Modell `RichDocument` mit `TextBlock` und `TableBlock` (inkl. Delta-Sicht: Tabellen als Custom-Embed `utdocTable`), der Speicher-Port `UtdocStore` (`.utdoc` im Tresor über Vault-Dokument-ID und MediaStore-relativen Pfad; Ablage-Regel §7 bleibt: Datei im MediaStore, nur Pfad + Metadaten in der Datenbank, atomares Schreiben) und der Export-Port `DocumentExportPort` für PDF, DOCX und Markdown. Der PDF-Export nutzt beim Bau die zentrale Schriftstrategie (§10.13, `lib/core/pdf/pdf_fonts.dart`), die Auslieferung das bestehende SAF-/Share-Muster.

**OCR (später):** Geplant ist tesseract_ocr 0.6.0 mit als Assets gebündelten Sprachdaten deu/eng/ara, vollständig offline. Vorbereitet sind der Port `OcrPort` (Eingabe: Bilddatei oder Bild-Bytes plus Sprachcodes; Ausgabe: `OcrResult`) und das hOCR-artige Ergebnis-Modell (Volltext plus Wortliste mit Bounding-Box und Konfidenz je Wort, seitenweise). **Ehrliche Grenzen der späteren OCR, die die UI beim Bau offen sagen muss:** Handschrift wird nicht tragfähig erkannt. Arabische Diakritika (Taschkil) gehen verloren. Ein Dokument wird in einer Hauptsprache erkannt; gemischtsprachige Dokumente verschlechtern das Ergebnis. Schiefe, verdrehte oder schlecht belichtete Fotos degradieren das Ergebnis stark. OCR-Text ist ein ungeprüfter Entwurf: Er darf nie still als geprüfter Dokumentinhalt gelten, und die Übernahme in ein Tresor-Dokument bleibt eine bewusste Nutzeraktion.

**Lokalisierung (später, ca. 24 Sprachen):** Ist-Stand bei der Vorbereitung (gemessen): Die ARB-Infrastruktur liegt bereit (`l10n.yaml`, `lib/l10n/app_de.arb` mit 16 Strings, generierte `AppLocalizations`), wird aber faktisch nicht genutzt — außer der Delegate-Registrierung liest kein Code einen ARB-Key, die Locale ist in `app.dart` hart auf Deutsch fixiert, und die UI-Texte sind im Code hartkodiert (Größenordnung: rund 1.000 String-Literale mit Umlaut/ß als Untergrenze, verteilt auch auf Domänen-, Seed-, Template- und PDF-Texte). Migrations-Konzept des Folgepakets: (1) Alle nutzersichtbaren Strings wandern schrittweise nach Domänen geordnet in ARB-Dateien (`app_<sprache>.arb`, Deutsch bleibt Template und Referenz). (2) Zielsprachen: Deutsch plus u. a. Englisch, Arabisch, Türkisch, Ukrainisch, Russisch, Polnisch, Rumänisch, Kurdisch, Georgisch — die vollständige Liste von ca. 24 Sprachen legt das Folgepaket fest; jede Sprache wird vollständig gepflegt, keine Teilübersetzung mit stillen Rückfällen innerhalb einer Sprache. (3) RTL: Arabisch (und ggf. weitere RTL-Sprachen) läuft über die Flutter-RTL-Unterstützung (Directionality, GlobalWidgetsLocalizations); Layouts dürfen keine festen Links/Rechts-Annahmen treffen; die PDF-Ausgabe bleibt von der bekannten Shaping-Grenze aus §10.13 betroffen und sagt das offen. (4) Sprachwahl: Die App startet in der Geräte-Sprache, wenn sie zu den unterstützten Sprachen gehört; sonst fällt sie auf Englisch zurück — nie ein Sprachmix. Eine manuelle Wahl in den Einstellungen schlägt die Geräte-Sprache. (5) Begriffshilfe: Deutsche Umzugs-/Behördenbegriffe werden kuratiert mit Übersetzung und Kontextsatz je Zielsprache gepflegt (Modell `TermAidEntry`, Lookup-Port `TermAidPort` sind vorbereitet); fehlende Einträge werden nie durch erfundene oder maschinell zur Laufzeit erzeugte Übersetzungen ersetzt. `l10n.yaml` bleibt bis zum Bau unverändert; erst mit der ersten Zielsprache kommen `nullable-getter: false`-Prüfung und die weiteren ARB-Dateien dazu.

### 10.21 Dokument- & Tabellen-Paket: „Öffnen mit…", Editoren, Herkunft (v1.14)

**Intent- & SAF-Integration.** `MainActivity` registriert ACTION_VIEW und ACTION_EDIT für `text/plain`, `text/markdown`, `text/csv` (+ `text/comma-separated-values`), das DOCX-MIME-Format und `application/pdf` — ohne `android:scheme`, damit nur `content://`- und `file://`-URIs matchen (keine Web-Links, kein BROWSABLE). Die native Seite kopiert die URI per Content-Resolver in den App-Cache (Streaming mit Limit), nimmt — wenn angeboten — eine persistierbare URI-Permission und meldet Intents über einen MethodChannel (`takeInitialIntent`, `readUri`, `writeUri`) und einen EventChannel an Dart. Fehler verlassen die native Seite ausschließlich als feste Codes (`too_large`, `not_found`, `denied`, `io`, `unsupported`) — keine Pfade, keine Stacktraces, keine fremden Paketnamen (Error-Sanitizing). Der zentrale `ExternalDocumentRouter` (`lib/features/documents/application/external_document_router.dart`) liest die Cache-Kopie, erkennt das Format (Endung > MIME > Magic Bytes), schreibt atomar in den Tresor (MediaStore + `VaultDao.addDocument`), vermerkt Herkunft + Version 1 transaktional und indexiert Textformate in FTS5; schlägt die DB fehl, wird die Datei wieder gelöscht (keine Waisen, §7.3). Die Cache-Kopie wird immer entfernt. Das `ExternalIntentGate` in der App-Shell nimmt Kaltstart- und laufende Intents entgegen und navigiert formatabhängig (TXT/MD → Text-Editor, CSV → Grid-Editor, DOCX → Struktur-Editor, PDF/Legacy/Sonstige → Viewer).

**Schutzlimits (nur Öffnen/Editieren, nicht die Ablage).** Die Tresor-Ablage bleibt limitfrei (§7.1, Fouaad-Entscheid 26.12.2026). Begrenzt ist nur die Verarbeitungs-Pipeline gegen speichererschöpfende feindliche Quellen (`DocumentOpenLimits` in `lib/core/docs/document_format.dart`): Intent-Kopie max. 200 MB (wie das Backup-Archivlimit §8), editierbarer Text max. 16 MB, CSV-Grid max. 200.000 Zellen, DOCX-Struktur max. 20.000 Absätze. ZIP-Dateien (DOCX) laufen immer über den sicheren Leser `readZipSafely` (`lib/core/docs/safe_zip.dart`): Zip-Slip-Namen (absolut, Laufwerksbuchstabe, `..`-Segmente, Backslash-Tricks) werden abgelehnt; Grenzen: 2.000 Einträge, 100 MB gesamt expandiert, 64 MB je Eintrag, Kompressionsverhältnis > 100 bei Einträgen > 1 MB gilt als Bombe. Fehler sind `ZipGuardException` mit lokalisierbarem `messageKey` (`errZip*`).

**Einheitliches Modell + Editoren.** Alle Editoren arbeiten auf dem Tresor-Dokument (`vault_documents`) plus optionalem Herkunfts-Eintrag (Schema v6) und speichern über den `DocumentEditService`: `saveToVault` ersetzt die Datei atomar, zählt die Version hoch (Herkunft `edited`) und aktualisiert den FTS-Index; `saveToOriginal` schreibt zusätzlich über die Brücke in die Quell-URI zurück (Herkunft `saved_back`) — schlägt das Zurückschreiben fehl (kein Grant/Fehler), bleibt die Tresor-Kopie trotzdem gespeichert und der Nutzer sieht den ehrlichen Hinweis. **TXT/MD** (`ExternalTextEditorScreen`): `TextCodec` erkennt UTF-8/UTF-16LE/UTF-16BE/Latin-1 (BOM-Sniffing, striktes UTF-8 mit Latin-1-Fallback; ehrliche Grenze: Windows-1252-Sonderzeichen 0x80–0x9F werden als Latin-1 gelesen) und schreibt Kodierung, BOM-Verhalten und Zeilenende unverändert zurück; Suche/Ersetzen (Trefferzahl, vor/zurück, einzeln/alle), Undo/Redo, MD-Vorschau mit der bestehenden offline-sicheren Markdown-Konfiguration (Links werden nicht geöffnet, Netzwerkbilder nicht geladen). **CSV** (`CsvGridScreen`, `lib/core/docs/csv_document.dart`): RFC-4180-Parser, Delimiter-Erkennung (`;` `,` Tab `|` — mehrspaltige Deutung vor Zeilen-Konsistenz), Grid mit Zellen-Dialog, Zeilen/Spalten hinzufügen/löschen, numerik-bewusstem Sortieren, Zeilen-Filter, Undo/Redo (Snapshot-Stapel, max. 100 Schritte — Bedien-Grenze, kein Datenlimit); Formula-Schutz nach OWASP: Zellen, die (nach Whitespace/Tab) mit `=`, `+`, `-`, `@` beginnen und keine reine Zahl sind, werden beim Speichern/Exportieren mit einem führenden Apostroph neutralisiert (reine Zahlen wie `-5` oder `-3,14` bleiben Zahlen; `+49 170…` gilt als Formel-verdächtig); Warn-Banner im Editor, Export als CSV (neutralisiert) und PDF (Querformat A4, Schriftstrategie §10.13) über den bestehenden SAF-/Share-Pfad. **DOCX** (`DocxStructureScreen`, `lib/core/docs/docx_structure.dart`): Sicherer ZIP/XML-Parser in ein Blockmodell (Überschrift mit Ebene aus `pStyle`/`outlineLvl`, Absatz, Listeneintrag per `numPr`, Tabelle aus direkten `w:tc`-Kindern); die Absatz-Indizes entsprechen exakt der Reihenfolge von `extractDocxParagraphs`, das Zurückschreiben nutzt `replaceDocxParagraphs` (Run-Struktur des ersten Runs bleibt erhalten — bekannte Grenze aus §10.8); Export als DOCX (zurückgeschriebene Bytes) oder PDF (Block-Rendering, §10.13-Schriften). **PDF:** Viewer/Annotation/Export bleiben bei den bestehenden, lizenzierten Bausteinen (`pdfx`, `syncfusion_flutter_pdf`, `pdf`, `printing`); die verworfene Engine `pdf_document` (§10.14-Spike) wird nicht eingeführt. **Legacy:** `.doc`/`.odt` werden abgelegt und angezeigt, aber ehrlich als „nur Anzeige" gekennzeichnet (Viewer-Warnkarte + Hinweis beim Öffnen) — kein stilles Schein-Editieren.

**Herkunft & Backup.** `external_documents`/`external_document_versions` (Schema v6, §6.4) führen je extern geöffnetem Dokument Quelle, Format, Hash, Größe, Rückschreib-Recht und die Versionsgeschichte (nur Metadaten, keine Inhaltskopien). Der Viewer zeigt Herkunft, Version und Importdatum im Metadaten-Block. Beide Tabellen gehören zum Backup-Bereich „Tresor" (Eltern-vor-Kindern-Reihenfolge nach `vault_documents`). Übergabe-Protokolle und Hash-Ketten (§9) bleiben unverändert; bestehende Editoren/Viewer verhalten sich wie zuvor (der Viewer nutzt für Text zusätzlich den `TextCodec` — UTF-8-Verhalten identisch, UTF-16/Latin-1 werden zusätzlich lesbar).

**Keine neuen Abhängigkeiten, keine neuen Permissions.** Das Paket nutzt ausschließlich vorhandene Pakete (`archive`, `xml`, `crypto`, `pdf`, Flutter-Plattformkanäle); die Lizenzlage bleibt §4.3. Intent-Filter brauchen keine Permission; `INTERNET` bleibt der Update-Prüfung vorbehalten (§13), ein Offline-Gate-Test verbietet Netzwerk-Code in allen neuen Modulen. Neue UI-Strings: 62 Schlüssel in allen 24 Sprachen (Parität wie Bestand).

## 11. UI, Navigation, Barrierefreiheit

### 11.1 Design

Material 3, hell + dunkel (Systemeinstellung folgen, manuell überschreibbar), Kontraste WCAG AA (Text ≥ 4,5:1), Touch-Ziele ≥ 48 dp, keine Information nur über Farbe (Zustand immer auch als Text/Icon), Schriftgrößen respektieren System-Skalierung bis 200 % ohne abgeschnittene Buttons. Statusfarben sparsam: ok/defekt/ungeprüft mit Icon + Wort.

### 11.2 Routen

```text
/                         Dashboard (nächste Fristen, aktiver Umzug, Schnellaktionen)
/handover                 Liste          /handover/new        /handover/:id
/handover/:id/rooms       /handover/:id/meters   /handover/:id/keys
/handover/:id/sign        /handover/:id/pdf
/handover/:id/compare     Vergleich Ein-/Auszug + Kautionsabrechnung (v1.2)
/move                     Liste          /move/new            /move/:id
/move/:id/boxes           /move/:id/boxes/:boxId   /move/:id/scan
/move/:id/checklist       /move/:id/costs          /move/:id/labels
/vault                    Dokumente      /vault/doc/:id       /vault/subs
/vault/doc/:id/view       Dokument-Viewer (v1.2)   /vault/doc/:id/edit  Text-/MD-Editor (v1.2)
/vault/doc/:id/text-edit  Kodierungs-Editor TXT/MD (§10.21)   /vault/doc/:id/csv-edit  CSV-Grid-Editor (§10.21)
/vault/doc/:id/struct-edit  DOCX-Struktur-Editor (§10.21)   /vault/doc/:id/docx-edit  DOCX-Absatz-Editor (§10.8)
/vault/doc/rich/new       Rich-Text-Editor: neu (v1.9)   /vault/doc/:id/rich-edit  Rich-Text-Editor (v1.9)
/vault/doc/:id/rich-convert  TXT/MD → Rich-Text-Editor (v1.9)
/vault/emergency          /vault/tools   (Merge/Redaction/Signatur)
/vault/tools/pro          PDF Pro (v1.2)   /vault/signatures  gespeicherte Signaturen (v1.2)
/templates                Vorlagen-Galerie (v1.2)  /templates/:type  Formular + Designwahl
/templates/doc/:id        Vorlagen-Dokument bearbeiten (v1.2)
/search                   globale Suche
/settings                 /settings/backup   /settings/storage   /settings/legal
```

QR-Scan mit gültiger `UT1:`-Payload navigiert direkt zum Karton; unbekannte/fremde QR-Codes zeigen den Inhalt als Text und tun sonst nichts (kein automatisches Öffnen von URLs, keine Überraschungen).

### 11.3 Formularregeln

Pflichtfelder markiert, Validierung beim Verlassen des Feldes und beim Speichern, Fehlermeldung am Feld (nicht nur Toast), Eingaben bleiben bei Fehler erhalten. Geld-Eingabe mit Cent-genauer Maske, Zählerstände mit Dezimaltastatur. Löschen immer mit Bestätigung, die benennt, was mitgelöscht wird („Karton 7 mit 12 Gegenständen löschen?"). Undo-Snackbar (5 s) für Einzel-Löschungen, wo technisch ehrlich machbar.

**Datumsregel (v1.3, Bereiche v1.4 geweitet):** Die App hat genau einen DatePicker (`pickDate` in `lib/app/widgets.dart`). Der wählbare Bereich wird ausschließlich über Bereichsprofile bestimmt (`DateRangeProfile` + `dateRangeForProfile` in `lib/core/utils/dates.dart`) — keine hart codierten Jahresfenster an Aufrufstellen: `birthOrPast` = 01.01.1900..heute (Geburtsdaten, vergangene Daten), `contract` = 01.01.2000..heute+50 Jahre (Vertragsende/Ablauf), `event` = heute−50 Jahre..heute+50 Jahre (Übergabe-/Umzugstermine), ohne Profil = 01.01.1900..heute+50 Jahre. Die Zuordnung steht an jeder Aufrufstelle explizit; Einzugsdatum (Wohnungsgeberbestätigung), Ledger-Datum und Kosten-Datum nutzen seit v1.4 bewusst das weite Default-Profil statt `birthOrPast`, damit auch künftige Daten (z. B. geplanter Einzug) wählbar sind. `initialDate` wird immer per `clampToDateRange` in den Bereich geklemmt — Altdaten außerhalb des Bereichs (z. B. ein Geburtsdatum von 1998) sind immer eingebbar und lösen nie einen Fehler aus.

### 11.4 Onboarding

Maximal 3 Seiten, überspringbar: (1) „Alles bleibt auf deinem Gerät — kein Konto, kein Backend. Das Internet nutzt die App nur für die stille Update-Prüfung (§13)." (2) Die drei Module in je einem Satz. (3) „Erstelle ein Backup mit Passwort, sonst sind deine Daten bei Geräteverlust weg." Keine Berechtigungsanfragen im Onboarding; Kamera/Benachrichtigungen erst im Moment der Nutzung mit Begründung davor.

### 11.5 Dashboard

Aktiver Umzug mit Countdown und Checklisten-Fortschritt, nächste 3 Fristen (Kündigung/Ablauf), letzte Übergabe, Backup-Erinnerung, wenn noch nie oder seit > 30 Tagen kein Backup erstellt wurde (lokal vermerkt, abschaltbar). Kein Dashboard-Element darf Netz brauchen.

## 12. Benachrichtigungen

- Nur lokale Erinnerungen: Kündigungsfrist (Standard 14 und 3 Tage vorher, einstellbar), Vertragsende, Checklisten-Fälligkeiten (optional, Standard aus, sonst Spam), Backup-Erinnerung (optional).
- **Kündigungsfrist-Engine (v1.2, Paket D1):** Der letzte Kündigungstag wird aus Vertragsende und Kündigungsfrist berechnet und **getrennt** vom Verlängerungs-/Enddatum geführt und angezeigt (Formel offengelegt: Enddatum minus Frist). Fristen sind in Tagen, Wochen oder Monaten angebbar (`notice_period_unit`, §6.2); Monatsfristen rechnen kalendarisch (gleicher Tag im Zielmonat, sonst Monatsletzter). Für den Kündigungstag gilt eine gestaffelte Erinnerungsreihe **90/60/30/14/7/1 Tage** vorher (zusätzlich zur bisherigen einstellbaren Reihe für das Enddatum; beide Reihen nutzen denselben Scheduler, Benachrichtigungs-IDs bleiben stabil und kollisionfrei getrennt). Die Engine ist reine Datumslogik in `core/utils` und vollständig unit-getestet (Monatsenden, Schaltjahre, Wochen, überfällige Fristen).
- **Benutzerdefinierte Erinnerungen (v1.3, Schema v4):** Je Dokument und je Abo kann der Nutzer eigene Erinnerungen anlegen (`custom_reminders`, §6.2): Wert × Einheit (Tage/Wochen/Monate) × Bezugspunkt (Kündigungstag oder Vertragsende), als Chips mit dem berechneten Erinnerungsdatum im Formular angezeigt, einzeln löschbar. Die bisher feste Kündigungstag-Staffel 90/60/30/14/7/1 ist ab v1.3 eine **editierbare Vorbelegung** dieser Custom-Einträge (Anker Kündigungstag) — kein Bestandsverhalten geht verloren. Abos: Einträge vorhanden = Erinnerungen an, leer = aus. Die Sync-Logik ist für Dokumente und Abos gemeinsam (`reminder_sync.dart`): erst alle Benachrichtigungen der Entität stornieren, dann — nur bei aktiv/nicht gekündigt — neu planen; aufgerufen von beiden Formularen und allen Status-/Cancel-Pfaden. Benachrichtigungs-ID-Schlüssel sind String-basiert (`${n}_days` für die Bestandsreihen, `${wert}_${einheit}` für Custom-Einträge unter eigenen Entitätstypen `…_custom_notice`/`…_custom_end`) — stabil und kollisionsfrei. Bei jedem App-Start werden alle künftigen Erinnerungen neu geplant (`rescheduleAll`, deckt damit auch den Restore-Fall ab, der ohnehin einen Neustart verlangt).
- Dokumente/Verträge mit `status` ≠ `active` (gekündigt oder archiviert, §6.2) lösen **keine** Erinnerungen aus; beim Setzen des Status werden bereits geplante Erinnerungen storniert.
- `POST_NOTIFICATIONS` wird erst angefragt, wenn der Nutzer die erste Erinnerung aktiviert, mit Erklärung davor. Ablehnung wird respektiert; Fristen bleiben in der App sichtbar (Dashboard + Badges), Benachrichtigung ist Komfort, nicht Voraussetzung.
- **Inexact alarms** verwenden, kein `SCHEDULE_EXACT_ALARM`/`USE_EXACT_ALARM` — für Fristen reicht „ungefähr morgens", und exakte Alarme sind eine Play-Review-Falle. Uhrzeit Standard 09:00 lokale Zeit.
- Nach Neustart des Geräts und nach Restore: alle künftigen Erinnerungen neu planen (`BOOT_COMPLETED`-Receiver nur dafür). Zeitzonenwechsel: neu planen.
- Benachrichtigungstext enthält keine sensiblen Details auf dem Sperrbildschirm, wenn der Nutzer das so einstellt (Standard: Titel ja, Beträge/Notfalldaten nie).
- Tap öffnet das konkrete Objekt (Deep Link), nicht nur die App.

## 13. Berechtigungen

| Permission | Wofür | Wann gefragt | Wenn abgelehnt |
|---|---|---|---|
| `CAMERA` | QR-Scan, Fotoaufnahme in der App | Beim ersten Scan/Foto | Galerie-/SAF-Import bleibt möglich; Hinweis mit Weg zu Einstellungen |
| `POST_NOTIFICATIONS` | Fristen-Erinnerungen | Beim Aktivieren der ersten Erinnerung | Fristen nur in der App |
| `RECEIVE_BOOT_COMPLETED` | Erinnerungen nach Neustart neu planen | Installation (normal) | — |
| `FOREGROUND_SERVICE` | nur falls lange PDF-/Backup-Jobs es brauchen | Installation | Jobs laufen im Vordergrund mit Fortschritt |
| `INTERNET` | **Nur** Update-Prüfung: Abruf der kleinen Versionsdatei durch den UpdateChecker (`lib/core/update/`), still beim Start + manuell in den Einstellungen | Installation (normal, keine Laufzeit-Abfrage) | — (ohne Netz/Erlaubnis schlägt die Prüfung still fehl; die App arbeitet vollständig offline weiter) |

**Verboten:** `ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE`, `READ_MEDIA_*` als Dauerzugriff (Picker statt Permission), `ACCESS_FINE_LOCATION`, `READ_CONTACTS`, `SCHEDULE_EXACT_ALARM`, `QUERY_ALL_PACKAGES`, `SYSTEM_ALERT_WINDOW`, `REQUEST_INSTALL_PACKAGES`. Jede neue Permission braucht Begründung in Anhang D und Play-Declaration (§17).

**Update-Prüfung — Leitprinzip (v1.4, Fouaad-Entscheid):** Die App darf **nie** vom Internet abhängen. Die Prüfung ist strikt optional: kein Blockieren beim Start (Hintergrund, kurzes Timeout), kein Zwang, kein wiederholtes Nerven; bei Fehler oder Offline-Betrieb bleibt sie still (höchstens ein dezenter Hinweis im Einstellungs-Bereich). Gefunden wird nur verglichen — heruntergeladen oder installiert wird durch die App nichts; der Hinweis verlinkt auf die Release-Seite im Browser, das Update installiert der Nutzer selbst (bzw. später der Play Store). Übertragen werden keine Nutzerdaten: Der Abruf ist ein anonymer GET auf eine statische JSON-Datei (`https://offria.sy/umzugtresor/version.json` mit `latest_version`, `build`, `url`, `notes`).

**Offline-Modus erzwingen (v1.5.1):** In den Einstellungen (Bereich „Updates") kann der Nutzer den Offline-Modus erzwingen (lokal persistiert, Schlüssel `force_offline`). Ist der Schalter aktiv, findet **keinerlei** Netzaufruf statt — weder die stille Start-Prüfung noch ein manueller Check: Der `UpdateChecker` endet dann, ohne den Fetcher aufzurufen, mit dem eigenen Ergebnis „blockiert" (`UpdateCheckBlocked`), und die Update-Sektion sagt das offen („Die Update-Prüfung ist durch den erzwungenen Offline-Modus blockiert."). Schlägt das Lesen der Einstellung fehl, wird sicherheitshalber blockiert statt geprüft.

## 14. Android-Konfiguration

### 14.1 AndroidManifest.xml (Kern)

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools">

    <!-- Netz-Regel (§13): INTERNET nur für die Update-Prüfung;
         ACCESS_NETWORK_STATE auch als Plugin-Einschleusung entfernen -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"
        tools:node="remove" />

    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />

    <uses-feature android:name="android.hardware.camera" android:required="false" />

    <application
        android:label="UmzugTresor"
        android:allowBackup="false"
        android:usesCleartextTraffic="false"
        ...>
        <!-- FileProvider für Share-Sheet, queries nur für Share-Ziele -->
    </application>
</manifest>
```

Begründungen: `allowBackup="false"`, damit Android-Cloud-Backup keine Tresordaten kopiert (Nutzer-Backup ist der `.utvault`-Export; diese Entscheidung in Privacy Policy erklären). Kamera `required="false"`, damit Geräte ohne Kamera die App installieren können. Das Main-Manifest enthält `INTERNET` seit v1.4 bewusst — ausschließlich für die Update-Prüfung (§13); das CI-Permission-Gate (§15.1) wacht darüber: Es bricht ab, wenn `INTERNET` fehlt oder eine der verbotenen Permissions (`ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE`, `REQUEST_INSTALL_PACKAGES`) auftaucht, und gibt die vollständige Permission-Liste ins Lauf-Log aus — eine strikte Allowlist-Prüfung jeder einzelnen Permission findet nicht statt.

### 14.2 build.gradle.kts

- `compileSdk`/`targetSdk` **36** (Android 16), `minSdk` **24**. Vor jedem Store-Release prüfen, ob Google die Target-Anforderung erhöht hat — Wert ist eine Vorgabe zum Bauzeitpunkt, keine Naturkonstante.
- `applicationId` einmal festlegen und nie ändern (z. B. umgekehrte eigene Domain; Platzhalter vor erstem Upload ersetzen — nach Veröffentlichung unveränderlich).
- Release: R8/Minify + Resource-Shrinking an, ProGuard-Regeln für Drift/Krypto/PDF testen (Release-Build muss dieselben Journey-Tests bestehen wie Debug; R8-Fehler zeigen sich sonst erst beim Nutzer).
- Signing: lokal über `android/key.properties` (gitignored, Vorlage `key.properties.example`), in CI über Umgebungsvariablen aus Secrets. Kein Keystore, kein Passwort im Repository — auch nicht „temporär".
- Versionierung: `versionName` aus Git-Tag (`v1.2.3` → `1.2.3`), `versionCode` monoton steigend (z. B. aus Tag abgeleitet oder CI-Laufnummer mit festem Schema); Schema in README dokumentieren, nie einen `versionCode` wiederverwenden.
- APK-Splits/ABI: AAB für Play (Play liefert passende APKs), universelle signierte APK für GitHub Releases/Sideload.

### 14.3 key.properties.example

```properties
# Kopieren nach key.properties (gitignored) und ausfuellen.
storeFile=/pfad/zum/upload-keystore.jks
storePassword=…
keyAlias=upload
keyPassword=…
```

## 15. CI/CD mit GitHub Actions

### 15.1 Workflows

**`ci.yml`** — bei Push auf `main` und Pull Requests: Checkout → Flutter (gepinnte Version) → `flutter pub get` → `dart analyze` (Warnungen = Fehler) → `flutter test` → Debug-APK bauen → Permission-Gate. Kein Deploy aus CI heraus.

**`android_release.yml`** — nur bei Tag `v*`: wie CI, dann Release-APK + AAB signiert bauen → Permission-Gate auf der Release-APK → Artefakte hochladen → GitHub Release mit Changelog aus dem Tag. **Kein automatischer Play-Upload in v1** — Einreichung bleibt ein bewusster manueller Schritt, bis der Ablauf sitzt.

Permission-Gate (seit v1.4, Kernidee, an Runner-Tools anpassen): `INTERNET` muss vorhanden sein (fehlt es → Fehler; Update-Prüfung, §13); `ACCESS_NETWORK_STATE`, `MANAGE_EXTERNAL_STORAGE` und `REQUEST_INSTALL_PACKAGES` bleiben verboten und lassen den Build fehlschlagen; die vollständige Permission-Liste wird im Lauf-Log ausgegeben. Eine strikte Allowlist-Prüfung jeder einzelnen Permission wird bewusst **nicht** behauptet: Welche Permissions Plugins beisteuern, ist erst aus echten `aapt2`-Dumps bekannt — neue Einträge im Log sind deshalb bei jedem Lauf zu sichten und in §13/Anhang D zu begründen.

```bash
aapt2 dump permissions app-release.apk > permissions.txt
cat permissions.txt
grep -q "android.permission.INTERNET" permissions.txt || {
  echo "INTERNET fehlt (Update-Prüfung)"; exit 1; }
if grep -E "ACCESS_NETWORK_STATE|MANAGE_EXTERNAL_STORAGE|REQUEST_INSTALL_PACKAGES" permissions.txt; then
  echo "Verbotene Permission gefunden"; exit 1
fi
```

Zusätzliche Gates: `grep` auf verbotene Pakete in `pubspec.lock`, Testlauf muss grün sein, `versionCode` darf nicht kleiner/gleich dem letzten Release sein.

### 15.2 Secrets und Härtung

GitHub Secrets: `ANDROID_KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`. Keystore wird im Job in eine Temp-Datei dekodiert, danach gelöscht; Secrets nie in Logs ausgeben (`set +x` um Signing-Schritte). Third-Party-Actions auf **Commit-SHAs pinnen** (nicht auf Tags), `permissions:` im Workflow minimal setzen (`contents: read`, für Release zusätzlich `contents: write` nur im Release-Job). Dependabot für Actions + Pub aktivieren, Updates als PR mit CI statt blind mergen.

### 15.3 Upload-Keystore erzeugen (einmalig)

```bash
keytool -genkeypair -v \
  -keystore upload-keystore.jks \
  -keyalg RSA -keysize 4096 -validity 10000 \
  -alias upload
# Fuer GitHub Secret base64-kodieren (eine Zeile):
base64 -w0 upload-keystore.jks > keystore.b64
```

Keystore + Passwörter zusätzlich **offline** sichern (Passwortmanager + zweiter Ort). Bei Play App Signing ist dies der Upload-Key; Verlust ist über Google rücksetzbar, aber mühsam. Ohne Play App Signing wäre Verlust das Ende der App-Identität — deshalb Play App Signing von Anfang an aktivieren.

## 16. Tests & Qualitätssicherung

### 16.1 Testpyramide

| Ebene | Was | Beispiele |
|---|---|---|
| Unit (viel) | Domain-Logik, Krypto, Formate | KDF/AES-Roundtrip, falsches Passwort, manipuliertes Byte, Hashkette, Zähler-Plausibilität, Fristenrechnung, Abo-Hochrechnung, CSV-Escaping, Geld-Parsing |
| DB | Drift in-memory | CRUD je DAO, Kaskaden-Löschung, FTS5-Suche inkl. Diakritika, Migration v(n)→v(n+1) mit Fixture |
| Widget | Screens mit Fake-Providern | Leerzustand, Formularvalidierung, Lösch-Bestätigung, gesperrte Übergabe |
| Integration (wenig) | Journeys auf Emulator | Übergabe anlegen→PDF, Karton→QR→Scan-Simulation, Backup→Restore |
| Manuell | Gerät, Flugmodus, große Datenmengen | §16.4-Checkliste vor jedem Release |

### 16.2 Pflicht-Testfälle (nicht verhandelbar)

- Krypto: Roundtrip ok; falsches Passwort schlägt fehl; ein geflipptes Byte im Ciphertext schlägt fehl (GCM-Tag); manipuliertes Manifest schlägt fehl (AAD); Restore mit neuerer Schema-Version bricht ab, Bestand unverändert; ZIP mit `../`-Eintrag wird abgelehnt.
- Hashkette: gleiche Eingabe → gleicher Hash; eine geänderte Foto-Datei → Verifikation schlägt fehl; Einzug→Auszug-Kette verknüpft korrekt.
- Zähler: `current < previous` → Warnung, Speichern nur mit ausdrücklicher Bestätigung, Warnung erscheint im PDF.
- Redaction: Geheimtext nach Schwärzung per Textextraktion nicht auffindbar; Original unverändert.
- CSV: Semikolon, Anführungszeichen, Zeilenumbruch im Feld, Umlaute, negativer Betrag.
- Fristen: Kündigungsdatum über Monats-/Jahresgrenze, Schaltjahr, Frist bereits verstrichen → Anzeige „verstrichen" statt negativer Tage.
- Geld: keine Float-Fehler (3 × 0,10 € = 0,30 €), große Beträge, Null.
- Permission-Gate: CI schlägt fehl, wenn INTERNET testweise entfernt wird oder eine unerwartete Permission (z. B. ACCESS_NETWORK_STATE) hinzugefügt wird (einmalig manuell verifizieren).
- Update-Prüfung: Fake-Client-Tests für Versionsvergleich, JSON-Parsing, Fehler- und Offline-Fälle; der Checker wirft nie (Fehler = `UpdateCheckFailed`).

### 16.3 Performance-Budgets

Kaltstart < 2 s auf Mittelklasse-Gerät, Listen mit 500 Gegenständen ruckelfrei (Thumbnails), Protokoll-PDF mit 50 Fotos < 30 s mit Fortschritt, Backup mit 500 MB Medien ohne OOM (streamen statt alles in den Speicher). Messen statt hoffen; Budgets in README festhalten.

### 16.4 Manuelle Release-Checkliste

Frische Installation im Flugmodus; alle vier Journeys (§2.4); Berechtigungen verweigern und App bleibt nutzbar; dunkles Theme + 200 % Schrift; kleines Gerät / schmaler Bildschirm; Android-Versionen minSdk und aktuell; Release-Build (R8) statt nur Debug; Restore auf zweitem Gerät/Emulator; PDF auf echtem Drucker lesbar (Etiketten!); TalkBack-Grunddurchlauf der Haupt-Screens.

## 17. Google Play: Einreichung & Compliance

### 17.1 Voraussetzungen

Entwicklerkonto (einmalige Gebühr, Identitätsprüfung), Play App Signing aktiv, Privacy-Policy-URL öffentlich erreichbar (GitHub Pages aus `docs/`), Support-E-Mail, Zielgruppe 18+ bzw. „nicht für Kinder" (Verträge/Finanzen), Content-Rating-Fragebogen ehrlich ausfüllen (keine Gewalt etc. → niedrigste Stufe zu erwarten, aber Ergebnis ist Googles Entscheidung).

**GitHub Pages einmalig manuell aktivieren (Pflichtschritt, sonst bleibt die Privacy-Policy-URL tot):** Im GitHub-Repository unter **Settings → Pages → Source: Branch `main`, Folder `/docs`** auswählen und speichern. Erst danach ist `docs/privacy-policy.html` unter `https://fouaadai.github.io/umzugtresor/privacy-policy.html` erreichbar; diese URL wird in der Play Console als Datenschutzerklärung eingetragen.

### 17.2 Data-Safety-Formular (Antworten für diese App)

| Frage | Antwort |
|---|---|
| Erhebt oder teilt die App Nutzerdaten? | **Nein** |
| Werden Daten verschlüsselt übertragen? | Entfällt (keine Übertragung); falls Pflichtfeld: keine Datenübertragung |
| Können Nutzer Daten löschen lassen? | Entfällt serverseitig; lokal: App-Daten löschen / Deinstallation entfernt alles |
| Konto erforderlich? | Nein (App-Zugriff: „Alle Funktionen ohne Login nutzbar") |
| Werbung? | Nein |
| Datenarten (Standort, Kontakte, Fotos …) | Keine erhoben — Fotos bleiben auf dem Gerät und werden nur auf Nutzeraktion geteilt |

Achtung: „Erhoben" heißt bei Google „vom Gerät übertragen". Lokale Speicherung allein ist keine Erhebung. Trotzdem jede Antwort gegen den tatsächlichen Build prüfen (SDKs!), nicht aus dieser Tabelle abschreiben, falls sich etwas geändert hat. Berechtigungs-Deklarationen: Kamera (QR/Fotos), Benachrichtigungen; keine sensiblen Permissions aus §13-Verbotsliste → keine zusätzlichen Deklarationsformulare zu erwarten.

### 17.3 Geschlossener Test (neue Konten)

Für neue persönliche Entwicklerkonten verlangt Google vor der Produktionsfreigabe einen geschlossenen Test mit **mindestens 12 Testern über 14 Tage** (Stand der Vorgabe beim Schreiben; in der Play Console den aktuellen Stand prüfen). Plan: Tester früh rekrutieren (Freunde, Community), Test-Track mit AAB, Feedback-Kanal (E-Mail), 14 Tage einplanen statt am Ende überrascht werden. In dieser Zeit: echte Übergabe mit Testern durchspielen, nicht nur installieren lassen.

### 17.4 Store-Texte (Entwürfe, Längen einhalten)

- **Titel** (max. 30 Zeichen): `UmzugTresor: Offline Umzug` (26 Zeichen)
- **Kurzbeschreibung** (max. 80 Zeichen): `Übergabe, Kartons & Fristen – offline-first, ohne Konto und Werbung.` (68 Zeichen)
- **Vollbeschreibung** (`full_description.txt`): sachlich, Module als Liste, ausdrücklich: Internet nur für die Update-Prüfung, kein Konto, keine Werbung/IAP, Daten nur auf dem Gerät, verschlüsseltes Backup, Rechtshinweis (keine qualifizierte Signatur, keine Rechtsberatung). Keine Superlative, keine fremden Markennamen, keine Downloadzahlen, keine „Nr. 1"-Behauptungen.
- **Screenshots:** echte App mit Beispieldaten (als solche erkennbar, keine echten Personendaten), Reihenfolge: Dashboard, Übergabe, Zähler, Karton/QR, Fristen, Backup. Feature-Grafik ohne Text, der in klein unleserlich wird.
- **Changelog** je Release in `changelogs/default.txt`, nutzerverständlich, keine internen Ticketnummern.

### 17.5 Einreichungs-Ablauf

AAB aus Tag-Build → interner Test → geschlossener Test (12/14) → Produktions-Release mit gestaffeltem Rollout (z. B. 20 % → 50 % → 100 %) → Bewertungen/Absturzberichte beobachten (Play Console liefert aggregierte Berichte ohne SDK in der App). Rollback: vorheriges AAB kann nicht „zurückgerollt" werden — Fix als neue Version mit höherem `versionCode`; deshalb gestaffelt ausrollen.

## 18. Sicherheit, Datenschutz, Recht

### 18.1 Datenschutz durch Architektur

Stärkstes Argument: Was nie übertragen wird, kann nicht geleakt werden. Keine Server, keine SDKs, keine Identifier. Privacy Policy (`docs/privacy-policy.html`, deutsch, mit Datum und Kontakt) sagt genau das: keine Erhebung, lokale Speicherung, Exporte nur auf Nutzeraktion, Berechtigungen mit Zweck, Löschung durch Deinstallation/App-Daten, keine Weitergabe an Dritte, Hinweis auf Backup-Verantwortung. Sie muss zur App passen — jede neue Permission/Funktion aktualisiert sie.

### 18.2 Lokale Daten at rest

v1: App-Sandbox + `allowBackup="false"` + Gerätesperre des Nutzers. Bewusst **keine** eigene DB-Verschlüsselung in v1, weil Schlüsselverwaltung (Keystore, Gerätewechsel, Passwort vergessen) sonst Datenverlust-Risiken schafft, die größer sind als der Gewinn für die Zielgruppe. Diese Grenze wird in Anhang D und in der App (Einstellungen → Sicherheit) ehrlich benannt, inklusive Empfehlung: starke Gerätesperre, Backup-Passwort. v2-Option in §3.3.

### 18.3 Rechtshinweise (Wortlaut-Bausteine)

Im Übergabe-PDF und in der App:

> Dieses Protokoll wurde lokal auf dem Gerät erstellt. Zeitangaben stammen von der Geräteuhr und sind nicht fälschungssicher. Die Unterschriften sind einfache elektronische Signaturen und keine qualifizierte elektronische Signatur nach eIDAS. Die Hashkette macht nachträgliche Änderungen erkennbar, verhindert sie aber nicht. Diese App bietet keine Rechtsberatung.

Checklisten-Fristen (z. B. Ummeldung) als „übliche Fristen, bitte örtlich prüfen" kennzeichnen — Fristen unterscheiden sich je Kommune und ändern sich; die App gibt Orientierung, keine Garantie. Notfallkarte: Hinweis, dass sie sensible Gesundheitsdaten enthält und nur bewusst geteilt werden sollte.

### 18.4 Missbrauchs- und Fehlerfälle

Fremde QR-Codes werden nur angezeigt, nie ausgeführt. Importierte PDFs/Bilder gelten als feindlich: Größenlimits, Parser-Fehler abfangen, keine Ausführung eingebetteter Inhalte. Backup-Restore ist der gefährlichste Import → §8.4 vollständig umsetzen. Signaturfotos und Protokolle sind personenbezogene Daten: Teilen immer mit Vorschau und bewusster Aktion.

## 19. Akzeptanzkriterien (Definition of Done)

Eine Funktion ist fertig, wenn alle zutreffenden Punkte erfüllt sind:

- [ ] Funktioniert im Flugmodus, ohne Konto, ohne neue Permission (oder Permission begründet + dokumentiert)
- [ ] Leer-, Lade- und Fehlerzustand vorhanden und verständlich
- [ ] Deutsche Texte in ARB, keine Platzhalter, keine Rechtsversprechen
- [ ] Unit-/Widget-Tests für neue Logik, alle Tests grün, `dart analyze` ohne Warnungen
- [ ] Daten überleben App-Neustart; Löschen fragt nach und benennt Folgen
- [ ] Export (falls betroffen) über SAF/Share, Datei öffnet in Fremd-App (PDF-Reader/Excel)
- [ ] Dunkles Theme + große Schrift geprüft, TalkBack-Labels an Icon-Buttons
- [ ] Doku aktualisiert (README/SPEC/Privacy, falls betroffen)
- [ ] Commit mit aussagekräftiger Nachricht, CI grün inkl. Permission-Gate

Modul-Abnahme zusätzlich über die Journeys in §2.4 und die Pflicht-Testfälle in §16.2.

## 20. Risiken, offene Entscheidungen, Fallbacks

| Risiko / Entscheidung | Auswirkung | Fallback / Vorgehen |
|---|---|---|
| OCR nur mit Modell-Download verfügbar | Verletzt N2/N6 | OCR streichen oder Modell bündeln und APK-Größe akzeptieren; nie heimlich nachladen |
| FTS5 fehlt in gebündelter SQLite | Suche bricht | Integrationstest früh (M1); Fallback `LIKE`-Suche |
| PDF-Library kann Seiten nicht rasterbar rendern | Redaction unmöglich | In M0 Spike: Test-PDF rendern + schwärzen + Textextraktion prüfen, bevor UI gebaut wird |
| Plugin schleust unerwartete Permission ein (z. B. `ACCESS_NETWORK_STATE`) | CI-Gate schlägt fehl | `tools:node="remove"` + Gate; sonst alternative Library |
| Argon2id auf Android langsam/inkonsistent | Backup-UX leidet | PBKDF2 ≥ 210k, Parameter im Manifest, auf Mittelklasse-Gerät messen |
| Play-Target-API steigt | Release blockiert | Vor jedem Release Anforderung prüfen, `targetSdk` anheben + testen |
| 12-Tester-Regel verzögert Launch | Zeitplan | Tester in M3 rekrutieren, nicht in M7 |
| Keystore-Verlust | Kein Update möglich | Play App Signing + Offline-Sicherung (§15.3) |
| Umfang wächst (Feature-Wünsche) | Nie fertig | §3-Schnitt verteidigen; Wünsche in v1.1-Liste, nicht in v1 |
| `applicationId`/App-Name kollidiert | Store-Ablehnung | Vor M7 Namen + Paket-ID final prüfen |

**Offene Entscheidungen vor M0:** finale `applicationId`, App-Name final, Schriftwahl (Lizenz!), Farbschema, ob OCR in v1.1 oder gar nicht, KDF-Wahl nach Spike.

---
# Teil B — Master-Prompt (Copy & Paste)

Den folgenden Block unverändert an den Coding-Agenten geben. Er ist so geschrieben, dass der Agent in Milestones arbeitet, nach jedem Milestone berichtet und bei Widersprüchen stoppt statt zu raten.

````markdown
Du bist ein Principal Android/Flutter Engineer, Security-Architekt und
Release-Manager. Erstelle das vollständige, produktionsreife GitHub-Repository
für „UmzugTresor" — eine offline-first Local-First-Android-App
(Flutter/Dart) ohne Backend, ohne Konto, ohne Werbung, ohne Tracking/Analytics;
`INTERNET`-Permission im Release-AndroidManifest ausschließlich für die
Update-Prüfung (§13).

## HARTE REGELN (Verstoß = Fehler, auch wenn der Rest läuft)
1. Kein Backend, keine Server-API, kein Firebase,
   keine Analytics-/Crash-/Ad-SDKs, keine Runtime-Downloads (Fonts/Modelle
   als Assets bündeln oder Funktion streichen). Einziger HTTP-Client:
   die Update-Prüfung (`lib/core/update/`, §13) — strikt optional,
   die App darf nie vom Netz abhängen.
2. `INTERNET` nur für die Update-Prüfung deklarieren; `ACCESS_NETWORK_STATE`
   per `tools:node="remove"` entfernen;
   CI prüft die gebaute Release-APK per `aapt2 dump permissions` (§15.1):
   Der Build bricht ab, wenn `INTERNET` fehlt oder eine der verbotenen
   Permissions auftaucht; die vollständige Permission-Liste wird ins
   Lauf-Log ausgegeben und gesichtet — eine strikte Allowlist-Prüfung
   jeder einzelnen Permission findet nicht statt. Ebenso verboten: `MANAGE_EXTERNAL_STORAGE`,
   `SCHEDULE_EXACT_ALARM`, `REQUEST_INSTALL_PACKAGES`, Standort, Kontakte.
3. Kein Login, keine IAP/Paywall/Limits. Exporte nur über SAF/Share-Sheet.
4. Keine Platzhalter/Stubs/TODOs in Kernpfaden. Keine erfundenen
   Rechtsversprechen (keine fälschungssichere/eIDAS-Signatur, keine
   Rechtsberatung). Geldbeträge als Integer-Cent, nie double.
5. Arbeite in den Milestones M0–M7 (unten). Nach jedem Milestone: Tests
   laufen lassen, committen, kurz berichten (fertig / offen / Testergebnis).
   Bei Widerspruch oder fehlender Library-Fähigkeit: stoppen und melden,
   nicht vortäuschen.

## PRODUKT (3 Module, eine lokale Datenbasis)
- Übergabe: Räume, Mängel mit Fotos (EXIF-Strip Default), Zähler
  (Strom/Gas/Kalt-/Warmwasser/Heizung, Nummer, Foto, Warnung bei
  current < previous nur mit Bestätigung speicherbar), Schlüssel,
  Kautions-/Miet-Ledger (keine IBAN-Pflicht), Signatur-Canvas Mieter +
  Vermieter (SVG+PNG), Protokoll-PDF mit SHA-256-Hashkette
  (prev_hash → chain_hash über kanonisches JSON + Foto-/Signatur-Hashes)
  und Rechtshinweis (Geräteuhr, keine qualifizierte Signatur, keine
  Rechtsberatung). Unterschriebene Übergaben sind read-only; Korrektur =
  neue Version mit Hash-Verweis auf den Vorgänger.
- Umzug: unbegrenzte Kartons (Nummer je Umzug eindeutig), QR-Payload
  `UT1:<uuid>:<box_number>`, A4-Etikettenbogen-PDF mit Schneidemarken,
  Offline-QR-Scanner öffnet Karton direkt, Gegenstände mit Schätzwert,
  Versicherungsinventar-PDF + CSV, DE-Checkliste mit days_offset relativ
  zum Umzugstag plus eigene Aufgaben, Kosten-Ledger mit Budgetbalken.
- Tresor & Fristen: Dokumenten-Vault (SAF-Import, Kategorien, Ablauf-/
  Kündigungsfristen, lokale Erinnerungen mit inexact alarms), Abo-Übersicht
  mit Monats-/Jahres-Hochrechnung, Notfallkarte + PDF, FTS5-Volltextsuche
  (unicode61 remove_diacritics), PDF-Tools: Merge, Signatur einbetten,
  echtes Schwärzen durch Rasterung (mind. 200 dpi, Pixel schwarz ersetzen,
  neue Seite ohne Textlayer, Metadaten entfernen, Original unverändert).

## TECHNIK
- Flutter + Riverpod + go_router, Material 3 hell/dunkel, WCAG AA,
  deutsche Lokalisierung über ARB, intl de_DE.
- Drift/SQLite: Tabellen moves, boxes, box_items, checklist_items,
  handovers, handover_rooms, handover_defects, defect_photos,
  meter_readings, keys_inventory, ledger_entries, vault_documents,
  subscriptions, emergency_card (Singleton), app_settings.
  UUID-PKs, FKs mit CASCADE/SET NULL, Indizes auf FKs und Datumsfelder,
  Dateien im App-Dateisystem (relativer Pfad + SHA-256), keine BLOBs.
  Migrationen versioniert und mit Fixture getestet. FTS5-Verfügbarkeit per
  Test beweisen, sonst LIKE-Fallback.
- Bilder per Isolate: Original unverändert in voller Auflösung/Qualität
  speichern (keine Verkleinerung, kein Re-Encode außer bei EXIF-Entfernung
  oder Fremdformat — dann JPEG-Qualität 100), 300-px-Thumbnails,
  EXIF-Orientierung anwenden und EXIF nach Nutzer-Einstellung entfernen.
  DB/Datei-Schreibreihenfolge
  konsistent (Temp + Rename, dann Transaktion).
- Backup `.utvault`: AES-256-GCM, Nonce 12 Byte zufällig, KDF Argon2id
  (≥64 MiB, ≥3 Iterationen) oder PBKDF2-HMAC-SHA256 ≥210.000 Iterationen,
  Salt 16 Byte, Manifest (schema_version, app_version, created_at,
  KDF-Parameter, payload_sha256) als AAD. Payload = ZIP mit konsistentem
  DB-Snapshot + media/. Restore atomar: erst in Temp prüfen
  (Version, Tag, Hashes, Zip-Slip, integrity_check), Bestand sichern,
  dann übernehmen; bei Fehler Bestand unverändert. Passwortverlust =
  Datenverlust, UI warnt ausdrücklich.
- Android: targetSdk/compileSdk 36, minSdk 24, R8 + Resource-Shrinking,
  allowBackup=false, FileProvider, Signing lokal via key.properties
  (gitignored, .example vorhanden), in CI via Secrets
  (ANDROID_KEYSTORE_BASE64, KEYSTORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD).
  versionName aus Tag v*, versionCode monoton.
- Abhängigkeiten nur von der Allowlist der Spezifikation; Versionen pinnen,
  pubspec.lock einchecken. OCR nur mit gebündeltem Modell, sonst weglassen
  und melden — niemals Modell-Download.

## MILESTONES
M0 Gerüst + Manifest + CI mit Permission-Gate, signierte leere App.
M1 Drift-Schema + DAOs + Seed (DE-Checkliste, Standardräume) + DB-Tests.
M2 Core: Vault-Krypto, Hashkette, Bild-Pipeline, CSV + Roundtrip-Tests
   (falsches Passwort, manipuliertes Byte, Zip-Slip, CSV-Escaping).
M3 Modul Übergabe inkl. Signatur + Protokoll-PDF + Verifikation.
M4 Modul Umzug inkl. QR-Erzeugung/-Scan, Etiketten, Inventar.
M5 Modul Tresor inkl. Fristen/Erinnerungen, Notfallkarte, PDF-Tools/Redaction
   (Test: geschwärzter Text nicht extrahierbar).
M6 Backup/Restore-UI, globale Suche, Einstellungen, A11y-Politur.
M7 GitHub-Actions-Release (Tag v*: signierte APK + AAB, Actions auf SHAs
   gepinnt), docs/privacy-policy.html,
   docs/PLAY_STORE_SUBMISSION.md (Data Safety „keine Daten erhoben",
   12-Tester/14-Tage-Checkliste), fastlane-Texte de-DE
   (Titel ≤30, Kurztext ≤80 Zeichen), README mit Build-/Release-Befehlen
   und Keystore-Anleitung.

## QUALITÄT
Tests: Unit (Krypto, Hashkette, Plausibilität, Fristen inkl. Schaltjahr,
Hochrechnung, Geld), DB (CRUD, Kaskaden, FTS5, Migration), Widget
(Leer-/Fehlerzustand, Validierung), Integration für die 4 Kern-Journeys.
`dart analyze` ohne Warnungen. Jeder Screen: Laden/Inhalt/Leer/Fehler.
Löschen nur mit Bestätigung, die Folgen benennt.

## ABSCHLUSSBERICHT
Liste aller erzeugten Dateien, Testergebnisse, bekannte Plattformgrenzen
(Geräteuhr-Zeitstempel, keine Sync, Passwortverlust), offene Entscheidungen,
genauer Ablauf für Upload-Keystore + GitHub Secrets + Play-Einreichung.
````

**So benutzt du den Prompt:** In einem leeren Repository starten, Spezifikation (Teil A) als `docs/SPEC.md` mit ins Repo legen und im ersten Auftrag darauf verweisen. Nach jedem Milestone den Bericht prüfen, App selbst im Flugmodus testen, erst dann „weiter mit M(n+1)" geben. Nicht alle Milestones in einem Rutsch abnicken.

---
# Teil C — Spickzettel

## C1. Befehle: Entwicklung

```bash
flutter pub get                 # Abhängigkeiten holen
dart run build_runner build --delete-conflicting-outputs   # Drift-Codegen
flutter analyze                 # muss warnungsfrei sein
flutter test                    # Unit + Widget
flutter test integration_test/  # braucht Emulator/Gerät
flutter run                     # Debug auf Gerät
flutter build apk --release     # signierte APK (key.properties nötig)
flutter build appbundle --release   # AAB für Play
```

## C2. Befehle: Prüfen wie CI

```bash
# Permissions der Release-APK (der wichtigste Check der App)
aapt2 dump permissions build/app/outputs/flutter-apk/app-release.apk
# Erwartung: INTERNET vorhanden (nur Update-Prüfung), KEIN ACCESS_NETWORK_STATE,
# keine verbotene Permission (ACCESS_NETWORK_STATE, MANAGE_EXTERNAL_STORAGE,
# REQUEST_INSTALL_PACKAGES); vollständige Liste wird ausgegeben und gesichtet (§13/§15.1)

grep -rn "TODO\|FIXME\|UnimplementedError" lib/        # muss leer sein
grep -E "firebase|analytics" pubspec.lock              # muss leer sein (http nur für Update-Prüfung, §4.3)
adb shell cmd appops get <applicationId>               # Berechtigungen am Gerät
```

## C3. Befehle: Release

```bash
# 1. Version/Changelog pflegen, alles committen, CI grün abwarten
git tag v1.0.0
git push origin v1.0.0        # startet android_release.yml
# 2. GitHub Release prüfen: APK installieren, Flugmodus-Test
# 3. AAB in Play Console: interner Test → geschlossener Test → Produktion
```

## C4. Checkliste: Vor jedem Release

- [ ] `flutter analyze` + alle Tests grün, CI inkl. Permission-Gate grün
- [ ] Release-Build (R8) auf echtem Gerät, Flugmodus, 4 Journeys
- [ ] Backup erstellt und Restore auf zweitem Gerät/Emulator getestet
- [ ] `versionCode` erhöht, Changelog geschrieben (deutsch, nutzerverständlich)
- [ ] Privacy Policy + Data-Safety-Antworten passen noch zum Build
- [ ] Screenshots aktuell, falls UI geändert
- [ ] Keystore/Secrets unverändert, keine Secrets im Repo (`git log -p` Stichprobe / Secret-Scan)

## C5. Fehlerbilder und erste Diagnose

| Symptom | Wahrscheinliche Ursache | Erster Check |
|---|---|---|
| CI-Gate: unerwartete Permission gefunden / INTERNET fehlt | Plugin schleust Permission ein bzw. Manifest geändert | `aapt2 dump permissions`, dann `tools:node="remove"` bzw. Manifest prüfen, merged Manifest ansehen |
| Release stürzt ab, Debug läuft | R8 entfernt benötigte Klassen | ProGuard-Regeln, Release-Log `adb logcat`, Mapping-Datei sichern |
| Restore schlägt fehl | Passwort, Version oder Datei beschädigt | Manifest-Version vs. App-Version, Datei-Hash, Test-Backup |
| Suche findet nichts | FTS5-Index leer/nicht synchron | Index-Neuaufbau in Einstellungen, DAO-Schreibpfad prüfen |
| PDF-Fotos fehlen | Datei gelöscht/Hash-Abweichung | Speicher-Prüfung (§7.3), Pfade relativ? |
| Erinnerung kommt nicht | Permission verweigert / Akku-Optimierung | `POST_NOTIFICATIONS` erteilt? Dashboard-Frist als Fallback |
| QR wird nicht erkannt | Etikett zu klein/Glanz/ Licht | ≥25 mm, Fehlerkorrektur M, mattes Papier |

## C6. Entscheidungen, die du einmal triffst und dokumentierst

`applicationId` · App-Name · Schrift + Lizenz · Farbschema · KDF (Argon2id/PBKDF2) · OCR ja/nein · `versionCode`-Schema · Support-E-Mail · Privacy-Policy-URL. Jede Entscheidung mit Datum und Begründung in Anhang D dieser Spezifikation — Future-You wird es danken.

## C7. Formeln und Konstanten

- Kündigen-bis-Datum = `contract_end_date − notice_period_days`
- Monatsbelastung Abo = Jahreswert ÷ 12 (kaufmännisch auf Cent gerundet); Jahreswert = Betrag × Zahlungen pro Jahr (weekly 52, monthly 12, quarterly 4, halfyearly 2, yearly 1); Anzeige gerundet, intern Cent-genau
- Budget-Fortschritt = |Summe negativer Ledger-Einträge im Scope| ÷ `budget_cents`
- Kartonnummer = `max(box_number) + 1` je Umzug, nie wiederverwenden
- QR-Payload = `UT1:<box-uuid>:<box_number>` · Hash-QR = `UT-HASH:<chain_hash>`
- Bild: Original-Auflösung / Original-Qualität (Re-Encode nur bei EXIF-Strip oder Fremdformat, dann JPEG 100) / Thumbnail 300 px · Redaction: ≥ 200 dpi · Backup-KDF: §8.2

---
# Anhang — Seed-Daten

## Anhang A: DE-Umzugscheckliste (Seed, editierbar)

Offsets relativ zum Umzugstag (`target_date`). Fristen sind Orientierung, örtlich prüfen (§18.3).

| Offset | Kategorie | Aufgabe |
|---:|---|---|
| −90 | contracts | Mietvertrag neue Wohnung unterschrieben, Kaution geklärt |
| −90 | admin | Alte Wohnung fristgerecht kündigen (Frist im Vertrag prüfen) |
| −60 | contracts | Umzugsfirma/Transport buchen oder Helfer organisieren |
| −30 | contracts | Strom/Gas: Abmeldung alt, Anmeldung neu (Zählerstände notieren) |
| −30 | contracts | Internet/Telefon ummelden oder neu abschließen |
| −30 | admin | Nachsendeauftrag bei der Post einrichten |
| −21 | home | Kartons, Verpackung, Etiketten besorgen; Ausmisten |
| −14 | admin | Arbeitgeber, Krankenkasse, Bank über neue Adresse informieren |
| −14 | finance | Daueraufträge und Abos auf neue Adresse/Kosten prüfen |
| −7 | home | Schlüsselübergabe-Termine alt/neu vereinbaren |
| −7 | home | Kühlschrank abtauen, Gefriergut verbrauchen |
| −1 | home | Zählerstände alte Wohnung fotografieren (Übergabe-Modul) |
| 0 | home | Umzugstag: Kartons zählen, QR-Scan beim Einladen/Ausladen |
| 0 | home | Übergabeprotokoll alte und neue Wohnung mit Fotos + Signatur |
| +3 | home | Namensschilder Klingel/Briefkasten, Wohnung auf Mängel prüfen |
| +7 | admin | Ummeldung Bürgeramt (übliche Frist 14 Tage nach Einzug, örtlich prüfen) |
| +7 | admin | Rundfunkbeitrag ummelden |
| +14 | admin | Kfz ummelden (falls vorhanden), Versicherungen Adresse ändern |
| +30 | finance | Kautionsrückzahlung alte Wohnung verfolgen (Ledger) |
| +30 | home | Alle Kartons ausgepackt? Inventar für Hausratversicherung exportieren |

## Anhang B: Standardräume und Vorschlagslisten

Räume: Flur, Wohnzimmer, Schlafzimmer, Kinderzimmer, Küche, Bad, WC, Balkon/Terrasse, Keller, Abstellraum, Garage/Stellplatz. Schlüsseltypen: Wohnung, Haustür, Briefkasten, Keller, Garage, Sonstige. Zähler: Strom (kWh), Gas (m³), Kaltwasser (m³), Warmwasser (m³), Heizung (Einheiten/kWh je Anlage — Einheit frei wählbar). Alle Listen sind Vorschläge; Freitext ist überall erlaubt.

## Anhang C: Glossar

- **SAF** — Storage Access Framework: Android-Systemdialog zum Öffnen/Speichern einzelner Dateien ohne Dauer-Permission.
- **AAB** — Android App Bundle: Upload-Format für Google Play; Play erzeugt daraus gerätespezifische APKs.
- **KDF** — Key Derivation Function: leitet aus dem Passwort langsam und salzgesichert den Schlüssel ab.
- **GCM-Tag** — Prüfsumme der AES-GCM-Verschlüsselung; jede Manipulation lässt die Entschlüsselung fehlschlagen.
- **Hashkette** — Jeder Protokoll-Hash enthält den vorherigen; Änderungen brechen die Kette und werden erkennbar.
- **Redaction** — Echtes Entfernen von Inhalten (Rasterung + Pixel ersetzen) statt bloßem Übermalen.
- **Inexact alarm** — Erinnerung „ungefähr zur Zeit", ohne Sonder-Permission und Akku-Nachteile exakter Alarme.

---

## Anhang D: Architektur-Übersicht

> Dieser Anhang ist die frühere `docs/ARCHITECTURE.md`. Sie wurde bei der Konsolidierung am 25.12.2026 hierher übernommen, damit `docs/SPEC.md` die einzige verbindliche Quelle bleibt; die separate Datei wurde entfernt. Inhaltlich gilt im Zweifel Teil A dieser Spezifikation.

### Architektur im Überblick

Feature-first Clean Architecture mit Riverpod (State/DI), go_router
(Navigation) und Drift/SQLite (Persistenz). Grundsatz: **Die App
funktioniert vollständig offline; ihre einzige Netzwerk-Berechtigung
(`INTERNET`) dient nur der Update-Prüfung** (§13; `ACCESS_NETWORK_STATE`
bleibt im Release-Manifest per `tools:node="remove"` entfernt, die CI
prüft die Permissions per aapt2-Gate: Abbruch, wenn `INTERNET` fehlt
oder eine verbotene Permission auftaucht; die vollständige
Permission-Liste wird ins Lauf-Log ausgegeben und gesichtet — keine
strikte Allowlist-Prüfung jeder einzelnen Permission). *(Stand v1.4 — der
ursprüngliche Anhang-D-Text von v1.0–v1.3 beschrieb hier die frühere
Zero-Network-Regel.)*

## Schichten

```
lib/
  app/            Bootstrap, Provider, Router, Theme, gemeinsame Widgets
  core/
    database/     Drift-Tabellen, DAOs, FTS5-Suche, Seed-Daten
    crypto/       Hashkette (SHA-256), .utvault-Packer, ZIP-Archiv
    media/        Dateibasierte Medienablage, Bild-Pipeline (Isolate)
    pdf/          PDF-Erzeugung (Protokoll, Etiketten, Notfallkarte,
                  Inventar) und Raster-Werkzeuge
    export/       CSV-Export, SAF-/Share-Exporte
    notifications/ Lokale Erinnerungen (ungenau, 09:00 Uhr)
    utils/        Geld (Integer-Cent), Daten/Fristen, Validierung, QR, Signatur-SVG
  features/
    dashboard/    Startbildschirm
    handover/     Modul Übergabe (Service + Screens)
    move/         Modul Umzug (Screens, DAOs in core)
    vault/        Modul Tresor & Fristen (Abo-Projektion, PDF-Werkzeuge)
    search/       Globale Suche
    settings/     Einstellungen, Backup-Service, Speicher, Rechtliches
```

*Hinweis: Die Schichten-Übersicht zeigt den Stand v1.0. Später
ergänzt: `core/update/` (Update-Prüfung, v1.3), `core/templates/`
und `features/html_templates/` (HTML-Vorlagen-Engine, v1.5.0) sowie
die zentrale Schrift-Strategie in `core/pdf/` (v1.5.1, §10.13).*

## Geltungsbereich („Niemals“-Liste)

- Kein Backend, keine Cloud, kein Konto, kein Login
- Keine Werbung, kein Tracking, keine Analytics, keine Crash-SDKs
- Kein Internet-Zugriff außer der stillen Update-Prüfung (§13): `INTERNET` nur dafür; `ACCESS_NETWORK_STATE` bleibt per `tools:node="remove"` entfernt, die CI prüft die Permissions per Gate (§15.1) *(ersetzt die ursprüngliche Zero-Network-Fassung dieses Anhangs)*
- Kein `MANAGE_EXTERNAL_STORAGE`; Exporte nur über SAF/Share-Sheet
- Keine Zahlung, keine IBAN, kein Zahlungsdienst (Kautionsbuch ist privat)
- Fremde QR-Codes werden nur angezeigt, nie ausgeführt

## Entscheidungen v1.2 (26.12.2026, Fouaad-Freigabe)

- **Zwei PDF-Wege nebeneinander:** Strukturelles Editieren mit Textlayer über `syncfusion_flutter_pdf` (§10.7) für Platzieren/Seiten-Operationen; Raster-Weg (pdfx + `image`) bleibt für Redaction und Komprimieren, weil nur Pixel-Ersatz ehrlich schwärzt. Die Community License für Syncfusion beantragt Fouaad vor dem Store-Release (Auflagen §4.3).
- **OCR verworfen:** `google_mlkit_text_recognition` scheidet trotz gebündeltem Modell aus (Google-Analytics des SDKs, INTERNET-Merger-Risiko) — §4.3. Zähler werden weiter manuell mit Foto erfasst.
- **DOCX = Textebene:** Bearbeiten über `word/document.xml` (`xml` + `archive`), mit ehrlichen Grenzen (§10.8) statt simuliertem Voll-Editor.
- **Vorlagen als lokale Daten:** Designs sind Code/Assets im Repo, Formular → editierbarer Text → PDF; Formulardaten in `template_documents` für späteres Weiterbearbeiten (§10.10).

## Persistenz

- Drift/SQLite, Schema-Version 4 (v1.3: `custom_reminders` — §6.4; v1.2 brachte `saved_signatures`, `template_documents`, `notice_period_unit`, `repair_cost_cents`). Medien sind **Dateien** im
  App-Verzeichnis (`media/`, Thumbnails `media/thumbs/`); die DB speichert
  nur relative Pfade + SHA-256.
- Geldbeträge sind Integer-Cent (keine Floats).
- **Fremdschlüssel:** Drift erzeugt aus `.references()` nur die typisierte
  Referenz-API, **keine** SQL-FK-Constraints. Alle Tabellen mit
  Eltern-Kind-Beziehung deklarieren ihre FKs deshalb zusätzlich über
  `customConstraints` (ON DELETE CASCADE / SET NULL); `PRAGMA
  foreign_keys = ON` wird in `beforeOpen` gesetzt. Der DB-Test prüft
  Kaskaden real.
- **Kartonnummern** werden nie wiederverwendet: je Umzug ein persistenter
  Zähler in `app_settings` (`box_counter_<moveId>`), Maximum der
  vorhandenen Kartons als Untergrenze.
- Volltextsuche: FTS5 (`unicode61 remove_diacritics 2`), explizite
  Indexpflege in den Schreibpfaden, LIKE-Fallback, falls FTS5 fehlt.
- Keine DB-Verschlüsselung at rest in v1 (bewusste Entscheidung, s. u.).

## Sicherheit

- **Hashkette:** chain_hash = SHA-256(prev_hash ‖ kanonisches JSON) über
  alle Protokollinhalte inkl. Foto-Hashes. Macht Änderungen erkennbar,
  verhindert sie nicht. Zeitstempel stammen von der Geräteuhr und sind
  nicht fälschungssicher; Signaturen sind einfache elektronische
  Signaturen, keine qualifizierte Signatur nach eIDAS.
- **Backup (.utvault):** AES-256-GCM; Schlüssel per PBKDF2-HMAC-SHA256
  (210.000 Iterationen, 16-Byte-Salt, 12-Byte-Nonce); Header ist AAD und
  enthält u. a. schema_version, app_version, created_at, payload_sha256.
  Argon2id wurde nicht verwendet, weil PBKDF2-HMAC-SHA256 mit den
  eingesetzten, geprüften Dart-Bibliotheken ohne native Abhängigkeiten
  verfügbar ist; die Iterationszahl liegt über der OWASP-Empfehlung für
  PBKDF2-HMAC-SHA256. Restore validiert Passwort, Schema-Version und
  Hashes **vor** jedem Überschreiben und arbeitet über ein
  Staging-Verzeichnis mit Sicherungskopie des Bestands.
- **Kein Passwort-Reset:** Passwort verloren = Backup verloren (wird in
  der UI ausdrücklich bestätigt).

## PDF-Werkzeuge (Raster-Entscheidung)

Schwärzen (Redaction, §10.4) und Komprimieren (§10.5) arbeiten auf
gerenderten Seiten-Bitmaps (pdfx, 120–200 dpi). Zusammenführen und
Signatur einbetten laufen dagegen strukturell über
`syncfusion_flutter_pdf` mit erhaltenem Textlayer (§10.5/§10.7) —
die ursprüngliche Fassung dieses Abschnitts, die alle vier Wege als
Raster-Weg beschrieb, ist damit ersetzt. Für die Raster-Wege gilt:

- **Echte Schwärzung:** Bereiche werden als Pixel ersetzt; das Ergebnis
  hat keinen Textlayer — geschwärzte Inhalte sind nicht wiederherstellbar.
- **Preis:** Ergebnis-PDFs sind Bild-PDFs: nicht durchsuchbar, keine
  Textauswahl, Metadaten des Originals entfallen. Die UI sagt das offen,
  Originale werden nie überschrieben.

## OCR-Entscheidung

v1 enthält **keine automatische OCR**: Ein Offline-OCR-Modell würde die
App deutlich vergrößern; ein Modell-Download widerspräche dem
Offline-Versprechen. Stattdessen gibt es je Dokument ein manuell
gepflegtes OCR-/Inhaltsfeld, das die FTS5-Suche mitindexiert. Automatische
Offline-OCR ist als spätere Version mit gebündeltem Modell vorgesehen.

*Ergänzung (26.12.2026): Als konkrete Offline-Route wurde Tesseract
mit gebündelten Sprachdaten (deu/eng/ara) als eigenes Folgepaket
angenommen; `google_mlkit_text_recognition` bleibt verworfen
(„Entscheidungen v1.2" oben). Gebaut ist OCR damit noch nicht.*

## Schrift

Die App-Oberfläche nutzt die Systemschrift (Roboto auf Android).
Für die PDF-Ausgabe werden dagegen seit v1.5.1 Schriften gebündelt
(§10.13): Noto Sans mit echten Gewichten und DejaVu (Serif/Mono/
Sans-Fallback) liegen als OFL-/DejaVu-lizenzierte TTFs in
`assets/fonts/` (ca. 8,3 MB) und werden in alle `pdf`-Paket-Erzeuger
eingebettet — die frühere Fassung dieses Abschnitts („keine Fonts
gebündelt, `assets/fonts/` leer") ist damit ersetzt.

## Lokalisierung

Deutsch ist die einzige Sprache in v1. Die ARB-Infrastruktur
(`lib/l10n/app_de.arb`, `flutter gen-l10n`) liegt bereit; ein Teil der
UI-Texte ist derzeit noch direkt im Code auf Deutsch hinterlegt und wird
schrittweise in die ARB-Datei überführt.

*Ergänzung: „Deutsch ist die einzige Sprache" beschreibt den
Auslieferungsstand bis v1.5.1, nicht den Endzustand — eine eigene
Lokalisierungsphase (ARB, ca. 24 Sprachen mit zweisprachiger
Begriffshilfe) ist als späteres Paket entschieden, aber noch nicht
gebaut.*
