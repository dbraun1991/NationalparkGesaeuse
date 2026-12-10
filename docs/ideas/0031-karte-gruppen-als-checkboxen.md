# 0031: Karte: Gruppen-Filter als Checkboxen

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (`.gruppen` an beiden Karten — Abschnitte „Alles nah beieinander“ und „Im weiteren Umkreis“, CSS `.legende-gruppen`, JS des Gruppen-Filters und der Legende)
Konflikte: – (0025, 0026, 0027, 0029 berühren ebenfalls index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0025 (umgesetzt, 0799134)

## Idee

Diktat (wörtlich): „bei "Alles nah beieinander" bitte Klettern, klettersteig Anderes und Wandern jeweils eine checkbox, welche alle einträge der kategorie auf der karte select/deselected für einen besseren fokus auf eine aktivität“

- Heute (seit Idee 0021): Die Gruppen sind Chips (`<button class="chip" data-gruppe=… aria-pressed>`) plus „Alle an“.
  Die Funktion gibt es also schon. Man sieht den Chips aber nicht an, ob sie an oder aus sind.
- Neu: echte **Checkboxen** mit sichtbarem Haken. Ein Blick zeigt, was an ist.
- Nachtrag, Diktat 2026-12-10 (wörtlich): „Die chips habe ich nicht als interaktionsdetail erkannt, vllt unter die karte?“
  Die Hauptsitzung hat sich deshalb für eine Leiste direkt **unter** der Karte entschieden, über der Legende.
  In die Spaltenköpfe der Legende passen die Checkboxen nicht: Eine abgehakte Gruppe blendet ihre Legenden-Spalte aus
  und würde damit ihre eigene Checkbox mitnehmen.

## Akzeptanzkriterien

1. **Direkt unter der Karte** „Alles nah beieinander“, zwischen Karte und Legende, steht eine Filter-Leiste mit
   kurzer Überschrift (z. B. „Auf der Karte zeigen:“) und je Gruppe (Klettern · Klettersteig · Wandern · Anderes) einer
   **Checkbox mit Label** (`<label><input type="checkbox"> Klettern</label>`). Die Chips über der Karte entfallen.
   Die Leiste bleibt immer sichtbar, auch wenn Gruppen abgehakt sind. Start: alle angehakt.
2. Haken weg blendet **alle** Pins der Gruppe auf der Karte und in der Legende aus, Haken setzen blendet sie wieder ein.
   Das Verhalten aus 0021 bleibt: Standort/Unterkunft (🏠) bleibt immer sichtbar, Zoom und Ausschnitt bleiben stehen,
   und beide Karten filtern gleich. Die Chips über der Umkreis-Karte werden genauso umgebaut (Leiste unter der Karte) und bleiben mit
   denen oben synchron.
3. Daneben zwei Knöpfe: **„Alle an“** setzt alle vier Haken, **„Alle aus“** nimmt alle vier weg. Danach sind nur
   noch die 🏠-Standorte zu sehen, und man hakt gezielt eine Aktivität an.
   (Nachtrag, Diktat 2026-12-10: „alle an/alle aus wäre auch gut“)
4. Die Farbe der Gruppe ist am Label erkennbar (z. B. Farbpunkt wie in der Legende). Die Checkbox nutzt
   `accent-color` aus der Palette. Tastatur (Tab, Leertaste) funktioniert, und der Fokus ist sichtbar.
5. Am Handy (360 px) brechen die Checkboxen sauber um. Die Trefferfläche ist mindestens 44 px hoch, das Label zählt mit.
6. **Legende unter der Gesäuse-Karte in einer Zeile:** Heute hat sie fünf Spalten (Standorte · Klettern ·
   Klettersteig · Wandern · Anderes), und „Anderes“ rutscht am Desktop eine ganze Zeile tiefer. Neu steht der Block
   **Klettersteig in derselben Spalte unter „Standorte“**. Es bleiben vier Spalten, die bei voller Seitenbreite
   (`.wrap`, Desktop ≥ 1024 px) nebeneinander passen, ohne Umbruch. Hakt man Klettersteig ab, verschwindet nur dessen
   Block, die Standorte bleiben. Am Handy stehen die Spalten wie heute untereinander.
   (Nachtrag, Diktat 2026-12-10: „ggf klettersteing-einträge unter standort in der Aufzählung, dann braucht es nicht
   brechen - anderes steht aktuell eine ganze zeile tiefer“)
7. Selbsttest grün. Im headless Browser geprüft: „Klettern“ abhaken → keine Kletter-Pins, Häuser weiter da;
   wieder anhaken → Pins zurück, auch auf der Umkreis-Karte. „Alle aus“ → nur Häuser; „Alle an“ → alles zurück.
   Bei 1280 px stehen alle vier Legenden-Spalten in einer Zeile (Screenshot).

## Offene Fragen

– (Der Fokus auf eine Aktivität läuft über „Alle aus“ und dann einen Haken. Ein extra Link „nur diese“ ist nicht nötig.)

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- HTML: Chips über beiden Karten entfernt. Direkt **unter** jeder Karte (über der Legende) eine Leiste „Auf der Karte zeigen:“
  mit vier `<label><input type="checkbox" data-gruppe=…>` (Klettern · Klettersteig · Wandern · Anderes), je mit Farbpunkt der
  Gruppe (Farbe der ersten Art der Gruppe: Klettergarten, Klettersteig, Wanderung/Gipfel, Ausflug), dazu „Alle an“ / „Alle aus“.
- CSS: `.gruppe-cb` (Label als Pille, `min-height: 44px`, `accent-color: var(--wald)`, sichtbarer Fokusrahmen), Knöpfe
  ebenfalls 44 px; Legende `minmax(11rem, 1fr)` und `.legende-spalte`.
- JS (Block Ideen 0017–0021): Checkboxen setzen den gemeinsamen Zustand `aktiv`, `anwenden()` synchronisiert beide Leisten;
  „Alle an/aus“ setzt alle vier. Legende: Klettersteig-Block steht in der Spalte unter „Standorte“ → 4 Spalten.
  Verhalten aus 0021 unverändert (Häuser immer sichtbar, Ausschnitt bleibt stehen, beide Karten gleich).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. Leiste unter der Karte, über der Legende, Chips oben entfernt, Start alle angehakt. ✔ (Screenshot 1280 px)
2. „Klettern“ abhaken: Gesäuse-Karte 36 → 28 Pins, Umkreis-Karte 14 → 13, Häuser 3/1 bleiben, Legende „Klettern“ aus,
   Checkbox der Umkreis-Leiste ebenfalls aus. Wieder anhaken (über die Umkreis-Leiste): 36/14 zurück, obere Checkbox an. ✔
3. „Alle aus“: 0 Pins, 3 + 1 Häuser, Zoom/Mitte unverändert, Standorte-Legende sichtbar. „Alle an“: 36/14 zurück. ✔
4. Farbpunkt am Label, `accent-color`, Tastatur über native Checkboxen, `:focus-visible`-Rahmen. ✔ (Fokus nur per CSS geprüft)
5. 360 px: Leiste bricht in drei Zeilen um, kein waagerechtes Scrollen (`scrollWidth` 360), Labels 44 px hoch. ✔
6. Legende in 4 Spalten: Oberkanten aller vier Spalten gleich bei 1280 px und bei 1024 px; Klettersteig abhaken blendet nur
   den Klettersteig-Block aus, Standorte bleiben. Handy: untereinander. ✔
7. Siehe oben. ✔

**Hinweis Nummer:** Die Nummer 0031 ist doppelt vergeben — die Runner-Rohidee `0031-slideshow-pause-knopf.md` (bei Idee 0029,
committet in b9610d9) und diese Idee. Umnummerieren entscheidet die Hauptsitzung.

