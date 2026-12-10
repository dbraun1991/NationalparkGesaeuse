# 0045: Kopfbild-Slideshow: neue Reihenfolge, Admont zuerst

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10 + Rückfrage der Hauptsitzung
Berührt: index.html (Kopf `.slides`, `.credit`-Zeilen, ggf. JS „Idee 0029“/„Idee 0034“ fürs Nachladen), docs/recherche/bilder.md (Tabelle „Kopfbild-Slideshow“)
Konflikte: – (0043 berührt ebenfalls die Slideshow, alle Page-Ideen berühren index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0043 (Pause-Knopf, gleiche Stelle; umgesetzt)

## Idee

Diktat (wörtlich): „erstes bild in galerie bitte von "to: Bernd Thaller, CC BY 2.0", dann "Foto: Haeferl, CC BY-SA 3.0", danach von "schreckgespenst", danach Foto: Michal Klajban, CC BY-SA 4.0“

Rückfrage (es gibt je zwei Bilder von Haeferl und Klajban). Antworten des Nutzers: Haeferl = **Wolfbauer-Wasserfall**,
Klajban = **Planspitze**, der Rest folgt in der bisherigen Reihenfolge.

## Akzeptanzkriterien

1. Neue Reihenfolge der Slideshow:

   | # | Motiv | Urheber | bisher |
   |---|---|---|---|
   | 1 | Admont und die Hochtorgruppe | Bernd Thaller | 8 |
   | 2 | Wolfbauer-Wasserfall bei Johnsbach | Haeferl | 4 |
   | 3 | Hochtorgruppe von der Leobner Mauer | Schreckgespenst | 9 |
   | 4 | Planspitze | Michal Klajban | 2 |
   | 5 | Hochtor von der Heßhütte | Michal Klajban | 1 |
   | 6 | Enns an der Lauferbauerbrücke | Iswoar | 3 |
   | 7 | Heßhütte | Simon Legner | 5 |
   | 8 | Ödstein aus dem Johnsbachtal | Haeferl | 6 |
   | 9 | Grabneralm | Simon Legner | 7 |

2. Zu jedem Bild bleibt der Bildnachweis (`.credit`) richtig, auch beim Blättern. `aria-label` „N von 9: …“, Punkte und
   `alt` passen zur neuen Reihenfolge.
3. Das neue **erste Bild** (Admont) lädt sofort mit `fetchpriority="high"` und `srcset` wie bisher das erste Bild. Alle anderen
   werden nachgeladen wie heute. Auch das Hochtor-Bild, das bisher das erste war, wird jetzt nachgeladen.
   Prüfen, ob der Ausschnitt (`object-fit`/`object-position`) beim breiten Admont-Panorama Titel und Verlauf gut lesbar lässt.
   Falls nötig nur `object-position` anpassen und das in `## Umsetzung` sagen.
4. Druck/`og:image`/sonstige Verweise auf „das Kopfbild“ (falls vorhanden): bleiben beim Hochtor-Bild oder wechseln auf Admont.
   Kurz begründen in `## Umsetzung`.
5. `docs/recherche/bilder.md`: Tabelle „Kopfbild-Slideshow“ in neuer Reihenfolge. Lizenzen und Nachweise ändern sich nicht.
6. Selbsttest grün. Im headless Browser: Startbild Admont mit Nachweis „Bernd Thaller, CC BY 2.0“, dreimal weiter →
   Planspitze/Klajban. Screenshot 1280 und 390 px vom Kopf.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html` (Kopf `.slides`, `.credits`, Bildnachweise im Footer), `docs/recherche/bilder.md` (Tabelle „Kopfbild-Slideshow“)
- Slides und `.credit`-Zeilen in der neuen Reihenfolge: Admont · Wolfbauer-Wasserfall · Leobner Mauer · Planspitze · Hochtor von der
  Heßhütte · Enns · Heßhütte · Ödstein · Grabneralm. `aria-label` „N von 9: …“ neu nummeriert, `alt` wandert mit dem Bild,
  `ist-aktiv`/`aria-hidden` am neuen ersten Bild. Die Punkte entstehen per JS und passen damit automatisch.
- Erstes Bild Admont: `src` + `srcset` (640/1280) + `width`/`height` (1280 × 653, gegen Layout-Verschiebung wie 0030) +
  `fetchpriority="high"`. Das Hochtor-Bild ist jetzt wie die übrigen `data-src`/`data-srcset` und wird nachgeladen.
- `object-position` **nicht** geändert: Beim Admont-Panorama liegen Titel und Text auf dunklem Wald und Verlauf, gut lesbar
  bei 1280 und 390 px (Screenshots).
- **Kriterium 4:** Es gibt kein `og:image`. Im Druck ist das Kopfbild seit 0042 aus. Im Footer stand das Hochtor-Bild als
  „das“ Kopfbild ohne Zusatz. Es heißt jetzt wie die anderen „(Kopfbild-Slideshow)“, und die Footer-Liste folgt der neuen Reihenfolge.
  `bilder.md`: Tabelle umsortiert, Hinweis „bis Idee 0045 erstes Bild“.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. Reihenfolge wie in der Tabelle (einmal mit „›“ durch alle 9). ✔
2. Bei jedem der 9 Bilder ist genau ein Nachweis sichtbar, und er verlinkt die Commons-Datei dieses Bildes. Der aktive Punkt stimmt. ✔
3. Beim Laden wird nur `admont-hochtorgruppe-1280.jpg` geholt, `hochtor-hesshuette` nicht (nachgeladen). ✔
4. s. o. ✔
