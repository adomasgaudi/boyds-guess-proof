"""Greedy maximal-cell partition (existing test, stored endpoints) versus dyadic."""
import json
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc

def task(i):
    row = cc.ROWS[i]
    return i, [len(cc.cells(row, j, greedy=True, maxdepth=24)) for j in range(len(row["caps"]))]

if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    res = {}
    with ProcessPoolExecutor(4) as pool:
        for i, v in pool.map(task, range(len(cc.ROWS))):
            res[i + 1] = v
            print(i + 1, sum(v), flush=True)
    json.dump(res, open("greedy.json", "w"))
    print("total", sum(map(sum, res.values())))
