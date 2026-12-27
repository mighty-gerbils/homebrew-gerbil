/* Copyright Gerbil contributors. Pipes and native process launch on Windows.
   The module that includes this has (C-windows-errors) first. */
#include <io.h>
#include <fcntl.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <wchar.h>

#ifndef EXTENDED_STARTUPINFO_PRESENT
#define EXTENDED_STARTUPINFO_PRESENT 0x00080000
#endif
/* ProcThreadAttributeValue (ProcThreadAttribute..., FALSE, TRUE, FALSE) */
#define GERBIL_ATTRIBUTE_HANDLE_LIST   0x00020002
#define GERBIL_ATTRIBUTE_JOB_LIST      0x0002000D
#define GERBIL_ATTRIBUTE_PSEUDOCONSOLE 0x00020016
#define GERBIL_CONTROL_C_EXIT 0xC000013A
#define GERBIL_UNSAFE_BATCH_ARGUMENT (-10000)

struct process_fds { int fd[5], child[5], rows, columns; };

static int gerbil_spawn_errno (DWORD code)
{
  switch (code)
    {
    case ERROR_BAD_EXE_FORMAT:
    case ERROR_INVALID_EXE_SIGNATURE:
    case ERROR_EXE_MACHINE_TYPE_MISMATCH: return ENOEXEC;
    case 740 /* ERROR_ELEVATION_REQUIRED */: return EACCES;
    case ERROR_FILENAME_EXCED_RANGE: return E2BIG; /* the command line */
    default: return gerbil_errno (code);
    }
}

/* fd[0] is for reading and fd[1] for writing; a child doesn't inherit them. */
static int gerbil_process_pipe (int fd[2])
{
  HANDLE r, w;
  if (!CreatePipe (&r, &w, NULL, 65536))
    return -gerbil_errno (GetLastError ());
  fd[0] = _open_osfhandle ((intptr_t)r, _O_BINARY | _O_NOINHERIT);
  if (fd[0] < 0)
    {
      int error = errno;
      CloseHandle (r); CloseHandle (w);
      return -error;
    }
  fd[1] = _open_osfhandle ((intptr_t)w, _O_BINARY | _O_NOINHERIT);
  if (fd[1] < 0)
    {
      int error = errno;
      _close (fd[0]); CloseHandle (w);
      fd[0] = -1;
      return -error;
    }
  return 0;
}

/* The command of the owner, for the monitor of other systems, isn't used here. */
static int gerbil_prepare_process (struct process_fds *result, int monitored, int terminal,
                                   int merged, int pipe_stdin, int rows, int columns)
{
  int channels[5][2], error = 0;
  (void)monitored;
  for (int i = 0; i < 5; ++i)
    result->fd[i] = result->child[i] = channels[i][0] = channels[i][1] = -1;
  result->rows = rows;
  result->columns = columns;
  if (!terminal && !pipe_stdin)
    {
      HANDLE h = (HANDLE)_get_osfhandle (0), copy;
      if (h == INVALID_HANDLE_VALUE || h == (HANDLE)(intptr_t)-2)
        return -EBADF;
      if (!DuplicateHandle (GetCurrentProcess (), h, GetCurrentProcess (), &copy,
                            0, FALSE, DUPLICATE_SAME_ACCESS))
        return -gerbil_errno (GetLastError ());
      channels[2][0] = _open_osfhandle ((intptr_t)copy, _O_BINARY | _O_NOINHERIT);
      if (channels[2][0] < 0)
        {
          error = -errno;
          CloseHandle (copy);
          return error;
        }
    }
  /* 1: events; 2: stdin; 3: stdout; 4: stderr. */
  for (int i = 1; i < (terminal || merged ? 4 : 5) && !error; ++i)
    if (i != 2 || terminal || pipe_stdin)
      error = gerbil_process_pipe (channels[i]);
  if (!error)
    {
      int parent[5] = {-1, channels[1][0], channels[2][1], channels[3][0], channels[4][0]};
      int child[5] = {channels[2][0], channels[3][1], channels[4][1], -1, channels[1][1]};
      DWORD mode = PIPE_READMODE_BYTE | PIPE_NOWAIT; /* only for the end of the parent */
      for (int i = 1; i < 5 && !error; ++i)
        if (parent[i] >= 0
            && !SetNamedPipeHandleState ((HANDLE)_get_osfhandle (parent[i]), &mode, NULL, NULL))
          error = -gerbil_errno (GetLastError ());
      if (!error)
        {
          memcpy (result->fd, parent, sizeof parent);
          memcpy (result->child, child, sizeof child);
          return 0;
        }
    }
  for (int i = 0; i < 5; ++i)
    for (int j = 0; j < 2; ++j)
      if (channels[i][j] >= 0) _close (channels[i][j]);
  return error;
}

