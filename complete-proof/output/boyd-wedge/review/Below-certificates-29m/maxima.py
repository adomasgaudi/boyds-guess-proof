"""Numerical circle maxima of V on every cap circle (float64 sampling + refinement)."""
import json, sys
import numpy as np
from fractions import Fraction as Q
from cellcount import ROWS
DEN = 10**8


def V(row, r, th):
    z = r * np.exp(1j * th)
    out = np.real(z)
    for j, g in enumerate(row["gamma"], 2):
        out = out + g / DEN * np.real(z ** j)
    for p, w in row["weights"]:
        out = out + w / DEN * np.log(np.abs(np.polyval(p, z)))
    return out


def cmax(row, y):
    r = float(np.exp(-float(Q(y))))
    th = np.linspace(0, np.pi, 1 << 16)
    v = V(row, r, th)
    i = int(np.argmax(v))
    best = v[i]
    a, b = th[max(i - 2, 0)], th[min(i + 2, len(th) - 1)]
    fine = np.linspace(a, b, 4001)
    return max(best, float(V(row, r, fine).max()))


if __name__ == "__main__":
    out = []
    for row in ROWS:
        out.append([[str(y), str(c), cmax(row, y)] for y, c in row["caps"]])
    json.dump(out, open("maxima.json", "w"), indent=1)
    for i, r in enumerate(out, 1):
        print(i, " ".join(f"{float(c)-m:.4f}" for _, c, m in r))
