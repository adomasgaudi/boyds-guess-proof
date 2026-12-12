# BOYD-HE-PUSH: can He Qijun's non-reciprocal bound be pushed toward Boyd's 0.4218?

> 2026-12-10, overnight, Vilnius time. Brief: study He's proof (Zenodo 24225091; Lean check `lean/HE-LEG.md`) line by line, find where it loses on Boyd's x³ + x² − 1 family, and try to raise the non-reciprocal constant above (log 2)/2 = 0.34657.
> Scripts: `explore/boyd-he-lib.js` (exact BigInt resultants and Gram determinants, roots), `boyd-he-e1.js` … `boyd-he-e4.js`. Every number below comes from them; run `node explore/boyd-he-eK.js`.
> **Labels:** [He] step of He's paper (as summarised in `PREPRINTS-CHECK.md` §2 and Lean-checked in `HE-LEG.md`) · [Lean] covered by the existing Lean file · [Proved here] my own short proof, not refereed · [Cited] classical, from memory unless a source is named · [Computed] · [Heuristic] · [Opinion].
> Notation: α a non-reciprocal algebraic integer of degree n, minimal polynomial P, house h, **t = n·log h**, s = number of conjugates outside the unit circle, r = n − s inside, **σ = s/n**, M = Mahler measure, μ = log M, θ₀ = 1.3247 (plastic number).

## Verdict

1. **No rigorous improvement of the uniform non-reciprocal constant.** The best rigorous constant stays **(log 2)/2 = 0.34657** (He). [Opinion, after the attempts in §3]
2. **Where He loses on Boyd's family:** the arithmetic step is exact (|Res(P, P*)| = 1). All the loss is in the analytic Theorem 1.1, which gives 1 ≤ θ₀²(1 − θ₀⁻⁶) = 1.4304 per cubic block, i.e. 0.1193 per degree (§2). [Computed, closed form]
3. **Where every He-type argument stops: σ → 1** (almost all conjugates outside, few inside). I give an explicit non-integral configuration (§4) that satisfies He's inequality with |Res| = 1, the whole N-family of He inequalities with the Minkowski bound on the integer Gram determinant, Jensen's constraint and Smyth's M ≥ θ₀, and still has t → (log 2)/2. So no combination of those ingredients can beat 0.3466. [Computed; the argument is in §4]
4. **What is rigorous and new-ish here** (all [Proved here], unrefereed):
   - **(R1) Smyth by σ.** t ≥ log θ₀/σ. This gives **Boyd's 0.4218 whenever σ ≤ 2/3**, and beats He whenever **σ < 0.81137**. (Elementary; the sibling `BOYD-REDUCTION` session has the same reduction.)
   - **(R2) He + Jensen.** t ≥ τ(σ) with τ(σ) > (log 2)/2 for σ < 1. The gain is real but tiny where it matters: +0.0029 at σ = 0.8114, +5·10⁻⁵ at σ = 0.9.
   - **(R3) He at exponent N.** |Res(P,P*)|·det(C_N C_Nᵀ) ≤ ∏|1 − |αⱼ|^{2N}| for every N ≥ n, with C_N the integer matrix of xᵐ mod P, and det(C_{qn}C_{qn}ᵀ) ≥ qⁿ (Minkowski). It only helps when σ < 1/2, where R1 is already stronger.
   - **(R4) Mod-p divisibility.** |Res(P,P*)| ≥ ∏_p p^{deg gcd(P̄, P̄*) mod p}. In particular, **if P ≡ ±P* mod 2 (or mod any p), then |Res| ≥ 2ⁿ and t > (log 3)/2 = 0.5493.**
   - **(R5) One conjugate inside (r = 1, i.e. 1/α is a Pisot number).** t ≥ (n/(n−1))·log θ ≥ 0.367, given the classical list of small Pisot numbers [Cited, not verified at source].
