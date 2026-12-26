# in the Gerbil tree after the build: ./run.sh sh run.sh <this directory>
set -eu
here="$1"; js="$GERBIL_BUILD_PREFIX/lib/js"; out="${2:-/tmp/js-out}"; mkdir -p "$out"
(cd src; gxi gerbil/js/std-order.ss) > "$out/order"
ORDER="$out/order" GERBIL_LOADPATH="$js:$GERBIL_BUILD_PREFIX/lib" gxi "$here/survey.ss" "$js" > "$out/survey"
echo "linkable: $(grep -c '^ok' "$out/survey")"; echo "not linkable:"; grep -v '^ok' "$out/survey" | cut -d'|' -f1,2
for t in sig mem load ws heap ensemble; do gxc -target js -exe -o "$out/$t.js" "$here/$t.ss" > "$out/$t.log" 2>&1 || { cat "$out/$t.log"; exit 1; }; done
echo "== sig"; node "$out/sig.js" & p=$!; sleep 15; kill -USR2 $p; wait $p
echo "== ws"; node "$out/ws.js" & p=$!; sleep 25; kill -TERM $p; wait $p
for t in mem load heap ensemble; do echo "== $t"; node "$out/$t.js"; done
