/* What Windows does with pipes that don't wait, and with the file descriptor of a socket. */
#include <winsock2.h>
#include <windows.h>
#include <stdio.h>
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
  ReadFile (r, buf, 0, &n, NULL);
  t = CreateThread (NULL, 0, reader, (LPVOID)65536, 0, NULL); Sleep (200); info ("a read of 65536 is pending"); put (70000); put (10); WaitForSingleObject (t, INFINITE);
  _close (f[0]); info ("the reader is closed"); put (10);
  WSAStartup (MAKEWORD(2,2), &d);
  s = socket (AF_INET, SOCK_STREAM, 0); fd = _open_osfhandle ((intptr_t)s, _O_BINARY);
  printf ("socket %lu fd %d type %lu\n", (unsigned long)s, fd, GetFileType ((HANDLE)s));
  SetHandleInformation ((HANDLE)s, 2, 2);
  printf ("_close %d", _close (fd)); SetHandleInformation ((HANDLE)s, 2, 0);
  printf (", closesocket %d", closesocket (s)); printf (", again %d\n", closesocket (s));
  s = socket (AF_INET, SOCK_STREAM, 0); printf ("next fd %d\n", _open_osfhandle ((intptr_t)s, _O_BINARY));
  return 0;
}
