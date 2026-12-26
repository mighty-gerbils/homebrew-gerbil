;; A page for http-check.ps1
(import :std/log :std/net/http/server)
(export main)

(def (hello (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/html; charset=utf-8"))
              (string->utf8 (string-append "<p>hello from Gerbil, " req.method "</p>\n"))))

(def (main address)
  (using (server (new-http-server
                  (ServerConfig listen: [address] log: (console-log-sink)
                                mux: (new-static-mux path: "/" (new-closure-handler hello))))
                 : Server)
    (server.start!)
    (thread-sleep! +inf.0)))
