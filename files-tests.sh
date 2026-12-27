#!/bin/bash
# Run the tests in files-tests.txt. This doesn't fail; the log has the list.
set -uo pipefail
export HERE=$(cygpath -m "$PWD")
export SRC=$HERE/gerbil/src OUT=$PWD/logs/tests
export GERBIL_BUILD_PREFIX=$HERE/gerbil/build
export PATH=$PWD/gerbil/build/bin:$PATH
mkdir -p "$OUT"
xargs -P 4 -I{} ./test1.sh {} < files-tests.txt | tee logs/tests.txt
first=$OUT
for i in $(seq 10); do
  export OUT=$first/again$i; mkdir -p "$OUT"
  printf '%s\n' std/os/process-windows-test.ss std/shell-windows-test.ss std/misc/process-test.ss | xargs -P 3 -I{} ./test1.sh {} | sed "s/^/again $i: /"
done | tee logs/again.txt
OUT=$first
for t in $(grep -v '^ok ' logs/tests.txt | cut -d' ' -f2); do
  echo "=================== $t"; tail -c 3500 "$OUT/${t//\//_}.log"
done
true
