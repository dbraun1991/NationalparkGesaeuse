# 0024: Umzug ins GitHub-Repo `Ges-use`, GitHub-Pages-fertig wie die anderen Seiten

Status: Umgesetzt · Value: 8 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10, [ADR 0007](../adrs/0007-project-home-github-repo-ges-use.md)
Berührt: ~/code/devland/Ges-use/ (alles, neu bzw. README.md ersetzt), in diesem Ordner nur README.md (Hinweis auf neues Zuhause)
Konflikte: –
Hängt ab von: Idee 0023 (umgesetzt). **Kommt vor 0025–0029** (Nutzer, 2026-12-10: „bitte "commit early" first, dann "umzug", dann rest“)

## Idee

Diktat (wörtlich): „please copy all relevant into gesäuse and make it github ready like the other pages. thats a runner task“

Ziel ist `~/code/devland/Ges-use` (Repo `dbraun1991/Ges-use`, schon geklont: Initial-Commit mit README.md
und LICENSE MIT). Vorbild für „github ready“: `~/code/devland/ChristmasMarket`.

## Akzeptanzkriterien

- **Kopiert nach `Ges-use/`:** `index.html`, `vendor/leaflet-1.9.4/` (inkl. LICENSE), `start.sh` (ausführbar),
  `AGENTS.md`, `CLAUDE.md`, `docs/` komplett (recherche, ideas inkl. RUNNER.md, adrs),
  `.claude/commands/runner.md`, `.claude/statusline.py`, `.claude/settings.json`, `.gitignore`.
  **Nicht** kopiert: `.runner/`. `LICENSE` im Repo bleibt wie sie ist.
- `.claude/settings.json` zeigt auf `/home/parrot/code/devland/Ges-use/.claude/statusline.py`.
- **Workflow** `.github/workflows/deploy-pages.yml` wie bei ChristmasMarket (gleiche Action-Versionen,
  push auf `main` + `workflow_dispatch`), veröffentlicht nur `index.html` und `vendor/` in `_site/`.
- **README.md (deutsch)** nach Muster ChristmasMarket: erste Zeile = die vorhandene Beschreibung
  („Planungsseite für eine Woche Klettern, Klettersteige und Wandern im Nationalpark Gesäuse, …“),
  `**Live**: https://dbraun1991.github.io/Ges-use/`, Aufbau, Lokal ansehen (`./start.sh`), Deployment
  (einmalig Settings → Pages → Source: GitHub Actions), Daten/Quellen-Hinweis, Lizenz (Code MIT; Karten
  © OpenStreetMap-Mitwirkende, ODbL; Leaflet BSD-2; Fotos Wikimedia Commons laut Angaben auf der Seite),
  Ideen und Runner. Alle Pfade `~/code/devland/urlaub_gesäuse` → `~/code/devland/Ges-use`; „Noch kein git“ entfällt.
- **AGENTS.md** in Ges-use: „no git yet“ raus, Struktur ergänzt um `.github/`, `LICENSE`, `vendor/`, `start.sh`;
  Runner settings: Safety net = **git** (Commit pro Idee, pushen macht der Nutzer). Hinweis in `docs/ideas/README.md`
  („ohne git sichert er …“) passt dazu.
- In der Seite selbst nichts, was nur lokal funktioniert: keine absoluten Pfade, `vendor/` relativ eingebunden;
  der file://-Hinweis zur Karte darf bleiben.
- Keine privaten Daten im Repo (keine E-Mail, keine Telefonnummern von Personen, keine absoluten Home-Pfade außer
  in `.claude/settings.json`); kurz per grep prüfen und im Umsetzungsbericht nennen.
- **Alter Ordner:** `urlaub_gesäuse/README.md` bekommt oben einen Hinweis „Umgezogen nach ~/code/devland/Ges-use
  (ADR 0007), hier nur noch Archiv“. Sonst bleibt der alte Ordner unverändert, nichts wird gelöscht.
