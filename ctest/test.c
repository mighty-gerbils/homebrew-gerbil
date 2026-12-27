/* The C code of os/error and os/device, without Gerbil. */
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#define ___TRAP_ERRNO(expr) ({int _r = expr; (_r<0) ? (-errno) : _r;})
#include "error.h"
#include "device.h"
static int failed;
#define check(a, b) do { long long _a = (a), _b = (b); if (_a != _b) { failed++; printf ("FAILED line %d: %s = %lld, not %lld\n", __LINE__, #a, _a, _b); } } while (0)
static char buf[200000];
int main (void)
{
  int f[2], i, n, total, fd, fd2; DWORD mode = PIPE_NOWAIT; WSADATA d; SOCKET l, c, s; struct sockaddr_in a; int len = sizeof a; u_long one = 1;
  static const int codes[] = { EAGAIN, EWOULDBLOCK, EPIPE, ECONNREFUSED, ECONNRESET, EADDRINUSE, ENOTSOCK, EINPROGRESS, ELOOP, ENOTSUP, ETIMEDOUT, EHOSTUNREACH, ECANCELED, ETXTBSY };
  setvbuf (stdout, NULL, _IONBF, 0);
  for (i=0; i<(int)(sizeof codes/sizeof codes[0]); i++) printf ("errno %d: %s\n", codes[i], strerror (codes[i]));
  _set_invalid_parameter_handler (gerbil_invalid_parameter);
  check (gerbil_read (1234, buf, 1), -EBADF); check (gerbil_write (-1, buf, 1), -EBADF); check (gerbil_close (1234), -EBADF); check (gerbil_close (-1), -EBADF);
  /* pipes */
  _pipe (f, 65536, _O_BINARY);
  SetNamedPipeHandleState (gerbil_fd_handle (f[0]), &mode, NULL, NULL); SetNamedPipeHandleState (gerbil_fd_handle (f[1]), &mode, NULL, NULL);
  check (gerbil_read (f[0], buf, 10), -EAGAIN); check (gerbil_write (f[1], "abc", 3), 3); check (gerbil_read (f[0], buf, 10), 3);
  for (total=0; (n = gerbil_write (f[1], buf, 100000)) > 0; total += n) ;
  check (n, -EAGAIN); check (total, 65536);
  for (total=0; (n = gerbil_read (f[0], buf, 100000)) > 0; total += n) ;
  check (n, -EAGAIN); check (total, 65536);
  check (gerbil_close (f[1]), 0); check (gerbil_read (f[0], buf, 10), 0); check (gerbil_close (f[0]), 0); check (gerbil_close (f[0]), -EBADF);
  _pipe (f, 65536, _O_BINARY); gerbil_close (f[0]); check (gerbil_write (f[1], "a", 1), -EPIPE); gerbil_close (f[1]);
  /* sockets */
  check (gerbil_socket_fd (socket (AF_INET, SOCK_STREAM, 0)), -ENETDOWN);
  WSAStartup (MAKEWORD (2,2), &d);
  check (gerbil_socket_fd (socket (99, SOCK_STREAM, 0)), -EAFNOSUPPORT);
  l = socket (AF_INET, SOCK_STREAM, 0); memset (&a, 0, sizeof a); a.sin_family = AF_INET; a.sin_addr.s_addr = htonl (INADDR_LOOPBACK);
  bind (l, (struct sockaddr*)&a, sizeof a); listen (l, 5); getsockname (l, (struct sockaddr*)&a, &len);
  c = socket (AF_INET, SOCK_STREAM, 0); check (connect (c, (struct sockaddr*)&a, sizeof a), 0); s = accept (l, NULL, NULL);
  fd = gerbil_socket_fd (c); fd2 = gerbil_socket_fd (s); ioctlsocket (gerbil_fd_socket (fd), FIONBIO, &one); ioctlsocket (gerbil_fd_socket (fd2), FIONBIO, &one);
  check (gerbil_read (fd, buf, 10), -EAGAIN); check (gerbil_write (fd2, "abcd", 4), 4); Sleep (50); check (gerbil_read (fd, buf, 10), 4);
  check (gerbil_close (fd2), 0); check (gerbil_close (fd2), -EBADF); check (closesocket (s), -1); Sleep (50); check (gerbil_read (fd, buf, 10), 0); check (gerbil_close (fd), 0);
  for (i=0; i<10000; i++) { fd = gerbil_socket_fd (socket (AF_INET, SOCK_STREAM, 0)); if (fd < 0 || gerbil_close (fd) != 0) { check (i, -1); break; } }
  /* a file */
  fd = _open ("t.tmp", _O_RDWR | _O_CREAT | _O_TRUNC | _O_BINARY, _S_IREAD | _S_IWRITE);
  check (gerbil_write (fd, "a\nb", 3), 3); check (gerbil_read (fd, buf, 3), 0); _lseek (fd, 0, SEEK_SET); check (gerbil_read (fd, buf, 9), 3); check (gerbil_close (fd), 0); remove ("t.tmp");
#ifdef MORE
  more ();
#endif
  printf (failed ? "%d failures\n" : "all ok\n", failed);
  return failed != 0;
}
