# 0027: Tag „leicht“ grün einfärben (Vom Spaziergang bis zum Gipfeltag)

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (CSS `.tag`, Abschnitt „Vom Spaziergang bis zum Gipfeltag“)
Konflikte: – (0025, 0026 berühren ebenfalls index.html → nacheinander)
Hängt ab von: Idee 0024 (Umzug zuerst; umsetzen in ~/code/devland/Ges-use)

## Idee

Diktat (wörtlich): „Vom Spaziergang bis zum Gipfeltag: leicht soll eine grünere farbe als tag erhalten“

Heute: `leicht` und `mittel` haben dasselbe Blau (`.tag`), `schwer` ist orange (`.tag.stark`).

## Akzeptanzkriterien

- Das Tag „leicht“ bekommt eine **grüne** Variante (z. B. `.tag.leicht`, Farben aus `--wald` / `--latsche`
  abgeleitet), klar unterscheidbar von „mittel“ (blau) und „schwer“ (orange).
- Kontrast Text/Hintergrund mindestens WCAG AA (4,5:1).
- Gilt für jedes „leicht“-Tag auf der Seite (heute nur eines), andere Tags unverändert.
- Self-Test grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- CSS: neue Variante `.tag.leicht { background: #e4eed6; color: var(--wald); }` — Text Waldgrün, Hintergrund ein heller
  Ton aus `--latsche` (#a3b86c aufgehellt). Kommentar „Idee 0027“.
- HTML: das einzige „leicht“-Tag (Lettmair Au &amp; Weidendom) hat jetzt `class="tag leicht"`. Andere Tags unverändert.

**Selbsttest:** grün.

**Kriterien:**
- Grün, klar unterscheidbar von „mittel“ (blau) und „schwer“ (orange): Headless-Chrome, berechnete Farben
  leicht `rgb(228,238,214)/rgb(47,90,69)`, mittel `rgb(215,236,242)/rgb(31,122,153)`, schwer `rgb(243,226,210)/rgb(181,101,29)`,
  Screenshot angesehen. ✔
- Kontrast nach WCAG-Formel: **6,56:1** (≥ 4,5:1). ✔
- Nur das eine „leicht“-Tag auf der Seite (`grep`), andere Tags unverändert. ✔

**Nebenbefund (nicht geändert, Kriterium „andere Tags unverändert“):** „mittel“ (Ennsblau auf `--enns-hell`) hat nur
3,99:1 und „schwer“ (`--warn` auf #f3e2d2) 3,43:1 — beide unter AA für kleinen Text. Das bewertet die UI/UX-Analyse (Idee 0028).
