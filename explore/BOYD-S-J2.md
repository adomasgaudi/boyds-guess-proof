# BOYD-S-J2: Boyd's bound for non-reciprocal α with two conjugates inside the unit circle

> 2026-12-10, morning (Vilnius time). Overnight goal "try to prove Boyd's guess". Brief: prove Conjecture S (`BOYD-REDUCTION.md` §6) for j = 2 via a classification of complex Pisot numbers up to modulus ≈ θ₀^{3/4}, then state what follows.
> **Read first:** `BOYD-REDUCTION.md` (notation, Lemmas 1–3, Theorem 2), `BOYD-HE-PUSH.md` Verdict, `BOYD-LITERATURE.md`, `BOYD-VERIFY.md` Verdict.
> **Script:** `boyd-s-j2-check.py` (FLINT/Arb ball arithmetic; run with `%USERPROFILE%\.claude\math-venv\Scripts\python.exe`). Logs: `boyd-s-j2-check-AB.log`, `boyd-s-j2-check-C.log`.
> **Labels:** **[Proved]** complete argument here (one author, no referee) · **[Cited]** read at the named source · **[Cited, secondary]** · **[Computed]** · **[CAP]** computer-assisted proof (exact or certified arithmetic) · **[Conjecture]** · **[Opinion]** · **[Not reached]**.
> Notation as in BOYD-REDUCTION: α a non-reciprocal algebraic integer of degree n, P its minimal polynomial, R = house(α), c = n·log R, M = M(α), j = number of conjugates in |z| < 1, k = n − j outside, θ₀ = 1.3247179572, **B₀ = (3/2)·log θ₀ = 0.4217994**.

## Verdict

1. **Conjecture S at j = 2 is not proved.** The route the brief proposed (classify complex Pisot numbers up to modulus θ₀^{3/4}) is blocked in the literature: Garth (2003) proved completeness only below modulus 1.17; whether there is a limit point of complex Pisot numbers below 1.2720 is an open question Garth poses, and Hare–Jankauskas (2019) found limit points missing from Garth's list [Cited, §2]. Running a Chamfy-type algorithm rigorously to 1.2348 is a thesis-sized job (Garth reports the obstacle: the starting index n₀ can be arbitrarily large); I did not attempt it.
2. **New instead — Theorem F [Proved, §3]: for every fixed j, Boyd's bound holds for all non-reciprocal α with exactly j conjugates inside the unit circle once the degree is large enough.** More precisely: if αₙ are non-reciprocal algebraic integers with exactly j conjugates in |z| < 1 and deg αₙ → ∞, then **liminf n·log house(αₙ) ≥ ½·log 3 = 0.5493 > B₀.** The proof is a Dufresnoy–Pisot/Salem limit argument with f = P*/P, plus Bilu's equidistribution theorem; it covers the complex and the real "two outside" case at once and needs no list of Pisot numbers. **The threshold N(j) is not effective** (Bilu + compactness).
3. **What follows for j ≤ 2 [Proved + Computed]:** Boyd's bound n·log house(α) ≥ B₀ holds for every non-reciprocal α with j ≤ 1 (all n; BOYD-REDUCTION Theorem 2), and with j = 2 for **n ≤ 38** (BOYD-VERIFY's exhaustive search, all α of degree ≤ 38 [Computed]) and for **n ≥ N(2)** (Theorem F), N(2) unknown. **The range 39 ≤ n < N(2) with j = 2 is open.** So "Boyd for all non-reciprocal α with j ≤ 2" is **not** reached.
4. **Degree ≤ 9 (the brief's target corollary):** already true for all α by BOYD-VERIFY (n ≤ 38, [Computed]) and by Rhin–Wu (n ≤ 28, [Cited, secondary]); nothing new needed. Via Conjecture S alone it is **not** reached (j = 2, n = 8, 9 would need the complex Pisot list up to modulus 1.1714 and 1.1783, above Garth's 1.17, and the real case).
5. **Partial Conjecture S at j = 2 [Cited + CAP, §2]:** the complex subcase holds for n ≤ 7 (Garth's complete list below 1.17 + certified check); the ten smallest known complex Pisot numbers (Garth's Table 2, degrees 3–8) all satisfy Conjecture S, with **equality exactly at 1 − z² + z⁶**, i.e. α a root of x⁶ + x⁴ − 1 = Boyd's cubic at x², the known extremal. Smallest positive margin: 1 − z⁶ − z⁸ (n = 8), log M exceeds the threshold by 0.0059.
6. **Side observation [Computed, restricted search]:** the asymptotic constant in Theorem F is in fact min log‖Q‖_∞ over the "limit polynomials" Q; among Q with coefficients in {−1,0,1} and degree ≤ 9 the minimum is **log √5 = 0.8047**, attained by 1 ± z − z² (j = 1) and 1 ± z² − z⁴ (j = 2). These are exactly the reversed polynomials of the smallest limit point of Pisot numbers (φ) and of Garth's conjectured smallest limit point of complex Pisot numbers (√φ = 1.2720). Families z^n + Q(z) realise c → log‖Q‖_∞ numerically (§4).

