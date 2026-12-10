# 0018: Jahreswetter-Widget auf der Page (Klimadiagramm übers Jahr)

Status: Umgesetzt · Value: 6 · Stand: 2026-12-09
Quelle: Diktat 2026-12-10
Berührt: index.html (Abschnitt „Gut zu wissen“ bzw. Wetter), docs/recherche/wetter-naturschutz.md
Konflikte: –
Hängt ab von: Idee 0017 (berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „einbinden eines jahreswetter-widgets o.ä. bitte“

- Ein Klimadiagramm übers ganze Jahr zeigt auf einen Blick, wie der Juni im Gesäuse dasteht.
- Problem in der bisherigen Recherche (Idee 0010): Juni-Werte widersprechen sich stark (74 mm vs. 176 mm),
  Quellen sind kommerzielle Klimaseiten. Fürs Widget braucht es **eine verlässliche Datenquelle**.
- Entscheidung der Hauptsitzung: **selbst gebautes Diagramm mit eingebetteten Klimamittelwerten**, kein fremdes
  iframe-Widget (kein Tracking, keine Abhängigkeit, funktioniert auch über `./start.sh` und später geteilt).

## Akzeptanzkriterien

1. **Daten:** monatliche Klimamittel 1991–2020 einer Station im oder nahe am Gesäuse, bevorzugt aus
   **GeoSphere Austria** (z. B. Data Hub / Klimanormalwerte; Station Admont bzw. Hall bei Admont, sonst die
   nächstgelegene). Pro Monat mindestens: mittlere Tageshöchst- und -tiefsttemperatur, Niederschlagssumme;
   wenn vorhanden: Tage mit Niederschlag, Sonnenstunden, Gewittertage. Station, Höhe, Zeitraum, Quelle, Lizenz
   und Abrufdatum werden festgehalten. Nur Werte, die so in der Quelle stehen; fehlt etwas, wird es weggelassen.
2. `docs/recherche/wetter-naturschutz.md` bekommt die Monatstabelle und einen Satz, welche der widersprüchlichen
   Juni-Angaben damit bestätigt bzw. widerlegt ist.
3. **Widget in `index.html`** im Wetter-/„Gut zu wissen“-Teil:
   - 12 Monate: Temperatur (Höchst/Tiefst) als Linien oder Band, Niederschlag als Balken (Klimadiagramm-Stil);
   - der **Reisezeitraum Juni (13.–20.6.)** ist hervorgehoben, darunter 2–3 Kernwerte für Juni in Klartext
     (z. B. „Juni: ca. … °C tags, … mm Regen an … Tagen“);
   - Hover/Tap auf einen Monat zeigt die Werte; Achsen beschriftet, Einheiten angegeben;
   - Quelle und Lizenz-Hinweis direkt unter dem Diagramm (z. B. „Daten: GeoSphere Austria, CC BY 4.0“ — die tatsächliche Lizenz der Quelle);
   - Inline-SVG + Vanilla-JS, Daten inline in der Seite, **keine externe Bibliothek, kein iframe, kein Live-Abruf**;
   - passt zur Palette der Page, lesbar am Handy (360 px).
4. Unter dem Diagramm ein Link „Aktuelle Vorhersage“ auf eine der in 0010 genannten Wetterquellen (Bergwetter).
5. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- **Daten:** offizielle GeoSphere-Austria-Klimanormalwerte 1991–2020.
  - Excel `klimanormalperiode_19912020.xlsx` von der Klimaportal-Seite, Station **Hall bei Admont**, 637 m, Datenbesetzung 98 %.
  - Temperatur und Niederschlag sind homogenisiert.
  - Werte direkt aus den Blättern „Temperatur“ und „Niederschlag“: mtmax, mtmin, rsum, n1, n10, Sommertage, Gewittertage (nur bis 2018, 91 %).
  - Sonnenstunden fehlen für die Station (-999), daher weggelassen.
  - Lizenz: Die Datei nennt nur „© GeoSphere Austria“, die Seite gibt keine Lizenz an ⚠️ — so auf der Page vermerkt.
  - Die Data-Hub-API hat keinen eigenen Datensatz mit Normalwerten, deshalb die Excel-Datei.
- **Geändert: `docs/recherche/wetter-naturschutz.md`:**
  - Monatstabelle mit Station, Höhe, Zeitraum, Quelle, Lizenzhinweis und Abrufdatum.
  - Satz zum Widerspruch: Juni 142 mm an 15,3 Tagen → „74 mm / 21 Regentage“ widerlegt; 176 mm (climate-data.org) zu hoch, eher Juli-Niveau.
  - Dazu die Abweichung zu tauernwetter.at beim Jahresmittel.
  - Gewittertage im Juni: 5,4, ersetzt das bisherige „nicht gefunden“.
- **Geändert: `index.html`, „Gut zu wissen“:**
  - Klimadiagramm als Inline-SVG mit Vanilla-JS und eingebetteten Daten; kein iframe, keine Bibliothek, kein Live-Abruf.
  - Wegen der Regel „keine Doppelachse“ zwei gestapelte Teilgrafiken mit gemeinsamer Monatsachse: oben Tageshöchst/-tiefst als Linien mit Band, unten Niederschlag als Balken.
  - Juni („Reise 13.–20.6.“) ist hervorgehoben, darüber stehen die Kernwerte in Klartext.
  - Hover, Tap oder Tastatur-Fokus auf einen Monat zeigt alle Werte; dazu „Werte als Tabelle“ zum Aufklappen.
  - Quellen- und Lizenzhinweis sowie der Link „Aktuelle Vorhersage“ (Alpenverein Bergwetter) stehen unter dem Diagramm.
  - Farben mit dem Palette-Validator geprüft (alle Checks PASS).
  - Den alten Stichpunkt „20–21 °C / 8–10 °C“ habe ich auf die offiziellen Werte (ca. 23 / 11 °C) korrigiert und klima.org in der Quellenzeile durch GeoSphere ersetzt.
- **Selbsttest:** grün.
- **Geprüft in headless Chrome:**
  - Screenshots bei 360 px und am Desktop angesehen.
  - Seite bei 360 px ohne horizontales Scrollen.
  - Hover auf Januar und Fokus auf Juli zeigen die richtigen Werte; Tabelle mit 12 Zeilen.
  - Auf einem echten Handy nicht geprüft.
