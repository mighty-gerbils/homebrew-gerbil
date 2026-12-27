#!/bin/sh
# One patch with all the changes of a tree since BASE.
set -eu
cd "$(dirname "$0")"
tree=${1:?the worktree}
rm -f patches/gerbil/*.patch
c=$(git -C "$tree" -c user.name=build -c user.email=build@localhost commit-tree -p "$(cat BASE)" -m "The changes for Windows" 'HEAD^{tree}')
git -C "$tree" format-patch -q -1 --zero-commit -N --no-signature --stdout "$c" | \
  sed 's/^From: .*/From: Drew Crampsie <481757+drewc@users.noreply.github.com>/' > patches/gerbil/0001-all.patch
