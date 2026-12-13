# Thread 3 — The k = 4 and k = 5 gaps on 12 Dec, and the five k = 4 idea agents (OPUC, PICK, KEYS, EQUI, GAS)

AI-only, unrefereed. Times local (UTC+2). The certificate pipeline itself (quantisation, Schur parameters, affine law, certificate LP, Schur branch and bound, the face-pruning bug) is archived in part 2; this file starts from the state it left.

## 1. Notation used in every k = 4 file

From [handoff/K4-BRIEF.md](../../boyd-cowork/explore/f345_code/handoff/K4-BRIEF.md) and [INSIGHT-A.md](../../boyd-cowork/explore/f345_code/INSIGHT-A.md) §1:
- P monic, non-reciprocal, degree d, k roots inside the unit disc; x = log M(P); θ real root of x³ = x + 1; L_B = (3/2) log θ; a counterexample has x ≤ x_top = L_B(1 − k/d) ("top").
- f = εP/P* = c_in/c_out = exp(Σ S_n zⁿ/n) ∈ ℤ⟦z⟧; S_n = I_n + O_n (inside + outside); m = first index with S_m ≠ 0, so |S_m| ≥ m (quantisation) and m ≤ min(k, d − k) (index lemma).
- For each m the method must show g_m = (2m sinh x + rem_m + B_m)/m < 1, where B_m is the certificate LP bound on σO_m and rem_m the Schur remainder over the box of lower moments.
- For k = 4 the binding condition is m = k = 4 near x = top. Total margin as d → ∞: μ = 1 − θ^(−1/2) ≈ 0.131; certificate loss ≈ 0.12 of it.
- Rule of thumb from fork 9 ([f9_TILT.md](../../boyd-cowork/explore/f345_code/f9_TILT.md)): a float value must be below about 0.993 at d = 41 to survive the ~0.006 rationalisation/staging loss.

## 2. State of the borders on 12 Dec, 20:00

From [handoff/COORDINATOR.md](../../boyd-cowork/explore/f345_code/handoff/COORDINATOR.md) §1 and [region.log](../../boyd-cowork/explore/f345_code/region.log):

| Row | Proved | Open | Key lines |
|---|---|---|---|
| all k | d ≤ 31 (search) | 32, 33 running | [01-SEARCH.md](01-SEARCH.md) |
| k = 3 | every d | none | search ≤ 31 + certificates ≥ 31 |
| k = 4 | d ≤ 31 and d ≥ 44 | **32–43** | 49–53 at 12:16 (fork 7, adaptive cells); 48/47/46 at 17:04/17:37/18:10 (standard); 45/44 at 18:41/18:59 (with the confinement lemma fc_NOTE.md, unrefereed then) |
| k = 5 | d ≤ 31 and d ≥ 75 | **32–74** | 75 at 18:57; 76–77 at 18:28; 74 and 73 pass probes only (19:16, 19:56) |

Inputs already measured that day (all float unless marked), each with its verdict:
- **Tilted certificates** (fork 9): gain ≤ 0.001; **confinement** of the inside roots: ~0.010. Together g_4 = 0.9958 at d = 41 — "d0 = 41 for k = 4 is NOT plausible with these two devices alone" ([f9_TILT.md](../../boyd-cowork/explore/f345_code/f9_TILT.md) status).
- **Confinement lemma** (Lemma A: Schur–Cohn annulus for the inside roots from the Schur parameters; Lemma B: certificate with an annulus) [P] ([fc_NOTE.md](../../boyd-cowork/explore/f345_code/fc_NOTE.md)). It moved k = 4 from 46 to 44; its d = 41 probe (started 19:01) never gave a verdict before the 21:15 stop.
- **Joint bound** (fork 10): Lemma U proves the d → ∞ limit "2 sinh x · Q_m(c_out) ≤ 2 sinh L" [P]; no finite-d version ([f10_JOINT.md](../../boyd-cowork/explore/f345_code/f10_JOINT.md)).
- **Energy constraints** (discriminant, Res(P, P*)) in the LP: NEGATIVE; **pull-back principle PB**: 0 counterexamples in 162 height-1 polynomials, not proved ([fp_IDEAS.md](../../boyd-cowork/explore/f345_code/fp_IDEAS.md)).
- **Insight forks A and B**: one picture ("two points of the same Schur interpolation set forced apart by an integer"), the LP dual is a swept root measure that clusters into ~19 clumps (O1), and the missing input is equidistribution at angular scale 1/k (O2) ([INSIGHT-A.md](../../boyd-cowork/explore/f345_code/INSIGHT-A.md), [INSIGHT-B.md](../../boyd-cowork/explore/f345_code/INSIGHT-B.md)).
- **k-restricted search**: dead ([01-SEARCH.md](01-SEARCH.md) §6).

