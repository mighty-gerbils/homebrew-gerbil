#!/bin/sh
# Compare the tests of std in WSL2 with those on Linux.
#
# usage: std-compare.sh LINUX WSL
#
# Both are directories with a results.txt of std-tests.sh for each part. The exit
# status is 1 if a file fails only in WSL2, or if they didn't run the same files.
set -eu

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
collect() {
    find "$1" -name results.txt -exec cat {} + | LC_ALL=C sort -k 2 > "$dir/$2"
    awk '{ print $2 }' "$dir/$2" > "$dir/$2.files"
    awk '$1 != "ok" { print $2 }' "$dir/$2" > "$dir/$2.failed"
}
collect "$1" linux
collect "$2" wsl
show() {
    echo "$1: $(wc -l < "$2")"
    while read -r file; do
        echo "  $(grep " $file\$" "$dir/$3")"
    done < "$2"
}
export LC_ALL=C
comm -13 "$dir/linux.failed" "$dir/wsl.failed" > "$dir/only-wsl"
comm -23 "$dir/linux.failed" "$dir/wsl.failed" > "$dir/only-linux"
comm -12 "$dir/linux.failed" "$dir/wsl.failed" > "$dir/both"
echo "$(wc -l < "$dir/linux") test files on Linux, $(wc -l < "$dir/wsl") in WSL2"
show 'fail only in WSL2' "$dir/only-wsl" wsl
show 'fail only on Linux' "$dir/only-linux" linux
show 'fail on both' "$dir/both" wsl
[ -s "$dir/wsl.files" ] || { echo 'no results of WSL2' >&2; exit 1; }
cmp "$dir/linux.files" "$dir/wsl.files" || { echo "they didn't run the same files" >&2; exit 1; }
[ ! -s "$dir/only-wsl" ]
