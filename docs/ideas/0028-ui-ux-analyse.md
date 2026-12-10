# 0028: UI/UX-Analyse der Page

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: docs/analyse/ui-ux.md (neu), docs/ideas/ (neue Rohideen)
Konflikte: –
Hängt ab von: Idee 0024 (Umzug zuerst; umsetzen in ~/code/devland/Ges-use), 0025, 0026, 0027, 0029 (Analyse soll den Stand danach bewerten)

## Idee

Diktat (wörtlich): „eine UI/UX analyse soll erstellt werden“

Zweck der Page: die Woche den Freunden pitchen und im Urlaub nachschlagen.

## Akzeptanzkriterien

- Bericht `docs/analyse/ui-ux.md` (deutsch). Die Page selbst wird **nicht** geändert.
- Angesehen über `./start.sh` in mindestens zwei Breiten (Desktop ca. 1280 px, Handy ca. 390 px),
  wenn möglich mit Screenshots (Browser-Werkzeug); sonst aus dem Quelltext, und das wird gesagt.
- Themen: erster Eindruck / Pitch-Wirkung, Informationsarchitektur und Reihenfolge der Abschnitte,
  Navigation (Sidebar, Einklappen), Lesbarkeit und Typografie, Farben und Kontraste (WCAG AA),
  Tastatur und Screenreader (Fokus, aria, Alternativtexte), Karten und Tabelle auf dem Handy,
  Ladezeit (Bildgrößen, externe Quellen), Druck/Offline.
- Jeder Befund: was, wo (Abschnitt/Selektor), warum es stört, Vorschlag, Priorität (hoch/mittel/niedrig),
  geschätzter Aufwand. Am Anfang eine Kurzfassung mit den 5 wichtigsten Punkten.
- Die Befunde mit Priorität hoch und mittel legt der Runner zusätzlich als **Rohideen** an
  (je eine Datei, Status Rohidee, Value leer, Quelle „Runner, 2026-…, bei Idee 0028“). Value und
  Agent Ready setzt die Hauptsitzung.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Neu:** `docs/analyse/ui-ux.md` — Bericht (deutsch), Stand nach 0025, 0026, 0027, 0029 (Commit `8844bce`).
Die Page wurde **nicht** geändert.

**Wie angesehen:** lokaler Server Port 8768 (wie `./start.sh`) + Headless-Chrome über das DevTools-Protokoll:
Ganzseiten-Screenshots bei 1280 px und 390 px (alle Abschnitte angesehen), Messungen im Browser (Überschriften, `alt`,
geladene Dateien/Größen, Zielgrößen, Fokus-Regeln), Druck als PDF (19 Seiten, ohne Hintergründe), Kontraste nach
WCAG-Formel aus den CSS-Farben. Nicht geprüft: echter Screenreader, echtes Handy, Safari/Firefox — steht im Bericht.

**Kriterien:**
- Bericht deutsch, Page unverändert. ✔
- Zwei Breiten mit Screenshots (Browser-Werkzeug: Headless-Chrome). ✔
- Alle Themen: Pitch-Wirkung, Informationsarchitektur, Navigation, Lesbarkeit, Kontraste, Tastatur/Screenreader,
  Karten/Tabelle auf dem Handy, Ladezeit, Druck/Offline. ✔
- Jeder Befund mit was, wo, warum, Vorschlag, Priorität, Aufwand; Kurzfassung mit den 5 wichtigsten Punkten oben. ✔ (18 Befunde)
- Befunde hoch/mittel als Rohideen: **0033–0042** (10 Dateien, Value leer, Quelle „Runner, 2026-12-10, bei Idee 0028“);
  B12 (Pause-Knopf) verweist auf die schon vorhandene Rohidee 0043 (Slideshow-Pause-Knopf; zuerst 0031, von der Hauptsitzung wegen Doppelnummer umbenannt). ✔

**Hinweis:** Die Rohideen waren zuerst als 0032–0041 angelegt; weil die Hauptsitzung während des Laufs 0031 und 0032
(Karten-Checkboxen, Routen-Tooltip) angelegt hatte, vor dem Commit auf 0033–0042 verschoben.
