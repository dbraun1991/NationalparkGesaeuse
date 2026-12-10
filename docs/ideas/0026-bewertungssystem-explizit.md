# 0026: Bewertungssystem ausdrücklich nennen (UIAA?)

Status: Umgesetzt · Value: 7 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (Abschnitte Klettern, Klettersteige, ggf. Wandern), docs/recherche/klettern.md
Konflikte: – (0025, 0027 berühren ebenfalls index.html → nacheinander)
Hängt ab von: Idee 0024 (Umzug zuerst; umsetzen in ~/code/devland/Ges-use)

## Idee

Diktat (wörtlich): „explicit state the grading system, is it UIAA?“

`docs/recherche/klettern.md` sagt: „Grade wie auf den Quellseiten (UIAA ohne römische Ziffern, z. B. „6+“)“.
Auf der Page steht das nirgends; die Tabellenspalte heißt nur „Grad (obl.)“.

## Akzeptanzkriterien

- **Prüfen statt annehmen:** Für jede Quelle in `klettern.md` nachsehen, welche Skala sie verwendet
  (UIAA, französisch, …). Ergebnis in `klettern.md` festhalten. Wo eine Quelle französisch bewertet,
  wird das kenntlich gemacht — nicht still umgerechnet.
- Auf der Page steht im Abschnitt Klettern sichtbar, welche Skala gilt, z. B. „Grade nach **UIAA**“,
  und der Spaltenkopf sagt es ebenfalls (z. B. „Grad UIAA (obl.)“). „obl.“ wird kurz erklärt
  (Tooltip oder Satz).
- **[Vorschlag]** Kleine Umrechnungshilfe UIAA ↔ französisch für den Bereich 5 bis 8+, mit Quelle
  (z. B. Tabelle des DAV/UIAA oder Wikipedia „Schwierigkeitsskala (Klettern)“); als ungefähr markiert.
- Klettersteige: Skala ausdrücklich nennen (z. B. A–E nach Schall/Hüsler), so wie die Quellen sie nennen.
  Wanderungen: falls Schwierigkeitsangaben (leicht/mittel/schwer) aus einer Quelle stammen, Quelle bzw.
  Bedeutung nennen; sonst als eigene Einteilung kennzeichnen.
- Nichts erfinden; Sortierung nach Grad funktioniert unverändert. Self-Test grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geprüft:** alle Quellseiten aus `klettern.md` (bergsteigen.com, oberoesterreich.at/upperaustria.com, strassnig.at,
steiermark.com) neu abgerufen. Keine nennt die Skala ausdrücklich; alle schreiben Ziffer + „+/−“ (UIAA, arabische Ziffern),
**keine** benutzt französische Grade → nichts war umzurechnen oder zu kennzeichnen. „obl.“ steht bei bergsteigen.com und
strassnig.at, erklärt wird es nirgends. Klettersteige: Buchstaben A–E; via-ferrata.de erklärt sie als Schall-Skala (A–F).
Wanderungen: leicht/mittel/schwer bzw. Moderate/Difficult aus steiermark.com und outdooractive, keine benannte Skala;
bergfex (Lettmair Au) antwortete mit HTTP 403.

**Geändert:**
- `docs/recherche/klettern.md`: Kopfzeile verweist auf neuen **Abschnitt 5 „Bewertungsskalen je Quelle“** (Tabelle Quelle →
  Angabe → Skala genannt? → „obl.“), Bedeutung von „obl.“ (als übliche Bedeutung gekennzeichnet), Umrechnung UIAA ↔
  französisch 5- bis 8+ aus der Wikipedia-Vergleichstafel, Befund zu Klettersteigen und Wanderungen.
- `index.html`, Klettern: Absatz „**Grade nach UIAA** …“ mit Erklärung von „obl.“; aufklappbare Umrechnungshilfe
  (`<details class="umrechnung">`, als „ungefähr“ markiert, Quelle Wikipedia); Spaltenkopf „Grad UIAA (obl.)“ mit
  `<abbr title>` als Tooltip. Klettersteige: Absatz zur Schall-Skala A–E (+ Quelle via-ferrata.de in „Quellen“).
  Wandern: Absatz, woher leicht/mittel/schwer stammen, „mehrtägig“ als eigene Einordnung gekennzeichnet.
- CSS: `.skala`, `.umrechnung` (setzt die Mindestbreiten von `table.routen` für die kleine Tabelle zurück).

**Selbsttest:** grün.

**Kriterien:**
- Skala je Quelle geprüft und in `klettern.md` festgehalten; keine französisch bewertete Quelle. ✔
- Page nennt die Skala sichtbar, Spaltenkopf „Grad UIAA (obl.)“, „obl.“ als Satz und Tooltip erklärt. ✔ (Headless-Chrome)
- Umrechnungshilfe 5 bis 8+, mit Quelle, als ungefähr markiert. ✔ — Lücken („5“, „6-“ haben in der Tafel keine eigene
  Zeile) als „–“ gezeigt statt geschätzt.
- Klettersteige: Skala genannt; Wanderungen: Herkunft genannt, eigene Einteilung gekennzeichnet. ✔
- Sortierung nach Grad: Headless-Klick auf „Grad UIAA“ sortiert wie vorher (4 (4-) … 4+ – 9+/10-). ✔
- Kein waagerechtes Scrollen bei 390 px mit offener Umrechnung (`scrollWidth` 390). ✔

**Nicht geprüft:** Tooltip per Hover in einem sichtbaren Browser; Lettmair-Au-Einstufung (bergfex 403).
