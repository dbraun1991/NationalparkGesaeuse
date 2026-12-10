# 0025: Seiten-Navigation als Sidebar

Status: Agent Ready · Value: 7 · Stand: 2026-12-10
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

(trägt der Runner ein)
