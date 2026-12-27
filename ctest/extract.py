# The C code of the Windows sides of os/*.ss, from their heredocs: extract.py OS-DIR OUT-DIR
import re, sys, os
src, out = sys.argv[1:]
for m in ('error', 'device', 'fcntl', 'file', 'flock'):
    s = open(f'{src}/{m}.ss').read()
    i = s.find('compilation-target? C) windows)')
    if i < 0: continue
    j = s.find('\n  (,(compilation-target? C)', i)
    if j < 0: j = s.find('\n  (else', i)
    code = re.findall(r'#<<END-C\n(.*?)\nEND-C\n', s[i:j], re.S)
    open(f'{out}/{m}.h', 'w', newline='\n').write('\n'.join(code) + '\n')
