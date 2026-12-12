Status: W3 finished one pass (12 Dec 2026, one AI session, unrefereed). Boyd's conjecture is NOT proved and the wedge is NOT closed. New here: (i) index lemma j <= min(k, d-k) with two proofs, plus the cyclotomic structure of the boundary case j = k; (ii) an exact "trace asymmetry" inequality; (iii) a fourth-moment inequality that turns any microscopic equidistribution statement into Boyd for small k/d; (iv) the spherical cow solved in three versions (answer: the realistic cow gives G >= phi^(1/(1-t)) >= 1.618 on the whole wedge, off resonance); (v) literature check with corrections. No unconditional theorem covering k <= c*d was obtained; the precise missing ingredient is named in section 7.

Labels used: [P] proved here (one AI session, unrefereed) / [N] numerical / [C1] cited, read first hand / [C2] cited second hand.
Code: `explore/wedge_code/` (`frontier.py`, `verify_struct.py`, `look.py`, `cow.py`); each runs in under 20 s.

Notation. P in Z[x] monic, irreducible, degree d, not cyclotomic, roots a_1..a_d. H = max|a_i| (house), G = H^d, c = log G.
M = Mahler measure, L = log M. k = number of roots with |a_i| < 1, n = d - k, t = k/d. theta = 1.3247179572..., B = theta^(3/2) = 1.5247025799..., log B = 0.4217994.
P*(x) = x^d P(1/x). "Non-reciprocal" means P != +-P*. phi = golden ratio.

---------------------------------------------------------------------------------------------------

## 0. Results at a glance

