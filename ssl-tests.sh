#!/bin/bash
# The tests of tests.txt. This doesn't fail; the log has the list.
set -uxo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests LIMIT=2400
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
mkdir -p "$OUT"
sed 's,$,.ss,' tests.txt | xargs -P 4 -I{} ./test1.sh {} > logs/tests.txt
cat logs/tests.txt
set +x
for t in $(grep -v '^ok ' logs/tests.txt | cut -d' ' -f2); do echo "::group::$t"; grep -v '^\[[0-9]*\]' "$OUT/${t//\//_}.log" | cut -c1-600 | tail -c 12000; echo "::endgroup::"; done
true
