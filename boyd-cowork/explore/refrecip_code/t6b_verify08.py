# verify the s = 0.8 configuration that beats the note's ceiling 0.48836825
import numpy as np
from hog import ceiling, unpack, loglen
e = np.array([0, 2, 2, 4, 0, 4.]); nu = 1.2; p = 6
best = (9, None)
for seed in range(1, 5):
    c, v = ceiling(e, nu, tries=6, seed=seed)
    if c < best[0]: best = (c, v)
c, v = best; t, r = unpack(v, p); ll = loglen(t, r)
print("c =", c); print("atom angles/2pi", t/(2*np.pi)); print("weights", r)
print("log spike lengths", ll); print("allowed       ", e*c*nu/p); print("slack", e*c*nu/p-ll)
print("note's value for s=0.8: 0.48836825 ; ratio", c/0.4883682467188799)
