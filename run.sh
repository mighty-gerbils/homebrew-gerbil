#!/bin/bash
# Build Gambit and run the test of raw devices.
#   run.sh fork|upstream base|first|all [configure arguments]
set -uxo pipefail
where=$1 tree=$2; shift 2
here=$(cd "$(dirname "$0")" && pwd)
logs=$here/logs; mkdir -p "$logs"
git config --global core.autocrlf false
case $where in
  fork) url=https://git.cons.io/mighty-gerbils/gambit.git base=906ef1b7b1a35deb679785bc8d6ed456ea0a581c ;;
  upstream) url=https://github.com/gambit/gambit.git base=4daa37ef747e4b5baed976a4d29f3bf96aa7c185 ;;
esac
mkdir gambit && cd gambit && git init -q && git remote add origin $url || exit 1
for try in 1 2 3; do git fetch -q --depth 1 --no-tags origin $base && break; sleep 10; done
git checkout -q FETCH_HEAD || exit 1
if [ $tree = base ]; then # only the tests
  git apply -v --include='tests/*' "$here/$where-all.patch" || exit 1
else
  git apply -v "$here/$where-$tree.patch" || exit 1
fi
m="make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu) RC=:"
build() { # NAME COMMAND...
  if ! "${@:2}" > "$logs/$1.log" 2>&1; then tail -60 "$logs/$1.log" | cut -c1-300; exit 1; fi
}
build configure ./configure "$@"
if [ "${UNDEF_CLOCK:-}" ]; then echo "#undef HAVE_CLOCK_GETTIME" >> include/config.h; fi
make clean > /dev/null 2>&1
if [ "${BOOT:-}" ]; then # as Gerbil's build.sh
  rm -rf boot gsc-boot
  for i in 1 2; do build boot$i $m bootstrap $BOOT; build clean$i $m bootclean; done
fi
build core $m core
grep -i -A6 'os_io\.[ch].*\(warning\|error\)' "$logs"/*.log | head -150
# Without the change there are no raw devices on Windows.
if [ $tree = base ] && command -v taskkill > /dev/null; then exit 0; fi
if [ $tree = first ]; then exit 0; fi
failed=0
# A native Windows program doesn't end with the timeout command, and it keeps a pipe open.
for i in 1 2 3 4 5; do
  make -C tests test-raw-devices > "$logs/raw$i.log" 2>&1 & pid=$!
  (sleep 200; echo "TIMEOUT" >> "$logs/raw$i.log"; taskkill //F //IM raw-devices.exe || pkill raw-devices) > /dev/null 2>&1 & killer=$!
  wait $pid || failed=1
  kill $killer; cat "$logs/raw$i.log"
  if grep -q TIMEOUT "$logs/raw$i.log"; then failed=1; break; fi
done
exit $failed
