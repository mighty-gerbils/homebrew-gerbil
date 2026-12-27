/* The calls of POSIX sockets, on Windows. A module includes this after (C-windows-errors) and
   (C-windows-devices).

   A socket is a file descriptor of the C library here, as for the raw devices of Gambit. The calls
   get the SOCKET from it, and they set errno. A new socket never blocks. */
#ifndef GERBIL_WINSOCK_H
#define GERBIL_WINSOCK_H

#include <winsock2.h>
#include <ws2tcpip.h>
#include <mswsock.h>
#include <mstcpip.h>
#include <afunix.h>
#include <string.h>

/* def-C-const looks for macros, and these are in an enum or have another name */
#ifndef IPPROTO_IP
#define IPPROTO_IP IPPROTO_IP
#endif
#ifndef IPPROTO_IPV6
#define IPPROTO_IPV6 IPPROTO_IPV6
#endif
#ifndef IPPROTO_TCP
#define IPPROTO_TCP IPPROTO_TCP
#endif
#ifndef IPPROTO_UDP
#define IPPROTO_UDP IPPROTO_UDP
#endif
#ifndef AF_LOCAL
#define AF_LOCAL AF_UNIX
#endif
#ifndef SHUT_RD
#define SHUT_RD SD_RECEIVE
#define SHUT_WR SD_SEND
#define SHUT_RDWR SD_BOTH
#endif
#ifndef TCP_KEEPIDLE
#define TCP_KEEPIDLE 3
#endif
#ifndef TCP_KEEPCNT
#define TCP_KEEPCNT 16
#endif
#ifndef TCP_KEEPINTVL
#define TCP_KEEPINTVL 17
#endif
#ifndef SIO_UDP_CONNRESET
#define SIO_UDP_CONNRESET _WSAIOW (IOC_VENDOR, 12)
#endif

/* => r, with errno set if it is an error */
static ___GERBIL_UNUSED int gerbil_wsa_result (int r)
{
  if (r == SOCKET_ERROR)
    errno = gerbil_errno (WSAGetLastError ());
  return r;
}

static ___GERBIL_UNUSED int gerbil_winsock_start (void)
{
  static int started = 0;
  if (!started)
    {
      WSADATA data;
      int err = WSAStartup (MAKEWORD (2, 2), &data);
      if (err != 0)
        {
          errno = gerbil_errno (err);
          return -1;
        }
      started = 1;
    }
  return 0;
}

/* => a file descriptor for a new socket, which doesn't block and isn't inherited */
static ___GERBIL_UNUSED int gerbil_new_socket (SOCKET s)
{
  int fd = gerbil_socket_fd (s);
  if (fd < 0)
    {
      errno = -fd;
      return -1;
    }
  else
    {
      u_long nonblocking = 1;
      ioctlsocket (s, FIONBIO, &nonblocking);
      SetHandleInformation ((HANDLE)s, HANDLE_FLAG_INHERIT, 0);
      return fd;
    }
}

static ___GERBIL_UNUSED int gerbil_socket (int domain, int type, int proto)
{
  SOCKET s;
  if (gerbil_winsock_start () != 0)
    return -1;
  s = WSASocketW (domain, type, proto, NULL, 0,
                  WSA_FLAG_OVERLAPPED | WSA_FLAG_NO_HANDLE_INHERIT);
  if (s != INVALID_SOCKET && domain == AF_INET6)
    {
      /* as on other systems, [::] is for IPv4 too */
      DWORD only = 0;
      setsockopt (s, IPPROTO_IPV6, IPV6_V6ONLY, (char *)&only, sizeof (only));
    }
  if (s != INVALID_SOCKET && type == SOCK_DGRAM)
    {
      /* otherwise a datagram that nobody gets makes the next recvfrom fail */
      BOOL report = FALSE;
      DWORD n;
      WSAIoctl (s, SIO_UDP_CONNRESET, &report, sizeof (report), NULL, 0, &n, NULL, NULL);
    }
  return gerbil_new_socket (s);
}

static ___GERBIL_UNUSED int gerbil_sockaddr_len (struct sockaddr *sa)
{
  switch (sa->sa_family)
    {
    case AF_INET:  return sizeof (struct sockaddr_in);
    case AF_INET6: return sizeof (struct sockaddr_in6);
    default:       return sizeof (struct sockaddr_un);
    }
}

static ___GERBIL_UNUSED int gerbil_accept (int fd, struct sockaddr *sa, socklen_t *len)
{
  return gerbil_new_socket (accept (gerbil_fd_socket (fd), sa, len));
}

