#!/bin/sh
# Copy the commits of windows-small-fixes, and the two for upstream, as patches.
set -eu
cd "$(dirname "$0")"
fork=${1:?the worktree of windows-small-fixes}; up=${2:?the worktree on upstream/master}
rm -rf patches; mkdir -p patches/fork patches/upstream
git -C "$fork" merge-base HEAD origin/gerbil-patches > patches/fork/BASE
git -C "$up" merge-base HEAD upstream/master > patches/upstream/BASE
git -C "$fork" format-patch -q --binary --zero-commit -N --no-signature -o "$PWD/patches/fork" "$(cat patches/fork/BASE)"
git -C "$up" format-patch -q --binary --zero-commit -N --no-signature -o "$PWD/patches/upstream" "$(cat patches/upstream/BASE)"
sed -i -e 's/^From: .*/From: Drew Crampsie <481757+drewc@users.noreply.github.com>/' -e 's/^Co-authored-by: .*/Co-authored-by: Drew Crampsie <481757+drewc@users.noreply.github.com>/' patches/*/*.patch
