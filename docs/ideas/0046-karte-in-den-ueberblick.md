# 0046: Karte nach oben in den Überblick „Auf einen Blick“

Status: Umgesetzt · Value: 7 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (`#ueberblick`, `#karte`, Sidebar-Nav, Abschnittsnummern `.num`, CSS Karte/Überblick/Druck, ggf. JS Karte/Einklappen)
Konflikte: – (alle Page-Ideen berühren index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0042 (In Arbeit, Druck-CSS an denselben Stellen)

## Idee

Diktat (wörtlich): „die karte soll weiter nach oben wandern. es ist mmn eine schnelle übersicht über die region .. ggf sogar in den übersichts header anstelle des links zur karte“

- Heute: Die Gesäuse-Karte ist Abschnitt „10 · Karte“ ziemlich weit unten (B4 der UI/UX-Analyse). Der Überblick oben (Idee 0035)
  hat nur einen Link „Alles auf der Karte →“.
- Entscheidung der Hauptsitzung (2026-12-10), dem „ggf.“ des Nutzers folgend: Die Karte kommt **in den Überblick** an die Stelle
  des Links. Der eigene Abschnitt „Karte“ entfällt.

## Akzeptanzkriterien

1. Im Abschnitt `#ueberblick` steht **direkt unter den Kacheln** die Gesäuse-Karte, mit Filter-Leiste (Checkboxen, Alle an/aus,
   Idee 0031), Legende und Hinweisen (Offline-Hinweis, `file://`-Hinweis, `noscript`, Zeile „Nicht auf der Karte: …“).
   Der Link „Alles auf der Karte →“ entfällt.
2. Kurze Zwischenüberschrift über der Karte, z. B. `h3` „Alles nah beieinander“ (der bisherige Titel).
3. Die **Legende** („Alle Orte anzeigen“, `details`) ist im Überblick auf **allen Breiten standardmäßig zu**. So bleibt der
   Überblick kurz. Klick auf einen Legenden-Eintrag (0040) funktioniert weiter. Die Filter-Leiste bleibt immer sichtbar.
4. Der Anker `#karte` zeigt weiter auf die Karte (jetzt im Überblick). Alle Links auf `#karte` (Sidebar, Kacheln, „auf der
   Karte“-Sprünge aus 0040) funktionieren. Die Sidebar hat keinen eigenen Eintrag „Karte“ mehr, wenn „Auf einen Blick“ ihn
   abdeckt, oder er zeigt auf `#karte`. Entscheiden und in `## Umsetzung` begründen.
5. Der alte Abschnitt „10 · Karte“ ist weg. **Nummern neu:** „Im weiteren Umkreis“ wird „10“. Sidebar und alle Verweise auf
   Abschnittsnummern stimmen.
6. Die Umkreis-Karte bleibt in „Im weiteren Umkreis“, und ihre Filter-Leiste bleibt mit der oben synchron (0031).
7. Leaflet: Die Karte startet korrekt eingepasst, auch wenn sie jetzt weit oben ist (kein grauer Rand und kein falscher Ausschnitt
   nach Laden der Bilder bzw. bei Größenänderung). Mausrad zoomt erst nach Klick (wie 0021), damit man über den Überblick
   hinweg scrollen kann. Am Handy blockiert die Karte das Scrollen der Seite nicht.
8. Höhe der Karte im Überblick: wie bisher (30rem, am Handy 24rem) oder etwas niedriger, wenn der Überblick sonst zu lang wird.
   Bei 390 px reichen Kacheln und Karte zusammen höchstens bis etwa 2,5 Bildschirmhöhen.
9. Druck (0042): Die Karte im Überblick druckt wie vorher die Karten-Sektion, die Legende ist im Druck offen.
10. Selbsttest grün. Im headless Browser: Karte im Überblick sichtbar mit Kacheln, Checkbox „Klettern“ aus → Pins weg (auch Umkreis),
    Sidebar-Link „Karte“/`#karte` springt richtig. Screenshots 1280 und 390 px vom Überblick.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- Der Inhalt des Abschnitts `#karte` steht jetzt in `#ueberblick` direkt unter den 5 Kacheln: `<div id="karte" class="ueberblick-karte">`
  mit `h3` „Alles nah beieinander“, Offline-Hinweis (0034), Karte, Filter-Leiste (0031), Legende (`details.orte`), Zeile
  „Nicht auf der Karte …“, `file://`-Hinweis und `noscript`. Der Link „Alles auf der Karte →“ und der Abschnitt „10 · Karte“ sind weg.
- Legende im Überblick ohne `open`, also auf allen Breiten zu („Alle Orte anzeigen (39)“). Die Umkreis-Legende bleibt wie in 0036
  (Desktop offen, Handy zu).
- Nummern: „Im weiteren Umkreis“ ist jetzt **10** (vorher 11). Auf der Seite laufen 01–10 ohne Lücke. Andere Verweise auf
  Abschnittsnummern gibt es nicht (gesucht).
- **Sidebar, Entscheidung:** Der Eintrag „Karte“ ist **gestrichen**. „Auf einen Blick“ führt genau dorthin (die Karte füllt den
  Überblick), und die Sidebar markiert nur `main > section` als aktuell. Ein Eintrag auf ein `div` hätte nie `aria-current`
  bekommen. Der Anker `#karte` funktioniert weiter (Sprung landet bei 0 px), die Legenden-Knöpfe aus 0040 scrollen direkt zur Kartenbox.
- **Touch (Kriterium 7):** Auf Geräten mit `pointer: coarse` ist das Verschieben der Karte mit einem Finger zunächst aus. Dann scrollt
  ein Finger auf der Karte die Seite (Leaflet nimmt `touch-action: none` nur bei aktivem Dragging). Ein Tipp in die Karte schaltet
  Verschieben ein, ein Tipp außerhalb wieder aus. Das entspricht dem Mausrad-Verhalten aus 0021 (Zoom erst nach Klick, unverändert).
  Gilt für beide Karten.
- Kartenhöhe unverändert (30rem, Handy 24rem). Druckregel für den alten Link `.blick-karte` entfernt.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. + 2. Karte mit Filter-Leiste, Legende und Hinweisen in `#ueberblick` unter 5 Kacheln, `h3` „Alles nah beieinander“. ✔
3. Legende zu (1280 und 390 px), Legenden-Knöpfe aus 0040 unverändert. Filter-Leiste sichtbar. ✔
4. `#karte` → Kartenbereich bei 0 px vom oberen Rand. Sidebar ohne „Karte“ (Begründung s. o.). ✔
5. Abschnitt weg, Nummern 01–10. ✔
6. Checkbox „Klettern“ im Überblick aus → 0 Kletter-Pins auf beiden Karten, beide Checkbox-Leisten synchron aus. ✔
7. 1280 px: Zoom 11,5, alle 39 Orte im Ausschnitt, auch nach `resize`. 390 px: Startansicht aus 0040 (Zoom 12,5). Mit
   Touch-Emulation: `pointer: coarse`, Dragging aus. Ohne Touch an. ✔
8. 390 px: Überblick (Kacheln + Karte + Leiste) 1 391 px = **1,65 Bildschirmhöhen** (≤ 2,5). 1280 px: 1 073 px. ✔
9. Druckmodus: Karte 480 px hoch mit 28 geladenen Kacheln, Legende offen, Filter-Leiste aus. PDF weiter 23 Seiten, Karte auf Seite 2. ✔
10. Screenshots 1280 und 390 px vom Überblick. ✔
