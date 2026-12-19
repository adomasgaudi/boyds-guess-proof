# Referee report on the 29-row Boyd certificate

**CONFIRMED WITH FIXES.** The stored rows prove \(R^d>\exp(421807/10^6)\) for every nonreciprocal algebraic unit with \(1/9\le m/d<1/3\), using the inequalities of the reference proof. The required fixes concern the README and the verification log. Row 23 is tightest both by the recorded lower bound, \(0.000023324626\), and by the independently enclosed minimum of (7), \(0.00003587709928394997\ldots\).

I audited [columns-lean.json](../columns-lean.json) at SHA-256 `5c68fffd6597b098c71ca71a42304494892b1f25933d48d2fd4dbb57ade56eb9` against the [reference proof](../../proximity/proof.md), its [checker](../../proximity/certify.py) and the [independent reference audit](../../proximity/referee-certificates/report.md). The verification here uses exact rationals, integer polynomial arithmetic and outward Arb balls in python-flint 0.9.0. The independent numerical checks use 320-bit Arb. The scope is the stored numerical certificate.

## Completeness and coverage

All 29 rows are present. I matched every scalar pass line, cap pass line and hybrid count line in the saved log to its row. There are 332 individual cap count entries and no provisional rows. I reran the candidate with `--relative-floor .65 --counts hybrid --jobs 6 --estimates …/cayley-estimates.json`. It exited successfully and reproduced 332 passed caps, 9,914 Arb arcs, 45,559 exact hybrid Cayley cells and the saved scalar floor. The hybrid result covers 71 Fourier caps, 11 triangle caps and 250 angularly subdivided caps. I also ran the reference verifier directly on the 29-row JSON. It passed all 332 caps by its original angular method on 16,588 closed arcs. The saved footer’s 16,566 arcs are the count with Fourier witnesses disabled and the 11 triangle shortcuts retained. [Candidate checker](../certify.py) · [Verification log](../verification.log) · [Row statistics](../rows.csv)

I compared endpoints as exact fractions. Every lower endpoint equals the preceding upper endpoint, each interval has positive length, and the 28 joins are covered by both numerical checks. The first interval is \([1/9,27/200]\), row 28 ends at \(81/250\), and row 29 checks \([81/250,1/3]\) numerically. Its `open_upper` flag changes the arithmetic at the right end. On the theorem domain \(d>3m\), the tower bound \(e\ge d/m\) excludes degree 3 as well. Row 29 uses that fact for \(z^3-z^2+1\), with weight \(0.029423\). Its house is approximately \(1.150963925258\), below \(e^{C/3}\approx1.150966855813\), and its direct and inverse traces are \(1\) and \(0\). The cubic would fail the exclusion at equality, as the reference equality example \(z^3+z^2-1\) demonstrates after the sign change. The actual row includes every \(u<1/3\) arbitrarily close to \(1/3\). [Candidate row data](../columns-lean.json) · [Reference endpoint argument](../../proximity/proof.md)

## Row inequalities and constants

