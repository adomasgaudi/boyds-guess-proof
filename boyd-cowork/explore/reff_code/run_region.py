# Referee driver for the final step.  Calls the ORIGINAL, UNEDITED f_code/fverify.check_region, but takes the "proved" flags
# from the referee's own from-scratch re-proofs (reff_code/results/<file>.<i>.json, written by run_verify.py), NOT from the
# flags stored in f_code/certs/*.json.     Usage: python run_region.py file.json k Dlo Dhi|inf [ns nx]
import sys, os, json
from fractions import Fraction as Fr
HERE=os.path.dirname(os.path.abspath(__file__)); FCODE=os.path.join(HERE,'..','f_code')
sys.path.insert(0,FCODE)
import fverify
fn=sys.argv[1]; k=int(sys.argv[2]); Dlo=int(sys.argv[3]); Dhi=sys.argv[4]
ns=int(sys.argv[5]) if len(sys.argv)>5 else 40; nx=int(sys.argv[6]) if len(sys.argv)>6 else 300
raw=json.load(open(os.path.join(FCODE,'certs',fn))); good=[]
for i,c in enumerate(raw):
    p=os.path.join(HERE,'results','%s.%02d.json'%(fn,i))
    if os.path.exists(p) and json.load(open(p))['proved']: good.append(fverify.fromjson(c))
s_hi=Fr(1,Dlo); s_lo=Fr(0) if Dhi=='inf' else Fr(1,int(Dhi))
w1,w2,wh=fverify.check_region(good,k,s_lo,s_hi,ns=ns,nx=nx)
print(fn,'certs re-proved by referee',len(good),'of',len(raw),'| degrees',Dlo,'..',Dhi,'| cells',ns,'x',nx,
      '| worst g1 %.5f worst g2/2 %.5f'%(float(w1),float(w2)),'at',wh,'| PROOF OK' if (w1<1 and w2<1) else '| NOT proved',flush=True)
