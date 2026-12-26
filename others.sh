#!/bin/bash
# The other tests of Gambit. The C files in the repository are older than the Scheme files,
# so build again with the compiler that is there. This doesn't fail; the log has the results.
set -uxo pipefail
logs=$PWD/logs; cd gambit
m="make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu) RC=:"
if [ -z "${BOOT:-}" ]; then
  time (rm -rf boot gsc-boot; $m bootstrap && $m bootclean && $m core) > "$logs/bootstrap.log" 2>&1 || tail -40 "$logs/bootstrap.log"
fi
t="timeout 900"; $t true || t=
for t1 in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices test-raw-devices; do
  grep -q "^$t1:" tests/makefile || continue
  if $t make -C tests $t1 > "$logs/$t1.log" 2>&1; then echo "$t1 ok"; else echo "$t1 FAILED"; tail -25 "$logs/$t1.log"; fi
done | tee "$logs/results.txt"
