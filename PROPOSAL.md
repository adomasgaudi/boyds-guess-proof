# Research Proposal (verbatim copy, source of truth for all workstreams)

Research Proposal: Is Gödelian Incompleteness an Artifact of Bivalent, Static Semantics?
A complex-analytic / monodromic approach to self-reference, with machine-checked proofs in Lean 4

1. Motivation
Gödel's diagonal lemma produces a sentence G with PA ⊢ G ↔ ¬Prov(⌜G⌝). Classically, this self-reference is a fixed-point equation over the two-element Boolean algebra {0, 1}. Revision-theoretic semantics (Gupta–Belnap, Herzberger) gives a different picture: under iterated revision, liar-type sentences do not converge. They oscillate with period 2, which suggests that self-reference is better seen as a dynamical or rotational phenomenon than as a static contradiction.
I propose to formalize this intuition with complex-valued truth. Truth values would lie on the unit circle S¹ ⊂ ℂ, and negation would act as a rotation (e.g. multiplication by e^{iπ}, or a "half-negation" by i). Self-referential sentences would be interpreted as sections over a branched covering space, in the way multivalued functions such as log z or √z become single-valued on their Riemann surfaces. Under this interpretation, the liar sentence would correspond to non-trivial monodromy around a branch point rather than to an inconsistency.
Some known results support exploring this. Tarski (1948) showed that the first-order theory of the complex field (algebraically closed fields of characteristic 0) is complete and decidable. Complex structure can therefore escape incompleteness, although in Tarski's case it does so only because ℕ is not definable. Spencer-Brown and Kauffman both modeled self-reference with oscillating "imaginary" logical values.

2. Mathematical Questions
1. Can one construct a semantics, sound for some proof system, in which every diagonal fixed point receives a well-defined (possibly multivalued, monodromy-indexed) truth value, so that the classical liar is consistent in a precise sense?
2. Does Lawvere's fixed-point theorem, the categorical generalization of Cantor, Gödel, Tarski and Turing diagonalization, still apply in a suitable category of sheaves or covering spaces? If it fails there, which hypothesis breaks (e.g. the existence of a fixed-point-free endomorphism on the truth-value object)?
3. If such a system can represent arithmetic, which hypothesis of Gödel's First Incompleteness Theorem does it violate: consistency, recursive axiomatizability, interpretation of Robinson's Q, or classical bivalent logic?
4. What is the relationship to existing work: Spencer-Brown's Laws of Form, Kauffman's work on self-reference and imaginary logical values, Kripke's fixed-point theory of truth, revision theory, and paraconsistent arithmetic (Priest)?

3. Epistemic Status of Proof and the Limits of Verification
This project does not treat any proof, including Gödel's, as epistemically final. Following Lakatos (Proofs and Refutations), proof is a process of conjecture, counterexample and concept-stretching.
1. Specification gap: a formal theorem is only as meaningful as the match between its formal statement and the informal concept.
2. Hidden hypotheses and conceptual blind spots (Kempe 1879, Euler's polyhedron formula, Voevodsky). Actively look for unknown unknowns: concepts that bivalence, static fixed points and well-founded semantics exclude without saying so.
3. Foundational regress: a Lean proof depends on Lean's type theory (≈ ZFC + countably many inaccessibles), the kernel, and faithful definitions. "Formally verified" ≠ "certain".
4. Symmetric skepticism: the proposed alternative gets the same adversarial scrutiny.
5. Assumption ledger: an explicit list of every axiom, definitional choice, metatheoretic commitment and trusted component, with what changes if each is weakened or rejected.

4. Formalization in Lean 4 / Mathlib — deliverables
1. Semantics: circle-valued truth (Mathlib `Circle`), negation as rotation, truth assignments as sections over a covering space with a specified monodromy action.
2. No-go lemma: a static circle-valued liar has no solution; the monodromic/revision-indexed version is solvable. Isolates what "rotation" adds.
3. Soundness for an explicitly defined proof system.
4. Lawvere: formalize the fixed-point theorem and prove whether it applies to the new truth-value object.
5. Gödel interface: import an existing Lean incompleteness formalization (e.g. `FormalizedFormalLogic/Foundation`) and prove "system S fails hypothesis H of Gödel's theorem".
6. Acceptance: no `sorry`, no new `axiom`, `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`.

Starter sketch (not yet compiled):
```lean
import Mathlib
example : ¬ ∃ b : Bool, b = !b := by decide
theorem no_static_liar (v : ℂ) (hv : ‖v‖ = 1) : v ≠ -v := by
  intro h
  have h0 : v = 0 := by linear_combination h / 2
  simp [h0] at hv
def liarRevision (n : ℕ) : ℂ := (-1) ^ n
theorem liar_revision_step (n : ℕ) :
    liarRevision (n + 1) = -liarRevision n := by
  simp [liarRevision, pow_succ]
```

5. Expected Outcome
Not a refutation of Gödel. The goal is a consistent semantics in which liar-type sentences have monodromy rather than contradiction, a machine-checked proof of exactly which Gödel hypothesis it gives up, and an assumption ledger.
