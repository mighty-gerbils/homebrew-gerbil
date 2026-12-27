#!/bin/bash
# The tests of unix-tests.txt, each file in its own process. This doesn't fail; see results.txt.
set -uxo pipefail
here=$PWD
mkdir -p logs/tests
cd gerbil
for t in $(cat "$here/unix-tests.txt"); do
  log=$here/logs/tests/${t//\//_}.log
  if timeout 600 ./build.sh test -v 9 "$t.ss" > "$log" 2>&1 < /dev/null; then echo "ok $t"; else echo "FAILED($?) $t"; fi
done > "$here/logs/results.txt"
cat "$here/logs/results.txt"
grep -a "CASE\|CHECK" "$here/logs/tests/std_os_link-test.log"
