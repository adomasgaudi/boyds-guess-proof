Status: AI-only, unrefereed (12 Dec 2026). Files: `neuro/stage2/spec_ring.py` (certificate spec, 19 lines), `neuro/stage2/check_reduction.py` (float check), `lean/GodelMonodromy/NeuroBoyd/RingBump.lean` (algebra).

# The head-direction ring attractor: exact stability and a certified spectral gap

## 1. Model

This is a threshold-linear ring network in the continuum limit, of Ben-Yishai–Bar-Or–Sompolinsky type, used as a model of head-direction cells. The rate is m(φ), φ on the circle:

  τ ∂m/∂t = −m + [ (J ∗ m)(φ) + I0 ]_+,   with J(φ) = J0 + J1 cos φ and (J ∗ m)(φ) = (1/2π) ∫ J(φ − ψ) m(ψ) dψ.

Here J0 is uniform inhibition or excitation, J1 is tuned excitation, and I0 > 0 is the uniform drive.

**Bump.** m(φ) = A [cos φ − cos a]_+, with half-width a ∈ (0, π). Write s = sin a, c = cos a. Self-consistency gives

  J1 (a − s c) = 2π,   A (c + J0 f0) = −I0,   f0 = (s − a c)/π.   [paper: direct integration]

So the bump exists (A > 0) iff u := c + J0 f0 < 0, and then u = −I0/A. Define w := −u = I0/A, the drive relative to the bump amplitude.

**Linearisation.** On the active set, perturbations are combinations of 1, cos φ and sin φ. Off it they decay at rate −1. The sin-mode has eigenvalue exactly 0: this is the translation mode, the marginal direction of the attractor. The two even modes have eigenvalues λ = μ − 1, where μ runs over the eigenvalues of

  M_e = [[J0 a/π, J1 s/π], [J0 s/π, J1 (a + s c)/(2π)]].   [paper: moments of χ_a]

Checked against a direct simulation of the discretised ring (N = 1200), whose leading Jacobian eigenvalues agree with the closed form to 3–4 digits at 4 parameter points; the translation eigenvalue is O(1/N). [numerical: `check_reduction.py`]

## 2. Exact characterisation: stable ⟺ exists

With T = tr(I − M_e) and D = det(I − M_e):

- **Lean (`RingBump.det_identity`):** D = −2 s (c + J0 f0)/(a − s c) = 2 s w/(a − s c).
- **Lean (`trace_identity`):** T = 1 − J0 a/π − 2 s c/(a − s c).
- **Lean (`trace_at_border`):** on the border u = 0, T·(s − a c)(a − s c) = s (a − 3 s c + 2 a c²).
- **Paper:** 2(a − 3 s c + 2 a c²) = x(2 + cos x) − 3 sin x with x = 2a. This is positive on (0, 2π): it vanishes at 0, and its derivative 2 sin(x/2)[2 sin(x/2) − x cos(x/2)] is positive there. Also s − a c > 0 and a − s c > 0 on (0, π). T is decreasing in J0, and existence means J0 is below the border value. So T > 0 throughout the existence region.

**Theorem 2.1 (paper + Lean algebra).** For every half-width a ∈ (0, π) and every J0, the bump is linearly stable (all eigenvalues other than the translation mode have Re λ < 0) iff it exists with positive drive (u < 0). At the border u = 0, one even eigenvalue crosses 0. Proof: a real 2 × 2 matrix has both eigenvalues in Re > 0 iff T > 0 and D > 0. D > 0 ⟺ u < 0, and T > 0 there by the above.

## 3. Certified uniform spectral gap

**Theorem 2.2 (CERT: engine prints `PROOF OK`).** For every a ∈ [0.78, 2.36] ⊃ [π/4, 3π/4] (45° to 135° half-width) and every drive ratio w = I0/A ∈ (0, 1], every non-translational eigenvalue of the linearised bump satisfies

  Re λ ≤ −(19/50) · w = −0.38 · I0/A.

Proof shape. With g = 0.38 w, B = (1 − g)I − M_e has eigenvalues with Re > 0 iff tr B = T − 2g > 0 and det B = D − gT + g² > 0. Since D = 2sw/q with q = a − sc, the second condition divided by w > 0 is 2s/q − 0.38 T + 0.38² w > 0. There is no degeneracy at w → 0: this is why the coordinates (a, w) were chosen, and they make the parameter set a box. `spec_ring.py` proves both inequalities over the closed box [0.78, 2.36] × [0, 1] with the unified engine (Arb balls, mean-value form, bisection). It needs 179 boxes and about 8 s.

Run:

```
python neuro/stage2/spec_ring.py 0.38    # PROOF OK
python neuro/stage2/spec_ring.py 0.41    # NOT proved; stuck at (a, w) = (2.36, 1)
```

**Margin and tightness.**
- Float margin: the infimum of gap/w over the box is 0.3985, at (3π/4, 1).
- κ = 0.38 is 4.6% below it. κ = 0.41 fails at exactly the corner the float scan predicts. This is the "test on the extremal case" check.
- As w → 0 the true ratio rises to about 0.73, so the linear bound is conservative at small drive.

Soundness rests on `engine.py` (whose control flow is Lean-proved: `BoydEngine/Engine.lean`) and on the spec. The spec adds Jet rules for sin and cos (d sin = cos, d cos = −sin). It uses no pruning and no monotonicity shortcuts.

## 4. Predictions and data comparison

Predictions of the model:
- (P1) Tuning curves are truncated cosines, A[cos(φ − φ0) − cos a]_+. Their half-width a is set by J1 alone, through J1 = 2π/(a − sin a cos a), so the width is invariant to the drive I0 (contrast invariance).
- (P2) The amplitude relaxes at rate at least 0.38·I0/A (Theorem 2.2) while the bump position diffuses freely (translation eigenvalue 0). So amplitude fluctuations should decorrelate fast, and position fluctuations slowly.

**Comparison with recordings: NOT DONE.** It needs a public head-direction dataset, for example the Peyrache et al. 2015 anterodorsal-thalamus recordings (file `Mouse32-140822.nwb`, distributed through the pynapple tutorials on OSF). Downloading requires the user's permission, which has not been given yet.

The planned test:
1. Fit truncated-cosine and von-Mises tuning curves per cell.
2. Read off a; check that it lies inside the certified box.
3. Test width invariance across running-speed or arousal strata (P1).

## 5. Novelty and obstruction

- **Not new:** the bump solution and its linear stability analysis are classical (Ben-Yishai, Bar-Or and Sompolinsky 1995, and later work). Theorem 2.1 is probably known in some form.
- **New in form, as far as I know:** an interval-arithmetic certificate of a uniform spectral gap over a whole parameter box, with exact coordinates in which the gap does not degenerate.
- **Obstruction:** the 2 × 2 reduction relies on the connectivity having only harmonics 0 and 1. With a third harmonic, the active-set geometry changes and the reduced matrices grow. The engine still applies, but the spec would need the bump's existence region as a constraint. That region is not a box in any coordinates I found.
