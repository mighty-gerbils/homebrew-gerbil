#!/bin/bash
set -euxo pipefail
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
gsi -v || true
../bootstrap/bin/gsi.exe -e '(begin (pp (list (system-version-string) (system-type) (current-directory) (path-expand "~~") (path-expand "~~lib") (path-expand "/a/b") (path-expand "bin/gsc" "D:/x"))) (exit))' || true
./build.sh boot-gxi
time ./build.sh stage0
