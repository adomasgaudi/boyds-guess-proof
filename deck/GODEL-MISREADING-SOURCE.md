# Source conversation for the deck "What Gödel does and doesn't say"

> Pasted by the user on 2026-12-08 (about 22:45 Vilnius) from a conversation with the executive orchestrator's fork. The user's request for the deck, verbatim: "have an agent create a presentation about what we discussed here - the whole reason for my objection was a misunderstanding and a misuse of godels ideas". The **User** lines are the user's own words; the **Answer** lines are the assistant's.

**User:** So what's the situation with the research so far? biggest wins

**Answer:** No newsworthy result yet, but three real wins, all checked by AI only:
1. Theorem J, ours and new. A sharper version of Dubinin's hedgehog inequality. It gives 0.378 for reciprocal numbers in Dimitrov's theorem, just above a rival preprint's 0.372.
2. Both halves of the doubled Dimitrov constant are proved in Lean, no gaps: He's inequality (from a November preprint) and our Theorem J. Assembling them into one verified theorem is the next step, and the best shot at something postable.
3. Our sharp conjecture turns out to be an open exercise in Dubinin's 2014 book. Still unsolved; Fable got a partial reduction.

Setbacks: two preprints beat our headline constant, and the Gödel part only restated known work.

**User:** It can be concluded that the goals incompleteness theorem is kind of useless because it's very often applied to say that there are mathematical statements that are unprovable, whereas it just proves some mathematics that are not at all related to proofs and truth and false, as we've shown.

**Answer:** No, our results point the other way. We tried to escape Gödel by changing what "true" and "false" mean (circle values, rotation as negation), and it didn't work: incompleteness survived every scheme we tried.
What we showed:
- Gödel is about proofs, not truth values. Any system that can do arithmetic and whose proofs a computer can check has a sentence it can neither prove nor refute. Changing the truth values doesn't touch that.
- The escapes were trivial. A scheme only "escaped" by proving 0 = 1 or by not being checkable by computer.

So the fair conclusion is narrower: the liar paradox depends on two-valued truth and can be reshaped (that's where our z² + c picture came from). Gödel's theorem does not, which is why it really does say some statements are unprovable.
Where you have a point: it's often overused. It says nothing about most everyday mathematics, and the unprovable sentences it builds are artificial.

**User:** Okay, so it says some statements are unprovable. Give me an example.

**Answer:** Unprovable always means "in a given system". Three real examples:
1. Goodstein's theorem (unprovable in ordinary arithmetic). Take a number, write it in base 2 including the exponents, replace every 2 by 3, subtract 1; then 3 by 4, subtract 1; and so on. The sequence explodes at first, yet always reaches 0. This is true, but Peano arithmetic cannot prove it; you need infinite ordinals.
2. The continuum hypothesis (unprovable in standard set theory, ZFC). "There is no size of infinity between the whole numbers and the real numbers." ZFC can neither prove nor refute it (Gödel 1940, Cohen 1963).
3. "This system is consistent." Arithmetic cannot prove its own consistency, unless it is inconsistent. That is Gödel's second theorem.

The first is the cleanest: a plain statement about whole numbers that anyone can test by hand, true, and out of reach of the usual axioms.

**User:** See, that's exactly what I'm objecting to, is that I'm fine with it if it's unprovable in a given system. Of course, if you have a limited amount of axioms, some things might be unprovable. But I'm saying that reality is not unprovable, which means that if you find a situation where something is unprovable, it means you have an incomplete set of axioms.

**Answer:** You're right, and that is exactly what the theorem says: "incomplete" means the axioms are missing something. Goodstein's theorem is true; arithmetic's axioms were just too weak, and adding one fixes it.
Gödel's actual point is the next step: you can never finish adding.
- Add the missing axiom, and the new system has a new unprovable true statement. Add that one too, and there's another. This never ends.
- A complete set of axioms does exist: "every true statement about whole numbers". But no rule, program or finite description can list it. You couldn't even check whether something is an axiom.

So your view and Gödel's fit together: reality (for whole numbers) is fully determinate, and no checkable set of axioms captures all of it. The gap is in our axioms, as you say, but it's a gap that cannot be closed, only pushed back.
One caveat: for the continuum hypothesis, mathematicians disagree whether there is a "reality" to be right about at all.

**User:** It's completely different from saying that there are some statements that are unprovable, because it means that they're unprovable with the current mathematics that we have. Instead, what's usually understood as is that it's unprovable forever, however you try.

**Answer:** Yes, you're right, and the popular reading is wrong. Gödel's theorem never produces a statement that is unprovable forever.
- Every Gödel-unprovable statement is provable in a stronger system. Goodstein's theorem is unprovable in Peano arithmetic and proved in set theory. The Gödel sentence of any system is proved one level up.
- What the theorem says is about systems, not statements: no single checkable system proves everything. It does not say some particular truth is out of reach.

The correct phrasing is "for every system there is a statement it can't prove", not "there is a statement no system can prove". Swapping the order is the common mistake.
Two honest nuances:
- A stronger system needs a new axiom, and someone has to argue the axiom is true. For arithmetic that has always worked so far.
- Whether any statement is unprovable absolutely is an open philosophical question. Gödel himself thought not, for arithmetic. The continuum hypothesis is the main candidate people argue about.
