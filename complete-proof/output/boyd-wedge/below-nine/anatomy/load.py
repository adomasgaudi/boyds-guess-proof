import json, ast
from fractions import Fraction as Q
from pathlib import Path
SRC = Path(__file__).resolve().parents[2]/"review"/"Below-certificates-29"/"columns-29.json"
DEN = 10**8
C = Q(421807,10**6)
def rows():
    raw = json.loads(SRC.read_text())
    out=[]
    for r in raw:
        g = lambda k: ast.literal_eval(r[k]) if isinstance(r[k],str) and r[k].startswith('[') else r[k]
        out.append(dict(l=Q(r['left']),U=Q(r['upper']),
            weights=[(tuple(p),Q(w,DEN)) for p,w in g('weights')],
            gamma=[Q(x,DEN) for x in g('gamma')],
            caps=[(Q(a),float(b)) for a,b in g('caps')],
            a=float(r['a']),aSlope=float(r['aSlope']),b=float(r['b']),width=int(r['width']),
            tilt=Q(r['tilt']),head=Q(r['head']),carlson=Q(r['carlson']),anchor=Q(r['anchor'])))
    return out
