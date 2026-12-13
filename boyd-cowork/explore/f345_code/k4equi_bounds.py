"""K4-EQUI (12 Dec 2026): what explicit quantitative equidistribution gives for the m = 4 term at k = 4.

Float only [N]. Model point: x = top, i.e. all N = d - k outer roots on |z| = R = e^tau, tau = L_B/d,
L_B = (3/2) log theta. There O_4 = 2 sinh(4 tau) * S4, S4 = sum_outer cos(4 theta_j) (after rotation), and the
m = 4 term with zero remainder is  T = 2 sinh(x_top) + 2 sinh(4 tau) |S4| / 4.

For each equidistribution input we compute the best bound on |S4| it implies and the resulting T.
"""
import numpy as np

theta = np.real([r for r in np.roots([1, 0, -1, -1]) if abs(r.imag) < 1e-12][0])
LB = 1.5 * np.log(theta)
k = 4


def setup(d):
    tau = LB / d
    N = d - k
    x = N * tau
    return tau, N, x


def term(d, S4):
    tau, N, x = setup(d)
    return 2 * np.sinh(x) + 2 * np.sinh(4 * tau) * S4 / 4


def S4_needed(d, target):
    tau, N, x = setup(d)
    return (target - 2 * np.sinh(x)) * 4 / (2 * np.sinh(4 * tau))


# (a) Erdos-Turan type (Carneiro et al. 2021 constant 4/sqrt(pi); Soundararajan 8/pi; Ganelius 2.5619; ET 16)
#     count discrepancy D <= C sqrt(d h(P)), h(P) = mean of log^+|P| on |z|=1 >= log M = x (Jensen).
#     Most optimistic admissible input h = x.  Koksma on the circle: |sum_all cos(4 th)| <= 2 * 4 * D
#     (superlevel sets of cos(4 th - phi) are 4 arcs, t ranges over [-1, 1]); outer part: + k.
def S4_ET(d, C):
    tau, N, x = setup(d)
    D = C * np.sqrt(d * x)
    return min(8 * D + k, N)


# (b) Discriminant energy (the input behind Bilu / Petsche / Favre-Rivera-Letelier), explicit form of fp_IDEAS 1.1:
#     h(th) = 0.5 log((R-1)^2 + 4 R^2 sin^2(th/2)) majorises log|a_i - a_j| for radii in [1, R];
#     Fourier h = b0 + sum b_n cos(n th), b_n <= 0.  |disc| >= 1 gives
#     sum_n |b_n| S_n^2 <= b0 N^2 - N h(0) + E_in,   so  S4^2 <= (b0 N^2 - N log(R - 1) + E_in) / |b_4|.
def fourier_h(R, nmax=8, M=1 << 16):
    th = 2 * np.pi * np.arange(M) / M
    h = 0.5 * np.log((R - 1) ** 2 + 4 * R ** 2 * np.sin(th / 2) ** 2)
    c = np.fft.rfft(h).real / M
    b0 = c[0]
    b = 2 * c[1:nmax + 1]
    return b0, b


def S4_disc(d, E_in):
    tau, N, x = setup(d)
    R = np.exp(tau)
    b0, b = fourier_h(R)
    rhs = b0 * N * N - N * np.log(R - 1) + E_in
    return min(np.sqrt(rhs / abs(b[3])), N)


# (c) Res(P, P*) != 0 (Arakelov-type pairing of P with its reciprocal; no diagonal term).  At the top, exactly
#     sum_{i,j outer} log|1 - a_i a_j| = 2 N^2 tau - sum_n R^{-2n} S_n^2 / n, so
#     S4^2 <= 4 R^8 (2 N^2 tau + E_mixed).
def S4_res(d, E_mixed):
    tau, N, x = setup(d)
    R = np.exp(tau)
    return min(np.sqrt(4 * R ** 8 * (2 * N * N * tau + E_mixed)), N)