static ___GERBIL_UNUSED int gerbil_is_loopback (struct sockaddr *sa)
{
  if (sa->sa_family == AF_INET)
    return (ntohl (((struct sockaddr_in *)sa)->sin_addr.s_addr) >> 24) == 127;
  if (sa->sa_family == AF_INET6)
    return IN6_IS_ADDR_LOOPBACK (&((struct sockaddr_in6 *)sa)->sin6_addr);
  return 0;
}

static ___GERBIL_UNUSED int gerbil_path_exists (const char *path, int size)
{
  WCHAR wide[sizeof (((struct sockaddr_un *)0)->sun_path) + 1];
  int n = MultiByteToWideChar (CP_UTF8, 0, path, strnlen (path, size), wide,
                               sizeof (wide) / sizeof (WCHAR) - 1);
  wide[n] = 0;
  return GetFileAttributesW (wide) != INVALID_FILE_ATTRIBUTES;
}

static ___GERBIL_UNUSED int gerbil_connect (int fd, struct sockaddr *sa, int len)
{
  SOCKET s = gerbil_fd_socket (fd);
  if (gerbil_is_loopback (sa))
    {
      /* Windows tries a refused connection again for 2 seconds. This fails for UDP. */
      TCP_INITIAL_RTO_PARAMETERS rto;
      DWORD n;
      memset (&rto, 0, sizeof (rto));
      rto.Rtt = (USHORT)-2;                  /* TCP_INITIAL_RTO_NO_SYN_RETRANSMISSIONS */
      rto.MaxSynRetransmissions = (UCHAR)-2;
      WSAIoctl (s, SIO_TCP_INITIAL_RTO, &rto, sizeof (rto), NULL, 0, &n, NULL, NULL);
    }
  if (connect (s, sa, len) == 0)
    return 0;
  if (WSAGetLastError () == WSAEWOULDBLOCK)
    {
      errno = EINPROGRESS;
      return -1;
    }
  gerbil_wsa_result (SOCKET_ERROR);
  if (sa->sa_family == AF_UNIX &&
      !gerbil_path_exists (((struct sockaddr_un *)sa)->sun_path,
                           sizeof (((struct sockaddr_un *)sa)->sun_path)))
    errno = ENOENT; /* Winsock says that it is refused, or that the network is down */
  return -1;
}

/* => 0 if it fails */
static ___GERBIL_UNUSED int gerbil_socket_info (SOCKET s, WSAPROTOCOL_INFOW *info)
{
  int len = sizeof (*info);
  return getsockopt (s, SOL_SOCKET, SO_PROTOCOL_INFOW, (char *)info, &len) == 0;
}

/* Winsock reports a datagram that is larger than the buffer as an error, after filling it. */
static ___GERBIL_UNUSED int gerbil_recv_result (int r, int count)
{
  if (r == SOCKET_ERROR && WSAGetLastError () == WSAEMSGSIZE)
    return count;
  return gerbil_wsa_result (r);
}

/* MSG_WAITALL is an error for a non-blocking socket; on other systems it does nothing there. */
#define GERBIL_RECV_FLAGS(flags) ((flags) & ~MSG_WAITALL)

static ___GERBIL_UNUSED int gerbil_recv (int fd, void *buf, int count, int flags)
{
  return gerbil_recv_result (recv (gerbil_fd_socket (fd), (char *)buf, count,
                                   GERBIL_RECV_FLAGS (flags)),
                             count);
}

static ___GERBIL_UNUSED int gerbil_recvfrom (int fd, void *buf, int count, int flags,
                                          struct sockaddr *sa, socklen_t *len)
{
  return gerbil_recv_result (recvfrom (gerbil_fd_socket (fd), (char *)buf, count,
                                       GERBIL_RECV_FLAGS (flags), sa, len),
                             count);
}

static ___GERBIL_UNUSED int gerbil_getpeername (int fd, struct sockaddr *sa, socklen_t *len)
{
  SOCKET s = gerbil_fd_socket (fd);
  WSAPROTOCOL_INFOW info;
  int r = gerbil_wsa_result (getpeername (s, sa, len));
  if (r == 0 && gerbil_socket_info (s, &info) && info.iSocketType == SOCK_STREAM)
    {
      /* it also succeeds while the connection is being made */
      DWORD secs;
      int n = sizeof (secs);
      if (getsockopt (s, SOL_SOCKET, SO_CONNECT_TIME, (char *)&secs, &n) == 0 && secs == 0xffffffff)
        {
          errno = ENOTCONN;
          return -1;
        }
    }
  return r;
}

