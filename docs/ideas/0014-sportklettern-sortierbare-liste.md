# 0014: Sportklettern im Fokus, getrennt von alpin, als sortierbare Liste

Status: Umgesetzt · Value: 8 · Stand: 2026-12-09
Quelle: Diktat 2026-12-09
Berührt: docs/recherche/klettern.md, index.html (Abschnitt „Klettern“, ggf. Karte)
Konflikte: –
Hängt ab von: Idee 0004, 0008 (beide umgesetzt)

## Idee

Diktat (wörtlich): „wir sind freunde des sportkletterns. weniger "friends und keile" bitte trennen, gerne als sortierbare liste“

- Die Gruppe klettert am liebsten **Sportklettern** (gebohrt). Routen mit mobiler Sicherung (Keile, Friends)
  sollen weniger Gewicht bekommen und klar getrennt sein.
- Grundlage: `docs/recherche/klettern.md` (Idee 0004) setzt bisher auf alpine Klassiker (Rosskuppenkante,
  Plattensprint, Konkurs …). Das kippt jetzt zum Sportklettern.

## Akzeptanzkriterien

1. **Recherche ergänzen** in `docs/recherche/klettern.md`:
   - mehr Sportklettern: Klettergärten im Gesäuse **und in der Umgebung bis ca. 1 h Fahrt** von Johnsbach/Admont,
     sowie gut gebohrte Mehrseillängen („Plaisir“, Bohrhaken durchgehend, keine mobile Sicherung nötig);
   - je Eintrag: Name, Gebiet/Ort, Art, Grad (UIAA), Länge bzw. Seillängen, Anzahl Routen (bei Klettergärten,
     am besten mit Verteilung bis 6 / 6+ bis 7 / 7+ bis 8), Absicherung, Zustieg, Ausrichtung/Sonne, Quelle mit Abrufdatum;
   - **Art** ist genau eine von drei Kategorien: `Klettergarten` · `Mehrseillänge gebohrt` ·
     `Alpin, mobile Sicherung` (sobald Keile/Friends nötig oder empfohlen sind).
   - Nichts erfinden: fehlt eine Angabe, steht „k. A.“.
2. **Eine gemeinsame Tabelle** in klettern.md mit allen Einträgen und der Spalte „Art“. Die bisherigen
   Abschnitte dürfen dafür umgebaut werden; Ernsthaftigkeit, Schlechtwetter und Quellen bleiben erhalten.
3. **Page, Abschnitt „Klettern“** in `index.html`:
   - Sportklettern steht vorne und bekommt den meisten Platz.
   - Alle Einträge als **sortierbare Tabelle**: Klick auf den Spaltenkopf sortiert auf- und absteigend
     (mindestens nach Name, Art, Grad, Länge, Zustieg). Grade sortieren richtig (5 < 5+ < 6- < 6 < 6+ < 7- …;
     bei Spannen wie „4+ bis 8“ zählt der höchste Grad, oder es gibt getrennte Spalten „von/bis“).
   - **Filter nach Art** (z. B. Schalter/Chips für die drei Kategorien). Standard: `Alpin, mobile Sicherung`
     ist ausgeblendet oder deutlich abgesetzt, lässt sich aber einblenden.
   - Alpine Routen mit Keilen/Friends sind sichtbar gekennzeichnet (z. B. Hinweis „mobile Sicherung“).
   - Funktioniert am Handy (Tabelle scrollt in sich, die Seite nicht), ohne externe Bibliothek, Vanilla-JS inline.
4. Die Pitch-Texte auf der Page (Aufhänger, „Pitch-tauglich“) passen zum Sportkletter-Fokus;
   „tausend Meter hohe Kalkwände“ o. Ä. nur noch als Nebensatz.
5. Karte: Klettergärten/Sportgebiete aus der neuen Recherche als Pins, alpine Ziele nur, falls noch in der Liste.
6. Selbsttest grün (AGENTS.md → Runner settings).

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- Geändert: `docs/recherche/klettern.md` — neu aufgebaut. Abschnitt 1 „Sportklettern: was es gibt“ (Gesäuse und Umgebung bis ca. 1 h, Fahrzeiten mit OSRM gemessen), Abschnitt 2 **eine gemeinsame Tabelle** mit 25 Einträgen und der Spalte „Art“ (7 Klettergarten, 4 Mehrseillänge gebohrt, 14 Alpin mit mobiler Sicherung), danach Ernsthaftigkeit & Bergführer und Schlechtwetter unverändert, „Pitch-tauglich“ auf Sportklettern umgeschrieben. Neu recherchiert (Abruf 10.12.): Seeblick am Leopoldsteiner See, Sonnleitnerwand, Sauzahn und Riesenbergerwand in Laussa, Wolkerlmauer; Waschrumpel, Wasserwerk, Gaudiwipferl, Nebelflucht mit vollen Daten.
- Geändert: `index.html` — Abschnitt „Klettern“ neu: Sportklettern vorne (Fakten, drei Karten), danach eine sortierbare Tabelle (Spalten Name, Art, Grad, Länge, Routen, Zustieg, Fahrt; Klick sortiert auf/ab; beim Grad zählt der höchste Grad) mit Filter-Chips für die drei Arten. Standard: „Alpin, mobile Sicherung“ ausgeblendet; alpine Zeilen sind farbig abgesetzt und haben den Hinweis „mobile Sicherung“. Alpine Klassiker stehen nur noch als kurzer Absatz „Und wer's alpin mag“. Aufhänger und Fakt im Abschnitt „Warum“ auf Sportklettern umgestellt, die Nordwände nur noch als Nebensatz. Karte nach Osten erweitert; neue lila Pins für Alter Klettergarten, Gsengstein, Tunnel, Festkogel-Südwand und Seeblick; alpine Pins bleiben (die Routen stehen noch in der Liste), Farblegende ergänzt. Laussa und die Wolkerlmauer liegen außerhalb der Karte, das steht darunter.
- Selbsttest: **grün**.
- Geprüft in headless Chrome: Sortieren nach Grad auf/ab richtig (… 8+ < 9- < 9 < 9+/10-), Name, Zustieg; Filter zeigt 11 von 25, mit „Alpin“ 25 von 25. Bei 360 px Breite scrollt nur die Tabelle, die Seite nicht. Die erweiterte Karte habe ich nicht neu per Screenshot geprüft; auf einem echten Handy nicht geprüft.
- Offen bzw. ⚠️:
  - Laussa liegt mit ca. 70 min ab Johnsbach knapp über 1 h.
  - Der Zustieg zur Wolkerlmauer war laut Quelle verwachsen.
  - Die Grad-Verteilung gibt die Quelle als „bis 6 / 6+ bis 8- / ab 8“ an, nicht wie gewünscht „6+ bis 7 / 7+ bis 8“; für Laussa nur „Schwerpunkt“.
  - Die Kalbling- und einige Nordwand-Routen sind ohne Angabe zur Absicherung als „Alpin“ eingeordnet.
  - Klettergärten um Liezen und Stoderzinken sowie der Erzhäuslstein: keine Daten gefunden.
