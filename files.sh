#!/bin/bash
# Compile the modules in modules.txt that changed, over the build tree in ./gerbil.
set -euxo pipefail
here=$PWD
cp partial-build.ss gerbil/src/std/
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc) SRC=$(cygpath -m "$PWD/src") GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD/build")
export PATH=$PWD/build/bin:$PATH
# Git gives all sources the time of the checkout: only those with other contents are new.
find src/std src/gerbil -type f -exec touch -d 2001-01-01 {} +
(find src/std src/gerbil -type f | sort | xargs sha1sum) > sums.new
if [ -e build/sums ]; then
  { diff build/sums sums.new || true; } | sed -n 's/^> [^ ]* .//p' | xargs -r touch
else
  git status --porcelain -uall src/std | cut -c4- | xargs -r touch
fi
mv sums.new build/sums
MODULES=$(cat "$here/modules.txt") gxi.exe "$here/partial.ss"
