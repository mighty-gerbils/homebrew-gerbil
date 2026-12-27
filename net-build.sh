#!/bin/bash
# Build only the modules of modules.txt, on the finished core.
set -euxo pipefail
here=$PWD
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
# the list of modules is a filter of build-spec.ss
awk 'BEGIN { print "(def windows-modules (quote (" } { print "\"" $1 "\"" } END { print ")))" }' "$here/modules.txt" > std/list.txt
awk '/^\(def windows-modules/ { skip = 1; while ((getline l < "std/list.txt") > 0) print l } /^\(def \(windows-build-spec/ { skip = 0 } !skip' std/build-windows.ss > std/bw.txt
mv std/bw.txt std/build-windows.ss; rm std/list.txt; tail -8 std/build-windows.ss
time ./build.sh stdlib
cd ../build/lib
for f in $(find std -name '*~0.scm'); do
  ls "${f%.scm}".o[0-9]* > /dev/null 2>&1 || echo "NO OBJECT FILE: $f"
done