| # | Statement | Range | Label |
|---|---|---|---|
| R0 | If \|P(0)\| >= 2 then G >= 2^(d/(d-k)) >= 2. So the wedge only concerns units, P(0) = +-1. | all d, k | [P] trivial |
| R1 | Index lemma. Write eps = P(0) = +-1 and let j be the first index with a_j != eps*a_(d-j). Then 1 <= j <= min(k, d-k). Equivalently P/P* = eps + c_j z^j + ... with j <= min(k, d-k). | every non-reciprocal irreducible unit | [P], two proofs; [N] 47,330 polynomials, 0 failures |
| R2 | Structure. P - eps P* = z^j W(z), W in Z[x], W = +-W*, deg W = d-2j, leading coefficient +-c_j, and W has at least \|d-2k\| distinct roots on the unit circle. If j = min(k,d-k): all roots of W are on the circle and simple; if moreover \|c_j\| = 1, W is a squarefree product of cyclotomic polynomials and the signed harmonic measure of the roots gives mass exactly 1 to each arc between consecutive roots of W. | as R1 | [P]; [N] 2,803 polys d <= 40, 0 failures (643 with j = k) |
| R3 | Trace asymmetry. D_m := s_m - s_(-m) = sum_i (a_i^m - a_i^(-m)) is 0 for m < j, and \|D_j\| = j\|c_j\| >= j. Hence sum_i 2 sinh(j \|log\|a_i\|\|) >= j, and sum over inside roots of (\|a\|^(-j) - \|a\|^j) >= j - (dL/c) * 2 sinh(jc/d). | as R1 | [P]; [N] same data |
| R4 | Fourth-moment inequality. For every 0 < rho < 1/H: sup over \|z\| = rho of U(z) >= (1/4) log(1 + 4 rho^(2j) + rho^(4j)), where U(z) = sum over outside roots of log(\|z - a\| / \|1 - conj(a) z\|) >= 0 is harmonic with mean exactly L on that circle. | as R1 | [P]; [N] spot checks |
| R5 | Top edge. If the Smyth / Dixon-Dubickas gap "M >= theta + 0.00026 unless M = theta" and the equality characterisation hold as cited, Theorem A extends from k >= d/3 to k >= 0.33287 d. | all d | [P] given [C2] inputs; gain is tiny |
| R6 | Conditional small-k theorem. If the outside roots satisfy the local density bound (E_s, eta) of section 6 at scale s/d, then G >= exp( (1/4) log(1 + 4q^2 + q^4) / (1+eta) ), q = e^(-sk/d); e.g. Boyd holds if eta <= 0.0318 and k <= 0.0256 d/s. For perfectly equally spaced outside roots this covers k <= d/122. With macroscopic equidistribution (Bilu, discriminant energy) this gives only k = o(sqrt d) (probably k <~ d^(1/3) with honest constants), which is Theorem F made uniform, not a linear range. | conditional | [P] reduction; equidistribution input not supplied |
| R7 | Cow. (a) measure-level cow: vacuous. (b) Equal-radius cow with only Res(P,P*) >= 1: G_cow dips to sqrt2 as t -> 0 and is below B for t <= 0.1418 (this is He's wall). (c) Frequency-separated cow: M - 1/M >= \|c_j\| >= 1, so M >= phi and G >= phi^(1/(1-t)) in [1.618, 2.058] on the wedge. | model | [P] for the model; [N] curves |
| R8 | Empirical wedge frontier (sparse +-1 families only): smallest G with 2 <= k < d/3 is 1.77532 (Q(x^2), Q = x^5 - x^3 - x^2 + x + 1, a reversed Pisot quintic); smallest primitive one is 1.79173 (x^8 - x^7 + x^4 - x^2 + 1, k = 2). | d <= 70 trinomial factors, <= 26 quadrinomial, <= 15 pentanomial | [N] not exhaustive |

---------------------------------------------------------------------------------------------------

## 1. (A) Literature check

What could be read first hand in this sandbox: arXiv PDFs (Dimitrov, Pritsker, Stankov x2, Smyth's survey, Flammang-style trinomial paper 2108.03393, Voutier 2609.37886 title only), the arXiv listing API, and the AMS abstract page of Rhin-Wu through a summarising fetch. ams.org PDFs are blocked (robots / proxy), so Boyd 1985 and the body of Rhin-Wu 2007 were NOT read.

1. Boyd 1985, "The maximal modulus of an algebraic integer", Math. Comp. 45 (171), 243-249. [C2]
   Via Smyth's survey (arXiv math/0701397, sec. 7.2 and 8.2, read first hand): Smyth 1971 gives house > 1 + (log theta)/d for non-reciprocal alpha and shows the constant cannot exceed (3/2) log theta; "In 1985 Lind and Boyd, as a result of extensive computation, conjectured that, for degree d, the extremal alpha are nonreciprocal and have ~ (2/3) d roots outside the unit circle"; Boyd tabulated the smallest houses for degree <= 12 and reciprocal degree <= 16. Via Pritsker (first hand): the conjectures are labelled (A)-(D) in Boyd's paper; Pritsker quotes "if n is divisible by 3 then (1.1) holds with c = (3/2) log theta". Via 2108.03393 (first hand): the value is "attained too, via the polynomial x^(3n) + x^(2n) - 1". The exact wording of (A)-(D) was not seen.
   Note for the deck: the conjecture "extremals are non-reciprocal with ~2/3 of the roots outside" is credited to Lind and Boyd jointly in Smyth's survey.

2. Rhin and Wu, "On the smallest value of the maximal modulus of an algebraic integer", Math. Comp. 76 (2007), 1025-1038. [abstract C1 via fetch summary; body C2]
   They compute m(d), the smallest house > 1, for every d <= 28; Schinzel-Zassenhaus (with Boyd's constant, per 2108.03393) holds in this range; all extremals are non-reciprocal (Smyth's survey sec. 8.2); "the minimal polynomial of any algebraic integer whose house equals m(d) is a factor of a bi-, tri- or quadrinomial"; method: explicit auxiliary functions (generalised integer transfinite diameter) to bound coefficients. They also prove house >= exp(3 log(d/3)/d^2) for 4 <= d <= 12 and >= exp(3 log(d/2)/d^2) for d >= 13 (2108.03393 and Smyth's survey eq. (27)).
   Is "x^31 - 2 is the degree-31 minimiser" already known? Nothing found. Rhin-Wu stop at d = 28; the later computations found (Stankov 2018/2019; Wu-Zhang, reciprocal even d <= 42) are reciprocal-only. So the d = 29..40 general minima, including x^31 - 2 and x^37 - 2, look new. Two cautions: (i) the word "bi-" in the Rhin-Wu abstract means a binomial x^d - 2 already occurs as an extremal for some d <= 28, so the phenomenon "x^d - 2 wins" is very likely not new in kind; in my sparse family the smallest unit G at d = 26 is 2.0276 > 2, which suggests x^26 - 2 is the Rhin-Wu extremal at d = 26 [N, a guess; W1 should check its exact table at d = 26]. (ii) the deck's sentence "Stankov 2018 asked: can this happen at an odd prime size?" could not be confirmed: the two Stankov papers read here only discuss primes in the form "a reciprocal polynomial of degree 2p with more than three monomials is primitive".

3. Stankov. (a) "The House of a Reciprocal Algebraic Integer", arXiv 1806.06424 [C1]: computes mr(d), the smallest reciprocal house, for even d <= 34, extending Boyd's Table 2; Conjecture 1.2: for even d >= 8 the extremal reciprocal polynomial of degree 2d is R_d(x^2). (b) "The reciprocal algebraic integers having small houses", arXiv 1811.01295v4, Experimental Math. (DOI 10.1080/10586458.2021.1982425) [C1]: heuristic search among factors of reciprocal/antireciprocal polynomials with <= 8 monomials, d <= 180; proves that house^d of reciprocal integers has a limit point; states that Wu and Zhang computed extremal reciprocals for even d <= 42. (c) "Boyd's conjecture", arXiv 1401.1688 [abstract C1]: fraction of roots of x^n - a x - 1 outside the circle; Perron-number analogue of Boyd's (C).

4. Dimitrov, "A proof of the Schinzel-Zassenhaus conjecture on polynomials", arXiv 1912.12545 [C1]. Theorem 1: house >= 2^(1/(4n)) for non-cyclotomic monic irreducible P, i.e. G >= 2^(1/4) = 1.1892. Theorem 6: P monic reciprocal, degree n > 1, no root on the unit circle (irreducibility not assumed) => a root with |a| >= 2^(1/(2n)), i.e. G >= sqrt2. Sec. 5.1: "the best available constant (Dubickas) to date on the non-reciprocal case is 0.3096...". Proof: sqrt(P_2 P_4) has integer Taylor coefficients, Polya-Bertrandias rationality, Dubinin's bound for the capacity of a hedgehog. His proof reduces to the reciprocal case by quoting Smyth; nothing in the hedgehog step uses k.

5. Dubickas 1997, "The maximal conjugate of a non-reciprocal algebraic integer", Lithuanian Math. J. 37 [C2]. house > 1 + 0.3096/d for non-reciprocal alpha (Smyth's survey sec. 7.2; Dimitrov sec. 5.1; Pritsker gives 0.30965). In G: G >= e^0.3096 = 1.3629. Method not read. A different inequality of Dubickas, read in Smyth's survey (eq. (29) and the line after, layout damaged): from prod_{k<j} |z_k z_j - 1| <= n^(n/2) (prod max(1,|z_m|))^(n-1) he gets, for non-reciprocal alpha, M(alpha)^2 (prod_i |log|alpha_i||)^(1/d) >= 1/(2d). This is the resultant Res(P,P*) trick; see the cow in section 4(b).

6. Pritsker, "House of algebraic integers symmetric about the unit circle", arXiv 2101.06710 [C1]. Theorem 1: alpha reciprocal of degree n with no conjugate on the unit circle => house >= (1+sqrt2)^(1/(2n)), i.e. G >= sqrt(1+sqrt2) = 1.5538 > B. Method: Dimitrov's function plus Robinson's strengthening of Polya (weighted Chebyshev constant). STATE's summary of this item is correct.

7. Smyth 1971 [C2 via survey, C1 for the survey]: non-reciprocal => M >= theta; theta is isolated in the non-reciprocal spectrum, gap > 10^-4 (Smyth), raised to 0.000260... by Dixon and Dubickas [C2]. Known small non-reciprocal measures: 1.3247, 1.3497, ... all from trinomials or their factors.

8. He Qijun (Nov 2026) and "shou" (Nov 2026). NOT FOUND. Searched the arXiv listing API (title/abstract/author queries for Schinzel-Zassenhaus, house, non-reciprocal, Dimitrov, "au:He_Qijun", date-restricted math.NT) and the web. The only "Qijun He" hits are in robotics and biology. So both remain known to this project only through the deck [C2, unverified source]. The deck gives He: G >= sqrt2 for non-reciprocal; shou: ~1.451 reciprocal. Independent support for He's number: the Res(P,P*) cow of section 4(b) gives exactly sqrt2 as t -> 0, and Dimitrov's Theorem 6 gives sqrt2 for PP*-type symmetric root sets, so sqrt2 is the natural wall of any "compare P with its reflection" argument. If He's preprint is real it improves Dubickas's 1.3629.

9. Newer items found (2026): Cangini, arXiv 2610.28782, "A relative Schinzel-Zassenhaus bound for the polynomial T^2 - 1" (dynamical house, after Dimitrov and Habegger-Schmidt) [abstract C1]; Habegger-Schmidt, arXiv 2608.00774, "Dynamical canonical heights and finite trees" [title C1]; Voutier, arXiv 2609.37886, "Smyth's conjecture on the Mahler measure of non-reciprocal trinomials of height 1" [title C1, relevant to M of trinomials]. None addresses Boyd's sharp constant. Nothing newer on Boyd's conjecture itself was found.

Corrections to STATE.md.
- No factual error found in STATE's numbers for Dimitrov, Dubickas, Pritsker.
- "Rhin-Wu 2007 did d <= 28": confirmed (abstract). Their minimal polynomials are factors of bi-, tri- or quadrinomials.
- The He and shou preprints could not be located; treat every statement about them as unverified.
- Add to the reduction: |P(0)| >= 2 gives G >= 2 at once (R0), so the wedge is a statement about units.
- "Smyth blind spot: series can't see #outside" is too strong: the series does see k through the index lemma R1 (j <= min(k, d-k)).
- Theorem F's sqrt3: my reconstruction of the mechanism is in section 6 (bounded integer power series); I did not see W2's file.

---------------------------------------------------------------------------------------------------

## 2. (B) Decomplecting

### 2.1 The wedge as one standalone statement

WEDGE(d, k). Let P in Z[x] be monic of degree d with P(0) = +-1, P != +-P*, having exactly k roots in |z| < 1 and d - k roots in |z| > 1, where 2 <= k < d/3. Then max|a_i|^d >= theta^(3/2).

Remarks, each [P] and elementary.
- Irreducibility is used only to exclude roots on the circle (an irreducible non-reciprocal P has none, since |a| = 1 forces 1/a = conj(a) to be a conjugate). Stated as above the wedge needs no irreducibility hypothesis, only "no root on the circle"; whether the reducible version is true is a separate question (a cyclotomic factor is excluded by the no-root-on-circle condition).
- Units only: R0.
- Equivalent form (Theorem A read backwards): WEDGE holds for (d,k) as soon as M(P) >= theta^(1.5 (1 - k/d)) for all such P, because M <= H^(d-k). The converse fails, so WEDGE is weaker than this Mahler-measure statement. On the data M >= 1.443 throughout the sampled wedge while the needed value is between 1.3247 and 1.5247; the needed bound exceeds 1.4433 only for t < 0.130.
- Three concerns, unbraided: arithmetic = "f = P/P* has integer Taylor coefficients, f(0) = +-1" (equivalently all D_m integers with Newton congruences); geometry = "the n poles of f lie in the annulus G^(-1/d) <= |z| < 1"; counting = "f has k zeros in the disc" = winding number of f on the circle is 2k - d = signature of the Schur-Cohn form.

Decomplected analytic form. Let g = finite Blaschke product of degree k (zeros = inside roots), h = Blaschke product of degree n (zeros 1/conj(a), a outside). Then P/P* = g/h up to sign, g(0) = +-1/M, h(0) = 1/M.
WEDGE is: there are no Blaschke products g (degree k), h (degree n), 2 <= k < n/2, with |g(0)| = h(0), g/h in Z[[z]] non-constant, and all zeros of h in |z| >= B^(-1/(k+n)).

### 2.2 Table of methods

| Method | Arithmetic input | Geometric input | Sees k? | Output (as G) | Why it stops |
|---|---|---|---|---|---|
| Smyth 1971 series | first 2-3 Taylor coefficients of g/h are integers | g, h bounded by 1 in the disc (Schur) | only via R1 | M >= theta, so G >= theta | Schur-function coefficient bounds are attained by functions whose zeros are anywhere; uses 3 coefficients |
| Theorem A | Smyth | M <= H^(d-k) | yes, linearly | theta^(d/(d-k)) | both inequalities tight only at Boyd's family; for t < 1/3 needs M >= theta^(1.5(1-t)) |
| Dixon-Dubickas gap | same series, one more term | same | no | Theorem A down to t >= 0.33287 (R5) | gap is 2.6e-4 |
| Dubickas 1997 | (not read) | (not read) | ? | 1.3629 | [C2] |
| Cassels-Dubickas resultant | Res(P,P*) = prod(1 - a_i a_j) is a non-zero integer | Hadamard bound on a Vandermonde-type product | no | M^2 * geomean\|log\|a_i\|\| >= 1/(2d) | one integer; Hadamard loses M^(d-1) |
| He Qijun reflection [C2] | presumably Res(P,P*) or first coefficient of P/P* | reflection P vs P* | no | sqrt2 | the equal-radius cow satisfies every test with G = sqrt2 (section 4b) |
| Dimitrov hedgehog | sqrt(P_2 P_4) in Z[[1/x]]; Polya rationality | capacity of hedgehog (Dubinin) | no | 2^(1/4); sqrt2 if roots pair up radially | capacity ignores which spikes are short; no gain from k short spikes |
| Pritsker weighted Chebyshev | same + Robinson | radial symmetry of roots | no | 1.5538 reciprocal, no roots on circle | needs exact symmetry about the circle |
| Bilu / energy equidistribution | disc(P) != 0 integer, height small | none | no | angles equidistribute at scales >> d^(-1/2) (or worse) | blind below that scale; blind to arithmetic |
| Theorem F (fixed k) | all coefficients of g/h integers, bounded in the disc => polynomial | Bilu for the outside roots | yes (k fixed) | liminf sqrt3 | needs equidistribution at angular scale 1/k; error terms give k = o(sqrt d) at best |
| Dufresnoy-Pisot / Schur algorithm (k = 1), Chamfy (k = 2) | all coefficients | 1/f has k poles (generalised Schur class) | yes, exactly | full lists of small Pisot numbers | tree size explodes with k |
| Tree search (W1) | all coefficients | Caratheodory-Toeplitz margins | no | d <= 40 | cost exponential in d |
| Index lemma R1-R2 (new) | first asymmetric coefficient | winding number of P/P* | yes | j <= k; cyclotomic W when j = k | gives structure, not a bound on G |
| Fourth-moment R4 (new) | c_j and c_2j integers | sup of outside Green potential on \|z\| = rho | via j <= k | 6^(1/4) = 1.565 > B when rho^(2k) > 0.9 | needs the potential bounded by c(1 + 2.6%) at scale (1 - rho) |

### 2.3 "PCA of ideas", honestly

Score each method on four traits: (a) how many integrality facts it uses (1 integer ... all coefficients), (b) angular scale at which it sees the roots (macroscopic ... microscopic 1/d), (c) whether it sees k, (d) whether it sees the radial bound H.
- Component 1, "how much arithmetic": Res / He / Cassels (one integer) < Smyth (three coefficients) < Dimitrov-Pritsker (rationality of one series) < Theorem F, Dufresnoy-Pisot, tree search (all coefficients).
- Component 2, "geometric resolution": Schur bounds (no resolution at all) < Bilu and discriminant energy (scale >> d^(-1/2)) < hedgehog capacity (exact, but only for the worst configuration) < tree search (exact).
- k is seen only by Theorem A (through a count), by the Pisot-type machinery (through the number of poles of 1/f) and by R1-R2 (through the winding number).

Complementary blind spots. Smyth-type series arguments are arithmetic at low frequencies and geometry-blind. Equidistribution is geometry at coarse scales and arithmetic-blind. They combine exactly when the Blaschke product g of the inside roots lives on frequencies where equidistribution is available: frequencies up to about d/v_min, where v_min/d is the depth of the shallowest inside root. For fixed k this is Theorem F. For k = t d the needed scale is 1/k ~ 1/d: microscopic.
The missing link is therefore a third thing: an arithmetic source of microscopic equidistribution. Two candidates surfaced: (1) the quantisation D_m in Z of the Fourier coefficients of the radial-displacement measure (section 5); (2) the arcs cut by the unit roots of W = (P - eps P*)/z^j, on each of which the signed harmonic measure of the roots is an integer (R2). Neither was converted into a bound tonight.
The pair with the best prospects is (Theorem F mechanism) + (R2 arcs): R2 is exactly a microscopic equidistribution statement, exact rather than asymptotic, but relative to a partition (roots of W) that is itself only known to be cyclotomic when j = k and |c_j| = 1.

---------------------------------------------------------------------------------------------------

## 3. New structural lemmas with proofs  [P]

Throughout: P monic, P(0) = eps = +-1, P != +-P*, no root on the unit circle, k roots inside, n = d-k outside. f := P/P*. Since P*(0) = 1 and P* in Z[x], f in Z[[z]] and f(0) = eps. Write f = eps + c_j z^j + ..., c_j != 0; equivalently j is the first index with a_j != eps a_(d-j), and c_j = a_j - eps a_(d-j).

### R0. Non-units
M = |P(0)| / prod_{inside} |a| >= |P(0)|, and M <= H^(d-k). If |P(0)| >= 2 then G = H^d >= 2^(d/(d-k)) >= 2 > B. (x^d - 2 gives equality with k = 0.)

### R1. Index lemma: j <= min(k, d-k)
Proof 1 (winding number; this is the homotopy lens doing real work). U := P - eps P* is non-zero, vanishes to order exactly j at 0, and U* = P* - eps P = -eps U. So U = z^j W with W in Z[x], deg W = d - 2j, W(0) = c_j, leading coefficient -eps c_j. On |z| = 1 we have |P| = |P*|, so f maps the circle to the circle; by the argument principle its winding number is (zeros in the disc) - (poles in the disc) = k - n = 2k - d. A continuous map of the circle to itself of degree w takes every value at least |w| times. The points of the circle where f = eps are exactly the roots of W on the circle (P* has no root there). Hence |d - 2k| <= #{roots of W on |z| = 1} <= deg W = d - 2j, i.e. j <= min(k, d-k). QED.
Proof 2 (Schur). g and eps h are Schur functions with the same Taylor coefficients up to order j-1. A Blaschke product of degree k is the unique Schur function with its first k+1 coefficients. If j >= k+1 then eps h = g, so f = eps, contradiction. Symmetrically for h, giving j <= n. QED.
Sharpness: Boyd's family x^(3m) + x^(2m) - 1 has j = k = m. More generally j = k for every Q(x^k) with Q a reversed Pisot polynomial having j(Q) = 1, but also for others (e.g. x^5 + x^4 - x^2 - x - 1, k = j = 2, P + P* = -x^2 (x+1)).
CORRECTION of a claim I first wrote down and then refuted numerically: "j = k forces P = Q(x^k)" is FALSE (384 counterexamples among 643 cases; the error was treating g_i = eps h_i for i < j as g_i = 0).

### R2. Structure of W
(a) W = +-W*, integer, deg d-2j, at least |d-2k| distinct unit roots: shown in Proof 1. So W has at most 2(min(k,n) - j) roots off the circle.
(b) If j = min(k,n) all roots of W are on the circle and simple. If also |c_j| = 1, W is monic with all roots on the circle, hence (Kronecker) a product of distinct cyclotomic polynomials: P = eps P* +- z^k C(z), C squarefree cyclotomic of degree d - 2k. Example: x^3 + x^2 - 1 = -(1 + x - x^3) + x(x+1).
(c) Local degree. On the circle, d/dphi arg f = sum_{inside} Poisson(a_i; phi) - sum_{outside} Poisson(1/conj(a_i); phi) (each Blaschke factor turns at the rate of its Poisson kernel). On an open arc between two consecutive unit roots of W, f != eps, so the change of arg f over the arc is an integer multiple of 2 pi, and these integers sum to 2k - d. On such an arc the lifted argument stays strictly between two consecutive lifts of arg(eps), so the change is -2 pi, 0 or +2 pi. When j = k < n there are exactly n - k arcs and the changes sum to -2 pi (n - k), hence each equals -2 pi: the outside roots' harmonic measure minus the inside roots' harmonic measure is exactly 1 on every arc cut by the roots of C. This is an exact microscopic equidistribution law, relative to a cyclotomic partition.
"Stretch vs turn" reading: inside roots (contracting multipliers) turn f forwards, outside roots (stretching multipliers) turn it backwards, each by one full turn in total, concentrated within angular distance ~ |log|a|| of the root.

### R3. Trace asymmetry
log(f/eps) = sum_i [log(1 - z/a_i) - log(1 - a_i z)] + const = sum_{m>=1} (z^m/m)(s_m - s_(-m)), s_m = sum a_i^m. Put D_m = s_m - s_(-m) in Z. Since f/eps = 1 + eps c_j z^j + ..., D_m = 0 for m < j and D_j = eps j c_j. Because the roots are closed under conjugation, D_m = sum_i (a_i^m - conj(a_i)^(-m)) = sum_i e^(i m phi_i) (|a_i|^m - |a_i|^(-m)). So
  j <= |D_j| <= sum_i 2 sinh(j |lambda_i|),  lambda_i = log|a_i|.
Splitting, with u_i = d log|a_i| in (0, c] on outside roots and sum u_i = dL, convexity of sinh gives sum_out 2 sinh(j u_i/d) <= (dL/c) 2 sinh(jc/d), hence
  sum_{inside} (|a|^(-j) - |a|^j) >= j - (dL/c) 2 sinh(jc/d) >= j (1 - 2L sinh(x)/x), x = jc/d <= tc.
If G < B then 2L < 0.8436 and the right side is >= 0.153 j for t <= 1/3. This constrains the inside roots, and gives no contradiction by itself (see Dead ends).

### R4. Fourth-moment inequality
Lemma. Let f = eps + c_j z^j + sum_{m>j} c_m z^m with integer coefficients, eps = +-1, c_j != 0, analytic on |z| <= rho. Then the mean of |f|^4 over |z| = rho is at least 1 + 4 rho^(2j) + rho^(4j).
Proof. f^2 = 1 + 2 eps c_j z^j + ... + (c_j^2 + 2 eps c_2j) z^(2j) + ... . Parseval: mean |f|^4 = sum |[z^m] f^2|^2 rho^(2m) >= 1 + 4 c_j^2 rho^(2j) + (c_j^2 + 2 eps c_2j)^2 rho^(4j). If c_j is odd the last bracket is an odd integer, so its square is >= 1. If c_j is even then 4 c_j^2 >= 16 and the claim holds without the last term. QED.
Consequence. For rho < 1/H, |f(z)| = |g(z)| * prod_{outside} |z - a_i| / |1 - conj(a_i) z| <= exp(U(z)), U >= 0 harmonic in |z| < 1/H with U(0) = L. So sup_{|z|=rho} U >= (1/4) log(1 + 4 rho^(2j) + rho^(4j)), and j <= k by R1.
Numbers [N]: 6^(1/4) = 1.56508 > B = 1.52470; the right side exceeds log B as soon as rho^(2j) > 0.89902 (rho^j > 0.94817).

### R5. Top edge
Inputs [C2]: for non-reciprocal irreducible P, M(P) = theta only for the theta-family (which has k/d in {1/3, 2/3}), and otherwise M(P) >= theta + 0.000260. Then for k < d/3, G >= M^(d/(d-k)) >= (theta + 0.00026)^(1/(1-t)) >= B as soon as t >= 1 - (1+delta)/1.5 with delta = log(1 + 0.00026/theta)/log theta = 6.98e-4, i.e. t >= 0.332868. With Smyth's own 10^-4: t >= 0.333154. The wedge becomes 2 <= k < 0.33287 d. A proof that the non-reciprocal spectrum has nothing in (theta, 1.3497) would give t >= 0.2890.

---------------------------------------------------------------------------------------------------

## 4. (C) The spherical cow

Scaling first. Under Boyd-size bounds every outside root has |a| = exp(u/d) with 0 < u <= 0.4218, so all the action is at radial scale 1/d. Three cows, in increasing realism.

### 4(a) Measure cow: vacuous  [P]
Replace the roots by mu = (1-t) * uniform(|z| = R) + t * uniform(|z| = r) with (1-t) log R + t log r = 0 (unit). For any Q in Z[x], integral log|Q| d mu = log|lead Q| + sum over roots b of Q of [(1-t) log max(R,|b|) + t log max(r,|b|)] >= 0. So every "resultant >= 1" inequality (P(0), Res(P, Phi_n), Res(P, P*) at leading order) holds automatically for every R > 1. The measure cow has no minimum beyond G > 1; with Smyth put in by hand it returns Theorem A's theta^(1/(1-t)). Lesson: integrality lives entirely in the 1/d corrections; a potential-theoretic cow at macroscopic scale cannot see Boyd.

### 4(b) Equal-radius, equally spaced cow with Res(P,P*) >= 1 only  [P for the model, N for the numbers]
Outside roots = roots of x^n - A, inside roots = roots of x^k - B, |A| = M, |B| = 1/M, k | n. Then exactly
  |Res(P,P*)| = prod_{i,j} |1 - a_i a_j| = |1 - A^2|^n * |1 - B^2|^k * |1 - A B^(n/k)|^(2k),
and maximising over signs the constraint |Res| >= 1 reads
  (1-t) log(M^2 - 1) + t log(1 - M^-2) + 2t log(1 + M^-(1/t - 2)) >= 0,  G = M^(1/(1-t)).
Cyclotomic resultants and P(+-1) are satisfied by rotating A, B. Solution:

| t | 0.001 | 0.05 | 0.10 | 0.1418 | 0.20 | 0.25 | 0.30 | 1/3 |
|---|---|---|---|---|---|---|---|---|
| M_min | 1.4145 | 1.4269 | 1.4365 | 1.436 | 1.4218 | 1.4013 | 1.3771 | 1.3602 |
| G_cow | 1.4149 | 1.4538 | 1.4955 | 1.5247 | 1.5526 | 1.5681 | 1.5794 | 1.5864 |

So this cow does NOT beat Boyd for t <= 0.1418, and tends to sqrt2 as t -> 0: at t = 0 the condition is M^2 - 1 >= 1. This reproduces He's wall and explains STATE's remark that "built points pass every test that method uses, yet only reach 1.4142": one integer (the resultant, equivalently the first coefficient c_j ~ (M^2-1)/M ... of P/P*) cannot do better.

### 4(c) Frequency-separated cow: all coefficients of g/h  [P for the model]
Keep the outside roots equally spaced at one radius (h is a function of z^n) but now demand f = g/h in Z[[z]], and let the inside roots be deep enough that g has no Taylor mass at index n (|a|^n << 1 for inside roots; true when the depth v_i satisfies v_i (1-t) >> 1). Then on the circle the value h(z) = b(z^n) is independent of the slowly varying g(z), and Jensen in the fast variable gives, for W = (P - eps P*)/z^j,
  log M(W) - log M = mean_T log|g - eps h| = mean_T log|g - eps h(0)| = log(1 - M^-2)
(first equality: exact Jensen identity of section 7(b); second: for fixed g on the circle, w -> g - eps b(w) has no zero in the disc; third: log(1 - eps h(0) g(z)) is analytic in the disc since |h(0) g| < 1, and g(0) = eps h(0) = eps/M). The middle step is the model assumption (independence of z and z^n, exact in the limit n -> infinity with g fixed). Since M(W) >= |c_j| >= 1,
  M - 1/M >= |c_j| >= 1, hence M >= phi = 1.6180, and G >= phi^(1/(1-t)).
Equality analysis: M - 1/M = |c_j| * prod(1/|z_i|) over the other k - j zeros of g - g(0) in the disc; equality forces j = k and g a function of z^k, i.e. inside roots = k-th roots of one number. So in this cow the extremal is "Pisot limit point phi, composed with x^k", and the cow's function is

  G_cow(t) = phi^(1/(1-t)):  1.618 (t -> 0), 1.707 (t = 0.1), 1.825 (t = 0.2), 1.989 (t = 0.3), 2.058 (t = 1/3).

It beats 1.5247 on the whole wedge. It agrees with the data: sampled minima of M for t < 0.15 are 1.60-1.618, and the classical fact that the smallest limit point of Pisot numbers is phi is the k = 1 case.

Why Boyd's family escapes this cow: resonance. For x^(3m) + x^(2m) - 1, n = 2k and g is a function of z^k, so g has Taylor mass at index n: g and h are not independent, and M - 1/M = 0.5698 < 1. Resonance needs |a_inside|^n not small, i.e. M^(-(1-t)/t) not small: 0.57 at t = 1/3, 0.24 at t = 1/5, 0.013 at t = 1/10. So resonance is strong only near the top of the wedge and the resonant configurations are the orbits Q(x^m) of reversed Pisot polynomials Q of degree q+1 = 1/t (k = 1 objects): G = 1.5247 (q = 2), 1.7753 (q = 4: Q = x^5 - x^3 - x^2 + x + 1, M = 1.4433), then >= 1.92.

What realism a proof still needs. (1) Outside roots at unequal radii: harmless for R4-type arguments (only u_i <= c is used). (2) Outside roots not equally spaced: this is the whole difficulty. The cow's independence of g and h needs the outside displacement measure nu+ = sum_out (u_i/d) delta_{phi_i} to have small Fourier coefficients at all frequencies up to a few times d/v_min ~ k. (3) Shallow inside roots (depth comparable to 1/d): they bring resonance back; the top of the wedge (t near 1/3) is where this is unavoidable.
Conjecture W [N, sparse data only]: for 2 <= k < d/3, G >= 1.7753, with equality only on the orbit Q(x^m) above; for primitive P in the wedge, G >= 1.7917.

---------------------------------------------------------------------------------------------------

## 5. (D) Lyapunov / dynamics lens

Dictionary [P, standard]. Let A be the companion matrix of P. For a unit P, A in GL_d(Z) is a toral automorphism; exponents lambda_i = log|a_i|, sum lambda_i = 0, entropy = L = log M = sum of positive exponents (Yuzvinskii / Lind-Schmidt-Ward for Z^d actions: entropy = log Mahler measure), k = dimension of the contracting subspace, log H = top exponent. Boyd: d * lambda_max >= 1.5 log theta. Theorem A is "entropy <= n * lambda_max" plus Smyth "entropy >= log theta".
- Non-units are P with a p-adic expanding direction: entropy picks up log|P(0)|, which is R0.
- P -> P(x^m): A becomes an m-th root of A (block cyclic). Exponents divide by m, dimension multiplies by m, so d * lambda_max, the entropy and k/d are all invariant. Boyd's family is one orbit of the cubic. The index j multiplies by m. So the natural invariants are (t, L, G), and the wedge should be stated for primitive P.
- Time reversal A -> A^-1 is P -> P*: k <-> d-k, entropy fixed, top exponent replaced by -lambda_min. Non-reciprocal = not conjugate to its inverse over C.
What the lens produced.
1. D_m = tr A^m - tr A^-m (R3): the first time m at which the system distinguishes past from future satisfies m = j <= min(k, d-k) = min(dim E^s, dim E^u) (R1). I have not seen this stated; it is elementary.
2. Lyapunov-spectrum inequality: sum_i sinh(j |lambda_i|) >= j/2 (R3). For j |lambda_i| small this is "entropy >= 1/4": the Cassels-type bound M >= e^(1/4) = 1.284, weaker than Smyth.
3. Fourier reading. For m << d, D_m = 2m * nuhat(m) (1 + O((mc/d)^2)) + (inside terms), where nu = sum_i lambda_i delta_{phi_i} is the "exponent measure" on the circle of angles. So the Fourier coefficients of the exponent measure are quantised: m * nuhat(m) is within the inside roots' contribution of an integer multiple of 1/2. Positivity of nu+ (Herglotz) and total mass L < 0.4218 are the only other constraints. This is candidate (1) for the missing link.
Theorems looked for and not found usable: Lyapunov spectrum rigidity results concern smooth conjugacy classes, not integer matrices; Lind-Schmidt-Ward gives entropy = log M and nothing on lambda_max; Lehmer-type results bound entropy only. The lens gives language and the three items above, and no ready-made theorem.

---------------------------------------------------------------------------------------------------

## 6. Small k: the mechanism of Theorem F made uniform (reduction proved, equidistribution input missing)

Let rho = exp(-s/d) with s > c. By R4, a counterexample to Boyd needs sup_{|z| = rho} U > log B whenever rho^(2k) > 0.899, i.e. s k/d < 0.0532.
On the other hand U(z) = sum_out (1/2) log(1 + (1-rho^2)(1-b_i^2)/|z - beta_i|^2) <= (c/d)(1 - rho^2) sum_out |z - beta_i|^-2, beta_i = 1/conj(a_i), b_i = |beta_i| >= exp(-c/d).
Hypothesis (E_s, eta): for every z with |z| = exp(-s/d): (1 - rho^2) sum_out |z - beta_i|^-2 <= (1 + eta) d. (For angles equidistributed at scale s/d the left side is about n.)
Proposition [P]. If (E_s, eta) holds then c (1 + eta) >= (1/4) log(1 + 4q^2 + q^4) with q = e^(-sj/d) >= e^(-sk/d). Numerically [N]: Boyd follows if q^2 >= 0.95 and eta <= 0.0318 (sk/d <= 0.0256), or q^2 >= 0.99 and eta <= 0.056 (sk/d <= 0.0050).
For perfectly equally spaced outside roots at one radius, sup U = log((M + q')/(1 - M q')), q' = e^(-s(1-t)), and optimising s (s = 6.36) the argument excludes G < B exactly for t <= 0.0082 [N]. So even with crystalline roots this route yields only k <= d/122. With equidistribution proved from the discriminant (energy identity: for units, sum_{i != l} (1/2) log(|w_i - w_l|^2 + delta_il^2) >= 0 with w = a/|a| and delta_il = 2 sinh(|lambda_i - lambda_l|/2), [P]) one controls Fourier modes up to about sqrt(d/(k + log d)), which gives k <~ d^(1/3); with a Pritsker-type discrepancy bound in terms of M one would get k <~ sqrt(d/log d). I did not carry out explicit constants: this is W2's Theorem F with k allowed to grow slowly, and it cannot reach k ~ d.
Why sqrt3 in Theorem F (my reconstruction): for fixed k and d -> infinity, f converges on compact subsets of the disc to an integer power series bounded by G; if G < sqrt3 it is eps +- z^j, whose sup is 2 > G. The fourth-moment lemma is the effective two-coefficient version and gives 6^(1/4) = 1.565 instead of sqrt3 = 1.732; using more coefficients would raise 1.565 toward sqrt3 but not past it.

---------------------------------------------------------------------------------------------------

## 7. (E) Homotopy / type-theoretic lens

(a) k as a winding number. On |z| = 1: wind(P) = k and wind(P/P*) = 2k - d. Polynomial space minus {some root on the circle} has components indexed by k; reciprocal polynomials sit in the wall when d is odd or the count is unbalanced, an irreducible reciprocal P either has roots on the circle (it is on a wall) or has k = d/2; an irreducible non-reciprocal P is never on a wall. R1 and R2 are direct consequences of this invariant: a degree-w circle map has fibres of size >= |w|, and the fibre over eps is cut out by an integer polynomial W of degree d - 2j. This is the one place tonight where the lens produced a statement that the other lenses did not.
(b) What an integer polynomial pays to sit in stratum k inside a thin annulus. Argument principle + Jensen on |z| = rho, 1/H > rho: the number of zeros of f - eps in |z| < rho is j + #{roots of W in the disc of radius rho}; Jensen for f - eps on the unit circle is mean_T log|f - eps| = log M(W) - L >= log|c_j| - L (checked numerically, max error 3e-4 on a sample). Likewise for V = P + eps P* (leading coefficient 2): mean_T log|f + eps| >= log 2 - L > 0 when M < 2. So the push-forward of arc length under f is biased toward eps: it cannot be Haar measure unless M >= 2. The price is paid in the non-uniformity of arg f, i.e. in the arrangement of roots relative to the arcs of R2(c).
(c) Transport along equivalences. The group generated by x -> -x and P -> P* acts on the problem; x -> x^m is a semigroup action preserving (t, L, G) and multiplying (d, k, j). Reversal exchanges k and d-k and does NOT preserve G, so it does not reduce the wedge; it is used only at k <= 1 (Theorem 2) where the reversed object is a Pisot number.
Fundamental domain for the wedge: P primitive (gcd of exponents with non-zero coefficient = 1), P(0) = +-1, 2 <= k < d/3, and a_(d-j0) > 0 for the first odd-index non-zero coefficient (fixes x -> -x). Non-primitive P = Q(x^m) with k(Q) = 1 are Theorem 2; with k(Q) >= 2 they are in the wedge at smaller degree. So: WEDGE for all (d,k) <=> WEDGE for primitive P, given Theorem 2.
(d) Lean / Mathlib sketches. UNCHECKED: no Lean toolchain in this sandbox; names of Mathlib declarations are from memory and may be wrong. Smyth's theorem and the Pisot list are hypotheses, not proved.

```lean
-- UNCHECKED SKETCH. Not compiled.
import Mathlib

open Polynomial Complex

noncomputable section

/-- complex roots of an integer polynomial, as a multiset -/
def croots (P : ℤ[X]) : Multiset ℂ := (P.map (Int.castRingHom ℂ)).roots

/-- house: largest modulus of a root (0 for constants) -/
def house (P : ℤ[X]) : ℝ := ((croots P).map (fun z => ‖z‖)).fold max 0

/-- number of roots outside the closed unit disc -/
def nOut (P : ℤ[X]) : ℕ := ((croots P).filter (fun z => 1 < ‖z‖)).card

/-- Mahler measure of a monic integer polynomial as a product over roots -/
def mahler (P : ℤ[X]) : ℝ := ((croots P).map (fun z => max 1 ‖z‖)).prod
-- (recent Mathlib has `Polynomial.mahlerMeasure` with the Jensen formula; either definition works)

def theta : ℝ := Classical.choose (show ∃ x : ℝ, 1 < x ∧ x ^ 3 = x + 1 from sorry)

def IsReciprocal (P : ℤ[X]) : Prop := P.reverse = P ∨ P.reverse = -P

/-- Smyth 1971, taken as a hypothesis. -/
def SmythBound : Prop :=
  ∀ P : ℤ[X], P.Monic → Irreducible P → ¬ IsReciprocal P → P ≠ X → theta ≤ mahler P

/-- Theorem A: at most 2/3 of the roots outside ⇒ house ^ d ≥ theta ^ (3/2). -/
theorem theoremA (hS : SmythBound) (P : ℤ[X]) (hm : P.Monic) (hi : Irreducible P)
    (hnr : ¬ IsReciprocal P) (hX : P ≠ X) (hk : 3 * nOut P ≤ 2 * P.natDegree) :
    theta ^ (3 / 2 : ℝ) ≤ house P ^ P.natDegree := by
  -- 1. mahler P ≤ house P ^ nOut P            (each factor max 1 ‖z‖ ≤ house, and = 1 for roots inside)
  -- 2. theta ≤ mahler P                        (hS)
  -- 3. 1 ≤ house P, so house ^ nOut ≤ house ^ (2d/3) as reals; raise to the power 3/2.
  sorry

/-- Finite list hypothesis for Theorem 2: every Pisot number below 1.5248 is one of an explicit
    finite list `pisotList`, and each reversed polynomial on the list satisfies the bound. -/
def PisotListBound (pisotList : Finset ℤ[X]) : Prop :=
  (∀ Q : ℤ[X], Q.Monic → Irreducible Q → nOut Q = 1 →
      (∀ z ∈ croots Q, ‖z‖ ≠ 1) → mahler Q < 1.5248 → Q ∈ pisotList ∨ Q.comp (-X) ∈ pisotList ∨ (-Q.comp (-X)) ∈ pisotList) ∧
  (∀ Q ∈ pisotList, theta ^ (3 / 2 : ℝ) ≤ house Q.reverse ^ Q.natDegree)

/-- Theorem 2: exactly one root inside the unit circle. -/
theorem theorem2 (L : Finset ℤ[X]) (hL : PisotListBound L) (P : ℤ[X]) (hm : P.Monic)
    (hi : Irreducible P) (hu : P.coeff 0 = 1 ∨ P.coeff 0 = -1)
    (hk : nOut P = P.natDegree - 1) (hc : ∀ z ∈ croots P, ‖z‖ ≠ 1) :
    theta ^ (3 / 2 : ℝ) ≤ house P ^ P.natDegree := by
  -- Q := ± P.reverse is monic irreducible with one root outside (a Pisot polynomial), mahler Q = mahler P.
  -- If mahler P ≥ 1.5248 > theta^(3/2): house^d ≥ house^(d-1) ≥ mahler P. Otherwise Q is on the list.
  sorry

/-- R1 (index lemma), statement only. -/
theorem index_le (P : ℤ[X]) (hm : P.Monic) (ε : ℤ) (hε : P.coeff 0 = ε) (hu : ε = 1 ∨ ε = -1)
    (hnr : ¬ IsReciprocal P) (hc : ∀ z ∈ croots P, ‖z‖ ≠ 1) :
    ∃ j, 1 ≤ j ∧ j ≤ min (P.natDegree - nOut P) (nOut P) ∧
      P.coeff j ≠ ε * P.coeff (P.natDegree - j) ∧
      ∀ i < j, P.coeff i = ε * P.coeff (P.natDegree - i) := by
  sorry
```
Formalisation remarks: Theorem A needs only multiset inequalities once Smyth is a hypothesis; it is a realistic first target. R1 needs the degree of a circle map, which Mathlib does not have in convenient form; Proof 2 (Schur uniqueness) is purely algebraic over power series and is probably easier to formalise than Proof 1. "Transport along x -> x^m" is `Polynomial.expand`; the invariance of house^d and of k/d under `expand` is a clean lemma.

---------------------------------------------------------------------------------------------------

## 8. Dead ends (recorded so nobody repeats them)

1. Measure-level potential theory (section 4a). Every integrality inequality of the form "resultant with an integer polynomial >= 1" is automatically satisfied by rotation-invariant two-circle measures. Nothing below the 1/d scale is visible. Dead.
2. Res(P,P*) alone, or the first coefficient c_j alone (section 4b). The equal-radius cow passes with G -> sqrt2. Any proof using one integer is capped at sqrt2 for small t. Dead for Boyd; fine for He-type walls.
3. Dimitrov's hedgehog for non-reciprocal P with k short spikes. Dubinin's bound depends on the number and maximal length of the long spikes only; dropping the 2k short spikes altogether would only change the conclusion from G >= 2^(1/4) to G >= 2^(1/(4(1-t))) <= 2^(3/8) = 1.297 on the wedge (my reading of the Dubinin step; not worked out rigorously): no useful gain. Applying Dimitrov's Theorem 6 or Pritsker's theorem to the symmetric polynomial P P* (degree 2d, no roots on the circle) bounds max(H, 1/min|a|), which is the wrong quantity. Dead.
4. Thin-annulus improvement of Smyth's coefficient bounds. For h with all zeros within c/d of the circle, |h_j| <= (2L/M)(sinh x / x), versus the general Schur bound 1 - M^-2 = (2 sinh L)/M. At L = 0.28 these are 0.4245 and 0.4302. No gain: Schur bounds are already almost attained by boundary-concentrated zeros. Dead.
5. Trace asymmetry R3 as a source of contradiction. The inside sum sum(|a|^-j - |a|^j) is unbounded above under the only available constraint (product of inside roots = 1/M), so R3 just says some inside root is moderately deep. Dead as a standalone argument.
6. "j = k forces P = Q(x^k)". False (section 3, R1). The true statement is R2(b).
7. L^2 Jensen for W: M(W)^2 <= 2 M^2 (1 - eps <g,h>) gives only M >= sqrt(5)/2, and sqrt(3/2) in the cow. The exact logarithmic Jensen identity is needed, and it needs the full distribution of f on the circle. Dead in the L^2 form.
8. Krein-Langer / singular values of truncated Toeplitz matrices T_N(f): T_N(f) is unimodular with at most n singular values > 1 and at most k below 1. Correct [P, standard], and it is the Schur-Cohn signature in another guise, but the k small singular values decay like |a_inside|^N and carry no information about H. No bound extracted.
9. Proving a linear range k <= c d from equidistribution. Even perfect equal spacing gives only t <= 0.0082 through R4, and provable equidistribution stops at scale d^(-1/2) at best. Dead as a route to a linear range; alive only as uniform Theorem F.
10. Lyapunov rigidity literature: no theorem found that constrains the top exponent of an integer matrix beyond entropy bounds.

---------------------------------------------------------------------------------------------------

## 9. Best next steps

1. (Most promising.) Exploit R2(c). When j = k and |c_k| = 1 the roots of W are roots of unity and every arc carries signed harmonic mass exactly 1. This class contains Boyd's extremals, so a proof of G >= B for the class j = k would be a sharp theorem. Concretely: P = eps P* +- z^k C(z) with C squarefree cyclotomic of degree d - 2k; enumerate/describe such P (for C = z^N +- 1 this is a trinomial/quadrinomial-type family, which matches the Rhin-Wu observation that extremals divide polynomials with at most four terms). Then treat the defect e = min(k,n) - j as the induction parameter: W has at most 2e roots off the circle. On the sampled data the defect is 0 for 835 of 2,803 polynomials and all the small-G ones have small defect.
2. Use more of f than two coefficients in R4. The exact Jensen identity mean_T log|f - eps| = log(M(W)/M) together with the same identity for P - lambda P* at roots of unity lambda (integrality over cyclotomic rings, norm >= 1) gives a family of exact moment constraints on the push-forward of arc length under f. The cow shows these force M - 1/M >= 1 when g and h decouple; quantify the decoupling defect by the Taylor mass of g at frequencies where nu+ has Fourier mass.
3. Quantisation of the exponent measure (section 5, item 3): D_m in Z for all m, D_m = 0 for m < j, exp(sum D_m z^m / m) in Z[[z]]. Combine with Herglotz positivity of nu+ and nu+ <= c * (root counting measure). This is a moment problem with integer data; for t small the inside contribution is the power-sum sequence of k points and might be eliminated by a Prony/Hankel determinant of size k+1.
4. For W2: R4 with j <= k gives a clean uniform version of Theorem F; the threshold is rho^(2k) > 0.899 and sup U < log 1.565 on |z| = rho.
5. For W1: check Conjecture W (wedge minimum 1.7753, primitive 1.7917) against the exhaustive d <= 40 data, tabulate (k, j, defect, factorisation of W) for all survivors, and compare the d = 26 minimum with x^26 - 2.
6. Literature: obtain Boyd 1985, Rhin-Wu 2007 (table of m(d) and extremal polynomials), Dubickas 1997 and Dixon-Dubickas (exact gap statement and equality case) first hand; locate or discard the He and shou preprints.