**Interest [Opinion]:** Theorem F is the useful output: it says Boyd's conjecture can only fail where the number of inside conjugates grows with n, consistent with Boyd's extremal family (j = n/3). I found no statement of it in the literature (one web search; §6), but it is a short combination of classical tools and may be folklore among specialists. Making N(j) effective is the natural next step (§5).

---

## 1. The exact thresholds for j = 2 [Proved]

For a non-reciprocal unit α with j = 2 (so k = n − 2, no conjugate on the circle by Lemma 3), Lemma 1 gives n·log R ≥ (n/(n−2))·log M, so Boyd's bound follows from

  **(S₂) log M ≥ (3(n−2)/(2n))·log θ₀.**

1/α is an algebraic integer of degree n with exactly two conjugates outside: either a complex pair w, w̄ (w a complex Pisot number, M = |w|²) or two real ones a, b (M = |ab|). So (S₂) asks:

| subcase | needed | n = 3 | 6 | 7 | 8 | 9 | 10 | n → ∞ |
|---|---|---|---|---|---|---|---|---|
| complex pair | \|w\| ≥ θ₀^{3(n−2)/(4n)} | 1.0728 | 1.1510 | 1.1626 | 1.1714 | 1.1783 | 1.1838 | **θ₀^{3/4} = 1.234788** |
| real pair | \|ab\| ≥ θ₀^{3(n−2)/(2n)} | 1.1510 | 1.3247 | 1.3516 | 1.3721 | 1.3883 | 1.4014 | θ₀^{3/2} = 1.524703 |

[Computed from the closed form.] At n = 6 the complex threshold is exactly √θ₀, the smallest complex Pisot modulus (Chamfy), and equality is attained (§2). Since j = 2 needs k = n − 2 > 2n/3 to be outside Theorem A, only **n ≥ 7** is open for j = 2 (n ≤ 6 is BOYD-REDUCTION Cor. 2.1).

## 2. The literature on complex Pisot numbers, checked [Cited; CAP]

Source: D. Garth, *Complex Pisot numbers of small modulus*, C. R. Acad. Sci. Paris Sér. I 336 (2003) 967–970 (open access, [Comptes Rendus PDF](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.1016/S1631-073X(03)00236-X.pdf); read in full). What it says [Cited]:

