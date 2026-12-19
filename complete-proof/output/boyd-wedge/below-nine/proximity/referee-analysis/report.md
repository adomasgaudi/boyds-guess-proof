# Mathematical referee report on the Boyd proximity proof

I checked the finite-degree argument for monic irreducible nonreciprocal integer polynomials with unit constant term. The strict certificate applies for \(0<m/d<1/3\), and Smyth's theorem treats \(m/d\ge1/3\). The apparent endpoint contradiction has a concrete explanation. The final row assigns positive weight to an auxiliary polynomial that vanishes on all the signed powered roots of Boyd's equality family.

| Classification | Findings |
|---|---|
| Fatal | None found. |
| Needs fix | No mathematical premise or certificate change identified. |
| Editorial | Include boundary-valued Schur remainders explicitly, label (2) as the nonnegative-resultant consequence of an exact identity, and give the parent proof's actual range \(d\ge9m\) in its theorem statement. |
| Confirmed | The shared-jet estimate, both cross-kernel comparisons, ordered-pair accounting, weighted coefficient bound, radial caps and affine reduction, arithmetic exclusions, and the Smyth endpoint. |

## Mismatch and the shared Schur jet

Let \(\epsilon=P(0)\) and \(P^*(z)=z^dP(1/z)\). Irreducibility and nonreciprocity imply that \(P\) and \(P^*\) have disjoint roots. In particular a unit-circle root would have its inverse among its conjugates. The quotient \(f=\epsilon P/P^*\) is \(1+Zz^m+O(z^{m+1})\), since its formal logarithm is \(\sum_{n\ge1}(s_n-s_{-n})z^n/n\). The integer coefficients and constant term \(1\) of the denominator give \(Z\in\mathbb Z\setminus\{0\}\). The polynomial \(\epsilon P-P^*\) has lowest term \(m\) and highest term \(d-m\) by reversal. On the unit circle \(f\) has modulus one and winding number \(2k-d\). A continuous argument lift on a half-open turn supplies at least \(|2k-d|\) different solutions to \(f=1\). Hence \(d-2m\ge |2k-d|\), giving \(m\le\min(k,d-k)\).

The zeros and poles of \(A/H\) match those of \(f\), including the exterior poles and zeros supplied by the Blaschke denominators. Their constants at zero agree, by the unit product and the normalization \(A(0)=H(0)=e^{-x}\). Thus \(A/H=f\) and \(A-H=O(z^m)\). If \(F,B\) have common constant \(\gamma\), subtracting their Schur transforms gives

\[
 S(F)-S(B)=\frac{(1-|\gamma|^2)(F-B)}
 {z(1-\bar\gamma F)(1-\bar\gamma B)} .
\]

Postcomposition with the disc automorphism moving \(\gamma\) to \(0\) preserves the degree of a finite Blaschke product. Division by \(z\) removes one zero and lowers the degree by one. At steps \(j=0,\ldots,m-1\) the degrees are at least \(m-j>0\), so the constant parameters have modulus strictly less than one. The displayed difference reduces the order of agreement by one per step and proves equality of the first \(m\) parameters. At step \(m\) a remainder can be a unimodular constant. The following diameter argument starts with the closed unit disc to include this case.

At a fixed \(b= re^{i\beta}\), \(0<r<1\), invert each common step by \(\zeta\mapsto\phi_\gamma(b\zeta)\), where \(\phi_\gamma(v)=(\gamma+v)/(1+\bar\gamma v)\). Let \(\delta(z,w)=|(z-w)/(1-\bar w z)|\). A rotation of the input by \(e^{-i\alpha}\) makes the center of the input disc real. The output rotation \(e^{-i(\alpha+\beta)}\) then turns the multiplier into \(r\). Both rotations preserve \(\delta\). For real center \(a\in[0,1)\) and radius \(t<1\), the real endpoints are \((a\pm t)/(1\pm at)\). After scaling, the image is again a Euclidean disc wholly within the unit disc. Its two real endpoints determine its pseudohyperbolic center and radius by taking the midpoint and half separation in the real coordinate \(\operatorname{artanh}\); the resulting pseudohyperbolic disc has the same Euclidean center and radius. Moving its center to zero shows the endpoints realize its full pseudohyperbolic diameter. A centered disc of radius \(q\) has diameter \(2q/(1+q^2)\), attained at opposite ends of a diameter.

