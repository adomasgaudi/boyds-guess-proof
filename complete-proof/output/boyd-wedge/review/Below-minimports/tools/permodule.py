import json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).parent))
from cone import *
def graph(entry, res=resolve):
    order, ext = cone(entry, res)
    proj = {}
    for p in order:
        proj[p] = [res(n) for n in header(p.read_text(encoding='utf8')) if not external(n)]
    return order, ext, proj
def module_closure(p, proj, memo={}):
    if p in memo: return memo[p]
    s = {p}
    for q in proj[p]: s |= module_closure(q, proj, memo)
    memo[p] = s; return s
if __name__ == '__main__':
    entry = REVIEW/'Below-certificates-29/generated/BelowCertificates29Native.lean'
    order, ext, proj = graph(entry)
    rows = {}
    for p in order:
        cl = module_closure(p, proj)
        starts = [n for q in cl for n in ext[q]]
        m = measure(starts)
        rows[str(p.relative_to(CODING))] = dict(projectFiles=len(cl), ext=ext[p], **m)
    json.dump(rows, open(sys.argv[1],'w'), indent=1)
    free = [k for k,v in rows.items() if v['mathlib']['modules']==0]
    print(len(free), 'mathlib-free'); print(free[:50])
