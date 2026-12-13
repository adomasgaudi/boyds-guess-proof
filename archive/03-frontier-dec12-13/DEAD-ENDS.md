# Dead ends, 12–13 Dec (research frontier)

AI-only, unrefereed. Each entry: the idea, the number that killed it (or the reason), and the source. "d = 41" values are the m = 4 term g_4 for k = 4, which had to fall below ≈0.993 to survive the ≈0.006 rationalisation loss. Float unless marked [P].

## A. Search

| # | Idea | Why dead | Source |
|---|---|---|---|
| S1 | k-restricted exact search (only polynomials with exactly k roots inside) | the top-down tree sees only positive moments; k needs negative moments (low coefficients, fixed last). A bidirectional tree with an exact Pick/Krein–Langer inertia test was 51×, 186×, 536× *worse* at d = 6, 7, 8; the bottom side has no thin disc | [f7_KSEARCH.md](../../boyd-cowork/explore/f345_code/f7_KSEARCH.md) §3 |
| S2 | "Radius-1 Toeplitz has at most k negative eigenvalues" as a prefix test | FALSE: one root at \|w\| > 1 already gives N − 1 negative eigenvalues | f7_KSEARCH.md §2 |
| S3 | Restrict to case m = k (P − εP* = ±z^k·cyclotomic) | saves a factor of a few at most; enumerating E first is worse | f7_KSEARCH.md §4 |
| S4 | Brute-force search to close k = 5 (d ≤ 74) | ~3 × 10⁹ CPU h at d = 74 alone | [01-SEARCH.md](01-SEARCH.md) §5 |
| S5 | Kernel (Lean) re-run of the search for d = 10–31 | ×1.6 per degree from 3 h at d = 9; d = 31 ≈ hundreds of thousands of hours; practical limit d ≈ 12–13 | `COORD 06:29Z` |

## B. k = 4 analytic / equidistribution

