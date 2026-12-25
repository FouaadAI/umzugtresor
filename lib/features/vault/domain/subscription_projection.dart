/// Abo-Hochrechnung (Spezifikation Anhang C7): Monatsbelastung =
/// Betrag / Zyklusmonate (monthly 1, quarterly 3, yearly 12), Jahreswert =
/// Monatsbelastung × 12. Intern Cent-genau; die Monatsbelastung wird auf
/// volle Cent gerundet (kaufmännisch), der Jahreswert aus der gerundeten
/// Monatsbelastung gebildet, damit Anzeige und Summe konsistent sind.
library;

/// Zyklusdauer in Monaten; wirft bei unbekanntem Zyklus.
int cycleMonths(String billingCycle) {
  switch (billingCycle) {
    case 'monthly':
      return 1;
    case 'quarterly':
      return 3;
    case 'yearly':
      return 12;
    default:
      throw ArgumentError.value(
          billingCycle, 'billingCycle', 'Unbekannter Abrechnungszyklus');
  }
}

/// Monatsbelastung in Cent (gerundet auf volle Cent).
int monthlyCostCents({required int amountCents, required String billingCycle}) {
  final months = cycleMonths(billingCycle);
  if (months == 1) return amountCents;
  // Kaufmännisches Runden ohne double-Artefakte: (a + m/2) ~/ m für positive
  // Beträge; negative Beträge symmetrisch behandeln.
  final sign = amountCents < 0 ? -1 : 1;
  final abs = amountCents.abs();
  final rounded = (abs * 2 + months) ~/ (months * 2);
  return sign * rounded;
}

/// Jahreskosten in Cent, aus der gerundeten Monatsbelastung abgeleitet.
int yearlyCostCents({required int amountCents, required String billingCycle}) {
  return monthlyCostCents(amountCents: amountCents, billingCycle: billingCycle) *
      12;
}

/// Deutsche Bezeichnung des Zyklus.
String billingCycleLabel(String billingCycle) {
  switch (billingCycle) {
    case 'monthly':
      return 'monatlich';
    case 'quarterly':
      return 'vierteljährlich';
    case 'yearly':
      return 'jährlich';
    default:
      return billingCycle;
  }
}
