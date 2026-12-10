# nationalparkGesaeuse

Planungsseite für eine Woche Klettern, Klettersteige und Wandern im Nationalpark Gesäuse, mit Recherche, interaktiven Karten und einer sortierbaren Liste der Klettergärten.

**Live**: https://dbraun1991.github.io/nationalparkGesaeuse/

## Aufbau

- `index.html`: die ganze Seite (HTML, CSS, JS inline), kein Build-Schritt.
- `vendor/leaflet-1.9.4/`: Leaflet für die Karten, lokal kopiert ([ADR 0005](docs/adrs/0005-interactive-map-leaflet.md)).
- `img/`: die Fotos der Seite, lokal in 640 und 1280 px, damit sie auch ohne Netz da sind ([ADR 0008](docs/adrs/0008-photos-hosted-locally-for-offline-use.md)).
- `start.sh`: lokaler Server für die Seite (Port 8768).
- `docs/recherche/`: die Recherchen hinter der Seite; die Seite verlinkt sie auf GitHub.
- `docs/ideas/`: Ideen-Backlog, `docs/adrs/`: Entscheidungen (englisch, nach „Accepted“ unveränderlich).
- `AGENTS.md`: Regeln für KI-Agenten (englisch), `CLAUDE.md` importiert sie.
- `.claude/`: der Befehl `/runner` und die Statuszeile (`settings.json` enthält den absoluten Pfad
  `~/code/devland/nationalparkGesaeuse`). `.runner/` ist der Zustand des Runners und gitignored.

## Lokal ansehen

```sh
cd ~/code/devland/nationalparkGesaeuse
./start.sh   # startet einen lokalen Server auf http://localhost:8768 und öffnet die Seite
```

Beenden mit Strg+C. Läuft der Server schon, öffnet `./start.sh` nur die Seite. Der Server ist nur auf diesem
Rechner erreichbar (127.0.0.1).

Öffnet man `index.html` direkt als Datei, **lädt die Karte nicht**: OpenStreetMap liefert die Kacheln nur mit
Referer, und den schickt der Browser bei `file://` nicht. Der Rest der Seite funktioniert auch so.
Fotos (Wikimedia Commons) und Kartenkacheln (OpenStreetMap) kommen aus dem Netz, offline fehlen sie.

## Deployment

GitHub Actions veröffentlicht bei jedem Push auf `main` (`.github/workflows/deploy-pages.yml`), und zwar nur
`index.html`, `vendor/` und `img/` ([ADR 0007](docs/adrs/0007-project-home-github-repo-ges-use.md)).
Einmalig im Repo: **Settings → Pages → Source: GitHub Actions**.

## Daten

Grade, Zeiten, Preise und Öffnungszeiten stammen aus den Quellen, die auf der Seite und in `docs/recherche/`
bei jedem Abschnitt stehen (Stand Dezember 2026). Fahrzeiten sind Routenplaner-Werte. Vor der Tour im Führer
bzw. vor Ort prüfen.

## Lizenz

Code: MIT, siehe [LICENSE](LICENSE). Kartendaten: © OpenStreetMap-Mitwirkende, ODbL.
Leaflet: BSD-2-Clause, siehe `vendor/leaflet-1.9.4/LICENSE`. Fotos: Wikimedia Commons, Urheber und Lizenz
stehen jeweils auf der Seite unter dem Foto.

## Ideen und Runner

Neue Ideen landen als nummerierte Dateien in [docs/ideas/](docs/ideas/README.md). Eine zweite
Claude-Code-Sitzung, der **Runner**, setzt Ideen mit Status `Agent Ready` nacheinander um, die mit dem
höchsten Value zuerst ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)):

```sh
cd ~/code/devland/nationalparkGesaeuse
claude
> /runner            # ein Lauf
> /loop 2h /runner   # über Nacht alle zwei Stunden
```

- Die Hauptsitzung (das normale Gespräch) legt Ideen ab, schreibt Akzeptanzkriterien, vergibt Value
  und `Agent Ready`, fragt bei Unklarem und schreibt selbst keinen Code ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)).
- Der Runner entscheidet nichts und schreibt keine ADRs; bei offenen Fragen setzt er `Klärung nötig`.
  Er beginnt eine neue Idee nur, solange die Auslastung unter 80 % (5 h) und 60 % (Woche) liegt.
  Unter 50 % (5 h) setzt er bis zu drei Ideen ohne gemeinsame Dateien gleichzeitig über Sub-Agents um;
  zwei Runner auf einmal verhindert die Sperre `.runner/lock` ([ADR 0006](docs/adrs/0006-runner-parallel-waves-and-lock.md)).
- Er committet in kleinen Schritten, jeder Commit nennt die Idee; **pushen machst du.**
- Protokoll: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) (in allen devland-Projekten gleich).
