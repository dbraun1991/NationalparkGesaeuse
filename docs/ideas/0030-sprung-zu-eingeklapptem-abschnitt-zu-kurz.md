# 0030: Sprung zu eingeklapptem Abschnitt landet zu kurz

Status: Umgesetzt · Value: 4 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0025
Berührt: index.html (JS „Idee 0022“, Klick-Handler/`oeffne`)
Konflikte: –
Hängt ab von: –

## Idee

Beobachtet in Headless-Chrome (1280 × 800): Klick auf den Navigationslink „Umkreis“, während #umkreis eingeklappt ist,
klappt den Abschnitt auf, aber die Seite bleibt ca. 800 px vor dem Ziel stehen (Abschnittskopf unten im Fenster statt oben).
Mit der Seite vor Idee 0025 (Commit aa4a9c7) genauso — liegt also nicht an der Sidebar.

Vermutung (nicht geprüft): Das Aufklappen löst per `requestAnimationFrame` ein `resize` aus, die Karten passen sich an,
und das bricht das weiche Scrollen (`scroll-behavior: smooth`) ab — oder das Scrollziel wurde vor dem Aufklappen berechnet.

## Akzeptanzkriterien

1. Klick auf einen Sidebar-/Nav-Link zu einem **eingeklappten** Abschnitt (z. B. „Umkreis“) klappt ihn auf, und danach steht der
   **Abschnittskopf oben im Fenster** (höchstens 80 px Abstand vom oberen Rand), bei 1280 × 800 und 390 × 844.
2. Gilt auch für Links innerhalb der Seite und für Aufruf mit Hash (`index.html#umkreis` beim Laden).
3. Weiches Scrollen bleibt, wo es heute ist. Bei `prefers-reduced-motion` springt die Seite direkt.
4. Die Ursache steht in `## Umsetzung` (die Vermutung oben ist ungeprüft).
5. Selbsttest grün. Nachweis im headless Chrome (dort ist es reproduzierbar): Position des Abschnittskopfs vor/nach dem Fix.

## Offene Fragen

– (Reproduzierbar in Headless-Chrome. Das reicht als Testumgebung, sagt die Hauptsitzung.)

## Umsetzung

Runner, 2026-12-10.

**Ursache (gemessen, die Vermutung oben war falsch):** Das Aufklappen und das `resize` sind nicht schuld. Der Browser legt das
Scrollziel beim Klick fest: scrollY 10 723 = Lage von `#umkreis` zu diesem Zeitpunkt. Während des weichen Scrollens laden die Fotos
mit `loading="lazy"` oberhalb des Ziels (Johnsbach, Nordwände, Stiftsbibliothek). Sie hatten **kein `width`/`height`**, nahmen also
erst nach dem Laden Platz ein und schoben alles darunter nach unten: bei 1280 px um 832 px (2 × 416 px, `max-height: 26rem`),
bei 390 px um 708 px (3 × 236 px). Genau so weit lag der Abschnitt danach unter dem Fensterrand. Das betraf jeden Sprung nach
unten an noch nicht geladenen Fotos vorbei, nicht nur eingeklappte Abschnitte.

**Geändert:** `index.html`
- `width`/`height` (echte Pixelmaße der 1280er-Dateien aus 0034) an den drei Fotos und am ersten Kopfbild. CSS `figure img` bekommt
  `height: auto`, so reserviert der Browser das Seitenverhältnis vor dem Laden. Das Kopfbild behält seine eigene Regel (`height: 100%`).
- `@media (prefers-reduced-motion: reduce) { html { scroll-behavior: auto; } }`: Dann springt die Seite direkt.
- Das JS aus 0022 (`oeffne`) blieb unverändert, es war richtig.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP)**, Abstand des Abschnittskopfs vom oberen Fensterrand nach dem Sprung.
Vorher: 832 px (1280) bzw. 708 px (390).

| Fall | 1280 × 800 | 390 × 844 |
|---|---|---|
| Nav-Link „Umkreis“ (eingeklappt) | 56 px ✔ | 56 px ✔ |
| Link in der Seite („Alles auf der Karte“ → `#karte`) | 56 px ✔ | 56 px ✔ |
| Laden mit `#umkreis` (klappt auf) | 56 px ✔ | 56 px ✔ |
| Nav-Link „Bist du dabei?“ (letzter Abschnitt, Seitenende) | 0 px ✔ | 0 px ✔ |
| dasselbe mit `prefers-reduced-motion` | 56 px, nach 100 ms schon am Ziel (direkt) ✔ | 56 px ✔ |

Weiches Scrollen bleibt ohne Reduced Motion (`scroll-behavior: smooth`, nach 100 ms noch unterwegs).