5. **What is left:** non-reciprocal α with **2 ≤ r < 0.189·n** conjugates inside the circle. That is the only case where 0.3466 is not beaten. Data: the smallest t found there is 0.574 (σ ≥ 3/4, coefficients in {−1,0,1}, n ≤ 12), far above both constants. [Computed]
6. **The missing ingredient, as far as I can see:** a stability form of He's inequality that charges the power sums of the inside roots, combined with a Pisot-type argument (§5). I could not make it rigorous. [Opinion]

**Best rigorous non-reciprocal constant reached: 0.34657 (unchanged).** Improvements hold for σ < 1 at each fixed degree, but they tend to 0.34657 as r/n → 0.

---

## 1. He's proof, step by step

| Step | Statement | Status |
|---|---|---|
| H1 | G = (1/(1 − zⱼz̄ₖ)), D = diag(zⱼⁿ). Then G − DGDᴴ = VVᴴ, V the n×n Vandermonde (entries zⱼᵐ, m < n). | [He][Lean] (`stein`) |
| H2 | Lemma 2.1: G Hermitian, invertible, M = G − DGDᴴ ⪰ 0 ⇒ det M ≤ \|det G\|·∏\|1 − \|dᵢ\|²\|. Schur-complement induction; for \|dᵢ\| < 1 it is Oppenheim's inequality (`PRIOR-ART-HE.md` §2). | [He][Lean] `he_det_lemma`, any diagonal D |
| H3 | Cauchy: \|det G\| = ∏_{j<k}\|zⱼ − zₖ\|² / ∏_{j,k}\|1 − zⱼz̄ₖ\|; det VVᴴ = ∏_{j<k}\|zⱼ − zₖ\|². | [He][Lean] |
| H4 | Theorem 1.1: ∏_{j,k}\|1 − zⱼz̄ₖ\| ≤ ∏ⱼ\|1 − \|zⱼ\|^{2n}\|. Equality at regular n-gons. | [He][Lean] |
| H5 | For the conjugates of α: LHS = \|Res(P, P*)\|, a nonzero integer because P is non-reciprocal. | [He][Lean] |
| H6 | Each factor with \|αⱼ\| < 1 is ≤ 1; each with \|αⱼ\| > 1 is ≤ h^{2n} − 1. So 1 ≤ (h^{2n} − 1)^s, hence h^{2n} ≥ 2 and t ≥ (log 2)/2. | [He][Lean] |

Three places can lose: H4 (the analytic inequality), H5 (|Res| could be bigger than 1), and H6 (inside factors thrown away; all outside roots put at modulus h).

## 2. Where it loses on Boyd's family x^{3k} + x^{2k} − 1 [Computed, `boyd-he-e1.js`]

For k = 1 (n = 3): s = 2 roots of modulus θ₀^{1/2}, one root 1/θ₀. Since θ₀³ = θ₀ + 1, the outside factors are (θ₀³ − 1)² = **θ₀²** exactly, and the inside factor is 1 − θ₀⁻⁶.

| k | n | \|Res(P,P*)\| | log RHS of H4 | outside part | inside part | slack per degree |
|---|---|---|---|---|---|---|
| 1 | 3 | **1** | 0.3578 | 0.5624 = 2 log θ₀ | −0.2046 | 0.1193 |
| 2 | 6 | 1 | 0.7156 | 1.1248 | −0.4092 | 0.1193 |
| 3 | 9 | 1 | 1.0734 | 1.6872 | −0.6138 | 0.1193 |
| 4 | 12 | 1 | 1.4311 | 2.2496 | −0.8185 | 0.1193 |