- Diese Idee steht in **beiden** Ordnern am Ende als `Umgesetzt` (Ideen-Datei und `docs/ideas/README.md`).
- **Links auf die Recherche:** alle relativen Links `docs/recherche/*.md` in `index.html` zeigen auf
  `https://github.com/dbraun1991/Ges-use/blob/main/docs/recherche/…` (auch wenn noch nicht gepusht). Der Workflow
  veröffentlicht weiter nur `index.html` + `vendor/`.
- **git in Ges-use: „commit early, commit often“** (Nutzer, 2026-12-10): mehrere kleine Commits in sinnvollen Schritten
  (z. B. 1. Kopie unverändert, 2. Pfade/settings, 3. Workflow, 4. README/AGENTS, 5. Links auf GitHub), jeder mit
  `ADR 0007` im Text; nur eigene Dateien einzeln adden. Kein Push, kein Branchwechsel. `git status` danach sauber.
- **Reihenfolge:** zuerst der unveränderte Kopie-Commit in Ges-use („commit early“), dann die Umzugs-Anpassungen
  als weitere kleine Commits.
- **Restliche Ideen ziehen mit:** 0025–0029 (und alle später angelegten) werden mitkopiert und bleiben in **Ges-use** `Agent Ready`. Im **alten**
  Ordner bekommen sie Status `Umgezogen (weiter in Ges-use)` und verschwinden dort aus der Tabelle „Agent Ready“
  (eigene Zeile unter „Verworfen“ oder Hinweis), damit kein Runner sie im Archiv umsetzt.
- Nach dieser Idee **endet der Lauf** im alten Ordner; im Bericht steht: weiter mit `/runner` in `~/code/devland/Ges-use`.
- Wo etwas unklar ist: erst bei Triathlonium und ChristmasMarket nachsehen, wie es dort gelöst ist, und es so machen
  (im Umsetzungsbericht nennen), statt `Klärung nötig` zu setzen.
- **Self-Test grün in Ges-use:** der Page-Test aus „Runner settings“, `bash -n start.sh`, Workflow-YAML parsebar
  (`python3 -c "import yaml…"` oder, falls PyYAML fehlt, Sichtvergleich mit ChristmasMarket), und jede
  Datei, die `index.html` aus `vendor/` lädt, existiert.

## Offene Fragen

– (Push und das Einschalten von GitHub Pages macht der Nutzer.)

- **Runner, 2026-12-10:** Die Kriterien widersprechen sich. `index.html` verlinkt 22-mal relativ auf
  `docs/recherche/*.md` (Quellen-Zeilen „Recherche: klettern.md“ usw., 10 Dateien). Der Workflow soll laut
  Kriterium **nur `index.html` und `vendor/`** veröffentlichen. Auf GitHub Pages wären diese Links dann 404.
  Das widerspricht dem Kriterium „in der Seite nichts, was nur lokal funktioniert“. Welche Variante?
  1. **[Vorschlag]** `docs/recherche/` mit nach `_site/` kopieren (Pages zeigt die .md als Rohtext, Links funktionieren).
  2. Links in `index.html` auf GitHub-Ansicht umstellen (`https://github.com/dbraun1991/Ges-use/blob/main/docs/recherche/…`),
     Workflow bleibt bei `index.html` + `vendor/`. Lokal führen die Links dann auch ins Netz.
  3. So lassen: Links auf Pages tot, lokal funktionieren sie.
  Nichts wurde kopiert oder geändert; der Ordner `Ges-use` ist unverändert.
- **Antwort Nutzer, 2026-12-10:** Variante 2, „Link to github, auch wenn dort noch nicht deployed wurde“. → Kriterium unten ergänzt.

## Umsetzung

Runner, 2026-12-10. Ziel `~/code/devland/Ges-use`, in kleinen Commits (jeder mit „Idee 0024“ und ADR 0007), kein Push.

