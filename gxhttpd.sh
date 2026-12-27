#!/bin/bash
# Build gxhttpd, configure it and read its pages with curl.exe.
set -uxo pipefail
here=$(cygpath -m "$PWD"); curl=/c/Windows/System32/curl.exe
export PATH=$PWD/gerbil/build/bin:$PATH
cd gerbil; . ./build-env.sh; export GERBIL_BUILD_CORES=$(nproc)
(cd src/tools && time gxi ./build.ss) || exit 1
gcc -O2 -s -o build/bin/gxhttpd.exe src/gerbil/launcher.c || exit 1
cd ..; git -C gerbil status --short | head -3; export GERBIL_BUILD_PREFIX=$here/gerbil/build PATH=$PWD/gerbil/build/bin:$PATH
rm -rf h; mkdir -p h/lib; c=$here/gerbil/src/tools/gxhttpd-test; ls -R $c
gxc.exe -d $here/h/lib $c/site/handler.ss
gxhttpd.exe config -c $here/h/config --root $c/content --listen '("inet4:127.0.0.1:18081")' \
  --log-dir $here/h/logs --handlers '(("/handler" . :test/site/handler))' --enable-servlets
echo "config exit $?"; cat h/config
gxhttpd.exe -G $here/h server -c $here/h/config > h/out.txt 2> h/err.txt &
p=$!
for i in $(seq 40); do $curl -s -o /dev/null http://127.0.0.1:18081/ && break; sleep 1; done
for u in / /index.html /handler /servlet.ss /servlet.SS /servlet.ss. '/servlet.ss::$DATA' /none; do
  echo "== $u"; $curl -sS -i --max-time 30 "http://127.0.0.1:18081$u" | tr -d '\r'; echo
done
kill $p; wait $p
cat h/out.txt; head -c 3000 h/err.txt; find h/logs -type f -exec tail -5 {} +
