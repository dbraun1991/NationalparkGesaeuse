# Ideen — Backlog

**Eine Idee pro Datei**, nummeriert wie die ADRs: `NNNN-kebab-case.md`, vier Stellen, nie
umnummeriert, neue Ideen bekommen die nächste freie Nummer. Ideen sind lebendige Dokumente.
Sobald etwas **entschieden** ist, kommt es als ADR nach [../adrs/](../adrs/) und wird hier nur
verlinkt.

**Schnell ablegen geht vor Vollständigkeit:** Eine Rohidee darf aus Titel, Kopf und ein paar
Stichpunkten bestehen.

## Wie der Backlog funktioniert

- `Value` (0–10, 10 = am wertvollsten) und `Agent Ready` setzt **du oder die Hauptsitzung** ([ADR 0002](../adrs/0002-main-session-directs-the-backlog.md)).
  Die Hauptsitzung tut das nur, wenn keine Frage offen ist, sonst fragt sie. Sie schreibt keinen Code.
- Vor `Agent Ready` braucht die Idee **Akzeptanzkriterien** („Was ist fertig?“), und
  alle Konflikte sind gelöst (`Konflikte: ADR … (…) — gelöst: …`).
- Der **Runner** (zweites Terminal, `/runner`, [ADR 0001](../adrs/0001-idea-backlog-with-runner-agent.md)) nimmt die Agent-Ready-Idee mit dem höchsten
  Value. Bei Gleichstand nimmt er die ältere. Er arbeitet eine nach der anderen, bis keine mehr übrig ist; unter 50 % Auslastung (5 h)
  auch bis zu drei gleichzeitig über Sub-Agents, wenn sie keine Datei gemeinsam haben. Es läuft immer nur ein Runner (Sperre `.runner/lock`).
  Protokoll: [RUNNER.md](RUNNER.md).
- Der Runner entscheidet nichts und schreibt keine ADRs. Bei offenen Fragen, Konflikten oder
  fehlenden Kriterien setzt er `Klärung nötig` und schreibt die Frage in die Idee. Ist der Test
  rot, setzt er seine Änderungen zurück und bricht den Lauf ab.
- Mit git committet er jede fertige Idee einzeln (pushen machst du); ohne git sichert er Dateien in `.runner/backup/`.
- Eine Idee, die von einer unfertigen Idee abhängt, wird übersprungen.
- Vor jeder neuen Idee prüft er die Auslastung (5 h unter 80 %, Woche unter 60 %), damit für
  die Hauptsitzung genug übrig bleibt.

**Status:** Rohidee → Agent Ready → In Arbeit → Umgesetzt · außerdem Klärung nötig, Verworfen.

```mermaid
stateDiagram-v2
  state "Agent Ready" as AgentReady
  state "In Arbeit" as InArbeit
  state "Klärung nötig" as Klaerung
  [*] --> Rohidee
  Rohidee --> AgentReady: du oder Hauptsitzung (Kriterien da, Konflikte gelöst)
  AgentReady --> Klaerung: Runner, offene Frage oder Konflikt
  AgentReady --> InArbeit: Runner nimmt sie
  InArbeit --> Umgesetzt: Test grün
  InArbeit --> Klaerung: Test rot, zurückgesetzt
  Verworfen
```

Ein Lauf des Runners:

```mermaid
flowchart TD
  S(["/runner"]) --> L{"Auslastung 5 h unter 80 %<br/>und Woche unter 60 %?"}
  L -- nein --> Z
  L -- ja --> W{"Agent-Ready-Idee übrig,<br/>deren Abhängigkeiten umgesetzt sind?"}
  W -- nein --> Z([Ende])
  W -- ja --> H["höchster Value,<br/>bei Gleichstand die ältere"]
  H --> K{"Frage, Konflikt oder<br/>fehlende Kriterien?"}
  K -- ja --> KN["Klärung nötig,<br/>Frage in die Idee"]
  KN --> W
  K -- nein --> U[umsetzen, Test]
  U -- grün --> G["Umgesetzt (git: Commit)"]
  G --> L
  U -- rot --> R["zurücksetzen, Klärung nötig"]
  R --> A([Lauf abgebrochen])
```

---

## Agent Ready

Alle berühren `index.html` → nacheinander. UI/UX-Befunde aus [docs/analyse/ui-ux.md](../analyse/ui-ux.md) (Idee 0028).

| # | Idee | Value | Hinweis |
|---|---|---|---|

## In Arbeit

| # | Idee | Value | Seit |
|---|---|---|---|

## Klärung nötig

| # | Idee | Value | Frage |
|---|---|---|---|

## Rohideen

| # | Idee | Value | Hinweis |
|---|---|---|---|

## Umgesetzt

