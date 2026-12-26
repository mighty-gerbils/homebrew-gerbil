#!/bin/bash
# make release's branch with the change to test, and a tag v0.19.1 that is only here.
# The same names and dates everywhere give the same commit.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
git clone -q --branch make-release https://git.cons.io/mighty-gerbils/gerbil.git "$1"
cd "$1"
git checkout -q --detach ab5e4a0da
export GIT_AUTHOR_NAME=Test GIT_AUTHOR_EMAIL=test@example.invalid GIT_AUTHOR_DATE='2026-12-26T00:00:00Z'
export GIT_COMMITTER_NAME=Test GIT_COMMITTER_EMAIL=test@example.invalid GIT_COMMITTER_DATE='2026-12-26T00:00:00Z'
git apply --index "$here/change.patch"
git -c commit.gpgsign=false commit -q -m 'The change to test'
git -c tag.gpgsign=false tag v0.19.1
git rev-parse HEAD
