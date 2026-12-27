#define ___TRAP_ERRNO(expr) ({int _r = expr; (_r<0) ? (-errno) : _r;})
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
#define gerbil_close_socket gerbil_test_close
static int gerbil_test_close (int fd) { int r = gerbil_close (fd); if (r < 0) { errno = -r; return -1; } return r; }
static void ign (const wchar_t *a, const wchar_t *b, const wchar_t *c, unsigned int d, uintptr_t e) {}
