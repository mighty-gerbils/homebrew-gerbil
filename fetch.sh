#!/bin/bash
# Get the sources in ./gerbil, with the patches unless $1 is base.
set -euxo pipefail
here=$(cd "$(dirname "$0")" && pwd)
git config --global core.autocrlf false
git config --global core.longpaths true
git config --global user.name build
git config --global user.email build@localhost
base=$(cat "$here/BASE")
mkdir gerbil && cd gerbil
git init -q
git remote add origin https://git.cons.io/mighty-gerbils/gerbil.git
for try in 1 2 3; do git fetch -q --depth 1 origin "$base" && break; sleep 10; done
git checkout -q FETCH_HEAD
if [ "${1:-changed}" != base ]; then git am -q "$here"/patches/gerbil/*.patch; fi
git submodule init
# Without the tags of Gambit, its build starts from the C files in its repository
# instead of building the last release first.
git config submodule.src/gambit.tagOpt --no-tags
git clone -q --no-tags https://git.cons.io/mighty-gerbils/gambit.git src/gambit
git -C src/gambit config remote.origin.tagOpt --no-tags
git submodule update --force
if ls "$here"/patches/gambit/*.patch 2>/dev/null; then
  git -C src/gambit am -q "$here"/patches/gambit/*.patch
fi
git log --oneline -20
git -C src/gambit log --oneline -5
