#include <io.h>
#include <process.h>
static void ignore_invalid (const wchar_t *a, const wchar_t *b, const wchar_t *c, unsigned int d, uintptr_t e) { }
static int fd_status (int fd)
{
  _invalid_parameter_handler old = _set_invalid_parameter_handler (ignore_invalid);
  int r = _get_osfhandle (fd) == -1 ? -1 : 0;
  _set_invalid_parameter_handler (old);
  return r;
}
#define F_GETFD 0
#define fcntl(fd, op) fd_status (fd)
#define pipe(fds) _pipe (fds, 65536, _O_BINARY)
#define dup2(from, to) (_dup2 (from, to) == 0 ? (to) : -1)
