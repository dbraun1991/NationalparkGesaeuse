# 0035: Überblick „die Woche auf einen Blick“ oben

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B2)
Berührt: index.html (neuer Block zwischen Kopf und `#warum`)
Konflikte: –
Hängt ab von: –

## Idee

Wer nur kurz schaut, sieht nicht, was man an den Tagen tut, was es kostet und wo man schläft. Vorschlag: 4–6 Kacheln (Termin, Anreise + Kosten p. P., Unterkunft, Tagesideen, Wetter Mitte Juni) mit Sprung zum Abschnitt.

Priorität laut Analyse: **mittel**, geschätzter Aufwand: mittel. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung der Hauptsitzung (2026-12-10): Die Kacheln fassen nur zusammen, was schon auf der Seite steht. Einen erfundenen
Wochenplan gibt es nicht (Tagesideen = Arten von Tagen, keine Tagesreihenfolge).

1. Neuer Block **„Die Woche auf einen Blick“** zwischen Kopf und `#warum`, 5 Kacheln:
   **Termin** · **Anreise + Kosten p. P.** (Zahlen aus `#anreise`) · **Unterkunft/Standorte** · **Tagesideen**
   (Klettergarten · Mehrseillänge · Klettersteig · Wandern · Ruhe-/Regentag, je ein Halbsatz) · **Wetter Mitte Juni** (aus dem Klimadiagramm).
2. Jede Kachel verlinkt auf ihren Abschnitt. Dazu ein Link **„Alles auf der Karte“** (`#karte`), der Befund B4 abdeckt.
3. Jede Zahl steht genau so schon auf der Seite oder in `docs/recherche/`. Neue Zahlen gibt es nicht. Fehlt etwas, steht „k. A.“.
4. Kompakt: am Desktop eine Zeile (bzw. 3 + 2), am Handy 2 Spalten, insgesamt höchstens ca. 1,5 Bildschirmhöhen bei 390 px.
5. Eintrag in der Sidebar (0025) nur, wenn es zur bestehenden Nummerierung passt. Sonst ohne Nummer vor „01“.
6. Selbsttest grün. Screenshots 1280 und 390 px.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- Neuer Abschnitt `<section id="ueberblick">` „Die Woche auf einen Blick“ zwischen Kopf und `#warum` (ohne Nummer, vor „01“),
  5 Kacheln als Links: **Termin** → `#dabei` · **Anreise & Kosten** → `#anreise` · **Unterkunft** → `#anreise` („Wo wohnen?“) ·
  **Tagesideen** → `#klettern` · **Wetter Mitte Juni** → `#wissen`; darunter „Alles auf der Karte →“ (`#karte`, Befund B4).
- Sidebar: erster Eintrag „Auf einen Blick“ (die Sidebar trägt keine Nummern, passt also zur bestehenden Ordnung).
  Der Abschnitt ist wie alle anderen über die Überschrift einklappbar (JS aus 0022 greift automatisch).
- CSS `.ueberblick`, `.blick`, `.blick-kachel`; am Handy 2 Spalten, „Tagesideen“ über die volle Breite, `grid-auto-flow: dense`.

**Woher die Angaben stehen (keine neuen Zahlen):** Termin wie im Kopf; 850 km, „real 10–11 h“, ca. 69 €/92 € p. P. hin und zurück
aus `#anreise`; Unterkunft aus „Wo wohnen? (Vorschlag)“; Tagesideen aus Klettern (Johnsbachtal, Festkogel), Klettersteige
(Wasserfallweg), Wandern (Hochtor mit Hüttennacht), Mehr als Berge (Rafting, Stift Admont, Kletterhalle); Wetter aus „Gut zu wissen“
(ca. 23 °C / 11 °C, „Gewitter am Nachmittag sind typisch“). Keine Tagesreihenfolge.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. Block mit 5 Kacheln zwischen Kopf und `#warum`. ✔
2. Jede Kachel verlinkt ihren Abschnitt, dazu „Alles auf der Karte“. ✔ (Links: #dabei, #anreise, #anreise, #klettern, #wissen, #karte)
3. Alle Zahlen stehen so schon auf der Seite (s. o.). ✔
4. 1280 px: alle 5 Kacheln in einer Zeile (gleiche Oberkante), Block 339 px hoch. 390 px: 2 Spalten, Block 531 px
   (≈ 0,63 Bildschirmhöhen), kein waagerechtes Scrollen. ✔
5. Sidebar-Eintrag ohne Nummer vor „Warum“. ✔
6. Selbsttest grün, Screenshots 1280 und 390 px. ✔
