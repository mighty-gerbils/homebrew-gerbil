#!/bin/bash
# The tests of tests.txt. This doesn't fail; the log has the list.
set -uxo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
pacman -Q | grep -i 'openssl\|ca-cert'; which openssl; openssl version -a
mkdir -p "$OUT"
sed 's,^,std/,;s,$,.ss,' tests.txt | xargs -P 2 -I{} ./test1.sh {} > logs/tests.txt
cat logs/tests.txt
set +x
for t in $(grep -v '^ok ' logs/tests.txt | cut -d' ' -f2); do echo "::group::$t"; tail -c 6000 "$OUT/${t//\//_}.log"; echo "::endgroup::"; done
true
