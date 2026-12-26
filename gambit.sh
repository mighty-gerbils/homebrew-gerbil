#!/bin/bash
# Configure Gerbil and build its Gambit.
set -euxo pipefail
here=$(cd "$(dirname "$0")" && pwd)
uname -a; gcc --version; gcc -dumpspecs | grep -n -i -A1 'pthread' || true
cd gerbil
sh src/gambit/config.guess || true
tag=$(git -C src/gambit rev-parse HEAD)
./configure --version-string="$(cat "$here/VERSION")" --prefix=/opt/gerbil --disable-shared \
  --enable-march= --with-gambit="$tag"
cat build-env.sh
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
./build.sh prepare
time ./build.sh gambit
ls -l ../build/* ../bootstrap/* | head -80
