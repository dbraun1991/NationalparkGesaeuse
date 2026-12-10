# 0022: Abschnitte einklappbar, „Eine Autostunde weiter“ standardmäßig zu

Status: Umgesetzt · Value: 7 · Stand: 2026-12-09
Quelle: Diktat 2026-12-09
Berührt: index.html
Konflikte: –
Hängt ab von: –

## Idee

Die Überschriften der Page sollen sich auf- und zuklappen lassen, damit man im Urlaub schneller
zum gesuchten Abschnitt kommt. Der Abschnitt „Eine Autostunde weiter — und mehr“ (`#umkreis`)
ist beim Laden zugeklappt, alle anderen offen.

## Akzeptanzkriterien

- Jeder nummerierte Abschnitt (`<section>` mit `<h2>`, also #warum bis #dabei) lässt sich über
  seine Überschrift (Kopfzeile mit Nummer + h2) auf- und zuklappen. **[Vorschlag]** Ebene h2;
  h3/h4 bleiben fest, das Hero oben bleibt immer offen.
- Beim Laden ist `#umkreis` („Eine Autostunde weiter — und mehr“) zugeklappt, alle anderen offen.
- Sichtbarer Zustand: Pfeil/Chevron an der Überschrift, der sich beim Klappen dreht; der Mauszeiger
  zeigt, dass es klickbar ist.
- Bedienbar per Tastatur (Enter/Leertaste) und für Screenreader korrekt (natives
  `<details>/<summary>` oder Button mit `aria-expanded`/`aria-controls`).
- Ein Klick in der oberen Navigation (oder ein Aufruf mit `#umkreis` in der URL) klappt den
  Zielabschnitt auf und springt hin.
- Die Leaflet-Karte in `#umkreis` funktioniert nach dem Aufklappen vollständig (richtige Größe,
  alle Kacheln/Marker, z. B. per `invalidateSize()` oder Initialisierung erst beim ersten Öffnen).
  Gleiches gilt für jede andere Karte/Grafik, falls ihr Abschnitt zugeklappt wird.
- Sortierbare Kletterliste, Filter, Klimadiagramm und Karte `#karte` funktionieren unverändert.
- Ohne JavaScript ist alles lesbar (Abschnitte dann offen oder per `<details>` klappbar).
- **[Vorschlag]** Beim Drucken sind alle Abschnitte offen.
- Self-Test grün (HTML parsebar), Optik passt zum bestehenden Stil (auch `.dunkel`, `.alt`).

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-09.

**Geändert:** `index.html`
- CSS (Block „Idee 0022“): klickbare Kopfzeile (`.klapp-kopf`, Mauszeiger), Button in der h2 erbt
  Schrift/Farbe (passt in hellen, `.alt`-, `.dunkel`- und `.frage`-Abschnitten), CSS-Chevron
  (`.klapp-pfeil`), der sich beim Zuklappen von ↓ nach → dreht, Fokusrahmen in Latschen-Grün,
  zugeklappte Abschnitte mit weniger Abstand unten, `prefers-reduced-motion`, Druck-Regel.
- JS (neues IIFE am Ende des Skripts, nach Karten/Tabelle/Klima): baut für jedes `main > section[id]`
  mit h2 (#warum bis #dabei, 12 Abschnitte) eine Kopfzeile aus Nummer + h2; in der h2 ein
  `<button aria-expanded aria-controls>`, der Rest des Abschnitts wandert in `div.klapp-inhalt`
  (`hidden` beim Zuklappen). Klick auf die ganze Kopfzeile (auch die Nummer) klappt. `#umkreis` startet zu.
  Klick auf einen `#…`-Link (Navigation oder im Text) und `hashchange` klappen den Zielabschnitt vorher auf;
  ein Aufruf mit `#umkreis` in der URL klappt auf und springt hin. Beim Aufklappen wird ein
  `resize`-Event ausgelöst: die vorhandene Kartenlogik (Idee 0021) ruft dann `invalidateSize()` auf und
  passt den Startausschnitt an, solange die Karte nicht bewegt wurde. Drucken: `beforeprint` öffnet alle
  Abschnitte (und meldet den Karten die Größe), `afterprint` stellt den Zustand wieder her; dazu eine
  CSS-Regel `@media print`.
- Ohne JavaScript entsteht nichts davon: alle Abschnitte bleiben offen. Hero bleibt immer offen, h3/h4 fest.

**Selbsttest:** grün (HTML parsebar).

**Kriterien, geprüft in headless Chrome** (Testkopie mit Testskript im Scratchpad, lokaler Server):
- 12 Abschnitte haben Button + Inhaltsbereich, `aria-controls` zeigt auf den Inhalt, `aria-expanded`
  stimmt mit `hidden` überein. ✔
- Beim Laden: `#umkreis` zu (Kartenbox Breite 0), alle anderen offen. ✔
- Klick auf die Nummer „01“ klappt #warum zu, Klick auf den h2-Button wieder auf. ✔
  (Enter/Leertaste: nativer `<button>`, löst dasselbe click-Event aus.)
- Klick auf „Umkreis“ in der Navigation: Abschnitt offen, Hash `#umkreis`, Seite steht am Abschnitt
  (geprüft ohne Smooth-Scroll; mit Smooth-Scroll lief im Headless-Modus noch die Animation). ✔
- Aufruf mit `index.html#umkreis`: Abschnitt offen. ✔
- Umkreis-Karte nach dem Aufklappen: 1051×478 px, Zoom 8,25 (eingepasst), 12 Kacheln, 15 Marker. ✔
- Gesäuse-Karte, Routentabelle, Klimadiagramm funktionieren weiter (Größe, Zeilen, SVG). ✔
- Optik (Chevron, Farben in `.dunkel`/`.alt`/`.frage`), Druckansicht und Screenreader-Ausgabe:
  **im echten Browser nicht angesehen** — bitte kurz per `./start.sh` prüfen.
