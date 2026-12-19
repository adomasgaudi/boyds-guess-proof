# Boyd numerical certificate for cheaper formal verification

[columns-lean.json](columns-lean.json) covers $1/9\le u=m/d<1/3$ with **29 rows and 332 caps**. The closed numerical cover ends at $1/3$. The factor exclusions in the last row use $u<1/3$, as in the [paper proof](../proximity/proof.md). The same proof applies to the new rows, including the weighted head estimate, radial penalties, and scalar contradiction (7).

[rows.csv](rows.csv) gives each interval, cap count, active auxiliary count, degree load, certified scalar margin, and Cayley cell count. The raw first-order estimate across all 332 caps is **519,635 cells**. Fourier certificates cover 71 caps, including 26 exterior, 24 unit, and 21 strictly inward circles. A triangle bound covers 11 caps. The other 250 caps use the angular route and contribute **45,559 exact hybrid Cayley cells**. [margin-comparison.csv](margin-comparison.csv) gives the frozen and re-optimized certified margins on all 65 original intervals, with the sampled optimization objective in a separate column.

| Quantity | Frozen | Candidate |
|---|---:|---:|
| Rows | 65 | 29 |
| Caps | 4,160 | 332 |
| Caps per row | 64 | 6–15 |
| Auxiliary occurrences across the rows | 1,650 | 744 |
| Sum of degrees across those occurrences | 15,859 | 6,978 |
| Smallest certified scalar margin | (7.24735\times10^{-7}) | (2.33246\times10^{-5}) |
| Cayley cells if every cap uses the existing first-order test | about 3 million | about 520,000 |

The Fourier route needs a new cap verifier in Lean. [certify.py](certify.py) verifies the witness inequalities with Arb and integer polynomial arithmetic. The Cayley counts describe the existing cell predicate and the stated numerical partition. Lean running time for the Fourier route remains unmeasured.

## Margin and row widths

The optimization maximizes a common lower bound for (7) at the sampled (u) values and both choices (s=u,1-u). The variables are the auxiliary weights, harmonic coefficients, cap heights, inward intercept, inward slope, and depth price. Angle and harmonic-square constraints enter as cutting planes in a linear program. Each harmonic square has its own epigraph, with its cost evaluated separately at each (u). Fixed harmonics reduce this to an LP in the remaining variables. Circle maximum searches, weight rounding, and constraint generation are numerical proposal steps. Arb verifies the resulting rational data over the full intervals.

The 65 same-pool comparison rows raise the smallest certified margin from (7.24735\times10^{-7}) to (1.26613\times10^{-4}). The certified lower bound improves on 63 intervals and the sampled objective exceeds the recorded frozen lower bound on all 65. The two remaining intervals are ( [1/4,503/2000]) and ([549/2000,69/250]). The reported numbers are certified lower bounds and sampled optima for the specified search profiles. They do not establish the continuous optimum.

Integer lattice pricing on the active circle constraints contributed 32 candidate factors, of which 18 appear in the final cover. For ([509/2000,10/39]), the same-pool fit certifies a margin of (3.54239\times10^{-4}). The enlarged pool raises the certified margin to (1.46817\times10^{-3}) with three new factors active. This experiment keeps the same radii, rounding allowances, spectral parameters and truncation of the harmonic list.

The first final row spans ([1/9,27/200]), the union of three frozen intervals. The final row spans ([81/250,1/3]), the union of two. Most of the tighter intervals occur around (u=0.22)–(0.29). The endpoints in the table give a certified 29-row cover. The search did not establish the smallest possible row count.

The optimal margin for the fixed final-row spectral parameters and an eligible pool containing its auxiliaries is bounded below by a positive constant as (u\uparrow1/3). Indeed, one rational row works on the whole interval ([81/250,1/3]) for the numerical checks. The same-pool comparison on ([329/1000,1/3]) certifies a margin of (0.00403326). A uniform upper bound for the fixed parameters follows by testing (6) and the outside cap on two uniform angle distributions of masses (u) and (1-u), at depths (w=C(1-u)/u) and outside height (C). Their weighted mean log radius is zero. Jensen's formula bounds the combined auxiliary log average below by zero after factoring out each polynomial's initial power of (z). Harmonic averages vanish. This bounds the scalar slack from above by the remaining continuous scalar terms. The achievable margin for this fixed profile is therefore of order one near the endpoint. The strict degree exclusion is available arbitrarily close to (1/3) and drops out at equality, where (z^3+z^2-1) attains Boyd's bound.

