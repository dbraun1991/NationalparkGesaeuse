# UI/UX-Analyse der Pitch-Page

Erstellt vom Runner für [Idee 0028](../ideas/0028-ui-ux-analyse.md), **2026-12-10**. Bewertet wird der Stand nach den
Ideen 0025 (Sidebar), 0026 (Bewertungsskalen), 0027 (Tag „leicht“) und 0029 (Slideshow), Commit `8844bce`.
Die Page selbst wurde dafür **nicht** geändert.

**Zweck der Page:** die Woche den Freunden pitchen — und im Urlaub nachschlagen.

**Wie angesehen:** `index.html` über einen lokalen Server auf Port 8768 (wie `./start.sh`, nur ohne Browser-Öffnen) in
Headless-Chrome, gesteuert per DevTools-Protokoll:
- Ganzseiten-Screenshots bei **1280 px** (Seite 11.793 px hoch) und **390 px** (Handy, 18.581 px hoch), alle Abschnitte angesehen;
- Messungen im Browser (Überschriften, `alt`, geladene Dateien und Größen, Zielgrößen, Fokus-Regeln, Karten-Attribute);
- Druckansicht als PDF (Chrome-Standard „ohne Hintergrundgrafiken“, 19 Seiten);
- Kontraste nach der WCAG-Formel aus den CSS-Farben berechnet (Text auf Fotos nur geschätzt).

Nicht geprüft: echter Screenreader, echtes Handy (Touch, Netz), Safari/Firefox. Ladezeiten über lokalen Server ohne
Kompression — Größen sind Übertragungsgrößen der Bilder von Wikimedia.

---

## Kurzfassung — die 5 wichtigsten Punkte

1. **Der Pitch endet ohne Antwortweg** (hoch). „Bist du dabei?“ fragt, aber es gibt keinen Knopf, keinen Kontakt, keine
   Frist. Wer überzeugt ist, weiß nicht, wie und bis wann er zusagt.
2. **Im Urlaub ohne Netz bleibt vieles leer** (hoch). Fotos (Wikimedia) und Kartenkacheln (OSM) kommen aus dem Netz; laut
   eigener Recherche ist der Handyempfang im Gesäuse lückenhaft. Gerade die Karte — das wichtigste Nachschlagewerkzeug — fehlt dann.
3. **Auf dem Handy ist die Seite sehr lang** (mittel): ca. 18.600 px ≈ 22 Bildschirmhöhen, nur „Umkreis“ ist eingeklappt.
   Es fehlt ein knapper Überblick „die Woche auf einen Blick“ ganz oben.
4. **Druck/PDF ist in Teilen unlesbar** (mittel): Kopf, „Anreise“ und „Bist du dabei?“ haben hellen Text, der ohne Hintergrund
   auf weißem Papier fast verschwindet; Überschriften bleiben allein am Seitenende stehen.
5. **Mehrere Farbpaare unter WCAG AA** (mittel): Tags „mittel“ 3,99:1 und „schwer“ 3,43:1, Links in Ennsblau auf Kalk 4,09:1,
   „Alpin“-Beschriftung in der Tabelle 3,97:1.

## Was schon gut ist

- **Erster Eindruck stark:** großes Kopfbild mit wechselnden Motiven, klarer Titel, Datum und „ab Duisburg mit dem Auto“ sofort
  sichtbar; die Fakten-Zeilen (2.369 m, 3 Klettergärten, 0 Aufstiegshilfen) machen neugierig.
- **Ehrlichkeit:** Quellen unter jedem Abschnitt, ⚠️ und „k. A.“ statt erfundener Zahlen, Skalen jetzt ausdrücklich (0026).
- **Struktur:** nummerierte Abschnitte, Sidebar mit aktuellem Abschnitt (0025), einklappbare Abschnitte (0022),
  Landmarken `header`/`nav`/`main`/`footer`, `lang="de"`, alle 37 Bilder mit `alt`, Karten als `role="region"` mit Beschreibung.
- **Kein waagerechtes Scrollen** der Seite auf 390 px; die breite Tabelle scrollt in ihrem Rahmen.
- **Bewegung:** Überblendung und Auto-Wechsel respektieren `prefers-reduced-motion`.

---

## Befunde

Spalten: Priorität hoch / mittel / niedrig · Aufwand klein (< 1 h) / mittel (einige h) / groß.

### 1. Erster Eindruck / Pitch-Wirkung

**B1 — Kein Antwortweg am Schluss** · hoch · klein
- **Wo:** `#dabei` (`section.frage`).
- **Was / warum:** Die Frage „Bist du dabei?“ steht ohne Handlung da („Sag einfach Bescheid“). Ein Pitch lebt davon, dass Zusagen
  leicht sind. Ohne Frist zieht sich die Planung (Hütten, Unterkunft) hin.