| # | Idea | Killing number / reason | Source |
|---|---|---|---|
| E1 | Explicit arithmetic equidistribution (Erdős–Turán, Bilu, Favre–Rivera-Letelier, Petsche) | d = 41: 1.54 (E–T), 1.36 (discriminant), 1.03 (Res(P,P*) with Boyd's inner value); error √(log d/d) ≈ 0.30–0.33 > scale 1/k; works only near d ≈ 95 (Res) or 1386 (disc) | [K4-EQUI.md](../../boyd-cowork/explore/f345_code/K4-EQUI.md) |
| E2 | Res(P, P*) energy with zero inner allowance | 1.0075, and the allowance is not a valid lemma (it excludes Boyd's own polynomial) | K4-EQUI.md |
| E3 | Energy constraints (discriminant, Res(P,P*)) inside the certificate LP | NEGATIVE: do not move k = 4/5 toward d = 41 | [fp_IDEAS.md](../../boyd-cowork/explore/f345_code/fp_IDEAS.md) §1 |
| E4 | Szegő / Killip–Simon sum rules | degenerate for finite Blaschke products (finitely supported measures) | `COORD 17:45Z`; K4-BRIEF |
| E5 | Tilted certificates alone | ≤ 0.001 | [f9_TILT.md](../../boyd-cowork/explore/f345_code/f9_TILT.md) |
| E6 | Tilt + confinement (without coupling) at d = 41 | 0.9958 — margin ~0.004 smaller than the ~0.006 rounding loss | f9_TILT.md |

## C. k = 4 arithmetic (GAS, KEYS, tests)

| # | Idea | Killing number / reason | Source |
|---|---|---|---|
| G1 | Rotated self-resultants Res(P(z), P(ωz)) ≥ 1 (new lemma [P]) | binding on the optimal face, but ΔB_4 ≤ 0.01 → term ≤ 0.0025 | [K4-GAS.md](../../boyd-cowork/explore/f345_code/K4-GAS.md) §2.6 |
| G2 | Unit charges (each root has mass exactly τ) | ≤ 0.002 certifiable; invisible to any separable certificate | K4-GAS.md §2.1 |
| G3 | Adapted integer keys by LLL (deg ≤ 40); p-adic/congruences/Newton polygon; Hankel/Toeplitz/power-sum integrality | 0 | K4-GAS.md §3 |
| G4 | Coulomb-gas large deviations; stability/dynamics readings | analogy only, no inequality | K4-GAS.md §2.7–2.8 |
| K1 | Beurling–Selberg majorants, Vaaler polynomials, large sieve as keys | ≥ the LP value (LP argument) [P] | [K4-KEYS.md](../../boyd-cowork/explore/f345_code/K4-KEYS.md) §3 |
| K2 | Small-Mahler-measure non-cyclotomic keys | 0.9958 at d = 41 (0.6 %) | K4-KEYS.md §5 |
| T1 | Parity-forced real root (CURIOSITY N3) | 0.0008 at d = 41 (0.00003 coupled); alive but small at d = 33 (0.001–0.003); < 0.0005 for k = 5, d = 60 | [K4-TESTS.md](../../boyd-cowork/explore/f345_code/K4-TESTS.md) §1 |
| T2 | Counted 2 + 2 / 3 + 1 confinement splits on the d = 41 corner boxes | 0.0003–0.0005 (kill line 0.002) | K4-TESTS.md §2b |
| T3 | Mass-gap (norm-gap) branching on inactive keys (N5) | gain 0.000000 in all four LPs (degenerate optimum) | K4-TESTS.md §4 |
| T4 | R5.2 "wall and excess smaller at odd d" | refuted: excess larger with parity | K4-TESTS.md §1 |
| T5 | "Duals jump between top and 0.96 top" (INSIGHTS v2.10) | refuted: only the wall position moves | K4-TESTS.md §3 |

## D. Pull-back principle and uniform arguments

| # | Idea | Why dead / blocked | Source |
|---|---|---|---|
| P1 | Prove PB from (A1) + (A2) + Schur geometry | PB is FALSE for that relaxation by +0.0003…+0.0006 (ridge γ_3 ≈ ∓γ_1); needs arithmetic beyond Res(P, Φ_q) ≠ 0 | [K4-PICK.md](../../boyd-cowork/explore/f345_code/K4-PICK.md) §4 |
| P2 | Averaging over 4th roots of unity (Lemma U/old Theorem R route) | needs \|c_out\| bounded below, false at finite d | K4-PICK.md §4; f10_JOINT.md §3 |
| F1 | "Smyth with a zero-free radius": x + mτ ≥ L for the first index m | FALSE: x^n + x + 1; 0.896 at (13, 4) — the weight must be k (Strong Boyd) | [FABLE-A.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-A.md) D1 |
| F2 | Dimitrov's hedgehog (integer √(f_4/f_2)) | constant 2^(1/4): dτ ≥ (log 2)/4 = 0.173 < L; inside roots make it worse | FABLE-A D2 |
| F3 | Sharpened sup-norm route | potential under a root ≈ 0.5 at δ = 0.04 vs 0.06 allowed; only the 4th Fourier mode is small, not the sup | FABLE-A D3 |
| F4 | Frobenius push-forward P_4 | gives sinh 4x ≥ 1, weaker than sinh x ≥ 1/4 | FABLE-A D4 |
| F5 | L² (Parseval) echo | needs the L² norm of e^U at depth δ, as spiky as F3 | FABLE-A D5 |
| F6 | Ronkin convexity for Fourier modes n ≥ 1 | no convexity: coefficients cos(nθ_j) of both signs | FABLE-A D6 |
| F7 | Classify all units with four roots inside and M < θ^(3/2) (as for k = 1) | probably infinite for k ≥ 2 (sub-reciprocal pairs give families) | FABLE-A D7 |
| F8 | Effective compactness → explicit d_0 | d_0 far above 44 | FABLE-A D8 |
| F9 | Closed-form inside bound σI_4/4 − 2 sinh x ≈ 2 sinh x(cosh x − 1)\|γ\|² | not a global inequality (fails by 4 % at \|γ\| = 0.05) | FABLE-A D9 |
| B1 | Dimitrov/Pólya with a minimal cut system | for unaligned angles capacity ≈ 1.02 > 1 | [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §8 |
| B2 | Hankel/Kronecker determinants of f | the d × d one is ±Res(P, P*); nothing new | FABLE-B §8 |
| B3 | Unit lattices at q = 8, 12, 5; phase quantisation arg P(i) ∈ (π/2)ℤ | one functional on a lattice; the symmetric fake measure sits at lattice point 0 | FABLE-B §8 |
| B4 | Harnack alone for m_0 | m_0 ≤ Φ(v) fails at d = 43 (3.005); repaired by integrality of μ_4 | FABLE-B §3, §8 |
| B5 | Positivity of masses for m < k | masses are signed; Harnack and Lemma 5 fail | FABLE-B §8 |

## E. Analogies judged empty

| # | Idea | Judgement | Source |
|---|---|---|---|
| A1 | The "QM prodigy" answer (flux quantisation, Bloch waves, Gauss's law) | owner: "this sounds like ai slop"; coordinator: metaphors with no theorem | `COORD 17:42–17:45Z` |
| A2 | Bohr–Sommerfeld/ħ reading of quantisation | DEAD (misleads: the integer is arithmetic, no action) | [INSIGHTS.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/INSIGHTS.md) D1 |
| A3 | Jost-function dictionary | DEAD as a second dictionary (opposite words to the Schur one) | INSIGHTS D2 |
| A4 | Coulomb repulsion smoothing the extremal measure | false at d ≈ 40 | INSIGHTS D3 |
| A5 | Kramers–Wannier duality | PARK: "a pretty identity that predicts nothing is a footnote at most" | [CURIOSITY.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/CURIOSITY.md) N8 |
| A6 | Inertia as "#outside = #{\|γ_j\| > 1}" | FALSE, counterexample (z − 2)(z − 3) | CURIOSITY R6.1; INSIGHTS v2.11 |
| A7 | The search's Toeplitz test as a corollary of inertia | not a corollary (Cayley concerns a different function) | INSIGHTS v2.11 |
| A8 | Explicit equidistribution, Beurling–Selberg/Vaaler, congruences | dead (curiosity's final list: "the extremum is an all-units ground state") | CURIOSITY "Final ranked list" |

## Lessons the agents drew

- "Margin first" (K4-BRIEF rule 1) killed four of five idea clusters within ~1 hour each, with a number.
- Every *new mechanism* tested on 13 Dec (parity, counted splits, mass-gap branching) gave ≤ 0.001 at the binding point; the gains came from *coupling* (≈0.013) and *non-cyclotomic keys* (≈0.011) ([05](05-FLOAT-TESTS.md) §4).
- Fable A: all analytic routes reduce to bounding one Fourier coefficient (O_4) of ~30 angles, "and only arithmetic bounds it".
