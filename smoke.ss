;;; -*- Gerbil -*-
;;; One operator, one server: create, inspect, stop, start from the same home, inspect again.
;;; The steps are those of vyzo's Ensemble agent. Usage: gxi smoke.ss PATH-OF-gxensemble EMPTY-DIRECTORY
(import :std/io :std/os/process :std/string/misc :std/misc/ports)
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

(def (count-of text needle)
  (let loop ((start 0) (n 0))
    (let (at (string-contains text needle start))
      (if at (loop (+ at (string-length needle)) (1+ n)) n))))

(def program #f)
(def root #f)
(def env #f)

(defstruct job (name child text thread))

;; Start a command; with ANSWERS it gets a terminal of its own. A server that starts in a terminal
;; whose first process ends gets SIGHUP on Linux, so the other commands have pipes. ANSWERS has pairs of a prompt and its answer;
;; each time that the prompt appears again, the answer goes out again.
(def (start name args answers)
  (displayln "--- start " name ": " (string-join args " "))
  (let* ((child (start-process! program (cons "gxensemble" args)
                                terminal: (pair? answers) stderr-to-stdout: #t rows: 50 columns: 250 environment: env directory: root))
         (job (make-job name child "" #f))
         (reader (Process-stdout child))
         (writer (Process-stdin child))
         (sent (map (lambda (_) 0) answers)))
    (set! (job-thread job)
      (spawn/name name
        (lambda ()
          (def buffer (make-u8vector 4000))
          (let loop ()
            (let (n (with-catch (lambda (e) 0) (lambda () (Reader-read reader buffer))))
              (unless (fxzero? n)
                (set! (job-text job)
                  (string-append (job-text job) (list->string (map integer->char (u8vector->list (subu8vector buffer 0 n))))))
                (let (text (plain-text (job-text job)))
                  (set! sent
                    (map (lambda (answer n)
                           (let (now (count-of text (car answer)))
                             (let send ((n n))
                               (when (< n now)
                                 (Writer-write writer (string->utf8 (string-append (cdr answer) "\r")))
                                 (send (1+ n))))
                             (max n now)))
                         answers sent)))
                (loop)))))))
    job))

(def (show job)
  (displayln "=== " (job-name job))
  (displayln (string-subst (plain-text (job-text job)) "\r" ""))
  (force-output))

(def (fail job what)
  (show job)
  (displayln "FAILED " (job-name job) ": " what)
  (for-each (lambda (j) (unless (eq? j job) (show j))) running)
  (stop-all!)
  (exit 1))

(def running [])
(def (stop-all!)
  (for-each (lambda (j) (with-catch void (lambda () (Process-stop (job-child j))))) running))

(def (wait-text job needle (seconds 90))
  (let (deadline (+ (time->seconds (current-time)) seconds))
    (let loop ()
      (cond
       ((string-contains (plain-text (job-text job)) needle) #t)
       ((> (time->seconds (current-time)) deadline) (fail job ["no text" needle]))
       (else (thread-sleep! .1) (loop))))))

;; Run a command to its end; the result is its text.
(def (run name args answers (seconds 120))
  (let* ((job (start name args answers))
         (waiter (spawn (lambda () (Process-wait (job-child job)))))
         (status (thread-join! waiter seconds 'timeout)))
    (when (eq? status 'timeout) (fail job "timeout"))
    ;; A server that keeps the output open would let every reader wait, such as SSH.
    (when (eq? (thread-join! (job-thread job) 10 'timeout) 'timeout) (fail job "its output stays open"))
    (show job)
    (displayln "status " status)
    (unless (eqv? (ProcessExit-code status) 0) (fail job ["exit status" status]))
    (plain-text (job-text job))))

(def (find-did text)
  (let (at (string-contains text "did:key:"))
    (and at
         (let loop ((end (+ at 8)))
           (if (and (< end (string-length text))
                    (let (c (string-ref text end)) (or (char-alphabetic? c) (char-numeric? c) (memv c (list #\- #\_)))))
             (loop (1+ end))
             (substring text at end))))))

(def (main gxensemble directory)
  (set! program gxensemble)
  (set! root directory)
  (set! env
    (append
     (map (lambda (v) (string-append v "=" directory)) ["HOME" "USERPROFILE" "GERBIL_PATH"])
     (filter-map (lambda (e)
                   (and (not (member (string-upcase (car e)) ["HOME" "USERPROFILE" "GERBIL_PATH" "XDG_RUNTIME_DIR" "TERM"]))
                        (string-append (car e) "=" (cdr e))))
                 (get-environment-variables))
     ["TERM=xterm" (string-append "XDG_RUNTIME_DIR=" (path-expand "run" directory))]))
  (create-directory [path: (path-expand "run" directory) permissions: #o700])
  (write-file-string (path-expand "dev.ss" directory)
    (string-append "prelude: :std/ensemble/server/lang\n"
                   "(defserver dev\n  (listen (InetAddress localhost4 18443))\n"
                   "  (announce (InetAddress localhost4 18443)))\n"))
  (write-file-string (path-expand "gerbil.pkg" directory) "(package: smoke)\n")
  (run "identity" ["identity" "new" "alice"] '(("passphrase: " . "smoke test")))
  (let (agent (start "agent" ["-p" "alice" "agent" "--no-title"]
                     '(("assphrase: " . "smoke test") ("yes/no" . "yes") ("Expiry [" . ""))))
    (set! running [agent])
    (wait-text agent "assphrase: ")
    (thread-sleep! 8)
    (def (dev name . args)
      (run name (append ["-p" "alice"] args) []))
    (def (inspect name)
      (let (text (dev name "client" "inspect" "dev" "services"))
        (unless (string-contains text "sys") (fail agent [name "shows no services"]))
        text))
    (dev "create" "server" "create" "dev.ss")
    (let (before (find-did (dev "lookup" "addr" "lookup" "dev")))
      (unless before (fail agent "no DID"))
      (inspect "inspect")
      (dev "stop" "server" "stop" "--server" "dev")
      (dev "start again" "server" "start" "--server" "dev")
      (inspect "inspect again")
      (let (after (find-did (dev "lookup again" "addr" "lookup" "dev")))
        (displayln "DID before " before ", after " after)
        (unless (equal? before after) (fail agent "another DID")))
      (dev "stop again" "server" "stop" "--server" "dev"))
    (show agent)
    (stop-all!)
    (displayln "SMOKE TEST OK")))
