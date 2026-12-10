# 0036: Handy: Seite kürzer (Legenden, Quellen, Einklappen)

Status: Umgesetzt · Value: 4 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B6, B9)
Berührt: index.html (CSS/JS Einklappen, Legenden, Quellenzeilen)
Konflikte: –
Hängt ab von: Idee 0031 und 0040 (berühren die Legende)

## Idee

Bei 390 px ist die Seite ca. 18.600 px lang (≈ 22 Bildschirme); nur „Umkreis“ startet zugeklappt. Legende (36 Einträge) und Quellenzeilen verlängern zusätzlich.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: mittel. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Abschnitte bleiben am Handy offen (sie tragen den Pitch). Gekürzt werden Legenden und Quellen.

1. **Quellenzeilen** unter den Abschnitten stehen auf **allen Breiten** in einem `<details>` mit Zusammenfassung „Quellen (N)“,
   standardmäßig zu, und aufgeklappt als Liste (ein Link pro Zeile, Ziel mind. 24 px hoch, siehe B13).
2. **Karten-Legende** (Gesäuse und Umkreis): unter 700 px standardmäßig zugeklappt hinter „Alle Orte anzeigen (N)“.
   Am Desktop offen wie heute. Die Filter-Checkboxen (0031) bleiben immer sichtbar.
3. Im Druck (0042) sind alle `<details>` offen.
4. Seitenhöhe bei 390 px vorher/nachher in `## Umsetzung` (Ziel: spürbar kürzer, Richtwert −20 %).
5. Selbsttest grün. Screenshot 390 px.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- Alle 10 Quellenzeilen (`<p class="quellen">Quellen: … · …`) sind jetzt `<details class="quellen">` mit „Quellen (N)“, auf allen
  Breiten zu. Aufgeklappt eine Liste mit einem Link pro Zeile (Ziel 24 px hoch). Die Zeile „Daten: GeoSphere …“ beim Klimadiagramm
  bleibt sichtbar, weil sie Lizenzhinweis und Nachweis der Diagrammdaten ist, keine Quellenzeile.
- Gesäuse-Legende und Umkreis-Liste stecken in `<details class="orte" open>` „Alle Orte anzeigen (N)“ (N per JS: 39 bzw. 15).
  Unter 700 px (`max-width: 43.74rem`, wie 0039) entfernt JS beim Laden `open`. Ohne JS bleibt alles offen. Die Checkbox-Leiste
  (0031) steht außerhalb und bleibt immer sichtbar.
- Druck: `beforeprint` öffnet alle `<details>` (auch Klima-Tabelle und Umrechnung), `afterprint` stellt den vorigen Zustand wieder her.

**Seitenhöhe** (Headless-Chrome, `scrollHeight`, Umkreis wie beim Laden eingeklappt):
- 390 px: 19 886 → **17 922 px (−9,9 %)**. **Richtwert −20 % nicht erreicht.** Legenden und Quellen geben nicht mehr her. Mehr ginge
  nur, wenn auch Inhalte zugeklappt werden, die laut Entscheidung offen bleiben (Abschnitte, Routentabelle, Klima). → Hauptsitzung.
- 1280 px: 12 727 → 12 586 px (Quellen zu, Legende offen).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. 10 × `details.quellen`, alle zu, z. B. „Quellen (4)“, „Quellen (20)“. Aufgeklappt 4 Links à 24 px Höhe. ✔
2. 390 px: „Alle Orte anzeigen (39)“ und „(15)“ zu, 1280 px offen. Checkbox-Leiste sichtbar. ✔
3. `beforeprint`: 0 von 13 `<details>` zu, nach `afterprint` wieder 13 zu. ✔
4. Seitenhöhe s. o. ✔ (gemessen, Richtwert verfehlt)
5. Selbsttest grün, Screenshots 390 px (Quellen offen, Karte mit zugeklappter Legende). ✔
