# Heuristics from the owner's conversation (05:00-05:20, 12 Dec) — inspiration, not theorems

Notation: P monic in Z[x], irreducible, non-cyclotomic, degree d, roots a_i, house R = max|a_i|, G = R^d,
M = Mahler measure, k = #{|a_i| < 1}, theta = 1.32471..., B = theta^(3/2) = 1.52470...

## 1. G is the scale-invariant; B = (min entropy)^(1/(expanding fraction))
- G is invariant under P(x) -> P(x^m) (R -> R^(1/m), d -> md): "compound interest" — R is the rate per period,
  d the number of periods, G the total growth. Any proof should be phrased in quantities invariant under this
  renormalisation (period multiplication), i.e. per-unit-of-d densities.
- Trivially G >= M^(d/(d-k)): total expansion M shared among d-k expanding directions. For Boyd's cubic,
  |a_in| R^2 = 1, so R^2 = theta, G = theta^(3/2): exponent 3/2 = d/(d-k), base theta = Smyth's minimum of M.
- Hence Boyd <=> a TRADE-OFF: one cannot have M near theta AND expanding fraction (d-k)/d > 2/3 simultaneously;
  more generally log M >= (1 - k/d) log B. Smyth gives the first coordinate; the open part is a lower bound for
  log M that GROWS as k/d decreases below 1/3:  log M >= (1 - t) * 1.5 log theta, t = k/d.
  At t = 0 this asks M >= B = 1.5247 (true: Pisot/reversed-Pisot limit is consistent? check against k=1 data),
  at t = 1/3 it is Smyth. Target: a "Smyth inequality with a k/d-dependent constant". Is the function
  t -> inf{log M : k/d = t} convex/monotone? Compute it from the exhaustive data.

## 2. Electrostatics / quantisation picture
- Roots = unit charges; log|P| = potential. Integrality = the potential is >= 0 at "checkpoints": 0, and every
  cyclotomic point (|Res(P, Phi_n)| >= 1), plus |disc| >= 1 (self-energy), plus all integer power sums.
- Ground state: equilibrium measure on the circle (cyclotomic, Kronecker). Non-cyclotomic = excited state;
  integrality quantises the excitation: a spectral gap (Dimitrov). Boyd = the exact first excited level.
