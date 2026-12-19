# Boyd's house inequality for nonreciprocal algebraic units

**Theorem.** Let \(P\) be a monic irreducible nonreciprocal integer polynomial with \(P(0)=\pm1\), degree \(d\), house \(R\), and first mismatch index \(m\). Let \(\theta>1\) satisfy \(\theta^3=\theta+1\). Then \(R^d\ge\theta^{3/2}\). If \(d>3m\), the stronger bound \(R^d>e^C>\theta^{3/2}\) holds with \(C=421807/10^6\).

The [nine-slope proof](../../proof.md) establishes the strict bound for \(d\ge9m\). Its stated \(d\ge9k\) range follows from \(m\le k\). The finite certificate below covers \(1/9\le m/d<1/3\). If \(m/d\ge1/3\), then \(k\ge m\ge d/3\) for the number \(k\) of inside roots. Smyth's Mahler-measure theorem gives \(M(P)\ge\theta\), while \(R^{d-k}\ge M(P)\). Therefore \(R^d\ge\theta^{d/(d-k)}\ge\theta^{3/2}\). [Smyth, *On the Product of the Conjugates outside the Unit Circle of an Algebraic Integer*](https://doi.org/10.1112/blms/3.2.169).

The polynomial \(z^3+z^2-1\) attains equality. Its positive real root is \(1/\theta\), the other two roots are conjugate, and their product is \(\theta\) by the unit product. It is irreducible by the rational root test and has \(m=1\).

The notation is \(u=m/d\), \(\rho=e^{C/d}\), \(v=Cu\), \(s=k/d\), \(x=\log M(P)\). Assume \(R\le\rho\). Inside roots have normalized depth \(w=-d\log|b|\), and outside roots have normalized height \(\xi=d\log|a|\in(0,C]\). The normalized counting measure of all roots is \(\nu\). Write \(\nu_i,\nu_o\) for its inside and outside restrictions. The unit product gives \(\int w\,d\nu_i=\int \xi\,d\nu_o=x\le C(1-s)\). The [nine-slope proof](../../proof.md) supplies \(m\le\min(k,d-k)\) and the nonzero integer \(Z=(s_m-s_{-m})/m\), where \(s_j=\sum a^j\).

## Pointwise proximity from the shared jet

Let \(A,H\) be the finite Blaschke products of the inside roots and reflected outside roots, respectively, normalized by \(A(0)=H(0)=e^{-x}\). Then \(A/H=P(0)P/P^*\) and \(A-H=O(z^m)\). Their first \(m\) Schur parameters coincide. To see this, one Schur step replaces \(F\) by \((F-F(0))/(z(1-\overline{F(0)}F))\). It preserves equality of the jets through one lower order. Each step on a finite Blaschke product reduces its degree by one, so the first \(m\) parameters have modulus less than one.

Fix \(b\) in the disc, with \(r=|b|>0\). Inverting a Schur step at \(b\) is multiplication by \(b\) followed by a disc automorphism. Multiplication by \(b\) sends a pseudohyperbolic disc of radius \(t\) to one of radius at most \(rt\). Indeed, rotate its center to \(a\in[0,1)\). Its real diameter has endpoints \((a-t)/(1-at)\) and \((a+t)/(1+at)\), and its image is again a Euclidean disc in the unit disc. The pseudohyperbolic distance between the scaled endpoints is

\[
 \frac{2rt(1-a^2)}{1+r^2t^2-a^2(t^2+r^2)}\le\frac{2rt}{1+r^2t^2}.
\]

For a pseudohyperbolic disc of radius \(q\) the diameter in this distance is \(2q/(1+q^2)\), by moving its center to zero and taking opposite points. The diameter of a Euclidean disc symmetric about the real axis is achieved at its real endpoints in this metric, since the accompanying pseudohyperbolic center lies on the real axis. The remainders after the \(m\)-th Schur step can be unimodular constants, so start with the closed unit disc. The first multiplication by \(b\) gives a disc of radius \(r\). The \(m\) common inverse steps therefore put \(A(b),H(b)\) in a pseudohyperbolic disc of radius at most \(r^m\). At a zero \(b\) of \(A\),

\[
 |H(b)|\le \frac{2r^m}{1+r^{2m}}=\operatorname{sech}(uw),\qquad
 -\log|H(b)|\ge \log\cosh(uw).
 \tag{1}
\]

This estimate holds individually at every inside root. The Green potential on the left can be tested against any nonnegative weight on the inside roots. These tests are linear in the inside marginal and the joint inside–outside pair measure. For the product of two independently varying marginals, the Green term is bilinear.

