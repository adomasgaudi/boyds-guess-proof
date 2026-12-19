# Adversarial referee report on Boyd’s inequality for nonreciprocal units

I reviewed the proximity proof, the inherited arguments it uses, the frozen certificate, and the specified witnesses independently. I found no fatal mathematical defect. One control character in equation (2) needs repair. The tests below include examples that violate the displayed energy budget when the resultant hypothesis is dropped, and finite witness lifts for which the claimed large jet cannot exist at the chosen radii. [Proof](../proof.md)

## Confirmed · pointwise proximity

I checked the sharp family

\[
A(z)=\frac{c+z^m}{1+c z^m},\qquad H(z)=\frac{c-z^m}{1-c z^m},
\qquad c=r^m.
\]

Take as the roots the zeros of \(A\) and the reflected inverses of the zeros of \(H\). They are conjugation symmetric, have product of absolute values one, and lie strictly off the unit circle. The first \(m\) Schur parameters are \(c,0,\ldots,0\), and both products reach degree zero after the \(m\)-th step. At every zero of \(A\), \(z^m=-c\) gives \(|H(z)|=2c/(1+c^2)=\operatorname{sech}(m\log r)\) exactly. I evaluated all 845 inside roots for \(m\) up to 127 and \(r\) from \(10^{-20}\) to \(1-10^{-12}\). The worst relative discrepancy was about \(6.4\times10^{-79}\) at 80-digit precision.

The 600 random uniform lifts also cover \(m=k\) and \(m=d-k\) separately. Their smallest gaps for \(-\log|H(b)|-\log\cosh(uw)\) were \(5.19\times10^{-23}\) at \(m=k\) and \(2.98\times10^{-14}\) at \(m=d-k\). I then isolated 1,040 inside roots of pairs constructed with random rational inverse Schur steps. The smallest double-precision gap was about \(-5.75\times10^{-24}\). An 85-digit rerun recovered equality to working precision, with both logs equal to \(5.0000005000000375\times10^{-15}\). The limiting pair has its second Schur parameter zero. [Root and kernel tests](probe.py)

The disc contraction follows from the real-endpoint distance formula after a rotation. Euclidean scaling maps the disc to a disc, and the maximum pseudohyperbolic separation is attained at the real endpoints because the pseudohyperbolic center lies on the real axis. At \(m=k\) or \(m=d-k\), the final residual function on the degree-zero side is unimodular. The argument allows the closed initial disc and stops before attempting a Schur step with that residual function. [Proximity proof](../proof.md)

## Confirmed · cross-pair comparison

I scanned 8,299,644 nonsingular tuples with \(d\) between 2 and 100,000, \(w\) up to \(10^5\), and angles from 0 to \(\pi\). The grids approach \(w=C\) from both sides, approach \(\xi=C\), and include very small positive depths, heights and angle differences. With the new certificate's \(L=7,h=0.57\), the minimum relative gaps within one part per million below and above \(C\) were 0.02668 and \(1.252\times10^{-8}\). The tightest relative margin overall occurred at \(d=100000,\ w\approx2.15443469,\ \xi=C,\ \phi=0\). At 75 digits the left side was \(0.839670465200157961\), the right side was \(0.839670465178512822\), and the gap was \(2.16451\times10^{-11}\). [Pair scan](probe.py)

For \(w\le C\), increasing the numerator depth from \(w+\xi\) to \(w+4C-\xi\) proves \(G_\rho\ge g_a(b)\) directly. Fejér positivity permits \(\Gamma=1\) there. For \(w>C\), writing \(p_\phi(z)=(zp_\phi(z))/z\) bounds the earlier integral from above and the later one from below using their common endpoint. The ratio of log integrals decreases in \(2\xi/(w+\xi)\). For the Fejér term the derivative of \(X\log((w+\xi)/(w-\xi))\) is positive because \(X>\xi\) and the increasing log derivative gives \(\log((w+\xi)/(w-\xi))\le\xi\,\partial_\xi\log((w+\xi)/(w-\xi))\). This makes \(\xi=C\) the adverse endpoint for both contributions. As \(w\downarrow C\), the denominator of the added multiplier diverges while its numerator stays bounded. Exact reciprocal collisions give singular logs and are excluded by the arithmetic hypotheses. [Proximity proof](../proof.md)

## Confirmed · finite energy budget

