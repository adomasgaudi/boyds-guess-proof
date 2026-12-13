Status: coordinator handoff, 12 Dec 2026 20:00 (session "Boyd: Theorem F for 3, 4, 5 roots inside"). AI-only, unrefereed throughout.

# 1. Proved state (only "Arb-proved only ... PROOF OK" lines in region.log after the bug marker count)

| Row | Proved | Open |
|---|---|---|
| all k | every d <= 31 (exact search, search/SEARCH-LOG.md) | 32, 33 running; 34 queued (detached drive6.sh / drive6n.sh) |
| k = 3 | every d (search <= 31; certificates d >= 31: 31-34 adaptive cells, 35-40 per degree, 41+ stages) | none |
| k = 4 | d <= 31 and d >= 44 (46-48 standard certificates; 44-45 use the unrefereed confinement lemma fc_NOTE.md) | 32-43 |
| k = 5 | d <= 31 and d >= 75 | 32-74; 74 and 73 pass probes (unverified certificates) |

Write-up still a draft with placeholders: boyd-cowork/explore/BOYD-F345.md. Per-stage final lines: f345_code/FINAL-CHECKS.md (in the slim repo) and region.log.

# 2. Running agents (background, this session)

- Fork 3 (k = 5 downward): verifying d = 74 (79 certs), probing 72..66 (f3_down.sh), queue f3_vq.sh.
- Confinement agent (k = 4): d = 41 probe running since 19:01; then 42-43.
- Search fork: d = 32, 33, then 34 (detached drivers survive app restarts).
- Unified checker: re-running k = 5 (91-100, 78-80 left); all k = 2, 3 (35+), 4 (49+) lines already reproduced; 132/132 sampled certificates re-proved.
- Five k = 4 idea agents (brief handoff/K4-BRIEF.md): OPUC, PICK, EQUI, KEYS, GAS -> f345_code/K4-*.md, cap 2.5 h from 20:05.
- Board agents (History by time; Mockup 2 timeline): updating to 20:00.

Finished: forks 1, 2, 4, 5, 6, 7, 8, 9, 10; insight A, B; Lean L1, L2, A, B; literature survey (BOYD-LIT-SURVEY.md); Lean map; repo cleanup.

# 3. Pending items for the next coordinator

1. GitHub (adomasgaudi/boyds-guess-proof, slim copy C:\Users\fresh prince\Desktop\coding\boyds-guess-proof-slim, last commit 0d05c24): README needs k = 5 -> d >= 75 and "only 44-45 rely on confinement"; add k = 5 75-77 certificates and later results; same comment-stripping rule (comments to archive godel-monodromy-archive/code-comments/). Live tree's origin still points at the old history: consider disabling its pushurl.
2. Scrubber board: k = 2 row 28-31 should be "partly in Lean" (search) to match the effort chart.
3. Lean map: house_ge_doubled dropped from stars (no proof outside the frozen statement); confirm.
4. BOYD-F345.md: fill placeholders (@@...) with final rows, then a referee pass.
5. Code-hash cache keys: unified checker uses them; old pipe.py caches do not (see f8_REFEREE-SCHUR.md, LEAN-LESSONS-L2.md).
6. Boards on artifact 5f8d92f4-1d59-426d-996d-a089dd252a25 (Workspace v2): scrubber, Derivation, Agent-hours, Surprise x proof, effort chart (Mockup F), Proof length, History by time, Mockup 2. The page autosaves: always edit the live version (edit_version), retry on conflict.

# 4. Key files

PLAYBOOK.md (rules), INSIGHT-A/B.md, f10_JOINT.md, fp_IDEAS.md, f9_TILT.md, f7_KSEARCH.md (k-restricted search: dead end), fc_NOTE.md, f8_REFEREE-SCHUR.md, LEAN-LESSONS-L1/L2.md, LEAN-A.md, LEAN-B.md, unified/README.md, BOYD-LIT-SURVEY.md, handoff/*.md.

# 5. Honest obstruction

For k = 4 at 32-43 and k = 5 at 32-~65 neither the search (cost grows about 1.6x per degree) nor the certificates (loss about 0.12 of the 0.131 margin, worst case = clustered roots) reach; closing them needs a new input (equidistribution at scale 1/k or the pull-back principle). The five idea agents are testing candidates.
