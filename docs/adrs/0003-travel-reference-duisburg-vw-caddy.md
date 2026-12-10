# ADR 0003: Travel planning assumes Duisburg as start and a VW Caddy as vehicle

Status: Superseded by [0004](0004-travel-reference-duisburg-gesaeuse-without-festival.md) · Date: 2026-12-09

## Context
Participants are not fixed yet (the plan is a pitch to friends). Travel times, costs and the
route still need one reference point. User, 2026-12-09: „Bitte von duisburg als referenc ausgehen und auto, vw caddy als theortischen reisewagen annehmen“

## Decision
- All travel research and the pitch page calculate from **Duisburg** (Germany) as start and end point.
- Mode of travel is **by car**; the reference vehicle is a **VW Caddy** (theoretical: a planning
  assumption, not a commitment).
- Route reference: Duisburg → Nova Rock (Nickelsdorf) → Gesäuse → Duisburg.

## Consequences
- Times, distances and costs in `docs/recherche/` and on the page refer to this reference;
  other start points or vehicles are at most mentioned as a side note.
- Seats and luggage space are limited by the Caddy (gear for climbing, festival and camping);
  research has to say how many people fit realistically.
- Changing the start point or vehicle means a new ADR superseding this one.
