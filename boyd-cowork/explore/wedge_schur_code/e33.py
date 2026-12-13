# E33: certified single caps at larger radii (needed for s_(j+r), s_2j when tau is large): nodes rho = 1.17 .. 1.30.  [N+ as e17]
from lib import *
import json, io, contextlib
import types
e17=types.ModuleType('e17x'); src=''.join(open('e17.py').readlines()[:37])
with contextlib.redirect_stdout(io.StringIO()): exec(src,e17.__dict__)
out=[]
for rho in (1.17,1.19,1.21,1.24,1.27,1.30):
    cert=e17.lp(rho); lam=e17.certify(rho,cert)
    out.append((math.log(rho)/LB,rho,lam,[(list(q),c) for q,c in cert])); print("rho %.2f certified lam %.4f (%d polynomials)"%(rho,lam,len(cert)),flush=True)
json.dump(out,open('e33_certs.json','w'))
