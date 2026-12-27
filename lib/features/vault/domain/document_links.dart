/// Vertrags-Stammbaum (Paket 3): reine Domain-Logik für die
/// Verknüpfungen zwischen Tresor-Dokumenten (`document_links`).
///
/// Eine Verknüpfung ist gerichtet: Dokument A verweist mit einer
/// Relation (Nachtrag, Kündigung, Rechnung, sonstiger Bezug) auf
/// Dokument B. Selbstverweise und Zyklen sind fachlich sinnlos und
/// werden abgelehnt; beim Traversieren schützt zusätzlich eine
/// Besucht-Menge vor Endlosschleifen, falls Altbestände doch einen
/// Zyklus enthalten sollten.
library;

/// Erlaubte Relationen (Spalte `document_links.relation`).
const String documentLinkRelationSupplement = 'supplement';
const String documentLinkRelationCancellation = 'cancellation';
const String documentLinkRelationInvoice = 'invoice';
const String documentLinkRelationRelated = 'related';

const List<String> documentLinkRelations = [
  documentLinkRelationSupplement,
  documentLinkRelationCancellation,
  documentLinkRelationInvoice,
  documentLinkRelationRelated,
];

/// Deutsche Anzeige einer Relation.
String documentLinkRelationLabel(String relation) => switch (relation) {
      documentLinkRelationSupplement => 'Nachtrag / Ergänzung',
      documentLinkRelationCancellation => 'Kündigung',
      documentLinkRelationInvoice => 'Rechnung',
      documentLinkRelationRelated => 'Sonstiger Bezug',
      _ => relation,
    };

/// Minimaler Blick auf eine Verknüpfung für die reine Logik (die
/// DAO-Schicht übergibt ihre Zeilen über [DocumentLinkEdge.of]).
class DocumentLinkEdge {
  const DocumentLinkEdge({
    required this.id,
    required this.fromDocumentId,
    required this.toDocumentId,
    required this.relation,
    this.label = '',
  });

  final String id;
  final String fromDocumentId;
  final String toDocumentId;
  final String relation;
  final String label;
}

/// Prüft, ob die neue Kante [fromDocumentId] → [toDocumentId] zulässig
/// ist. Gibt `null` zurück, wenn sie angelegt werden darf, sonst eine
/// deutsche, nutzerverständliche Ablehnungs-Begründung:
/// - Selbstverweis,
/// - unbekannte Relation,
/// - exakte Dublette (gleiche Richtung + Relation),
/// - Zyklus: existiert bereits ein Pfad von [toDocumentId] zurück nach
///   [fromDocumentId], würde die neue Kante einen Kreis schließen.
String? documentLinkRejection({
  required String fromDocumentId,
  required String toDocumentId,
  required String relation,
  required List<DocumentLinkEdge> existing,
}) {
  if (fromDocumentId == toDocumentId) {
    return 'Ein Dokument kann nicht auf sich selbst verweisen.';
  }
  if (!documentLinkRelations.contains(relation)) {
    return 'Unbekannte Verknüpfungs-Art.';
  }
  for (final edge in existing) {
    if (edge.fromDocumentId == fromDocumentId &&
        edge.toDocumentId == toDocumentId &&
        edge.relation == relation) {
      return 'Diese Verknüpfung gibt es bereits.';
    }
  }
  if (reachableDocumentIds(toDocumentId, existing)
      .contains(fromDocumentId)) {
    return 'Diese Verknüpfung würde einen Kreis im Vertrags-Stammbaum '
        'erzeugen und wird deshalb abgelehnt.';
  }
  return null;
}

/// Alle von [startId] aus über ausgehende Kanten erreichbaren
/// Dokument-IDs (ohne [startId] selbst). Zyklus-sicher: jede ID wird
/// höchstens einmal besucht.
Set<String> reachableDocumentIds(
  String startId,
  List<DocumentLinkEdge> edges,
) {
  final outgoing = <String, List<String>>{};
  for (final edge in edges) {
    outgoing.putIfAbsent(edge.fromDocumentId, () => []).add(edge.toDocumentId);
  }
  final visited = <String>{startId};
  final queue = <String>[startId];
  while (queue.isNotEmpty) {
    final current = queue.removeAt(0);
    for (final next in outgoing[current] ?? const <String>[]) {
      if (visited.add(next)) queue.add(next);
    }
  }
  visited.remove(startId);
  return visited;
}

/// Gruppierte Sicht auf die direkten Nachbarn eines Dokuments:
/// [outgoing] = „verweist auf", [incoming] = „wird verwiesen von".
class DocumentLinkGroups {
  const DocumentLinkGroups({required this.outgoing, required this.incoming});

  final List<DocumentLinkEdge> outgoing;
  final List<DocumentLinkEdge> incoming;

  bool get isEmpty => outgoing.isEmpty && incoming.isEmpty;
}

/// Gruppiert alle Kanten, die [documentId] berühren, in die beiden
/// Richtungen des Stammbaums. Fremde Kanten werden ignoriert; die
/// Reihenfolge der Eingabe bleibt innerhalb der Gruppen erhalten.
DocumentLinkGroups groupDocumentLinks(
  String documentId,
  List<DocumentLinkEdge> edges,
) {
  return DocumentLinkGroups(
    outgoing: [
      for (final edge in edges)
        if (edge.fromDocumentId == documentId) edge,
    ],
    incoming: [
      for (final edge in edges)
        if (edge.toDocumentId == documentId) edge,
    ],
  );
}
