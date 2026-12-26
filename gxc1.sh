#!/bin/bash
# Compile one module of std, and keep its log.
m=$1; shift
mkdir -p "$(dirname "$OUT/$m")"
start=$SECONDS
if timeout 900 gxc.exe -O -d "$LIB" "$@" "$SRC/std/$m.ss" > "$OUT/$m.log" 2>&1 < /dev/null; then
  touch "$OUT/$m.done"; echo "ok $m $((SECONDS - start))s"
else
  s=$?; echo "FAILED $m ($s)"; tail -n 25 "$OUT/$m.log"; exit 1
fi
