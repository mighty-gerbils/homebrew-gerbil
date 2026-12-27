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

# once more with the logs of the network
export OUT=$PWD/logs/e2e GERBIL_LOG_LEVEL=DEBUG
mkdir -p "$OUT"
for i in 1 2 3; do ./test1.sh std/ensemble/network/network-e2e-test.ss; mv "$OUT"/*e2e-test.ss.log "$OUT/$i.log"; done | tee logs/e2e.txt
