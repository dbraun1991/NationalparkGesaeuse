# 0026: Bewertungssystem ausdrücklich nennen (UIAA?)

Status: Agent Ready · Value: 7 · Stand: 2026-12-10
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

(trägt der Runner ein)
