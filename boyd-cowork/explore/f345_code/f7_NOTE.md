# f7_NOTE: soundness of f7_region.py (adaptive x-cells), fork 7, 12 Dec 2026, AI-only

f7_region.py differs from pipe.region in ONE respect: a failing x-cell is split in two (recursively, depth <= maxd)
instead of the whole check failing. Everything else (cell_B, qplus_m, sinh_up, R, schur_rig3.prove_box with
sub=True, cap=True, the 4 sinh x < 1 skip) is imported unchanged from pipe.py / schur_rig3.py.

Claim to be proved by a PROOF OK line for degrees d0..d1: for every s in [1/d1, 1/d0] (s = 1/d; d1 = inf means s >= 0)
and every x in [0, L0 (1 - k s)], and every m <= k, sig = +-1:  sup sig*I_m + B_m^sig < m  over the Schur data
compatible with the boxes (or the cap alternative / 4 sinh x < 1), as in BOYD-F345.md section 2.5.

Invariant (covering). The s-range is the union of ns closed s-cells [s1, s2]. For each s-cell, x-range [0, xtop]
with xtop = L0 (1 - k s1) >= L0 (1 - k s) for every s in the cell (1 - k s decreases in s), so it contains all
admissible x. [0, xtop] is the union of nx closed cells. check(cell) returns True only if
  (a) the cell passes for every (m, sig), or
  (b) depth < maxd and check(left half) and check(right half) both return True,
and the two halves [x1, xm], [xm, x2] cover [x1, x2]. By induction on depth, True means every point of the cell is
covered by a cell that passed in sense (a). The loop over cells stops at the first False, and PROOF OK is printed
only if no False occurred.

Invariant (bounds on a cell, any size). On a cell [s1, s2] x [x1, x2] (split or not):
- Certified bound lam x + L0 max(0, a(1 - k s) + s(k w0 + w1 x)): for fixed s it is convex in x (affine + max(0, affine)),
  for fixed x convex in s; a function convex in each variable separately attains its maximum over a rectangle at a
  vertex, so the max over the four corners (code: s in (s1, s2), x in (x1, x2)) bounds it on the whole cell.
  A certificate is used only if s2 * d0(cert) <= 1, i.e. every degree of the cell is >= d0(cert).
- Trivial bound 2 n shc_up(n L0 s2) x2: increasing in s and x, so the value at (s2, x2) bounds the cell.
- 2 m sinh x <= 2 m sinh_up(x2) (sinh increasing; sinh_up >= sinh on [0, 1)).
- Hence T = m - B_m^sig - 2 m sinh_up(x2) is a lower bound, on the whole cell, of the room left, and the box
  [-B_n^+, B_n^-] contains -O_n for every (s, x) in the cell. prove_box is called on [x1, x2] with that box.
- Skip rule 4 sinh_up(x2) < 1 implies 4 sinh x < 1 on the whole cell (Lemma S0).
None of these uses the cell size, so they hold verbatim on split cells.

Caches: f7_region.py keeps NO cache; every PROOF OK line is a full run. (So the rule "key caches by code + data" is
satisfied trivially.)

Certificates: a line "Arb-proved only" uses only certificates whose "proved" flag was set by pipe.py verify
(fverify.verify_cert, unchanged).