## Direct resultant and Fejér pair costs

Use the [exact direct-resultant identity and Fejér expansion](../seven/proof.md). For \(E_n=e^{-4Cn/d}(s_n/d)^2/(n/d)\), a positive integer \(L\), \(0\le h<4/L\), and \(W(t)=1-ht(1-t/L)_+\), they give

\[
 \sum_{n\ge1}W(n/d)E_n\le 2C+\frac h2-\frac{1}{d}\sum_{a,b}G_\rho(a\bar b)
 -\frac{h}{2d^2}\sum_{a,b}F_{Ld}(a\bar b/\rho^4).
 \tag{2}
\]

The exact identity gives the right-hand side of (2) minus the weighted energy as \(d^{-1}\log|\operatorname{Res}(P,P^*)|\). This is nonnegative because the resultant is a nonzero integer, which gives (2).

Both pair kernels are nonnegative on these inputs. The diagonal yields inside terms \(\log(1+2C/w)+(h/2)J(2C+w)\) and outside terms \(f_o(\xi)=\log((2C-\xi)/\xi)+(h/2)J(2C-\xi)\), with \(J(X)=2L(2LX-1+e^{-2LX})/(2LX)^2\). The diagonal bound follows from monotonicity of \(\operatorname{sinhc}\) and the convex trapezoid estimate in [seven](../seven/proof.md). The following estimate uses only off-diagonal cross pairs.

For a pair \(b\) inside and \(a\) outside, put \(g_a(b)=\log|(1-b/a)/(1-\bar a b)|+\xi/d\), the contribution of the reflected root to \(-\log|H(b)|\). With angle difference \(\phi\), it equals half the logarithm of
\[
 \frac{\cosh((w+\xi)/d)-\cos\phi}{\cosh((w-\xi)/d)-\cos\phi}.
\]
The formula for \(G_\rho(b\bar a)\) replaces \(w+\xi\) in the numerator by \(X=w+4C-\xi\). Thus \(G_\rho\ge g_a(b)\) throughout. If \(w>C\), both log ratios are integrals of \(p_\phi(z)=\sinh(z)/(\cosh(z)-\cos\phi)\) with positive arguments, and \(z p_\phi(z)\) increases. This follows by writing it as \(z\coth(z/2)(\cosh z-1)/(\cosh z-\cos\phi)\). Comparing the integrals on \([w-\xi,w+\xi]\) and \([w+\xi,w+3\xi]\), in the normalized depth coordinate, gives

\[
 G_\rho\ge \left(1+\frac{\log(1+t)}{-\log(1-t)}\right)g_a(b),\qquad
 t=\frac{2C}{w+C}.
\]

Indeed \(X\ge w+3\xi\). The logarithm ratio decreases as \(2\xi/(w+\xi)\) increases, since the ratio of the two log derivatives \((1-t)/(1+t)\) decreases. Its lower endpoint over \(0<\xi\le C\) is obtained at \(\xi=C\).

For \(z=e^{-X/d+i\phi}\) the Fejér formula gives

\[
 F_{Ld}(z)=p_\phi(X/d)-\frac2{Ld}\Re\frac{z(1-z^{Ld})}{(1-z)^2}
 \ \ge\ \left(1-\frac{1+e^{-LX}}{LX}\right)p_\phi(X/d).
\]

The bound uses \(d\sinh(X/d)\ge X\) and \(|1-z^{Ld}|\le1+e^{-LX}\). When \(w>C\), monotonicity of \(z p_\phi(z)\) gives \(g_a(b)\le (X/(2d))p_\phi(X/d)\log((w+\xi)/(w-\xi))\). For fixed \(w\), the product \(X\log((w+\xi)/(w-\xi))\) increases in \(\xi\). The derivative of the logarithm increases, so the log is at most \(\xi\) times its derivative, and \(X>\xi\). Also \(1-(1+e^{-LX})/(LX)\) increases in \(X\), and the verifier checks its positivity at \(X=3C\). Hence define

\[
 \Gamma(w)=1+\frac{\log(1+t)+h[1-(1+e^{-L(w+3C)})/(L(w+3C))]/(w+3C)}{-\log(1-t)}\quad(w>C),
\]

and take \(\Gamma(w)=1\) for \(w\le C\). Then \(G_\rho+(h/(2d))F_{Ld}\ge \Gamma(w)g_a(b)\). The function \(\Gamma\) increases. For the direct part this follows from monotonicity of the log ratio above. For the Fejér part, \((w+3C)\log((w+C)/(w-C))\) decreases, since \(\log((w+C)/(w-C))\le 2C/(w-C)\). The numerator \(1-(1+e^{-L(w+3C)})/(L(w+3C))\) increases. Both added terms tend to zero at \(w=C\) from above.

