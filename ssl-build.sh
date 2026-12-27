#!/bin/bash
# Build the modules of modules.txt on the finished core, or again on the build of an earlier run.
set -uxo pipefail
here=$PWD
cd gerbil
python - "$here/modules.txt" src/std/build-windows.ss <<'P'
import sys
mods = open(sys.argv[1]).read().split()
s = open(sys.argv[2], encoding='utf-8').read()
a, b = s.index('(def windows-modules'), s.index('(def (windows-build-spec')
open(sys.argv[2], 'w', encoding='utf-8', newline='\n').write(s[:a] + "(def windows-modules '(" + ' '.join('"%s"' % m for m in mods) + '))\n\n' + s[b:])
P
# std/make goes by the time of files: only the changed ones are new
(cd src/std && find . -type f ! -name '*-test.ss' ! -name version.ss -print0 | sort -z | xargs -0 sha256sum) > "$here/sources.new"
if [ -s build/sources.sum ]; then
  find src/std src/gerbil -type f -exec touch -d 2020-01-01 {} +
  diff build/sources.sum "$here/sources.new" | sed -n 's/^> [0-9a-f]* [ *]//p' > "$here/changed"
  cat "$here/changed"; (cd src/std && xargs -r -d '\n' touch < "$here/changed")
fi
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
time ./build.sh stdlib
r=$?
# only these tools: the others need more modules
sed -i "s,(windows '(.*,(windows '(\"env\" \"gxrun\" \"gxtest\" \"gxpkg/lock\" \"gxpkg\" \"gxtags\"," tools/build-spec.ss
sed -i '/^ *"gxhttpd\/opt" "gxhttpd\/config" "gxhttpd\/server" "gxhttpd"))$/s/.*/))/' tools/build-spec.ss
grep -A4 windows tools/build-spec.ss
[ $r = 0 ] && { time ./build.sh tools; r=$?; }
cd ../build/lib
missing=0
for m in $(cat "$here/modules.txt"); do [ -e std/$m.ssi ] || { echo "NOT BUILT: $m"; missing=1; }; done
for f in $(find std -name '*~0.scm'); do ls "${f%.scm}".o[0-9]* > /dev/null 2>&1 || { echo "NO OBJECT FILE: $f"; missing=1; }; done
cp "$here/sources.new" ../sources.sum
if [ $r = 0 ] && [ $missing = 0 ]; then echo "ALL BUILT"; exit 0; fi
exit 1
