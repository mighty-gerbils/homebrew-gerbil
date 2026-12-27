#define SIGHUP    1
#define SIGQUIT   3
#define SIGTRAP   5
#define SIGKILL   9
#define SIGBUS    10
#define SIGSYS    12
#define SIGPIPE   13
#define SIGALRM   14
#define SIGURG    16
#define SIGSTOP   17
#define SIGTSTP   18
#define SIGCONT   19
#define SIGCHLD   20
#define SIGTTIN   21
#define SIGTTOU   22
#define SIGIO     23
#define SIGXCPU   24
#define SIGXFSZ   25
#define SIGVTALRM 26
#define SIGPROF   27
#define SIGWINCH  28
#define SIGUSR1   30
#define SIGUSR2   31
#define SIG_BLOCK   0
#define SIG_UNBLOCK 1
#define SIG_SETMASK 2

static ___GERBIL_UNUSED int gerbil_kill (int pid, int signo)
{
  int result = 0;
  HANDLE process;
  if (pid <= 0) { errno = ENOSYS; return -1; } /* no process groups */
  process = OpenProcess (SYNCHRONIZE | PROCESS_QUERY_LIMITED_INFORMATION
                         | (signo == SIGTERM || signo == SIGKILL ? PROCESS_TERMINATE : 0),
                         FALSE, pid);
  if (!process)
    {
      DWORD code = GetLastError ();
      errno = code == ERROR_INVALID_PARAMETER ? ESRCH
              : code == ERROR_ACCESS_DENIED ? EPERM : gerbil_errno (code);
      return -1;
    }
  if (WaitForSingleObject (process, 0) == WAIT_OBJECT_0)
    { errno = ESRCH; result = -1; }
  else
    switch (signo)
      {
      case 0:
        break;
      case SIGTERM:
      case SIGKILL:
        if (!TerminateProcess (process, 128 + signo))
          {
            /* access denied: it is ending already */
            errno = GetLastError () == ERROR_ACCESS_DENIED ? ESRCH : gerbil_errno (GetLastError ());
            result = -1;
          }
        break;
      case SIGINT:
      case SIGBREAK:
        if (!GenerateConsoleCtrlEvent (CTRL_BREAK_EVENT, pid))
          { errno = gerbil_errno (GetLastError ()); result = -1; }
        break;
      default:
        errno = EINVAL;
        result = -1;
      }
  CloseHandle (process);
  return result;
}
#ifndef kill /* ./signal-test-support has its own */
#define kill gerbil_kill
#endif

typedef unsigned long long gerbil_sigset;
#define sigset_t gerbil_sigset
static ___GERBIL_UNUSED int gerbil_sigbit (sigset_t *set, int signo, int op)
{
  sigset_t bit;
  if (signo < 1 || signo > 63) { errno = EINVAL; return -1; }
  bit = 1ULL << signo;
  if (op == 2) return (*set & bit) != 0;
  *set = op ? *set | bit : *set & ~bit;
  return 0;
}
#define sigemptyset(set) (*(set) = 0, 0)
#define sigfillset(set) (*(set) = ~0ULL, 0)
#define sigaddset(set, signo) gerbil_sigbit (set, signo, 1)
#define sigdelset(set, signo) gerbil_sigbit (set, signo, 0)
#define sigismember(set, signo) gerbil_sigbit (set, signo, 2)
#define sigprocmask(how, set, old) (errno = ENOSYS, -1)
