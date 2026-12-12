# Narration: Dubinin's hedgehog bound (remake)

Deck: https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx · slides built by `deck/dubinin/build.js` · voice Kokoro af_heart, speed 0.8, 0.6 s between sentences, lexicon `voiceover/math-test/lexicon.json` + `deck/dubinin/extra-lex.json`. Remade 2026-12-10 (see `DUBININ-REMAKE.md`). Short sentences; no numbers, years or formulas spoken: they are on the slides. `{n}` marks a cue: the slide's part n appears when the voice reaches it (markers are removed before speech and notes).

## 1 · cover — Dubinin's hedgehog bound

{1}This is a story about spikes. {2}Straight spikes, all leaving one point. {3}Put electric charge on them, and ask how much they hold. {4}That question links a geometer in Russia, a number theorist from Bulgaria, and this project. No human mathematician has checked our part, and we will say so as we go.

## 2 · roots — Solutions are points in a plane

{1}Take an equation with whole numbers in it. Here is one: a number whose cube equals itself, plus one. {2}It has three solutions. One is an ordinary number, a little more than one. {3}The other two are not on the number line at all. They sit beside it, in the plane. {4}Wessel, Argand and Gauss taught us to draw such numbers as points on a flat sheet.

## 3 · conjugate — Conjugates: solutions yoked together

{1}These three points are called conjugates. {2}The word is Latin, for yoked together. {3}Like oxen under one yoke, they come as a team. Whatever the equation knows, all of them share. {4}So from now on, we look at them as one group of points.

## 4 · circle — Multiplying is turning and stretching

{1}Multiplying by a point in the plane is a motion. It turns by the point's angle, and stretches by its distance from the centre. {2}A point exactly on the circle only turns. Step after step, it can come back to where it began. These are the roots of unity. {3}A point outside the circle also stretches. Step after step, it spirals away.

## 5 · question — How close can the farthest one be?

{1}Now take all the conjugates of an equation like ours. {2}The distance of the farthest one from the centre is called the house. The name comes from the bracket written over it, which looks like a roof. {3}If every conjugate is on the circle, the house is one, and nothing grows. If not, the house is bigger. {4}Schinzel and Zassenhaus asked: how close to the circle can the farthest conjugate be?

## 6 · answer — A fixed budget, shared among the conjugates

{1}Much later, Dimitrov answered. {2}Picture a budget. Multiply the number of conjugates by the logarithm of the house. The result never falls below a fixed amount. {3}Double the conjugates, and the house may creep closer, but only half as far, on this scale. {4}His proof runs through a picture of spikes. To see it, we need the idea of capacity.

## 7 · condenser — Capacity began as a jar of charge

{1}In Leiden, experimenters found that a glass jar, lined with metal, could store electric charge. {2}Volta later called such a device a condenser, because it seemed to pack the electric fluid together. {3}How much charge it held, for a given push, was its capacity. The word comes from the Latin for able to hold.

## 8 · tips — On metal, charge runs to the tips

{1}Put charge on a strip of metal. {2}Like charges push one another apart. {3}They cannot leave the strip, so they run toward the ends, and crowd there. {4}It is the same reason a lightning rod is pointed. Charge gathers at sharp tips.

## 9 · robin — Robin weighed the charge; Fekete spread points apart

{1}Gustave Robin studied how charge settles on a conductor, once it is in balance. {2}Michael Fekete found the same number with no physics at all. Put many points on the shape, as far from one another as they can get. {3}He called it the transfinite diameter. A diameter measures the two farthest points. His measures many points, and then lets their number grow without end. {4}A year later, Szegő proved the two numbers are the same.

## 10 · farfield — From far away, every shape looks like a round wire

{1}Think of each flat shape as the cross-section of a long metal bar, coming out of the screen. {2}Charge it. Close up, the lines of equal voltage hug the shape. {3}Farther out, they grow rounder. {4}Far away, the bar looks just like a round wire. The radius of that wire is the capacity. {5}A flat strip acts like a round wire whose radius is only a quarter of the strip's width.

## 11 · hedgehog — A hedgehog: straight spikes from one point

