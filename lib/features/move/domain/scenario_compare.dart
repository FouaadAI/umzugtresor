/// Kosten-Szenario-Vergleich (Paket 3): reine Berechnung, die die
/// Positionen zweier Szenarien über ihr Label gegenüberstellt.
/// Beträge sind Integer-Cent; Differenz = Szenario B − Szenario A.
library;

/// Eine Position eines Szenarios (nur Label + Betrag).
class ScenarioItemInput {
  const ScenarioItemInput({required this.label, required this.amountCents});

  final String label;
  final int amountCents;
}

/// Eine Zeile des Vergleichs.
class ScenarioCompareRow {
  const ScenarioCompareRow({
    required this.label,
    required this.amountACents,
    required this.amountBCents,
  });

  /// Anzeigelabel (Schreibweise aus dem Szenario, in dem die Position
  /// zuerst vorkommt — A vor B).
  final String label;

  /// Betrag in Szenario A bzw. B; null = Position fehlt dort.
  final int? amountACents;
  final int? amountBCents;

  bool get inBoth => amountACents != null && amountBCents != null;
  bool get onlyInA => amountACents != null && amountBCents == null;
  bool get onlyInB => amountACents == null && amountBCents != null;

  /// Differenz B − A; nur definiert, wenn die Position in beiden
  /// Szenarien vorkommt.
  int? get diffCents => inBoth ? amountBCents! - amountACents! : null;
}

/// Ergebnis des Vergleichs zweier Szenarien.
class ScenarioComparison {
  const ScenarioComparison({
    required this.rows,
    required this.totalACents,
    required this.totalBCents,
  });

  final List<ScenarioCompareRow> rows;
  final int totalACents;
  final int totalBCents;

  /// Gesamtdifferenz B − A über alle Positionen (fehlende Positionen
  /// zählen mit 0 auf ihrer Seite).
  int get totalDiffCents => totalBCents - totalACents;
}

String _matchKey(String label) => label.trim().toLowerCase();

/// Stellt [itemsA] und [itemsB] gegenüber. Matching über das getrimmte,
/// klein geschriebene Label; doppelte Labels innerhalb eines Szenarios
/// werden zu einer Position summiert. Reihenfolge: Positionen aus A in
/// ihrer Reihenfolge, danach nur-in-B-Positionen in ihrer Reihenfolge.
ScenarioComparison compareScenarios(
  List<ScenarioItemInput> itemsA,
  List<ScenarioItemInput> itemsB,
) {
  final order = <String>[];
  final labels = <String, String>{};
  final sumsA = <String, int>{};
  final sumsB = <String, int>{};

  void collect(List<ScenarioItemInput> items, Map<String, int> sums) {
    for (final item in items) {
      final key = _matchKey(item.label);
      if (key.isEmpty) continue;
      if (!labels.containsKey(key)) {
        labels[key] = item.label.trim();
        order.add(key);
      }
      sums[key] = (sums[key] ?? 0) + item.amountCents;
    }
  }

  collect(itemsA, sumsA);
  collect(itemsB, sumsB);

  return ScenarioComparison(
    rows: [
      for (final key in order)
        ScenarioCompareRow(
          label: labels[key]!,
          amountACents: sumsA[key],
          amountBCents: sumsB[key],
        ),
    ],
    totalACents: sumsA.values.fold(0, (s, v) => s + v),
    totalBCents: sumsB.values.fold(0, (s, v) => s + v),
  );
}
