/* Give gsi an argument, an environment and a directory with a surrogate that has no pair. */
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
static int run (const wchar_t *format)
{
  wchar_t line[400];
  STARTUPINFOW si = { sizeof si };
  PROCESS_INFORMATION pi;
  DWORD code;
  swprintf (line, 400, format, 0xd83d);
  if (!CreateProcessW (L"..\\gsi\\gsi.exe", line, NULL, NULL, TRUE, 0, NULL, NULL, &si, &pi)) return 99;
  WaitForSingleObject (pi.hProcess, 60000);
  GetExitCodeProcess (pi.hProcess, &code);
  return code;
}
/* h: U+D83D, l: U+DE00, p: both, r: U+FFFD, a: no other character */
static const wchar_t *name (char kind)
{
  static wchar_t high[] = { 'n','a','m','e','s','\\','l', 0xd83d, 'e', 0 };
  static wchar_t low[] = { 'n','a','m','e','s','\\','l', 0xde00, 'e', 0 };
  static wchar_t pair[] = { 'n','a','m','e','s','\\','l', 0xd83d, 0xde00, 'e', 0 };
  static wchar_t repl[] = { 'n','a','m','e','s','\\','l', 0xfffd, 'e', 0 };
  return kind == 'h' ? high : kind == 'l' ? low : kind == 'p' ? pair : kind == 'r' ? repl : L"names\\a";
}
static void make (char kind) /* its contents are its letter */
{
  DWORD n;
  HANDLE h = CreateFileW (name (kind), GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, 0, NULL);
  if (h == INVALID_HANDLE_VALUE) exit (98);
  WriteFile (h, &kind, 1, &n, NULL);
  CloseHandle (h);
}
int main (int argc, char **argv)
{
  wchar_t lone[] = { 'l', 0xd83d, 'e', 0 }, path[] = L"lonedir\\l?e";
  path[9] = 0xd83d;
  switch (argc > 1 ? argv[1][0] : 0)
    {
    case 'a': return run (L"gsi -e \"(write (command-line))\" a%cb");
    case 'o': return run (L"gsi -:search=/a%cb -e \"(write (command-line))\"");
    case 'e':
      SetEnvironmentVariableW (L"LONE", lone);
      return run (L"gsi -e \"(write (length (##os-environ)))\"");
    case 'f':
      CreateDirectoryW (L"lonedir", NULL);
      CloseHandle (CreateFileW (L"lonedir\\a", GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, 0, NULL));
      CloseHandle (CreateFileW (path, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, 0, NULL));
      CloseHandle (CreateFileW (L"lonedir\\z", GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, 0, NULL));
      return 0;
    case 'E': /* the environment with the unit argv[2], a surrogate or not */
      SetEnvironmentVariableW (L"VALID", L"yes");
      lone[1] = (wchar_t) strtol (argv[2], NULL, 16);
      SetEnvironmentVariableW (L"LONE", lone);
      return run (L"gsi -f strict-child.scm");
    case 'n': /* files in the directory "names", a letter for each */
      CreateDirectoryW (L"names", NULL);
      for (argv += 2; *argv; argv++) make (**argv);
      return 0;
    case 'r': /* the same files, removed */
      for (argv += 2; *argv; argv++) DeleteFileW (name (**argv));
      return !RemoveDirectoryW (L"names");
    default:
      DeleteFileW (L"lonedir\\a"); DeleteFileW (path); DeleteFileW (L"lonedir\\z");
      return !RemoveDirectoryW (L"lonedir");
    }
}
