# Architecture Decision Records (ADRs)

Hier stehen die wichtigen Entscheidungen des Projekts: Kontext, Entscheidung und Konsequenzen.
Die ADRs selbst sind auf Englisch geschrieben.
Eine akzeptierte ADR wird nicht umgeschrieben. Ändert sich etwas, entsteht eine neue ADR, und die
alte bekommt den Status „Superseded by NNNN“.

Format: `NNNN-kurzer-titel.md` mit Status, Context, Decision, Consequences.

| Nr. | Titel | Status |
|-----|-------|--------|
| [0001](0001-idea-backlog-with-runner-agent.md) | Ideen-Backlog mit Runner-Agent (`/runner`) | Accepted |
| [0002](0002-main-session-directs-the-backlog.md) | Hauptsitzung führt den Backlog (Value, Kriterien), schreibt keinen Code | Accepted |
| [0003](0003-travel-reference-duisburg-vw-caddy.md) | Reise-Referenz: Start Duisburg, Auto (VW Caddy) | Superseded by 0004 |
| [0004](0004-travel-reference-duisburg-gesaeuse-without-festival.md) | Gruppenplan nur Gesäuse (ohne Festival); Duisburg ↔ Gesäuse mit VW Caddy | Accepted |
| [0005](0005-interactive-map-leaflet.md) | Interaktive Karten mit Leaflet (lokal kopiert), wie Triathlonium | Accepted |
| [0006](0006-runner-parallel-waves-and-lock.md) | Runner may run parallel waves of sub-agents; one runner at a time (lock) | Accepted |
| [0007](0007-project-home-github-repo-ges-use.md) | Projekt zieht ins GitHub-Repo `Ges-use`, Veröffentlichung über GitHub Pages | Superseded by 0009 |
| [0008](0008-photos-hosted-locally-for-offline-use.md) | Fotos lokal im Repo (mit Handy-Größen) für Offline-Nutzung; Kartenkacheln bleiben online | Accepted |
| [0009](0009-project-home-github-repo-nationalparkgesaeuse.md) | Projekt zieht ins GitHub-Repo `nationalparkGesaeuse` (schönere URL) | Accepted |
