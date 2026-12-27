#!/bin/sh
# gxi-imports.sh N: in the top of a built tree, the wall time of N fresh gxi for each import
# (and for none, the start-up); prints min and median ms
N=${1:-10}
for m in none :std/format :std/encoding/json :std/iter :std/list/list; do
  for i in $(seq 1 "$N"); do
    if [ $m = none ]; then e='(void)'; else e="(import $m)"; fi
    t0=$(date +%s%N); ./run.sh gxi -e "$e" >/dev/null 2>&1 || echo "FAILED $m" >&2; t1=$(date +%s%N)
    echo $(( (t1 - t0) / 1000000 ))
  done | sort -n | awk -v m=$m '{t[NR]=$1} END {printf "gxi %-20s n=%d min %d med %d ms\n", m, NR, t[1], t[int((NR+1)/2)]}'
done
