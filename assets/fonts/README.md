# Fonts

Die App bündelt einbettbare TTF-Schriften als Assets und bettet sie in
alle PDFs ein, die mit dem `pdf`-Paket erzeugt werden (zentraler Dienst:
`lib/core/pdf/pdf_fonts.dart`, Spezifikation §10.13).

Warum eingebettet statt PDF-Standardschriften (WinAnsi): Die eingebauten
Standardschriften des `pdf`-Pakets decken nur WinAnsi ab — Zeichen wie
•, ✓ oder → wurden damit als Kästchen (fehlende Glyphe) gerendert.

## Familien

**Noto Sans** (Hauptfamilie) — echte Gewichte statt synthetischer
Fettung: Thin, Light, Light Italic, Regular, Italic, Medium, Bold,
Bold Italic. Quelle: Google Fonts (statische TTF-Instanzen).
Lizenz: SIL Open Font License 1.1, Text in `LICENSE-NotoSans-OFL.txt`.

**DejaVu Serif** — Regular, Bold, Italic, Bold Italic (Serif-Familie
für klassische Designs). **DejaVu Sans Mono** — Regular, Bold, Oblique,
Bold Oblique (Festbreite, z. B. Hash-Werte). **DejaVu Sans** — Regular
und Bold als Glyphen-Fallback: Einzelne Symbole (✓, →, ◆) fehlen in
Noto Sans und werden vom `pdf`-Paket per `fontFallback` aus DejaVu Sans
ergänzt. Quelle: offizielles DejaVu-Release 2.37. Lizenz: DejaVu-Lizenz
(frei, auf Basis der Bitstream-Vera-Lizenz), Text in
`LICENSE-DejaVu.txt`.

Gesamtgröße der Schrift-Assets: ca. 8,3 MB. Das ist bewusst in Kauf
genommen (Fouaad-Regel: nichts künstlich begrenzen, Qualität vor
Dateigröße) und in der SPEC §10.13 ehrlich ausgewiesen.

## Ehrliche Grenzen

- Dünne/mittlere Gewichte (Thin/Light/Medium) gibt es nur in Noto Sans;
  bei Serif/Mono werden sie auf Regular abgebildet, Fett bleibt echt.
- Arabische Glyphen sind in den Schriften enthalten, aber das
  `pdf`-Paket formt keine verbundene arabische Schrift (kein
  Text-Shaping, kein RTL-Lauf) — arabische PDF-Texte bleiben eine
  dokumentierte Grenze (§10.13).
