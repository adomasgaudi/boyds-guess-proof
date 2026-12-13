# The certificate chapter (BoydClean/Certificate/*, Arith/ResultantLog, Schur/SchurCohnConverse, Schur/Confinement): paper drafts

AI-only (R1 acting as R3, then R3b; revision 3 after G1 round 6). The code has no comments; this file is the paper paragraph for each file.

## The argument in four stages
1. **Circle budgets.** The certificate F (an integer polynomial with all roots on the unit circle) is bounded on three circles, each bound checked by the programs: the unit circle, an outer circle of radius R ≥ e^{L0/d0}, and an inner circle of radius r ≤ e^{−L0}. The outer half (unit circle at the outer level, outer circle) and the inner half (unit circle at the inner level, inner circle) are independent; the ordinary certificate is both halves together.
2. **Maximum principle.** Between two circles, a bound that holds on both circles also holds in the annulus between them. This turns the circle budgets into a bound at every point of the two annuli.
3. **Per-root budget.** At each root β of P: potential(β) ≤ budget(β) − (1/τ)·statistic(β), where τ = log house(P).
4. **Weak duality.** The resultant makes the total potential ≥ 0, and summing stage 3 over the roots gives sig·O_n ≤ certBound.
The LP picture: F is a charge distribution, log|F|/N is its potential, and the resultant is the energy of P's roots in that field (Explore/GroundState).

## WeakDuality
`weak_duality`: if potential(β) ≤ bound(β) − w·statistic(β) for every root, and Σ potential ≥ 0, then w·Σ statistic ≤ Σ bound.

## ResultantLog (Arith)
For monic P ∈ ℤ[X] and F ∈ ℤ[X]: Res(P, F) = ∏_β F(β) over the complex roots of P (`resultant_eq_prod_eval_roots`). If F(β) ≠ 0 at every root, the resultant is a non-zero integer (`resultant_ne_zero_of_eval_ne_zero`), and Σ_β log|F(β)| = log|Res(P, F)| (`sum_log_norm_eval_eq_log_abs_resultant`). The certificate uses the consequence `sum_log_norm_eval_nonneg`: the sum is ≥ 0, because |Res| ≥ 1.

## The maximum principle (StripMaxPrinciple, AnnulusMax)
In the coordinate w = log z, an annulus becomes a vertical strip, and the functions involved have 2πi-periodic norm. `norm_le_one_on_strip`: an entire function with periodic norm (hence bounded on the strip) that is ≤ 1 on both edges is ≤ 1 inside (Phragmén–Lindelöf). AnnulusMax applies this to two weighted functions, written in CertData's vocabulary (denom, sign, level, slope). Each has the same three lemmas: its norm, its differentiability, the periodicity of its norm.
- `outerWeighted` = F(e^w)·exp(denom·sign·(e^{nw} − e^{−nw})/τ − denom·level − denom·slope·w/τ). With the three lemmas, `outer_annulus_bound` (unit circle to radius e^τ) is two edge checks and one application of the strip lemma.
- `innerWeighted` = F(e^w)·exp(−denom·level + denom·slope·w). `inner_band_bound` is the general form: a bound level + slope·log(1/|z|) on two circles ρi < ρo holds between them. `inner_annulus_bound` (unit circle to the inner circle e^{−ℓ}, with the slack ℓ ≤ logRadius and slope ≤ 0) is its special case ρo = 1, ρi = e^{−ℓ}.

Every edge check has the same shape: |F|·e^{x−y} ≤ 1 exactly when |F|·e^x ≤ e^y (`mul_exp_sub_le_one_iff`).

## SinhRatio, RadialMono
sinh y / y is increasing and ≥ 1 (`sinh_div_self_le_sinh_div_self`, `one_le_sinh_div_self`). |F(r e^{iθ})| is non-decreasing in r ≥ 1 when all roots of F lie on the circle (`norm_eval_radial_mono`). Together they let the program test one outer circle with a single ratio bound.