- Chamfy (1958): the smallest complex Pisot number has modulus √θ₀ = 1.1509, minimal polynomial z³ − z² + 1 or z⁶ − z² + 1 (Garth's convention: reversed/low-to-high as in his table).
- **Theorem 1.1:** no limit points of the set of complex Pisot numbers of modulus < 1.17.
- The list of 72 complex Pisot numbers below √((1+√5)/2) = 1.2720 (Garth's 2000 dissertation, [Not reached]) is **not proved complete**; only "the first half" of his Table 2 (the five numbers below 1.17) is.
- Whether the smallest limit point is √φ = 1.2720 (Q̃ = 1 − z² − z⁴) is **posed as a question**, not proved. His Table 1 lists the ten smallest limit points *found*: 1.2720, 1.3122, 1.3247, …, 1.4098.
- Hare–Jankauskas, *On Newman and Littlewood polynomials with prescribed number of zeros inside the unit disk* ([arXiv 1910.13994](https://arxiv.org/abs/1910.13994), §3.1, read): two families give limit points "not registered on Garth's list". Their moduli [Computed here]: 1/0.744254 = **1.3436** (inside roots of 1 + z + z⁴ − z⁵) and 1/0.754878 = 1.3247; and the pair from 1 − z + z² + z³ − z⁴ gives 1/0.748845 = 1.3354. All above 1.2348, but the episode shows Garth's limit-point list is not known to be complete.

**Consequence.** A rigorous classification up to modulus 1.2348 is not in the literature, and (S₂) for large n would need at least "no limit point below 1.2348" plus the finite list below it. Not done here.

**Certified check of Garth's Table 2 (part A of the script) [CAP: Arb balls, roots separated from the circle].** For each P: irreducible, exactly two roots outside (a complex pair); α = 1/w is a root of the reversal, j = 2.

| \|w\| | P(z) (Garth) | n | M = \|w\|² | (S₂) threshold | log-margin | n·log house(α) | Boyd margin |
|---|---|---|---|---|---|---|---|
| 1.150964 | 1 − z² + z³ | 3 | 1.324718 | 1.150964 | +0.1406 | 0.843599 | +0.4218 |
| 1.150964 | 1 − z² + z⁶ | 6 | 1.324718 | 1.324718 | **0 (equality)** | 0.421799 | **0** |
| 1.161773 | 1 − z + z³ − z⁴ + z⁵ | 5 | 1.349716 | 1.287986 | +0.0468 | 0.583280 | +0.1615 |
| 1.166154 | 1 + z − z³ − z⁴ + z⁶ | 6 | 1.359914 | 1.324718 | +0.0262 | 0.537573 | +0.1158 |
| 1.167990 | 1 − z² − z⁵ | 5 | 1.364200 | 1.287986 | +0.0575 | 1.061447 | +0.6396 |
| 1.174465 | 1 − z⁶ + z⁷ | 7 | 1.379367 | 1.351595 | +0.0203 | 0.748003 | +0.3262 |
| 1.174852 | 1 − z⁶ − z⁸ | 8 | 1.380278 | 1.372110 | **+0.0059** | 0.797842 | +0.3760 |
| 1.182245 | 1 − z⁵ + z⁶ | 6 | 1.397704 | 1.324718 | +0.0536 | 0.712629 | +0.2908 |
| 1.183752 | 1 − z³ + z⁴ | 4 | 1.401268 | 1.234788 | +0.1265 | 0.674756 | +0.2530 |
| 1.183752 | 1 + z + z⁴ | 4 | 1.401268 | 1.234788 | +0.1265 | 0.674756 | +0.2530 |

- **Complex subcase of (S₂) for n ≤ 7 [Cited + CAP]:** a violator would have |w| < θ₀^{3(n−2)/(4n)} ≤ 1.1626 < 1.17, so it is among Garth's complete five (rows 1–5), and all pass. For n = 8 the bound 1.1714 is just above 1.17, so Garth does not cover it.
- The equality row is Boyd's extremal x⁶ + x⁴ − 1 = Q₃(x²), Q₃ = x³ + x² − 1 (reversal of 1 − z² + z⁶ up to sign).
- The real "two outside" subcase has no published classification that I found.

## 3. Theorem F: fixed number of inside conjugates [Proved]

**Theorem F.** Fix j ≥ 1. Let (αₙ) be non-reciprocal algebraic integers, of degrees dₙ → ∞, each with exactly j conjugates in the open unit disc. Then liminf dₙ·log house(αₙ) ≥ ½·log 3. Equivalently: for every ε > 0 there is N(j, ε) such that every non-reciprocal α of degree n ≥ N(j, ε) with exactly j conjugates inside satisfies n·log house(α) ≥ ½·log 3 − ε. **In particular Boyd's bound n·log house ≥ B₀ holds for these α when n ≥ N(j) := N(j, 0.12).**

*Proof.* Non-units have n·log house ≥ log 2 (Lemma 2), so assume all αₙ are units, write n for dₙ, and suppose cₙ := n·log house(αₙ) ≤ c for all n, with a constant c < ½·log 3; we derive a contradiction. (Pass to subsequences freely; "Pₙ" is the minimal polynomial, monic, Pₙ(0) = ±1.)

1. **The function.** No conjugate lies on the circle (Lemma 3). Let fₙ = Pₙ*/Pₙ, Pₙ*(z) = zⁿPₙ(1/z) = ∏(1 − αᵢz). Since the roots are closed under conjugation, fₙ(z) = ∏ᵢ (1 − ᾱᵢz)/(z − αᵢ). For an inside root β the factor is 1/b_β, with b_β(z) = (z − β)/(1 − β̄z); for an outside root α the factor is (ᾱ/α)·b_ζ with ζ = 1/ᾱ. Hence
   **fₙ = εₙ·hₙ / Bₙ,** |εₙ| = 1, hₙ = ∏_{outside} b_ζ (zeros ζ = 1/ᾱᵢ, |ζ| = 1/|αᵢ| ∈ [e^{−cₙ/n}, 1)), Bₙ = ∏_{j inside} b_β.
   fₙ has **integer Taylor coefficients** (Pₙ(0) = ±1) and fₙ(0) = 1/Pₙ(0) = ±1.
2. **The poles stay inside.** ∏_{inside}|β| = 1/M(αₙ) (unit), and log M(αₙ) ≤ (n − j)·log house ≤ c (Lemma 1). So every inside root has |β| ≥ e^{−c}, and ∏|β| = 1/M(αₙ) ≤ 1/θ₀ by Smyth's theorem [Cited]. Pass to a subsequence with βₙ,ᵢ → β∞,ᵢ (|β∞,ᵢ| ∈ [e^{−c}, 1]); then ∏|β∞,ᵢ| ≤ 1/θ₀ < 1, so **at least one β∞,ᵢ lies in the open disc**. Bₙ → B∞ locally uniformly in |z| < 1, where B∞ is the Blaschke product over the β∞,ᵢ in the open disc times a unimodular constant (a factor b_β with β → e^{iψ} tends to the constant −e^{iψ}).
3. **Coefficients converge.** On |z| = r₁ := e^{−c}/2 we have |z − β| ≥ r₁, |1 − β̄z| ≤ 1 + r₁, so |fₙ| ≤ ((1 + r₁)/r₁)^j (|hₙ| ≤ 1). Cauchy's bound makes each Taylor coefficient of fₙ a bounded integer; a diagonal subsequence makes every coefficient eventually constant: fₙ → f∞ := Σ uₖzᵏ coefficientwise and uniformly on |z| ≤ r₁/2, with uₖ ∈ ℤ and u₀ = ±1.
4. **The zero part converges to an outer function bounded below.** For |z| ≤ r₀ < 1,
   log|hₙ(z)| = Σ_ζ ½·log(1 − xζ(z)), xζ(z) = (1 − |z|²)(1 − |ζ|²)/|1 − ζ̄z|² = O(1/n) uniformly.
   Hence log|hₙ(z)| = −∫P(z, φ) dλₙ(φ) + O(1/n) uniformly on |z| ≤ r₀, where P(z, φ) = (1 − |z|²)/|e^{iφ} − z|² (so ∫P dφ/2π = 1) and λₙ = Σ_ζ δζ·δ_{arg ζ}, δζ = −log|ζ| ∈ (0, cₙ/n] (errors: ½(1 − |ζ|²) = δζ(1 + O(1/n)), |1 − ζ̄z| − |1 − e^{−iφ}z| = O(1/n), Σ O(xζ²) = O(1/n), total mass of λₙ = log M(αₙ) ≤ c). Pass to a subsequence with λₙ → λ weakly and hₙ → h∞ locally uniformly (|hₙ| ≤ 1). Then **log|h∞(z)| = −∫P(z, φ) dλ(φ).**
   **Bilu's equidistribution theorem** [Cited from memory: Y. Bilu, Duke Math. J. 89 (1997)]: since h(αₙ) = log M(αₙ)/n ≤ c/n → 0 and the degrees tend to ∞, the conjugates of αₙ equidistribute on the unit circle. The angles of the ζ's are the angles of the outside conjugates, and each atom of λₙ is ≤ c/n, so for every open arc I, λ(I) ≤ liminf λₙ(I) ≤ limsup (c/n)·#{i : arg αᵢ ∈ Ī} ≤ c·|I|/2π (portmanteau, closed set {z : arg z ∈ Ī} ∪ {0}). So λ ≤ (c/2π)dφ, hence ∫P(z, φ)dλ ≤ c and
   **e^{−c} ≤ |h∞(z)| ≤ 1 for all |z| < 1.**
5. **The limit is 1/(polynomial).** On |z| ≤ r₁/2: fₙBₙ = εₙhₙ → f∞B∞ = ε h∞ (ε a limit of εₙ), and B∞ ≠ 0 there (|β∞,ᵢ| ≥ 2r₁). So g := 1/f∞ = B∞/(ε h∞) near 0, and the right side is analytic on the whole open disc with |g| ≤ 1·e^{c}. The power series of g has **integer** coefficients (inverse of an integer series with u₀ = ±1). Parseval: Σ|gₖ|²r^{2k} = ∫|g(re^{it})|² dt/2π ≤ e^{2c} for all r < 1, so Σ gₖ² ≤ e^{2c} < 3. Hence **g = Q is a polynomial in ℤ[z] with Q(0) = ±1 and Σ Qₖ² ≤ 2**, and Q vanishes at the β∞,ᵢ in the open disc (B∞ does, h∞ is finite and non-zero), so Q has a zero in |z| < 1.
6. **Contradiction.** Q(0) = ±1 and Σ Qₖ² ≤ 2 leave Q = ±1 (no zeros) or Q = ±1 ± z^d (all zeros on |z| = 1). Neither has a zero in the open disc. ∎

**Remarks.**
- *Sharper constant [Proved, same proof].* The proof shows liminf cₙ ≥ inf log‖Q‖_∞ over Q ∈ ℤ[z] with Q(0) = ±1, |Q| ≥ 1 on |z| = 1 (because |h∞| ≤ 1 and |B∞| = 1 there), and 1 ≤ #(zeros in |z| < 1) ≤ j. ½·log 3 is just the ℓ²-floor of that infimum; §4 computes it to be log √5 in a restricted search.
- *What is used:* Lemmas 1–3 of BOYD-REDUCTION, Smyth's M ≥ θ₀ (only to keep a pole inside; any uniform M > 1 would do), Bilu's theorem, Montel/Cauchy compactness, Parseval. No list of Pisot numbers, and the complex/real distinction never enters.
- *Why j must be bounded:* step 3 (uniform coefficient bound) and step 2 (finitely many limit poles) use j fixed. Boyd's extremal family x^{3m} + x^{2m} − 1 has j = m = n/3 → ∞ and c = B₀ exactly, so Theorem F cannot extend to j proportional to n.
- *Why not effective:* Bilu's theorem and the subsequence extraction give no rate. An effective N(j) needs a quantitative equidistribution (Erdős–Turán type, discrepancy ≲ √(log n/n)) fed through a quantitative version of steps 4–6 (Parseval at a radius r < 1, where the tail of g must be controlled). My rough estimate of what that needs: discrepancy ≈ 10⁻⁴, i.e. n of order 10⁹ or more [Opinion, not computed carefully]. That is far beyond the n ≤ 38 that exhaustive search reaches.
- *Relation to Conjecture S.* Theorem F gives Boyd's bound, not the M-inequality (S₂): in the limit M(αₙ) → M(Q), which the proof does not bound below by θ₀^{3/2}. (For the extremal Q's of §4, M(Q) = φ = 1.618 > 1.5247.)

## 4. Numerical sanity checks [Computed]

**Families z^n + Q(z)** (part B; certified root counts). The prediction of the proof: if |Q| ≥ 1 on the circle and Q has j zeros inside, then α = root of z^n + Q has j inside conjugates for large n (apart from cyclotomic factors at |Q| = 1) and n·log house → log‖Q‖_∞ from above.

| Q | log‖Q‖_∞ | n = 12 | 24 | 48 | 96 | 160 | inside roots |
|---|---|---|---|---|---|---|---|
| 1 + z − z² (j = 1) | 0.80472 | 0.8463 | 0.8328 | 0.8202 | 0.8128 | 0.8096 | 1 (plus one cyclotomic factor) |
| 1 − z² − z⁴ (j = 2) | 0.80472 | 0.9816 | 0.8463 | 0.8328 | 0.8202 | 0.8143 | 2 (plus cyclotomic factor) |
| 1 + z − z³ (min\|Q\| = 0.35 < 1) | 0.97755 | 1.0623 | 1.0356 | 1.0072 | 0.9915 | 0.9862 | 4, 8, 16, 32, 54 — grows, as predicted when \|Q\| < 1 somewhere |

**Restricted search for the constant (part C).** Q with coefficients in {−1, 0, 1}, degree ≤ 9, Q(0) = 1, |Q| ≥ 1 on the circle (grid of 4096 points with a Lipschitz correction), 1–2 zeros inside (Arb): the minimum of log‖Q‖_∞ is log √5 = 0.80472, attained by 1 ± z − z² and 1 ± z² − z⁴ only. The proof's floor is ½·log 3 = 0.54931. Not a proof of the value: coefficients ±2 and higher degrees are not searched.

**Consistency with earlier data.** BOYD-REDUCTION's search found the smallest j = 2 value c = 0.5832 at degree 8 (x⁸ − x⁷ + x⁴ − x² + 1); BOYD-VERIFY found nothing below B₀ for any α of degree ≤ 38. Both are compatible with Theorem F.

## 5. What is left, precisely

- **For Boyd with j = 2:** non-reciprocal units of degree 39 ≤ n < N(2) with exactly two inside conjugates. Closing it needs either an effective N(2) small enough for an exhaustive search (BOYD-VERIFY's method costs ≈ 1.6× per degree beyond 38), or (S₂) for those degrees.
- **For Conjecture S at j = 2:** n ≥ 8 in the complex subcase (Garth stops at 1.17; need up to 1.2348), and the real subcase entirely.
- **Most promising next step [Opinion]:** an effective Theorem F. Two ingredients: (i) a quantitative equidistribution for units with all but j roots in a thin annulus (here the roots have |αᵢ| ≤ e^{c/n}, which is much stronger than small height, and may give a far better discrepancy than Erdős–Turán); (ii) a finite-radius version of steps 5–6 (lower bound for Σ gₖ²r^{2k} over integer series with g(0) = ±1 and a zero in |z| ≤ θ₀^{−1/j}). Point (ii) is easy; (i) decides whether N(2) can be brought near 40.
- The same Theorem F handles every fixed j, so an effective version would leave only j growing with n — the regime of Boyd's own extremal family.

## 6. Sources and searches

- Read in full: Garth 2003 (C. R. Acad. Sci. Paris 336, 967–970); Hare–Jankauskas arXiv 1910.13994, §3 and Tables 6.3–6.4. PDFs in the session scratchpad only.
- Cited from memory, not re-read tonight: Bilu 1997 (equidistribution of small points); Smyth 1971 (M ≥ θ₀ for non-reciprocal α; also via BOYD-REDUCTION's sources); Salem/Dufresnoy–Pisot technique (integer-coefficient power series bounded in the disc are polynomials — here proved directly by Parseval, step 5).
- Not reached: Chamfy 1958; Garth's 2000 dissertation (the list of 72); Samet 1953; Cantor 1962.
- Web searches (3): Garth complex Pisot small modulus; complex Pisot limit points/Chamfy; house with few inside conjugates + equidistribution (found nothing matching Theorem F).
