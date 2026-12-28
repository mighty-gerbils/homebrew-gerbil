#!/bin/sh
# build.sh: in a Debian container, the release tarball, one stage at a time, with the time and the largest process of each.
set -eu
export DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
apt-get update -qq
apt-get install -y -qq --no-install-recommends gcc g++ make git curl ca-certificates time python3 pkg-config openssl procps libssl-dev zlib1g-dev libsqlite3-dev > /dev/null
cd /work
case $1 in
  staging|survey|fixed)
    git config --global advice.detachedHead false
    git init -q src; cd src
    git fetch -q --depth 1 https://git.cons.io/mighty-gerbils/gerbil.git e8438f575ba8b52e213cdfe05a93bd4032f37c09
    git checkout -q FETCH_HEAD
    git clone -q --no-tags https://git.cons.io/mighty-gerbils/gambit.git src/gambit
    git -C src/gambit checkout -q "$(git ls-tree HEAD src/gambit | cut -f1 | cut -d' ' -f3)"
    [ $1 != survey ] || python3 /ci/survey.py
    if [ $1 = fixed ]; then git apply /ci/patches/i386.patch; git diff --stat; fi
    set -- --version-string=v0.19.1-DEV ;;
  *)
    curl -sSfL --retry 5 -o g.tgz https://git.cons.io/mighty-gerbils/gerbil/releases/download/v0.19/gerbil-v0.19.tar.gz
    echo "be3a05dca0c354d45171256ae23c87b23911a350b17f1ee8fe0cca1e74a592de  g.tgz" | sha256sum -c -
    mkdir src; tar xzf g.tgz -C src --strip-components=1; rm g.tgz; cd src
    # look for the dependencies in several processes instead of one
    sed -i "s/dependency-processes: #t args/dependency-processes: '${1#v0.19-} args/" src/std/build-std.ss
    grep -n dependency-processes src/std/build-std.ss
    set -- ;;
esac
# i386 as on macOS, with SSE2: the x87 of a plain i386 rounds some floating numbers twice
if [ "$(dpkg --print-architecture)" = i386 ]; then
  mkdir -p /opt/sse
  for c in gcc g++; do printf '#!/bin/sh\nexec /usr/bin/%s -msse2 -mfpmath=sse "$@"\n' $c > /opt/sse/$c; chmod +x /opt/sse/$c; done
  export PATH=/opt/sse:$PATH
fi
dpkg --print-architecture; getconf LONG_BIT; gcc --version | head -1; ulimit -a
./configure --prefix=/work/out --enable-march= "$@" > /work/configure.log 2>&1 || { tail -30 /work/configure.log; exit 1; }
export GERBIL_BUILD_CORES=4
for s in prepare gambit boot-gxi stage0 stage1 stdlib libgerbil lang tools; do
  echo "=== $s"
  r=0; /usr/bin/time -v -o /work/time.$s ./build.sh $s > /work/$s.log 2>&1 || r=$?
  grep -E "Elapsed|Maximum resident" /work/time.$s
  [ $r = 0 ] || { echo "*** $s failed: $r"; grep -nE -m20 "\*\*\*|Heap|mmap|rror:" /work/$s.log | cut -c1-400; tail -60 /work/$s.log | cut -c1-400; exit 1; }
done
./build.sh env gxi -e '(begin (displayln (gerbil-version-string)) (displayln (string-hash "gerbil")))'

grep -a "MISMATCH32" /work/*.log | sort | uniq -c | cut -c1-300
grep -aE "MISMATCH32|compiler output" /work/stdlib.log > /work/survey.txt || true
echo "=== tests"
cat > /work/one.sh <<'T'
r=0; timeout -k 10 900 ./build.sh test "$1" > "/work/t/$(echo "$1" | tr / _).log" 2>&1 || r=$?
if [ $r = 0 ]; then echo "ok $1"; elif [ $r = 124 ]; then echo "TIMEOUT $1"; else echo "FAILED($r) $1"; fi
T
mkdir -p /work/t
(cd src && find std lang gerbil/test -name "*-test.ss" | sort) | xargs -P 3 -n 1 sh /work/one.sh | tee /work/tests.txt
cut -d" " -f1 /work/tests.txt | sort | uniq -c
echo "=== signatures"
./run.sh gxi doc/check-signatures.ss src/std/os/shared-memory.md src/std/os/inotify.md src/std/net/http/server/handlers/rate-limit.md src/std/net/http/server/handlers/ban.md 2>&1 | tail -20 || true
