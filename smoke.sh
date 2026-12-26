#!/bin/bash
# In MSYS2, with MinGW.
set -uxo pipefail
cd gerbil/build/bin
export PATH=$PWD:$PATH
failed=0
t() { timeout 300 "$@" || { echo "FAILED ($?): $*"; failed=1; }; }
objdump -p gerbil.exe | grep 'DLL Name'
objdump -p gsc.exe | grep 'DLL Name'
t gerbil.exe -v
t gerbil.exe -e '(displayln (list 1 (+ 1 1)))'
t gxi.exe -e '(displayln (command-line) (path-expand "~~"))'
t gxc.exe -h
mkdir -p "$RUNNER_TEMP/t"; cd "$RUNNER_TEMP/t"
cat > hello.ss <<'S'
(import :gerbil/gambit)
(export main fact)
(def (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))
(def (main . args) (displayln "hello " args " " (fact 20)))
S
sed -i 1d hello.ss
echo '(package: demo)' > gerbil.pkg
t gxc.exe -d lib hello.ss
find lib -type f | xargs ls -l
GERBIL_LOADPATH=$(cygpath -m "$PWD/lib") t gxi.exe -e '(import :demo/hello)' -e '(displayln (fact 10))'
t gxc.exe -exe -o hello.exe hello.ss
t ./hello.exe a "b c"
objdump -p hello.exe | grep "DLL Name"
exit $failed
