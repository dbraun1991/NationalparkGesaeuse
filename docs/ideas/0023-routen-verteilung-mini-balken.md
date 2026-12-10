# 0023: Routen-Verteilung nach UIAA-Grad als Mini-Balken mit Tooltip

Status: Umgesetzt · Value: 6 · Stand: 2026-12-10
Quelle: Diktat 2026-12-09
Berührt: index.html
Konflikte: – (Idee 0022 berührt ebenfalls index.html → nicht in derselben Welle, nacheinander)
Hängt ab von: –

## Idee

In der Tabelle „Alle Ziele — zum Sortieren und Filtern“ steht die Verteilung der Routen nach
Schwierigkeit heute als Text, z. B. „36 (6 bis 6, 15 von 6+ bis 8-)“. Das ist schwer zu erfassen.
Stattdessen soll ein kleiner Balken die Verteilung auf einen Blick zeigen, Details im Tooltip.

## Akzeptanzkriterien

- Spalte „Routen“ zeigt pro Klettergarten/Gebiet mit Routenzahl einen **Mini-Balken**
  **[Vorschlag]** als gestapelten Balken, Gesamtlänge proportional zur Routenzahl (längster
  Balken = größtes Gebiet), daneben die Zahl.
- Segmente nach den Bändern der Quelle (bergsteigen.com, siehe `docs/recherche/klettern.md`):
  **bis 6** · **6+ bis 8-** · **ab 8** · **k. A.** (Rest ohne Angabe, grau). Farben klar
  unterscheidbar, auch in Graustufen/bei Farbschwäche; kleine Legende über oder unter der Tabelle.
- Wo die Quelle nur ungefähr sagt („v. a. 6 und 7“, „v. a. 6 bis 8“), wird **nichts erfunden**:
  Balken ganz als „k. A.“ (grau) oder als erkennbar ungefähr markiert (z. B. schraffiert), Tooltip
  zitiert die Quellangabe.
- **Tooltip** beim Überfahren, Antippen (Handy) und Tastaturfokus, z. B.
  „36 Routen · bis 6: 6 · 6+ bis 8-: 15 · ab 8: k. A. · ohne Angabe: 15“.
  Zugänglich: Text auch für Screenreader (`aria-label` o. Ä.), nicht nur `title`.
- Zeilen ohne Routenzahl (Mehrseillängen, alpin) zeigen weiter „–“.
- Sortieren nach „Routen“ funktioniert weiter nach Gesamtzahl; Filter und Zähler unverändert.
- Die Text-Angaben in der Quelle `docs/recherche/klettern.md` bleiben die Datenbasis; die Page
  widerspricht ihr nicht.
- Self-Test grün, Optik passt zum bestehenden Tabellenstil, auch schmal auf dem Handy lesbar.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** nur `index.html`.
- Tabelle „Alle Ziele“: die 8 Zeilen mit Routenzahl tragen die Verteilung als Daten-Attribut
  (`data-v` = bis 6, 6+ bis 8-, ab 8; `?` = k. A.) bzw. bei ungefährer Quellangabe `data-ca` mit dem
  Wortlaut aus `docs/recherche/klettern.md`. Der bisherige Text bleibt als Fallback ohne JS in der Zelle.
- Neues JS (Kommentar „Idee 0023“): baut pro Zelle einen gestapelten Balken + Zahl; Gesamtlänge
  proportional zur Routenzahl (Sauzahn 78 = volle Länge). Rest ohne Angabe = graues „k. A.“-Segment.
- Ein gemeinsamer Tooltip (`position: fixed`, damit der scrollbare Tabellenrahmen ihn nicht abschneidet):
  Hover, Tastaturfokus (Element hat `tabindex="0"`), Antippen; Esc schließt; beim Scrollen wandert er mit.
- CSS (Kommentar „Idee 0023“) + Legende unter der Tabelle: bis 6 = Latschengrün, 6+ bis 8- = Ennsblau,
  ab 8 = Nachtschwarz, k. A. = hellgrau, „nur ungefähr bekannt“ = grau schraffiert.
- **Datenkorrektur Seeblick:** Text in der Page hieß „12 (11 bis 6)“, die Quelle sagt „11 bis 6 · 1 von 6+
  bis 8-“ → Page an die Quelle angeglichen (Kriterium „Page widerspricht der Quelle nicht“). „ab 8: 0“ ergibt
  sich dort rechnerisch (11 + 1 = 12), nicht geschätzt.

**Selbsttest:** grün (vor und nach der Änderung). JS-Syntax mit `node --check` geprüft.

**Kriterien, wie geprüft** (headless Chrome, DOM-Dump + Screenshots bei 1100 px und 420 px Breite):
- Mini-Balken gestapelt, Länge proportional, Zahl daneben: Screenshot; Breiten 46 % (36), 26 % (20), 15 % (12) usw.
- Segmente nach Bändern der Quelle, Legende, Graustufen: vier Helligkeitsstufen (hell-grün / mittel-blau /
  fast schwarz / hellgrau) + Schraffur für „ungefähr“ — unterscheidbar auch ohne Farbe.
- Nichts erfunden: Sonnleitnerwand, Sauzahn, Riesenbergerwand ganz schraffiert, Tooltip zitiert
  „Schwerpunkt 6. und 7. Grad“ bzw. „6. bis 8. Grad“; Wolkerlmauer ganz grau („Verteilung: k. A. in der Quelle“).
- Tooltip-Text z. B. „36 Routen · bis 6: 6 · 6+ bis 8-: 15 · ab 8: k. A. · ohne Angabe: 15“; Hover und Fokus
  im Screenshot sichtbar, Antippen (Klick) bei 420 px sichtbar. Screenreader: `role="img"` + `aria-label`
  mit demselben Text, sichtbare Zahl `aria-hidden`.
- Zeilen ohne Routenzahl zeigen weiter „–“ (unverändert, kein `data-v`).
- Sortieren nach „Routen“: absteigend Sauzahn 78, Sonnleitnerwand 50, Riesenbergerwand 45, Alter KG 36 … (DOM
  im Test ausgelesen); Filter/Zähler-Code unverändert, Zähler zeigt weiter „11 von 25 Einträgen“.
- Handy: bei 420 px Breite lesbar, Tabelle scrollt wie bisher horizontal.

**Nicht geprüft:** echter Touch auf iOS/Android und echter Screenreader (nur headless Chrome).
