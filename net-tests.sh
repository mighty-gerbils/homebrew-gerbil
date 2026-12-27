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

# the ones that failed before, again
mkdir -p logs/again
for i in 1 2 3; do for t in std/ensemble/client/shell-test.ss std/ensemble/agent-test.ss std/ensemble/network/network-e2e-test.ss std/ensemble/svc/sys/loader-test.ss std/io/socket/socket-test.ss; do
  OUT=$PWD/logs/again ./test1.sh $t; done; done | tee logs/again.txt
