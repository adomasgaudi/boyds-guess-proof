"""Floating-point search for radial lower bounds and auxiliary log columns."""

import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "consolidated"
sys.path.insert(0, str(BASE))

from fit import fit
from model import C, DEN, Q, ball, depth, excluded, read_pool
import numpy as np
from flint import ctx
from scipy.optimize import linprog


def diagnostics(row):
    u, alpha, h, q, anchor = (float(Q(row[key])) for key in
                              ("upper", "alpha", "tilt", "head", "anchor"))
    C0, L = float(C), row["width"]
    F, B, I = map(float, row["caps"])
    v, T = C0*u, C0*(1-u)
    K, p = 2*np.sinh(v)/u, q*np.exp(C0)/2
    ell = 1-2*p*K*anchor
    W = 1-h*u*(1-u/L)
    D = p*u*np.exp(4*v)*K*K/W
    P = K*ell*(F-I)/(alpha*D)
    inward, gradient = map(float, depth(ball(Q(row["upper"])), Q(row["alpha"])))
    w = np.unique(np.r_[np.geomspace(.0001, 1.e6, 3000), alpha, np.log(2)/u])

    def J(X):
        z = 2*L*X
        return 2*L*(z-1+np.exp(-z))/z**2

    green_factor = np.ones(len(w))
    deep = w > C0
    t = 2*C0/(w[deep]+C0)
    green_factor[deep] += np.log1p(t)/-np.log1p(-t)
    g = 2*green_factor*(np.logaddexp(u*w,-u*w)-np.log(2))
    radial = np.log1p(2*C0/w)+h/2*J(2*C0+w)+g
    trunc = np.minimum(w, alpha)
    mat = np.c_[np.ones(len(w)), w, trunc]
    res = linprog(-np.array([u,T,inward]), A_ub=mat, b_ub=radial+P*trunc,
                  bounds=[(None,None),(None,4*u),(0,None)],method="highs")
    if not res.success:
        raise ArithmeticError(res.message)
    a,b,z = res.x
    const = D*(2*C0+h/2-(1-u)*h/2*J(C0)+res.fun)
    gamma = np.asarray(row["gamma"])/DEN
    ns = np.arange(2,2+len(gamma))
    Wj = 1-h*ns*u*np.maximum(0,1-ns*u/L)
    harmonics = ((gamma**2)*ns*np.exp(4*v*(ns-1))*W/(4*(p*K/ell)*Wj)).sum()
    gap = np.exp(v)-2*np.sinh(C0)-const-K*ell*(F+(B-F)*(1-u)+p*K/ell*anchor**2+harmonics)
    row.update(radial=[f"{a-0.000003:.9f}",f"{b:.12f}",f"{z:.9f}"], radial_margin=float(gap))
    print(f"  individual radial gap {gap:+.9f}; cut {(a,b,z)}", flush=True)
    return row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ends", nargs="+", type=Q)
    parser.add_argument("--alphas", nargs="+", type=Q, default=[Q('3.65')])
    parser.add_argument("--size", type=int, default=2049)
    parser.add_argument("--degree", type=int, default=32)
    parser.add_argument("--steps", type=int, default=45)
    parser.add_argument("--save", default="probes.json")
    args = parser.parse_args()
    ctx.prec = 100
    full = set(read_pool("all"))
    for path in BASE.glob("extra*.json"):
        full.update(map(tuple,json.loads(path.read_text(encoding="utf-8"))))
    rows = []
    for u in args.ends:
        polys = [p for p in sorted(full) if excluded(p,u)]
        for alpha in args.alphas:
            row = fit(max(Q('0.1919'),u-Q('0.001')),u,alpha,7,Q('.57'),polys,args.size,
                      args.degree,args.steps,0.00001,Q('.24'),Q('.44'),alpha*u > Q('.693148'))
            rows.append(diagnostics(row))
            (HERE / args.save).write_text(json.dumps(rows, separators=(",",":"))+"\n", encoding="utf-8")


if __name__ == "__main__":
    main()
