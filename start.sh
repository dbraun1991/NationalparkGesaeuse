#!/usr/bin/env bash
# Startet einen lokalen Webserver für die Pitch-Page und öffnet sie im Browser (macOS und Linux).
# Warum: tile.openstreetmap.org verlangt laut Tile-Nutzungsrichtlinie einen Referer. Öffnet man index.html
# direkt als Datei (file://), schickt der Browser keinen, und die Kartenkacheln laden nicht (Idee 0015).
cd "$(dirname "$0")" || exit 1
PORT=8768  # 8765 und 8767 sind in anderen devland-Projekten vergeben
URL="http://localhost:$PORT"
case "$(uname)" in
  Darwin) OPEN=open ;;
  *) if command -v xdg-open >/dev/null 2>&1; then OPEN=xdg-open; else OPEN=""; fi ;;
esac
oeffnen() { if [[ -n "$OPEN" ]]; then "$OPEN" "$URL" >/dev/null 2>&1; else echo "Bitte im Browser öffnen: $URL"; fi; }

# Läuft der Server schon (z. B. in einem anderen Terminal), nur die Seite öffnen
if python3 -c "import socket,sys; sys.exit(socket.socket().connect_ex(('127.0.0.1',$PORT)))"; then
  oeffnen; exit 0
fi

echo "Pitch-Page: $URL  (beenden mit Strg+C)"
(sleep 0.5; oeffnen) &
# Nur lokal erreichbar, nicht im Netzwerk
exec python3 -m http.server "$PORT" --bind 127.0.0.1
