#!/bin/sh
# Run a part of the tests of std with the Gerbil that is installed, each test file in
# a process of its own with a time limit.
#
# usage: std-tests.sh SOURCES OUT [PART PARTS [SECONDS [JOBS]]]
#
# SOURCES is the unpacked source tarball of the same release: the packages don't have
# the tests. OUT gets the log of each file and results.txt, with a line "ok", "FAIL" or
# "TIME" and the file for each. The exit status is only for errors of this script:
# std-compare.sh says which failures matter.
set -eu

sources=$1 out=$2 part=${3:-1} parts=${4:-1} seconds=${5:-300} jobs=${6:-2}
mkdir -p "$out/logs"
out=$(cd "$out" && pwd)
: > "$out/results.txt"
cd "$sources/src"

# every PARTS-th file, so that the slow directories are spread over the parts
find std -name '*-test.ss' | LC_ALL=C sort |
    awk -v part="$part" -v parts="$parts" 'NR % parts == part % parts' > "$out/files.txt"
[ -s "$out/files.txt" ] || { echo "$0: no tests in $PWD" >&2; exit 1; }

cat > "$out/one.sh" <<'END'
out=$1 seconds=$2 file=$3
log=$out/logs/$(echo "$file" | tr / _).log
start=$(date +%s)
# setsid: tests of the logger write to the terminal, which stops a background process
status=0
setsid -w timeout -k 10 "$seconds" gxtest -v 1 "$file" > "$log" 2>&1 < /dev/null || status=$?
case $status in
    0) result=ok ;;
    124 | 137) result=TIME ;;
    *) result=FAIL ;;
esac
echo "$result $file" >> "$out/results.txt"
echo "$result $file ($(($(date +%s) - start)) s)"
[ "$result" = ok ] || tail -n 15 "$log" | sed 's/^/    /'
END
xargs -P "$jobs" -n 1 sh "$out/one.sh" "$out" "$seconds" < "$out/files.txt"
rm "$out/one.sh"

LC_ALL=C sort -k 2 -o "$out/results.txt" "$out/results.txt"
echo "part $part of $parts: $(grep -c '^ok' "$out/results.txt" || true) of" \
     "$(wc -l < "$out/files.txt") test files passed"
[ "$(wc -l < "$out/results.txt")" -eq "$(wc -l < "$out/files.txt")" ]