The target stays \(C=421807/10^6\). The same \(W,J,\Gamma,K,p,D,\ell,g_0,\kappa\), head parameter formula and harmonic-square costs from the reference apply. The selected \((L,h,t_0)\) values are \((7,57/100,6/25)\) in six rows, \((7,57/100,3/10)\) in seven and \((6,133/200,3/10)\) in sixteen. These are row parameters in the reference scheme. In each profile \(1-hL/4=1/400\), a global positive lower bound for \(W\). The checker verifies \(3LC>1+e^{-3LC}\), \(h<4C\), and the same plastic-constant comparison \(e^{2C}-e^{2C/3}-1>0\), whose slack is about \(2.87691235\times10^{-5}\). [Candidate checker](../certify.py#L58) · [Reference formulas](../../proximity/certify.py#L96)

| Check | Result on the 29 rows |
|---|---|
| Weighted head | The candidate calls the same `check_head`, with \(q>1/8\), \(U<L/2\), \(0\le \sigma<1\), and the inequality on the closed half interval \(0\le x\le1/2\). The other half and the special midpoint follow by the arguments of the reference. The smallest lower bound in my independent subdivision exceeds \(1.4650\times10^{-9}\), row 14. |
| Tangent and outward price | The reference `params` and `scalar_endpoints` are called directly. They require \(\ell>0\) and \(b+(B-F)u/(CU)-\kappa[-2/C+h/(2C^2)]>0\). My lower bounds exceed \(0.92544\) for \(\ell\) in row 6 and \(0.13328\) for the outward coefficient bound in row 2. Hence the replacement \(x\le C(1-s)\) is valid. |
| Scalar contradiction | Both branches \(s=u,1-u\) of (7) pass throughout every interval. The expression is affine in \(s\) after the replacement of \(x\), so the endpoints control all admissible \(s\). |
| Radii and inward strips | Each list starts at powered depths \(-CU,0\), has \(F<B\), and has strictly increasing inward depths. The candidate calls the unmodified `inward_ok`. I also covered the joined inward strips with 868,143 closed \((u,y)\) boxes using the prior referee’s independent enclosures with the chord maximum taken at the appropriate endpoint. The smallest resulting lower bound for the gap in (6) exceeds \(4.5953\times10^{-10}\), row 6. |
| Infinite inward tail | On every row the deepest power depth \(y_*\) is at least \(12/5>\log 2\). The cap applies throughout the enclosed disc. The checked affine lower bound for \(A(u)+bw+\kappa f_i(w,u)\) uses \(2\Gamma(w_*)(uw-\log 2)\) inside \(f_i\), with \(w_*=y_*/u\). Independent tests give a lower bound above \(6.2179\times10^{-8}\) for its slope in row 1 and above \(6.5593\times10^{-7}\) for its gap to the cap at \(w_*\) in row 14. |
| Factor exclusions | All 744 positive-weight occurrences pass a valid exclusion on the actual row domain. The test is factorwise and uses \(U\), the most permissive trial house and weakest degree cutoff on the row. The open-degree variant is needed for exactly one occurrence, in row 29. |

I found **no omitted mathematical inequality** from the reference checker. The reference invokes its angular predicate on every cap. The candidate substitutes a Fourier or triangle bound on 82 caps and obtains the same upper-cap inequality. The triangle bound follows term by term from positive log weights, \(|Q(re^{i\phi})|\le\sum_k |a_k|r^k\), and \(\Re(\gamma_jr^je^{ij\phi})\le|\gamma_j|r^j\). The root-count condition of the angular method is used on angular caps and checked again by the Fourier method on Fourier caps. The triangle bound uses only coefficients. For this range, the candidate’s restriction \(U=1/3\) on `open_upper`, combined with strict ordered joins, implies the reference’s final-row-only restriction. [Reference row checks](../../proximity/certify.py#L175) · [Candidate cap routing](../certify.py#L107) · [Independent head and radial verifier](../../proximity/referee-certificates/intervals.py)

## Whole-circle lemma

Fix a radius \(r>0\) and the reference potential \(V\) with real harmonic and auxiliary coefficients and positive log weights. Let \(n\) be at least the harmonic degree and choose \(0<c<1\). For each nonzero auxiliary root \(\zeta\), counted with multiplicity, put
\[
a=\bar\zeta/|\zeta|,\qquad q=\frac{\min(r,|\zeta|)}{\max(r,|\zeta|)},\qquad s=\min(q,c).
\]
An upper bound for its log factor on \(|z|=r\) is
\[
\log\max(r,|\zeta|)+\tfrac12\log(q/s)
-\sum_{j=1}^n\frac{s^j}{j}\Re(a^je^{ij\phi})
+\frac{s^{n+1}}{(n+1)(1-s)}.
\]
Use the exact constant \(\log r\) for a zero root and include each polynomial’s \(\log|\text{leading coefficient}|\). Multiply by the positive weights and add the harmonic terms. Call the resulting cosine polynomial \(A_0+\sum_{j=1}^n A_j\cos(j\phi)\). Let \(P(z)=\sum_{j=0}^n p_j z^j\) have real coefficients, allowing trailing zeros, and define \(d_j=\sum_i p_i p_{i+j}\). Then \(V(re^{i\phi})<H\) everywhere if
\[
H-A_0-d_0-\sum_{j=1}^n|A_j+2d_j|>0.
\]

The factorization of the modulus gives the constant \(\log\max(r,|\zeta|)\) plus \(\log|1-qa e^{i\phi}|\). The identity \(|1-qw|^2=q(q+q^{-1}-2\Re w)\), with \(q+q^{-1}\le s+s^{-1}\) and \(|w|=1\), proves the clipping error \(\tfrac12\log(q/s)\). It also covers the singular case by taking the log of a zero modulus as \(-\infty\). The power series for the clipped logarithm converges absolutely, and its tail is bounded above by \(\sum_{j>n}s^j/j\le s^{n+1}/((n+1)(1-s))\). Conjugate roots cancel the sine terms. Subtracting the cosine majorant from \(H\) gives \(|P(e^{i\phi})|^2\) plus the residual whose lower bound is the displayed test. Squared modulus is nonnegative, so any real witness satisfying the test suffices.

I checked the hypotheses for all 71 witnesses. The auxiliaries have real integer coefficients, positive weights and complete validated root lists, and the radii are positive. Each truncation covers every row harmonic and each witness degree. The cutoffs range from \(97/100\) to \(997/1000\) and the degrees from 380 to 4,100. The stored coefficients are integers scaled by \(10^{12}\). I recomputed the majorants at 320 bits using real parts of complex powers and recomputed the autocorrelations by exact integer multiplication. All residuals are positive. The smallest is \(1.45253314870342659\ldots\times10^{-6}\), at row 23, cap index 1 (zero-based), the unit circle with height \(0.239318431219\), \(c=99/100\) and \(n=1200\). [Fourier verifier](../fourier.py) · [Witness generator](../whole_caps.py)

| Rows | Zero-based indices with a Fourier witness |
|---|---|
| 1–3 | None |
| 4–5 | 0 |
| 6 | 0–2 |
| 7–17 | 0–1 |
| 18–22 | 0–2 |
| 23–25 | 0–3 |
| 26 | 0–4 |
| 27–29 | 0–3 |

This is a new way to verify a circle bound in the same analytic argument. Thinning the radial mesh uses the reference’s annulus interpolation on a longer strip. Subtract the affine chord in \(-\log|z|\), which is harmonic on the annulus, then apply the subharmonic maximum principle. Each longer strip must still pass (6), and it does.

## Priced factors and arithmetic

`price.py` searches for integer polynomials with small values on sampled active circle constraints using LLL. `optimize.py` and `assemble.py` propose the fitted rational data. The proof uses the following norm identity. If \(Q\in\mathbb Z[z]\) has no irreducible factor equal to the minimal polynomial of \(\beta=\operatorname{sgn}(Z)a^m\) up to a nonzero scalar, then \(\operatorname{Norm}_{\mathbb Q(a)/\mathbb Q}Q(\beta)\) is a nonzero integer. Thus \(\sum_i\log|Q(\beta_i)|\ge0\). Positive rational weights preserve the inequality.

For the factor test, the minimal polynomial of the unit \(\beta\) is monic with constant term \(\pm1\). Its degree is at least \(d/m\) since \(a\) solves a polynomial of degree \(m\) over \(\mathbb Q(\beta)\). Each conjugate of \(\beta\) occurs with the same multiplicity \(d/e\) in the list \((\beta_i)\). The direct-minus-inverse trace must therefore be nonzero, since multiplying it by \(d/e\) gives \(m|Z|\). A root strictly above \(e^{CU}\) is impossible by the trial house. The five reference tests use degree, leading coefficient, constant term, trace and house. With this order, my audit assigned 131 occurrences to closed degree, six to leading coefficient, 94 to constant term, 65 to trace, 447 to house, and one to open degree. The smallest house slack assigned this way exceeds \(0.00034472\), for \(z^6-z^5+z^4+1\) on row 18 at \(U=33/125\). [Reference exclusion predicate](../../consolidated/model.py#L25) · [Pricing script](../price.py) · [Assembly script](../assemble.py)

All 74 distinct active auxiliaries are primitive with positive leading coefficient and irreducible over \(\mathbb Q\), by exact content and SymPy factorization tests. Of these, 56 are in the frozen 114-polynomial pool and 18 are new. The table identifies every new active polynomial by its descending coefficients. A numerical entry is a rounded-down lower bound for its house minus \(e^{CU_{\max}}\), certified with 320-bit Arb root enclosures. Using the largest \(U\) of its occurrences verifies its house exclusion on every listed row.

| Descending coefficients | Rows | Exclusion or house slack |
|---|---|---|
| `1,-2,2,-1,1` | 29 | \(>0.16131\) |
| `1,0,0,0,1` | 3–5 | \(4U\le 1919/2500<1\). The traces are both zero as well. |
| `1,-3,5,-5,4,-2,0,1` | 27 | \(>0.16725\) |
| `1,-3,5,-5,4,-2,1,-1,1` | 1–2 | \(>0.25416\) |
| `1,-3,5,-6,6,-4,2,-1,0,1` | 28–29 | \(>0.08994\) |
| `1,-3,5,-6,6,-5,4,-3,2,-1,1` | 22–29 | \(>0.04372\) |
| `1,-3,5,-6,7,-7,7,-7,6,-3,1` | 4–5 | \(>0.15162\) |
| `1,-3,5,-5,3,1,-4,5,-4,3,-1` | 28–29 | \(>0.03355\) |
| `1,-3,6,-9,11,-11,10,-8,5,-2,1` | 24–29 | \(>0.07667\) |
| `1,-3,5,-5,2,4,-9,11,-10,8,-6,5,-3,1` | 6–8 | \(>0.15367\) |
| `1,-3,6,-9,12,-14,16,-16,14,-10,6,-3,2,-1` | 6–18 | \(>0.0012169\), at \(U=33/125\) |
| `1,-4,9,-15,21,-25,26,-23,16,-7,1,1,0,-1,1` | 7–24 | \(>0.03822\) |
| `1,-4,9,-14,17,-16,12,-7,3,0,-1,1,0,-1,1` | 6–29 | \(>0.05225\) |
| `1,-4,9,-14,17,-16,12,-7,3,1,-4,6,-6,4,-1` | 6–16 | \(>0.07561\) |
| `1,-4,10,-19,30,-40,47,-48,43,-34,25,-17,11,-6,2` | 19–20 | Constant term \(2\) |
| `1,-4,9,-14,17,-16,12,-6,0,4,-3,-1,5,-6,4,-1` | 19–22 | \(>0.04290\) |
| `1,-5,14,-27,40,-46,42,-30,18,-11,12,-16,20,-21,21,-18,14,-8,3` | 6–12 | Constant term \(3\) |
| `1,-5,15,-33,59,-88,113,-126,124,-108,86,-64,48,-38,33,-28,23,-16,10,-6,4,-2,1,-1` | 27 | \(>0.05708\) |

All 18 appear in [priced-pool.json](../priced-pool.json). I checked that all 32 entries in that pool are primitive and irreducible. Fourteen have zero occurrences in the final cover. The proof uses the norm and exclusion checks, so it requires no certificate of reduced cost or LP optimality.

## Independent minima of (7)

I implemented (7) directly from the displayed formulas, with \(K=(e^v-e^{-v})/u\), and used Arb power series at 320 bits to enclose the derivative of each endpoint branch on rational subintervals. Each used harmonic satisfies \(jU<L\), so \(W(ju)=1-hju(1-ju/L)\) is smooth there. When the derivative has a fixed sign, the interval minimum is attained at the corresponding endpoint. Otherwise, at midpoint \(u_0\) with half-width \(\delta\), I used the lower endpoint of \(G(u_0)-\delta\sup|G'|\), bisecting wherever needed. Point evaluations gave upper bounds. I evaluated both branches on all 29 rows to identify the global tightest row. The table gives five outward enclosures and the smaller branch’s location.

| Row and interval | Recorded lower bound | Independent enclosure of \(\min (7)\) | Minimizer |
|---|---:|---|---|
| 1 \([1/9,27/200]\) | 0.000734909915 | \([9.92746830163135280947767,9.92746830163135280947769]\times10^{-4}\) | \(s=u\), \(0.1124344624169<u<0.1124344624170\) |
| 4 \([21/125,23/125]\) | 0.000059521309 | \([8.78576210874638525924510,8.78576210874638525924511]\times10^{-5}\) | \(s=u=21/125\) |
| 23 \([559/2000,2/7]\) | 0.000023324626 | \([3.58770992839499717487352,3.58770992839499717487354]\times10^{-5}\) | \(s=u=2/7\) |
| 26 \([5/17,38/125]\) | 0.000104966928 | \([1.61481325263742998176475,1.61481325263742998176476]\times10^{-4}\) | \(s=u=38/125\) |
| 29 \([81/250,1/3]\) | 0.001057971320 | \([1.31652869098533811360519,1.31652869098533811360520]\times10^{-3}\) | \(s=u=81/250\) |

In row 1, the derivative changes from negative to positive across the reported bracket, and the second derivative is positive on 64 closed cells covering the row. In the table’s order, the minima of the \(s=1-u\) branch exceed \(0.04132,\ 0.04703,\ 0.06445,\ 0.06615,\ 0.06994\), respectively. Row 4 is the second-tightest row by actual scalar minimum. The published floors are conservative interval lower bounds.

The 65 original-interval comparisons concern the separate [margin-rows.json](../margin-rows.json) fits. I checked the pool and replayed the scalar, inward and cap tests at all 65 recorded floors. In [margin-comparison.csv](../margin-comparison.csv), 63 certified floors improve and two decrease. The exceptions are rows 34 and 48, with new floors \(0.000442310918\) and \(0.000338476669\), against frozen floors approximately \(0.000600199575\) and \(0.000416962724\). These comparisons are independent of the validity of the 29-row cover.

## Required fixes

1. Correct the cap routing in [README.md](../README.md#L5) and the `hybrid` reproduction description. Of 332 caps, 71 use Fourier witnesses, 11 pass the triangle bound, and 250 use the angular route and contribute the 45,559 hybrid Cayley cells. The 71 Fourier uses include 26 exterior circles, 24 unit circles and 21 strictly inward circles.
2. Repair the mathematical notation in [README.md](../README.md#L45). The Fourier section uses bare parentheses and square brackets in place of math delimiters. Line 53 contains a literal tab followed by `frac12` where the clipping correction should read \(\tfrac12\log(q/s)\). The correction enters the constant term of every clipped log majorant.

3. Clarify the last line of [verification.log](../verification.log). The 16,566-arc result covers 321 caps by angular subdivision and 11 by the triangle bound. The reference verifier’s all-angular check covers 332 caps in 16,588 arcs.

The 29-row data and numerical proof checks pass as submitted.
