Status: STOPPED on owner order (13 Dec ~10:55); NOTHING PROVED YET (all K4R.log lines are float-certificate runs). See handoff/agents/HANDOFF-K4R.md.

# K4R: Theorem R (m = 4) and the rows m = 1, 2, 3 for k = 4, 33 <= d <= 43

Plan: lean-team/phase2/FABLE-B.md sections 2 and 6. Proof lines go to K4R.log only ("Arb-proved only ... PROOF OK").
Code: f345_code/k4R_*.py (new files; existing scripts are imported, never edited).

## Progress log

- 09:40 start; reading plan and tools.
- Design exploration [N] (k4R_explore1.py, k4R/explore1_n*.log): at d0 = 33 the certificate value depends on the absolute
  design point x0, hardly on sstar; d0 = 33 certificates used at d = 43 lose about 0.02 in B_4/4 at the top (0.2315 against
  0.211 for d0 = 43). Note: flp.design is unbounded when x0 > L0 (1 - 4 sstar); design points must stay below the top of their sstar.
- m = 4 certificate set (FABLE-B 6.1(a)) designed [N]: k4R/certs_m4_d33.json, 88 certificates, d0 = 33:
  n = 1..4 at x0 = 0.3826, 0.3774, 0.356, 0.345, 0.33, 0.31, 0.28, 0.25 (both signs); n = 5..8 at x0 = 0.3826, 0.345, 0.31.
  (The 16 designs at x0 = 0.37068 with sstar = 1/33 were unbounded, see above; not needed.)
- Pre-check 6.1(d), first kill rule [N] (k4R_betatab.py, k4R/betatab.log): at x = 0.2475 and 0.75 top, B_4/4 = 0.359 / 0.353
  (d = 33) and 0.360 / 0.350 (d = 43), below 1 - 2.04 sinh x = 0.490 / 0.426 / 0.407. Not fired. (It holds, as expected,
  from about 0.9 top upwards, where the region is non-empty; REG is checked there.)
- Pre-check 6.1(d), second kill rule [N] (k4R_sweep.py, k4R/sweep_pre.log; d0 = 33 bounds applied at d = 33 and 43,
  40 000 samples per x and sign + Nelder-Mead): worst max |S_n|/n = 0.792 (n = 7, d = 43, 0.85 top), min S_8 = -9.59.
  Kill lines 0.9 and -11: not fired. The region at d = 43 reaches down to 0.85 top (8 hits) with the d0 = 33 bounds.
- REG B&B written (k4R_reg.py; invariant at the top of the file; I_1..I_8 from the inverse Schur recursion + Newton,
  tested against numpy roots in k4R_test_reg.py: 200 points, 0 misses, box containment OK, g = 0 gives |I_4| = 8 sinh x and
  I_8 = -8 sinh 2x as in FABLE-B section 3). First run with the float certificates ('all', NOT a proof):
  d = 33, sigma = +1: REG holds on the whole box (1.89 M boxes, about 35 min, no contraction). Contraction on g_1..g_3
  added (same argument as spec_schur.contract; the I_n = C_n + Sl_n g_n convention was checked against I_vec).
- Rows m <= 3, unconfined, per-degree certificates (d0 = d, n = 1..3, x0 = 0.9995, 0.96, 0.90, 0.75 top, both signs;
  k4R/rows_dD.json), check = unified spec_region restricted to m <= 3 (k4R_region3.py), float certificates ('all',
  NOT a proof): PROOF-shape OK at d = 43, 42, 41, 34 and 33, no or one split, 1 s each.
  This is better than FABLE-B 6.2 expected (0.9967 at d = 32 suggested confinement for d = 33..36).
  Sanity test: raising every certificate's a by 0.03 at d = 33 makes it fail at the top in row (3, +1); +0.01 still passes.
  So the m = 3 margin at d = 33 is small (a few 0.001 in g_3) but positive. Confinement code for m = 3 is written
  (k4R_schur3t.py, k4R_region3c.py, tested without annuli in k4R_test_schur3t.py) but is not needed if the certificates verify.
