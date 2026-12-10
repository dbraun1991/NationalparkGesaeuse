# 0016: Spritkosten neu rechnen: Caddy fährt Benzin, 7,5 l/100 km

Status: Umgesetzt · Value: 7 · Stand: 2026-12-09
Quelle: Diktat 2026-12-09
Berührt: docs/recherche/anreise-duisburg-caddy.md, index.html (Abschnitt Anreise, „Kosten pro Kopf“), ggf. docs/recherche/rueckweg-zwischenstopps.md
Konflikte: –
Hängt ab von: Idee 0012 (umgesetzt), 0015 (berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „Der caddy verbraucht 7,5 L auf 100km benzin“

- Bisher (Idee 0012) angenommen: Caddy 2.0 TDI, **Diesel**, 6,5 l/100 km, 2,15 €/l → ca. 259 € Sprit.
- Richtig ist: **Benzin, 7,5 l/100 km** (Angabe des Nutzers, keine Annahme mehr).

## Akzeptanzkriterien

1. `docs/recherche/anreise-duisburg-caddy.md`: Verbrauch 7,5 l/100 km Benzin als **Nutzerangabe** (ohne ⚠️),
   Diesel-Annahme und TDI-Bezug entfernt oder als „ersetzt“ markiert.
2. **Benzinpreis** neu recherchiert (Super E10 bzw. Super 95, Deutschland und Österreich, aktueller Stand mit
   Quelle und Abrufdatum); Mischwert wie bisher begründet, Juni 2027 als unsicher gekennzeichnet.
3. Rechnung, Summe und Tabelle „pro Person“ (2, 3, 4, 5 Personen) neu; Rechenweg sichtbar
   (km × 7,5 l/100 km × €/l). Pitch-Stichpunkt „zu viert ca. … € pro Kopf“ angepasst.
4. `index.html`, Abschnitt Anreise / „Kosten pro Kopf“: neue Zahlen, Meta-Zeile nennt „7,5 l/100 km Benzin“
   statt Diesel-Annahme.
5. Steht in `rueckweg-zwischenstopps.md` oder an anderer Stelle der Page eine Diesel- oder Verbrauchsangabe,
   wird sie angeglichen (vorher `grep -i 'diesel\|l/100'` über Projekt).
6. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- Geändert: `docs/recherche/anreise-duisburg-caddy.md`:
  - Verbrauch jetzt **7,5 l/100 km Benzin als Nutzerangabe** (ohne ⚠️); die Diesel-/TDI-Annahme aus 0012 ist als „ersetzt“ benannt.
  - Benzinpreis neu: DE Super E10 1,842 €/l (ADAC, 9.12.2026), AT Super 95 1,619 €/l (E-Control-Median laut ÖAMTC, 8.12.2026).
  - Mischwert 1,80 €/l: ca. ¾ der km in DE (Duisburg–Passau 675 von 850 km, OSRM), gewichtet 1,78 €/l, aufgerundet.
  - Juni 2027 ist als unsicher markiert (DE-Tankrabatt läuft aus, AT-Spritpreisbremse reduziert); dazu eine Vergleichszeile bei 2,00 €/l.
- Neue Rechnung: 1.850 km × 7,5 l/100 km = ca. 139 l × 1,80 €/l = ca. 250 €; Summe mit Vignette und Tunnel **ca. 277 €**.
  - Pro Person: 2 → 139 €, 3 → 92 €, 4 → 69 €, 5 → 55 €.
  - Bei 2,00 €/l: Summe ca. 305 €, zu viert ca. 76 €.
  - Pitch-Stichpunkt auf „ca. 69 € pro Kopf“ angepasst.
- Geändert: `index.html`, Abschnitt Anreise: neue Beträge in „Kosten pro Kopf“. Die Meta-Zeile nennt „1.850 km × 7,5 l/100 km Benzin × ca. 1,80 €/l“. In der Quellenzeile ist „ADAC: Caddy“ (nur für den alten Diesel-Verbrauch) durch ADAC-Spritpreise und ÖAMTC-Tanken ersetzt.
- `grep -i 'diesel\|l/100'` über Page und Recherchen: `rueckweg-zwischenstopps.md` und `README.md` enthalten keine Verbrauchsangabe, also nichts zu ändern. Die übrigen Treffer sind nur noch der „ersetzt“-Hinweis und eine Quellen-URL.
- Selbsttest: **grün**.
