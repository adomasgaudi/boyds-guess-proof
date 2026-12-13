# K4-TESTS Theorem R test: B_n/n (n = 1..8, max over sig) below the top, x = xf * top.  python k4T_thmR_x.py d xf...
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, warnings; warnings.filterwarnings('ignore')
from k4T_split import SplitLP, L
T0 = time.time(); d = int(sys.argv[1])
for xf in map(float, sys.argv[2:]):
    x = xf * L * (1 - 4 / d)
    r = [max(SplitLP(n, 4, d, x, nt=max(2400, 601 * n))(s) for s in (1, -1)) / n for n in range(1, 9)]
    print('[%5.0fs] d %d x %.2f top: max_sig B_n/n: %s' % (time.time() - T0, d, xf, ' '.join('n%d %.4f' % (n + 1, v) for n, v in enumerate(r))), flush=True)