Retain both cross orientations in (2) and apply (1) at each inside root. With

\[
 f_i(w,u)=\log(1+2C/w)+\tfrac h2J(2C+w)+2\Gamma(w)\log\cosh(uw),
\]

we obtain the weighted energy bound

\[
 \sum_{n\ge1}W(n/d)E_n\le 2C+h/2-\int f_i(w,u)\,d\nu_i-\int f_o(\xi)\,d\nu_o.
 \tag{3}
\]

## Coefficients and exact head

The inside cap below uses the [consolidated coefficient inequality](../consolidated/proof.md). In its notation \(K=2\sinh(v)/u\), \(p=qe^C/2\), \(D=pue^{4v}K^2/W(u)\), \(T_j=d^{-1}\sum(\operatorname{sgn}(Z)a^m)^j\), and \(a_j=e^{-4v(j-1)} W(ju)/(jW(u))\). Its coefficient argument, with (3) as the budget, gives

\[
 e^v\le 2\sinh C+D(2C+h/2-\textstyle\int f_i-\int f_o)+K(T_1-pK\textstyle\sum_{j=1}^N a_jT_j^2).
 \tag{4}
\]

This uses \(|Z|\ge1\) for either sign of \(Z\). The weighted Carlson head check from the consolidated proof requires the actual jet coefficients to obey the contraction inequalities. For a prescribed root measure the head can also be substituted exactly. With \(c=e^{-C}\), the normalized contractive quotient has coefficients

\[
 b_j=c[z^j]\exp\!\left(\sum_{n=1}^{m-1}\frac{s_n\rho^{-n}-s_{-n}\rho^n}{n}z^n\right),\quad 0\le j<m.
 \tag{5}
\]

Equivalently, \(j b_j=\sum_{n=1}^j(s_n\rho^{-n}-s_{-n}\rho^n)b_{j-n}\) with \(b_0=c\). This follows by logarithmic differentiation of \(g=cP(0)P(\rho z)/P^*(z/\rho)\). At a uniform \(m\)-fold lift all the lower power sums vanish and (5) sets the entire head to zero. Then the exact coefficient identity and \(|b_m|\le1-c^2\) give \(e^v\le2\sinh C+KT_1\). The theorem uses (4) for all polynomials.

For the weighted bound, write \(x_j=j/m\), \(h_j=2s_j\sinh(Cj/d)/m\), and interpolate the Parseval and [Carlson coefficient penalties](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/landautype-theorems-for-certain-bounded-bianalytic-functions-and-biharmonic-mappings/6C14B8D2B0289B1B2D5B058193A2ACEB) with Carlson weight \(\sigma\). The penalty in the bound for \(|b_m|\) is \(\tfrac12\sum_{j<m}P_\sigma(x_j)b_j^2\), where \(P_\sigma\) is \(1+\sigma\) below \(1/2\), \(1-\sigma\) above it, and \(1+\sigma(2/(1+c)-1)\) at \(1/2\). The logarithmic derivative identity at \(m\) gives \(c e^v Z=b_m+c h_m+\sum_{i<m}h_i b_{m-i}\). For each row \([l,U]\), put

\[
 a=l[4C+h(1-2U/L)]+(Cl)^2/(3\operatorname{sinhc}(CU)),\qquad
 t(x)=x((1-x)^3e^{-ax}/q-1-\sigma)_+\,\mathbf1_{x<1/2}.
\]

The ratio \(t(x)/x^3\) decreases. Contraction of multiplication by \(g\) applied to \(\sum_{i\le n}h_i z^i\) and (5) give \(\sum_{j\le n} x_j^2 b_j^2\le\sum_{i\le n}h_i^2\) for \(n<m\). Summing those inequalities against successive differences of the ratio transports the weight \(t(x_j)/x_j\) from \(b_j^2\) to \(t(x_i)/x_i^3\) on \(h_i^2\). Young's inequality uses the coefficient \(P_\sigma(x_{m-i})+t(x_{m-i})/x_{m-i}\) on \(b_{m-i}^2\). The remaining multiplier of \(h_i^2/(2x_i^3)\) is bounded by \(q e^{a(1-x_i)}\). For \(x_i<1/2\) this is the Arb head check. For \(x_i>1/2\) it follows from the definition of \(t(1-x_i)\), and at equality the multiplier is at most \(1/8<q\).

