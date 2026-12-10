# 0039: Routentabelle auf dem Handy: Grad sichtbar

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B14)
Berührt: index.html (`table.routen`, CSS)
Konflikte: –
Hängt ab von: –

## Idee

Bei 390 px ist „Grad“ halb abgeschnitten; die Spalte „Art“ wiederholt, was Chips und Zeilenfarbe zeigen.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: mittel. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Am Handy fällt die Spalte „Art“ weg, und die Name-Spalte klebt beim Wischen.

1. Unter 700 px Breite ist die Spalte **„Art“ ausgeblendet** (Kopf und Zellen). Die Art bleibt an Zeilenfarbe, Filter-Chips und dem Tag
   „mobile Sicherung“ erkennbar.
2. Die **Name-Spalte ist sticky** (`position: sticky; left: 0`, deckender Hintergrund passend zur Zeilenfarbe, leichter Schatten),
   damit beim Wischen nach rechts sichtbar bleibt, welche Route es ist.
3. Bei 390 px ist „Grad“ ohne Wischen **vollständig** sichtbar.
4. Sortieren, Filtern und die Mini-Balken (0023/0032) funktionieren weiter. Am Desktop ändert sich nichts.
5. Selbsttest grün. Screenshots 390 px (Start und nach rechts gewischt) und 1280 px.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (CSS, nur `#routen`, die anderen `table.routen` bleiben unberührt)
- `@media (max-width: 43.74rem)` (< 700 px): Spalte 2 „Art“ (Kopf und Zellen) `display: none`. Die Art bleibt an Zeilenfarbe,
  Filter-Chips und dem Tag „mobile Sicherung“ erkennbar.
- Name-Spalte `position: sticky; left: 0`, deckend weiß (alpine Zeilen #fbf4ec, Kopf `--nacht`), leichter Schatten nach rechts;
  der Kopf klebt weiter auch oben (`z-index` 2).
- `min-width` der Tabelle dort 40rem statt 50rem, weil eine Spalte fehlt.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. 390 px: Spalte „Art“ nicht sichtbar (Kopf und Zellen). ✔
2. Nach Wischen (`scrollLeft` 400) steht „Name“ weiter bei 1–177 px, alpine Zeilen mit ihrer Farbe. ✔
3. 390 px: „Grad“ bei 177–317 px, Box 353 px breit, also ohne Wischen vollständig. ✔
4. Sortieren nach Grad (absteigend) funktioniert, Filter-Chips zählen richtig (11 → 7 bei „Mehrseillänge“ aus, 25 mit „Alpin“).
   1280 px: Spaltenpositionen genau wie vorher (Name 1–177, Art 177–302, Grad 302–443 …). ✔
5. Screenshots 390 px (Start, gewischt, sortiert) und 1280 px. ✔
