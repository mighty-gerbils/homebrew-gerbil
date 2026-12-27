# The C code of the Windows sides of os/*.ss, from their heredocs: extract.py OS-DIR OUT-DIR
import re, sys
src, out = sys.argv[1:]
for m in ('error', 'device', 'fcntl', 'file', 'flock'):
    s = open(f'{src}/{m}.ss').read()
    i = s.find('     (windows\n' if m == 'fcntl' else '((and ,(compilation-target? C) windows)\n   (import')
    j = min(k for k in (s.find('\n  (,(compilation-target? C)', i), s.find('\n     (else', i), s.find('\n  (else', i)) if k > 0)
    code = re.findall(r'#<<END-C\n(.*?)\nEND-C\n', s[i:j], re.S)
    assert code, m
    open(f'{out}/{m}.h', 'w', newline='\n').write('\n'.join(code) + '\n')