static ___GERBIL_UNUSED int gerbil_getsockname (int fd, struct sockaddr *sa, socklen_t *len)
{
  SOCKET s = gerbil_fd_socket (fd);
  if (getsockname (s, sa, len) == 0)
    return 0;
  if (WSAGetLastError () == WSAEINVAL)
    {
      /* not bound yet: the null address, as on other systems */
      WSAPROTOCOL_INFOW info;
      if (gerbil_socket_info (s, &info))
        {
          memset (sa, 0, *len);
          sa->sa_family = (ADDRESS_FAMILY)info.iAddressFamily;
          return 0;
        }
    }
  return gerbil_wsa_result (SOCKET_ERROR);
}

/* The options that Windows doesn't have are 0. */
static ___GERBIL_UNUSED int gerbil_getsockopt (int fd, int level, int name, void *value, socklen_t *len)
{
  SOCKET s = gerbil_fd_socket (fd);
  if (name == 0)
    {
      errno = ENOPROTOOPT;
      return -1;
    }
  if (level == SOL_SOCKET && (name == SO_RCVTIMEO || name == SO_SNDTIMEO))
    {
      DWORD ms = 0;
      int n = sizeof (ms);
      if (getsockopt (s, level, name, (char *)&ms, &n) != 0)
        return gerbil_wsa_result (SOCKET_ERROR);
      ((struct timeval *)value)->tv_sec = ms / 1000;
      ((struct timeval *)value)->tv_usec = (ms % 1000) * 1000;
      return 0;
    }
  memset (value, 0, *len); /* some options are only one byte */
  if (getsockopt (s, level, name, (char *)value, len) != 0)
    return gerbil_wsa_result (SOCKET_ERROR);
  if (level == SOL_SOCKET && name == SO_ERROR && *(int *)value != 0)
    *(int *)value = gerbil_errno (*(int *)value);
  return 0;
}

static ___GERBIL_UNUSED int gerbil_setsockopt (int fd, int level, int name, void *value, socklen_t len)
{
  SOCKET s = gerbil_fd_socket (fd);
  if (name == 0)
    {
      errno = ENOPROTOOPT;
      return -1;
    }
  if (level == SOL_SOCKET && (name == SO_RCVTIMEO || name == SO_SNDTIMEO))
    {
      struct timeval *tv = (struct timeval *)value;
      DWORD ms = tv->tv_sec * 1000 + (tv->tv_usec + 999) / 1000;
      return gerbil_wsa_result (setsockopt (s, level, name, (char *)&ms, sizeof (ms)));
    }
  if (level == SOL_SOCKET && (name == SO_REUSEADDR || name == SO_EXCLUSIVEADDRUSE))
    {
      /* As on other systems, this does nothing for a local socket. Winsock accepts SO_REUSEADDR
         there, but then bind fails. */
      WSAPROTOCOL_INFOW info;
      if (gerbil_socket_info (s, &info) && info.iAddressFamily == AF_UNIX)
        return 0;
    }
  if (level == IPPROTO_IP && name == IP_MULTICAST_IF && len == sizeof (struct ip_mreq))
    return gerbil_wsa_result (setsockopt (s, level, name,
                                          (char *)&((struct ip_mreq *)value)->imr_interface,
                                          sizeof (struct in_addr)));
  return gerbil_wsa_result (setsockopt (s, level, name, (char *)value, len));
}

/* From here on, the names of POSIX are the functions above. */
#define socket(domain, type, proto) gerbil_socket (domain, type, proto)
#define shutdown(fd, how) gerbil_wsa_result (shutdown (gerbil_fd_socket (fd), how))
#define bind(fd, sa, len) gerbil_wsa_result (bind (gerbil_fd_socket (fd), sa, len))
#define listen(fd, backlog) gerbil_wsa_result (listen (gerbil_fd_socket (fd), backlog))
#define accept(fd, sa, len) gerbil_accept (fd, sa, len)
#define connect(fd, sa, len) gerbil_connect (fd, sa, len)
#define send(fd, buf, count, flags) \
  gerbil_wsa_result (send (gerbil_fd_socket (fd), (char *)(buf), count, flags))
#define sendto(fd, buf, count, flags, sa, len) \
  gerbil_wsa_result (sendto (gerbil_fd_socket (fd), (char *)(buf), count, flags, sa, len))
#define recv(fd, buf, count, flags) gerbil_recv (fd, buf, count, flags)
#define recvfrom(fd, buf, count, flags, sa, len) gerbil_recvfrom (fd, buf, count, flags, sa, len)
#define getpeername(fd, sa, len) gerbil_getpeername (fd, sa, len)
#define getsockname(fd, sa, len) gerbil_getsockname (fd, sa, len)
#define getsockopt(fd, level, name, value, len) gerbil_getsockopt (fd, level, name, value, len)
#define setsockopt(fd, level, name, value, len) gerbil_setsockopt (fd, level, name, value, len)

#endif
