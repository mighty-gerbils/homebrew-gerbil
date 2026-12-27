#!/usr/bin/env python3
# Make C files of the C code in modules of std, with small stand-ins for gambit.h, to try it without Gerbil.
import re, sys, os
src, out, here = sys.argv[1], sys.argv[2], os.path.dirname(os.path.abspath(__file__))
def heredocs(text): return re.findall(r'#<<END-C\n(.*?)\nEND-C', text, re.S)
def read(name): return open(f'{src}/{name}.ss', encoding='utf-8').read()
macros = heredocs(read('ffi'))[0]
errors = heredocs(read('os/error'))[0]
devices = heredocs(read('os/device'))[0]
def includes(text): return ''.join('#include %s\n' % i for i in re.findall(r'"(<openssl/[^"]*>)"', text))
std = '#include <sys/types.h>\n#include <sys/stat.h>\n#include <ctype.h>\n#include <errno.h>\n#include <fcntl.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <time.h>\n#include <unistd.h>\n'
for name in ['crypto/libcrypto', 'net/ssl/libssl', 'net/ssl/authority']:
    text = read(name)
    base = os.path.basename(name)
    with open(f'{out}/{base}.c', 'w', encoding='utf-8') as f:
        f.write('\n'.join(['#include "stub.h"', macros, errors, devices, '#include <ws2tcpip.h>\n#include <sddl.h>',
                           std, includes(text), *heredocs(text), f'#include "test-{base}.h"', '']))
