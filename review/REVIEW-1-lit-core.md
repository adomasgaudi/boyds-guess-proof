# REVIEW-1 — adversarial review of WS-A (`lit/LITMAP.md`) and WS-H (`math/CORE.md`)

> **Verdict line (REVIEW-1): 1 fatal · 7 serious · 15 minor.** CORE P0's mathematics is mostly correct, but nearly every theorem is a **restatement or trivial**: Post/Lawvere, Kripke SK/K3, Gupta–Belnap, Kauffman–Varela, Baer/AvN, Kleene–Post. **Worst finding (F1, fatal):** O-4, the "only remaining place for a new theorem", is ill-posed: Boolean ∀ is discontinuous on Cantor space, so no continuous Q exists. **For G1:** the verdict line attacks the static foil, not the proposal's monodromic system (F3). The static "S¹" results need only ℤ/4 or ℚ/ℤ, not the circle (F2). Gate G1 should land on the **"S ≅ revision theory → restatement + formalization"** branch, with O-4 reformulated or closed before any P1-d session starts.

| | |
|---|---|
| Reviewer | WS-G, session P1-c, 2026-12-08 |
| `math/CORE.md` reviewed | **P0 draft** as read at 2026-12-08 16:16:48 +02:00 (file mtime 15:56:31, 32 056 bytes, 187 lines). The P1-a session was rewriting it during this review (mtime 16:23:12 at 16:23:25); later edits are **not** covered. Section/line numbers below refer to the P0 draft. |
| `lit/LITMAP.md` reviewed | as read at 16:17 (175 lines); a later edit (16:20:46) added row A12 (Burgess 1986), which is taken into account where noted. |
| Rating scale | **fatal** = a headline claim, gate verdict or planned workstream rests on it and it is wrong or ill-posed · **serious** = a claim is overstated, mis-specified or mis-attributed in a way that changes what the gate should conclude · **minor** = local error, imprecision or missing citation. |
| Claim verdicts | substantive · restatement (named) · trivial · mis-specified (formal statement ≠ informal claim) |

## Findings

### F1 · FATAL · Open problem O-4 is ill-posed as stated: no continuous Q exists (CORE §4, §8; HANDOFF item 3, P1-d)
**Claim.** O-4 asks for a *continuous*, permutation-invariant $Q:\mathbb T^{\mathbb N}\to\mathbb T$ that restricts to Boolean ∀ on $\{0,\tfrac12\}^{\mathbb N}$. CORE and STRATEGY call it "the only remaining place for a new theorem". Conj 4.3 is its negation.
**Problem.** In the natural (product, compact) topology on $\mathbb T^{\mathbb N}$, the subspace $\{0,\tfrac12\}^{\mathbb N}$ is Cantor space, and Boolean ∀ is **discontinuous** there. The sequence $e_n$ (value ½ at place $n$, 0 elsewhere) converges to the all-0 sequence, yet $\forall(e_n)=\tfrac12\neq 0=\forall(0,0,\dots)$. A continuous $Q$ restricts to a continuous map, so **no such $Q$ exists**, with or without permutation invariance. Conj 4.3 then holds vacuously, and "if Conj 4.3 fails, that is the new theorem" can never happen.
In the uniform (sup) topology the restriction condition is empty, because Boolean points are ½ apart and form a discrete set. But $\mathbb T^{\mathbb N}$ is then not compact, so continuity gives no fixed-point leverage, and that leverage was the whole reason for asking for continuity.
The same discontinuity is what drives HPS on $[0,1]$: inf over ℕ is only upper semicontinuous in the product topology, so Brouwer/Schauder gives no standard model (see F6).
**Verdict.** mis-specified.
**Fix.** Before P1-d starts, restate O-4 with an explicit topology and regularity class, for example "Q upper or lower semicontinuous" or "Q Borel". Better, drop semantic continuity and pose O-4 proof-theoretically: is there a quantifier rule set for $\mathsf S^{\mathbb T}$ under which Bacon's (E6) and Da Ré–Rosenblatt's (F8) derivations fail and an ℕ-model exists? Put the topology in the §8 gap list. If no reformulation survives, record O-4 as closed (negative) and put the truth track on the D2 path.

### F2 · SERIOUS · The static S¹ "circle" results use no circle: ℚ/ℤ, or even ℤ/4, gives the same theorems (CORE §2, §3, §5.3)
**Claim.** S¹ differs from ℤ/2 because of its topology: "the obstruction is topological: $\pi_1(\mathbb T)\neq 0$" (§3, D4 paragraph; table §5.1, row 1).
**Problem.**
(a) Every static result uses only the abelian group with an element of order 2, plus 2-divisibility. The solutions used are $\tfrac14,\tfrac34$ (Thm 2.3, Prop 5.2) and $v(B)/2$ (Curry check). Prop 2.4's criterion holds for any **divisible** (injective) ℤ-module, so ℚ/ℤ works and compactness/Tychonoff is not needed (Baer's criterion: $c$ kills $\ker$ of the row map ⇒ the hom extends). The unary fragment lives in $\mathbb Z/4=\{0,\tfrac14,\tfrac12,\tfrac34\}$. No continuity, compactness or connectedness of $S^1$ appears in any static proof.
(b) The "topological" explanation is wrong. A fixed-point-free self-map needs no $\pi_1$: $\mathbb Z/2$ and $S^2$ (antipodal map) both have $\pi_1=0$ and fixed-point-free involutions. On the definable maps $x\mapsto kx+c$ ($k\in\mathbb Z$), a fixed point exists by divisibility unless $k=1$ and $c\ne0$. So the **only** obstruction is that a translation by ½ is definable, which is an algebraic fact.
(c) Only Prop 5.3 (doubling-map chaos) and the "free phase" of Thm 5.1 use non-torsion points of $\mathbb T$, and both come from an arbitrary real **seed** (F7).
**Verdict.** The §5.1 rows "fixed-point property" and "consequence for D4" are mis-specified. The static S¹ content is a restatement of ℤ/4 (Post 4-valued with reflection negation) and of Kleene/FOUR (F4).
**Fix.** Replace "π₁ ≠ 0" with "a fixed-point-free translation is definable". Add a row "smallest value group giving the same static results: ℤ/4 (unary), ℚ/ℤ (Prop 2.4)". Make the G1 sub-claim "not just a ℤ/2 relabelling" read "not a ℤ/2 relabelling, but a ℤ/4 / FOUR relabelling statically".

