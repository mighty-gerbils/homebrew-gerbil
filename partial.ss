;; Build some modules of std: $MODULES has the names, $SRC is src.
(def srcdir (path-expand "std" (getenv "SRC")))
(def libdir (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX")))
(eval `(begin-foreign (include ,(path-expand "_gambit#.scm" libdir))))
(add-load-path! srcdir)
(gx#import-module (path-expand "partial-build.ss" srcdir) #t #t)
((eval 'std/partial-build#build) (string-split (getenv "MODULES") #\space) srcdir libdir)
