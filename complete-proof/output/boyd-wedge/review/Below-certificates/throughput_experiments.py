"""Reproduce numeric partition and radial-grid experiments without changing any row."""

import argparse
import json
import time

from generate import (Box, C, DEN, JZERO, OUTPUT, Q, SCALE, cayley, exp_box,
                      jscale, log_upper, powers, reciprocal, source_rows)
from scalars import parameters, strip_bounds, subdivide


def mixed_bound(radius, cell, sign, weights, gamma):
    n = max(len(gamma),*(len(p) for p,_ in weights))
    pw = powers(cayley(sign,radius,cell),n)
    harmonic = JZERO
    for (real,_),k in zip(pw,gamma):
        if k:
            harmonic += jscale(real,k)
    d = cell-Box.at((cell.lo+cell.hi)//2)
    fixed_top,fixed_slope = harmonic.base.hi,harmonic.slope
    pieces = []
    for coeffs,w in weights:
        r,i = JZERO,JZERO
        for (pr,pi),k in zip(pw,coeffs):
            if k:
                r += jscale(pr,k)
                i += jscale(pi,k)
        sq = r*r+i*i
        a = max(1,sq.base.hi)
        slope = Box.integer(w)*(sq.slope*reciprocal(a))
        delta = w*(log_upper(a)-log_upper(max(1,sq.current.hi)))
        fixed_top += w*log_upper(max(1,sq.current.hi))
        pieces.append((delta,slope))
    # Box slope addition is componentwise, so toggling removes the exact endpoints.
    def improve(top,slope,selected):
        for _ in range(2):
            for idx,(delta,term) in enumerate(pieces):
                sign = -1 if selected[idx] else 1
                new_slope = Box(slope.lo+sign*term.lo,slope.hi+sign*term.hi)
                new_top = top+sign*delta
                if new_top+(new_slope*d).hi < top+(slope*d).hi:
                    top,slope = new_top,new_slope
                    selected[idx] = not selected[idx]
        return top+(slope*d).hi
    direct = improve(fixed_top,fixed_slope,[False]*len(pieces))
    center_top,center_slope = fixed_top,fixed_slope
    for delta,term in pieces:
        center_top += delta
        center_slope += term
    centered = improve(center_top,center_slope,[True]*len(pieces))
    return min(direct,centered)


def coarsen(index,cap,row):
    source = json.loads((OUTPUT/f"row{index:02}_circle{cap:02}.json").read_text(encoding="utf-8"))
    y,value = map(Q,row["caps"][cap])
    radius = exp_box(-y)
    target = (2*DEN*value*SCALE).__floor__()
    weights = [(p[::-1],w) for p,w in row["weights"]]
    gamma = [0,2*DEN,*(2*g for g in row["gamma"])]
    reduced = []
    for sign,leaves in zip((-1,1),source,strict=True):
        # Try the larger dyadic cells first, then reuse the existing leaf if it is maximal.
        starts = {l:j for j,(l,_,_) in enumerate(leaves)}
        found = []
        stack = [(0,SCALE)]
        while stack:
            l,u = stack.pop()
            j = starts[l]
            if leaves[j][1]==u or mixed_bound(radius,Box(l,u),sign,weights,gamma)<=target:
                found.append((l,u))
            else:
                m=(l+u)//2
                stack.extend(((m,u),(l,m)))
        reduced.append(found)
    return sum(map(len,source)),sum(map(len,reduced))


def thin(index,row):
    caps = [tuple(map(Q,c)) for c in row["caps"]]
    scalar = json.loads((OUTPUT/f"row{index:02}_scalar.json").read_text(encoding="utf-8"))
    u0,u1 = Q(row["left"]),Q(row["upper"])
    points = [parameters(row,u,u) for u in (u0,(u0+u1)/2,u1)]
    intervals = [parameters(row,Q(a),Q(b)) for a,b,_ in scalar["u_cells"]]

    def valid(i,j):
        if j==i+1:
            return True
        y0,c0 = caps[i]
        y1,c1 = caps[j]
        for params in points:
            for k in range(1,8):
                x = y0+(y1-y0)*k/8
                if strip_bounds(row,params,y0,y1,c0,c1,x,x)<=0:
                    return False
        for params in intervals:
            def validate(l,r):
                gap = strip_bounds(row,params,y0,y1,c0,c1,l,r)
                return gap if gap>0 else None
            try:
                subdivide(y0,y1,validate,12)
            except ArithmeticError:
                return False
        return True

    # Never remove the exterior, unit, or innermost circles.
    kept = [0,1]
    while kept[-1]<len(caps)-1:
        i = kept[-1]
        j = next(j for j in range(len(caps)-1,i,-1) if valid(i,j))
        kept.append(j)
    weights = []
    for j in range(len(caps)):
        cells = json.loads((OUTPUT/f"row{index:02}_circle{j:02}.json").read_text(encoding="utf-8"))
        weights.append(sum(map(len,cells)))
    return kept,sum(weights),sum(weights[j] for j in kept)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows",nargs="+",type=int,default=[1,65])
    parser.add_argument("--caps",nargs="+",type=int,default=[1,62,63])
    parser.add_argument("--skip-coarsen",action="store_true")
    parser.add_argument("--skip-thin",action="store_true")
    args = parser.parse_args()
    rows = source_rows()
    for i in args.rows:
        row = rows[i-1]
        for cap in ([] if args.skip_coarsen else args.caps):
            start = time.monotonic()
            baseline,reduced = coarsen(i,cap,row)
            print(f"row {i:02} cap {cap:02}: mixed bounds {baseline} to {reduced} cells "
                  f"in {time.monotonic()-start:.2f} s (Python experiment)",flush=True)
        if not args.skip_thin:
            start = time.monotonic()
            kept,baseline,reduced = thin(i,row)
            print(f"row {i:02}: thin grid {len(row['caps'])} to {len(kept)} caps, "
                  f"{baseline} to {reduced} retained circle cells in {time.monotonic()-start:.2f} s "
                  f"(Python experiment, retained indices {kept})",flush=True)


if __name__ == "__main__":
    main()
