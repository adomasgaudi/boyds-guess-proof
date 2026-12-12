# Why their videos work and our decks do not

Written 2026-12-10 by the session "Analysis - Video Quality". Interactive scatterplot: https://claude.ai/artifact/9q5M3XkuYJ8jmQbj1wSfVY (local: `node deck/video-quality/serve.js`, then http://localhost:8802). Data: `deck/video-quality/data.json`. The Boyd deck was not remade; section 7 is the recipe. Section 8 proposes a staged workflow for building decks and videos with the user.

## 1. The answer in one paragraph

The eight channels talk to one person about one question that person already wants answered, and the picture moves when the sentence moves. Our decks report the state of a project to nobody in particular, in sentences written to be read, over pictures that mostly stand still. The numbers agree with the user's four complaints. "Weird cadence": the Boyd deck runs at 112 words a minute in 10-word sentences, each followed by the same 0.8 s silence; the channels' median is 171 words a minute in 17-word sentences of very uneven length. "AI-slop sentences": our scripts have 0 contractions, 0.09 "you" per 100 words and 9% of sentences linked to the one before; the channels have 2.1, 1.3 and 29%. "Not interesting slides": our rendered videos change the picture in 10% of ten-second steps; the channels in 71%. "No connection to mathematics": the Boyd narration says "wall" 16 times and "point" 43 times, and never says polynomial, degree, Mahler, Lehmer or number theory.

## 2. How the evaluation was built

### 2.1 Sources for the rubric

Verified today (read or searched): Guo, Kim & Rubin 2014 (PDF read); Muller's thesis numbers (two sources that differ, both quoted below); Sanderson's advice (secondary summary of the SoME announcement); the later replications of the voice effect. The other citations are from memory and were not re-opened today.