The image endpoints' distance is

\[
 \frac{2rt(1-a^2)}{1+r^2t^2-a^2(t^2+r^2)}
 \le \frac{2rt}{1+r^2t^2},
\]

where the difference after cross multiplication has sign \(a^2(1-r^2)(1-t^2)\ge0\). Since \(2q/(1+q^2)\) increases on \([0,1]\), the image radius is at most \(rt\). The first multiplication of the closed unit disc gives a disc of radius \(r\) directly. Each \(\phi_\gamma\) is an isometry, so after \(m\) steps the outputs lie in a disc of radius at most \(r^m\). At \(A(b)=0\), their distance is \(|H(b)|\), bounded by the diameter \(\operatorname{sech}(uw)\). The potential inequality (1) follows. The disjointness of \(P\) and \(P^*\) also ensures \(H(b)\ne0\).

The seeded script tested 12,000 random common-parameter pairs, 8,124 pairs with a prescribed zero of \(A\), and 12,000 discs with arbitrary center angles and multiplier phases. The largest distance divided by the cap was \(0.999999800224\) overall and \(0.9914814134\) among the random forced-zero cases. Four separate examples reach the cap. They take \(b=r>0\), parameters \(r^m,0,\ldots,0\), and remainders \(-1,+1\). [Schur diagnostic](schur_stress.py)

## Resultant, Fejér weight, and the two cross orientations

For \(\omega=a\bar b\), the exact kernel is \(G_\rho(\omega)=\log(\rho^2|1-\omega/\rho^4|/|1-\omega|)\). The factor \(\rho^2\) comes from each ordered pair. It gives \(2C\) after summing and dividing by \(d\). There are no zero denominators. Since \(|\omega|\le\rho^2\), the squared difference \(\rho^4|1-\omega/\rho^4|^2-|1-\omega|^2\) is \((\rho^4-1)(1-|\omega|^2/\rho^4)\ge0\). Absolute convergence of the logarithm series at \(\omega/\rho^4\) permits summation, and conjugation symmetry gives \(\sum_{a,b}(a\bar b)^n=s_n^2\).

For \(N=Ld\), use \(F_N(z)=1+2\sum_{n=1}^{N-1}(1-n/N)\operatorname{Re}(z^n)\). It is nonnegative on the disc by the circle Fejér identity and harmonicity. Its ordered-pair sum divided by \(d^2\) equals \(1+2\sum_n (n/d)(1-n/(Ld))_+E_n\). Thus the right side of (2) minus the weighted energy is exactly \(d^{-1}\log|\operatorname{Res}(P,P^*)|\ge0\). This checks the \(h/2\) constant and the \(h/(2d^2)\) pair normalization.

For \(b\) inside and \(a\) outside, the reflected zero is \(1/\bar a\). Its Blaschke denominator at \(b\) is \(1-b/a\), and \(|b-1/\bar a|=|1-\bar a b|/|a|\). This gives \(g_a(b)=\log|(1-b/a)/(1-\bar a b)|+\xi/d\) and \(-\log|H(b)|=\sum_{a\ {\rm out}} g_a(b)\) without a \(1/d\) inside that sum. The identity \(|1-e^{-z+i\phi}|^2=2e^{-z}(\cosh z-\cos\phi)\) gives the two log ratios in the proof. In \(g_a(b)\) the exponential terms cancel against \(\xi/d\). In \(G_\rho\) they cancel against \(2C/d\). The common denominator uses \((w-\xi)/d\). The numerator uses \((w+\xi)/d\) for \(g_a\) and \(X/d=(w+4C-\xi)/d\) for \(G_\rho\). Hence \(G_\rho\ge g_a\) even when \(w\le C\).

