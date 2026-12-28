#!/bin/bash
# Make patches/gerbil from the branch windows-std, on this machine.
set -euo pipefail
cd "$(dirname "$0")"; S=../win-std
C=$(git -C $S commit-tree 'windows-std^{tree}' -p "$(cat BASE)" -m "The std for Windows")
for f in patches/gerbil/*.patch; do rm "$f"; done
git -C $S format-patch -q -1 --binary --zero-commit -N --no-signature -o "$PWD/patches/gerbil" "$C"
sed -i -e '0,/^From: .*/s//From: Drew Crampsie <481757+drewc@users.noreply.github.com>/' patches/gerbil/*.patch
