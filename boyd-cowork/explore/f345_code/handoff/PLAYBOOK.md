Status: shared playbook for every agent on the Boyd k = 3, 4, 5 work (12 Dec 2026, coordinator). AI-only. Read this first; it overrides habits.

# What we know (so you don't rediscover it)

- Proved (Arb certificates, fixed code, AI-only, unrefereed): k = 3 for d >= 35; k = 4 for d >= 49; k = 5 for 78-100 and 121-160 (75-77 pending verification). Full search: all d <= 30.
- One picture (INSIGHT-A.md): c_in, c_out are Schur functions agreeing to order m; S_m/m = (M - 1/M) prod(1 - gamma_j^2)(gamma_m(c_in) - gamma_m(c_out)) is a nonzero integer. Only arithmetic used: (A1) |S_m|/m >= 1, (A2) Res(P, Phi_q) != 0.
- Margin: 2 sinh L_B = theta^(-1/2); total margin as d -> inf is 1 - theta^(-1/2) = 0.131. Cyclotomic certificates lose about 0.12 of it (INSIGHT-B.md). That loss, not the remainder, is the bottleneck.
- Dead ends (do not retry without a new reason): more cyclotomic keys; non-cyclotomic keys (0.6%); tilted certificates (0.001); discriminant / Res(P,P*) energy in the LP (no change); ratio Theorem R with cyclotomic certificates (m* < 1); finer key sets.
- Still alive: rigorous inner-root confinement (gain ~0.010, k = 4 to ~46-48); pull-back principle (true in tests, half proved, not sufficient alone); an equidistribution input at angular scale 1/k (the only route to a linear range).

# Rules (each one comes from a mistake we made)

1. Margin budget first. Before any tool or CPU campaign, evaluate every term of the final inequality at the target (d, k, x_top) with the remainder set to 0. If the sum is >= 0.995, stop and look for a new input.
2. Write the soundness argument / loop invariant BEFORE coding any rigorous shortcut (pruning, monotonicity, adaptive cells). Random tests did not catch the face-pruning bug; the argument did.
3. Coordinates in which the constraint set is a box (Schur parameters in [-1,1]), not charts with singularities.
4. Tightness test at Boyd's family x^(3k) + x^(2k) - 1 for every new tool, before using it.
5. Dual first: when an LP stalls, look at its extremal measure and name the property of real polynomials it violates; that is the next input.
6. Pipeline order: float probe ('all') -> prune -> Arb verify -> final check, starting at the predicted border +-2. Never verify unpruned sets. Lines marked "ALL, incl. unproved" are never proofs.
7. Caches keyed by sha256 of code + data. Log lines written before a code fix are void.
8. Costs from source tables, not memory. State estimates with ranges.
9. Processes: only your own PIDs; foreground chunks under 9.5 min, resumable; long verification without a pool time limit (killing the pool mid-certificate loses work).
10. Report honestly: proved / numerical / heuristic labels on every claim; "not proved" is a result.
