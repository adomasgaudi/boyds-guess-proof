# Below-nine L2 energy

The public entry point is `BoydClean.Below.energy_proof : BoydClean.Below.Energy`, whose type comes from the architect’s `INTERFACES.lean`. The polynomial is a `NonReciprocalUnit` over `ℤ`. Its complex roots come from `P.aroots ℂ`, indexed with multiplicities for the double sums in the resultant and Fejér expansion.

Run the staged Lean check from Desktop/coding.

```powershell
python output/boyd-wedge/review/Below-energy/stage.py
```

`stage.py --combined` submits the same declarations in one guarded check. It includes the architect’s interface declarations and omits the upstream skeleton proofs.

## Statements

The interface fixes \(C=421807/10^6\). Let \(d=\deg P\), \(\rho=\exp(C/d)\), \(N=Ld\), \(t_n=n/d\), and \(s_n=\sum_i a_i^n\). Let \(u=m/d\), where \(m\) is the first mismatch index. The root constraint is \(\lvert a_i\rvert\le\rho\). The spectral hypotheses require \(L\ge1\), \(0\le h<4/L\), and \(1-(1+e^{-LX})/(LX)\ge0\) at \(X=3C\). For \(n>0\),

\[
E_n=e^{-4Ct_n}(s_n/d)^2/t_n,\qquad
W(t)=1-ht\max(0,1-t/L).
\]

Write \(G_\rho(z)=\log(\rho^2\lvert1-z/\rho^4\rvert/\lvert1-z\rvert)\), and let \(F_N\) be the harmonic Fejér polynomial. The two exact identities are

\[
\frac{\log\lvert\operatorname{Res}(P,P^*)\rvert}{d}
=2C-\sum_{n\ge1}E_n-\frac1d\sum_{i,j}G_\rho(a_i\overline{a_j}),
\]

\[
\frac1{d^2}\sum_{i,j}F_N(a_i\overline{a_j}/\rho^4)
=1+2\sum_{1\le n<N} t_n(1-t_n/L)E_n.
\]

Writing \(Q(a,b)=G_\rho(a\overline b)+\frac{h}{2d}F_N(a\overline b/\rho^4)\), their combination gives

\[
\frac{\log\lvert\operatorname{Res}(P,P^*)\rvert}{d}
=2C+\frac h2-\sum_{n\ge1}W(t_n)E_n-\frac1d\sum_{a,b}Q(a,b).
\]

For an inside root \(b\) of depth \(w=-d\log\lvert b\rvert\) and an outside root \(a\) of height \(\xi=d\log\lvert a\rvert\), the individual bounds are

\[
\begin{aligned}
Q(b,b)&\ge \log(1+2C/w)+(h/2)J(2C+w),\\
Q(a,a)&\ge \log((2C-\xi)/\xi)+(h/2)J(2C-\xi)=f_o(\xi),\\
G_\rho(b\overline a)&\ge g_a(b),\\
Q(b,a)&\ge\Gamma(w)g_a(b).
\end{aligned}
\]

Here \(J(X)=2L(2LX-1+e^{-2LX})/(2LX)^2\), and \(g_a(b)=\log(\lvert1-b/a\rvert/\lvert1-\overline a b\rvert)+\log\lvert a\rvert\). The factor \(\Gamma(w)\) is 1 for \(w\le C\). For \(w>C\), let \(t=2C/(w+C)\), \(X=w+3C\), and set

\[
\Gamma(w)=1+\frac{\log(1+t)+h\bigl(1-(1+e^{-LX})/(LX)\bigr)/X}{-\log(1-t)}.
\]

The budget uses \(f_i(w,u)=\log(1+2C/w)+(h/2)J(2C+w)+2\Gamma(w)\log\cosh(uw)\). It bounds the full weighted series and every finite prefix by \(2C+h/2-\int f_i\,d\nu_i-\int f_o\,d\nu_o\), with the integrals represented by normalized multiset sums. L1 supplies the inside-root proximity hypothesis.

- `resultant_energy_identity` states that the nonnegative energy series has sum `2*C - logResultant P/d - pairSum G/d`. The frequency-zero term vanishes. `finite_resultant_identity` gives the exact equality at a finite cutoff with an explicit finite sum of logarithmic remainders.
- `fejer_expansion` expands the ordered Fejér pair sum as `d² + 2 * ∑_{n < L*d} (1 - n/(L*d)) * d*n*E_n`. `exact_resultant` combines this finite correction with the convergent resultant identity.
- `diagonal_in` and `diagonal_out` bound the diagonal by the inside and outside logarithmic costs plus the respective `(h/2)*J` cost. The radial estimates reuse `Nine.sinhc_mono_of_pos` and apply the composite trapezoidal rule to `(1-x)*exp(-2*L*X*x)`.
- `reflectedGreen_le_resultantKernel` gives the direct cross-pair comparison. `cross` strengthens it to `Gamma(w)*reflectedGreen a b ≤ pairCost P L h b a`. The proof uses `mul_poisson_mono`, the logarithmic increment bounds, and the explicit Fejér error.
- `weighted_bound` uses `Proximity.root_potential` from L1 and both orientations of every cross pair. It gives `weightedEnergy P L h ≤ energyBudget P L h` with the architect’s `fIn` and `fOut`. `weighted_prefix_bound` gives the same upper bound for every finite weighted prefix.

The exact identities use `HasSum` or `tsum` for the frequency series. Root sums, Fejér corrections, and the prefix inequality use finite sums.

## Verification

See `verification.log` for the compiler outcome. The audit commands at the foot of `Energy.lean` print the transitive axiom dependencies of the main results. `Verify.lean` checks the transitive dependencies of every L2 definition and theorem, including private declarations. The permitted axioms are `propext`, `Classical.choice`, and `Quot.sound`.
