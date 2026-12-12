Status: d = 28 PROVED (exact search + exact/Arb classification); d = 29 RUNNING (11:55). Scope: 28..33.

# Rigorous search d = 28..36 (AI-only). Code: copies of rigor_code/rigor_search.js, run_chunk.sh, rigor_certify.py.

Statement per row marked PROVED (same as BOYD-SEARCH-RIGOR.md sec. 1): every monic P in Z[x] of degree d with all roots in |z| <= theta^(3/(2d)) is a product of cyclotomic polynomials or (3 | d) a family member +-Q(+-x^(d/3)); hence every non-cyclotomic algebraic integer of degree d has house^d >= theta^(3/2). Pruning exact (BigInt); classification exact + Arb balls.

| d | nodes | CPU s | survivors | in disc | other factors | others certified outside | in-disc = generated cyclotomic/family set | flags | verdict |
|---|---|---|---|---|---|---|---|---|---|
| 28 | 816951691 | 6436 | 219283 | 219281 | 2 | True | True | fallback 0, negQ 0 | PROVED |
