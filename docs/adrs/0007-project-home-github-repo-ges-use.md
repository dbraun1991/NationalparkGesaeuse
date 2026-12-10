# ADR 0007: Project moves into the GitHub repo `Ges-use`, published with GitHub Pages

Status: Superseded by [0009](0009-project-home-github-repo-nationalparkgesaeuse.md) · Date: 2026-12-10

## Context
The project lives in `~/code/devland/urlaub_gesäuse` without git. The user created the GitHub repo
`dbraun1991/Ges-use` (cloned to `~/code/devland/Ges-use`, initial commit with README and MIT LICENSE) and
asked, 2026-12-10: „please copy all relevant into gesäuse and make it github ready like the other pages.
thats a runner task“. The other pages (e.g. ChristmasMarket) are static sites in git, deployed by a GitHub
Actions workflow to GitHub Pages, and carry their docs, ADRs, idea backlog and runner setup in the repo.

## Decision
- `~/code/devland/Ges-use` becomes the project's home: everything relevant (page, `vendor/`, `start.sh`,
  docs, ideas, ADRs, runner setup) is copied there. `.runner/` stays out (gitignored).
- The page is published with GitHub Pages via a workflow like ChristmasMarket's
  (`.github/workflows/deploy-pages.yml`, push to `main`), publishing only the page and what it needs
  (`index.html`, `vendor/`). Expected URL: https://dbraun1991.github.io/Ges-use/
- From then on the project is a git project: the runner commits each idea, the user pushes.
- `urlaub_gesäuse` stays as a read-only archive with a pointer to the new home; it is not deleted.

## Consequences
- On https, OpenStreetMap tiles load without `start.sh`; `start.sh` stays for local viewing.
- The repo is public: research, ideas and ADRs become visible. They contain no personal data besides
  the start town (Duisburg) and the copyright name already in LICENSE.
- New sessions (main and runner) must be started in `~/code/devland/Ges-use`.
- One-time manual step for the user: Settings → Pages → Source: GitHub Actions, then push.