For \(w>C\), all the integration arguments are positive. The function \(z p_\phi(z)\) is increasing because

\[
 z p_\phi(z)=z\coth(z/2)\frac{\cosh z-1}{\cosh z-\cos\phi}.
\]

The first factor has nonnegative derivative by \(\sinh z\ge z\). The second factor is increasing as a function of \(\cosh z\). Bound \(p_\phi(s/d)\) above on \([w-\xi,w+\xi]\) and below on \([w+\xi,w+3\xi]\) by \( (w+\xi)p_\phi((w+\xi)/d)/s\). The added integral is therefore at least \(\log(1+t_\xi)/[-\log(1-t_\xi)]\) times the first, with \(t_\xi=2\xi/(w+\xi)\). The logarithm ratio decreases in \(t_\xi\) by the decreasing ratio \((1-t_\xi)/(1+t_\xi)\) of the derivatives of the two logs. Since \(X\ge w+3\xi\) and \(t_\xi\le 2C/(w+C)\), this proves the stated direct factor.

For \(z=e^{-X/d+i\phi}\), summing the finite Fejér series gives the Poisson kernel \(p_\phi(X/d)\) minus the displayed correction. Its relative absolute magnitude is at most \((1+e^{-LX})/[Ld\sinh(X/d)]\), bounded by \((1+e^{-LX})/(LX)\). Meanwhile \(g_a(b)\le X p_\phi(X/d)\log((w+\xi)/(w-\xi))/(2d)\) by the same monotonicity. The function \(X\log((w+\xi)/(w-\xi))\) increases with \(\xi\), since the log's derivative increases, the log is bounded by \(\xi\) times its derivative, and \(X>\xi\). The factor \(1-(1+e^{-LX})/(LX)\) increases with \(X\), is positive at \(3C\) for every row, and can be evaluated at its lower bound \(X=w+3C\) when forming the uniform lower bound. Combining with \(h/(2d)\) gives the claimed Fejér addition to \(\Gamma(w)\). 

For monotonicity in \(w\), the direct log ratio increases since \(2C/(w+C)\) decreases. The Fejér numerator increases. Its denominator \((w+3C)\log((w+C)/(w-C))\) has negative derivative, since it is at most \(2C/(w-C)-2C(w+3C)/[(w+C)(w-C)]<0\) after differentiation and applying the upper bound to the log term. Both corrections tend to zero at \(C\) from above, giving the continuous patch with \(\Gamma=1\) on \((0,C]\).

The diagonal ratios are \(\sinh((2C+w)/d)/\sinh(w/d)\) inside and \(\sinh((2C-\xi)/d)/\sinh(\xi/d)\) outside. Monotonicity of \(\operatorname{sinhc}\) gives the reported log bounds, including \(\xi=C\). The finite Fejér diagonal bound is \(F_{Ld}(e^{-2X/d})/d\ge J(X)\) by the trapezoid inequality applied to the convex function \((1-y)e^{-2LXy}\). Set \(X=2C+w\) or \(X=2C-\xi\) as appropriate. The diagonal is separate from all cross pairs. For each distinct cross pair the two orientations are complex conjugates in the arguments of the real kernels, so the ordered sum contains both with identical cost. The combined cross charge is at least \(2d^{-1}\sum_{b\ {\rm in}}\Gamma(w_b)\sum_{a\ {\rm out}}g_a(b)\). Applying (1) to the inner sum yields \(2\Gamma(w)\log\cosh(uw)\) in \(f_i\). The only terms discarded are the nonnegative off-diagonal same-side terms. This proves (3) at finite \(d\).

