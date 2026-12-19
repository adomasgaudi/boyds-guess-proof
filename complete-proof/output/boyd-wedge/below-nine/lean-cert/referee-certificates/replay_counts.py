"""Replay the published partition algorithms as a log comparison only.

The independent proof checks and margin computations are in audit.py.
Neither certificate's certify.py is imported by either script.
"""

import argparse
from concurrent.futures import ProcessPoolExecutor
import json
import sys

from flint import ctx

from audit import BASE, CANDIDATE, HERE, Q, author_log, restrict_cpu

sys.path.insert(0,str(BASE.parent/'consolidated'))
sys.path.insert(0,str(BASE.parents[1]/'review'/'Below-certificates'))

from generate import Box, DEN, SCALE, estimate, exp_box
from model import ball
from verify import circle


def fixed_point_count(depth,cap,polynomials,harmonics):
    radius = exp_box(-depth)
    target = (2*DEN*cap*SCALE).__floor__()
    count = 0
    work = [(sign,0,SCALE) for sign in (-1,1)]
    while work:
        sign,left,right = work.pop()
        if min(estimate(radius,Box(left,right),sign,polynomials,harmonics)) <= target:
            count += 1
        else:
            middle = (left+right)//2
            if not left<middle<right or right-left<=SCALE//(2**24):
                raise ArithmeticError(f'Cayley count unresolved on {sign}, {left}, {right}')
            work.extend([(sign,left,middle),(sign,middle,right)])
    return count


def replay(job):
    index,row,triangle = job
    ctx.prec = 160
    polynomials = [(tuple(p),Q(w,DEN)) for p,w in row['weights']]
    harmonics = [Q(g,DEN) for g in row['gamma']]
    fixed_polynomials = [(p[::-1],w) for p,w in row['weights']]
    fixed_harmonics = [0,2*DEN,*(2*g for g in row['gamma'])]
    cayley, angular, hybrid = [],[],[]
    for j,(depth,cap) in enumerate(row['caps']):
        depth,cap = Q(depth),Q(cap)
        arcs = circle((-ball(depth)).exp(),ball(cap),harmonics,polynomials)
        angular.append(arcs)
        skip = j in triangle or str(j) in row['fourier_caps']
        hybrid.append(0 if skip else arcs)
        cayley.append(0 if skip else fixed_point_count(depth,cap,fixed_polynomials,fixed_harmonics))
    print(f'row {index:02} original arcs {sum(angular)}, hybrid arcs {sum(hybrid)}, Cayley cells {sum(cayley)}',flush=True)
    return {'row':index,'original_arcs':angular,'hybrid_arcs':hybrid,'cayley_cells':cayley}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cores',type=int,choices=range(1,7),default=2)
    args = parser.parse_args()
    print(f'BelowNormal, affinity capped to {restrict_cpu(args.cores)} logical CPUs',flush=True)
    rows = json.loads(CANDIDATE.read_text(encoding='utf-8-sig'))
    _,arcs,cells,_,_,_,original = author_log()
    with ProcessPoolExecutor(max_workers=args.cores) as pool:
        results = list(pool.map(replay,[(i,r,cells[i][2]) for i,r in enumerate(rows,1)]))
    differences = []
    for r in results:
        i = r['row']
        actual = sum(r['hybrid_arcs'])
        if actual != arcs[i][1]:
            differences.append(f'Row {i:02} hybrid angular count: log {arcs[i][1]}, replay {actual}')
        for j,(actual,claimed) in enumerate(zip(r['cayley_cells'],cells[i][1])):
            if actual != claimed:
                differences.append(f'Row {i:02} cap {j:02} Cayley count: log {claimed}, replay {actual}')
    original_arcs = sum(sum(r['original_arcs']) for r in results)
    hybrid_arcs = sum(sum(r['hybrid_arcs']) for r in results)
    cayley_cells = sum(sum(r['cayley_cells']) for r in results)
    if original_arcs != int(original[0]):
        differences.append(f'Original angular grand total: log {original[0]}, replay {original_arcs}')
    record = {'original_arcs':original_arcs,'hybrid_arcs':hybrid_arcs,'cayley_cells':cayley_cells,
              'discrepancies':differences,'rows':results}
    (HERE/'count-replay.json').write_text(json.dumps(record,indent=2)+'\n',encoding='utf-8')
    print({k:v for k,v in record.items() if k!='rows'},flush=True)


if __name__ == '__main__':
    main()
