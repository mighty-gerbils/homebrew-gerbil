#!/bin/bash
set -euxo pipefail
cd gerbil
. ./build-env.sh
export GERBIL_BUILD_CORES=$(nproc)
cd src
time ./build.sh stage1
ls -l ../build/bin