static void gerbil_close_child_fds (struct process_fds *fds)
{
  for (int i = 0; i < 5; ++i)
    if (fds->child[i] >= 0) { _close (fds->child[i]); fds->child[i] = -1; }
}

/* A string that grows; after an error it takes no more. */
struct gerbil_wide_buffer { WCHAR *s; size_t length, size; int error; };

static void gerbil_put (struct gerbil_wide_buffer *b, WCHAR c)
{
  if (b->error) return;
  if (b->length == b->size)
    {
      size_t size = b->size ? 2 * b->size : 256;
      WCHAR *s = realloc (b->s, size * sizeof *s);
      if (!s) { b->error = ENOMEM; return; }
      b->s = s;
      b->size = size;
    }
  b->s[b->length++] = c;
}

static void gerbil_put_string (struct gerbil_wide_buffer *b, const WCHAR *s)
{
  while (*s) gerbil_put (b, *s++);
}

static WCHAR *gerbil_wide (const char *s, int *error)
{
  int n = MultiByteToWideChar (CP_UTF8, MB_ERR_INVALID_CHARS, s, -1, NULL, 0);
  WCHAR *w;
  if (n == 0) { *error = gerbil_errno (GetLastError ()); return NULL; }
  w = malloc (n * sizeof *w);
  if (!w) { *error = ENOMEM; return NULL; }
  MultiByteToWideChar (CP_UTF8, MB_ERR_INVALID_CHARS, s, -1, w, n);
  return w;
}

/* An argument, as the C runtime and CommandLineToArgvW read it: a backslash is only special
   before a quote. More is quoted than needed for them, as some programs have other rules:
   those of Cygwin expand * and ? outside quotes, for example. */
static void gerbil_put_argument (struct gerbil_wide_buffer *b, const WCHAR *arg, int always)
{
  size_t backslashes = 0;
  int quote = always || !*arg;
  for (const WCHAR *p = arg; *p && !quote; ++p)
    quote = !((*p >= 'a' && *p <= 'z') || (*p >= 'A' && *p <= 'Z') || (*p >= '0' && *p <= '9')
              || wcschr (L"-_./\\:=,+@", *p));
  if (!quote) { gerbil_put_string (b, arg); return; }
  gerbil_put (b, '"');
  for (; *arg; ++arg)
    {
      if (*arg == '\\') ++backslashes;
      else
        {
          if (*arg == '"')
            for (size_t i = 0; i <= backslashes; ++i) gerbil_put (b, '\\');
          backslashes = 0;
        }
      gerbil_put (b, *arg);
    }
  while (backslashes--) gerbil_put (b, '\\');
  gerbil_put (b, '"');
}

/* cmd.exe reads the command line of a batch file once more, and has no safe way to write
   some characters (CVE-2024-24576). */
static int gerbil_safe_for_batch (const WCHAR *s)
{
  for (; *s; ++s)
    if (*s == '"' || *s == '%' || *s == '\r' || *s == '\n') return 0;
  return 1;
}

static int gerbil_batch_file (const WCHAR *path)
{
  size_t n = wcslen (path);
  return n > 4 && (_wcsicmp (path + n - 4, L".bat") == 0 || _wcsicmp (path + n - 4, L".cmd") == 0);
}

static int gerbil_is_file (const WCHAR *path)
{
  DWORD attributes = GetFileAttributesW (path);
  return attributes != INVALID_FILE_ATTRIBUTES && !(attributes & FILE_ATTRIBUTE_DIRECTORY);
}

/* The full name of the program: without the dots and spaces at the end that Windows ignores,
   and with .exe if only that file is there. */
