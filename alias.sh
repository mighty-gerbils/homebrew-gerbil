#!/bin/bash
# gxc must not touch a file whose 8.3 short name is one that it needs. C: has short names.
set -uo pipefail
export PATH=$PWD/gerbil/build/bin:$PATH
failed=0
ok() { if [ "$1" = 0 ]; then echo "ok: $2"; else echo "FAILED: $2"; failed=1; fi; }
rm -rf /c/gxc-alias; mkdir -p /c/gxc-alias/lib; cd /c/gxc-alias
cat > sample.ss <<'E'
(export twice)
(begin-syntax (def (helper x) x))
(defrules twice () ((_ x) (begin x x)))
(twice (displayln "loaded"))
E
owner=sample-with-a-long-name.scm
echo "the owner" > lib/$owner
cmd //c 'dir /x lib' | grep -i sample
cmd //c 'if exist lib\SAMPLE~1.SCM echo yes' | grep -q yes; ok $? "SAMPLE~1.SCM is a short name here"
for mode in "" "-S"; do
  timeout 120 gxc.exe $mode -d lib sample.ss > out.txt 2>&1; s=$?
  tail -5 out.txt
  [ $s != 0 ] && [ $s != 124 ]; ok $? "gxc $mode fails ($s)"
  grep -q 'short name of another file' out.txt; ok $? "gxc $mode says why"
  ls lib | grep -qx "$owner"; ok $? "the owner has its name"
  [ "$(cat lib/$owner)" = "the owner" ]; ok $? "the owner has its contents"
done
ls -l lib
# NTFS gives a file made now with the short name the long name of the removed one
rm lib/$owner
start=$SECONDS
timeout 120 gxc.exe -s -d lib sample.ss; ok $? "gxc works without the owner, $((SECONDS - start)) s"
ls lib | grep -qix 'sample~1.scm'; ok $? "sample~1.scm is there"
! ls lib | grep -qx "$owner"; ok $? "the removed name isn't"
ls -l lib
GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe -e '(import :sample)' | grep -q loaded; ok $? "the module loads"
# the name of a tool in capitals
cmd //c 'GXI.EXE -e "(displayln 42)"' | grep -q 42; ok $? "GXI.EXE is gxi"
cmd //c 'GXC.EXE -h' | grep -qi 'gxc'; ok $? "GXC.EXE is gxc"
cmd //c 'gxi.EXE -e "(displayln 43)"' | grep -q 43; ok $? "gxi.EXE is gxi"
exit $failed
