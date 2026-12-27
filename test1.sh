#!/bin/bash
# Run one test file of the tree; $1 is relative to src.
log=$OUT/${1//\//_}.log
start=$SECONDS
cd "$SRC" && TEST_FILE=$1 timeout ${LIMIT:-240} gxi.exe "$HERE/gxtest-lite.ss" > "$log" 2>&1 < /dev/null
s=$?
if [ $s = 0 ]; then r="ok"
elif [ $s = 124 ]; then r="TIMEOUT"
elif grep -q 'annot find library module\|odule not found' "$log"; then r="missing-module"
else r="FAILED($s)"; fi
detail=
[ "$r" = ok ] || detail=$(grep -a -i -m1 -A3 'annot find library\|not found\|\*\*\* ERROR\|FAILED\|\.\.\. .*fail' "$log" | tr '\n' ' ' | tr -d '\r' | cut -c1-260)
echo "$r $1 $((SECONDS - start))s $detail"
