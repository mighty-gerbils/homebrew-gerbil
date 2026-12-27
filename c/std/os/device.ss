;;; -*- Gerbil -*-
;;; © vyzo
;;; OS Devices
(import :std/error
        :std/time/timeout
        ./error)
(export #t)

;; _gambit#.scm
(extern namespace: #f
  macro-direction-in macro-direction-out macro-direction-inout
  macro-port-name
  macro-raw-device-port?
  macro-raw-device-port-rdevice-condvar
  macro-raw-device-port-wdevice-condvar
  macro-raw-device-port-specific
  macro-raw-device-port-id
  macro-raw-device-port-type)

(def DIRECTION-IN    #b01)
(def DIRECTION-OUT   #b10)
(def DIRECTION-INOUT #b11)

(defstruct OSDevice
  ((raw     :- :raw-device-port)
   ;; Note: a file descriptor is represented as a fixnum for the
   ;;       simple reason that it is physically impossible to overflow
   ;;       as you would run out of memory with that many file descriptors
   (fd      :- :fixnum)
   (dir     :- :fixnum))
  print: (fd))

(cond-expand
  (,(compilation-target? C)
   (def (__open-raw-device (id        :- :symbol)
                           (fd        :- :fixnum)
                           (direction :- :fixnum))
     => :raw-device-port
     (: (##make-psettings
         direction '() '()
         (lambda ()
           (##fail-check-settings 1 __open-raw-device direction id fd))
         (lambda (psettings)
           (let (device
                 (##os-device-open-raw-from-fd fd (##psettings->device-flags psettings)))
             (if (##fixnum? device)
               (##raise-os-exception #f device __open-raw-device direction id fd)
               (##make-raw-device-port direction device id [id fd] fd)))))
        :raw-device-port))

   (def (__close-raw-device (dev :- OSDevice))
     (close-port dev.raw))

   (def (device-wait-input! (dev : OSDevice) (timeo : IOTimeout))
     (do-check-device-input device-wait-input! dev
       (let (ioc (macro-raw-device-port-rdevice-condvar dev.raw))
         (##wait-for-io! ioc (device-timeout timeo)))))

   (def (device-wait-output! (dev : OSDevice) (timeo : IOTimeout))
     (do-check-device-output device-wait-output! dev
       (let (ioc (macro-raw-device-port-wdevice-condvar dev.raw))
         (##wait-for-io! ioc (device-timeout timeo))))))
  (,(compilation-target? js)
   ;; there are no raw device ports in javascript, only file descriptors
   (def (__open-raw-device (id        :- :symbol)
                           (fd        :- :fixnum)
                           (direction :- :fixnum))
     #f)

   (def (__close-raw-device (dev :- OSDevice))
     (__close-fd dev.fd))

   ;; the devices that aren't files, such as sockets
   (def __devices (include-js "device.js"))

   (def (__other-device? fd)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).get(@scm2host@(@2@)) !== undefined)" __devices fd))

   ;; this returns a promise, so that only the current thread waits
   (def __wait-other-device
     (##inline-host-expression
      "@host2scm@((...args) => @foreign2host@(@1@).wait(...args))" __devices))

   ;; => #f for a timeout
   ;; fs doesn't tell when a file is ready, so try again later; most are always ready
   (def (__wait-device (dev :- OSDevice) (output? :- :boolean) (timeo :- IOTimeout))
     (if (__other-device? dev.fd)
       (let (timeo (device-timeout timeo))
         (__wait-other-device dev.fd output?
           (and (flonum? timeo)
                (flmax 0. (fl- timeo (##current-time-point))))))
       (begin
         (thread-sleep! 0.01)
         #t)))

   (def (device-wait-input! (dev : OSDevice) (timeo : IOTimeout))
     (do-check-device-input device-wait-input! dev
       (__wait-device dev #f timeo)))

   (def (device-wait-output! (dev : OSDevice) (timeo : IOTimeout))
     (do-check-device-output device-wait-output! dev
       (__wait-device dev #t timeo)))))

(defsyntax-case do-check-device-open ()
  ((_ where dev expr)
   (identifier? #'dev)
   (with-identifier (dev.dir #'dev #'dev ".dir")
     #'(if (fx= dev.dir 0)
         (raise-io-closed where "device closed")
         expr)))
  ((_ where dev expr rest ...)
   #'(do-check-device-open where dev (begin expr rest ...))))

(defsyntax-case do-check-device-direction ()
  ((_ where dev direction expr)
   (identifier? #'dev)
   (with-identifier (dev.dir #'dev #'dev ".dir")
     #'(if (fx= (fxand dev.dir direction)
                direction)
         expr
         (raise-io-closed where "device does not allow io" device: dev direction: dev.dir))))
  ((_ where dev direction expr rest ...)
   #'(do-check-device-direction where dev direction (begin expr rest ...))))

(defrule (do-check-device-input where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-IN expr rest ...))
(defrule (do-check-device-output where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-OUT expr rest ...))

;; TODO safer output range interface
(def (device-read (dev          : OSDevice)
                  (output       : :u8vector)
                  (output-start : :fixnum)
                  (output-end   : :fixnum))
  => :fixnum
  (do-check-device-input device-read dev
    (do-syscall
      (__read dev.fd output output-start (fx- output-end output-start))
      EAGAIN EWOULDBLOCK)))

;; TODO safer input range interface
(def (device-write (dev         : OSDevice)
                   (input       : :u8vector)
                   (input-start : :fixnum)
                   (input-end   : :fixnum))
  => :fixnum
  (do-check-device-output device-write dev
    (do-syscall
     (__write dev.fd input input-start (fx- input-end input-start))
     EAGAIN EWOULDBLOCK)))

(def (device-close (dev : OSDevice) (direction : :fixnum := DIRECTION-INOUT))
  => :void
  (unless (fx= (fxand dev.dir direction) 0)
    (set! dev.dir
      (fxand dev.dir (fxnot direction)))
    (when (fx= dev.dir 0)
      (unwind-protect!
        (__close-raw-device dev)
        (set! dev.raw #f)))))

(defrule (with-error-device-close dev body rest ...)
  (with-error (device-close dev)
    body rest ...))

(def (device-closed? (dev : OSDevice))
  => :boolean
  (fx= dev.dir 0))

(def (device-timeout (timeo : IOTimeout))
  (timeout->abs-timeout timeo #t))

(def (__close-fd (fd :- :fixnum))
  => :fixnum
  (do-syscall (__close fd)))

(cond-expand
  ((and ,(compilation-target? C) windows)
   (import :std/ffi)

   ;; A file descriptor is one of the C library, for a file, a pipe, a console or a socket.
   ;; For the C code of a module that has (C-ffi-macrology) and (C-windows-errors):
   ;; - gerbil_fd_handle(fd) and gerbil_fd_socket(fd) give what is below a file descriptor;
   ;; - gerbil_socket_fd(s) gives the file descriptor for a new socket, or a negative errno, and
   ;;   then the socket is closed. The file descriptor owns the socket: close it with __close-fd.
   (defrule (C-windows-devices)
     (C-declare #<<END-C
#ifndef ___GERBIL_WINDOWS_DEVICES
#define ___GERBIL_WINDOWS_DEVICES
#include <io.h>
#include <fcntl.h>

static ___GERBIL_UNUSED HANDLE gerbil_fd_handle (int fd)
{
  intptr_t h = _get_osfhandle (fd);
  return h == -2 ? INVALID_HANDLE_VALUE : (HANDLE)h; /* -2: a standard stream without a handle */
}

static ___GERBIL_UNUSED SOCKET gerbil_fd_socket (int fd)
{
  return (SOCKET)gerbil_fd_handle (fd);
}

static ___GERBIL_UNUSED int gerbil_is_socket (HANDLE h)
{
  int type, len = sizeof (type);
  return GetFileType (h) == FILE_TYPE_PIPE &&
         getsockopt ((SOCKET)h, SOL_SOCKET, SO_TYPE, (char*)&type, &len) == 0;
}

static ___GERBIL_UNUSED int gerbil_socket_fd (SOCKET s)
{
  int fd;
  if (s == INVALID_SOCKET)
    return -gerbil_errno (WSAGetLastError ());
  fd = _open_osfhandle ((intptr_t)s, _O_BINARY);
  if (fd < 0)
    {
      fd = -errno;
      closesocket (s);
    }
  return fd;
}
#endif
END-C
))

   (C-ffi-macrology)
   (C-windows-errors)
   (C-windows-devices)
   (C-declare #<<END-C
static int gerbil_read (int fd, void *buf, int count)
{
  HANDLE h = gerbil_fd_handle (fd);
  DWORD n;
  if (h == INVALID_HANDLE_VALUE)
    return -EBADF;
  if (count == 0)
    return 0;
  if (GetFileType (h) != FILE_TYPE_PIPE)
    return ___TRAP_ERRNO (_read (fd, buf, count));
  if (gerbil_is_socket (h))
    return ___TRAP_WSA (recv ((SOCKET)h, buf, count, 0));
  if (ReadFile (h, buf, count, &n, NULL))
    return n;
  switch (GetLastError ())
    {
    case ERROR_NO_DATA:     return -EAGAIN; /* only for PIPE_NOWAIT */
    case ERROR_BROKEN_PIPE: return 0;
    default:                return -gerbil_errno (GetLastError ());
    }
}

static int gerbil_write (int fd, void *buf, int count)
{
  HANDLE h = gerbil_fd_handle (fd);
  DWORD n;
  if (h == INVALID_HANDLE_VALUE)
    return -EBADF;
  if (count == 0)
    return 0;
  if (GetFileType (h) != FILE_TYPE_PIPE)
    return ___TRAP_ERRNO (_write (fd, buf, count));
  if (gerbil_is_socket (h))
    return ___TRAP_WSA (send ((SOCKET)h, buf, count, 0));
  /* With PIPE_NOWAIT, nothing is written when there isn't room for all of it. */
  for (; count > 0; count /= 2)
    {
      if (!WriteFile (h, buf, count, &n, NULL))
        return -gerbil_errno (GetLastError ());
      if (n > 0)
        return n;
    }
  return -EAGAIN;
}

/* _close calls CloseHandle, but a socket needs closesocket. While the handle is protected,
   _close only frees the file descriptor, and no other thread can get the handle in between. */
static int gerbil_close (int fd)
{
  HANDLE h = gerbil_fd_handle (fd);
  if (h == INVALID_HANDLE_VALUE || !gerbil_is_socket (h))
    return ___TRAP_ERRNO (_close (fd));
  if (SetHandleInformation (h, HANDLE_FLAG_PROTECT_FROM_CLOSE, HANDLE_FLAG_PROTECT_FROM_CLOSE))
    {
      _close (fd); /* fails, as it should */
      SetHandleInformation (h, HANDLE_FLAG_PROTECT_FROM_CLOSE, 0);
      return ___TRAP_WSA (closesocket ((SOCKET)h));
    }
  else /* not a handle of the kernel, so CloseHandle has no effect on it */
    {
      int result = ___TRAP_WSA (closesocket ((SOCKET)h));
      _close (fd);
      return result;
    }
}
END-C
)

   (def-C (__read (fd    :- :fixnum)
                  (buf   :- :u8vector)
                  (start :- :fixnum)
                  (count :- :fixnum))
     => :fixnum
     "gerbil_read(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

   (def-C (__write (fd    :- :fixnum)
                   (buf   :- :u8vector)
                   (start :- :fixnum)
                   (count :- :fixnum))
     => :fixnum
     "gerbil_write(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

   (def-C (__close (fd :- :fixnum))
     => :fixnum
     "gerbil_close(___arg1)"))
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<unistd.h>")

   (def-C-syscall (__read (fd    :- :fixnum)
                          (buf   :- :u8vector)
                          (start :- :fixnum)
                          (count :- :fixnum))
     "read(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

   (def-C-syscall (__write (fd    :- :fixnum)
                           (buf   :- :u8vector)
                           (start :- :fixnum)
                           (count :- :fixnum))
     "write(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

   (def-C-syscall (__close (fd    :- :fixnum))
     "close(___arg1)"))
  (,(compilation-target? js)
   ;; fs has no lseek, so this has the positions of the files that __open in ./file opened:
   ;; file descriptor -> { pos, append }
   (def __open-files
     (##inline-host-expression "new Map()"))

   (def (__read fd buf start count)
     (__read/files __open-files fd buf start count))

   (def (__write fd buf start count)
     (__write/files __open-files fd buf start count))

   (def (__close fd)
     (if (__other-device? fd)
       (##inline-host-expression
        "@host2scm@(@foreign2host@(@1@).close(@scm2host@(@2@)))" __devices fd)
       (__close/files __open-files fd)))

   (def-js-syscall (__read/files (files :- :t)
                                 (fd    :- :fixnum)
                                 (buf   :- :u8vector)
                                 (start :- :fixnum)
                                 (count :- :fixnum))
     "((fd, file) => { const count = fs.readSync(fd, @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@), file ? file.pos : null); if (file) file.pos += count; return count; })(@scm2host@(@2@), @1@.get(@scm2host@(@2@)))")

   (def-js-syscall (__write/files (files :- :t)
                                  (fd    :- :fixnum)
                                  (buf   :- :u8vector)
                                  (start :- :fixnum)
                                  (count :- :fixnum))
     "((fd, file) => { const count = fs.writeSync(fd, @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@), file && !file.append ? file.pos : null); if (file) file.pos = file.append ? fs.fstatSync(fd).size : file.pos + count; return count; })(@scm2host@(@2@), @1@.get(@scm2host@(@2@)))")

   (def-js-syscall (__close/files (files :- :t)
                                  (fd    :- :fixnum))
     "(@1@.delete(@scm2host@(@2@)), fs.closeSync(@scm2host@(@2@)))")))
