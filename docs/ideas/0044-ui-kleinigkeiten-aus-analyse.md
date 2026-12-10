# 0044: UI-Kleinigkeiten aus der Analyse (Befunde mit Priorität niedrig)

Status: Agent Ready · Value: 3 · Stand: 2026-12-10
Quelle: Hauptsitzung, 2026-12-10, aus [docs/analyse/ui-ux.md](../analyse/ui-ux.md) (Idee 0028), Befunde B3, B5, B8, B9, B10, B13
Berührt: index.html (CSS `.kicker`, `.card h4`, `nav.seitennav`, `.meta`, `#anreise .kosten`, Sortierknöpfe, Slideshow-Punkte)
Konflikte: – (fast alle Page-Ideen berühren index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0043, 0036, 0039 (umgesetzt), 0046 (ändert Abschnittsnummern, wichtig für B8 Sidebar-Nummern)

## Idee

Die UI/UX-Analyse hat sieben Befunde mit Priorität **niedrig**. Sie bekommen keine eigenen Ideen, sondern laufen gesammelt hier.
B4 (Karte erst als Abschnitt 10) erledigt Idee 0046: Die Karte zieht in den Überblick.

## Akzeptanzkriterien

1. **B3 Kicker:** `.kicker` im Kopf ist auf allen Slideshow-Bildern lesbar (Verlauf höher ansetzen oder dezenter Textschatten),
   und am Handy (390 px) steht er in einer Zeile (kürzere Fassung erlaubt, z. B. ohne „· Steiermark“).
2. **B5 Überschriften:** keine Sprünge h2 → h4. Karten-Titel werden `h3` bei gleicher Optik, oder es gibt je Kartengruppe eine
   (ggf. visuell versteckte) `h3`. Prüfen: Überschriften-Gliederung der ganzen Seite ohne Lücke.
3. **B8 Sidebar-Nummern:** Jeder Sidebar-Eintrag zeigt klein die Abschnittsnummer („02“ …) wie im Inhalt.
4. **B9 Sekundärtext:** `.meta` mindestens 14 px (`.875rem`), `.credit` mindestens 12 px.
5. **B10 Kostenbalken:** Beträge in `#anreise .kosten` brechen nicht um („ca. 139 €“ in einer Zeile), Desktop und Handy.
6. **B13 Bedienziele:** Sortierknöpfe im Tabellenkopf füllen die Zellhöhe, Slideshow-Punkte mindestens 24 × 24 px.
   Sonst gilt WCAG 2.5.8 (24 px oder genug Abstand).
7. Selbsttest grün. Screenshots 1280 und 390 px vom Kopf, von der Sidebar und von `#anreise`.

## Offene Fragen

–

## Umsetzung

