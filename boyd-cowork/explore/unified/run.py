# Driver: reproduce a list of stages with spec_region, resumable (cache), stops after a time budget.
# usage: python run.py A|B [seconds]
import sys, time, os
from spec_region import region
C = '../f345_code/certs/'; F = '../f_code/certs/'
A = [(C + 'k3_d%d_%d_M_S2.json' % (d, d), 3, d, d) for d in range(35, 41)] + \
    [(C + f, 3, a, b) for f, a, b in (('k3_d41_44.json', 41, 44), ('k3_d44_50_p.json', 44, 50), ('k3_d50_60_L.json', 50, 60), ('k3_d60_80_p.json', 60, 80),
                                      ('k3_d80_120_p.json', 80, 120), ('k3_d120_inf_p.json', 120, 'inf'))] + \
    [(C + 'k4_d49_53_f7.json', 4, 49, 53)] + [(C + 'k4_d%d_%s_L.json' % (a, b), 4, a, b) for a, b in ((54, 55), (56, 60), (60, 66), (66, 76), (76, 95), (95, 130), (130, 'inf'))]
K2 = [('certs/k2_d41.json', 2, 41, 'inf'), ('certs/k2_d31.json', 2, 31, 41), ('certs/k2_d27.json', 2, 27, 31), ('certs/k2_d24.json', 2, 24, 27), ('certs/k2_d22.json', 2, 22, 24)]   # flags re-proved by verify.py
B = [(C + f, 5, a, b) for f, a, b in (('k5_d81_84_L3.json', 81, 84), ('k5_d85_90_L3.json', 85, 90), ('k5_d91_100_M.json', 91, 100),
                                      ('k5_d78_80_M.json', 78, 80), ('k5_d121_160_L2.json', 121, 160))]
if __name__ == "__main__":
    todo = {'A': A, 'B': B, 'B2': B[::-1], 'K2': K2}[sys.argv[1]]; budget = float(sys.argv[2]) if len(sys.argv) > 2 else 500; t0 = time.time()
    donef = 'done_%s.txt' % sys.argv[1]; done = open(donef).read().split('\n') if os.path.exists(donef) else []
    for fn, k, a, b in todo:
        key = '%s %d %s %s' % (fn, k, a, b)
        if key in done: continue
        if time.time() - t0 > budget: print('BUDGET; rerun to resume'); break
        for attempt in range(5):
            try: ok, msg = region(fn, k, a, b); break
            except PermissionError: time.sleep(2)           # Windows file lock on the cache rename; the cache resumes
        else: raise SystemExit('cache file locked')
        print(os.path.basename(fn), msg, flush=True)
        if ok: open(donef, 'a').write(key + '\n')
        elif 'NOT proved' in msg: print('DISAGREEMENT', key, flush=True); break
    else: print('ALL DONE', sys.argv[1])
