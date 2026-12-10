# 0008: Pitch-Page „Eine Woche Gesäuse“

Status: Umgesetzt · Value: 9 · Stand: 2026-12-09
Quelle: Diktat 2026-12-09
Berührt: index.html (neu), ggf. Bilder/Karte im Projektordner, README.md (Abschnitt „Ansehen“)
Konflikte: –
Hängt ab von: Idee 0003, 0004, 0005, 0006, 0007, 0009, 0010, 0012, 0013

## Idee

Diktat (wörtlich): „die personen sind noch noch nicht gesetzt, dies dient um die idee überhaut den freunden pitchen zu können. Wir klettern aber alle in den graden 5/6 UIAA und teilweise 7-8 an "starkten tagen". es soll aber nicht nur ums klettern gehen. klettersteig und wandern sind auch gut. recherche, welche kletter7wanderführer es gibt, welche anderen attraktionen, was mach gesäuse so besonders ... alles einzelne aufgaben als pre recherche ... alles hinterher auf einer kleinen page ähnlich zum christmas market - aber nicht zu ähnlich.“

- Zweck: die Urlaubsidee Freunden schmackhaft machen. Teilnehmer stehen noch nicht fest.
- Grundlage: die Recherchen aus `docs/recherche/` (Ideen 0003–0007, 0009, 0010, 0012, 0013); Nova Rock (0002) nur für den Termin. Die Page erfindet nichts dazu.
- Vorbild in der Machart: `~/code/devland/ChristmasMarket` (eine statische `index.html`, alles inline,
  kein Build, Karte aus OpenStreetMap). Im Aussehen aber eigenständig.

Nachtrag, Diktat 2026-12-09 (wörtlich): „ich werde wahrscheinlich die einzige person auf dem festival sein. entsprechend ist der research nur für gesäude. die festival infos sind nicht notwendig“

## Akzeptanzkriterien

1. Eine statische `index.html` im Projektordner (HTML, CSS, JS inline, kein Build-Schritt), lokal
   im Browser lauffähig, auch am Handy gut lesbar (ab 360 px Breite, kein horizontales Scrollen).
2. **Eigener Look, nicht wie ChristmasMarket:** alpine Anmutung (z. B. Kalkstein-Grau, Waldgrün,
   Ennsblau statt Weihnachtsfarben), andere Schrift und anderer Seitenaufbau. Kein Kopieren von
   Layout oder CSS aus ChristmasMarket.
3. Inhalt, in dieser Reihenfolge [Vorschlag]:
   - Aufhänger: eine Woche Gesäuse, So 13.6. bis ca. 19./20.6.2027. Kein Festival-Inhalt ([ADR 0004](../adrs/0004-travel-reference-duisburg-gesaeuse-without-festival.md)).
   - „Warum das Gesäuse?“ (aus 0007).
   - Klettern: Gebiete und Shortlist UIAA 5–6, extra Ziele für „starke Tage“ 7–8 (aus 0004).
   - Klettersteige und Wandern (aus 0005).
   - Mehr als Berge: weitere Attraktionen, Bogenschießen, Schlechtwetter-Ideen (aus 0006, 0009).
   - Typisch hier: örtliche Besonderheiten und Essen (aus 0006).
   - Führer und Quellen zum Vorbereiten (aus 0003).
   - Anreise ab Duisburg mit dem Auto (VW Caddy, [ADR 0004](../adrs/0004-travel-reference-duisburg-gesaeuse-without-festival.md)): Etappen, Kosten pro Kopf (aus 0012), Standort-Vorschlag (aus 0007), Rückweg mit Zwischenstopp (aus 0013).
   - Gut zu wissen: Wetter in dieser Jahreszeit, Naturschutz-Regeln und Einschränkungen (aus 0010).
   - Karte mit Standort und den wichtigsten Zielen (OpenStreetMap, Attribution sichtbar).
   - Abschluss mit einer klaren Frage an die Freunde („Bist du dabei?“), ohne Anmeldeformular.
4. Quellen sind auf der Seite verlinkt (Fußnoten oder Quellenblock). Bilder nur mit Lizenzangabe.
5. Keine personenbezogenen Daten, keine Namen von Mitreisenden.
6. README.md bekommt einen Abschnitt „Ansehen“ (Datei im Browser öffnen bzw. `python3 -m http.server`).

## Offene Fragen

–  (Veröffentlichen/Teilen der Page ist eine eigene spätere Idee; das Projekt hat noch kein git.)

## Umsetzung

2026-12-09, Runner.

- Neu: `index.html` — statische Pitch-Page, HTML/CSS/JS inline, kein Build. Abschnitte in der Reihenfolge der Kriterien: Aufhänger (13.–20.6.2027), Warum, Klettern (Shortlist 5–6 + starke Tage), Klettersteige & Wandern, Mehr als Berge (inkl. Bogenschießen, Regentage), Typisch hier (Essen), Führer, Anreise ab Duisburg (Kosten pro Kopf, Standort-Vorschlag, Rückweg mit Übernachtung), Gut zu wissen (Wetter, Regeln), Karte, „Bist du dabei?“. Karte: OpenStreetMap-Kacheln Zoom 12, per Inline-JS gesetzt, 14 nummerierte Pins + Legende, Attribution sichtbar. 4 Fotos von Wikimedia Commons (hotlinked) mit Urheber + Lizenz.
- Geändert: `README.md` — neuer Abschnitt „Ansehen“ (Datei öffnen bzw. `python3 -m http.server`).
- Selbsttest (`test -s index.html && python3 … HTMLParser`): **grün**.
- Kriterien:
  1. Statische Datei, alles inline — geprüft. Mobil: headless Chrome mit 360-px-iframe, `scrollWidth == clientWidth`, kein Element ragt über den Rand (Karte ausgenommen, die ist `overflow:hidden`).
  2. Eigener Look: Kalkgrau/Waldgrün/Ennsblau, Serif-Text + Condensed-Sans-Überschriften, Vollbild-Foto als Kopf, Wegtafel-Nummern; CSS von ChristmasMarket nicht geöffnet/kopiert (nur die Machart „Karte aus OSM“ angesehen).
  3. Reihenfolge wie im [Vorschlag]; kein Festival-Inhalt sichtbar (ADR 0004; nur ein HTML-Kommentar nennt die ADR).
  4. Quellen pro Abschnitt verlinkt + Quellenblock im Footer mit Links auf `docs/recherche/`; Bildnachweise mit Lizenz.
  5. Keine Namen von Mitreisenden, keine personenbezogenen Daten.
  6. README „Ansehen“ ergänzt.
- Im Browser geprüft: nur headless Chrome (Screenshots mobil und Karte). Auf einem echten Handy nicht geprüft. Fotos und Kacheln brauchen Internet.