The optional tail estimate (8) also checks out. The reflected resultant's variance bound at smoothing \(A_0/(2d)\) is \(4x/(eA_0)\). For fixed angle, \((z\,p_\phi(z))'\ge0\) bounds the ratio of the two smoothing kernels by \((w+A_0/2)/(w-A_0/2)\le3\). Poisson convolution adds the smoothing parameters. Consequently \(\int f^2\le3\int fp\), and the reflected potential comparison and (1) give \(S\ge\mu r_0\). For \(\mu>0\), Cauchy–Schwarz and monotonicity of \((S-\mu)^2/S\) on \(S\ge\mu\) give (8) with the stated constant. The case \(\mu=0\) is immediate. The scale \(\Lambda\) decreases because \(\log((w+C)/(w-C))\le2C/(w-C)\), and \(r_0\) grows linearly at infinity since \(\Lambda\to C\). The asserted decay follows.

## Weighted coefficient bound

The contractive quotient \(g=c\epsilon P(\rho z)/P^*(z/\rho)\), \(c=e^{-C}\), is a product of disc Blaschke factors up to a unit scalar, using \(a/\rho\) as the roots. Boundary factors cancel to constants. Its coefficients are real and \(b_0=c\). The logarithmic derivative is \(\rho^n(s_n-s_{-n})-2s_n\sinh(Cn/d)\) in degree \(n\), proving (5), \(x_jb_j=-[z^j]g\sum_{i<m} h_i z^i\) for \(j<m\), and the signed mismatch identity in degree \(m\).

