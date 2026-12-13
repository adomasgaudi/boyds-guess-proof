import os, re, sys, json, time, datetime as dt
root = os.path.join(os.environ['USERPROFILE'], '.claude', 'projects')
t0 = dt.datetime(2026,12,8,0,0,tzinfo=dt.timezone.utc).timestamp()
rx = re.compile(rb'"timestamp":"(\d{4}-\d\d-\d\dT\d\d):')
main = {}; sub = {}
for dp, dn, fn in os.walk(root):
    for f in fn:
        if not f.endswith('.jsonl'): continue
        p = os.path.join(dp, f)
        try:
            if os.path.getmtime(p) < t0: continue
        except OSError: continue
        is_sub = 'subagents' in p.replace('\\','/')
        hours = set()
        try:
            with open(p, 'rb') as fh:
                for line in fh:
                    m = rx.search(line, 0, 400) or rx.search(line)
                    if m: hours.add(m.group(1).decode())
        except OSError: continue
        tgt = sub if is_sub else main
        for h in hours: tgt[h] = tgt.get(h, 0) + 1
out = {'note': 'distinct log files with >=1 event in each UTC hour; main = sessions, sub = subagent files', 'main': main, 'sub': sub}
json.dump(out, open(sys.argv[1], 'w'), indent=0, sort_keys=True)
print(len(main), len(sub))
