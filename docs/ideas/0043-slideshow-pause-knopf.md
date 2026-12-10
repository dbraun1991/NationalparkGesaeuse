# 0043: Pause-Knopf für die Kopfbild-Slideshow

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0029
Berührt: index.html (Kopf `.slide-steuerung`, JS „Idee 0029“)
Konflikte: –
Hängt ab von: Idee 0029 (umgesetzt)

## Idee

Die Slideshow wechselt automatisch alle 6 s und pausiert nur bei Hover/Fokus (so verlangt in 0029). WCAG 2.2.2
(„Pausieren, Beenden, Ausblenden“) erwartet für automatisch bewegte Inhalte, die länger als 5 s laufen, eine Möglichkeit,
sie anzuhalten — üblich ist ein Pause/Abspielen-Knopf in der Steuerung. Auf dem Handy gibt es kein Hover.

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Der Auto-Wechsel bleibt (Idee 0029 wollte die Slideshow), dazu kommt ein Pause-Knopf.

1. In `.slide-steuerung` ein Knopf **Pause/Abspielen** (`<button>`, Symbol ⏸/▶ plus `aria-label` „Slideshow anhalten“/„… fortsetzen“,
   `aria-pressed` oder wechselndes Label). Erster Knopf der Steuerung, mindestens 24 × 24 px, Fokus sichtbar.
2. Pause hält den Auto-Wechsel an, bis wieder „Abspielen“ gedrückt wird. Danach lösen Hover und Fokus keinen Neustart mehr aus.
   Manuelles Blättern (‹ ›, Punkte) geht weiter.
3. Bei `prefers-reduced-motion` startet die Slideshow pausiert, und der Knopf zeigt ▶.
4. Selbsttest grün. Im headless Browser: Pause → nach 15 s gleiches Bild; Abspielen → Wechsel nach ca. 6 s.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (Kopf `.slide-steuerung`, CSS, JS „Idee 0029“)
- Neuer erster Knopf `.slide-pause` in `.slide-steuerung`: ⏸/▶ (mit `U+FE0E`, damit kein Emoji erscheint), `aria-label` wechselt
  zwischen „Slideshow anhalten“ und „Slideshow fortsetzen“. 32 × 32 px wie die anderen Knöpfe, gleicher Fokusring.
- JS: neuer Zustand `angehalten` (vom Knopf), getrennt von `pause` (Hover/Fokus aus 0029). `starte()` läuft nur, wenn keins von beiden
  gilt. Hover und Fokus können `angehalten` also nicht aufheben. Manuelles Blättern geht weiter und bleibt angehalten.
- Der Fokus auf dem Pause-Knopf selbst zählt nicht als Fokus-Pause. Sonst würde „Abspielen“ per Tastatur sofort wieder anhalten.
- `prefers-reduced-motion`: Die Slideshow startet angehalten, der Knopf zeigt ▶. Abspielen bleibt möglich (bewusste Wahl).
  Ändert sich die Einstellung, wird der Zustand neu gesetzt.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. Erster Knopf der Steuerung, 32 × 32 px, Label „Slideshow anhalten“. ✔
2. Pause → nach 15,5 s gleiches Bild (0 → 0). Danach „›“ → Bild 1, und es bleibt angehalten. ✔
3. Reduced motion (390 px): Knopf zeigt ▶, Label „Slideshow fortsetzen“. ✔
4. Abspielen (Fokus bleibt auf dem Knopf) → nach 6,6 s nächstes Bild (1 → 2). ✔