COORDINATOR.md §5 ("Honest obstruction"): "closing them needs a new input (equidistribution at scale 1/k or the pull-back principle). The five idea agents are testing candidates."

## 3. How the five idea agents came about (19:41–20:05)

1. 19:41, owner: "what would a modern 2026 quantum mechanics prodigy … say about what we're missing … and how we can use physical analogies to help us make leaps in mathematics". The coordinator answered in an imagined voice (Blaschke products as lossless scatterers, Mahler measure as flux, integrality as flux quantisation…) (`COORD 17:42Z`).
2. 19:45, owner: "this sounds like ai slop, nothing a phd would recognise as deep udnerstanding, just sounds good". The coordinator agreed and sorted the content: standard facts (Schur parameters = Verblunsky coefficients; Jensen), metaphors with no theorem ("integrality is flux quantisation"), and one concrete lead that also failed: Szegő/Killip–Simon sum rules degenerate for finite Blaschke products. "In future I'll separate established facts, checkable conjectures and analogy explicitly" (`COORD 17:45Z`).
3. 19:47, owner: "you still need to mention the keywords as agents get insights from keywords. so recreate the prompt". → a keyword map with status tags [S]/[C]/[A] (`COORD 17:48Z`), which became §"Keyword map" of K4-BRIEF.md: OPUC, interpolation, potential theory/equidistribution, trace problems and Smyth's method, discrepancy, stability/dynamics, random-matrix comparison.
4. 19:57, owner: "run all the recent insipiration of qunatum and other relevant things to 5 new agents to delegate the k4 work". → five agents, one per cluster, cap 2.5 h, one light Python process each (`COORD 17:57Z`).

The brief's rules ([K4-BRIEF.md](../../boyd-cowork/explore/f345_code/handoff/K4-BRIEF.md) "Rules"): **margin first** — before any tool, compute what the idea gives at (k, d) = (4, 41), (4, 36), (4, 32) and d → ∞; if it cannot bring the m = 4 term below ~0.993 at d = 41, report "dead end" with the number; test tightness at Boyd's family x¹² + x⁸ − 1 first; tag every claim [S]/[C]/[A]/[N]/[P].

## 4. The five agents' results (12 Dec 20:08–20:58)

| Agent | Idea cluster | Key number at d = 41 (m = 4, zero remainder unless stated) | Verdict | File |
|---|---|---|---|---|
| **EQUI** (20:08) | explicit arithmetic equidistribution (Erdős–Turán, Bilu, Favre–Rivera-Letelier, Petsche) | Erdős–Turán 1.54; discriminant energy 1.36; Res(P,P*) with Boyd's inner value 1.03; with zero inner allowance 1.0075 (invalid: excludes Boyd's own polynomial) | **DEAD**: error √(log d/d) ≈ 0.30–0.33 exceeds the scale 1/k = 0.25; Res route starts working near d ≈ 95, discriminant near d ≈ 1386. "The existing certificate LP is itself already an equidistribution theorem of exactly this kind." | [K4-EQUI.md](../../boyd-cowork/explore/f345_code/K4-EQUI.md) |
| **PICK** (20:49) | two-sided Nevanlinna–Pick; prove the pull-back principle PB | PB value 0.9836 / 0.9877 / 0.9922 at d = 41/36/32 | PB **not proved**; **PB is FALSE for the relaxation** (A1)+(A2)+Schur geometry by +0.0003…+0.0006 along a ridge γ_3 ≈ ∓γ_1; so any proof of PB needs arithmetic beyond Res(P, Φ_q) ≠ 0. Proved the pull-back identity LP_4^circ(d) = 4 LP_1^pt(d/4) [P mod strong duality]. Most promising: a **coupled certificate over γ-boxes** (~0.985 at d = 41). | [K4-PICK.md](../../boyd-cowork/explore/f345_code/K4-PICK.md) |
| **KEYS** (20:54) | Smyth/trace-problem auxiliary polynomials; Beurling–Selberg/Vaaler | non-cyclotomic keys R(z⁴), R small non-reciprocal (height 1–3, degree 9–15, 3–4 roots inside), found by dual-guided column generation with LLL: B_4 0.8692 → 0.8255 (−5 %), g_4 = **0.9862** (36: 0.9906; 32: 0.9947) | **alive**; Beurling–Selberg/Vaaler/large sieve **dead** by an LP argument | [K4-KEYS.md](../../boyd-cowork/explore/f345_code/K4-KEYS.md) |
| **GAS** (20:56) | which arithmetic constraint the clustered extremal measure violates | best: rotated self-resultants Res(P(z), P(ωz)) (new lemma [P]) are binding on the optimal face but move the term by ≤ 0.0025; points-not-balayage 0.006; unit charges ≤ 0.002 certifiable; LLL integer keys, p-adic, Hankel: 0 | **DEAD** at d = 41 by the brief's rule | [K4-GAS.md](../../boyd-cowork/explore/f345_code/K4-GAS.md) |
| **OPUC** (20:34, 20:58) | coupled inequality between the Verblunsky sequences of c_in and c_out | coupled LP **0.983** at the point g = 0; finite cover of the g-cube **0.9850**; with KEYS' pool **0.9758** | **NOT a dead end** — the lead that became the d = 41 proof | [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md), thread [04](04-OPUC-COUPLED-D41.md) |

