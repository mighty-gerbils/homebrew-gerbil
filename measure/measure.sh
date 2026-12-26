#!/bin/sh
# © Gerbil contributors
# Packed vs ordinary executable: startup, aggregate PSS of N workers, throughput.
# Usage: measure.sh GERBIL_CHECKOUT [N]
# Builds bench.ss (next to this script) with the checkout's run.sh, packs it, and measures.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
gerbil=$1
workers=${2:-8}
run="$gerbil/run.sh"
out="$here/out"
mkdir -p "$out"
cd "$out"
cp "$here/bench.ss" .
"$run" gxc -O -exe -o bench-plain bench.ss
"$run" gxi -e '(import :std/make/pack)' -e '(pack-executable "bench-plain" "bench-packed")'
# the packed build strips symbols; compare against a stripped ordinary one too
cp bench-plain bench-stripped && strip bench-stripped
for b in bench-plain bench-stripped bench-packed; do echo "$b size: $(wc -c < $b) bytes"; done
# warm up the page cache
for b in bench-stripped bench-packed; do "./$b"; done

startup() { # program runs
  s=$(date +%s.%N)
  i=0; while [ $i -lt "$2" ]; do "./$1"; i=$((i+1)); done
  e=$(date +%s.%N)
  echo "$1 startup: $(echo "($e - $s) * 1000 / $2" | bc -l | cut -c1-6) ms/run over $2 runs"
}

pss() { # program
  pids=""
  i=0
  while [ $i -lt "$workers" ]; do
    "./$1" idle > "ready.$i" & pids="$pids $!"
    i=$((i+1))
  done
  for i in $(seq 0 $((workers-1))); do
    w=0
    until grep -q ready "ready.$i" 2>/dev/null; do
      w=$((w+1)); [ $w -lt 600 ] || { echo "worker $i of $1 never got ready" >&2; kill $pids; exit 1; }
      sleep 0.1
    done
  done
  total=0; rss=0
  for p in $pids; do
    total=$((total + $(awk '/^Pss:/ {print $2}' /proc/$p/smaps_rollup)))
    rss=$((rss + $(awk '/^Rss:/ {print $2}' /proc/$p/smaps_rollup)))
  done
  kill $pids; wait 2>/dev/null || :
  rm -f ready.*
  echo "$1 x$workers: PSS total $total kB ($((total / workers)) kB/worker), RSS total $rss kB"
}

for b in bench-stripped bench-packed; do startup $b 50; done
for b in bench-stripped bench-packed; do pss $b; done
for b in bench-stripped bench-packed; do
  for t in 1 2 3; do echo "$b throughput: $(./$b work 3) round trips/s"; done
done
