#!/usr/bin/env python3
"""Erzeugt die ARB-Dateien aus den Master-Tabellen in tool/l10n/.

Quellen:
  de.json          Schlüssel -> deutscher Text (Template/Referenz)
  meta.json        Schlüssel -> {desc, placeholders{name:{type,format}}}
  <code>.json      Schlüssel -> übersetzter Text je Zielsprache

Ziel: lib/l10n/app_<code>.arb (Deutsch inkl. @-Metadaten).
Prüft strikt: jede Zielsprache muss exakt die Schlüsselmenge von
de.json haben (keine fehlenden, keine zusätzlichen Schlüssel) und
keine leeren Werte enthalten.
"""
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
TOOL = ROOT / "tool" / "l10n"
OUT = ROOT / "lib" / "l10n"

LANGUAGES = [
    "de", "en", "ar", "bg", "el", "es", "fa", "fr", "hr", "it", "ka",
    "ku", "nl", "pl", "pt", "ro", "ru", "sr_Latn", "sq", "cs", "tr",
    "uk", "hu", "vi",
]


def load(name):
    p = TOOL / name
    if not p.exists():
        return {}
    return json.loads(p.read_text(encoding="utf-8"))


def load_merged(base_name, parts_glob):
    """Basis-Tabelle + Teil-Tabellen (parts/*.json) zusammenführen.

    Parallele Migrations-Batches schreiben je eine eigene Datei unter
    parts/ — doppelte Schlüssel über Dateien hinweg sind ein Fehler.
    """
    merged = load(base_name)
    origin = {k: base_name for k in merged}
    parts_dir = TOOL / "parts"
    if parts_dir.exists():
        for part in sorted(parts_dir.glob(parts_glob)):
            table = json.loads(part.read_text(encoding="utf-8"))
            for key, value in table.items():
                if key in merged:
                    raise SystemExit(
                        f"Doppelter Schlüssel {key!r}: {origin[key]} und "
                        f"parts/{part.name}"
                    )
                merged[key] = value
                origin[key] = f"parts/{part.name}"
    return merged


def load_language(code):
    """Übersetzungs-Tabelle einer Sprache: <code>.json plus optionale
    Teil-Tabellen trans/<code>_*.json (parallele Übersetzungs-Batches;
    doppelte Schlüssel sind ein Fehler)."""
    table = load(f"{code}.json")
    origin = {k: f"{code}.json" for k in table}
    trans_dir = TOOL / "trans"
    if trans_dir.exists():
        for part in sorted(trans_dir.glob(f"{code}_*.json")):
            part_table = json.loads(part.read_text(encoding="utf-8"))
            for key, value in part_table.items():
                if key in table:
                    raise SystemExit(
                        f"Doppelter Schlüssel {key!r} ({code}): "
                        f"{origin[key]} und trans/{part.name}"
                    )
                table[key] = value
                origin[key] = f"trans/{part.name}"
    return table


def main():
    de = load_merged("de.json", "de_*.json")
    meta = load_merged("meta.json", "meta_*.json")
    errors = []
    for code in LANGUAGES:
        table = de if code == "de" else load_language(code)
        if code != "de":
            missing = sorted(set(de) - set(table))
            extra = sorted(set(table) - set(de))
            empty = sorted(k for k, v in table.items() if not str(v).strip())
            if missing:
                errors.append(f"{code}: {len(missing)} fehlende Schlüssel: {missing[:8]}")
            if extra:
                errors.append(f"{code}: {len(extra)} zusätzliche Schlüssel: {extra[:8]}")
            if empty:
                errors.append(f"{code}: leere Werte: {empty[:8]}")
        arb = {"@@locale": code}
        for key in sorted(de):
            if key not in table:
                continue
            arb[key] = table[key]
            if code == "de":
                m = meta.get(key, {})
                entry = {}
                if m.get("desc"):
                    entry["description"] = m["desc"]
                if m.get("placeholders"):
                    entry["placeholders"] = m["placeholders"]
                if entry:
                    arb[f"@{key}"] = entry
        out = OUT / f"app_{code}.arb"
        out.write_text(
            json.dumps(arb, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
        print(f"app_{code}.arb: {len(table)} Schlüssel")
        if code == "sr_Latn":
            # gen-l10n verlangt eine Basis-ARB (sr) als Fallback, sobald
            # ein Skript-Code existiert. Serbisch wird ausschliesslich
            # lateinisch gepflegt — die Basisdatei spiegelt sr_Latn.
            base = dict(arb)
            base["@@locale"] = "sr"
            (OUT / "app_sr.arb").write_text(
                json.dumps(base, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )
            print(f"app_sr.arb: {len(table)} Schlüssel (Spiegel von sr_Latn)")
    if errors:
        print("\nFEHLER:")
        for e in errors:
            print(" -", e)
        sys.exit(1)
    print(f"\nOK: {len(de)} Schlüssel x {len(LANGUAGES)} Sprachen")


if __name__ == "__main__":
    main()
