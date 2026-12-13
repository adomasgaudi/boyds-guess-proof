# K4-TESTS test 2 driver (FLOAT).  python k4T_split_run.py m4 d G xf...   |   python k4T_split_run.py m3 d G xf...
# m4: m = k = 4.  I-box from the base LPs (n = 1..3), split into G^3 sub-boxes; per sub-box the inside-root depths are
#     sampled (both gamma_4 = +-1, as in fc_budget2 / f9_tilt.confinement) and the bound (sup_box sig I_4 + B_4(conf))/4
#     is computed with: one annulus (4), and the counted splits (2,2), (3,1), (1,3).  Also the global annulus (fc run).
# m3: m = 3, k = 4.  c_in has parameters (e^-x, g1, g2, t, eps), t = gamma_3 free in [-1,1], eps = +-1.  The t-range is
#     partitioned (finer near +-1); per cell, sup sig I_3 (affine in t) + B_3(conf) with one annulus and with (3,1), (2,2).
#     'zero remainder': g1 = g2 = 0 exactly; 'full': (I_1, I_2) box from the base LPs split into G^2 sub-boxes.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, itertools, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4T_split import SplitLP, depth_groups, L, schur_params, I_of_gamma, Im_range, blaschke
import f9_tilt
rng = np.random.default_rng(1); T0 = time.time()
def depths_of(gs):
    out = []
    for e in (1, -1):
        p, q = blaschke(gs, e); r = np.abs(np.roots(p[::-1]))
        if np.max(r) >= 1: return None
        out.append(-np.log(r))
    return out
def supF4(sig, x, lo, hi):
    return f9_tilt.supbox(4, sig, x, [-v for v in lo], list(hi), np.zeros(3))
def run_m4(d, G, xf):
    k = 4; x = xf * L * (1 - k / d); B = {}
    for n in (1, 2, 3):
        S = SplitLP(n, k, d, x)
        for sg in (1, -1): B[n, sg] = S(sg)
    lo0 = [-B[n, 1] for n in (1, 2, 3)]; hi0 = [B[n, -1] for n in (1, 2, 3)]
    S4 = SplitLP(4, k, d, x); SPL = [(4,), (2, 2), (3, 1), (1, 3)]
    def box_data(lo, hi, nr):
        pts = list(itertools.product(*[np.linspace(lo[i], hi[i], 4) for i in range(3)]))
        pts += [tuple(rng.uniform(lo[i], hi[i]) for i in range(3)) for _ in range(nr)]
        D = []
        for I in pts:
            gs = schur_params(list(I), x)
            if gs is None or any(abs(g) >= 1 for g in gs[1:]): continue
            dd = depths_of(gs)
            if dd is not None: D += dd
        return np.array(D) if D else None
    print('[%4.0fs] m4 d %d x %.2f top: I-box %s' % (time.time() - T0, d, xf, [(round(a, 3), round(b, 3)) for a, b in zip(lo0, hi0)]), flush=True)
    Dg = box_data(lo0, hi0, 3000); gg = depth_groups(Dg, SPL)
    for sig in (1, -1):
        F = supF4(sig, x, lo0, hi0); vals = {sp: S4(sig, gg[sp]) for sp in SPL}
        unc = S4(sig)
        print('   GLOBAL sig %+d: supF %.4f | no conf %.5f | ' % (sig, F, (F + unc) / 4) +
              ' | '.join('%s %s %.5f' % (sp, [(round(a, 3), round(b, 3)) for _, a, b in gg[sp]], (F + v) / 4) for sp, v in vals.items() if v is not None), flush=True)
    edges = [np.linspace(lo0[i], hi0[i], G + 1) for i in range(3)]
    res = {sig: [] for sig in (1, -1)}
    for idx in itertools.product(range(G), repeat=3):
        lo = [edges[i][idx[i]] for i in range(3)]; hi = [edges[i][idx[i] + 1] for i in range(3)]
        D = box_data(lo, hi, 300)
        if D is None: print('   box %s: no feasible sample' % (idx,), flush=True); continue
        gg = depth_groups(D, SPL)
        for sig in (1, -1):
            F = supF4(sig, x, lo, hi)
            v = {sp: S4(sig, gg[sp]) for sp in SPL}
            v = {sp: (F + b) / 4 if b is not None else None for sp, b in v.items()}
            res[sig].append((v[(4,)], idx, v, gg))
            best = min(b for b in v.values() if b is not None)
            print('   box %s sig %+d supF %.4f | one ann [%.3f,%.3f] %.5f | 2+2 %s | 3+1 %s | 1+3 %s | split gain %.5f'
                  % (idx, sig, F, gg[(4,)][0][1], gg[(4,)][0][2], v[(4,)],
                     *[('%.5f' % v[sp]) if v[sp] is not None else '-' for sp in SPL[1:]], v[(4,)] - best), flush=True)
    for sig in (1, -1):
        r = sorted(res[sig], key=lambda t: -t[0])
        mx = {sp: max(t[2][sp] if t[2][sp] is not None else -9 for t in r) for sp in SPL}
        mxbest = max(min(b for b in t[2].values() if b is not None) for t in r)
        print('   SUMMARY m4 d %d x %.2f sig %+d: max over %d boxes: one annulus %.5f, 2+2 %.5f, 3+1 %.5f, 1+3 %.5f, best split per box %.5f'
              % (d, xf, sig, len(r), mx[(4,)], mx[(2, 2)], mx[(3, 1)], mx[(1, 3)], mxbest), flush=True)
        for t in r[:4]:
            print('     binding box %s: one %.5f -> best split %.5f (gain %.5f); groups 2+2 %s, 3+1 %s' % (t[1], t[0], min(b for b in t[2].values() if b is not None),
                  t[0] - min(b for b in t[2].values() if b is not None), [(n, round(a, 3), round(b, 3)) for n, a, b in t[3][(2, 2)]],
                  [(n, round(a, 3), round(b, 3)) for n, a, b in t[3][(3, 1)]]), flush=True)
