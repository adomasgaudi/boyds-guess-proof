# Thread 4 — The OPUC coupled bound: from a keyword to the proof of k = 4, d = 41 (13 Dec 10:20) and its referee report

AI-only. The d = 41 result is **AI-proved and AI-refereed (SOUND WITH FIXES), not human-checked**. Times local (UTC+2). Main sources: [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) (author: agent `OPUC`), [K4-OPUC-REFEREE.md](../../boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md) (agent `REF`), [region.log](../../boyd-cowork/explore/f345_code/region.log), transcript `OPUC`.

## 0. Result

> region.log: `2026-12-13 10:20 k4OPUC_d41 | k 4 degree 41 coupled m=4 [k4OPUC, code 94d22b368aa7bf22] std m<=3 certs k4OPUC_d41_std (Arb-proved only) : PROOF OK  2324s`

**Claim** (K4-OPUC.md §7.4, with referee fix F4): every monic, irreducible, non-reciprocal P ∈ ℤ[x] of degree 41 with exactly 4 roots in |z| < 1 has house(P)⁴¹ ≥ θ^(3/2). It is the first new k = 4 degree of the session; the k = 4 gap became 33–40 and 42–43.

## 1. Stage 1 — the idea (12 Dec 19:57–20:34, float)

**Brief.** Keyword-map item 1 of K4-BRIEF ("OPUC (Simon): Verblunsky coefficients, Szegő recursion, Geronimus theorem, CMV matrices … Coupled inequality between Verblunsky sequences of c_in (degree 4) and c_out (degree d − 4) that agree to order m [C]"). Task: find such an inequality, measure what it gains at d = 41, 36, 32. Cap 2.5 h (`OPUC` 17:57Z).

**The observation** (K4-OPUC.md §1). When m = k = 4, c_in has a *finite* Verblunsky sequence (e^(−x), g1, g2, g3, σ), σ = ±1 [S, Geronimus/Schur]. So the four inside roots and all inside moments I_n are explicit functions of (x, g). The outside product shares g1..g3, hence O_n = −I_n(x, g) for n < 4 and σS_4 = σI_4(x, g, σ) + σO_4. The coupled bound:

  σS_4 ≤ sup_g [σI_4(x, g, σ) + V(x, g)],

V = max of σO_4 over outer root configurations satisfying the cyclotomic resultant constraints *with the inside roots at their exact positions*, the joint conditions O_n = −I_n(x, g), and optionally integrality of S_5…S_K (Dufresnoy–Pisot reading: c_out = c_in/u, u ∈ ℤ⟦z⟧).

**What changes vs the old method:** (i) exact inside roots instead of "any set with depth sum x"; (ii) exact joint feasibility of (O_1, O_2, O_3) in one LP instead of a box plus a Schur remainder; (iii) integer constraints at frequencies above m, which the old method never used.

**Numbers** (§2, measure form of the LP, nt = 400; calibrated against flp: 0.2172 vs 0.2173):

| d | old method, zero remainder | coupled, sup over g | + S_5..S_12 ∈ ℤ |
|---|---|---|---|
| 41 | 0.9965 (+0.005–0.010 remainder) | **0.9830** | 0.9777 |
| 36 | 1.0023 | 0.9873 | — |
| 32 | 1.0077 | 0.9919 | 0.9916 |

Where the gain comes from (§2, k4OPUC_sep.log): placing the inside roots on the single circle |z| = e^(−x/4) with *free angles* gives the same value to 1e−5. **The gain is purely radial**; the exact inside angles are worthless. The sup over g sits at g = 0 (Boyd-type parameters); |g1| ≥ 0.1, |g2|, |g3| ≥ 0.2 are infeasible, so the remainder corners of the old method are jointly infeasible.

Caveat recorded at once: the m ≤ 3 conditions are not helped (c_in is not determined there); m = 3 becomes binding near d = 32–34.

The coordinator relayed at 20:34: "the first lead for the k = 4 gap that looks promising, though on float evidence only" (`COORD 18:34Z`).

## 2. Stage 2 — does it survive a finite cover? (20:38–20:58, float)

The coordinator asked for the "single most promising next step" in floats. The agent wrote `k4OPUC_box.py` / `k4OPUC_bb.py`: an adaptive bisection of the whole cube [−1, 1]³ of (g1, g2, g3); per box an annulus [u1, u2] for the inside root depths (float stand-in for Lemma A), one primal LP combining Lemma T (tilt β_1..β_3 on O_1..O_3) and Lemma B (inside condition on two circles), and a **cutting-plane loop**.

