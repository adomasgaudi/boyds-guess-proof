# Referee driver: re-proves every certificate FROM SCRATCH with the ORIGINAL, UNEDITED f_code/fverify.verify_cert
# (the 'proved' flags stored in f_code/certs/*.json are ignored).  One result file per certificate, so parallel
# workers never write the same file.  Usage: python run_verify.py NPROC file1.json file2.json ...
import sys, os, json, time
from multiprocessing import Pool
HERE=os.path.dirname(os.path.abspath(__file__))
FCODE=os.path.join(HERE,'..','f_code')
def work(job):
    fn,i=job
    out=os.path.join(HERE,'results','%s.%02d.json'%(fn,i))
    if os.path.exists(out): return json.load(open(out))
    sys.path.insert(0,FCODE)
    import fverify
    raw=json.load(open(os.path.join(FCODE,'certs',fn)))
    c=fverify.fromjson(raw[i]); st={}; t=time.time()
    ok=bool(fverify.verify_cert(c,stats=st))
    res=dict(file=fn,i=i,n=c['n'],sig=c['sig'],d0=c['d0'],proved=ok,stats=st,sec=round(time.time()-t,1))
    json.dump(res,open(out+'.tmp','w')); os.replace(out+'.tmp',out)
    return res
if __name__=="__main__":
    nproc=int(sys.argv[1]); jobs=[]
    for fn in sys.argv[2:]:
        raw=json.load(open(os.path.join(FCODE,'certs',fn)))
        jobs+=[(fn,i) for i in range(len(raw))]
    with Pool(nproc) as p:
        for r in p.imap_unordered(work,jobs):
            print(r['file'],r['i'],'n',r['n'],'sig',r['sig'],'PROVED' if r['proved'] else 'FAILED',r['stats'],r['sec'],'s',flush=True)