def run_m3(d, G, xf, full):
    k = 4; x = xf * L * (1 - k / d); B = {}
    for n in (1, 2):
        S = SplitLP(n, k, d, x)
        for sg in (1, -1): B[n, sg] = S(sg)
    S3 = SplitLP(3, k, d, x); SPL = [(4,), (3, 1), (2, 2)]
    tedges = [-1.0, -0.99, -0.95, -0.8, -0.5, -0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 0.9, 0.95, 0.98, 0.99, 0.995, 0.999, 1.0]
    if full:
        lo0 = [-B[1, 1], -B[2, 1]]; hi0 = [B[1, -1], B[2, -1]]
        e = [np.linspace(lo0[i], hi0[i], G + 1) for i in range(2)]
        iboxes = [([e[0][i], e[1][j]], [e[0][i + 1], e[1][j + 1]]) for i in range(G) for j in range(G)]
    else:
        iboxes = [([0.0, 0.0], [0.0, 0.0])]
    for sig in (1, -1):
        unc = S3(sig); out = []
        F_cur = f9_tilt.supbox(3, sig, x, [B[1, 1], B[2, 1]], [B[1, -1], B[2, -1]], np.zeros(2)) if full else 6 * np.sinh(x)
        for lo, hi in iboxes:
            Ipts = [(0.0, 0.0)] if not full else list(itertools.product(*[np.linspace(lo[i], hi[i], 4) for i in range(2)])) + \
                   [tuple(rng.uniform(lo[i], hi[i]) for i in range(2)) for _ in range(40)]
            G2 = []
            for I in Ipts:
                gs = schur_params(list(I), x) if full else [np.exp(-x), 0.0, 0.0]
                if gs is None or any(abs(g) >= 1 for g in gs[1:]): continue
                G2.append(gs)
            if not G2: continue
            for ta, tb in zip(tedges[:-1], tedges[1:]):
                D = []; sI = -1e9
                for gs in G2:
                    for t in np.r_[ta, tb, rng.uniform(ta, tb, 6)]:
                        sI = max(sI, sig * I_of_gamma(gs, t)[2])
                        dd = depths_of(gs + [float(np.clip(t, -1 + 1e-9, 1 - 1e-9))])
                        if dd is not None: D += dd
                if not D: continue
                gg = depth_groups(np.array(D), SPL)
                v = {sp: S3(sig, gg[sp]) for sp in SPL}
                v = {sp: (sI + b) / 3 if b is not None else None for sp, b in v.items()}
                out.append((v, sI, (ta, tb), gg, lo))
        mx = {sp: max(o[0][sp] for o in out if o[0][sp] is not None) for sp in SPL}
        print('[%4.0fs] m3 d %d x %.2f top sig %+d %s: unconfined %.5f | max over %d cells: one annulus %.5f, 3+1 %.5f, 2+2 %.5f'
              % (time.time() - T0, d, xf, sig, 'FULL (with remainder)' if full else 'ZERO REMAINDER (g1 = g2 = 0)', (F_cur + unc) / 3, len(out),
                 mx[(4,)], mx[(3, 1)], mx[(2, 2)]), flush=True)
        for o in sorted(out, key=lambda o: -o[0][(4,)])[:5]:
            print('     cell t %s I-lo %s: sup sig I_3 %.4f | one %s %.5f | 3+1 %s %.5f | 2+2 %.5f' % (o[2], np.round(o[4], 3), o[1],
                  [(round(a, 3), round(b, 3)) for _, a, b in o[3][(4,)]], o[0][(4,)], [(n, round(a, 3), round(b, 3)) for n, a, b in o[3][(3, 1)]],
                  o[0][(3, 1)], o[0][(2, 2)]), flush=True)
        for o in sorted(out, key=lambda o: -o[0][(3, 1)])[:3]:
            print('     binding for 3+1: cell t %s I-lo %s: one %.5f, 3+1 %.5f' % (o[2], np.round(o[4], 3), o[0][(4,)], o[0][(3, 1)]), flush=True)
mode = sys.argv[1]; d = int(sys.argv[2]); G = int(sys.argv[3])
for xf in map(float, sys.argv[4:]):
    if mode == 'm4': run_m4(d, G, xf)
    else:
        run_m3(d, G, xf, False); run_m3(d, G, xf, True)
