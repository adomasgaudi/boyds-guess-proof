# Independent certificate referee report for Boyd’s house bound

The frozen certificates give a strict contradiction for every $1/9\le m/d<1/3$ under $R^d\le e^{421807/10^6}$. I independently verified the circle caps, radial interpolation, weighted head and two scalar endpoints. A degree-ten factor used in three rows requires the algebraic-unit exclusion. Its constant term is 2, so the exclusion holds uniformly in the degree. The four-test list in the brief omits this case.

I audited [the submitted proof](../proof.md) against [columns.json](../columns.json), SHA-256 `173feb6dea5cd3d4d001a1f48ad2c8f6990c8c3e4bc4452fc0ef3b76294e551d`. The independent scripts use Python 3.12, python-flint 0.9.0, and SymPy 1.14.0 for integer factorization. They import no author verifier or fitter.

## Closed intervals and caps

- **Coverage.** All 64 joins are exact rational abutments. The 65 closed rows cover $[1/9,1/3]$. The numerical tests include $1/3$. The algebraic exclusion special to the final row uses the actual domain $u<1/3$.
- **Circle bounds.** I verified all 4,160 frozen caps on 733,097 closed arcs. For $F,B$, I enclosed each angle in Arb and evaluated the harmonic part as a sum of $\gamma_j r^j\cos(j\phi)$. Each logarithm used an upper enclosure of the distance to each independently validated root. For smaller circles, I used angular midpoints and a second derivative bound $r|\zeta|/\operatorname{dist}^2$ for each $\log|re^{i\phi}-\zeta|$. I bounded any arc that could contain a logarithmic singularity by the upper distance on that arc. The real coefficients give reflection symmetry across the real axis. The smallest certified cap slack in this subdivision exceeds $4.28\times10^{-10}$. [Circle and factor output](circles-factors.log)
- **Inward interpolation.** On each successive pair of powered depths $y=uw$, the affine interpolant caps $V$ by the subharmonic maximum principle on the annulus. On closed boxes in $(u,y)$, I bounded that interpolant above at the shallower depth. I bounded both decreasing diagonal terms in $f_i$ below at the deepest possible $w$, and the increasing proximity term below at the shallowest $w,y$. The first slab uses a positive finite upper bound on $w$, which bounds the diverging logarithm below as $y\downarrow0$. The deepest circle caps the disc. I checked the value at its depth and the positive slope of $A(u)+bw+2\kappa\Gamma(w_*)(uw-\log 2)$ beyond it. In total, 1,019,660 closed interpolation boxes passed, covering each frozen depth and every intervening depth.
- **Head and scalar tests.** The extra head weight divided by $x^3$ decreases because its nonnegative bracket decreases and the remaining factor is $1/x^2$. The prefix sums can therefore be weighted by successive nonnegative differences. For $x<1/2$, 21,203 closed Arb cells verify the resulting multiplier bound, including the limits at 0 and $1/2$. For $x>1/2$, the added weight on $1-x$ makes the Young denominator at least $x^3 e^{-a(1-x)}/q$. At $x=1/2$, the multiplier is at most $1/8<q$. The log-derivative comparison uses $W\le1$ on the prefix and $\operatorname{sinhc}'(z)\ge z/3$. Both scalar endpoints $s=u,1-u$ passed on closed subdivisions of every row with a lower bound greater than $7.24\times10^{-7}$. The tangent slope and the coefficient of $\log M(P)$ were strictly positive on the same cells. The rational and Arb comparisons also check the sign assumptions on the Fejér weight and $e^C>\theta^{3/2}$. [Scalar, head and radial output](interval-verification.log)

The angle and parameter intervals are unions of outward balls enclosing exact rational endpoints, with $\pi$ itself enclosed in Arb. Scalar tests compare the whole computed gap ball with zero or the stated positive target. The lower radial costs and upper caps are combined before taking a lower endpoint of the gap. A log term is bounded above on an arc even when a root lies in the enclosing rectangle.

## Uniform auxiliary exclusions