## CertBound: the bound, before any certificate
`BudgetCoeffs` holds the four budget numbers: `outerLevel` and `outerSlope` (the budget outerLevel + outerSlope·log|β|/τ outside), `innerLevel` and `innerSlope` (the budget innerLevel + innerSlope·(−log|β|) inside). `certBound c L0 k s x` is the bound the programs compute from them. `le_certBound_of_dual` is the algebra of the last stage: the summed dual inequality, multiplied by τ and using τ < L0/d, becomes certBound.

## CertData: the certificate and its 16 conditions
Data (`CertData`, which extends `BudgetCoeffs`, so the four budget numbers are `C.outerLevel`, …, and `C.toBudgetCoeffs` is the tuple):
- `n`: which statistic O_n is bounded;
- `sign`: its sign;
- `minDegree`: the smallest degree d the certificate covers;
- `outerRadius` R;
- `innerRadius` r;
- `innerLogRadius` ≥ log(1/r);
- `sinhRatio` ≥ sinh y / y;
- `denom` N, the common denominator, so that log|F|/N is the potential;
- `F`.

`CertData.outerWeight θ` = sinhRatio·max(0, sign·cos nθ) − max(0, −sign·cos nθ) is the weight of the outer-circle test.

The conditions are grouped by `extends`, so that the types say "outer half + inner half":
- `CertShape`: 0 < N; 1 ≤ n; F ≠ 0; all roots of F on the circle; 0 < minDegree.
- `OuterRadii`: R ≥ e^{L0/minDegree}; sinhRatio ≥ sinh(nL0/minDegree)/(nL0/minDegree).
- `InnerRadii`: 0 < r; r ≤ e^{−L0}; innerLogRadius ≥ log(1/r); innerSlope ≤ 0.
- `OuterValid` = `CertShape` + `OuterRadii` +
  - `onUnitCircle_outer`: |F| ≤ e^{N·outerLevel} on the unit circle;
  - `onOuterCircle`: |F(R e^{iθ})|·e^{N·2n·outerWeight θ} ≤ e^{N(outerLevel + outerSlope)}.
- `InnerValid` = `CertShape` + `InnerRadii` +
  - `onUnitCircle_inner`: |F| ≤ e^{N·innerLevel} on the unit circle;
  - `onInnerCircle`: |F(r e^{iθ})| ≤ e^{N(innerLevel + innerSlope·innerLogRadius)}.
- `CertValid` = `OuterValid` + `InnerValid` + sign = ±1.

That makes 5 + 2 + 4 + 2 + 2 + 1 = 16 conditions. The programs test the unit circle once, against the smaller level; the cross-check `certValid_ofT4`/`certValid_toT4` shows that this single test is the same as the two unit-circle conditions.

## RootBounds: from circle budgets to the per-root budget
The file opens with the two per-root functions: `certStatistic` (sign·Re(β^n − β^{−n}) outside, 0 inside) and `certBudget` (the outer budget outside, the inner budget inside). `outsideRoot_bound` uses only `OuterValid`, `insideRoot_bound` only `InnerValid`. `OuterValid.potential_le_budget_of_outside`: for an outside root with |β| ≤ e^τ, potential ≤ certBudget − (1/τ)·certStatistic. Inside roots enter through `potential_le_budget_of_inside`, with the inner budget supplied by `insideRoot_bound` (the ordinary certificate) or by `AnnulusValid.potential_le_inner_budget` (the annulus variant).

## CertSums: the sums over the roots
`outsideTrace_eq_sum_re` (O_n as a sum of real parts), `sum_neg_log_norm_insideRoots` (Σ_inside −log|β| = log M(P)), `sum_split_by_circle`, and the two evaluations `sum_certStatistic` (= sign·O_n) and `sum_certBudget`.

