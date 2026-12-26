/// Abo-Hochrechnung (Spezifikation Anhang C7): Die Monatsbelastung wird
/// aus der Jahresbelastung abgeleitet (Jahreswert / 12, kaufmännisch auf
/// volle Cent gerundet), der Jahreswert ist Betrag × Zahlungen pro Jahr
/// (wöchentlich 52, monatlich 12, vierteljährlich 4, halbjährlich 2,
/// jährlich 1). Intern Cent-genau, damit Anzeige und Summe konsistent
/// sind.
library;

/// Zyklusdauer in Monaten; wirft bei unbekanntem Zyklus und bei
/// 'weekly' (kein ganzzahliger Monatswert — dafür [paymentsPerYear]
/// verwenden).
int cycleMonths(String billingCycle) {
  switch (billingCycle) {
    case 'monthly':
      return 1;
    case 'quarterly':
      return 3;
    case 'halfyearly':
      return 6;
    case 'yearly':
      return 12;
    default:
      throw ArgumentError.value(
          billingCycle, 'billingCycle', 'Unbekannter Abrechnungszyklus');
  }
}

/// Zahlungen pro Jahr je Zyklus; wirft bei unbekanntem Zyklus.
int paymentsPerYear(String billingCycle) {
  switch (billingCycle) {
    case 'weekly':
      return 52;
    case 'monthly':
      return 12;
    case 'quarterly':
      return 4;
    case 'halfyearly':
      return 2;
    case 'yearly':
      return 1;
    default:
      throw ArgumentError.value(
          billingCycle, 'billingCycle', 'Unbekannter Abrechnungszyklus');
  }
}

/// Jahreskosten in Cent: Betrag × Zahlungen pro Jahr (exakt).
int yearlyCostCents({required int amountCents, required String billingCycle}) {
  return amountCents * paymentsPerYear(billingCycle);
}

/// Monatsbelastung in Cent: Jahreswert / 12, kaufmännisch auf volle
/// Cent gerundet (ohne double-Artefakte: (a + m/2) ~/ m für positive
/// Beträge; negative Beträge symmetrisch).
int monthlyCostCents({required int amountCents, required String billingCycle}) {
  final yearly = yearlyCostCents(
      amountCents: amountCents, billingCycle: billingCycle);
  final sign = yearly < 0 ? -1 : 1;
  final abs = yearly.abs();
  final rounded = (abs * 2 + 12) ~/ (12 * 2);
  return sign * rounded;
}

/// Deutsche Bezeichnung des Zyklus.
String billingCycleLabel(String billingCycle) {
  switch (billingCycle) {
    case 'weekly':
      return 'wöchentlich';
    case 'monthly':
      return 'monatlich';
    case 'quarterly':
      return 'vierteljährlich';
    case 'halfyearly':
      return 'halbjährlich';
    case 'yearly':
      return 'jährlich';
    default:
      return billingCycle;
  }
}
