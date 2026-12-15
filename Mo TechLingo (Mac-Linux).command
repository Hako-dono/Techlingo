#!/bin/bash
# TechLingo - local server (macOS / Linux). Serves this folder at http://localhost:8766/
cd "$(dirname "$0")"
PORT=8766
URL="http://localhost:$PORT/"
if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
  SERVER=$!
  trap 'kill $SERVER 2>/dev/null' EXIT
  sleep 1
  if [ -d "/Applications/Google Chrome.app" ]; then open -na "Google Chrome" --args --app="$URL"
  elif command -v open >/dev/null 2>&1; then open "$URL"
  else xdg-open "$URL" >/dev/null 2>&1; fi
  echo "TechLingo dang chay tai $URL"
  echo "Giu cua so nay mo trong luc hoc. Nhan Ctrl+C hoac dong cua so de tat."
  wait $SERVER
else
  echo "Khong tim thay python3 - mo truc tiep file index.html."
  (open index.html || xdg-open index.html) >/dev/null 2>&1
fi
