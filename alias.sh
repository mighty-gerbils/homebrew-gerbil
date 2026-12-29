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
for mode in "-S" "-target js -compile-source -o js.packet"; do
  timeout 120 gxc.exe $mode -d lib sample.ss > out.txt 2>&1; s=$?
  tail -5 out.txt
  [ $s != 0 ] && [ $s != 124 ]; ok $? "gxc $mode fails ($s)"
  grep -q 'short name of another file' out.txt; ok $? "gxc $mode says why"
  kept
done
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
# as std/make does it: gxc -compile-source, and another process runs the jobs later
rm -rf lib; mkdir lib
cat > shapesandmore.ss <<'E'
(export #t)
(defstruct other (a))
(begin-syntax (def (g x) x))
(defsyntax (m2 stx) (syntax-case stx () ((_ x) (g #'x))))
E
cat > shapes.ss <<'E'
(export #t)
(defstruct point (x y))
(begin-syntax (def (twice x) [#'begin x x]))
(defsyntax (do-twice stx) (syntax-case stx () ((_ x) (twice #'x))))
E
echo '(import :shapesandmore :shapes) (do-twice (display "again ")) (displayln (point-x (make-point 3 4)) (other-a (make-other (m2 5))))' > use.ss
cat > jobs.ss <<'E'
(import :gerbil/compiler/driver)
(for-each execute-native-compile-job!
  (source-build-native-jobs (call-with-input-file (last (command-line)) read)))
E
for name in shapesandmore shapes; do
  timeout 120 gxc.exe -compile-source -d lib -o $name.packet $name.ss; ok $? "gxc -compile-source $name"
done
grep -q 'short~.*shapes~1.scm' shapes.packet; ok $? "the packet has the redirected file"
cmd //c 'dir /x lib' | grep -i shapes
for name in shapesandmore shapes; do
  timeout 200 gxi.exe jobs.ss $name.packet; ok $? "the jobs of $name"
done
ls lib lib/short~
ls lib | grep -q '^shapes~1.o[0-9]*$'; ok $? "shapes~1 has its object in the library"
GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe use.ss > out.txt 2>&1; head -5 out.txt
grep -q 'again again 35' out.txt; ok $? "a new gxi imports both"
# the files of shapesandmore that are newer, or have a higher number, aren't those of shapes~1
both() {
  GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe use.ss > out.txt 2>&1; head -5 out.txt
  grep -q 'again again 35' out.txt; ok $? "$1"
}
for n in 1 2 3; do timeout 120 gxc.exe -d lib shapesandmore.ss || ok 1 "gxc shapesandmore"; done
cmd //c 'dir /x lib' | grep -i 'shapes'
both "gxi imports both after shapesandmore is newer"
GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe -e '(import :shapesandmore :shapes)' -e '(do-twice (void))' -e '(for-each (lambda (m) (displayln (car m) " " (cdr m))) (filter (lambda (m) (string-prefix? "shapes" (car m))) (list-modules)))' | tee out.txt
grep -q 'shapes~1 .*shapes~1.o[0-9]' out.txt; ok $? "shapes~1 comes from its own object"
# names that only look like those of objects
for n in o99x o099 xo99; do echo junk > "lib/shapes~1.$n"; done; echo junk > 'lib/shapes~1xo98'
both "gxi ignores names that aren't those of objects"
# without the other files there are gaps in the numbers
rm lib/shapesandmore*
GERBIL_LOADPATH='C:/gxc-alias/lib' timeout 60 gxi.exe -e '(import :shapes)' -e '(do-twice (display "again "))' | grep -q 'again again'; ok $? "gxi imports shapes without shapesandmore"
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
