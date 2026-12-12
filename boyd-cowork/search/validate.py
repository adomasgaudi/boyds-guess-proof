#!/usr/bin/env python3
"""Validation of szsearch against the independent enumerator brute.c (trivial power-sum box):
for d <= dmax, B: the set {P monic, P(0)=+-1, all roots in |z| <= B^(1/d)} from brute (roots by numpy,
then PARI 60 digits near the boundary) must equal the szsearch -A leaf set closed under x -> -x
and filtered by the same root test."""
import sys, subprocess, os, numpy as np, cypari2
pari = cypari2.Pari(); pari.set_real_precision(60)
HERE = os.path.dirname(os.path.abspath(__file__))
def valid(a, d, B):
    r = np.abs(np.roots([1] + list(a))).max()
    R = B ** (1.0 / d)
    if r < R * (1 - 1e-3): return True
    if r > R * (1 + 1e-2): return False
    # exact-ish: factor, squarefree parts, 60 digits
    fa = pari.factor(pari.Pol([1] + list(a)))
    m = max(pari.vecmax(pari.abs(pari.polroots(f))) for f in fa[0])
    return bool(m ** d <= pari(repr(B)))
def flip(a): return tuple((-1) ** (i + 1) * x for i, x in enumerate(a))
ok = True
B = float(sys.argv[2])
for d in range(1, int(sys.argv[1]) + 1):
    out = subprocess.run([os.path.join(HERE, "brute"), str(d), sys.argv[2]], capture_output=True, text=True).stdout
    arr = np.array([l.split() for l in out.strip().split("\n")], dtype=np.int64).reshape(-1, d)
    comp = np.zeros((len(arr), d, d)); comp[:, 0, :] = -arr
    for i in range(1, d): comp[:, i, i - 1] = 1
    R = B ** (1.0 / d)
    rmax = np.concatenate([np.abs(np.linalg.eigvals(comp[i:i + 200000])).max(axis=1) for i in range(0, len(arr), 200000)])
    cand = arr[rmax <= R * (1 + 1e-2)]
    bset = {tuple(int(x) for x in a) for a in cand if valid(a, d, B)}
    subprocess.run([os.path.join(HERE, "szsearch"), str(d), sys.argv[2], "1", "1000", "/tmp/val.res", "-A"], check=True)
    sz = {tuple(int(t) for t in l.split()[1:]) for l in open("/tmp/val.res") if l.startswith("P ")}
    szv = {a for a in sz if valid(a, d, B)}
    szc = szv | {flip(a) for a in szv}
    print(f"d={d} B={B}: brute leaves={len(arr)} brute valid={len(bset)} szsearch leaves={len(sz)} valid={len(szv)} closed under x->-x={len(szc)} EQUAL={bset == szc}")
    ok &= (bset == szc)
print("VALIDATION", "PASSED" if ok else "FAILED")
