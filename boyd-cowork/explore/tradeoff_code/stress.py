# Stress test of (T_omega) and (T), degrees 31..45: sparse +-1 polynomials (3,4,5 terms) and families x^n A + C.
# Stage 1 (float): keep P with M(P) < 1.53.  Stage 2 (stress2.py): exact factorisation, each non-reciprocal factor tested.
import numpy as np, itertools, sys, pickle, time
from multiprocessing import Pool
CUT = 1.53
def measures(coefs):               # coefs: (m, d+1) ascending, monic
    m, d1 = coefs.shape; d = d1-1
    C = np.zeros((m, d, d)); C[:, np.arange(1, d), np.arange(d-1)] = 1.0
    C[:, :, d-1] = -coefs[:, :d]
    ev = np.abs(np.linalg.eigvals(C))
    return np.exp(np.sum(np.log(np.maximum(ev, 1.0)), axis=1))
def flush(buf, out):
    if not buf: return
    arr = np.array(buf, dtype=float); M = measures(arr)
    for row, mm in zip(buf, M):
        if mm < CUT: out.append((float(mm), tuple(int(x) for x in row)))
    buf.clear()
def sparse(d):
    out = []; buf = []
    for nmid in (1, 2, 3):
        for ex in itertools.combinations(range(1, d), nmid):
            for sg in itertools.product((1, -1), repeat=nmid+1):
                p = [0]*(d+1); p[d] = 1; p[0] = sg[0]
                for e, s in zip(ex, sg[1:]): p[e] = s
                buf.append(p)
                if len(buf) >= 4000: flush(buf, out)
    flush(buf, out); return ('sparse', d, out)
def family(d):
    out = []; buf = []
    for a in range(1, 6):
        n = d-a
        for Alow in itertools.product((-1, 0, 1), repeat=a):
            for c in range(0, 6):
                if c >= n: continue
                for Cc in itertools.product((-1, 0, 1), repeat=c):
                    if c > 0 and Cc[-1] == 0: continue
                    for c0 in (1, -1):
                        p = [0]*(d+1)
                        p[0] = c0
                        for i, v in enumerate(Cc): p[i+1] = v
                        for i, v in enumerate(Alow): p[n+i] += v
                        p[d] = 1
                        buf.append(p)
                        if len(buf) >= 4000: flush(buf, out)
    flush(buf, out); return ('family', d, out)
def job(arg):
    kind, d = arg; t = time.time()
    r = sparse(d) if kind == 'sparse' else family(d)
    return r + (time.time()-t,)
if __name__ == '__main__':
    jobs = [(kind, d) for d in range(31, 46) for kind in ('sparse', 'family')]
    res = {}
    with Pool(3) as pool:
        for kind, d, out, dt in pool.imap_unordered(job, jobs):
            res[(kind, d)] = out
            print(kind, d, 'kept', len(out), 'time %.0fs' % dt, flush=True)
            pickle.dump(res, open('stress_stage1.pkl', 'wb'))
    print('done')
