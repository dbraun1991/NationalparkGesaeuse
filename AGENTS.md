# AGENTS.md

Guidance for AI coding agents (and humans) working in this folder. For humans there is
[README.md](README.md); the reasons behind decisions are in [docs/adrs](docs/adrs/README.md).

## What this is

Planning a holiday in Austria: Gesäuse National Park (Styria) — climbing, hiking, etc. The output is German planning documents (research, ideas) and one static pitch page (`index.html`), published with GitHub Pages ([ADR 0009](docs/adrs/0009-project-home-github-repo-nationalparkgesaeuse.md)). Git repo `dbraun1991/NationalparkGesaeuse`, branch `main`.

## Structure

```
README.md            — German overview: what it is, how to start, how to use
AGENTS.md            — this file
CLAUDE.md            — imports this file, so every Claude Code session here reads it
LICENSE              — MIT (code)
index.html           — the pitch page (one file, CSS/JS inline)
start.sh             — local server for the page (port 8768; OSM tiles need a Referer)
vendor/leaflet-1.9.4/ — Leaflet for the maps (ADR 0005), copied locally
img/                 — photos for the page, 640 + 1280 px from Commons (ADR 0008); licenses in docs/recherche/bilder.md
.github/workflows/deploy-pages.yml — GitHub Pages: publishes index.html + vendor/ + img/ on push to main
docs/recherche/      — German research behind the page
docs/ideas/          — German idea backlog: NNNN-kebab.md, README.md = backlog + template,
                       RUNNER.md = runner protocol (same in every project)
docs/adrs/           — decision records, English (immutable once accepted)
.claude/commands/runner.md — the /runner command
.claude/statusline.py      — status line; writes .runner/limits.json for the usage check
.runner/             — runner state (limits.json, backup/NNNN/), gitignored
```

## Conventions to preserve

- **Ideas vs. decisions.** Ideas live in `docs/ideas/` and may be rewritten freely. As soon as
  something is *decided*, record it as an ADR in `docs/adrs/` and link it from the idea.
- **ADRs are immutable once Accepted.** To change a decision, write a new ADR that supersedes the
  old one, set the old one's status to "Superseded by NNNN", and update `docs/adrs/README.md`.
- **Numbering**: ADRs and ideas are `NNNN-kebab-case.md`, four digits, separate ranges, next free
  number, never renumbered.
- **Code ↔ ADR coupling:** where code implements a decision, its comment says `ADR NNNN: <why>`.
- **Don't invent the idea.** Fill gaps with explicit open questions, mark own additions as
  **[Vorschlag]**.
- Idea files are German; this file and ADRs are English.

## Idea backlog and the runner agent

Ideas in `docs/ideas/` form a backlog that a separate **runner** session (second terminal,
`/runner`) implements ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)). Full protocol: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) — identical in every
project, master copy in `~/code/devland/_vorlage/`. In short:

- Each idea file has a header: `Status`, `Value` (0–10), `Quelle`, `Berührt`, `Konflikte`,
  `Hängt ab von`, and sections Idee / Akzeptanzkriterien / Offene Fragen / Umsetzung (German).
- `Value` and `Agent Ready` are set by the user or by the main session ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md): once criteria are
  complete and no question is open; otherwise it asks). The runner never sets them.
- The runner takes `Agent Ready` ideas by highest Value (tie: lower number), one after another (below 50 % 5-h usage also in parallel waves of up to 3 sub-agents with disjoint files, [ADR 0006](docs/adrs/0006-runner-parallel-waves-and-lock.md); only one runner at a time via `.runner/lock`), only while usage is below 80 % (5 h) and 60 % (week). It sets `Klärung nötig` instead
  of deciding, never writes ADRs, and rolls back + aborts the run when the self-test is red.
- **Main session** (conversation) is the **director, not a coder** ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)): file and split ideas,
  write acceptance criteria, set Value / Agent Ready, ask when unclear, write ADRs on the user's
  decision. It never changes code or tests — only the runner implements. Do not edit files listed in
  `Berührt` of an idea that is `In Arbeit`.

### Runner settings

Read by `docs/ideas/RUNNER.md`. Keep them current.

| Setting | Value |
|---|---|
| ADR folder | `docs/adrs/` |
| Backlog ADRs | runner: [ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md), director: [ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md), parallel waves + lock: [ADR 0006](docs/adrs/0006-runner-parallel-waves-and-lock.md) |
| Safety net | git, branch `main`: the runner commits its work (`Idee NNNN: …`, see "Commits"), never pushes — pushing is the user's job |
| When unclear | first look how Triathlonium / ChristmasMarket (`~/code/devland/`) solve it and follow that (say so in `## Umsetzung`); only then `Klärung nötig` (user, 2026-12-10) |
| Commits (git) | "commit early, commit often": several small commits per idea are fine, each naming the idea (user, 2026-12-10) |
| Self-test | research ideas: none · page: `test -s index.html && python3 -c "import html.parser,sys; html.parser.HTMLParser().feed(open('index.html').read())"` |

Files: `.claude/commands/runner.md` (`/runner`), `.claude/statusline.py` + `.claude/settings.json`
(status line, writes `.runner/limits.json`), `.runner/` (usage + per-idea backup),
`CLAUDE.md` (imports this file).
