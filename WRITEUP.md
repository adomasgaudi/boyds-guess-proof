# What the topology of the truth value adds to self-reference

### Circle-valued truth, monodromy, and why Gödel incompleteness survives

> **Write-up status: DRAFT, started 2026-12-08.** Sections marked **✅ settled** are filled in from the project files named in each section. Sections marked **⏳ PLACEHOLDER** wait for work still in progress. They name the file that will supply them and state no conclusion. All theorem numbers refer to `math/CORE.md` as of its P1 draft (2026-12-08). Numbering may shift when CORE is finalized: re-check every "CORE Thm x.y" pointer then.

**Status labels used throughout.**

| label | meaning |
|---|---|
| **[Paper]** | proved on paper in this project; proof location given |
| **[Paper†]** | proof sketched on paper with a marked gap (⚠) |
| **[Lean]** | machine-checked in Lean 4 (`lean/`), `#print axioms` ⊆ {propext, Classical.choice, Quot.sound}, no `sorry` |
| **[Restatement]** | true and proved, but the content is named prior work (cited) |
| **[Cite]** | imported from the literature, not re-proved here |
| **[Conj]** | conjecture |
| **[Open]** | not settled |

---

## 0. Plain-language summary ✅ settled

*For a reader who is not a logician.*

A sentence like "this sentence is false" (the **liar**) cannot consistently be called true or false. Gödel's famous theorem is a related but different fact: any reasonable mechanical method of proving things about whole numbers misses some true statements.

The proposal behind this project (`PROPOSAL.md`) asked a bold question: **are these problems caused by insisting that truth has only two values, true and false, fixed once and for all?** Its idea was to let truth values live on a **circle**, with "true" and "false" at opposite points, and to treat "not" as a half-turn of the circle. Then the liar would not be a contradiction but a sentence that keeps turning, like walking around a loop and coming back changed (mathematicians call this *monodromy*).

What we found:

1. **The idea as literally stated does not work.** If "not" is a half-turn and truth is fixed once and for all, the system collapses: it proves everything, including false things (CORE Thm 2.1). The reason is simple: a half-turn moves every point, so no value can equal its own negation.
2. **The versions that do work were mostly already known.** If "not" is a *mirror reflection* of the circle instead of a turn, the liar gets a value halfway between true and false (the point *i*). That is a known solution (Kripke, Kauffman, Belnap–Dunn), drawn on a circle. If truth is allowed to change step by step, the liar flips back and forth. That is the known "revision theory" (Gupta–Belnap), with one extra free number (a phase) that does no logical work.
3. **The circle does add something, but less than hoped.** It allows sentences whose consistent values are 8th, 16th, … roots of unity, not just the four values of the known solutions (Thm 3.3). It also allows sentences whose step-by-step truth values behave chaotically (Prop 5.3). Chaotic self-reference was already studied on other value sets (Mar & Grim); the circle (group) version may be new.
4. **Gödel's theorem is not touched at all.** We proved (Thm 6.1) that *any* mechanical proof system, in *any* logic, with *any* truth values, that never proves a false simple statement about numbers, misses some true one. This is an old argument (Kleene, Post), but it settles the question: the two-valuedness of truth was never the cause of incompleteness. **There is no escape from Gödel along this route.**

So the answer to the proposal's question is **no**, and the interesting question becomes a different one: *what does the shape (topology) of the set of truth values change about self-referential sentences?* This write-up is organized around that question (as `rethink/RETHINK-1.md` §1.2 recommends).

---

## 1. Introduction and the live question ✅ settled (framing) / ⏳ (final emphasis)

