# 0020: Abschnitt „Im weiteren Umkreis“: bis Wien/Graz, höchste Berge der Bundesländer

Status: Umgesetzt · Value: 6 · Stand: 2026-12-09
Quelle: Diktat 2026-12-10
Berührt: docs/recherche/umkreis.md (neu), index.html (neuer Abschnitt, Inhaltsverzeichnis, ggf. Karte)
Konflikte: –
Hängt ab von: Idee 0019 (berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „Nch ein witeren abschnitt mit dingen im mittleren umkreis (wien / Graz und näher .. höchster berg des kantons und er kantone drum herum“

- Ein weiterer Abschnitt auf der Page: lohnende Ziele **im mittleren Umkreis** des Gesäuses — Wien und Graz
  als äußere Grenze, alles näher Gelegene ebenfalls.
- Österreich hat keine Kantone, sondern **Bundesländer**. Gemeint (Lesart der Hauptsitzung): der höchste Berg der
  **Steiermark** und der höchsten Berge der **angrenzenden Bundesländer** (Oberösterreich, Niederösterreich, Salzburg,
  Kärnten, Burgenland).

## Akzeptanzkriterien

1. Es gibt `docs/recherche/umkreis.md` (deutsch).
2. **Höchste Berge:** für die Steiermark und jedes angrenzende Bundesland: Name, Höhe, Lage (ggf. Grenzberg),
   Fahrzeit ab Johnsbach/Admont mit dem Auto, Normalweg (Schwierigkeit, Gletscher ja/nein, Dauer, Hütte),
   und eine ehrliche Einschätzung, ob er für die Gruppe in der Reisewoche Mitte Juni als 1–2-Tages-Ausflug machbar
   ist (Schneelage, Ausrüstung, Bergführer nötig?). Teilt sich ein Berg zwei Bundesländer, einmal aufführen.
3. **Weitere Ziele im Umkreis** (bis etwa Fahrzeit nach Wien bzw. Graz): 6–10 Ziele, gemischt — Sportklettergebiete
   außerhalb des Gesäuses, bekannte Klettersteige, Seen/Baden, Städte (Graz, Wien, Linz, Steyr o. Ä.), Naturziele
   (Schluchten, Höhlen). Je Ziel: was, Fahrzeit, warum lohnend, Zeitbedarf, Kosten ca., Gruppe
   (Klettern / Klettersteig / Wandern / Anderes) für die Karte.
4. **Page:** neuer Abschnitt „Im weiteren Umkreis“ (Titel darf der Runner besser formulieren) mit eigenem Anker im
   Inhaltsverzeichnis, nach den Gesäuse-Abschnitten. Höchste Berge als kompakte Liste/Tabelle (Name, Höhe, Fahrzeit,
   machbar ja/bedingt/nein), weitere Ziele als Karten oder Liste.
5. **Karte:** Die Gesäuse-Karte bleibt im Ausschnitt; für den Umkreis eine **zweite, kleinere Übersichtskarte**
   (niedrigerer Zoom, gleiche Technik und Farben/Gruppen-Logik), oder — falls zu aufwendig — eine Liste mit
   Links auf openstreetmap.org. Kein Kartenausschnitt, der die Gesäuse-Pins unlesbar macht.
6. Deutsch, jede Angabe mit Quelle (Link) und Abrufdatum, Unsicheres gekennzeichnet, nichts erfunden.
7. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- **Neu: `docs/recherche/umkreis.md`**
  - **Höchste Berge:** Steiermark und alle angrenzenden Bundesländer, je mit Höhe, Lage, Fahrzeit ab Johnsbach (OSRM), Normalweg, Gletscher ja/nein, Hütte und Einschätzung für Mitte Juni.
    - **Hoher Dachstein** (Steiermark + Oberösterreich, einmal aufgeführt): bedingt — Gletscher, nur mit Ausrüstung oder Bergführer.
    - **Schneeberg/Klosterwappen** (Niederösterreich): ja.
    - **Großglockner** (Kärnten): nein.
    - **Großvenediger** (Salzburg): nein.
    - **Geschriebenstein** (Burgenland): ja, aber weit.
  - **10 weitere Ziele**, gemischt, je mit Gruppe, Fahrzeit, Zeitbedarf, Kosten und Quelle: Wasserlochklamm, Lunzer See, Laussa, Steyr, Graz, Lurgrotte Semriach, Dachstein-Gletscher, Bärenschützklamm, Hohe Wand, Wien.
  - Alle Angaben verlinkt, Abruf 2026-12-10; Unsicheres mit ⚠️, eigene Einschätzungen als solche benannt.
- **Geändert: `index.html`**
  - Neuer Abschnitt **„11 · Im weiteren Umkreis“** (`#umkreis`, im Inhaltsverzeichnis als „Umkreis“) nach der Gesäuse-Karte.
  - Bergtabelle mit „Machbar?“ (ja/bedingt/nein) und 10 Ziel-Karten.
  - **Zweite Übersichtskarte** (OSM Zoom 8, gleiche Technik und Farben wie die Gesäuse-Karte, eigene Gruppenschalter und Legende) mit 15 Pins. Die Gesäuse-Karte ist unverändert.
- **Selbsttest:** grün.
- **Geprüft in headless Chrome** (eigener Testserver auf Port 8799, danach beendet):
  - 15/15 Pins und Legende; ohne „Anderes“ 10/10; Gesäuse-Karte bleibt bei 39.
  - 12/12 Kacheln geladen, kein Pin außerhalb.
  - Seite bei 360 px ohne horizontales Scrollen; Screenshot angesehen.
- ⚠️ **Offen:**
  - regulärer Schneebergbahn-Preis 2026 nicht gefunden
  - Gehzeit Bergbahnhof → Klosterwappen nicht gefunden
  - Einzelpreis Lurgrotte nicht gefunden
  - Dachstein-Preise nur aus Drittquelle
  - Öffnung der Erzherzog-Johann-Hütte aus undatierter Quelle
  - keine Sportkletter-Routendaten für die Hohe Wand
  - der Dachstein-Gletscher hat keinen eigenen Pin (liegt fast auf dem Gipfel-Pin)
