Status: d = 28, 29, 30, 31 PROVED; d = 32, 33 RUNNING in the detached driver drive6.sh (W = 6, log drive6.log). Scope: 28..33.

# Rigorous search d = 28..36 (AI-only). Code: copies of rigor_code/rigor_search.js, run_chunk.sh, rigor_certify.py.

Statement per row marked PROVED (same as BOYD-SEARCH-RIGOR.md sec. 1): every monic P in Z[x] of degree d with all roots in |z| <= theta^(3/(2d)) is a product of cyclotomic polynomials or (3 | d) a family member +-Q(+-x^(d/3)); hence every non-cyclotomic algebraic integer of degree d has house^d >= theta^(3/2). Pruning exact (BigInt); classification exact + Arb balls.

| d | nodes | CPU s | survivors | in disc | other factors | others certified outside | in-disc = generated cyclotomic/family set | flags | verdict |
|---|---|---|---|---|---|---|---|---|---|
| 28 | 816951691 | 6436 | 219283 | 219281 | 2 | True | True | fallback 0, negQ 0 | PROVED |
| 29 | 1330616071 | 10552 | 282273 | 282265 | 2 | True | True | fallback 0, negQ 0 | PROVED |
| 30 | 2154928969 | 13557 | 395010 | 395010 | 0 | True | True | fallback 0, negQ 0 | PROVED |
| 31 | 3471022927 | 20103 | 505364 | 505362 | 2 | True | True | fallback 0, negQ 0 | PROVED |
