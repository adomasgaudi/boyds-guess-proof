import os, sys, re, json
sys.stdout.reconfigure(encoding="utf-8")
root = sys.argv[1]; pats = [p.encode() for p in sys.argv[2:]]
rx = re.compile(rb'"timestamp":"([0-9T:\-]+)')
for dp, dn, fn in os.walk(root):
    for f in fn:
        if not f.endswith('.jsonl'): continue
        p = os.path.join(dp, f)
        with open(p, 'rb') as fh:
            for line in fh:
                for pat in pats:
                    i = line.find(pat)
                    if i >= 0:
                        m = rx.search(line)
                        print((m.group(1).decode() if m else '?'), f[:8], pat.decode(), line[max(0, i-120):i+160].decode('utf-8', 'replace').replace('\\n', ' ')[:280])
                        break
