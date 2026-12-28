#!/bin/bash
# The other tests of Gambit. The C files in the repository are older than the Scheme files,
# so build again with the compiler that is there. Only the tests of processes
# make this fail; the log has the results.
set -uxo pipefail
tree=$1
logs=$PWD/logs; cd gambit
m="make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu) RC=:"
if [ -z "${BOOT:-}" ]; then
  time (rm -rf boot gsc-boot; $m bootstrap && $m bootclean && $m core) > "$logs/bootstrap.log" 2>&1 || tail -40 "$logs/bootstrap.log"
fi
command -v timeout > /dev/null || timeout() { shift; "$@"; } # macOS
t="timeout 900"
for t1 in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices test-raw-devices; do
  grep -q "^$t1:" tests/makefile || continue
  if $t make -C tests $t1 > "$logs/$t1.log" 2>&1; then echo "$t1 ok"; else echo "$t1 FAILED"; tail -25 "$logs/$t1.log"; fi
done | tee "$logs/results.txt"

# the tests of processes, more often; they fail on Windows before the change
cd tests; failed=0
for t1 in process_wait process_signal rename_file unicode_above_bmp; do
  f=unit-tests/12-os/$t1.scm; [ -f $f ] || continue
  bad=0
  for i in 1 2 3 4 5 6 7 8 9 10; do
    timeout 100 ../gsi/gsi -:~~bin=../bin,~~lib=../lib,~~include=../include,debug-settings=-,io-settings=lu -f $f > out.txt 2>&1 || { bad=$((bad+1)); head -5 out.txt; }
  done
  echo "RESULT $tree $t1: $bad of 10 failed" | tee -a "$logs/results.txt"
  [ $bad = 0 ] || failed=1
done
[ $tree = base ] || exit $failed
