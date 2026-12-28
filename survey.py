# Lets staging compile on 32 bits, to list what goes wrong: not a fix.
def sub(p, a, b):
    s = open(p).read(); assert a in s, (p, a); open(p, "w").write(s.replace(a, b))
# report a definite type mismatch and go on, instead of stopping
sub("src/gerbil/compiler/optimize-call.ss", '(raise-compile-error "signature type mismatch" stx expr expr-type type))',
    """(let (port (current-error-port))
          (display "MISMATCH32 " port) (write (syntax->datum stx) port) (display " :: " port)
          (write (syntax->datum expr) port) (newline port)
          #f))""")
# an enum's numbers have 32 bits, a fixnum there 30
sub("src/std/encoding/protobuf/macros.ss", "(andmap stx-fixnum? vals)", "(andmap (lambda (val) (exact-integer? (stx-e val))) vals)")
