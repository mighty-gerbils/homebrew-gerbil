#!/bin/sh
# Sizes of compiled modules that define interface extension methods.
# Usage: sizes.sh GERBIL_CHECKOUT
set -eu
here=$(cd "$(dirname "$0")" && pwd)
gerbil=$1
run="$gerbil/run.sh"
lib="$gerbil/build/lib"
sz() { [ -f "$1" ] && echo "size: $(wc -c < "$1") $2" || echo "size: missing $2"; }
text() { [ -f "$1" ] && echo "size: $(size -A "$1" | awk '$1==".text"{print $2}') $2(.text)" || echo "size: missing $2"; }
for m in std/io/bio/reader std/io/bio/writer std/encoding/protobuf/io std/format/ioutil \
         std/serde/serialize std/encoding/json/io gerbil/runtime/hash; do
  sz "$lib/$m~0.scm" "C $m~0.scm"
  sz "$lib/$m~0.o1" "C $m~0.o1"
  s=$(echo "$m" | sed 's|/|__|g')
  text "$lib/static/$s.o" "C static/$s.o"
done
out="$here/out"
# gxc -target js links with gambuild-js, which only a Gambit configured for js installs
[ -x "$gerbil/build/bin/gambuild-js" ] || cp "$gerbil/src/gambit/bin/gambuild-js" "$gerbil/build/bin/" || :
rm -rf "$out"; mkdir -p "$out/js" "$out/c"
# JavaScript output of the same std modules, compiled against the C build's interfaces
for m in std/io/bio/reader std/io/bio/writer std/encoding/protobuf/io std/format/ioutil; do
  (cd "$gerbil/src" && "$run" gxc -target js -O -d "$out/js" "$m.ss") > "$out/js.log" 2>&1 || { tail -5 "$out/js.log"; echo "JS link failed for $m"; }
  sz "$out/js/$m~0.js" "JS $m~0.js"
  sz "$out/js/$m~0.o1" "JS $m~0.o1"
  sz "$out/js/$m~0.scm" "JS $m~0.scm"
done
# protobuf schemas
cd "$here/pbs"
for f in ten big wide; do
  "$run" gxc -O -d "$out/c" "$f.ss" > "$out/pbs-c.log" 2>&1 || { tail -30 "$out/pbs-c.log"; echo "size: failed C pbs/$f"; }
  sz "$out/c/pbs/$f~0.scm" "C pbs/$f~0.scm"
  sz "$out/c/pbs/$f~0.o1" "C pbs/$f~0.o1"
  "$run" gxc -target js -O -d "$out/js" "$f.ss" > "$out/pbs-js.log" 2>&1 || { tail -5 "$out/pbs-js.log"; echo "JS link failed for pbs/$f"; }
  sz "$out/js/pbs/$f~0.scm" "JS pbs/$f~0.scm"
  sz "$out/js/pbs/$f~0.js" "JS pbs/$f~0.js"
  sz "$out/js/pbs/$f~0.o1" "JS pbs/$f~0.o1"
done
