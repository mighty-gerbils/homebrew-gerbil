#include <stdlib.h>
#include <direct.h>
#ifndef R_OK
#define F_OK 0
#define X_OK 1
#define W_OK 2
#define R_OK 4
#endif

/* the path in UTF-16, to free; or NULL, with errno set */
static wchar_t *gerbil_wide_path (const char *path)
{
  wchar_t *wide = NULL;
  int n = MultiByteToWideChar (CP_UTF8, MB_ERR_INVALID_CHARS, path, -1, NULL, 0);
  if (n == 0)
    errno = gerbil_errno (GetLastError ());
  else if ((wide = malloc (n * sizeof (wchar_t))) != NULL)
    MultiByteToWideChar (CP_UTF8, MB_ERR_INVALID_CHARS, path, -1, wide, n);
  return wide;
}

/* the tag of a symbolic link or a junction, or 0 */
static DWORD gerbil_link_tag (HANDLE h)
{
  FILE_ATTRIBUTE_TAG_INFO info;
  if (GetFileInformationByHandleEx (h, FileAttributeTagInfo, &info, sizeof (info)) &&
      (info.FileAttributes & FILE_ATTRIBUTE_REPARSE_POINT) &&
      IsReparseTagNameSurrogate (info.ReparseTag))
    return info.ReparseTag;
  return 0;
}

static HANDLE gerbil_create_file (const wchar_t *path, int flags, int mode, DWORD access, int follow)
{
  SECURITY_ATTRIBUTES security = { sizeof (security), NULL, !(flags & O_CLOEXEC) };
  /* Others can delete and rename an open file, as on POSIX; _wopen doesn't allow it. */
  return CreateFileW (path, access,
                      FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                      &security,
                      !(flags & O_CREAT) ? OPEN_EXISTING : (flags & O_EXCL) ? CREATE_NEW : OPEN_ALWAYS,
                      ((flags & O_CREAT) && !(mode & 0200) ? FILE_ATTRIBUTE_READONLY : FILE_ATTRIBUTE_NORMAL) |
                      FILE_FLAG_BACKUP_SEMANTICS | /* for directories */
                      (follow ? 0 : FILE_FLAG_OPEN_REPARSE_POINT) |
                      ((flags & O_SYNC) ? FILE_FLAG_WRITE_THROUGH : 0),
                      NULL);
}

