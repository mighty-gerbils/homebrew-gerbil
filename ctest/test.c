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
#define ___S64 long long
#include "fcntl.h.inc"
#include "file.h"
#include "flock.h"
static int failed;
#define check(a, b) do { long long _a = (a), _b = (b); if (_a != _b) { failed++; printf ("FAILED line %d: %s = %lld, not %lld\n", __LINE__, #a, _a, _b); } } while (0)
static char buf[200000];
static int rd (int fd) { return gerbil_read (fd, buf, sizeof buf); }
static void more (void)
{
  int f[2], a, b, c, i; WIN32_FIND_DATAA x; (void)x;
  /* fcntl */
  _pipe (f, 65536, _O_BINARY | O_CLOEXEC);
  check (gerbil_fcntl (f[0], F_GETFD, 0), FD_CLOEXEC); check (gerbil_fcntl (f[1], F_GETFD, 0), FD_CLOEXEC);
  check (gerbil_fcntl (f[0], F_GETFL, 0), 0); check (gerbil_fcntl (f[1], F_GETFL, 0), 0);
  check (gerbil_fcntl (f[0], F_SETFL, O_NONBLOCK), 0); check (gerbil_fcntl (f[1], F_SETFL, O_NONBLOCK), 0);
  check (gerbil_fcntl (f[0], F_GETFL, 0), O_NONBLOCK); check (gerbil_fcntl (f[1], F_GETFL, 0), O_NONBLOCK);
  check (gerbil_fcntl (f[0], F_SETFD, 0), 0); check (gerbil_fcntl (f[0], F_GETFD, 0), 0); check (gerbil_fcntl (f[0], F_SETFL, O_APPEND), -EINVAL);
  check (gerbil_lseek (f[0], 0, 0), -ESPIPE);
  gerbil_close (f[0]); gerbil_close (f[1]); check (gerbil_fcntl (f[0], F_GETFD, 0), -EBADF);
  _pipe (f, 65536, _O_BINARY); check (gerbil_fcntl (f[0], F_GETFD, 0), 0); gerbil_close (f[0]); gerbil_close (f[1]);
  a = gerbil_socket_fd (socket (AF_INET, SOCK_STREAM, 0)); check (gerbil_fcntl (a, F_SETFL, O_NONBLOCK), 0); check (gerbil_fcntl (a, F_SETFD, FD_CLOEXEC), 0); check (gerbil_fcntl (a, F_GETFD, 0), FD_CLOEXEC); gerbil_close (a);
  /* open */
  mkdir ("d"); mkdir ("d/e");
  check (gerbil_open ("d/x", O_RDONLY, 0), -ENOENT); check (gerbil_open ("d/no/x", O_WRONLY | O_CREAT, 0600), -ENOENT);
  a = gerbil_open ("d/\xc3\xa9\xe2\x82\xac", O_RDWR | O_CREAT | O_EXCL | O_CLOEXEC, 0600); check (a >= 0, 1); check (GetFileAttributesW (L"d/\u00e9\u20ac") != INVALID_FILE_ATTRIBUTES, 1);
  check (gerbil_fcntl (a, F_GETFD, 0), FD_CLOEXEC);
  check (gerbil_open ("d/\xc3\xa9\xe2\x82\xac", O_RDWR | O_CREAT | O_EXCL, 0600), -EEXIST); check (gerbil_open ("d/\xff", O_RDONLY, 0), -EILSEQ);
  check (gerbil_write (a, "hello\n", 6), 6); check (gerbil_lseek (a, 0, SEEK_CUR), 6); check (gerbil_lseek (a, 5000000000LL, SEEK_SET), 5000000000LL); check (gerbil_lseek (a, -1, SEEK_SET), -EINVAL); check (gerbil_fsync (a), 0); gerbil_close (a); check (gerbil_lseek (a, 0, 0), -EBADF); check (gerbil_fsync (a), -EBADF);
  b = gerbil_open ("d/\xc3\xa9\xe2\x82\xac", O_RDONLY, 0); check (rd (b), 6); check (gerbil_write (b, "x", 1), -EBADF); check (gerbil_fsync (b), -EACCES);
  /* delete and rename while open */
  check (DeleteFileW (L"d/\u00e9\u20ac"), 1); check (gerbil_open ("d/\xc3\xa9\xe2\x82\xac", O_RDONLY, 0) < 0, 1);
  a = gerbil_open ("d/\xc3\xa9\xe2\x82\xac", O_WRONLY | O_CREAT | O_EXCL, 0600); check (a >= 0, 1); gerbil_lseek (b, 0, 0); check (rd (b), 6); gerbil_close (b);
  check (MoveFileExA ("d/none", "d/none2", 0), 0); check (MoveFileW (L"d/\u00e9\u20ac", L"d/r"), 1); gerbil_close (a);
  /* append, from two writers */
  a = gerbil_open ("d/log", O_WRONLY | O_CREAT | O_APPEND, 0600); b = gerbil_open ("d/log", O_WRONLY | O_APPEND, 0600);
  gerbil_write (a, "a", 1); gerbil_write (b, "b", 1); gerbil_write (a, "c", 1); gerbil_write (b, "d", 1);
  check (gerbil_flock (a, LOCK_EX | LOCK_NB), 0); check (gerbil_flock (b, LOCK_EX | LOCK_NB), -EAGAIN); check (gerbil_fsync (a), 0); gerbil_close (a);
  check (gerbil_flock (b, LOCK_EX | LOCK_NB), 0); gerbil_close (b);
  a = gerbil_open ("d/log", O_RDONLY, 0); memset (buf, 0, 5); check (rd (a), 4); check (strcmp (buf, "abcd"), 0); gerbil_close (a);
  a = gerbil_open ("d/log", O_WRONLY | O_TRUNC | O_APPEND, 0); gerbil_write (a, "z", 1); gerbil_close (a); a = gerbil_open ("d/log", O_RDWR | O_APPEND, 0); check (rd (a), 1); check (gerbil_write (a, "y", 1), 1); check (gerbil_lseek (a, 0, SEEK_END), 2); gerbil_close (a);
  /* a read-only file */
  a = gerbil_open ("d/ro", O_WRONLY | O_CREAT, 0400); check (gerbil_write (a, "a", 1), 1); gerbil_close (a); check (gerbil_open ("d/ro", O_WRONLY, 0), -EACCES); check (gerbil_access ("d/ro", W_OK), -EACCES); check (gerbil_access ("d/ro", R_OK), 0);
  SetFileAttributesA ("d/ro", FILE_ATTRIBUTE_NORMAL);
  /* directories */
  check (gerbil_open ("d", O_WRONLY, 0), -EISDIR); check (gerbil_open ("d", O_RDWR | O_CREAT, 0600), -EISDIR); check (gerbil_open ("d/ro", O_RDONLY | O_DIRECTORY, 0), -ENOTDIR);
  a = gerbil_open ("d", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC, 0); check (a >= 0, 1); check (rd (a) < 0, 1); check (gerbil_fsync (a), 0); check (gerbil_close (a), 0);
  a = gerbil_open ("d", O_RDONLY, 0); check (a >= 0, 1); printf ("fsync of a directory without O_DIRECTORY: %d\n", gerbil_fsync (a)); gerbil_close (a);
  /* links */
  if (CreateSymbolicLinkA ("d/ln", "ro", 2)) { check (gerbil_open ("d/ln", O_RDONLY | O_NOFOLLOW, 0), -ELOOP); a = gerbil_open ("d/ln", O_RDONLY, 0); check (a >= 0, 1); gerbil_close (a); check (gerbil_same_mount ("d/ln", "d"), 1); }
  else printf ("no symbolic links: %lu\n", GetLastError ());
  check (gerbil_open ("d/ro", O_RDONLY | O_NOFOLLOW, 0) >= 0, 1);
  a = gerbil_open ("NUL", O_WRONLY | O_CREAT | O_TRUNC, 0600); check (a >= 0, 1); check (gerbil_write (a, "a", 1), 1); gerbil_close (a);
  /* access, mounts, chdir */
  check (gerbil_access ("d", R_OK | W_OK | X_OK), 0); check (gerbil_access ("d/ro", X_OK), -EACCES); check (gerbil_access ("test.exe", X_OK), 0); check (gerbil_access ("nope.exe", X_OK), -ENOENT); check (gerbil_access ("d/ro", F_OK), 0);
  check (gerbil_same_mount ("d", "."), 1); check (gerbil_same_mount ("C:/", "D:/"), 0); check (gerbil_same_mount ("d", "nope"), -ENOENT);
  check (gerbil_chdir ("nope"), -ENOENT); check (gerbil_chdir ("d"), 0); check (gerbil_access ("ro", F_OK), 0); check (gerbil_chdir (".."), 0);
  /* locks */
  a = gerbil_open ("d/lk", O_RDWR | O_CREAT, 0600); b = gerbil_open ("d/lk", O_RDONLY, 0); c = gerbil_open ("d/lk", O_WRONLY, 0);
  check (gerbil_flock (a, LOCK_UN), 0); check (gerbil_flock (a, LOCK_SH | LOCK_NB), 0); check (gerbil_flock (b, LOCK_SH | LOCK_NB), 0); check (gerbil_flock (b, LOCK_SH | LOCK_NB), 0); check (gerbil_flock (c, LOCK_EX | LOCK_NB), -EAGAIN);
  check (gerbil_flock (a, LOCK_EX | LOCK_NB), -EAGAIN); check (gerbil_flock (b, LOCK_UN), 0); check (gerbil_flock (a, LOCK_EX | LOCK_NB), 0); check (gerbil_flock (a, LOCK_EX | LOCK_NB), 0); check (gerbil_flock (b, LOCK_SH | LOCK_NB), -EAGAIN);
  check (gerbil_write (c, "free", 4), 4); check (rd (b), 4); check (gerbil_flock (a, LOCK_SH | LOCK_NB), 0); check (gerbil_flock (b, LOCK_SH | LOCK_NB), 0); gerbil_flock (b, LOCK_UN); gerbil_close (a); check (gerbil_flock (c, LOCK_EX | LOCK_NB), 0);
  check (___TRAP_ERRNO (_chsize (c, 0)), 0); i = ___TRAP_ERRNO (_chsize (b, 0)); check (i < 0, 1); printf ("truncating a file open for reading: %d\n", i); check (gerbil_flock (1234, LOCK_EX), -EBADF);
  gerbil_close (b); gerbil_close (c);
}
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
  more ();
  printf (failed ? "%d failures\n" : "all ok\n", failed);
  return failed != 0;
}
