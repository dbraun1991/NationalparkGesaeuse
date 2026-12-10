# 0048: Chips ganz klickbar, Text nicht markierbar

Status: Agent Ready · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (nur CSS: `.gruppe-cb`, `.chip`)
Konflikte: – (alle Page-Ideen berühren index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: –

## Idee

Diktat (wörtlich): „ich möchte dass die chips in gänze klickbar sind - der geschriebene text ist nicht wichtig und braucht nicht
markierbar sein - dies verhindert manchmal den toggle“

Betroffen sind alle Chip-artigen Schalter der Seite:

- Karten-Filter `.gruppen .gruppe-cb` (`<label>` mit Checkbox, 2× — Gesäuse-Karte und Umkreis-Karte),
- „Alle an“ / „Alle aus“ (`.gruppen .chip.alle`, 2×),
- Routen-Filter `.chips .chip` (Klettergarten / Mehrseillänge gebohrt / Alpin).

**Vermutete Ursache [Vorschlag]:** Bewegt sich die Maus beim Klick ein wenig, markiert der Browser den Text im Label/Knopf; ein Klick,
der als Textauswahl endet, löst bei einem `<label>` den Toggle der Checkbox nicht aus. Doppelklick markiert das Wort. Lösung:
Text in den Chips nicht markierbar machen (`user-select: none` samt `-webkit-`-Präfix), damit jeder Klick irgendwo auf dem Chip
schaltet.

## Akzeptanzkriterien

1. In allen oben genannten Chips lässt sich der Text **nicht markieren** (weder per Ziehen noch per Doppelklick);
   `user-select: none` + `-webkit-user-select: none` auf `.gruppe-cb` und `.chip`.
2. **Die ganze Fläche schaltet:** Klick auf Text, Farbpunkt, Rand/Innenabstand oder Checkbox toggelt jeweils genau einmal.
   Auch ein Klick mit kleiner Mausbewegung (Maus gedrückt, ein paar Pixel ziehen, loslassen) innerhalb des Chips toggelt.
   Prüfen im Browser (z. B. Headless-Chrome/Playwright: mousedown → mousemove 5 px → mouseup auf dem Text), vorher/nachher
   in `## Umsetzung` notieren.
3. Kein Doppel-Toggle (Klick auf die Checkbox selbst darf nicht zweimal schalten); beide Karten-Leisten bleiben synchron.
4. Optik, Fokus-Rahmen und Tastatur-Bedienung (Tab, Leertaste/Enter) unverändert. Der übrige Seitentext bleibt markierbar.
5. Kommentar im CSS mit `Idee 0048`. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

–
