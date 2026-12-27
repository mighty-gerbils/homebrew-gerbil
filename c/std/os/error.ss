;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; OS errors
(import :std/error)
(export #t)

(deferror-class OSError (errno) os-error?)

(defrule (raise-os-error where errno irritants ...)
  (abort!
   (let* ((errno errno)
          (errno (if (fx< errno 0) (fx- errno) errno))
          (err (OSError (strerror errno)
                        where: (exception-context where)
                        irritants: [primitive: 'where irritants ...])))
     (set! (OSError-errno err) errno)
     (raise err))))

(defsyntax-case check-os-error ()
  ((_ (prim arg ...) errno: get-errno)
   (with-syntax (((val ...) (gentemps #'(arg ...))))
     #'(let ((val arg) ...)
         (let (r (prim val ...))
           (if (not (fxnegative? r)) r
               (raise-os-error prim (get-errno r) args: [val ...]))))))
  ((_ expr)
   #'(check-os-error expr errno: ##fx-)))

(defsyntax-case do-try-syscall ()
  ((_ (prim arg ...)
      errno: get-errno
      result: result
      error: error?
      eqv: eqv
      raise: raise-error
      ERRNO ...)
   (with-identifier (r '$r)
     (with-syntax (((val ...) (gentemps #'(arg ...))))
       #'(let ((val arg) ...)
           (let loop ()
             (let (r (prim val ...))
               (if (not (error? r)) r
                   (let (errno (get-errno r))
                     (cond
                      ((eqv errno EINTR)
                       (loop))
                      ((or (eqv errno ERRNO) ...)
                       (result r))
                      (else
                       (raise-error prim errno args: [val ...])))))))))))
  ((_ expr errno: get-errno result: result error: error? eqv: eqv ERRNO ...)
   #'(do-try-syscall expr errno: get-errno result: result error: error? eqv: eqv
       raise: raise-os-error ERRNO ...))
  )

;; A source-specific raiser shares argument evaluation, EINTR and pending rules.
(defrules do-syscall ()
  ((_ expr raise: raise-error ERRNO ...)
   (: (do-try-syscall expr
        errno: fx-
        result: (lambda (r) r)
        error: fxnegative?
        eqv: fx=
        raise: raise-error
        ERRNO ...)
      :fixnum))
  ((_ expr ERRNO ...)
   (do-syscall expr raise: raise-os-error ERRNO ...)))

(defrule (do-syscall64 expr ERRNO ...)
  (: (do-try-syscall expr
       errno: -
       result: (lambda (r) r)
       error: negative?
       eqv: =
       ERRNO ...)
     :integer))

(defrule (with-error cleanup body rest ...)
  (try body rest ...
       (catch (e) cleanup (raise e))))

(defrules errno-case (else)
  ((_ r ((errcase ...) expr ...) ... (else rest ...))
   (let (errno (fx- r))
     (cond
      ((or (fx= errno errcase) ...)
       expr ...)
      ...
      (else rest ...)))))

(cond-expand
  ((and ,(compilation-target? C) windows)
   (import :std/ffi)

   ;; The functions of Windows and Winsock don't set errno. A module that calls them has this
   ;; once, after (C-ffi-macrology). In its C code,
   ;; - gerbil_errno(code) gives the errno for a code of GetLastError or WSAGetLastError;
   ;; - ___TRAP_WIN32(expr) is 0, or a negative errno if the BOOL expr is false;
   ;; - ___TRAP_WSA(expr) is the result of expr, or a negative errno if it is negative.
   (defrule (C-windows-errors)
     (C-declare #<<END-C
#ifndef ___GERBIL_WINDOWS_ERRORS
#define ___GERBIL_WINDOWS_ERRORS
#include <winsock2.h>
#include <windows.h>
#include <errno.h>
#define ___GERBIL_UNUSED __attribute__((unused))
#define ___TRAP_WIN32(expr) ((expr) ? 0 : -gerbil_errno (GetLastError ()))
#define ___TRAP_WSA(expr) ({int _r = (expr); (_r<0) ? -gerbil_errno (WSAGetLastError ()) : _r;})

static ___GERBIL_UNUSED int gerbil_errno (DWORD code)
{
  switch (code)
    {
    case ERROR_FILE_NOT_FOUND:
    case ERROR_PATH_NOT_FOUND:
    case ERROR_INVALID_DRIVE:
    case ERROR_BAD_NETPATH:
    case ERROR_BAD_NET_NAME:
    case ERROR_BAD_PATHNAME:
    case ERROR_INVALID_NAME:        return ENOENT;
    case ERROR_TOO_MANY_OPEN_FILES: return EMFILE;
    case ERROR_ACCESS_DENIED:
    case ERROR_SHARING_VIOLATION:
    case ERROR_NETWORK_ACCESS_DENIED:
    case ERROR_CANNOT_MAKE:
    case ERROR_DELETE_PENDING:
    case WSAEACCES:                 return EACCES;
    case ERROR_PRIVILEGE_NOT_HELD:  return EPERM;
    case ERROR_WRITE_PROTECT:       return EROFS;
    case ERROR_INVALID_HANDLE:
    case WSAEBADF:                  return EBADF;
    case ERROR_NOT_ENOUGH_MEMORY:
    case ERROR_OUTOFMEMORY:         return ENOMEM;
    case ERROR_FILE_EXISTS:
    case ERROR_ALREADY_EXISTS:      return EEXIST;
    case ERROR_DISK_FULL:
    case ERROR_HANDLE_DISK_FULL:    return ENOSPC;
    case ERROR_BROKEN_PIPE:
    case ERROR_NO_DATA:
    case ERROR_PIPE_NOT_CONNECTED:
    case WSAESHUTDOWN:              return EPIPE;
    case ERROR_LOCK_VIOLATION:
    case ERROR_IO_PENDING:
    case WSAEWOULDBLOCK:            return EAGAIN;
    case ERROR_NOT_SAME_DEVICE:     return EXDEV;
    case ERROR_DIR_NOT_EMPTY:       return ENOTEMPTY;
    case ERROR_DIRECTORY:           return ENOTDIR;
    case ERROR_FILENAME_EXCED_RANGE:
    case WSAENAMETOOLONG:           return ENAMETOOLONG;
    case ERROR_BUSY:
    case ERROR_PIPE_BUSY:           return EBUSY;
    case ERROR_TOO_MANY_LINKS:      return EMLINK;
    case ERROR_NOT_READY:           return ENXIO;
    case ERROR_CANT_RESOLVE_FILENAME:
    case WSAELOOP:                  return ELOOP;
    case ERROR_CALL_NOT_IMPLEMENTED: return ENOSYS;
    case ERROR_NOT_SUPPORTED:
    case ERROR_INVALID_FUNCTION:
    case WSAEOPNOTSUPP:             return EOPNOTSUPP;
    case ERROR_NO_UNICODE_TRANSLATION: return EILSEQ;
    case ERROR_INVALID_PARAMETER:
    case ERROR_NEGATIVE_SEEK:
    case WSAEINVAL:                 return EINVAL;
    case ERROR_OPERATION_ABORTED:   return ECANCELED;
    case WSAEINTR:                  return EINTR;
    case WSAEFAULT:                 return EFAULT;
    case WSAEMFILE:                 return EMFILE;
    case WSAEINPROGRESS:            return EINPROGRESS;
    case WSAEALREADY:               return EALREADY;
    case WSAENOTSOCK:               return ENOTSOCK;
    case WSAEDESTADDRREQ:           return EDESTADDRREQ;
    case WSAEMSGSIZE:               return EMSGSIZE;
    case WSAEPROTOTYPE:             return EPROTOTYPE;
    case WSAENOPROTOOPT:            return ENOPROTOOPT;
    case WSAEPROTONOSUPPORT:
    case WSAESOCKTNOSUPPORT:        return EPROTONOSUPPORT;
    case WSAEPFNOSUPPORT:
    case WSAEAFNOSUPPORT:           return EAFNOSUPPORT;
    case WSAEADDRINUSE:             return EADDRINUSE;
    case WSAEADDRNOTAVAIL:          return EADDRNOTAVAIL;
    case WSASYSNOTREADY:
    case WSANOTINITIALISED:
    case WSAENETDOWN:               return ENETDOWN;
    case WSAENETUNREACH:            return ENETUNREACH;
    case WSAENETRESET:              return ENETRESET;
    case WSAECONNABORTED:           return ECONNABORTED;
    case WSAECONNRESET:             return ECONNRESET;
    case WSAENOBUFS:                return ENOBUFS;
    case WSAEISCONN:                return EISCONN;
    case WSAENOTCONN:               return ENOTCONN;
    case WSAETIMEDOUT:              return ETIMEDOUT;
    case WSAECONNREFUSED:           return ECONNREFUSED;
    case WSAEHOSTDOWN:
    case WSAEHOSTUNREACH:           return EHOSTUNREACH;
    default:                        return EIO;
    }
}
#endif
END-C
))

   ;; like def-C-syscall, for the functions of Winsock
   (defsyntax-case def-C-wsa-syscall ()
     ((_ head code)
      (stx-string? #'code)
      (with-syntax ((code-string (string-append "___TRAP_WSA(" (stx-e #'code) ")")))
        #'(def-C head => :fixnum
            code-string))))

   ;; The C library ends the program for an operation on a file descriptor that isn't open.
   ;; On other systems, and with this, the operation returns EBADF.
   (C-declare #<<END-C
#include <stdlib.h>
static void gerbil_invalid_parameter (const wchar_t *expression, const wchar_t *function,
                                      const wchar_t *file, unsigned int line, uintptr_t reserved)
{
}
END-C
)
   (C-initialize "_set_invalid_parameter_handler (gerbil_invalid_parameter);"))
  (else))

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<string.h>")

   (def-C (__errno)
     => :fixnum
     "errno")

   (def-C-lambda (strerror (errno : int))
     => char-string
     "strerror")

   ;; not in MinGW
   (C-declare "#ifndef ENOTBLK"
              "#define ENOTBLK 15"
              "#endif")

   (def-C-const*
     E2BIG
     EACCES
     EAGAIN
     EBADF
     EBUSY
     ECHILD
     ECONNABORTED
     ECONNREFUSED
     ECONNRESET
     EHOSTUNREACH
     ENETUNREACH
     ENETDOWN
     ETIMEDOUT
     EDOM
     EEXIST
     EFAULT
     EFBIG
     EINPROGRESS
     EINTR
     EINVAL
     EIO
     EISDIR
     EMFILE
     EMLINK
     ENFILE
     ENODEV
     ENOENT
     ENOEXEC
     ENOMEM
     ENOSPC
     ENOTBLK
     ENOTCONN
     ENOTDIR
     ENOTTY
     ENXIO
     EPERM
     EPIPE
     ERANGE
     EROFS
     ESPIPE
     ESRCH
     ETXTBSY
     EWOULDBLOCK
     EXDEV))
  (,(compilation-target? js)
   ;; the numbers that gambit's javascript runtime uses
   (defrule (def-consts (const value) ...)
     (begin (def const value) ...))
   (def-consts
     (E2BIG 7)
     (EACCES 13)
     (EAGAIN 35)
     (EBADF 9)
     (EBUSY 16)
     (ECHILD 10)
     (ECONNABORTED 53)
     (ECONNREFUSED 61)
     (ECONNRESET 54)
     (EHOSTUNREACH 65)
     (ENETUNREACH 51)
     (ENETDOWN 50)
     (ETIMEDOUT 60)
     (EDOM 33)
     (EEXIST 17)
     (EFAULT 14)
     (EFBIG 27)
     (EINPROGRESS 36)
     (EINTR 4)
     (EINVAL 22)
     (EIO 5)
     (EISDIR 21)
     (EMFILE 24)
     (EMLINK 31)
     (ENFILE 23)
     (ENODEV 19)
     (ENOENT 2)
     (ENOEXEC 8)
     (ENOMEM 12)
     (ENOSPC 28)
     (ENOTBLK 15)
     (ENOTCONN 57)
     (ENOTDIR 20)
     (ENOTTY 25)
     (ENXIO 6)
     (EPERM 1)
     (EPIPE 32)
     (ERANGE 34)
     (EROFS 30)
     (ESPIPE 29)
     (ESRCH 3)
     (ETXTBSY 26)
     (EWOULDBLOCK 35)
     (EXDEV 18))

   ;; gambit doesn't have those of sockets
   (def (strerror (errno : :fixnum))
     => :string
     (cond
      ((assv errno __socket-errors)
       => (lambda (p) (:- (cdr p) :string)))
      (else (:- (##os-err-code->string (fx- errno)) :string))))

   (def __socket-errors
     '((32 . "EPIPE (Broken pipe)")
       (42 . "ENOPROTOOPT (Protocol not available)")
       (47 . "EAFNOSUPPORT (Address family not supported)")
       (48 . "EADDRINUSE (Address already in use)")
       (49 . "EADDRNOTAVAIL (Can't assign requested address)")
       (50 . "ENETDOWN (Network is down)")
       (51 . "ENETUNREACH (Network is unreachable)")
       (53 . "ECONNABORTED (Software caused connection abort)")
       (54 . "ECONNRESET (Connection reset by peer)")
       (57 . "ENOTCONN (Socket is not connected)")
       (60 . "ETIMEDOUT (Operation timed out)")
       (61 . "ECONNREFUSED (Connection refused)")
       (65 . "EHOSTUNREACH (No route to host)")
       (78 . "ENOSYS (There are no sockets here)")))

   ;; like def-C-syscall: the code uses fs, which is like the fs of nodejs, and an
   ;; exception becomes a negative errno
   (defsyntax-case def-js-syscall ()
     ((_ (name (arg sigil type) ...) code)
      (stx-string? #'code)
      (with-syntax ((code-string
                     (string-append
                      "((fs) => { try { return @host2scm@((" (stx-e #'code) ") ?? 0); }"
                      " catch (exn) { return @host2scm@(@os_encode_error@(exn)); } })(@os_fs@)")))
        #'(def (name (arg sigil type) ...)
            => :fixnum
            (:- (##inline-host-expression code-string arg ...)
                :fixnum)))))))
