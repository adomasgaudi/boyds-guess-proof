# Thread 5 — The float tests of 13 Dec (K4-TESTS.md): which of the night's predictions survived

AI-only. **Float experiments only: nothing here is a proof.** Times local (UTC+2). Source: [K4-TESTS.md](../../boyd-cowork/explore/f345_code/K4-TESTS.md) (agent `TESTS`, 07:50–09:20, plus the Theorem R test ~09:30–10:30), its logs `k4T_*.log`, and `COORD`.

## 1. Why these tests existed

During the night (owner's "brains only" rule) the curiosity and insight agents made predictions they were not allowed to test. CURIOSITY consolidated them as "Open tests that need computation" (R7.3, R9.6), each with a kill rule ([CURIOSITY.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/CURIOSITY.md)). When the owner wrote "Continue don't wait, make it beautiful" (07:49), the coordinator "treated 'don't wait' as approval for the computations that were on hold" and launched one agent to run "the cheapest open predictions first", each reported "against its prediction" (`COORD 05:49Z`). Limits: ≤ 2 cores, < 1 GB, logged in lean-team/HEAVY.txt as "K4T"; no original script edited.

## 2. Results against predictions

| # | Prediction (source) | Kill rule | Measured | Verdict |
|---|---|---|---|---|
| 1 | **N3 parity**: for d − k odd one outer root is real; force it as an atom (CURIOSITY N3) | gain < 0.001 in g_4 at d = 41 | d = 41: 0.0008 (current LP), 0.00003 (coupled g = 0), 0.00002 (coupled ridge sup). d = 33: 0.0031 / 0.0011; m = 3 at d = 33: 0.0021. k = 5, d = 60: ≤ 0.0005 | **dead at d = 41**, small but alive at d = 33; dead for k = 5 |
| 1b | "larger for σ = +1" | qualitative | yes, 0.018–0.055 for σ = +1 — but σ = −1 binds | confirmed but useless |
| — | R5.2: the ridge wall and parity excess smaller at odd d | — | excess gets **larger** (parity lowers V(0) more than the ridge max) | refuted as stated |
| 2a | **3 + 1 split** confinement for m = 3 at d = 32 (CURIOSITY N4/R9.3(a)) | zero-remainder value not below 0.985; gain ≥ 0.009 | zero remainder 0.9894 → 0.9800 with **one** annulus, 3 + 1 adds 0.0001; with remainder 0.9971 → 0.9904 (one annulus per cell) → 0.9883 (3 + 1) | number met, **mechanism wrong**: the gain is plain confinement of m = 3, never applied before; the split itself adds 0.0001–0.0021 |
| 2b | 2 + 2 and 3 + 1 splits on the d = 41 corner boxes (R9.3(b)) | gain < 0.002 | 0.0003–0.0005 on the binding corner boxes; per-box annuli alone 0.002 | **dead** |
| 3 | key duals at the ridge optimum (INSIGHTS v2.10): q = 1, 2 tight; duals jump between top and 0.96 top | — | the wall is an O_1 wall made by q = 1 (g1 < 0) or q = 2 (g1 > 0); no jump with x, only the wall *position* moves (t* 0.035–0.045 → 0.06–0.085) | half right |
| 4 | **N5 mass-gap windows**: inactive keys' slack E_q = log\|Res(P, Φ_q)\| is 0 or ≥ log n_q | no slack inside a window | slacks ARE inside windows (q = 14, 19, 21, 22, 26, 27, 34, 36, 38), but branching every inactive key q ≤ 40 gains **0.000000** in all four LPs (degenerate optimum) | **dead at d = 41** (single-key branching) |

Agent's summary of what it means (K4-TESTS "What this means for the k = 4 / k = 5 gap"):
- "Nothing new helps the binding m = 4, σ = −1 condition at d = 41 … K4-OPUC (coupling) and K4-KEYS (R(z⁴) keys) remain the only levers there."
- "The m = 3 condition at d = 32–34 … can be confined": ~0.997 → 0.988 with the remainder. Needs a Lemma A for the m = k − 1 family (t free in the box).
- k = 5, d = 60: parity worth < 0.0005.

The coordinator relayed this at 08:26 (`COORD 06:27Z`) and sent the m = 3 confinement result to the OPUC agent.

## 3. The Theorem R test (coordinator request, ~09:30–10:30)

Asked as soon as Fable B reported (09:14): are the certificate LP bounds small enough for SOFT(d): |S_5| < 5, |S_6| < 6, |S_7| < 7, S_8 > −12 on the m = k = 4 region, d = 32–43? Kill rule: B_n/n > ~0.45 for some n ∈ {5, 6, 7} (`COORD 07:15Z`).

| d | x | B_5/5 | B_6/6 | B_7/7 | worst B_n/n down to 0.8 top |
|---|---|---|---|---|---|
| 32 | top | 0.273 | 0.291 | 0.308 | 0.392 (n = 7) |
| 41 | top | 0.233 | 0.250 | 0.264 | — |
| 43 | top | 0.227 | 0.242 | 0.256 | 0.360 (n = 7) |

- **Kill rule passed.** Direct region sweep (50,000 + 12,500 random g per x + Nelder–Mead, plus 40-start penalised maximisation): worst |S_7|/7 = **0.787** (d = 32, 0.90 top); min S_8 ≈ **−9.55**; region empty at ≤ 0.85 top (d = 32) and ≤ 0.93 top (d = 43).
- **Coupled per-g check**: with exact inside roots and S_4 = ±4, **0 feasible points** in every case tested — on the coupled route SOFT is not even needed in floats.
- **Correction to Fable B**: its fixed region inputs ω_1..ω_4 = (0.25, 0.25, 0.28, 0.30) hold only for x ≥ 0.96 top (e.g. B_2/2 = 0.262 at d = 32, 0.93 top); a rigorous version must use x-dependent bounds or ω ≈ (0.30, 0.33, 0.34, 0.35). Fable B revised Theorem R accordingly ([06-FABLE-THEOREM-R.md](06-FABLE-THEOREM-R.md)).
- Caveats from the agent: ideal LP values, not rationalised; region sup sampled, not a B&B; coarse x-grid.

## 4. Lesson recorded by the tests

Of the five night-time predictions, only the one that was *not* a new mechanism (plain confinement applied to m = 3) produced a usable gain; the new mechanisms (parity, counted splits, mass-gap branching) each gave ≤ 0.001 at the binding point. The curiosity agent had scored N3 and N5 as "PURSUE"/"KEEP-EXPLORATORY"; the measurements demoted them. This is recorded in [DEAD-ENDS.md](DEAD-ENDS.md).
