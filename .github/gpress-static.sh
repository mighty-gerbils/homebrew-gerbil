#!/bin/sh
# In alpine (musl): Gerbil at $1 from git.cons.io, then gpress (gpress.tar.gz: its source at
# a commit, with the app already built in app/dist) as a static executable, and its tests.
# The executable and the logs go to /w/out.
set -eux
ref=$1
out=/w/out
mkdir -p $out
apk add --no-cache bash build-base coreutils git linux-headers pkgconf openssl-dev \
    openssl-libs-static sqlite-dev sqlite-static zlib-dev zlib-static curl python3 brotli zstd file \
    sed grep
git clone -q https://git.cons.io/mighty-gerbils/gerbil.git /gerbil
cd /gerbil
git checkout -q --detach "origin/$ref" 2>/dev/null || git checkout -q --detach "$ref"
git log -1 --format='%H %s' | tee $out/gerbil-commit.txt
start=$(date +%s)
./configure --prefix=/opt/gerbil --disable-shared --enable-march= > $out/configure.log 2>&1
GERBIL_BUILD_CORES=$(nproc) make -j"$(nproc)" > $out/make.log 2>&1 || { tail -50 $out/make.log; exit 1; }
echo "gerbil: $(($(date +%s) - start)) s" | tee $out/times.txt
mkdir /gpress && tar -xzf /w/gpress.tar.gz -C / && cd /gpress
start=$(date +%s)
/gerbil/run.sh gxi tools/embed.ss | tee $out/embed.log
/gerbil/run.sh gerbil build > $out/gpress-build.log 2>&1 || { tail -50 $out/gpress-build.log; exit 1; }
echo "gpress: $(($(date +%s) - start)) s" | tee -a $out/times.txt
bin=.gerbil/bin/gpress
ls -l $bin | tee $out/binary.txt
file $bin | tee -a $out/binary.txt
file $bin | grep -qE 'statically linked|static-pie linked' || { echo "not static"; exit 1; }
ldd $bin 2>&1 | tee -a $out/binary.txt || true
test/fixture.sh $bin | tee $out/fixture.log
test/server.sh $bin | tee $out/server.log
grep -q 'server: all passed' $out/server.log
# a fresh container with nothing installed runs it
cp $bin $out/gpress