- **Vorschlag:** ein deutlicher Knopf (z. B. Messenger-Gruppe, Umfrage-Link oder `mailto:`) plus „Zusage bis …“. Welcher Kanal,
  entscheidet der Nutzer.

**B2 — Kein Überblick „die Woche auf einen Blick“** · mittel · mittel
- **Wo:** zwischen Kopf und `#warum`.
- **Was / warum:** Wer nur 30 Sekunden schaut, sieht Titel und Motive, aber nicht, was man an den Tagen tut, was es ungefähr
  kostet und wo man schläft. Die Infos stehen verteilt in Klettern, Anreise, Gut zu wissen.
- **Vorschlag:** ein kompakter Block mit 4–6 Kacheln: Termin · Anreise und Kosten p. P. · Unterkunft · Tagesideen
  (Klettergarten / Mehrseillänge / Klettersteig / Ruhetag) · Wetter Mitte Juni — jeweils mit Sprung zum Abschnitt.

**B3 — Kicker im Kopf auf hellen Bildern schwer lesbar** · niedrig · klein
- **Wo:** `.kicker` (Latschengrün, .85rem, gesperrt) über dem Titel.
- **Was / warum:** Auf dunklem Grund 6,7:1, aber der Kicker liegt oberhalb des dunklen Verlaufs, wo Himmel/Fels hell sein kann
  (z. B. Planspitze, Ödstein). Auf dem Handy bricht er außerdem um („· Steiermark“ allein in Zeile 2).
- **Vorschlag:** Verlauf etwas höher ansetzen oder leichter Textschatten; auf dem Handy kürzer.

### 2. Informationsarchitektur und Reihenfolge

**B4 — Karte erst als Abschnitt 10** · niedrig · klein
- **Wo:** `#karte`.
- **Was / warum:** Für den Pitch ist die Reihenfolge (Warum → Klettern → … → Karte) gut. Beim Nachschlagen im Urlaub ist die Karte
  aber der häufigste Einstieg und liegt tief unten; die Sidebar hilft am Desktop, auf dem Handy erst nach Öffnen des Menüs.
- **Vorschlag:** in den Karten-Kacheln (Klettergärten, Klettersteige, Hütten) einen Link „auf der Karte“ — oder die Karte im
  Überblick (B2) verlinken.

**B5 — Überschriften springen von h2 auf h4** · niedrig · klein
- **Wo:** Karten-Titel `.card h4` direkt unter `h2` (z. B. `#klettersteige`, `#wandern`, `#mehr`).
- **Was / warum:** Screenreader-Nutzer navigieren über Überschriften; fehlende Ebenen irritieren.
- **Vorschlag:** `h3` mit gleicher Optik oder eine (visuell versteckte) `h3` je Kartengruppe.

### 3. Navigation (Sidebar, Einklappen)

**B6 — Handy: sehr lange Seite, fast alles offen** · mittel · mittel
- **Wo:** ganze Seite bei 390 px (ca. 18.600 px); `ZU_BEIM_LADEN = ['umkreis']`.
- **Was / warum:** Zum Nachschlagen muss man viel scrollen; Einklappen gibt es, wird aber nur für einen Abschnitt genutzt.
  Lange Quellenzeilen und Legenden (Karte: 36 Einträge) verlängern zusätzlich.
- **Vorschlag:** auf dem Handy Legende und Quellen hinter „mehr anzeigen“ (`<details>`); ggf. Startzustand „zu“ für weitere
  Abschnitte nur auf schmalen Bildschirmen — oder B2 als Inhaltsverzeichnis mit Zusammenfassung.

**B7 — Kein „Zum Inhalt springen“** · mittel · klein
- **Wo:** Seitenanfang.
- **Was / warum:** Per Tastatur kommen vor dem ersten Inhalt 11 Slideshow-Elemente (‹, 9 Punkte, ›) und 12 Nav-Links. WCAG 2.4.1.
- **Vorschlag:** sichtbarer-bei-Fokus Skip-Link als erstes Element, Ziel `<main id="inhalt">`.

**B8 — Sidebar ohne Abschnittsnummern** · niedrig · klein
- **Wo:** `nav.seitennav`.
- **Was / warum:** Im Inhalt tragen die Abschnitte „01 · …“ bis „11 · …“, in der Sidebar fehlen die Nummern; die Zuordnung
  „Klettern = 02“ geht verloren. Rein kosmetisch.
- **Vorschlag:** kleine Nummer vor jedem Eintrag.

### 4. Lesbarkeit und Typografie