- One checkpoint alone (e.g. Res(P,P*)) caps at sqrt 2 (W3's cow). The gap must come from MANY checkpoints
  acting jointly: think LP duality / auxiliary functions with weights on many cyclotomic resultants
  (Smyth, Flammang-Rhin-Wu), i.e. a dual certificate; the extremal measure of the dual problem should be
  supported like Boyd's family (mass 2/3 just outside, 1/3 at radius theta^(-1/k)-ish inside, resonant angles).
- Lopsidedness: moving charge inward is free for the house but costs via |P(0)| >= 1; cheapest excitation pulls
  a few charges deep inside and compensates with many slightly outside. Why does the optimum stop at ratio 2:1?
  Because pushing the ratio further forces a violation at some cyclotomic checkpoint (resonance). Identify WHICH
  checkpoint binds as t decreases below 1/3 — that is the missing inequality. Numerically: for near-extremal
  wedge polynomials, list the n with |Res(P, Phi_n)| = 1 (tight constraints = active set of the LP).

## 3. Dynamics (Math Bridges: stretch / turn / multiplier)
- Roots = multipliers of the companion toral endomorphism. |a|<1 contracting, =1 neutral (turn), >1 expanding.
  log M = topological entropy = sum of positive Lyapunov exponents; log R = top exponent.
  Boyd: d * lambda_max >= 1.5 log theta. With G >= M^(d/(d-k)): (top exponent) >= entropy / (unstable dimension),
  equality iff the unstable spectrum is flat (all expanding multipliers on one circle). Extremals = conformal
  unstable part. So the question is an entropy-vs-unstable-dimension inequality for integer hyperbolic matrices.
- Period doubling P(x)->P(x^2) is the renormalisation under which G is a fixed point; Boyd's family is one orbit.
- Log scale: everything should be done in log|a_i|; equidistribution in angle is the "turn" part, the radial
  distribution of log|a_i| is the "stretch" part; decomplect the two.

## 4. Topology (HoTT lens)
- k = winding number of P on the unit circle; the index j (first asymmetry of P vs eps P*) satisfies j <= k
  because the winding number of P/P* is 2k - d. W5: k = j + #negative masses (signed Hermite-Biehler).
  So "defect" e = k - j is a count of sign changes of a real measure on roots of unity: a discrete
  topological charge. Small-G wedge polynomials empirically ALL have W cyclotomic and |c_j| = 1 (156/156, d<=26).
  Conjecture to prove: G <= 2 in the wedge => W is a product of cyclotomics. Kronecker-type argument:
  W = (P - eps P*)/z^j is reciprocal with >= |d-2k| roots on the circle; bound its Mahler measure by
  something like G^2-ish and invoke a Lehmer-free small-height argument? (W has small coefficients when P does.)
- Transport/univalence: work modulo x->-x, reversal (k <-> d-k), x->x^m. Fundamental domain = primitive P.

## 5. Spherical cows already solved (see BOYD-WEDGE.md, BOYD-REFEREE.md)
- measure-level cow: vacuous; one-integer cow: sqrt2; "frequency-separated" cow: phi^(1/(1-t)) — heuristic for
  small t only (false at d = 8, 10, 11). Boyd's family escapes by inside/outside RESONANCE (N = k in W5's
  five-term family (z^N - c)(z^{2k} - 1) - c' z^k: equality iff N = k). Resonance is the mechanism to quantify.

## 6. Owner's earlier theorems (capacity / hedgehog route; notes lost, being rebuilt in BOYD-RECIP.md)
- Theorem J (Lean-checked, no human referee): each hedgehog spike scored at its own length; d log R >= 0.2114.
- Reciprocal via J: d log R >= 0.3794 (G >= 1.4614). Theorem K (given J): share s of conjugates off the circle
  => d log R >~ (1/4) log((pi-2)/s); beats Boyd's 0.4218 for s below roughly 1/5.
- On this scale: Dimitrov 0.1733, Smyth 0.2812, He 0.3466, Boyd 0.4218, Pritsker 0.4407.
- Idea: the hedgehog for a NON-reciprocal P in the wedge has d-k long-ish spikes and k short ones (inside roots
  contribute spikes of P*): J scores each at its own length — does J + the lopsided length profile + |P(0)| = 1
  give a t-dependent bound that could be combined with section 1's trade-off?

## 7. Why it is hard (so do not repeat these)
- Zero slack: an infinite family attains B. Every lossy step (AM-GM, Cauchy-Schwarz, one-resultant) is fatal.
- House sees only the top exponent; Lehmer-type control of M is itself open in general (but Smyth suffices
  for non-reciprocal: the needed extra is only the t-dependence).
- Roots can sit within O(1/d) of the circle; equidistribution theorems are silent at angular scale 1/d,
  exactly where integrality lives. Extremals sit on the edge t = 1/3 of the unproved region.

## 8. A geometer's prompt (higher-dimensional view; inspiration only)
"Stop looking at d points in the plane. A degree-d polynomial is ONE object in d dimensions."
- Minkowski picture: Z[alpha] is a lattice in R^d = R^{r1} x C^{r2}; multiplication by alpha is a linear map
  preserving it: a scaling on each real line, a scaled rotation on each complex plane. Boyd's cubic lives in
  R x C: one contracting line, one expanding rotating plane. That is the only 3-dimensional shape with a
  conformal (single-rate) expanding part of dimension > 1. Ask, degree by degree: which splittings
  R^d = E^s (dim k) + E^u (dim d-k) admit a lattice-preserving map whose restriction to E^u is conformal,
  i.e. a similarity? G = M^{d/(d-k)} exactly iff E^u is conformal. Conformality on E^u forces all expanding
  conjugates on one circle: this is a strong arithmetic condition (alpha * conj(alpha) shared by all pairs).
  Classify algebraic units with all outside conjugates of equal modulus (they include Q(x^m), binomial-like
  and "reversed Pisot" shapes): the extremal problem probably lives entirely on this locus.
- Dimension 4 = C x C or R^2 x C: two independent rotation planes (isoclinic vs general double rotations do
  not exist in 3D). The near-miss at degree 4 (x^4 = x^3 + 1) is R^2 x C with k = 1... tabulate, per degree,
  the signature (r1, r2), how the k contracting directions split into real lines and planes, and the angles.
  The "weird cases per degree" should be explained by which signatures are available, like exceptional
  lattices exist only in special dimensions.
- Log-unit lattice (Dirichlet): units map to a lattice of rank r1 + r2 - 1 in the trace-zero hyperplane of
  R^{r1+r2}. With weights (1 for real, 2 for complex places), log G = d * max coordinate, log M = sum of
  positive coordinates. Boyd = a shortest-vector problem in a sup-type gauge over ALL log-unit lattices of all
  number fields; Lehmer/Smyth = the same in an l^1 gauge. Extremal vector: flat positive part on weight
  2d/3, one deep negative part. Compare gauges: sup >= l^1 / (support size). Is there a "Minkowski second
  theorem"-style inequality linking the two gauges with the regulator? Regulator lower bounds (Zimmert,
  Friedman) are sharp-ish tools nobody in this project has tried.
