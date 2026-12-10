# 0032: Routen-Tooltip mehrzeilig, Verteilung als kleine Tabelle

Status: Umgesetzt · Value: 5 · Stand: 2026-12-10
Quelle: Diktat 2026-12-10
Berührt: index.html (CSS `.vb-tip`, JS „Idee 0023“ — Routen-Verteilung/Tooltip)
Konflikte: – (0026, 0027, 0029, 0031 berühren ebenfalls index.html → nacheinander, nicht in derselben Welle)
Hängt ab von: Idee 0023 (umgesetzt)

## Idee

Diktat (wörtlich): „Routen tooltip - kann darin umgebrochen werden, dass die verteilung besser lesbar ist? ggf. über leicht komplexeres html element?“

- Heute (Idee 0023): Der Tooltip an den Mini-Balken ist **eine Textzeile**, z. B.
  „36 Routen · bis 6: 6 · 6+ bis 8-: 15 · ab 8: k. A. · ohne Angabe: 15“. Das ist schwer zu lesen.
- Neu: Der Tooltip bekommt ein kleines HTML-Gerüst mit einer Zeile pro Band, Farbfeld und rechtsbündigen Zahlen.

## Akzeptanzkriterien

1. Tooltip mit **exakter Verteilung** (`data-v`), aufgebaut als kleine Tabelle oder `<dl>`:
   - Kopfzeile: „36 Routen“ (fett).
   - Je Band eine Zeile: Farbfeld wie in `.vb-legende` (`vb-b6`, `vb-m`, `vb-a8`), Name des Bands
     („bis 6“, „6+ bis 8-“, „ab 8“) und rechtsbündig die Zahl (`tabular-nums`) oder „k. A.“.
   - Gibt es Routen ohne Angabe (`rest > 0`), folgt eine Zeile „ohne Angabe“ mit dem Farbfeld `vb-ka`.
   - Sind alle drei Bänder „?“: Kopfzeile, darunter „Verteilung: k. A. in der Quelle“.
2. Tooltip mit **ungefährer Verteilung** (`data-ca`): Kopfzeile „N Routen“, darunter „Verteilung nur ungefähr“
   mit dem Farbfeld `vb-ca`, darunter das Quellzitat in einer eigenen Zeile (darf umbrechen).
3. Gebaut wird mit DOM-Elementen (`createElement`/`textContent`), nicht per `innerHTML` mit Daten.
   Farbfelder auf dunklem Grund (`--nacht`) bekommen einen hellen Rand, damit z. B. `vb-a8` sichtbar bleibt.
4. Barrierefreiheit bleibt: `aria-label` an `.vb` behält den vollständigen Text (wie heute, darf gleich bleiben),
   der sichtbare Tooltip bleibt `aria-hidden`.
5. Verhalten bleibt wie in 0023: Maus, Fokus, Antippen am Handy und Escape funktionieren, der Tooltip wandert beim
   Scrollen mit und bleibt im Viewport (Positionsberechnung mit der neuen, höheren Box). `max-width` darf angepasst werden.
6. Es werden keine Daten verändert oder geschätzt. Die Zahlen sind dieselben wie heute.
7. Selbsttest grün. Im headless Browser je ein Screenshot vom Tooltip bei „Alter Klettergarten“ (exakt, mit k. A.),
   „Sonnleitnerwand“ (ungefähr) und „Wolkerlmauer“ (alles k. A.), am Desktop und bei 360 px.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- JS (Block „Idee 0023“): Beim Aufbau der Mini-Balken merkt sich jedes `.vb` die Verteilung (`vb._tip`: Anzahl, Bänder,
  „ohne Angabe“, ungefähr/Zitat). `inhalt()` baut daraus den Tooltip mit `createElement`/`textContent` (kein `innerHTML` mit
  Daten): Kopfzeile „N Routen“, darunter eine kleine Tabelle Farbfeld · Band · Zahl (rechtsbündig, `tabular-nums`) bzw. die
  Zeilen für „ungefähr“ (Farbfeld `vb-ca` + Quellzitat) und „alles k. A.“. `aria-label` am `.vb` unverändert, Tooltip bleibt
  `aria-hidden`.
- Positionierung: Box wird vor dem Messen an (0, 0) gesetzt, damit die höhere Box nicht an der alten Stelle schmaler umbricht
  (sonst ragte sie bei 360 px bis an den Rand).
- CSS: `.vb-tip-kopf`, `.vb-tip-tab`, `.vb-tip-zitat`; Farbfelder im Tooltip mit hellem Rand (#e9ecec), damit „ab 8“ auf
  `--nacht` sichtbar ist.

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP), je Screenshot bei 1280 px und 360 px:**
1. Alter Klettergarten: „36 Routen / bis 6 · 6 / 6+ bis 8- · 15 / ab 8 · k. A. / ohne Angabe · 15“, Zahlen rechtsbündig. ✔
2. Sonnleitnerwand: „50 Routen / [schraffiert] Verteilung nur ungefähr / Quelle: „Schwerpunkt 6. und 7. Grad““. ✔
3. Wolkerlmauer: „22 Routen / Verteilung: k. A. in der Quelle“. ✔ — DOM-Aufbau ohne `innerHTML` (Code). Rand der Farbfelder sichtbar. ✔
4. `aria-label` unverändert („36 Routen · bis 6: 6 · …“), Tooltip `aria-hidden="true"`. ✔
5. Antippen (Klick) zeigt den Tooltip; beim Scrollen wandert er mit (40 px Scroll → 40 px); Escape blendet aus; im Viewport:
   1280 px links 740/rechts 927, 360 px links 165/rechts 352. ✔ — Maus-Hover und Tastatur-Fokus headless nicht ausgelöst
   (Fenster ohne Fokus); die Handler dafür sind unverändert aus 0023.
6. Zahlen identisch mit vorher (aus denselben `data-v`/`data-ca`). ✔
7. Selbsttest grün, Screenshots erstellt. ✔

