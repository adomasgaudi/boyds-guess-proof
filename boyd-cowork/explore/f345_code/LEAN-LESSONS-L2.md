Status: DONE (Lean fork L2, 12 Dec 2026, AI-only, unrefereed). The chain of Theorem F(k) from the region check down to the contradiction compiles in Lean 4 / Mathlib with no sorry. It uses only the standard axioms [propext, Classical.choice, Quot.sound] (`#print axioms` on all 12 theorems). No PROOF OK line is invalidated. One process pitfall was found (B&B cache not tied to the code version); it affects probe caches only (section 3, item P1).

File: `lean/GodelMonodromy/BoydF345Chain/Chain.lean` (about 430 lines). Check it with `lake env lean GodelMonodromy/BoydF345Chain/Chain.lean` from `lean/`; it takes about 1 minute with a warm cache. It is not imported into `GodelMonodromy.lean` and not frozen, because statement freezing is the author's job (lean/GUIDE.md).

## 1. What is proved in Lean (no sorry)

| Lean name | Statement (plain words) | Code it backs |
|---|---|---|
| `corner_bound` | If L0 >= 0, the bound lam x + L0 max(0, a(1-ks) + s(k w0 + w1 x)) on [s1,s2] x [x1,x2] is at most its maximum over the 4 corners | `pipe.cell_B` (4-corner max) |
| `round_up_gt` | Fr(int(v*N)+1, N) > v for every rational v (int = truncation toward 0, both signs) | `pipe.R` |
| `fold_min_attained` | the minimum over a list (with a default) is the default or a list element | `cell_B` "best = min(...)" |
| `cover_index` | the closed cells [i/n, (i+1)/n], i < n, cover [0,1], both ends included | grids in `region` |
| `cell_of_point` | every (s, x) with s_lo <= s <= s_hi, 0 < x <= L0(1 - k s) lies in some cell (i, j) of `region`, with the x-top taken at the left end s1 | `region` loops |
| `cellB_sound` | sig O_n <= Bcell, given that Bcell >= (the trivial bound) or (the corner max of a matching certificate with s2 d0 <= 1) | `cell_B` + certificate lemma |
| `cell_contradiction` | each accepted mode (skip 4 sh < 1; direct rem < m - B - 2m sh; B&B with T = m - B - 2m sh and "sig I_m - 2m sinh x < T or abs S_m < m") contradicts m <= sig S_m | `region` per (cell, m, sig) |
| `m2_minus_rem` | rem = (x2/2) Bmax1^2 is a valid m = 2, sig = -1 remainder | `region`, m = 2 |
| `group_sound` | a B&B proof on a group (union x-range, coordinatewise max box, min threshold) gives each member cell's statement | `pipe._task` |
| `theta_lt`, `L0_gt`, `logG_lt` | theta < p2 from the exact sign change (needs theta, p2 >= 1); exp(2 L0) > p2^3 gives L0 > (3/2) log theta; G < theta^(3/2) gives log G < L0 | `fverify.check_constants`, step 1 of the proof |
| `chain` | assembly: one configuration (d, k, m, x, sig, S_m, I, O), L < L0, s = 1/d in [s_lo, s_hi], cell bounds valid and every cell accepted, gives False | `region` as a whole |

## 2. Hypotheses (named, NOT axioms; analytic facts not formalised)

| Name in Lean / here | Content | Where it is proved on paper / by machine |
|---|---|---|
| `CertBound` | certificate lemma: d >= d0 implies sig O_n <= lam x + (L0/d) max(0, a(d-k) + k w0 + w1 x) | BOYD-F.md 10.1 step 3; BOYD-REFEREE-F.md sec. 3; (C0)-(C2) in Arb by `fverify.verify_cert` |
| `htriv` (TrivialBound) | abs O_n <= 2 n x2 shc_up(n L0 s2) on the cell | BOYD-F.md "trivial bound" + Taylor bound of sinh(y)/y for y < 1 |
| `hS0` (SchurS0) | abs S_m <= 4 m sinh x | BOYD-F345.md (S0) |
| Mode `direct` `hvalid` | sig I_m <= 2m sinh x + rem (m = 1: Schwarz-Pick; m = 2: closed forms; m >= 3: Lemma 4 crude remainder) | BOYD-F.md Lemmas 3, 4; BOYD-REFEREE-F.md rows 5-7 |
| `hM2` (SchurM2minus), `htanh` | -I_2 <= 4 sinh x + tanh(x/2) I_1^2; tanh y <= y | as above; elementary |
| Mode `bb` `hbb` | what `schur_rig3.prove_box(sub=True, cap=True)` proves, read at the configuration | `schur_rig3.py` (Arb); being reviewed by fork 8 |
| `hshv` | sinh(x2) <= sh (sinh_up + R) | Taylor bound for x < 1 + `round_up_gt` |
| `Config.hSm`, `hm1` | m <= sig S_m, m >= 1, S_m = I_m + O_m, 0 < x <= L(1 - k/d) | BOYD-F.md Lemmas 1, 2 (P-ref) |

