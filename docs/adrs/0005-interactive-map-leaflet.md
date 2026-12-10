# ADR 0005: Interactive maps with Leaflet (vendored), like Triathlonium

Status: Accepted · Date: 2026-12-10

## Context
The pitch page's maps are built from OpenStreetMap tiles with own inline JS: no dragging, no zooming.
Earlier idea criteria (0008, 0017, 0018) said "no external library". User, 2026-12-10: „bitte die karte soft
draggable wie bei triathlonium sowie zoomanble, gruppen in gänze select/deselectable (bsw. klettern komplett
ausblenden)“. Triathlonium does this with Leaflet 1.9.4 (its ADR-0021). The main session chose the same
library instead of hand-written pan/zoom, because soft dragging (inertia), pinch zoom and bounds are already
solved there.

## Decision
- The maps on the page use **Leaflet 1.9.4** (exact version). Leaflet's JS and CSS (and its marker images,
  if used) are **copied into the project** (`vendor/leaflet-1.9.4/`, with its BSD-2 license file) and loaded
  from there: no CDN, no build step. This is the only exception to "no external library"; everything else
  stays vanilla JS inline.
- Behaviour follows Triathlonium: inertia dragging, zoom buttons and pinch zoom, mouse-wheel zoom only after
  a click into the map, `maxBounds` with viscosity so the map cannot be dragged far away, sensible min/max zoom.
- Tiles stay live from `tile.openstreetmap.org` under its usage policy (visible attribution, no prefetching);
  viewing locally needs `./start.sh` (idea 0015).

## Consequences
- Maps are usable on the phone and with dense pins.
- Updating Leaflet is a manual copy of a pinned version.
- When the page is shared later, the `vendor/` folder must be shipped with `index.html`.