{1}Now the shape of this story. Take one point. {2}Draw straight spikes out of it, in any directions, with any lengths. {3}This is called a hedgehog. {4}Charge it, and ask for its capacity: the radius of the round wire it looks like, from far away.

## 12 · who — Dubinin: turning wedges

{1}Dubinin studies shapes and their capacity. {2}His tool is to cut a shape into wedges around a point, and turn the wedges. {3}He proved that, done his way, turning wedges out of balance never raises the capacity. He called it dissymmetrization. {4}He set it out in a paper, then a survey, then a book, first printed in Vladivostok. The hedgehog bound is one consequence.

## 13 · bound — Only the longest spike matters

{1}Here is the bound. Take any hedgehog, and find its longest spike. {2}Imagine every spike stretched to that length, {3}and spread out evenly, like the spokes of a wheel. {4}That even star always holds at least as much charge as the hedgehog you started with. {5}So every shorter spike is treated as if it were long.

## 14 · fold — Why the even star is exact

{1}Why is the even star so easy to measure? {2}Raise every point to the eighth power. In the plane, that multiplies every angle by eight. {3}Every spike swings round and lands on the same line. The star becomes a single rod. {4}A rod's capacity is a quarter of its length. Undo the power, and you have the star's capacity, exactly.

## 15 · alternating — Long and short, taking turns

{1}Now two lengths. Long spikes and short spikes take turns around the star. {2}Raise to the fourth power. The long spikes land on one side. {3}The short ones land on the other. {4}Again, a single rod. The short spikes add only their own length. {5}Dubinin's bound would count them as long. The question is whether this alternating star is the worst case of all.

## 16 · dimitrov — The conjugates make a hedgehog

{1}Back to the equation, and Dimitrov's idea. Take its conjugates. {2}Square each one, and draw a spike to it. {3}Raise each one to the fourth power, and draw a spike to that too. {4}The conjugates have become a hedgehog. Its longest spike is the house, to the fourth power.

## 17 · whole — Whole numbers cannot hide on a small shape

{1}Next, Dimitrov builds an endless sum from these powers. A rule about remainders, on division by four, keeps all its coefficients whole. {2}An old theorem of Pólya, in a form due to Bertrandias, says: whole numbers like these cannot live on a shape whose capacity is below one, {3}unless everything repeats, and repeating means roots of unity. {4}Our number is not one of those. So its hedgehog has capacity at least one.

## 18 · squeeze — The squeeze

{1}Now squeeze. From below, the hedgehog's capacity is at least one. {2}From above, Dubinin's bound says it is at most that of the even star, with every spike as long as the house to the fourth power. {3}If the house were too close to one, that star would be too small. {4}The squeeze gives Dimitrov's constant, shown here.

## 19 · waste — What the bound throws away

{1}Look at what the bound throws away. This is Lehmer's equation. Most of its conjugates lie exactly on the circle. {2}In Dimitrov's hedgehog, their spikes have length one. {3}But Dubinin's bound charges every spike at the longest length, drawn dashed. {4}A bound that counted each spike at its own length could only do better. That gap is where our work lives.

## 20 · conja — Open: is the alternating star the worst case?

{1}Conjecture A says yes. Among all hedgehogs with as many long spikes as short ones, the alternating star holds the most charge. {2}If true, it would raise Dimitrov's constant to the value shown. {3}We later found the four-spike case in Dubinin's own book, set as an exercise, with no answer given. {4}We proved some special shapes. Two full proof attempts failed. It is still open.

## 21 · theoremj — Theorem J: every spike at its own length

{1}This is what we could prove. Call it Theorem J. {2}Scale the hedgehog so its capacity is exactly one. {3}Each spike earns a score from its own length, read off this curve. Short spikes earn little. {4}Together, the scores must clear a fixed bar. {5}When all the spikes are equal, this gives back Dubinin's bound exactly.

## 22 · jstatus — Where Theorem J came from

{1}The proof refines an argument that fedja posted on MathOverflow. {2}We added a way of slicing each arc into layers, like a cake. {3}The proof assistant Lean has checked Theorem J, with a single kernel. {4}The same session wrote the statement and the proof, and no human expert has read it.