A failure along the way, recorded (§5): "A first version that used samples only gave bounds below the value at g = 0 on large boxes (0.94 on a box containing 0). That was overfitting of β to the samples, which is why the cutting-plane loop was added."

Results (§5): coupled only, 114 boxes, worst **0.9850** (≈0.9856 at nt = 800; ~85 % of the point gain survives); **without the tilt it fails** (406 leaves above target, up to 1.31 near |g| = 1) — the tilt replaces the separate O_n certificates; coupled + KEYS R(z⁴) pool: 68 boxes, worst **0.9758**. The two gains add almost exactly (0.997 − 0.0136 − 0.011 ≈ 0.9726 vs measured 0.9726 at g = 0).

## 3. Stage 3 — interrupted (21:11) and resumed (13 Dec 07:59)

- 12 Dec 21:11: killed on the owner's "no more numerical number crunching" before the staged rational design printed anything (§6). Measured before the kill: full key covers at d = 36 (0.9799) and 32 (0.9829); per-box rationalisation loss at d = 41 ~0.0017 on two boxes ("well below fork 9's 0.006"). The m = 3 coupled check `k4OPUC_m3c.py` was written and **never run**. Then the agent wrote the joint explainer [explain/OPUC-PICK-KEYS.md](../../boyd-cowork/explore/f345_code/explain/OPUC-PICK-KEYS.md).
- 13 Dec 07:59: restarted after "Continue don't wait" (`COORD 05:59Z`): "the OPUC agent resumes the rigorous coupled bound … aiming for a PROOF OK line at 41 before moving down".

## 4. Stage 4 — the rigorous version at d = 41 (13 Dec 08:04–10:20)

**Paper part, written before the final runs** (§7.1): **Lemma C** (coupled certificate, single degree). Data: weights c_q ≥ 0 (cyclotomic keys), w_F ≥ 0 (integer keys R(z⁴)), tilts β_1..β_3, radii R1 (log R1 > L0/d), 1 ≥ ρ_out > ρ_in > 0, constants Bn, M1, So, Si. Hypotheses (K1)–(K4): W ≤ Bn on |z| = 1; H + W ≤ M1 on |z| = R1 (H = σh_4 + Σβ_n h_n); W ≤ So on |z| = ρ_out; W ≤ Si on |z| = ρ_in. Conclusion for a unit P of degree d with k = 4, all keys coprime to P, inside roots in the annulus:

  σO_4 + Σ_{n<4} β_n O_n ≤ M1·x/τ + Bn·(N − x/τ) + 4C + D·x.

Proof: harmonic measure (balayage) of each outer root onto |z| = 1 and |z| = R1, of each inside root onto the two inside circles, plus Σ_all W = Σ log|Res| ≥ 0. "No kap factor and no condition on intermediate radii is needed, because the balayage is onto the two circles themselves."

**Use for m = 4** (§7.2): a cell [x1, x2] × G (G a g-box) closes for (σ, s) if the cap 4 sinh(x2)·Π max_G(1 − g_j²) < 1 holds (Lemma S0), or an Arb-proved certificate + Lemma A (Schur–Cohn annulus in Arb over the cell) + an Arb bound of sup(σI_4 + β·I + Cert(x)) < 4 hold. Universal certificate per σ (ρ_out = 1, ρ_in = 0.6558 < e^(−L0), β = 0) needs no Lemma A.

**Keys** (§7.2, F5): for d = 32..43 every irreducible factor of every key has degree ≠ d or a certified inside-root count ≠ 4 (12, 16 or 18), so Res(P, F) ≠ 0. 55 key entries, 41 distinct.

**Three bugs found by the probe runs** (§7.3, "logged here so nobody repeats them"):
1. the design's cap rule used a *lower* bound of Π(1 − g_j²) and skipped boxes the region check must close;
2. bounding Cert(x) (slope ≈ −7.8) and σI_4 (slope ≈ +8.6) separately over an x-cell lost ~0.06 — they are now bounded as one function of (x, g);
3. plain interval Schur–Cohn failed on boxes of width 1/64 (last quantity ~0.003 swamped by dependency) — replaced by a mean-value form with forward-mode AD over balls.

**Design** (§7.3): x ∈ [0.58 top, top] in 7 levels; per level a float box cover (target 0.990), one certificate per leaf; weights floored to 1e−6, β rounded to 1e−5, radii rounded outward; constants recomputed on an 80,000-point grid + 3e−5. 84 certificates (σ = −1) + 68 (σ = +1). Worst rational certificate 0.9927 (σ = −1) and 0.9981 (σ = +1).

