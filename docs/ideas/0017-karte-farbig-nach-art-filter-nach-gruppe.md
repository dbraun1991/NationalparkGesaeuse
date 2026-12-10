# 0017: Karte: Orte farbig nach Art, ein-/ausblendbar nach Gruppe

Status: Umgesetzt · Value: 7 · Stand: 2026-12-09
Quelle: Diktat 2026-12-10
Berührt: index.html (Abschnitt „Karte“: Pin-Liste, Legende, CSS, JS)
Konflikte: –
Hängt ab von: Idee 0014, 0015, 0016 (alle berühren index.html; 0014 bringt neue Kletter-Pins)

## Idee

Diktat (wörtlich): „Die orte auf der karte gerne farbig nach art und selectable nach gruppe (klettern / wandern/ anderes)“

- Heute: 14 Pins in 4 Farben (standort, klettern, huette, ausflug). Klettersteige und Wanderungen fehlen auf der Karte.
- Neu: jede **Art** hat ihre eigene Farbe, und die **Gruppen** Klettern / Wandern / Anderes lassen sich einzeln
  ein- und ausblenden.

## Akzeptanzkriterien

1. **Arten und Gruppen** (Zuordnung von der Hauptsitzung festgelegt, vom Nutzer korrigierbar):

   | Gruppe | Arten |
   |---|---|
   | Klettern | Klettergarten · Mehrseillänge gebohrt · Alpin, mobile Sicherung (wie in Idee 0014) |
   | Wandern | Wanderung/Gipfel · Klettersteig · Hütte |
   | Anderes | Ausflug/Sehenswürdigkeit · Wasser/Baden · Bogenschießen · Einkehr |
   | (immer sichtbar) | Standort/Unterkunft — Orientierung, nicht abschaltbar |

   Die bestehenden Pins werden diesen Arten zugeordnet (z. B. „Hochtor 2.369 m“ → Wanderung/Gipfel,
   „Kaiserau (Bogenparcours)“ → Bogenschießen).
2. **Fehlende Orte ergänzen** aus `docs/recherche/`: Klettersteige und die Wanderungen (Ausgangspunkt oder Gipfel)
   aus `klettersteige-wandern.md`, Orte aus `attraktionen.md` und `bogenschiessen.md`, soweit sie im Kartenausschnitt liegen.
   Koordinaten mit Quelle (OpenStreetMap/Nominatim o. Ä.), nichts geschätzt; liegt ein Ort außerhalb, wird er nicht
   gezeigt oder der Ausschnitt maßvoll erweitert.
3. **Farben:** jede Art eine eigene Farbe; die Arten einer Gruppe in einer Farbfamilie (z. B. Klettern warm,
   Wandern grün, Anderes blau/violett), Standort deutlich anders. Pins mit Nummer bleiben lesbar (Kontrast),
   Farben passen zur Palette der Page.
4. **Auswahl nach Gruppe:** drei Schalter (Chips/Checkboxen) Klettern · Wandern · Anderes über oder unter der
   Karte, mehrere gleichzeitig wählbar, Start: alle an. Ausgeblendete Gruppen verschwinden auf der Karte **und**
   in der Liste/Legende darunter. Bedienbar mit Tastatur und am Handy.
5. **Legende** zeigt alle Arten mit Farbe, gruppiert nach Gruppe.
6. Keine externe Bibliothek, Vanilla-JS inline; Karte funktioniert weiter über `./start.sh` (Idee 0015).
7. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- Geändert: `index.html`, Abschnitt „Karte“ (CSS, HTML, JS):
  - **Arten und Gruppen** wie in der Tabelle der Kriterien:
    - Klettern: Klettergarten, Mehrseillänge gebohrt, Alpin
    - Wandern: Wanderung/Gipfel, Klettersteig, Hütte
    - Anderes: Ausflug, Wasser/Baden, Bogenschießen, Einkehr
    - Standort/Unterkunft ist immer sichtbar.
  - **Farben:**
    - Klettern warm: Orange, Ocker, Dunkelrot.
    - Wandern grün: Waldgrün, Oliv, Petrol.
    - Anderes blau/violett: Ennsblau, Blau, Violett, Magenta.
    - Standort schwarz mit gelbgrünem Rand, liegt über anderen Pins.
    - Alle Farben sind dunkel genug für weiße Nummern.
  - **Schalter** Klettern · Wandern · Anderes über der Karte: Buttons mit `aria-pressed`, also per Tastatur bedienbar; mehrere gleichzeitig möglich, Start alle an. Ausgeblendete Gruppen verschwinden auf der Karte und in der Legende.
  - **Legende:** vier Spalten nach Gruppe, je Art eine Farbe, darunter die nummerierten Orte. Die Nummern sind nach Art fortlaufend.
  - **Orte:** von 18 auf 39 Pins. Neu:
    - 5 Gipfel/Wanderungen: Tamischbachturm, Lugauer, Grabnerstein, Lettmair Au; Großer Buchstein jetzt als Gipfel
    - 5 Klettersteige: Wasserfallweg, Geosteig, Silberreith, Buchstein-Südwandband, Kaiserschild
    - 4 Hütten: Mödlinger Hütte, Buchsteinhaus, Ennstaler Hütte, Admonter Haus
    - Ausflüge: Stift, Pavillon, Erzberg
    - 5 Einkehr: Kölblwirt, Zum Donner, Stiftskeller, Grabnerhof, Grabneralm
  - **Koordinaten:** aus OpenStreetMap (Nominatim; Klettersteige über Overpass), nichts geschätzt.
    - Ausschnitt maßvoll erweitert (Nord 47,64, Ost 14,93), damit Grabnerstein, Admonter Haus und Erzberg hineinpassen.
    - Admont-Standort liegt jetzt am Bahnhof, damit er nicht auf dem Stift liegt.
  - **Nicht auf der Karte** (steht unter der Karte):
    - Laussa und Wolkerlmauer (außerhalb)
    - Rafting-Startplätze und Badestellen: keine Koordinaten in den Quellen; die Art „Wasser/Baden“ steht deshalb mit „kein Ort mit Koordinate“ in der Legende
    - Forstauers BrauHaus (in OSM nicht gefunden)
    - Haller Jagasteig (nicht gefunden)
- Nebenbei behoben: Der Tabellenfilter aus 0014 griff auf alle `.chip`-Elemente zu und hätte die neuen Gruppenschalter doppelt umgeschaltet. Er ist jetzt auf `.chips .chip` beschränkt.
- Selbsttest: **grün**.
- Geprüft über `start.sh` (Kopie, `xdg-open` durch einen Platzhalter ersetzt, Server danach beendet), in headless Chrome:
  - alle Gruppen an: 39 Pins / 39 Legenden-Einträge
  - ohne Klettern: 31/31
  - nur Standorte: 3/3
  - Klettern wieder an: 11/11
  - Routentabelle unberührt (11 sichtbar)
  - 24/24 Kacheln geladen, kein Pin außerhalb
  - Screenshot angesehen
- ⚠️ Offene Punkte:
  - Wo Orte in OSM fast zusammenfallen, überlappen sich Pins: Johnsbach mit Gasthof Zum Donner, Tunnel-Klettergarten mit den Silberreith-Steigen, Admont mit Stiftskeller.
  - Der Nationalpark-Pavillon sitzt auf dem Ortspunkt Gstatterboden; das Gebäude selbst ist in OSM nicht gefunden.
  - Am echten Handy nicht geprüft.
