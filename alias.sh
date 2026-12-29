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
kept() {
  ls lib | grep -qx "$owner"; ok $? "the owner has its name"
  [ "$(cat lib/$owner)" = "the owner" ]; ok $? "the owner has its contents"
}
loads() {
  GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe -e '(import :sample)' | grep -q loaded; ok $? "the module loads"
}
# without objects, there is no other place for the Scheme file
timeout 120 gxc.exe -S -d lib sample.ss > out.txt 2>&1; s=$?
tail -5 out.txt
[ $s != 0 ] && [ $s != 124 ]; ok $? "gxc -S fails ($s)"
grep -q 'short name of another file' out.txt; ok $? "gxc -S says why"
kept
for mode in "" "-g"; do
  timeout 120 gxc.exe $mode -d lib sample.ss; ok $? "gxc $mode works next to the owner"
  kept; loads
done
cmd //c 'dir /x lib'; ls -lR lib
# NTFS gives a file made now with the short name the long name of the removed one
rm lib/$owner
timeout 120 gxc.exe -d lib sample.ss; ok $? "gxc works without the owner"
! ls lib | grep -qx "$owner"; ok $? "the removed name isn't there"
loads
sleep 16
timeout 120 gxc.exe -d lib sample.ss; ok $? "gxc works later"
ls lib | grep -qix 'sample~1.scm'; ok $? "sample~1.scm is there"
loads
# the name of a tool in capitals
echo '(displayln "started by " (path-strip-directory (car (command-line))))' > name.ss
for name in gxi.exe GXI.EXE gxi.EXE GXI; do
  out=$(cmd //c "$name name.ss" 2>&1); echo "$out" | head -5
  echo "$out" | grep -q 'started by'; ok $? "$name is gxi"
done
for name in gxc.exe GXC.EXE; do
  out=$(cmd //c "$name -h" 2>&1); echo "$out" | grep -q 'treat compiler warnings as errors'; ok $? "$name is gxc"
done
exit $failed
