#!/bin/bash
# The zip's folder in another place, without MSYS2 on the PATH: TLS to public sites.
set -uxo pipefail
export MSYS2_ARG_CONV_EXCL='*'
./package.sh > logs/package.log 2>&1 || { tail -30 logs/package.log; exit 1; }
tail -4 logs/package.log
d=/d/else; rm -rf $d; mkdir -p $d; mv dist/gerbil-*-windows-x86_64 $d/gerbil
ls $d/gerbil/bin/*.dll; ls -l $d/gerbil/etc/ssl
cat > $d/tls.ss <<'S'
(import :std/net/ssl :std/net/address :std/io :std/error)
(export main)
(def (try-host host name ctx)
  (with-catch
   (lambda (e) (if (ssl-error? e) 'refused (begin (display-exception e) 'other-error)))
   (lambda ()
     (let (sock (ssl-connect (string->address (string-append "dns:" host ":443")) context: ctx host: name))
       (StreamSocket-close sock)
       'accepted))))
(def (main . args)
  (let ((ctx (default-client-ssl-context)) (failed #f))
    (for-each
     (lambda (c)
       (let (r (try-host (car c) (cadr c) ctx))
         (displayln (if (eq? r (caddr c)) "ok     " "FAILED ") (car c) " as " (cadr c) ": " r)
         (unless (eq? r (caddr c)) (set! failed #t))))
     '(("www.google.com" "www.google.com" accepted) ("git.cons.io" "git.cons.io" accepted)
       ("github.com" "github.com" accepted) ("www.gnu.org" "www.gnu.org" accepted)
       ("one.one.one.one" "1.1.1.1" accepted) ("one.one.one.one" "1.1.1.9" refused)
       ("www.google.com" "www.example.com" refused)
       ("expired.badssl.com" "expired.badssl.com" refused)
       ("self-signed.badssl.com" "self-signed.badssl.com" refused)
       ("untrusted-root.badssl.com" "untrusted-root.badssl.com" refused)))
    (exit (if failed 1 0))))
S
clean="/d/else/gerbil/bin:/c/Windows/System32:/c/Windows"
unset SSL_CERT_FILE SSL_CERT_DIR
(cd $d && PATH=$clean MSYSTEM= MINGW_PREFIX= gxi.exe -e '(import "tls.ss")' -e '(main)'); echo "gxi: $?"
mkdir -p $d/app/bin
(cd $d && ./gerbil/bin/gxc.exe -exe -o app/bin/tls.exe tls.ss); echo "gxc: $?"
objdump -p $d/app/bin/tls.exe | grep 'DLL Name' | grep -v 'api-ms'
(cd $d && PATH=/c/Windows/System32:/c/Windows ./app/bin/tls.exe); echo "without the DLLs: $?"
cp $d/gerbil/bin/lib{ssl,crypto}-*.dll $d/app/bin/
(cd $d && PATH=/c/Windows/System32:/c/Windows ./app/bin/tls.exe | head -3); echo "with the DLLs"
mkdir -p $d/app/etc; cp -r $d/gerbil/etc/ssl $d/app/etc/
(cd $d && PATH=/c/Windows/System32:/c/Windows ./app/bin/tls.exe); echo "with the DLLs and etc/ssl: $?"
# the folder of a user with other letters
for n in "Zoé" "Ζωή"; do
  cp -r $d/app "$d/$n"; (cd "$d/$n" && PATH=/c/Windows/System32:/c/Windows ./bin/tls.exe | head -3); echo "in $n"
done
true
