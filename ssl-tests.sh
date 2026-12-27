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
# what a server says of a client that closes at once
sed -e "s/(catch (ssl-error? e) 'refused)/(catch (ssl-error? e) (displayln (Error-message e) \" \" (Error-irritants e)) 'refused)/" \
  -e 's/^ *(before-close)$//' -e 's/(import /(import :std\/error /' gerbil/src/std/net/ssl/mutual-tls-test.ss > gerbil/src/std/net/ssl/at-once-test.ss
./test1.sh std/net/ssl/at-once-test.ss; grep -v '^\[' "$OUT/std_net_ssl_at-once-test.ss.log" | cut -c1-300 | head -40
for t in $(grep -v '^ok ' logs/tests.txt | cut -d' ' -f2); do echo "::group::$t"; tail -c 6000 "$OUT/${t//\//_}.log"; echo "::endgroup::"; done
true
