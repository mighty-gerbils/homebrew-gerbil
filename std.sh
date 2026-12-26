#!/bin/bash
# The modules of std and the tools that src/std/build-windows.ss and src/tools/build-spec.ss have.
set -euxo pipefail
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
time ./build.sh stdlib
time ./build.sh tools
ls -l ../build/bin
# every module must have native code: a .scm alone is one that failed
cd ../build/lib
missing=0
for f in $(find std gerbil/tools -name '*~0.scm'); do
  if ! ls "${f%.scm}".o[0-9]* > /dev/null 2>&1; then echo "NO OBJECT FILE: $f"; missing=1; fi
done
exit $missing
