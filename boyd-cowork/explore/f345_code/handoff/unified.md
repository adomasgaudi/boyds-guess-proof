# Handoff: unified Boyd checker (12 Dec 2026, AI-only)

Folder: boyd-cowork/explore/unified/. Nothing old was edited. Nothing is running (no background processes started).

## Design
- One engine (`engine.py`, 64 lines): `prove(enc, lo, hi, contract, weight)` = stack of rational boxes; a box is closed only if `contract` proves it has no feasible point or `enc` proves f < c on it; otherwise contract (to a sub-box keeping all feasible points) and bisect. Never replaces a box by a face (the schur_rig v1-v3 lesson). Includes a Jet (forward-mode AD on Arb balls) and `mean_value_up`. Soundness invariant written first, in unified/README.md section 1.
- Specs are short files calling the engine.

## Written and tested
- `README.md`: invariant + covering argument for adaptive region cells; reproduction table still empty.
- `spec_cert.py` (26 lines): (C0)-(C2) of a certificate for all theta; constants re-proved in Arb. Test: certificates 0 and 30 of f_code/certs/k2_d41.json PROVED (10135 / 24747 boxes, 9 s / 31 s, same counts as fverify); two damaged certificates (a, w0 lowered by 1/1000; sig flipped) correctly NOT proved.
- `spec_schur.py` (75 lines): rigorous Schur remainder m <= 5 in the chart (x, gamma_1..gamma_{m-2}), last parameter eliminated in closed form (end points of J(v), or the vertex when D < 0; if the vertex is proved outside J only the nearer end), contraction with outward rounding, cap rule. No face-monotonicity step (dropped for soundness and simplicity; speed is still fine).
- `test_schur.py` (19 lines): for m = 3, 4, 5 it proves float sup + 0.002 m and does NOT prove float sup - 0.002 m (8 cases, including a box at the feasibility boundary); at Boyd's family (zero box) it proves remainder < +1e-6 and does not prove < -1e-6 (tight). Box counts similar to or lower than schur_rig3.

## Next steps
1. `spec_region.py` (~40 lines): port pipe.cell_B / bound / sinh_up / crude remainder / m = 1, 2 closed forms / Lemma S0 skip; generic adaptive x-cell splitting (as f7_region.py) with the covering argument of README section 2; cache keyed by sha256(code files) + task data.
2. Reproduce from empty caches every "Arb-proved only ... PROOF OK" line after the bug marker in f345_code/region.log (k = 3 d >= 35: 12 stages; k = 4 d >= 49: 8 stages; k = 5: 78-80, 81-84, 85-90, 91-100, 121-160), plus k = 2 (f_code/certs/k2_d41/31/27/24/22.json). Use the existing "proved" flags for the region runs; re-verify with spec_cert a sample (all 48 of k2_d41 at least), since re-verifying all ~700 certificates is about 12 CPU hours. Run as 3 single-process jobs over disjoint stage lists, in resumable chunks.
3. Fill the reproduction table; then optional: reciprocal-side spec (BOYD-CONJ-H Thm 3.2) and a wrapper for rigor_code search.
Estimated: region spec 30 min; reproduction 2-3 h wall on 3 cores (k = 5 stages dominate).

## Update (20:30): DONE
All final PROOF OK lines reproduced from empty caches with unified/ (engine 64 + specs 26/75/59 = 224 lines vs ~1,150 old). No disagreement. k = 2: all 112 certificates re-proved with spec_cert; k = 3/4/5: 20 sampled re-proved, other flags taken from the files. Table: unified/README.md section 6. Not done: reciprocal-side spec, rigor_code wrapper. Nothing running.
