#define LOCK_SH 1
#define LOCK_EX 2
#define LOCK_NB 4
#define LOCK_UN 8

/* A lock of Windows keeps others from reading or writing the bytes. This locks one byte
   that no file has, so the lock is advisory. */
static int gerbil_flock (int fd, int op)
{
  HANDLE h = gerbil_fd_handle (fd);
  OVERLAPPED where = { 0 };
  where.Offset = 0xfffffffe;
  where.OffsetHigh = 0x7fffffff;

  /* A change of the lock releases the old one first, as on Linux. */
  if (!UnlockFileEx (h, 0, 1, 0, &where) && GetLastError () != ERROR_NOT_LOCKED)
    return -gerbil_errno (GetLastError ());
  if (op & LOCK_UN)
    return 0;
  return ___TRAP_WIN32 (LockFileEx (h,
                                    ((op & LOCK_EX) ? LOCKFILE_EXCLUSIVE_LOCK : 0) |
                                    ((op & LOCK_NB) ? LOCKFILE_FAIL_IMMEDIATELY : 0),
                                    0, 1, 0, &where));
}
