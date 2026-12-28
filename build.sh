#!/bin/sh
# build.sh: in a Debian container, the release tarball, one stage at a time, with the time and the largest process of each.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq --no-install-recommends gcc g++ make git curl ca-certificates time libssl-dev zlib1g-dev libsqlite3-dev > /dev/null
cd /work
case $1 in
  staging)
    git config --global advice.detachedHead false
    git init -q src; cd src
    git fetch -q --depth 1 https://git.cons.io/mighty-gerbils/gerbil.git c2071326a5c6299490ff82068777db840fcdc8a0
    git checkout -q FETCH_HEAD
    git clone -q --no-tags https://git.cons.io/mighty-gerbils/gambit.git src/gambit
    git -C src/gambit checkout -q "$(git ls-tree HEAD src/gambit | cut -f1 | cut -d' ' -f3)"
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
