#include <wincrypt.h>
#undef X509_NAME
static vec *detail;
static const char *sites[] = { "www.google.com", "letsencrypt.org", "github.com", "www.digicert.com", "www.sectigo.com",
 "www.globalsign.com", "www.entrust.com", "www.amazon.com", "www.microsoft.com", "www.cloudflare.com", "www.gnu.org",
 "git.cons.io", "www.actalis.com", "www.certum.eu", "www.harica.gr", "www.telesec.de", "www.swisssign.com", "www.ssl.com",
 "www.godaddy.com", "www.buypass.com", "www.certsign.ro", "www.izenpe.eus", "www.twca.com.tw", "www.netlock.hu", "www.quovadisglobal.com", NULL };
static const char *bad[] = { "expired.badssl.com", "wrong.host.badssl.com", "self-signed.badssl.com", "untrusted-root.badssl.com", NULL };
/* 1 verified, 0 refused, -1 no connection */
static int try_site(SSL_CTX *ctx, const char *host, const char *name, long *why)
{
 struct addrinfo hints = { .ai_socktype = SOCK_STREAM, .ai_family = AF_INET }, *a = NULL;
 DWORD ms = 15000; int r = -1, fd; SOCKET s;
 *why = 0;
 if (getaddrinfo(host, "443", &hints, &a)) return -1;
 s = WSASocketW(AF_INET, SOCK_STREAM, 0, NULL, 0, WSA_FLAG_OVERLAPPED);
 setsockopt(s, SOL_SOCKET, SO_RCVTIMEO, (char *)&ms, sizeof ms);
 setsockopt(s, SOL_SOCKET, SO_SNDTIMEO, (char *)&ms, sizeof ms);
 r = connect(s, a->ai_addr, (int)a->ai_addrlen);
 freeaddrinfo(a);
 fd = gerbil_socket_fd(s);
 if (r == 0) {
  SSL *ssl = SSL_new(ctx);
  if (ffi_ssl_set_fd(ssl, fd, (___SCMOBJ)detail) != ___FIX(1)) { puts("set_fd failed"); failures++; }
  if (ffi_ssl_set_host(ssl, (char *)name, (___SCMOBJ)detail) != ___FIX(1)) { puts("set_host failed"); failures++; }
  r = ffi_ssl_connect(ssl, (___SCMOBJ)detail) == ___FIX(1);
  *why = SSL_get_verify_result(ssl);
  if (!r && *why == X509_V_OK) { char m[200]; ERR_error_string_n(ERR_peek_last_error(), m, sizeof m); printf("   [%s: %s]\n", host, m); r = -1; }
  ffi_ssl_shutdown(ssl, (___SCMOBJ)detail);
  SSL_free(ssl);
 }
 closesocket(s);
 return r;
}
static void run(const char *label, SSL_CTX *ctx, int expect)
{
 int ok = 0, refused = 0, none = 0; long why;
 for (int i = 0; sites[i]; i++) {
  int r = try_site(ctx, sites[i], sites[i], &why);
  if (r == 1) ok++; else if (r == 0) { refused++; printf("   %s refused: %s\n", sites[i], X509_verify_cert_error_string(why)); } else none++;
 }
 printf("%s: %d verified, %d refused, %d without an answer\n", label, ok, refused, none);
 if (expect) CHECK(ok > 10);
 else CHECK(ok == 0);
 for (int i = 0; bad[i]; i++) {
  int r = try_site(ctx, bad[i], bad[i], &why);
  printf("   %s: %d %s\n", bad[i], r, X509_verify_cert_error_string(why));
  CHECK(r != 1);
 }
 CHECK(try_site(ctx, "www.google.com", "www.example.com", &why) != 1);
 if (expect) { CHECK(try_site(ctx, "one.one.one.one", "1.1.1.1", &why) == 1); CHECK(try_site(ctx, "one.one.one.one", "1.1.1.9", &why) == 0); }
}
static int in_store(HCERTSTORE st, X509 *x)
{
 unsigned char h[20]; unsigned n; CRYPT_HASH_BLOB b = { 20, h };
 X509_digest(x, EVP_sha1(), h, &n);
 PCCERT_CONTEXT c = CertFindCertificateInStore(st, X509_ASN_ENCODING, 0, CERT_FIND_SHA1_HASH, &b, NULL);
 if (c) CertFreeCertificateContext(c);
 return c != NULL;
}
static void compare(const char *bundle)
{
 HCERTSTORE root = CertOpenSystemStoreW(0, L"ROOT"), no = CertOpenSystemStoreW(0, L"Disallowed");
 PCCERT_CONTEXT c = NULL; int n = 0, limited = 0, cutoff = 0, disallowed = 0, in = 0, out = 0; X509 *x;
 while ((c = CertEnumCertificatesInStore(root, c))) {
  DWORD sz = 0, x2 = 0; const unsigned char *p = c->pbCertEncoded; char nm[200];
  n++;
  CertGetNameStringA(c, CERT_NAME_SIMPLE_DISPLAY_TYPE, 0, NULL, nm, sizeof nm);
  if (CertGetEnhancedKeyUsage(c, CERT_FIND_PROP_ONLY_ENHKEY_USAGE_FLAG, NULL, &sz) && sz) {
   CERT_ENHKEY_USAGE *u = malloc(sz); int server = 0;
   if (CertGetEnhancedKeyUsage(c, CERT_FIND_PROP_ONLY_ENHKEY_USAGE_FLAG, u, &sz)) {
    for (DWORD i = 0; i < u->cUsageIdentifier; i++) server |= !strcmp(u->rgpszUsageIdentifier[i], szOID_PKIX_KP_SERVER_AUTH);
    if (!server) { limited++; }
   }
   free(u);
  }
  if (CertGetCertificateContextProperty(c, 104, NULL, &x2) || CertGetCertificateContextProperty(c, 126, NULL, &x2)) { cutoff++; }
  if ((x = d2i_X509(NULL, &p, c->cbCertEncoded))) { if (in_store(no, x)) disallowed++; X509_free(x); }
 }
 printf("ROOT: %d certificates, %d not for servers, %d with a cutoff date, %d also in Disallowed\n", n, limited, cutoff, disallowed);
 FILE *f = fopen(bundle, "rb");
 if (!f) { printf("no %s\n", bundle); return; }
 while ((x = PEM_read_X509(f, NULL, NULL, NULL))) { if (in_store(root, x)) in++; else out++; X509_free(x); }
 fclose(f); ERR_clear_error();
 printf("bundle: %d certificates, %d of them not in ROOT\n", in + out, out);
}
/* A client that closes right after its handshake: what the server gets */
static void at_once(int delay)
{
 EVP_PKEY *key = EVP_EC_gen("P-256"); X509 *x = X509_new();
 ASN1_INTEGER_set(X509_get_serialNumber(x), 1); X509_gmtime_adj(X509_getm_notBefore(x), 0); X509_gmtime_adj(X509_getm_notAfter(x), 3600);
 X509_set_pubkey(x, key); X509_sign(x, key, EVP_sha256());
 SSL_CTX *sc = SSL_CTX_new(TLS_server_method()), *cc = SSL_CTX_new(TLS_client_method());
 SSL_CTX_use_certificate(sc, x); SSL_CTX_use_PrivateKey(sc, key);
 for (int i = 0; i < 6; i++) {
  struct sockaddr_in a = { .sin_family = AF_INET, .sin_addr.s_addr = htonl(INADDR_LOOPBACK) }; int len = sizeof a; u_long on = 1;
  SOCKET l = socket(AF_INET, SOCK_STREAM, 0), c = socket(AF_INET, SOCK_STREAM, 0), s;
  bind(l, (void *)&a, sizeof a); listen(l, 1); getsockname(l, (void *)&a, &len); connect(c, (void *)&a, sizeof a); s = accept(l, NULL, NULL);
  ioctlsocket(c, FIONBIO, &on); ioctlsocket(s, FIONBIO, &on);
  SSL *cs = SSL_new(cc), *ss = SSL_new(sc); SSL_set_fd(cs, (int)c); SSL_set_fd(ss, (int)s);
  int r = 0; ___SCMOBJ q = 0;
  for (int k = 0; k < 100 && r != 1; k++) { r = SSL_connect(cs); if (r != 1) { q = ffi_ssl_accept(ss, (___SCMOBJ)detail); Sleep(5); } }
  if (i & 1) SSL_shutdown(cs);
  closesocket(c); Sleep(delay);
  ERR_clear_error(); WSASetLastError(0);
  int e, w; r = SSL_accept(ss); w = WSAGetLastError(); e = SSL_get_error(ss, r);
  printf("   at once%s, %d ms: accept %d error %d queue %lx winsock %d", i & 1 ? " with close_notify" : "", delay, r, e, ERR_peek_last_error(), w);
  if (r != 1) { q = ffi_ssl_error(ss, r, (___SCMOBJ)detail); printf(" ours %d: %lld", q == ___FAL, (long long)detail->body.s64[2]); }
  else { unsigned char b[8]; q = ffi_ssl_read(ss, (___SCMOBJ)u8(NULL, 8), 0, 8, (___SCMOBJ)detail); (void)b; printf(" read %lld: %lld %lld", (long long)q, (long long)detail->body.s64[1], (long long)detail->body.s64[2]); }
  puts("");
  SSL_free(cs); SSL_free(ss); closesocket(s); closesocket(l);
 }
 SSL_CTX_free(sc); SSL_CTX_free(cc); X509_free(x); EVP_PKEY_free(key); fflush(stdout);
}
int main(int argc, char **argv)
{
 WSADATA w; int none = argc > 1 && !strcmp(argv[1], "none");
 WSAStartup(MAKEWORD(2, 2), &w);
 detail = u8(NULL, 24);
 if (none) { at_once(0); at_once(100); }
 printf("default cert file: %s\n", X509_get_default_cert_file());
 SSL_CTX *ctx = ffi_client_ssl_ctx(TLS1_2_VERSION);
 run(none ? "default without a file" : "default with cert.pem", ctx, !none);
 SSL_CTX_free(ctx);
 if (none) {
  compare(argv[2]);
  ctx = ffi_client_ssl_ctx(TLS1_2_VERSION);
  CHECK(SSL_CTX_load_verify_store(ctx, "org.openssl.winstore://") == 1);
  run("winstore", ctx, 1);
  SSL_CTX_free(ctx);
  compare(argv[2]);
 }
 { SSL *ssl = SSL_new(ctx = ffi_client_ssl_ctx(TLS1_2_VERSION));
   _set_invalid_parameter_handler((void *)abs);
   CHECK(ffi_ssl_set_fd(ssl, 999, (___SCMOBJ)detail) == ___FAL); SSL_free(ssl); }
 return failures != 0;
}
