#!/bin/sh
set -eu
for r in ${RELAYS:-https://relay-a.example https://relay-b.example}; do
  s=$(date +%s%N); c=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$r/eth/v1/builder/status" || echo 000)
  e=$(date +%s%N); echo "$r status=$c ms=$(( (e-s)/1000000 ))"
done
