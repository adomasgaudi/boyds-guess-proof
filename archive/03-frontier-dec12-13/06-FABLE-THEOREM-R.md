# Thread 6 — Fable A, Fable B, Theorem R and the K4R executor (13 Dec 08:30 →)

AI-only, unrefereed. **Nothing in this thread is proved by machine yet**: Theorem R is a paper theorem conditional on certificate inputs; K4R's log lines so far are probes. Times local (UTC+2).

> **Name clash.** "Theorem R" in this thread is **Fable B's rigidity theorem for the row m = k = 4** ([FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §2). Older project files use "Theorem R" for a different, earlier sup-norm result (e.g. K4-BRIEF's dead end "Theorem R with cyclotomic certificates"; FABLE-A dead end D3 "Sup-norm route (Theorem R)"; the segment table's "Theorems L, L2, R and U" for 6 ≤ k < d/3, `COORD 06:26Z`). They are not the same theorem.

## 1. Why the Fable agents were launched

13 Dec 08:30, owner: "And use 2 new fable agents to try to tackle k4 to proove it compeltely not by force but by new insight" (`COORD 06:30Z`). The coordinator wrote two briefs with the same facts (proved d ≤ 31 and ≥ 44; open 32–43; architecture; dead ends) and two angles:
- **Fable A — structural/analytic**: "Find a uniform argument that covers all d ≥ 32 at once"; suggested directions: sharp coupled inequality; extremal principle (worst case induced, k = 4 → k = 1 at d/4); Ronkin convexity + echo identity; variational argument on the dual LP measure.
- **Fable B — arithmetic/algebraic**: "Find a new arithmetic input strong enough to close 32 ≤ d ≤ 43"; suggested: Dimitrov-style integrality of √(P_2P_4); Hankel/Kronecker determinants (Pólya–Carlson); twists P(iz), P(z)P(−z); joint resultant constraints or capacity.
Both: "Be honest. Small float … sanity checks (seconds, at most 1 core) are allowed to kill ideas fast." Model: both ran on `claude-fable-5-2` (every assistant message in their transcripts carries that model id; OPUC and the referee ran on `claude-opus-5-5`). Their thinking blocks are empty (redacted), so the record is their md files and final messages.

## 2. Fable A (09:05): NOT PROVED — structure, two conjectures, nine dead ends

Source: [FABLE-A.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-A.md).

**Verdict in its own words (§0):**
1. "The gap cannot be closed by an argument that uses the degree only through 'τ < L/32 and x < L'." Because of Theorem 2, a d-uniform argument is a classification of polynomials with four roots inside and small house, of every degree at once; that exists for k = 1 (the five Pisot numbers below θ^(3/2)), not for k = 4.
2. "The right d-free statement is Strong Boyd."
3. "The limit d → ∞ is completely arithmetic."
4. "Every analytic route I tried reduces to one quantity: the frequency-4 Fourier coefficient of the outside-root angles (O_4), with about 30 roots. Only arithmetic bounds it."
5. "The practical route to 32–43 remains K4-OPUC section 7."

**Proved on paper:**
- **Lemma 1 (window facts) [P]**: for M(P) < φ: |a_m| = 1; if m = k then a_k = σ and γ_k(c_out) = σ(1 − 1/(2 sinh x · Π)); so a counterexample with m = k has |γ_k(c_out)| > θ^(1/2) − 1 with sign −σ. Checks: x¹² + x⁸ − 1 gives γ_4(c_out) = 1/θ.
- **Theorem 2 (the integer series is exact) [P]**: two real Blaschke products h, g with h(0) = g(0) > 0 have h/g ∈ ℤ⟦z⟧ iff they come from a monic integer unit polynomial P (h/g = εP/P*). Consequence: all arithmetic used anywhere (resultants, unit masses, discriminant, parity) follows from "f ∈ ℤ⟦z⟧ with all its coefficients"; the method uses one coefficient (a_m) plus (A2), and "the certificate loss is the price of the coefficients a_n, n > m, that are not used."
- **Theorem 3 [P-cite]**: dropping "c_out is inner" creates only sub-reciprocal pairs (U, V), |V| ≤ |U| on the circle — accumulation points of genuine polynomials (Salem–Pisot rationality, Cantor; recalled from memory, not re-read).
- **Theorem 4 [P-cite]**: limits d → ∞ of counterexample-like sequences are pairs (A, Q), Q cyclotomic, |Q| ≤ |A|, limiting density log|A/Q|/2π.
- Lemmas 5–7: top-slice lattice for the Schur parameters; positive form of the echo identity; agreement with 1 + a z^m bounded by the degree.

