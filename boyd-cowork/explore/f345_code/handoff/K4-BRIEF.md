Status: shared brief for the five k = 4 idea agents (12 Dec 2026, 20:05). AI-only work. English.

# Target

P monic irreducible non-reciprocal integer polynomial, degree d, exactly k = 4 roots strictly inside |z| < 1. Boyd's guess: house(P)^d >= theta^(3/2), theta the real root of x^3 = x + 1.

Proved for k = 4 (AI-only, unrefereed): every d <= 31 (exact search) and every d >= 44 (Arb certificates; 44-45 also use the unrefereed confinement lemma). OPEN: 32 <= d <= 43. A probe at d = 41 with confinement is running (float value about 0.998, threshold 0.999). The exact search costs about 1.6x more per degree (d = 34 about 20-30 CPU h) and cannot reach 43. A k-restricted search was measured and is NOT cheaper (f7_KSEARCH.md).

# The method and where it loses (read first)

- boyd-cowork/explore/BOYD-F345.md (sections 2, 3, 6), f345_code/INSIGHT-A.md, INSIGHT-B.md, f9_TILT.md, fp_IDEAS.md, fc_NOTE.md, f10_JOINT.md, handoff/PLAYBOOK.md.
- Final inequality for k = 4, first index m <= 4: (2 m sinh x + Schur remainder + B_m)/m < 1 at x up to L0 (1 - 4/d). B_m is a Smyth-type certificate bound for O_m (LP over weights on log|Phi_q|, f_code/flp.py). At d = 41 with zero remainder the m = 4 term is about 0.998-1.007; tilted certificates gain 0.001, confinement about 0.010, rationalisation costs about 0.006.
- (O1) certificate loss about 0.12 of the total margin 1 - theta^(-1/2) = 0.131 even at d = infinity; the LP dual is a measure whose worst case clusters the outer roots (about 19 clumps).
- (O2) missing equidistribution of outer roots at angular scale about 1/k.
- Dead ends already measured: more cyclotomic keys, small-height non-cyclotomic keys (0.6%), tilted certificates, discriminant or Res(P,P*) energy in the LP, Theorem R with cyclotomic certificates, plain Szego/Killip-Simon sum rules (degenerate for finite Blaschke products), k-restricted search.

# Keyword map (status: [S] standard, [C] checkable conjecture, [A] analogy only)

1. OPUC (Simon): Verblunsky coefficients, Szego recursion, Geronimus theorem, CMV matrices, para-orthogonal polynomials, Christoffel-Darboux kernel, de Branges spaces, model spaces K_B [S]. Coupled inequality between Verblunsky sequences of c_in (degree 4) and c_out (degree d - 4) that agree to order m [C].
2. Interpolation: Caratheodory-Fejer, Nevanlinna-Pick, Pick matrices, Schur complements, Aleksandrov-Clark measures [S]. Two-sided Nevanlinna-Pick formulation; pull-back principle (extremal = pull-back of the k = 1 solution; true in 162 tests, inside-root half unproved) [C].
3. Potential theory and arithmetic equidistribution: capacity, equilibrium measure, Fekete points, Bilu, Favre-Rivera-Letelier quantitative equidistribution, Arakelov/adelic heights, Zhang [S]. Explicit-constant equidistribution at scale 1/4 for house^d <= theta^(3/2) [C].
4. Trace problems and Smyth's method: Schur-Siegel-Smyth trace problem, Serre obstruction, Aguirre-Peral and Flammang auxiliary polynomials, integer Chebyshev constants [S]. Structured non-cyclotomic keys or |Res|^alpha beating the loss [C].
5. Discrepancy: Erdos-Turan-Koksma, Beurling-Selberg majorants, Vaaler polynomials, large sieve on the circle [S]. Beurling-Selberg majorants of log|z - zeta| as auxiliary functions [C].
6. Stability/dynamics: Schur-Cohn-Jury, Hermite-Biehler, Lind-Yuzvinskii entropy [S]; physical readings (trapped vs leaking modes, quantisation) [A], keep only if they give an inequality.
7. Random-matrix comparison: log-gas / beta-ensembles, Coulomb-gas large deviations [S]; large-deviation cost of the clustered dual measure, "arithmetic large deviation" principle [C].

# Rules (from PLAYBOOK.md)

- Margin first: before any tool, compute what the idea gives at (k, d) = (4, 41), (4, 36), (4, 32) and as d -> infinity. If it cannot bring the m = 4 term below about 0.993 at d = 41 (or, for a range result, below 1 for 32 <= d <= 43), report "dead end" with the number.
- Tightness at Boyd's family x^12 + x^8 - 1 first.
- Every claim tagged [S]/[C]/[A]/[N numerical]/[P proved]. Float evidence is never a proof.
- One Python process, light compute (machine is shared: search, certificate runs, checker are using about 8 cores). Own PIDs only. Commands under 9.5 minutes.
- Do not edit existing files; write only your own file f345_code/K4-<your-name>.md (first line "Status: ...") and helper scripts f345_code/k4<your-name>_*.py.
- Final report: ranked table (idea, predicted value at the test points, status, next step), and the single most promising next step with its cost.
