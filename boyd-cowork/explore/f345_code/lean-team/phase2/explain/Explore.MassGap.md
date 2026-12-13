Status: exploratory, BUILDS (13 Dec 2026, about 03:20; LEAN_NUM_THREADS=1). No comments, no `sorry`. `#print axioms` for `cyclotomic_three_energy_gap` and `minNormAboveOne_three`: [propext, Classical.choice, Quot.sound]. AI-only, unrefereed. Companion to R3's Explore/GroundState.lean (universal gap log 2).

# Explore/MassGap: the sharp gap of the cyclotomic charge field

**Paper sentence (CURIOSITY R6.3, adopted).** "Integrality gives each cyclotomic test a mass gap; the extremal fake configuration is a ground state of every test it feels, so the gap is invisible to it."

**Statement.** For a monic integer P with no root at a primitive q-th root of unity, the "energy" E_q(P) = Σ_β log|Φ_q(β)| = log|Res(P, Φ_q)| = log|N_{ℚ(ζ_q)/ℚ}(P(ζ_q))| satisfies

  E_q(P) = 0  or  E_q(P) ≥ log n_q,

where n_q is the smallest norm greater than 1 of an element of ℤ[ζ_q]. GroundState.lean proves the universal bound n_q ≥ 2. This file proves the sharp case q = 3 completely:
- `aeval_omega3_int`: P(ω) = a + bω with a, b ∈ ℤ;
- `abs_resultant_cyclotomic_three`: |Res(P, Φ_3)| = a² − ab + b², via ∏_β Φ_3(β) = P(ω)·P(ω̄) = |P(ω)|²;
- `int_sq_sub_mul_add_sq_ne_two`: a² − ab + b² ≠ 2;
- `cyclotomic_three_energy_gap`: E_3 = 0 or E_3 ≥ log 3;
- `minNormAboveOne_three`: the same in the form `MinNormAboveOne 3 3`.

The whole table below is stated as one claim, `claim_minNormAboveOne_table`. Proving it in general needs prime decomposition in cyclotomic fields, which is beyond an Explore module. Each entry could be done like q = 3 by an explicit norm form, but the forms have degree φ(q) ≥ 4 for the remaining q.

## Table of n_q for q ≤ 12 (from standard facts; no computation)

The method behind each entry: the norm of a nonzero non-unit element is a product of norms of prime ideals, so n_q ≥ the smallest prime-ideal norm, with equality when that prime ideal is principal. Here it always is: ℤ[ζ_q] has class number 1 for every q ≤ 22. Prime-ideal norms in ℚ(ζ_q):
- for p ∤ q: p^f, where f is the order of p mod q, so the norm is ≡ 1 mod q and > q;
- for p | q, write q = p^a·q': p^f with f the order of p mod q'.

| q | field (degree φ(q)) | smallest prime-ideal norm, attained by | **n_q** | gap log n_q |
|---|---|---|---|---|
| 1 | ℚ (Res = ±P(1)) | 2 | **2** | log 2 = 0.693 |
| 2 | ℚ (Res = ±P(−1)) | 2 | **2** | 0.693 |
| 3 | ℚ(√−3), 2 | 3, by 1 − ω (norm form a² − ab + b²) | **3** | log 3 = 1.099 (proved here) |
| 4 | ℚ(i), 2 | 2, by 1 + i | **2** | 0.693 |
| 5 | ℚ(ζ_5), 4 | 5, by 1 − ζ_5 (others: 11, 16, 81, …) | **5** | 1.609 |
| 6 | = ℚ(ζ_3) | 3 | **3** | 1.099 |
| 7 | ℚ(ζ_7), 6 | 7, by 1 − ζ_7 (others: 8 = 2³, 29, …) | **7** | 1.946 |
| 8 | ℚ(ζ_8), 4 | 2, by 1 − ζ_8 | **2** | 0.693 |
| 9 | ℚ(ζ_9), 6 | 3, by 1 − ζ_9 | **3** | 1.099 |
| 10 | = ℚ(ζ_5) | 5 | **5** | 1.609 |
| 11 | ℚ(ζ_11), 10 | 11, by 1 − ζ_11 (others: 23, 243, 1024, …) | **11** | 2.398 |
| 12 | ℚ(i, √−3), 4 | 4, by 1 − i (2 has e = 2, f = 2; 3 gives 9; 13 gives 13) | **4** | 1.386 |

Pattern:
- n_q = p for a prime power q = p^a, attained by 1 − ζ_q, whose norm is Φ_q(1) = p.
- For q with two distinct prime factors, 1 − ζ_q is a unit, and n_q is the smallest p^f over p | q (q = 6, 10: the field is the one of q/2; q = 12: n = 4).
- For q prime, n_q = q exactly. N5's "n_q ≥ q for q prime" holds with equality.

## What this explains, and how to check N5

- **The gap is real and grows with q** (log 7 ≈ 1.95 for q = 7, log 11 ≈ 2.40 for q = 11). But the LP's extremal measure keeps every ACTIVE key at energy exactly 0 (GAS: "every active resultant = 1"). It sits in the ground state of every test it feels, so no gap lifts it.
- **The only place the gap can act:** inactive keys whose LP slack s_q lies strictly between 0 and τ·log n_q (τ = L0/d is one root's mass in the LP). Imposing "E_q = 0 or ≥ log n_q" removes exactly those configurations.
- **Reader's check (N5, unchanged).** Take the dual optimum's inactive-key slacks for q ≤ 12 (fB_active output) and compare each with τ·log n_q from this table. At d = 41, τ ≈ 0.0103, so the window is ≈ 0.0071 (q = 1, 2, 4, 8), 0.0113 (3, 6, 9), 0.0143 (12), 0.0166 (5, 10), 0.0200 (7), 0.0247 (11). If no inactive slack falls in its window, the gap is useless at d = 41. I did not read fB_active for this; it was not requested.
