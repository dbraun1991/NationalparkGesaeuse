# 0015: start.sh — lokaler Server, damit die OSM-Karte lädt

Status: Umgesetzt · Value: 7 · Stand: 2026-12-09
Quelle: Diktat 2026-12-09
Berührt: start.sh (neu), README.md (Abschnitt „Ansehen“), index.html (nur Hinweis bei file://)
Konflikte: –
Hängt ab von: Idee 0014 (berührt ebenfalls index.html)

## Idee

Diktat (wörtlich): „das lokale laden von tiles in open streetmap wurde ggf per start.sh gelöst“

- Problem: Öffnet man `index.html` direkt als Datei (`file://`), schickt der Browser keinen Referer.
  tile.openstreetmap.org verlangt laut Tile-Nutzungsrichtlinie einen Referer, die Kacheln laden dann nicht.
- In anderen devland-Projekten gibt es dafür ein `start.sh`, das einen lokalen Webserver startet und die
  Seite öffnet (Vorbild: `~/code/devland/speech-to-text/start.sh`: Python-`http.server`, nur 127.0.0.1,
  erkennt einen schon laufenden Server, öffnet den Browser auf macOS und Linux).

## Akzeptanzkriterien

1. Neues ausführbares `start.sh` im Projektordner nach dem Vorbild oben:
   - `python3 -m http.server` auf **Port 8768**, gebunden an 127.0.0.1 (nicht im Netzwerk erreichbar);
     Port 8765 und 8767 sind in anderen devland-Projekten vergeben;
   - läuft der Server schon, nur die Seite öffnen; sonst Server starten und `http://localhost:8768` öffnen;
   - Linux (`xdg-open`) und macOS (`open`), sonst URL ausgeben;
   - Kommentar oben erklärt, warum (OSM-Kacheln brauchen einen Referer, der bei file:// fehlt).
2. README.md, Abschnitt „Ansehen“: `./start.sh` als empfohlener Weg; Hinweis, dass die Karte beim direkten
   Öffnen der Datei nicht lädt.
3. `index.html`: Wird die Seite über `file://` geöffnet, erscheint im Kartenbereich ein kurzer, freundlicher
   Hinweis („Karte lädt nur über ./start.sh“) plus der bestehende Link zur Karte auf openstreetmap.org.
   Über http(s) ist der Hinweis unsichtbar.
4. Geprüft: Über `./start.sh` laden die Kacheln (z. B. headless Browser oder `curl` mit Referer auf eine Kachel);
   Server danach wieder beenden.
5. Selbsttest grün.

## Offene Fragen

–

## Umsetzung

2026-12-10, Runner.

- Neu: `start.sh` (ausführbar), nach dem Vorbild `speech-to-text/start.sh`:
  - `python3 -m http.server 8768 --bind 127.0.0.1`.
  - Läuft der Server schon, öffnet es nur die Seite.
  - Öffnet `http://localhost:8768` mit `open` (macOS) bzw. `xdg-open` (Linux), sonst gibt es die URL aus.
  - Der Kommentar oben erklärt den Referer-Grund.
- Geändert: `README.md`, „Ansehen“: `./start.sh` ist der empfohlene Weg, mit Hinweis, dass die Karte beim direkten Öffnen der Datei nicht lädt.
- Geändert: `index.html`: Hinweis im Kartenbereich („Die Karte lädt nur über ./start.sh …“ + Link zu openstreetmap.org), per JS nur bei `location.protocol === 'file:'` sichtbar.
- Selbsttest: **grün**; `bash -n start.sh` ok.
- Geprüft (mit einem Platzhalter für `xdg-open`, damit kein Browser aufgeht):
  - Der Server lauscht nur auf 127.0.0.1:8768.
  - Ein zweiter Aufruf öffnet nur die Seite.
  - `curl` mit Referer auf eine Kachel liefert 200 image/png.
  - In headless Chrome über http sind 18/18 Kacheln geladen, und der Hinweis ist verborgen.
  - Über file:// wird der Hinweis angezeigt.
  - Danach ist der Server beendet (Port 8768 frei).
- ⚠️ In headless Chrome luden die Kacheln auch über file:// (18/18). Das Referer-Problem ließ sich hier also nicht nachstellen; in einem normalen Browser nicht geprüft.
