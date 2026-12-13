Status: AI-only, unrefereed (12 Dec 2026). "Mathematically exact neuroscience" with the Boyd toolchain.

| Stage | Result | Tier | Files |
|---|---|---|---|
| 1 | Dictionary for integer recurrent networks: n modes, orbit growth \|z\|^t, M = ∏ max(1,\|z\|), decay forces growth, Kronecker dichotomy (non-expanding ⟺ eventually periodic) | Lean, no `sorry` | `lean/GodelMonodromy/NeuroBoyd/Dictionary.lean`, `STAGE1-NOTE.md` |
| 1 | Time-irreversible growing mode ⇒ ρ^{2n} ≥ 2 | Lean (via He's theorem, Lean-proved) | same |
| 1 | Quantised growth law: not eventually periodic ⇒ ρ^n ≥ θ^{3/2} | Lean reduction, CONDITIONAL on BoydBound(d, k); the (d, k) status table is in the note | same |
| 2 | Ring attractor bump: stable ⟺ exists, for all half-widths a ∈ (0, π) | paper + Lean algebra | `lean/GodelMonodromy/NeuroBoyd/RingBump.lean`, `STAGE2-NOTE.md` |
| 2 | Uniform spectral gap ≥ 0.38·I0/A on a ∈ [0.78, 2.36], I0/A ∈ (0, 1] | CERT (`PROOF OK`, 19-line spec) | `stage2/spec_ring.py` |
| 2 | Data comparison (head-direction recordings) | NOT DONE: download not yet authorised | — |
| 3 | Equivariant networks: zeta = ∏ L-factors (Frobenius); Q-realisable G ⇒ ρ^{d_max} ≥ c | paper (classical + Lean D9) | `STAGE3-NOTE.md` |
| 3 | S_4: factor degrees ≤ 3 checked; smallest growth found ρ³ = 2√2 | NUM | `stage3/sym_growth.py` |
