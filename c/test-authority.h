static int dates(const char *path)
{
 X509 *x = ffi_ca_read_certificate(path); int d = 0, s = 0;
 if (!x) { puts(ffi_ca_message); return -1; }
 ASN1_TIME_diff(&d, &s, NULL, X509_get0_notAfter(x)); X509_free(x); return d;
}
int main(void)
{
 SSL_CTX *c;
 CHECK(ffi_ca_make("root.crt", "root.key", "Test", 36500) == 1);
 puts(ffi_ca_message);
 CHECK(dates("root.crt") >= 36498);
 CHECK(ffi_ca_make("new.crt", "root.key", "Test", 1) == 0); puts(ffi_ca_message);
 CHECK(ffi_ca_make("root.crt", "new.key", "Test", 1) == 0); puts(ffi_ca_message);
 CHECK(_access("new.key", 0) != 0);
 CHECK(_access("new.crt", 0) != 0);
 CHECK(ffi_ca_make("none/a.crt", "none/a.key", "Test", 1) == 0); puts(ffi_ca_message);
 CHECK(ffi_ca_make("\xc3\xa9\xce\xbb.crt", "\xc3\xa9\xce\xbb.key", "Test", 10) == 1);
 CHECK(_waccess(L"\u00e9\u03bb.key", 0) == 0);
 CHECK((c = ffi_ca_context("\xc3\xa9\xce\xbb.crt", "\xc3\xa9\xce\xbb.key", TLS1_2_VERSION)) != NULL);
 SSL_CTX_free(c);
 CHECK(ffi_ca_context("root.crt", "\xc3\xa9\xce\xbb.key", TLS1_2_VERSION) == NULL); puts(ffi_ca_message);
 return failures != 0;
}
