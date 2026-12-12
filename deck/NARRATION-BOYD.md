# Narration: Boyd’s guess, the progress

Deck: https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ · slides built by `deck/boyd/build.js` · voice Kokoro af_heart, speed 0.75, 0.8 s between sentences, lexicon `voiceover/math-test/lexicon.json` + `deck/boyd/extra-lex.json`. Written 2026-12-10. Short sentences; no decimals, years, sizes or formulas spoken: they are on the slides. `{n}` marks a cue: the slide’s part n appears when the voice reaches it (markers are removed before speech and notes). Claims and their sources: `deck/BOYD-CHECK.md`.

## 1 · cover — Boyd’s guess

{1}This is a story about a wall. {2}The points are the solutions of an equation with whole numbers. The circle is the wall. {3}How far past the wall must the farthest point stand? David Boyd made a precise guess. Tonight, several sessions of this project attacked it. {4}No human mathematician has checked any of this, and we will say so as we go.

## 2 · roots — Solutions are places in a plane

{1}Take an equation with whole numbers. Here is a small one. {2}It has three solutions. One sits on the number line, a little less than one. {3}The other two sit off the line, in the plane, as a mirror pair. {4}Solutions of one equation move as a team. They are called conjugates, from the Latin for yoked together.

## 3 · circle — On the circle, nothing grows

{1}Multiplying by a point is a motion. It turns, and it stretches by the point’s distance from the centre. {2}A point on the circle only turns. Step after step, it comes back to where it began. {3}Equations whose points do this are called cyclotomic. The word is Greek for circle cutting: their points cut the circle into equal slices. {4}A point outside the circle also stretches. Step after step, it spirals away.

## 4 · kronecker — Off the circle, some point must stand outside

{1}Leopold Kronecker proved a rule about this. {2}If all the points of a whole-number equation sit on or inside the circle, then they all sit exactly on it. {3}So every equation that does not cut the circle has a point outside the wall. {4}The distance of the farthest point is called the house. The bracket people write for it looks like a roof.

## 5 · growth — One stretch for every solution

{1}How far out must the house be? Here is the fair way to measure it. {2}Take the stretch of the farthest point, and apply it again and again, once for every solution. Like money growing at a fixed rate, one tick at a time. {3}More solutions mean more ticks, so each tick may be smaller. {4}The question becomes: after all the ticks, how much has it grown, at the very least?

## 6 · guess — Boyd’s guess is one number

{1}Boyd’s guess is one number. {2}For every equation that does not cut the circle, the total growth is at least this much. {3}And the small equation we started with grows by exactly this much. So the guess, if true, is sharp. {4}It is the sharpest form of a question Schinzel and Zassenhaus asked long before.

## 7 · plastic — The number comes from the plastic number

{1}Boyd’s number is built from a famous small number: one whose cube equals itself, plus one. {2}The Dutch monk and architect Hans van der Laan called it the plastic number. Plastic meant shaped, like clay. He used it to give buildings a solid, three-dimensional rhythm. {3}It is also the smallest Pisot number, named after Charles Pisot. Its powers creep ever closer to whole numbers. {4}Boyd’s number is the plastic number, times its own square root.

## 8 · extremal — Read backwards, the plastic equation touches the wall

{1}Our small equation is the plastic number’s equation, read backwards. {2}Reading an equation backwards flips every point through the circle. Near becomes far, and far becomes near. {3}Now two points stand outside, as a mirror pair, at the same distance. One sits inside. {4}Three ticks of that stretch give exactly Boyd’s number.

## 9 · family — Stretched, the pattern still touches the wall

{1}Now spread the same pattern over more points. {2}Put a square, or a cube, or any power of the unknown in its place. The three points multiply into a ring of many. {3}Each tick gets smaller, but there are more ticks. The total growth stays exactly Boyd’s number. {4}So if the guess is true, no one can ever raise it.

## 10 · sz — Is there any wall at all?

{1}Andrzej Schinzel and Hans Zassenhaus asked first. {2}Is there a minimum growth, the same for every equation? Or can the points hug the circle more and more tightly as equations grow? {3}They guessed: there is a wall. {4}It stayed unproved for more than half a century.

## 11 · smyth — Smyth: a wall for lopsided equations

{1}Chris Smyth made the first big step. {2}Some equations are reciprocal, from the Latin for going back and forth. Their points come in pairs, each mirrored through the circle. {3}For every equation that is not reciprocal, Smyth proved: the outside points, multiplied together, are at least the plastic number. {4}He also showed that our small equation caps any wall at Boyd’s number.

## 12 · boyd — Boyd: a computer search, and a guess

{1}Boyd searched by computer, through every equation up to a modest size. {2}The smallest growth kept landing on the same number, at every third size. {3}He guessed it is the true wall. He guessed more: the extreme equations are never reciprocal, {4}and about two in every three of their points stand outside the circle.

## 13 · ladder — The walls proved so far

