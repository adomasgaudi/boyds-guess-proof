# Proximity, tail caps, and head coupling

## [P] The Boyd inequality

The [proof](proof.md) extends the strict trial bound through all \(d>3m\). On the final row the numerical checks are closed through \(u=1/3\), and the degree-three auxiliary factors are excluded by \(d/m>3\) for every polynomial to which that row applies. At \(d\le3m\), Smyth's bound and \(k\ge m\) give the Boyd bound directly. The resulting weak inequality holds for all nonreciprocal algebraic units. The final row uses the pointwise radial estimates and priced auxiliary factors. It uses the uniform degree argument to take its scalar bounds to \(u=1/3\).

## [P] A decreasing depth-tail cap

Equation (8) of the [proof](proof.md) bounds the normalized mass at depths \(w=-d\log|b|\ge A\). It comes from pointwise proximity, Poisson convolution, and reflected resultant energy. Its cutoff is independent of \(d\). Integrating the bound between any two cutoffs supplies linear inequalities for truncated-depth differences. Where its ratio parameter exceeds one, the cap decreases as \(A\) increases and is \(O(A^{-2})\) for fixed \(u=m/d>0\).

At \(u=24/125\), [witness.py](witness.py) certifies that the old deep mass \(10^{-8}\) exceeds the cap at \(A=10^7\), which is less than \(3.306\times10^{-14}\). The old pair \((x,M_\alpha)\) can still be reproduced by putting inside mass about \(0.0441193\) at depth \(7.72497\) and the remaining inside mass at depth \(10^{-9}\). The cap at that moderate depth is greater than \(0.4671\), and it increases at shallower depths where it is nontrivial. Thus this cap alone, projected onto the old \((x,M_\alpha)\) budgets, leaves that corner feasible. The cap-only run retains the previous uniform slope \(10000/1919\).

## [P] Joint depth costs and circle caps

The common Schur jet gives \(-\log|H(b)|\ge\log\cosh(uw)\) at every inside root. The Green contribution can be tested with any nonnegative inward weight. A test is linear in the inward measure and the paired inside–outside measure. The product constraint ties the latter to the original marginals. The proof uses the unweighted sum with a depth-varying conversion from Green potential to direct resultant and Fejér costs. It also retains the individual diagonal and prices inward roots on separate fixed circles. These changes apply on a continuous range of \(u\) and use only finitely many checked cap values and exact factor exclusions.

## [P] Slope-four witness for the original pool and head coupling

The data in [witness.json](witness.json) are symmetric in angle, have exact unit-product mean and were checked with Arb. The base rings mix a rational atomic measure and a \(10^{-5}\) Haar share. The added mass \(10^{-8}\) is at powered radius \(\delta=e^{-500}\). Let \(D_j\) be the base rings' positive-minus-inverse moment. Give the deep ring Fourier coefficients \((u(-1)^{j+1}-D_j)/(\delta^j-\delta^{-j})\) for \(j\ge1\), with zeroth coefficient \(10^{-8}\). The geometric bound in the verifier proves positivity for all harmonics. In a uniform \(m\)-fold lift, this specifies the formal unnormalized quotient \(1+z^m\). There is no lower-index head by equation (5) of the proof.

The projected weighted budget uses the individual inside radial penalties, the added cross Fejér cost, and the complete harmonic sum with a rigorous geometric tail. It allows a coefficient surplus over \(0.00116\). Substituting the head from the actual lifted root moments gives a deficit larger than \(0.00994\). The strengthened pointwise inequality fails on the deep ring by more than \(498.99\) log units. The witness passes the decreasing tail cap, all checked auxiliary logarithms, and the bare logarithmic resultant kernel. It is a witness for the projected inequalities with a free head. The empirical Green pair constraint and the exact head each reject it.

## [N] Endpoint ablations

The table gives numerical fitting margins in coefficient units. A positive entry is a candidate for interval certification. The no-proximity column retains the individual diagonals and full radial circle pricing. The original pointwise column uses \((uw-\log 2)_+\) and the depth-varying direct cross multiplier. The strengthened column uses \(\log\cosh(uw)\) and cross Fejér as well. Grid resolutions vary between the exploratory files.

| Slope | No proximity | Original pointwise | Strengthened |
|---:|---:|---:|---:|
| 5.2 | +0.002160 | +0.004490 | positive |
| 5 | +0.000966 | +0.003149 | +0.00545 |
| 4.5 | -0.001907 | -0.000125 | +0.00226 |
| 4 | -0.004891 | -0.003832 | -0.00140 |

Pricing integer combinations and lattice vectors on the active support overcomes the slope-four deficit. A second round of pricing at slope \(77/20\) preserves positive margins through the remaining interval. At \(u=1/3\), the fit with the closed endpoint exclusions has a deficit of about \(0.00968\). With degree-three factors allowed on the open actual domain \(u<1/3\), the same endpoint scalar fit has surplus about \(0.00603\). The closed endpoint is sharp for Boyd's bound, as verified on \(z^3+z^2-1\). Its exact equality rules out the stronger strict trial bound at \(d=3m\).

With both priced pools, the slope-four numerical margin is about \(-0.00388\) without proximity and \(-0.00208\) with the original pointwise bound. At the final open endpoint those ablations give \(-0.000461\) and \(+0.00126\), respectively. The strengthened pointwise term gives additional room for the interval proofs, especially around slope four. The uniform certificate keeps the weighted head estimate. Exact head substitution supplies the independent witness rejection above.

## [DEAD] Limits of the averaged depth cost

A scalar radial penalty charges the required Green expense as though it occurred. It leaves out the upper bound imposed by the positions of the actual outside roots. The slope-four witness allocates a small mass budget to its deep component, passes the tail cap, and still has far too little Green potential there. The exact pointwise Green test and the head equality each distinguish it.
