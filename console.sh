#!/bin/bash
# What std writes to a console, not to a redirected output.
set -ux
export PATH=$PWD/gerbil/build/bin:$PATH
gcc -o conread.exe probe/conread.c
powershell.exe -NoProfile -Command 'Start-Process cmd.exe -Wait -ArgumentList "/c gxi.exe console.ss 2> con.err & conread.exe > con.txt"'
cat con.txt con.err
gxi.exe -e '(import :std/os/hostname) (displayln (string? (hostname)) " " (exact-integer? (hostid)) " " (= (hostid) (hostid)) " " (zero? (hostid)))'
