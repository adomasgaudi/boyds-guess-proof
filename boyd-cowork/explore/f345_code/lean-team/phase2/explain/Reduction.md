# Reduction: the configuration of P (R2; paper draft, AI-only)

Standing assumptions: P admissible, a unit, not reciprocal. Then no root lies on the circle (Basic/UnitCircle), k roots lie inside and d − k outside, and x = log M(P) > 0.

## The picture

The inside roots form one layered medium, the reflected outside roots another. Each is a finite Blaschke product (an all-pass filter), with surface reflection e^{−x} = 1/M. Their ratio is the integer series f. Because f ≡ 1 to order m, the two media cannot be told apart for m time steps: they share their first m layers. At time m their echoes differ by exactly a_m·e^{−x}, an integer times the surface reflection. But each medium has only k, respectively d − k, layers, and no echo is stronger than a perfect mirror allows. These two facts give the index bound and Lemma S0.

## RootPolys.lean and SignedBlaschke.lean — the two polynomials

`insidePoly P` = ∏_{|β|<1} (X − β) and `reflectedOutsidePoly P` = ∏_{|β|>1} (X − 1/β), both real and monic (the root sets are closed under conjugation), of degrees k and d − k, with all zeros in the open disc. Their constant terms have modulus ∏_{|β|<1}|β| = 1/M = e^{−x} (because |P(0)| = 1) and ∏_{|β|>1}|β|^{−1} = e^{−x}. A real Blaschke product u/u* has constant term u(0); `signedBlaschke u` = sign(u(0))·u/u* has positive constant term |u(0)|, and multiplying by ±1 changes neither Schur-ness, nor the moduli of the Schur parameters, nor the log-derivative coefficients (SignedBlaschke).

## InsideOutside.lean — the two scatterers

c_in = `blaschkeIn P` = σ·insidePoly/insidePoly*, c_out = `blaschkeOut P` = σ′·reflectedOutsidePoly/reflectedOutsidePoly*.
- Both have constant term e^{−x} (stated first: this is what the sign normalisation is for).
- Both are Schur functions (R1's `blaschke_isSchur`).
- Their log-coefficients are I_n and −O_n (RootSums; the reflected roots give −O_n because ρ ↦ 1/ρ flips the sign of ρ^n − ρ^{−n}).
- **c_in = f·c_out** (`blaschkeIn_eq_recipRatio_mul`). Proof: both sides have constant term e^{−x} (`coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut`), and log-derivative coefficients S_n + (−O_n) = I_n on the right, I_n on the left; a series is determined by its constant term and its logarithm (`eq_of_logDerivCoeff_eq`). In Witt-vector language this is the injectivity of the ghost map: a series 1 + Σ a_n z^n is determined by its ghost components (the coefficients of z·d log), so the identity can be checked on logarithms, where it is additive.

## Layers.lean — the two media agree to order m

c_in − c_out = (f − 1)c_out = z^m · w·c_out (`blaschkeIn_sub_blaschkeOut`; `echoSeries` = w·c_out). Hence
- the Taylor coefficients agree below m (`coeff_blaschkeIn_eq_of_lt`);
- hence their Schur parameters agree below m (`schurParams_shared`, by locality of the Schur algorithm, `schurParam_eq_of_coeff_eq`): γ_j = γ′_j for j < m, with γ_0 = e^{−x};
- at order m the difference is the echo: [z^m]c_in − [z^m]c_out = a_m e^{−x} (`coeff_firstIndex_blaschkeIn_sub_blaschkeOut`; a_m = `firstCoeff P`).
The n-layer theorem (R1) says |γ_j| < 1 for j < k and |γ_k| = 1, and the same for c_out with d − k.

## IndexBound.lean — m ≤ min(k, d − k)

P-free form (`shared_schurParams_le`): two Schur functions with a and b paramList (|γ_j| < 1 below the depth, |γ| = 1 at the depth) that share their first m parameters and are different satisfy m ≤ a and m ≤ b. Proof: if m > a and a < b, the shared parameter at index a has modulus 1 for one function and < 1 for the other; symmetrically if b < a; if a = b, all parameters up to a unimodular one agree, so the two functions are equal (Schur rigidity). For P, c_in ≠ c_out since otherwise f = 1 and P would be reciprocal. This replaces the 700-line winding-number/IVT proof of the working tree; k = 0 needs no special case.

## LemmaS0.lean — the echo cannot be large (coefficient route)

The first-order Schur bound |[z^m]c| ≤ 1 − c(0)² applied to both media gives |a_m| e^{−x} ≤ 2(1 − e^{−2x}), i.e. |a_m| ≤ 4 sinh x, so

  |S_m| = m|a_m| ≤ 4m sinh x   (`abs_skewTrace_firstIndex_le`; paper name: Lemma S0).

This needs no affine law (insight A1). With quantisation it gives sinh x ≥ 1/4 (`sinh_logMahler_ge`), i.e. M(P) ≥ (1 + √17)/4 ≈ 1.2808 for every non-reciprocal unit, about 97% of Smyth's θ. Its first consumer is `logMahler_pos` (x > 0), used by the k = 1 row.

## LayerDifference.lean — the second view (affine route)

The affine law of R1 applied to both media with their shared paramList (`insideTrace_firstIndex_eq_affine`, `neg_outsideTrace_firstIndex_eq_affine`; these two are the export used by the working certificate rows through `schurHyp_from_clean`), with R = `sharedRadius P` = ∏_{1≤j<m}(1 − γ_j²): I_m = C + 2m sinh x ∏_{1≤j<m}(1 − γ_j²)γ_m and −O_m = C + 2m sinh x ∏(1 − γ_j²)γ′_m with the same centre C, so

  S_m = 2m sinh x ∏_{1≤j<m}(1 − γ_j²)(γ_m − γ′_m)   (`skewTrace_eq_param_difference`):

the primary echo from layer m, transmitted down and up through m shared layers. 0 ≤ R ≤ 1 (`sharedRadius_nonneg`, `sharedRadius_le_one`). Its consequence `abs_skewTrace_firstIndex_le_sharedRadius` (|S_m| ≤ 4m sinh x · R) sharpens Lemma S0 by the transmission factor R ≤ 1.
