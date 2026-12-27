/* print what the console shows, as UTF-8 */
#include <windows.h>
#include <stdio.h>
int main (void)
{
  HANDLE h = CreateFileW (L"CONOUT$", GENERIC_READ | GENERIC_WRITE, 3, NULL, OPEN_EXISTING, 0, NULL);
  CONSOLE_SCREEN_BUFFER_INFO info;
  if (!GetConsoleScreenBufferInfo (h, &info)) { printf ("no console: %lu\n", GetLastError ()); return 1; }
  printf ("columns %d, cursor at row %d\n", info.dwSize.X, info.dwCursorPosition.Y);
  for (int y = 0; y <= info.dwCursorPosition.Y; y++)
    {
      WCHAR w[2000]; char s[8000]; DWORD n; COORD c = { 0, y };
      ReadConsoleOutputCharacterW (h, w, info.dwSize.X < 2000 ? info.dwSize.X : 2000, c, &n);
      while (n && (w[n - 1] == ' ' || !w[n - 1])) n--;
      int k = WideCharToMultiByte (CP_UTF8, 0, w, n, s, sizeof s, NULL, NULL);
      printf ("%d: %.*s\n", y, k, s);
    }
  return 0;
}
