#include <stdio.h>
#include "base.h"
#include "winsock.h"
#include <sys/stat.h>

static const char *err (int r) { static char b[8][90]; static int i; i = (i + 1) & 7;
  if (r >= 0) snprintf (b[i], 90, "ok %d", r); else snprintf (b[i], 90, "errno %d %s", errno, strerror (errno)); return b[i]; }
static double now () { return GetTickCount64 () / 1000.0; }
static union { struct sockaddr sa; struct sockaddr_in in; struct sockaddr_in6 in6; struct sockaddr_un un; } a, b;
#define LEN gerbil_sockaddr_len (&a.sa)
static void v4 (const char *ip, int port) { memset (&a, 0, sizeof a); a.in.sin_family = AF_INET; a.in.sin_addr.s_addr = inet_addr (ip); a.in.sin_port = htons (port); }
static int port_of (int fd) { socklen_t n = sizeof b; getsockname (fd, &b.sa, &n); return ntohs (b.in.sin_port); }
static int wait_out (int fd, int ms) { fd_set w, x; struct timeval tv = { ms / 1000, (ms % 1000) * 1000 }; SOCKET s = gerbil_fd_socket (fd);
  FD_ZERO (&w); FD_ZERO (&x); FD_SET (s, &w); FD_SET (s, &x); return select (0, NULL, &w, &x, &tv); }
static int wait_in (int fd, int ms) { fd_set w; struct timeval tv = { ms / 1000, (ms % 1000) * 1000 }; SOCKET s = gerbil_fd_socket (fd);
  FD_ZERO (&w); FD_SET (s, &w); return select (0, &w, NULL, NULL, &tv); }
static int so_error (int fd) { int e = -1; socklen_t n = sizeof e; getsockopt (fd, SOL_SOCKET, SO_ERROR, &e, &n); return e; }
static int opt (int fd, int level, int name, int v) { return setsockopt (fd, level, name, &v, sizeof v); }

static int do_accept (int l) { int c; wait_in (l, 2000); { socklen_t n = sizeof b; c = accept (l, &b.sa, &n); } return c; }

static void rebind (int name)
{
  int port = 0, i, l, c, s; char buf[4];
  printf ("-- rebind with %s\n", name == 0 ? "nothing" : name == SO_REUSEADDR ? "SO_REUSEADDR" : "SO_EXCLUSIVEADDRUSE");
  for (i = 0; i < 4; i++)
    {
      l = socket (AF_INET, SOCK_STREAM, 0);
      if (name) opt (l, SOL_SOCKET, name, 1);
      v4 ("127.0.0.1", port);
      printf ("bind %s\n", err (bind (l, &a.sa, LEN)));
      listen (l, 5); port = port_of (l); v4 ("127.0.0.1", port);
      c = socket (AF_INET, SOCK_STREAM, 0); connect (c, &a.sa, LEN); s = do_accept (l);
      send (c, "x", 1, 0); wait_in (s, 1000); recv (s, buf, 4, 0);
      if (i == 0) { gerbil_close_socket (s); Sleep (50); gerbil_close_socket (c); } /* TIME_WAIT at the server */
      if (i == 1) { gerbil_close_socket (c); Sleep (50); gerbil_close_socket (s); }
      gerbil_close_socket (l);
      if (i == 2)
        {
          printf ("with the connection open: ");
          l = socket (AF_INET, SOCK_STREAM, 0); if (name) opt (l, SOL_SOCKET, name, 1);
          v4 ("127.0.0.1", port); printf ("bind %s\n", err (bind (l, &a.sa, LEN))); gerbil_close_socket (l);
          gerbil_close_socket (s); gerbil_close_socket (c);
        }
      if (i == 3) { gerbil_close_socket (s); gerbil_close_socket (c); }
    }
  /* two at once */
  l = socket (AF_INET, SOCK_STREAM, 0); if (name) opt (l, SOL_SOCKET, name, 1);
  v4 ("127.0.0.1", 0); bind (l, &a.sa, LEN); listen (l, 5); port = port_of (l); v4 ("127.0.0.1", port);
  s = socket (AF_INET, SOCK_STREAM, 0); if (name) opt (s, SOL_SOCKET, name, 1);
  printf ("second listener, same option: %s\n", err (bind (s, &a.sa, LEN)));
  c = socket (AF_INET, SOCK_STREAM, 0); opt (c, SOL_SOCKET, SO_REUSEADDR, 1);
  printf ("second listener, SO_REUSEADDR: %s\n", err (bind (c, &a.sa, LEN)));
  gerbil_close_socket (l); gerbil_close_socket (s); gerbil_close_socket (c);
}

