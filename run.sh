#!/bin/bash
# Build Gambit with the patches and test it. On Windows, then build it without the changes
# of the sources, where the new tests must fail.
#   run.sh fork|upstream [configure arguments]
set -uxo pipefail
tree=$1; shift
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$here/logs"
git config --global core.autocrlf false
git config --global user.name build
git config --global user.email build@localhost
case $tree in
  fork) url=https://git.cons.io/mighty-gerbils/gambit.git ;;
  upstream) url=https://github.com/gambit/gambit.git ;;
esac
base=$(cat "$here/patches/$tree/BASE")
mkdir gambit && cd gambit && git init -q && git remote add origin $url
git fetch -q --depth 1 --no-tags origin "$base" || exit 1
git checkout -q FETCH_HEAD || exit 1
git am -q "$here/patches/$tree"/*.patch || exit 1
git log --oneline -6
jobs=$(nproc)
build() {
  ./configure --enable-c-opt="$OPT" --enable-c-opt-rts="$OPT" --enable-debug --enable-debug-c-backtrace \
    --disable-multiple-threaded-vms "$@" > "$here/logs/configure-$name.log" 2>&1 || return 1
  if [ "${UNDEF_CLOCK:-}" ]; then echo "#undef HAVE_CLOCK_GETTIME" >> include/config.h; fi
  make clean > /dev/null 2>&1
  if [ $name = changed ]; then
    # The C files of the repository are older than the Scheme files. Without this, make core
    # uses them as they are. The same steps as in Gerbil's build.sh.
    regs=; if [ $tree = fork ]; then regs=DEFS_OBJ=-D___HOST_PROC_PARAMS_IN_REGS=1; fi
    for i in 1 2; do
      make -j"$jobs" RC=: bootstrap $regs > "$here/logs/bootstrap$i.log" 2>&1 || { tail -40 "$here/logs/bootstrap$i.log"; return 1; }
      make -j"$jobs" RC=: bootclean $regs > /dev/null 2>&1 || return 1
    done
  fi
  make -j"$jobs" RC=: core > "$here/logs/build-$name.log" 2>&1 || { tail -40 "$here/logs/build-$name.log"; return 1; }
  grep -i -A3 'os_io\.c.*warning' "$here/logs/build-$name.log" | head -40
  return 0
}
unit() {
  (cd tests && timeout 300 ../gsi/gsi -:~~bin=../bin,~~lib=../lib,~~include=../include -f "unit-tests/12-os/$1.scm" \
     > "$here/logs/$name-$1.log" 2>&1); s=$?
  echo "$name $1 $s" >> "$here/logs/results.txt"; cat "$here/logs/$name-$1.log"
  return $s
}
tests=$(cd tests/unit-tests/12-os && ls c_compiler_status.scm process_arguments.scm process_signal.scm 2>/dev/null | sed 's/\.scm//')
failed=0

name=changed
build "$@" || exit 1
for t in $tests; do unit $t || failed=1; done
for t in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices; do
  if ! grep -q "^$t:" tests/makefile; then continue; fi
  if timeout 1500 make -C tests $t > "$here/logs/$name-$t.log" 2>&1; then echo "$name $t ok"; else echo "$name $t FAILED"; tail -15 "$here/logs/$name-$t.log"; fi
done | tee -a "$here/logs/results.txt"

name=base
git checkout -q "$base" -- lib/os_io.c bin/gambuild-C.bat.windows.in
build "$@" || exit 1
for t in $tests; do
  if unit $t && [ "$RUNNER_OS" = Windows ]; then echo "$t doesn't find the fault"; failed=1; fi
done
for t in test1 test2 test3 test4 test5 test6 test7 test8 test9 test10 ut test-inline-primitives test-process-devices; do
  if ! grep -q "^$t:" tests/makefile; then continue; fi
  if timeout 1500 make -C tests $t > "$here/logs/$name-$t.log" 2>&1; then echo "$name $t ok"; else echo "$name $t FAILED"; tail -15 "$here/logs/$name-$t.log"; fi
done | tee -a "$here/logs/results.txt"
cat "$here/logs/results.txt"
exit $failed
