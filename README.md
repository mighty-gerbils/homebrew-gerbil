# check/doc-search

`.github/workflows/check-doc-search.yml`: the search of the doc app (Gerbil branch
`doc-search`, as `patches/`) on v0.19.1-staging e1582ae14: a full build with the JavaScript
target, the packages' tests, `make doc` (artifact `doc-site-after`), then `make doc` at the
commit of #1849 (`doc-site-before`).
