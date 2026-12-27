#!/bin/bash
# The tests of the core and of std, with the modules that there are.
set -uxo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
mkdir -p "$OUT"
export SSL_CERT_FILE=$(cygpath -m /usr/ssl/cert.pem) # the zip has this file
(cd gerbil/src && find gerbil/test std tools -name '*-test.ss' | sort) | xargs -P "$(nproc)" -I{} ./test1.sh {} > logs/tests.txt
cut -d' ' -f1 logs/tests.txt | sort | uniq -c
grep -v '^ok\|^missing-module' logs/tests.txt
true