**Conjectures with float evidence:**
- **Strong Boyd (SB)**: M(P)·house(P)^k ≥ θ^(3/2), i.e. x + kτ ≥ L. Implies Boyd for every d; d-free; tight exactly at Boyd's family. Float: all {−1, 0, 1} polynomials of degree ≤ 13: minimum (x + kτ)/L = 1.0000 exactly at (d, k) = (3, 1), (6, 2), (9, 3), (12, 4), ≥ 1.142 elsewhere. k = 1 is a theorem via Dufresnoy–Pisot [P-cite]. The variant with the first index m instead of k is **false** (0.896 at (13, 4); x^n + x + 1).
- **J∞**: every limit pair with ≥ 1 inside root has M(A) ≥ φ (golden ratio), equality only for cyclotomic multiples of 1 ± z^j − z^(2j). 27,370 hits, none below φ. If true, "integrality alone settles the d → ∞ limit" with no equidistribution input.

**Routes** (§4): A — SB by pull-back (no transfer mechanism found); **B — a degree-free Schur tree of index 4** over integer sequences (how k = 1 is proved in Lean; ≤ 2 integer choices per level; finiteness is a conjecture; nothing run; cheapest test: the symmetric sector γ = 0, kill rule node growth > 1.3 per level); C — stage certificates (K4-OPUC §7). One-sentence requirement: |Σ cos 4θ_j| ≲ 0.28N–0.33N for ~30 outside angles, which only finer arithmetic can force on clustered configurations.

**Small lever A3** (individual integrality of power sums s_n, not just s_n − s_(−n)): valid, new, worth ~0.002 at d = 32 and ~0.0006 at d = 41 [H, hand estimate].

**Dead ends D1–D9** (reasons in [DEAD-ENDS.md](DEAD-ENDS.md)): x + mτ ≥ L; Dimitrov's hedgehog (constant 2^(1/4), too weak); sharpened sup-norm route; Frobenius P_4; L² Parseval echo; Ronkin convexity (no convexity for n ≥ 1 modes); classify all units with M < θ^(3/2) (infinite for k ≥ 2); effective compactness; closed-form inside bound (fails by 4 % at |γ| = 0.05).

## 3. Fable B (09:14, revised 09:38): Theorem R

Source: [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md); code `lean-team/phase2/fableB_code/` (numpy, < 10 s per run).

**The move, in its own words (§0):** "The current proof asks: 'can the first nonzero coefficient a_m of f = εP/P* be a nonzero integer?' … For m = k = 4 the best bound is 1.007 at d = 41, so the method fails by under 1 %. This note stops fighting that inequality. It accepts a_4 = ±1 and asks what the next integers a_5, a_6, a_7, a_8 can be."

**Ingredients** (§2):
- Lemma 1 [P-ref]: in the window 4 sinh x ≤ 1.568 < 2, so |a_m| = 1.
- Lemma 2 (structure for m = k) [P-ref, BOYD-WEDGE R2 + BOYD-JK]: εP − P* = a_k z^k C̃ with C a squarefree product of cyclotomic polynomials of degree N = d − 2k; Ψ = (f + 1)/(f − 1) = L + H, L a Laurent polynomial, H = Σ m_ζ (ζ + z)/(ζ − z) with all masses m_ζ > 0. Known in the project, "never used in the window".
- Lemma 3 (dictionary) [P]: all l_i even integers, all moments μ_i integers, m_0 = Σ m_ζ an odd positive integer.
- **Lemma 4 (second quantum) [P, new]**: if a_5 = a_6 = a_7 = 0 then L is pure and m_0 = 1 − 2a_8 = −S_8/4, so a_8 ≤ 0 and S_8 ∈ {−4, −12, −20, …}.
- Lemma 5 (rigidity at m_0 = 1) [P-ref, BOYD-JK Thm 2″]: then P = (z^N − c)A(z) − c′z^k; with Lemma 4, the five-term family (z^N − c)(z⁸ − 1) − c′z⁴.
- **Lemma 6 (five-term kill) [P, by hand, new]**: for N ≥ 24 and x ≤ 0.3826 every inside root has depth > x_top/4, contradicting Σ t_i = x. (First version used a bisection; the revision is "a clean hand proof".)

**Theorem R** [P, conditional on CERT and REG]: fix 33 ≤ d ≤ 43, k = 4, cover [asinh(1/4), x_top] by x-cells. CERT: per cell and n = 1..8, certified bounds −β_n^− ≤ O_n ≤ β_n^+. REG: on the region R_c (inside moments compatible with the n ≤ 3 bounds and with S_4 = ±4), |I_n| < n − β_n for n = 5, 6, 7 and I_8 > −12 + β_8^−. Then **no admissible P of degree d with k = 4 has first index m = 4**. Proof: a_5 = a_6 = a_7 = 0 by |S_n| < n; m_0 = 1 by S_8 > −12; then Lemmas 5 and 6.

**The pull-back point is dead on paper (§3) [P]:** at g = 0 (where the coupled LP is stuck at 0.983–0.992) trivial bounds give |S_n| ≤ 0.766n for n = 5, 6, 7 and Cauchy–Schwarz gives S_8 ≥ −11.07 (d = 32) … −11.89 (d = 43); a second proof of m_0 = 1 via Jensen and |μ_4| ≤ m_0 − 1 has a 19 % margin. Side fact: Harnack alone gives m_0 ≤ Φ(v) with Φ = 1 exactly at v = 1/θ (Boyd) and Φ = 3 exactly at the Pisot number 1.46557 of x³ − x² − 1.

