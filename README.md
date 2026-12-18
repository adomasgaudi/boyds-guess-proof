# Boyd's guess: proved rows, checking code and certificates

**[Current Lean theorem and proved ranges](lean/README.md) · [Verification evidence](lean/evidence/README.md)**

The paper and search results below describe an earlier stage of the project. Some cases listed as open there have since been proved in Lean.

Boyd's guess (sharp Schinzel–Zassenhaus): for every monic irreducible non-cyclotomic P in Z[x] of degree d with P(0) ≠ 0 and house R, R^d ≥ θ^(3/2), where θ is the real root of x³ = x + 1. Equality: x^(3m) + x^(2m) − 1 and its images under x → −x.

**Boyd's guess is NOT proved.** This repository holds only the parts that are proved, the code that checks them and the certificates the code reads. Everything here was produced by AI sessions. No human mathematician has read it. "Refereed" means checked by a second, independent AI session.

## What is proved

| Region | Statement | Trust | Where |
|---|---|---|---|
| \|P(0)\| ≥ 2 | R^d ≥ 2 | paper, AI-refereed | `boyd-cowork/MERGED.md` 1.1 |
| every P, d ≤ 31 | Boyd holds; only Boyd's family attains θ^(3/2) | exact integer search, survivors classified exactly / in Arb | `BOYD-SEARCH-RIGOR.md`, `rigor_code/`, `f345_code/search/` |
| non-reciprocal, k ≥ d/3 roots inside (Theorem A), and 0.33287 d ≤ k | Boyd | paper, AI-refereed, given Smyth 1971 / Dixon–Dubickas | `explore/BOYD-REDUCTION.md`, `BOYD-WEDGE.md` R5 |
| non-reciprocal, k = 1 | Boyd | paper, AI-refereed, given Dufresnoy–Pisot | `explore/BOYD-REDUCTION.md` Thm 2, `BOYD-LIT-FIRSTHAND.md` |
| non-reciprocal, k = 2, d ≥ 22 | Boyd | Arb certificates, AI-refereed | `BOYD-F.md` 10.1, `BOYD-REFEREE-F.md` |
| non-reciprocal, k = 3, every d | Boyd (d ≤ 31 by the search, d ≥ 31 by certificates) | Arb certificates + rigorous Schur remainder, code reviewed by an AI, not refereed | `BOYD-F345.md`, `f345_code/`, `f345_code/FINAL-CHECKS.md` |
| non-reciprocal, k = 4, d ≤ 31 and d ≥ 44 | Boyd | as k = 3; d = 44 to 48 also use the inside-root confinement lemma (`f345_code/fc_NOTE.md`, paper, unrefereed) | as k = 3 |
| non-reciprocal, k = 5, d ≤ 31 and d ≥ 78 | Boyd | as k = 3 | as k = 3 |
| classes in the wedge (\|c_j\| ≥ 2; five-term family; first index j ≤ d/58) | Boyd | paper; first two AI-refereed, the last not | `explore/BOYD-S-SMYTH.md`, `BOYD-JK.md`, `WEDGE-LENSES.md` |
| reciprocal, few roots off the circle (Salem numbers and more) | Boyd | paper, AI-refereed, given Voutier | `BOYD-RECIP.md` R1, `BOYD-REFEREE-RECIP.md` |
| every P | d·log R ≥ (1/4)·log x* (≈ 0.2114), via Theorem J and Dimitrov's reduction | paper, AI-refereed; Theorem J in Lean | `explore/SN-ATTEMPT.md`, `explore/REFEREE-SN.md`, `lean/` |
| non-reciprocal P, and non-units | R^(2d) ≥ 2 (He's bound) | Lean (He's argument, from his preprint) | `lean/GodelMonodromy/SchinzelZassenhaus/He.lean` |

Open: k = 4 at 32 ≤ d ≤ 43; k = 5 at 32 ≤ d ≤ 77; 6 ≤ k < d/3 beyond the classes above; reciprocal P with some roots on the circle and share off it above 0.748.

## Paths

Paths below are relative to `boyd-cowork/explore/`.

- `f_code/`: certificate checker for k = 2 (`fverify.py`, constants in `flp.py`) and the k = 2 certificates.
- `reff_code/`: the AI referee's re-proofs of every k = 2 certificate (`results/`) and the region driver that uses them.
- `f345_code/`: k = 3, 4, 5 pipeline (`pipe.py`), the confinement check (`fc_region.py`, `fc_core.py`), rigorous Schur remainder (`schur_rig3.py`, helpers in `schur_rig.py`, `schur_rig2.py`), the C_n polynomials (`schur_poly.py`, generated exactly by `sym_gen.py`), adaptive-cell checks (`f7_region.py`, `f3_region.py`) and the certificates of every proved stage (`certs/`, each with Arb "proved" flags).
- `unified/`: the same checks rewritten on one small engine; it reproduces the rows above from empty caches.
- `rigor_code/`, `f345_code/search/`: the exact search and the classification certificates of each degree.
- `lean/`: Lean 4 project (Mathlib via Foundation, pinned). Theorem J, He's bound, Theorem R numerics, the k = 3–5 chain with its named hypotheses, the Schur algebra, soundness of the box engine and of the search's Toeplitz pruning, and (BoydF345A) the Taylor bounds, Lemma S0, the algebraic index lemma and the three steps of the certificate lemma in strip form; what remains a hypothesis is listed in `f345_code/LEAN-A.md`. `Challenge/` holds frozen statements (proofs `sorry` by design; not a build target).

## Re-run

Requirements: Python 3.12 with python-flint 0.9, numpy, scipy, sympy; Node.js; Lean via elan.

```
cd boyd-cowork/explore/f_code
python fverify.py certs/k2_d41.json region 2 41 inf
cd ../reff_code
python run_verify.py 4 k2_d41.json k2_d31.json k2_d27.json k2_d24.json k2_d22.json
python run_region.py k2_d22.json 2 22 24
cd ../f345_code
python pipe.py verify certs/k3_d41_44.json 4
python pipe.py region certs/k3_d41_44.json 3 41 44 4
python f7_region.py certs/k4_d49_53_f7.json 4 49 53 1 160 8
python f3_region.py certs/k5_d78_80_M.json 5 78 80 480 2
python fc_region.py certs/k4_d44_44_M_L.json certs/fc_k4_d44_t.json 4 47 47 -
cd ../unified
python test_schur.py
python run.py A
python run.py B
cd ../rigor_code
bash run_chunk.sh 550 20
python rigor_certify.py boyd 20
cd ../../../lean
lake build
lake env lean scripts/check_axioms.lean
bash scripts/check_frozen.sh
```

The proof write-ups list every final check with its output line (`BOYD-F345.md`, `BOYD-REFEREE-F.md`, `BOYD-SEARCH-RIGOR.md`, `f345_code/search/SEARCH-LOG.md`).
