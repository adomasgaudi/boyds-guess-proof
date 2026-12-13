Status: STOPPED 13 Dec (owner's order). d = 28..32 PROVED. d = 33 partial (w0..w2 at 0.78e9 nodes in all, w3..w5 not started; checkpoints consistent). d = 34 not started. Handoff: ../handoff/agents/HANDOFF-search.md

# Rigorous search d = 28..36 (AI-only). Code: copies of rigor_code/rigor_search.js, run_chunk.sh, rigor_certify.py.

Statement per row marked PROVED (same as BOYD-SEARCH-RIGOR.md sec. 1): every monic P in Z[x] of degree d with all roots in |z| <= theta^(3/(2d)) is a product of cyclotomic polynomials or (3 | d) a family member +-Q(+-x^(d/3)); hence every non-cyclotomic algebraic integer of degree d has house^d >= theta^(3/2). Pruning exact (BigInt); classification exact + Arb balls.

| d | nodes | CPU s | survivors | in disc | other factors | others certified outside | in-disc = generated cyclotomic/family set | flags | verdict |
|---|---|---|---|---|---|---|---|---|---|
| 28 | 816951691 | 6436 | 219283 | 219281 | 2 | True | True | fallback 0, negQ 0 | PROVED |
| 29 | 1330616071 | 10552 | 282273 | 282265 | 2 | True | True | fallback 0, negQ 0 | PROVED |
| 30 | 2154928969 | 13557 | 395010 | 395010 | 0 | True | True | fallback 0, negQ 0 | PROVED |
| 31 | 3471022927 | 20103 | 505364 | 505362 | 2 | True | True | fallback 0, negQ 0 | PROVED |

## d = 32: stopped (not proved)

Stopped about 21:15 on 12 Dec by the owner's instruction. W = 6 split (run_chunk6.sh). Checkpoints (all consistent: output lines = leafPass):

| worker | nodes | wall s | done |
|---|---|---|---|
| w0 | 831,141,046 | 5,771 | yes |
| w1 | 1,004,418,592 | 7,204 | yes |
| w2 | 856,137,274 | 6,090 | yes |
| w3 | 910,303,232 | 10,122 | no |
| w4 | 855,408,640 | 9,777 | no |
| w5 | 725,426,176 | 8,636 | no |

Total about 5.18 billion nodes; extrapolated total for d = 32 is about 5.5 to 6 billion, so roughly 90% done.
Resume: in f345_code/search, `bash drive6.sh` (it waits for runs/boyd-31.cert.done, which exists, then finishes 32 and runs 33), then `bash drive6n.sh 34`. If the machine is loaded, also run prio_watch.ps1 (the user approved AboveNormal for these workers). Note: "CPU s" columns above for d = 28..31 are wall-clock seconds per worker (secTotal), which equal CPU seconds only on an unloaded machine.
| 32 | 5562043708 | 49854 | 699728 | 699720 | 2 | True | True | fallback 0, negQ 0 | PROVED |