#define C(x) printf (#x " %d\n", (int)(x));
int main ()
{
  int l, c, s, r, i; double t; socklen_t n; char buf[64];
  setvbuf (stdout, NULL, _IONBF, 0);
  _set_invalid_parameter_handler (ign);
  printf ("winnt %x\n", _WIN32_WINNT);
  C(IPPROTO_IPV6) C(IPPROTO_IP) C(IPPROTO_TCP) C(IPPROTO_UDP) C(AF_INET6) C(AF_LOCAL) C(EAGAIN) C(EWOULDBLOCK) C(EINPROGRESS) C(TCP_KEEPIDLE) C(TCP_KEEPCNT) C(TCP_KEEPINTVL)
  C(sizeof (struct sockaddr_un)) C(sizeof (struct timeval)) C(sizeof (struct ip_mreq))
  for (i = 100; i < 141; i++) printf ("%d=%s; ", i, strerror (i));
  printf ("\nclosed fd: %s\n", err (listen (77, 1)));

  printf ("-- tcp\n");
  l = socket (AF_INET, SOCK_STREAM, 0); v4 ("127.0.0.1", 0);
  n = sizeof b; printf ("getsockname unbound %s", err (getsockname (l, &b.sa, &n))); printf (" family %d\n", b.sa.sa_family);
  n = sizeof b; printf ("getpeername unconnected %s\n", err (getpeername (l, &b.sa, &n)));
  printf ("bind %s ", err (bind (l, &a.sa, LEN))); printf ("listen %s\n", err (listen (l, 5)));
  n = sizeof b; printf ("accept none %s\n", err (accept (l, &b.sa, &n)));
  v4 ("127.0.0.1", port_of (l));
  c = socket (AF_INET, SOCK_STREAM, 0);
  printf ("connect %s\n", err (connect (c, &a.sa, LEN)));
  printf ("wait %d so_error %d ", wait_out (c, 2000), so_error (c)); n = sizeof b; printf ("peer %s\n", err (getpeername (c, &b.sa, &n)));
  s = do_accept (l); printf ("accept %s\n", err (s));
  printf ("recv none %s; waitall %s\n", err (recv (s, buf, 9, 0)), err (recv (s, buf, 9, MSG_WAITALL)));
  printf ("nodelay %s\n", err (opt (s, IPPROTO_TCP, TCP_NODELAY, 1)));
  printf ("keepidle %s cnt %s intvl %s\n", err (opt (s, IPPROTO_TCP, TCP_KEEPIDLE, 9)), err (opt (s, IPPROTO_TCP, TCP_KEEPCNT, 9)), err (opt (s, IPPROTO_TCP, TCP_KEEPINTVL, 9)));
  printf ("option 0 at SOL_SOCKET: %s\n", err (opt (s, SOL_SOCKET, 0, 9)));
  { struct timeval tv = { 3, 500000 }; printf ("rcvtimeo %s ", err (setsockopt (s, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof tv))); n = sizeof tv; tv.tv_sec = 0; getsockopt (s, SOL_SOCKET, SO_RCVTIMEO, &tv, &n); printf ("%d.%06d\n", (int)tv.tv_sec, (int)tv.tv_usec); }
  send (c, "abc", 3, 0); shutdown (c, SHUT_WR); wait_in (s, 1000);
  printf ("recv %s; ", err (recv (s, buf, 9, 0))); wait_in (s, 1000); printf ("eof %s\n", err (recv (s, buf, 9, 0)));
  printf ("send after shutdown %s\n", err (send (c, "x", 1, 0)));
  shutdown (s, SHUT_RD);
  printf ("close %s %s\n", err (gerbil_close_socket (s)), err (gerbil_close_socket (c)));
  printf ("closed twice %s\n", err (gerbil_close_socket (c)));
  gerbil_close_socket (l);

  for (i = 0; i < 2; i++)
    {
      int before = 0;
      c = socket (AF_INET, SOCK_STREAM, 0); t = now ();
      if (i == 0) r = connect (c, &a.sa, LEN); else r = (connect) (gerbil_fd_socket (c), &a.sa, LEN);
      n = sizeof b; before = getpeername (c, &b.sa, &n);
      printf ("refused%s: connect %d, peer while connecting %s, ", i ? " without the rto" : "", r, err (before));
      r = wait_out (c, 5000);
      printf ("wait %d %.2fs so_error %d %d\n", r, now () - t, so_error (c), so_error (c)); gerbil_close_socket (c);
    }

  printf ("-- ipv6\n");
  l = socket (AF_INET6, SOCK_STREAM, 0); memset (&a, 0, sizeof a); a.in6.sin6_family = AF_INET6;
  printf ("bind :: %s\n", err (bind (l, &a.sa, LEN))); listen (l, 5); v4 ("127.0.0.1", port_of (l));
  c = socket (AF_INET, SOCK_STREAM, 0); connect (c, &a.sa, LEN); s = do_accept (l); printf ("v4 to :: %s\n", err (s));

  rebind (0); rebind (SO_REUSEADDR); rebind (SO_EXCLUSIVEADDRUSE);

  printf ("-- unix\n");
  l = socket (AF_UNIX, SOCK_STREAM, 0); printf ("socket %s; ", err (l)); printf ("dgram %s\n", err (socket (AF_UNIX, SOCK_DGRAM, 0)));
  memset (&a, 0, sizeof a); a.un.sun_family = AF_UNIX; strcpy (a.un.sun_path, "no-dir/x.sock");
  c = socket (AF_UNIX, SOCK_STREAM, 0); r = connect (c, &a.sa, LEN); printf ("connect missing dir %s wsa %d", err (r), WSAGetLastError ()); printf (" wait %d so_error %d\n", wait_out (c, 1000), so_error (c)); gerbil_close_socket (c);
  strcpy (a.un.sun_path, "x.sock");
  c = socket (AF_UNIX, SOCK_STREAM, 0); r = connect (c, &a.sa, LEN); printf ("connect missing file %s wsa %d", err (r), WSAGetLastError ()); printf (" wait %d so_error %d\n", wait_out (c, 1000), so_error (c)); gerbil_close_socket (c);
  printf ("reuse %s\n", err (opt (l, SOL_SOCKET, SO_REUSEADDR, 1)));
  printf ("exclusive %s\n", err (opt (l, SOL_SOCKET, SO_EXCLUSIVEADDRUSE, 1)));
  printf ("bind %s listen", err (bind (l, &a.sa, LEN))); printf (" %s\n", err (listen (l, 5)));
  c = socket (AF_UNIX, SOCK_STREAM, 0); r = connect (c, &a.sa, LEN); printf ("connect %s wait %d\n", err (r), wait_out (c, 1000));
  n = sizeof b; memset (&b, 1, sizeof b); r = getpeername (c, &b.sa, &n); printf ("peer %s len %d family %d path %.20s\n", err (r), (int)n, b.sa.sa_family, b.un.sun_path);
  { DWORD secs = 7; int k = 4; r = (getsockopt) (gerbil_fd_socket (c), SOL_SOCKET, SO_CONNECT_TIME, (char *)&secs, &k); printf ("connect_time %d %d %d\n", r, r ? WSAGetLastError () : 0, (int)secs); }
  s = do_accept (l); printf ("accept %s family %d\n", err (s), b.sa.sa_family);
  { HANDLE h = WSACreateEvent (); r = WSAEventSelect (gerbil_fd_socket (s), h, FD_READ | FD_CLOSE); send (c, "abc", 3, 0);
    printf ("eventselect %d wait %d ", r, (int)WaitForSingleObject (h, 1000)); }
  printf ("recv %s\n", err (recv (s, buf, 9, 0))); shutdown (c, SHUT_WR); wait_in (s, 1000); printf ("eof %s\n", err (recv (s, buf, 9, 0)));
  { struct _stat64 st; printf ("stat %s attr %x\n", err (_stat64 ("x.sock", &st)), (int)GetFileAttributesA ("x.sock")); }
  gerbil_close_socket (s); gerbil_close_socket (c); gerbil_close_socket (l);
  l = socket (AF_UNIX, SOCK_STREAM, 0); printf ("bind again %s ", err (bind (l, &a.sa, LEN))); printf ("remove %s\n", err (remove ("x.sock"))); gerbil_close_socket (l);
  for (i = 106; i <= 108; i++)
    {
      char cwd[200]; int k; GetCurrentDirectoryA (200, cwd); k = strlen (cwd); memset (&a, 0, sizeof a); a.un.sun_family = AF_UNIX;
      memset (a.un.sun_path, 'a', i); memcpy (a.un.sun_path, cwd, k); a.un.sun_path[k] = '\\';
      l = socket (AF_UNIX, SOCK_STREAM, 0); printf ("path of %d: bind %s listen ", i, err (bind (l, &a.sa, LEN))); printf ("%s ", err (listen (l, 1)));
      c = socket (AF_UNIX, SOCK_STREAM, 0); r = connect (c, &a.sa, LEN); printf ("connect %s\n", err (r)); gerbil_close_socket (c); gerbil_close_socket (l);
    }

  printf ("-- udp\n");
  s = socket (AF_INET, SOCK_DGRAM, IPPROTO_UDP); v4 ("127.0.0.1", 0); bind (s, &a.sa, LEN); v4 ("127.0.0.1", port_of (s));
  c = socket (AF_INET, SOCK_DGRAM, IPPROTO_UDP);
  sendto (c, "abcdef", 6, 0, &a.sa, LEN); sendto (c, "abcdef", 6, 0, &a.sa, LEN); sendto (c, "", 0, 0, &a.sa, LEN); wait_in (s, 1000);
  n = sizeof b; printf ("short %s; ", err (recvfrom (s, buf, 3, 0, &b.sa, &n))); n = sizeof b; memset (&b, 0, sizeof b); printf ("count 0 %s", err (recvfrom (s, buf, 0, 0, &b.sa, &n))); printf (" port %d; ", ntohs (b.in.sin_port));
  n = sizeof b; printf ("empty %s; ", err (recvfrom (s, buf, 9, 0, &b.sa, &n))); printf ("none %s\n", err (recvfrom (s, buf, 9, 0, &b.sa, &n)));
  n = sizeof b; printf ("peer unconnected %s ", err (getpeername (c, &b.sa, &n))); printf ("connect %s ", err (connect (c, &a.sa, LEN))); n = sizeof b; printf ("peer %s\n", err (getpeername (c, &b.sa, &n)));
  printf ("ttl %s\n", err (opt (c, IPPROTO_IP, IP_MULTICAST_TTL, 1)));
  gerbil_close_socket (s); send (c, "a", 1, 0); Sleep (100); printf ("to a closed port: recv %s\n", err (recv (c, buf, 9, 0)));

  for (i = 0; i < 4; i++)
    {
      struct ip_mreq m; int rloop = i & 1, sloop = i >> 1;
      s = socket (AF_INET, SOCK_DGRAM, IPPROTO_UDP); opt (s, SOL_SOCKET, SO_REUSEADDR, 1); v4 ("0.0.0.0", 0); bind (s, &a.sa, LEN);
      m.imr_multiaddr.s_addr = inet_addr ("224.0.0.251"); m.imr_interface.s_addr = 0;
      r = setsockopt (s, IPPROTO_IP, IP_ADD_MEMBERSHIP, &m, sizeof m); printf ("join %s ", err (r));
      opt (s, IPPROTO_IP, IP_MULTICAST_LOOP, rloop); c = socket (AF_INET, SOCK_DGRAM, IPPROTO_UDP); opt (c, IPPROTO_IP, IP_MULTICAST_LOOP, sloop); opt (c, IPPROTO_IP, IP_MULTICAST_TTL, 1);
      v4 ("224.0.0.251", port_of (s)); printf ("send %s ", err (sendto (c, "abc", 3, 0, &a.sa, LEN))); r = wait_in (s, 1000);
      printf ("receiver's loop %d, sender's loop %d: %s\n", rloop, sloop, r == 1 ? "arrives" : "doesn't arrive");
    }
  return 0;
}
