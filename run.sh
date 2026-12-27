#!/bin/bash
set -u
export GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD")/gerbil/build PATH=$PWD/gerbil/build/bin:$PATH
p=$GERBIL_BUILD_PREFIX; export GERBIL_LOADPATH=$p/lib GAMBOPT="~~bin=$p/bin,~~lib=$p/lib,~~include=$p/include"
gxi() { timeout 600 gxi.exe "$@"; }
cmd //c ver
mkdir w; cp rename.ss w; cd w
echo "== one reader in another process"
printf old > f; MODE=hold gxi rename.ss f > hold.txt 2>&1 & sleep 8
printf new > g; MODE=rename gxi rename.ss g f; wait; cat hold.txt; echo "file now: $(cat f)"
echo "== a reader that doesn't share deletion (Python, as fopen of C)"
printf old > f; python -c 'import time; h=open("f"); print("open",flush=True); time.sleep(8); print("reader got", h.read())' & sleep 3
printf new > g; MODE=rename gxi rename.ss g f; wait; echo "file now: $(cat f)"
echo "== a loaded object file"
printf '(define loaded-value 1)\n' > obj.scm; gsc.exe -o obj.o1 obj.scm && cp obj.o1 new.o1
MODE=load gxi rename.ss obj.o1 > load.txt 2>&1 & sleep 8
MODE=rename gxi rename.ss new.o1 obj.o1; wait; cat load.txt
for n in 1 4; do
  echo "== $n writers and 4 readers, 300 replacements each"
  rm -f f; MODE=write N=1 gxi rename.ss f
  for i in $(seq $n); do MODE=write N=300 gxi rename.ss f > w$i.txt 2>&1 & done
  for i in 1 2 3 4; do MODE=read gxi rename.ss f > r$i.txt 2>&1 & done
  wait; for i in $(seq $n); do echo "writer: $(cat w$i.txt)"; done
  for i in 1 2 3 4; do echo "reader: $(cat r$i.txt)"; done; ls
done
true
