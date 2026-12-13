# Results, 12–13 Dec (research frontier, state at 13 Dec 10:40)

AI-only. **No result here has been checked by a human.** Status labels:
- **PROVED (machine)** — an exact or Arb run printed a final line under the project's rule ("Arb-proved only … PROOF OK", or the search's certify step with fallback 0), on AI-written, mostly unrefereed code.
- **AI-refereed** — additionally checked by an independent AI referee.
- **[P] paper** — proved on paper by an agent, unrefereed.
- **[N] float** — floating-point evidence only.
- **[C]** — conjecture.

## 1. New degrees proved on 12–13 Dec

| Result | Status | Evidence |
|---|---|---|
| Boyd's bound for **every k at d = 28, 29, 30, 31** | PROVED (machine), unrefereed JS/Python | [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md) rows 28–31 |
| Boyd's bound for **every k at d = 32** (13 Dec 08:30) | PROVED (machine): 5,562,043,708 nodes; 699,720 in-disc polynomials = exactly the cyclotomic products; 2 other factors certified outside; fallback 0 | SEARCH-LOG.md row 32; [drive6.log](../../boyd-cowork/explore/f345_code/search/drive6.log) 08:30 |
| **k = 4, d = 41** (13 Dec 10:20) | PROVED (machine) + **AI-refereed SOUND WITH FIXES** (no soundness error; F1–F7 procedural/documentary) | [region.log](../../boyd-cowork/explore/f345_code/region.log) `k4OPUC_d41 … (Arb-proved only) : PROOF OK 2324s`; [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) §7; [K4-OPUC-REFEREE.md](../../boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md) |
| k = 4, d = 44–53 (12 Dec 12:16–18:59; 44–45 use the confinement lemma) | PROVED (machine) — details in archive part 2 | region.log |
| k = 5, d = 75–80 and higher stages (12 Dec) | PROVED (machine) | region.log; [explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) |

**Resulting gaps (13 Dec 10:40):** k = 4: **33–40 and 42–43**; k = 5: **33–74**. All other (k, d) with k ≥ 1 are covered by the project's proved rows (k = 1, 2, 3 all d; k ≥ d/3; search d ≤ 32; certificates k = 4 d ≥ 44, k = 5 d ≥ 75) — except the wedge 6 ≤ k < d/3 at d = 33–223, which the coordinator's segment table lists as open and which is outside this part's scope (`COORD 06:26Z`).

## 2. New lemmas and theorems on paper [P] (unrefereed unless noted)

