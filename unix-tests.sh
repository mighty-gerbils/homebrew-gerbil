#!/bin/bash
# The tests of the core, and of the modules of std that the commits touch or that use them.
# Each file has its own process. This doesn't fail: compare results.txt with that of the base.
set -uxo pipefail
here=$PWD
mkdir -p logs/tests
cd gerbil/src
tests=$(ls gerbil/test/*-test.ss std/make-test.ss std/time/*-test.ss std/format/*-test.ss std/format-test.ss \
  std/io/*-test.ss std/io/*/*-test.ss std/os/*-test.ss std/cli/*-test.ss tools/gxrun-test.ss tools/gxtest-test.ss tools/gxpkg-test.ss tools/gxpkg/*-test.ss tools/gxtags-test.ss 2>/dev/null)
make_tests=$(find std/make std/crypto std/net std/log std/db std/encoding/protobuf std/ensemble/ucan \
  std/ensemble/keystore -name '*-test.ss' 2>/dev/null)
make_tests="$make_tests std/interactive-test.ss std/string/uuid-test.ss std/text/markup/djot-test.ss"
cd ..
for t in $tests $make_tests; do
  log=$here/logs/tests/${t//\//_}.log
  if timeout 400 ./build.sh test "$t" > "$log" 2>&1 < /dev/null; then echo "ok $t"; else echo "FAILED($?) $t"; fi
done > "$here/logs/results.txt"
grep -v '^ok' "$here/logs/results.txt"
grep -c '^ok' "$here/logs/results.txt"
