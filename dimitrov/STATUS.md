# Dimitrov target: already solved (checked 2026-12-08)

**Verdict: not a "first". Drop it as a headline target.**

- The lean-eval problem `dimitrov` (Schinzel–Zassenhaus, Dimitrov 2019) has an accepted solution in the public results store.
- Source read: `https://raw.githubusercontent.com/leanprover/lean-eval-submissions/refs/heads/main/results/bogatyy.json`
  - `"problem_id": "dimitrov"`, `"accepted_at": "2026-09-19T16:21:15Z"`, credited to Ivan Bogatyy, harness Codex, model GPT-6.
  - Its notes say it is an "attributed adaptation of mlgraham/lean-eval-dimitrov-submission", "not an independent new proof", with 87 proof modules that passed the official comparator.
- So a Lean proof by mlgraham existed before 2026-09-19. Neither repository was read (one is private); these are the record's own claims.
- The scout (`explore/TARGETS-1.md`) had marked the solved status as unconfirmed, because the leaderboard page loads its data by script.

**Lesson for every other target:** solved status lives in `leanprover/lean-eval-submissions`, under `results/<github-login>.json` (about 90 files, no aggregate file). Check there before committing to any lean-eval or AnnalsChallenge problem.

Not checked: whether Dobrowolski's bound or Smyth's bound has a Lean proof (they may be inside that Dimitrov development).
