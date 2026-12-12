Status: W9 IN PROGRESS (12 Dec 2026, one AI session, unrefereed). First save: main idea found on paper, NOT yet checked numerically. Boyd's conjecture is NOT proved.

Working notes (will be replaced by a clean write-up; kept here in case the session restarts).

Notation: P reciprocal, irreducible, monic, degree d, not cyclotomic, P_2 not a perfect square. c = d log(house). s = share of roots off the circle.
z = e^{-iw}, w = x + iy, |z| = e^y. J(z) = (z + 1/z)/2 = cos w.

1. J(E): circle arcs -> subintervals of [-1,1]; radial needle at angle phi with log-radii in [-L, L] -> arc of the hyperbola
   {cos(phi) cosh(y) - i sin(phi) sinh(y), |y| <= L} confocal with foci +-1, crossing [-1,1] at cos(phi) (degenerate: [1, cosh L] at phi = 0).
   In the w-plane: a 2 pi-periodic comb; upper half plane y > 0 = outside of the unit circle; needles = vertical segments x_k + i[0, L_k],
   sd/2 of height <= 2c/d (a^2-needles), sd/2 of height <= 4c/d (a^4-needles); 2(1-s)d switch points on the real line.
   u = g(J(z)) is harmonic in y > 0 minus needles, u = 0 on needles and on the Dirichlet arcs, du/dy = 0 on the other arcs (Neumann),
   u = y - gamma + o(1), gamma = log(2 cap J(E)). R4 says gamma_1 >= 0 and gamma_2 >= 0 for the two complementary systems.

2. KEY LEMMA (proved on paper): for closed S1, S2 in the unit circle with S1 u S2 = circle: cap(S1 n S2) <= cap(S1) cap(S2).
   Hence cap(S) <= prod over gaps of cos(gap/4).
   After uniformising the outside of (disc + needles): gamma_i <= gamma_D + sum over Neumann pieces j of system i of 2 log cos(pi omega_j / 2),
   gamma_D = log cap(disc + needles) (all-Dirichlet), omega_j = harmonic measure from infinity of piece j.
   gamma_D <= sum over needles of 2 log cosh(L_k/2) (Brownian subadditivity), needles carry harmonic measure <= sum (2/pi) gd(L_k/2).
   Result to be checked: c >= pi/(3s + sqrt(20 s (2-s))) for s < 1 and c >= pi/(3 + sqrt 10) at s = 1.
