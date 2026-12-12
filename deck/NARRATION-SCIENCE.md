## 1 · cover — Could Claude Science help this project?
Claude Science is a new beta product from Anthropic. This deck asks whether it could help our project, and now answers from what we actually tried. The short answer: not for the mathematics yet. Later, perhaps, for numbers, papers and figures.

## 2 · what — Plugins that add science tools to a Claude chat
Claude Science is a set of plugins for an ordinary Claude chat, on claude.ai or in the desktop app. A plugin is an add-on part; the word comes from electrical wiring. These plugins run Python code in the cloud, find and read papers, and attach to every figure a Details panel with the code that made it. It is still in beta.

## 3 · tried — From our agents, Claude Science was out of reach
We tried it from inside Claude Code, where our agents work. The Claude Science plugin was not there: the list of available plugins came back empty. The life-science connectors were there. A PubMed search for Dubinin and capacity returned chemistry papers. They are about gas adsorption, named after Mikhail Dubinin, a Soviet physical chemist. Our Dubinin is Vladimir Dubinin, a mathematician in Vladivostok. PubMed does not index pure mathematics, so nothing there was usable.

## 4 · now — Our results came from Lean, Node and open papers
Here is what actually did the work. Lean, the proof checker begun by Leonardo de Moura at Microsoft Research, compiled Theorem J and our check of He Qijun's inequality, with nothing left unproved. So far only Lean's standard kernel has checked them. Kernel comes from the Old English word for a seed; in Lean it is the small trusted core that checks every step. Node scripts recomputed the numbers. Open papers were downloaded and read as plain text. Other agents refereed the remaining proofs. No human mathematician has read any of it yet.

## 5 · use1 — Numbers: an independent program for our certificates
Numbers. The reciprocal bound and Theorem K rest on certificates: explicit values that make an inequality true, so anyone can check them. Certificate comes from the Latin certus, sure. Today our Node scripts compute them, and an independent Node script recomputes them. Claude Science could rewrite that check in Python, from the statement alone, and keep the code beside each number. Independent programs that agree are stronger evidence than any program alone. This is not tried yet.

## 6 · use2 — Literature: we read Dubinin without Claude Science
Literature. Our agents did most of this without Claude Science. They downloaded Dubinin's open papers, read his open-problems chapter, and read book pages through the publisher's preview. Theorem J is in none of them. But the book holds an exercise that asks our Conjecture A, in a small case. Exercise comes from the Latin exercitium, training; here it is an open question. A few book pages remain unread. Claude Science could read them, if someone with library access supplies the PDF.

## 7 · use3 — Figures: charts that keep the code that drew them
Figures. This chart sets Dimitrov's proved bound, from his work on the Schinzel–Zassenhaus conjecture, beside the newer bounds for reciprocal numbers: shou's preprint, and ours. Ours rests on Theorem J and has only been checked by AI referees. The scopes differ: Dimitrov covers every algebraic integer that is not a root of unity, the other bars only reciprocal ones. In Claude Science you change a chart by asking in plain words, and its Details panel keeps the code that drew it.

## 8 · use4 — Checking: a Reviewer for computed claims
Checking. After Claude runs code, you can start a Reviewer from the chat's activity panel. Review comes from the French revoir, to see again. Anthropic says it checks claims against the record of what ran, without running the analysis again. It is not a proof checker. So Lean would still check the proofs, and the Reviewer would add a check on numbers.

## 9 · compare — Today, and with Claude Science
Side by side. Python is not installed here; Claude Science has it in the cloud. A figure's origin is a script somewhere in our folder; there it sits in the Details panel. Numbers get checked by another agent; there the Reviewer would join. Proofs stay with Lean either way. Literature we read from open papers and previews; there it could also read library PDFs. And running many agents together stays with Claude Code, where the plugin is not available.

## 10 · limits — Where it stops
The limits. Anthropic says the plugins do not work in Claude Code yet, and our test agreed. Its documentation names no Lean, no theorem proving and no arXiv, and its connectors are biomedical. It is a beta, and Claude can make mistakes. So it is a possible helper for numbers, papers and figures, not a replacement for Lean or for our agents.

## 11 · trial — A small trial, done by hand
A suggestion, and only an opinion: nobody has tried it yet. Open a chat on claude.ai with Claude Science switched on. Give it the reciprocal bound, in words, from our notes. Ask it to recompute the certificate in Python. It passes if it reaches our value, or shows exactly where ours fails. If it passes, use it for numbers and figures, and keep Lean and the agents where they are.