The ordered-pair evaluation and a direct damped power-sum evaluation agreed within \(3.74\times10^{-14}\) on the configurations tested both ways. Among 700 closed-radius configurations, 170 had nonnegative normalized log resultant, including 67 with \(1/9\le u<1/3\). Every one of the 170 satisfied (3). The smallest gap was 0.14050025, with weighted energy 0.28468644, right side of (2) 0.28505003, and right side of (3) 0.42518670. Over the full set the smallest raw (3) gap was \(-15.45305\) at normalized log resultant \(-26.46190\). The pair sum with the actual resultant and actual cross potentials inserted obeyed the kernel bound on all 700 inputs. This tests where the arithmetic premise enters the argument. [Energy tests](probe.py)

I apportioned each witness's atomic support into conjugate pairs and placed them on branches of the trial power map. One conjugate pair carries each unresolved deep mass with its depth adjusted to conserve the unit product. These empirical lifts discretize the atomic cores and omit the small Haar blend and Fourier correction of the continuous witnesses. They have actual first mismatch \(m=1\). Using the requested trial \(m\) instead gives the following diagnostics. The upper bound on the deep Green potential sets every outside angle equal to the deep root's angle.

| Witness | \((d,m_{\mathrm{trial}})\) | Energy | RHS (2) | RHS (3) | \(d^{-1}\log|\mathrm{Res}|\) | Deep Green upper bound | Required deep Green |
|---|---:|---:|---:|---:|---:|---:|---:|
| Head | \((900,200)\) | 7.58504 | −3.64998 | −3.25762 | −11.23501 | 7.46227 | 16.85366 |
| Consolidated | \((1000,192)\) | 10.92122 | −3.03333 | −2.64585 | −13.95455 | 7.53109 | 16.65371 |
| Cross | \((2000,407)\) | 8.54618 | −3.61160 | −3.04068 | −12.15778 | 5.58046 | 48.34188 |

The radius lists alone rule out the trial jets for these finite lifts. At the actual \(m=1\), the pointwise gaps are nonnegative and the right sides of (3) are approximately −2.99868, −2.42369 and −2.75215. The negative normalized resultants explain the residual budget failures. The separate proximity witness verifier also reproduced the projected surplus \(0.00116511\), the exact-head deficit \(0.00994878\), and the deep pointwise deficit of 498.99050 log units. [Head witness](../../head/witness.json), [consolidated witness](../../consolidated/witness.json), [cross witness](../../cross/witness.json), [proximity witness check](../witness.py)

## Confirmed · scalar certificate and endpoint cases

I reran the inherited trace and arithmetic commands, the seven and consolidated verifiers, and the full proximity verifier in python-flint 0.9.0. All 65 proximity rows and 4,160 circle caps passed. The interval check covers through \(u=1/3\) with the final row's auxiliary exclusions applied on \(u<1/3\). The coefficient of \(x\) is positive before substituting \(x=C(1-s)\). The resulting expression is affine in \(s\), so the two endpoint tests cover all admissible counts. An independent evaluation of (7) at 33,410 grid points had smallest gap \(1.5589151\times10^{-5}\), in the row \([99/400,249/1000]\) at \(u=s=99/400\), with sides 1.11004131 and 1.11002572. The outward-rounded verifier supplies the continuum result. [Frozen certificate](../columns.json), [verification log](../verification.log), [independent scalar evaluation](search.py)

