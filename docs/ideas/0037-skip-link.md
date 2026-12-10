# 0037: „Zum Inhalt springen“-Link

Status: Umgesetzt · Value: 4 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B7)
Berührt: index.html (Seitenanfang, `<main>`)
Konflikte: –
Hängt ab von: –

## Idee

Per Tastatur kommen vor dem ersten Inhalt 11 Slideshow-Elemente und 12 Nav-Links. WCAG 2.4.1 verlangt einen Weg, Wiederholtes zu überspringen.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: klein. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

1. Erstes fokussierbares Element der Seite: Link **„Zum Inhalt springen“**, nur bei Fokus sichtbar (sonst visuell versteckt, nicht `display:none`).
2. Ziel ist `<main id="inhalt">` (bzw. der erste Abschnitt nach dem Kopf, damit Slideshow und Sidebar übersprungen werden). Das Ziel
   bekommt `tabindex="-1"`, damit der Fokus wirklich dort landet.
3. Gut lesbar (Kontrast AA), liegt bei Fokus über Kopfbild und Sidebar.
4. Selbsttest grün. Im headless Browser: einmal Tab → Link sichtbar; Enter → nächster Tab landet im Inhalt, nicht in der Slideshow.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- Erstes Element im `<body>`: `<a class="skip-link" href="#inhalt">Zum Inhalt springen</a>`. Ohne Fokus liegt er bei `top: -10rem`
  außerhalb des Bildes (kein `display:none`). Mit Fokus: oben links, weiß mit Rand in `--enns-text`, Text `--nacht` (≈ 14:1),
  `z-index: 2000` über Kopfbild, Slideshow-Steuerung und Sidebar.
- Ziel `<main id="inhalt" tabindex="-1">`, damit Slideshow und Sidebar übersprungen werden. `main:focus` ohne Umriss
  (der Fokus soll nur dort landen, nicht sichtbar rahmen).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP) und echten Tastendrücken (`Input.dispatchKeyEvent`), 1280 und 390 px:**
1. Erster Tab → Fokus auf „Zum Inhalt springen“, sichtbar bei 10 px von oben. ✔
2. Enter → `document.activeElement` = `MAIN#inhalt`. ✔
3. Bei Fokus liegt der Link zuoberst (`elementFromPoint` trifft den Link, nicht Kopfbild oder Steuerung), Kontrast AA. ✔
4. Nächster Tab → Knopf „Die Woche auf einen Blick“ in `main`, nicht in der Slideshow. ✔ (Screenshot 390 px)
