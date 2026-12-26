#!/usr/bin/env python3
# peak.py KIND COMMAND ARGS...: run it, and log the peak of the summed resident
# memory of it and all its descendants.
import os, subprocess, sys, time
kind, cmd = sys.argv[1], sys.argv[2:]
page = os.sysconf('SC_PAGE_SIZE')
def total(root):
    kids, rss = {}, {}
    for d in os.listdir('/proc'):
        if d.isdigit():
            try:
                s = open(f'/proc/{d}/stat').read().rsplit(')', 1)[1].split()
                m = open(f'/proc/{d}/statm').read().split()
            except OSError: continue
            kids.setdefault(int(s[1]), []).append(int(d))
            rss[int(d)] = (int(m[1]) - int(m[2])) * page
    n, todo = 0, [root]
    while todo:
        p = todo.pop(); n += rss.get(p, 0); todo += kids.get(p, [])
    return n
start = time.time(); p = subprocess.Popen(cmd); peak = 0
while p.poll() is None:
    peak = max(peak, total(p.pid)); time.sleep(0.1)
files = [a for a in cmd if a.endswith(('.scm', '.ss', '.c')) and os.path.isfile(a)]
name = files[-1] if files else ' '.join(cmd)[-150:]
size = os.path.getsize(files[-1]) if files else 0
with open('/tmp/jobs.tsv', 'a') as f:
    f.write(f'{kind}\t{size}\t{peak}\t{time.time()-start:.1f}\t{os.path.realpath(name) if files else name}\n')
sys.exit(p.returncode if p.returncode >= 0 else 128 - p.returncode)
