# RECIP3 hand-over (reciprocal side, AI-only, 12 Dec 2026)

Output: `boyd-cowork/explore/BOYD-RECIP3.md`, code `boyd-cowork/explore/recip3_code/`. No existing file edited.

- s <= 0.748 step (`explore/BOYD-CONJ-H.md`, Theorem J_G): refereed, no error found; certificate recomputed in floating point (slack 0.0084 against Arb's 0.00735). Lean covers Theorem J only, not J_G.
- RECIP2 lemma: TRUE. General Lemma S: cap(K1 u K2) cap(K1 n K2) <= cap(K1) cap(K2); short proof (Green functions + Carleman).
- exp2 configurations: where the short cut system fails (+0.03 to +0.06), the long one is at -0.9 to -2.0. LOCAL and Cowork do not conflict.
- RECIP2 bound c >= pi/(3s + sqrt(20 s (2-s))) is correct given R4: open range 0.99203 < s < 1.
- NEW Theorem T (Haliste 1989 in place of the product bound): for s < 1, cos((pi - 3sc)/4) >= exp(-(5/8) s (2-s) c^2), so c >= 0.42521 > (3/2) log theta; for s = 1, c >= 0.52498. Conditional on R4 (Pritsker's method with arc cuts, AI-refereed only) and Haliste's theorem (second hand). If both hold, the reciprocal side of Boyd is closed. Margin 0.8 per cent: the needle and gap counts need a human check.
