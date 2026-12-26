# Google Play – Einreichung Schritt für Schritt (UmzugTresor v1)

Diese Anleitung führt durch die Play Console. Alle Angaben sind vor jeder
Einreichung gegen den tatsächlichen Build zu prüfen (Berechtigungen im
finalen APK/AAB entscheiden, nicht diese Datei).

## 0. Voraussetzungen

- [ ] Google-Play-Entwicklerkonto (25 $ einmalig), Identität verifiziert
- [ ] Upload-Keystore erstellt und sicher verwahrt (siehe README, Abschnitt „Keystore & Secrets“)
- [ ] Play App Signing aktiviert (Standard bei neuen Apps)
- [ ] Signiertes AAB aus dem Tag-Build (`v*`) der GitHub-Actions-Pipeline
- [ ] Datenschutzerklärung online (z. B. GitHub Pages aus `docs/privacy-policy.html`)

## 1. App anlegen

Play Console → „App erstellen“:
- Name: `UmzugTresor: Offline Umzug`
- Standardsprache: Deutsch (Deutschland)
- App oder Spiel: App · Kostenlos
- Erklärungen zu Entwicklerprogramm-Richtlinien bestätigen

## 2. Store-Eintrag

Texte aus `fastlane/metadata/android/de-DE/` übernehmen:
- Titel (max. 30 Zeichen): `UmzugTresor: Offline Umzug`
- Kurzbeschreibung (max. 80 Zeichen) und vollständige Beschreibung aus den Dateien
- Screenshots: echte App mit erkennbaren Beispieldaten (keine echten
  Personendaten), Reihenfolge: Dashboard, Übergabe, Zählerstand, Karton/QR,
  Fristen, Backup
- Feature-Grafik: ohne kleingedruckten Text
- Kategorie: Tools / Produktivität · Tags nach Console-Vorgabe

## 3. Datensicherheit (Data Safety)

Grundsatz: Die App überträgt keine Nutzerdaten vom Gerät. „Erhoben“ heißt
bei Google „vom Gerät übertragen“ — lokale Speicherung ist keine Erhebung.
Die einzige Netzfunktion ist die Update-Prüfung (Abruf einer statischen
Versionsdatei, ohne Nutzerdaten; siehe Datenschutzerklärung Abschnitt 1) —
sie ändert an den Antworten unten nichts.

| Frage | Antwort |
|---|---|
| Werden Nutzerdaten erhoben oder weitergegeben? | **Nein** |
| Datenarten (Standort, Kontakte, Fotos, …) | Keine erhoben |
| Werden Daten für Werbung/Tracking genutzt? | Nein |
| Konto erforderlich? | Nein |
| Können Nutzer Daten löschen lassen? | Entfällt serverseitig; lokal: App-Daten löschen / Deinstallation |
| Werbung in der App? | Nein |
| In-App-Käufe? | Nein |

## 4. App-Zugriff, Zielgruppe, Inhalte

- **App-Zugriff:** „Alle Funktionen sind ohne Login nutzbar“ (kein Konto,
  keine Testzugangsdaten nötig)
- **Zielgruppe:** Erwachsene (18+), keine Ausrichtung auf Kinder
- **Inhaltsbewertung:** Fragebogen ausfüllen; die App enthält keine
  Gewalt-, Glücksspiel- oder nutzergenerierten Online-Inhalte → niedrigste
  Stufen zu erwarten
- **Nachrichten-App / Regierungs-App / Finanzfunktionen:** jeweils Nein
  (das Kautions-/Mietbuch ist eine private Aufzeichnung, kein Zahlungsdienst)

## 5. Berechtigungs-Deklarationen

| Permission | Begründung |
|---|---|
| CAMERA | QR-Codes scannen, Protokollfotos aufnehmen |
| POST_NOTIFICATIONS | Lokale Fristenerinnerungen |
| RECEIVE_BOOT_COMPLETED | Erinnerungen nach Neustart neu planen |
| VIBRATE | Benachrichtigungen |
| INTERNET | Nur Update-Prüfung: Abruf einer kleinen statischen Versionsdatei; keine Datenübertragung vom Gerät, kein Tracking (seit App-Version 1.3.0) |

Nicht vorhanden (per CI-Gate als Allowlist geprüft): ACCESS_NETWORK_STATE,
MANAGE_EXTERNAL_STORAGE, REQUEST_INSTALL_PACKAGES. Keine sensiblen
Permissions → keine zusätzlichen Deklarationsformulare zu erwarten.

## 6. Geschlossener Test (neue Entwicklerkonten)

Google verlangt für neue persönliche Entwicklerkonten vor der
Produktionsfreigabe einen geschlossenen Test:

- [ ] Mindestens **12 Tester** rekrutieren (Freunde, Familie, Community)
- [ ] Geschlossenen Test-Track mit dem AAB befüllen
- [ ] Tester per E-Mail-Liste einladen, Opt-in-Link teilen
- [ ] **14 Tage** Testdauer einplanen (nicht erst am Ende anfangen)
- [ ] Feedback-Kanal festlegen (E-Mail genügt)
- [ ] Im Test: echte Übergabe + echten Umzug mit Testern durchspielen,
      nicht nur installieren lassen
- [ ] Aktuellen Stand der Vorgabe in der Play Console prüfen (Google
      ändert Schwellen gelegentlich)

## 7. Release

- [ ] Interner Test → geschlossener Test (s. o.) → Produktion
- [ ] Gestaffelter Rollout: 20 % → 50 % → 100 %, dazwischen Bewertungen
      und Absturzberichte in der Play Console beobachten (aggregiert,
      ohne SDK in der App)
- [ ] Kein „Rollback“ möglich: Fehler werden mit neuer Version (höherer
      versionCode) behoben — deshalb gestaffelt ausrollen
- [ ] Changelog aus `fastlane/metadata/android/de-DE/changelogs/default.txt`