## 3. Pitfalls: what Lean required, and whether it matters

Each item: claim; what Lean needed; does it affect a PROOF OK; fix.

- P1 (PROCESS, the only real finding). Claim in pipe.py: "prove_box is deterministic, so a cached True is the same proof". Lean's `group_sound` / `chain` only use the statement that THIS prove_box proves. The cache key is a hash of the task data, not of the code. Observed: `certs/k5_d76_77_L2.bbcache_all.json` was rewritten at 11:14:10 by a probe process that started about 11:05, before `schur_rig3.py` was fixed (mtime 11:07:15), after loading the cache that held results of the buggy version. So that probe cache mixes buggy results. Effect on PROOF OK: none. Every non-'all' cache (`*.bbcache.json`) is newer than 11:13, when the stale caches were moved, and every final line after the marker in region.log ran with the fixed code. Fix: delete `k5_d76_77_L2.bbcache_all.json` and put a hash of the `schur_rig3.py` source into the cache key or file name. Coordinator was told.
- P2. Claim in cell_B: "each certified bound is convex in s and in x separately, so its maximum over the cell is at a corner". Lean needed L0 >= 0. The function is NOT jointly convex, because of the s*x term inside max(0, .). Separate convexity suffices for a rectangle: max over s at an end, then max over x at an end (`certBound_s`, `certBound_x`, `corner_bound`). Effect: none, the claim is true.
- P3. The x-top of an s-cell is L0(1 - k s1), at the LEFT end. Lean needed k >= 0 and L0 >= 0 to get L0(1 - k s) <= L0(1 - k s1). It also needed k s <= 1 to pass from x <= L(1 - k/d) to x <= L0(1 - k/d) with L < L0. Effect: none (k >= 1, k < d).
- P4. Certificate applicability "s2 * d0 <= 1". Lean needed d > 0 and s = 1/d <= s2 to conclude d0 <= d (`cellB_sound`). Effect: none.
- P5. Skip rule 4 sh < 1. Lean needed m >= 1 (with m = 0 the inequality 4 m sh < m is false). Trivially true, since m is the first index with S_m != 0. It also needs (S0) for EVERY m <= k, including m = 1, 2: (S0) needs c_in and c_out to have Schur parameters up to index m, i.e. k >= m and d - k >= m (Lemma 2). Effect: none.
- P6. B&B threshold with sub = True. The code passes T = m - B - 2m sh and B&B proves sig I_m - 2m sinh(x) < T with the TRUE sinh(x). Lean (`cell_contradiction`, case bb) needs sinh(x) <= sh, which holds because x <= x2 and sh >= sinh(x2). Grouping takes min T and max box, and the group x-range is [min x1, max x2]; that range may include skipped cells between members, which is harmless (a superset). Effect: none.
- P7. m = 2, sig = -1 remainder. Lean needed tanh(x/2) <= x/2 (x >= 0), x <= x2 and abs I_1 <= Bmax1 = max(B(1,+), B(1,-)) (because I_1 = -O_1). The code uses exactly that. Effect: none.
- P8. Rounding R(v) = Fr(int(v*N)+1, N). Lean checked it for negative v too (int truncates toward 0: R(v) > v always). Effect: none.
- P9. theta < p2 from p2^3 - p2 - 1 > 0. Lean needed theta >= 1 and p2 >= 1: the cubic x^3 - x - 1 is not monotone below 1/sqrt 3. `fverify` uses p2 = 1.3247180, fine. Effect: none.
- P10. Cover at both ends: `cover_index` uses CLOSED cells, so s = s_hi (degree d0) and x = xtop are covered. A single-degree stage (s_lo = s_hi) is covered (`cell_of_point`, case slo = shi). Effect: none.

Not formalised (outside the scope of a chain proof): the inside of `prove_box` (contraction, the 'exact' flag, monotonicity on faces) and the generated polynomials C_n. These go to the referee fork (fork 8) and to a future Lean leg; the Schur polynomial identities for n <= 5 could be checked by `ring` in Lean.

## 4. Lessons for the numerical proofs (short)

1. Tie every cache or "proved" flag to the code version that produced it (hash of the source in the key). A bug fix must invalidate old results automatically, not by moving files by hand.
2. When a docstring says "convex, so max at the corners", state which convexity. Here it is separate convexity in each variable, which needs L0 >= 0; joint convexity is false.
3. Write down, for every cell quantity, which end of the cell gives the bound (x-top at s1, sh at x2, trivial bound at s2, x2) and why (sign of k, monotonicity). These are the places where an off-by-one-end error would be silent.
4. Tag probe lines ('all', unproved certificates) so that they can never be mistaken for final lines. region.log already does this; keep the caches apart as well (`.bbcache_all` vs `.bbcache`), as they are now.