I factored each auxiliary over $\mathbb Z$, checked factor irreducibility and multiplicities, and reconstructed the input exactly. For each distinct irreducible factor, I used Arb root centers and independently validated a radius-$2^{-65}$ disc about each center. A Taylor coefficient bound and Rouché’s theorem give one root per disc. The discs are disjoint and their number equals the degree. I tested all 1,650 factor occurrences with positive weight, using the exact upper endpoint for each row. The 114 distinct auxiliaries in the submitted data are themselves irreducible.

Let $K=\mathbb Q(a)$, $E=\mathbb Q(\eta a^m)$ and $\eta=\operatorname{sgn}(Z)$. Over $E$, $a$ solves $X^m-\eta(\eta a^m)=0$, so $[K:E]\le m$. Every embedding of $E$ into $\mathbb C$ extends to exactly $[K:E]$ embeddings of $K$, by separability. Thus every conjugate of $\beta=\eta a^m$ occurs with that same multiplicity among the $\beta_i$, and

$$
[K:E]\bigl(\operatorname{Tr}_{E/\mathbb Q}\beta-
                 \operatorname{Tr}_{E/\mathbb Q}\beta^{-1}\bigr)
=\eta(s_m-s_{-m})=m|Z|.
$$

Equal direct and reciprocal traces therefore exclude the factor. A conjugate beyond $e^{CU}$ exceeds the trial powered house. A conjugate on the unit circle would make an original conjugate lie on that circle. In an ordinary closed row, $[E:\mathbb Q]\ge d/m\ge1/U$, so the degree test is strict at $\deg f<1/U$. When $1/U$ is integral, equality needs another reason. The final row uses $d/m>3$, which excludes degree 3 as well. If an auxiliary never vanishes, its product on all the $\beta_i$ is the nonzero integer $\operatorname{Norm}_{K/\mathbb Q}Q(\beta)$. Its log average is therefore nonnegative.

| Factor check | Result |
|---|---|
| Final $z^3-z^2+1$ | Irreducible by the rational root test. Its direct and reciprocal traces are $1$ and $0$. Its house is approximately $1.150963925258$, below $e^{C/3}\approx1.150966855813$. It clears on the degree test $d/m>3$ alone. |
| Degrees 4–6 at $U\ge1/6$ | There are ten distinct factors. Eight clear by a root above the trial radius at their largest applicable $U$. The other two are cyclotomic and have equal traces. The output lists all ten and their outward house bounds. |
| Factor outside the four listed tests | $z^{10}-3z^9+6z^8-9z^7+11z^6-11z^5+10z^4-8z^3+6z^2-4z+2$, used in rows 60–62. All roots are off the unit circle and have modulus less than $1.137859$, below the trial radius even for the first of those rows. The direct and reciprocal traces are $3$ and $2$. Its degree is too high for the degree exclusion. Its norm is 2, so it cannot be the minimal polynomial of the unit $\eta a^m$. |

[Exact factor and root audit](circles-factors.log)

## Row 31 and sensitivity

The author’s reported minimum enclosure is $7.2473538724576541\ldots\times10^{-7}$, on $[99/400,249/1000]$. The original command reproduced it. An independent 320-bit computation using a different partition certified lower bounds $2.36978\times10^{-6}$ and $0.0675003$ for the two scalar functions on that row. First-order Arb series then proved that both functions increase on the full row. There are no switches in $W(ju)$ there because $28U<7<29l$. Their minima are at $u=99/400$. The smaller one, at $s=u$, is enclosed by

$$
[1.55891505439577014269,\ 1.55891505439577014270]\times10^{-5}.
$$

I varied all fitted data in row 31 simultaneously in an interval centered on each frozen value. The perturbation units were $10^{-8}$ for the integer-coded harmonic coefficients and log weights, $10^{-10}$ for cap ordinates, $10^{-12}$ for the affine coefficients and $10^{-6}$ for $q$. For the exact design choices $h,\sigma,t_0$ I used a radius $2^{-53}$. The interval endpoints, circle depths, $C$, and integer $L$ define the domains and stayed fixed. The perturbed row passed the head and inward tests, and all 64 perturbed circles passed on 9,965 closed arcs. The lower bound for its true scalar minimum is $1.46690\times10^{-5}$, rounded down. [320-bit inequalities](critical-scalar.log), [minimum and derivative checks](critical-minimum.log), [perturbed circles](critical-circles.log)

