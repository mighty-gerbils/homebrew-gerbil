static struct ffi_scrypt_job *start(const char *pw, const char *salt, size_t n, uint64_t N, uint64_t r, uint64_t p, int workers)
{ return ffi_scrypt_start((___SCMOBJ)u8(pw, strlen(pw)), (___SCMOBJ)u8(salt, strlen(salt)), n, N, r, p, 0, -1, workers); }
static int wait_job(struct ffi_scrypt_job *j) { int s; while (!(s = ffi_scrypt_job_state(j))) Sleep(1); return s; }
static int hex_is(struct ffi_scrypt_job *j, size_t n, const char *hex)
{
 vec *out = u8(NULL, n); char s[300] = "";
 if (wait_job(j) != 1) return 0;
 ffi_scrypt_job_output(j, (___SCMOBJ)out);
 for (size_t i = 0; i < n; i++) sprintf(s + 2 * i, "%02x", out->body.u8[i]);
 ffi_scrypt_job_unref(j);
 return strcmp(s, hex) == 0;
}
static int threads(void) { AcquireSRWLockExclusive(&ffi_scrypt_pool.mx); int n = ffi_scrypt_pool.running; ReleaseSRWLockExclusive(&ffi_scrypt_pool.mx); return n; }
int main(int argc, char **argv)
{
 struct ffi_scrypt_job *jobs[400]; DWORD h0, h1;
 printf("%s\n%s\n", OpenSSL_version(OPENSSL_VERSION), OpenSSL_version(OPENSSL_DIR));
 if (argc > 1) { /* leave while workers are busy */
  for (int i = 0; i < 8; i++) start("p", "s", 32, 131072, 8, 1, 4);
  Sleep(50); puts("leaving"); return 0;
 }
 CHECK(hex_is(start("", "", 64, 16, 1, 1, 1), 64, "77d6576238657b203b19ca42c18a0497f16b4844e3074ae8dfdffa3fede21442fcd0069ded0948f8326a753a0fc81f17e8d3e0fb2e0d3628cf35e20c38d18906"));
 CHECK(hex_is(start("password", "NaCl", 8, 1024, 8, 16, 1), 8, "fdbabe1c9d347200"));
 CHECK(threads() == 1);
 GetProcessHandleCount(GetCurrentProcess(), &h0);
 for (int round = 0; round < 20; round++) {
  int w = round % 5 + 1, bad = 0;
  for (int i = 0; i < 400; i++) jobs[i] = start("password", "NaCl", 8, i % 7 ? 16 : 1000, 1, 1, w);
  for (int i = 0; i < 400; i++) {
   int s = wait_job(jobs[i]);
   if (s != (i % 7 ? 1 : -1) || (s < 0 && !ffi_scrypt_job_error(jobs[i]))) bad++;
   ffi_scrypt_job_unref(jobs[i]);
  }
  if (bad) CHECK(!"a job had the wrong state");
 }
 CHECK(hex_is(start("password", "NaCl", 8, 1024, 8, 16, 1), 8, "fdbabe1c9d347200"));
 Sleep(300);
 CHECK(threads() == 1);
 GetProcessHandleCount(GetCurrentProcess(), &h1);
 printf("handles %lu -> %lu\n", h0, h1);
 CHECK(h1 <= h0 + 8);
 return failures != 0;
}
