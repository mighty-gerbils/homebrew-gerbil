#!/bin/sh
# The test of ##os-device-release-fd!, in gambit/, with the build that isn't installed
set -eux
d=$PWD; command -v cygpath > /dev/null && d=$(cygpath -m "$PWD")
printf '#!/bin/sh\nexec "%s/gsc/gsc" "-:~~bin=%s/bin,~~lib=%s/lib,~~include=%s/include" "$@"\n' "$d" "$d" "$d" "$d" > gsc-here; chmod +x gsc-here
if command -v cygpath > /dev/null; then sed '/^#include <unistd.h>/r ../release-win.h' gambit-patches/test-raw-release.sh > rel.sh
else cp gambit-patches/test-raw-release.sh rel.sh; fi
if command -v cygpath > /dev/null; then sed -i 's|^work=.*|work=$(cygpath -m "$(mktemp -d)")|' rel.sh; fi
GSC=./gsc-here sh rel.sh
echo "RELEASE OK"