### 1.1 The original question
`PROPOSAL.md` asked whether Gödelian incompleteness is an artifact of bivalent, static semantics, and proposed circle-valued truth ($S^1$), negation as rotation, and truth assignments as sections of a branched cover whose monodromy encodes self-reference. It posed four questions: Q1 (a consistent monodromy-indexed semantics for every diagonal fixed point, sound for a proof system), Q2 (Lawvere's fixed-point theorem in sheaves/coverings: which hypothesis breaks), Q3 (which Gödel hypothesis a non-classical arithmetic gives up), Q4 (relation to Spencer-Brown, Kauffman, Kripke, revision theory, Priest).

### 1.2 Two tracks, kept apart
Per project decision D3 (`PLAN.md` §5), every result belongs to exactly one track, and results on one never count for the other:
- **T-track (truth):** the liar, Tarski's undefinability, naive truth.
- **P-track (provability):** the Gödel sentence $G$, incompleteness.

The proposal's §1 identified the liar with $G$. The project rejects that identification (LEDGER W4): $G$ is a true, $T$-free arithmetic sentence; the liar is a paradox about truth.

### 1.3 Decision of 2026-12-08
The user closed the P-track as **answered: no escape** (CORE Thm 6.1, §5 below). The live question for this write-up is:

> **What does the topology of the truth-value object add to the theory of self-reference?**

CORE §5 gives three partial answers (§4.4 below). The covering-space reading (`math/COVER.md`, §6) and open problem O-4 (`math/O4.md`, §7) are the remaining places where a positive answer could come from.

> ⏳ **PLACEHOLDER (final emphasis of the introduction).** Whether the introduction leads with the covering dictionary (§6) or with the separation results (§4.4) depends on `math/COVER.md` and `math/O4.md`. Rewrite §1.3's last paragraph when both have verdict lines.

### 1.4 What this project is, honestly
A clarifying, mostly **negative** result, partly machine-checked, with a small number of results that may be new (listed in §10). `PLAN.md` predicted this outcome before any mathematics was done.

---

## 2. Setting ✅ settled (from CORE §1, P1 draft)

Source: `math/CORE.md` §1. Notation: $\mathbb T=\mathbb R/\mathbb Z$ written additively; $\theta\in\mathbb T$ stands for $e^{2\pi i\theta}$. **True** $=0$ ($=+1$), **false** $=\tfrac12$ ($=-1$), $\tfrac14=i$. $\mathbb Z/2=\{0,\tfrac12\}\subset\mathbb T$. $[0,1]$ is the Łukasiewicz value set (1 = true).

### 2.1 Language
- $\mathcal L_A$: arithmetic with a function symbol for every primitive-recursive function, so the diagonal lemma gives quantifier-free **term** fixed points.
- $\mathcal L_T=\mathcal L_A+T$ (truth predicate), T-track only.
- P-track adds no symbol: $\mathrm{Prov}_S$ is a $\Sigma_1$ $\mathcal L_A$-formula, so **$G$ is $T$-free**. (This one remark decides §5.)

### 2.2 Connectives on the circle
Arithmetic ($T$-free) formulas use classical logic (design choice C1). Formulas containing $T$ use only group connectives on $\mathbb T$:

| connective | value | complex form | on $\mathbb Z/2$ |
|---|---|---|---|
| rotation $\rho A$ (the proposal's negation) | $v+\tfrac12$ | $-z$ | Boolean ¬ |
| reflection $\neg A$ | $\tfrac12-v$ | $-\bar z$ | Boolean ¬ |
| fusion $A\otimes B$ | $v+w$ | $zw$ | XNOR |
| implication $A\multimap B$ | $w-v$ | $w\bar z$ | XNOR |
| par $A\parr B$ | $v+w-\tfrac12$ | $-zw$ | XOR |
| units $\mathbf 1,\bot$ | $0,\tfrac12$ | $1,-1$ | true, false |

Designated value: $0$ only.

- **Observation 1.1 [Paper]** (CORE §1.2). On $\mathbb Z/2$ rotation and reflection coincide; on $\mathbb T$ they differ: rotation has no fixed point, reflection fixes $\pm\tfrac14=\pm i$. "Negation as rotation" is ambiguous until $\mathbb T$ forces a choice.
- **Observation 1.2 [Paper]** (CORE §1.2). Every $T$-formula denotes an integer-affine map $\sum_j k_jx_j+c$, $k_j\in\mathbb Z$, $c\in\{0,\tfrac12\}$. $\mathbb T$ has no lattice order, so there is no $\wedge,\vee,\forall$ on $T$-formulas (the **aggregation gap**).

### 2.3 Valuations and systems
- **Static (transparent) valuation:** respects the clauses, is classical on $T$-free sentences, and $v(T\ulcorner A\urcorner)=v(A)$.
- **Monodromic valuation:** a sequence $(v_n)$ with **shifted** transparency $v_{n+1}(T\ulcorner A\urcorner)=v_n(A)$. *Honest note:* this is the Gupta–Belnap/Herzberger revision sequence with values in $K$ instead of $\{0,1\}$; the restatement worry (LEDGER W2) is built into the definition. A genuinely geometric reading is gap G-1.1, now addressed by `math/COVER.md` (§6).
- Systems: $\mathsf S^K_{\mathrm{stat}}$ (transparent $T$; the proposal's intended system is $\mathsf S^{\mathbb T}_{\mathrm{stat}}$ with rotation), $\mathsf S^{\mathbb T}_{\mathrm{un}}$ (unary fragment: only reflection and $T$), $\mathsf S^K_{\mathrm{mon}}$ (Friedman–Sheard-style commutation axioms plus NEC/CONEC).

---

## 3. The intended system is trivial; what survives ✅ settled (T-track)

| # | statement (short) | status | proof |
|---|---|---|---|
| **Thm 2.1** | Static obstruction: for $K\in\{\mathbb Z/2,\mathbb T\}$, no static valuation exists if the $T$-part has $\rho$, or $\otimes$ with a false sentence, or $\otimes$ with $\neg$. So $\mathsf S^K_{\mathrm{stat}}\vdash\bot$. **The proposal's intended system is trivial.** | **[Paper]**; continuous version of Post's even-$m$ cyclic-negation no-go **[Restatement, LITMAP C7]** | CORE §2. Diagonalize $T(x)\otimes\bot$: needs $x=x+\tfrac12$. |
| **Thm 2.2** | Łukasiewicz $[0,1]$ + transparent $T$ over PA: consistent, but no model on standard ℕ (ω-inconsistent). | **[Cite]** Restall 1993 (LITMAP E2), Hájek–Paris–Shepherdson 2000 (E3). Theorem texts not fully read (CORE ⚠ G-2.2). | CORE §2 |
| **Thm 2.3** | The unary fragment $\mathsf S^{\mathbb T}_{\mathrm{un}}$ has a static model on ℕ: grounded sentences get Boolean values, ungrounded ones get $\tfrac14=i$. Consistent, contains PA. | **[Paper]**; **[Restatement]**: Kripke's strong-Kleene least fixed point for a unary language, with Kauffman's $i$ as the gap | CORE §2 |
| **Thm 2.4** | Exact solvability: an integer-affine clause system $x=M'x+c$ over $\mathbb T$ is solvable iff every finitely supported integer $y$ with $y(I-M')=0$ has $y\cdot c=0$. Over $\mathbb Z/2$, same with $y\in\mathbb F_2$. | **[Paper]** (Smith normal form + compactness of $\mathbb T^\Sigma$); it is Pontryagin duality ($\widehat{\mathbb T}=\mathbb Z$) | CORE §2 |
| **Dictionary to Abramsky et al.** | A static valuation is a global section of a support presheaf; the certificate $y$ of Thm 2.4 is exactly an **All-versus-Nothing** argument. The liar cycle's $\mathbb Z/2$ obstruction **dies** under $\mathbb Z/2\hookrightarrow\mathbb Z/4\subset\mathbb T$ (that is "the liar gets $i$"). | **[Paper]** for the dictionary; H1's statements checked against arXiv 1502.03097. Novelty over H1 is small: change of coefficients to the divisible group $\mathbb T$, plus compactness. | CORE §2, "Restatement in Abramsky et al." |
| **Thm 1.3** | Soundness by NEC-depth: a derivation in $\mathsf S^K_{\mathrm{mon}}$ with $k$ uses of NEC is valid from revision stage $k+1$, for every $K$. So $\mathsf S^K_{\mathrm{mon}}$ is consistent and arithmetically sound. | **[Paper]**; **[Restatement]** of Halbach 1994's depth-by-depth soundness of FS (LITMAP A6). Uses nothing about $K$. Caveat: no quantifiers into $T$. | CORE §1.4 |
| **Thm 2.5** | $\mathsf S^K_{\mathrm{mon}}$ is consistent, but the rotation liar's $T$-biconditional is never designated at any stage: naive truth is given up, as in revision theory. | **[Paper]**, **[Restatement]** (revision theory) | CORE §2 |

**Reading.** Rotation negation removes static truth *by design* (LEDGER W3). What survives is either a weaker language (Thm 2.3) or shifted transparency (Thm 2.5). Both are known.

---

## 4. Structure of circle-valued logic ✅ settled (T-track)

### 4.1 Structural rules and Curry
| # | statement | status | proof |
|---|---|---|---|
| **Prop 3.1** | The $\mathbb T$ group logic is MLL-like: exchange and associativity hold; contraction and weakening fail internally; detachment holds; multiplicative excluded middle holds; additive excluded middle cannot be stated. | **[Paper]** | CORE §3 |
| **Prop 3.1a** | As a set of tautologies the $\mathbb T$-logic is Meyer–Slaney abelian logic **A** plus an order-2 constant: validity in $\mathbb T$ = validity in $\mathbb Z\times\mathbb Z/2$. **The circle is invisible at the level of tautologies.** It differs only in consequence and fixed points, through divisibility. | **[Paper]** + **[Cite]** Meyer–Slaney 1989, via Metcalfe–Olivetti–Gabbay Thm 12. ⚠ "No compact-group-valued logic exists in the literature" is a non-exhaustive negative search. | CORE §3 |
| **Curry, single sentence** | $C\equiv T\ulcorner C\urcorner\multimap B$ is statically solvable in $\mathbb T$ for every $B$ ($x=v(B)/2$); the classical derivation fails exactly at contraction. | **[Paper]** | CORE §3 |
| **Thm 3.2** | Two Curry sentences compose two reflections about different axes into a rotation (dihedral group $O(2)$). Any static $\mathbb T$-fragment expressing two reflection axes is trivial. | **[Paper]** | CORE §3 |

**Consequence for decision D4 (substructural first).** On $[0,1]$, dropping contraction suffices for naive truth (fixed-point property). On $\mathbb T$ it does **not**: the obstruction is topological ($\pi_1(\mathbb T)\neq0$, fixed-point-free self-maps), not structural.

### 4.2 How far static $S^1$ goes beyond four values
| # | statement | status | proof |
|---|---|---|---|
| **Thm 3.3** | Counterexample to the P0 conjecture "static $S^1$ = FOUR". With the connective $g(A)=\neg(A\otimes A\otimes A)$ (value $\tfrac12-3x$), the fragment is consistent, and the $g$-liar needs $4x=\tfrac12$: its values are the **primitive 8th roots of unity**, outside $\{0,\tfrac14,\tfrac12,\tfrac34\}$. | **[Paper]**; **possibly new** (see §10) | CORE §3 |
| **Thm 3.4** | A unary integer-affine fragment has a static ℕ-model **iff the rotation $x\mapsto x+\tfrac12$ is not in the monoid generated by its connectives**. Values fit in $\mathbb Z/4$ iff no generated map is $x\mapsto Kx+\tfrac12$ with $K\equiv1\pmod4$; always in $\mathbb Q/\mathbb Z$. | **[Paper]**; **possibly new** | CORE §3 |
| **Conj 3.5** | Same criterion for arbitrary clones of integer-affine operations. | **[Conj]**, open, not load-bearing | CORE §3 |

**Reading (CORE §3).** Static $S^1$ is strictly richer than FOUR: liar-type sentences can need any $\mathbb Z/2|K-1|$. But no irrational point of the circle is ever needed (on unary fragments $\mathbb Q/\mathbb Z$ suffices); finite systems use only divisibility, infinite ones compactness. The extra content is **Post-style cyclic logics glued along $\mathbb Q/\mathbb Z$**, not topology.

### 4.3 Quantifiers and ω-consistency (the aggregation gap)
| # | statement | status | proof |
|---|---|---|---|
| **§4(a)** | Without quantifiers into $T$, ω-consistency is vacuous. | trivial, **not a result** | CORE §4 |
| **Prop 4.1** | A Boolean-output quantifier admits a revenge sentence $s\equiv\neg\forall y\,T\ulcorner s\urcorner$ with no static value. | **[Paper]**; **[Restatement]** of Field's "determinately" revenge | CORE §4 |
| **Prop 4.2 / 4.2a** | On the single reflection axis $\{\pm1,\pm i\}$, the only bounded lattice order making reflection order-reversing (with $1$ above $-1$) is Belnap–Dunn FOUR. Kripke/Visser fixed points then give an ω-consistent ℕ-model. | 4.2a **[Paper]**; 4.2 **[Paper†]** relying on **[Cite]** Visser 1984 (LITMAP A10). **[Restatement]**: FOUR relabelled on the circle; also Hellerstein's Diamond (C6) | CORE §4 |
| **Thm 4.4** | McGee's ω-inconsistency proof, decomposed: it uses **contraction exactly once** (on $P=\forall n\,T^{n+1}\ulcorner\gamma\urcorner$). So it transfers to monodromic $\mathbb T$ exactly for quantifiers whose universal formulas are contractible (e.g. Boolean-output). | **[Paper]** for the decomposition; the transfer to $\mathsf S^{\mathbb T}_{\mathrm{mon}}$ with a Boolean quantifier is **[Paper†]** (mixed internal/external calculus not written down) | CORE §4 |
| **O-4 / Conj 4.3** | A continuous, permutation-invariant aggregation $\mathbb T^{\mathbb N}\to\mathbb T$ that is Boolean ∀ on Booleans and keeps diagonal sentences solvable. | **[Open]** → §7 | CORE §4 |

Benchmark (LITMAP F5): Field already has non-trivial, ω-consistent naive truth over standard ℕ. So "beating Łukasiewicz on ω-consistency" is **not new by itself**; only an $S^1$-specific result would be.

### 4.4 $S^1$ versus $\mathbb Z/2$ versus $[0,1]$ (decision D5)
| | $\mathbb Z/2$ | $\mathbb T=S^1$ | $[0,1]$ Łukasiewicz |
|---|---|---|---|
| fixed-point property | no | **no** ($\pi_1=\mathbb Z$) | **yes** (Brouwer) |
| negations extending Boolean ¬ | one | **two** (rotation, reflection) | reflection only |
| static rotation liar | no solution | no solution (Thm 2.1) | not expressible |
| static reflection liar / Curry | no solution | $\pm i$ (divisibility) | $\tfrac12$ |
| largest consistent static fragment | none with the liar | unary fragments without rotation (Thm 3.4), values in $\mathbb Q/\mathbb Z$ | full Ł∀ language (HPS) |
| quantifiers | yes | **none** (aggregation gap) | yes |
| ω-consistency with naive $T$ | — | vacuous, or FOUR-Kripke | fails (Restall, HPS) |
| monodromic liar | period-2 revision | period-2 revision + free phase (Thm 5.1) | Łukasiewicz revision |
| revision dynamics of affine sentences | eventually periodic | toral endomorphisms, chaotic (Prop 5.3) | can be chaotic (Mar–Grim) |

(Table adapted from CORE §5.1, updated with Thm 3.4 in place of the refuted Conj 3.3.)

| # | statement | status | proof |
|---|---|---|---|
| **Thm 5.1** | **Restatement theorem.** The monodromic solutions of the rotation liar are exactly $v_n=\theta+\tfrac n2$, $\theta\in\mathbb T$ free: period-2 $\mathbb Z/2$-revision ⊕ a gauge phase. The monodromy (deck transformation $+\tfrac12$) is the revision index. | **[Paper]**; **[Restatement]** of Gupta–Belnap revision (A4) and Kauffman's waveforms/iterants (C3, C5). The Lean revision step for $\theta=0$ is machine-checked (§8). | CORE §5.2 |
| **Prop 5.2** | Static separation: the reflection liar has a static $\mathbb T$-value ($\pm i$), no static $\mathbb Z/2$-value. Not stronger than $[0,1]$ (value $\tfrac12$). | **[Paper]**; **[Restatement]** (Kripke/Belnap/Kauffman under the FOUR dictionary) | CORE §5.3 |
| **Prop 5.3** | Dynamic separation: the doubled truth-teller $D\equiv T\ulcorner D\urcorner\otimes T\ulcorner D\urcorner$ has revision map $x\mapsto2x$ on $\mathbb T$: periodic orbits of every period, dense orbits, entropy $\log2$. Over $\mathbb Z/2$ it is constant after one step; over Łukasiewicz $[0,1]$ every orbit converges. | **[Paper]**. Chaotic self-reference is **prior art** (Mar & Grim 1991, Grim 1993: LITMAP A8, A9). **Possibly new** only as *group-valued (toral)* revision dynamics. | CORE §5.3 |

**Verdict on "what does $S^1$ add" (so far, CORE §5).** (i) static: fixed points of reflection = FOUR/Kripke/Kauffman $i$, **restatement**, extended to cyclic values $\mathbb Z/2|K-1|$ (Thm 3.3–3.4, possibly new, but algebraic rather than topological); (ii) dynamic: toral revision dynamics, **possibly new** as group-valued revision, in Mar–Grim territory; (iii) the one circle-specific ingredient, rotation = monodromy, is **restatement** (Thm 5.1). §6 (covering reading) may add to this.

---

## 5. Gödel: no escape (P-track) ✅ settled — track closed 2026-12-08

| # | statement | status | proof |
|---|---|---|---|
| **Remark 6.0** | Nothing on the T-track touches $G$: $G$ is $T$-free, valued classically, and true. Solving the liar says nothing about $G$. | **[Paper]** | CORE §6 |
| **Thm 6.1** | **Logic-independent incompleteness.** Let $S$ be any proof system in any logic whose language contains $\mathcal L_A$. If (R) its theorems are r.e. and (Π) it is $\Pi_1$-sound, then some true $\Pi_1$ sentence is unprovable in $S$. | **[Paper]**; **[Restatement]**: the Kleene/Post computability argument (true $\Pi_1$ sentences are co-r.e.-complete). Needs no diagonal lemma, no Q, no negation, no structural rules. | CORE §6 |
| **Cor 6.2** | Changing truth values ($\mathbb Z/2$, $\mathbb T$, $[0,1]$, FOUR, monodromic) or the logic (substructural, paraconsistent, intuitionistic) cannot remove incompleteness in the sense "misses an arithmetic truth". Only r.e. or $\Pi_1$-soundness can go. Classical logic is not an essential hypothesis. | **[Paper]**. ⚠ G-6.2: the syntactic form ("neither $\varphi$ nor $\neg\varphi$") in a logic without excluded middle is not yet written out. | CORE §6 |
| **Lawvere, P-track (Prop 4.1 of LAWVERE)** | Gödel's diagonal lemma is Lawvere's lemma in the **category of syntax**; no truth-value object occurs. `Prov` is not truth-functional ($0{=}0$ and $G$ are both true, only one provable), so no endomorphism of the value object arises and the fixed-point-freeness of $\rho$ never enters. **"Lawvere fails on $\mathbb T$ ⇒ Gödel escaped" is invalid.** | **[Paper]** | `math/LAWVERE.md` §4; settles LEDGER G5 |

**Which hypothesis each candidate drops** (CORE §6):

| system | r.e. | $\Pi_1$-sound | Gödel status |
|---|---|---|---|
| $\mathsf S^K_{\mathrm{stat}}$ | yes | **no** (proves $0{=}1$) | "escapes" only by triviality |
| $\mathsf S^{\mathbb T}_{\mathrm{un}}$ calculus | yes | yes | **incomplete** |
| its semantic consequence | **no** | yes | complete on $T$-free sentences only because not r.e. |
| $\mathsf S^K_{\mathrm{mon}}$ calculus | yes | yes | **incomplete** |
| monodromic stable truth | **no** (⚠ Burgess 1986 complexity claim, LITMAP A12 wording unverified) | yes | drops r.e. (trivial) |
| Łukasiewicz + naive $T$ | yes | ⚠ G-6.3 open | incomplete if $\Pi_1$-sound |

**Answer to the proposal's main question: no.** Every non-trivial system the proposal leads to is incomplete. The two-valuedness and staticness of truth are not hypotheses of incompleteness in the form that matters (Thm 6.1).

> ⏳ **PLACEHOLDER (machine-checked P-track).** A Lean version of Thm 6.1 for an abstract r.e. set of sentences, and Foundation's `incomplete` applied to the $T$-free shadow of $\mathsf S^{\mathbb T}_{\mathrm{un}}$, are planned (CORE §6 "Bridge advice"; LEDGER W8, T4). Not started. Will be supplied by future `lean/GodelMonodromy/*.lean` files. Until then Thm 6.1 is **[Paper]** only.

---

## 6. The covering-space reading ⏳ PLACEHOLDER

> **Supplied by:** `math/COVER.md` (in progress, 2026-12-08).
> **What it is meant to settle:** gap G-1.1 (CORE §1.3: is there a genuinely geometric, not revision-indexed, reading of "sections of a branched cover"?) and RETHINK-1 §1.4 / proposal P1 (static solution sets as fibres of the isogeny $x\mapsto(I-K)x$ on $\mathbb T^n$, with monodromy given by moving the constant $c$).
> **Already settled and usable here** (`math/LAWVERE.md` §3, **[Paper]**): in $\mathbb Z$-**Set**, the rotation liar has no global section but has a section over the connected double cover; this is a $\mathbb Z/2$ obstruction, not a failure of Lawvere. ⚠ Its identification with Abramsky et al.'s Čech class is sketched, not checked.
> **No conclusion is drawn here until COVER.md has a verdict line.**

---

## 7. Open problem O-4: continuous aggregation on the circle ⏳ PLACEHOLDER

> **Supplied by:** `math/O4.md` (in progress, 2026-12-08).
> **Problem (CORE §4):** find a continuous, permutation-invariant $Q:\mathbb T^{\mathbb N}\to\mathbb T$ that is Boolean ∀ on $\{0,\tfrac12\}^{\mathbb N}$ and keeps diagonal sentences solvable; or prove Conj 4.3 (every such $Q$ admits revenge or factors through a lattice-valued shadow, so HPS/Restall transfer). Must be tested against Bacon 2013's proof-theoretic derivation first (LITMAP E6).
> **Why it matters:** CORE and LITMAP identify it as the only remaining candidate for a genuinely new, $S^1$-specific theorem on the T-track.
> **No conclusion is drawn here until O4.md has a verdict line (new theorem / Conj 4.3 holds / unknown).**

---

## 8. Machine-checked results (Lean 4) ✅ settled for what exists / ⏳ for the rest

Project: `lean/` (Lake, toolchain `leanprover/lean4:v4.36.0`, Mathlib via Foundation commit `1a233b4f`). `lake build GodelMonodromy` is green; axiom check (`lean/scripts/check_axioms.lean`) is clean, all ⊆ {propext, Classical.choice, Quot.sound}, no `sorry`; `no_bool_liar` uses no axioms (`lean/README.md`).

### 8.1 What exists: `lean/GodelMonodromy/Starter.lean`

```lean
/-- Bivalent liar: no Boolean `b` equals its own negation. -/
theorem no_bool_liar : ¬ ∃ b : Bool, b = !b

/-- Static circle-valued liar (unit complex numbers): no `v` with `‖v‖ = 1`
is fixed by negation (rotation by π). -/
theorem no_static_liar (v : ℂ) (hv : ‖v‖ = 1) : v ≠ -v

/-- Same statement with truth values in Mathlib's `Circle`. -/
theorem no_static_liar_circle (z : Circle) : (z : ℂ) ≠ -(z : ℂ)

/-- Revision sequence of the liar: value at stage `n`. -/
def liarRevision (n : ℕ) : ℂ := (-1) ^ n

/-- Each revision step negates (rotates by π). -/
theorem liar_revision_step (n : ℕ) :
    liarRevision (n + 1) = -liarRevision n
```

**Honest status.** These are the proposal's §4 starter sanity lemmas, **[Lean]**. They are *not* the project's results:
- `no_static_liar` only says $-1$ has no fixed point on non-zero complex numbers; it holds for every $v\neq0$ and uses nothing about the circle (LEDGER W1, D8). It is the one-line core of Thm 2.1, not Thm 2.1 itself (which needs a language, transparency and diagonalization).
- `liar_revision_step` is the $\theta=0$ case of the recursion in Thm 5.1, not the restatement theorem.

### 8.2 Not yet formalized ⏳ PLACEHOLDER
> **Supplied by:** future files in `lean/GodelMonodromy/` and frozen statements in `lean/Challenge/` (drafted in `review/REVIEW-1-lit-core.md`; per HANDOFF §4 the author of a Challenge statement must not be its prover).
> Candidates named in the project files (none started): `monodromic_liar_iff_revision` (Thm 5.1); the finite case of Thm 2.4 (Smith normal form); `lawvere_products`, `no_static_transparent_valuation`, `twisted_fixed_point_exists`, `zset_liar_no_global_section_but_double_cover_section` (`math/LAWVERE.md` §5); Thm 6.1 plus the Foundation shadow bridge (CORE §6). Each will be reported with its PASS / FAIL / NOT CHECKED line on the five-question verification standard (HANDOFF §4).
> **The ledger's theorem→row map (LEDGER §8) is still empty** and must be filled when these land.

---

## 9. Lawvere's fixed-point theorem and the circle (proposal Q2) ✅ settled

Source: `math/LAWVERE.md` (P1-b, paper). **Verdict: Lawvere applies everywhere; no hypothesis of it fails.**

| # | statement | status | proof |
|---|---|---|---|
| **Lemma L** | In a category with finite products, if $f\circ\varphi\circ\delta_A=\varphi(-,a_0)$ for $\varphi:A\times A\to Y$, $f:Y\to Y$, then $\varphi(a_0,a_0)$ is a fixed point of $f$. Exponentials not needed. | **[Paper]**; **[Restatement]** Lawvere 1969, Yanofsky 2003 (LITMAP G1, G2, cited from memory) | LAWVERE §1 |
| **Silly case** | Full weak point-surjectivity $\mathbb N\to Y^{\mathbb N}$ fails for $Y=\mathbb T,[0,1]$ by cardinality alone. "Point-surjectivity fails" is **true and empty**; only Lemma L at expressible endomorphisms is a meaningful test. | **[Paper]** | LAWVERE §1 |
| **Prop 2.1** | Static $S^1$: Lemma L applies in **Set** with $f=\rho$; its contrapositive is CORE Thm 2.1. The casualty is the static transparent valuation. Changing to Top or sheaves changes nothing. What decides is the set of **expressible endomorphisms**, not the category. | **[Paper]** | LAWVERE §2 |
| **Prop 3.1** | Monodromic $S^1$: Lemma L runs with $f=\rho\circ\sigma_h$ (shift), whose unique fixed point is the revision sequence of Thm 5.1. Monodromy turns $x=\rho x$ into the well-founded recursion $x=\rho\sigma x$. | **[Paper]** | LAWVERE §3 |
| **Prop 4.1** | P-track (§5 above): the diagonal lemma lives in the category of syntax. | **[Paper]** | LAWVERE §4 |

**Negative for the plan:** `PLAN.md` §2.3 listed "a covering/sheaf category where Lawvere's hypothesis provably fails, tied to monodromy" as possible novelty. **That outcome does not occur** (LAWVERE §3). Open: ⚠ check against Roberts 2023's substructural Lawvere (LITMAP G3).

---

## 10. What is negative, what is restatement, what may be new ✅ settled (as of P1 draft) / ⏳ to be revised

### 10.1 Negative results
- The proposal's intended system (static $S^1$, rotation negation, transparent truth) is **trivial** (Thm 2.1).
- **No escape from Gödel** by changing truth values or logic (Thm 6.1, Cor 6.2); P-track closed 2026-12-08.
- Dropping contraction is **not enough** on $\mathbb T$ (Thm 3.2): the obstruction is topological.
- Lawvere's theorem does **not** fail in the covering/sheaf setting (LAWVERE §3).
- As a set of tautologies, the circle is **invisible** ($\mathbb T$-logic = abelian logic + order-2 constant, Prop 3.1a).
- No quantifiers on $\mathbb T$ come for free (aggregation gap); the naive Boolean one has revenge (Prop 4.1).

### 10.2 Restatements (true, proved, but named prior work)
| our result | prior work |
|---|---|
| Thm 2.1 | Post 1921 cyclic negation (C7); Tarski's pattern; Lawvere |
| Thm 2.3, Prop 5.2, Prop 4.2 | Kripke 1975 (B1), Belnap–Dunn FOUR / Visser 1984 (A10), Kauffman's $i$ (C4–C5), Hellerstein's Diamond (C6) |
| Thm 5.1 (monodromy = revision) | Gupta–Belnap 1993 (A4), Herzberger, Kauffman–Varela waveforms and iterants (C3, C5) |
| Thm 1.3, Thm 2.5 | Halbach 1994 FS soundness (A6); revision theory |
| Thm 2.4 + AvN dictionary | Abramsky et al. 2015 (H1); Pontryagin duality |
| Thm 4.4 (decomposition) | McGee 1985; the dependence on structural rules was noted in the literature (⚠ that paper not read) |
| Thm 6.1 | Kleene/Post computability-theoretic incompleteness |
| Prop 4.1 | Field's "determinately" revenge |
| Lemma L, LAWVERE Props | Lawvere 1969, Yanofsky 2003 |
| "negation as rotation" itself | Post (C7); Aerts et al. quantum liar (H3) |

### 10.3 Possibly new (novelty **unchecked** beyond the LITMAP searches)
1. **Thm 3.3–3.4:** static $S^1$ fragments can force values in $\mathbb Z/2|K-1|$ (e.g. primitive 8th roots of unity); exact consistency criterion "rotation not in the generated monoid". Caveat: the content is algebraic (divisibility, $\mathbb Q/\mathbb Z$), not topological.
2. **Prop 5.3:** toral-endomorphism (group-valued) revision dynamics. Caveat: chaotic self-reference is prior art (Mar–Grim).
3. **Coefficient extension of the AvN dictionary** to $\mathbb T$ (with compactness for infinite systems). Caveat: novelty over H1 is small.
4. **Thm 4.4:** the precise observation that McGee's derivation uses contraction exactly once, so it transfers exactly to contractible quantifiers.
5. **Conceptual:** "negation as rotation" is ambiguous on $\mathbb Z/2$ and the circle forces a choice between rotation (no fixed point, monodromy) and reflection (fixed point $i$) (Obs 1.1). Probably folklore-level.

LITMAP's searches for circle-valued, phase-valued, monodromy- or covering-space-indexed truth found **no paper** (LITMAP, priority question 1). Absence in a web search is not proof of absence (PhilPapers and MathSciNet not checked).

> ⏳ **PLACEHOLDER (revision of §10).** To be revised after: `review/REVIEW-1-lit-core.md` (adversarial review: may downgrade any item to restatement, trivial or mis-specified), `math/COVER.md` (may add a covering-dictionary item), `math/O4.md` (the only candidate for a substantive new theorem), and the finalized `math/CORE.md`.

---

## 11. Adversarial review ⏳ PLACEHOLDER

> **Supplied by:** `review/REVIEW-1-lit-core.md` (in progress, 2026-12-08): findings on LITMAP and CORE rated fatal / serious / minor, with a fix for each, plus proposed frozen `lean/Challenge/` statements.
> This section will list each finding, how it was resolved, and which statements in §3–§5 and §10 changed. Until then, **every [Paper] result above is unreviewed by an independent agent.**

---

## 12. Assumptions and limitations ✅ settled

Source: `ledger/LEDGER.md` (36 rows; "where used" columns still pending).

- **Classical metatheory (M2, X1).** The project studies non-bivalent object-level truth while reasoning classically (ZFC, excluded middle, choice) at the meta level, on paper and in Lean (`Classical.choice`). This is standard and consistent, but a reader who rejects bivalence at the meta level must redo the meta-arguments.
- **Standard ℕ (M3).** "True arithmetic" and $\Pi_1$-soundness presuppose it.
- **Trusted base (T1–T5).** Lean kernel, toolchain v4.36.0, Mathlib and Foundation definitions (`Circle`, covering maps, Foundation's Gödel hypotheses) are trusted. T3, T4 (definitions mean what we think) are still **to-verify**; T5 (generated axiom-check list) is **open**.
- **Definitional choices (D1–D8).** Truth values on $S^1$; negation = rotation (and reflection as the alternative); designated value $\{0\}$ only; revision index ℕ (no transfinite stages). The base space of the "branched cover" (D4) was unspecified in the proposal; §6 addresses it.
- **Framing (G1–G5, W1–W9).** Foundation's Gödel hypotheses are sufficient, not necessary (G1); the liar is not $G$ (W4); changing semantics alone cannot change provability, by completeness (W5); "S fails hypothesis H" in Lean must not hold by type mismatch (W8); "sound for some proof system" needs a non-trivial system ⊇ Q (W9).
- **Citations.** Rows marked ☑ in LITMAP are from memory. Unread or unverified items CORE relies on: HPS's construction method (G-2.2), Halbach 1994 wording, Burgess 1986 (now LITMAP A12, but the exact $\Pi^1_2$-completeness wording is unread), the 2016 paper on McGee and structural rules.
- **Known open gaps in CORE** (P1 draft §8): G-4.4 mixed internal/external calculus, G-5.3 novelty vs Mar–Grim, G-6.2 syntactic Gödel form without LEM, G-6.3 $\Pi_1$-soundness of Łukasiewicz naive truth, Conj 3.5, O-4.

> ⏳ **PLACEHOLDER.** Update this section from the finalized `math/CORE.md` (which gaps closed) and from the ledger's P2/P3 update (`file:line` for each row).

---

## 13. Conclusion ⏳ PLACEHOLDER (partial)

**Settled now:**
- P-track: **no escape from Gödel incompleteness** via circle-valued or monodromic truth, or via any change of logic that keeps r.e. and $\Pi_1$-soundness (Thm 6.1).
- T-track, intended system: **trivial** (Thm 2.1). Consistent variants are, in their circle-specific part, **restatements** of Kripke/FOUR and revision theory (Thm 2.3, Thm 5.1).

**Not yet concluded** (waits for `math/COVER.md`, `math/O4.md`, `review/REVIEW-1-lit-core.md`, final `math/CORE.md`, further Lean):
- the final answer to the live question "what does the topology of the truth value add to self-reference";
- whether any result in §10.3 survives review as new;
- which headline theorems are machine-checked.

---

## Appendix A. Source map

| write-up section | source files |
|---|---|
| §0–§1 | `PROPOSAL.md`, `PLAN.md` §5, `rethink/RETHINK-1.md` §1.2, `HANDOFF.md` |
| §2–§5 | `math/CORE.md` §1–§6 (P1 draft) |
| §6 | `math/COVER.md` ⏳, `math/LAWVERE.md` §3 |
| §7 | `math/O4.md` ⏳, `math/CORE.md` §4 |
| §8 | `lean/GodelMonodromy/Starter.lean`, `lean/README.md`, `lean/scripts/check_axioms.lean` |
| §9 | `math/LAWVERE.md` |
| §10 | `math/CORE.md` §5, §7; `lit/LITMAP.md` |
| §11 | `review/REVIEW-1-lit-core.md` ⏳ |
| §12 | `ledger/LEDGER.md`, `math/CORE.md` §8 |
| bibliography | `lit/refs.bib` (LITMAP row ids used inline: A4, A6, A8–A10, B1, C3–C7, E2, E3, E6, F5, G1–G3, H1, H3, I3) |
