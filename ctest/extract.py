# The C code for Windows from the heredocs of os/*.ss: extract.py OS-DIR OUT-DIR
import re, sys
src, out = sys.argv[1:]
for m, start, name in (('error', '((and ,(compilation-target? C) windows)\n   (import', 'error.h'),
                       ('signal', '  (windows\n   ;; The C library', 'signal.h.inc'),
                       ('signal-handler', '  (windows\n   ;; The events', 'signal-handler.h')):
    s = open(f'{src}/{m}.ss').read()
    i = s.index(start)
    j = s.index('\n  (else' if m != 'error' else '\n  (else))', i)
    code = re.findall(r'#<<END-C\n(.*?)\nEND-C\n', s[i:j], re.S)
    open(f'{out}/{name}', 'w', newline='\n').write('\n'.join(code) + '\n')
