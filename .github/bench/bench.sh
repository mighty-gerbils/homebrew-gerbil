#!/bin/bash
# A/B of a cached small file: v0.19.1-staging's caching handler (/base) against the
# patched one (/new), in one compiled server; requests/s with wrk, without conditional
# fields, and with If-None-Match, which /new answers with 304. $1: the gerbil checkout.
set -euo pipefail
gerbil=$1
here=$(cd $(dirname $0) && pwd)
work=/var/tmp/bench
rm -rf $work; mkdir -p $work/site
printf 'body{}\n' > $work/site/plain.css
$gerbil/run.sh gxc -O -exe -o $work/server $here/bench.ss
$work/server $work/site 8090 > $work/server.log 2>&1 &
pid=$!
trap 'kill $pid 2>/dev/null || true' EXIT
for i in $(seq 100); do curl -s -o /dev/null http://127.0.0.1:8090/base && break; sleep 0.2; done
echo "=== /base"; curl -sS -D - -o /dev/null http://127.0.0.1:8090/base
echo "=== /new"; curl -sS -D - -o /dev/null http://127.0.0.1:8090/new
etag=$(curl -sS -D - -o /dev/null http://127.0.0.1:8090/new | tr -d '\r' | sed -n 's/^ETag: //p')
inm="If-None-Match: $etag"
echo "=== /new, $inm"; curl -sS -D - -o /dev/null -H "$inm" http://127.0.0.1:8090/new
wrk -t2 -c16 -d3s http://127.0.0.1:8090/base > /dev/null
wrk -t2 -c16 -d3s http://127.0.0.1:8090/new > /dev/null
rate () { wrk -t2 -c16 -d8s "$@" | sed -n 's/^Requests\/sec: *//p'; }
echo "=== /base-fields"; curl -sS -D - -o /dev/null http://127.0.0.1:8090/base-fields
echo "=== /new-off"; curl -sS -D - -o /dev/null http://127.0.0.1:8090/new-off
echo "requests/s, 2 threads, 16 connections, 8 s each, alternating"
echo "/base: staging; /base-fields: staging with constant fields as long as /new's;"
echo "/new-off: the patched handler by default; /new: with validators and no-cache; /new 304: with If-None-Match"
paths=(base new-off base-fields new new-304)
url () { echo http://127.0.0.1:8090/${1%-304}; }
for round in 1 2 3 4 5 6; do
  # forward in odd rounds, backward in even ones, so that order does not favor one
  if [ $((round % 2)) = 1 ]; then order=(0 1 2 3 4); else order=(4 3 2 1 0); fi
  declare -A got=()
  for i in "${order[@]}"; do
    p=${paths[$i]}
    if [ $p = new-304 ]; then got[$p]=$(rate -H "$inm" $(url $p)); else got[$p]=$(rate $(url $p)); fi
  done
  echo "round $round: /base ${got[base]}, /new-off ${got[new-off]}, /base-fields ${got[base-fields]}," \
       "/new ${got[new]}, /new 304 ${got[new-304]}"
done
