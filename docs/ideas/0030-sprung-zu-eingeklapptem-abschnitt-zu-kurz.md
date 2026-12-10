# 0030: Sprung zu eingeklapptem Abschnitt landet zu kurz

Status: Rohidee · Value: – · Stand: 2026-12-10
Quelle: Runner, 2026-12-10, bei Idee 0025
Berührt: index.html (JS „Idee 0022“, Klick-Handler/`oeffne`)
Konflikte: –
Hängt ab von: –

## Idee

Beobachtet in Headless-Chrome (1280 × 800): Klick auf den Navigationslink „Umkreis“, während #umkreis eingeklappt ist,
klappt den Abschnitt auf, aber die Seite bleibt ca. 800 px vor dem Ziel stehen (Abschnittskopf unten im Fenster statt oben).
Mit der Seite vor Idee 0025 (Commit aa4a9c7) genauso — liegt also nicht an der Sidebar.

Vermutung (nicht geprüft): Das Aufklappen löst per `requestAnimationFrame` ein `resize` aus, die Karten passen sich an,
und das bricht das weiche Scrollen (`scroll-behavior: smooth`) ab — oder das Scrollziel wurde vor dem Aufklappen berechnet.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen; zuerst in einem echten Browser nachstellen)

## Offene Fragen

- Tritt es in einem sichtbaren Browser (Firefox, Chrome, Handy) auch auf, oder nur headless?

## Umsetzung

(trägt der Runner ein)
