#!/bin/sh
# The JavaScript build has the browser REPL only with GERBIL_JS_REPL=yes; run it at the top of the tree
set -eu
out="$1"
unset GERBIL_JS_REPL
test ! -e build/lib/js/repl
[ -z "$(find build/lib/js -name '*js__repl*')" ]; echo "ok   lib/js has no REPL"
src/gerbil/js/build.sh "$out"
test -s "$out/gerbil.js"
test ! -e "$out/repl" -a ! -e "$out/repl.js" -a ! -e "$out/codemirror.tgz"; echo "ok   no REPL by default"
GERBIL_JS_REPL=yes src/gerbil/js/build.sh "$out"
test -s "$out/repl.js" -a -s "$out/repl/index.html"; echo "ok   a REPL with GERBIL_JS_REPL=yes"
src/gerbil/js/build.sh "$out"
test ! -e "$out/repl" -a ! -e "$out/repl.js"; echo "ok   the old REPL is removed"
