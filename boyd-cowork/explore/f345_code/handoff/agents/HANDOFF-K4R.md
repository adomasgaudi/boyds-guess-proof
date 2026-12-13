Status: STOPPED on the owner's order (K4R agent, 13 Dec 2026, about 10:55). NOTHING PROVED YET: every K4R.log line so far is "ALL, incl. unproved". AI-only, unrefereed.

# Handoff: K4R (FABLE-B Theorem R plan for k = 4, d = 33..43)

Task: carry out lean-team/phase2/FABLE-B.md sections 2 and 6 (Theorem R for m = 4; rows m = 1, 2, 3). Progress notes are in f345_code/K4R.md. Proof lines go to f345_code/K4R.log.

## 1. Done (all float or float-certificate runs; none is a proof)

- **Certificates for m = 4** [N]: k4R/certs_m4_d33.json, 88 Lemma-5 certificates, d0 = 33.
  - n = 1..4, both signs, at x0 = 0.3826, 0.3774, 0.356, 0.345, 0.33, 0.31, 0.28, 0.25.
  - n = 5..8, both signs, at x0 = 0.3826, 0.345, 0.31.
  - Float-only backup: k4R/certs_m4_d33_float_backup.json.
- **Pre-checks of FABLE-B 6.1(d)** [N]. Neither kill rule fired.
  - Bounds table k4R/betatab.log: B_4/4 at x = 0.2475 and 0.75 top is about 0.36 and 0.35, against 1 − 2.04 sinh x = 0.49 and 0.41–0.43.
  - Sweep k4R/sweep_pre.log: worst |S_n|/n is 0.792 and min S_8 is −9.59, against the kill lines 0.9 and −11.
- **REG branch and bound, rigorous code** (soundness invariant at the top of each file):
  - k4R_reg.py checks one degree; k4R_regS.py checks a stage of degrees at once (beta is the max over the s-interval).
  - Tests: k4R_test_reg.py.
  - Results with the float certificates ('all', NOT a proof):
    - stage 33..43, sigma −1: REG OK, 290 595 boxes, 461 s (K4R.log);
    - d = 33, sigma +1: REG OK, 1.13 M boxes (k4R/reg_pre_33.log; with contraction);
    - stage 33..43, sigma +1: was running and was killed before it finished.
- **Rows m = 1..3, unconfined** [N]: k4R_region3.py is unified spec_region restricted to m ≤ 3.
  - Per-degree certificates (d0 = d, n = 1..3, 24 per degree) exist for d = 33, 34, 37 (partial: the design was killed inside it), 38, 39, 40, 41, 42, 43. Files: k4R/rows_dD.json.
  - With the float certificates ('all'), the check passes at d = 43, 42, 41, 34 and 33 (K4R.log, k4R/rows_pre*.log).
  - The m = 3 margin at d = 33 is small but positive. Adding 0.03 to every a fails; adding 0.01 passes.
  - So the confinement of FABLE-B 6.2 seems not to be needed. Its code is written and tested without annuli: k4R_schur3t.py, k4R_region3c.py, k4R_test_schur3t.py.
- **Arb verification** (unified spec_cert, via k4R_verify.py): 10 of the 88 m = 4 certificates are PROVED (indices 0–9), 0 failed. No row certificate has been verified yet.

## 2. Running when stopped (all killed; kills logged in lean-team/HEAVY.txt)

| job | progress when killed |
|---|---|
| `k4R_regS.py 33-43 +1 k4R/certs_m4_d33.json all` | not finished; float pre-check only |
| `k4R_verify.py k4R/certs_m4_d33.json 1` | 10 of 88 done; flags are saved in the file after each certificate |
| `k4R_rows_design.sh 40 39 38 37 36 35` | d = 40, 39, 38 done; d = 37 partial; d = 36, 35 not started |

## 3. Commands to resume (run from f345_code; at most 3 cores)

```
sh k4R_rows_design.sh 37 36 35                       # resumable: skips certificates already designed
python k4R_verify.py k4R/certs_m4_d33.json 2         # resumable, Arb
python k4R_regS.py 33-43 both k4R/certs_m4_d33.json  # Arb-proved only, after all needed certs are proved: m = 4 for d = 33..43
for d in 33 ... 43:
  python k4R_region3.py k4R/rows_d$d.json $d 3 all   # float probe
  python k4R_prune.py rows k4R/rows_d$d.json $d      # -> k4R/rows_d${d}_pruned.json
  python k4R_verify.py k4R/rows_d${d}_pruned.json 2
  python k4R_region3.py k4R/rows_d${d}_pruned.json $d 3   # Arb-proved only, rows m = 1..3
```

A degree counts as done only when both of its lines say "Arb-proved only":
- the k4R_regS line for its stage, with REG OK;
- the k4R_region3 line for that degree, with PROOF OK.

The final per-degree "PROOF OK" summary line in K4R.log still has to be written by whoever assembles it. If k4R_regS fails with the proved subset, it reports where it got stuck; then add certificates or run per-degree k4R_reg.py.

## 4. Files

**New code** (no existing script was edited):
- k4R_design.py
- k4R_explore1.py
- k4R_betatab.py
- k4R_sweep.py
- k4R_reg.py
- k4R_regS.py
- k4R_test_reg.py
- k4R_region3.py
- k4R_region3c.py
- k4R_schur3t.py
- k4R_test_schur3t.py
- k4R_verify.py
- k4R_prune.py
- k4R_rows_design.sh

**Data and logs:**
- directory k4R/ (certificates, design logs, pre-check logs, prof.py);
- K4R.md;
- K4R.log.

**Changed:** lean-team/HEAVY.txt (job and kill lines).

## 5. Open problems

- 78 m = 4 certificates and all row certificates still need Arb verification. That is about 2 CPU h and 5–8 CPU h.
- The REG run for sigma +1 over the stage 33..43 has not finished even in floats. The comparable d = 33 run took about 20–35 min.
- The m = 3 row has a thin margin at d = 33 and 34. If pruned and verified certificates fail there, use the confinement code (k4R_region3c.py). It needs annulus certificates for n = 3: design them with fc_core.design_conf, and verify them with fc_core.verify_conf.
- Row designs for d = 36 and 35 are missing, and d = 37 is incomplete.
- Theorem R itself and Lemmas 1–6 are paper results that need refereeing (FABLE-B 6.1(c)).
