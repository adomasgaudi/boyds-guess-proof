# Generated size of the 29-row native proof

[measure_old.py](measure_old.py) follows the imports of `BelowCertificates29Native` and counts every emitted Lean file in the closure: `Below-certificates-29/generated`, `Below-certificates/generated` and the emitted factor modules in `Below-certificates/factors`. It finds 291 files with 18,330,961 characters (18,529,953 bytes) and 150,238 lines. The quoted 19,798,745 characters in 295 files is a slightly wider count. The hand-written closure in these folders is 26 files with 186,806 characters.

## By kind

| Kind | Files | Characters | Share | Numeric literals | Whitespace | Other (names, tactics, syntax) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Factors and exclusions | 53 | 7,418,701 | 40.5% | 6,284,191 | 287,624 | 846,886 |
| Circle packs (arithmetic and cap proofs) | 86 | 6,944,105 | 37.9% | 5,132,542 | 506,533 | 1,305,030 |
| Scalar and head | 29 | 3,318,007 | 18.1% | 382,675 | 533,188 | 2,402,144 |
| Inward | 29 | 487,951 | 2.7% | 14,387 | 8,715 | 464,849 |
| Row data (rows, auxiliaries, primitivity) | 3 | 58,556 | 0.3% | 24,054 | 10,504 | 23,998 |
| Row circle bundles | 29 | 37,966 | 0.2% | 477 | 6,288 | 31,201 |
| Row 14 pilot cap wrappers | 2 | 24,812 | 0.1% | 2,834 | 3,514 | 18,464 |
| Coverage, row and final assembly | 31 | 21,742 | 0.1% | 215 | 3,510 | 18,017 |
| Harmonic identities | 29 | 19,121 | 0.1% | 629 | 3,127 | 15,365 |
| Total | 291 | 18,330,961 | 100% | 11,842,004 | 1,363,003 | 5,125,954 |

Import lines total 25,781 characters.

## Inside the three large kinds

Circle packs (6.94 M):

| Part | Characters | Share | Recomputable from |
| --- | ---: | ---: | --- |
| `tWeights` Taylor coefficients | 4,251,348 | 61.2% | row weights and radius (`Taylor.weightData`) |
| `tCells` cell endpoints | 1,172,686 | 16.9% | all 15,394 cells are aligned dyadic cells of depth ≤ 11 |
| `tOriginalWeights` (row weights, copied per cap) | 465,592 | 6.7% | `row29_NNWeights` |
| Per-cap theorems, tactics and audits | 637,463 | 9.2% | one row-level theorem |
| `tHarm` and `tOriginalHarm` | 228,206 | 3.3% | `Taylor.harmonicData` and `row29_NNHarmonics` |
| Radius boxes, balls and their `exp` proofs | 165,564 | 2.4% | verified rational `exp` enclosure |
| Headers | 23,246 | 0.3% | |

Factors (7.42 M): the Schur–Cohn `steps` literals are 6,217,083 characters (92% of the per-row files). They are recomputable from the auxiliary polynomial and the radius `a/b`. Runs of trailing zeros alone are 407,677 characters. Per-witness `exp` and radius proofs are 226,381. The shared integer-factor and modular irreducibility modules are 672,892.

Scalar (3.32 M): one theorem per tree node and one `decide +kernel` per leaf. Numeric literals are 11.5%. The tree shape is the only information.

## By row

