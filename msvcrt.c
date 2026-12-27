/* What the C library does with a descriptor that isn't open, without a handler. */
#include <io.h>
#include <stdio.h>
#include <errno.h>
int main (void)
{
#ifdef _UCRT
  puts ("UCRT");
#else
  puts ("MSVCRT");
#endif
  fflush (stdout);
  errno = 0;
  printf ("_get_osfhandle(1234)=%d", (int)_get_osfhandle (1234)); printf (" errno=%d\n", errno);
  errno = 0;
  printf ("_get_osfhandle(-1)=%d", (int)_get_osfhandle (-1)); printf (" errno=%d\n", errno);
  return 0;
}
