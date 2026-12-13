Status: AI-only, unrefereed (12 Dec 2026). Lean file: `lean/GodelMonodromy/NeuroBoyd/Dictionary.lean`.

# Integer recurrent networks and Boyd's guess

## 1. Set-up

An integer linear recurrent network on n neurons is the map x(t+1) = W x(t) with W an n × n integer matrix (quantised weights, linear units). Write χ_W for its characteristic polynomial (monic, in Z[x], degree n). Its **modes** are the n complex roots of χ_W, with multiplicity. Its **growth rate** ρ(W) is the largest modulus of a mode (the house of χ_W, which equals the spectral radius). Its **entropy** is log M(χ_W), where M is the Mahler measure; by Lind–Yuzvinskii this is the topological entropy of the induced toral map [standard, not formalised]. A mode is **decaying** if |z| < 1 and **growing** if |z| > 1. For a mode z, the **sub-network** of z is the rational invariant subspace ker q(W), where q is the minimal polynomial of z. Its size is d = deg q ≤ n, and k is the number of decaying modes in it. These d and k are Boyd's d and k.

## 2. The dictionary (Lean, no `sorry`)

| # | Statement | Lean name |
|---|---|---|
| D1 | W has exactly n modes | `card_modes` |
| D2 | z is a mode ⟺ some complex state v ≠ 0 has W v = z v | `mem_modes_iff` |
| D3 | such an orbit grows exactly at rate \|z\|: ‖W^t v‖ = \|z\|^t ‖v‖ | `orbit_norm` |
| D4 | M(χ_W) = ∏ max(1, \|z\|) over the modes | `mahler_eq_prod` |
| D5 | M(χ_W) ≤ max(1, ρ)^u, where u is the number of growing modes | `mahler_le_pow_unstable` |
| D6 | **Decay forces growth.** If det W ≠ 0, a decaying mode forces a growing mode, because ∏\|z\| = \|det W\| is a positive integer | `decay_forces_growth` |
| D7 | **Kronecker dichotomy.** The following are equivalent: ρ(W) ≤ 1; every mode is 0 or a root of unity; (W(W^p − I))^n = 0 for some p > 0 | `kronecker_dichotomy` |
| D8 | **Time-irreversible modes force growth.** If a nonzero mode has a non-reciprocal minimal polynomial, then ρ(W)^{2n} ≥ 2 | `rho_pow_two_mul_ge_two` (uses He's theorem, Lean-proved in `SchinzelZassenhaus/He.lean`) |
| D9 | **Boyd, read for networks (conditional).** Assume BoydBound(c, d, k) for the (d, k) of some mode that is neither 0 nor a root of unity. Then ρ(W)^n ≥ c | `boyd_mode` |
| D10 | Assume BoydBound(c, d, k) for all d ≤ n, with c > 1. Then a network that is not eventually periodic (no p > 0 with (W(W^p − I))^n = 0) satisfies ρ(W)^n ≥ c | `boyd_rnn` |

BoydBound(c, d, k) is a Lean `Prop`. It says: every nonzero algebraic integer z that is not a root of unity, of degree d, with k conjugates inside the unit circle, has a conjugate β with |β|^d ≥ c. Boyd's guess is BoydBound(θ^{3/2}, d, k) for all d and k, where θ³ = θ + 1 and θ^{3/2} = 1.52470.

## 3. The neural theorem

**Theorem (quantised growth law).** Let W be an n × n integer matrix. Then exactly one of the following holds.
1. W is eventually periodic up to a unipotent part: (W(W^p − I))^n = 0 for some p > 0. Equivalently, ρ(W) ≤ 1 and every state has at most polynomial growth. **[Lean: D7]**
2. W grows exponentially. In that case:
   - (a) ρ(W)^{2n} ≥ 2 if the growing sub-network is time-irreversible, i.e. its minimal polynomial is non-reciprocal. **[Lean: D8, unconditional]**
   - (b) ρ(W)^n ≥ θ^{3/2} for every (d, k) at which Boyd's guess is established. **[Lean: D9/D10, conditional; the status of each (d, k) is below]**

In words: an integer network cannot grow "a little". Over n steps it either returns to itself (up to a unipotent part), or it grows by a factor bounded away from 1 that depends only on n. The best possible factor is conjectured to be θ^{3/2} = 1.5247. This is sharp at n = 3: the companion matrix of x³ + x² − 1 has ρ³ = θ^{3/2} exactly [numerical check: roots 0.7549 and modulus 1.1509 (twice); 1.1509³ = 1.5247]. It is also sharp for every n = 3m, via x^{3m} + x^{2m} − 1.

**Status of the hypothesis BoydBound(θ^{3/2}, d, k)**, as stated in the project files. I did not re-verify any of these here; all are AI-only and unrefereed.

| (d, k) | Tier | Source |
|---|---|---|
| non-units (\|χ(0)\| ≥ 2) | paper, trivial: house^d ≥ 2 | MERGED.md 1.1 |
| k ≥ d/3, all d | paper (cites Smyth 1971) | MERGED.md 1.2 |
| k = 1, all d | paper (cites the Pisot list) | MERGED.md 1.2 |
| d ≤ 6 | paper + literature | MERGED.md 1.1 |
| d ≤ 31 | **numerical**: exhaustive search with float pruning; survivors exact. Not a CERT proof | MERGED.md 1.1; cowork search |
| k = 2 (d ≥ 41), k = 3 (d ≥ 35), k = 4 (d ≥ 44–49), k = 5 (d ≥ 75–78, gaps listed in PLAYBOOK) | CERT (Arb certificates, unrefereed) | PLAYBOOK.md; BOYD-F345.md |
| reciprocal P, off-circle share s ≤ 0.748 | conditional (chart lemma C, Dimitrov's reduction) | MERGED.md 1.3 |

So the quantised growth law holds:
- unconditionally (Lean) in the non-reciprocal case, with the weaker constant √2 per n steps;
- at the CERT tier with the sharp constant θ^{3/2} whenever the growing sub-network has k ≤ 5 decaying modes in the ranges above;
- only at the numerical tier for n ≤ 31 in general.

## 4. What is new, and what is not

Each lemma D1–D8 is standard mathematics: Kronecker's theorem, Cayley–Hamilton, He's corollary. **New, as far as I know (AI search only, no literature check):** the statement of Boyd's guess as a quantised growth law for integer recurrent networks (D9/D10), and its formal proof that reduces the network statement to the polynomial one, together with the dichotomy "eventually periodic, or growth ≥ c per n steps". Novelty in the neuroscience literature was not checked; treat it as a reformulation.

## 5. Obstruction

The network theorem is only as strong as BoydBound. The open wedge (roughly d/38 < k < 0.29 d) is exactly the networks whose growing sub-network has a moderate fraction of decaying modes. The network reading adds no new inequality there. The analogies in the second prompt (trapped versus leaking modes) did not produce one either.
