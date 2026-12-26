#!/bin/sh
# Install a Linux package of Gerbil and run a part of the tests of std with it, as a
# new user "tester". For root, on a Debian or Ubuntu that you can throw away.
#
# usage: std-check.sh PACKAGE.deb SOURCES.tar.gz OUT PART PARTS
#
# std-tests.sh must be next to this script. OUT gets its results.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
cp "$1" /var/tmp/gerbil.deb             # apt wants a file that its own user can read
apt-get install -y -q --no-install-recommends /var/tmp/gerbil.deb > /var/tmp/apt.log ||
    { cat /var/tmp/apt.log; exit 1; }
gerbil version

useradd --create-home tester
work=$(mktemp -d /var/tmp/std.XXXXXX)
mkdir "$work/src"
tar -xzf "$2" -C "$work/src" --strip-components 1
cp "$here/std-tests.sh" "$work"
chown -R tester "$work"
status=0
runuser -u tester -- env HOME=/home/tester LANG=C.UTF-8 \
    sh "$work/std-tests.sh" "$work/src" "$work/out" "$4" "$5" || status=$?
mkdir -p "$3"
cp -r "$work/out/." "$3"
exit "$status"
