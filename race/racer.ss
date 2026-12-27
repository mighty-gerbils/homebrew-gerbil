package: race
(import :std/iter)
(export #t)
(defrules twice () ((_ x) (+ x x)))
(def (f n) (for/fold (r 0) (i (in-range n)) (+ r (twice i))))
