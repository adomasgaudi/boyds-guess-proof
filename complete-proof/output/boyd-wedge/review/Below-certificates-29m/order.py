"""Dyadic leaf counts versus Taylor order (estimator order only; frozen targets)."""
import json
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc

ORDERS = [3, 5, 8]

def task(i):
    row = cc.ROWS[i]; out = {}
    for n in ORDERS:
        cc.set_order(n)
        out[n] = [len(cc.cells(row, j) or []) or None for j in range(len(row["caps"]))]
    return i, out

if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    res = {}
    with ProcessPoolExecutor(6) as pool:
        for i, out in pool.map(task, range(len(cc.ROWS))):
            res[i + 1] = out
    json.dump(res, open("order.json", "w"))
    for n in ORDERS:
        print(n, sum(sum(x or 10**6 for x in res[i][n]) for i in res))
