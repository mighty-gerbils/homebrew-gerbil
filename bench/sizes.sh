#!/bin/bash
# sizes.sh WHAT: in the top of a built tree, the sizes in bytes of the compiled output by phase.
#   c   build/lib (.o1 and .scm of std and gerbil, by phase), libgerbil, the whole lib dir
#   js  build-js/lib (.js and .scm by phase)
#   dist  gerbil-scheme's dist (std: runtime and .macros.js), the repl, the npm tarball
set -u
sum() { find "$@" -type f -print0 2>/dev/null | du -cb --files0-from=- 2>/dev/null | tail -1 | cut -f1; }
count() { find "$@" -type f 2>/dev/null | wc -l; }
# phase DIR EXT: the files of DIR with extension EXT, split into ~0~types, ~1+ (macro phases), ~0 and the rest
phase() {
  local d=$1 x=$2
  printf '%-22s %-4s types %11d (%4d)  meta %11d (%4d)  ~0 %11d (%4d)  other %11d (%4d)  total %11d (%4d)\n' "$d" "$x" \
    "$(sum $d -name "*~0~types.$x")" "$(count $d -name "*~0~types.$x")" \
    "$(sum $d -name "*~[1-9]*.$x")" "$(count $d -name "*~[1-9]*.$x")" \
    "$(sum $d -name "*~0.$x")" "$(count $d -name "*~0.$x")" \
    "$(sum $d -name "*.$x" ! -name "*~*")" "$(count $d -name "*.$x" ! -name "*~*")" \
    "$(sum $d -name "*.$x")" "$(count $d -name "*.$x")"
}
case $1 in
  c)
    for d in build/lib/std build/lib/gerbil build/lib/lang build/lib/srfi build/lib/clan; do
      [ -d $d ] || continue
      phase $d o1; phase $d scm
    done
    echo "syntax-quote::t sites in build/lib/std/*.scm: $(grep -o 'gx#syntax-quote::t' -r build/lib/std --include='*.scm' | wc -l)"
    echo "core-deserialize-mark sites in build/lib/std/*.scm: $(grep -o 'gx#core-deserialize-mark' -r build/lib/std --include='*.scm' | wc -l)"
    ls -l build/lib/libgerbil* 2>/dev/null
    echo "build/lib all: $(du -sb build/lib | cut -f1)"
    ;;
  js)
    for d in build-js/lib/std build-js/lib/gerbil; do phase $d js; phase $d scm; done
    echo "build-js/lib all: $(du -sb build-js/lib | cut -f1)"
    echo "build-js/repl all: $(du -sb build-js/repl | cut -f1)"
    ;;
  dist)
    D=src/gerbil/js/gerbil-scheme/dist
    echo "dist/std runtime .js: $(sum $D/std -name '*.js' ! -name '*.macros.js') ($(count $D/std -name '*.js' ! -name '*.macros.js'))"
    echo "dist/std .macros.js: $(sum $D/std -name '*.macros.js') ($(count $D/std -name '*.macros.js'))"
    echo "dist/std all: $(du -sb $D/std | cut -f1)"
    echo "dist/trim all: $(du -sb $D/trim | cut -f1)"
    echo "dist all: $(du -sb $D | cut -f1)"
    for f in gerbil.js expander-modules.js compiler-modules.js; do echo "dist/$f: $(stat -c %s $D/$f)"; done
    echo "build-js/repl all: $(du -sb build-js/repl | cut -f1)"
    echo "build-js/repl/std all: $(du -sb build-js/repl/std 2>/dev/null | cut -f1)"
    ;;
esac
