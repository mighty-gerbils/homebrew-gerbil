#!/bin/sh
# Run the std tests group by group, so that a crash in one group doesn't hide the others.
# Usage: tests.sh GERBIL_CHECKOUT LOGDIR
gerbil=$1
logs=$2
cd "$gerbil"
groups="std/io/... std/encoding/... std/net/... std/format/... std/serde/... std/text/... std/ensemble/..."
for d in src/std/*/; do
  g=std/$(basename "$d")/...
  case " $groups " in *" $g "*) ;; *) find "$d" -name '*-test.ss' | grep -q . && groups="$groups $g" ;; esac
done
for f in src/std/*-test.ss; do groups="$groups ${f#src/}"; done
status=0
# std/ensemble has timing-dependent tests: run it three times
for g in $groups std/ensemble/... std/ensemble/...; do
  log="$logs/test-$(echo "$g" | sed 's|[/.]\+|_|g').log"
  [ -e "$log" ] && log="$log.$(ls "$log"* | wc -l)"
  if ./build.sh test "$g" > "$log" 2>&1; then
    echo "PASS $g"
  else
    echo "FAIL $g"; status=1
    grep -E "^ERROR|^\*\*\* ERROR|Segmentation|^MODULE " "$log" | grep -B1 -E "ERROR|Segmentation" | tail -20
  fi
done
exit $status