{1}Here are the walls people have proved, measured as total growth. {2}Vesselin Dimitrov proved a wall for every equation. That settled the old question. {3}Smyth, then Artūras Dubickas, proved higher walls for equations that are not reciprocal. {4}This November, two preprints, by He Qijun and by shou, went higher still. Neither is refereed. {5}Igor Pritsker went past Boyd’s number, but only for mirrored equations with no point on the circle. {6}For all equations, Boyd’s number is still far above every proved wall.

## 14 · computers — Computers walked up the sizes

{1}Computers checked the guess, size by size. {2}Boyd covered the small sizes. {3}Georges Rhin and Qiang Wu went much further. {4}Tonight, this project’s search went further still.

## 15 · verify — Every size up to forty: the guess holds

{1}This is the smallest total growth, size by size. {2}The line is Boyd’s number. {3}Every dot is on the line or above it. The dots on the line are Boyd’s own family, at every third size. {4}The orange dots are new tonight: exact smallest values that no one had published. {5}The hollow marks were checked against the wall, but their exact smallest value was not computed.

## 16 · search — How the computer searched

{1}The search builds an equation one whole-number coefficient at a time, like a tree of choices. {2}At each branch, a test asks: could the points still all fit inside the allowed disc? The test comes from Carathéodory and Toeplitz, about averages around a circle. If the answer is no, the whole branch is cut. {3}At the largest size the tree had this many branches, and the test cut almost all of them. {4}What survived was factored exactly, and every root was boxed in with certified arithmetic.

## 17 · thirtyone — A surprise at two sizes

{1}One size broke the pattern, and later in the night, a second. {2}At these prime sizes, the winner is the simplest equation there is: the unknown to that power, minus two. {3}Its points sit in a perfect ring. Its growth is exactly the number on screen. {4}Dragan Stankov had asked whether this could ever happen at an odd prime size. This answers yes. We have not read Rhin and Wu’s own paper, so we do not yet call it new.

## 18 · twothirds — Few points outside: the guess follows

{1}Now the proofs. The first is short. {2}Smyth’s wall says the outside points, multiplied together, give at least the plastic number. {3}Spread that product over the outside points. If at most two in every three points stand outside, the growth reaches Boyd’s number. {4}Boyd’s own equation sits exactly on this edge. Nothing is wasted.

## 19 · oneinside — One point inside: the guess follows

{1}Now the other end: every point but one stands outside. {2}Flip the equation through the circle. Now exactly one point stands outside. That makes it a Pisot number. {3}Only five Pisot numbers are small enough to matter, and each one passes. {4}So the guess holds whenever at most one point is inside. This rests on a classical list that we read only second hand.

## 20 · theoremf — A few inside, a large size: Theorem F

{1}Between the two ends, one session proved Theorem F. {2}Fix how many points sit inside. Let the size grow. {3}The points must then spread evenly around the circle: that is a theorem of Yuri Bilu. A limit argument then forces a growth well above Boyd’s number. {4}At first it only said: large enough. This morning, another session put a number on it. {5}With two points inside, that number is far beyond the computer’s reach. So a gap remains between them.

## 21 · he — Why He Qijun’s method stops lower

{1}He Qijun’s proof compares the equation with its own reflection. {2}At Boyd’s small equation, one step of it is loose. The estimate is far bigger than the truth. {3}Tonight a session built points that pass every test that method can use, yet only reach He Qijun’s wall. {4}So the method cannot be sharpened into Boyd’s guess. A new ingredient is needed.

## 22 · smythre — Smyth’s method, rebuilt, and its blind spot

{1}Another session rebuilt Smyth’s proof from its outline. {2}The proof reads the first few coefficients of one series made from the equation. {3}Two new classes came out, where the guess holds however many points stand outside. {4}But the series cannot see how many points stand outside. An equation of a larger size starts exactly like Boyd’s, yet has more points outside. That is the blind spot.

## 23 · map — The map of what is left

{1}Here is the map for equations that are not reciprocal. Across: the size. Up: how many points sit inside. {2}Small sizes are done by computer. {3}One point inside is done, at every size. {4}A third of the points or more inside is done by the short proof. {5}A fixed few inside, at a large size, is done by Theorem F, beyond a border that is now known, but far out. {6}What is left is this wedge.

## 24 · recip — The mirrored side

{1}Reciprocal equations are mirrored through the circle. {2}If none of their points sit on the circle, Pritsker’s wall already beats Boyd’s number. {3}What is left there: large mirrored equations, with some points on the circle and a small total stretch outside. {4}Every size the computer reached is fine on this side too.

## 25 · honest — How sure we are

{1}Here is how sure we are. {2}The computer check is careful, but its pruning uses ordinary floating point with safety margins. The survivors were checked exactly. {3}The proofs are on paper, each by one session. This morning an AI referee checked them and found no error. It did find a gap in the computer runs at three sizes, and filled it. {4}No human mathematician has checked any of this. {5}And Boyd’s guess itself is still open.

## 26 · next — What would finish it

{1}Two things would close the side that is not reciprocal. {2}First, close the gap: bring Theorem F’s border down, or the computer’s reach up, until they meet. {3}Second, a new idea for equations whose inside points grow with their size. {4}That is exactly where Boyd’s own family lives. If the wall is there, it is decided in that corner.
