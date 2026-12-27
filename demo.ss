;; A page and a directory, served on Windows, and read by the client of Gerbil. Arguments: a port,
;; the directory, and for "wait" a time in seconds for other clients.
(import
        :std/io
        :std/log
        :std/net/address
        :std/net/http/server
        (prefix-in (only-in :std/net/http/client
                            http-get Request-status Request-content Request-close)
                   client.))
(export main)

(def (hello (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/html; charset=utf-8"))
              (string->utf8 "<h1>Hello from Gerbil on Windows</h1>\n")))

(def (big (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "application/octet-stream"))
              (make-u8vector 20000000 65)))

(def (main port dir seconds)
  (let* ((address (string-append "127.0.0.1:" port))
         (server (new-http-server
                  (ServerConfig
                   log: (stderr-log-sink)
                   listen: [(string-append "inet4:" address)]
                   mux: (new-static-mux path: "/" (new-closure-handler hello)
                                        path: "/big" (new-closure-handler big)
                                        dir: "/files" dir)))))
    (using (server : Server)
      (server.start!)
      (for-each
        (lambda (path)
          (let (req (client.http-get (string-append "http://" address path)))
            (displayln path " " (client.Request-status req) " "
                       (let (content (client.Request-content req))
                         (if (< (u8vector-length content) 1000)
                           (utf8->string content)
                           (u8vector-length content))))
            (client.Request-close req)))
        ["/" "/files/a.txt" "/files/..\\secret.txt" "/files/a.txt." "/files/a.txt::$DATA" "/big"])
      (force-output)
      (thread-sleep! (string->number seconds))
      (server.stop!)
      (displayln "stopped"))))
