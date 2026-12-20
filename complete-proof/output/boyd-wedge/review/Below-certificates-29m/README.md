# Fewer certified circle cells for the 29-row certificate

These are exact counts for three ways to cut the circle work in `boyd_nonreciprocal_units_29_native`. They use the shared fixed-point Taylor estimator from [taylor_circles.py](../Below-certificates/taylor_circles.py) on the frozen [columns-29.json](../Below-certificates-29/columns-29.json), whose thresholds are unchanged. The scripts write only to this folder. [counts.json](counts.json) holds every number below.

## Result

The compact pipeline [BC29cCircleCheck.lean](../Below-certificates-29c/BC29cCircleCheck.lean) already recomputes Taylor data and bisects adaptively, so it stores no cells. None of the three levers shrinks stored data below the cap grid it already has to state. They only cut checker work, and none cuts it much:

| Lever | Caps certified directly | Taylor leaves | Extra stored data | Lean |
| --- | ---: | ---: | --- | --- |
| Frozen certificate | 332 | 15,394 (30,456 evaluations) | none | existing |
| Radial, frozen thresholds | 304 | 15,332 | none (decidable from the grid) | `BelowCertRadialInterp` passed |
| Radial, tightened bounds | 289 | 14,922 | 17 rationals | `BelowCertRadialInterp` passed |
| Taylor order 3 / 8 | 332 | 15,652 / 15,390 | none | order is fixed at 5 in `Taylor.Coeffs` |
| Range test on 8 sub-intervals | 332 | 15,033 (29,734 evaluations) | none | not built |
| Greedy non-dyadic cells | 332 | 10,554 | about 10,554 endpoints | existing checker |
| Fourier for 71 caps | 261 Taylor caps | 7,859 | 97,971 integers (835K chars) plus root enclosures | not built |

## Radial caps

[radial.py](radial.py) chooses the cheapest set of caps to certify directly. Each remaining cap follows from Hadamard's three-circle bound between two certified circles, or from the maximum principle on a larger circle. Retained caps may use a bound between the true maximum and the frozen threshold. Every derivation inequality is checked in exact rational arithmetic, and every tightened bound has a passing Taylor partition. [radial_frozen.py](radial_frozen.py) allows only the frozen thresholds. The derived caps are listed in [radial.json](radial.json) and [radial-frozen.json](radial-frozen.json).

The frozen thresholds lie about 1e-4 above the true circle maxima ([maxima.json](maxima.json)), while the maxima are convex in the depth. Chords therefore rarely fit under an intermediate threshold. Most derived caps are the deepest, one-cell caps.

[BelowCertRadialInterp.lean](../Below-certificates-29/BelowCertRadialInterp.lean) passed the guarded kernel check in 16.7 s. All four theorems depend only on `propext`, `Classical.choice` and `Quot.sound`.

```lean
theorem cap_of_depths {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {yi yj yk A B c : ℚ}
    (hik : yi < yk) (hij : yi ≤ yj) (hjk : yj ≤ yk)
    (hA : LogCircleCap r (Real.exp (-(yk : ℝ))) A) (hB : LogCircleCap r (Real.exp (-(yi : ℝ))) B)
    (hc : A + (B - A) * (yk - yj) / (yk - yi) ≤ c) :
    LogCircleCap r (Real.exp (-(yj : ℝ))) c
theorem cap_of_interp {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {l m U A B c : ℝ}
    (hlU : l < U) (hlm : l ≤ m) (hmU : m ≤ U)
    (hA : LogCircleCap r (Real.exp l) A) (hB : LogCircleCap r (Real.exp U) B)
    (hc : linearBetween l U A B m ≤ c) : LogCircleCap r (Real.exp m) c
theorem cap_of_outer {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {R ρ A c : ℝ}
    (hR : 0 < R) (hρ : ρ ≤ R) (hA : LogCircleCap r R A) (hc : A ≤ c) : LogCircleCap r ρ c
theorem cap_mono {r : Row} {radius A c : ℝ} (h : LogCircleCap r radius A) (hc : A ≤ c) :
    LogCircleCap r radius c
```

These lemmas are corollaries of `BelowRadial.radialCaps`.

## Taylor cells

Order is not a parameter of the checker, since `Taylor.Coeffs` has exactly six fields. In Python, [order.py](order.py) changes only the estimator order and the logarithm remainder. Orders 3, 5 and 8 give 15,652, 15,394 and 15,390 leaves.

The coefficient-sum range bound is not the bottleneck either. [sharp.py](sharp.py) bounds each cell's model on 2 to 32 sub-intervals and removes at most 2.4% of the leaves. Replacing the logarithm's fallback constant with an odd-degree partial sum, an upper bound for every η > −1, changes no count on row 14 ([oddlog.py](oddlog.py)). The limit is the function itself. Auxiliary factors with roots near the circle vary sharply over a cell, and the cap margins are small. A greedy partition with maximal cells ([greedy.py](greedy.py)) needs 31% fewer cells, but its endpoints are not dyadic and would have to be stored.

## Fourier caps (option, not formalized)

The paper witnesses in [fourier.py](../../below-nine/lean-cert/fourier.py) need every auxiliary root inside a known disc. They also store squares totaling 97,971 integers, or 835,000 characters. That is about three times the compact pipeline's whole budget, and more than the 7,535 cells it replaces would take even if they were stored. A sound Lean version needs these parts:

1. Factoring each auxiliary over ℂ with certified root discs. Some root lies within n·|Q(β)/Q′(β)| of each approximation β. If n such discs are disjoint, each holds exactly one root.
2. The series log|1 − w| = −Σ Re(wʲ)/j for |w| < 1, its tail bound, and the clipping inequality |1 − w|² ≤ (q/L)|1 − (L/q)w|² for |w| = q ≥ L with qL ≤ 1.
3. The identity |S(e^{iθ})|² = R₀ + 2Σ Rₖ cos kθ, and fixed-point soundness for coefficients up to degree 4,100.

It would save the 7,535 leaves of those caps, about 15,000 evaluations or half the circle work, which is a few minutes of native checking. The squares could be recomputed in the checker with untrusted floating-point arithmetic and verified exactly, which would remove the stored data. This only works on the native track. I did not formalize it because it would add data or code without reducing stored data.

## Reproduce

Run these from this folder with python-flint, numpy and psutil installed:

```powershell
python maxima.py; python radial.py 4; python radial_frozen.py 6; python order.py
python sharp.py; python greedy.py; python oddlog.py; python table.py
```