Two agents (PICK and OPUC) reached the **same coupled method independently**: when m = k = 4, c_in is a degree-4 Blaschke product fixed by (x, g_1, g_2, g_3, σ), and the outside product shares g_1..g_3; putting both into one LP removes the Schur remainder and the inside-root relaxation at once. The coordinator relayed this at 20:50 (`COORD 18:50Z`).

### Chain of reasoning worth keeping (from the agents' own text)

- **Why equidistribution cannot work here** (EQUI §0): at x = top all N = d − 4 outer roots sit on |z| = e^τ, so O_4 = 2 sinh(4τ) S_4 with S_4 the frequency-4 Weyl sum; the needed |S_4|/N at d = 41 is ≤ 0.280, and "the LP already proves about 0.285". So any equidistribution input acts only through one Weyl sum, and the LP is already within 2 % of the target.
- **Why PB fails for the relaxation** (PICK §4): a second-order argument at g = 0 would need V(g) ≤ V(0), but Nelder–Mead finds a narrow ridge where V exceeds V(0), stable under grid refinement. The excess (≤ 0.0006) is far smaller than the coupling gain (0.013), which is why the coupled certificate works anyway.
- **Why GAS's best constraint is small** (GAS §2.6): E_2 + E_4 ≥ 0 taxes exactly frequency 4 ("the root set cannot be nearly invariant under z → iz"), but a measure satisfying it is found within ε = 0.01 of the optimum, so ΔB_4 ≤ ~0.01.

## 5. The k = 5 row on 12–13 Dec

- Fork 3 (k = 5 downward) worked from 80 to 73: nx = 480 x-cells (3× finer) cut the cell-corner inflation from ~0.005 to ~0.002; more design points near x/top = 0.93–0.97 recovered ~0.001. 75 proved 18:57; 74 and 73 passed probes with unverified certificates ([explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) §2, §4).
- Stopped at 21:15 (74: 4 of 79 certificates verified; 73: 0 of 80; 72: probe incomplete). **Not restarted on 13 Dec.**
- Float picture: the method's own limit is ~67 ([GAP-PATTERN.md](../../boyd-cowork/explore/f345_code/GAP-PATTERN.md)); below ~47.5 the m = 4 condition becomes binding (an "m = 4 wall"); confinement at d = 60 gives g_5 1.0046 → 0.9949 [N]. Parity at d = 60 is worth < 0.0005 ([K4-TESTS.md](../../boyd-cowork/explore/f345_code/K4-TESTS.md) §1).
- Fable B notes that Theorem R "holds for any k with 4 sinh(x_top) < 2 … with Lemma 6 redone for that k" and that, if CERT and REG hold for m = 5, the k = 5 front "would drop from 75 to the m = 4 wall near 48" [C, untested] ([FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §2, §6.5).

So on 13 Dec 10:40 the k = 5 gap is **33–74** (after the search proved d = 32), unchanged otherwise.