- **H5 is exact** (|Res| = 1 for every k) and **H6 is exact on the outside** (both outside roots have modulus h). H6 throws away the inside factor, worth 0.068 per degree.
- **The real loss is H4:** 1 ≤ θ₀²(1 − θ₀⁻⁶) = 1.4304. H4 is sharp only for roots on one circle with equal spacing; Boyd's roots sit on two circles.
- **At higher exponent N** (R3, §3) the inequality gets tighter on this family: the slack is 0.358 at N = n, 0.158 at N = 2n and 0.102 at N = 3n (k = 1). But it needs the true Gram determinant (16 at N = 6), while integrality alone guarantees only the Minkowski floor 8.

## 3. Refinements tried

### R1. Smyth by σ [Proved here; elementary]
t = n log h ≥ (n/s)·Σ_{out} log|αⱼ| = μ/σ ≥ log θ₀/σ, using M ≥ θ₀ for non-reciprocal α [Cited: Smyth 1971]. Non-units have M ≥ 2 and t ≥ log 2. Consequences:
- σ ≤ 2/3 ⇒ t ≥ (3/2) log θ₀ = **0.42180**, Boyd's constant;
- σ < 2 log θ₀ / log 2 = **0.81137** ⇒ t > (log 2)/2.

### R2. He + Jensen on the inside roots [Proved here]
In H6, keep the inside factors. Put xⱼ = log|αⱼ| < 0 for the r inside roots. Their sum is −μ (α is a unit), and x ↦ log(1 − e^{2nx}) is concave, so by Jensen the inside product is ≤ (1 − e^{−2nμ/r})^r. That bound increases with μ, and μ ≤ s log h, so the worst case is μ = s log h. Per degree, we need

F(t, σ) = σ·log(e^{2t} − 1) + (1 − σ)·log(1 − e^{−2tσ/(1−σ)}) ≥ (log|Res|)/n ≥ 0.

Let τ(σ) be the least such t. [Computed, `boyd-he-e4.js` (a)]

| σ | 0.5 | 2/3 | 0.75 | 0.8 | 0.8114 | 0.85 | 0.9 | 0.95 | → 1 |
|---|---|---|---|---|---|---|---|---|---|
| τ(σ) (He + Jensen) | 0.4812 | 0.3786 | 0.3571 | 0.3505 | 0.3495 | 0.3474 | 0.34663 | 0.346574 | 0.346574 |
| log θ₀/σ (Smyth) | 0.5624 | **0.4218** | 0.3749 | 0.3515 | 0.3466 | 0.3308 | 0.3124 | 0.2960 | 0.2812 |
| best | 0.5624 | 0.4218 | 0.3749 | 0.3515 | 0.3495 | 0.3474 | 0.3466 | 0.3466 | 0.3466 |

So **t ≥ max(τ(σ), log θ₀/σ)**. For each n this exceeds 0.34657, because σ ≤ 1 − 1/n, but the excess is exponentially small in r = n − s.

### R3. He at exponent N, with Minkowski [Proved here; Lean-ready, since `he_det_lemma` allows any D]
Take D = diag(zⱼ^N) with N ≥ n. Then G − DGDᴴ = V_N V_Nᴴ ⪰ 0, where V_N is the n×N Vandermonde. For roots of P, V_N = V_n C_N, where column m of C_N ∈ ℤ^{n×N} is the coordinate vector of xᵐ mod P. H2 and H3 then give

**(I_N)  |Res(P,P*)|·det(C_N C_Nᵀ) ≤ ∏ⱼ |1 − |αⱼ|^{2N}|.**

det(C_N C_Nᵀ) = Σ_λ s_λ(α)² (Cauchy–Binet; Schur functions over the n × (N−n) box) is a positive integer. For N = qn the columns split into q blocks X^{in} (X the companion matrix, det ±1), so by Minkowski's determinant inequality det(C_{qn}C_{qn}ᵀ) ≥ qⁿ. Hence h^{2qn} ≥ 1 + q^{1/σ}, i.e. t ≥ log(1 + q^{1/σ})/(2q). Checked: (I_N) holds on Boyd's family for q = 1, 2, 3 (§2 numbers), and 16 ≥ 8 = Minkowski at N = 6. [Computed]
**Result:** it beats q = 1 only for σ < 1/2 (best: 0.4024 at σ = 1/2, 0.3573 at σ = 0.6), where R1 is already better. **No gain.**

