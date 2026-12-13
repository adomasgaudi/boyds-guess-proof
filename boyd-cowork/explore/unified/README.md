Status: DONE (12 Dec 2026, AI-only, unrefereed). Every final PROOF OK line (k = 2 d >= 22, k = 3 d >= 35, k = 4 d >= 49, k = 5 at 78-100 and 121-160) reproduced from empty caches with the unified engine; no disagreement. Certificate flags for k = 3, 4, 5 are taken from the files (20 sampled ones re-proved).

# Unified Boyd checker: one engine, short specs

Everything here is AI-only. Nothing in this folder edits or replaces the old code; it re-checks the same certificate files independently, with less code.

## 1. The engine and why it is sound (written before the code)

`engine.prove(enc, lo, hi, contract=None, ...)` proves a statement of the form

  "for every point v of the box [lo, hi] that satisfies the constraints, f(v) < c"

by keeping a stack of boxes. Boxes have exact rational end points.

Invariant (I): every feasible point of the original box lies in some box on the stack, or in a box already closed.

A box B is CLOSED only in two ways:
- (a) `contract(B)` returns None: proved that B has no feasible point.
- (b) `enc(B)` returns True: proved that f < c at every feasible point of B (the spec computes an Arb upper bound of f - c over a superset of B's feasible points and checks it is < 0).

A box that is not closed is:
- replaced by `contract(B)`, a sub-box of B that contains every feasible point of B (so (I) is kept), then
- bisected into two halves whose union is B (so (I) is kept).

When the stack is empty, by (I) every feasible point lies in a closed box, so the statement holds. If a box gets narrower than `minw` or the box budget runs out, the engine returns False, which means "not proved", never "false".

What the engine never does (the face-pruning lesson of schur_rig v1-v3): it never replaces a box by one of its faces. A spec may use monotonicity only inside `enc`, as a way to compute a valid UPPER BOUND over the whole box (for example: the bound on a face, when that face's bound is proved to dominate the whole box); it may not discard anything.

Mean-value form: `Jet` (forward-mode automatic differentiation over Arb balls) gives f(mid) + sum_i grad_i(B) [-r_i, r_i], an enclosure of f over B. The spec takes the smaller of this and the plain ball value.

## 2. Specs

| Spec | Statement it proves | Replaces |
|---|---|---|
| `spec_cert.py` | (C0), (C1), (C2) of a certificate, for every theta in [0, pi] (1-dimensional box) | f_code/fverify.verify_cert |
| `spec_schur.py` | sig I_m - 2 m sinh x < T over all real Schur data with x in [x1, x2], I_n in [lo_n, hi_n] (n < m), or the cap alternative (Lemma S0'), m <= 5 | f345_code/schur_rig3.prove_box |
| `spec_region.py` | Theorem F(k) final check on a stage d0 <= d <= d1: every (s, x) cell passes | pipe.py region, f7_region.py, f3_region.py |

Region covering argument (adaptive cells): the stage is {(s, x): s in [1/d1, 1/d0], 0 < x <= L0 (1 - k s)}. It is covered by ns s-cells times nx x-cells, the x-cells of s-cell [s1, s2] covering 0 <= x <= L0 (1 - k s1), which contains L0 (1 - k s) for every s >= s1. A cell that fails is split into two halves in x (union = the cell), recursively, up to depth `maxd`. Every bound used on a cell is computed for that cell (corner rule: each certified bound is convex in s and in x separately, so its maximum over a rectangle is at a corner; the trivial bound and sinh are increasing in x and s). So a cell, or each of its sub-cells, passing means every point of it passes.

## 3. Line counts

| File | Lines | Replaces (old lines) |
|---|---|---|
| engine.py | 64 | Jet / Q / ipow / box loop of schur_rig.py (328) and schur_rig2.py (200), as imported by schur_rig3 |
| spec_cert.py | 26 | f_code/fverify.py verify_cert + check_constants (most of its 109 lines) |
| spec_schur.py | 75 | schur_rig3.py (211) |
| spec_region.py | 59 | pipe.py region / cell_B / bound / qplus_m (part of 220), f7_region.py (71), f3_region.py (14), fverify region |
| **proof code (engine + 3 specs)** | **224** | **about 1,150 lines** (fverify 109, pipe 220, schur_rig 328, schur_rig2 200, schur_rig3 211, f7 71, f3 14) |
| run.py, verify.py, sample.py | 27 + 17 + 11 | per-fork drivers and shell loops |
| test_schur.py | 19 | schur_rig3 self-tests |

Reused unchanged as data/inputs: f345_code/schur_poly.py (exact Schur coefficients from sym_gen.py), f_code/flp.py (L0, radii, kappa: float-chosen rationals; every property the proof uses is re-proved in spec_cert.constants_ok), certificate JSON files.

Cut: float LP design and pruning (not part of the proof: certificates are data); superseded prove_box versions; the face-monotonicity step in the Schur box (dropped for soundness and simplicity; contraction plus closed-form elimination of the last parameter is fast enough); fixed vs adaptive x-grid variants (one adaptive loop, nx = 160 start, depth <= 8); multiprocessing pools; per-fork wrappers and log formats.

Not unified: the float LP certificate design (flp.design), the reciprocal-side check (BOYD-CONJ-H Thm 3.2) and the rigorous search (rigor_code): not ported, out of time budget after the reproduction.

## 4. Tests that must and must not prove

- spec_cert: certificates 0 and 30 of k2_d41 proved (10135 / 24747 boxes, same as fverify); certificate 0 with a and w0 lowered by 1/1000 NOT proved; certificate 30 with sig flipped NOT proved.
- spec_schur (test_schur.py): for m = 3, 4, 5, both signs, proves float sup + 0.002 m and does NOT prove float sup - 0.002 m (8 cases); at Boyd's family (all gamma = 0, x = log theta) proves remainder < +1e-6 and does NOT prove < -1e-6, for m = 3, 4, 5 (tight).
- spec_region: k = 2 d 31..41 with only the 12 certificates flagged in f_code/certs/k2_d31.json: NOT proved (expected: the referee's d >= 22 claim uses its own re-proof of all 16). With all 16 re-proved by spec_cert: PROOF OK.

## 5. Certificate re-proofs (spec_cert)

- k = 2: all 112 certificates (k2_d41, d31, d27, d24, d22) re-proved from scratch: 112 of 112. The k = 2 region runs below use ONLY these new flags (unified/certs/).
- k = 3, 4, 5: random sample of 20 flagged certificates (seed 20261212, all files of the table): 20 of 20 re-proved (verifyA.log). The remaining flags are taken from the files as produced by the earlier Arb verifier (fverify); they are NOT re-checked here.

## 6. Reproduction table (old: f345_code/region.log after the bug marker, f_code / referee; new: unified/region.log, code sha256 f5241ec083..., all from empty caches)

| Stage | Old line | New result | Splits | B&B calls | Time |
|---|---|---|---|---|---|
| k2 d >= 41 | PROOF OK (fverify, referee) | PROOF OK, 48 of 48 | 0 | 0 | 6 s |
| k2 31-41 | PROOF OK (referee) | PROOF OK, 16 of 16 | 0 | 0 | 3 s |
| k2 27-31 | PROOF OK (referee) | PROOF OK | 0 | 0 | 3 s |
| k2 24-27 | PROOF OK (referee) | PROOF OK | 0 | 0 | 3 s |
| k2 22-24 | PROOF OK (referee) | PROOF OK | 0 | 0 | 0 s |
| k3 35 .. k3 40 (six single degrees, M_S2) | PROOF OK each | PROOF OK each | 0 | 92-96 each | 1 s each |
| k3 41-44 | PROOF OK 3 s | PROOF OK | 0 | 280 | 4 s |
| k3 44-50 | PROOF OK | PROOF OK | 0 | 242 | 2 s |
| k3 50-60 | PROOF OK | PROOF OK | 0 | 266 | 3 s |
| k3 60-80 | PROOF OK | PROOF OK | 0 | 281 | 2 s |
| k3 80-120 | PROOF OK | PROOF OK | 0 | 187 | 2 s |
| k3 120-inf | PROOF OK | PROOF OK | 0 | 222 | 4 s |
| k4 49-53 (f7) | PROOF OK, f7 splits 189, 2112 calls, 398 s | PROOF OK | 189 | 2113 | 413 s |
| k4 54-55 | PROOF OK 72 s | PROOF OK | 0 | 594 | 91 s |
| k4 56-60 | PROOF OK 71 s | PROOF OK | 0 | 597 | 78 s |
| k4 60-66 | PROOF OK 40 s | PROOF OK | 0 | 581 | 69 s |
| k4 66-76 | PROOF OK 24 s | PROOF OK | 0 | 552 | 65 s |
| k4 76-95 | PROOF OK 19 s | PROOF OK | 0 | 511 | 75 s |
| k4 95-130 | PROOF OK | PROOF OK | 0 | 457 | 74 s |
| k4 130-inf | PROOF OK | PROOF OK | 0 | 819 | 189 s |
| k5 78-80 (old: f3 nx = 480 ns = 2) | PROOF OK 239 s | PROOF OK (adaptive from nx = 160, no split needed) | 0 | resumed in 500 s chunks | not recorded per stage |
| k5 81-84 | PROOF OK | PROOF OK | 0 | resumed in 500 s chunks | not recorded per stage |
| k5 85-90 | PROOF OK | PROOF OK | 0 | resumed in 500 s chunks | not recorded per stage |
| k5 91-100 | PROOF OK | PROOF OK | 0 | resumed in 500 s chunks | not recorded per stage |
| k5 121-160 | PROOF OK 199 s | PROOF OK | 0 | resumed in 500 s chunks | not recorded per stage |

k = 5 counts in the log cover only the last resumed chunk. All five k = 5 stages together took 15:47-20:28 wall-clock on one to two workers. The new code is slower on k = 5 than the old (no face-monotonicity, single process); it is faster to read.

Disagreements: none. (The k2 31-41 NOT proved with the file's own 12 flags is expected, see section 4.)

## 7. Side finding (sent to main, not a proof)

k = 3 d = 34 with all 30 UNVERIFIED certificates of f345_code/certs/k3_d34_34_M.json passes the final check with adaptive x-cells (3 splits); old f7_region.py agrees. So the fixed nx = 160 grid, not the certificates, may have been what stopped k = 3 at 34. Needs Arb verification of those certificates before it is a proof.

## Reproduce

```
python test_schur.py
python verify.py ../f_code/certs/k2_d41.json 500      # repeat per file until COMPLETE
python run.py K2 500 ; python run.py A 500 ; python run.py B 500   # repeat until ALL DONE (resumable)
python sample.py
```
