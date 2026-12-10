# ADR 0009: Project moves to the GitHub repo `nationalparkGesaeuse`

Status: Accepted · Date: 2026-12-10 · Supersedes: [ADR 0007](0007-project-home-github-repo-ges-use.md)

## Context
ADR 0007 made `dbraun1991/Ges-use` the project home, published at https://dbraun1991.github.io/Ges-use/.
The user created the repo `dbraun1991/nationalparkGesaeuse` and asked, 2026-12-10, to move everything there
"damit der link besser ausschaut" (so the link looks better), token-saving, pushed right away.

## Decision
- `~/code/devland/nationalparkGesaeuse` (remote `git@github.com:dbraun1991/nationalparkGesaeuse.git`, branch `main`)
  is the project's home. It was cloned from `Ges-use` with the full history; the repo's start commit
  (README, LICENSE) was merged in, keeping our versions.
- Everything else from ADR 0007 stays: GitHub Pages via `.github/workflows/deploy-pages.yml`, runner commits, the user
  pushes. New URL: https://dbraun1991.github.io/nationalparkGesaeuse/
- All current pointers (page links to research on GitHub, README, AGENTS.md, status-line path in `.claude/settings.json`)
  name the new repo. Historical ideas and ADRs keep the old name as written then.
- `Ges-use` (local folder and GitHub repo) stays as an archive and is not deleted.

## Consequences
- New sessions (main and runner) start in `~/code/devland/nationalparkGesaeuse`.
- One-time manual step for the user: in the new repo, Settings → Pages → Source: GitHub Actions.
- The old Pages URL keeps showing the last pushed state of `Ges-use` until the user disables or archives it.