**B9 — Kleine Sekundärtexte** · niedrig · klein
- **Wo:** `.meta` 13,6 px, `.quellen` 13,1 px, `.credit` 11,2 px, Legende der Mini-Balken.
- **Was / warum:** Kontrast ist ausreichend (5,4–6,4:1), aber auf dem Handy sind Quellenzeilen dichte Linkwolken mit kleinen
  Zielen (siehe B13).
- **Vorschlag:** `.meta` mind. 14 px; Quellen als Liste in `<details>` (passt zu B6).

**B10 — Kostenbalken: Betrag bricht um** · niedrig · klein
- **Wo:** `#anreise .kosten`, Spalte `4rem`: „ca. 139 €“ steht in zwei Zeilen (Desktop und Handy).
- **Vorschlag:** Spalte `auto`/`5rem` oder `white-space: nowrap`.

### 5. Farben und Kontraste (WCAG AA, 4,5:1 für normalen Text)

**B11 — Farbpaare unter AA** · mittel · klein

| Element | Farben | Kontrast |
|---|---|---|
| Tag „schwer“ (`.tag.stark`, `.tag.mobil`) | `--warn` #b5651d auf #f3e2d2 | **3,43:1** |
| Tag „mittel“ / Standard-`.tag` | `--enns` #1f7a99 auf `--enns-hell` #d7ecf2 | **3,99:1** |
| Art „Alpin“ in alpinen Tabellenzeilen | `--warn` auf #fbf4ec | **3,97:1** |
| Links im Fließtext auf Kalk-Abschnitten | `--enns` auf `--kalk` #ecebe6 | **4,09:1** |
| Chip „Alpin, mobile Sicherung“ | `--warn` auf Weiß | 4,34:1 |
| zum Vergleich: Tag „leicht“ (0027) | `--wald` auf #e4eed6 | 6,56:1 ✔ |

- **Warum:** Tags sind klein (12 px, Versalien) — gerade dort zählt Kontrast.
- **Vorschlag:** Textfarben je eine Stufe dunkler (z. B. Orange ≈ #8f4a10, Blau ≈ #17607a) oder Hintergründe heller; Farben in
  `:root` als eigene Variablen für Text auf hellem Grund.

### 6. Tastatur und Screenreader

**B12 — Slideshow ohne Pause-Knopf** · mittel · klein → schon als [Rohidee 0043](../ideas/0043-slideshow-pause-knopf.md) abgelegt.

**B13 — Kleine Bedienziele** · niedrig · klein
- **Wo:** Sortierknöpfe im Tabellenkopf 19 px hoch; Slideshow-Punkte 22 × 22 px; Quellenlinks.
- **Was / warum:** WCAG 2.5.8 (AA) verlangt 24 × 24 px oder genug Abstand; auf dem Handy daneben tippen ist leicht.
- **Vorschlag:** Kopfzellen-Knöpfe auf volle Zellhöhe, Punkte 24 px.

Sonst positiv: alle Knöpfe sind echte `<button>`, Klapp-Köpfe mit `aria-expanded`/`aria-controls`, Sortierung mit
`aria-sort`, Filter mit `aria-pressed`, Mini-Balken fokussierbar mit Tooltip, Slideshow mit `aria-roledescription`. Einzige
`outline: none`-Regel (`.klima svg .monat:focus`) hat einen sichtbaren Ersatz.

### 7. Karten und Tabelle auf dem Handy

**B14 — Routentabelle: Grad halb abgeschnitten** · mittel · mittel
- **Wo:** `table.routen` (`min-width: 50rem`) bei 390 px.
- **Was / warum:** Sichtbar sind Name, Art und der Anfang von „Grad“ — die wichtigste Spalte nach dem Namen ist abgeschnitten,
  Zustieg/Fahrt nur per Wischen. Die Spalte „Art“ wiederholt, was Filter-Chips und Zeilenfarbe schon zeigen.
- **Vorschlag:** auf schmalen Bildschirmen „Art“ ausblenden und „Grad“ direkt nach dem Namen; oder Name-Spalte sticky; oder
  Zeilen als Karten.

**B15 — Karte: Pins überlappen, Legende nicht mit Pins verbunden** · mittel · mittel
- **Wo:** `#karte-box` + Legende `.legende-gruppen` (36 Einträge), v. a. bei 390 px.
- **Was / warum:** Beim Startausschnitt liegen Johnsbach/Gstatterboden-Pins übereinander (Nummern unlesbar). Die Legende ist reiner
  Text — man kann nicht „Heßhütte“ antippen und sieht, wo sie ist.
- **Vorschlag:** Legenden-Einträge als Knöpfe, die zum Pin zoomen und das Popup öffnen; auf dem Handy etwas höherer Startzoom
  ins Tal oder Pins bei Überlappung leicht versetzen.

### 8. Ladezeit (Bildgrößen, externe Quellen)

**B16 — 1280-px-Bilder auch auf dem Handy** · mittel · klein
- **Wo:** alle Commons-Bilder (`/1280px-…`), Kopf-Slideshow, Figuren.
- **Was / warum:** Nach Durchscrollen bei 1280 px: 6 Wikimedia-Bilder = **ca. 2,3 MB** (je 210–430 kB); dazu OSM-Kacheln und
  Leaflet (ca. 160 kB). Auf dem Handy wird dieselbe Größe geladen, im Mobilnetz spürbar. Das Johnsbach-Foto (431 kB) lädt trotz
  `loading="lazy"` sofort, weil es nah am Kopf liegt — das ist in Ordnung.
- **Vorschlag:** `srcset`/`sizes` mit Commons-Thumbnails 640/960/1280 px; Kopfbild mit `fetchpriority="high"`.

**B17 — Ohne Netz keine Bilder und keine Karte** · hoch · mittel–groß
- **Wo:** externe Quellen `upload.wikimedia.org`, `tile.openstreetmap.org`.
- **Was / warum:** Im Urlaub (Netz lückenhaft) ist die Seite zum Nachschlagen da. Text und Leaflet sind lokal, aber Kartenkacheln
  und Fotos nicht; die Karte zeigt dann nur Pins auf grauem Grund.
- **Vorschlag (zur Entscheidung):** a) Hinweis „vorher einmal öffnen / als PDF speichern“, b) Bilder lokal in `docs/`/`img/`
  ablegen (Lizenzen erlauben es, Nachweis bleibt), c) Service Worker, der Seite, Bilder und die Kacheln des Tals cacht
  (OSM-Nutzungsregeln beachten: kein Massen-Vorabladen).

