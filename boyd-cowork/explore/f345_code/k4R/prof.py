import sys, time; sys.path.insert(0, '.')
from fractions import Fraction as Fr
import k4R_reg as K
raw, certs = K.load(['k4R/certs_m4_d33.json'], True)
K.XLO = Fr(365,1000)
st={}; t=time.time(); ok=K.reg_check(certs, 33, 1, maxboxes=40000, stats=st); print(ok, st, time.time()-t, flush=True)
import cProfile
K.XLO = Fr(368,1000)
cProfile.run('K.reg_check(certs, 33, 1, maxboxes=5000, stats={})', sort='cumtime')
