#!/usr/bin/env python3
"""Certify every completed run that lacks certified.json, then write small_G.csv and table.md."""
import os, json, glob, subprocess, sys, re
HERE = os.path.dirname(os.path.abspath(__file__))
STANKOV = "2, 1.41421356, 1.15096392, 1.18375181, 1.12164517, 1.07282986, 1.09284559, 1.07562047, 1.04798219, 1.05907751, 1.05712485, 1.03577500, 1.05372001, 1.04539255, 1.02851905, 1.03712124, 1.03930211, 1.02371001, 1.03641032, 1.02911491, 1.02028875, 1.02816577, 1.02932014, 1.01773032, 1.02322489, 1.02650865, 1.01574486, 1.02244440"
STANKOV = [float(x) for x in STANKOV.split(",")]
def polstr(co):
    e = len(co) - 1; out = ""
    for i, c in enumerate(co):
        if c == 0: continue
        p = e - i
        mon = "" if p == 0 else ("x" if p == 1 else f"x^{p}")
        cc = "" if (abs(c) == 1 and p > 0) else str(abs(c))
        out += (" - " if c < 0 else (" + " if out else "")) + cc + mon
    return out.strip()
runs = {}
for rd in sorted(glob.glob(os.path.join(HERE, "runs", "d*_B*_u*"))):
    m = re.match(r"d(\d+)_B([\d.]+)_u(\d)", os.path.basename(rd))
    d, B, u = int(m[1]), m[2], int(m[3])
    if not os.path.exists(os.path.join(rd, "summary.json")): continue
    if not os.path.exists(os.path.join(rd, "certified.json")):
        subprocess.run([sys.executable, os.path.join(HERE, "certify.py"), str(d), B, str(u)], check=True)
    runs.setdefault(d, []).append((float(B), B, rd))
rows = []; csv = ["d,G,k_inside,k_on,k_outside,P0,reciprocal,j_first_asym,B_of_run,coefficients_leading_first"]
lowcheck = []
for d in sorted(runs):
    Bf, B, rd = max(runs[d])
    c = json.load(open(os.path.join(rd, "certified.json")))
    s = json.load(open(os.path.join(rd, "summary.json")))
    full = [r for r in c["factors"] if r["deg"] == d and float(r["G"]) <= Bf]
    for r in full:
        csv.append(f"{d},{r['G'][:18]},{r['kin']},{r['kon']},{r['kout']},{r['P0']},{int(r['recip'])},{'' if r['j'] is None else r['j']},{B},\"{' '.join(map(str, r['coef']))}\"")
    for r in c["factors"]:
        if r["deg"] < d: lowcheck.append((r["deg"], tuple(r["coef"]), float(r["G"])))
    if d == 1: mn = dict(G="2", coef=[1, -2], recip=False, kin=0, kon=0, kout=1); note = "non-unit x - 2 (units x+-1 are cyclotomic)"
    elif d == 2 and (not full or float(full[0]["G"]) > 2): mn = dict(G="2", coef=[1, 0, -2], recip=False, kin=0, kon=0, kout=2); note = "non-unit"
    elif full: mn = full[0]; note = ""
    else: mn = None; note = ""
    st = STANKOV[d - 1] ** d if d <= 28 else None
    if mn:
        g = float(mn["G"])
        if g > 2: mn = dict(G="2", coef=[1] + [0] * (d - 1) + [-2], recip=False, kin=0, kon=0, kout=d); g = 2.0; note = "non-unit x^d - 2"
        chk = "" if st is None else ("ok" if abs(g - st) < 3e-6 * d else f"MISMATCH {st:.6f}")
        nmin = sum(1 for r in full if abs(float(r["G"]) - g) < 1e-12)
        rows.append(f"| {d} | {mn['G'][:14]} | {polstr(mn['coef'])} | {'recip' if mn['recip'] else 'non-recip'} | {mn['kin']}/{mn['kon']}/{mn['kout']} | {B} | {s['nodes']:.3g} | {chk} | {note} |")
    else:
        rows.append(f"| {d} | > {B} (no non-cyclotomic irreducible unit with G <= {B}; so min is in ({B}, 2]) | - | - | - | {B} | {s['nodes']:.3g} | | |")
open(os.path.join(HERE, "small_G.csv"), "w").write("\n".join(csv) + "\n")
hdr = "| d | min G = house^d | minimiser (up to x -> -x) | type | roots in/on/out | search bound B | tree nodes | vs Stankov Table 2 (d<=28) | note |\n|---|---|---|---|---|---|---|---|---|\n"
open(os.path.join(HERE, "table.md"), "w").write(hdr + "\n".join(rows) + "\n")
print(hdr + "\n".join(rows))
# consistency: every lower-degree factor with G below its own run bound must be in that run's list
have = {}
for l in csv[1:]:
    p = l.split(","); have.setdefault(int(p[0]), set()).add(tuple(int(t) for t in l.split('"')[1].split()))
def canon(co):
    e = len(co) - 1; fl = tuple(c * (-1) ** (i) for i, c in enumerate(co))
    return {tuple(co), fl}
bad = 0; n = 0
for e, co, g in set(lowcheck):
    if e in runs and g <= max(runs[e])[0] and co[-1] in (1, -1):
        n += 1
        if not (canon(co) & have.get(e, set())): bad += 1; print("CROSS-CHECK MISSING", e, co, g)
print(f"cross-degree consistency: {n} lower-degree factors checked, {bad} missing; csv rows {len(csv)-1}")