### 9. Druck / Offline-PDF

**B18 — Druckansicht in Teilen unlesbar** · mittel · klein
- **Wo:** `@media print` (nur Nav, Slideshow-Steuerung, Klapp-Pfeile geregelt).
- **Was / warum:** Chrome druckt standardmäßig ohne Hintergründe. Dann stehen der weiße Titel und Text im Kopf, der helle Text
  in `#anreise` (`section.dunkel`) und „Bist du dabei?“ grau-weiß auf weißem Papier. Überschriften bleiben allein am Seitenende
  („Duisburg → Gesäuse im Caddy“, „Alles nah beieinander“). 19 Seiten.
- **Vorschlag:** im Druck dunkle Abschnitte und Kopf mit dunklem Text auf Weiß, Kopfbild klein oder weg; `break-after: avoid`
  für Überschriften, `break-inside: avoid` für Karten-Kacheln; Quellen-URLs ggf. ausschreiben.

---

## Übersicht

| # | Befund | Priorität | Aufwand | Rohidee |
|---|---|---|---|---|
| B1 | Kein Antwortweg am Schluss | hoch | klein | [0033](../ideas/0033-pitch-antwortweg-am-schluss.md) |
| B17 | Ohne Netz keine Bilder und Karte | hoch | mittel–groß | [0034](../ideas/0034-offline-nutzung-im-urlaub.md) |
| B2 | Überblick „die Woche auf einen Blick“ | mittel | mittel | [0035](../ideas/0035-woche-auf-einen-blick.md) |
| B6 | Handy: sehr lange Seite | mittel | mittel | [0036](../ideas/0036-handy-seite-kuerzer.md) |
| B7 | Kein Skip-Link | mittel | klein | [0037](../ideas/0037-skip-link.md) |
| B11 | Kontraste unter AA | mittel | klein | [0038](../ideas/0038-kontraste-aa.md) |
| B12 | Slideshow ohne Pause-Knopf | mittel | klein | [0043](../ideas/0043-slideshow-pause-knopf.md) (schon da) |
| B14 | Routentabelle auf dem Handy | mittel | mittel | [0039](../ideas/0039-routentabelle-handy.md) |
| B15 | Karte: Überlappung, Legende ↔ Pins | mittel | mittel | [0040](../ideas/0040-karte-legende-mit-pins-verbinden.md) |
| B16 | Bildgrößen (srcset) | mittel | klein | [0041](../ideas/0041-bilder-srcset.md) |
| B18 | Druckansicht | mittel | klein | [0042](../ideas/0042-druckansicht-lesbar.md) |
| B3 | Kicker im Kopf | niedrig | klein | – |
| B4 | Karte spät | niedrig | klein | – |
| B5 | h2 → h4 | niedrig | klein | – |
| B8 | Sidebar ohne Nummern | niedrig | klein | – |
| B9 | Kleine Sekundärtexte | niedrig | klein | – |
| B10 | Kostenbalken bricht um | niedrig | klein | – |
| B13 | Kleine Bedienziele | niedrig | klein | – |