## SmallHouse: what d·log house(P) < L0 gives
Every statement of the chapter is about `house P` itself, not about a chosen root of maximal modulus. From d·log house(P) < L0: τ = log house(P) satisfies τ < L0/d (`log_house_lt_div`), τ > 0 when no root is on the circle (`one_lt_house`, Basic/Roots), and log M(P) < L0 (`logMahler_lt_of_log_house`). `neg_log_norm_le_logMahler` and `InnerRadii.innerRadius_le_norm`: every inside root has −log|β| ≤ log M(P) < L0, so it lies beyond r ≤ e^{−L0}.

## CertLemma
`cert_lemma_core`: the four stages, for any inside budget. `cert_lemma` is the ordinary certificate (inner circle). `AnnulusCert.cert_lemma_annulus` takes inside roots confined to an annulus. `cert_lemma_confined` gets that annulus from two Schur–Cohn tests on P's inside polynomial.

## Corner, CellBound
On a cell [s1, s2] × [x1, x2], certBound is at most its value at an end of each interval. So it is at most its largest corner value (`certBound_le_cornerMax`). `CellEvidence` is the program's choice for a cell: either the `trivial` value 2n·x2·ratio, or a `certificate` whose corner maximum is at most the cell value. `outsideTrace_le_cell_bound` proves sig·O_n ≤ cellValue in both cases.

## CyclotomicCert
The programs' certificates are products of cyclotomic powers ∏ Φ_q^{e_q}. Such an F is non-zero and has all its roots on the circle (`roots_cyclotomicProduct_on_circle`), so `CertShape.of_cyclotomicProduct` gives the shape of a certificate from F = cyclotomicProduct l and the three positivity facts.

## Schur/SchurCohnConverse and Schur/Confinement (Lemma A)
`rootsInDisc_of_abs_schurCohnParam_lt`: if the Schur–Cohn parameters of u satisfy |γ_j| < 1 for j < deg u, then all roots of u lie in the open disc. The algorithm is the one that counts Blaschke layers. Applied to the dilation u(ρz) and to the dilated reverse u*(σz), it gives `norm_mem_Ioo_of_passesSchurCohnTest`: every root has |z| ∈ (1/σ, ρ). `insideRoots_confined` applies it to P's inside polynomial, and `cert_lemma_annulus` takes inside roots with |β| ∈ [ρi, ρo].

R5c added the converse and the annulus form. The test passes exactly when all roots lie in the disc (`passesSchurCohnTest_iff_rootsInDisc`; the "only if" half was already `abs_schurCohnParam_seq_lt` in Schur/SchurCohn). `RootsInAnnulus u ρIn ρOut` says every root has ρIn < |z| < ρOut. For u of degree n it is equivalent to: the roots of u(ρOut z) lie in the disc, and z^n u(ρIn/z) has degree n with roots in the disc (`rootsInDisc_dilate_iff`, `reflect_dilate_rootsInDisc_iff`, `rootsInAnnulus_iff_dilates`). This is how the trusted annulus field (`ConfinedToAnnulus`, Assembly.md) is stated by roots and checked by the test.

## Explore/GroundState
`chargeEnergy P F` = Σ_β log|F(β)| is ResultantLog's sum under a physical name, so `chargeEnergy_eq_log_abs_resultant` is ResultantLog's theorem, not a second proof. It is zero exactly when the resultant is a unit (`chargeEnergy_eq_zero_iff`). The energy is quantised (`chargeEnergy_quantised`, proved): it is the log of a non-zero integer, so it is 0 or at least log 2. `IsGroundState F S` says the energy is 0 for every P in a set S; if it fails, some P in S has energy ≥ log 2 (`log_two_le_chargeEnergy_of_not_isGroundState`): a gap. The certificate LP uses only energy ≥ 0, so it forgets the gap. Open question (not in the code): does the best LP certificate satisfy `IsGroundState` for the candidate polynomials, or could the gap be used to tighten the bound?