static WCHAR *gerbil_program_path (const char *path, int *error)
{
  WCHAR *result = NULL, *wide = gerbil_wide (path, error);
  DWORD n, attributes;
  if (!wide) return NULL;
  n = GetFullPathNameW (wide, 0, NULL, NULL);
  if (n && (result = malloc ((n + 5) * sizeof *result)))
    n = GetFullPathNameW (wide, n, result, NULL);
  free (wide);
  if (!n || !result)
    {
      *error = n ? ENOMEM : gerbil_errno (GetLastError ());
      free (result);
      return NULL;
    }
  if (gerbil_is_file (result)) return result;
  attributes = GetFileAttributesW (result);
  *error = attributes == INVALID_FILE_ATTRIBUTES ? gerbil_errno (GetLastError ()) : EACCES;
  wcscat (result, L".exe");
  if (gerbil_is_file (result)) return result;
  free (result);
  return NULL;
}

/* The command line. For a batch file, *program becomes cmd.exe. */
static WCHAR *gerbil_command_line (WCHAR **program, char **argv, int *error)
{
  struct gerbil_wide_buffer b = {NULL, 0, 0, 0};
  int batch = gerbil_batch_file (*program);
  if (batch)
    {
      WCHAR *cmd = malloc ((MAX_PATH + 9) * sizeof *cmd);
      UINT n = cmd ? GetSystemDirectoryW (cmd, MAX_PATH) : 0;
      if (!gerbil_safe_for_batch (*program))
        { free (cmd); *error = -GERBIL_UNSAFE_BATCH_ARGUMENT; return NULL; }
      if (n == 0 || n > MAX_PATH) { free (cmd); *error = cmd ? ENOENT : ENOMEM; return NULL; }
      wcscat (cmd, L"\\cmd.exe");
      gerbil_put_string (&b, L"cmd.exe /d /e:ON /v:OFF /s /c \"");
      gerbil_put_argument (&b, *program, 1);
      free (*program);
      *program = cmd;
    }
  for (int i = batch; argv[i]; ++i)
    {
      int bad;
      WCHAR *arg = gerbil_wide (argv[i], error);
      if (!arg) { free (b.s); return NULL; }
      /* The name of the program ends at the next quote, whatever is before it. */
      bad = batch ? !gerbil_safe_for_batch (arg) : i == 0 && wcschr (arg, '"') != NULL;
      if (bad)
        {
          *error = batch ? -GERBIL_UNSAFE_BATCH_ARGUMENT : EINVAL;
          free (arg); free (b.s);
          return NULL;
        }
      if (i) gerbil_put (&b, ' ');
      if (i || batch) gerbil_put_argument (&b, arg, batch);
      else { gerbil_put (&b, '"'); gerbil_put_string (&b, arg); gerbil_put (&b, '"'); }
      free (arg);
    }
  if (batch) gerbil_put (&b, '"');
  gerbil_put (&b, 0);
  if (b.error) { *error = b.error; free (b.s); return NULL; }
  return b.s;
}

static size_t gerbil_name_length (const WCHAR *entry)
{
  const WCHAR *end = *entry ? wcschr (entry + 1, '=') : NULL; /* =C: is a name too */
  return end ? (size_t)(end - entry) : wcslen (entry);
}

static int gerbil_compare_entries (const void *a, const void *b)
{
  const WCHAR *x = *(WCHAR* const*)a, *y = *(WCHAR* const*)b;
  return CompareStringOrdinal (x, (int)gerbil_name_length (x), y, (int)gerbil_name_length (y), TRUE)
         - CSTR_EQUAL;
}

/* The environment, in the order Windows wants. Many programs, and the random numbers and
   sockets of Windows, don't work without SystemRoot, so it is there in any case. */
