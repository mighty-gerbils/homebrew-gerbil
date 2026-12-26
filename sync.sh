#!/bin/sh
# Copy the commits of the local branch windows-native to patches/gerbil.
set -eu
cd "$(dirname "$0")"
tree=${1:?the worktree of windows-native}
rm -f patches/gerbil/*.patch
git -C "$tree" format-patch -q --zero-commit -N --no-signature -o "$PWD/patches/gerbil" "$(cat BASE)"
sed -i -e 's/^From: .*/From: Drew Crampsie <481757+drewc@users.noreply.github.com>/' patches/gerbil/*.patch
printf '%s-win\n' "$(git -C "$tree" describe --tags "$(cat BASE)")" > VERSION
