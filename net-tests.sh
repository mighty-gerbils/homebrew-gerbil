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

# what two tests hide: the logs of the network, and the errors of a child
export OUT=$PWD/logs/e2e GERBIL_LOG_LEVEL=DEBUG
mkdir -p "$OUT"
./test1.sh std/ensemble/network/network-e2e-test.ss | tee logs/e2e.txt
sed -i 's/(invoke "gxi"/(run-process ["gxi" "-e" (format "%s" (quasiquote (begin (import :std\/ensemble\/server :std\/ensemble\/server\/util :std\/ensemble\/svc\/sys\/control :std\/ensemble\/host\/api :std\/sync\/completion :std\/sync\/threads :std\/actor :std\/os\/pid :std\/os\/error :std\/os\/file :std\/os\/exec :std\/misc\/process) (unquote body))))] check-status: #f)) (def (unused-child body) (invoke "gxi"/' gerbil/src/std/ensemble/server/runner-test.ss
./test1.sh std/ensemble/server/runner-test.ss | tee -a logs/e2e.txt
