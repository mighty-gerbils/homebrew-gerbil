#!/bin/sh
# vyzo's test of who owns the descriptor, in gambit/, with the build that isn't installed
set -eux
d=$PWD; command -v cygpath > /dev/null && d=$(cygpath -m "$PWD")
printf '#!/bin/sh\nexec "%s/gsc/gsc" "-:~~bin=%s/bin,~~lib=%s/lib,~~include=%s/include" "$@"\n' "$d" "$d" "$d" "$d" > gsc-here; chmod +x gsc-here
if command -v cygpath > /dev/null; then sed 's|"/dev/null"|"NUL"|; s|<unistd.h>|<io.h>|' gambit-patches/test-raw-ownership.sh > own.sh
else cp gambit-patches/test-raw-ownership.sh own.sh; fi
if command -v cygpath > /dev/null; then sed -i 's|^work=.*|work=$(cygpath -m "$(mktemp -d)")|' own.sh; fi
GSC=./gsc-here sh own.sh
echo "OWNERSHIP OK"
