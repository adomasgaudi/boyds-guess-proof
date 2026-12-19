"""Verify exact Boyd rows and count the existing fixed-point Cayley cells."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import csv
import importlib.util
import json
from pathlib import Path
import sys

from flint import ctx

HERE = Path(__file__).resolve().parent
REVIEW = HERE.parents[1] / "review" / "Below-certificates"
sys.path.insert(0,str(REVIEW))
spec = importlib.util.spec_from_file_location(
    "frozen_checker", HERE.parent / "proximity" / "certify.py")
frozen = importlib.util.module_from_spec(spec)
spec.loader.exec_module(frozen)
from model import C, DEN, Q, ball, excluded, factor
from verify import check_head, circle, require
from generate import Box, SCALE, exp_box, estimate
from throughput_experiments import mixed_bound

START, END = Q(1,9), Q(1,3)


def global_cap(radius, gamma, weights):
    """Triangle bound for the harmonic and auxiliary polynomials."""
    harmonic = sum(ball(abs(g))*radius**j for j,g in enumerate(gamma,2))
    return radius+harmonic+sum(ball(w)*sum(abs(a)*radius**j
        for j,a in enumerate(reversed(p))).log() for p,w in weights)


def cayley_count(row, depth, cap, mixed=False):
    """Regenerate the dyadic partition directly, without frozen witnesses."""
    radius = exp_box(-depth)
    target = (2*DEN*cap*SCALE).__floor__()
    weights = [(p[::-1],w) for p,w in row["weights"]]
    gamma = [0,2*DEN,*(2*g for g in row["gamma"])]
    cells = 0
    for sign in (-1,1):
        stack = [(0,SCALE,0)]
        while stack:
            low,high,level = stack.pop()
            x = Box(low,high)
            bound = min(estimate(radius,x,sign,weights,gamma))
            if mixed and bound > target:
                bound = mixed_bound(radius,x,sign,weights,gamma)
            if bound <= target:
                cells += 1
                continue
            require(level<24,("Cayley subdivision",depth,low,high))
            mid = (low+high)//2
            stack.extend(((low,mid,level+1),(mid,high,level+1)))
    return cells


def verify_row(row, index=0, counts="none", requested_floor=Q(0), scalar_only=False,
               floor_fraction=Q(0)):
    ctx.prec = 160
    l,U = Q(row["left"]),Q(row["upper"])
    require(START <= l < U <= END,"row domain")
    require(not row.get("open_upper",False) or U==END,"open endpoint")
    width,tilt = row["width"],Q(row["tilt"])
    require(type(width) is int and width>0 and 0<=tilt<Q(4,width),"positive spectral weight")
    require(ball(width*3*C)>1+(-ball(width*3*C)).exp(),"positive Fejer comparison")
    require(ball(tilt)<4*ball(C),"outward derivative")
    head = check_head(l,U,width,tilt,Q(row["head"]),Q(row["carlson"]))
    caps = [(Q(y),Q(cap)) for y,cap in row["caps"]]
    outer,inward = caps[0],caps[1:]
    B,F = outer[1],inward[0][1]
    require(len(inward)>=2 and outer[0]==-C*U and inward[0][0]==0 and F<B and
            all(y0<y1 for (y0,_),(y1,_) in zip(inward,inward[1:])),"radial caps")
    require(all(type(a) is int for a in row["gamma"]),"integral harmonic coefficients")
    require(all(len(p)>1 and p[0] and all(type(a) is int for a in p)
                and type(w) is int and w>0 for p,w in row["weights"]),"integer auxiliaries")
    weights = [(tuple(p),Q(w,DEN)) for p,w in row["weights"]]
    gamma = [Q(w,DEN) for w in row["gamma"]]
    for p,w in weights:
        require(all(excluded(f,U) or (row.get("open_upper",False) and (len(f)-1)*U==1)
                    for f in factor(p)),("auxiliary exception",p,U))
    if floor_fraction:
        point_gaps = []
        for j in range(33):
            point = l+(U-l)*Q(j,32)
            gaps = frozen.scalar_endpoints(point,point,row,F,B)
            require(gaps is not None,("point scalar check",point))
            point_gaps.extend(gap.lower() for gap in gaps)
        floor = (min(point_gaps)*ball(floor_fraction)*10**12).floor().unique_fmpz()
        requested_floor = max(requested_floor,Q(int(floor),10**12))
    pending = [(l,U,0)]
    floors = []
    while pending:
        lo,hi,level = pending.pop()
        gaps = frozen.scalar_endpoints(lo,hi,row,F,B)
        if gaps is not None and all(gap>ball(requested_floor) for gap in gaps) and frozen.inward_ok(lo,hi,row,inward):
            floors.append(min(gap.lower() for gap in gaps))
        else:
            require(level<17,("scalar or inward subdivision",lo,hi,str(gaps)))
            mid = (lo+hi)/2
            pending.extend(((lo,mid,level+1),(mid,hi,level+1)))
    # Round down using Arb before exporting the decimal margin.
    margin = int((min(floors)*10**12).floor().unique_fmpz())
    print(f"{index:02} [{l}, {U}] certified scalar margin >= {Q(margin,10**12)} "
          f"on {len(floors)} intervals",flush=True)
    arcs, cells, crude = [], [], []
    if scalar_only:
        return margin,len(floors)
    whole = row.get("fourier_caps",{})
    require(all(str(j)==key and 0<=j<len(caps) for key in whole for j in [int(key)]),
            "Fourier cap indices")
    fourier_floors = []
    for j,(depth,cap) in enumerate(caps):
        radius = (-ball(depth)).exp()
        trivial = global_cap(radius,gamma,weights) < ball(cap)
        if trivial:
            crude.append(j)
        if str(j) in whole:
            from fourier import verify_square
            fourier_floors.append(verify_square(row,depth,cap,whole[str(j)]).lower())
            arcs.append(0)
            continue
        try:
            arcs.append(0 if trivial else circle(radius,ball(cap),gamma,weights))
        except ArithmeticError as error:
            raise ArithmeticError(f"row {index}, cap {j}: {error}") from None
    print(f"{index:02} Arb passed {len(caps)} caps with {sum(arcs)} arcs",flush=True)
    if counts != "none":
        for j,(depth,cap) in enumerate(caps):
            if counts=="hybrid" and (j in crude or str(j) in whole):
                cells.append(0)
            else:
                cells.append(cayley_count(row,depth,cap,counts=="mixed"))
            print(f"{index:02} cap {j:02}: {cells[-1]} Cayley cells",flush=True)
        print(f"{index:02} {counts} Cayley cells {sum(cells)} {cells}, triangle caps {crude}",flush=True)
    return dict(row=index,left=str(l),upper=str(U),caps=len(caps),active=len(weights),
                degree_sum=sum(len(p)-1 for p,_ in weights),degree_max=max((len(p)-1 for p,_ in weights),default=0),
                harmonics=sum(bool(g) for g in gamma),margin=f"{margin//10**12}.{margin%10**12:012}",
                u_cells=len(floors),arb_arcs=sum(arcs),cayley_cells=sum(cells) if cells else "",
                cells_per_cap=" ".join(map(str,cells)),triangle_caps=" ".join(map(str,crude)),
                fourier_caps=" ".join(whole),fourier_max_degree=max((w[1] for w in whole.values()),default=0),
                fourier_margin=str(min(fourier_floors)) if fourier_floors else "")


def job(args):
    return verify_row(*args)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--file",type=Path,default=HERE/"columns-lean.json")
    parser.add_argument("--counts",choices=["none","first-order","mixed","hybrid"],default="none")
    parser.add_argument("--report",type=Path)
    parser.add_argument("--estimates",type=Path,help="include optional direct-only estimates in the table")
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--slice",action="store_true",help="verify a contiguous subinterval")
    parser.add_argument("--floor",type=Q,default=Q(0))
    parser.add_argument("--relative-floor",type=Q,default=Q(0))
    args = parser.parse_args()
    ctx.prec = 160
    c = ball(C)
    require((2*c).exp()-(2*c/3).exp()-1>0,"plastic constant comparison")
    rows = json.loads(args.file.read_text(encoding="utf-8"))
    require(bool(rows),"nonempty certificate")
    left = Q(rows[0]["left"]) if args.slice else START
    for row in rows:
        require(Q(row["left"])==left,"interval join")
        left = Q(row["upper"])
    require(args.slice or left==END,"coverage endpoint")
    require(0<=args.relative_floor<1,"relative floor fraction")
    jobs = [(row,i,args.counts,args.floor,False,args.relative_floor) for i,row in enumerate(rows,1)]
    if args.jobs==1:
        reports = list(map(job,jobs))
    else:
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            reports = list(pool.map(job,jobs))
    if args.estimates:
        estimates = json.loads(args.estimates.read_text(encoding="utf-8"))
        require(len(estimates)==len(reports),"estimate row count")
        for stats,cells in zip(reports,estimates):
            require(len(cells)==stats["caps"] and all(type(n) is int and n>=0 for n in cells),
                    "estimate cap count")
            stats["direct_cayley_estimate"] = sum(cells)
            stats["direct_estimate_per_cap"] = " ".join(map(str,cells))
    if args.report:
        with args.report.open("w",encoding="utf-8",newline="") as stream:
            writer = csv.DictWriter(stream,fieldnames=reports[0])
            writer.writeheader()
            writer.writerows(reports)
    print(f"Verified {len(rows)} rows, {sum(r['caps'] for r in reports)} caps, "
          f"minimum margin >= {min(r['margin'] for r in reports)}, "
          f"{sum(r['arb_arcs'] for r in reports)} Arb arcs.",flush=True)
    if args.counts!="none":
        print(f"Total {args.counts} Cayley cells {sum(r['cayley_cells'] for r in reports)}.",flush=True)


if __name__=="__main__":
    main()
