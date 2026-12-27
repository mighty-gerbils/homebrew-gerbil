#!/bin/bash
# Build Gambit and run its tests, without (base) or with (all) the change, or also with the second
# change for lists of names. The new test is in all of them.
#   run.sh base|all|listing [configure arguments]
set -uxo pipefail
tree=$1; shift
here=$(cd "$(dirname "$0")" && pwd)
logs=$here/logs; mkdir -p "$logs"
git config --global core.autocrlf false
mkdir gambit && cd gambit && git init -q && git remote add origin https://git.cons.io/mighty-gerbils/gambit.git || exit 1
for try in 1 2 3; do git fetch -q --depth 1 --no-tags origin 500b4a4e583511cb72654cb02bad2f0d645012fd && break; sleep 10; done
git checkout -q FETCH_HEAD || exit 1
if [ $tree = base ]; then git apply -v --include='tests/*' "$here/change.patch" || exit 1
elif [ $tree = listing ]; then git apply -v "$here/listing.patch" || exit 1
else git apply -v "$here/change.patch" || exit 1; fi
m="make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu) RC=:"
build() { # NAME COMMAND...
  if ! "${@:2}" > "$logs/$1.log" 2>&1; then tail -60 "$logs/$1.log" | cut -c1-300; exit 1; fi
}
build configure ./configure "$@"
if [ "${UNDEF_CLOCK:-}" ]; then echo "#undef HAVE_CLOCK_GETTIME" >> include/config.h; fi
make clean > /dev/null 2>&1
build core $m core
grep -A6 '\(c_intf\|os_shell\|os_files\)\.c.*\(warning\|error\)' "$logs"/core.log | head -60
# The C files in the repository are older than the Scheme files.
rm -rf boot gsc-boot
build bootstrap $m bootstrap; build bootclean $m bootclean; build core2 $m core
cp ../probe.scm ../ctypes.scm ../strict.scm tests/; cd tests
o=-:~~bin=../bin,~~lib=../lib,~~include=../include,debug-settings=-,io-settings=lu
command -v timeout > /dev/null || timeout() { shift; "$@"; } # macOS
if command -v taskkill > /dev/null; then ${CC_LONE:-gcc} $([ -n "${CC_LONE:-}" ] && echo -Fe:lone.exe || echo -o lone.exe) ../../lone.c > "$logs/lone.log" 2>&1; cat "$logs/lone.log"; fi
timeout 100 ../gsi/gsi $o -f probe.scm > "$logs/probe.txt" 2>&1; echo "status $?" >> "$logs/probe.txt"
strict=0; if [ -f lone.exe ]; then timeout 200 ../gsi/gsi $o -f strict.scm > "$logs/strict.txt" 2>&1; strict=$?; echo "status $strict" >> "$logs/strict.txt"; fi
timeout 200 ../gsc/gsc $o -o ctypes.o1 ctypes.scm > "$logs/ctypes.txt" 2>&1; timeout 60 ../gsi/gsi $o ctypes.o1 >> "$logs/ctypes.txt" 2>&1
timeout 60 ../gsi/gsi $o -f unit-tests/12-os/unicode_above_bmp.scm > "$logs/new-test.txt" 2>&1; echo "status $?" >> "$logs/new-test.txt"
rm -f strict.scm strict-child.scm probe.scm ctypes.scm ctypes.o1 child.scm lone.exe lone.obj; cd ..
for t1 in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices; do
  grep -q "^$t1:" tests/makefile || continue
  if timeout 1200 make -C tests $t1 > "$logs/$t1.log" 2>&1; then echo "$t1 ok"; else echo "$t1 FAILED"; fi
done > "$logs/results.txt" 2>&1
set +x
for f in probe strict ctypes new-test results; do [ -f "$logs/$f.txt" ] && echo "=== $f"; cut -c1-400 "$logs/$f.txt"; done
echo "=== ut"; tr '\r' '\n' < "$logs/ut.log" | grep -a 'FAILED\|PASSED\|\*\*\*' | tail -40 | cut -c1-300
[ $tree = base ] || [ $strict = 0 ] # the strict lists have to work