def boyd_check():
    # x^12 + x^8 - 1: k = 4, d = 12, N = 8, x = log theta: the tightness case.
    P = np.zeros(13); P[0] = 1; P[4] = 1; P[12] = -1
    r = np.roots(P)
    out = r[np.abs(r) > 1]
    inn = r[np.abs(r) < 1]
    S4 = np.sum(np.cos(4 * np.angle(out)))
    x = np.sum(np.log(np.abs(out)))
    tau = np.log(np.abs(out[0]))
    O4 = np.sum(2 * np.sinh(4 * np.log(np.abs(out))) * np.exp(-4j * np.angle(out)))
    # Res(P,P*) energy pieces
    allr = r
    E_tot = np.sum(np.log(np.abs(1 - np.outer(allr, allr))))
    E_oo = np.sum(np.log(np.abs(1 - np.outer(out, out))))
    E_mixed = E_tot - E_oo
    N = len(out)
    lhs = sum(np.exp(-2 * n * tau) * np.sum(np.cos(n * np.angle(out))) ** 2 / n for n in range(1, 400))
    print(f"Boyd x^12+x^8-1: N={N} x={x:.6f} (log theta={np.log(theta):.6f}) S4_out={S4:.4f} |O4|/4={abs(O4)/4:.4f}"
          f" 2sinh x + |O4|/4 = {2*np.sinh(x)+abs(O4)/4:.6f}")
    print(f"  log|Res(P,P*)| = {E_tot:.6f}; outer-outer = {E_oo:.4f}; 2N^2 tau - sum R^-2n S_n^2/n = {2*N*N*tau - lhs:.4f};"
          f" E_mixed = {E_mixed:.4f}")
    Rr = np.exp(tau)
    print(f"  Res bound on |S4| with true E_mixed: {np.sqrt(4*Rr**8*(2*N*N*tau+E_mixed)):.4f}; with E_mixed=0:"
          f" {np.sqrt(4*Rr**8*(2*N*N*tau)):.4f}; actual {abs(S4):.4f}")
    # discriminant budget at Boyd
    b0, b = fourier_h(Rr)
    print(f"  disc bound on |S4| (E_in=0): {np.sqrt((b0*N*N - N*np.log(Rr-1))/abs(b[3])):.3f};"
          f" log|disc| = {np.sum(np.log(np.abs(np.subtract.outer(r, r))+np.eye(12))):.3f}")
    # Soundararajan-type h(P)
    th = 2 * np.pi * np.arange(1 << 14) / (1 << 14)
    v = np.abs(np.polyval(P, np.exp(1j * th)))
    hP = np.mean(np.maximum(np.log(v), 0))
    print(f"  h(P) = mean log^+|P| = {hP:.4f} (>= x = {x:.4f}); ET-type count-discrepancy bound 2.2567 sqrt(d h) ="
          f" {2.2567*np.sqrt(12*hP):.3f}")


if __name__ == "__main__":
    boyd_check()
    print()
    print(" d | N | tau | x_top | 2sinh x | S4 needed T<.993 | T<1 | ET(4/sqrtpi,h=x) T | disc E=0: S4, T |"
          " disc E=fp: S4, T | Res E=0: S4, T | Res E=fp: S4, T")
    for d in [32, 36, 41, 44, 60, 100, 200, 1000]:
        tau, N, x = setup(d)
        sET = S4_ET(d, 4 / np.sqrt(np.pi))
        Efp_disc = 2 * k * N * tau + k * (k - 1) * np.log(2)
        Efp_res = k * k * np.log(2) + 2 * k * N * tau
        sd0, sd1 = S4_disc(d, 0.0), S4_disc(d, Efp_disc)
        sr0, sr1 = S4_res(d, 0.0), S4_res(d, Efp_res)
        print(f"{d:4d} {N:3d} {tau:.5f} {x:.4f} {2*np.sinh(x):.4f} | {S4_needed(d,.993):6.2f} {S4_needed(d,1.0):6.2f} |"
              f" {sET:5.1f} {term(d,sET):.3f} | {sd0:5.2f} {term(d,sd0):.4f} | {sd1:5.2f} {term(d,sd1):.4f} |"
              f" {sr0:5.2f} {term(d,sr0):.4f} | {sr1:5.2f} {term(d,sr1):.4f}")
    # crossing degree for Res E=0 and disc E=0 (T < 1)
    for name, f in [("Res E=0", lambda d: S4_res(d, 0.0)), ("disc E=0", lambda d: S4_disc(d, 0.0)),
                    ("Res E=fp", lambda d: S4_res(d, k * k * np.log(2) + 2 * k * (d - k) * LB / d))]:
        bad = [d for d in range(13, 5000) if term(d, f(d)) >= 1]
        print(f"last d in [13, 5000) with T >= 1 at the top: {name}: {max(bad) if bad else None}")
    # LP comparison at d = 41: B_4/4 = 0.217 (BOYD-F345 / fp_IDEAS) expressed as an equivalent |S4|
    tau, N, x = setup(41)
    print(f"LP B_4/4 = 0.217 at d=41 <-> equivalent |S4| = {0.217*4/(2*np.sinh(4*tau)):.2f}")
    # Res with Boyd's own E_mixed (5.624) as a realistic inner allowance
    for d in [32, 36, 41]:
        s4 = S4_res(d, 5.624); print(f"Res, E_mixed = 5.624 (Boyd value): d={d} S4<={s4:.2f} T={term(d,s4):.4f}")
