/* The C code of os/process-windows, os/signal and os/signal-handler, without Gerbil. */
#include <stdio.h>
#include <signal.h>
#define ___SCMOBJ long long
#define ___FIX(x) (x)
#define ___NO_ERR 0
#include "error.h"
#include "process-windows.h"
#include "signal.h.inc"
#include "signal-handler.h"
#include "pty-native.h"
static int failed;
#define check(a, b) do { long long _a = (a), _b = (b); if (_a != _b) { failed++; printf ("FAILED line %d: %s = %lld, not %lld\n", __LINE__, #a, _a, _b); } } while (0)
static int rd (int fd, char *buf, int size)
{
  HANDLE h = (HANDLE)_get_osfhandle (fd); int n = 0; DWORD k, t = GetTickCount ();
  while (n < size - 1 && GetTickCount () - t < 15000)
    if (ReadFile (h, buf + n, size - 1 - n, &k, NULL)) n += k;
    else if (GetLastError () == ERROR_NO_DATA) Sleep (5);
    else break;
  buf[n] = 0; return n;
}
static void run (const char *program, char **argv, int terminal, int monitored, int signo, int kind, int code, const char *output)
{
  struct process_fds f; gerbil_process *p = gerbil_make_process (); static char out[100000]; int event[2] = {0, 0};
  char *env[] = {"A=1", NULL};
  check (gerbil_prepare_process (&f, 0, terminal, 0, 1, 24, 80), 0);
  check (gerbil_spawn (p, &f, program, argv, env, "C:/", terminal, monitored), 0);
  gerbil_close_child_fds (&f);
  if (signo) { Sleep (300); check (gerbil_process_signal (p, signo, 1), 0); }
  if (!terminal) _close (f.fd[2]);
  rd (f.fd[3], out, sizeof out);
  rd (f.fd[1], (char*)event, sizeof event + 1);
  check (event[0], kind); check (event[1], code);
  if (output && (terminal ? !strstr (out, output) : strcmp (out, output))) { failed++; printf ("FAILED: got <%s>, not <%s>\n", out, output); }
  if (terminal) _close (f.fd[2]); else _close (f.fd[4]);
  _close (f.fd[1]); _close (f.fd[3]);
  gerbil_process_release (p);
}
int main (int argc, char **argv)
{
  char *cmd = "C:/Windows/System32/cmd.exe";
  if (argc > 2 && !strcmp (argv[1], "wide"))
    {
      char line[200];
      WideCharToMultiByte (CP_UTF8, 0, GetCommandLineW (), -1, line, sizeof line, NULL, NULL);
      fputs (line, stdout);
      return 3;
    }
  if (argc > 1) { for (int i = 1; i < argc; i++) printf ("<%s>", argv[i]); return 3; }
  setvbuf (stdout, NULL, _IONBF, 0);
  run (argv[0], (char*[]){"x", "wide", "\u03bb \u65e5\u672c \U0001F600", NULL}, 0, 0, 0, 7, 3, "\"x\" wide \"\u03bb \u65e5\u672c \U0001F600\"");
  run (argv[0], (char*[]){"x", "a b", "", "a\"b", "a\\\"b", "c\\", "c d\\", "*", "%PATH%", NULL}, 0, 0, 0, 7, 3, "<a b><><a\"b><a\\\"b><c\\><c d\\><*><%PATH%>");
  run (cmd, (char*[]){"cmd", "/c", "exit", "-5", NULL}, 0, 0, 0, 7, -5, "");
  run (cmd, (char*[]){"cmd", "/c", "echo", "hi", NULL}, 0, 1, 0, 7, 0, "hi\r\n");
  run (cmd, (char*[]){"cmd", "/c", "C:\\Windows\\System32\\ping.exe -n 30 127.0.0.1 >nul", NULL}, 0, 0, SIGTERM, 2, -15, NULL);
  run (cmd, (char*[]){"cmd", "/c", "C:\\Windows\\System32\\ping.exe -n 30 127.0.0.1 >nul", NULL}, 0, 1, 9, 2, -9, NULL);
  run (cmd, (char*[]){"cmd", "/c", "echo", "terminal", NULL}, 1, 1, 0, 7, 0, "terminal");
  printf ("Ctrl-Break: console %d\n", GetConsoleCP ());
  if (GetConsoleCP ()) run ("C:/Windows/System32/ping.exe", (char*[]){"ping", "-n", "10", "127.0.0.1", NULL}, 0, 1, SIGBREAK, 7, 0, NULL);
  check (gerbil_kill (GetCurrentProcessId (), 0), 0);
  check (gerbil_kill (99999999, 0), -1); check (errno, ESRCH);
  gerbil_open_console_events (); gerbil_handle_console_signal (SIGINT, 1);
  if (!failed) printf ("all ok\n");
  return failed != 0;
}
