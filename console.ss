;; What the console port does without a console; the result goes to a file, as stdout is part of the question.
(def (try-it what thunk)
  (with-exception-catcher
   (lambda (e) (display what) (display ": ") (display-exception e) (newline))
   (lambda () (thunk) (display what) (display ": ok") (newline))))
(call-with-output-file "console.txt"
  (lambda (p)
    (parameterize ((current-output-port p))
      (try-it "console" (lambda () (display "to the console\n" ##console-port) (force-output ##console-port)))
      (try-it "again" (lambda () (display "to the console\n" ##console-port) (force-output ##console-port))))))
