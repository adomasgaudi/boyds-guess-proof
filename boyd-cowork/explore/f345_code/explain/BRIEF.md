# Explain brief (all agents, 12 Dec 21:15). Work and report in English.

Owner asked: stop research work; each agent explains in detail, with diagrams, why its line is failing or stuck, what it tried, and what it plans next.

1. Stop: kill only YOUR OWN running computations now (own PIDs only; never touch other processes). Owner: "no more numerical number crunching, brains only from now on". No new runs of any kind, not even small float checks; use only numbers already in logs and md files.
2. Write f345_code/explain/<NAME>.md (first line "Status: ...") and at least one diagram f345_code/explain/<NAME>-*.svg.
   - SVG by hand, minimalist, professional: white background, greys, one accent (#2563eb), one warning colour (#dc2626); system sans-serif; viewBox about 900 x 500; real numbers on axes; label float [N] vs proved [P] vs conjecture [C].
   - Good diagrams: the budget bar (margin 1 - theta^(-1/2) vs certificate loss + remainder + rounding, per degree), value vs d curves with the cut line, a flow of the method with the step that breaks marked red, a decision tree of strategies tried (dead ends greyed).
3. Contents of the md, in plain language first, then the maths:
   - Goal: which rows/degrees, which inequality must hold.
   - Why it fails / where it is stuck: the exact quantity, its value, the number needed, and the mechanism (one paragraph a mathematician would accept).
   - Strategies tried: table (idea, result with numbers, why it failed or what it gave, file).
   - Plan: next strategies ranked, each with expected gain, cost (CPU h, agent h), and what would kill it.
   - Honest risk: what could be wrong in our own claims.
4. No bare decimals for structural constants (name them). Label everything AI-only, unrefereed. Never edit existing files except your own.
5. Cap 40 minutes. Reply with a 5-line summary and the file list.
