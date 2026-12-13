Status: exploratory, BUILDS (13 Dec 2026, 01:10), statements only (no theorems). Full discussion: ../INSIGHTS.md §B2 and §v2.2.

# Explore/Covering: induction (Verschiebung) and base change (Frobenius)

**Paper paragraph.** The integer series f = εP/P* is a big Witt vector: f ∈ 1 + zℤ⟦z⟧, with ghost components S_n (the skew traces). Two operations act on it:
- **Induction** P(z) = Q(z^k) gives f_P(z) = f_Q(z^k). Its ghost components are k·S_{n/k}(Q) when k | n and 0 otherwise. Boyd's family x^{3k} + x^{2k} − 1 is induced from the cubic x³ + x² − 1.
- **Base change** P ↦ P_m = ∏(w − β^m) replaces every root by its m-th power. Its ghost components are S_n(P_m) = S_{nm}(P). This is the operation behind the proved certificate inequality B_m(d)/m ≤ B_1(d/m) (K4-PICK 3(i)).
- Base change after induction gives k copies: F_k V_k = k.

Under induction, the Mahler measure, house^degree and the inside fraction are invariant, and the first index and the inside count scale by k. So every clean lemma must be equivariant, which is a cheap test for graders. The pull-back principle asks whether extremals are always induced. The relaxation answers "no, by +0.0006" (PICK), and the integer problem is open.

**Names.** `expandSeries k g` (coefficients moved to multiples of k); `pushRoots m s` (roots raised to the power m).

**Claims.**
- `claim_expand_mul`, `claim_expand_isSchur`, `claim_expand_schurParam`: the Schur layer structure interleaves with zeros.
- `claim_recipRatio_expand`, `claim_skewTrace_expand`, `claim_firstIndex_expand`: induction on the integer series. This replaces v1's `claim_quantum_is_covering_degree`, which did not compile (ℤ/ℕ mismatch) and had the wrong shape.
- `claim_kIn_expand`, `claim_logMahler_expand`, `claim_boydIneq_expand`: now PROVED, by another agent, in `Explore/Induced.lean` (`kIn_expand`, `logMahler_expand`, `boydIneq_expand_iff`). The claims here are kept as the statement list and can be deleted once someone links them.
- `claim_skewPowerSum_pushRoots`, `claim_pushRoots_expand`: base change, and F_k V_k = k.
