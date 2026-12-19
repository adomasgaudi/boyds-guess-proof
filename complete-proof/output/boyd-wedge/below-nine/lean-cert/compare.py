"""Re-optimize the minimum margin on each frozen interval."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import csv
import json
from pathlib import Path
import re

from certify import verify_row
from optimize import Q, SOURCE, PROXIMITY, ctx, fit, raise_caps


def compare(task):
    index,source = task
    ctx.prec = 100
    left,upper = Q(source["left"]),Q(source["upper"])
    # Keep every fourth cap, plus extra nodes in the band of binding radial costs.
    depths = sorted({Q(y) for j,(y,_) in enumerate(source["caps"][1:])
                     if j%4==0 or j>=61 or Q(".14")<=Q(y)<=Q(".54") and j%2==0})
    for reserve,grid in ((.00011,2),(.00025,3),(.00050,4)):
        row,gap = fit(left,upper,source,depths,pads=(.000085,.000075,.000055),
                      degree=12,size=769,reserve=reserve,iterations=30,grid_scale=grid)
        if gap<=0:
            continue
        raise_caps(row,[.00005,.000045]+[.000035]*len(depths[1:]))
        try:
            result = verify_row(row,index,requested_floor=Q(f"{gap*.70:.10f}"))
        except ArithmeticError as error:
            print(f"{index:02} retry after {error}",flush=True)
            continue
        break
    else:
        raise ArithmeticError(f"row {index}: no verified comparison fit")
    result["sampled_margin"] = f"{gap:.12f}"
    return result,row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--rows",nargs="+",type=int,default=list(range(1,66)))
    parser.add_argument("--jobs",type=int,default=5)
    args = parser.parse_args()
    pattern = r"^\[([^,]+), ([^\]]+)\] scalar cells \d+, margin \[?([0-9.e+-]+)"
    encoded_log = (PROXIMITY/"verification.log").read_bytes()
    encoding = "utf-16" if encoded_log.startswith((b"\xff\xfe",b"\xfe\xff")) else "utf-8"
    old = {(l,u):m for l,u,m in re.findall(pattern,encoded_log.decode(encoding),re.MULTILINE)}
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        records = list(executor.map(compare,[(i,SOURCE[i-1]) for i in args.rows]))
    reports = []
    for (record,row) in records:
        record["frozen_margin"] = old[row["left"],row["upper"]]
        if Q(record["margin"])<=Q(record["frozen_margin"]):
            try:
                margin,cells = verify_row(row,record["row"],scalar_only=True,
                                          requested_floor=Q(record["frozen_margin"])*Q("1.00001"))
            except ArithmeticError:
                pass
            else:
                record["margin"] = f"{margin//10**12}.{margin%10**12:012}"
                record["u_cells"] = cells
        reports.append(record)
    args.out.mkdir(exist_ok=True,parents=True)
    with (args.out/"margin-comparison.csv").open("w",encoding="utf-8",newline="") as stream:
        writer = csv.DictWriter(stream,fieldnames=reports[0])
        writer.writeheader()
        writer.writerows(reports)
    (args.out/"margin-rows.json").write_text(json.dumps([row for _,row in records],separators=(",",":"))+"\n",
                                           encoding="utf-8")


if __name__=="__main__":
    main()
