"""Price integer auxiliary factors on the active circle constraints."""
from concurrent.futures import ProcessPoolExecutor
import argparse
import json
from pathlib import Path

import numpy as np
from flint import fmpz_mat

from optimize import POOL, Q, ctx, eligible, factor, fit, template_for


def new_columns(support, existing, upper):
    points = support["points"]
    weights = support["mass"]/sum(support["mass"])
    found = {}
    for degree in (8,10,12,14,17,20,24,28,34):
        for width in (.002,.01,.025):
            samples = (points*np.exp(1j*width*np.arange(-1,2)[:,None])).ravel()
            vals = samples[None,:]**np.arange(degree+1)[:,None]
            mass = np.tile(weights,3)
            potential = np.log(np.maximum(abs(samples[:,None]-points),1/degree))@weights
            for tilt in (0.,.75,1.5):
                scale = 10**8*np.sqrt(mass)*np.exp(-tilt*degree*potential)
                matrix = np.rint(np.c_[vals.real*scale,vals.imag*scale])
                rows = [[*map(int,id_row),*map(int,data)]
                        for id_row,data in zip(np.eye(degree+1),matrix)]
                short = fmpz_mat(rows).lll().tolist()[:14]
                for vector in short+[[a+b for a,b in zip(short[0],x)] for x in short[1:8]]:
                    desc = tuple(map(int,reversed(vector[:degree+1])))
                    index = next((i for i,c in enumerate(desc) if c),degree)
                    p = desc[index:]
                    if len(p)<2 or max(map(abs,p))>1500:
                        continue
                    if p[0]<0:
                        p = tuple(-c for c in p)
                    if p in existing or p in found:
                        continue
                    cost = float(np.log(np.maximum(abs(np.polyval(p,samples)),1e-100))@mass/3)
                    if cost<-.00001:
                        found[p] = cost
    return {f for p in sorted(found,key=found.get)[:175] for f in factor(p)
            if f not in existing and eligible(f,upper,upper==Q(1,3))}


def run(task):
    l,r = task
    ctx.prec = 100
    depths = list(map(Q,"0,.14,.23,.30,.37,.45,.54,.67,.91,1.4,2.6".split(",")))
    template = template_for(r)
    options = dict(degree=8,fixed_gamma=True,size=385,reserve=.00010,
                   width=6,tilt=Q(".665"),anchor=Q(".30"))
    pool = set(POOL)
    gaps = []
    for iteration in range(4):
        support = {}
        row,gap = fit(l,r,template,depths,pool=sorted(pool),support=support,**options)
        gaps.append(float(gap))
        if iteration==3:
            break
        columns = new_columns(support,pool,r)
        if not columns:
            break
        pool.update(columns)
    print(f"[{l}, {r}] {len(pool)-len(POOL)} new factors, sampled margins {gaps}",flush=True)
    return sorted(pool.difference(POOL))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--intervals",nargs="+",required=True)
    parser.add_argument("--save",type=Path,required=True)
    args = parser.parse_args()
    with ProcessPoolExecutor(max_workers=4) as executor:
        pools = executor.map(run,[tuple(map(Q,pair.split(","))) for pair in args.intervals])
        added = set()
        for pool in pools:
            added.update(pool)
            args.save.write_text(json.dumps(sorted(added),separators=(",",":"))+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
