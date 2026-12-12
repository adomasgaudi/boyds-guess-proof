# Float exploration (NOT rigorous): where are the inside roots when m = k?
# B_in is the degree-k Blaschke product with Schur parameters g0 = e^{-x}, gamma_1..gamma_{k-1}, gamma_k = s = +-1.
import numpy as np, sys
def blaschke(gam, s):
    p = np.array([float(s)]); q = np.array([1.0])
    for g in reversed(gam):
        zp = np.r_[0.0, p]; qq = np.r_[q, np.zeros(len(zp) - len(q))]
        p, q = g * qq + zp, qq + g * zp
    return p, q            # ascending coefficients; B = p/q
if __name__ == "__main__":
    k = int(sys.argv[1]); x = float(sys.argv[2]); G = float(sys.argv[3])
    rng = np.random.default_rng(0); lo = 9; hi = 0; amin = 9
    for t in range(20000):
        gam = [np.exp(-x)] + list(rng.uniform(-G, G, k - 1) if t % 2 else rng.choice([-G, G], k - 1))
        for s in (1, -1):
            p, q = blaschke(gam, s); r = np.roots(p[::-1]); lo = min(lo, abs(r).min()); hi = max(hi, abs(r).max())
    print('k', k, 'x', x, '|gamma_j| <=', G, ': root moduli in [%.4f, %.4f]' % (lo, hi), ' unperturbed radius %.4f' % np.exp(-x / k))
