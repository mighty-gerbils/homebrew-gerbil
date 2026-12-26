#!/bin/bash
# Which modules of std compile on Windows?
set -uxo pipefail
. gerbil/build-env.sh
export PATH=$PWD/gerbil/build/bin:$PATH
export GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD/gerbil/build")
export LIB=$GERBIL_BUILD_PREFIX/lib SRC=$(cygpath -m "$PWD/gerbil/src") OUT=$PWD/logs/std
mkdir -p "$OUT"
time make -k -j"$(nproc)" -f mods.mk OUT="$OUT" > logs/modules.log 2>&1
for t in env gxrun gxdoc gxprof gxtags gxtest gxpkg; do
  if timeout 900 gxc.exe -O -d "$LIB" "$SRC/tools/$t.ss" > "logs/tool-$t.log" 2>&1 < /dev/null; then echo "ok tool $t"
  else echo "FAILED tool $t"; tail -n 12 "logs/tool-$t.log"; fi
done
grep -c '^ok' logs/modules.log
grep '^FAILED' logs/modules.log
(cd "$OUT" && find . -name '*.done' | sed 's,^\./,,;s,\.done$,,' | sort) > logs/std-built.txt
find "$OUT" -name '*.done' -delete
./tests.sh 2>&1 | tee logs/tests.log
true