static WCHAR *gerbil_environment (char **env, int *error)
{
  struct gerbil_wide_buffer b = {NULL, 0, 0, 0};
  size_t count = 0, n = 0;
  int root = 0;
  WCHAR **entries, value[MAX_PATH + 12] = L"SystemRoot=";
  while (env[count]) ++count;
  entries = calloc (count + 1, sizeof *entries);
  if (!entries) { *error = ENOMEM; return NULL; }
  for (; n < count; ++n)
    {
      entries[n] = gerbil_wide (env[n], error);
      if (!entries[n]) goto done;
      if (_wcsnicmp (entries[n], L"SystemRoot=", 11) == 0) root = 1;
    }
  if (!root)
    {
      DWORD length = GetEnvironmentVariableW (L"SystemRoot", value + 11, MAX_PATH);
      if (length > 0 && length < MAX_PATH)
        {
          entries[n] = _wcsdup (value);
          if (!entries[n]) { *error = ENOMEM; goto done; }
          ++n;
        }
    }
  qsort (entries, n, sizeof *entries, gerbil_compare_entries);
  for (size_t i = 0; i < n; ++i)
    if (*entries[i])
      {
        gerbil_put_string (&b, entries[i]);
        gerbil_put (&b, 0);
      }
  if (b.length == 0) gerbil_put (&b, 0);
  gerbil_put (&b, 0);
  if (b.error) { *error = b.error; free (b.s); b.s = NULL; }
done:
  while (n > 0) free (entries[--n]);
  free (entries);
  return b.s;
}

/* Pseudoconsoles are there since Windows 10 1809. */
typedef HRESULT (WINAPI *gerbil_create_console_fn) (COORD, HANDLE, HANDLE, DWORD, void **);
typedef HRESULT (WINAPI *gerbil_resize_console_fn) (void *, COORD);
typedef void (WINAPI *gerbil_close_console_fn) (void *);

static void *gerbil_kernel_function (const char *name)
{
  return (void*)GetProcAddress (GetModuleHandleW (L"kernel32.dll"), name);
}

/* A child. The owner has one reference, and the wait for its end has another. */
typedef struct gerbil_process
{
  CRITICAL_SECTION lock;
  int refs;
  HANDLE process, job, wait, events;
  void *console;
  DWORD pid;
  int signo;  /* what ended it, when this program did */
} gerbil_process;

static gerbil_process *gerbil_make_process (void)
{
  gerbil_process *p = calloc (1, sizeof *p);
  if (p) { InitializeCriticalSection (&p->lock); p->refs = 1; }
  return p;
}

/* Called with the lock, which it leaves. */
static void gerbil_process_unref (gerbil_process *p)
{
  int refs = --p->refs;
  LeaveCriticalSection (&p->lock);
  if (refs > 0) return;
  if (p->process) CloseHandle (p->process);
  if (p->job) CloseHandle (p->job);
  if (p->events) CloseHandle (p->events);
  DeleteCriticalSection (&p->lock);
  free (p);
}

static void gerbil_close_console (gerbil_process *p)
{
  void *console;
  EnterCriticalSection (&p->lock);
  console = p->console;
  p->console = NULL;
  LeaveCriticalSection (&p->lock);
  /* it can wait until the output is read or the pipe is closed */
  if (console) ((gerbil_close_console_fn)gerbil_kernel_function ("ClosePseudoConsole")) (console);
}

static ___SCMOBJ gerbil_process_release (void *ptr)
{
  gerbil_process *p = ptr;
  gerbil_close_console (p);
  EnterCriticalSection (&p->lock);
  if (p->job) { CloseHandle (p->job); p->job = NULL; } /* ends what is left in it */
  gerbil_process_unref (p);
  return ___FIX (___NO_ERR);
}

/* This runs in a thread of Windows when the child has ended. The rest of its job is ended
   too. Then the events pipe gets the exit code (7), or a negative signal number (2). */
static VOID CALLBACK gerbil_process_ended (PVOID context, BOOLEAN timeout)
{
  gerbil_process *p = context;
  int32_t event[2];
  DWORD code = 0, n;
  (void)timeout;
  EnterCriticalSection (&p->lock);
  GetExitCodeProcess (p->process, &code);
  event[0] = 7;
  event[1] = (int32_t)code;
  if (p->signo && code == (DWORD)(128 + p->signo)) { event[0] = 2; event[1] = -p->signo; }
  else if (code == GERBIL_CONTROL_C_EXIT) { event[0] = 2; event[1] = -SIGINT; }
  if (p->job) TerminateJobObject (p->job, 128 + 9);
  for (int i = 0; p->job && i < 5000; ++i)
    {
      JOBOBJECT_BASIC_ACCOUNTING_INFORMATION info;
      if (!QueryInformationJobObject (p->job, JobObjectBasicAccountingInformation,
                                      &info, sizeof info, NULL)
          || info.ActiveProcesses == 0)
        break;
      LeaveCriticalSection (&p->lock);
      Sleep (1);
      EnterCriticalSection (&p->lock);
    }
  WriteFile (p->events, event, sizeof event, &n, NULL); /* the pipe is empty: no wait */
  CloseHandle (p->events);
  p->events = NULL;
  LeaveCriticalSection (&p->lock);
  gerbil_close_console (p); /* gives the reader of the terminal its end of file */
  EnterCriticalSection (&p->lock);
  UnregisterWait (p->wait);
  gerbil_process_unref (p);
}

