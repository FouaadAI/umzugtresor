# UmzugTresor

Offline-first Android-App (Flutter/Dart) für Übergabeprotokolle,
Umzugsorganisation und einen lokalen Dokumenten-Tresor. Kein Backend,
kein Konto, keine Werbung, kein Tracking. Die einzige
Netzwerk-Berechtigung (`INTERNET`) dient **ausschließlich der
Update-Prüfung** — alle Funktionen laufen vollständig auf dem Gerät.

Module: **Übergabe** (Protokoll mit Hashkette + Unterschriften,
Foto-Beweisregister, Einzug/Auszug-Vergleich mit Kautionsabrechnung,
Wohnungsgeberbestätigung) ·
**Umzug** (Kartons mit QR-Etiketten inkl. Inhalts-Klartext, Checkliste
mit Fristen, Kostenbuch) ·
**Tresor & Fristen** (Dokumente aller Dateitypen mit Viewer und
Editoren für PDF/Markdown/Text/DOCX-Texte/Bilder, Abos mit
Kündigungsfrist-Engine und — wie die Dokumente — frei einstellbaren
Erinnerungen, Notfallkarte, PDF-Werkzeuge mit echter
Raster-Schwärzung, PDF Pro mit Textlayer-Erhalt und PDF Studio
(Text visuell ersetzen, Bereiche abdecken, Objekte entfernen,
PDFs neu erstellen), gespeicherte Signaturen mit freier Platzierung) ·
**Vorlagen** (Dokumentvorlagen mit Design-Auswahl, CV-Builder mit
vier Lebenslauf-Designs). Verbindliche Spezifikation inkl.
Architektur-Übersicht: `docs/SPEC.md` (Anhang D).

## Voraussetzungen

- Flutter 3.35.x (CI pinnt 3.35.1), Dart ≥ 3.9
- Android SDK mit API 36, Java 17
- Für lokale Release-Builds: ein Upload-Keystore (s. u.)

## Entwicklung

```bash
flutter pub get
flutter analyze
flutter test
flutter run                 # Debug-Build auf Gerät/Emulator
```

Hinweis: Das **Release**-Manifest enthält `INTERNET` — ausschließlich
für die Update-Prüfung (der UpdateChecker in `lib/core/update/` lädt
eine kleine Versionsdatei; die App hängt nie vom Netz ab und sendet
keine Daten). `ACCESS_NETWORK_STATE` wird per `tools:node="remove"`
entfernt. Die CI prüft das finale Release-APK mit
`aapt2 dump permissions` gegen eine Allowlist und lässt den Build
fehlschlagen, wenn `INTERNET` fehlt oder eine unerwartete Permission
(z. B. `MANAGE_EXTERNAL_STORAGE`) auftaucht.

## Release bauen (lokal)

```bash
# android/key.properties anlegen (Vorlage: android/key.properties.example,
# Datei ist gitignored) — oder die ENV-Variablen wie in der CI setzen:
export KEYSTORE_FILE=/pfad/upload-keystore.jks
export KEYSTORE_PASSWORD=... KEY_ALIAS=upload KEY_PASSWORD=...
export APP_VERSION_NAME=1.0.0 APP_VERSION_CODE=1

flutter build apk --release        # signierte APK
flutter build appbundle --release  # signierte AAB für Google Play
```

## Release bauen (CI)

`.github/workflows/android_release.yml`:

- Push auf `main` / Pull Request: `pub get`, `analyze`, `test`,
  Debug-Build.
- Tag `v*` (z. B. `git tag v1.0.0 && git push origin v1.0.0`):
  zusätzlich signierte APK + AAB, Permission-Gate, GitHub Release mit
  beiden Artefakten.
- versionName kommt aus dem Tag (`v1.2.3` → `1.2.3`), versionCode aus
  der (monoton steigenden) Run-Nummer des Workflows.
- Kein automatischer Play-Upload in v1 — die Einreichung ist ein
  manueller Schritt (`docs/PLAY_STORE_SUBMISSION.md`).

## Keystore & Secrets

### 1. Upload-Keystore erstellen (einmalig, lokal)

```bash
keytool -genkeypair -v \
  -keystore upload-keystore.jks \
  -keyalg RSA -keysize 4096 -validity 10000 \
  -alias upload
base64 -w0 upload-keystore.jks > keystore.b64
```

### 2. Sicher verwahren

- Keystore-Datei und Passwörter **offline** sichern (Passwortmanager +
  zweiter Ort). Niemals ins Repository committen (`*.jks`, `*.keystore`,
  `keystore.b64` und `android/key.properties` sind gitignored).
- **Play App Signing von Anfang an aktivieren:** Der Keystore ist dann
  nur der Upload-Schlüssel; ein Verlust ist über Google behebbar
  (aufwendig). Ohne Play App Signing beendet ein Keystore-Verlust die
  App-Identität endgültig.

### 3. GitHub Secrets anlegen

Repository → Settings → Secrets and variables → Actions:

| Secret | Inhalt |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | Inhalt von `keystore.b64` |
| `KEYSTORE_PASSWORD` | Keystore-Passwort |
| `KEY_ALIAS` | `upload` |
| `KEY_PASSWORD` | Schlüssel-Passwort |

### 4. Google Play

- AAB aus dem GitHub Release in der Play Console hochladen.
- Vollständige Checkliste (Data Safety „keine Daten erhoben“,
  Zielgruppe, Inhaltsbewertung, App-Zugriff „kein Login nötig“,
  12 Tester / 14 Tage geschlossener Test für neue Entwicklerkonten):
  `docs/PLAY_STORE_SUBMISSION.md`.
- Store-Texte: `fastlane/metadata/android/de-DE/`.
- Datenschutzerklärung: `docs/privacy-policy.html` — per GitHub Pages
  veröffentlichen und die URL in der Play Console eintragen.
  **GitHub Pages muss einmalig manuell aktiviert werden:** im Repository
  unter **Settings → Pages → Source: Branch `main`, Folder `/docs`**
  auswählen und speichern. Erst danach ist die Seite unter
  `https://fouaadai.github.io/umzugtresor/privacy-policy.html`
  erreichbar.

## Plattform-Grenzen (ehrlich)

- Zeitstempel stammen von der **Geräteuhr** und sind nicht
  fälschungssicher. Die Hashkette macht nachträgliche Änderungen
  **erkennbar**, verhindert sie aber nicht.
- Unterschriften sind einfache elektronische Signaturen, **keine**
  qualifizierte Signatur nach eIDAS. Keine Rechtsberatung.
- **Kein Live-Sync, keine Cloud:** Gerätewechsel nur per verschlüsseltem
  Backup. Passwort verloren = Backup verloren (kein Reset möglich).
- Die Datenbank ist in v1 **nicht** zusätzlich verschlüsselt (Schutz
  durch App-Sandbox + Gerätesperre); Backups dagegen schon
  (AES-256-GCM).
- Schwärzen und Komprimieren arbeiten auf **Bildseiten ohne
  Textlayer** (nicht durchsuchbar) — der Preis für echte Schwärzung.
  PDF Pro (Platzieren, Seiten verwalten) erhält den Textlayer dagegen
  strukturell; bestehenden Text inhaltlich ändern kann es nicht.
- **Keine automatische OCR** in v1 (kein Modell-Download — die App
  lädt außer der Versionsdatei der Update-Prüfung nichts nach);
  Dokumenten liegt ein manuelles Textfeld bei, das die Suche indexiert.
- Erinnerungen nutzen ungenaue Alarme (ca. 09:00 Uhr); Hersteller-
  Akkuoptimierungen können sie verzögern.
