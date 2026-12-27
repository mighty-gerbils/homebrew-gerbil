# check/gpress-static

`.github/workflows/gpress-static.yml`: gpress (gerbil-press) as a static executable on musl.
Gerbil at a ref of https://git.cons.io/mighty-gerbils/gerbil (default `v0.19.1-doc`) is built
in alpine; then gpress from `gpress.tar.gz` (its source at a commit, with `app/dist` already
built, as gpress has no public repository yet), `gerbil build` (static, packed), its tests
(`test/fixture.sh`, `test/server.sh`), and the executable alone in a bare alpine and ubuntu.
Artifact: `gpress-static-<run>` (the executable, its sizes, the build times, the logs).

    gh workflow run gpress-static.yml -R mighty-gerbils/homebrew-gerbil --ref check/gpress-static -f ref=<ref>
