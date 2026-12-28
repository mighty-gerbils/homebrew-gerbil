#include <openssl/pem.h>
#include <openssl/x509v3.h>
#include <stdio.h>
int main(int c, char **v) {
  X509 *x = PEM_read_X509(fopen(v[1], "r"), 0, 0, 0);
  printf("ca=%d flags=%x\n", X509_check_ca(x), X509_get_extension_flags(x));
  for (int i = 0; i < X509_get_ext_count(x); i++)
    printf(" ext %s\n", OBJ_nid2sn(OBJ_obj2nid(X509_EXTENSION_get_object(X509_get_ext(x, i)))));
}
