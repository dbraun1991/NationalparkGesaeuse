# 0019: Klettersteige als eigene Gruppe (Karte und Page)

Status: Umgesetzt · Value: 6 · Stand: 2026-12-09
Quelle: Diktat 2026-12-10, Antwort auf Rückfrage zu Idee 0017
Berührt: index.html (Karte: Gruppen-Schalter, Legende, Pin-Daten; ggf. Abschnitt Klettersteige & Wandern)
Konflikte: –
Hängt ab von: Idee 0017 (umgesetzt), 0018 (berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „klettersteige einzeln.“

- Rückfrage war: Klettersteige unter „Wandern“ (so in 0017 umgesetzt) oder unter „Klettern“?
  Antwort: weder noch — **Klettersteige sind eine eigene Gruppe**.

## Akzeptanzkriterien

1. Karte: vier Gruppen-Schalter **Klettern · Klettersteig · Wandern · Anderes** (Reihenfolge so), Start alle an;
   Standort/Unterkunft bleibt immer sichtbar.
2. Art „Klettersteig“ gehört zur Gruppe Klettersteig, nicht mehr zu Wandern. Eigene Farbfamilie, klar unterscheidbar
   von Klettern (warm) und Wandern (grün); Legende entsprechend gruppiert.
3. Auf der Page stehen Klettersteige als **eigener Abschnitt bzw. eigener Unterabschnitt** mit eigenem Anker im
   Inhaltsverzeichnis, getrennt von den Wanderungen (Inhalte aus `docs/recherche/klettersteige-wandern.md`, nichts Neues erfunden).
4. Filter funktioniert weiter auf Karte und Liste/Legende, per Tastatur und am Handy.
5. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- Geändert: `index.html`
  - **Page:**
    - Der bisherige Abschnitt „Klettersteige & Wandern“ ist geteilt in **„03 · Klettersteige“** (`#klettersteige`, „Am Drahtseil“) und **„04 · Wandern“** (`#wandern`, mit grauer Trennlinie oben).
    - Beide haben eigene Einträge im Inhaltsverzeichnis und eigene Quellenzeilen.
    - Die folgenden Abschnittsnummern sind um eins verschoben (05–10).
    - Bei den Klettersteigen ist die Silberreithmauer (C) aus `klettersteige-wandern.md` ergänzt, dazu ein Hinweis auf den Josefinensteig bei den Wanderungen. Sonst nichts Neues.
  - **Karte:**
    - Vier Gruppen-Schalter **Klettern · Klettersteig · Wandern · Anderes**, Start alle an; Standorte bleiben immer sichtbar.
    - Die Art „Klettersteig“ gehört jetzt zur eigenen Gruppe; die Legende ist automatisch in fünf Blöcke gruppiert.
  - **Farbe Klettersteig:** Gold `#ca8a04` mit dunkler Ziffer.
    - Mit dem Palette-Validator gegen alle anderen Kartenfarben geprüft: schlechtester Abstand ΔE 12,5 (zu Orange, CVD).
    - Das zuerst probierte Grau fiel durch (ΔE 1,2 zu Hütten-Petrol bei Rot-Grün-Schwäche).
- Selbsttest: **grün**.
- Geprüft in headless Chrome über einen eigenen Testserver auf Port 8799 (danach beendet):
  - alle Gruppen an: 39/39 Pins/Legende
  - ohne Klettersteig: 34/34
  - wieder an: 39/39
  - Schalter- und Legendenreihenfolge richtig, alle Anker des Inhaltsverzeichnisses vorhanden
  - Seite bei 360 px ohne horizontales Scrollen
  - Auf einem echten Handy nicht geprüft.
- Hinweis: Auf Port 8768 lief während des Tests ein vom Nutzer gestartetes `./start.sh` (Terminal pts/3). Das habe ich nicht angefasst.
