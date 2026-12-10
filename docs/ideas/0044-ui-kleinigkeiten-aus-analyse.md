# 0044: UI-Kleinigkeiten aus der Analyse (Befunde mit Priorität niedrig)

Status: Umgesetzt · Value: 3 · Stand: 2026-12-10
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

Runner, 2026-12-10.

**Geändert:** `index.html`
- **B3 Kicker:** Der Verlauf im Kopf setzt höher an (`.1` oben → `.5` bei 32 % → `.92` unten statt erst ab 30 %), dazu Kicker fett mit
  Textschatten. Am Handy (< 40rem) entfällt „· Steiermark“ (`span.kicker-land`), dann passt er in eine Zeile.
- **B5 Überschriften:** Alle 36 Kartentitel `<h4>` → `<h3 class="card-titel">`, gleiche Optik (1,05rem, 600, Textfarbe, keine Versalien).
  Die h4 der Legenden-Gruppen stehen jetzt unter dem h3 „Alles nah beieinander“ (0046), also ohne Lücke.
- **B8 Sidebar-Nummern:** Ein kleines JS liest die `.num` des Zielabschnitts und setzt `<span class="nav-nr">01</span>` vor den
  Eintrag (`aria-hidden`). So laufen Sidebar und Inhalt nie auseinander (Nummern haben sich mit 0046 gerade erst geändert).
  „Auf einen Blick“ und „Dabei?“ haben keine Nummer, also auch keine in der Sidebar.
- **B9:** `.meta` 0,875rem (14 px), `.credit` 0,75rem (12 px).
- **B10:** Betragsspalte der Kostenbalken 4,6rem statt 4rem und `white-space: nowrap`.
- **B13:** Sortierknöpfe im Routen-Tabellenkopf: Zelle ohne Padding, Knopf `display: block`, volle Breite, Padding im Knopf.
  Slideshow-Punkte 1,5rem = 24 × 24 px.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP), 1280 und 390 px:**
1. Kicker auf allen 9 Slideshow-Bildern lesbar (Mosaik der Kicker-Zeile bei 1280 px, vorher auf Fels/Wiese schwach). 390 px: 1 Zeile
   („NATIONALPARK GESÄUSE“). ✔
2. Überschriften-Gliederung der ganzen Seite: 68 Überschriften, **0 Sprünge**. Kartentitel 16,8 px/600 wie vorher. ✔
3. Sidebar: „01 Warum“, „02 Klettern“ … „10 Umkreis“. ✔
4. `.meta` 14 px, `.credit` 12 px. ✔
5. Alle 4 Beträge einzeilig (27 px hoch), Desktop und Handy. ✔
6. Sortierknopf 38 px in 39 px hoher Zelle (1 px Rand), Punkte 24 × 24 px. ✔
7. Screenshots Kopf 1280/390 px. ✔
