# Referee mutation test: the ORIGINAL fverify.verify_cert and the referee's ref2_check.prove_float must REJECT damaged
# certificates.  Damage: a, lam, w0 lowered by 1/1000; w1 raised by 1/100; one weight c_q raised by 1/100; sign flipped.
import sys, os, json, copy
from fractions import Fraction as Fr
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(HERE,'..','f_code')); sys.path.insert(0,HERE)
import fverify, ref2_check
fn=os.path.join(HERE,'..','f_code','certs','k2_d41.json'); raw=json.load(open(fn))
for i in (0,44):
    c=fverify.fromjson(raw[i]); c2=ref2_check.load(fn)[i]
    muts={'none':lambda c:None,'a-1/1000':lambda c:c.__setitem__('a',c['a']-Fr(1,1000)),'lam-1/1000':lambda c:c.__setitem__('lam',c['lam']-Fr(1,1000)),
          'w0-1/1000':lambda c:c.__setitem__('w0',c['w0']-Fr(1,1000)),'w1+1/100':lambda c:c.__setitem__('w1',c['w1']+Fr(1,100)),
          'c_q+1/100 (smallest q)':lambda c:c['c'].__setitem__(min(c['c']),c['c'][min(c['c'])]+Fr(1,100)),'sig flipped':lambda c:c.__setitem__('sig',-c['sig'])}
    for name,m in muts.items():
        x=copy.deepcopy(c); m(x); y=copy.deepcopy(c2); m(y)
        print('cert',i,'mutation',name,'| fverify:','PROVED' if fverify.verify_cert(x) else 'rejected','| ref2 float:','OK' if ref2_check.prove_float(y)[0] else 'rejected',flush=True)
