Status: exploratory, BUILDS (13 Dec 2026; revised about 06:00: `BandValid` dropped in favour of R3b's `AnnulusValid`; imports the strict `Schur/CountedConfinement`). `Explore/SplitConfinement.lean`, 219 lines, no comments, no `sorry`. Axioms [propext, Classical.choice, Quot.sound]. AI-only, unrefereed. Author: ROUCHE.

# Explore/SplitConfinement: the certificate lemma when the inside roots sit in two separate annuli

## The statement

The certificate lemma (R3, `cert_lemma`) needs a bound for the potential W(β) = log|F(β)|/denom at each inside root β. The bound is the affine profile level + slope·(−log|β|). R3b's `cert_lemma_annulus` checks this bound on the two boundary circles of ONE annulus that contains all inside roots, using the maximum principle in the log-strip (`inner_band_bound` in Certificate/AnnulusMax).

When one inside root runs towards the unit circle (the k = 4, m = 3 situation: three roots near depth x/3, one near the circle), that single annulus has to stretch from the deep roots to the circle. The profile then has to hold across the whole stretch.

This file splits the inside region into two annuli, A₁ = [ρ₀, ρ₁] and A₂ = [ρ₂, ρ₃] with a gap ρ₁ < ρ₂.

1. **`cert_lemma_split`** (same profile on both annuli). If every inside root lies in A₁ ∪ A₂, the inner certificate condition only has to be checked on the FOUR boundary circles ρ₀, ρ₁, ρ₂, ρ₃. Nothing is required in the gap. The conclusion is exactly `cert_lemma`'s.
2. **`cert_lemma_split_levels`** (two levels ℓ₁, ℓ₂, common slope). With levels ℓ₁ on A₁ and ℓ₂ on A₂, the certificate bound holds with inner level equal to the **count-weighted average** (r·ℓ₁ + s·ℓ₂)/(r + s), where r and s are the numbers of inside roots in A₁ and A₂ (`splitCoeffs`). This is where the counts matter. The one root near the circle pays the high level ℓ₂, and the three deep roots pay only ℓ₁. One annulus would charge all four the worse level.
3. **`cert_lemma_split_counted`**, the end product. The location and the counts are certified by Schur–Cohn chains at the four radii, through `insideRoots_split_of_chains`. Suppose:
   - chainInside(u_{ρ₁}) = chainInside(u_{ρ₀}) + r,
   - chainInside(u_{ρ₃}) = chainInside(u_{ρ₂}) + s,
   - r + s = k,

   where u = insidePoly P and u_ρ = u(ρz). Then exactly r inside roots lie in ρ₀ < |z| < ρ₁, exactly s lie in ρ₂ < |z| < ρ₃, and the split certificate bound holds with levels (ℓ₁, ℓ₂).

   The radius hypotheses are bundled as `CountingRadius u ρ`: ρ > 0, no root on |z| = ρ, and no unimodular chain parameter.

## Why it is true

- **Per annulus.** Each annulus is a vertical strip in w = log z. F(e^w)·e^{−denom(level − slope·w)} is holomorphic and 2πi-periodic, so its modulus on the strip is bounded by its modulus on the two edges (`inner_band_bound`, reused unchanged). Every inside root lies in one of the two annuli, so its potential is bounded by the profile of its own annulus.
- **Summing.** Over the inside roots, Σ(level of its annulus) = r·ℓ₁ + s·ℓ₂, and Σ slope·(−log|β|) = slope·x. Then weak duality and `le_certBound_of_dual` are used exactly as in `cert_lemma`, with k·innerLevel replaced by r·ℓ₁ + s·ℓ₂.
- **The counts.** `countInAnnulus_add_chainInside` (AnnulusCount, via the Jensen-homotopy inertia theorem) gives the two annulus counts. If they add up to k = deg insidePoly, no inside root is left outside A₁ ∪ A₂ (`norm_mem_of_countInAnnulus_add_eq`, a multiset counting argument).

## Reuse and what is new

- **Reused unchanged:**
  - `inner_band_bound` (Certificate/AnnulusMax);
  - `cert_lemma_core`, `weak_duality`, `le_certBound_of_dual`, `sum_split_by_circle`, `sum_certStatistic`, `one_lt_house`, `log_house_lt_div`, `aeval`-level facts about `insidePoly`;
  - the counted confinement of `Explore/AnnulusCount`.
- **New:**
  - `withInnerLevel C ℓ`: the certificate C with its inner level replaced by ℓ. Each annulus is certified by R3b's `AnnulusValid L0 (withInnerLevel C ℓ) ρo ρi`; there is no separate band structure any more. `outerValid_of_withInnerLevel` recovers C's outer validity from either annulus, so no separate `OuterValid` hypothesis is needed. `potential_le_level` is `AnnulusValid.potential_le_inner_budget` read at level ℓ.
  - `splitBudget` and `sum_splitBudget`, the two-level analogue of `certBudget`/`sum_certBudget`.
  - The cost is that the outer-circle conditions appear in both `AnnulusValid` hypotheses. They are the same data, certified once by the program.

## What it predicts and what the program must supply

**Program side** (not done; brains only here). Per (x, g) box, Arb must certify:
- the four chain sign patterns of insidePoly(ρ_j z), uniformly on the box;
- no circle roots at the four radii;
- the four circle bounds for F at levels ℓ₁, ℓ₂.

The certificate LP then uses the inner level (r·ℓ₁ + s·ℓ₂)/k with (r, s) = (3, 1) for the m = 3 staircase.

**Prediction** (CURIOSITY R9.3(a), [C]). The m = 3 zero-remainder value at d = 32 should improve by about the m = 4 confinement gain or more. The degenerate root only costs its own share, (1/4)·(ℓ₂ − ℓ₁).

**Not covered:**
- different SLOPES per annulus. The inside sum would then need Σ_{A}(−log|β|) per annulus, which x does not determine; this is R9.3(e)'s Jensen-profile direction;
- more than two annuli. That is a direct induction on the same pattern, not written.
