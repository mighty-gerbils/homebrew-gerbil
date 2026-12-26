#!/bin/bash
# lib/js after a full build with target js; run it at the top of that tree
set -eu
lib=$PWD/build/lib/js work=$(mktemp -d) failures=0
check() { # NAME COMMAND...
    local name=$1 status=0; shift
    ( set -e; "$@" ) > "$work/log" 2>&1 || status=$?
    if [ $status = 0 ]; then echo "ok   $name"
    else echo "FAIL $name"; tail -n 20 "$work/log"; failures=$((failures + 1)); fi
}
program() {
    local dir=$work/program$1; rm -rf "$dir"; mkdir -p "$dir"
    printf '(import :std/format :std/encoding/json)\n(export main)\n(def (main . args) (displayln (format "%%d %%a" 42 (call-with-output-string (cut write-json <> [1 2])))))\n' > "$dir/p.ss"
    GERBIL_PATH=$dir/g ./run.sh gxc -target js -exe -o "$dir/p.js" "$dir/p.ss"
    node "$dir/p.js" | tee "$dir/out"; grep -qF '42 [1,2]' "$dir/out"
}
up_to_date() { make js | tee "$work/make"; grep -q 'up to date' "$work/make"; }
changed() { ! grep -q 'up to date' "$work/make2"; }
echo "std modules of this system: $(find "$lib/std" -name '*.ssi' | wc -l); $(du -sh "$lib" | cut -f1)"
check "no build directory is left" test ! -e "$lib/build" -a ! -e "$lib.tmp"
check "std is compiled to js" test -n "$(find "$lib/static" -name 'std__format*.js')"
check "a program" program 1
time check "make js does nothing again" up_to_date
time check "read-only library" bash -c "chmod -R a-w '$lib'"
time check "a program with a read-only library" program 2
chmod -R u+w "$lib"
# interrupted: no library, a clear error, and the next one repairs it
echo ';; changed' >> src/std/iter.ss
timeout -s INT 40 make js > "$work/interrupted" 2>&1 || true
check "interrupted: there is no library" test ! -e "$lib"
if program 3 > "$work/none" 2>&1; then echo "FAIL a program without a library"; failures=$((failures + 1))
else echo "ok   error without a library: $(tail -n 2 "$work/none" | tr '\n' ' ')"; fi
time make js > "$work/make2" 2>&1 || { tail -n 30 "$work/make2"; failures=$((failures + 1)); }
grep 'failed:' "$work/make2"
check "it is built again after a change" changed
check "a program after that" program 4
# an error in one module has to stop it, also outside Linux
echo '(this-is-an-error' >> src/std/iter.ss
if make js > "$work/error" 2>&1; then echo "FAIL an error is ignored"; failures=$((failures + 1)); else echo "ok   an error stops it"; fi
check "and leaves no library" test ! -e "$lib"
echo "$failures failures"; [ $failures = 0 ]
