#!/bin/bash
# A/B of a cached small file without precompressed copies: v0.19.1-staging's caching
# handler (/base) against the branch's (/new), in one compiled server; rates with wrk,
# then stat calls per request under strace. $1: the gerbil checkout.
set -euo pipefail
gerbil=$1
here=$(cd $(dirname $0) && pwd)
work=/var/tmp/bench
rm -rf $work; mkdir -p $work/site
printf 'body{}\n' > $work/site/plain.css
$gerbil/run.sh gxc -O -exe -o $work/server $here/bench.ss
start () { # start [strace args...]: the server on 8090, in the background
  "$@" $work/server $work/site 8090 > $work/server.log 2>&1 &
  pid=$!
  for i in $(seq 100); do curl -s -o /dev/null http://127.0.0.1:8090/base && return; sleep 0.2; done
  cat $work/server.log; exit 1
}
stop () { pkill -f "^$work/server $work/site" || true; wait $pid || true; }
ae='Accept-Encoding: gzip, deflate, br, zstd'
start
wrk -t2 -c16 -d3s http://127.0.0.1:8090/base > /dev/null
wrk -t2 -c16 -d3s http://127.0.0.1:8090/new > /dev/null
echo "requests/s, 2 threads, 16 connections, 8 s each, alternating"
for round in 1 2 3 4; do
  for p in base new; do
    a=$(wrk -t2 -c16 -d8s http://127.0.0.1:8090/$p | sed -n 's/^Requests\/sec: *//p')
    b=$(wrk -t2 -c16 -d8s -H "$ae" http://127.0.0.1:8090/$p | sed -n 's/^Requests\/sec: *//p')
    echo "round $round /$p: no Accept-Encoding $a, with Accept-Encoding $b"
  done
done
stop
for p in base new; do
  for h in none ae; do
    start strace -f -qq -c -e trace=%stat,%file -o $work/strace-$p-$h.txt
    if [ $h = ae ]; then hdr=(-H "$ae"); else hdr=(); fi
    n=$(wrk -t1 -c4 -d4s "${hdr[@]}" http://127.0.0.1:8090/$p | sed -n 's/^ *\([0-9]*\) requests in.*/\1/p')
    stop
    echo "=== /$p, Accept-Encoding: $h, $n requests (plus 1 to see it start)"
    cat $work/strace-$p-$h.txt
  done
done
