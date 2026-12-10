# 0021: Karten weich verschiebbar und zoombar (Leaflet), Gruppen komplett ein-/ausblendbar

Status: Umgesetzt · Value: 7 · Stand: 2026-12-09
Quelle: Diktat 2026-12-10 (zweimal), [ADR 0005](../adrs/0005-interactive-map-leaflet.md)
Berührt: index.html (Karten-Abschnitte, CSS, JS), vendor/leaflet-1.9.4/ (neu), README.md (Aufbau)
Konflikte: Ideen 0008/0017/0018 („keine externe Bibliothek“) — gelöst: ADR 0005 erlaubt Leaflet als einzige Ausnahme.
Hängt ab von: Idee 0020 (bringt die zweite Karte, berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „bitte die karte soft draggable wie bei triathlonium sowie zoomanble, gruppen in gänze select/deselectable (bsw. klettern komplett ausblenden)“

- Vorbild: `~/code/devland/Triathlonium/src/map.js` (Leaflet 1.9.4, Trägheit beim Ziehen, maxBounds mit
  Viskosität 0.8, Mausrad-Zoom erst nach Klick in die Karte).
- Nachtrag, Diktat 2026-12-10 (wörtlich): „Gerne hasu symbol(e) für die base in der karte um diese besser vom rest abgrenzen zu können 8triathlonium)“
  Vorbild: Triathlonium zeigt den Wohnort als 🏠 (`divIcon`, Klasse `home-marker`, unter den anderen Pins, Name als Tooltip).
- Gruppen: Ein Klick blendet eine ganze Gruppe aus (z. B. alles Klettern), unabhängig von einzelnen Arten.

## Akzeptanzkriterien

1. Leaflet 1.9.4 liegt unter `vendor/leaflet-1.9.4/` (JS, CSS, Lizenz) und wird lokal eingebunden (ADR 0005).
   Quelle der Dateien und Prüfsumme in der Umsetzung notieren.
2. **Alle Karten** der Page (Gesäuse-Karte und die Umkreis-Karte aus Idee 0020) nutzen Leaflet:
   - weich verschiebbar (Trägheit), zoombar per +/–-Buttons und Pinch; Mausrad zoomt erst nach Klick in die Karte
     und hört beim Verlassen wieder auf (wie Triathlonium);
   - `maxBounds` + Viskosität, sinnvoller Min/Max-Zoom; Startansicht zeigt alle Pins (fitBounds);
   - OSM-Attribution sichtbar.
3. Pins behalten Farben nach Art und Nummern wie bisher (Leaflet `divIcon`), feste Pixelgröße beim Zoomen;
   Klick/Tap auf einen Pin zeigt Name und Art (Popup oder Tooltip).
4. **Base mit Haus-Symbol:** Standort-/Unterkunfts-Pins (Art „Standort/Unterkunft“, z. B. Admont, Gstatterboden,
   Johnsbach) zeigen ein **Haus-Symbol** (🏠 wie Triathlonium, oder ein inline-SVG-Haus, falls Emoji je nach System
   schlecht aussieht) statt eines nummerierten Farbpunkts; klar unterscheidbar von allen anderen Pins, auch am Handy.
   Name als Tooltip/Popup; in Legende/Liste ebenfalls mit Haus-Symbol. Base-Pins liegen **unter** den anderen Pins
   (zIndexOffset), damit sie nichts verdecken, und bleiben bei jedem Filter sichtbar. Gilt auf beiden Karten.
5. **Gruppen komplett ein-/ausblendbar:** je Gruppe (Klettern · Klettersteig · Wandern · Anderes) ein Schalter,
   der **alle** Pins der Gruppe auf der Karte und in Liste/Legende ein- oder ausblendet. Gibt es zusätzlich
   Schalter für einzelne Arten, gilt: Gruppe aus = alle Arten aus; Gruppe an = vorherige Art-Auswahl wieder da.
   Dazu ein Schalter „Alle an“. Standort/Unterkunft bleibt sichtbar. Der Filter wirkt auf beide Karten gleich.
6. Die Startansicht passt sich nicht bei jedem Filterklick neu an (Zoom und Ausschnitt bleiben stehen).
7. Ohne Netz/ohne Kacheln: Pins und Legende bleiben sichtbar (grauer Hintergrund ist ok), Hinweis aus Idee 0015
   bei `file://` bleibt.
8. Funktioniert am Handy (360 px): Karte scrollt die Seite nicht ungewollt, Ein-Finger-Wischen über der Karte
   darf die Seite scrollen, wenn Leaflet das unterstützt (sonst wie Triathlonium).
