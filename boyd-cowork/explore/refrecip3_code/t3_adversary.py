"""Adversarial search on BOTH cut systems together (not run by RECIP3).  Free configurations (no arithmetic link):
(d-u)/2 needles of log-height 4c/d, (d-u)/2 of height 2c/d, 2u switch points, all angles free.
c*(config) = smallest c with min(gamma_1, gamma_2) >= 0.  Theorem T claims c* >= c_H(s), s = 1 - u/d, for EVERY configuration.
Hill-climb minimising c*.  usage: python t3_adversary.py d u seconds seed [start]   (checkpoint: adv_d_u_seed.json)"""
import numpy as np, sys, time, json, os
from zsolver import *
from scipy.optimize import brentq
B0 = 1.5*np.log(np.real([r for r in np.roots([1, 0, -1, -1]) if abs(r.imag) < 1e-9][0]))
def cH(s):
    if s >= 1: return brentq(lambda c: np.cos((np.pi - 3*c)/2) - np.exp(-1.25*c*c), 0.05, 1.0)
    return brentq(lambda c: np.cos((np.pi - 3*s*c)/4) - np.exp(-0.625*s*(2 - s)*c*c), 0.05, np.pi/(3*s) - 1e-9)
def F(xt, xs, sw, c, d, N=12):
    nd = [(x, 4*c/d) for x in xt] + [(x, 2*c/d) for x in xs]
    return min(gammas(nd, list(sw), N))
def cstar(xt, xs, sw, d, N=12, lo=0.2, hi=3.0, it=26):
    for _ in range(it):
        mid = (lo + hi)/2
        if F(xt, xs, sw, mid, d, N) < 0: lo = mid
        else: hi = mid
    return (lo + hi)/2
def sep_ok(xt, xs, sw, d):
    p = np.sort(np.mod(np.concatenate([xt, xs, sw]), TP)); 
    return min(np.min(np.diff(p)), p[0] + TP - p[-1]) > 0.03*TP/d
if __name__ == "__main__":
    d, u, budget, seed = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]); start = sys.argv[5] if len(sys.argv) > 5 else 'seg'
    rng = np.random.default_rng(seed); h = (d - u)//2; s = 1 - u/d; ch = cH(s); ck = 'adv_%d_%d_%d_%s.json' % (d, u, seed, start)
    if os.path.exists(ck):
        J = json.load(open(ck)); xt, xs, sw, cur = np.array(J['xt']), np.array(J['xs']), np.array(J['sw']), J['cstar']
    else:
        if start == 'seg':     # tall on 2/3 of the circle, short on 1/3, each system Dirichlet on half of each region
            xt = (np.arange(h) + 0.5)*(2*TP/3)/h; xs = 2*TP/3 + (np.arange(h) + 0.5)*(TP/3)/h
            base = np.array([TP/3, 5*TP/6]); sw = np.concatenate([base] + [base + 0.011*(k+1)*(-1)**k for k in range(1, 2*u-1)])[:2*u] if u > 1 else base
            sw = np.concatenate([base, TP*rng.random(2*u - 2)])
        elif start == 'alt':
            xt = TP*np.arange(h)/h; xs = TP*(np.arange(h) + 0.5)/h; sw = TP*(np.arange(2*u) + 0.25)/(2*u) + 0.3*TP/d
        else:
            xt, xs, sw = TP*rng.random(h), TP*rng.random(h), TP*rng.random(2*u)
        while not sep_ok(xt, xs, sw, d): xt, xs, sw = xt + 0.01*rng.normal(size=h), xs + 0.01*rng.normal(size=h), sw + 0.01*rng.normal(size=2*u)
        cur = cstar(xt, xs, sw, d)
    print('d=%d u=%d s=%.4f  c_H(s)=%.5f  Boyd=%.5f  start c*=%.5f' % (d, u, s, ch, B0, cur), flush=True)
    t0 = time.time(); step = 0.5; it = 0; acc = 0
    while time.time() - t0 < budget:
        a, b, w = xt.copy(), xs.copy(), sw.copy(); r = rng.random()
        if r < 0.4: a[rng.integers(h)] += step*rng.normal()*TP/d
        elif r < 0.8: b[rng.integers(h)] += step*rng.normal()*TP/d
        elif r < 0.95: w[rng.integers(2*u)] += step*rng.normal()*TP/d
        else: a += step*rng.normal(size=h)*TP/d*0.3; b += step*rng.normal(size=h)*TP/d*0.3
        it += 1
        if not sep_ok(a, b, w, d): continue
        try:
            if F(a, b, w, cur, d) > 0:
                v = cstar(a, b, w, d, lo=max(0.2, cur - 0.2), hi=cur, it=18)
                if v < cur: cur, xt, xs, sw = v, a, b, w; acc += 1
        except np.linalg.LinAlgError: pass
        if it % 400 == 0:
            step = max(step*0.85, 0.02) if acc < 20 else step; acc = 0
            json.dump(dict(xt=list(xt), xs=list(xs), sw=list(sw), cstar=cur, d=d, u=u), open(ck, 'w'))
    json.dump(dict(xt=list(xt), xs=list(xs), sw=list(sw), cstar=cur, d=d, u=u), open(ck, 'w'))
    c24 = cstar(xt, xs, sw, d, N=24)
    print('FINAL d=%d u=%d s=%.4f: c* = %.5f (N=12), %.5f (N=24); c_H = %.5f; ratio c*/c_H = %.4f; c*/Boyd = %.4f ; iters %d %s' % (d, u, s, cur, c24, ch, c24/ch, c24/B0, it, '*** VIOLATION ***' if c24 < ch else ''), flush=True)