**Commits in Ges-use** (in dieser Reihenfolge):
1. Unveränderte Kopie: `index.html`, `vendor/leaflet-1.9.4/` (inkl. LICENSE und images/), `start.sh` (ausführbar),
   `AGENTS.md`, `CLAUDE.md`, `.gitignore`, `docs/` komplett, `.claude/commands/runner.md`, `.claude/statusline.py`,
   `.claude/settings.json`. `.runner/` nicht kopiert, `LICENSE` unverändert.
2. `.claude/settings.json` → `/home/parrot/code/devland/Ges-use/.claude/statusline.py`.
3. `.github/workflows/deploy-pages.yml`: gleiche Datei wie ChristmasMarket (checkout@v7, configure-pages@v6,
   upload-pages-artifact@v5, deploy-pages@v5; push auf `main` + `workflow_dispatch`). Einziger Unterschied:
   `cp -r index.html vendor _site/` statt `index.html map.jpg`.
4. `README.md` nach Muster ChristmasMarket (Beschreibung aus dem Repo, Live-Link, Aufbau, Lokal ansehen,
   Deployment, Daten, Lizenz, Ideen und Runner; alle Pfade `~/code/devland/Ges-use`, kein „Noch kein git“).
   `AGENTS.md`: „no git yet“ raus, Struktur um `LICENSE`, `index.html`, `start.sh`, `vendor/`, `.github/`,
   `docs/recherche/` ergänzt; Safety net = git (Commits, pushen macht der Nutzer). Der Satz in
   `docs/ideas/README.md` („Mit git committet er …; ohne git sichert er …“) passt schon, unverändert.
5. `index.html`: alle 22 Links `docs/recherche/*.md` (auf 17 Zeilen, 10 Dateien) zeigen auf
   `https://github.com/dbraun1991/Ges-use/blob/main/docs/recherche/…` (Nutzer: Variante 2).
6. Nachträge der Hauptsitzung aus dem alten Ordner während des Laufs: Idee 0029 neu, 0024/0028 Abhängigkeiten.
7. Diese Idee als `Umgesetzt` + Backlog-Tabelle.

**Self-Test Ges-use:** Page-Test grün · `bash -n start.sh` ok · Workflow-YAML mit PyYAML geparst
(`name, on, permissions, concurrency, jobs`) und per `diff` mit ChristmasMarket verglichen · `index.html` lädt aus
`vendor/` nur `leaflet.css` und `leaflet.js`, beide da; die Bilder aus `leaflet.css` (`images/layers*.png`,
`marker-icon.png`) sind ebenfalls da · jede verlinkte `docs/recherche/*.md` existiert im Repo.

**Nur lokal?** Keine absoluten Pfade in `index.html`, `vendor/` relativ eingebunden; der file://-Hinweis zur Karte bleibt.

**Private Daten (grep über alle Dateien im Repo):** keine E-Mail-Adressen. Absoluter Home-Pfad `/home/parrot/…`
nur in `.claude/settings.json` und als Zitat im Kriterium dieser Idee (gleicher Pfad); sonst nur `~/code/devland/…`
in Doku, Ideen und ADRs. Telefonnummer nur eine geschäftliche (Bogensport Salzatal, `docs/recherche/bogenschiessen.md`),
keine von Personen. Startort Duisburg wie in ADR 0007 genannt.

**Alter Ordner:** `README.md` mit Hinweis „Umgezogen …“ oben; 0025–0029 dort auf `Umgezogen (weiter in Ges-use)`,
aus der Agent-Ready-Tabelle unter „Verworfen“ verschoben. Sonst nichts geändert oder gelöscht.

**Unklar → wie ChristmasMarket gelöst:** Workflow-Kommentar und README-Gliederung von dort übernommen.

**Nicht geprüft:** der Workflow selbst (läuft erst nach Push und „Settings → Pages → Source: GitHub Actions“, beides
macht der Nutzer); die GitHub-Links funktionieren erst nach dem Push.
