;;; -*- Gerbil -*-
;;; Characters that Gambit writes to a terminal and reads from it. Usage: gxi probe.ss PATH-OF-gsi
(import :std/io :std/os/process :std/string/misc)
(export main)

(def (plain-text text)
  (let loop ((chars (string->list text)) (out []))
    (match chars
      ([#\x1b #\[ . rest]
       (loop (let skip ((rest rest))
               (match rest
                 ([char . rest] (if (char<=? #\@ char #\~) rest (skip rest)))
                 (else [])))
             out))
      ([#\x1b #\] . rest]
       (loop (let skip ((rest rest))
               (match rest
                 ([#\x1b #\\ . rest] rest)
                 ([char . rest] (if (eqv? char #\x07) rest (skip rest)))
                 (else [])))
             out))
      ([char . rest] (loop rest (cons char out)))
      (else (list->string (reverse out))))))

(def failed 0)
(def raw "")
(def (report what ok? text)
  (displayln (if ok? "ok      " "FAILED  ") what)
  (unless ok? (set! failed (1+ failed)) (write text) (newline) (write raw) (newline))
  (force-output))

;; The text of the terminal at the end. INPUT is typed once "ready" is there.
(def (run gsi forms input)
  (let* ((child (start-process! gsi (cons "gsi" (apply append options (map (lambda (form) ["-e" form]) forms))) terminal: #t))
         (reader (Process-stdout child)) (writer (Process-stdin child)) (buffer (make-u8vector 4000)))
    ;; A program that waits for something else has to end too.
    (spawn (lambda () (thread-sleep! 30) (with-catch void (lambda () (Process-stop child)))))
    (let loop ((bytes (u8vector)) (typed? (not input)))
      (let (n (with-catch (lambda (_) 0) (lambda () (Reader-read reader buffer))))
        (if (fxzero? n)
          (begin (Process-wait child) (let (text (with-catch (lambda (_) (list->string (map integer->char (u8vector->list bytes)))) (cut utf8->string bytes)))
                                       (set! raw text) (plain-text text)))
          (let* ((bytes (u8vector-append bytes (subu8vector buffer 0 n)))
                 (type? (and (not typed?)
                             (string-contains (plain-text (list->string (map integer->char (u8vector->list bytes)))) "ready"))))
            (when type? (thread-sleep! 1) (Writer-write writer (string->utf8 input)))
            (loop bytes (or typed? type?))))))))

(def options []) ; before the forms, such as -i for gsc
(def (main gsi . more)
  (set! options more)
  (def samples [["A" #x41] ["U+E9" #xe9] ["U+2192" #x2192] ["U+1F511" #x1f511] ["U+10FFFD" #x10fffd]])
  (for-each
   (match <>
     ([name code]
      (let (text (run gsi [(string-append "(begin (display \"<\") (write-char (integer->char " (number->string code)
                                          ")) (display \"> done\") (newline) (force-output))")] #f))
        (report (string-append "write " name)
                (and (string-contains text (string #\< (integer->char code) #\>)) (string-contains text "done"))
                text))
      (let (text (run gsi ["(begin (display \"ready\") (force-output))"
                           "(let ((line (read-line))) (display (list 'codes (map char->integer (string->list line)) 'end)) (newline) (force-output))"]
                      (string #\a (integer->char code) #\b #\return)))
        (report (string-append "read " name)
                (string-contains text (string-append "(97 " (number->string code) " 98)")) text)))) samples)
  ;; No line is as wide as the screen: how the console wraps them isn't Gambit's.
  (let* ((text (run gsi ["(let loop ((i 0)) (if (< i 100) (begin (display (make-string 30 (integer->char #x1f511))) (newline) (loop (+ i 1)))))"
                         "(begin (display \"done\") (newline) (force-output))"] #f))
         (count (let loop ((chars (string->list text)) (n 0))
                  (match chars ([c . rest] (loop rest (if (eqv? c (integer->char #x1f511)) (1+ n) n))) (else n)))))
    (report (string-append "write 100 lines of 30: " (number->string count) " arrive")
            (and (>= count 600) (string-contains text "done") (not (string-contains text "\xFFFD;")))
            (substring text 0 (min 200 (string-length text)))))
  (displayln failed " failed")
  (exit (if (zero? failed) 0 1)))
