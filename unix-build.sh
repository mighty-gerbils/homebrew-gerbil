#!/bin/bash
# A full build on Linux or macOS.
set -euxo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd gerbil
./configure --version-string="$(cat "$here/VERSION")" --prefix="$HOME/prefix" --enable-march=
time make -j"$GERBIL_BUILD_CORES"
ls -l build/bin