/* A negative errno if the open file isn't what the flags ask for. This truncates it, too. */
static int gerbil_check_open (HANDLE h, int flags)
{
  BY_HANDLE_FILE_INFORMATION info;
  int directory;
  if (GetFileType (h) != FILE_TYPE_DISK)
    return (flags & O_DIRECTORY) ? -ENOTDIR : 0;
  if (!GetFileInformationByHandle (h, &info))
    return -gerbil_errno (GetLastError ());
  directory = (info.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
  if (directory && (flags & (O_WRONLY | O_RDWR)))
    return -EISDIR;
  if (!directory && (flags & O_DIRECTORY))
    return -ENOTDIR;
  if (flags & O_TRUNC)
    return ___TRAP_WIN32 (SetEndOfFile (h));
  return 0;
}

static int gerbil_open (const char *path, int flags, int mode)
{
  int writable = (flags & (O_WRONLY | O_RDWR)) != 0;
  int fd, follow = !(flags & O_NOFOLLOW);
  DWORD access = (flags & O_WRONLY) ? 0 : GENERIC_READ;
  wchar_t *wide = gerbil_wide_path (path);
  HANDLE h;

  if (wide == NULL)
    return -errno;

  /* Without the right to write data, everything is appended, also with other writers.
     A lock needs the right to read or to write data. */
  if (writable)
    access |= ((flags & O_APPEND) && !(flags & O_TRUNC))
              ? (FILE_GENERIC_WRITE & ~FILE_WRITE_DATA) | FILE_READ_DATA
              : GENERIC_WRITE;

  /* fsync needs the right to write, also for a directory */
  h = gerbil_create_file (wide, flags, mode, (flags & O_DIRECTORY) ? access | GENERIC_WRITE : access, follow);
  if (h == INVALID_HANDLE_VALUE && (flags & O_DIRECTORY) && GetLastError () == ERROR_ACCESS_DENIED)
    h = gerbil_create_file (wide, flags, mode, access, follow);

  if (h == INVALID_HANDLE_VALUE)
    fd = -gerbil_errno (GetLastError ());
  else
    {
      fd = (!follow && gerbil_link_tag (h)) ? -ELOOP : gerbil_check_open (h, flags);
      if (fd == 0)
        fd = ___TRAP_ERRNO (_open_osfhandle ((intptr_t)h, _O_BINARY | (flags & (O_APPEND | O_CLOEXEC))));
      if (fd < 0)
        CloseHandle (h);
    }
  free (wide);
  return fd;
}

static ___S64 gerbil_lseek (int fd, ___S64 offset, int whence)
{
  ___S64 result;
  HANDLE h = gerbil_fd_handle (fd);
  if (h != INVALID_HANDLE_VALUE && GetFileType (h) != FILE_TYPE_DISK)
    return -ESPIPE; /* _lseeki64 returns 0 for a pipe */
  result = _lseeki64 (fd, offset, whence);
  return result < 0 ? -errno : result;
}

static int gerbil_fsync (int fd)
{
  return ___TRAP_WIN32 (FlushFileBuffers (gerbil_fd_handle (fd)));
}

static int gerbil_chdir (const char *path)
{
  int result = -1;
  wchar_t *wide = gerbil_wide_path (path);
  if (wide != NULL)
    result = _wchdir (wide);
  result = result < 0 ? -errno : 0;
  free (wide);
  return result;
}

/* Windows has no permission to execute a file: its extension tells if it is a program. */
static int gerbil_is_program (const wchar_t *path)
{
  static const wchar_t *extensions[] = { L".exe", L".com", L".bat", L".cmd" };
  size_t i, len = wcslen (path);
  DWORD attributes = GetFileAttributesW (path);
  if (attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY))
    return 1;
  for (i=0; i<sizeof (extensions)/sizeof (extensions[0]); i++)
    if (len > 4 && _wcsicmp (path + len - 4, extensions[i]) == 0)
      return 1;
  return 0;
}

static int gerbil_access (const char *path, int mode)
{
  int result = -1;
  wchar_t *wide = gerbil_wide_path (path);
  if (wide != NULL)
    result = _waccess (wide, mode & (R_OK | W_OK));
  if (result == 0 && (mode & X_OK) && !gerbil_is_program (wide))
    {
      result = -1;
      errno = EACCES;
    }
  result = result < 0 ? -errno : 0;
  free (wide);
  return result;
}

/* The volume of a file. For a mount point it is the one below, as on POSIX. */
static int gerbil_volume (const char *path, DWORD *volume)
{
  int result, follow;
  wchar_t *wide = gerbil_wide_path (path);
  if (wide == NULL)
    return -errno;
  for (follow=0; follow<2; follow++)
    {
      BY_HANDLE_FILE_INFORMATION info;
      DWORD tag = 0;
      HANDLE h = gerbil_create_file (wide, O_CLOEXEC, 0, FILE_READ_ATTRIBUTES, follow);
      if (h == INVALID_HANDLE_VALUE)
        {
          result = -gerbil_errno (GetLastError ());
          break;
        }
      result = ___TRAP_WIN32 (GetFileInformationByHandle (h, &info));
      if (result == 0)
        *volume = info.dwVolumeSerialNumber;
      if (!follow)
        tag = gerbil_link_tag (h);
      CloseHandle (h);
      if (result < 0 || tag != IO_REPARSE_TAG_MOUNT_POINT)
        break;
    }
  free (wide);
  return result;
}

static int gerbil_same_mount (const char *first, const char *second)
{
  DWORD a, b;
  int result = gerbil_volume (first, &a);
  if (result == 0)
    result = gerbil_volume (second, &b);
  return result < 0 ? result : a == b;
}
