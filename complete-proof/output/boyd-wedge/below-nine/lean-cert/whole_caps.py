"""Fit complete-circle witnesses for caps that dominate the Cayley cell count."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import json
from pathlib import Path

from certify import Q, ctx
from fourier import fit_square
from scout import count_row

LADDER = [(".93",160),(".97",380),(".984",720),(".99",1200),
          (".994",2000),(".997",4100),(".9985",8200),(".9992",15500)]


def whole(task):
    index,row,threshold = task
    ctx.prec = 160
    estimated = count_row(row)
    witnesses = {}
    for j,(depth,cap) in enumerate(row["caps"]):
        if estimated[j]<threshold:
            continue
        depth,cap = Q(depth),Q(cap)
        for clip,n in LADDER:
            witness = fit_square(row,depth,cap,Q(clip),n)
            if witness is not None:
                witnesses[str(j)] = witness
                break
    row["fourier_caps"] = witnesses
    remaining = sum(c for j,c in enumerate(estimated) if str(j) not in witnesses)
    print(f"{index:02} [{row['left']}, {row['upper']}] {estimated} -> {remaining} "
          f"estimated angular cells, Fourier degrees {[w[1] for w in witnesses.values()]}",flush=True)
    return row,estimated


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--file",type=Path,required=True)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--estimates",type=Path,required=True)
    parser.add_argument("--threshold",type=int,default=800)
    parser.add_argument("--jobs",type=int,default=5)
    args = parser.parse_args()
    rows = json.loads(args.file.read_text(encoding="utf-8"))
    combined,estimates = [],[]
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        for row,counts in executor.map(whole,[(j,row,args.threshold) for j,row in enumerate(rows,1)]):
            combined.append(row)
            estimates.append(counts)
            args.out.write_text(json.dumps(combined,separators=(",",":"))+"\n",encoding="utf-8")
            args.estimates.write_text(json.dumps(estimates,separators=(",",":"))+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