Parseval applied to \(1\pm c z^m\) with the sign matching \(b_m\) gives the half-square penalty for all \(0<j<m\). Carlson's odd-degree bound charges \(b_j^2\) for \(j<m/2\). Its even-degree bound charges the same lower indices and \(b_{m/2}^2/(1+c)\). Interpolation with \(0\le\sigma<1\) yields precisely the three weights \(P_\sigma/2\). Each lower prefix satisfies \(\sum_{j\le n}x_j^2b_j^2\le\sum_{j\le n}h_j^2\) by Parseval contraction on the corresponding truncated input. Hence the actual coefficients automatically obey the contraction inequalities. The shifted prefix statement follows by adding the constant \(\lambda\) to that input and retaining the constant output \(\lambda c\) as well as indices \(1,\ldots,n\). [Carlson's inequalities, Lemma 3.2](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/landautype-theorems-for-certain-bounded-bianalytic-functions-and-biharmonic-mappings/6C14B8D2B0289B1B2D5B058193A2ACEB#sec3)

Write \(t\) for the nonnegative transport weight in the proof. Its ratio \(t(x)/x^3\) decreases on \((0,1/2)\) as the product of nonnegative decreasing factors and is zero on \([1/2,1]\). Summation by parts transports precisely the added coefficient \(t(x_j)/x_j\) on \(b_j^2\). Combining Young's inequality with the interpolated coefficient penalty leaves the scalar multiplier

\[
 t(x)+\frac{x^3}{P_\sigma(1-x)+t(1-x)/(1-x)}.
\]

For \(x<1/2\) it is the expression bounded by the Arb head check. For \(x>1/2\) the denominator is \(\max(1+\sigma,x^3e^{-a(1-x)}/q)\). At \(x=1/2\) it is at least \(1\), so the multiplier is at most \(1/8<q\). These checks give \(qe^{a(1-x)}\) on the full head.

For the tilt, \(0\le h<4/L\) gives \(0<W\le1\) globally. On the head \(0\le t\le u\le U<L/2\), \((-\log W)'(t)\ge h(1-2U/L)\). For the \(\operatorname{sinhc}^2\) contribution to the conversion multiplier, the log increment from \(v x\) to \(v\) is bounded below by \(v^2(1-x^2)/(3\operatorname{sinhc}(CU))\), since \((\operatorname{sinhc})'(y)\ge y/3\) and \(\operatorname{sinhc}\) increases. Combining with the exponential increment and using \(u\ge l\) and \(1-x^2\ge1-x\) gives \(a(1-x)\). This yields the published ratio bound and cancels the Young-weight exponent. All 65 rows have \(U<L/2,\ q>1/8,\ 0\le\sigma<1\), including the row ending at \(1/3\). With \(h\) the row's Fejér tilt and \(q\) the head constant, the requested \(2hq<1\) also holds, with exact maximum \(11232591/50000000\). The proof of (4) uses the spectral condition \(h<4/L\) and the displayed head checks. Its tangent slope condition is \(1-2pKt_0>0\).

Multiply the mismatch identity by \(\eta=\operatorname{sgn}Z\) and divide by \(c\). Only the term \(\eta h_m=KT_1\) retains its sign. The coefficient modulus and the mixed products have the upper bounds just derived, and \(|Z|\ge1\). Put \(p=q/(2c)\), \(D=pue^{4v}K^2/W(u)\). The head uses only \(n<m\). Removing \(n=jm\) from the energy budget subtracts \(D W(ju) E_{jm}=pK^2 a_j T_j^2\), because \(T_j=\eta^j s_{jm}/d\). All \(a_j\) are positive. The positive remaining energies can be discarded. This is (4) for either sign of \(Z\), without a bound on \(|Z|\) from the earlier optional signed branches.

## Radial cap and scalar contradiction

For an irreducible factor of an auxiliary \(Q\) to vanish on \(\beta=\eta a^m\), it must be the monic minimal unit polynomial of \(\beta\). The tower law gives degree \(e\ge d/m\). The \(d\) embeddings of \(\mathbb Q(a)\) restrict with equal multiplicity to each embedding of \(\mathbb Q(\beta)\), so equality of the factor's direct and inverse first traces would give \(\eta(s_m-s_{-m})=0\). A certified root above \(e^{CU}\) supplies the other exclusion. The verifier performs these exclusions factor by factor. The final open-end exception permits only \(eU=1\), so \(e=3\) there. For every polynomial in the actual final-row domain, \(u<1/3\) gives \(e\ge1/u>3\). With zeros excluded, each root product of \(Q\) is a nonzero integer resultant and each unweighted log average is nonnegative.

The root average of \(V\) thus dominates \(T_1+\sum_{j\ge2}\gamma_jT_j\). The tangent inequality \(-T_1^2\le-2t_0T_1+t_0^2\), followed by completing each square, gives the stated \(g_0t_0^2+\sum_{j\ge2}\gamma_j^2/(4g_0a_j)\) cost after dividing by \(K\ell\). That division also turns \(D\) into \(\kappa\), with \(\ell>0\) checked. This explains the direction of every bound in the dual step.

The auxiliary function \(V\) is subharmonic because the log weights are positive. Across each adjacent annulus subtract the harmonic interpolant in log radius and apply the maximum principle. In powered depth \(y=uw\) this gives the line between the two certified caps. The bound extends from the radius \(1\) endpoint to every positive \(y\) before the innermost cap, and log singularities only help an upper bound. On a certified strip, the verifier bounds each decreasing diagonal term at the upper end of \(w=y/u\), and the increasing positive factors \(\Gamma(w)\) and \(\log\cosh y\) at their lower ends. It therefore encloses the inward gap in (6) uniformly over the entire strip and the entire current \(u\)-cell. Beyond the innermost circle use the constant cap and

\[
 f_i(w,u)\ge2\Gamma(w_*)\log\cosh(uw)\ge2\Gamma(w_*)(uw-\log 2).
\]

The checked intercept at \(w_*\) and positive slope \(b+2\kappa\Gamma(w_*)u\) cover the full infinite tail. The circle checker handles closed angle arcs using a Taylor enclosure away from log zeros and an upper bound on the modulus near zeros. Conjugation covers the full circle from the upper half.

On the outside, the logarithmic radius \(u\xi\) interpolates \(F+(B-F)u\xi/(CU)\). The log part of \(f_o\) has second derivative \(1/\xi^2-1/(2C-\xi)^2\ge0\) for \(0<\xi\le C\). The \(J\) term is convex by its positive integral, so the tangent at \(C\) bounds \(f_o\) below. Differentiating that integral gives \(-J'(X)\le1/X^2\), by extending the integral to infinity with \(1-y\) replaced by \(1\). Hence \(f_o'(C)\le-2/C+h/(2C^2)\), the bound used by the verifier. Integrating gives the coefficient \(b+(B-F)u/(CU)-\kappa f_o'(C)\) of the common moment \(x\). The verifier proves it positive by using the derivative's upper bound. Then \(x\le C(1-s)\) maximizes this affine upper estimate at the cap, where the \(f_o'(C)\) terms cancel. The result is affine in \(s\) with endpoints \(u,1-u\) by the mismatch lemma. This gives exactly (7). No monotonicity in \(s\) or \(u\) is needed, and both endpoints include any \(s>1/3\) allowed by that lemma.

The parent certificate covers \(u\le1/9\) because its actual uses are \(m/d\le1/9,\ k/d\ge u\), including the arm of the trace bound that prices outward mass. Its displayed theorem is narrower than its argument. Its four trace columns and arithmetic certificate both passed on rerun. The new proximity verifier passed all 65 rows, 4,160 circles, and 205,964 closed angular arcs. The lowest reported scalar lower bound was greater than \(7.24\times10^{-7}\). These checks close the numerical inequalities at \(1/3\), with the arithmetic exclusions covering \([1/9,1/3)\). The optional witness script also passed. The scalar checks use exact rational inputs and Arb enclosures. The accompanying Schur and Boyd experiments are numerical diagnostics.

## Smyth endpoint and equality-family audit

If \(d\le3m\), then \(k\ge m\ge d/3\). There are \(d-k>0\) outside roots and each has modulus at most \(R\). Smyth applies to this nonreciprocal algebraic integer and gives

\[
 R^{d-k}\ge M(P)\ge\theta,\qquad
 R^d\ge\theta^{d/(d-k)}\ge\theta^{3/2}.
\]

The trial comparison follows from \(e^{2C}-e^{2C/3}-1>0\) and strict increase of \(r^3-r-1\) for \(r\ge1\). [Smyth's theorem](https://academic.oup.com/blms/article-abstract/3/2/169/443310)

For every positive integer \(m\), set \(P_m(z)=z^{3m}+z^{2m}-1\), and write \(t=1/\theta\). The three roots in the variable \(Y=z^m\) are \(t,\alpha,\bar\alpha\), with \(\alpha+\bar\alpha=-1-t\) and \(|\alpha|^2=\theta\). The inside mass is \(s=u=1/3\), \(x=\log\theta=0.281199574323\ldots\), \(w=3x\), and \(\xi=3x/2\). Also \(C_B=\log R^d=3x/2=0.421799361484\ldots<C\). The family is irreducible: \(P_m+P_m^*=z^m(z^m+1)\), and neither \(z^m=0\) nor \(z^m=-1\) is a root of \(P_m\). Every irreducible factor is then nonreciprocal, while the full Mahler measure is \(\theta\), so Smyth and multiplicativity permit only one factor. The same relation gives \(|\operatorname{Res}(P_m,P_m^*)|=1\), since the norm products of \(z^m\) and \(z^m+1\) at the roots have modulus one.

At \(b^m=t\) the reflected product is

\[
 H(b)=\frac{t^2+(1+t)t^2+t}{1+(1+t)t^2+t^3}=0.956611184291\ldots.
\]

Thus \(-\log|H(b)|=0.044358256093\ldots\), above \(\log\cosh(uw)=0.039026282470\ldots\), the bound in (1). All \(s_n\) vanish unless \(m\mid n\). In particular \(s_m=-m,\ s_{-m}=0,\ Z=-1\), and \(b_1,\ldots,b_{m-1}=0\). The exact mismatch identity gives \(b_m=-e^{-C-v}\). At the sharp radius \(C_B\), the Schur bound for \(|b_m|\) is equality since \(2\sinh C_B=e^{-C_B/3}\). Both the prefix and shifted-prefix bounds hold with the vanishing head. The \(T_j\) are the normalized traces of \(-t,-\alpha,-\bar\alpha\), so \(3T_0=3,3T_1=3T_2=1\) and \(3T_j=3T_{j-1}-3T_{j-3}\) for \(j\ge3\).

Representative finite-degree data for \(m=1\) are below, using the final row's \(h=0.57,\ L=7,\ q=0.161701,\ \sigma=0.44,\ t_0=0.24\). The script reproduces the pair computations for \(m=1,2,3,8\) at both constants, prints all 36 weighted harmonics, and checks the spectral sum against the pair identity. The total ordered energy sums and cross costs are invariant in \(m\), by the vanishing of the nonmultiple Fourier modes and the product over the \(m\)th roots in each lift. Individual diagonal costs vary with \(d\).

| Quantity | At \(C_B\) | At the submitted \(C\) |
|---|---:|---:|
| \(\sum G_\rho/d\) | 0.331223176 | 0.331254475 |
| \(\sum F_{Ld}/d^2\) | 1.797709974 | 1.797675308 |
| Inside diagonal cost and lower bound | 0.304031548, 0.284971685 | 0.304034462, 0.284974237 |
| Outside diagonal cost and lower bound | 0.377842095, 0.374378482 | 0.377855658, 0.374391779 |
| Both cross orientations and their lower bound | 0.137870120, 0.044082019 | 0.137873289, 0.044081676 |
| Discarded same-side off-diagonal cost | 0.023826754 | 0.023828529 |
| \(\Gamma(w)\) | 1.694320440 | 1.694307265 |
| \(f_i(w,u), f_o(\xi)\) | 0.987161111, 0.561567723 | 0.987167738, 0.561587668 |
| Weighted energy, (3) budget, reserved energy | 0.285028205, 0.425166537, 0.285026520 | 0.285022062, 0.425166309, 0.285020379 |
| Left and right sides of (4) | 1.150963925, 1.159802417 | 1.150966856, 1.159825069 |

At the submitted constant, \(C(1-s)=0.281204666667\ldots>x\), \(W(u)=0.819047619\ldots\), \(K=0.846396319\ldots\), \(D=0.063072429\ldots\), \(\ell=0.949917481\ldots\), and \(\kappa=0.078447645\ldots\). The \(x\)-slope is \(0.564634582\ldots\), and the completed-square cost is \(0.007019560\ldots\). The formal (7) margins at \(s=1/3,2/3\) are \(0.002068779\ldots\) and \(0.064898524\ldots\). The radial pointwise cap (6) holds in the extended-real sense, because every signed powered root has minimal polynomial \(z^3-z^2+1\) and \(V=-\infty\) there. The corresponding integer resultant is zero, so the nonnegative log-average step needed for the final dual estimate is unavailable. This is precisely where the strict contradiction stops at \(d=3m\). Equations (1)–(5) and the Smyth endpoint are consistent throughout the family. For the optional tail estimate, any cutoff with nonzero deep mass has \(A_0\le w\) and \(r_0\le\log\cosh(x)/C<1\). [Boyd endpoint diagnostic](boyd_endpoint.py)

## Reproduction

From the report folder, run `python -B schur_stress.py` and `python -B boyd_endpoint.py`. The second script uses mpmath 1.3.0 and python-flint 0.9.0. I also ran the three reproduction commands listed in the submitted proof, plus `python -B output/boyd-wedge/below-nine/proximity/witness.py` from Desktop/coding.

## Verdict

**Confirmed.** The proof establishes \(R^d\ge\theta^{3/2}\) for every polynomial in the stated class and \(R^d>e^{421807/10^6}\) when \(d>3m\). The equality family realizes the weak bound and explains exactly why the strict certificate requires its open arithmetic endpoint. The editorial clarifications do not change the argument or its certified range.