The ratio \((h_i^2/x_i^3)/(W(i/d)E_i)\), interpreted as its continuous multiplier when the moments vanish, is \(4uC^2e^{4Ci/d}\operatorname{sinhc}(Ci/d)^2/W(i/d)\). Relative to its value at \(i=m\) it is at most \(e^{-a(1-x_i)}\), by integrating the logarithmic derivatives and using \((\operatorname{sinhc})'(y)\ge y/3\). The value at \(i=m\) is \(u e^{4v}K^2/W(u)\). The head contribution after division by \(c\) is therefore at most \(D\sum_{n<m}W(n/d)E_n\). Reserving the modes \(m,2m,\ldots,Nm\) in (3) gives (4).

A convex consequence useful when only a bound on the prefix energy is retained comes from applying contraction to \(\lambda+\sum_{i=1}^n h_i z^i\), where \(h_i=2s_i\sinh(Ci/d)/m\), \(n<m\) and \(\lambda\in\mathbb R\). By (5) its image has coefficient \((\lambda-j/m)b_j\) through degree \(n\), so

\[
 \sum_{j=1}^n(\lambda-j/m)^2 b_j^2\le \sum_{j=1}^n h_j^2+(1-c^2)\lambda^2.
\]

In squared-coefficient variables these constraints are linear for each fixed \(\lambda\). Optimizing in \(\lambda\) strengthens the unshifted prefix contraction when \(\sum_{j=1}^n(j/m)b_j^2>0\). For a bound independent of the head, (4) uses the existing unshifted weighted inequality.

## Integrating the radial caps

Let \(V(z)=\Re(z+\sum_{j=2}^N\gamma_jz^j)+\sum_Q w_Q\log|Q(z)|\) with positive weights. Each log averages nonnegatively on \(\beta=\operatorname{sgn}(Z)a^m\). If a selected factor could vanish on \(\beta\), the monic minimal unit factor would have degree \(e\ge d/m\) by the tower law. Because \(\beta\) is an algebraic unit, its monic minimal polynomial has constant term \(\pm1\). The degree-ten factor used in rows 60–62 has constant term \(2\) and is excluded on this basis. The conjugates of \(\beta\) occur with the same multiplicities among the powered roots. A factor whose direct and reciprocal traces agree would force \(Z=0\), and a root with modulus greater than \(e^{CU}\) exceeds the trial house. The checker verifies at least one exclusion for every irreducible factor, using exact factorization and validated complex root isolation, where \(U\) is the upper interval endpoint. For the last row, the coefficient, radius and angular checks cover the closed interval up to \(U=1/3\). The root-degree exclusion there uses the actual hypothesis \(m/d<1/3\), which implies \(e>3\). The endpoint itself is covered above by Smyth's theorem.

For a certificate row let \(\ell=1-2pKt_0>0\), \(g_0=pK/\ell\), and \(\kappa=D/(K\ell)\). Completing the squares in the higher harmonics and tangenting at \(t_0\) in (4) gives an upper bound with the root average of \(V\) in place of \(T_1+\sum_{j\ge2}\gamma_jT_j\), and scalar cost \(g_0t_0^2+\sum_{j=2}^N\gamma_j^2/(4g_0a_j)\). The radial checker proves

\[
 V(\beta)-\kappa f_i(w,u)\le A(u)+b w\quad(|\beta|=e^{-uw}<1).
 \tag{6}
\]

Here \(A(u)\) is a rational affine function of \(u\) and \(b\) is rational. The frozen caps at powered depths \(y=uw\) interpolate linearly in \(y\) by subharmonicity. Beyond the innermost circle its cap holds throughout the enclosed disc, and the checker uses \(f_i(w,u)\ge 2\Gamma(w_*)(uw-\log 2)\) for \(w\ge w_*\), where \(w_*\) is the depth at that circle. These inequalities verify (6) on the full inward range including depths arbitrarily close to zero.

On the outside use log-radius interpolation between the caps \(F,B\) at radii \(1,e^{CU}\). Convexity yields \(f_o(\xi)\ge f_o(C)+f_o'(C)(\xi-C)\). Also \(f_o'(C)\le -2/C+h/(2C^2)\) by \(-J'(X)\le X^{-2}\) from the integral for \(J\). Thus the root-average contribution to (4), after division by \(K\ell\) and subtraction of the radial costs, is at most

\[
 s A(u)+(1-s)(F-\kappa f_o(C)+\kappa C f_o'(C))
 +\left(b+\frac{(B-F)u}{CU}-\kappa f_o'(C)\right)x.
\]

The checker proves the coefficient of \(x\) positive. Taking \(x=C(1-s)\) leaves an affine function of \(s\). The bounds \(m\le\min(k,d-k)\) give \(u\le s\le1-u\). The strict contradiction checked by Arb at each endpoint \(s\in\{u,1-u\}\) is

\[
 e^v-2\sinh C-D(2C+h/2)-K\ell\left[
 sA(u)+(1-s)(F+(B-F)u/U-\kappa f_o(C)+bC)
 +g_0t_0^2+\sum_{j=2}^N\frac{\gamma_j^2}{4g_0a_j}\right]>0.
\tag{7}
\]

All checks are over closed angle arcs and closed rational \(u\)-intervals. Each certificate has finitely many caps and factors and uses the same inequalities for every degree and mismatch index in its range.

## Reproduction

The 65 rows of [columns.json](columns.json) contain 4,160 circle caps and use 114 distinct auxiliary polynomials. The final row uses \(z^3-z^2+1\), whose degree exclusion under \(d>3m\) allows the closed numerical checks to reach \(u=1/3\). The arithmetic and circle verifiers take the frozen rational data and require Python with python-flint 0.9.0. Run from Desktop/coding.

```text
python -B output/boyd-wedge/trace.py frontier-1 frontier-2 frontier-3 frontier-4
python -B output/boyd-wedge/arithmetic.py
python -B output/boyd-wedge/below-nine/proximity/certify.py --end 1/3 --jobs 8
```

The first two commands verify the inherited range through \(1/9\). The last command checks the inward caps, weighted head inequality, auxiliary factor exclusions and strict scalar margin throughout the new range. The [verification log](verification.log) records 205,964 closed angular arcs and a lowest scalar margin greater than \(7.24\times10^{-7}\). The optional [witness check](witness.py) verifies the depth-cap and head diagnostics and the root configuration at Boyd equality.

## A tail cap from pointwise proximity and reflected energy

For \(A_0>C\), let \(\mu=\nu_i\{w\ge A_0\}\), \(\Lambda(A_0)=(A_0+C)\log((A_0+C)/(A_0-C))/2\) and \(r_0=\log\cosh(uA_0)/\Lambda(A_0)\). If \(r_0>1\), then

\[
 \mu\le \frac{12C(1-u)}{e A_0}\frac{r_0}{(r_0-1)^2}.
 \tag{8}
\]

To prove this, use the reflected-root measure of [Blaschke](../blaschke/proof.md) and its Poisson density \(p\) smoothed on radius \(e^{-A_0/(2d)}\). It has mean 1 and variance at most \(4x/(e A_0)\). Associate to the deep inside measure the sum of Poisson kernels with smoothing parameters \((w-A_0/2)/d\) and total mass \(\mu\), denoted by \(f\). By the same Poisson-kernel ratio as in the direct pair estimate, \(f\le3p\). In fact the deep kernels have radius parameters \((w-A_0/2)/d\) where the corresponding terms of \(p\) have parameters \((w+A_0/2)/d\), and the ratio is at most \((w+A_0/2)/(w-A_0/2)\le3\).

Writing \(S=\int fp\,d\phi/(2\pi)\), Poisson convolution gives \(S=d^{-1}\sum_{b\text{ deep}}p_w(\arg b)\), where \(p_w\) is the total reflected density smoothed at parameter \(w/d\). The [Poisson comparison](../blaschke/proof.md) bounds \(-\log|H(b)|\) above by \(\Lambda(w)p_w(\arg b)\le\Lambda(A_0)p_w(\arg b)\). By (1), \(S\ge\mu r_0\). Since \(\int f^2\le3S\), Cauchy–Schwarz gives \((S-\mu)^2\le 3S\operatorname{Var}(p)\) when \(S\ge\mu\). The function \((S-\mu)^2/S\) increases for \(S\ge\mu\). Taking \(S\ge\mu r_0\) and \(x\le C(1-u)\) gives (8).

The cap decreases as \(A_0\) increases in its domain and decays as \(O(A_0^{-2})\) for fixed positive \(u\). In the units \(y=m(-\log|b|)\), substitute \(A_0=y/u\). Integrating it over \(A_0\ge\alpha\) bounds \(x-M_\alpha=\int (w-\alpha)_+d\nu_i\); each fixed cutoff provides a linear constraint on the inward measure. The pointwise, diagonal, and circle estimates used in (3) and (6) already give a direct radial certificate, so (8) is an independent witness check.
