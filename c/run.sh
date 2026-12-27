#!/bin/bash
# Compile and run the C code of c/std (copies of the modules).
set -uxo pipefail
cd "$(dirname "$0")"
mkdir -p out app/bin app/etc/ssl t
python extract.py std out
failed=0
for m in libcrypto libssl authority; do
  gcc -O1 -Wall -Wextra -Wno-unused-parameter -Wno-unused-function -Wno-discarded-qualifiers -Wno-deprecated-declarations \
    -Wno-sign-compare -I. -o app/bin/$m.exe out/$m.c -lssl -lcrypto -lws2_32 -lcrypt32 || failed=1
done
for dll in $(objdump -p app/bin/libssl.exe | sed -n 's/.*DLL Name: //p' | tr -d '\r'); do
  [ -e "$MINGW_PREFIX/bin/$dll" ] && cp "$MINGW_PREFIX/bin/$dll" app/bin/
done
ls -l app/bin; objdump -p app/bin/lib*-x64.dll | grep 'DLL Name'
set +x
export PATH=$PWD/app/bin:/c/Windows/System32:/usr/bin
pem=$(for f in $(pacman -Qql $(pacman -Qqs ca-certificates | grep ucrt) | grep "pem$") $MINGW_PREFIX/etc/ssl/cert.pem; do [ -s $f ] && ls -l $f >&2 && echo $f; done | grep -i "cert.pem\|tls-ca" | tail -1)
[ -n "$pem" ] || { pacman -Q | grep -i cert; find $MINGW_PREFIX /usr/ssl /etc -name "*ca-bundle*" -o -name "cert.pem" -o -name "tls-ca*"; pem=$(find $MINGW_PREFIX /usr/ssl /etc -name "tls-ca-bundle.pem" -o -name cert.pem -o -name "ca-bundle.crt" | head -1); }
echo "bundle: $pem"
echo "== scrypt"; ./app/bin/libcrypto.exe || failed=1
time ./app/bin/libcrypto.exe leave || failed=1
echo "== authority"; (cd t && ../app/bin/authority.exe && icacls root.key && icacls root.crt) || failed=1
echo "== TLS"
./app/bin/libssl.exe none "$(cygpath -m "$pem")" || failed=1
cp "$pem" app/etc/ssl/cert.pem
./app/bin/libssl.exe || failed=1
exit $failed
