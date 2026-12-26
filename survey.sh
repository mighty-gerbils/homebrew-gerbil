#!/bin/bash
# Which modules of std compile on Windows?
set -uxo pipefail
. gerbil/build-env.sh
export PATH=$PWD/gerbil/build/bin:$PATH
export GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD/gerbil/build")
export LIB=$GERBIL_BUILD_PREFIX/lib SRC=$(cygpath -m "$PWD/gerbil/src") OUT=$PWD/logs/std
mkdir -p "$OUT"
time make -k -j"$(nproc)" -f mods.mk OUT="$OUT" > logs/modules.log 2>&1
grep -c '^ok' logs/modules.log
grep '^FAILED' logs/modules.log
(cd "$OUT" && find . -name '*.done' | sed 's,^\./,,;s,\.done$,,' | sort) > logs/std-built.txt
find "$OUT" -name '*.done' -delete
true
