#!/bin/bash
# The tests in unix-tests.txt. This doesn't fail: read the list.
set -uo pipefail
here=$PWD
mkdir -p logs/tests
cd gerbil
while read -r t; do
  log=$here/logs/tests/${t//\//_}.log
  if timeout 300 ./build.sh test "$t" > "$log" 2>&1 < /dev/null; then echo "ok $t"; else echo "FAILED($?) $t"; fi
done < "$here/unix-tests.txt" | tee "$here/logs/results.txt"
for t in $(grep -v '^ok' "$here/logs/results.txt" | cut -d' ' -f2); do
  echo "=================== $t"; tail -c 2500 "$here/logs/tests/${t//\//_}.log"
done
true
