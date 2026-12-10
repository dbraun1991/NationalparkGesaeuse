# 0025: Seiten-Navigation als Sidebar

Status: Umgesetzt · Value: 7 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (`<nav class="top">`, CSS, JS)
Konflikte: – (0026, 0027 berühren ebenfalls index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0024 (Umzug zuerst; umsetzen in ~/code/devland/Ges-use)

## Idee

Diktat (wörtlich): „make the page navigation a sidebar“

Heute: waagerechte Leiste `<nav class="top">` unter dem Kopfbild mit 12 Abschnitts-Links.

## Akzeptanzkriterien

- Auf breiten Bildschirmen steht die Navigation als **Sidebar** neben dem Inhalt, bleibt beim Scrollen
  sichtbar (sticky), alle 12 Abschnitte, gleiche Reihenfolge und Texte wie heute.
- **[Vorschlag]** Der Abschnitt, in dem man gerade ist, ist in der Sidebar hervorgehoben (z. B. per
  IntersectionObserver), mit `aria-current`.
- Schmal (Handy): keine Sidebar, die den Inhalt quetscht. **[Vorschlag]** kompakte Leiste oben oder
  Menü-Knopf, der die Liste aufklappt; per Tastatur bedienbar, schließt nach Linkklick.
- Klick auf einen Link zu einem **eingeklappten** Abschnitt (Idee 0022) klappt ihn auf und springt hin,
  wie heute.
- Kopfbild, Karten (Leaflet) und die breite Tabelle bleiben nutzbar; Karten werden nach Layoutänderung
  korrekt eingepasst (`invalidateSize`), kein waagerechtes Scrollen der Seite.
- Druckansicht: Sidebar ausgeblendet.
- Self-Test grün; Optik passt zum bestehenden Stil (Farben, Schriften aus `:root`).

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- HTML: `<nav class="top">` → `<nav class="seitennav" id="seitennav">` mit Menü-Knopf (`.nav-knopf`, ohne JS `hidden`);
  Nav und `<main>` stehen in `<div class="seite">`. Links, Reihenfolge und Texte unverändert (12 Abschnitte).
- CSS: ab 64rem zweispaltiges Grid (`12.5rem | minmax(0, 1fr)`), Sidebar sticky, 100vh hoch, eigene Scrollleiste,
  Farben `--wald`/`--latsche` wie die alte Leiste. Darunter: sticky Leiste oben; mit JS ein Knopf „Abschnitte“,
  die Liste klappt **über** dem Inhalt auf (kein Verschieben der Seite); ohne JS die umbrechende Linkliste wie bisher.
  Aktueller Abschnitt: heller Hintergrund + Latschen-Rand + fett (weißer Text, Kontrast bleibt). Druck: Nav ausgeblendet.
- JS (neuer Block „Idee 0025“): `matchMedia('(min-width: 64rem)')` schaltet zwischen Sidebar und Menü; Menü schließt
  bei Linkklick, Klick daneben und Escape (Fokus zurück auf den Knopf); `aria-expanded`/`aria-controls` am Knopf.
  IntersectionObserver (Band 30–35 % von oben) setzt `aria-current="location"` am Link des aktuellen Abschnitts.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP, `python3 -m http.server 8768`):**
- Sidebar bei 1280 px: links neben dem Inhalt, `position: sticky`, nach Sprung zu #klettern oben bei 0 px; 12 Links, gleiche Texte. ✔
- Hervorhebung: nach Sprung zu #klettern ist „Klettern“ `aria-current`, beim Scrollen wechselt es (z. B. „Karte“). ✔
- 390 px: keine Sidebar, Leiste „Abschnitte“; Knopf öffnet die Liste (`aria-expanded=true`), Linkklick schließt sie,
  Escape schließt sie und setzt den Fokus auf den Knopf. ✔
- Link zum eingeklappten #umkreis klappt ihn auf (Desktop und Handy), wie mit Idee 0022. ✔ — Beobachtung: der Sprung
  landet headless etwas zu kurz; das passiert mit der Seite **vor** dieser Änderung genauso (verglichen), daher als
  Rohidee 0030 abgelegt, nicht hier geändert.
- Karten: Breite 1028 px in der Inhaltsspalte, Kacheln geladen; `invalidateSize` läuft über das bestehende `resize`. Kein
  waagerechtes Scrollen: `scrollWidth` = Fensterbreite (1265 + Scrollleiste bei 1280, 390 bei 390). Breite Tabelle scrollt
  weiter in ihrem eigenen Rahmen. ✔
- Druck: `@media print { nav.seitennav { display: none } }` — Druckvorschau selbst nicht geöffnet.

**Nicht geprüft:** echtes Wischen/Tastatur in einem sichtbaren Browser, Druckvorschau, Safari.
