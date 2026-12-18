# Dependencies and proof map

## Installable packages

Install [Git](https://git-scm.com/) and [elan](https://github.com/leanprover/elan). Elan reads [`lean-toolchain`](lean-toolchain) and selects [Lean 4.36.0](https://github.com/leanprover/lean4/releases/tag/v4.36.0), which includes Lake. [`lakefile.toml`](lakefile.toml) requires Mathlib directly. The other eight packages are inherited by the Lake workspace. All nine Git revisions come from [`lake-manifest.json`](lake-manifest.json).

| Package | Relationship | Pinned revision |
| --- | --- | --- |
| mathlib | Direct | [`fc4f59e5`](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) |
| Cli | Inherited | [`50810f72`](https://github.com/leanprover/lean4-cli/tree/50810f72af7618bee62fe9800dc26e806c188703) |
| plausible | Inherited | [`054b228c`](https://github.com/leanprover-community/plausible/tree/054b228ce0ac61d767c6e71ba73a24728f191b72) |
| LeanSearchClient | Inherited | [`4fb58e74`](https://github.com/leanprover-community/LeanSearchClient/tree/4fb58e749ef3fc0395fe274f6cab70c2ea85f1c9) |
| importGraph | Inherited | [`8370c640`](https://github.com/leanprover-community/import-graph/tree/8370c640afcd1cc3fb1cb9bf1560cc66eafee5e0) |
| proofwidgets | Inherited | [`2f0f3520`](https://github.com/leanprover-community/ProofWidgets4/tree/2f0f3520daeac2d9310ff25b7a877a0e5cdaa203) |
| aesop | Inherited | [`66ff77cf`](https://github.com/leanprover-community/aesop/tree/66ff77cf0c4c898799e4b94d14db55f7a02d0c5a) |
| Qq | Inherited | [`ff055a2f`](https://github.com/leanprover-community/quote4/tree/ff055a2fcc835935e0ae607339b455a5f5896b4b) |
| batteries | Inherited | [`b4b25a38`](https://github.com/leanprover-community/batteries/tree/b4b25a3886a16daacaf6615c2eea7170a6e8f458) |

### Setup

```sh
git clone --single-branch --branch lean-angles https://github.com/adomasgaudi/boyds-guess-proof.git boyd-lean-angles
cd boyd-lean-angles
lake exe cache get
lake build
lake env lean Boyd.lean
```

Lake fetches packages into `.lake/packages`. The cache command fetches prebuilt package artifacts. The last command prints the entry theorem’s axiom dependencies. See the [expected output and verification limits](README.md#verify-locally).

## Adapted upstream source

Michael Graham’s [LEAN-EVAL submission](https://lean-lang.org/eval/problems/dimitrov/) formalizes [Dimitrov’s proof of the Schinzel–Zassenhaus conjecture](https://arxiv.org/abs/1912.12545). This checkout builds 14 adapted files as the local Lake library [`Vendor.MlgrahamDimitrov`](Vendor/MlgrahamDimitrov). Each corresponds to the same filename in [`dimitrov/Submission/` at `661e66a9`](https://github.com/mlgraham/lean-eval-dimitrov-submission/tree/661e66a9fb0830eea5084f2b6ca88a10813749df/dimitrov/Submission). The adaptations add attribution headers, rewrite imports and make 12 marked `PORT` replacements for Lean 4.36 and its Mathlib revision. The subset includes the upstream [Apache 2.0 license](Vendor/MlgrahamDimitrov/LICENSE). The public upstream checkout has its own build and toolchain. Boyd uses the copies in this tree.

The reused code supplies [holomorphic inversion](Vendor/MlgrahamDimitrov/HoloInverse.lean) and [roots](Vendor/MlgrahamDimitrov/HoloRoot.lean), [Graeffe congruences](Vendor/MlgrahamDimitrov/ModFourCongruence.lean) and [square-root integrality](Vendor/MlgrahamDimitrov/SqrtIntegrality.lean), and the [Pólya endgame](Vendor/MlgrahamDimitrov/PolyaEndgame.lean) using Hankel determinants. The reciprocal Boyd argument applies these ingredients to its own slit domains and contours.

## Proof map

| What to check | Source |
| --- | --- |
| The exact statement and the passage from one root to the house | [Entry theorem](Boyd.lean#L10), [definitions](Boyd/Statement.lean), [`boydIneq_iff_house`](Boyd/Basic/Roots.lean) and [identification of the plastic constant](Boyd/Basic/Theta.lean) |
| Mathlib inputs | [Polynomial roots and evaluation](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Polynomial/Basic.lean), [cyclotomic roots](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean), [Schwarz estimates](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Schwarz.lean) and [Cauchy integrals](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/CauchyIntegral.lean). The local [Kronecker reduction](Boyd/Rows/Reciprocal/Kronecker.lean#L11) applies Mathlib’s [number-field embeddings result](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean). |
| Classical Smyth bound and its application | Boyd proves [Smyth’s bound](https://doi.org/10.1112/blms/3.2.169) for the nonreciprocal units used here in [`smyth`](Boyd/Rows/Smyth/Row.lean#L18), with the coefficient estimates in [Core](Boyd/Rows/Smyth/Core.lean) and [Inequalities](Boyd/Rows/Smyth/Inequalities.lean). [`row_many_inside`](Boyd/Rows/Smyth/Row.lean#L28) converts the measure bound to the house bound. |
| Large-degree bound | [Schur iteration](Boyd/Schur/Algorithm.lean) and [comparison of Schur parameters](Boyd/Reduction/SchurParams.lean) give the first-index estimate used in [`row_large_degree`](Boyd/LargeDegree/Row.lean). Follow [Scaled](Boyd/LargeDegree/Scaled.lean), [Jet](Boyd/LargeDegree/Jet.lean), [Bounds](Boyd/LargeDegree/Bounds.lean) and [ScaledEnergy](Boyd/ScaledEnergy.lean) for the scaled Schur and root-sum estimates. |
| Reciprocal domain and boundary charts | [Boundary](Boyd/Reciprocal/Boundary.lean#L80) handles even polynomials by degree reduction. [SlitDomain](Boyd/Reciprocal/SlitDomain.lean), the local [Riemann mapping argument](Boyd/Reciprocal/RobinsonMapping.lean#L11) and [map normalization](Boyd/Reciprocal/RobinsonSlit.lean#L13) give the normalized map. [NeedleLanding](Boyd/Reciprocal/NeedleLanding.lean#L106) and [AlternativeCharts](Boyd/Reciprocal/AlternativeCharts.lean#L82) prove the boundary data used by [the reciprocal entry point](Boyd/Reciprocal/Row.lean). |
| Classical Haliste bound and transfer to the cuts | [Capacity](Boyd/Reciprocal/Capacity.lean) defines the monic-polynomial bound used here. [Haliste](Boyd/Reciprocal/Haliste.lean#L132) states the bound from [Haliste’s Theorem 1](https://doi.org/10.1007/BF02386362), and [`Endpoint.haliste`](Boyd/Reciprocal/HalisteQuotient.lean#L121) proves the version used by the project. [MixedTransfer](Boyd/Reciprocal/MixedTransfer.lean#L20) transfers the bound from the chart to the cuts. |
| Pólya–Robinson rationality and Dimitrov’s arithmetic | [ActualCut](Boyd/Reciprocal/ActualCut.lean#L13) combines [integral Graeffe iterates](Boyd/Reciprocal/Robinson.lean#L98), the [contour argument](Boyd/Reciprocal/RobinsonMoments.lean#L12), and [irrationality of the auxiliary square root](Boyd/Rows/Reciprocal/DimitrovIrrational.lean). The contour argument calls [the local Hankel estimates](Boyd/Reciprocal/RobinsonHankel.lean#L46), which use [the vendored Pólya endgame](Vendor/MlgrahamDimitrov/PolyaEndgame.lean#L43). See [Pritsker’s related reciprocal argument](https://arxiv.org/abs/2101.06710) for mathematical context. |
| Closing the reciprocal bound | [NeedleBounds](Boyd/Reciprocal/NeedleBounds.lean) and [NeedleSystems](Boyd/Reciprocal/NeedleSystems.lean) supply the data for [CutSystems](Boyd/Rows/Reciprocal/CutSystems.lean). [`BoundaryData.contradiction`](Boyd/Reciprocal/Boundary.lean#L52) applies these inequalities and the [numerical contradiction](Boyd/Rows/Reciprocal/Numerics.lean#L78). [`CitedTheoremT`](Boyd/Rows/Reciprocal/Row.lean#L14) is a proposition used by a conditional helper. The entry proof uses the boundary argument instead. |

The file paths distinguish where the Lean arguments live. A result proved in a Boyd file can be classical mathematics. The local work includes the case split and house reductions, the comparison of Schur parameters and scaled estimates for the large-degree case, and the construction and use of boundary data for the reciprocal case. These are descriptions of this formalization.

## Lean source size

Counts cover every tracked `.lean` file at [`834351e`](https://github.com/adomasgaudi/boyds-guess-proof/tree/834351e5074df955a895b9f87015d563979b7400). All are reachable from the entry module. Lines include comments, blanks and final unterminated lines. Character counts use Unicode code points and count each LF as one character. Package checkouts, generated build artifacts, docs, config and the vendor license are outside these Lean source totals.

| Family | Files | Lines | Characters |
| --- | ---: | ---: | ---: |
| [Entry](Boyd.lean) and [statement](Boyd/Statement.lean) | 2 | 66 | 1,905 |
| [Basic polynomial and root lemmas](Boyd/Basic) | 7 | 634 | 25,715 |
| [Arithmetic of traces and root sums](Boyd/Arith) | 5 | 467 | 20,269 |
| [Schur algorithm and Blaschke products](Boyd/Schur) | 8 | 886 | 38,468 |
| [Root splitting and Schur parameter comparison](Boyd/Reduction) | 5 | 392 | 16,025 |
| [Nonunit case](Boyd/Rows/NonUnit.lean) | 1 | 27 | 757 |
| [Smyth case](Boyd/Rows/Smyth) | 4 | 359 | 16,203 |
| [Large-degree case](Boyd/LargeDegree) and [scaled energy](Boyd/ScaledEnergy.lean) | 5 | 458 | 20,509 |
| [Reciprocal conformal geometry and capacity](Boyd/Reciprocal) | 96 | 9,614 | 415,398 |
| [Reciprocal algebra and numerical inequalities](Boyd/Rows/Reciprocal) | 8 | 805 | 33,903 |
| **Boyd project sources** | **141** | **13,708** | **589,152** |
| [Adapted Dimitrov source](Vendor/MlgrahamDimitrov) | 14 | 1,771 | 81,630 |
| **Total** | **155** | **15,479** | **670,782** |

## Changes from the base revision

The proof snapshot `834351e` was extracted from [`lean-only` at `52f2b11a`](https://github.com/adomasgaudi/boyds-guess-proof/tree/52f2b11a57232d12e8760e01295fc6edc44f7ac9). The [Git comparison](https://github.com/adomasgaudi/boyds-guess-proof/compare/52f2b11a57232d12e8760e01295fc6edc44f7ac9...834351e5074df955a895b9f87015d563979b7400) has 134 identical project Lean files (13,172 lines), 14 identical adapted vendor files, and seven modified project Lean files. For the seven modified files, the current-file column includes retained lines and the two diff columns use `git diff --numstat --diff-filter=M 52f2b11a 834351e -- '*.lean'`.

| Modified file | Current lines | Added | Deleted |
| --- | ---: | ---: | ---: |
| [Boyd.lean](Boyd.lean) | 26 | 10 | 17 |
| [LargeDegree/Row.lean](Boyd/LargeDegree/Row.lean) | 77 | 9 | 5 |
| [LargeDegree/Scaled.lean](Boyd/LargeDegree/Scaled.lean) | 73 | 1 | 1 |
| [Reciprocal/Boundary.lean](Boyd/Reciprocal/Boundary.lean) | 108 | 32 | 17 |
| [Reduction/SchurParams.lean](Boyd/Reduction/SchurParams.lean) | 50 | 0 | 45 |
| [Rows/Smyth/Core.lean](Boyd/Rows/Smyth/Core.lean) | 155 | 2 | 3 |
| [Rows/Smyth/Inequalities.lean](Boyd/Rows/Smyth/Inequalities.lean) | 47 | 13 | 107 |
| **Total** | **536** | **67** | **195** |

The 67 added lines contain **3,485 Unicode characters**, including line feeds. Of those, 54 lines and **2,764 characters** are in proof bodies, excluding theorem statements, comments, blank lines, imports and `#print`. The proof-body characters are 197 in the entry, 383 in LargeDegree/Row, 1,602 in Reciprocal/Boundary, 151 in Smyth/Core and 431 in Smyth/Inequalities. These are Git diff figures for the reworked proof at this revision. Mathematical priority is a separate question.

The comparison also removes **50 Lean modules and 4,217 lines**. These include the separate small-`k`, low-trace and regeneration modules, plus unused supporting routes. To list them, run `git diff --numstat --diff-filter=D 52f2b11a 834351e -- '*.lean'`.
