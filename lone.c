/* Give gsi an argument, an environment and a directory with a surrogate that has no pair. */
#include <windows.h>
#include <stdio.h>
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
    default:
      DeleteFileW (L"lonedir\\a"); DeleteFileW (path); DeleteFileW (L"lonedir\\z");
      return !RemoveDirectoryW (L"lonedir");
    }
}
