# Finite-N house of P_N(x) = Pi(x^N, x) against the two-scale formulas.
#   limit:        G_inf = (max_phi rho)^D,   rho(phi) = largest |w| with Pi(w, e^{i phi}) = 0
#   first order:  log G_1(N) = max_phi (D N + a) log rho(phi) / (N - alpha(phi)),  alpha = Re(xi w'/w), w' = -Pi_xi/Pi_w
import numpy as np, sys, pickle
def polyN(C, N):
    C = np.array(C); D = C.shape[0]-1; E = C.shape[1]-1
    p = np.zeros(D*N+E+1)
    for q in range(D+1):
        for i in range(E+1): p[q*N+i] += C[q, i]
    return np.trim_zeros(p, 'b')
def top_branch(C, n=4096):
    C = np.array(C, dtype=float); D = C.shape[0]-1; E = C.shape[1]-1
    xi = np.exp(2j*np.pi*(np.arange(n)+0.5)/n); out = []
    for s in xi:
        c = [np.polyval(C[q][::-1], s) for q in range(D+1)]          # pi_q(s)
        dc = [np.polyval(np.polyder(C[q][::-1]), s) if E > 0 else 0 for q in range(D+1)]
        r = np.roots(c[::-1]); w = r[np.argmax(np.abs(r))]
        Pw = sum(q*c[q]*w**(q-1) for q in range(1, D+1)); Pxi = sum(dc[q]*w**q for q in range(D+1))
        out.append((abs(w), (s*(-Pxi/Pw)/w).real))
    return np.array(out)
def report(C, Ns=(6, 12, 24, 48, 96)):
    C = np.array(C); D = C.shape[0]-1; a = int(np.nonzero(C[D])[0][0])
    tb = top_branch(C); rho, al = tb[:, 0], tb[:, 1]
    i0 = rho.argmax(); Ginf = rho[i0]**D
    line = 'G_inf=%.4f alpha0=%+.3f |' % (Ginf, al[i0])
    for N in Ns:
        p = polyN(C, N); d = len(p)-1
        G = np.abs(np.roots(p[::-1])).max()**d
        G1 = np.exp(((D*N+a)*np.log(rho)/(N-al)).max())
        line += ' N=%d: true %.4f, first order %.4f;' % (N, G, G1)
    return line
if __name__ == '__main__':
    rows = pickle.load(open(sys.argv[1], 'rb')); seen = set()
    for M, G, t, fl, Gr, xin, C in sorted(rows):
        key = (round(M, 5), round(G, 3), round(t, 3))
        if key in seen or G > 50: continue
        seen.add(key); print('M=%.5f t=%.3f %s\n    %s' % (M, t, C, report(C)), flush=True)
