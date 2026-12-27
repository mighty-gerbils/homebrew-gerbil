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
#include <stdlib.h>
static void gerbil_invalid_parameter (const wchar_t *expression, const wchar_t *function,
                                      const wchar_t *file, unsigned int line, uintptr_t reserved)
{
}