| Statement | Where |
|---|---|
| **Lemma C** (coupled certificate, single degree): tilted, two-annulus balayage certificate for σO_4 + Σβ_nO_n with cyclotomic and integer keys — AI-refereed (re-derived by the referee) | K4-OPUC.md §7.1 |
| Coupled reduction for m = k = 4: c_in has finite Verblunsky sequence (e^(−x), g1, g2, g3, σ); O_n = −I_n(x, g) for n < 4 | K4-OPUC.md §1 |
| Pull-back identity LP_4^circ(d) = 4 LP_1^pt(d/4) [P modulo strong duality; float agreement 1e−4] | [K4-PICK.md](../../boyd-cowork/explore/f345_code/K4-PICK.md) §3 |
| Rotated self-resultants: Res(P(z), P(ωz)) is a nonzero algebraic integer norm for P not of the form Q(z^q) | [K4-GAS.md](../../boyd-cowork/explore/f345_code/K4-GAS.md) §2.6 |
| **Theorem 2** (Fable A): h/g ∈ ℤ⟦z⟧ for two real Blaschke products iff they come from an integer unit polynomial | [FABLE-A.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-A.md) §1 |
| Lemma 1 (Fable A, window facts): for M < φ, \|a_m\| = 1; for m = k, a_k = σ and \|γ_k(c_out)\| > θ^(1/2) − 1 | FABLE-A §1 |
| Theorems 3, 4 (Fable A): relaxed problem still arithmetic; classification of the d → ∞ limit as pairs (A, Q) [P-cite: Salem–Pisot/Cantor from memory] | FABLE-A §1 |
| **Lemma 4 "second quantum"** and **Lemma 6 "five-term kill"** (Fable B) | [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §2 |
| **Theorem R** (Fable B): no admissible P with k = 4, m = 4, 33 ≤ d ≤ 43, **conditional on CERT and REG** | FABLE-B §2 |
| The pull-back point g = 0 is excluded on paper for m = 4 in the window (S_8 ≥ −11.89 > −12 at d = 43, etc.) | FABLE-B §3 |
| Echo identity a_m γ_0 = Π_{j<m}(1 − γ_j²)(γ_m − γ'_m); transfer-matrix proof of the affine law | [INSIGHTS.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/INSIGHTS.md) A1, A2 |
| Res(P, P*) = ±Π_{Φ_q \| C} Res(P, Φ_q) for m = k | FABLE-B §7 |

## 3. Proved in Lean during this period by the exploratory track (details: archive part 4)

| Theorem | Status | Where |
|---|---|---|
| Schur–Cohn **inertia theorem** (Jensen + homotopy, no argument principle) and counted confinement at several radii | builds, standard axioms, promoted to STRICT | [Explore.Inertia.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/explain/Explore.Inertia.md) |
| **Ronkin function**: convex; value at 0 = x; left slope at 0 = k | builds, STRICT `Basic/Ronkin.lean` | [Explore.Ronkin.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/explain/Explore.Ronkin.md) |
| **Mass gap** for q = 3: log\|Res(P, Φ_3)\| = 0 or ≥ log 3 | builds, Explore | [Explore.MassGap.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/explain/Explore.MassGap.md) |

## 4. Quantitative findings [N] that shaped decisions

| Finding | Value | Where |
|---|---|---|
| Search cost growth | ×1.61–1.63 per degree (nodes), survivors ×1.3 | [explain/SEARCH.md](../../boyd-cowork/explore/f345_code/explain/SEARCH.md) §3 |
| Certificate-method front | d*(k) ≈ 1.54k² + 5.67k (float limits 7, 17.6, 31.0, 47.5, 66.9, 89.7, 113.6 for k = 1..7) | [GAP-PATTERN.md](../../boyd-cowork/explore/f345_code/GAP-PATTERN.md) |
| Coupled LP at d = 41 / 36 / 32 (point g = 0) | 0.983 / 0.987 / 0.992 (old method 0.997 / 1.002 / 1.008 at zero remainder) | K4-OPUC.md §2 |
| Coupled finite covers with keys | 0.9758 (d = 41), 0.9799 (36), 0.9829 (32) | K4-OPUC.md §5–6 |
| R(z⁴) keys alone | g_4 0.9862 at d = 41 | [K4-KEYS.md](../../boyd-cowork/explore/f345_code/K4-KEYS.md) |
| PB fails for the relaxation | +0.0003…+0.0006 | K4-PICK.md §4 |
| m = 3 at d = 32 with confinement | 0.997 → 0.988 (with remainder) | [K4-TESTS.md](../../boyd-cowork/explore/f345_code/K4-TESTS.md) §2a |
| Theorem R soft inputs | B_5..7/n ≤ 0.39; max \|S_n\|/n 0.787; S_8 ≥ −9.55 | K4-TESTS.md "Theorem R test" |
| Strong Boyd on height-1 polynomials, degree ≤ 13 | min (x + kτ)/L = 1 exactly at Boyd's family, ≥ 1.142 elsewhere | FABLE-A §2 |
| Limit pairs J∞ | 27,370 samples, none with M(A) < φ | FABLE-A §2 |

## 5. Conjectures put forward [C]

- **Strong Boyd:** M(P)·house(P)^k ≥ θ^(3/2) (Fable A).
- **J∞:** limit pairs with ≥ 1 inside root have M(A) ≥ φ (Fable A).
- **Signed rigidity** for m = k − 1 (Fable B §5) — would close row m = 3 by structure.
- **PB** for genuine integer polynomials (true in every sample; false for the relaxation).
- Finiteness of an index-4 Dufresnoy–Pisot-style Schur tree (CURIOSITY N9; Fable A Route B).