9. Selbsttest grün; im headless Browser geprüft: Ziehen, Zoomen, Gruppe „Klettern“ aus → keine Kletter-Pins, Base-Häuser weiter sichtbar.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- **Leaflet 1.9.4** liegt in `vendor/leaflet-1.9.4/`: `leaflet.js`, `leaflet.css`, `images/`, `LICENSE` (BSD-2).
  - **Quelle:** npm-Registry, `https://registry.npmjs.org/leaflet/-/leaflet-1.9.4.tgz`.
  - **Tarball-Prüfsummen:** integrity `sha512-nxS1ynzJOmOlHp+iL3FyWqK89GtNL8U8rvlMOsQdTTssxZwCXh8N2NB3GDQOL+YR3XnWyZAxwQixURb+FA74PA==` und sha1 `23fae724e282fa25745aff82ca4d394748db7d8d`. Beide sind nachgerechnet und stimmen mit der Registry-Angabe überein.
  - **sha256 der kopierten Dateien:**
    - `leaflet.js` `db49d009c841f5ca34a888c96511ae936fd9f5533e90d8b2c4d57596f4e5641a`
    - `leaflet.css` `a7837102824184820dfa198d1ebcd109ff6d0ff9a2672a074b9a1b4d147d04c6`
  - Eingebunden per `<link>` im Kopf und per `<script>` vor dem Seiten-Skript (Kommentar „ADR 0005“).
- **`index.html`**
  - **Beide Karten mit Leaflet** (Gesäuse und Umkreis), ein gemeinsamer Code mit den Datenlisten `ORTE_GESAEUSE`/`ORTE_UMKREIS`. Der alte Kachel-Code ist ersetzt, die verwaisten CSS-Regeln (`.pin`, `img.tile`, `.osm-attr`, `.gruppen-umkreis`) sind entfernt.
    - Wie Triathlonium:
      - Ziehen mit Trägheit;
      - +/–-Buttons und Pinch;
      - das Mausrad zoomt erst nach einem Klick in die Karte und hört beim Verlassen wieder auf;
      - `maxBounds` (Pins + Rand) mit Viskosität 0.8;
      - `zoomSnap` 0.25.
    - Zoom: Gesäuse 9–16, Umkreis 6–13.
    - Startansicht per `fitBounds` auf alle Pins. Sie wird nach dem Laden und bei Größenänderung (Handy drehen) neu eingepasst, solange niemand die Karte berührt hat.
    - Attribution unten rechts (Leaflet-Standard + „© OpenStreetMap-Mitwirkende“).
  - **Pins** als `divIcon` mit Farbe nach Art und Nummer, feste Pixelgröße. Klick/Tap öffnet ein Popup mit Name und Art.
  - **Base:** Standorte als inline-SVG-Haus (dunkel mit grünem Rand; kein Emoji, damit es überall gleich aussieht), `zIndexOffset −1000`, immer sichtbar, Popup mit Name. In der Legende ebenfalls Haus, ohne Nummer; die Nummern zählen nur die Ziele.
  - **Gruppen:** Schalter Klettern · Klettersteig · Wandern · Anderes · **Alle an** über beiden Karten.
    - Ein gemeinsamer Zustand: ein Klick bei einer Karte schaltet beide Karten und beide Legenden, die Schalter bleiben synchron.
    - Der Ausschnitt bleibt beim Filtern stehen. Einzelne Art-Schalter gibt es nicht, deshalb entfällt deren Merk-Logik.
  - **file://:** Hinweis aus Idee 0015 bleibt. Ohne Kacheln liegen Pins und Legende auf grauem Hintergrund.
- **`README.md`**, Aufbau: `index.html`, `start.sh`, `vendor/leaflet-1.9.4/`, `docs/recherche/` ergänzt.
- **Selbsttest:** grün.
- **Geprüft in headless Chrome** (eigener Server auf Port 8799, danach beendet):
  - Leaflet 1.9.4 geladen.
  - Start: Gesäuse 36 Pins + 3 Häuser, Umkreis 14 + 1 Haus; 24/24 Kacheln.
  - Ziehen verschiebt die Mitte.
  - Mausrad ohne Klick: kein Zoom; nach Klick: Zoom.
  - Zoom-Button in Echtzeit (DevTools) 11,5 → 12,5; Umkreis hinaus auf 7,25.
  - „Klettern“ aus: 0/0 Kletter-Pins, Häuser 3/1 weiter sichtbar, Ausschnitt unverändert, Legende ausgeblendet.
  - Umkreis-Schalter „Wandern“ wirkt auch auf die Gesäuse-Karte; „Alle an“ stellt alles wieder her.
  - Popups für Pin und Haus.
  - file://: 2 Karten, 54 Marker, 65 Legenden-Einträge, Hinweis sichtbar.
  - 360 px: kein horizontales Scrollen, alle Pins im Startausschnitt (Zoom 10,25 bzw. 7).
  - Screenshots für Desktop und Handy angesehen.
- ⚠️ **Kriterium 8:**
  - Ein-Finger-Wischen über der Karte verschiebt die Karte und nicht die Seite. Leaflet 1.9 bietet dafür keine eingebaute Option (Verhalten wie Triathlonium).
  - Am Handy ist die Karte deshalb nur 24 rem hoch, daneben bleibt Platz zum Scrollen.
- ⚠️ In headless Chrome mit virtueller Zeit reagierte der Zoom-Button nicht. In Echtzeit funktioniert er, das lag also am Testaufbau.
