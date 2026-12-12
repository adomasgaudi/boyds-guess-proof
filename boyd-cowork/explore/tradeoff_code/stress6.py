# 6-term +-1 polynomials, degrees 31..33 (stage 1), same sieve as stress.py
import itertools, pickle, time, stress
from multiprocessing import Pool
def six(arg):
    d, first = arg
    out = []; buf = []
    for rest in itertools.combinations(range(first+1, d), 3):
        ex = (first,)+rest
        for sg in itertools.product((1, -1), repeat=5):
            p = [0]*(d+1); p[d] = 1; p[0] = sg[0]
            for e, s in zip(ex, sg[1:]): p[e] = s
            buf.append(p)
            if len(buf) >= 4000: stress.flush(buf, out)
    stress.flush(buf, out); return (d, first, out)
if __name__ == '__main__':
    jobs = [(d, a) for d in (31, 32, 33) for a in range(1, d-3)]
    res = {}; t = time.time()
    with Pool(3) as pool:
        for d, a, out in pool.imap_unordered(six, jobs, chunksize=1):
            res.setdefault(('six', d), []).extend(out)
    pickle.dump(res, open('stress_stage1_six.pkl', 'wb'))
    print('done', {k: len(v) for k, v in res.items()}, 'time %.0fs' % (time.time()-t))
