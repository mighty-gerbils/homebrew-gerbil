/* What Windows does with pipes that don't wait, and with the file descriptor of a socket. */
#include <winsock2.h>
#include <windows.h>
#include <mswsock.h>
#include <stdio.h>
#include <string.h>
#include <io.h>
#include <fcntl.h>
#include <stdint.h>
typedef struct { void *s; ULONG_PTR i; } IOSB;
typedef struct { ULONG type, conf, max, cur, inq, avail, outq, wavail, state, end; } INFO;
typedef LONG (NTAPI *Q) (HANDLE, IOSB*, void*, ULONG, int);
static Q q;
static HANDLE r, w;
static char buf[200000];
static void info (const char *what)
{
  IOSB s; INFO i;
  LONG e = q (w, &s, &i, sizeof i, 24);
  printf ("%-40s status %lx quota %lu available %lu state %lu\n", what, e, i.outq, i.wavail, i.state);
}
static void put (DWORD n)
{
  DWORD m = 12345; BOOL ok = WriteFile (w, buf, n, &m, NULL);
  printf ("write %lu: %s, %lu written, error %lu\n", n, ok ? "ok" : "failed", m, ok ? 0 : GetLastError ());
}
static DWORD WINAPI reader (LPVOID p)
{
  DWORD n; BOOL ok = ReadFile (r, buf, (DWORD)(INT_PTR)p, &n, NULL);
  printf ("the reader of %lu got %lu\n", (DWORD)(INT_PTR)p, ok ? n : 0);
  return 0;
}
/* what is known about a connection to a port where nothing listens, or something */
static void refused (int listening, int read_error)
{
  SOCKET b = socket (AF_INET, SOCK_STREAM, 0), c = socket (AF_INET, SOCK_STREAM, 0);
  struct sockaddr_in a, p; int len = sizeof a, i; u_long one = 1; char last[200] = "", now[200]; DWORD t0;
  memset (&a, 0, sizeof a); a.sin_family = AF_INET; a.sin_addr.s_addr = htonl (INADDR_LOOPBACK);
  bind (b, (struct sockaddr*)&a, sizeof a); getsockname (b, (struct sockaddr*)&a, &len);
  if (listening) listen (b, 5);
  ioctlsocket (c, FIONBIO, &one);
  printf ("connect, listening %d, SO_ERROR read each time %d\n", listening, read_error);
  t0 = GetTickCount ();
  for (i=0; i<2; i++)
    {
      if (i) printf ("  connect: %d", connect (c, (struct sockaddr*)&a, sizeof a)), printf (" error %d\n", WSAGetLastError ());
      do
        {
          fd_set w, x; struct timeval tv = { 0, 0 }; int e = 0, el = sizeof e, ps, ct; DWORD sec = 7; int sl = sizeof sec;
          FD_ZERO (&w); FD_ZERO (&x); FD_SET (c, &w); FD_SET (c, &x);
          select (0, NULL, &w, &x, &tv);
          if (read_error) getsockopt (c, SOL_SOCKET, SO_ERROR, (char*)&e, &el);
          len = sizeof p; ps = getpeername (c, (struct sockaddr*)&p, &len) ? WSAGetLastError () : 0;
          ct = getsockopt (c, SOL_SOCKET, SO_CONNECT_TIME, (char*)&sec, &sl) ? WSAGetLastError () : 0;
          sprintf (now, "writable %d except %d SO_ERROR %d getpeername %d connect time %d %lx", FD_ISSET (c, &w) != 0, FD_ISSET (c, &x) != 0, e, ps, ct, sec);
          if (strcmp (now, last)) printf ("  %5lu ms: %s\n", GetTickCount () - t0, now);
          strcpy (last, now);
        }
      while (i && GetTickCount () - t0 < 3500);
    }
  closesocket (b); closesocket (c);
}
int main ()
{
  int f[2], fd; DWORD mode = PIPE_NOWAIT, n; WSADATA d; SOCKET s; HANDLE t;
  q = (Q)(void*)GetProcAddress (GetModuleHandleA ("ntdll.dll"), "NtQueryInformationFile");
  _pipe (f, 65536, _O_BINARY);
  r = (HANDLE)_get_osfhandle (f[0]); w = (HANDLE)_get_osfhandle (f[1]);
  printf ("PIPE_NOWAIT: %d\n", SetNamedPipeHandleState (w, &mode, NULL, NULL));
  info ("empty"); put (100000); info ("after"); put (60000); info ("after"); put (10000); info ("after"); put (5000); info ("after");
  ReadFile (r, buf, sizeof buf, &n, NULL); printf ("read %lu\n", n); info ("empty again");
  t = CreateThread (NULL, 0, reader, (LPVOID)4096, 0, NULL); Sleep (200); info ("a read of 4096 is pending"); put (10); WaitForSingleObject (t, INFINITE);
  t = CreateThread (NULL, 0, reader, (LPVOID)65536, 0, NULL); Sleep (200); info ("a read of 65536 is pending"); put (70000); put (10); WaitForSingleObject (t, INFINITE);
  _close (f[0]); info ("the reader is closed"); put (10);
  WSAStartup (MAKEWORD(2,2), &d);
  s = socket (AF_INET, SOCK_STREAM, 0); fd = _open_osfhandle ((intptr_t)s, _O_BINARY);
  printf ("socket %lu fd %d type %lu\n", (unsigned long)s, fd, GetFileType ((HANDLE)s));
  SetHandleInformation ((HANDLE)s, 2, 2);
  printf ("_close %d", _close (fd)); SetHandleInformation ((HANDLE)s, 2, 0);
  printf (", closesocket %d", closesocket (s)); printf (", again %d\n", closesocket (s));
  s = socket (AF_INET, SOCK_STREAM, 0); printf ("next fd %d\n", _open_osfhandle ((intptr_t)s, _O_BINARY));
  refused (0, 0); refused (0, 1); refused (1, 1);
  return 0;
}
