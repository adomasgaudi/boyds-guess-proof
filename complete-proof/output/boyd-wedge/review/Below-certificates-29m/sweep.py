"""Cells per cap versus Taylor order and partition style, all 29 rows."""
import json, sys, time
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc

ORDERS = [5, 6, 7, 8, 10, 12]


def row_task(i):
    row = cc.ROWS[i]
    res = {}
    for n in ORDERS:
        cc.set_order(n)
        for greedy in (False, True):
            key = f"{n}{'g' if greedy else 'd'}"
            out = []
            for j in range(len(row["caps"])):
                c = cc.cells(row, j, greedy=greedy, maxdepth=24 if greedy else 22)
                out.append(None if c is None else len(c))
            res[key] = out
    return i, res


if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    results = {}
    with ProcessPoolExecutor(6) as pool:
        for i, res in pool.map(row_task, range(len(cc.ROWS))):
            results[i + 1] = res
            print(i + 1, {k: sum(x or 0 for x in v) for k, v in res.items()}, flush=True)
    json.dump(results, open("sweep.json", "w"))
