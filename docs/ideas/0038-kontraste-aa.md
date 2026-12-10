# 0038: Kontraste auf WCAG AA bringen (Tags, Links, Alpin)

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B11)
Berührt: index.html (CSS `:root`, `.tag`, `.tag.stark`, `.art-alpin`, Links)
Konflikte: –
Hängt ab von: –

## Idee

Unter 4,5:1: Tag „schwer“ 3,43, Tag „mittel“ 3,99, „Alpin“ in der Tabelle 3,97, Links Ennsblau auf Kalk 4,09 (Zahlen in docs/analyse/ui-ux.md).

Priorität laut Analyse: **mittel**, geschätzter Aufwand: klein. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Die Akzente dürfen sichtbar etwas dunkler werden. AA ist Pflicht (wie schon in 0027).

1. Alle Paare aus der Tabelle B11 in `docs/analyse/ui-ux.md` erreichen **mindestens 4,5:1**: Tag „schwer“ (`.tag.stark`, `.tag.mobil`),
   Tag „mittel“ bzw. Standard-`.tag`, Art „Alpin“ in alpinen Zeilen, Links auf `--kalk`, Chip „Alpin, mobile Sicherung“.
2. Umsetzung über eigene Variablen in `:root` für Text auf hellem Grund (z. B. `--warn-text`, `--enns-text`).
   Flächen, Pins und Balken behalten ihre Farbe, nur Textfarben werden dunkler.
3. Gleiche Prüfung für alle anderen `.tag`-Varianten (`regen` usw.) und `.chip`-Zustände (an/aus). Was darunter liegt, wird mit angepasst.
4. In `## Umsetzung` eine Tabelle: Element · alte und neue Farbe · Kontrast vorher/nachher (WCAG-Formel).
5. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (CSS)
- Neue Variablen in `:root`: `--enns-text: #17607a` und `--warn-text: #8f4a10` (die Vorschläge aus der Analyse) für Text auf hellem Grund.
  `--enns`/`--warn` bleiben für Flächen, Rahmen, Pins, Balken und Fokusringe.
- Auf die Text-Variablen umgestellt: Links (`a`), Standard-`.tag`, `.tag.stark`, `.tag.mobil`, `.art-mg`, `.art-alpin`,
  `.fakt b`, die Summaries `.klima-tabelle`/`.umrechnung`, Kachel-Titel `.blick-kachel b` (0035), Chip „Alpin“ (Text; gedrückt:
  Fläche und Rand `--warn-text`, weil Weiß auf `--warn` nur 4,34:1 hat).
- Unverändert, weil schon ≥ 4,5:1: `.tag.regen` (`--fels` auf #e3e7ea, 5,16), `.tag.leicht` (6,56), `.art-kg` (Wald), Links in
  dunklen Abschnitten (#8fd0e6), Chips „an“ (Weiß auf Wald 7,87).

| Element | Farbe alt → neu | Grund | Kontrast vorher → nachher |
|---|---|---|---|
| Tag „schwer“ `.tag.stark`, `.tag.mobil` | #b5651d → #8f4a10 | #f3e2d2 | 3,43 → **5,27** |
| Standard-`.tag` („mittel“) | #1f7a99 → #17607a | #d7ecf2 | 3,99 → **5,74** |
| Art „Alpin“ in alpinen Zeilen | #b5651d → #8f4a10 | #fbf4ec | 3,97 → **6,10** |
| Art „Mehrseillänge“ in alpinen Zeilen (falls dort) / normal | #1f7a99 → #17607a | #fbf4ec / Weiß | 4,48 / 4,88 → **6,44 / 7,02** |
| Links auf Kalk | #1f7a99 → #17607a | #ecebe6 | 4,09 → **5,88** |
| Links auf Weiß | #1f7a99 → #17607a | #fff | 4,88 → **7,02** |
| Chip „Alpin“ (aus) | #b5651d → #8f4a10 | #fff | 4,34 → **6,66** |
| Chip „Alpin“ (an), Weiß auf | #b5651d → #8f4a10 (Fläche) | – | 4,34 → **6,66** |
| Summaries, Kachel-Titel auf Kalk | #1f7a99 → #17607a | #ecebe6 | 4,09 → **5,88** |

**Selbsttest:** grün.

**Prüfung:** WCAG-Formel (Python) für die Tabelle, dazu ein Skript in Headless-Chrome, das für jedes sichtbare Textelement
(ohne Kopfbild und Karte) Textfarbe gegen den effektiven Hintergrund rechnet (AA: 4,5, große Schrift 3): **vorher 6 Paare darunter**
(Tag, Tag stark, Chip Alpin, Links, Summary, Kachel-Titel), **nachher 0** von 673 Textelementen. Screenshot der Routentabelle mit
alpinen Zeilen: Farben erkennbar gleich, nur dunkler.
