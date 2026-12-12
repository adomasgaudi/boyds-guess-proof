# BOYD-RECIPROCAL: the reciprocal side of Boyd's conjecture (region R2)

> 2026-12-10, about 08:40–11:00 Vilnius time. Overnight goal "try to prove Boyd's guess". Brief: close or shrink region R2 of `explore/BOYD-REDUCTION.md` (§4, §6).
> **Read:** `BOYD-REDUCTION.md` §4, §6; `BOYD-LITERATURE.md`; `KAPPA-BOUND.md` (Theorem K, c(κ)); `BOYD-VERIFY.md` (all α of degree ≤ 40); `DIMITROV-CONSTANT.md` §2 (Conjecture A); `SN-ATTEMPT.md` §3.5; Pritsker, arXiv [2101.06710](https://arxiv.org/abs/2101.06710), read in full (PDF → text in the session scratchpad).
> **Scripts (Python, `%USERPROFILE%\.claude\math-venv`, numpy 2.5.5 added tonight, logged in `tooling/INSTALLS.md`; run from `explore/`):** `boyd-recip-tw.py` (weighted Chebyshev constant t_w of slits + arcs; self-tests), `boyd-recip-hedge.py` (capacity of Dimitrov hedgehogs, numpy port of `dimitrov-capacity.js`; self-tests), `boyd-recip-exp1.py` … `boyd-recip-exp7.py` (experiments below). Logs in `boyd-recip-out/`.
> **Labels:** **[Proved]** complete argument here · **[Proved, given X]** · **[Cited]** read at the source · **[Computed, numerical]** floating point, not certified, with convergence checks · **[Conjecture]** · **[Opinion]**.

Notation: α reciprocal, degree n, not a root of unity; 2k conjugates off the unit circle (k pairs β, 1/β̄), u = n − 2k on it; κ = k/n ∈ (0, ½]; R = house(α); B₀ = (3/2)·log θ₀ = 0.4217994; T_B = θ₀^{3/2} = 1.524703 ("Boyd radius" means R^n = T_B).

## Verdict

> **Update (later the same morning): `explore/BOYD-CONJ-H.md` proves Boyd for reciprocal α with κ ≤ 0.374 (generalised Theorem J + an Arb-certified test function; given the chart lemma and Dimitrov's reduction), so R2 is now 0.374 < κ < ½, and the uniform reciprocal constant rises to 0.38795.**

1. **R2 is not closed, and nothing here proves Boyd for any new reciprocal α unconditionally.**
2. **R2's Mahler-measure condition is vacuous [Proved, §1].** M < θ₀^{3κ/2} follows from R^n < T_B, so R2 is simply "reciprocal, degree > 40, u ≥ 2, a non-real conjugate off the circle, 0.3518 < κ < ½ (given J), and Boyd fails". Lehmer-type bounds cannot reach it at any degree > 40 [Proved, §1].
3. **Pritsker's method does not extend directly to conjugates on the circle [Proved reduction + Computed, §2].** Circle conjugates force cuts along arcs of the unit circle (total length ≤ π, Lemma 2.1). The resulting criterion t_w(E) < 1 is a correct sufficient condition (Proposition 2.2), but numerically it **fails** at the Boyd radius for some configurations with κ = 0.40–0.47 (n·log t_w up to +0.06, stable under refinement, and scale-invariant under z ↦ z², so it persists for arbitrarily large n). So the extension alone cannot close R2.
4. **Conditional result [Proved, given Conjecture A, §3]: Conjecture A (the project's two-length hedgehog conjecture, Dubinin's Exercise 4.4(7) for n = 2) implies n·log house(α) ≥ ½·log((√17−1)/2) / (2(1−κ)) = 0.22285/(1−κ) for every reciprocal α. This is ≥ B₀ for κ ≥ 0.4717.** So, given J and Conjecture A, R2 shrinks from (0.3518, ½) to **(0.3518, 0.4717)**.
5. **What closes R2 completely: a three-length hedgehog bound, "Conjecture H" [Conjecture, §4]:** a hedgehog with k spikes ≤ R⁴, k ≤ R², 2(n−2k) ≤ 1 at the Boyd radius has capacity < 1 whenever 0.35 ≤ κ ≤ ½. With Dimitrov's reduction it implies Boyd for every reciprocal α (with Pritsker for u = 0 not even needed). **Numerical support [Computed, numerical]:** free-angle local search (exp7, 4 parameter sets, ~250 local maxima) never got n·log cap above −0.13; equally spaced stars give thresholds c* = 0.4457 (κ = ½, this is Conjecture A), 0.470 (0.45), 0.494 (0.40), 0.521 (0.35), all above B₀ = 0.4218; actual coupled root configurations (spikes at 2ψ and 4ψ of the same root) are lower still (max −0.16 over 8 searches). Theorem K (proved, given J) gives only 0.379–0.4218 on this range: J loses ≈ 0.04–0.1 here.
6. **Interest [Opinion]:** modest but clarifying. The reciprocal half of Boyd is, via Dimitrov, exactly a sharp multi-length Dubinin-type capacity problem; the numbers say the truth has a comfortable margin (≥ 0.024 in n·log house, ≥ 0.13 in n·log cap), so Boyd's reciprocal half is "Conjecture A plus a three-length version". Pritsker's Robinson-type refinement is not the right tool once circle roots appear.

---

## 1. Two quick facts about R2

**Lemma 1.1 (the M-condition is vacuous) [Proved].** If R^n < T_B then log M(α) < (3κ/2)·log θ₀. *Proof:* M = ∏_{|αᵢ|>1}|αᵢ| ≤ R^k, so log M ≤ k·log R < (k/n)·B₀ = (3κ/2)·log θ₀. ∎ So in R2 the bound "M < 1.2348" carries no information beyond "Boyd fails"; any attack must use something other than M.

**Lemma 1.2 (Lehmer-type bounds cannot reach R2) [Proved, from cited bounds].** n·log R ≥ log M/κ ≥ 2·log M (κ ≤ ½). To reach B₀ one needs log M ≥ 0.2109, i.e. M ≥ 1.2348, which is above Lehmer's number 1.17628; no explicit Lehmer-type bound reaches it (Voutier's ¼(log log n/log n)³ is < 0.02 for n > 40 [Computed]; Dobrowolski-type bounds tend to 0). And the M-route would need Lehmer's conjecture plus more, since 1.17628 < 1.2348. Schinzel's totally real bound does not apply (R2 has a non-real off-circle conjugate by definition). ∎ So R2 needs a capacity (Pólya–Dimitrov) argument, which "sees" the number of off-circle roots through spike counts.

## 2. Pritsker's method with conjugates on the circle

Pritsker's proof (read in full): F(z) = ∏ √((z−α_k²)(z−α_{n−k+1}²)) · ∏ √((z−α_k⁴)(z−α_{n−k+1}⁴)), with the two members of each pair α, 1/ᾱ joined by a radial slit not through 0; F has integer Laurent expansions at 0 and at ∞ (Lemma 4 there; F(z) = zⁿF(1/z)); Robinson's theorem (1968) then needs a Laurent polynomial h with extreme coefficients of modulus ≥ 1 and |h| < 1 on E; this exists iff (essentially) the weighted Chebyshev constant t_w(E), w = |z|^{−1/2}, is < 1; t_w(E) = e^{−g_G(0,∞)/2}·cap(E)^{1/2} (his Lemma 5); Dubinin + Solynin symmetrise to n equally spaced slits [R^{−4}, R^4]; z ↦ zⁿ gives t_wⁿ ≤ (R^{2n} − R^{−2n})/2, so t_w < 1 below (1+√2)^{1/(2n)}.

**Lemma 2.1 (cuts for circle conjugates) [Proved].** Let α have u ≥ 2 conjugates on the circle. The 2u points α², α⁴ (α on the circle) of P₂P₄ lie on the unit circle, avoid ±1, and are closed under conjugation. Order them by angle; of the two perfect matchings of cyclically consecutive points, take the one with smaller total angle (≤ π, since the two totals add to 2π). Both matchings are conjugation-symmetric (conjugation maps gap i to gap 2u − i, same parity). Join matched points by arcs of the unit circle (coincident points cancel: (z − p)² needs no cut). Let E = (Pritsker's radial slits for the off-circle pairs) ∪ (these arcs). Then:
- every component of E contains an even number of branch points, so F is single-valued on G = C \ E (a loop in G encircles whole components only);
- E is invariant under z ↦ 1/z (slits by Pritsker's pairing; on the circle 1/z = z̄ and the arc set is conjugation-symmetric);
- G is connected and contains 0 and ∞: E ∩ (unit circle) is the arcs plus finitely many slit crossings, and the arcs miss an open set of angles (total ≤ π), so no closed curve in E winds around 0.
Hence Pritsker's Lemma 4 goes through verbatim (F(z) = ±zⁿF(1/z) on G; the sign does not matter for integrality).

**Proposition 2.2 [Proved, given Robinson's theorem, Dimitrov's Proposition 2 and Pritsker's Lemmas 5, 8, as cited in Pritsker].** If P₂ is not a perfect square and t_w(E) < 1, α is a root of unity. If P₂ is a square, pass to α² (Pritsker's induction; κ is preserved, KAPPA-BOUND §2 step 5). So **Boyd holds for α whenever t_w(E_α') < 1 for every configuration α' of the same shape at the Boyd radius.** (Lemma 8 uses only that G is symmetric under z ↦ 1/z, which holds.)

The missing piece would be an upper bound for t_w(E) over all positions of slits and arcs (Pritsker's Dubinin–Solynin step has no arc analogue that I know). Before looking for one, I tested whether the inequality is even true.

**Numerics [Computed, numerical].** Solver `boyd-recip-tw.py`: Chebyshev–Nyström for the equilibrium measure on slits and arcs, log t_w = −V_E − ½∫log|t|dμ_E. Self-tests: a slit [1/x, x] reproduces Pritsker's (√x − 1/√x)/2 to 10⁻¹⁰; arcs reproduce cap = sin(w/2); n equally spaced slits reproduce t_w(I)^{1/n} to 10⁻¹⁰.

| experiment | what | result (A = n·log t_w at the Boyd radius; A < 0 = method works) |
|---|---|---|
| exp3 | u = 2, off-circle roots evenly spread (jittered), φ scanned, n = 20, 40, 80 | A between −0.25 and −2.7: works for evenly spread roots |
| exp2 | adversarial local search over angles, n = 20–40, u = 2–12 | **A > 0 found, stable under N = 16 → 32 → 40:** +0.0609 (n = 20, u = 4, κ = 0.40), +0.0307 (n = 30, u = 6, κ = 0.40), +0.0395 (n = 40, u = 8, κ = 0.40), +0.048 (n = 20, u = 2, κ = 0.45); several larger N = 16 values were discretisation artefacts and are discarded |

- The positive values are genuine for the criterion: the worst configurations cluster off-circle directions near the arcs. Pulling back by z ↦ z² (α ↦ roots of P(z²)) maps E to its preimage, t_w ↦ t_w^{1/2}, n ↦ 2n, so A is unchanged: **the failures persist in all degrees 20·2^m** [Proved, scaling].
- Whether such configurations occur for actual algebraic integers is not known; Bilu equidistribution rules out macroscopic clustering only as n → ∞ and not at the 1/n scale that matters.
- **Conclusion:** the extended Pritsker criterion is not a worst-case theorem in R2. It is still useful per configuration (exp4 below), but it cannot close R2 alone.

## 3. Conjecture A implies Boyd for κ ≥ 0.4717

Dimitrov's hedgehog for reciprocal α (KAPPA-BOUND §1 (S)): K has at most k spikes of length ≤ R⁴ (P₄ points of the off-circle pairs; the inner partner 1/β̄⁴ lies on the same ray and is absorbed), k spikes ≤ R² (P₂), and 2u = 2(n − 2k) unit spikes (circle conjugates). Dimitrov–Pólya: if P₂ is not a square and cap(K) < 1, α is a root of unity.

**Conjecture A** (`DIMITROV-CONSTANT.md` §2; Dubinin 2014 Exercise 4.4(7) for n = 2): a hedgehog with N spikes of length ≤ a and N of length ≤ b has cap ≤ ((a^N + b^N)/4)^{1/N}.

**Theorem 3.1 [Proved, given Conjecture A, Dimitrov's reduction and the κ-preserving induction of KAPPA-BOUND §2].** Every reciprocal α (not a root of unity) satisfies

  **n·log house(α) ≥ ½·log((√17 − 1)/2) / (2(1 − κ)) = 0.222846/(1 − κ).**

*Proof.*
1. Put N = n − k. Group the spikes: "long" = the k spikes ≤ R⁴ and n − 2k of the unit spikes; "short" = the k spikes ≤ R² and the other n − 2k unit spikes. Each group has N spikes; unit ≤ R² ≤ R⁴, so long spikes are ≤ a = R⁴ and short ones ≤ b = R². (Coinciding or nested spikes are covered by the arc form of Conjecture A, SN-ATTEMPT §1.1–1.2.)
2. Conjecture A: cap(K)^N ≤ (R^{4N} + R^{2N})/4. With t = R^{2N}: cap(K) < 1 iff t² + t < 4 iff t < (√17 − 1)/2.
3. If P₂ is not a square and t < (√17 − 1)/2, Dimitrov gives a contradiction; so t ≥ (√17 − 1)/2, i.e. 2(n − k)·log R ≥ log((√17 − 1)/2) = 0.445692, i.e. n·log R ≥ 0.445692/(2(1 − κ)).
4. If P₂ is a square, β = α² has degree n/2, the same κ and (n/2)·log house(β) = n·log house(α); induct. ∎

**Corollary 3.2.** Given Conjecture A: Boyd's bound for every reciprocal α with κ ≥ 1 − 0.445692/(2·0.421799) = **0.47168**. Values of the bound: 0.4457 (κ = ½), 0.4245 (κ = 0.475), 0.4052 (0.45), 0.3714 (0.4). [Computed from the closed form.] At κ = ½ it is weaker than Pritsker's proved 0.4407 only in name: Pritsker needs u = 0, Theorem 3.1 allows circle roots. **With Theorem K (given J) for κ ≤ 0.3518, R2 shrinks to 0.3518 < κ < 0.4717 given J and A.**

Why not more: putting half the unit spikes into the long group wastes them. The numerics of §4 show the unit spikes are worth much more.

## 4. The three-length bound that would close R2

**Conjecture H [Conjecture].** For 0.35 ≤ κ = k/n ≤ ½ and R^n = θ₀^{3/2}, every hedgehog with k spikes ≤ R⁴, k spikes ≤ R² and 2(n − 2k) spikes ≤ 1 has capacity < 1.

**Proposition 4.1 [Proved, given H and Dimitrov's reduction].** Conjecture H implies Boyd's bound for every reciprocal α with κ ≥ 0.35; with Theorem K (given J) for κ ≤ 0.3518, Boyd's conjecture holds for all reciprocal α. (Same proof as Theorem 3.1, steps 3–4; monotonicity in R is automatic because spikes only lengthen.)

**Evidence [Computed, numerical; `boyd-recip-hedge.py` panel method, Richardson-extrapolated in M = 24, 48; self-tests: n-stars and the alternating star to 10⁻³, the 40-star's 40·log cap to 0.008 at M = 48 and much better after extrapolation].** B = n·log cap(K) at the Boyd radius:

| test | setting | largest B found | log |
|---|---|---|---|
| exp5 | equally spaced, 4 orders, n = 20, 40, u = 0–12 | −0.077 (κ = ½, = Conjecture A's alternating star), −0.138 (κ = 0.45), −0.188 (0.40), −0.236 (0.35) | `exp5.log` |
| exp6 | equally spaced, 13 orders, n = 40: threshold c* where the worst order has cap = 1 | **c* = 0.4457 (κ = ½), 0.4697 (0.45), 0.4935 (0.40), 0.5071 (0.375), 0.5208 (0.35)**; unit spikes lengthened to R²: 0.4457, 0.4308, 0.4173, 0.4113, 0.4055 | `exp6.log` |
| exp7 | **free directions** (H itself), hill-climbs from random and near-equally-spaced starts, n = 20 (κ = 0.35, 0.40, 0.45), n = 30 (0.40) | **−0.131 (κ = 0.45), −0.181 (0.40), −0.190 (n = 30, 0.40), −0.239 (0.35)** | `exp7-*.log` |
| exp4 (B only) | actual coupled root configurations (P₂ spikes at 2ψ, P₄ at 4ψ, circle spikes at 2φ, 4φ), adversarial, n = 20–40 | −0.098 (u = 0), −0.16 to −0.31 (u ≥ 2) | `exp4B-*.log` |
| exp4 (min of A, B) | both criteria of §2 and §3 on the same configuration | −0.19 to −0.31 | `exp4-n*.log` |

- In exp7 the near-equally-spaced starts beat my "even" order (e.g. −0.181 vs −0.232 at n = 20, κ = 0.4), so the extremal order is not the one I guessed; but every local maximum stayed below −0.13, i.e. far below 0.
- **Reading:** the extremal three-length star seems to give a threshold well above B₀ for κ < ½, decreasing to Conjecture A's 0.4457 at κ = ½. Conjecture H asks only for "< 1 at the Boyd radius", which has margin ≥ 0.13 in n·log cap in every test.
- **Caveats:** local search, n ≤ 40, floating point, not certified. Conjecture H contains Conjecture A's open difficulty (unequal lengths in free directions); it is not easier, only sufficient for R2.

## 5. What is left, and the next step

- **R2 unconditionally:** unchanged (0.3518 < κ < ½ given J; 0 < κ < ½ without J).
- **Given Conjecture A:** 0.3518 < κ < 0.4717.
- **Given Conjecture H:** empty (with J), i.e. Boyd's reciprocal half follows.
- **Next step [Opinion]:** the gap between Theorem K (c(0.4) = 0.405, c(0.45) = 0.391) and what is needed (0.4218) is 4–8%, while the numerical truth is ≥ 0.47. The cheapest route is to sharpen Theorem J for hedgehogs that contain many unit spikes: J charges each unit arc m(1/λ), but in R2 the unit spikes are at least 30% of the k-spike count and the numerics show their real cost is much smaller. A three-level version of the Jensen test of SN-ATTEMPT §3.2 (separate levels for R⁴, R² and unit arcs, using the unit arcs' known maximum 1 rather than their count only) is the concrete target: c(κ) ≥ B₀ on 0.3518 ≤ κ ≤ 0.4717 (or all of (0.35, ½) unconditionally on A).

## 6. Sources

- Pritsker, *House of algebraic integers symmetric about the unit circle*, arXiv 2101.06710 (2021): read in full [Cited]. Robinson, Trans. AMS 130 (1968), Dimitrov arXiv 1912.12545, Dubinin 2014, Solynin 1998, Saff–Totik 1997: [Cited, secondary] through Pritsker.
- Project files: KAPPA-BOUND (Theorem K), SN-ATTEMPT (Theorem J), DIMITROV-CONSTANT (Conjecture A), BOYD-REDUCTION, BOYD-VERIFY.
