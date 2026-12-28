#!/usr/bin/env python3
"""Baut assets/l10n/term_aid.json aus den gepflegten Tabellen.

Quellen (tool/l10n/term_aid/):
- de.json:   id → {category, term, explanation}   (deutsche Quelle)
- <code>.json: id → {translation, context}        (je Zielsprache)

Validierung (hart): Jede Sprache muss exakt die deutschen IDs abdecken,
keine leeren Werte. Die Ausgabe ist das Asset, das die App lokal lädt
(rein offline, Spezifikation §10.17/§10.20).
"""

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SRC = HERE / "term_aid"
OUT = ROOT / "assets" / "l10n" / "term_aid.json"

LANGS = [
    "en", "ar", "bg", "el", "es", "fa", "fr", "hr", "it", "ka", "ku",
    "nl", "pl", "pt", "ro", "ru", "sr_Latn", "sq", "cs", "tr", "uk",
    "hu", "vi",
]


def load(path):
    if not path.exists():
        return None
    return json.loads(path.read_text(encoding="utf-8"))


def main():
    de = load(SRC / "de.json")
    if not de:
        print("FEHLER: term_aid/de.json fehlt", file=sys.stderr)
        return 1
    errors = []
    tables = {}
    for code in LANGS:
        table = load(SRC / f"{code}.json")
        if table is None:
            errors.append(f"{code}: Datei fehlt")
            continue
        missing = [k for k in de if k not in table]
        extra = [k for k in table if k not in de]
        empty = [
            k
            for k, v in table.items()
            if not str(v.get("translation", "")).strip()
            or not str(v.get("context", "")).strip()
        ]
        if missing:
            errors.append(f"{code}: {len(missing)} fehlende IDs: {missing[:5]}")
        if extra:
            errors.append(f"{code}: {len(extra)} unbekannte IDs: {extra[:5]}")
        if empty:
            errors.append(f"{code}: leere Werte bei {empty[:5]}")
        tables[code] = table
    if errors:
        print("FEHLER:", file=sys.stderr)
        for e in errors:
            print(" -", e, file=sys.stderr)
        return 1

    terms = []
    for term_id, src in de.items():
        translations = {
            code: {
                "translation": tables[code][term_id]["translation"],
                "context": tables[code][term_id]["context"],
            }
            for code in LANGS
        }
        terms.append(
            {
                "id": term_id,
                "category": src["category"],
                "term": src["term"],
                "germanExplanation": src["explanation"],
                "translations": translations,
            }
        )
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(
        json.dumps({"version": 1, "terms": terms}, ensure_ascii=False, indent=1)
        + "\n",
        encoding="utf-8",
    )
    print(f"term_aid.json: {len(terms)} Begriffe × {len(LANGS)} Sprachen")
    return 0


if __name__ == "__main__":
    sys.exit(main())
