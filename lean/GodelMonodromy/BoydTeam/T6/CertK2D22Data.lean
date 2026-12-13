/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Data of ONE real certificate:
`boyd-cowork/explore/f_code/certs/k2_d22.json`, entry #1 (0-based): k = 2, n = 1, sig = +1, d0 = 22,
weights c_q (14 values of q, 90 primitive roots), a = 206143/100000, lam = -5546/3125, w0 = 10307/5000,
w1 = -3437/2000.  Copied verbatim from the JSON file (exact rationals).

Radii chosen here (the Python code chose float-rounded values of the same quantities; every property used is
proved in `CertK2D22.lean`):  R1 = 101935803/10^8 ≥ exp(L0/22),  r2 = 655859/10^6 ≤ exp(-L0),
Lam = 4218095/10^7 ≥ log(1/r2),  kap = 100006127/10^8 ≥ sinh(L0/22)/(L0/22),  L0 = 4218070/10^7.

Thresholds:  (C0) W ≤ min(a, w0) = w0 = 10307/5000;
(C1) W(R1 e^{iθ}) + 2n max(kap c, c) ≤ a + lam = 28671/100000,  c = sig cos(nθ);
(C2) W(r2 e^{iθ}) ≤ w0 + w1 Lam = 26730407485/20000000000.
-/
import GodelMonodromy.BoydTeam.T6.CellCheck

namespace BoydTeam.T6.K2D22

open BoydTeam.T6

/-- `(q, num, den)`: `c_q = num/den`. -/
def cw : CertW :=
  [(1, 47303, 50000), (2, 81, 3125), (3, 1541, 100000), (4, 2451, 50000), (6, 8829, 20000), (8, 1271, 50000),
   (9, 123, 12500), (10, 24217, 100000), (14, 9123, 50000), (15, 6937, 50000), (21, 3567, 50000),
   (22, 2069, 50000), (26, 609, 12500), (33, 189, 10000)]

/-- (C0): radius 1, threshold w0. -/
def cfg0 : Cfg := ⟨cw, 1, 1, SZ.ofNat 10307, 5000, none, 1, 64⟩
/-- (C1): radius R1, threshold a + lam, extra term with n = 1, sig = +1, kap. -/
def cfg1 : Cfg := ⟨cw, 101935803, 100000000, SZ.ofNat 28671, 100000, some (1, false, 100006127, 100000000), 0, 0⟩
/-- (C2): radius r2, threshold w0 + w1 Lam. -/
def cfg2 : Cfg := ⟨cw, 655859, 1000000, SZ.ofNat 26730407485, 20000000000, none, 0, 0⟩

end BoydTeam.T6.K2D22
