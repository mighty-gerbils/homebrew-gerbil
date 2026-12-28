#!/bin/bash
# The smoke test with a build on this machine, in a throwaway home.
T=$(cd "$1" && pwd); here=$(cd "$(dirname "$0")" && pwd); D=$(mktemp -d "$HOME/.cache/smoke.XXXXXX"); echo "home: $D"
cd "$T" && timeout 400 ./run.sh gxi -e "(import \"$here/smoke.ss\")" -e "(main \"$T/build/bin/gxensemble\" \"$D\")"
