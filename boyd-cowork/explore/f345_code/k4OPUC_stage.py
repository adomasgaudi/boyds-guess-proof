# k4OPUC staged rational design (float, NOT rigorous), single degree d, m = k = 4.
# Per g-box: certificates (c_q, beta) designed by the box LP at design points x0 = f*top, f in DES; weights rounded
# (c_q down to 1e-5, beta to 1e-4); then the constants are recomputed as sups on a FINE theta grid:
#   Bn = max W(e^{i th}) (>= 0),  M1 = max [sig h_4 + beta.h + W(e^tau e^{i th})],  C + D u >= max W(e^{-u} e^{i th}), u = u1, u2,
# and the bound at x is  [ M1 x/tau + Bn (N - x/tau) + C k + D x + sup_box(sig I_4 + beta.I)(x) ] / 4,  minimised over designs.
# Validity of this form for every L <= L0 at a single degree: outer roots lie in 1 <= |z| <= e^{L0/d} and are swept to the
# two circles (balayage; log|key| subharmonic, h_n harmonic), inside roots swept to the annulus circles; see K4-OPUC.md s.6.
# The annulus for x is taken over [x - dx/2, x + dx/2] (dx = x-grid spacing).  x grid: XG * top.
# python k4OPUC_stage.py d sig target minw tmax [keyfiles via K4OPUC_KEYS]
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, time, itertools
from k4OPUC_box import BoxLP
from k4OPUC_lp import logPhi, cin_data, L0
DES = (1.0, 0.93, 0.7)
XG = np.round(np.arange(0.85, 1.0001, 0.025), 4)   # below 0.85 top the ideal values are < 0.96 (design point 0.7: 0.88)
NTF = 12000
class Stage:
    def __init__(self, d, sig):
        self.d, self.sig = d, sig
        self.B = {f: BoxLP(d, sig, f) for f in DES}
        B = self.B[1.0]; self.tau = B.tau; self.N = B.N; self.top = B.x
        self.TH = (np.arange(NTF) + 0.5)*np.pi/NTF
        self.qs = [q for q in B.keys if not isinstance(q, str)]; self.extra = B.extra
        self.G0 = self.mat(1.0); self.GR = self.mat(np.exp(self.tau)); self._Gu = {}
        self.h = {n: 2*np.sinh(n*self.tau)*np.cos(n*self.TH) for n in range(1, 5)}
    def mat(self, r):
        F = np.array([logPhi(q, r, self.TH) for q in self.qs]).T
        if self.extra:
            z = r*np.exp(1j*self.TH)
            E = np.array([np.log(np.maximum(np.abs(np.polynomial.polynomial.polyval(z, np.array(c, float))), 1e-300)) for c in self.extra]).T
            F = np.hstack([F, E])
        return np.maximum(F, -60.0)
    def Gu(self, u):
        u = round(u, 5)
        if u not in self._Gu: self._Gu[u] = self.mat(np.exp(-u))
        return self._Gu[u]
    def annulus(self, lo, hi, x1, x2, pad=0.002):
        B = self.B[1.0]; us_lo = []; us_hi = []
        for x in (x1, 0.5*(x1 + x2), x2):
            dep = lambda g: -np.log(np.abs(cin_data(x, g, self.sig, 4)[0]))
            a, _ = B.maxbox(lambda g: -dep(g).min(), lo, hi, ngrid=3, nrand=60); b, _ = B.maxbox(lambda g: dep(g).max(), lo, hi, ngrid=3, nrand=60)
            us_lo.append(-a); us_hi.append(b)
        return max(1e-4, min(us_lo) - pad), max(us_hi) + pad
    def box(self, lo, hi):
        sig = self.sig; B1 = self.B[1.0]
        certs = []; ideal = {}
        for f in DES:
            # design: the box LP at x0 = f*top (its annulus is at x0 only; the constants are recomputed below)
            v, (u1, u2), beta = self.B[f].box(lo, hi)
            if v is None: continue
            c = self.B[f]._last_c
            ideal[f] = v
            c = np.floor(np.maximum(c, 0)*1e5)/1e5; beta = np.round(beta, 4)
            W0 = self.G0 @ c; WR = self.GR @ c
            Bn = max(0.0, W0.max())
            M1 = (sig*self.h[4] + sum(beta[j]*self.h[j+1] for j in range(3)) + WR).max()
            certs.append((f, c, beta, Bn, M1))
        if not certs: return None, None, None
        worst = -9; wx = None; dx = 0.025*self.top
        for xr in XG:
            x = xr*self.top
            if 4*np.sinh(x) < 1: continue
            u1, u2 = self.annulus(lo, hi, max(x - dx/2, 1e-3), min(x + dx/2, self.top))
            best = 9
            for f, c, beta, Bn, M1 in certs:
                m1 = (self.Gu(u1) @ c).max(); m2 = (self.Gu(u2) @ c).max()
                D = (m2 - m1)/(u2 - u1); C = m1 - D*u1          # C + D u through both maxima (minimal for k C + D x)
                cert = M1*x/self.tau + Bn*(self.N - x/self.tau) + C*4 + D*x
                fI = lambda g: float(sig*cin_data(x, g, sig, 4)[1][3] + np.dot(beta, cin_data(x, g, sig, 4)[1][:3]))
                s, _ = B1.maxbox(fI, lo, hi, ngrid=3, nrand=60)
                best = min(best, (cert + s)/4)
            if best > worst: worst, wx = best, xr
        return worst, wx, ideal
if __name__ == "__main__":
    d, sig, T, minw, tmax = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5])
    S = Stage(d, sig); T0 = time.time()
    stack = [([-1.0]*3, [1.0]*3)]; done = []; n = 0
    while stack:
        lo, hi = stack.pop(); n += 1
        v, wx, ideal = S.box(lo, hi)
        w = max(h - l for l, h in zip(lo, hi))
        if v is not None and v < T: done.append((v, wx, lo, hi, 'ok', ideal)); continue
        if w <= minw or time.time() - T0 > tmax: done.append((9 if v is None else v, wx, lo, hi, 'LEAF>T', ideal)); continue
        j = int(np.argmax([h - l for l, h in zip(lo, hi)])); mid = 0.5*(lo[j] + hi[j])
        a = list(hi); a[j] = mid; b = list(lo); b[j] = mid; stack += [(lo, a), (b, hi)]
    bad = [t for t in done if t[4] != 'ok']
    print('STAGED d %d sig %+d target %.4f minw %.4f keys %s: %d boxes evaluated, %d leaves, %d not below target, time %.0fs'
          % (d, sig, T, minw, os.environ.get('K4OPUC_KEYS', 'cyclotomic'), n, len(done), len(bad), time.time() - T0), flush=True)
    for v, wx, lo, hi, s, ideal in sorted(done, key=lambda t: -t[0])[:8]:
        print('  staged %.5f at x/top %s %s box %s..%s ; ideal LP at design points %s' % (v, wx, s, np.round(lo, 4), np.round(hi, 4),
              {f: round(val, 5) for f, val in (ideal or {}).items()}), flush=True)
