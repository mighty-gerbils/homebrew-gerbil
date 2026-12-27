#!/bin/bash
# Validators and Cache-Control end to end: a gxhttpd worker of the build in $1 (the
# gerbil checkout), configured with --cache-control; prints each request and response
# head, and fails when a response is not as expected.
set -euo pipefail
gerbil=$1
work=/var/tmp/curl-check
rm -rf $work; mkdir -p $work/site/app $work/gp
site=$work/site
printf '<p>index</p>\n' > $site/index.html
printf app > $site/app.js
printf BR > $site/app.js.br
printf GZ > $site/app.js.gz
printf 'hashed bundle' > $site/app/main-1a2b3c.js
head -c 10000 /dev/zero | tr '\0' B > $site/medium.txt
cd $gerbil
start () {
  ./run.sh gxhttpd config -c $work/site.conf --print
  ./run.sh gxhttpd -G $work/gp server -c $work/site.conf > $work/server.log 2>&1 &
  pid=$!
  for i in $(seq 100); do curl -s -o /dev/null http://127.0.0.1:8080/ && return; sleep 0.2; done
  cat $work/server.log; exit 1
}
stop () {
  pkill -f "gxhttpd -G $work/gp server" || true
  wait $pid || true
  cat $work/server.log
  for i in $(seq 50); do curl -s -o /dev/null http://127.0.0.1:8080/ || return 0; sleep 0.2; done
}
trap 'pkill -f "gxhttpd -G $work/gp server" || true' EXIT
fail=0
# request PATH EXPECTED-STATUS [curl args...]: the head of the response in $work/head
request () {
  local path=$1 status=$2; shift 2
  echo "=================== $path $*"
  curl -sS -v -o $work/body -D $work/head.raw "$@" http://127.0.0.1:8080$path 2>&1 \
    | grep -E '^> ' | tr -d '\r'
  tr -d '\r' < $work/head.raw > $work/head
  cat $work/head
  echo "body: $(wc -c < $work/body) bytes"
  if ! head -1 $work/head | grep -q " $status "; then
    echo "!!! expected status $status"; fail=1
  fi
}
field () { sed -n "s/^$1: //Ip" $work/head; }
expect () { # expect NAME VALUE
  if [ "$(field "$1")" != "$2" ]; then echo "!!! expected $1: $2"; fail=1; fi
}

# by default: no validators, no Cache-Control, no 304
./run.sh gxhttpd config -c $work/site.conf --root $site \
  --listen '("inet4:127.0.0.1:8080")' --log-dir $work/logs
start
request / 200 -H 'If-None-Match: *'
expect ETag ""; expect Last-Modified ""; expect Cache-Control ""
request /app.js 200 -H 'Accept-Encoding: br' -H 'If-Modified-Since: Fri, 31 Dec 9999 23:59:59 GMT'
expect ETag ""; expect Content-Encoding br
stop
# validators, and Cache-Control by path
./run.sh gxhttpd config -c $work/site.conf --enable-validators \
  --cache-control '(("/" . "no-cache") ("/app" . "public, max-age=31536000, immutable"))'
start
request / 200
expect Cache-Control no-cache
etag=$(field ETag); lm=$(field Last-Modified)
request / 304 -H "If-None-Match: $etag"
expect ETag "$etag"; expect Cache-Control no-cache
request / 304 -H "If-None-Match: \"x\", W/$etag"
request / 304 -H "If-Modified-Since: $lm"
request / 200 -H "If-None-Match: \"x\"" -H "If-Modified-Since: $lm"
request / 304 -I -H "If-None-Match: *"
request /app/main-1a2b3c.js 200
expect Cache-Control "public, max-age=31536000, immutable"
hashed=$(field ETag)
request /app/main-1a2b3c.js 304 -H "If-None-Match: $hashed"
expect Cache-Control "public, max-age=31536000, immutable"
# each coding its own tag
request /app.js 200 -H 'Accept-Encoding: br'
expect Content-Encoding br; br=$(field ETag)
request /app.js 200 -H 'Accept-Encoding: gzip'
expect Content-Encoding gzip; gz=$(field ETag)
request /app.js 200
plain=$(field ETag)
[ "$br" != "$gz" ] && [ "$br" != "$plain" ] && [ "$gz" != "$plain" ] || { echo "!!! tags not distinct"; fail=1; }
request /app.js 304 -H 'Accept-Encoding: br' -H "If-None-Match: $br"
expect Vary Accept-Encoding
request /app.js 200 -H 'Accept-Encoding: br' -H "If-None-Match: $plain"
request /medium.txt 200 -H 'Accept-Encoding: gzip'
expect Content-Encoding gzip; mg=$(field ETag)
request /medium.txt 304 -H 'Accept-Encoding: gzip' -H "If-None-Match: $mg"
request /medium.txt 200 -H "If-None-Match: $mg"
# a changed file
sleep 1.1; printf '<p>index 2</p>\n' > $site/index.html
request / 200 -H "If-None-Match: $etag"
[ "$(field ETag)" != "$etag" ] || { echo "!!! the tag did not change"; fail=1; }
exit $fail
