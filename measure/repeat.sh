#!/bin/sh
# Run one test file N times; print PASS/FAIL and seconds for each run.
# Usage: repeat.sh GERBIL_CHECKOUT LOGDIR N TEST
gerbil=$1; logs=$2; n=$3; t=$4
cd "$gerbil"
status=0; i=1
while [ $i -le "$n" ]; do
  log="$logs/repeat-$i.log"
  s=$(date +%s)
  if ./build.sh test "$t" > "$log" 2>&1; then r=PASS; else r=FAIL; status=1; fi
  echo "$r $t run $i: $(( $(date +%s) - s ))s"
  [ $r = FAIL ] && grep -E "^MODULE |^ERROR|^\*\*\* ERROR" "$log" | grep -B1 ERROR | head -12
  i=$((i+1))
done
exit $status
