# check/doc-branch

`.github/workflows/doc-branch.yml`: a full build of a ref of
https://git.cons.io/mighty-gerbils/gerbil (default `v0.19.1-doc`) with the JavaScript target,
the JavaScript packages (build and test), and the documentation site with its REPL (`make doc`).
Artifacts: `doc-site-<commit>` (build/doc) and `js-dist-<commit>` (the packages' dist).

    gh workflow run doc-branch.yml -R mighty-gerbils/homebrew-gerbil --ref check/doc-branch -f ref=<ref>
    gh run download <run-id> -R mighty-gerbils/homebrew-gerbil -n doc-site-<commit> -D <dir>
