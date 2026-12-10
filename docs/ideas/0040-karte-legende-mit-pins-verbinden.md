# 0040: Karte: Legende mit Pins verbinden, Überlappung auf dem Handy

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B15)
Berührt: index.html (Karten-JS Idee 0017–0021, Legende)
Konflikte: –
Hängt ab von: Idee 0031 (Checkboxen und Legenden-Layout, berührt denselben Code)

## Idee

Die Legende ist reiner Text; man kann einen Ort nicht antippen und sieht nicht, wo er ist. Im Startausschnitt auf dem Handy überlappen die Pins um Johnsbach/Gstatterboden.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: mittel. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Ein Klick auf einen Legenden-Eintrag scrollt zur Karte, zoomt hin und öffnet das Popup.
Kein Cluster-Plugin (ADR 0005: Leaflet ist die einzige Bibliothek).

1. Jeder Ort in der Legende unter der Gesäuse-Karte und in der Umkreis-Liste ist ein **Knopf** (`<button>`, sieht aus wie heute plus
   Hover/Fokus). Klick → Karte scrollt ins Bild (falls nötig), `flyTo`/`setView` auf den Pin (Zoom mind. 14 bzw. passend zur Umkreis-Karte),
   Popup des Pins öffnet sich.
2. Ist die Gruppe des Orts gerade ausgeblendet (Checkboxen aus 0031), wird sie dabei eingeblendet und die Checkbox angehakt.
3. **Überlappung am Handy:** Bei schmalen Karten (< 600 px) startet die Gesäuse-Karte so, dass die Pins um Johnsbach/Gstatterboden
   sich nicht verdecken (z. B. höherer Startzoom ins Tal, `fitBounds` mit Padding). Orte außerhalb des Startausschnitts erreicht man
   über die Legende (Kriterium 1). Zur Auswahl in `## Umsetzung` kurz begründen.
4. Tastatur: Tab erreicht die Legenden-Knöpfe, Enter löst aus, danach steht der Fokus auf der Karte bzw. im Popup.
5. Selbsttest grün. Im headless Browser: Klick auf „Heßhütte“ → Popup „Heßhütte“ offen; Gruppe aus → Klick blendet sie ein. Screenshot 390 px Startansicht.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (Karten-JS 0017–0021/0031, CSS Legende)
- Jeder Ort in der Gesäuse-Legende und in der Umkreis-Liste ist ein `<button class="leg-knopf">` (sieht aus wie bisher, Hover
  unterstrichen, Fokusring). Klick: Ist die Gruppe aus, wird sie eingeschaltet (`aktiv` + `anwenden()`, Checkboxen beider Leisten
  angehakt). Die Karte scrollt ins Bild, wenn sie nicht ganz sichtbar ist, dann `flyTo` auf den Pin (Gesäuse Zoom ≥ 15, Umkreis ≥ 11).
  Danach öffnet sich das Popup, und der **Fokus steht auf dem Pin**. Bei `prefers-reduced-motion` gibt es `setView` ohne Animation.
- **Abweichung von 0021/0031:** Die Legende einer ausgeblendeten Gruppe verschwindet nicht mehr. Sie wird blass (`.gruppe-aus`,
  Deckkraft .55, Zusatz „(ausgeblendet)“). Sonst gäbe es für Kriterium 2 nichts zum Anklicken.
- **Überlappung am Handy (Kriterium 3), gewählt:** (a) Ist die Karte schmaler als 600 px, startet sie mit `fitBounds` auf die beiden
  Standorte Bergsteigerdorf Johnsbach und Campingplatz Gstatterboden (Padding 36 px, ergibt Zoom 12,5). (b) Ab Zoom 12 werden Pins,
  die näher als 24 px beieinanderliegen, im Kreis auseinandergezogen (nur der Icon-Anker verschiebt sich, eigener Code, kein Plugin).
  **Warum beides:** Höherer Zoom allein reicht nicht. Gemessen bei 390 px: Zoom 9,75 (bisher) 68 überlappende Paare, 12 → 10,
  12,5 → 4, 13 → 2. In Johnsbach liegen Klettergarten, Silberreith und Geosteig nur wenige hundert Meter auseinander. Unter
  Zoom 12 bleibt alles wie bisher, deshalb ändert sich am Desktop-Start (Zoom ~10) nichts. Orte außerhalb des Ausschnitts
  (z. B. Admont) erreicht man über die Legende.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP), 390 px:**
1. 54 Legenden-Knöpfe. Klick „Heßhütte“ → Karte im Bild, Zoom 15, Popup „Heßhütte · Hütte“ offen. ✔
2. „Wandern“ aus (0 Pins) → Klick „Hochtor“ in der blassen Legende → 13 Wander-Pins da, beide Checkboxen angehakt, Popup „Hochtor“. ✔
3. Startansicht: 15 Pins im Bild, **0 Überlappungen** (< 22 px), beide Standorte im Bild. ✔ (Screenshot)
4. Tastatur: `<button>` ist per Tab erreichbar, Enter/Klick lösen aus. Danach liegt der Fokus auf dem Pin (`leaflet-marker-icon`,
   Titel „20: Heßhütte (Hütte)“). Umkreis-Liste: Popup „Gesäuse (Johnsbach)“, Fokus auf dem Pin. ✔
5. Selbsttest grün, Screenshot 390 px Startansicht. ✔
