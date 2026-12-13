Status: AI-only, unrefereed (12 Dec 2026). Exploratory. Files: `neuro/stage3/sym_growth.py`.

# Symmetric integer networks: L-factorisation and a symmetry-sharpened growth law

## 1. Set-up

Let G be a finite group and w : G → Z a kernel. The G-equivariant network on |G| neurons has weights W[g, h] = w(g⁻¹h), i.e. W = Σ_g w(g) R(g) with R the regular representation. A ring attractor is G = Z_N. For each irreducible representation ρ, write ŵ(ρ) = Σ_g w(g) ρ(g), a d_ρ × d_ρ matrix.

## 2. Results

**Theorem 3.1 (paper; classical: Frobenius' group determinant).** The network's dynamical zeta function factorises into L-factors, one per irreducible representation:

  ζ_W(x) := 1/det(I − xW) = exp( Σ_{t ≥ 1} tr(W^t) x^t / t ) = ∏_ρ L(x, ρ)^{d_ρ},   with L(x, ρ) = det(I − x ŵ(ρ))^{−1}.

tr(W^t) is a weighted count of closed walks of length t (the "task invariants" side). The L-factors carry the spectrum (the "learned code" side). This has exactly the shape of the Dedekind zeta function as a product of Artin L-functions with exponent dim ρ. *It is a formal analogy, not a Langlands-type correspondence:* both sides are determined by the same finite data.

**Theorem 3.2 (paper; uses Stage 1 D9 in Lean).** Suppose every irreducible representation of G is realisable over Q. Examples: the symmetric groups S_m and the Weyl groups. Then, for an integer kernel w, every mode of W has algebraic degree at most d_max(G) := max_ρ d_ρ.

Proof sketch. A Q-representation of a finite group preserves a Z-lattice, so in a suitable basis ŵ(ρ) is an integer d_ρ × d_ρ matrix. Each mode is a root of its monic integer characteristic polynomial.

Hence, by `boyd_mode` / `rho_pow_ge_of_conj` (Lean), if W is not eventually periodic:

  ρ(W)^{d_max} ≥ c   whenever BoydBound(c, d, k) holds for all d ≤ d_max.

For a cyclic ring Z_N, the rational irreducibles have dimension φ(m) for m | N. The same argument gives degree ≤ φ(N).

**Corollary 3.3 (paper + literature tier, via Boyd for d ≤ 6 in MERGED.md 1.1).**
- An S_4-equivariant integer network on 24 neurons that is not eventually periodic grows at least as fast as ρ ≥ θ^{1/2} = 1.1510 per step. A generic 24-neuron integer network is only conjectured to satisfy ρ ≥ θ^{1/16} = 1.0177.
- An 8-column integer ring (an insect-compass-like Z_8 ring; φ(8) = 4) has ρ ≥ θ^{3/8} = 1.111, against θ^{3/16} for a generic 8-neuron network.

Symmetry quantises growth more coarsely: d_max replaces n.

## 3. Numerical checks (NUM)

`sym_growth.py`:
- Exact check: for random integer kernels on S_4, every irreducible factor of χ_W over Z has degree ≤ 3. Observed factor degrees: [1×5, 2×5, 3×3], [1×24], [1×2, 2×2, 3×6].
- Search over sparse kernels (1–4 entries of ±1, 20,000 random trials), with the top factor certified exactly: the smallest non-periodic growth found is ρ³ = 2√2 = 2.828 (x² ± 2, x² − 2x + 2). That is 1.86 times the bound θ^{3/2}. **Whether θ^{3/2} is attained inside the S_4 class is open.** Wedderburn surjectivity of Q[S_4] → M_3(Q) does not imply that the companion matrix of x³ + x² − 1 lies in the image of Z[S_4].

## 4. Conjecture (stated, not tested on trained models)

**Conjecture 3.4 (C).** A network trained to compose elements of a finite group G develops an effective recurrent operator whose dominant L-factors are those of a faithful irreducible of minimal dimension. Empirical support for the representation part is in the grokking/universality literature (cyclic groups; Chughtai et al. 2023 for S_5), read second hand. Not tested here: torch is not installed in this environment, and a trained-model test was out of time budget.

## 5. Honest obstruction

- The non-abelian step yields a clean, provable gain in the *degree* (d_max instead of n), and therefore in the guaranteed growth.
- The "L-function" correspondence is exact but formal (Frobenius).
- A genuinely Langlands-like statement would need two independent sides: for example, a learned spectrum on one side and arithmetic invariants of the task on the other, linked by a non-trivial reciprocity. Nothing here supplies that, and no open conjecture was reached in a form whose special case the brain "needs".
