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

# gambuild-C.bat as installed: the same but for the last line, and gsc tells when gcc fails
b=../build/bin/gambuild-C.bat
grep -c $'\r$' $b || true
cmp -l gambit/bin/gambuild-C.bat $b | wc -l || true
t=$(mktemp -d); cd "$t"
echo '(display "native")' > good.scm
echo '(c-declare "#include <no-such-file.h>")' > bad.scm
gsc=$OLDPWD/../build/bin/gsc.exe
"$gsc" good.scm
ls -l good.o1
if "$gsc" bad.scm; then echo "gsc hides the failure of gcc"; exit 1; fi