## Removing radii

Let (M(y)=\sup_{|z|=e^{-y}}V(z)), where (V) is the potential in the paper. If (y_0<y_1) and (M(y_i)\le c_i), then

[
M(y)\le \frac{y_1-y}{y_1-y_0}c_0+
          \frac{y-y_0}{y_1-y_0}c_1
\qquad(y_0\le y\le y_1).
]

The affine function of (-\log|z|) on the right is harmonic on the annulus. Subtract it from the subharmonic function (V) and apply the maximum principle. Intermediate radii may be dropped whenever the chord from the two retained caps satisfies the inward inequality across the joined strip for every (u) of the row. This is the condition checked in Arb. The unit cap and the exterior cap still give the outer interpolation, and the innermost retained cap still supplies the disc and tail bound.

For ([1/9,59/500]), four caps at powered depths (-CU,0,0.47,2.4) suffice. A 17-polynomial fit with weights on the (10^{-6}) grid has a certified scalar margin of (0.00425482) and 597 exact first-order cells. A fit on the (10^{-4}) grid for the same depths and pool restriction has a certified margin of (0.00424157) and 593 cells. These fits use a degree ceiling of 12 and a degree-weighted L1 penalty. On the same four radii the unpenalized degree-24 search uses 27 factors and degree sum 305, compared with 17 factors and degree sum 128 for the sparse fit. Its certified margin is (0.00791951) and the direct cell estimate is 13,104. A smaller common coefficient denominator can reduce the size of weighted products in a corresponding checker. The logarithm evaluation itself uses the polynomial norm enclosure.

## Whole-circle certificates

For a nonzero root $\zeta$ of an auxiliary polynomial and a circle of radius $r$, set $q=\min(r/|\zeta|,|\zeta|/r)$ and $a=\overline{\zeta}/|\zeta|$. Its log factor is

$$
\log|re^{i\phi}-\zeta|=\log\max(r,|\zeta|)+\log|1-qa e^{i\phi}|.
$$

For $0<s\le q\le1$ and $|w|=1$, the identity $|1-qw|^2=q(q+q^{-1}-2\Re w)$ gives $|1-qw|\le\sqrt{q/s}|1-sw|$. Each witness specifies a rational cutoff and takes $s$ to be the smaller of $q$ and this cutoff. After adding $\tfrac12\log(q/s)$, truncate the logarithm series at degree $n$, with a uniform tail bound $s^{n+1}/((n+1)(1-s))$. Sum the resulting majorants and the harmonics. Conjugate roots make the Fourier coefficients real. Arb encloses the constant $A_0$ and all cosine coefficients $A_j$.

For the listed rational polynomial $P(z)=\sum_j p_jz^j$, let $d_j=\sum_i p_ip_{i+j}$. The inequality

$$
\mathrm{cap}-A_0-d_0-\sum_{j=1}^n|A_j+2d_j|>0
$$

implies the cap everywhere on the circle, since $|P(e^{i\phi})|^2=d_0+2\sum_j d_j\cos(j\phi)\ge0$. The checker computes the autocorrelation by integer polynomial multiplication. Approximate spectral factorization supplies the proposal for $P$. The stored degrees range from 380 to 4,100, totaling 97,900. All 332 cap values also pass the original Arb angular checker in 16,588 closed arcs.

## Reproduce

Run from Desktop/coding with Python, python-flint 0.9.0, and NumPy. The optimization scripts also use SciPy.

```powershell
python -B output/boyd-wedge/below-nine/lean-cert/certify.py --relative-floor .65 --counts hybrid --jobs 6 --estimates output/boyd-wedge/below-nine/lean-cert/cayley-estimates.json --report output/boyd-wedge/below-nine/lean-cert/rows.csv
```

The proof checks use rational data and 160-bit Arb intervals. The `hybrid` count uses the 71 Fourier certificates and 11 triangle bounds, then reruns the fixed-point test on the 250 angular caps. The separate direct-only estimate runs the same dyadic decision structure in floating-point arithmetic and agrees with the exact count on the checked samples. Use `--counts first-order` to count every cap in fixed-point arithmetic. The [verification log](verification.log) records the full run.

[compare.py](compare.py) reproduces the per-original-row comparison. [assemble.py](assemble.py) fits and thins the cover with [priced-pool.json](priced-pool.json). [whole_caps.py](whole_caps.py) generates the whole-circle witnesses for expensive caps.
