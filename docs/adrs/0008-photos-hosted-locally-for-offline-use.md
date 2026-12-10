# ADR 0008: Photos are hosted in the repo (with mobile sizes) for offline use; map tiles stay online

Status: Accepted · Date: 2026-12-10

## Context
The page is meant both for pitching the week to friends and for looking things up during the holiday
(idea 0008). The UI/UX analysis (idea 0028, finding B17) found that all photos are hot-linked from
Wikimedia Commons (`upload.wikimedia.org`, 1280 px thumbnails) and the map tiles come from OpenStreetMap.
Mobile reception in the Gesäuse is patchy (`docs/recherche/klettern.md`), so without network the page shows
text and pins on a grey map, but no photos. Finding B16 adds that phones load 1280 px images (≈ 2.3 MB for six).

Options offered to the user (idea 0034): a) only a hint "open before / save as PDF", b) photos into the repo plus
the hint, c) a service worker caching page, photos and viewed tiles. The user chose **b**, 2026-12-10.

## Decision
- All photos used by the page are copied into the repo (`img/`), taken from the Commons thumbnails, in a
  phone size and a desktop size (e.g. 640 and 1280 px wide), referenced with `srcset`/`sizes`. No editing of
  the image content (only scaling, as Commons does).
- Only freely licensed photos (CC BY, CC BY-SA, CC0/public domain), as before (idea 0029). Attribution stays
  visible on the page; `docs/recherche/bilder.md` lists per file: local path, Commons file page, author, license.
- The GitHub Pages workflow publishes `img/` along with `index.html` and `vendor/`.
- The page shows a short hint: open it once with network before the trip, or save it as PDF (print view, idea 0042).
- Map tiles stay online from OpenStreetMap. No tile pre-fetching, no service worker (OSM tile usage policy,
  effort). This can be revisited by a new ADR.

## Consequences
- The page no longer depends on Wikimedia for photos. Repo size grows (estimate: a few MB).
- Idea 0041 (srcset) is implemented with the local files instead of Commons thumbnails.
- Adding a new photo means adding files to `img/` and a row to `bilder.md`. Copying a non-free image is excluded.
- Offline, the maps still show only pins and legend on grey; the PDF hint covers that.
