> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md`, `boyd-cowork/explore/f345_code/K4-OPUC.md` (§7, §7.5), `boyd-cowork/explore/f345_code/region.log` lines 204–207, `lean-team/HEAVY.txt` (REF-K4OPUC lines), `lean/GodelMonodromy/BoydAssembly.lean` (`ProvedRow`), `lean/GodelMonodromy/BoydAssembly2.lean`, `lean/GodelMonodromy/BoydClean/Statement.lean`, transcript of the referee agent `ae8225944fc0154be`.

**Summary.** On 13 Dec at 10:20 local the k = 4 idea agent OPUC logged "k4OPUC_d41 … (Arb-proved only) : PROOF OK 2324s": k = 4, d = 41 proved by a coupled single-degree Schur bound (Lemma C, K4-OPUC.md §7.1) plus integer "R(z⁴) keys" whose resultant with P is nonzero. One minute later the coordinator started an independent adversarial AI referee (`ae8225944fc0154be`, 10:21–10:36 local). Verdict: **SOUND WITH FIXES**: no soundness error in the mathematics or in the code paths the PROOF OK line depends on; seven findings (one procedural-moderate, two minor, three documentation/cosmetic, one observation), none changing the d = 41 result. The author applied fixes F1–F2 (new code hash `9ce57490d6b19e09`) before any run at d = 42, 43. This result is **not in any Lean row**: both `ProvedRow` definitions start row k = 4 at d ≥ 44, so k = 4, d = 32–43 (including 41) is not claimed in Lean.

## Sources

| Kind | Path / id |
|---|---|
| Referee report | [`K4-OPUC-REFEREE.md`](../../../boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md) (written 10:34) |
| Claim | [`K4-OPUC.md`](../../../boyd-cowork/explore/f345_code/K4-OPUC.md) §7.1 (Lemma C), §7.3 (three bugs fixed by the author), §7.4 (PROOF OK, checklist), line 429 (Claim), §7.5 (referee fixes) |
| Log | [`region.log`](../../../boyd-cowork/explore/f345_code/region.log) lines 204–207 |
| Lean scope | [`BoydAssembly.lean`](../../../lean/GodelMonodromy/BoydAssembly.lean) line 516, [`BoydClean/Statement.lean`](../../../lean/GodelMonodromy/BoydClean/Statement.lean) line 33, [`BoydAssembly2.lean`](../../../lean/GodelMonodromy/BoydAssembly2.lean) `boyd_on_proved_rows2` |
| Transcript | subagent `ae8225944fc0154be` (08:21:49Z–08:36:32Z = 10:21–10:36 local) |

## Chronology (local time, 13 Dec 2026)

| Time | Event |
|---|---|
| 08:17, 08:25 | region.log 204–205: two `k4OPUC_d41` runs with code `703a839cbfc003fb`, "(ALL, incl. unproved) : NOT proved". |
| 09:42 | region.log 206: code `94d22b368aa7bf22`, "(ALL, incl. unproved) : PROOF OK 2980s" (uses not-yet-Arb-proved certificates, so not a proof). |
| 10:20 | region.log 207: same code, "std m<=3 certs k4OPUC_d41_std (Arb-proved only) : PROOF OK 2324s". |
| 10:21 | Referee brief: be adversarial; check the §7.4 six-item checklist, the soundness of §7.1, outward enclosures, sound pruning (no acceptance on a face or sample), complete (x, g) cover, key coprimality for d = 32–43 and all admissible P, Arb-proved-only, code hash vs disk. ≤ 2 cores, HEAVY.txt, do not edit author files. |
| 10:22–10:26 | Read §1–2, §7, `k4OPUC_rig.py`, `k4OPUC_reg.py`, `k4OPUC_keycheck.py`, the log, `handoff/PLAYBOOK.md`, `f8_REFEREE-SCHUR.md`. Recomputed the code hash from disk: `94d22b368aa7bf22` = log. Certificates: sig −1 84/84 proved, sig +1 68/68 proved; 21 distinct keys; log R1 − L0/41 = 1.2e-9 > 0 in Arb. Re-ran the key check for d = 32–43: no key can equal P, no factor of degree 41. |
| 10:27–10:29 | Independent tests (scratchpad scripts ref_t1, ref_t2, ref_t2b): `I_vals` and `blaschke_p` against 40 random integer polynomials (errors ~1e-12); adversarial tests of `lemmaA` / `inside_sup`: 0 wrong "proved" in 460 calls that had to fail, while safe-margin controls proved 132/150 and 150/150. |
| 10:29–10:36 | ref_t3 (logged "REF-K4OPUC" in HEAVY): re-verified 4 certificates incl. both universal ones (all pass) and mutation tests (lowering any constant by 2e-4 makes the check fail every time). Arb NaN behaviour probed (`nan > 0` is False). Cache file creation time 09:41:24, after the run start, so the run began from an empty cache. |
| 10:34 | K4-OPUC-REFEREE.md written; 10:36 HEAVY "REF-K4OPUC done". |
| by 10:38 | K4-OPUC.md §7.5 "Referee fixes": F1 hash now covers every dependency (new hash `9ce57490d6b19e09`; the d = 41 line keeps the old hash), F2 non-finite upper end now returns `arb(inf)` ("not proved"); d = 42, 43 coupled certificates re-verified with the fixed code; the Claim (line 429) now reads "AI-refereed SOUND WITH FIXES". |

## Findings (K4-OPUC-REFEREE.md)

| # | Severity | Issue | Effect on d = 41 |
|---|---|---|---|
| F1 | Procedural (moderate) | `code_hash` covers only `k4OPUC_rig.py`, `schur_rig2.py`, `schur_poly.py`, not `k4OPUC_reg.py` (B&B, cap, cover), `schur_rig.py`, `schur_rig3.py`, `pipe.py`, `flp.py`, keys | none: file times predate the run, cache started empty |
| F2 | Minor, latent | `Wup` replaces a NaN upper bound by 2^-200 (a false, too-small bound) | not triggered: key roots finite, moduli ≥ 0.886 |
| F3 | Minor | Lemma C's input conditions (weights ≥ 0, 0 < ρ_in < ρ_out ≤ 1, sig, d) never asserted in code | referee checked all 152 certificates by hand: all comply |
| F4 | Documentation | Lemma C uses \|P(0)\| = 1 without assuming it | harmless: \|P(0)\| ≥ 2 gives house^41 ≥ 2 > θ^{3/2} |
| F5 | Documentation | "84 keys" wrong (55 entries, 41 distinct); "12 or 16 roots inside" wrong (key 25 has a factor with 18); no key-check log kept | referee re-ran the key check: fine |
| F6 | Cosmetic | `m4_cell` docstring inequality backwards; "(cached %d)" hard-coded 0 | none |
| F7 | Observation | sign(S₄) = s, so the two tasks with sig ≠ s are vacuous (could halve work) | none |

Checklist §7.4 (a)–(f) all "correct"; enclosures outward everywhere except the latent F2 path; no Critical or Major item.

## Relation to the Lean status (checked)

- `ProvedRow` (BoydAssembly.lean:516, used by BoydAssembly2; and BoydClean/Statement.lean:33): `Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 31 ∨ P.natDegree ≤ 3 * kIn P ∨ kIn P = 1 ∨ kIn P = 2 ∨ kIn P = 3 ∨ (kIn P = 4 ∧ 44 ≤ P.natDegree) ∨ (kIn P = 5 ∧ 75 ≤ P.natDegree)`.
- For k = 4, d = 41 none of the disjuncts holds for a non-reciprocal unit P (41 > 31, 41 > 12, 41 < 44). So **d = 41 is in no Lean row**, as expected. `boyd_on_proved_rows2` handles k = 4 only via `fc4448` (d 44–48) and `F4` (d ≥ 49).
- No file under `lean/GodelMonodromy/` mentions OPUC or k4OPUC (grep, 10:51 local).
- Status of k = 4, d = 41: a program proof (Arb, AI-only), refereed once by an AI (sound with fixes), not human-checked, not formalised. k = 4, d = 32–40 and 42–43 remain open at the paper level as far as these sources say (§7.5 mentions final d = 42, 43 runs pending).

## Open questions / unclear points

- K4-OPUC.md's first line (Status) still says "FLOAT EXPERIMENTS ONLY; nothing here is a proof, and no PROOF OK line changes", which contradicts §7.4/§7.5 (PROOF OK at d = 41). Stale header.
- The referee is itself an AI (report header: "AI-only (model Opus 5.5), independent referee who did not write the code"); no human has checked the d = 41 proof.
- Whether the d = 42, 43 runs completed: not in the sources read (10:51 local).
