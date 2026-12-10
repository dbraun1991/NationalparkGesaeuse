# 0029: Slideshow mit weiteren freien Bildern (CC BY)

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (Kopfbild `header.hero`, CSS, JS, „Bildnachweise“)
Konflikte: – (0025–0027 berühren ebenfalls index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0024 (Umzug zuerst; umsetzen in ~/code/devland/Ges-use)

## Idee

Diktat (wörtlich): „weitere Bilder in Slideshow hinzufügen immer mit "CC BY" und freie verfügbare bilder“

Heute gibt es keine Slideshow: ein Kopfbild (Hochtor) und drei Einzelfotos, alle von Wikimedia Commons,
direkt von `upload.wikimedia.org` (1280px-Thumbnails) geladen, mit Nachweis am Bild und unter „Bildnachweise“.
Triathlonium und ChristmasMarket haben auch keine Slideshow, es gibt also kein Vorbild.

## Akzeptanzkriterien

- **[Vorschlag]** Das Kopfbild wird zur **Slideshow**: das Hochtor bleibt das erste Bild, dazu **6–10 weitere**
  Gesäuse-Motive mit Abwechslung (Nordwände, Enns/Gesäuse-Eingang, Klettern am Fels, Klettersteig, Hütte/Alm,
  Admont, Lettmair Au, Wasserfall …).
- **Nur frei lizenzierte Bilder:** CC BY, CC BY-SA oder CC0/gemeinfrei, z. B. von Wikimedia Commons. Keine NC-, ND- oder
  unklaren Lizenzen, keine Bilder von Tourismus-Seiten. Lizenz auf der Dateiseite prüfen, nicht raten.
- **Immer mit Nachweis:** pro Bild Urheber, Lizenz (z. B. „CC BY 4.0“) mit Link zur Dateiseite. Der Nachweis ist
  sichtbar, solange das Bild zu sehen ist (wie heute `.credit`), und das Bild steht zusätzlich unter „Bildnachweise“.
  Wo die Lizenz es verlangt, steht auch „verändert“ (z. B. bei Zuschnitt).
- Jedes Bild hat einen deutschen `alt`-Text, der das Motiv beschreibt.
- Bedienung: weiter/zurück-Knöpfe und Punkte, per Tastatur und Wischen bedienbar; **[Vorschlag]** automatischer
  Wechsel ca. alle 6 s, pausiert bei Hover/Fokus und ist bei `prefers-reduced-motion` aus. Titel und Text im Kopf
  bleiben lesbar (Kontrast), Layout springt beim Wechsel nicht.
- Laden: Bilder wie heute als Commons-Thumbnails (≤ 1280 px), nur das erste sofort, die anderen verzögert
  (`loading="lazy"` oder erst bei Bedarf). Ohne JS ist das erste Bild normal zu sehen.
- Liste der Bilder mit Lizenz-Link auch in `docs/recherche/bilder.md` (neu) als Datenbasis.
- Self-Test grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Bilder:** 8 neue Motive + das Hochtor als erstes = 9 Bilder: Planspitze, Enns an der Lauferbauerbrücke, Wolfbauer-Wasserfall
mit Hochtor, Heßhütte, Ödstein aus dem Johnsbachtal, Grabneralm, Admont mit Hochtorgruppe, Hochtorgruppe von der Leobner Mauer.
Lizenzen aus den Commons-Metadaten der Dateiseiten (API `extmetadata`): CC BY-SA 4.0, CC BY-SA 3.0 AT, CC BY 2.0 — keine NC/ND.
Ein freies Foto mit **Kletterern oder Klettersteig** wurde nicht gefunden (Details und Ausschlüsse in `docs/recherche/bilder.md`).

**Geändert:**
- `index.html`, Kopf: statt eines `<img>` ein Stapel `<figure class="slide">` (`role="region"`, `aria-roledescription`),
  Bild 1 mit `src`, die anderen mit `data-src`; Nachweise als eigene Ebene `.credits` (je Bild ein `.credit`, nur der zum
  sichtbaren Bild ist offen); Steuerung oben rechts (‹ · 9 Punkte · ›), ohne JS `hidden`.
- CSS: Folien absolut übereinander (Kopfhöhe bleibt, kein Layoutsprung), Überblendung 0,9 s, aus bei `prefers-reduced-motion`;
  `header.hero .slide img { max-height: none }` gegen die globale `figure img`-Grenze; `touch-action: pan-y` fürs Wischen.
- JS (Block „Idee 0029“): weiter/zurück, Punkte (`aria-current`), Pfeiltasten in der Steuerung, Wischen ab 40 px,
  Auto-Wechsel alle 6 s, Pause bei Hover und Fokus im Kopf, kein Auto-Wechsel bei `prefers-reduced-motion`; lädt immer das
  gezeigte und das nächste Bild nach. `aria-live` nur bei Bedienung von Hand „polite“.
- Footer „Bildnachweise“: 8 neue Einträge mit Urheber, Lizenz, Link zur Dateiseite.
- Neu: `docs/recherche/bilder.md` — Liste aller Bilder mit Lizenz-Link (Slideshow + bisherige Einzelfotos), Ausschlüsse.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
- Hochtor zuerst, 8 weitere Motive mit Abwechslung. ✔ (Klettern/Klettersteig fehlt, s. o.)
- Nur freie Lizenzen, auf der Dateiseite (Metadaten) geprüft. ✔
- Nachweis: nach „weiter“ zeigt die Kopfzeile den Nachweis des neuen Bildes; alle stehen unter „Bildnachweise“. ✔
  „verändert“: nicht gesetzt — die Dateien werden nicht bearbeitet, der Ausschnitt entsteht nur per CSS wie beim bisherigen
  Kopfbild (begründet in `bilder.md`).
- Deutsche `alt`-Texte je Bild, nach Sichtung der Bilder geschrieben. ✔
- Bedienung: Knöpfe ✔, Pfeiltaste links ✔, Wischen (synthetisches Touch-Pointer-Event) ✔, Auto-Wechsel nach 6 s ✔,
  Pause bei Hover (7 s kein Wechsel) ✔ und bei Fokus ✔, `prefers-reduced-motion`: kein Wechsel, keine Überblendung ✔.
  Kopfhöhe bleibt gleich (704 px bei 1280 × 800), kein waagerechtes Scrollen (390 px). ✔
- Laden: beim Start 2 Bilder mit `src` (aktuelles + nächstes), weitere erst beim Weiterschalten. Ohne JS (Skripte aus):
  erstes Bild normal sichtbar, keine Steuerung. ✔
- `docs/recherche/bilder.md` neu. ✔

**Nicht geprüft:** echtes Wischen auf einem Handy, Screenreader-Ausgabe, Kontrast bei jedem einzelnen Bild (Verlauf wie
vorher; die hellen Himmel liegen oben, Text unten auf dem dunklen Verlauf). Kein Pause-Knopf — über WCAG 2.2.2 entscheidet
die Hauptsitzung (Rohidee 0043, zuerst als 0031 angelegt).
