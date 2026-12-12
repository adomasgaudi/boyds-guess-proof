# Runs ref2_check.prove_iv (mpmath.iv, no Arb) on every certificate of a file.  Each certificate is split into M = 4 pieces of
# the theta range (start cells 0-74, 75-149, 150-224, 225-299 of 300); one result file per piece; a certificate is proved iff
# all 4 pieces are.  Resumable: finished pieces are skipped; no new wave is started after BUDGET seconds.
# Usage: python ref2_iv_all.py NPROC file.json [BUDGET]
import sys, os, json, time
from multiprocessing import Pool
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,HERE); M=4
def outname(fn,i,j): return os.path.join(HERE,'results','ref2iv.%s.%02d.part%d.json'%(os.path.basename(fn),i,j))
def work(job):
    import ref2_check
    fn,i,j=job; out=outname(fn,i,j)
    c=ref2_check.load(fn)[i]; t=time.time(); ok,st=ref2_check.prove_iv(c,part=(j,M))
    res=dict(file=os.path.basename(fn),i=i,part=j,n=c['n'],sig=c['sig'],d0=c['d0'],proved=bool(ok),stats=st,sec=round(time.time()-t,1))
    json.dump(res,open(out+'.tmp','w')); os.replace(out+'.tmp',out); return res
if __name__=="__main__":
    import ref2_check
    nproc=int(sys.argv[1]); fn=os.path.abspath(sys.argv[2]); budget=float(sys.argv[3]) if len(sys.argv)>3 else 300
    ncert=len(ref2_check.load(fn)); t0=time.time()
    jobs=[(fn,i,j) for i in range(ncert) for j in range(M) if not os.path.exists(outname(fn,i,j))]
    with Pool(nproc) as p:
        while jobs and time.time()-t0<budget:
            wave,jobs=jobs[:nproc],jobs[nproc:]
            for r in p.map(work,wave):
                print('REF2iv',r['file'],r['i'],'part',r['part'],'n',r['n'],'sig',r['sig'],'PROVED' if r['proved'] else 'FAILED',r['stats'],r['sec'],'s',flush=True)
    done=[all(os.path.exists(outname(fn,i,j)) and json.load(open(outname(fn,i,j)))['proved'] for j in range(M)) for i in range(ncert)]
    print('pieces left',len(jobs),'| certificates fully proved',sum(done),'of',ncert,flush=True)