static int gerbil_open_console (gerbil_process *p, struct process_fds *fds)
{
  gerbil_create_console_fn create =
    (gerbil_create_console_fn)gerbil_kernel_function ("CreatePseudoConsole");
  COORD size;
  HRESULT result;
  if (!create) return -ENOSYS;
  if (fds->rows > 32767 || fds->columns > 32767) return -EINVAL;
  size.X = fds->columns;
  size.Y = fds->rows;
  result = create (size, (HANDLE)_get_osfhandle (fds->child[0]),
                   (HANDLE)_get_osfhandle (fds->child[1]), 0, &p->console);
  if (SUCCEEDED (result)) return 0;
  p->console = NULL;
  return -gerbil_errno (HRESULT_CODE (result));
}

static int gerbil_open_job (gerbil_process *p)
{
  JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits;
  ZeroMemory (&limits, sizeof limits);
  /* Windows closes the job when this program ends, whatever ended it. */
  limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
  p->job = CreateJobObjectW (NULL, NULL);
  if (!p->job
      || !SetInformationJobObject (p->job, JobObjectExtendedLimitInformation,
                                   &limits, sizeof limits))
    return -gerbil_errno (GetLastError ());
  return 0;
}

static int gerbil_spawn (gerbil_process *p, struct process_fds *fds, const char *path,
                         char **argv, char **env, const char *directory,
                         int terminal, int monitored)
{
  int error = 0, count = 0, attributes = 0;
  WCHAR *program = NULL, *line = NULL, *environment = NULL, *cwd = NULL;
  HANDLE std[3] = {NULL, NULL, NULL}, inherited[3], me = GetCurrentProcess ();
  LPPROC_THREAD_ATTRIBUTE_LIST list = NULL;
  SIZE_T size = 0;
  STARTUPINFOEXW si;
  PROCESS_INFORMATION pi;
  DWORD attribute, flags = CREATE_UNICODE_ENVIRONMENT | EXTENDED_STARTUPINFO_PRESENT;
  /* an error of Windows ends the function through the label "failed" */
#define GERBIL_TRY(expr) do { if (!(expr)) goto failed; } while (0)

  cwd = gerbil_wide (directory, &error);
  if (!cwd) goto done;
  attribute = GetFileAttributesW (cwd);
  GERBIL_TRY (attribute != INVALID_FILE_ATTRIBUTES);
  if (!(attribute & FILE_ATTRIBUTE_DIRECTORY)) { error = ENOTDIR; goto done; }
  if (!(program = gerbil_program_path (path, &error))
      || !(line = gerbil_command_line (&program, argv, &error))
      || !(environment = gerbil_environment (env, &error)))
    goto done;
  error = terminal ? -gerbil_open_console (p, fds) : 0;
  if (!error && monitored) error = -gerbil_open_job (p);
  if (error) goto done;

  ZeroMemory (&si, sizeof si);
  si.StartupInfo.cb = sizeof si;
  si.StartupInfo.dwFlags = STARTF_USESTDHANDLES; /* also for a terminal, or it gets ours */
  InitializeProcThreadAttributeList (NULL, 2, 0, &size);
  list = malloc (size);
  if (!list) { error = ENOMEM; goto done; }
  GERBIL_TRY (InitializeProcThreadAttributeList (list, 2, 0, &size));
  attributes = 1;
  if (terminal)
    GERBIL_TRY (UpdateProcThreadAttribute (list, 0, GERBIL_ATTRIBUTE_PSEUDOCONSOLE,
                                           p->console, sizeof p->console, NULL, NULL));
  else
    {
      /* The child gets copies of these handles, and no other. */
      for (int i = 0; i < 3; ++i)
        {
          int fd = fds->child[i];
          if (fd < 0) { std[i] = std[1]; continue; } /* stderr goes to stdout */
          GERBIL_TRY (DuplicateHandle (me, (HANDLE)_get_osfhandle (fd), me, &std[i],
                                       0, TRUE, DUPLICATE_SAME_ACCESS));
          inherited[count++] = std[i];
        }
      si.StartupInfo.hStdInput = std[0];
      si.StartupInfo.hStdOutput = std[1];
      si.StartupInfo.hStdError = std[2];
      GERBIL_TRY (UpdateProcThreadAttribute (list, 0, GERBIL_ATTRIBUTE_HANDLE_LIST, inherited,
                                             count * sizeof *inherited, NULL, NULL));
      if (GetConsoleCP () == 0) flags |= CREATE_NO_WINDOW; /* no console to share */
    }
  if (monitored)
    {
      flags |= CREATE_NEW_PROCESS_GROUP; /* for Ctrl-Break */
      GERBIL_TRY (UpdateProcThreadAttribute (list, 0, GERBIL_ATTRIBUTE_JOB_LIST, &p->job,
                                             sizeof p->job, NULL, NULL));
    }
  si.lpAttributeList = list;
  /* Events before the start: nothing may fail afterwards. */
  GERBIL_TRY (DuplicateHandle (me, (HANDLE)_get_osfhandle (fds->child[4]), me, &p->events,
                               0, FALSE, DUPLICATE_SAME_ACCESS));
  if (!CreateProcessW (program, line, NULL, NULL, !terminal, flags | CREATE_SUSPENDED,
                       environment, cwd, &si.StartupInfo, &pi))
    goto failed;
  p->process = pi.hProcess;
  p->pid = pi.dwProcessId;
  EnterCriticalSection (&p->lock);
  if (RegisterWaitForSingleObject (&p->wait, p->process, gerbil_process_ended, p, INFINITE,
                                   WT_EXECUTEONLYONCE | WT_EXECUTELONGFUNCTION))
    {
      ++p->refs;
      ResumeThread (pi.hThread);
    }
  else
    {
      error = gerbil_errno (GetLastError ());
      TerminateProcess (p->process, 128 + 9);
    }
  LeaveCriticalSection (&p->lock);
  CloseHandle (pi.hThread);
  goto done;
failed:
  error = gerbil_spawn_errno (GetLastError ());
done:
#undef GERBIL_TRY
  while (count > 0) CloseHandle (inherited[--count]);
  if (attributes) DeleteProcThreadAttributeList (list);
  free (list);
  free (program); free (line); free (environment); free (cwd);
  return -error;
}

