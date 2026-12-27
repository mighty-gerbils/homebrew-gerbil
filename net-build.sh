#!/bin/bash
# Build std and the tools on the core of an earlier run.
set -euxo pipefail
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
find . -name .git -prune -o -type f -exec touch -d 2026-01-01 {} +
xargs touch < ../../changed.txt
time ./build.sh stdlib
time ./build.sh tools
ls -l ../build/bin
cd ../build/lib
for f in $(find std -name '*~0.scm'); do
  ls "${f%.scm}".o[0-9]* > /dev/null 2>&1 || echo "NO OBJECT FILE: $f"
done