| Row | Circle packs | Cap wrappers | Bundles | Factors | Scalar | Inward | Assembly | Total |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 | 58,770 | 660 | 950 | 10,086 | 50,937 | 11,543 | 434 | 133,380 |
| 02 | 70,899 | 660 | 950 | 20,144 | 202,063 | 18,195 | 434 | 313,345 |
| 03 | 96,038 | 660 | 950 | 46,466 | 112,357 | 12,251 | 434 | 269,156 |
| 04 | 104,005 | 660 | 950 | 60,481 | 125,102 | 24,961 | 434 | 316,593 |
| 05 | 100,399 | 660 | 950 | 75,528 | 116,810 | 19,563 | 434 | 314,344 |
| 06 | 338,439 | 660 | 1,478 | 114,193 | 122,257 | 51,249 | 434 | 628,710 |
| 07 | 313,521 | 660 | 1,412 | 126,007 | 119,355 | 10,744 | 434 | 572,133 |
| 08 | 325,870 | 660 | 1,412 | 274,713 | 95,261 | 4,754 | 434 | 703,104 |
| 09 | 271,863 | 660 | 1,280 | 273,030 | 95,606 | 4,996 | 434 | 647,869 |
| 10 | 300,188 | 660 | 1,346 | 246,198 | 93,317 | 5,135 | 434 | 647,278 |
| 11 | 275,632 | 660 | 1,280 | 245,738 | 98,397 | 7,085 | 434 | 629,226 |
| 12 | 321,138 | 660 | 1,478 | 265,810 | 97,371 | 12,208 | 434 | 699,099 |
| 13 | 239,262 | 660 | 1,280 | 218,064 | 93,624 | 6,235 | 434 | 559,559 |
| 14 | 259,460 | 660 | 1,400 | 286,757 | 93,572 | 11,060 | 434 | 678,155 |
| 15 | 293,927 | 660 | 1,412 | 346,284 | 93,821 | 11,569 | 434 | 748,107 |
| 16 | 275,366 | 660 | 1,346 | 290,006 | 97,100 | 26,647 | 434 | 691,559 |
| 17 | 328,821 | 660 | 1,544 | 407,600 | 104,865 | 42,872 | 434 | 886,796 |
| 18 | 263,726 | 660 | 1,346 | 359,769 | 118,716 | 11,108 | 434 | 755,759 |
| 19 | 253,635 | 660 | 1,346 | 278,581 | 119,234 | 14,893 | 434 | 668,783 |
| 20 | 255,575 | 660 | 1,412 | 284,976 | 103,825 | 29,422 | 434 | 676,304 |
| 21 | 227,924 | 660 | 1,346 | 256,800 | 91,198 | 5,062 | 434 | 583,424 |
| 22 | 274,042 | 660 | 1,412 | 321,526 | 119,724 | 15,022 | 434 | 732,820 |
| 23 | 284,565 | 660 | 1,412 | 247,298 | 276,362 | 68,577 | 434 | 879,308 |
| 24 | 292,052 | 660 | 1,412 | 352,480 | 105,358 | 9,618 | 434 | 762,014 |
| 25 | 274,578 | 660 | 1,544 | 233,153 | 95,573 | 14,263 | 434 | 620,205 |
| 26 | 207,525 | 656 | 1,280 | 289,819 | 152,635 | 15,182 | 434 | 667,531 |
| 27 | 233,569 | 656 | 1,346 | 369,210 | 119,685 | 8,744 | 434 | 733,644 |
| 28 | 202,772 | 656 | 1,346 | 199,193 | 105,962 | 8,442 | 434 | 518,805 |
| 29 | 200,544 | 653 | 1,346 | 245,899 | 97,920 | 6,551 | 434 | 553,347 |
| Shared | 0 | 0 | 0 | 672,892 | 0 | 0 | 9,156 | 740,604 |

## Floor

The frozen [columns-29.json](../Below-certificates-29/columns-29.json) is 191,115 characters as stored and 46,627 when minified. Its 10,153 numbers take 27,359 digit characters. The Lean row table needs this information to state the rows, so about 47,000 characters is the floor for any proof that restates the data in Lean.

## Plan and expected savings

| Item | Owner | Now | Expected |
| --- | --- | ---: | ---: |
| Circles: recompute Taylor data, radius boxes and targets; adaptive dyadic cells; one `native_decide` per row | Compact circles | 7,026,004 | ≈ 20,000 |
| Factors: recompute Schur steps; one exclusion list per row | Compact inward and factors | 6,745,809 | ≈ 30,000 |
| Shared irreducibility certificates | Compact inward and factors | 672,892 | ≤ 150,000 |
| Scalar: tree strings or adaptive bisection, one check per row | Compact inward and factors | 3,318,007 | ≤ 30,000 |
| Inward: adaptive bisection or packed strings | Compact inward and factors | 487,951 | ≤ 30,000 |
| Row data, coverage, assembly | Compact circles | 80,298 | ≈ 90,000 |
| Total | | 18,330,961 | ≈ 200,000–350,000 |

The circle checker reuses the existing soundness theorems, so it adds only an `exp` enclosure lemma, the adaptive partition and one row-level theorem to the hand-written code.