/* SIGTERM and SIGKILL end the process, or the job, at once. SIGINT and SIGBREAK are a
   Ctrl-Break for the group of a monitored process, if it has the same console. */
static int gerbil_process_signal (gerbil_process *p, int signo, int group)
{
  int error = 0, previous;
  EnterCriticalSection (&p->lock);
  if (WaitForSingleObject (p->process, 0) != WAIT_OBJECT_0)
    switch (signo)
      {
      case 9:
      case SIGTERM:
        previous = p->signo;
        p->signo = signo;
        if (!(group && p->job ? TerminateJobObject (p->job, 128 + signo)
                              : TerminateProcess (p->process, 128 + signo)))
          {
            DWORD code = GetLastError ();
            p->signo = previous;
            if (code != ERROR_ACCESS_DENIED) /* it is ending already */
              error = gerbil_errno (code);
          }
        break;
      case SIGINT:
      case SIGBREAK:
        if (!p->job) error = EINVAL;
        else if (!GenerateConsoleCtrlEvent (CTRL_BREAK_EVENT, p->pid))
          error = gerbil_errno (GetLastError ());
        break;
      default:
        error = EINVAL;
      }
  LeaveCriticalSection (&p->lock);
  return -error;
}

static int gerbil_process_resize (gerbil_process *p, int rows, int columns)
{
  int error = 0;
  COORD size;
  if (rows > 32767 || columns > 32767) return -EINVAL;
  size.X = columns;
  size.Y = rows;
  EnterCriticalSection (&p->lock);
  if (p->console)
    {
      HRESULT result = ((gerbil_resize_console_fn)gerbil_kernel_function ("ResizePseudoConsole"))
                         (p->console, size);
      if (FAILED (result)) error = gerbil_errno (HRESULT_CODE (result));
    }
  LeaveCriticalSection (&p->lock);
  return -error;
}
