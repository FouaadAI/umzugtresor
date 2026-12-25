/// Rechtliches & Hinweise: Haftungshinweise zur Übergabe, zu Fristen,
/// zur Schwärzung und zum Datenschutz — in der App lesbar, ohne Netz.
library;

import 'package:flutter/material.dart';

import '../../../core/pdf/pdf_common.dart';

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  Widget _section(BuildContext context, String title, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(text),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rechtliches & Hinweise')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section(
            context,
            'Übergabeprotokoll und Unterschriften',
            '$legalDisclaimerLong\n\n'
                'Kurzform (auf jeder Protokoll-PDF): $legalDisclaimerHandover',
          ),
          _section(
            context,
            'Hashkette',
            'Jedes unterschriebene Protokoll enthält eine SHA-256-Hashkette. '
                'Sie macht nachträgliche Änderungen an den erfassten Daten '
                'erkennbar (Prüfung in der App möglich). Sie verhindert '
                'Änderungen nicht und ersetzt keine notariellen oder '
                'behördlichen Verfahren.',
          ),
          _section(
            context,
            'Fristen in Checkliste, Dokumenten und Abos',
            'Alle Fristen (z. B. Ummeldung beim Bürgeramt, Kündigungsfristen, '
                'Nachsendeauftrag) sind unverbindliche Orientierungswerte. '
                'Gesetzliche Fristen können je nach Ort, Vertrag und '
                'Einzelfall abweichen — örtlich und im Vertrag prüfen. '
                'Die App bietet keine Rechtsberatung.',
          ),
          _section(
            context,
            'Kaution und Miete',
            'Das Kautions- und Mietbuch ist eine rein private, lokale '
                'Aufzeichnung. Es findet keine Zahlung über die App statt, '
                'es wird keine IBAN benötigt und kein Zahlungsdienst '
                'eingebunden.',
          ),
          _section(
            context,
            'PDF-Schwärzung',
            'Die Schwärzung arbeitet auf Rasterbasis: Die Seite wird als '
                'Bild gerendert, die gewählten Bereiche werden als Pixel '
                'geschwärzt, und das Ergebnis ist ein neues PDF ohne '
                'Textlayer. Der geschwärzte Inhalt ist im Ergebnis nicht '
                'enthalten. Das Original bleibt unverändert auf dem Gerät — '
                'prüfe vor dem Weitergeben immer das Ergebnis und gib nie '
                'versehentlich das Original weiter.',
          ),
          _section(
            context,
            'Versicherungsinventar und Schätzwerte',
            'Die im Inventar erfassten Werte sind Schätzwerte des Nutzers. '
                'Sie sind keine Bewertung und keine Zusage einer '
                'Versicherung.',
          ),
          _section(
            context,
            'Datenschutz',
            'UmzugTresor erhebt keine Daten, betreibt keine Server, bindet '
                'keine Drittanbieter-SDKs ein und hat keine Berechtigung für '
                'Internet oder Netzwerkstatus. Alle Daten bleiben lokal auf '
                'dem Gerät. Exporte erfolgen nur, wenn du sie aktiv über den '
                'Systemdialog speicherst oder teilst. Die vollständige '
                'Datenschutzerklärung liegt dem Projekt unter '
                'docs/privacy-policy.html bei.',
          ),
          _section(
            context,
            'Backup und Passwort',
            'Backups sind mit AES-256-GCM verschlüsselt; der Schlüssel wird '
                'per PBKDF2 (210.000 Iterationen) aus deinem Passwort '
                'abgeleitet. Es gibt keine Passwort-Wiederherstellung: '
                'Passwort verloren = Backup verloren.',
          ),
          _section(
            context,
            'Erinnerungen',
            'Erinnerungen werden lokal mit ungenauen Alarmen geplant '
                '(gegen 09:00 Uhr). Je nach Gerätehersteller und '
                'Akku-Optimierung können sie verspätet eintreffen. Für '
                'kritische Fristen zusätzlich einen eigenen Wecker stellen.',
          ),
        ],
      ),
    );
  }
}
