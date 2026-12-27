#!/bin/bash
# The tests of tests-net.txt. This doesn't fail: read the list.
set -uo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
export SSL_CERT_FILE=$(cygpath -m /usr/ssl/cert.pem)
mkdir -p "$OUT"
tr -d '\r' < tests-net.txt | xargs -P "$(nproc)" -I{} ./test1.sh {} | tee logs/tests.txt

# how soon can a port be used again
timeout 900 gxi.exe listen-probe.ss 2>&1 | tee logs/listen.txt
