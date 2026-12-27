#!/bin/bash
# Serve pages from a program of gxc -exe, and read them with its own client and with curl.exe.
set -uxo pipefail
export PATH=$PWD/gerbil/build/bin:$PATH
export GERBIL_BUILD_PREFIX=$(cygpath -m "$PWD/gerbil/build")
curl=/c/Windows/System32/curl.exe
mkdir -p demo/files; echo '(package: demo)' > demo/gerbil.pkg; cp demo.ss demo/
cd demo; echo "a file" > files/a.txt; echo secret > secret.txt
run() {
  timeout 120 "$@" 18080 files 12 > out.txt 2> err.txt &
  for i in $(seq 60); do grep -q '^/big' out.txt && break; sleep 1; done
  $curl -sS -i --max-time 5 http://127.0.0.1:18080/ | tr -d '\r'
  $curl -sS -i --max-time 5 --path-as-is 'http://127.0.0.1:18080/files/..\secret.txt' | tr -d '\r'
  $curl -sS --max-time 20 -o big.bin -w '%{http_code} %{size_download} bytes %{time_total}s\n' http://127.0.0.1:18080/big
  wait %1; echo "exit $?"
  cat out.txt; head -c 3000 err.txt
}
echo "== interpreted"; run gxi.exe demo.ss
#echo "== compiled"; time gxc.exe -exe -o demo.exe demo.ss && ls -l demo.exe && run ./demo.exe
netstat -an | grep 18080 | head -3
true
