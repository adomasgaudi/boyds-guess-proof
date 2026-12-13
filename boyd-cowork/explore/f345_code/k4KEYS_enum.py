# K4 KEYS (float, NOT rigorous). Pull-back family: keys F(z) = R(z^4) with R in Z[w] of height <= H, degree <= Dmax,
# R(0) != 0, found by EXHAUSTIVE pricing against the current dual measure (the enumeration step of the trace-problem
# literature), alternated with the LLL generator of k4KEYS_cg2.py.  Starts from the keys of a previous run (json).
# usage: python k4KEYS_enum.py d sig rounds nt Dmax [start.json] [xf] [tag]
import sys, time, json, itertools, numpy as np, flint
from k4KEYS_lp import LP
def n_inside(f):
    # a key of degree d can equal P only if it has exactly k = 4 roots inside the unit circle
    import numpy as np
    return int(np.sum(np.abs(np.roots([int(c) for c in reversed(f.coeffs())])) < 1))
from k4KEYS_cg2 import lll_reg
from k4KEYS_lp import factors_of
from flp import L0

def enum_R(Dmax, H=1):
    """coefficient arrays (low -> high) of all R with deg in [2, Dmax], R(0) = +-1..H, lead > 0, height <= H"""
    rng = list(range(-H, H + 1))
    for D in range(2, Dmax + 1):
        mids = np.array(list(itertools.product(rng, repeat=D - 1)), dtype=np.int8)
        for c0 in [c for c in rng if c != 0]:
            for lead in [c for c in rng if c > 0]:
                arr = np.zeros((len(mids), D + 1), dtype=np.int8); arr[:, 0] = c0; arr[:, 1:D] = mids; arr[:, D] = lead
                yield arr

def price_enum(lp, Dmax, H, j=4, chunk=200000, top=400):
    w = lp.mpts ** j; m = lp.mm
    wg = np.concatenate([(lp.R1 ** j) * np.exp(1j * np.linspace(0, np.pi, 257)), (lp.r2 ** j) * np.exp(1j * np.linspace(0, np.pi, 129)),
                         np.exp(1j * np.linspace(0, np.pi, 257))])
    best = []
    for arr in enum_R(Dmax, H):
        for s in range(0, len(arr), chunk):
            A = arr[s:s + chunk].astype(float); D = A.shape[1] - 1
            Vw = np.vander(w, D + 1, increasing=True); Vg = np.vander(wg, D + 1, increasing=True)
            J = np.log(np.maximum(np.abs(A @ Vw.T), 1e-300)) @ m
            ok = J < -1e-7
            if not ok.any(): continue
            A2 = A[ok]; J2 = J[ok]
            peak = np.max(np.log(np.maximum(np.abs(A2 @ Vg.T), 1e-300)), axis=1)
            eff = J2 / np.maximum(1.0, peak)
            idx = np.argsort(eff)[:top]
            best += [(float(eff[i]), tuple(int(c) for c in A2[i])) for i in idx]
            best.sort(); best = best[:top]
    return best

def main():
    d, sig, rounds, nt, Dmax = (int(a) for a in sys.argv[1:6])
    start = sys.argv[6] if len(sys.argv) > 6 and sys.argv[6] != '-' else None
    xf = float(sys.argv[7]) if len(sys.argv) > 7 else 1.0; tag = sys.argv[8] if len(sys.argv) > 8 else ''
    lp = LP(4, 4, d, sig, nt=nt, xf=xf); lp.keys = []; seen = set()
    if start:
        for key in json.load(open(start))['keys']:
            key = tuple(key)
            if not (len(key) - 1 == d and n_inside(flint.fmpz_poly(list(key))) == 4): lp.keys.append(key); lp.addc('Q', key); seen.add(key)
    t0 = time.time(); v = lp.solve(); hist = [v]
    print('d %d sig %+d xf %.2f start keys %d: LP %.5f' % (d, sig, xf, len(lp.keys), v), flush=True)
    for rd in range(1, rounds + 1):
        added = 0
        for eff, R in price_enum(lp, Dmax, 1):
            for f in factors_of(list(R), 4):
                key = tuple(int(c) for c in f.coeffs())
                if key in seen or (f.degree() == d and n_inside(f) == 4) or f.is_cyclotomic(): continue
                if lp.J(list(key)) >= -1e-7: continue
                for kk in (key, tuple(c * (-1) ** i for i, c in enumerate(key))):
                    if kk not in seen: seen.add(kk); lp.keys.append(kk); lp.addc('Q', kk)
                added += 1
            if added >= 25: break
        # LLL generator as well (cheap subset)
        for eps in (1e-3, 3e-2, 1.0):
            for (j, D) in ((4, 12), (4, 20), (4, 32), (2, 30), (1, 45)):
                for vec in lll_reg(lp, D, j, eps):
                    if not any(vec): continue
                    for f in factors_of(vec, j):
                        key = tuple(int(c) for c in f.coeffs())
                        if key in seen or (f.degree() == d and n_inside(f) == 4) or f.is_cyclotomic(): continue
                        if lp.J(list(key)) < -1e-7 and float(np.max(lp.column_coeffs(key))) < 25:
                            seen.add(key); lp.keys.append(key); lp.addc('Q', key); added += 1
        if added == 0: print('round %d: nothing violated' % rd, flush=True); break
        v = lp.solve(); hist.append(v)
        nc = len(lp.cyc); keep = [i for i in range(len(lp.keys)) if lp.w[nc + i] > 1e-9]
        print('round %d: added %d, LP %.5f  g4(x0) %.5f  active %d  (%.0fs)' % (rd, added, v, 2 * np.sinh(lp.x0) + v / 4, len(keep), time.time() - t0), flush=True)
        lp.keys = [lp.keys[i] for i in keep]; lp.cols = lp.cols[:nc] + [lp.cols[nc + i] for i in keep]; lp.names = lp.names[:nc] + ['Q'] * len(keep)
        json.dump(dict(d=d, sig=sig, xf=xf, hist=hist, keys=[list(k) for k in lp.keys]), open('k4KEYS_enum_d%d_s%+d%s.json' % (d, sig, tag), 'w'))
        if time.time() - t0 > 480: break

if __name__ == "__main__":
    main()
