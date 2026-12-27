#ifndef ___GERBIL_WINDOWS_FCNTL
#define ___GERBIL_WINDOWS_FCNTL
#include <fcntl.h>
#define F_GETFD     1
#define F_SETFD     2
#define F_GETFL     3
#define F_SETFL     4
#define FD_CLOEXEC  1
#define O_CLOEXEC   _O_NOINHERIT
#define O_NONBLOCK  0x100000
#define O_NDELAY    O_NONBLOCK
#define O_NOFOLLOW  0x200000
#define O_DIRECTORY 0x400000
#define O_SYNC      0x800000
#define O_DSYNC     O_SYNC
#endif
static int gerbil_fcntl (int fd, int cmd, int arg)
{
  HANDLE h = gerbil_fd_handle (fd);
  DWORD flags;
  if (h == INVALID_HANDLE_VALUE)
    return -EBADF;
  switch (cmd)
    {
    case F_GETFD:
      if (!GetHandleInformation (h, &flags))
        return -gerbil_errno (GetLastError ());
      return (flags & HANDLE_FLAG_INHERIT) ? 0 : FD_CLOEXEC;
    case F_SETFD:
      return ___TRAP_WIN32 (SetHandleInformation (h, HANDLE_FLAG_INHERIT,
                                                  (arg & FD_CLOEXEC) ? 0 : HANDLE_FLAG_INHERIT));
    case F_GETFL:
      if (GetFileType (h) != FILE_TYPE_PIPE)
        return 0;
      if (gerbil_is_socket (h))
        return -EOPNOTSUPP; /* Winsock doesn't tell */
      if (!GetNamedPipeHandleStateW (h, &flags, NULL, NULL, NULL, NULL, 0))
        return -gerbil_errno (GetLastError ());
      return (flags & PIPE_NOWAIT) ? O_NONBLOCK : 0;
    case F_SETFL:
      if (arg & ~O_NONBLOCK)
        return -EINVAL;
      if (GetFileType (h) != FILE_TYPE_PIPE)
        return 0; /* a file doesn't block */
      if (gerbil_is_socket (h))
        {
          u_long nonblocking = (arg != 0);
          return ___TRAP_WSA (ioctlsocket ((SOCKET)h, FIONBIO, &nonblocking));
        }
      flags = PIPE_READMODE_BYTE | (arg ? PIPE_NOWAIT : PIPE_WAIT);
      return ___TRAP_WIN32 (SetNamedPipeHandleState (h, &flags, NULL, NULL));
    default:
      return -EINVAL;
    }
}
