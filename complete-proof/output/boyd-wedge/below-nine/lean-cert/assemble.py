"""Fit, join, sparsify and thin a full cover of the Boyd ratio range."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import json
from pathlib import Path

from certify import frozen, verify_row
from optimize import POOL, Q, SOURCE, ctx, fit, raise_caps, template_for
from scout import count_row


def thin(row):
    """Keep the fewest caps supported by verified joins on a fixed u partition."""
    l,u = Q(row["left"]),Q(row["upper"])
    caps = [(Q(y),Q(b)) for y,b in row["caps"][1:]]
    for k in (8,32,128):
        windows = [(l+(u-l)*i/k,l+(u-l)*(i+1)/k) for i in range(k)]
        if all(frozen.inward_ok(a,b,row,caps) for a,b in windows):
            break
    else:
        return row
    # Check each interior chord independently from the common tail.
    steps = {0:[]}
    for j in range(1,len(caps)):
        for i in sorted(steps,key=lambda i:(len(steps[i]),i)):
            test = [caps[i],caps[j],*caps[j+1:]] if j<len(caps)-1 else [caps[i],caps[j]]
            if j==i+1 or all(frozen.inward_ok(a,b,row,test) for a,b in windows):
                steps[j] = [*steps[i],j]
                break
    keep = [0,1,*[j+1 for j in steps[len(caps)-1]]]
    return row | {"caps":[row["caps"][j] for j in keep]}


def compact(left,upper,pool):
    template = template_for(upper)
    if upper<=Q(".192"):
        depths = list(map(Q,"0,.25,.49,.95,2.4".split(",")))
        choices = [(7,Q(".57"),Q(".24"),lim) for lim in (8,11,14,24)]
    else:
        depths = list(map(Q,"0,.105,.18,.245,.31,.375,.445,.52,.62,.75,.93,1.22,1.73,2.65".split(",")))
        choices = [(L,h,anchor,lim) for L,h,anchor in ((6,Q(".665"),Q(".30")),
                                                      (7,Q(".57"),Q(".30")),
                                                      (7,Q(".57"),Q(".24")))
                   for lim in (13,24,63)]
    possible = []
    for L,h,anchor,lim in choices:
        options = dict(degree=10,fixed_gamma=True,size=385,reserve=.00027,
                       width=L,tilt=h,anchor=anchor,degree_limit=lim,pool=pool,
                       grid_scale=2,iterations=25)
        row,gap = fit(left,upper,template,depths,(.00009,.00006,.000045),**options)
        if gap>.00012:
            possible.append((row,gap,options))
    possible.sort(key=lambda result:result[1],reverse=True)
    results = []
    for row,gap,options in possible[:5]:
        for spend,penalty in ((.65,.00018),(1.05,.000035)):
            pads = (.00009+spend*gap,.00006+.20*gap,.000045+.10*gap)
            candidate,margin = fit(left,upper,row,depths,pads,**options,
                                   penalty=penalty,cost_weighted=True,digits=6)
            if margin<.000055:
                continue
            raise_caps(candidate,[.000052,.000045]+[.00003]*(len(depths)-1))
            cells = count_row(candidate)
            if sum(cells)<float("inf"):
                results.append((sum(cells),margin,candidate))
    for cells,margin,row in sorted(results,key=lambda result:result[0]):
        try:
            verify_row(row,requested_floor=Q(f"{max(.000008,margin*.30):.10f}"),scalar_only=True)
        except ArithmeticError:
            continue
        row = thin(row)
        cell_count = sum(count_row(row))
        print(f"[{left}, {upper}] accepted {len(row['caps'])} caps, "
              f"{len(row['weights'])} active, ~{cell_count} cells",flush=True)
        return row
    return None


def segment(task):
    first,last,pool = task
    ctx.prec = 160
    l,u = Q(SOURCE[first]["left"]),Q(SOURCE[last]["upper"])
    row = compact(l,u,pool)
    if row:
        return [row]
    if first==last:
        print(f"[{l}, {u}] retained frozen column and trimmed caps",flush=True)
        return [thin(SOURCE[first])]
    split = (first+last)//2
    return segment((first,split,pool))+segment((split+1,last,pool))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--priced",type=Path)
    parser.add_argument("--jobs",type=int,default=5)
    parser.add_argument("--ends",type=int,nargs="+",default=[
        3,5,7,9,10,13,16,18,20,22,24,26,28,30,33,35,38,41,44,47,50,53,56,59,61,63,65])
    args = parser.parse_args()
    pool = POOL if args.priced is None else sorted(set(POOL).union(
        map(tuple,json.loads(args.priced.read_text(encoding="utf-8")))))
    bounds = [0,*args.ends]
    rows = []
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        for result in executor.map(segment,[(a,b-1,pool) for a,b in zip(bounds,bounds[1:])]):
            rows.extend(result)
            args.out.write_text(json.dumps(rows,separators=(",",":"))+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
