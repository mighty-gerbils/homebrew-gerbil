;;; -*- Gerbil -*-
;;; Which characters can a program write to a terminal? Usage: gxi probe.ss PATH-OF-gxi
(import :std/io :std/os/process :std/string/misc)
(export main)
(def (main gxi)
  (for-each
   (lambda (code)
     (let* ((child (start-process! gxi
                     ["gxi" "-e" (string-append "(begin (display \"<\") (write-char (integer->char "
                                                (number->string code) ")) (display \"> done\") (force-output))")]
                     terminal: #t))
            (reader (Process-stdout child)) (buffer (make-u8vector 4000)))
       (let loop ((bytes []))
         (let (n (Reader-read reader buffer))
           (if (fxzero? n)
             (let (text (utf8->string (apply u8vector-append (reverse bytes))))
               (displayln (number->string code 16) ": "
                          (if (string-contains text (string #\< (integer->char code) #\>)) "arrives" "MISSING")
                          (if (string-contains text "ERROR") ", error" "")))
             (loop (cons (subu8vector buffer 0 n) bytes)))))
       (Process-wait child)))
   [#x41 #xe9 #x2192 #x1f511]))
