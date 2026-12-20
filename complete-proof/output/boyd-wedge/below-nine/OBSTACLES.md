# The ten hardest things about closing 3.46 < d/k < 4.84

Coordinator's assessment, 19 Dec 2026, after reading every chain in this folder. "Slope" means d/m (m = first mismatch ≤ k); all results are stretch-invariant, so nothing finite remains once a slope is proved.

1. **Equality sits at the bottom.** Boyd's family x^{3n}+x^{2n}−1 has slope exactly 3 with R^d = θ^{3/2}. Any argument that reaches slope 3 must have zero slack in every step at that family. The current top chain wastes 0.10–0.46 per step there (synthesis.md), so it can only approach 3 asymptotically; it cannot arrive.

2. **The auxiliary-polynomial cap is a Fekete-type limit.** At the equality measure (mass 1/3 on the roots of z³−z²+1 after powering) every integer polynomial already passes the log test with equality, so no finite pool can be tight. The certified ceiling brackets contain the required cap at slopes 5 and 4 — it is not excluded, but the pool must grow without bound as the slope falls, and exception handling for high-degree factors gets harder exactly as the required degree of ±a^m (≥ d/m) gets smaller.

3. **Branch (B) is the real enemy.** With |Z| = 1 the case η s_{−m} > 0 (signed trace of a^{−m} positive) is where every dual stalls. It needs a one-sided cap on a trace that no small-house polynomial in the data even exhibits (all 347 records are branch (A)), so there is no empirical guidance and no tightness anchor.

4. **The witnesses are legal measures, not polynomials.** The blocking witness at 4.5 is realizable by one conjugation-symmetric measure, satisfies every moment, integrality and Schur constraint we impose, and fails only the pointwise proximity inequality (by 10⁷). Proximity is pointwise in each inside root; duals handle linear/convex functionals of measures. Turning a pointwise statement about individual roots into a uniform measure constraint loses exactly the information that kills the witness.

5. **Deep inside roots have measure zero but infinite leverage.** A single inside root at depth y/m with y ≫ 1 contributes e^{y}/m to Exc and to the inverse trace, while costing almost nothing in energy (one root of d). Every soft bound sees it only at order 1/m; only exact structure (A − h = z^m q, Res(P,P*)) sees it, and those are hard to linearize.

6. **Energy versus resultant.** The exact identity Σσ_K²/K = 2dx − log|Res| − cross terms is tight at Boyd only with the cross terms kept, and the cross terms are the Green potential of the outside roots at the inside roots — the same pointwise object as (4). Dropping them costs 0.33 at Boyd; keeping them reintroduces the pointwise problem.

7. **From below, the Mahler route needs a trade-off curve, not a floor.** The strip 3–3.004 uses M ≥ θ + gap. To reach slope s it needs M ≥ θ^{(3/2)(1−1/s)}: 1.372 at s = 4, 1.395 at 4.84. There are infinitely many nonreciprocal units with M < 1.40 (θ is a limit point of Mahler measures), so a global floor is impossible; the floor must depend on k/d. No such k-aware Smyth theorem exists in the literature.

8. **Flatness is tight at Boyd and strict elsewhere, but only qualitatively.** Theorem R (Galois) says the outside roots are never all on the house circle in the wedge, but it gives no δ. Quantitative versions go through root-separation or discriminant bounds, which are far too weak (they scale like d^{−C}).

9. **Smyth's method is blind to k.** Its input is the integer series f = εP/P* with f ≡ 1 mod z^m and |f| = 1 on the circle; the inside/outside split enters only through A(0) = h(0) = 1/M. The winding number 2k − d is visible, but no known inequality converts it into a Mahler bound. Making the method k-aware is a new idea, not an adaptation.

10. **Two fronts, one problem.** The top chain (house-radius Schur + energy + trace caps) and the bottom chain (Mahler + flatness) are dual views of the same trade-off (T): "average of log|B| over {|B|>1} ≥ (3/2) log θ for integer B". Progress on either front has been monotone but slowing (9 → 6.22 → 5.21 → 4.84 in a day; 3 → 3.004 and maybe 3.46). Meeting in the middle requires an argument that is tight at Boyd's family and still exploits integrality away from it; nothing we have does both.

What would change the picture: a uniform **depth cap** (mass of inside roots deeper than y/m bounded by an explicit decreasing F(y), proved from proximity + energy) — it kills every known witness at one stroke and is the one lever that attacks (3), (4), (5) and (6) together. Ten workers are on it and on the other nine items.