- x -> x^m is tensoring with Z[zeta_m]: the lattice becomes a block-rotated sum of m copies. Invariants of the
  problem should be multiplicative/stable under this tensor operation: G is. Look for others.
- Galois symmetry: the Galois group permutes coordinates of the log vector. A flat expanding part is a
  Galois-stable pattern; which transitive groups allow "k coordinates equal to -a, d-k equal to +b"? For the
  cubic it is S_3 with complex conjugation swapping the pair. For primitive wedge candidates this is a finite
  group-theory question per (d, k).

## 9. Advice from someone who spent a life on an "obviously true" statement (concrete, technical)
1. Let the equality case write the proof. Every inequality you use must be an EQUALITY at x^3 + x^2 - 1 and at
   every x^{3m} + x^{2m} - 1. Before using a lemma, plug Boyd's family in; if it is strict there, the lemma is
   dead for the sharp result. Keep a list "tight at Boyd: yes/no" for every tool (Smyth's M >= theta: yes;
   G >= M^{d/(d-k)}: yes iff flat; Cauchy-Schwarz/AM-GM steps: check).
2. "Almost all" is a different theorem from "all". Density/equidistribution methods give almost-all statements
   and then stall on an exceptional set forever (that is the Goldbach story: Vinogradov, Chen, exceptional
   sets). Decide explicitly which you are proving. First target: Boyd for all but a sparse, explicitly
   described exceptional family in the wedge; then attack the exceptions by structure, not analysis.
3. Name your barrier as a theorem. Sieve theory has the parity problem; here the analogues are (a) any
   one-integer argument caps at sqrt 2, (b) equidistribution is blind at angular scale 1/d. Prove these as
   no-go statements with explicit pseudo-examples (measures passing every test the method uses). Then every new
   idea is judged by one question: does it break the barrier? If not, stop early.
4. Catalogue the near-counterexamples exhaustively and stare at them. For every (d, k) list the minimisers, not
   the minimum. The proof must distinguish them from fakes; what they share (W cyclotomic, |c_j| = 1, m_0 = 1,
   masses = inclusion-exclusion of uniform measures) is the hidden hypothesis of the true theorem.
5. Find the monotone quantity. Look for an operation on polynomials in the wedge (remove a factor of W, merge
   two negative masses, a Schur step, lowering the defect) under which G does not increase, terminating at
   Boyd's family. Descent beats estimation when there is zero slack.
6. Solve the dual. If the statement is an LP over measures with integrality constraints, compute the optimal
   dual certificate exactly for d = 3, 6, ... and for the worst non-multiples of 3; guess the pattern of
   weights on cyclotomic resultants; prove the guessed certificate works for all d. A certificate found by
   machine and verified by hand is a proof.
7. Prove the weakest new theorem every day: k = 2 for all d; then k = 3; then k <= log d. Publishable small
   steps expose the real obstruction faster than grand strategies.
8. Exact arithmetic or it did not happen (tonight: a 4-fold root at -1 faked a "new minimum"). Factor first,
   count roots by Sturm/Schur-Cohn, never by floating-point moduli.
9. Write down what would make it FALSE. Describe the cheapest hypothetical counterexample (its k/d, its masses,
   its resonances). If you cannot even describe one consistent with all known constraints, the list of
   constraints you used is your proof outline.
