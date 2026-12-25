#!/bin/sh
# Publish the packages of dist/npm/build.sh, in the order of their dependencies.
#
# usage: dist/npm/publish.sh DIR [npm publish options]
#
# Try it with --dry-run first. It needs `npm login` as an owner of the packages,
# and a version can't be published again. Those that are on npm already are left out.
set -eu
[ $# -ge 1 ] || { sed -n 's/^# \{0,1\}//; 2,7p' "$0" >&2; exit 2; }
dir=$(cd "$1" && pwd)
shift

for name in gambit-scheme gambit-loader gerbil-scheme gerbil-loader; do
    file=$(ls "$dir/$name"-[0-9]*.tgz)
    [ -f "$file" ] || { echo "not one file of $name in $dir: $file" >&2; exit 1; }
    version=$(basename "$file" .tgz)
    version=${version#"$name"-}
    if [ "$(npm view "$name@$version" version 2>/dev/null)" = "$version" ]; then
        echo "$name $version is on npm already"
    else
        npm publish "$file" "$@"
    fi
done
