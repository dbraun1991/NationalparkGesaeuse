# 0042: Druckansicht lesbar machen

Status: Umgesetzt · Value: 4 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B18)
Berührt: index.html (`@media print`)
Konflikte: –
Hängt ab von: –

## Idee

Ohne Hintergründe (Chrome-Standard) sind Kopf, `#anreise` und `#dabei` hell auf Weiß fast unlesbar; Überschriften bleiben allein am Seitenende; 19 Seiten.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: klein. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Das Kopfbild fällt im Druck weg. Titel, Datum und Fakten bleiben als dunkler Text.

1. `@media print`: Kopf, `#anreise` (`section.dunkel`) und `#dabei` drucken **dunklen Text auf Weiß**, auch ohne
   „Hintergrundgrafiken“. Keine weißen oder hellgrauen Texte mehr.
2. Kopfbild, Slideshow, Sidebar, Filter-Chips/Checkboxen und Klapp-Pfeile sind im Druck aus. Eingeklappte Abschnitte werden
   im Druck **aufgeklappt** gedruckt.
3. `break-after: avoid` für Überschriften, `break-inside: avoid` für Kacheln, Tabellenzeilen und Abbildungen.
4. Karten (Leaflet) drucken mit Kacheln, wenn geladen. Sonst bleibt die Legende als Liste lesbar.
5. Links im Fließtext und in den Quellen: URL im Druck nicht ausschreiben (die Seite ist sonst endlos), aber unterstrichen.
6. Selbsttest grün. Druck-PDF aus headless Chrome (ohne Hintergründe): kein heller Text auf Weiß (Stichprobe Kopf, Anreise, Schluss),
   keine Überschrift allein am Seitenende. Seitenzahl vorher/nachher in `## Umsetzung`.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (ein gesammelter `@media print`-Block am Ende des CSS; die kleinen Druckregeln aus 0022/0025/0029/0033 bleiben)
- Dunkler Text auf Weiß: `body`, Kopf (Titel, Kicker, Text, Fakten), alle Abschnitte inkl. `section.dunkel` (`#anreise`) und
  `.frage` (`#dabei`), Nummern-Plaketten (`.num` mit Rand statt Fläche), Tabellenköpfe (dunkel mit Linie statt weiß auf `--nacht`).
- Aus im Druck: Kopfbild, Slideshow, Bildnachweis im Kopf (das Bild fehlt ja), Skip-Link, Sidebar, Filter-Chips, Checkbox-Leisten,
  Klapp-Pfeile, Slideshow-Steuerung, „Alles auf der Karte →“, Rücklink am Schluss, Tabellen-Zähler. Eingeklappte Abschnitte drucken
  offen (Regel aus 0022, hier noch einmal abgesichert). Alle `<details>` öffnet das `beforeprint` aus 0036.
- Umbrüche: `break-after: avoid` für h1–h4, Abschnittskopf `.klapp-kopf`/`.num` und `summary`. `break-inside: avoid` für Karten,
  Überblick-Kacheln, Tabellenzeilen, Abbildungen, Fakten, Quellen-Zeilen, Legendengruppen.
- Links: Textfarbe, unterstrichen, **keine** ausgeschriebenen URLs (`a[href]::after { content: none }`).
- Kostenbalken als `border-top` (Ränder drucken auch ohne Hintergründe).
- Karten: Leaflet-Kacheln sind `<img>` und drucken mit, wenn sie geladen sind. Die Legende ist im Druck offen (0036).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome:**
1. Skript im Druckmodus (`Emulation.setEmulatedMedia print`, Hintergrund überall als Weiß gerechnet): **vorher 34 helle Textarten auf
   Weiß** (Titel, Kicker, Nummern, Tabellenköpfe, ganz `#anreise` …), **nachher 0** von 780 Textelementen. ✔
2. Kopfbild, Slideshow, Sidebar, Chips/Checkboxen, Pfeile aus; Abschnitte offen. ✔
3. Umbruch-Regeln s. o. Druck-PDF (`printBackground: false`): keine Seite endet mit einem Abschnittskopf. Vorher endete
   Seite 12 mit „07 · Zum Vorbereiten“. ✔
4. Kacheln drucken mit, Legende lesbar. ✔
5. Keine URLs ausgeschrieben, Links unterstrichen. ✔
6. **Seitenzahl:** 23 → 23. Das Kopfbild fällt weg, dafür sind Quellen und Orte-Legenden im Druck jetzt aufgeklappte Listen (0036). ✔
   Stichprobe Seite 1 (Kopf, Überblick) und Seite 14 (Anreise) als Bild geprüft.
