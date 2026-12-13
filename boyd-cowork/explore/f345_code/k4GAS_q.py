# K4-GAS driver: quantised (unit-charge) MILP with the LP-active keys, then check all keys of keyset(n) on the solution.
import sys, numpy as np
import k4GAS_milp as M
sys.path.insert(0, '../f_code')
from flp import keyset, logPhi, radii
n, k, d, mode, nt, tl = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], int(sys.argv[5]), float(sys.argv[6])
M.KEYS = [int(q) for q in sys.argv[7].split(',')] if len(sys.argv) > 7 else None
M.run(n, k, d, 'lpc', nt, tl)
out = M.run(n, k, d, mode, nt, tl)
