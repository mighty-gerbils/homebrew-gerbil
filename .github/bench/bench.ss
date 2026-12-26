;;; -*- Gerbil -*-
;;; A/B: a server with the caching file handler of v0.19.1-staging, which does not look for
;;; precompressed copies, at /base, and the branch's caching file handler at /new, both
;;; serving the same small file, compiled alike.
;;;   bench DIR PORT
(import :std/error
        :std/interface
        :std/net/http/server
        :std/net/mime/file
        :std/log)
(export main)

(defstruct baseline-handler (path headers cache ts) final: #t)

;; the cached-file path of v0.19.1-staging's caching-file-handler, without copies
(implement RequestHandler baseline-handler
  (handle-request!
   (lambda (self req res)
     (let (info (try (file-info self.path)
                     (catch (no-such-file-or-directory-exception? _) #f)
                     (catch (permission-denied-exception? _) #f)
                     (catch (os-exception? _) #f)))
       (cond
        ((not (and info (eq? (file-info-type info) 'regular)))
         (error "bench file missing" self.path))
        ((> (file-info-size info) 32768)
         (error "bench file too large" self.path))
        ((and self.cache
              (< (time->seconds (file-info-last-modification-time info))
                 self.ts))
         (res.write! OK self.headers self.cache))
        (else
         (let (content (read-file-u8vector self.path))
           (set! self.cache content)
           (set! self.ts (##current-time-point))
           (res.write! OK self.headers content))))))))

(def (main dir port)
  (let* ((path (path-expand "plain.css" dir))
         (base (RequestHandler
                (make-baseline-handler path [(cons "Content-Type" (mime-file-type path))] #f 0.0)))
         (server
          (new-http-server
           (ServerConfig
            mux: (new-static-mux path: "/base" base
                                 path: "/new" (new-caching-file-handler path))
            log: (stderr-log-sink)
            listen: [(string-append "inet4:127.0.0.1:" port)]))))
    (Server-start! server)
    (displayln "bench server ready")
    (thread-sleep! +inf.0)))
