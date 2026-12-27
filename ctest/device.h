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
