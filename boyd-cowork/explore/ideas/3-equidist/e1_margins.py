# Idea area 3 (potential theory / arithmetic equidistribution): margins of the explicit
# equidistribution inequalities in the top-frequency budget of INSIGHT-A sec. 4:
#     need   2 sinh(x) + B_k/k + rem_k/k < 1   at every x; we evaluate at x = x0 = LB (1 - k/d) (all
#     outer roots on the house circle) and drop rem >= 0, so every number below is a LOWER bound for
#     the margin of the method ("margin >= 1" => dead end).
# Float only. Python 3, numpy/scipy.
import numpy as np
from scipy.optimize import minimize_scalar, brentq
THETA = brentq(lambda t: t**3 - t - 1, 1.3, 1.4)
LB = 1.5 * np.log(THETA)                     # 0.42180696

def top(k, d):
    x0 = LB * (1 - k / d); t0 = LB / d
    return x0, t0

# ---- E1: smoothed discriminant energy at frequency k (FRL / Petsche / Bilu-quantitative form) ----
# Test function phi = Re z^k on |z| <= R = e^{t0}, R^{2k} Re z^{-k} outside: D(phi) = k R^{2k},
# Lip(phi) <= k R^{k} (1+eps)^k.  mu = (1/d) sum delta_{roots}, mu_eps = each root smeared on a circle of
# radius eps.  I(mu_eps - lam) <= (2 x0 + log(1/eps) - rho)/d + 2 eps   (|disc| >= e^{rho d}; rho = 0 is
# |disc| >= 1, rho = log 22.3 is Odlyzko's asymptotic totally complex bound [C?], optimistic at d = 41).
# |sum_all phi(a)| <= d sqrt(D I) + d Lip eps ;  at the top all outer roots have |a| = R, so
# |sum_out cos k th| = R^{-k} |sum_out phi| <= R^{-k} (|sum_all phi| + k);  O_k = 2 sinh(k t0) sum_out cos.
def E1(k, d, rho=0.0, ideal=False):
    x0, t0 = top(k, d); R = np.exp(t0)
    D = k * R**(2 * k)
    def Wall(le):                                  # le = log(1/eps)
        eps = np.exp(-le)
        if ideal:                                  # no diagonal loss at all (Lambda = 0, eps -> 0)
            return d * np.sqrt(D * 2 * x0 / d)
        I = max((2 * x0 + le - rho) / d + 2 * eps, 0.0)
        return d * np.sqrt(D * I) + d * k * R**k * (1 + eps)**k * eps
    r = minimize_scalar(Wall, bounds=(0.0, 60.0), method='bounded')
    W = r.fun
    Ok = 2 * np.sinh(k * t0) * R**(-k) * (W + k)
    return 2 * np.sinh(x0) + Ok / k, r.x

# ---- E2: Erdos-Turan with Soundararajan's constant 8/pi [C?] + Koksma (V(cos k th) = 4k) ----
# |N(arc)/d - l/2pi| <= (8/pi) sqrt(log(||P||_inf / sqrt|a0 ad|)/d); optimistic log R = log sqrt 3
# (non-reciprocal => >= 3 nonzero coefficients => ||P||_inf >= ||P||_2 >= sqrt 3).
def E2(k, d, logR=0.5 * np.log(3)):
    x0, t0 = top(k, d)
    Dsc = (8 / np.pi) * np.sqrt(logR / d)
    Ok = 2 * np.sinh(k * t0) * (4 * k * d * Dsc + k)
    return 2 * np.sinh(x0) + Ok / k

def kmax(f, d, **kw):
    """largest k with f(k, d) < 1 (top-x necessary condition)."""
    best = 0
    for k in range(1, d // 3 + 1):
        v = f(k, d, **kw); v = v[0] if isinstance(v, tuple) else v
        if v < 1: best = k
    return best

if __name__ == '__main__':
    print('LB =', LB, ' 2 sinh LB =', 2 * np.sinh(LB), ' theta^-1/2 =', THETA**-0.5)
    for (k, d) in [(4, 41), (5, 60), (4, 100), (10, 1000)]:
        e1, le = E1(k, d); e1o, _ = E1(k, d, rho=np.log(22.3)); e1i, _ = E1(k, d, ideal=True)
        print(f'(k,d)=({k},{d}): x0={top(k,d)[0]:.4f} 2sinh x0={2*np.sinh(top(k,d)[0]):.4f} | '
              f'E1 honest={e1:.3f} (log1/eps={le:.1f})  E1+Odlyzko={e1o:.3f}  E1 ideal(Lambda=0)={e1i:.4f}  '
              f'E2 ET={E2(k,d):.3f}')
    print('\nlargest k passing at the top (necessary condition only):')
    for d in [41, 60, 100, 300, 1000, 3000, 10000, 30000]:
        ki = kmax(lambda k, d: E1(k, d, ideal=True), d)
        kh = kmax(lambda k, d: E1(k, d), d) if d <= 10000 else None
        ko = kmax(lambda k, d: E1(k, d, rho=np.log(22.3)), d) if d <= 10000 else None
        ke = kmax(E2, d) if d <= 10000 else None
        print(f'd={d:6d}: E1 ideal k<={ki} (k/d={ki/d:.4f}); E1 honest k<={kh}; E1+Odl k<={ko}; E2 k<={ke}'
              + (f'  honest*log(d)/d={kh*np.log(d)/d:.4f}' if kh else ''))
    # ideal linear constant: solve 2 sinh(LB(1-c)) + (2 sinh(c LB) e^{-c LB}/c)(sqrt(2 c LB (1-c)) e^{c LB} + c) = 1
    g = lambda c: 2*np.sinh(LB*(1-c)) + 2*np.sinh(c*LB)*np.exp(-c*LB)/c*(np.sqrt(2*c*LB*(1-c))*np.exp(c*LB) + c) - 1
    c = brentq(g, 1e-4, 0.3); print(f'\nE1 ideal, d->inf: k <= c d with c = {c:.5f} = 1/{1/c:.1f}')