**Runs** (`OPUC` transcript 06:35–08:21Z): single-cell probe of the top x-cell passed in all four (σ, s) (up to 32,315 boxes); all 84 + 68 coupled certificates Arb-proved between 09:12 and 09:41 local (`OPUC` 07:12–07:41Z), 0 failures; probe with ALL certificates PROOF OK at 09:42 (logged as "(ALL, incl. unproved)", not a proof); final run "region 41 2": m ≤ 3 on 160 x-cells with 30 Arb-proved standard certificates; m = 4 on 34 x-cells × 2 σ × 2 s = 136 tasks, 128,724 boxes, all closed; **PROOF OK at 10:20** (2324 s).

## 5. Stage 5 — the referee (10:21–10:34)

The coordinator: "given how new this code is, I've started an independent, adversarial referee" (`COORD 08:21Z`). Brief: check §7.4's six items plus soundness of Lemma C, outward rounding, no acceptance on faces or samples, completeness of the cover, key coprimality for all d in 32–43, Arb-proved-only, code hash.

**Verdict: SOUND WITH FIXES** ([K4-OPUC-REFEREE.md](../../boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md)). "I found no soundness error in the mathematics or in the code paths that the PROOF OK line depends on."
- Lemma C re-derived (outer and inner balayage, sum, identification O_n = Σ_out h_n, use for m = 4, evenness in θ).
- Pruning: "No acceptance is made on a sample or on a face … Nothing is ever dropped for infeasibility."
- Independent tests: identity test errors < 1.2e−12; adversarial must-fail tests **0 violations in 230 + 230 calls** (with power: 132/150 and 150/150 proved at safe margins); Arb re-verification of 4 certificates, and **lowering any of Bn, M1, So, Si by 2e−4 makes verification fail** in every case run.
- Hash 94d22b368aa7bf22 recomputed from disk = log; cache created 09:41:24, i.e. empty at the start.

| Fix | Severity | Content |
|---|---|---|
| F1 | procedural (moderate) | code hash covered only 3 files, not the region driver `k4OPUC_reg.py` etc.; mitigated for this run by file timestamps + empty cache |
| F2 | minor, latent | in `Wup`, a NaN upper end became 2^−200 (a false small bound); not triggered at d = 41 |
| F3 | minor | Lemma C hypotheses not asserted in code; referee checked all 152 certificates by hand |
| F4 | statement | Lemma C uses \|P(0)\| = 1; the case \|P(0)\| ≥ 2 is trivial (house^d ≥ \|P(0)\| ≥ 2 > θ^(3/2)) |
| F5 | numbers | "84 keys" was wrong (55 entries, 41 distinct); inside counts 12, 16, 18; keycheck log missing |
| F6 | cosmetic | docstring sign; cache counter hard-coded 0 |
| F7 | observation | tasks with σ ≠ s are vacuous (sign S_4 = s), can be skipped |

All seven applied by 10:38; new hash 9ce57490d6b19e09 covering every file the proof depends on (§7.5). "The d = 41 line keeps the old hash."

## 6. What the agent and the coordinator expected next

- d = 42, 43: standard certificates designed (40 each); coupled designs 84 + 61 (d = 42) and 78 + 51 (d = 43); d = 42 standard 30/30 Arb-proved at 10:39; the rest verifying under the fixed code (`OPUC` 08:39Z; [k4OPUC_chain4243.log](../../boyd-cowork/explore/f345_code/k4OPUC_chain4243.log) "CHAIN DONE" for designs). d = 40 and 39 "queued" (`COORD 08:21Z`).
- Projection from §2/§6 (float): 36 borderline, 32 not reachable by this route alone, because of the m = 3 condition and the rounding loss.
- The independent route for 33–43 is Theorem R (thread [06](06-FABLE-THEOREM-R.md)).

## 7. Why this worked when five other ideas did not (synthesis from the sources)

- GAP-PATTERN had predicted it the night before: the only change that attacks *both* excess terms (inside relaxation and remainder) is the coupled LP ([02-WHY-STUCK.md](02-WHY-STUCK.md) §4).
- INSIGHTS B6 (13 Dec) gave the explanation in words: "The remainder is multiple scattering, created by splitting S_m into I_m and O_m; it cancels in the difference … explains why the coupled LP (OPUC) removes it" ([INSIGHTS.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/INSIGHTS.md) ranking table).
- It still needed the KEYS agent's non-cyclotomic R(z⁴) keys at d = 41 for a comfortable margin, and the confinement fork's Lemma A in a sharper (mean-value) form.
