# 0011: Runner-Sperre gegen parallele Läufe

Status: Umgesetzt · Value: – · Stand: 2026-12-10
Quelle: Runner, 2026-12-09, bei Idee 0002
Berührt: docs/ideas/RUNNER.md (Master in ~/code/devland/_vorlage/), ggf. .claude/commands/runner.md
Konflikte: –
Hängt ab von: –

## Idee

Am 2026-12-09 liefen zwei `/runner`-Sitzungen gleichzeitig. Beide haben Idee 0002 bearbeitet. Die eine hat die
Ergebnisdatei der anderen überschrieben (`docs/recherche/nova-rock-2027.md`), und der Umsetzungs-Text passte danach
nicht mehr zur Datei. Außerdem wird das Budget doppelt verbraucht.

RUNNER.md verlangt „strikt eine nach der anderen“, hat aber keine Sperre, die einen zweiten Lauf verhindert.

[Vorschlag] Lock-Datei `.runner/lock` (PID/Sitzung + Startzeit). Ist sie vorhanden und jünger als X, beendet sich ein
neuer Lauf sofort mit „Runner läuft bereits“. Beim Claim prüfen, ob der Status unmittelbar vorher noch `Agent Ready` war.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

Beantwortet 2026-12-10: Lock-Datei, verwaist nach 3 h; Änderung in `_vorlage` für alle Projekte.

- Lock-Datei oder anderer Mechanismus? Wie lange gilt ein verwaister Lock?
- Die Änderung betrifft RUNNER.md, also die Master-Kopie in allen Projekten. Passt das hier, oder gehört es in `_vorlage`?

## Umsetzung

2026-12-10, Hauptsitzung (Protokolländerung auf Wunsch des Nutzers, kein Code): Sperre `.runner/lock`
(Heartbeat, verwaist nach 3 h) plus erneute Statusprüfung beim Claim, zusammen mit parallelen Wellen
von bis zu 3 Sub-Agents unter 50 % Auslastung. In `_vorlage` und allen devland-Projekten,
hier [ADR 0006](../adrs/0006-runner-parallel-waves-and-lock.md), Abschnitte „Lock“ und „Parallel waves“ in RUNNER.md.