- **Closed house radius.** The scaled quotient cancels any factor at \(|a_i|=\rho\) to a constant. The direct-resultant expansion still has \(|a_i\bar a_j/\rho^4|\le\rho^{-2}<1\), the Fejér arguments stay inside the disc, and the radial interpolants include \(\xi=C\). The auxiliary house exclusions use strict comparison with the outer cap radius. [Nine-slope proof](../../../proof.md), [Fejér proof](../../seven/proof.md)
- **Degree-three endpoint.** The tower law gives \(e\ge d/m>3\) on the actual final-row domain. For \(z^3+z^2-1\), \(Z=-1\) and the signed powered roots are roots of the final-row factor \(z^3-z^2+1\). The example shows exactly where the auxiliary exclusion would fail if extended to \(u=1/3\). At and beyond that endpoint, \(k\ge m\ge d/3\) gives \(R^{d-k}\ge M(P)\ge\theta\), which proves the weak Boyd bound. [Smyth’s survey, equation (15)](https://www.research.ed.ac.uk/files/1874954/Smyth240707.pdf#page=8)
- **Zero trace and the two signs.** The inherited nine-slope proof chooses either \(\eta=\pm1\) at \(s_m=0\). The new proof uses \(\eta=\mathrm{sgn}(Z)\), which is defined because \(Z\ne0\). The irreducible example \(z^4+z-1\) has \(m=1, s_1=0, s_{-1}=1, Z=-1\), so the new sign is \(-1\) while the trace term vanishes. The Parseval and Carlson penalties apply to the absolute coefficient before the sign is introduced. I checked the odd and even penalties against Carlson’s lemma. [Carlson lemma](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/landautype-theorems-for-certain-bounded-bianalytic-functions-and-biharmonic-mappings/6C14B8D2B0289B1B2D5B058193A2ACEB)

## Confirmed · search for an actual polynomial counterexample

The certified thresholds are \(\theta^{3/2}=1.52470257992985177\ldots\) and \(e^C=1.52471422643870968\ldots\). I recomputed all 363 CSV rows from the integer coefficients and isolated their roots. Every first mismatch agreed with the CSV. The closest case with \(d>3m\) was \(z^6-z^5+z^3-z^2+1\), with \((d,m)=(6,1)\) and \(R^d=1.71184633913514\ldots\). Its (7) sides using its actual \(s\) are 1.07283123 and 1.06307673. Its outside height already exceeds \(C\) by 0.11576552, and an auxiliary factor vanishes at a signed powered root, as is possible outside the trial radius. [Search inputs and evaluator](search.py)

The Boyd cubic and its fourth stretch gave weighted energy 0.28502206 and RHS (3) 0.42516631. Their common \(R^d=\theta^{3/2}\) occurs with \(d=3m\). The specified quintic and its fourth stretch gave \((d,m)=(5,2)\) and \((20,8)\) and common \(R^d=1.79190642930792\ldots\). Both fall under the Smyth branch. The power-series head and the coefficient identity agreed to within \(5\times10^{-16}\) in these four evaluations. For the strict-slope cases the script evaluates (4), (6), and (7) when their expressions are numerically defined, and prints the trial-radius excess alongside them.

I also factored and checked 66,876 generated polynomials, comprising 796 stretches of the named and low-house CSV cases, 22,368 perturbations, and 43,712 sparse forms. The perturbations include single coefficient changes and adjacent or reflected pairs of changes by \(\pm1\). This produced 62,160 distinct irreducible nonreciprocal unit factors, of which 47,641 had \(d>3m\). All 137 factors below the trial cutoff had \(d=3m\). None of the strict-slope factors even reached the wider cutoff 1.52475. The smallest strict-slope house power in the perturbation group was \(2.04611735772683\ldots\), for \(z^{70}+z^{10}-1\) with \(m=10\). Its sides of (7) were 1.06211069 and 1.04785352. Its trial radius already fails, and its outside cap has a deficit of 0.12517780. Stretches preserve the house power and multiply the first mismatch by the stretch order for the full polynomial. Factoring each input also checked whether an individual factor could escape that pattern. [Certified finite search](search.py)

## Needs fix

- Replace the literal U+000C form feed followed by `rac1d` at the first pair sum in equation (2) with `\frac1d`. The current file can render the coefficient incorrectly. The normalization is \(1/d\) by the cited direct-resultant identity and the two ordered cross orientations used in (3). [Malformed display](../proof.md), [source identity](../../seven/proof.md)

## Editorial

- State the nine-slope theorem with \(d\ge9m\) and give \(d\ge9k\) as a corollary. Its proof already assumes only \(u=m/d\le1/9\). The current statement names the narrower hypothesis used in its title. [Nine-slope statement](../../../proof.md)
- Use \(1.5247142264\ldots\) for \(e^{421807/10^6}\). The value \(1.52475\ldots\) in the assignment is above the certified cutoff.

## Reproduction

Run from Desktop/coding. The first script uses NumPy, mpmath and python-flint. The second uses NumPy and python-flint. The polynomial search is finite and targets the specified families and nearby sparse forms.

```powershell
python -B output/boyd-wedge/below-nine/proximity/referee-adversary/probe.py
python -B output/boyd-wedge/below-nine/proximity/referee-adversary/search.py
python -B output/boyd-wedge/trace.py frontier-1 frontier-2 frontier-3 frontier-4
python -B output/boyd-wedge/arithmetic.py
python -B output/boyd-wedge/below-nine/seven/verify.py
python -B output/boyd-wedge/below-nine/consolidated/verify.py
python -B output/boyd-wedge/below-nine/proximity/certify.py --end 1/3 --jobs 6
python -B output/boyd-wedge/below-nine/proximity/witness.py
```

**Verdict.** No fatal finding. The proof survives the adversarial checks. Repair the display of equation (2) before circulation.
