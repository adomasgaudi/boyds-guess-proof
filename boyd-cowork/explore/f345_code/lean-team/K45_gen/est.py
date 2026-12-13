# K45 (AI-only): kernel-time estimate from the planner outputs (0.0076 s per root x leaf, measured on k4_44 #0).
# Unplanned certificates are estimated by the mean (root x leaf) per root of the planned ones of the same stage,
# or, for a stage with no plan yet, by the k4_44 rate scaled by d0/44 (cells ~ (R1 - 1) ~ L0/d0).
import os, re, ast, json, math
import gen_k45 as G
RATE = 0.0113   # measured: K4Ann Chk0 (ProgP), 728 leaves x 236 roots in 1946 s on the loaded machine
def roots(c): return sum(sum(1 for j in range(int(q)) if math.gcd(j, int(q)) == 1) for q in c['c'])
base = None; tot = 0; rows = []
for tag in [l.strip() for l in open(os.path.join(G.HERE, 'queue.txt')) if l.strip() and not l.startswith('#')]:
    k, st, d0, off, raw = G.load(tag)
    done = os.path.exists(os.path.join(G.HERE, 'logs', f'{tag}.stage_ok'))
    pl, unp = [], []
    for i, c in enumerate(raw):
        f = os.path.join(G.PLANS, f'{tag}_{i}.out')
        if os.path.exists(f):
            P = G.read_plan(tag, i); pl.append((roots(c), sum(len(v) for v in P.values())))
        else: unp.append(roots(c))
    if pl:
        per = sum(r * l for r, l in pl) / sum(r for r, _ in pl)   # leaves per root-weighted cert
        if tag == 'K4S44': base = per
    else:
        per = (base or 450) * d0 / 44
    rl = sum(r * l for r, l in pl) + per * sum(unp)
    h = rl * RATE / 3600; tot += h
    rows.append(f"{tag:7s} certs {len(raw):3d} planned {len(pl):3d}  mean leaves {per:6.0f}  est {h:6.1f} h{'  (done)' if done else ''}")
print("\n".join(rows)); print(f"total {tot:.0f} h")
