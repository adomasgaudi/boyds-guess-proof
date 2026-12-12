"""From an integer reciprocal polynomial P to the cut data: needles (angle, log-height) and switch points on the circle.
Branch points of sqrt(P_2 P_4): a^2 and a^4 over the roots a, counted with multiplicity; only odd multiplicity matters on the circle.
Off the circle every a^2, a^4 (|a|>1) gets its slit (extra slits are harmless: E only has to make the root single valued)."""
import numpy as np
from zsolver import TP
def cut_data(coeffs, tol=1e-7):
    r = np.roots(coeffs); needles = []; circ = []
    for a in r:
        la = np.log(abs(a))
        if la > tol:
            needles += [(np.mod(2*np.angle(a), TP), 2*la), (np.mod(4*np.angle(a), TP), 4*la)]
        elif abs(la) <= tol:
            circ += [np.mod(2*np.angle(a), TP), np.mod(4*np.angle(a), TP)]
    circ = sorted(circ); sw = []; i = 0
    while i < len(circ):
        j = i
        while j + 1 < len(circ) and circ[j+1] - circ[i] < 1e-6: j += 1
        if (j - i + 1) % 2 == 1: sw.append(circ[i])
        i = j + 1
    if len(sw) >= 2 and sw[0] + TP - sw[-1] < 1e-6: sw = sw[1:-1]     # wrap-around coincidence (even)
    n_off = int(sum(abs(np.log(abs(a))) > tol for a in r)); d = len(coeffs) - 1
    return needles, sw, n_off/d, d*np.log(max(abs(r)))
