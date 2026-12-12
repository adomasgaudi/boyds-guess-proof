# Index - Add Images: check (9 Dec 2026, 19:16 Vilnius)

Checked by screenshot in the Browser pane at http://localhost:8796/godel-monodromy/INDEX.html, plus a script count: 64 rows, 64 previews, 9 images, all 9 load (0 broken), 44 text previews, 11 marked "signed-in artifact".

Rule: a row passes when it shows a real preview from its own source, or when it has no source on this PC and says so. Rebuild with `node godel-monodromy/index-thumbs.js` (server on :8796 must be running).

| Row | Kind | Preview | Result |
|---|---|---|---|
| HANDOFF.md | doc | first lines of the file | PASS |
| ../orchestrator-handoff.md | doc | first lines of the file | PASS |
| AGENT-ONBOARDING.md | doc | first lines of the file | PASS |
| STRATEGY.md | doc | first lines of the file | PASS |
| FINDINGS.md | doc | first lines of the file | PASS |
| board/FINDINGS-AUDIT.md | doc | first lines of the file | PASS |
| https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b | artifact | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/HJY3aasrzpCQrhEUN7kipC | artifact | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/S9PPHzfPCEFV3yp6W3Hihw | artifact | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9 | artifact | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/W3xF4fvE4hH6kqBHd8H7To | slides | capture, local build of this deck | PASS |
| https://claude.ai/artifact/D4UxnxY7x1yDgGrAFaCbWj | slides | none: artifact needs sign-in, no local copy | PASS (no source: says so) |
| https://claude.ai/artifact/KU3usBXSjNapeAcQc1BbRr | slides | capture, local build of this deck | PASS |
| post/post-draft-5-video.mp4 | video | still frame at 20% | PASS |
| video/chalk/chalk-dimitrov.mp4 | video | still frame at 20% | PASS |
| video/spacetime/spacetime-hedgehog.mp4 | video | still frame at 20% | PASS |
| post/orchestration/orchestration-post.mp4 | video | still frame at 20% | PASS |
| PROPOSAL.md | doc | first lines of the file | PASS |
| PLAN.md | doc | first lines of the file | PASS |
| WRITEUP.md | doc | first lines of the file | PASS |
| math/CORE.md | doc | first lines of the file | PASS |
| math/LAWVERE.md | doc | first lines of the file | PASS |
| explore/MANDELBROT-LIAR.md | doc | first lines of the file | PASS |
| explore/DIMITROV-CONSTANT.md | doc | first lines of the file | PASS |
| explore/TWO-LENGTH-PROOF.md | doc | first lines of the file | PASS |
| explore/SN-ATTEMPT.md | doc | first lines of the file | PASS |
| explore/REFEREE-SN.md | doc | first lines of the file | PASS |
| explore/STRESS-SN.md | doc | first lines of the file | PASS |
| explore/PROVABLE-GAIN.md | doc | first lines of the file | PASS |
| explore/THEOREM-J-USES.md | doc | first lines of the file | PASS |
| explore/PREPRINTS-CHECK.md | doc | first lines of the file | PASS |
| explore/DUBININ-EXERCISE.md | doc | first lines of the file | PASS |
| explore/DUBININ-EXERCISE-FABLE.md | doc | first lines of the file | PASS |
| explore/PRIOR-ART-STRETCH.md | doc | first lines of the file | PASS |
| explore/NEXT-TARGET.md | doc | first lines of the file | PASS |
| explore/ | folder | first file names | PASS |
| lean/README.md | doc | first lines of the file | PASS |
| lean/ASSEMBLY.md | doc | first lines of the file | PASS |
| lean/HE-LEG.md | doc | first lines of the file | PASS |
| lean/THEOREM-J-LEG.md | doc | first lines of the file | PASS |
| lean/FREEZE-DOUBLED.md | doc | first lines of the file | PASS |
| lean/GodelMonodromy/ProductLiar.lean | lean | first lines of the file | PASS |
| lean/RUNLOG.md | doc | first lines of the file | PASS |
| paper/main.tex | tex | first lines of the file | PASS |
| paper/paper.html | page | page capture | PASS |
| post/ORIGIN.md | doc | first lines of the file | PASS |
| post/POST-DRAFT-5.md | doc | first lines of the file | PASS |
| post/orchestration/POST.md | doc | first lines of the file | PASS |
| deck/README.md | doc | first lines of the file | PASS |
| deck/ | folder | first file names | PASS |
| deck/many-valued/preview.html | page | page capture | PASS |
| deck/godel-boundary/preview.html | page | page capture | PASS |
| rethink/RETHINK-1.md | doc | first lines of the file | PASS |
| rethink/RETHINK-2.md | doc | first lines of the file | PASS |
| audit/ADVICE-AUDIT-1.md | doc | first lines of the file | PASS |
| cost/SUBSCRIPTION.md | doc | first lines of the file | PASS |
| tooling/INSTALLS.md | doc | first lines of the file | PASS |
| board/ | folder | first file names | PASS |

Not done: the 11 claude.ai artifacts need the user's sign-in, which neither headless Chrome nor the Browser pane has, so they show a dashed "signed-in artifact" box instead of an image. Phone width hides previews (under 640 px).
