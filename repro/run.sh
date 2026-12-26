#!/bin/sh
# Evaluate a protobuf enum module and the interpreter-test prelude module
# with import-module; both failed with "unbound identifier: lambda".
set -eu
dir=$(cd "$(dirname "$0")" && pwd)
cd "$1"
./run.sh gxi -e '(import :gerbil/expander)' \
  -e "(import-module \"$dir/enum.ss\" #t #t)" -e '(displayln "REPRO-OK")'
