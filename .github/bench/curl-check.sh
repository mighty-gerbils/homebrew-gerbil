#!/bin/bash
# vyzo's requests from the review of #1755, against a gxhttpd worker of the build
# in $1 (the gerbil checkout); prints each request and response head, and fails
# when a response is not what the negotiation should give.
set -euo pipefail
gerbil=$1
work=/var/tmp/curl-check
rm -rf $work; mkdir -p $work/site $work/gp
site=$work/site
printf app > $site/app.js
printf BR > $site/app.js.br
printf ZST > $site/app.js.zst
printf GZ > $site/app.js.gz
head -c 100000 /dev/zero | tr '\0' A > $site/big.js
cp $site/big.js $site/big.js.gz
head -c 10000 /dev/zero | tr '\0' B > $site/medium.txt
head -c 100000 /dev/zero | tr '\0' C > $site/big.txt
cd $gerbil
./run.sh gxhttpd config -c $work/site.conf --root $site \
  --listen '("inet4:127.0.0.1:8080")' --log-dir $work/logs
./run.sh gxhttpd -G $work/gp server -c $work/site.conf > $work/server.log 2>&1 &
pid=$!
trap 'kill $pid 2>/dev/null || true; cat $work/server.log' EXIT
for i in $(seq 100); do curl -s -o /dev/null http://127.0.0.1:8080/app.js && break; sleep 0.2; done

fail=0
# request PATH EXPECTED-CODING EXPECTED-BODY-START [curl -H args...]
request () {
  local path=$1 coding=$2 start=$3; shift 3
  echo "=================== GET $path $*"
  curl -sS -v -o $work/body -D $work/head "$@" http://127.0.0.1:8080$path 2>&1 \
    | grep -E '^> ' | tr -d '\r'
  tr -d '\r' < $work/head
  local got size first
  got=$(tr -d '\r' < $work/head | sed -n 's/^Content-Encoding: //Ip' | tr '\n' ' ')
  size=$(wc -c < $work/body)
  first=$(head -c 3 $work/body)
  echo "body: $size bytes, starting $(head -c 8 $work/body | od -An -c | tr -s ' ')"
  if [ "$got" != "$coding " ] || [ "${first:0:${#start}}" != "$start" ]; then
    echo "!!! expected Content-Encoding: $coding and a body starting $start"
    fail=1
  fi
}
gz=$'\x1f\x8b'
request /big.js identity AAA -H 'Accept-Encoding: gzip;q=0'
request /app.js gzip GZ -H 'Accept-Encoding: br;q=0.1, gzip;q=1'
request /app.js gzip GZ -H 'Accept-Encoding: deflate' -H 'Accept-Encoding: gzip'
# the same rules when the body is compressed as it is sent: write! (10 KB), begin! (100 KB)
for path in /medium.txt /big.txt; do
  b=$([ $path = /big.txt ] && echo CCC || echo BBB)
  request $path identity $b -H 'Accept-Encoding: gzip;q=0'
  request $path gzip "$gz" -H 'Accept-Encoding: deflate;q=0.5, gzip'
  request $path deflate '' -H 'Accept-Encoding: gzip;q=0.5, deflate'
  request $path gzip "$gz" -H 'Accept-Encoding: deflate' -H 'Accept-Encoding: gzip'
  request $path identity $b -H 'Accept-Encoding: *;q=0'
done
exit $fail
