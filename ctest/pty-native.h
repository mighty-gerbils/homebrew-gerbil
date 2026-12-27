/* Copyright Gerbil contributors. Shared POSIX terminal primitives. */
#ifndef GERBIL_PTY_NATIVE_H
#define GERBIL_PTY_NATIVE_H
#ifdef _WIN32
/* The includer has (C-windows-errors) first. The console of a process has a size and modes,
   but no file descriptors for its other side: see process-windows.h for a child in one. */
#include <io.h>
struct pty_fds { int master, slave; };
struct terminal_state { DWORD mode; };
struct winsize { unsigned short ws_row, ws_col; };
static int gerbil_open_pty(struct pty_fds *p, int rows, int columns) {
  p->master = p->slave = -1;
  return -ENOSYS;
}
static int gerbil_terminal_size(int fd, struct winsize *size) {
  CONSOLE_SCREEN_BUFFER_INFO info;
  HANDLE screen, h = (HANDLE)_get_osfhandle(fd);
  DWORD mode;
  if (!GetConsoleMode(h, &mode)) return -ENOTTY;
  if (!GetConsoleScreenBufferInfo(h, &info)) { /* fd is for the input */
    screen = CreateFileW(L"CONOUT$", GENERIC_READ | GENERIC_WRITE,
                         FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    if (screen == INVALID_HANDLE_VALUE) return -gerbil_errno(GetLastError());
    int done = GetConsoleScreenBufferInfo(screen, &info);
    int error = done ? 0 : gerbil_errno(GetLastError());
    CloseHandle(screen);
    if (error) return -error;
  }
  size->ws_row = info.srWindow.Bottom - info.srWindow.Top + 1;
  size->ws_col = info.srWindow.Right - info.srWindow.Left + 1;
  return 0;
}
static int gerbil_terminal_resize(int fd, int rows, int columns) {
  return -ENOSYS; /* the window belongs to the user */
}
static int gerbil_terminal_save(int fd, struct terminal_state *saved) {
  return GetConsoleMode((HANDLE)_get_osfhandle(fd), &saved->mode) ? 0 : -ENOTTY;
}
static int gerbil_terminal_restore(int fd, struct terminal_state *saved) {
  return ___TRAP_WIN32(SetConsoleMode((HANDLE)_get_osfhandle(fd), saved->mode));
}
static int gerbil_terminal_raw(int fd, struct terminal_state *saved) {
  HANDLE h = (HANDLE)_get_osfhandle(fd);
  CONSOLE_SCREEN_BUFFER_INFO info;
  DWORD mode = saved->mode;
  if (GetConsoleScreenBufferInfo(h, &info))
    mode |= ENABLE_PROCESSED_OUTPUT | 0x4 /* ENABLE_VIRTUAL_TERMINAL_PROCESSING */
            | 0x8 /* DISABLE_NEWLINE_AUTO_RETURN */;
  else
    mode = (mode & ~(ENABLE_ECHO_INPUT | ENABLE_LINE_INPUT | ENABLE_PROCESSED_INPUT))
           | 0x200 /* ENABLE_VIRTUAL_TERMINAL_INPUT */;
  return ___TRAP_WIN32(SetConsoleMode(h, mode));
}
#else
#include <sys/types.h>
#include <sys/ioctl.h>
#include <termios.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#if defined(__APPLE__)
#include <util.h>
#elif defined(__FreeBSD__) || defined(__DragonFly__)
#include <libutil.h>
#elif defined(__OpenBSD__) || defined(__NetBSD__)
#include <util.h>
#else
#include <pty.h>
#endif
struct pty_fds { int master, slave; };
struct terminal_state { struct termios attributes; };
static int gerbil_open_pty(struct pty_fds *p, int rows, int columns) {
  struct winsize size = {0};
  size.ws_row = rows; size.ws_col = columns;
  p->master = p->slave = -1;
  if (openpty(&p->master, &p->slave, NULL, NULL, &size) < 0) return -errno;
  if (fcntl(p->master, F_SETFD, FD_CLOEXEC) < 0 ||
      fcntl(p->slave, F_SETFD, FD_CLOEXEC) < 0) {
    int error = errno;
    close(p->master); close(p->slave); p->master = p->slave = -1;
    return -error;
  }
  return 0;
}
static int gerbil_terminal_size(int fd, struct winsize *size) {
  return ioctl(fd, TIOCGWINSZ, size) < 0 ? -errno : 0;
}
static int gerbil_terminal_resize(int fd, int rows, int columns) {
  struct winsize size = {0};
  size.ws_row = rows; size.ws_col = columns;
  return ioctl(fd, TIOCSWINSZ, &size) < 0 ? -errno : 0;
}
static int gerbil_terminal_save(int fd, struct terminal_state *saved) {
  return tcgetattr(fd, &saved->attributes) < 0 ? -errno : 0;
}
static int gerbil_terminal_restore(int fd, struct terminal_state *saved) {
  return tcsetattr(fd, TCSANOW, &saved->attributes) < 0 ? -errno : 0;
}
static int gerbil_terminal_raw(int fd, struct terminal_state *saved) {
  struct termios raw = saved->attributes;
  cfmakeraw(&raw);
  return tcsetattr(fd, TCSANOW, &raw) < 0 ? -errno : 0;
}
#endif
#endif
