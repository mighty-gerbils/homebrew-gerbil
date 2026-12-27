# Six processes compile one module 60 times each while another reads the output.
# Prints the errors, and each file with the sizes that the reader saw.
cd "$(dirname "$0")"; export ROUNDS=60 OUT="$PWD/out"
gxc -S -O -d "$OUT" racer.ss
gxi reader.ss > reader.log 2>&1 & reader=$!
pids=""; for i in 1 2 3 4 5 6; do gxi loop.ss > loop-$i.log 2>&1 & pids="$pids $!"; done
wait $pids; touch stop; wait $reader
echo "== errors in 360 compiles"; cat loop-*.log | cut -c1-170
echo "== sizes seen"; sort reader.log
if [ -s loop-1.log ] || cat loop-*.log | grep -q . || grep -qE ' 0\)|missing' reader.log || ! grep -q racer.ssi reader.log; then echo "RESULT incomplete files or errors"; exit 1; fi
echo "RESULT no errors, only complete files"
