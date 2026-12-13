# stream-read transcripts: first/last Write/Edit time per file (UTC), plus Bash commands mentioning key scripts
import os, json, sys, re
root = sys.argv[1]; out = sys.argv[2]
W = {}
for dp, dn, fn in os.walk(root):
    for f in fn:
        if not f.endswith('.jsonl'): continue
        p = os.path.join(dp, f)
        sess = f[:8]
        with open(p, 'rb') as fh:
            for line in fh:
                if b'"tool_use"' not in line or (b'file_path' not in line): continue
                try: e = json.loads(line)
                except Exception: continue
                ts = e.get('timestamp'); m = e.get('message') or {}
                c = m.get('content')
                if not ts or not isinstance(c, list): continue
                for x in c:
                    if x.get('type') == 'tool_use' and x.get('name') in ('Write', 'Edit', 'MultiEdit'):
                        fp = (x.get('input') or {}).get('file_path', '')
                        fp = fp.replace('\\', '/'); fp = re.sub(r'^.*godel-monodromy/', '', fp)
                        r = W.setdefault(fp, [ts, ts, 0, set()])
                        r[0] = min(r[0], ts); r[1] = max(r[1], ts); r[2] += 1; r[3].add(sess)
json.dump({k: [v[0], v[1], v[2], sorted(v[3])] for k, v in W.items()}, open(out, 'w'), indent=0)
print(len(W))
