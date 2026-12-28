#!/bin/bash
# Run decimal-test after each test that make check runs before it, then halve
# the whole list, to find what makes it segfault. Run from the top of a built tree.
set -u
list=$1
. ./build-env.sh
cd src
mapfile -t tests < "$list"
# gxtest runs files in the reverse order of its arguments: decimal-test goes last,
# after the others in make check's order.
crashes() {
  local rc=0
  timeout 900 ./build.sh env gxtest std/number/decimal-test.ss "$@" > /var/tmp/out.txt 2>&1 || rc=$?
  echo "rc=$rc n=$# first=$1 last-module=$(grep '^MODULE ' /var/tmp/out.txt | tail -1)"
  [ $rc -eq 139 ] || [ $rc -eq 134 ] || [ $rc -eq 135 ]
}
echo "== whole list"
if ! crashes "${tests[@]}"; then echo "whole list: no crash"; tail -5 /var/tmp/out.txt; fi
echo "== singles"
for t in "${tests[@]}"; do
  if crashes "$t"; then echo "CRASH single $t"; fi
done
echo "== halving"
set_=("${tests[@]}")
while [ ${#set_[@]} -gt 1 ]; do
  h=$(( ${#set_[@]} / 2 ))
  a=("${set_[@]:0:h}"); b=("${set_[@]:h}")
  if crashes "${a[@]}"; then set_=("${a[@]}")
  elif crashes "${b[@]}"; then set_=("${b[@]}")
  else echo "neither half crashes: ${set_[*]}"; break; fi
done
echo "MINIMAL: ${set_[*]}"