## 23 · twolength — Two lengths: below Dubinin's line

{1}First consequence: two lengths. Toward the left, the short spikes get shorter. {2}Dubinin's bound stays flat. It ignores them. {3}Ours falls, as soon as the short spikes are shorter. {4}The dashed line is what Conjecture A would give. Ours stays above it, so the exercise is not settled. It is proved on paper, and checked by AI referees.

## 24 · convex — Grow one spike: the curve bends upward

{1}Second consequence, about shape. Take two spikes pointing opposite ways. Together they make one rod. {2}Now let one spike grow, by the same factor every moment. {3}Plot the logarithm of the capacity. The curve bends upward. {4}It bends upward for every hedgehog, with the directions fixed. So a straight chord between two easy cases lies above all the cases in between. Ours, proved on paper and checked by AI referees, though a specialist may already know it.

## 25 · reciprocal — Reciprocal numbers: mirrored pairs

{1}Some equations read the same forwards and backwards. {2}Their conjugates come in pairs: one outside the circle, and its mirror image inside. {3}Such numbers are called reciprocal, from the Latin for going back and forth. {4}Many of their conjugates can sit right on the circle, each its own mirror image.

## 26 · recipbound — Circle roots at their true length

{1}Feed Theorem J the true lengths. Spikes from conjugates on the circle now count at length one. {2}For reciprocal numbers, Dimitrov's constant more than doubles. {3}shou reached almost the same value in November, by an unrelated method. Ours is slightly higher. {4}It is proved, if Theorem J holds, and checked by an AI referee.

## 27 · theoremk — Theorem K: fewer off the circle, stronger bound

{1}Theorem K goes further. Suppose only a small share of the conjugates leave the circle. {2}The smaller that share, the higher the bound climbs. {3}Each time the share shrinks by the same factor, the bound rises by about the same step. {4}It is proved, if Theorem J holds. It has numerical checks, but no referee has read it.

## 28 · ladder — Where every constant stands

{1}Here is every constant in one picture. A longer bar is a stronger bound. {2}Dimitrov's, from Dubinin's bound. {3}Ours from Theorem J alone, since beaten, and Conjecture A, still open. {4}Smyth, for numbers that are not reciprocal, and He Qijun, better there. {5}shou and ours, for reciprocal numbers, and Pritsker, when no conjugate is on the circle. {6}The dashed line is twice Dimitrov's constant.

## 29 · doubled — Twice Dimitrov's constant, case by case

{1}Split all such numbers into three kinds. {2}If the conjugates multiply to anything but plus or minus one, a classical argument already gives a large bound. {3}If they multiply to plus or minus one, and the number is not reciprocal, He Qijun's inequality gives exactly twice Dimitrov's constant. {4}If it is reciprocal, shou's bound, or ours, is higher still. {5}So every case clears the line. He and shou proved this first, in two unrefereed preprints. Ours is a second route.

## 30 · lean — How far a machine has checked it

{1}Lean is a program that checks every step of a proof. {2}Theorem J is fully checked. {3}So is He Qijun's inequality, which we formalised ourselves. {4}The join between them is not finished. Only part of the public Dimitrov proof has been ported. {5}All checks so far use a single kernel.

## 31 · honest — Other people's work

{1}First, what is other people's. {2}Dubinin's bound and Dimitrov's theorem are published. {3}Conjecture A is Dubinin's own question, and it is open. {4}He Qijun's inequality is his. We only checked it in Lean. And the doubled constant belongs first to He and shou.

## 32 · ours — Our work, and how far it is checked

{1}Then, what is ours. {2}Theorem J, checked in Lean. {3}The two-length inequality, convexity, and our reciprocal bound, proved on paper and checked by AI referees. {4}Theorem K, with numerical checks only, and a second route to the doubled constant. {5}No human mathematician has checked any of this.

## 33 · recap — One question is left

{1}Dubinin bounded a hedgehog by its longest spike. {2}Dimitrov turned the conjugates of a number into a hedgehog, and found his constant. {3}We counted each spike at its own length. {4}One question is left, and Dubinin asked it himself. Is the alternating star always the worst case?