### F3 · SERIOUS · The G1 verdict line attacks a system the proposal did not intend (CORE top line, §1.4, §2)
**Claim.** "NO for the intended system … the intended static S¹ theory (rotation negation, transparent T) is trivial (Thm 2.1)."
**Problem.** PROPOSAL §1 says the liar "would correspond to non-trivial monodromy … *rather than* to an inconsistency", and deliverable §4.2 already expects "a static circle-valued liar has no solution; the monodromic/revision-indexed version is solvable". So the static transparent system is the proposal's **foil**, not its intended system, and Thm 2.1 is the expected first half of deliverable 2. The intended system is $\mathsf S^{\mathbb T}_{\mathrm{mon}}$, which CORE itself finds consistent (Prop 2.5) and equivalent to revision theory (Thm 5.1). The orchestrator decides gates "from the verdict lines only" (PLAN §4), so this framing can trigger the wrong no-go branch ("S trivial → stop, negative result") when the right branch is "S ≅ revision theory → restatement + formalization paper".
**Verdict.** Thm 2.1 is correct but **trivial** (it is W1, `no_static_liar`) and a **restatement** of Post's cyclic negation (C7) and of Lawvere/Yanofsky (G1, G2). The verdict line is mis-specified.
**Fix.** Rewrite the G1 line as: "Static transparent S¹ with rotation: trivial (expected, Post/Lawvere). Intended monodromic S¹: consistent, ⊇ Q, ≅ revision theory + free phase (restatement). Static unary reflection fragment: consistent ≅ Kleene/FOUR (restatement). P-track: no escape for r.e. Π₁-sound S (Thm 6.1)." Gate G1 then lands on the "restatement" branch.

### F4 · SERIOUS · No proof system S is actually specified; the arithmetic ↔ T-part interface is missing (CORE §1.2, §1.4; PLAN W9)
**Claim.** $\mathsf S^K_{\mathrm{stat}}$, $\mathsf S^{\mathbb T}_{\mathrm{un}}$ and $\mathsf S^K_{\mathrm{mon}}$ are proof systems: classical PA on $\mathcal L_A$ + "group-logic axioms" (MLL sequents + group laws) on the T-part + transparency or FS rules. §6 then rates them r.e. and Π₁-sound.
**Problem.** Two logics share the T-free sentences, but no rule says how they interact.
(a) Thm 2.1's syntactic half needs "a false T-free φ ⊣⊢ ⊥" and "⊢ ⊥ ⇒ ⊢ 0=1". If the bridge axiom is "φ ⊣⊢ ⊥ for every *false* φ" (the semantic clause), the system is **not r.e.**, and the §6 table entry "r.e.: yes" is wrong. If it is "PA ⊢ ¬φ ⇒ φ ⊣⊢ ⊥", it is r.e., but then a static valuation is not the same as a model of the calculus, and the soundness/completeness link the proofs use ("syntactically ⊢⊥", "the calculus is sound for this model") is unproved.
(b) Thm 2.3 needs the T-part rules to be **non-classical** (see F5). It is unsaid which classical sequent rules may act on T-formulas.
(c) "Internal" validity (⊗Γ ⊸ ⅋Δ designated) makes Mix fail and ⊗ ≠ conjunction: on ℤ/2, ⊗ is XNOR, so two false sentences fuse to a designated one. The linear-logic names will mislead the Lean Challenge author (PLAN §4 Q2 "words").
**Verdict.** mis-specified: W9 is still open, and §6's r.e./Π₁-soundness column rests on it.
**Fix.** Write each S as an explicit sequent calculus: the rule list, the bridge rule (recommend "PA ⊢ φ ⇒ ⊢ φ" and "PA ⊢ ¬φ ⇒ φ ⊢ ⊥"), and which structural rules apply to which formulas. Prove soundness for the intended valuations once. Rename ⊗ "group sum" in any Lean file.

