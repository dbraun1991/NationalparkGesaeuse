# 0048: Chips ganz klickbar, Text nicht markierbar

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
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

2026-12-10 (Runner)

**Änderung:** `index.html`, CSS direkt nach den `.chip`-Regeln (Idee 0014): neue Regel
`.gruppe-cb, .chip { -webkit-user-select: none; user-select: none; }` mit Kommentar `Idee 0048`. Gilt damit für beide
Karten-Filterleisten (8 Labels), die 4 „Alle an/aus“-Knöpfe und die 3 Routen-Filter. Sonst nichts geändert.

**Selbsttest:** grün (`index.html` nicht leer, HTMLParser ohne Fehler).

**Browser-Prüfung:** Headless-Chrome (google-chrome, per DevTools-Protokoll, echte Maus-Events), Seite über lokalen
Server; „vorher“ = dieselbe Seite mit eingespieltem `user-select: text !important` auf `.gruppe-cb, .chip`.
Umkreis-Abschnitt dafür aufgeklappt (sonst ist die zweite Leiste `hidden`).

| Fall | vorher | nachher |
|---|---|---|
| Label (Leiste 1 und 2): Klick auf Text | schaltet | schaltet |
| Label: mousedown → 5 px ziehen → mouseup **auf dem Text** | **schaltet nicht**, 1 Zeichen markiert | schaltet, nichts markiert |
| Label: Klick / Ziehen auf Farbpunkt, Innenabstand rechts, oberer Rand, Checkbox | schaltet | schaltet |
| Routen-Chips, „Alle an/aus“: Ziehen auf dem Text | schaltet, Text bleibt markiert | schaltet, nichts markiert |
| Doppelklick auf Label / Routen-Chip / „Alle“ | markiert „Klettern“ / „Klettergarten“ / „Alle“ | markiert nichts |
| Doppelklick auf Fließtext (`p`) | markiert Wort | markiert Wort (unverändert) |

**Kriterien:**
1. `getComputedStyle` ergibt `none/none` für `user-select`/`-webkit-user-select` auf allen 15 Elementen (8 `.gruppe-cb`,
   7 `.chip`); weder Ziehen noch Doppelklick markiert (Tabelle). ✔
2. 16 Klicks auf Leiste 1 und 2 (Text, Text+5 px, Farbpunkt, Farbpunkt+5 px, Innenabstand, Rand, Checkbox, Checkbox+5 px)
   schalten jeweils genau einmal (Zustand wechselt bei jedem Klick); Routen-Chips: Text, Text+5 px, Innenabstand schalten. ✔
3. Kein Doppel-Toggle (Klick auf die Checkbox wechselt genau einmal); nach jedem Klick zeigen beide Leisten denselben
   Zustand (z. B. `0111|0111`). ✔
4. Nur `user-select` ergänzt — Optik, `:focus-visible`-Rahmen und Tastatur nicht berührt. Tastatur geprüft: Fokus auf
   erste Checkbox, Leertaste schaltet (beide Leisten synchron). Enter auf den Knöpfen nicht eigens geprüft (Button-Standard,
   unverändert). Fließtext bleibt markierbar (Doppelklick auf `p`). Optik nur per Code-Diff beurteilt, kein Screenshot-Vergleich. ✔
5. Kommentar `Idee 0048` im CSS, Selbsttest grün. ✔

Nicht geprüft: echte Touch-Geräte, Firefox/Safari (`-webkit-`-Präfix gesetzt).
