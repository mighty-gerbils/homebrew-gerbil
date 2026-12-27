#!/bin/bash
# The tests of tests-net.txt. This doesn't fail: read the list.
set -uo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
[ -s /ucrt64/etc/ssl/cert.pem ] || cp /usr/ssl/cert.pem /ucrt64/etc/ssl/cert.pem
mkdir -p "$OUT"
tr -d '\r' < tests-net.txt | while read t; do ./test1.sh $t; done | tee logs/tests.txt
for t in $(grep -v '^ok' logs/tests.txt | cut -d' ' -f2); do
  echo "=========== $t"; f=$OUT/${t//\//_}.log; grep -a -v '^ *$' "$f" | cut -c1-300 | head -c 9000; echo; echo ...; tail -c 1500 "$f"
done