### R4. Mod-p divisibility of the resultant [Proved here; probably known]
- For any prime p: v_p(Res(P,Q)) ≥ deg gcd(P̄, Q̄) over F_p. (The Sylvester matrix mod p has nullity deg gcd; over ℤ_(p), Smith normal form then gives p^{nullity} | det.) [Cited: standard]
- **Special case.** If P* ≡ εP mod p with ε = ±1, write P* = εP + pR. Then Res(P,P*) = ∏ⱼ P*(αⱼ) = pⁿ∏ⱼR(αⱼ) = pⁿ·Res(P,R), so |Res| ≥ pⁿ. With H6: (h^{2n} − 1)^s ≥ pⁿ and s ≤ n − 1 give h^{2n} > 1 + p, so **t > log(1 + p)/2 ≥ (log 3)/2 = 0.5493.**
- Check [Computed, e4 (c)]: 3996 polynomials with coefficients in {−1,0,1}, degree ≤ 10, P ≡ P* mod 2 and Res ≠ 0. All have |Res| ≥ 2ⁿ, and the smallest t is 0.914.
- **Limit:** Boyd's cubic has P̄ = x³ + x² + 1 and P̄* = x³ + x + 1, coprime over F_2. So R4 removes a class of α, not the hard one.

### R5. One conjugate inside: r = 1 [Proved here, modulo a cited list]
If exactly one conjugate β of α is inside the circle, then 1/β is a Pisot number θ of degree n (no conjugate lies on the circle, since P is irreducible and non-reciprocal). By AM–GM on the other n − 1 conjugates, t ≥ (n/(n−1))·log θ. The Pisot numbers below 1.5 are 1.3247 (degree 3), 1.3803 (degree 4), 1.4433 (degree 5) and 1.4656 (degree 3) [Cited from memory: Siegel 1944 for the two smallest; Dufresnoy–Pisot 1955 for the rest; not verified at source]. So t ≥ 0.4218 for n = 3, t ≥ 0.4297 for n = 4, and t ≥ log 1.4433 = 0.367 for n ≥ 5. Data (e3): t = 0.798, 0.574 and 1.009 at n = 4, 5, 6.

## 4. The obstruction: why He-type arguments stop at (log 2)/2 [Computed, `boyd-he-e4.js` (b)]

**Model Z_n.** Put n − 1 points at R·e^{2πij/(n−1)+iφ} and one point at β = R^{−(n−1)} (so the product of the moduli is 1, like a unit). Choose R so that ∏_{j,k}|1 − zⱼz̄ₖ| = 1, i.e. "|Res| = 1".

| n | t = n log R | M | slack of (I_N) after the Minkowski floor, q = 1, 2, 3, 4 | p₁ = Σ zⱼ |
|---|---|---|---|---|
| 10 | 0.40278 | 1.4369 | 1.92, 5.56, 9.92, 14.77 | 0.696 |
| 50 | 0.35723 | 1.4192 | 2.07, 21.9, 44.0, 67.8 | 0.705 |
| 200 | 0.34919 | 1.4154 | 2.08, 82.8, 171, 266 | 0.707 |

- Z_n satisfies H4 and every (I_N) with det ≥ qⁿ, all with room to spare; R2's Jensen constraint (σ = 1 − 1/n); and Smyth's M ≥ θ₀ (M ≈ √2).
- Yet t → (log 2)/2. So **any proof that uses only "|Res| ≥ 1, (I_N) with integer Gram determinants ≥ Minkowski, Jensen on the moduli, and M ≥ θ₀" cannot beat 0.34657.** Mod-p information (R4) is not about moduli, but it does not touch Boyd-like P either.
- **What kills Z_n is arithmetic.** Its power sums are not integers (p₁ ≈ 0.707), and its "inside" root has 1/β = M ≈ √2. Integrality of p_{−m} = Σ αⱼ^{−m} forces the r outside conjugates of 1/α to have power sums within the residual Σ_{in} of integers. In the limit that makes them the roots of an integer polynomial whose roots all lie outside the circle, with constant term ±M, so M would be an integer ≥ 2. That contradicts M ≈ √2. [Heuristic]

