# Levent Alpöge: who he is, what he does, how he works

_Researched 2026-12-08. Every claim has a link. Tags: **[V]** = I read it in a primary source (his own note, the repository, the checker's page, the Lean statement). **[R]** = reported by press or Wikipedia only. **[?]** = unconfirmed, disputed, or sources conflict._

## Summary (read this)

- **The proposal's citation is wrong.** The strong-PNT autoformalization is Math Inc.'s work, done by its agent **Gauss**. Math Inc. was co-founded by Christian Szegedy and Jesse Michael Han. None of the 12+ sources I read links Alpöge to Math Inc., Gauss or the strong PNT. The project page credits no individuals and does not mention him ([strongpnt](https://math-inc.github.io/strongpnt), [aiwiki](https://aiwiki.ai/wiki/math_inc_gauss)). **Fix PROPOSAL.md:** cite Math Inc./Gauss for strong PNT, and cite Alpöge for something else (his RH proof, below).
- **Who he is:** a number theorist trained under Bhargava at Princeton, PhD 2020. He was a Harvard Junior Fellow and has been an **Anthropic member of technical staff since 2024**. He works with internal Claude models.
- **What happened:** on 20 Nov 2026 he released a **17.4-million-line Lean 4 proof of the Riemann Hypothesis and GRH**, made with Claude. On 21 Nov the Lean FRO and the Mathlib Initiative certified it. It uses only Lean's three standard axioms. Anthropic later shrank it to 76k lines. There is still **no human-readable paper**. Before that, in summer 2026, he announced a Jacobian-conjecture counterexample, worked on Navier–Stokes blow-up with Buckmaster (a priority fight with OpenAI), and made other claims. On 7 Dec 2026 he claimed abc, Vojta and more, but that release is **statements-only Lean with `sorry`**.
- **How he works:** he picks the problem and the strategy from a toy model. Many Claude agents produce huge amounts of "slop". **Lean is the only thing he publishes as proof.** Trust comes from an external checking pipeline: a pinned Mathlib statement, a comparator, several independent kernels and an axiom audit. It does not come from reading the proof.
- **Most useful for this project:** (1) publish a `Challenge.lean` that holds only the target statements and imports only Mathlib, and check it with `comparator`. (2) Print the axioms and allow only `propext`, `Classical.choice` and `Quot.sound`. (3) Split the code into `Lib/` (known results) and `New/` (the argument), with a GUIDE. Keep a readable and a compact edition.

---

## 1. Most recent activity first

### 7 Dec 2026: abc, Vojta and other claims (statements only) [R]
- He posted on X that, with an anonymous colleague and "heavily heavily using Claude", he had abc over number fields, effective Roth, effective Mordell, Vojta, effective Zilber–Pink, a candidate "absolute shtuka", and a new proof of the extended RH ([maccus.fr](https://maccus.fr/en/abc-conjecture-claude/); X post as cited there: https://x.com/__alpoge__/status/2130080183470411888, not opened by me).
- The release is `alpo.ge/statements_only.tar.gz`: 41 Lean files, 7,424 lines, with **every proof `sorry`** ([maccus.fr](https://maccus.fr/en/abc-conjecture-claude/), [explainx](https://explainx.ai/blog/levent-alpoge-abc-conjecture-vojta-claude-lean-statements-only-claimed-vs-verified-december-2026)). **[?]** Unverified. Not checked by me. The key definition is reportedly withheld.
- His comment, as maccus quotes it: the key step "was the right definition".

### 25–26 Nov 2026: shrinking the RH proof [V]
- Luke Sernau (Anthropic) released [lsernau/grh-lean](https://github.com/lsernau/grh-lean) (Apache-2.0, © Anthropic). It is "a shorter version, produced in collaboration with my colleagues at Anthropic, and Claude", based on Alpöge's proof.
- It comes in two editions. `grh/` is the readable edition, about 300k lines, with an entry point at `grh/GUIDE.md`. `grh-compact/` is about 76k lines.
- The compact edition splits into `src/Lib` (573 files of "known in the literature" background) and `src/New` (219 files of the argument). It also has `Statements.lean`, `Challenge.lean` and `comparator.json`.
- It is pinned to Lean v4.35.0 and Mathlib commit `56a00585`. It has no `sorry`. The axioms are only `propext`, `Classical.choice` and `Quot.sound`, checked with `scripts/PrintAxioms.lean`. Comparator accepts it. A build takes 1–2 hours on 12 cores with 24 GB.
- The README says: "No mathematician has read it through, and no paper comes with it."
- Andrew Sutherland finished checking the short versions on 26 Nov ([Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis)) [R].

### 21 Nov 2026: Lean FRO and Mathlib Initiative certify the RH proof [V]
- Their joint statement says: "We have full confidence that Alpöge's proof of the Riemann Hypothesis is correct." Four criteria were met: the statement is Mathlib's `RiemannHypothesis`; dozens of people reproduced the compile; comparator tools match the statement to the proof; several independent checkers accept the export ([Lean blog](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)).
- Sutherland's verification page gives the details ([math.mit.edu/~drew/grh](https://math.mit.edu/~drew/grh/)):
  - The proof is 175,187 files and 17,374,215 lines, with no comments. It uses Lean v4.33.1 and Mathlib v4.33.1.
  - The export file is 7.7 GB compressed and 61.6 GB unpacked.
  - Checkers: nanoda took 28 minutes on 80 threads; Lean's kernel took 48 hours; paranoid mode took 72 hours; comparator took 64 hours; con-leche took 3 minutes.
  - He rebuilt it in a sandbox with no network and read-only sources, and the export was byte-identical.
  - The checks were "run with Claude Code".
  - Caveats: the original build ran unsandboxed, and one `.olean` file is not deterministic.
- The community checklist predates the release by 8 days: [Xena, 12 Nov 2026](https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/). It asks whether the statement matches, whether it compiles, whether `lake comparator` (and `--paranoid`) accepts it, and about kernel bugs. Its advice: "if this code is AI-generated then you need to do some tests first."

### 20 Nov 2026: RH and GRH announced, made with Claude [V]
- He posted a four-page note: [alpo.ge/remark.pdf](https://alpo.ge/remark.pdf). The Lean code went up as 14 tarball parts on alpo.ge. Things it says, all read by me:
  - "I believe I have, working with Claude, discovered a proof." The method extends to GRH.
  - **Division of labour:** "I guided us to the right situation analogous to that toy setting, and then Claude began to leave me in awe." Claude "far outpaced me near the finish line."
  - The argument descends from **Stepanov's method** over function fields, with multiplicity mimicked by chains of theta lifts. Claude proposed taking the chain length to be about √X.
  - **Why only Lean:** posting a "massive unreadable travesty of 'slop'" would be inappropriate, "I decided to only present Lean." A footnote says the slop version reached 250,000+ pages.
  - He admits he has "little mastery of automorphic forms on higher rank groups". The timeline in the note is "a rough timeline Claude provided after a thorough search", and he says he is partly "paraphrasing a 'slop' summary".
  - The timeline runs from 6 Oct to 16 Nov 2026, so the proof took **about 6 weeks**.
  - People he thanks include Bhargava, Sarnak, Radziwiłł, Sohl-Dickstein, Jarred Sumner, David Dohan, Ben Michel, Ralph Furman, Eric Price and Cora Vinther.
  - Timing: he messaged Dario Amodei, and the release waited until after Anthropic's IPO.
- Reactions [R]:
  - Maynard called it "a historic milestone" if correct.
  - Tao said it "appears to use the full power of modern developments".
  - The Clay Institute will wait at least 2 years before evaluating the prize.
  - All via [Wikipedia RH page](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) and [TechCrunch](https://techcrunch.com/2026/11/20/ai-claimed-a-solution-to-the-167-year-old-riemann-hypothesis-and-a-human-did-too/).
- As of 7 Dec there is no human-readable account in a journal ([Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis)) [R].

### Aug–Nov 2026: Navier–Stokes with Tristan Buckmaster [R]
- On 15 Aug they showed finite-time blow-up for Euler with smooth forcing, plus related equations. The work was Lean-verified and used Claude and OpenAI Codex.
- OpenAI announced its own Navier–Stokes result on 8 Sep 2026, which led to a priority dispute. Buckmaster alleged access to his private Codex session. OpenAI's Bubeck called the claims "false and inflammatory".
- On 20 Nov they released an unforced blow-up paper and its Lean code.
- Sources: [Wikipedia](https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge), [OfficeChai](https://officechai.com/stories/levent-alpoge-riemann-hypothesis/), [SciAm profile](https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/), and the repository as cited by TechCrunch: https://github.com/tristanbuckmaster/navier-stokes/ (not opened by me).
- **[?]** The dates and allegations come only from press and Wikipedia.

### Summer 2026: a burst of claims [R]
These come from the [Wikipedia bio](https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge) unless another link is given.
- **19–20 Jul 2026, Jacobian conjecture.** He posted on X: "Hello there the jacobian conjecture is false" ([VnExpress](https://e.vnexpress.net/news/tech/personalities/meet-levent-alpoge-the-elusive-princeton-phd-tackling-longstanding-math-problems-with-ai-5151996.html)). It was an explicit 3-variable counterexample, and others checked the arithmetic within days. Akhil Mathew had suggested the idea. **[?]** The model was "Claude Fable 5" per OfficeChai, and Wikipedia's naming is inconsistent. The casual style of the post drew criticism.
- **12 Aug, Hadamard matrices.** Twelve previously open orders below 2000, including 668.
- **19 Aug, Carathéodory conjecture.** A C^∞ counterexample.
- **23 Aug, Hopf's S⁶ problem.** He claimed a complex structure on S⁶ in a 100-page PDF. **[?]** Unresolved.

### Earlier claims [R]
- **Feb 2025.** He claimed a "Hilbert problem" on Facebook, but others had already solved it ([SciAm](https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/)).
- **Aug 2026, Anthropic's own RH attempt, for contrast.** Jarred Sumner ran an internal attempt: about 60 agents, 650 ideas and 31 million output tokens. It did not prove RH and only improved a bound on the proportion of zeros on the critical line ([Wikipedia RH page](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis)).

## 2. Background [R unless marked]
- **Early life.** Born 1 April 1992 in Dix Hills, NY, to Turkish immigrant parents. Attended the Ross program in 2007–08. Was a 2010 Intel STS finalist with Yale GPU/MRI work ([Wikipedia](https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge), [SciAm](https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/)).
- **Harvard.** AB in mathematics and AM in physics in 2014, summa. His thesis, "The average elliptic curve has few integral points", was supervised by Jacob Tsimerman and won the 2015 Morgan Prize ([EurekAlert/AMS](https://www.eurekalert.org/news-releases/773523)).
- **Cambridge.** Part III in 2015 as a Churchill Scholar.
- **Princeton.** PhD in 2020 under Bhargava, with the thesis "Points on Curves" ([Math Genealogy](https://mathgenealogy.com/id.php?id=264243)).
- **Positions.** NSF postdoc at Columbia and Harvard from 2020. Harvard Junior Fellow 2021–25 ([Harvard page](https://www.math.harvard.edu/people/alpoge-levent)).
- **Anthropic.** Member of technical staff since 2024. **[?]** The start date conflicts across sources: SciAm says summer 2024, while OfficeChai says no date has been published.
- **Pre-AI papers** [V, listed on [alpo.ge](https://alpo.ge/)]:
  - Hilbert's tenth problem over rings of integers (with Bhargava, Ho and Shnidman; Inventiones).
  - Sums of two rational cubes (with Bhargava and Shnidman).
  - Effective/algorithmic Mordell papers.
  - Average integral points on elliptic curves.
  - Signs of Latin squares.
  - Lecture notes for Harvard Math 122 and 123.
- **Collaborators.**
  - Before AI: Bhargava, Shnidman, Wei Ho.
  - 2026: Tristan Buckmaster, Scott Armstrong (close confidant; posted the RH link), Akhil Mathew, Ethan Sussman, Luke Sernau, Ralph Furman, Matei Coiculescu.
  - Sources: SciAm, Wikipedia, [remark.pdf](https://alpo.ge/remark.pdf).

## 3. How he works

| Element | What is known | Source |
|---|---|---|
| Models | "An internal version of Claude" with unreleased access and a token allowance. No model name given. **[?]** "Claude Fable 5" for the Jacobian work, per OfficeChai only. | [SciAm](https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/) [R] |
| Scale | "Legions of Claude agents" produce thousands of pages "mostly in a math-slop dialect". He uses another LLM to translate them into readable math. No agent count or compute figure is published. One preprint estimates up to $4M for a smaller summer result. | SciAm [R]; [hexagonmath 2611.00637](https://hexagonmath.org/2611.00637) (not opened) |
| Human role | He chooses the problem, either from his own area or suggested by a peer. He finds a **toy setting** where the idea works and steers toward the analogous real setting. Claude then does the technical work in areas he doesn't master. | [remark.pdf](https://alpo.ge/remark.pdf) [V] |
| Output | Lean only. No paper, because the natural-language version is "slop". | remark.pdf [V] |
| Statements first | Dec 2026: he published sorry-filled **statement files** before the proofs, as a timestamp. | [maccus](https://maccus.fr/en/abc-conjecture-claude/) [R] |
| Trust model | Statement pinned to Mathlib. `Challenge.lean` with only `sorry`s. Comparator, paranoid mode, several independent kernels (Lean, nanoda, con-leche). Axiom print. Sandboxed rebuild. | [drew/grh](https://math.mit.edu/~drew/grh/), [grh-lean](https://github.com/lsernau/grh-lean) [V] |
| Clean-up | A second pass by colleagues plus Claude shrank the proof from 17.4M to 300k (readable) and 76k (compact) lines, and split known results from new ones. | grh-lean [V] |
| Consultation | A few trusted outside mathematicians, sworn to secrecy before release. He iterates on their feedback. | remark.pdf [V], SciAm [R] |
| Announcing | Terse X posts and PDFs on his own site, often in an informal tone. This has drawn criticism. | SciAm, VnExpress [R] |
| Personal cost | Reports of all-nighters and "physical toll". He mentions all-nighters himself in remark.pdf. He reportedly calls his process "AI psychosis". | remark.pdf [V]; SciAm [R] |

**Not found anywhere:** a talk, podcast, interview or blog post where he describes his prompts, agent setup or tooling. He declined to speak to the media (SciAm). Treat any detailed "how he prompts" story as rumour.

## 4. What this project could learn or copy

1. **Fix the citation first.** Strong PNT is Math Inc./Gauss: about 25k lines and roughly 3 weeks, with "targeted human scaffolding" ([strongpnt](https://math-inc.github.io/strongpnt)). The Alpöge-style reference model is the RH proof checked through the Lean FRO pipeline.
2. **Copy the trust pipeline, not the proof style.** Do these in this project:
   - Write `Challenge.lean`, holding only the target theorem statements with `sorry` and importing only Mathlib and our definitions.
   - Run `lake comparator` (and `--paranoid`) against the solution.
   - Run a `PrintAxioms` script that fails on anything beyond `propext`, `Classical.choice` and `Quot.sound`. This matches ledger rows T5 and P2 (auto axiom list, no `native_decide`).
   - Pin the Lean toolchain and the Mathlib commit.
   - Do a sandboxed rebuild with no network before claiming anything.
   - Sources: [Xena](https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/), [drew/grh](https://math.mit.edu/~drew/grh/), [grh-lean](https://github.com/lsernau/grh-lean).
3. **Statements first.** Publish or freeze the Lean statements (with `sorry`) before agents start proving. That fixes what "done" means and prevents agents from quietly changing the target. This is the role Mathlib's `RiemannHypothesis` played.
4. **Split `Lib/` from `New/` and add a `GUIDE.md`.** Separate "known in the literature" from "our argument" so a human reviewer knows where to look. Keep a readable edition and a compact edition.
5. **The human picks the toy model and the analogy, and agents do the volume.** His own account puts the human contribution at choosing the problem, the toy setting and the analogy. In this project the human (or a strong agent) should write the strategy down in a blueprint before letting agents grind.
6. **Do a clean-up pass after the proof.** The first machine proof was 17M lines with no comments. A second pass made it 76k. Budget for refactoring before presenting anything.
7. **Avoid his weak points.**
   - Claims without a readable explanation get greeted with scepticism (Clay is waiting 2 years).
   - Statements-only releases with `sorry` are not results.
   - Casual announcements caused backlash.
   - Keep a written human-readable account next to the Lean.