| Idea | Source | What it says, in one line |
|---|---|---|
| Multimedia principles | Mayer, *Multimedia Learning* (3rd ed., 2020) | People learn better when extra material is cut (coherence), the key thing is pointed at (signaling), words are spoken not printed over pictures (modality, redundancy), words and picture arrive together (contiguity), the lesson comes in learner-sized pieces (segmenting), terms are met first (pre-training), and the speaker talks like a person to "you" (personalization, voice, embodiment). |
| Cognitive load | Sweller 1988 and later | Working memory holds about four new things. Worked examples beat problem statements for novices. |
| Expertise reversal | Kalyuga et al. 2003 | What helps a novice slows an expert, and the reverse. A lesson must choose one audience. |
| Curiosity | Loewenstein 1994 | Curiosity is a felt gap between what you know and what you want to know. It needs some knowledge first, and the gap must look closable. |
| Curiosity and memory | Kang et al. 2009 | People remember answers to questions they were curious about, most of all when the answer surprised them. |
| Misconceptions | Muller, PhD thesis, Sydney 2008; Muller et al. 2008 | A clear exposition was rated clearer and easier but barely moved test scores. Versions that voiced the common wrong idea first scored higher (thesis excerpt: 9.1 against 6.8 out of 26 in one experiment; Muller's own talk quotes about 11 against 6.3) and took more mental effort. Felt clarity is not learning. |
| Engagement at scale | Guo, Kim & Rubin 2014 (6.9 million edX sessions) | Shorter is better. Engagement rose with speaking rate, up to twofold. Speakers at 145–165 wpm were the least energetic. Slow speech (under 130) held viewers only when the instructor was writing continuously. Informal beat studio. |
| Conversational style | Ginns, Martin & Marsh 2013 (meta-analysis) | Second-person, conversational wording improves retention and transfer. |
| Voice | Mayer, Sobko & Mautone 2003; Craig & Schroeder 2017; Dinçer 2022 | Old machine voices hurt learning. Modern synthetic voices showed no learning difference. So Kokoro itself is probably not the problem; what it is given to say, and how it is paced, is. |
| Narrative | Green & Brock 2000; Dahlstrom 2014 | Stories are read faster, remembered better and believed more than exposition. |
| Interest | Hidi & Renninger 2006 | Interest is triggered by surprise or relevance, then kept only by meaning and involvement. |
| Concreteness fading | Fyfe et al. 2014 | Start with the concrete case, fade to the abstract. |
| Generative learning | Fiorella & Mayer 2016 | Learners who predict or explain learn more than learners who are told. |
| Seductive details | Harp & Mayer 1998 | Interesting but irrelevant material lowers learning. |
| Story engine | Parker & Stone (NYU talk, 2011); Olson 2015 | Join beats with "but" and "therefore", never "and then". |
| Creators on their craft | Sanderson (3Blue1Brown FAQ, SoME announcements); Stevens (TEDxVienna 2013); Muller (2011 video on his thesis) | Concrete before abstract, motivate each definition by the problem it solves; begin from a question people already have; say the wrong idea aloud. |
| Retention | YouTube Help, audience retention | The first 30 seconds are where most viewers are lost. |

### 2.2 The rubric

Objective criteria are counted by `deck/video-quality/measure.js` from creator captions (or punctuated auto-captions) and from our narration files. Subjective criteria are scored 0–5 against the anchors in `deck/video-quality/rubric.json` (also shown on the artifact). Criteria marked + were not in the user's list and were added from the research or from what the data showed.

| Criterion | Kind | Measure | Channels (median) | Ours (median) | Boyd |
|---|---|---|---|---|---|
| Speaking rate | objective | words/min | 171 | 149 | 112 |
| Mean sentence length | objective | words | 16.8 | 10.7 | 10.3 |
| Sentence-length variety | objective | SD ÷ mean | 0.60 | 0.46 | 0.42 |
| Very short sentences (≤5 words) | objective | % | 10 | 15 | 12 |
| Questions asked | objective | per min | 0.54 | 0.38 | 0.41 |
| Time to first question | objective | s | 42 | 51 | 18 |
| Talks to you (you, your) + | objective | per 100 words | 1.30 | 0.09 | 0 |
| A person is speaking (I, we, let's) + | objective | per 100 words | 2.82 | 0.54 | 0.54 |
| Turns (but, however, actually) + | objective | per 100 words | 1.19 | 0.43 | 0.66 |
| Because and so + | objective | per 100 words | 1.09 | 0.70 | 0.54 |
| Imagine and like + | objective | per 100 words | 0.56 | 0.30 | 0.30 |
| Contractions + | objective | per 100 words | 2.13 | 0 | 0 |
| Spoken-thought markers (well, I think, kind of) + | objective | per 100 words | 1.26 | 0.06 | 0.06 |
| Sentences opening And/But/So/Now + | objective | % | 29 | 9 | 9 |
| Reading grade (Flesch–Kincaid) | objective | grade | 8.3 | 5.7 | 4.4 |
| Long words (3+ syllables) | objective | % | 10.6 | 9.7 | 7.9 |
| Dates named in speech | objective | per 10 min | 0 | 0 | 0 |
| Set-piece phrases (the usual "AI tic" list) | objective | per 100 sentences | 11.0 | 11.7 | 11.7 |
| Picture changes + | objective | % of 10 s steps | 71 | 10 (4 videos) | not measured |
| Seconds per visual step | objective | s (ours only) | – | 27 | 8 |
| Words on screen per slide | objective | words (ours only) | – | 72 | 46 |
| Hook | subjective | 0–5 | 4 | 2 | 2 |
| Why care (stakes) | subjective | 0–5 | 3 | 1 | 1 |
| Audience model | subjective | 0–5 | 4 | 2 | 2 |
| Misconception first | subjective | 0–5 | 3 | 0 | 0 |
| Story | subjective | 0–5 | 2 | 2 | 2 |
| History and people | subjective | 0–5 | 2 | 2 | 3 |
| Intuition before formalism | subjective | 0–5 | 4 | 2 | 3 |
| Concrete examples | subjective | 0–5 | 4 | 2 | 2 |
| Picture matches the words | subjective | 0–5 | 4.5 | 2 | 2 |
| One idea at a time | subjective | 0–5 | 4 | 3 | 3 |
| Connections to other fields and the world | subjective | 0–5 | 4 | 2 | 1 |
| Sentence quality (voice) | subjective | 0–5 | 5 | 2 | 1 |
| Human presence + | subjective | 0–5 | 4 | 0 | 0 |
| Surprise | subjective | 0–5 | 4 | 2 | 1 |
| Payoff | subjective | 0–5 | 4 | 2 | 1 |
| Makes you think + | subjective | 0–5 | 3 | 0 | 0 |
| Nothing extra (coherence) + | subjective | 0–5 | 4 | 3 | 2 |
| **Overall (mean of the 17)** | subjective | 0–5 | **3.82** | **1.76** | **1.53** |

Three results in this table were not expected.

1. **The usual list of AI tics does not separate us from them.** "Not X but Y", fragments, "And that is", three-item lists: Frenkel, Stevens and Behiel use them as often as our scripts do (median 11.0 against 11.7 per 100 sentences). The only tic that is ours alone is the colon-then-reveal (3–10 per 100 sentences; theirs 0–1). What makes our text sound generated is what is absent: second person, first person, contractions, hedges, and sentences that open by linking to the last one.
2. **History and story are not where we lose.** Half of the good videos have no history at all (3Blue1Brown, MinutePhysics, ScienceClic score 1–2). History is one way to make stakes; it is not required.
3. **Simplicity is not where we lose either.** Our reading grade is lower than theirs (5.7 against 8.3) and our sentences are shorter. We over-corrected the old Dubinin deck into uniform short sentences. Their sentences are longer because each one carries a "because", "but" or "so".

### 2.3 What was scored and its limits

- 26 videos, three or four per channel, chosen for maths or physics close to ours (Gödel, Riemann, Mandelbrot, Collatz, infinity, relativity, Dirac). They are well-known pieces, so the good set is a set of hits.
- 15 of ours: 11 decks and 4 rendered videos. The list is in `measure.js`. Not included: `NARRATION-MATH.md`, `NARRATION-SCIENCE.md`, `NARRATION-POST.md`, `NARRATION-HOW-IT-FITS.md`, `NARRATION-GODEL-MISREAD.md`, the post video. Room is left for the user's further bad examples: group `bad` in `data.json`.
- One scorer (Claude), one pass, no second rater. YouTube videos were scored from transcript, chapter list, storyboard thumbnails and prior knowledge of the videos; nothing was played. Treat a one-point difference as noise and a two-point difference as real.
- Sentence measures need punctuation. Nine YouTube transcripts have none and carry word-level measures only.
- Picture change is coarse: one thumbnail every 10 s, compared at 16×9 pixels. It sees cuts and scene changes, not small motions. It was not measured for our slide decks, which have no rendered picture track.
- Four of our decks have no local audio clips; their length is estimated from the median pace of the others and their words-per-minute is left empty.
- Nothing was downloaded except captions, metadata and storyboard thumbnails. Installs are logged in `tooling/INSTALLS.md`.

## 3. What each channel does

| Channel | Overall | wpm | What carries it | The technique to steal |
|---|---|---|---|---|
| Veritasium | 4.35 | 158 | Story with stakes; people who wanted something | Open on the consequence ("there are true things we can never prove"), give one concrete case within 25 s, then go back in time to the person who first hit the problem. Each idea enters because someone needed it. |
| Vsauce | 4.06 | 136 | Questions and the wrong answer first | The first sentence after the greeting is a question to the viewer. A known trick is debunked before the real paradox, so the viewer has already been wrong once. Slow for this set, and it works because a person is on screen reacting. |
| 3Blue1Brown | 4.00 | 180 | One invented picture carried for 20 minutes | Says who the video is for. Builds the single tool needed, then uses it. The formula comes last (Fourier: at 16:06 of 20). Sentences average 25 words and are easy, because each describes what is moving. |
| Numberphile | 3.88 | 178 | A person explaining to a person | The interviewer is the viewer's stand-in: he guesses wrong, and the guess is corrected. No animation in two of three. Highest contraction rate (4.3) and second person (1.5–3.5). |
| MinutePhysics | 3.53 | 200 | Speed with the drawing locked to the words | The question is the first sentence, the obvious answer is rejected by the third. 200 words a minute is comfortable because the drawing appears stroke by stroke with the sentence. |
| ScienceClic | 3.35 | 130 | Continuous purpose-built animation | **The nearest to our scripts**: no "you", almost no contractions, slow, scripted. It works because the picture never stops and is the argument itself. It also scores lowest of the eight on hook and human presence. If we keep our voice, this is the only model available, and it demands far more animation than we make. |
| PBS Space Time | 3.29 | 161 | Second-person provocation, then density | Strong 20-second openings addressed to "you". Then it assumes earlier episodes and loses newcomers: among the lowest audience scores. |
| Richard Behiel | 3.23 | 192 | Voice | The picture changes least (22% of steps) and the videos run one to three hours. What holds people is a person who is plainly enjoying it: 3.2 contractions and 2.5 spoken-thought markers per 100 words, a high "because/so" rate, jokes, warnings, permission to be confused. Proof that pictures are not the only route. |

Techniques with timestamps for each video are in the artifact (click a dot) and in `deck/video-quality/scores.js`.

## 4. Why you learn fast from them

1. **They open a gap you can feel, within 20 seconds.** A question, a dare, a claim that sounds false. Then they make you believe you can close it: Collatz has you running the rule on 7 at 0:17.
2. **They let you be wrong first.** The chocolate trick, "it blows up", "gravity is a force", "the sun isn't up". You commit to the natural answer, it breaks, and the real idea arrives as the repair. This is Muller's result, and it is the largest single gap between them and us (median 3 against 0).
3. **One picture, built once, used throughout.** The winding machine, the lighthouse lake, the cat diagrams, the spacetime globe, the moving grid. New ideas are changes to a picture you already own, so each costs little.
4. **Word and picture arrive together.** That is why 180–200 words a minute is comfortable: the speech is redundant with what moves. Our 112–150 words a minute over a still frame is harder to follow, not easier, because the eye has nothing to do and the ear gets no help.
5. **Every sentence leans on the last.** "But", "so", "because", "and that means". Their scripts are chains; ours are rows of separate true statements. A chain can be followed; a row has to be memorised.
6. **A person is talking to you.** "You", "I", "we", contractions, "I think", "kind of". These are the social cues that make a listener work at understanding (personalization and voice principles).
7. **One question per video, and everything else is cut.** No status of the project, no ownership table, no caveat that does not change the meaning.
8. **The end pays back the opening.** The Game of Life returns after 30 minutes. The last line is something you could repeat to a friend.

## 5. Our decks, one by one

Scores are overall means of the 17 criteria. Slide numbers in brackets. All quotes are from our own narration files.

**Boyd's guess: the progress — 1.53** (`NARRATION-BOYD.md`, 26 slides, 14.8 min)
- Hook is a metaphor, not a puzzle: "This is a story about a wall." (1) The viewer has nothing to try.
- Private vocabulary replaces the field's words: wall 16, point 43, size 21, growth 9, tick 7; polynomial 0, degree 0, Mahler 0, Lehmer 0, "number theory" 0. A viewer cannot look anything up or connect it to anything they know.
- It is about one number and never says it: "Boyd's guess is one number." (6) "Its growth is exactly the number on screen." (17) The house rule "no numbers spoken" removes every worked example.
- No stakes. Dimitrov's 2019 proof of a 1965 conjecture is one sentence (13). Nothing says what the bound is for.
- Insider references: "Tonight, several sessions of this project attacked it." (1) "one session proved Theorem F" (20) "This morning, another session put a number on it." (20)
- Maxim endings: "Nothing is wasted." (18) "A new ingredient is needed." (21) "That is the blind spot." (22) "If the wall is there, it is decided in that corner." (26) "Near becomes far, and far becomes near." (8)
- Metronome: 21 of 26 slides have exactly four cue beats; 161 sentences, mean 5.4 s each, each followed by the same 0.8 s silence (15% of the run is identical pauses).
- From slide 13 it is a status report: "Here are the walls people have proved" (13), a labels table (25), "What would finish it" (26).
- Two audiences: slide 2 explains that solutions are points in a plane; slide 16 cites Carathéodory and Toeplitz; slide 20 Bilu's equidistribution.
- Caveats inside the line of thought: "We have not read Rhin and Wu's own paper, so we do not yet call it new." (17)
- Slides: clean diagrams and bar charts on a dark ground, mostly still, with a status table at the end. Nothing is wrong with any one of them; none is a thing you want to watch.

**Dubinin's hedgehog bound, remade — 2.12** (33 slides, 17.2 min). Same opening shape as Boyd: "This is a story about spikes. Straight spikes, all leaving one point." (1) First question at 2 min 39 s. 0.1 "you" per 100 words, 9.6-word sentences at 112 words a minute for 17 minutes. Kept from it: the Leyden jar and the charged strip are real physical grounding. The remake fixed the text walls and created the metronome.

**The doubled constant — 1.06.** "This deck is about a row of our results board" (1). Three definitions in a row on slide 2. Etymology of an obvious word ("integer comes from Latin, meaning whole, untouched"). First question after about five minutes. Ends "nothing changes" (21).

**Results — 1.35.** Gives the answer in the fifth sentence ("The short answer is no"), then a scoreboard of labels (2). Six maxims in a row on slide 23. 0.09 questions a minute.

**Theorem J — 1.53.** "This deck explains Theorem J, an inequality found in this project." (1) No question anywhere. Ends on an inventory: "Ours: … Not ours: … Checked: … Beaten: …" (15)

**Plan — 1.59.** Answer and warning in the first 20 s. First question at 8 min 9 s.

**Gödel path — 1.59.** "This deck follows the path of the project, step by step." (1) The real story is there (a wrong idea, a refutation, a turn into number theory) and is told as a log.

**Many-valued — 1.88.** Starts well ("The story starts in ancient Greece"), spends two sentences on the paradox, ends on "To close, what is ours." (9)

**Mandelbrot and the liar — 2.06.** Has our one real surprise (the liar sentence becomes z² + c) and states it in the third sentence, together with the credit and the caveats. "It started with a wrong idea" (2) is the true opening and is used as background.

**Revision theory — 2.12.** Slide 1 summarises the deck before the puzzle. Slide 2 has the best line in any of our decks, "Take a moment. Which value would you give it?", and then moves on without using the answer.

**Gödel's boundary — 2.35 (our best).** Built on an objection that sounds right and is tested; ends by asking the viewer which assumption they reject (19). It is misconception-first by accident. Still framed as "This deck follows a conversation".

**Lehmer video v2 — 2.24; v1 — 1.94.** A question at 16 s and "Nobody knows the answer". But the object is "a rule built only from whole numbers" that "wobbles": nothing to picture. Picture changes in 16% (v2) and 11% (v1) of steps.

**Chalk video — 1.76.** Copies Numberphile's surface (contractions, brown paper) without the person: no "I", nobody to be wrong. 30% of sentences are five words or fewer. Picture changes in 3% of steps. It does say numbers aloud and works three examples in the first minute; keep that.

**Spacetime video — 1.71.** A good first picture (roots of all small polynomials crowding the circle, with holes), then at 40 s "Start with an algebraic integer, alpha".

### The patterns behind "AI-slop", concretely

These are the patterns to search for in a draft. Counts are for the Boyd narration unless stated.

| Pattern | Example from our decks | How to detect |
|---|---|---|
| Announcer opening | "This is a story about a wall." "This deck is about a row of our results board." | First sentence contains "this is a story", "this deck", "here is" |
| Sustained private metaphor | wall, ticks, house, hug the circle, stand outside | A coined noun used more than 5 times while the standard term is used 0 times |
| Maxim at the end of a beat | "Nothing is wasted." "That is the blind spot." | Last sentence of a slide has ≤ 6 words and no number or name |
| Mirror sentence | "Near becomes far, and far becomes near." | "X becomes Y, and Y becomes X" |
| Colon-then-reveal | "Smyth proved: the outside points…" "They guessed: there is a wall." | 9 in 162 sentences; channels 0–1 per 100 |
| Fixed beat count | four cues per slide on 21 of 26 slides | Variance of cues per slide near zero |
| Uniform sentence length | mean 10.3 words, SD ÷ mean 0.42 | SD ÷ mean below 0.5 |
| No listener | 0 "you" in 1,900 words | "you" per 100 words below 0.5 |
| No speaker | 0 contractions; "I" never | contractions per 100 words below 1 |
| Unlinked sentences | 9% open with And/But/So/Now | below 20% |
| Pointing at the screen instead of saying it | "the number on screen", "the constant on the slide" | "on screen", "on the slide" |
| Process words | tonight, session, this project, row of our board, labels | any of these in the narration |
| Etymology of an obvious word | integer, paradox, reciprocal | origin given for a word a 14-year-old knows |
| Inventory ending | "Ours: … Not ours: … Checked: …" | last slide is a list of labels |

## 6. What our decks must change, ranked

Ranked by size of the gap and strength of the evidence. Targets are the channel medians or better.

1. **Choose one viewer and give them a reason to care in 20 seconds.** Hook 2 → 4, stakes 1 → 3. The opening is a concrete thing the viewer can try or a claim that sounds wrong, never the deck's subject or the project's status.
2. **Start from the natural wrong idea.** Misconception 0 → 3 or more. Before each main result, state what a sensible person would guess, let it stand for a moment, and break it with a case.
3. **Write speech.** "You" from 0.09 to at least 1 per 100 words; first person from 0.5 to 2; contractions from 0 to 1.5; And/But/So openers from 9% to 25%. Draft by explaining it aloud to one person, then tidy, not the reverse.
4. **Use the field's real names and connect outward.** Connections 2 → 4. Ground a term in a picture, then say its real name once and keep using it. Each video names at least two places the idea lives outside itself.
5. **Say the numbers and work one case by hand.** Examples 2 → 4. Drop the rule "no numbers spoken". One number said aloud beats ten on screen.
6. **Make the picture move with the sentence.** Picture change from 10% of ten-second steps to at least 50%; words on screen from 72 to 25 or fewer. One invented picture per video, carried from start to end. If a sentence has nothing to show, cut the sentence.
7. **Fix the cadence.** 150–180 words a minute; sentence mean 14–18 words with SD ÷ mean above 0.55; pauses that differ (short after a link, long after a question or a reveal); no fixed number of beats per slide.
8. **Chain the beats with "but" and "so".** Turns from 0.43 to 1 per 100 words. If two neighbouring slides can be swapped without anyone noticing, one of them is a list item.
9. **End on the payoff.** Payoff 2 → 4. The last minute answers the opening and gives one line worth repeating. Proof-status labels and "no human has checked this" go on screen as a standing label and are spoken once, near the end.
10. **Put a person in it.** Human presence 0 → 3. A narrator who says "I" and "we", who was surprised, who got something wrong. If the user is willing, their own recorded voice would be the largest single change; if not, a first-person script at natural speed.
11. **One video, one question.** Coherence 3 → 4. Progress reports are a different product for a different reader (the board, `RESULTS.md`). Do not narrate them.

Check before any deck ships: run `node deck/video-quality/measure.js` on the narration and compare against the targets in items 3, 7 and 8.

## 7. Remake recipe for the Boyd deck

Not done here. This is the plan to follow when the user says go.

**Viewer.** Someone who liked Veritasium's Collatz video: school algebra, has heard of complex numbers, no number theory. Not a specialist, not the project.

**The one question.** How close can the solutions of a whole-number equation get to the unit circle without landing on it?

**Length and pace.** 8–10 minutes, about 1,400 words, 150–165 words a minute, Kokoro at normal speed with pauses set by punctuation and by beat (0.25 s after a link, 0.5 s after a sentence, 1.2 s after a question or reveal).

**The one picture.** The plane with the unit circle, and the roots of an equation as dots that move when a coefficient knob is turned. Every scene is this picture doing something. The viewer's own attempt to push the dots onto the circle is the engine.

**Scenes.**

| # | Time | Beat | Device |
|---|---|---|---|
| 1 | 0:00–0:25 | Cold open. Type any equation with whole-number coefficients; its solutions appear as dots. "Try to get every dot as close to this circle as you can, without putting them all on it. You'll find you can't get closer than a certain distance. Nobody can prove why." | Hook as a game; question in the first 15 s; the number 1.5247 is said aloud by 0:40 |
| 2 | 0:25–1:30 | Do it by hand with x³ + x² − 1: three dots, two outside at 1.151. Say the numbers. Name the things: polynomial, root, degree. | Worked example before any definition |
| 3 | 1:30–2:30 | The wrong idea, said plainly: "Surely with a bigger equation you can squeeze closer and closer?" Show x^n − 2: the dots do creep in. The guess looks right. | Misconception first; viewer commits |
| 4 | 2:30–3:30 | But multiply the distance by itself once per root, and x^n − 2 gives exactly 2, every time. The fair measure does not shrink. | The turn; the measure appears because the problem needs it |
| 5 | 3:30–4:45 | 1857: Kronecker. All dots on or inside the circle forces them exactly onto it. So there is "on", there is "clearly outside", and the question is the forbidden strip between. 1965: Schinzel and Zassenhaus guess the strip is real. It took 54 years: Dimitrov, 2019. | History as stakes; one person per beat |
| 6 | 4:45–5:45 | Why anyone cares. Lehmer in 1933 was hunting large primes and met the same question; his degree-10 polynomial is still the record after ninety years. The same number is a knot invariant and the growth rate of a reflection group, and measures how fast a map of the torus mixes. The plastic number in van der Laan's buildings. | Connections; real names (Mahler measure, Lehmer's problem, Pisot number) |
| 7 | 5:45–6:45 | Boyd, 1980s: runs the game by computer, and the winner keeps being the same small equation. His guess: 1.5247 is the floor for every equation that is not a palindrome. | The conjecture arrives as an observation the viewer has already made in scene 1 |
| 8 | 6:45–8:15 | What is known, as one map (degree across, number of inside roots up), filling in colour as each result is said: computer to degree 40; Smyth's argument for the top; the Pisot case for the bottom; Theorem F far to the right; the white wedge that is left. One sentence each. | One picture, not six slides; "but" between regions |
| 9 | 8:15–9:00 | The surprise we found: at degrees 31 and 37 the winner is x^n − 2, the equation from scene 3. Then the honest line, once: this is AI work, checked by AI, no mathematician has read it. | Callback; honesty placed where it changes the meaning |
| 10 | 9:00–9:30 | Back to the game. "So if you find an equation whose dots sit closer than 1.5247, you've beaten a forty-year-old guess. Nobody has. Nobody knows why." | Payoff answers the opening |

**Cut entirely.** Slides 16 (search method), 21 (He Qijun's method), 22 (Smyth rebuilt), 24 (mirrored side), 25 (labels table) and the word "session". They belong in `RESULTS.md` and the board. If wanted, a second, separate video for specialists.

**Script rules for the draft.**
- Second person and first person plural throughout. Contractions.
- Numbers are spoken: 1.3247, 1.151, 1.5247, 1965, 2019, degree 40.
- Standard names after grounding: polynomial, root, degree, unit circle, Mahler measure, reciprocal (explained as "reads the same backwards"), Pisot number. No "wall", "tick", "size", "growth".
- At least five questions; at least eight sentences that open with But or So.
- No sentence of five words or fewer at the end of a scene.
- Etymology: only "reciprocal" and "house", if at all.

**Checks facts need before scripting** (not verified in this session; they come from memory): Kronecker's theorem date; Lehmer's 1933 motive; the knot (the (−2,3,7) pretzel) and Coxeter-group facts about Lehmer's number; the degrees 31 and 37 result as stated in `deck/BOYD-CHECK.md`.

**Acceptance.** `measure.js` on the new narration: you ≥ 1.0, contractions ≥ 1.5, And/But/So ≥ 25%, sentence SD ÷ mean ≥ 0.55, first question ≤ 15 s, questions ≥ 0.5 a minute, 150–165 wpm. Picture change ≥ 50% of ten-second steps on the rendered video. Then the user watches the first 60 seconds before the rest is built.

## 8. A staged workflow, so a deck is no longer a one-shot

Added 2026-12-10 at the user's request: "right now we colab on everything but for presentation its a one-shot … we could have mockups, hooks, wireframes, story points and branches, minimal mockup/wireframe slides then see voiceover analysis".

### 8.1 Why the one-shot fails

Every failure in section 5 was decided before the first slide was drawn: who it is for, the opening, the private vocabulary, the status-report shape. In the current workflow the user first sees those decisions inside a finished 26-slide deck with rendered audio, when changing them means starting again. The cheap decisions are made last and the expensive work is done first. The "under construction" slide shows that work has started; it does not show a decision the user can change.

### 8.2 How the channels work

What could be checked today, and what is from memory, are marked.

- **Writing is the bottleneck, and it is rewritten many times.** Kurzgesagt's own process page: research and expert consultation first, a source sheet, then a script that is rewritten repeatedly, then experts' feedback on the script, and only then storyboard, illustration and animation (checked: kurzgesagt.org/youtube and a 2020 talk outline). The picture work, which is most of the hours, starts after the words are settled.
- **Script, then picture, then script again.** Sanderson describes scripting the narration, writing the animation code, then adjusting the narration after seeing the animation; once the script exists, a 12-minute video takes about a week to illustrate (checked: interview summaries). So even for the most visual channel the script comes first and stays loose.
- **The opening and the title are tested separately from the video.** Muller has described iterating titles and thumbnails, with several candidates per video, because they decide whether anyone watches (checked secondhand: summaries of his 2021 video on this). The promise is a separate piece of work with its own alternatives.
- **Someone who is not the author hears it before it is made** (from memory, not checked today): Numberphile's format has the test listener built in, because the interviewer interrupts when lost; Sanderson and Muller have both spoken of showing drafts to people outside the topic and watching where they get confused.
- **Screenwriting practice** (general knowledge): logline, then beat sheet, then treatment, then script, then storyboard and animatic (still frames cut to a scratch voice track), then production. Each stage costs about ten times the one before, and each exists so the next is not wasted.

The common shape: several cheap alternatives early, one outside listener in the middle, expensive pixels last.

### 8.3 Brainstorm: stages we could have

Each row is a possible review point. "Cost" is rough agent effort. The gate says which rubric criteria can already be judged at that stage; nothing later can repair a failure there.

| # | Stage | What the user sees | Cost | Rubric gate | Could automate |
|---|---|---|---|---|---|
| A | **Viewer and promise** | One card: who is watching (a named kind of person and what they already know), the one question, what they can do or say afterwards, length. Two or three alternative viewers side by side. | minutes | audience, stakes, coherence (one question) | A check that the card names no project term (session, board, row, Lean status) |
| B | **Hooks** | Five to eight competing first-20-seconds, each as two or three spoken sentences plus a one-line description of the opening picture. Different kinds on purpose: a hands-on game, a claim that sounds false, a person in trouble, a question the viewer already has, an object. | minutes | hook, misconception, surprise, time to first question | `measure.js` on each hook: seconds to first question, "you" count; flag announcer openings ("this is a story about", "this deck") |
| C | **Wrong ideas** | A short list: what a sensible viewer believes before each main point, and the case that breaks it. | minutes | misconception, examples | – |
| D | **Story spine with branches** | A map on the board: 6–10 story points as boxes joined by BUT or SO (never AND). Alternative routes drawn as branches: history-first or puzzle-first; which example carries it; which ending. The user picks a route or drags boxes. | under an hour | story, turns, payoff, connections | Flag any join that is AND; flag a spine whose last box does not answer the first |
| E | **The one picture** | Three rough sketches of the central visual that every scene will reuse (e.g. roots as dots that move when a knob turns), each with a sentence on how it changes across the video. | under an hour | visuals, intuition, one idea at a time | – |
| F | **Beat sheet** | A table, one row per beat: what is said in one line, what is on screen, what moves, how long, and which rubric job the beat does (hook, wrong idea, turn, example, connection, payoff). | under an hour | one idea at a time, examples, connections, coherence | Count beats with nothing moving; count beats with no rubric job; estimate length |
| G | **Scratch script** | Full narration as text, with the measured numbers beside it and offending sentences highlighted. | 1–2 hours | all the objective voice criteria: you, I/we, contractions, And/But/So openers, sentence length and variety, questions per minute, turns; the slop patterns of section 5 | Everything: `measure.js` plus the pattern table, shown as a pass/fail strip against the targets in section 6 |
| H | **Wireframe animatic** | Grey boxes and stick diagrams, one per beat, cut to a scratch voice at final speed. Plays start to finish. No design, no colour. | 1–2 hours | cadence heard rather than read; picture-change rate; words on screen; whether voice and picture agree | Picture-change share from the rendered frames; words on screen per frame; pause-length variety |
| I | **First-minute test** | Only the first 60 seconds at full quality. | 1–2 hours | hook, voice, visuals as a real viewer meets them | – |
| J | **Look options** | Two or three style frames of the same key scene in the design system. | an hour | visuals | Design-system check that already exists |
| K | **Full build** | The finished deck or video. | many hours | everything | Existing check files |
| L | **Scored review** | The new item as a dot on the scatterplot beside the channels and our old decks, with its failures list. | minutes | overall; compare with its own stage-G numbers | `measure.js`, `build-data.js`, republish |
| M | **Cold viewer** | Someone who is not the user and not the author watches once and says where they got lost, or an agent with no project context does the same and must restate the point in one sentence. | minutes | audience, clarity | A fresh agent given only the script, asked to restate the question, the answer and one thing that surprised it |

Other ideas that came up and are worth keeping in mind:

- **Branches kept, not thrown away.** The spine map can keep the unpicked routes greyed out, so a later "try the history-first version" costs a rerun from D, not a restart.
- **Two-column script** (voice left, picture right) as the working document from F to H, so nothing is said that has nothing to show.
- **A kill list** at stage A: things this video will not cover, with where they live instead (`RESULTS.md`, the board). This is where "progress report" material goes.
- **A reference pick** at stage A: which of the 26 scored videos this one should feel like. It sets the targets (a ScienceClic-style piece is allowed 0 "you"; a Numberphile-style piece is not).
- **Read-aloud by the user.** If the user reads the scratch script aloud once, every sentence that is hard to say is found in three minutes.
- **Thumbnail and title** as their own small stage, if these are ever posted publicly.

### 8.4 What each stage puts on the board

One Workspace canvas per video, named "Video - <topic>", with a fixed lane per stage so the user always knows where to look. Each stage adds to it; nothing is a new artifact.

| Lane | Contents | How the user steers |
|---|---|---|
| Promise | The viewer card, the alternatives, the kill list, the reference video | Comment on a card, or pick one |
| Hooks | One sticky per hook with its spoken lines and picture note, and its measured seconds-to-question | Star one or two; write "more like this" |
| Spine | Boxes and arrows labelled BUT / SO; branches as side paths | Drag, delete, redraw; comment on a box |
| Picture | Three sketches of the central visual | Pick one |
| Beats | The beat table | Edit a row, strike a row |
| Script | The two-column script with the pass/fail strip and highlighted sentences | Comment on sentences |
| Animatic | The wireframe player | Comments with timestamps |
| Build | Style frames, then the finished piece | As now |
| Score | Link to the scatterplot with the new dot | – |

Rule for every lane: it opens with what was decided at the previous one, in one line, so the user can see their steer was taken.

### 8.5 How the rubric gates the stages

The seventeen subjective criteria and the objective ones are not all judgeable at once. The gate table says when each becomes fixed:

| Fixed at | Criteria |
|---|---|
| Promise (A) | audience, stakes, coherence |
| Hooks and wrong ideas (B, C) | hook, misconception, surprise, time to first question |
| Spine and picture (D, E) | story, turns, history, connections, payoff, intuition, the central visual |
| Beats (F) | one idea at a time, examples, makes-you-think prompts |
| Script (G) | you, I/we, contractions, linked openers, sentence length and variety, questions per minute, reading grade, slop patterns, sentence quality |
| Animatic (H) | speaking rate, pauses, picture-change rate, words on screen, picture matches words |
| Build (K) | polish only |

A stage passes when its criteria meet the targets in section 6 or the user says to go on anyway. The agent states the pass/fail in the lane, in numbers, before asking for review. After stage H nothing in the rubric except polish should still be open; if the animatic is dull, the finished deck will be dull.

### 8.6 What to automate

- `measure.js` already scores any narration file. Add a small wrapper that prints a pass/fail strip against the section 6 targets and lists the sentences that trip each pattern in the section 5 table (announcer opening, maxim ending, colon-reveal, "on screen", process words, coined noun used more than five times with the real term at zero).
- The same script on each hook at stage B and on the scratch script at stage G, with the result written into the lane.
- Picture-change share and words-on-screen from the animatic frames at stage H (the code is in the scratchpad version of the storyboard measurement; move it into `deck/video-quality/`).
- A cold-read step: a fresh agent with no project context gets only the script and must answer three questions (what is the question, what is the answer, what surprised you). If it cannot, stage G fails. This is the cheapest stand-in for a test viewer.
- `build-data.js` then adds the finished piece to the scatterplot.

Not automatable, and not to be faked: whether the hook is interesting to the user. That is what the review points are for.

### 8.7 Recommended workflow

Thirteen stages is too many review points. Merge them into five, with the user steering at each, and the first three together costing less than an hour of agent time:

1. **Pitch board** (stages A, B, C; about 20 minutes). The viewer card with a kill list and a reference video, six hooks, and the list of wrong ideas. User picks the viewer and stars one or two hooks. *Gate: no project words; a question inside 15 seconds; at least one wrong idea to break.*
2. **Spine and picture** (D, E, F; about 40 minutes). The BUT/SO map with at least one alternative route, three sketches of the central picture, then the beat table for the chosen route. User picks route and picture, edits beats. *Gate: no AND joins; the last box answers the first; every beat has something moving and a named job; two outside connections.*
3. **Script and animatic** (G, H, M; one to three hours). Two-column script with the measured strip, a cold read by a fresh agent, then the grey-box animatic with scratch voice. User reads or listens once and comments by sentence or timestamp. *Gate: every objective target in section 6; cold reader restates the point; picture changes in at least half of the ten-second steps.*
4. **First minute at full quality** (I, J; about an hour). The opening 60 seconds built properly in two looks. User picks the look and confirms the voice. *Gate: the user would keep watching.*
5. **Build and score** (K, L). The full piece, then its dot on the scatterplot and its failure list, compared with its stage-3 numbers.

Stage 3 is the one that matters most: it is the first time the thing can be heard from start to finish, it is where every "AI-slop" and cadence number is fixed, and it costs a tenth of the build. If only one review point is added to the current workflow, add that one.

Standing rules across stages: each stage is published to the canvas when it starts (dashed, "under construction") and again when it is ready; the agent never moves to the next stage on its own unless the user has said "run through"; a "run through" still stops at stage 3. Small pieces (a two-minute clip, a single diagram) may merge stages 1 and 2.

For the Boyd remake, section 7 already holds a draft of stages 1 and 2 for one route (viewer, hook, wrong idea, spine, picture, beats). Under this workflow it would go on the board as one option beside at least two others (for example a history-first route opening on Lehmer in 1933, and a short four-minute "one surprise" route built on the degree-31 result) before any script is written.

## 9. Files

- `deck/video-quality/index.html` — the scatterplot page (published as the artifact above)
- `deck/video-quality/data.json` — everything the page shows; add items here (group `bad` is reserved for the user's further examples) or paste them in the page's "Add items" box
- `deck/video-quality/rubric.json` — criteria, anchors, sources per criterion, preset views
- `deck/video-quality/measure.js` — objective measures; `node measure.js <folder of yt-dlp captions>` writes `measured.json`
- `deck/video-quality/scores.js` — subjective scores, techniques, failures
- `deck/video-quality/scene-change.json` — picture-change measurements
- `deck/video-quality/sources.json` — reference list
- `deck/video-quality/build-data.js` — merges the above into `data.json`
- `deck/video-quality/serve.js` — local preview on port 8802
