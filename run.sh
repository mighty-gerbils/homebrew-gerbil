#!/bin/bash
# Build Gambit and run the test of raw devices, then the other tests.
#   run.sh fork|upstream changed|base OPTIONS [configure arguments]
set -uxo pipefail
where=$1 tree=$2; shift 2
here=$(cd "$(dirname "$0")" && pwd)
logs=$here/logs; mkdir -p "$logs"
git config --global core.autocrlf false
case $where in
  fork) url=https://git.cons.io/mighty-gerbils/gambit.git base=1bd0121505ad5c014f42ac9d0e1e4f0cb94144c6 ;;
  upstream) url=https://github.com/gambit/gambit.git base=4daa37ef747e4b5baed976a4d29f3bf96aa7c185 ;;
esac
mkdir gambit && cd gambit && git init -q && git remote add origin $url || exit 1
for try in 1 2 3; do git fetch -q --depth 1 --no-tags origin $base && break; sleep 10; done
git checkout -q FETCH_HEAD || exit 1
if [ $tree = changed ]; then
  git apply -v "$here/raw.patch" || exit 1
else
  git apply -v --include='tests/*' "$here/raw.patch" || exit 1
fi
./configure "$@" > "$logs/configure.log" 2>&1 || { tail -40 "$logs/configure.log"; exit 1; }
if [ "${UNDEF_CLOCK:-}" ]; then echo "#undef HAVE_CLOCK_GETTIME" >> include/config.h; fi
make clean > /dev/null 2>&1
# The C files in the repository are older than the Scheme files, so build twice.
m="make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu) RC=:"
time (rm -rf boot gsc-boot; $m bootstrap ${BOOT:-} && $m bootclean && $m core) > "$logs/build.log" 2>&1 || { tail -60 "$logs/build.log" | cut -c1-300; exit 1; }
grep -i -A6 'os_io\.[ch].*\(warning\|error\)' "$logs/build.log" | head -150
failed=0
t="timeout 300"; $t true || t=
cd tests
for i in 1 2 3; do
  time $t make test-raw-devices 2>&1 | tee -a "$logs/raw.log" || failed=1
done
for t1 in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices; do
  grep -q "^$t1:" makefile || continue
  if ${t:+timeout 1500} make $t1 > "$logs/$t1.log" 2>&1; then echo "$t1 ok"; else echo "$t1 FAILED"; tail -15 "$logs/$t1.log"; fi
done | tee "$logs/results.txt"
cat "$logs/results.txt"
exit $failed
