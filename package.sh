#!/bin/bash
# Make the zip from a finished build, in MSYS2.
set -euxo pipefail
here=$(cd "$(dirname "$0")" && pwd)
version=$(cat "$here/VERSION")
name=gerbil-$version-windows-x86_64
out=$here/dist/$name
rm -rf "$out"; mkdir -p "$out/licenses"
cp -r gerbil/build/bin gerbil/build/lib gerbil/build/include "$out/"
rm -rf "$out/lib/.make"
# Gambit prefers a .scm that is newer than the .o1 next to it, and unpacking may do that.
# gxc -exe uses lib/static.
find "$out/lib" -name '*.o1' | sed 's/o1$/scm/' | xargs -d '\n' rm -f
# the GCC runtime and winpthreads are linked in the programs
for pkg in gcc libs crt headers winpthreads libwinpthread; do
  for f in "$MINGW_PREFIX/share/licenses/"*$pkg*; do
    if [ -e "$f" ]; then mkdir -p "$out/licenses/mingw"; cp -r "$f" "$out/licenses/mingw/"; fi
  done
done
find "$out/bin" -name '*.exe' -exec strip {} +
cp gerbil/LICENSE-*.txt "$out/licenses/"
cp gerbil/src/gambit/LICENSE-2.0.txt "$out/licenses/gambit-LICENSE-2.0.txt"
cp gerbil/src/gambit/LGPL.txt "$out/licenses/gambit-LGPL.txt"
# The DLLs of MinGW that the programs and modules load, and what those load
all=$here/logs/dlls.txt; : > "$all"
todo=$(find "$out" -name '*.exe' -o -name '*.o[0-9]*' -type f)
while [ -n "$todo" ]; do
  next=
  for f in $todo; do
    objdump -p "$f" 2>/dev/null | sed -n 's/.*DLL Name: //p' | tr -d '\r' | sed "s|\$| ${f#"$out"/}|" >> "$all"
  done
  for dll in $(cut -d' ' -f1 "$all" | sort -u); do
    if [ -e "$MINGW_PREFIX/bin/$dll" ] && [ ! -e "$out/bin/$dll" ]; then
      cp "$MINGW_PREFIX/bin/$dll" "$out/bin/"
      next="$next $out/bin/$dll"
      pkg=$(pacman -Qqo "$MINGW_PREFIX/bin/$dll")
      mkdir -p "$out/licenses/$pkg"
      pacman -Ql "$pkg" | sed -n 's/^[^ ]* //p' | grep -i '/licenses/.*[^/]$' | xargs -r -I{} cp {} "$out/licenses/$pkg/"
      pacman -Q "$pkg" >> "$out/licenses/$pkg/PACKAGE"
      ls "$out/licenses/$pkg"
    fi
  done
  todo=$next
done
cut -d' ' -f1 "$all" | sort | uniq -c | sort -rn
# The OpenSSL of MSYS2 looks for the certificates of the authorities in ../etc/ssl of its DLL.
# The file of the UCRT64 package can be empty, so this is the one of MSYS2, the list of Mozilla.
if ls "$out"/bin/libssl-*.dll > /dev/null 2>&1; then
  [ "$(grep -c 'BEGIN CERTIFICATE' /usr/ssl/cert.pem)" -gt 50 ]
  mkdir -p "$out/etc/ssl" "$out/licenses/ca-certificates"
  cp /usr/ssl/cert.pem "$out/etc/ssl/cert.pem"
  pacman -Q ca-certificates > "$out/licenses/ca-certificates/PACKAGE"
  echo "Mozilla's list of certificate authorities, under the MPL 2.0: https://www.mozilla.org/MPL/2.0/" >> "$out/licenses/ca-certificates/PACKAGE"
fi
cat > "$out/README.txt" <<R
Gerbil $version for Windows, x86-64: an experiment, not a release.

  bin\\gxi.exe      the interpreter
  bin\\gxc.exe      the compiler; it needs gcc of a MinGW-w64 with UCRT on the PATH

The folder can be anywhere. What works and what is missing: std-modules.txt has the modules
of the standard library that this build has. There are no processes and actors of :std yet, and no gxpkg or gxtest.

HTTPS and SSL check certificates with etc\\ssl\\cert.pem, Mozilla's list of the day of this build,
as OpenSSL doesn't use the certificates of Windows. The variable SSL_CERT_FILE can name another
file. A program of gxc -exe that uses SSL needs the libssl and libcrypto DLLs beside it, and
etc\\ssl beside its folder: app\\bin\\program.exe and app\\etc\\ssl\\cert.pem.
R
(cd "$out/lib/std" && find . -name '*.ssi' | sed 's,^\./,,;s,\.ssi$,,' | sort) > "$out/std-modules.txt"
wc -l "$out/std-modules.txt"
du -sh "$out" "$out"/*
# On a drive with short names, system~0~types.o1 can get the name SYSTEM~1.O1, and unpacking
# system~1.o1 would then replace it. So the files with a name like that are first.
cd "$here/dist"
short='/([^/~]{1,6}~[0-9]|[^/~]{1,5}~[0-9][0-9])\.[^/]*$'
{ find "$name" -type f | grep -E "$short"; find "$name" -type f | grep -vE "$short"; } > files
xargs -d '\n' sha256sum < files | sed 's/ \*/  /' > "$name.sha256"
rm -f "$name.zip"
zip -X -q -9 "$name.zip" -@ < files
unzip -l "$name.zip" | head -8 || true
ls -l "$name.zip"; wc -l files
