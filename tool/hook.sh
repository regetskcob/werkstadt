#!/bin/sh
# Claude-Code-Hook: leitet das Ereignis (JSON auf stdin) an den Werkstadt-Collector weiter.
# Blockiert nie: kurze Zeitgrenze, Fehler werden verschluckt.
curl -s -m 1 -X POST -H 'Content-Type: application/json' --data-binary @- \
  "http://localhost:${WERKSTADT_PORT:-7777}/event" >/dev/null 2>&1 || true
exit 0
