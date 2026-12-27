/* just enough of gambit.h */
#include <stdint.h>
#include <stddef.h>
typedef intptr_t ___SCMOBJ; typedef unsigned char ___U8; typedef int64_t ___S64;
typedef struct { size_t len; union { ___U8 u8[8]; ___S64 s64[1]; } body; } vec;
#define ___CAST(t, x) ((t)(x))
#define ___BODY_AS(o, t) (((vec *)(o))->body.u8)
#define ___U8VECTORSIZE(o) (((vec *)(o))->len)
#define ___FIX(n) ((___SCMOBJ)(n) * 4)
#define ___NO_ERR 0
#define ___CHR(n) ((___SCMOBJ)(n) * 4 + 2)
#define ___FAL ((___SCMOBJ)-2)
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
static vec *u8(const void *p, size_t n) { vec *v = calloc(1, sizeof(vec) + n); v->len = n; if (p) memcpy(v->body.u8, p, n); return v; }
static int failures;
#define CHECK(e) do { if (e) printf("ok      %s\n", #e); else { failures++; printf("FAILED  %s (line %d)\n", #e, __LINE__); } fflush(stdout); } while (0)