## 5. What a real improvement would need [Opinion / Heuristic]

1. **A stability form of H4.** On the inside (Oppenheim) part, H4 says Σ_m |S_m|²/m ≥ Σ_l Σⱼ |wⱼ|^{2nl}/l with S_m = Σ wⱼᵐ, with equality at n-gons. A version with an explicit extra term c·Σ_{m<K}|S_m|²/m does not hold in that naive form: I found the multiples-of-n terms alone can fall short, so the cross terms are needed. [Proved here: n points with Σwⱼⁿ = 0 make the l = 1 multiple-of-n term zero, while the right side keeps Σ|wⱼ|^{2n} > 0]
2. **A Pisot-type step.** Small power-sum residuals force the r outside conjugates of 1/α to be near the roots of an integer polynomial. That is fine for fixed r (R5 is the case r = 1). It is hopeless as written for r ≈ 0.19n, because Newton's identities amplify errors exponentially in r.
3. **Boyd–Lawton heuristic for σ → 1.** Families P = x^m A(x) + B(x) with A, B fixed have t → max_{|z|=1} log|B/A|. Kronecker forces A = 1 (A is monic with no roots outside). σ → 1 needs |B| ≥ 1 almost everywhere on the circle. A two-term B has |B| < 1 on a third of the circle, so σ → 2/3: this is Boyd's family. Three or more terms give max|B| ≥ ‖B‖₂ ≥ √3, so t ≥ log√3 = 0.549. So the σ → 1 regime should be far from extremal, and the data agree (min t = 0.574 for σ ≥ 3/4, `boyd-he-e3.js`). It is not a proof: it covers only fixed (A, B) families.
4. Not tried: Dubickas's 1997 argument (the paper was not reached; see `PRIOR-ART-HE.md` row 4); a combination with the capacity/hedgehog method, which gives only 0.2114 here and would need a new idea for the non-reciprocal case.

## 6. Data summary [Computed, `boyd-he-e2.js`, `boyd-he-e3.js`]

Monic, coefficients in {−1,0,1}, P(0) = ±1, Res(P,P*) ≠ 0, n ≤ 11: smallest t in each σ-decile.

| σ | 0.2–0.3 | 0.3–0.4 | 0.4–0.5 | 0.5–0.6 | 0.6–0.7 | 0.7–0.8 | 0.8–0.9 | 0.9–1 |
|---|---|---|---|---|---|---|---|---|
| min t | 1.126 | 0.844 | 0.750 | 0.621 | **0.4218** (σ = 2/3, Boyd) | 0.583 | 0.574 | 0.734 |

Only 8 polynomials have σ > 2/3 and t < 0.62. The smallest is x⁵ − x³ − x² + x + 1 (r = 1, t = 0.574, 1/α ~ the Pisot number 1.4433).

## 7. Number check

| Number | Value | Check |
|---|---|---|
| (log 2)/2 | 0.346574 | recomputed |
| (3/2) log θ₀ | 0.421799 | recomputed; = t of x³ + x² − 1 (e1) |
| 2 log θ₀ / log 2 | 0.81137 | e4 |
| θ₀²(1 − θ₀⁻⁶) | 1.4304 (log 0.3578) | e1, log RHS 0.3578 |
| (log 3)/2 | 0.549306 | recomputed |
| τ(0.9) − (log 2)/2 | 5.4·10⁻⁵ | e4 |
| log 1.4433 | 0.3670 | recomputed |
