static HANDLE gerbil_console_events;
static volatile LONG gerbil_console_signals; /* a bit for each signal with a handler */

static BOOL WINAPI gerbil_console_handler (DWORD event)
{
  unsigned char signo;
  DWORD n;
  switch (event)
    {
    case CTRL_C_EVENT:        signo = SIGINT; break;
    case CTRL_BREAK_EVENT:    signo = SIGBREAK; break;
    case CTRL_CLOSE_EVENT:    signo = 1; break;
    case CTRL_LOGOFF_EVENT:
    case CTRL_SHUTDOWN_EVENT: signo = SIGTERM; break;
    default:                  return FALSE;
    }
  if (!(gerbil_console_signals & (1L << signo)))
    return FALSE; /* for the handler before this one */
  WriteFile (gerbil_console_events, &signo, 1, &n, NULL);
  /* Windows ends the program when this returns, and in some seconds in any case. */
  if (event != CTRL_C_EVENT && event != CTRL_BREAK_EVENT)
    Sleep (INFINITE);
  return TRUE;
}

/* The result is the file descriptor to read from, or a negative errno. */
static int gerbil_open_console_events (void)
{
  HANDLE r;
  int fd;
  if (!CreatePipe (&r, &gerbil_console_events, NULL, 0))
    return -gerbil_errno (GetLastError ());
  fd = _open_osfhandle ((intptr_t)r, _O_BINARY | _O_NOINHERIT);
  if (fd < 0)
    {
      fd = -errno;
      CloseHandle (r);
      CloseHandle (gerbil_console_events);
    }
  return fd;
}

static void gerbil_handle_console_signal (int signo, int handled)
{
  if (handled)
    {
      /* The last function added is called first: Gambit adds its own when it opens the console. */
      InterlockedOr (&gerbil_console_signals, 1L << signo);
      SetConsoleCtrlHandler (gerbil_console_handler, FALSE);
      SetConsoleCtrlHandler (gerbil_console_handler, TRUE);
    }
  else
    InterlockedAnd (&gerbil_console_signals, ~(1L << signo));
}
