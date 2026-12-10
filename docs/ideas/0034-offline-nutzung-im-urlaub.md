# 0034: Seite im Urlaub ohne Netz nutzbar machen

Status: Umgesetzt · Value: 7 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B17)
Berührt: index.html (alle `<img>`, Slideshow, Hinweis), img/ (neu), docs/recherche/bilder.md, .github/workflows/deploy-pages.yml, AGENTS.md, README.md
Konflikte: –
Hängt ab von: –

## Idee

Fotos (Wikimedia) und Kartenkacheln (OSM) kommen aus dem Netz; im Gesäuse ist der Handyempfang lückenhaft (Recherche klettern.md). Ohne Netz zeigt die Karte nur Pins auf grauem Grund.

Priorität laut Analyse: **hoch**, geschätzter Aufwand: mittel–groß. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung des Nutzers (2026-12-10), festgehalten in [ADR 0008](../adrs/0008-photos-hosted-locally-for-offline-use.md):
Fotos lokal ins Repo mit Handy-Größen und dazu ein Hinweis. Kartenkacheln bleiben online, es gibt keinen Service Worker.
Idee 0041 (srcset) geht hierin auf.

1. Alle Fotos der Page (Slideshow und Einzelfotos) liegen in `img/`, aus den Commons-Thumbnails geladen, je in **640 px** und
   **1280 px** Breite (JPEG, sinnvoller Dateiname, z. B. `img/planspitze-640.jpg`). Der Bildinhalt wird nicht bearbeitet.
2. Alle `<img>` (bzw. Slideshow-Quellen) zeigen auf die lokalen Dateien, mit `srcset` (640w, 1280w) und passendem `sizes`.
   Das erste Kopfbild bekommt `fetchpriority="high"`, die anderen bleiben lazy. **Kein** Verweis mehr auf `upload.wikimedia.org`
   für Bilder. Die Links zur Commons-Dateiseite (Nachweis) bleiben.
3. Der Bildnachweis auf der Page bleibt unverändert sichtbar (Urheber, Lizenz, Link). `docs/recherche/bilder.md` bekommt je Bild
   eine Spalte „lokal“ mit den Pfaden. Es werden nur Bilder übernommen, deren freie Lizenz dort schon nachgewiesen ist.
4. `.github/workflows/deploy-pages.yml` kopiert `img/` mit nach `_site/`. In `AGENTS.md` (Struktur) und `README.md` steht `img/`.
5. Hinweis auf der Page (kurz, z. B. in „Gut zu wissen“ oder bei der Karte): „Im Gesäuse ist das Netz lückenhaft — Seite vor der
   Fahrt einmal öffnen oder als PDF speichern (Drucken → Als PDF). Die Karte braucht Netz.“
6. Gesamtgröße von `img/` in `## Umsetzung` (Richtwert unter 5 MB). Übertragene Bildgröße bei 390 px vorher/nachher messen.
7. Selbsttest grün. Im headless Browser: keine Anfrage an `upload.wikimedia.org`, alle Bilder laden über `./start.sh`,
   bei 390 px werden die 640er geladen.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`, `img/` (neu, 24 Dateien), `docs/recherche/bilder.md`, `.github/workflows/deploy-pages.yml`, `AGENTS.md`, `README.md`
- Alle 12 Fotos (9 Slideshow, 3 Einzelfotos) liegen in `img/` als `NAME-1280.jpg` (Commons-Thumbnail, Datei unverändert) und
  `NAME-640.jpg`. **Abweichung:** Commons liefert 640 px nicht mehr als Thumbnail (HTTP 400, nur Standardgrößen wie 500/960/1280).
  Die 640er sind deshalb lokal aus den 1280ern **nur verkleinert** (Pillow, Lanczos, JPEG-Qualität 82). Das entspricht ADR 0008
  („nur Skalierung, wie Commons es macht“), der Bildinhalt ist unverändert.
- Alle `<img>` zeigen auf `img/…` mit `srcset` (640w, 1280w). `sizes`: Kopf `100vw` (läuft auch neben der Sidebar über die volle Breite),
  Einzelfotos Inhaltsbreite, Johnsbach-Foto (rechte Spalte von `.zweispaltig`) etwa 45 %. Das erste Kopfbild hat `fetchpriority="high"`.
  Die übrigen Slides nutzen `data-src` + `data-srcset`; das JS aus 0029 setzt erst `srcset`, dann `src`. Die Einzelfotos bleiben `loading="lazy"`.
  Kein `upload.wikimedia.org` mehr in der Page, die Links zu den Commons-Dateiseiten bleiben.
- Hinweis `.offline-hinweis` oben in `#karte`: „Ohne Netz? Im Gesäuse ist das Netz lückenhaft — Seite vor der Fahrt einmal öffnen
  oder als PDF speichern (Drucken → Als PDF). Die Karte braucht Netz.“
- Workflow: `cp -r index.html vendor img _site/`. `AGENTS.md` (Struktur) und `README.md` nennen `img/`.
- `bilder.md`: neuer Absatz zur lokalen Ablage, Spalte „lokal“ in beiden Tabellen. Nur Bilder, deren Lizenz dort schon belegt war.

**Größe `img/`:** 5,5 MB (5 515 210 Byte), davon 640er 1,0 MB und 1280er 4,6 MB. Das liegt **knapp über dem Richtwert 5 MB**.
Die 1280er habe ich bewusst nicht neu komprimiert („Datei unverändert“). Falls das zu groß ist, wäre ein Umstieg auf Commons' 960 px
statt 1280 px denkbar (Hauptsitzung).

**Übertragene Bilddaten bei 390 px** (Startansicht, Klettern bis Karte gescrollt, eine Slide weiter; dieselben 6 Bilder):
vorher (1280er von Commons, gleiche Dateien wie jetzt die lokalen 1280er) ca. 2 068 KB → nachher 414 KB (640er).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP) über den lokalen Server (wie `./start.sh`):**
1. 12 Bilder je 640 und 1280 px in `img/`. ✔ (640 durch Verkleinern, s. o.)
2. `srcset`/`sizes`, `fetchpriority="high"` am ersten Kopfbild, 0 Anfragen an `upload.wikimedia.org`. ✔
3. Bildnachweise auf der Page unverändert, „lokal“-Spalte in `bilder.md`. ✔
4. Workflow, `AGENTS.md`, `README.md`. ✔
5. Offline-Hinweis bei der Karte. ✔
6. Größe und Übertragung vorher/nachher gemessen (s. o.). ✔ (Richtwert knapp überschritten)
7. 390 px: nur 640er geladen (auch Slideshow und ohne JS), 1280 px: 1280er (Johnsbach-Spalte 640er), keine kaputten Bilder. ✔
