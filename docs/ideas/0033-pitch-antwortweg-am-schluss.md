# 0033: Pitch: Antwortweg am Schluss („Bist du dabei?“)

Status: Umgesetzt · Value: 7 · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0028 (UI/UX-Analyse, Befund B1)
Berührt: index.html (`#dabei`)
Konflikte: –
Hängt ab von: –

## Idee

Der Schluss fragt „Bist du dabei?“, bietet aber keinen Knopf, keinen Kontakt und keine Frist. Vorschlag aus der Analyse: deutlicher Knopf (Messenger-Gruppe, Umfrage oder `mailto:`) plus „Zusage bis …“.

Priorität laut Analyse: **hoch**, geschätzter Aufwand: klein. Details: [docs/analyse/ui-ux.md](../analyse/ui-ux.md).

## Akzeptanzkriterien

Entscheidung des Nutzers (2026-12-10): **kein Kontakt auf der Seite** (sie ist öffentlich) und **keine Frist**.

1. `#dabei` endet mit einem deutlich hervorgehobenen Handlungs-Block statt nur einer Frage, z. B. „Sag in unserer Gruppe
   Bescheid, ob du dabei bist.“ Er ist optisch wie ein Knopf bzw. eine Box gestaltet (Kontrast AA), aber **kein Link
   nach außen**: keine Adresse, keine Telefonnummer, kein Einladungs- oder Umfrage-Link, kein `mailto:`.
2. Keine Frist und kein Datum zum Zusagen.
3. Optional ein interner Link „Nochmal alles auf einen Blick“ nach oben zum Überblick (Idee 0035), falls es den schon gibt.
4. Funktioniert am Handy (390 px) und im Druck (0042: dunkler Text auf Weiß).
5. Selbsttest grün. Screenshot `#dabei` bei 1280 und 390 px.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-10.

**Geändert:** `index.html`
- `#dabei` endet mit dem Handlungs-Block `<p class="antwort">` „→ Sag in unserer Gruppe Bescheid, ob du dabei bist.“: weiße Box
  wie ein Knopf, Waldgrün auf Weiß (7,87:1), Schatten in Latschengrün. **Kein Link nach außen**, kein Kontakt, keine Frist.
- Darunter der interne Link „Nochmal alles auf einen Blick ↑“ (`#ueberblick`, Idee 0035).
- Druck (`@media print`): Abschnitt dunkler Text auf Weiß, Box mit dunklem Rahmen, Rücklink ausgeblendet,
  `break-inside: avoid` (vorher stand die Box allein auf der nächsten Seite).

**Selbsttest:** grün.

**Kriterien, geprüft mit Headless-Chrome (CDP):**
1. Hervorgehobener Block, Kontrast AA (7,87:1); einziger Link in `#dabei` ist `#ueberblick`. ✔
2. Keine Frist, kein Datum zum Zusagen. ✔
3. Rücklink zum Überblick. ✔
4. 390 px: Box 355 px breit, kein waagerechtes Scrollen; Druck-PDF: Überschrift und Box auf einer Seite, dunkel auf Weiß. ✔
5. Screenshots 1280 und 390 px. ✔
