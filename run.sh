#!/bin/bash
# The results with rename-file as it is are in run 52174695869. This tries the rename with POSIX semantics.
set -u
export GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD")/gerbil/build PATH=$PWD/gerbil/build/bin:$PATH
p=$GERBIL_BUILD_PREFIX; export GERBIL_LOADPATH=$p/lib GAMBOPT="~~bin=$p/bin,~~lib=$p/lib,~~include=$p/include"
gxi() { timeout 600 gxi.exe "$@"; }
gcc -Wall -municode -o posix.exe posix.c || exit 1
mkdir w; cp rename.ss posix.exe w; cd w; df -T . | tail -1
echo "== START one reader in another process"
printf old > f; MODE=hold gxi rename.ss f > hold.txt 2>&1 & sleep 8
printf new > g; ./posix.exe 1 g f; echo "file while open: $(cat f)"; wait; cat hold.txt; echo "file now: $(cat f)"
echo "== a reader that doesn't share deletion (Python, as fopen of C)"
printf old > f; python -c 'import time; h=open("f"); print("open",flush=True); time.sleep(8); print("reader got", h.read())' & sleep 3
printf new > g; ./posix.exe 1 g f; wait; echo "file now: $(cat f)"
echo "== a loaded object file"
printf '(define loaded-value 1)\n' > obj.scm; gsc.exe -o obj.o1 obj.scm && cp obj.o1 new.o1
MODE=load gxi rename.ss obj.o1 > load.txt 2>&1 & sleep 8
./posix.exe 1 new.o1 obj.o1; wait; cat load.txt
for n in 1 4; do
  echo "== $n writers and 4 readers"
  rm -f f; ./posix.exe 2 f f
  for i in 1 2 3 4; do MODE=read gxi rename.ss f > r$i.txt 2>&1 & done; sleep 4
  for i in $(seq $n); do ./posix.exe 3000 f f > w$i.txt 2>&1 & done
  wait; for i in $(seq $n); do echo "writer: $(cat w$i.txt)"; done
  for i in 1 2 3 4; do echo "reader: $(cut -c1-300 r$i.txt)"; done
done
ls; echo "== END"
