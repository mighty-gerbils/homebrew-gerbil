#!/bin/sh
# Make the patches from the branches: the first commit, and both, for the fork and for upstream.
cd "$(dirname "$0")" && rm -f raw.patch
F=500b4a4e U=4daa37ef747e4b5baed976a4d29f3bf96aa7c185
T=${1:-../gambit-win-raw}
git -C $T diff -U2 $F windows-raw-devices~2 > fork-first.patch
git -C $T diff -U2 $F windows-raw-devices~1 > fork-all.patch
git -C $T diff -U2 $U windows-raw-devices-upstream~1 > upstream-first.patch
git -C $T diff -U2 $U windows-raw-devices-upstream > upstream-all.patch
