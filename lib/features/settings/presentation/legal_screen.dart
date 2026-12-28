/// Rechtliches & Hinweise: Haftungshinweise zur Übergabe, zu Fristen,
/// zur Schwärzung und zum Datenschutz — in der App lesbar, ohne Netz.
library;

import 'package:flutter/material.dart';

import '../../../app/l10n_ext.dart';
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
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.legalTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section(
            context,
            l10n.legalHandoverTitle,
            // Die Disclaimer-Konstanten aus pdf_common.dart sind der
            // verbindliche PDF-Wortlaut (Dokumentinhalt) und werden
            // hier nur eingebettet.
            l10n.legalHandoverText(legalDisclaimerLong, legalDisclaimerHandover),
          ),
          _section(
            context,
            l10n.legalHashChainTitle,
            l10n.legalHashChainText,
          ),
          _section(
            context,
            l10n.legalDeadlinesTitle,
            l10n.legalDeadlinesText,
          ),
          _section(
            context,
            l10n.legalDepositRentTitle,
            l10n.legalDepositRentText,
          ),
          _section(
            context,
            l10n.legalRedactionTitle,
            l10n.legalRedactionText,
          ),
          _section(
            context,
            l10n.legalInventoryTitle,
            l10n.legalInventoryText,
          ),
          _section(
            context,
            l10n.legalPrivacyTitle,
            l10n.legalPrivacyText,
          ),
          _section(
            context,
            l10n.legalBackupTitle,
            l10n.legalBackupText,
          ),
          _section(
            context,
            l10n.legalRemindersTitle,
            l10n.legalRemindersText,
          ),
        ],
      ),
    );
  }
}