## Reproduction and root-level tests

| Author command | Result |
|---|---|
| `python -B output/boyd-wedge/trace.py frontier-1 frontier-2 frontier-3 frontier-4` | Exit 0. Four pairs of cap bounds and six inherited exceptional-polynomial checks. [Output](author-1.log) |
| `python -B output/boyd-wedge/arithmetic.py` | Exit 0. Four scalar checks and the Bernstein and plastic-constant checks. [Output](author-2.log) |
| `python -B output/boyd-wedge/below-nine/proximity/certify.py --end 1/3 --jobs 8` | Exit 0. 65 rows, 205,964 closed angular arcs, and the reported scalar margin. [Output](author-3.log) |
| `python -B output/boyd-wedge/below-nine/proximity/witness.py` | Exit 0. Reproduced the tail and exact-head diagnostics, and the equality house. [Output](author-4.log) |

I generated 600 distinct sparse irreducible nonreciprocal units using exact factorization and a fixed seed. Their slopes were $25/8$ through $47/8$. All 600 had certified $R^d>e^C$. The smallest was $1.9635530389888246\ldots$, for $z^{21}+z^{16}+1$. I also tested both input signs in stretches 1 through 8 of the Boyd cubic, its reciprocal orientation, and $z^5-z^4+z^2-z+1$. The quintic and its stretches have $d/m=5/2$, $R^d\approx1.791906429308$, and $M\approx1.349716104670$.

For the kernel and coefficient tests I used a trial exponent enclosing each specimen’s actual log house from above. For Boyd equality I used $C_B=\tfrac32\log\theta$ as an Arb expression. This puts the sample roots in the assumed trial disc for the diagnostics. At the proof’s fixed $C$, the 600 strict specimens violate that disc hypothesis. At fixed $C$ I tested the inward cap on 7,855 actual roots and the outer interpolant on 1,360 actual roots within the certified annulus, and checked the tangent and square relaxation for each specimen with a row. The scalar inequalities at fixed $C$ were checked independently on their entire domains.

The sample diagnostics cover the resultant and Fejér identities, positive kernels, diagonal and cross bounds, pointwise proximity, tail estimates where applicable, the exact jet against the quotient, coefficient penalties, prefix contraction, energy conversion and mode reservation. There were 421 specimens with nonzero head. Inequality gaps near exact equality were checked to absolute tolerance $10^{-32}$. Strict trial-house and certificate tests used strict outward comparisons. The Boyd examples give $R^d=\theta^{3/2}$, resultant of absolute value 1, zero lower head and equality in the unrelaxed coefficient comparison. In each, $z^3-z^2+1$ vanishes exactly on every powered, signed root, as checked by polynomial division. This shows why that factor’s open degree exclusion is essential. [Stress output and full list of specimens](stress.log)

The independent commands below run from the referee directory with the submitted files in their original positions.

```text
python -B intervals.py --goal 0.000000724
python -B circles_factors.py --jobs 8
python -B intervals.py --bits 320 --row 31 --goal 0.000000724
python -B intervals.py --bits 320 --row 31 --goal 0.000000724 --perturb
python -B critical.py
python -B circles_factors.py --circles-only --row 31 --bits 320 --perturb
python -B stress.py --count 600
```

[Interval verifier](intervals.py), [circle and factor verifier](circles_factors.py), [critical-row minimizer](critical.py), [stress script](stress.py)

## Findings and verdict

- **Fatal** — None found.
- **Needs fix** — The four-test specification must explicitly allow the algebraic-unit exclusion for the degree-ten factor in rows 60–62. The submitted proof already requires a monic minimal unit factor, and its checker tests that condition. The certificate and theorem require no data change.
- **Editorial** — List the algebraic-unit test among the implemented exclusions in the reproduction section. Call $7.24735\ldots\times10^{-7}$ the smallest reported interval lower bound to distinguish it from the scalar function’s minimum.
- **Confirmed** — The caps, interpolation, head inequality, scalar contradiction and all 114 auxiliary exclusions hold uniformly in the degree. Combined with the inherited range through $1/9$ and the Smyth branch at and above $m/d=1/3$, the checks support the claimed complete bound and the strict trial bound for $d>3m$.

**Verdict — Confirmed.**
