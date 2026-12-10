# Bilder — frei lizenziert, mit Nachweis

Datenbasis für die Kopfbild-Slideshow ([Idee 0029](../ideas/0029-slideshow-mit-freien-bildern.md)) und die
Einzelfotos auf der Page. Alle Bilder von **Wikimedia Commons**. Lizenz, Urheber und Beschreibung wurden am
**2026-12-10** aus den Metadaten der Dateiseite gelesen (Commons-API `imageinfo`/`extmetadata`, Felder
`LicenseShortName`, `Artist`), nicht geraten. Zugelassen sind nur CC BY, CC BY-SA, CC0/gemeinfrei — keine NC-, ND- oder
unklaren Lizenzen, keine Bilder von Tourismus-Seiten.

Seit [Idee 0034](../ideas/0034-offline-nutzung-im-urlaub.md) ([ADR 0008](../adrs/0008-photos-hosted-locally-for-offline-use.md))
liegen die Bilder lokal in `img/`: je `NAME-1280.jpg` = Commons-Thumbnail mit 1280 px Breite (`upload.wikimedia.org/…/1280px-…`,
geladen am 2026-12-10, Datei unverändert) und `NAME-640.jpg` = daraus nur verkleinert (Commons liefert 640 px nicht mehr als
Thumbnail-Größe, Antwort HTTP 400; Pillow, Lanczos, JPEG-Qualität 82). Eingebunden mit `srcset` (640w, 1280w). Die Bildinhalte
werden nicht verändert; der Ausschnitt im Kopf entsteht nur in der Anzeige (CSS `object-fit: cover`), dazu liegt ein
dunkler Verlauf darüber — wie schon beim bisherigen Kopfbild.

## Kopfbild-Slideshow (Reihenfolge wie auf der Page, seit Idee 0045 Admont zuerst)

| # | Motiv | Urheber | Lizenz | Dateiseite | Originalgröße | lokal |
|---|---|---|---|---|---|---|
| 1 | Admont und die Hochtorgruppe | Bernd Thaller | CC BY 2.0 | [Datei](https://commons.wikimedia.org/wiki/File:Admont_and_the_Hochtor_Mountain_Range_(30051241145).jpg) | 10000 × 5100 | `img/admont-hochtorgruppe-640.jpg`, `-1280.jpg` |
| 2 | Wolfbauer-Wasserfall bei Johnsbach, dahinter das Hochtor | Haeferl | CC BY-SA 3.0 AT | [Datei](https://commons.wikimedia.org/wiki/File:Johnsbach_-_Nationalpark_Ges%C3%A4use_-_Wasserfall_des_Wolfbauer_Wasserfallbachs_-_im_Hintergrund_das_Hochtor.jpg) | 5184 × 3456 | `img/wolfbauer-wasserfall-640.jpg`, `-1280.jpg` |
| 3 | Hochtorgruppe von der Leobner Mauer über das Johnsbachtal | Schreckgespenst | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Hochtor_von_Leobner_Mauer.jpg) | 6000 × 4000 | `img/hochtor-leobner-mauer-640.jpg`, `-1280.jpg` |
| 4 | Planspitze | Michal Klajban | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Planspitze,_Ges%C3%A4use_National_Park,_Ennstaler_Alpen,_Austria_01.jpg) | 5193 × 3341 | `img/planspitze-640.jpg`, `-1280.jpg` |
| 5 | Hochtor von der Heßhütte (bis Idee 0045 erstes Bild) | Michal Klajban | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Hochtor_from_Hessh%C3%BCtte,_Ennstal_Alps,_Austria.jpg) | – | `img/hochtor-hesshuette-640.jpg`, `-1280.jpg` |
| 6 | Enns an der Lauferbauerbrücke | Iswoar | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Enns_im_Ges%C3%A4use_Lauferbauerbr%C3%BCcke_01.jpg) | 4000 × 3000 | `img/enns-lauferbauerbruecke-640.jpg`, `-1280.jpg` |
| 7 | Heßhütte | Simon Legner (User:simon04) | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Hessh%C3%BCtte_(DSC07296).jpg) | 5900 × 3933 | `img/hesshuette-640.jpg`, `-1280.jpg` |
| 8 | Ödstein aus dem Johnsbachtal | Haeferl | CC BY-SA 3.0 AT | [Datei](https://commons.wikimedia.org/wiki/File:Johnsbach_-_Nationalpark_Ges%C3%A4use_-_Blick_aus_dem_Johnbachtal_auf_den_%C3%96dstein.jpg) | 4974 × 3316 | `img/oedstein-johnsbachtal-640.jpg`, `-1280.jpg` |
| 9 | Grabneralm | Simon Legner (User:simon04) | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Grabneralm_Schauk%C3%A4serei_(20200918_164605).jpg) | 4032 × 3024 | `img/grabneralm-640.jpg`, `-1280.jpg` |

## Einzelfotos auf der Page (schon vorher eingebunden)

| Motiv | Urheber | Lizenz | Dateiseite | lokal |
|---|---|---|---|---|
| Johnsbach, Kirche und Friedhof | Isiwal | CC BY-SA 3.0 AT | [Datei](https://commons.wikimedia.org/wiki/File:Johnsbach_Kirche_Pfarrhof_Friedhof.JPG) | `img/johnsbach-kirche-640.jpg`, `-1280.jpg` |
| Nordwände von Rosskuppe und Hochtor | Aushelfer | CC BY-SA 3.0 AT | [Datei](https://commons.wikimedia.org/wiki/File:Die_Ges%C3%A4use-Nordw%C3%A4nde_von_Rosskuppe_und_Hochtor.JPG) | `img/nordwaende-rosskuppe-hochtor-640.jpg`, `-1280.jpg` |
| Stiftsbibliothek Admont | Arcomonte26 | CC BY-SA 4.0 | [Datei](https://commons.wikimedia.org/wiki/File:Stift_Admont,_Bibliothek.jpg) | `img/stiftsbibliothek-admont-640.jpg`, `-1280.jpg` |

(Lizenzen dieser drei aus Idee 0008 übernommen, am 2026-12-10 nicht erneut abgefragt.)

## Geprüft, aber nicht genommen

- Hochformat oder zu klein für den Kopf (≤ 1280 px Breite bzw. hochkant): „Gesaeuse DurchbruchA.jpg“, „Johnsbach Ebnerklamm.jpg“
  (beide CC BY-SA 3.0, 930 × 1240), „Haindlkarhütte2.jpg“, „Grabneralmhütte2.jpg“ (CC BY-SA 3.0, ca. 900 px hoch, hochkant),
  „Waterfall near Hochtor.jpg“, „River Enns from Hochtor.jpg“ (CC BY 3.0, 800 px), „Großer und Kleiner Buchstein.jpg“ (482 px).
- **Klettern am Fels / Klettersteig:** kein passendes freies Foto gefunden. „John Sagenweg - lezení.jpg“ (CC BY-SA 4.0) ist hochkant
  und zeigt nur Felsen; die Wasserfallweg-Fotos von 1956 wurden wegen Alter/Qualität nicht geprüft ⚠️.
- Weidendom / Lettmair Au: Kategorie bei der Suche nicht abrufbar (Commons-API-Rate-Limit) ⚠️.
