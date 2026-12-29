#!/bin/bash
# The tests of the core and of std, with the modules that there are.
set -uxo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
mkdir -p "$OUT"
(cd gerbil/src && find gerbil/test std -name '*-test.ss' | sort) | xargs -P "$(nproc)" -I{} ./test1.sh {} > logs/tests.txt
cut -d' ' -f1 logs/tests.txt | sort | uniq -c
grep -v '^ok\|^missing-module' logs/tests.txt
gxi.exe "$HERE/workspace.ss"; ws=$?
# in a package, gxi looks for a workspace too
mkdir -p lone && cd lone && echo '(package: lone)' > gerbil.pkg && echo '(displayln "script ok")' > s.ss
timeout 60 gxi.exe s.ss
exit $ws
