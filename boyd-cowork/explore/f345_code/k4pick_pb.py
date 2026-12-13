# K4-PICK (AI-only, FLOAT, NOT rigorous). What the pull-back principle PB would give for k = 4.
# PB value at (d, x, sig) = 2 sinh x + LP/4, LP = certificate LP for sig O_4 with ZERO remainder and the four inside roots
# confined to the pull-back circle |z| = e^{-x/4} (annulus of width 0, f9_tilt.CertLP conf=(x/4, x/4)).
# By the pull-back identity (K4-PICK.md sec. 3) this equals 4 * (k = 1 LP at D = d/4 with its inside root at |w| = e^{-x}).
# Also printed: zero-remainder unconfined value (PB-lite), and the k = 1 LP at D = d/4 as a check of the identity.
import sys, time, numpy as np
import f9_tilt
from f9_tilt import CertLP, L
_lp0 = f9_tilt.logPhi
f9_tilt.logPhi = lambda q, r, th: np.maximum(_lp0(q, r, th), -60.0)
def row(d, xf, k=4):
    top = L * (1 - k / d); x = xf * top; t = time.time(); out = {}
    for sig in (1, -1):
        b = [0.0] * (k - 1) + [float(sig)]
        free = CertLP(k, k, d, x)(b)
        circ = CertLP(k, k, d, x, conf=(x / k, x / k))(b)
        one = CertLP(1, 1, d / k, x, conf=(x, x))([float(sig)])
        out[sig] = (2 * np.sinh(x) + free / k, 2 * np.sinh(x) + circ / k, 2 * np.sinh(x) + one)
    s = ' '.join('sig%+d: free %.4f circ %.4f k1(D) %.4f' % (sg, *v) for sg, v in out.items())
    print('d %d x/top %.2f x %.4f 2sinh %.4f | %s [%.0fs]' % (d, xf, x, 2 * np.sinh(x), s, time.time() - t), flush=True)
    return out
if __name__ == "__main__":
    ds = [int(v) for v in sys.argv[1:]] or [41, 36, 32]
    for d in ds:
        for xf in (1.0, 0.96, 0.9, 0.8):
            row(d, xf)