**Float test and correction.** The coordinator sent Theorem R to the test agent at 09:14; it passed (B_n/n ≤ 0.39 vs 0.45 kill line; max |S_n|/n 0.787; S_8 ≥ −9.55), with one correction: fixed region inputs fail below 0.96 top, so the revision states Theorem R with x-dependent inputs ([05-FLOAT-TESTS.md](05-FLOAT-TESTS.md) §3). Coordinator to Fable B, 09:34: "Please turn this into a rigorous plan for k = 4, d = 33–43" (`COORD 07:34Z`).

**Rigorous plan (§6):** row m = 4 by Theorem R — 64 Lemma-5 certificates at one design degree d_0 = 33 (48 for n = 1..4 over 6 x-cells, 16 for n = 5..8), Arb-verified; REG as an interval B&B over x-cell × [−1, 1]³ with exact polynomials I_n (n ≤ 8) and a written loop invariant ("no monotonicity or face reduction is needed, which avoids the schur_rig3 pruning bug class"). Row m = 3 — existing pipeline for d = 37–43; confinement (Lemma A for the pencil m = k − 1) for d = 33–36. Rows m = 1, 2 — existing pipeline. Estimate ~20–25 CPU h on one core. "The m = 4 part, which is the row that fails today, is the cheapest." Main risk: m = 3 at d = 33–34 (float margin ~1 %).

**Open lemma for m = 3 (§5) [C]**: "signed rigidity" — with m = k − 1, a_4…a_5 = 0 and m_0 = 1, P lies in an explicit finite list; 214 such polynomials exist for d = 32..43, all with house^d ≥ 3.577 [N]; not proved.

**Fable B's own dead ends (§8):** Dimitrov/Pólya with a minimal cut system; other integer algebraic series; Hankel/Kronecker determinants (d × d one is ±Res(P, P*)); unit lattices and phase quantisation; p_n ∈ ℤ for both signs; Harnack alone; region-free exclusion of m_0 ≥ 3; Lemma 6 for general λ; positivity for m < k.

## 4. The K4R executor (from 09:40)

Launched 09:38 (`COORD 07:38Z`): "You execute the rigorous plan … A degree counts as done only when every step is Arb-verified, and you log a line … 'Arb-proved only … PROOF OK', in a NEW log file, K4R.log. Report honestly: if a kill rule fires, stop that branch." At most 3 cores; coordinate with OPUC.

Progress ([K4R.md](../../boyd-cowork/explore/f345_code/K4R.md), status "STARTED … Nothing proved yet"):
- Design exploration: d_0 = 33 certificates lose ~0.02 in B_4/4 at d = 43 vs d_0 = 43; `flp.design` is unbounded when x0 > L0(1 − 4s*), so design points must stay below their top.
- m = 4 certificate set designed: 88 certificates at d_0 = 33 (`k4R/certs_m4_d33.json`).
- Pre-check kill rules (6.1(d)): **not fired** (B_4/4 ≈ 0.35–0.36 at low x, below the line; region sweep with d_0 = 33 bounds at d = 43: worst |S_n|/n 0.792, min S_8 −9.59 vs kill lines 0.9 and −11).
- REG B&B written (`k4R_reg.py`, invariant at the top; I_1..I_8 tested on 200 points; g = 0 gives |I_4| = 8 sinh x and I_8 = −8 sinh 2x as in FABLE-B §3). First run with float certificates at d = 33, σ = +1: REG holds on the whole box (1.89 M boxes, ~35 min) — **not a proof**.
- Rows m ≤ 3 with per-degree float certificates: "PROOF-shape OK at d = 43, 42, 41, 34 and 33" — "better than FABLE-B 6.2 expected". Sanity test: raising every certificate's a by 0.03 at d = 33 makes it fail; +0.01 still passes, "so the m = 3 margin at d = 33 is small … but positive".
- [K4R.log](../../boyd-cowork/explore/f345_code/K4R.log) at 10:35–10:36: five lines "rows m=1..3 … (ALL, incl. unproved) : PROOF OK (rows m<=3)" for d = 43, 42, 41, 34, 33. By the project's rule these are probes, not proofs.

## 5. How the two Fable reports relate to the rest

- Fable A explains *why* OPUC's per-degree route is the practical one (Theorem 2: the method discards a_n for n > m) and Fable B *uses* exactly those discarded coefficients (a_5..a_8) — the two reports are complementary readings of the same Theorem 2 fact.
- Theorem R makes the binding row m = 4 "soft" (≈20 % margins instead of ≈1 %) but moves the difficulty to row m = 3, which OPUC also identified as the next wall ("staircase", [explain/OPUC-PICK-KEYS.md](../../boyd-cowork/explore/f345_code/explain/OPUC-PICK-KEYS.md)).
- Coordinator's assessment at 09:15: "the most promising new idea of the session" (`COORD 07:15Z`).