| # | Idee | Value | Datum · Ergebnis |
|---|---|---|---|
| [0048](0048-chips-ganz-klickbar.md) | Chips ganz klickbar, Text nicht markierbar | 6 | 2026-12-10 · `user-select: none` auf `.gruppe-cb`/`.chip`; Klick mit 5 px Ziehen auf dem Text schaltet jetzt (vorher nicht), im Headless-Chrome geprüft |
| [0044](0044-ui-kleinigkeiten-aus-analyse.md) | UI-Kleinigkeiten aus der Analyse (Priorität niedrig) | 3 | 2026-12-10 · Kicker lesbar + einzeilig am Handy, Kartentitel h3 (0 Sprünge), Sidebar-Nummern, Sekundärtext 14/12 px, Beträge einzeilig, Bedienziele ≥ 24 px |
| [0047](0047-essen-einleitung.md) | Einleitung für den Essen-Abschnitt | 5 | 2026-12-10 · zwei Sätze `p.lead` („… mehr verdient als einen Müsliriegel …“), nur Inhalte aus dem Abschnitt |
| [0045](0045-slideshow-neue-reihenfolge.md) | Kopfbild-Slideshow: neue Reihenfolge, Admont zuerst | 6 | 2026-12-10 · Admont · Wasserfall · Leobner Mauer · Planspitze · Hochtor …; Nachweise, aria-label, Footer und bilder.md mitgezogen, Admont lädt sofort |
| [0046](0046-karte-in-den-ueberblick.md) | Karte nach oben in den Überblick „Auf einen Blick“ | 7 | 2026-12-10 · Gesäuse-Karte samt Filter/Legende unter den Kacheln, Abschnitt „Karte“ weg, Umkreis jetzt 10, Sidebar-Eintrag gestrichen; Touch: ein Finger scrollt die Seite |
| [0042](0042-druckansicht-lesbar.md) | Druckansicht lesbar machen | 4 | 2026-12-10 · @media print: dunkel auf Weiß überall, Kopfbild/Bedienelemente aus, Umbruchregeln, keine URLs; helle Texte im Druck 34 → 0, 23 Seiten |
| [0037](0037-skip-link.md) | „Zum Inhalt springen“-Link | 4 | 2026-12-10 · Skip-Link als erstes Element, Ziel `main#inhalt` (tabindex -1); Tab → Enter → Tab landet im Inhalt |
| [0036](0036-handy-seite-kuerzer.md) | Handy: Seite kürzer (Legenden, Quellen) | 4 | 2026-12-10 · Quellen als „Quellen (N)“-details, Orte-Legenden am Handy zu, Druck öffnet alles; 390 px −9,9 % (Richtwert −20 % verfehlt) |
| [0030](0030-sprung-zu-eingeklapptem-abschnitt-zu-kurz.md) | Sprung zu eingeklapptem Abschnitt landet zu kurz | 4 | 2026-12-10 · Ursache: lazy Fotos ohne width/height verschoben die Seite während des Scrollens; Maße ergänzt, Reduced Motion springt direkt; Kopf jetzt 56 px vom Rand |
| [0043](0043-slideshow-pause-knopf.md) | Pause-Knopf für die Kopfbild-Slideshow | 5 | 2026-12-10 · ⏸/▶ als erster Knopf, Pause hält bis „Abspielen“, Reduced Motion startet angehalten |
| [0040](0040-karte-legende-mit-pins-verbinden.md) | Karte: Legende mit Pins verbinden, Überlappung auf dem Handy | 5 | 2026-12-10 · Legenden-Orte als Knöpfe (Zoom + Popup + Gruppe einblenden), Handy-Start im Tal, nahe Pins ab Zoom 12 aufgefächert; 390 px: 68 → 0 Überlappungen |
| [0039](0039-routentabelle-handy.md) | Routentabelle auf dem Handy: Grad sichtbar | 5 | 2026-12-10 · < 700 px Spalte „Art“ aus, Name-Spalte sticky; Grad bei 390 px ganz sichtbar, Desktop unverändert |
| [0038](0038-kontraste-aa.md) | Kontraste auf WCAG AA bringen (Tags, Links, Alpin) | 5 | 2026-12-10 · `--enns-text` #17607a, `--warn-text` #8f4a10 für Text; seitenweite Prüfung: vorher 6 Paare unter AA, nachher 0 |
| [0034](0034-offline-nutzung-im-urlaub.md) | Seite im Urlaub ohne Netz: Fotos lokal mit Handy-Größen + Hinweis | 7 | 2026-12-10 · 12 Fotos in `img/` (640/1280, srcset), kein Wikimedia mehr, Hinweis bei der Karte; 5,5 MB, 390 px: 2 068 → 414 KB |
| [0033](0033-pitch-antwortweg-am-schluss.md) | Pitch: Antwortweg am Schluss („Bist du dabei?“) | 7 | 2026-12-10 · Box „Sag in unserer Gruppe Bescheid, ob du dabei bist.“ ohne Kontakt/Frist, Rücklink zum Überblick, druckfest |
| [0035](0035-woche-auf-einen-blick.md) | Überblick „die Woche auf einen Blick“ oben | 6 | 2026-12-10 · 5 Kacheln (Termin, Anreise & Kosten, Unterkunft, Tagesideen, Wetter) + „Alles auf der Karte“, nur Angaben von der Seite |
| [0032](0032-routen-tooltip-mehrzeilig.md) | Routen-Tooltip mehrzeilig (Verteilung als kleine Tabelle) | 5 | 2026-12-10 · Kopfzeile + Tabelle Farbfeld/Band/Zahl, ungefähr mit Zitat, alles k. A.; per DOM gebaut, bleibt im Viewport |
| [0031](0031-karte-gruppen-als-checkboxen.md) | Karte: Gruppen-Filter als Checkboxen | 6 | 2026-12-10 · Leiste unter beiden Karten mit 4 Checkboxen + Alle an/aus, synchron; Legende 4 Spalten (Klettersteig unter Standorte) |
| [0028](0028-ui-ux-analyse.md) | UI/UX-Analyse der Page | 6 | 2026-12-10 · docs/analyse/ui-ux.md, 18 Befunde (2 hoch, 9 mittel), Rohideen 0033–0042 |
| [0027](0027-tag-leicht-gruen.md) | Tag „leicht“ grün einfärben | 5 | 2026-12-10 · `.tag.leicht` Waldgrün auf hellem Latschen-Ton, 6,56:1 |
| [0029](0029-slideshow-mit-freien-bildern.md) | Slideshow mit weiteren freien Bildern (CC BY) | 6 | 2026-12-10 · 9 Commons-Bilder (CC BY / BY-SA, Lizenz aus Metadaten), Nachweis je Bild, Auto-Wechsel 6 s mit Pause, Lazy-Load, bilder.md; kein Kletterfoto gefunden |
| [0026](0026-bewertungssystem-explizit.md) | Bewertungssystem ausdrücklich nennen (UIAA?) | 7 | 2026-12-10 · Alle Quellen UIAA (nicht ausdrücklich genannt, keine französisch); Page nennt UIAA, „obl.“, Umrechnungshilfe, Schall-Skala für Klettersteige, Herkunft leicht/mittel/schwer |
| [0025](0025-navigation-als-sidebar.md) | Seiten-Navigation als Sidebar | 7 | 2026-12-10 · Ab 64rem sticky Sidebar mit aria-current, schmal Leiste mit Menü-Knopf, Druck ohne Nav |
| [0024](0024-umzug-ins-github-repo-ges-use.md) | Umzug ins GitHub-Repo `Ges-use`, GitHub-Pages-fertig (ADR 0007) | 8 | 2026-12-10 · Kopie + Pages-Workflow + README/AGENTS + Recherche-Links auf GitHub, kleine Commits, kein Push |
| [0023](0023-routen-verteilung-mini-balken.md) | Routen-Verteilung nach UIAA-Grad als Mini-Balken mit Tooltip | 6 | 2026-12-10 · Gestapelte Mini-Balken (bis 6 · 6+ bis 8- · ab 8 · k. A.), Laussa schraffiert als „ungefähr“, Tooltip bei Hover/Tippen/Fokus, aria-label, Legende |
| [0022](0022-abschnitte-einklappbar.md) | Abschnitte per Überschrift einklappbar, „Eine Autostunde weiter“ standardmäßig zu | 7 | 2026-12-09 · Alle 12 Abschnitte klappbar (Button + aria-expanded), #umkreis startet zu, Karte wird beim Aufklappen neu eingepasst |
| [0021](0021-karte-draggable-zoombar-gruppen-filter.md) | Karten verschiebbar/zoombar (Leaflet), Gruppen komplett ein-/ausblendbar, Base als 🏠 | 7 | 2026-12-09 · Beide Karten mit Leaflet (lokal): verschiebbar, zoombar, Haus für Base, Gruppen-Filter für beide Karten |
| [0011](0011-runner-sperre-gegen-parallele-laeufe.md) | Runner-Sperre gegen parallele Läufe | – | 2026-12-10 · RUNNER.md „Lock“, ADR 0006 (alle Projekte) |
| [0020](0020-mittlerer-umkreis-und-hoechste-berge.md) | Abschnitt „Im weiteren Umkreis“: bis Wien/Graz, höchste Berge der Bundesländer | 6 | 2026-12-09 · umkreis.md + Abschnitt „Im weiteren Umkreis“ mit Übersichtskarte |
| [0019](0019-klettersteige-eigene-gruppe.md) | Klettersteige als eigene Gruppe (Karte und Page) | 6 | 2026-12-09 · Klettersteige eigene Gruppe + eigener Abschnitt |
| [0018](0018-jahreswetter-widget.md) | Jahreswetter-Widget (Klimadiagramm) auf der Page | 6 | 2026-12-09 · Klimadiagramm GeoSphere 1991–2020 (Hall bei Admont) |
| [0017](0017-karte-farbig-nach-art-filter-nach-gruppe.md) | Karte: farbig nach Art, Filter nach Gruppe | 7 | 2026-12-09 · Karte: 39 Orte farbig nach Art, Schalter nach Gruppe |
| [0016](0016-spritkosten-benzin-7-5-liter.md) | Spritkosten neu: Benzin, 7,5 l/100 km | 7 | 2026-12-09 · Benzin 7,5 l/100 km: ca. 277 €, zu viert ca. 69 € p. P. |
| [0015](0015-start-sh-lokaler-server-fuer-karte.md) | start.sh: lokaler Server, damit die OSM-Karte lädt | 7 | 2026-12-09 · start.sh (Port 8768), README, file://-Hinweis |
| [0014](0014-sportklettern-sortierbare-liste.md) | Sportklettern im Fokus, getrennt von alpin, als sortierbare Liste | 8 | 2026-12-09 · klettern.md Tabelle mit Art, index.html sortierbare Liste + Filter |
| [0008](0008-pitch-page.md) | Pitch-Page „Eine Woche Gesäuse“ | 9 | 2026-12-09 · index.html, README „Ansehen“ |
| [0013](0013-recherche-zwischenstopps-rueckweg.md) | Recherche Zwischenstopps Rückweg (inkl. Freibad bei Fürth) | 6 | 2026-12-09 · docs/recherche/rueckweg-zwischenstopps.md |
| [0010](0010-recherche-wetter-und-naturschutz.md) | Recherche Wetter und Naturschutz-Einschränkungen | 7 | 2026-12-09 · docs/recherche/wetter-naturschutz.md |
| [0012](0012-recherche-anreise-duisburg-vw-caddy.md) | Recherche Anreise ab Duisburg mit VW Caddy | 8 | 2026-12-09 · docs/recherche/anreise-duisburg-caddy.md |
| [0009](0009-recherche-bogenschiessen.md) | Recherche Bogenschießen | 5 | 2026-12-09 · docs/recherche/bogenschiessen.md |
| [0006](0006-recherche-weitere-attraktionen.md) | Recherche weitere Attraktionen, örtliche Besonderheiten, Essen | 6 | 2026-12-09 · docs/recherche/attraktionen.md |
| [0007](0007-recherche-was-macht-gesaeuse-besonders.md) | Recherche: Was macht das Gesäuse besonders? | 7 | 2026-12-09 · docs/recherche/besonderheiten.md |
| [0005](0005-recherche-klettersteige-und-wandern.md) | Recherche Klettersteige und Wanderungen | 7 | 2026-12-09 · docs/recherche/klettersteige-wandern.md |
| [0003](0003-recherche-kletter-und-wanderfuehrer.md) | Recherche Kletter-, Klettersteig- und Wanderführer | 7 | 2026-12-09 · docs/recherche/fuehrer.md |
| [0004](0004-recherche-klettern-uiaa-5-8.md) | Recherche Klettern UIAA 5–6 (teils 7–8) | 8 | 2026-12-09 · docs/recherche/klettern.md |
| [0002](0002-recherche-nova-rock.md) | Recherche Nova Rock 2027 als Auftakt der Reise | 8 | 2026-12-09 · docs/recherche/nova-rock-2027.md · nur noch Hintergrund für den Termin (ADR 0004) |

## Verworfen

| # | Idee | Grund |
|---|---|---|
| [0041](0041-bilder-srcset.md) | Bilder kleiner fürs Handy (srcset) | aufgegangen in 0034 (Bilder lokal, ADR 0008) |

---

## Hintergrund (kein Backlog)

| Datei | Inhalt |
|---|---|
| [0001](0001-urlaub-gesaeuse-grundidee.md) | Grundidee Urlaub Gesäuse; aufgeteilt in 0002–0010, 0012, 0013 |
| [RUNNER.md](RUNNER.md) | Protokoll des Runner-Agenten (in allen Projekten gleich) |

## Vorlage

```markdown
# NNNN: Titel der Idee

Status: Rohidee · Value: – · Stand: YYYY-MM-DD
Quelle: Diktat YYYY-MM-DD / ADR … / Runner, YYYY-MM-DD, bei Idee NNNN
Berührt: – (Dateien, die eine Umsetzung ändert, z. B. index.html)
Konflikte: – (z. B. ADR 0002 (…) — gelöst: …)
Hängt ab von: – (z. B. Idee 0006)

## Idee

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
```