### F5 · SERIOUS · Thm 2.3 (non-triviality pillar of G1) carries hidden restrictions and is close to empty (CORE §2)
**Claim.** $\mathsf S^{\mathbb T}_{\mathrm{un}}$ has a static ℕ-model; it is consistent, non-trivial and contains Q (even PA).
**Problems (hidden hypotheses).**
1. *Transparency only for fragment codes.* If $t$ codes an $\mathcal L_T$-sentence outside the fragment (say $T(a)\otimes T(b)$), the proof's chain stops neither at a T-free sentence nor at a non-code. The proof silently treats such codes as non-codes (value false). So $T$ is a truth predicate for the fragment only, and transparency fails for the rest of $\mathcal L_T$. State it.
2. *Quantifiers.* The fragment excludes "binary connectives" over T-formulas but does not exclude ∀x/∃x over them; quantifiers into T must be excluded explicitly (it is only said later, in §4(a)).
3. *Classical rules on T-formulas are unsound.* With $\lambda\equiv\neg T\ulcorner\lambda\urcorner$ valued ¼, the rule ¬R ($\Gamma,A\vdash\Delta\Rightarrow\Gamma\vdash\neg A,\Delta$) takes the valid $\lambda\vdash\lambda$ to $\vdash\neg\lambda,\lambda$, which is not valid. So "classical logic on the T-free part" must be fenced off, and $\mathsf S^{\mathbb T}_{\mathrm{un}}$ is a strong-Kleene/PKF-type calculus (B3) on the T-part.
4. *Content.* The T-part proves $\neg^kT(t)$ only where the chain is grounded, and every closed term is evaluated by PA. So $\mathsf S^{\mathbb T}_{\mathrm{un}}$ is a conservative extension of PA whose T-theorems are those of the disquotation schema restricted to grounded unary chains (cf. Halbach's TB/PKF, B3, B8). "Contains Q" comes entirely from the classical part.
**Verdict.** correct under the stated fixes, but a **restatement** (Kripke strong-Kleene least fixed point restricted to unary ¬, B1/B3) and nearly **trivial**. The value ¼ could be Kleene's ½ on $\{0,\tfrac12,1\}$.
**Fix.** Add hypotheses 1–3 to the theorem. Replace "contains Q" with "is a conservative extension of PA". The G1 criterion "S exists, non-trivial, ⊇ Q" is then met only in this weak sense, and the verdict line should say so.

### F6 · SERIOUS · Thm 2.2 contradicts itself, and the §5.1 S¹-vs-[0,1] comparison uses two different standards (CORE §2, §5.1)
**Claim.** Thm 2.2 [Cite]: Ł + PA + transparent T "has a model over [0,1]; a fixed point exists because the connectives are continuous (Brouwer/Schauder)", **but** ℕ cannot be its domain. Table §5.1: "[0,1]: largest consistent static T-fragment = full Ł∀ language (HPS)", versus S¹: "single-axis unary fragment".
**Problem.** If Schauder–Tychonoff applied to $[0,1]^{\mathrm{Sent}}$ with ℕ as domain, it would give a **standard** model, contradicting the second half. It does not apply: each quantified sentence depends on infinitely many coordinates, and inf/sup over ℕ is only semicontinuous in the product topology (same point as F1). The continuity argument covers only the quantifier-free T-language. There, [0,1] does have an ℕ-model for **all** Łukasiewicz connectives (⊗, ⊕, min, max, ¬), because each sentence depends on finitely many atoms.
So the table compares "has an ℕ-model" (S¹ column) with "is consistent, models non-standard" (HPS column).
**Verdict.** mis-specified (the [Cite] is paraphrased into a false mechanism).
**Fix.** Split Thm 2.2: (i) quantifier-free Ł + transparent T has a static ℕ-model (Schauder–Tychonoff; White E1 for comprehension); (ii) with Ł∀ quantifiers, HPS/Restall: consistent but no standard model; and state where HPS's consistency proof really comes from (G-2.2, read E3). In §5.1, compare like with like. Quantifier-free with ℕ-domain: [0,1] admits all connectives; S¹ admits only single-axis unary. That is a **stronger** negative result for S¹ than the one stated.

### F7 · SERIOUS · The "dynamic" S¹ separations live in arbitrary real seeds, not in sentences (CORE Thm 5.1, Prop 5.3)
**Claim.** Prop 5.3 [Thm, novelty unchecked]: $D\equiv T\ulcorner D\urcorner\otimes T\ulcorner D\urcorner$ has the doubling map as revision map (chaos, entropy log 2), so monodromic $\mathbb T$ separates from ℤ/2 and Łukasiewicz. Thm 5.1: the monodromic rotation liar is period-2 revision ⊕ a free "gauge phase" θ.
**Problems.**
1. *Seeds.* Statically $D$ has the value 0 ($x=2x$). Chaos appears only for initial hypotheses $v_0(T\ulcorner D\urcorner)$ outside ℚ/ℤ. Every value a sentence can be *forced* to take lies in a torsion subgroup (dyadic rationals here), where the doubling orbit hits 0 in finitely many steps. On ℚ/ℤ every orbit is eventually periodic. So the "chaos" is a property of irrational seeds with no logical reading. Likewise θ in Thm 5.1 is just the **initial hypothesis** of revision theory (which ℤ/2 revision also leaves free, with two choices).
2. *Connective mismatch.* The "same" $D$ uses group addition on $\mathbb T$, the Łukasiewicz t-norm on [0,1] and XNOR on ℤ/2. The separation compares three different connectives, not three value spaces. On [0,1], the connective $x\mapsto 2x \bmod 1$ or a tent map gives the same chaos (Mar–Grim A8, Grim A9).
3. *Thm 5.1* is the one-line recursion $v_{n+1}=v_n+\tfrac12$. The "bijection onto $\mathbb T\times\{\text{period-2 sequences}\}/\!\sim$" is a roundabout way of saying the solution set is $\{\theta+\tfrac n2\}$, a $\mathbb T$-torsor.
**Verdict.** Thm 5.1: correct, **trivial**, **restatement** (Gupta–Belnap A4, Kauffman–Varela C3, Kauffman C5; it is the proposal's own `liar_revision_step`). Prop 5.3: correct; standard toral-endomorphism dynamics plus Mar–Grim; the separation claim is mis-specified.
**Fix.** Restate Prop 5.3 as "with group connectives and seeds in $\mathbb T$, revision dynamics are toral endomorphisms; restricted to logically definable seeds (torsion), every orbit is eventually periodic". Drop "separates from Łukasiewicz" unless the same connective is used. In Lean, `monodromic_liar_iff_revision` holds by unfolding the definition (W8-style risk): the Challenge file must state it about a valuation of a **language** (draft C-3 below), not about a bare sequence.

### F8 · SERIOUS · Thm 6.1 / Cor 6.2 swap "consistent" for "Π₁-sound", so they do not answer Q3 as claimed (CORE §6)
**Claim.** Thm 6.1: any r.e., Π₁-sound S in any logic misses a true Π₁ sentence. Cor 6.2: hence classical logic is not an essential hypothesis, and only (R) or (Π) can go; "Theorem 6.1 already settles what matters here".
**Problems.**
1. *Correct but known.* Thm 6.1 is the computability form of Gödel I (Kleene 1936/1943; Post 1944: true Π₁ is co-r.e.-complete). It is a restatement, as CORE half-admits ("Kleene/Post style"). LITMAP has no row for it.
2. *Different hypothesis.* Gödel–Rosser needs only **consistency** + ⊇ Q. Thm 6.1 needs Π₁-**soundness**, which is much stronger (PA + ¬Con(PA) is consistent, r.e., ⊇ Q and not Π₁-sound). Q3 asks which of "consistent, r.e., ⊇ Q, classical" S drops. For a non-classical S that is consistent (non-trivial) but **not** Π₁-sound, Thm 6.1 is silent, and whether classical logic is needed for the Rosser form is exactly G-6.2, which is left open. So "settles what matters" is overstated.
3. *What "any logic" means formally.* Since the proof never uses closure under any rule, "S in any logic" collapses to "any r.e. set of $\mathcal L_A$-sentences". The **logic plays no role at all**. Say so: it is the exact formal statement HANDOFF item 7 asks for (draft C-5 below).
4. *Same syntax assumed.* "S ⊢ φ" for a Π₁ φ presupposes that S's ¬ and ∀ on T-free sentences are the classical ones (C1). For a system that reads ∀ as inf on [0,1], "Π₁-sound" needs a translation. State it.
**Verdict.** Thm 6.1: substantive for the P-track, but a **restatement** (Kleene/Post). Cor 6.2: overstated.
**Fix.** Cite Kleene/Post (add a LITMAP row). Rephrase Cor 6.2: "for Π₁-sound r.e. S, no change of logic or values escapes; for merely consistent S the question is Rosser's form in non-classical logic (G-6.2, open)". Add the one-line formal statement of 6.1 (C-5).

### F9 · MINOR · "Exactly Belnap–Dunn FOUR" is the wrong logic for designated value {0} (CORE §4(c), Prop 4.2, §7)
With only $0$ designated, $\pm i$ are both undesignated and ¬-fixed. The unary logic is then strong Kleene K3 (one gap, duplicated). With truth-order inf it is the **Exactly True Logic** of Pietz & Rivieccio ("Nothing but the truth", JPL 42, 2013 ☑ from memory), not FDE (FDE designates {t, b}). Restatement verdict unchanged, but name the right logic.
**Fix.** State the designated set in Prop 4.2, cite K3/ETL, and add Pietz–Rivieccio and Fitting (bilattices) to LITMAP. Fitting is cited in §4(c) but has no LITMAP row.

### F10 · MINOR · Attribution of Kauffman's / Spencer-Brown's *i* conflicts between Obs 1.1 and §7 (CORE §1.2, §5, §7; LITMAP C1, C3)
Obs 1.1 says Kauffman's and Spencer-Brown's imaginary value is "the fixed point of **reflection**" (static). But LITMAP C1 (Spencer-Brown: imaginary value "realised as oscillation in time") and C3 (Kauffman–Varela waveforms $i=[0,1,0,1\dots]$, $j=[1,0,1,0\dots]$, with ¬ swapping them) describe the **rotation/monodromic** mechanism. CORE §7 uses exactly that for Thm 5.1. The static reflection-fixed value is Varela's autonomous third value (C2) or Kripke's gap. Hellerstein's Diamond (C6) is cited for "¬I = I", but LITMAP marks those truth tables ⚠ (blog extraction). If Diamond's ¬ swaps I and J, Diamond sits on the rotation side, not the reflection side.
**Fix.** In Obs 1.1, attribute the reflection fixed point to Varela 1975 / Kripke, and the rotation-plus-shift reading to Spencer-Brown, Kauffman–Varela and Kauffman (C1, C3, C5). Verify Diamond's ¬ in the book before "S¹ static = Diamond" is used anywhere.

### F11 · MINOR · Conj 3.3's "in other words" set is falsified by a non-involutive negation (CORE §3)
Every integer-affine $f(x)=kx+\tfrac12$ with $k$ odd extends Boolean ¬. Take $f(x)=-3x+\tfrac12$, i.e. $\neg A\otimes\neg A\otimes\neg A$ used as a *primitive unary* connective. Then the $f$-liar $p\equiv f(T\ulcorner p\urcorner)$ needs $4x=\tfrac12$, so $x\in\{\tfrac18,\tfrac38,\tfrac58,\tfrac78\}$, with **no** value in $\{0,\tfrac14,\tfrac12,\tfrac34\}$. Yet the $f$-only unary fragment is consistent: give ungrounded sentences $\tfrac18$, which $f$ fixes, as in Thm 2.3. The general wording "fixed-point set of *one* reflection" survives ($\tfrac18\in\mathrm{Fix}(x\mapsto\tfrac14-x)$), but the "in other words" set $\{\pm1,\pm i\}$ and "liar = $i$" do not. Among $k$ odd, only $k=\pm1$ give involutions, so reflection is the unique involutive non-rotation negation. That is a defensible design axiom, but it must be stated.
For the connectives of §1.2, Conj 3.3 looks like a **finite clone case-check**: ⊗-only fragments have the all-0 model, ⅋-only fragments the all-½ model, {⊗,⊸} with only true constants has the all-0 model, and {⊗,⅋}, {⊸,⅋}, {¬,⊗}, {¬,⅋}, ⊗ + a false constant and ⅋ + a true constant all define a translation by ½. It should be proved that way rather than left as a conjecture.
**Fix.** Add "negation is an involution" (or restrict to the §1.2 connectives) to Conj 3.3, replace the "in other words" set with "Fix(r) ∪ {0,½} for some reflection r", and prove it by the case check.

### F12 · MINOR · "Curry is solvable for every B" is true per sentence but not per language (CORE §3)
Each single Curry sentence $T\ulcorner C\urcorner\multimap B$ has a value. But the language with ⊸ on T-formulas and both a true and a false T-free B is **trivial** by CORE's own Thm 3.2 (two reflection axes give a rotation). Prop 5.2's "the reflection liar is also the Curry sentence" lives in that trivial language when read with ⊸.
**Fix.** Say "Curry sentences are individually solvable; any language that contains them for both a true and a false B is trivial (Thm 3.2)". Restrict Prop 5.2 to the ¬-reading.

### F13 · MINOR · "With ℤ/2 values S_mon is FS" is false for the group connectives; Conj 4.4 inherits this (CORE §4)
Over ℤ/2 the §1.2 connectives generate only Post's affine clone L (Obs 1.2): no ∧, no classical →. FS and McGee's theorem (A7) need $T(\neg)$, $T(\to)$ (or ∧) and ∀. So $\mathsf S^{\mathbb Z/2}_{\mathrm{mon}}$ is FS **only if classical ∧/→/∀ are added to the T-part**, and Conj 4.4's "McGee's commutation hypotheses" cannot even be stated for $\mathsf S^{\mathbb T}_{\mathrm{mon}}$ until a ∀ exists (the aggregation gap; see F1).
**Fix.** State which connectives $\mathsf S_{\mathrm{mon}}$ has. Re-pose Conj 4.4 after O-4 is reformulated.

### F14 · MINOR · Burgess 1986 is applied to a notion CORE never defines (CORE §6 table; LITMAP A12)
Burgess's complexity results concern **transfinite** revision sequences with limit rules (Herzberger/Gupta stability). CORE's monodromic valuations are indexed by ℕ or ℤ only, with no limit stages, so "monodromic stable-truth consequence" is undefined in CORE. LITMAP A12 (added during this review) confirms the bibliographic data but says the "Π¹₂-complete" wording is from memory.
**Fix.** Either define transfinite monodromic sequences with a limit rule and then cite Burgess, or replace the row with the ω-stage notion ("eventually designated in every sequence") and give its complexity separately. "Not r.e." is very likely true either way, but it is not shown.

### F15 · MINOR · Łukasiewicz row: "r.e.: yes" needs a qualifier (CORE §6 table)
Standard first-order Łukasiewicz consequence over [0,1] is **not** recursively axiomatizable (Scarpellini 1962, JSL 27 ☑ from memory). The HPS/Restall theories are r.e. only as Hájek-style Ł∀ calculi, which are incomplete for [0,1]. CORE should say which one the row means. Thm 6.1 applies only to the calculus.
**Fix.** "r.e. (as the Ł∀ calculus; not as [0,1]-consequence, Scarpellini)". Add Scarpellini to LITMAP.

### F16 · MINOR · Post's cyclic negation has no fixed point for every m ≥ 2, not just even m (LITMAP C7; CORE §7)
$x=x+1 \pmod m$ is never solvable for $m\ge2$. Parity matters only for a different question: whether rotation by a *half* turn exists and extends Boolean ¬ on an embedded $\{0,\tfrac m2\}$. "Thm 2.1 is the continuous version of Post's even-m no-go" should read "of the fixed-point-freeness of cyclic negation (any m); for even m the half-turn extends Boolean ¬". Also, Post did not discuss the liar: this is a later observation, not Post's result.
**Fix.** Correct C7 and §7.

### F17 · MINOR · "𝕋 has no lattice order" is overstated (CORE Obs 1.2, §4, §5.1)
Any set carries lattice orders, and §4(c) itself uses one on four points of 𝕋. The true statement is "𝕋 carries no lattice-ordered-group structure", since ℓ-groups are torsion-free and 𝕋 has torsion. Whether some *continuous* lattice operations exist on S¹ is a separate question that CORE does not settle. The "aggregation gap" is a design constraint (group connectives only), not a theorem about 𝕋.
**Fix.** Rephrase Obs 1.2 and the §5.1 row "lattice/quantifiers: none".

### F18 · MINOR · Prop 2.4 is a known linear-algebra fact; the gap G-2.4 closes in two lines (CORE §2)
For integer systems with finitely supported rows over a divisible group $D$, solvability ⇔ $c$ kills every integer row relation. Proof: $c$ defines a homomorphism on the row group that factors through its image in $\mathbb Z^{(\mathrm{Sent})}$ exactly under that condition, and $D$ is injective (Baer), so it extends. No SNF, Pontryagin duality or Tychonoff is needed, and it holds for ℚ/ℤ (F2). In Abramsky et al.'s language this is an **All-vs-Nothing** argument over ℤ/n coefficients (H1; also Abramsky–Mansfield–Soares Barbosa 2011 on the cohomology of non-locality ☑ from memory). So "liar = monodromy" becomes "liar = AvN obstruction", which is a restatement.
**Fix.** Replace the sketch with the injectivity proof and cite AvN. The ℤ/2 version needs $\mathbb F_2$-coefficients and is still fine.

### F19 · MINOR · The WS-E shadow bridge hides Craig's trick and a conservativity lemma (CORE §6 "Bridge advice")
(a) Foundation's `incomplete` needs `[T.Δ₁]`, a Δ₁-definable **axiom** set. The shadow $\{\varphi\in\mathcal L_A : S\vdash\varphi\}$ is a Σ₁ set of **theorems**. Going from one to the other needs Craig's re-axiomatization. Checked: Foundation (pinned `1a233b4f`) has it, in `Foundation/FirstOrder/Arithmetic/Bootstrapping/Syntax/CraigTrick.lean` (`Theory.craig`, "the theorems of an r.e. theory form an r.e. set"). So this is a wiring task, not a gap, but it must be named in the BRIDGE plan.
(b) If $\mathsf S^{\mathbb T}_{\mathrm{un}}$ is conservative over PA (F5.4), the shadow **is** PA, and "S is incomplete anyway" is Gödel for PA with nothing from S used. That is honest and not a type mismatch, but it is trivial in content. Say so in the ledger (W8).
**Fix.** Add "use Foundation's Craig trick" and "conservativity of the T-part" as explicit WS-E tasks and ledger rows.

### F20 · MINOR · The proposal's "half-negation by i" (rotation by ¼) is never analysed (PROPOSAL §1; CORE §1.2)
PROPOSAL names two negations: multiplication by $e^{i\pi}$ and the "half-negation" by $i$. CORE treats only the half-turn ρ and the reflection. Rotation by ¼ does not extend Boolean ¬ (it maps $0\mapsto\tfrac14$), its static liar has no solution, and its monodromic liar has period 4, which is ℤ/4 Post cyclic revision. That is a one-paragraph restatement, but it should be on record.
**Fix.** Add a remark in §1.2 or §5.

### F21 · MINOR · [0,1]: "reflection $1-v$ only; no rotation exists" (CORE §5.1)
Every continuous $f$ with $f(0)=1$, $f(1)=0$ extends Boolean ¬ (e.g. $1-v^2$), and all of them have fixed points (IVT). "Only" is true for *affine involutions*. Rotations indeed do not exist (no fixed-point-free continuous self-map of [0,1]).
**Fix.** Qualify as "affine involutive negations".

### F22 · MINOR · Prop 2.5's sketch proves the easy part and skips the hard one (CORE §2)
T-commutation holds at **every** stage $n\ge1$ of **every** revision sequence (with any $v_0$), so "starting at $v_0\equiv0$" does no work. The real issue is NEC: $\vdash A\Rightarrow\vdash T\ulcorner A\urcorner$ is sound only if $A$ is designated at stage $n-1$, including the arbitrary stage 0. Halbach's FS proof handles this by counting NEC depth (A6). This is already G-1.2, but Prop 2.5 should be labelled [Prop†] with that gap in its statement, not after it.
**Fix.** Move the gap into the statement and give the depth-indexed soundness ("$\mathsf S_{\mathrm{mon}}\vdash_k A$ ⇒ $A$ designated at all stages $\ge k$").

### F23 · MINOR · CORE cites works that LITMAP does not list (CORE §3, §4, §5, §6; LITMAP)
The following have no LITMAP row (checked by search of `lit/LITMAP.md` and `lit/refs.bib`): Fitting (bilattices, §4(c)) · Meyer–Slaney 1989 abelian logic, Casari (§3, G-3.1) · Grim–Mar–St. Denis 1998 (§5.3) · Kleene/Post for Thm 6.1 (§6) · and, from this review, Pietz–Rivieccio 2013 (F9), Scarpellini 1962 (F15), and the Abramsky–Mansfield–Soares Barbosa All-vs-Nothing papers (F18). Burgess 1986 was added as A12 during this review.
**Fix.** WS-A adds rows. CORE marks each until it is verified.

## Note: CORE "P1 FINAL" appeared at 16:25:54, after these findings were written
The review covers the P0 draft only. A **grep-level** skim of the P1 final (not a re-review) suggests:
- **Still open:** F1, since O-4 is unchanged and still asks for a "continuous" Q (P1 line 128). F16, since §7 still says "Post's even-m no-go".
- **Apparently addressed independently:** F2 (the verdict line now says "only through divisibility and ℚ/ℤ, never topology"), F6 (P1 adds "inf is only upper semicontinuous [Thm]"), F9 (designated {⊤} noted in Prop 4.2a), F18 (Thm 2.4 = AvN).
- **Not checked:** all the others. P1 final also adds Restall's venue conflict for `lit/` (Logique et Analyse 36 (1993) 25–38 vs LITMAP E2's 1992 data).
A REVIEW-2 of CORE P1 final is recommended at P2 (PLAN: "G(review of H)").

## LITMAP spot-check (rows CORE relies on)

| Row | LITMAP mark | Used by CORE for | Spot-check result |
|---|---|---|---|
| C7 Post 1921 | ☑ | Thm 2.1 "continuous Post" | Relation stated wrongly ("even m"); see F16. Bibliographic data not rechecked. |
| C3 Kauffman–Varela 1980 | ☑ | Thm 5.1 restatement | Content as LITMAP states it supports the **rotation** reading, which conflicts with Obs 1.1 (F10). |
| C6 Hellerstein, Diamond | ✅ / ⚠ tables | §7 "S¹ static = Diamond" | **NOT CHECKED.** A web search (2026-12-08) found only book listings, no negation table. The ⚠ stands: do not use Diamond as the anchor of Conj 3.3 until ¬I, ¬J are read in the book. |
| E2 Restall 1992, E3 HPS 2000 | ☑ | Thm 2.2, §4 baseline, §5.1 | Bibliographic data of E3 confirmed (JSL 65(1):339–346, 2000; Cambridge and PhilArchive listings). Content ("consistent, no standard model") **NOT CHECKED** online; abstract not retrieved. CORE's paraphrase of the mechanism is wrong regardless (F6). |
| E6 Bacon 2013 | ✅ | §7, O-4 test | Not rechecked. Relevance confirmed by F1: O-4 must be posed proof-theoretically, which makes E6 the decisive test. |
| F5 Field 2008 | ☑ | §7 "novelty must be S¹-specific" | Consistent with the standard account (models over standard ℕ). Accepted. |
| A6 Halbach 1994, A7 McGee 1985 | ☑ | Prop 2.5, §4, §6 | Standard. But McGee's hypotheses do not fit the affine connectives (F13). |
| H1 Abramsky et al. 2015 | ✅ | §7 "best home for liar = monodromy" | Accepted. The precise match is AvN over ℤ/n (F18). |
| A12 Burgess 1986 | ✅ bib, claim from memory | §6 table | Applied to an undefined ω-stage notion (F14). |
| D7 Friedman–Meyer 1992 | ☑ | §7 remark on Q | Accepted; it is correct that Thm 6.1 does not need Q. |

## Verdict per claim

| Claim | Verdict | Known as / note |
|---|---|---|
| Obs 1.1 (two negations) | substantive (small), attribution wrong | F10 |
| Obs 1.2 (affine clone; no lattice) | correct / overstated | Post's clone L; F17 |
| Thm 2.1 static obstruction | **trivial**, restatement | W1; Post cyclic negation; Lawvere/Yanofsky (F3) |
| Thm 2.2 [0,1] | mis-specified paraphrase | HPS/Restall (F6) |
| Thm 2.3 unary fragment | restatement, nearly trivial; hidden hypotheses | Kripke SK / PKF restricted to ¬ (F5) |
| Prop 2.4 solvability | correct, restatement | injective modules (Baer); AvN (F18) |
| Prop 2.5 S_mon consistent | plausible, gap in the wrong place | Halbach FS (F22) |
| Prop 3.1 structural profile | correct | MLL in a group model; Mix fails (F4c) |
| Curry check | correct per sentence; misleading per language | F12 |
| Thm 3.2 two Curry = rotation | correct, trivial | dihedral group; AvN instance |
| Conj 3.3 | false as worded; likely a finite case-check with an involution axiom | F11 |
| Prop 4.1 revenge | correct, trivial | Field's determinacy revenge; Boolean liar |
| Prop 4.2 FOUR | restatement, wrong logic named | K3 / ETL (F9) |
| O-4 / Conj 4.3 | **mis-specified (ill-posed)** | F1 |
| Conj 4.4 | not yet statable | F13 |
| Thm 5.1 restatement | correct, **trivial**, restatement | Gupta–Belnap, Kauffman–Varela (F7) |
| Prop 5.2 static separation | correct, restatement | Kleene ½ / FOUR (F2) |
| Prop 5.3 dynamic separation | correct dynamics; separation mis-specified | toral endomorphisms; Mar–Grim (F7) |
| Remark 6.0 | correct | W4 |
| Thm 6.1 | correct, substantive for P-track, restatement | Kleene/Post (F8) |
| Cor 6.2 | overstated | Π₁-sound ≠ consistent (F8) |
| §6 table | partly unsupported | F4, F14, F15 |
| Bridge advice | sound; Craig wiring + conservativity unstated | F19 |

## Proposed frozen statements for `lean/Challenge/` (PROPOSALS ONLY: no file was created in `lean/`)

Written by the WS-G reviewer from CORE P0, as PLAN §4 Q3 asks. **Type-checked on 2026-12-08** against the project toolchain (Lean v4.36.0, Mathlib v4.36.0, Foundation `1a233b4f`) by `lake env lean` on copies in this session's scratchpad: every statement elaborates, with `sorry` bodies only. No file was written in `lean/`. Proposed split: `Challenge/Static.lean` (C-0…C-2′), `Challenge/Monodromic.lean` (C-3), `Challenge/Thm61.lean` (C-5).

**Silly-case hunt, done before drafting.**
1. *Inconsistent diagonal hypothesis.* "Every function `F : ℕ → TForm` has a code `c` with `decode c = F c`" is **contradictory**: take `F c := if decode c = some (tAtom 0) then const true else tAtom 0`. A Challenge with it would be provable by anything. Hence `HasDiagonal` quantifies over **schemes** (formulas with one code variable), and **C-0** asks for a witness. A witness exists: enumerate the countably many schemes $F_k$, pick distinct codes $c_k$, set `decode c_k := F_k.subst c_k`.
2. *Identity rotation.* If *false* were 0 (wrong period or a coercion slip), C-1 would be false and C-2 trivial. Hence the sanity lemma `falseV_ne_zero`.
3. *Trivial C-2.* "∃ x transparent" must not be satisfiable by one constant: a code of `const true` forces 0, and the liar forces ¼ or ¾, so no constant works. C-2 quantifies over **all** unary codings, the diagonal ones included.
4. *Definitional C-3.* Thm 5.1 is the recursion itself (F7). C-3 is stated about a valuation of a language, plus the converse "every phase occurs", so the proof must at least build a whole sequence. With ℕ-indexed stages that is still easy. A ℤ-indexed version needs backward orbits (an inverse-limit/compactness argument) and is the more honest test. Proposed as an optional C-3ℤ.
5. *C-5 "any logic".* The formal reading is "any set S of arithmetic sentences", with no closure assumed (F8.3). Degenerate S = ∅ makes the conclusion easy, which is correct behaviour.

```lean
import Mathlib

namespace GodelMonodromy.Challenge

/-- The circle `ℝ/ℤ`. `0` is *true*, `1/2` is *false*. -/
abbrev Val := AddCircle (1 : ℝ)

/-- The value *false*: `1/2` in `ℝ/ℤ`. -/
noncomputable def falseV : Val := ((1 / 2 : ℝ) : Val)

/-- Formulas of the truth part. `tVar` is the one free code variable, used only to build
diagonal schemes. -/
inductive TForm where
  /-- the truth predicate applied to the numeral `c` -/
  | tAtom : ℕ → TForm
  /-- the truth predicate applied to the free code variable -/
  | tVar : TForm
  /-- a T-free sentence whose classical truth value is `b` -/
  | const : Bool → TForm
  /-- rotation negation: value plus one half -/
  | rot : TForm → TForm
  /-- reflection negation: one half minus value -/
  | refl : TForm → TForm
  /-- group sum ("fusion"): sum of the two values -/
  | sum : TForm → TForm → TForm

/-- Put the code `c` in place of the free code variable. -/
def TForm.subst (c : ℕ) : TForm → TForm
  | .tAtom d => .tAtom d
  | .tVar => .tAtom c
  | .const b => .const b
  | .rot A => .rot (A.subst c)
  | .refl A => .refl (A.subst c)
  | .sum A B => .sum (A.subst c) (B.subst c)

/-- The value of a formula, given the values `x c` of the atoms `tAtom c`. -/
noncomputable def TForm.eval (x : ℕ → Val) : TForm → Val
  | .tAtom c => x c
  | .tVar => falseV
  | .const b => if b then 0 else falseV
  | .rot A => A.eval x + falseV
  | .refl A => falseV - A.eval x
  | .sum A B => A.eval x + B.eval x

/-- The formula uses only atoms, constants and reflection. -/
def TForm.Unary : TForm → Prop
  | .tAtom _ => True
  | .tVar => True
  | .const _ => True
  | .refl A => A.Unary
  | .rot _ => False
  | .sum _ _ => False

/-- Every scheme `F` has a code `c` that decodes to `F` with `c` put in. -/
def HasDiagonal (decode : ℕ → Option TForm) : Prop :=
  ∀ F : TForm, ∃ c : ℕ, decode c = some (F.subst c)

/-- `x` gives each atom the value of the sentence its code decodes to; non-codes get *false*. -/
def Transparent (decode : ℕ → Option TForm) (x : ℕ → Val) : Prop :=
  ∀ c : ℕ, x c = match decode c with
    | some A => A.eval x
    | none => falseV

/-- Stages `x n`: the atoms at stage `n + 1` get the stage-`n` value of the decoded sentence. -/
def Monodromic (decode : ℕ → Option TForm) (x : ℕ → ℕ → Val) : Prop :=
  ∀ n c, x (n + 1) c = match decode c with
    | some A => A.eval (x n)
    | none => falseV

/-- Sanity (silly-case guard): *false* is not *true*. -/
theorem falseV_ne_zero : falseV ≠ 0 := sorry

/-- C-0 Non-vacuity: diagonal codings exist. -/
theorem hasDiagonal_exists : ∃ decode : ℕ → Option TForm, HasDiagonal decode := sorry

/-- C-1 (CORE Thm 2.1): with rotation in the language, a diagonal coding has no static
transparent valuation. -/
theorem static_obstruction (decode : ℕ → Option TForm) (h : HasDiagonal decode) :
    ¬ ∃ x : ℕ → Val, Transparent decode x := sorry

/-- C-2 (CORE Thm 2.3): every coding of unary sentences has a static transparent valuation. -/
theorem unary_static_model (decode : ℕ → Option TForm)
    (hU : ∀ c A, decode c = some A → A.Unary) :
    ∃ x : ℕ → Val, Transparent decode x := sorry

/-- C-2′ (CORE Prop 5.2): some coding of unary sentences has no Boolean-valued transparent
valuation. -/
theorem unary_no_boolean_model :
    ∃ decode : ℕ → Option TForm, (∀ c A, decode c = some A → A.Unary) ∧
      ¬ ∃ x : ℕ → Val, Transparent decode x ∧ ∀ c, x c = 0 ∨ x c = falseV := sorry

/-- C-3 (CORE Thm 5.1): at a code of the rotation liar, every monodromic valuation advances by
one half per stage, and every starting phase occurs. -/
theorem monodromic_liar (decode : ℕ → Option TForm) (c : ℕ)
    (hc : decode c = some (.rot (.tAtom c))) :
    (∀ x, Monodromic decode x → ∀ n : ℕ, x n c = x 0 c + n • falseV) ∧
      (∀ θ : Val, ∃ x, Monodromic decode x ∧ x 0 c = θ) := sorry

end GodelMonodromy.Challenge
```

```lean
import Foundation.FirstOrder.Incompleteness.First

open FFL FFL.FirstOrder FFL.FirstOrder.Arithmetic

/-- C-5 (CORE Thm 6.1). `S` is an arbitrary set of arithmetic sentences ("the theorems of S,
in any logic"); no closure under any rule is assumed. -/
theorem thm61 (S : Set ArithmeticSentence)
    (hRE : REPred (fun n : ℕ => ∃ σ ∈ S, Encodable.encode σ = n))
    (hSound : ∀ σ ∈ S, ℬ[<, ℒₒᵣ].Hierarchy 𝚷 1 σ → ℕ↓[ℒₒᵣ] ⊧ σ) :
    ∃ σ : ArithmeticSentence, ℬ[<, ℒₒᵣ].Hierarchy 𝚷 1 σ ∧ ℕ↓[ℒₒᵣ] ⊧ σ ∧ σ ∉ S := sorry
```

**Notes for whoever freezes these.**
- `open … Arithmetic` plus Foundation's scoped notation (`ℬ[<, ℒₒᵣ]`, `ℕ↓[ℒₒᵣ] ⊧`, `𝚷`) is library notation, not custom notation, so it passes Q2. The comparator config should still pin it.
- C-1 is deliberately weak: it is W1 plus diagonalization. Variants for "⊗ with a false constant" and "⊗ with ¬" need a fragment predicate like `Unary`. Add them only if Thm 2.1's full form stays a headline.
- C-2 is the genuinely non-trivial proof here: an infinite chain analysis, or Prop 2.4 via injectivity of `AddCircle`.
- The arithmetic part (Q/PA, "contains Q") is **not** in C-1…C-3: T-free sentences are reduced to `const b`. That is a deliberate abstraction and must be written in the ledger (W8).
- The Lawvere instance and the shadow bridge are not drafted: CORE P0 gives no statement precise enough (LAWVERE.md and BRIDGE.md own them).
