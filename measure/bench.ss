;;; © Gerbil contributors
;;; A worker for measuring packed executables.
;;;   bench            exit at once (startup)
;;;   bench idle       warm up, print "ready", then sleep (memory)
;;;   bench work SECS  JSON round trips for SECS seconds, print per second (throughput)
(import :std/encoding/json :std/net/request :std/sugar)
(export main)

(def doc
  (hash ("name" "worker") ("tags" ["a" "b" "c"]) ("n" 12345) ("nested" (hash ("x" 1.5) ("y" [1 2 3])))))

(def (round-trip!)
  (string->json (json->string doc)))

(def (work seconds)
  (let ((end (+ (time->seconds (current-time)) seconds)))
    (let loop ((n 0))
      (if (< (time->seconds (current-time)) end)
        (begin
          (let inner ((i 0)) (when (< i 1000) (round-trip!) (inner (+ i 1))))
          (loop (+ n 1000)))
        (/ n seconds)))))

(def (main . args)
  (match args
    ([] (void))
    (["idle"]
     (work 0.5)
     (displayln "ready")
     (force-output)
     (thread-sleep! 100000))
    (["work" secs]
     (displayln (inexact->exact (round (work (string->number secs))))))))
