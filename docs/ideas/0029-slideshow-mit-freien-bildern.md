# 0029: Slideshow mit weiteren freien Bildern (CC BY)

Status: Agent Ready · Value: 6 · Stand: 2026-12-10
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

(trägt der Runner ein)
