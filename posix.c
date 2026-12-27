/* posix.exe N SOURCE TARGET: replace TARGET with SetFileInformationByHandle and
   FILE_RENAME_FLAG_POSIX_SEMANTICS; N > 1: make SOURCE.PID anew each time. */
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
typedef struct { DWORD Flags; HANDLE Root; DWORD Length; WCHAR Name[600]; } INFO;
static DWORD replace (const wchar_t *from, const wchar_t *to)
{
  INFO i = { 0 };
  DWORD e = 0;
  HANDLE h = CreateFileW (from, DELETE | SYNCHRONIZE, 7, NULL, OPEN_EXISTING, FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OPEN_REPARSE_POINT, NULL);
  if (h == INVALID_HANDLE_VALUE) return GetLastError ();
  i.Flags = 1 | 2; /* REPLACE_IF_EXISTS, POSIX_SEMANTICS */
  GetFullPathNameW (to, 600, i.Name, NULL);
  i.Length = wcslen (i.Name) * 2;
  if (!SetFileInformationByHandle (h, 22 /* FileRenameInfoEx */, &i, sizeof i)) e = GetLastError ();
  CloseHandle (h);
  return e;
}
int wmain (int argc, wchar_t **argv)
{
  int n = _wtoi (argv[1]), ok = 0, k;
  DWORD e, last = 0;
  if (n == 1) { e = replace (argv[2], argv[3]); printf ("posix rename: %s, error %lu\n", e ? "FAILED" : "ok", e); return 0; }
  for (k = 0; k < n; k++)
    {
      wchar_t tmp[600]; char x[20000]; DWORD w; HANDLE h;
      memset (x, 'x', sizeof x);
      swprintf (tmp, 600, L"%ls.%lu", argv[2], GetCurrentProcessId ());
      h = CreateFileW (tmp, GENERIC_WRITE, 7, NULL, CREATE_ALWAYS, 0, NULL);
      WriteFile (h, x, sizeof x, &w, NULL); CloseHandle (h);
      if ((e = replace (tmp, argv[3]))) { last = e; DeleteFileW (tmp); } else ok++;
    }
  printf ("posix: replaced %d of %d, last error %lu\n", ok, n, last);
  return 0;
}
