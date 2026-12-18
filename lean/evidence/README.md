# Which question did the proof answer?

**The reciprocal bound has no degree cutoff.** The [frozen question](questions.txt#L9-L23) and [proof adapter](proofs.txt#L47-L55) agree for every eligible reciprocal polynomial, including those with roots on the unit circle. Adding just `(hd : 4 ≤ P.natDegree)` still let Lean accept the proof. [Lake rejected the changed statement](control.txt#L48-L57). It would skip X² − 3X + 1, the first entry in Boyd’s reciprocal table.

[Film and source notes](../../research/boyd-evidence.md) · [Accepted comparisons](accepted.txt) · [Degree restriction test](control.txt)

## From Boyd to Lean

David W. Boyd, [*The Maximal Modulus of an Algebraic Integer*](https://doi.org/10.2307/2008062), *Mathematics of Computation* 45 (1985), 243–249. See p. 243, (SZ) and the next paragraph, and p. 245, Table 2 and the text below it. The conjectures about minimizers on p. 244 are separate.

For a nonzero algebraic integer of degree d that is not a root of unity, R is the largest modulus of its conjugates. Boyd proposes c = (3/2) log θ in R ≥ 1 + c/d, where θ > 1 and θ³ = θ + 1.

**Across all degrees**, an nth root is integral of degree at most nd and house at most R^(1/n). Applying the universal bound to it gives R ≥ (1 + c/(nd))ⁿ. Taking the limit gives Rᵈ ≥ θ^(3/2). The converse follows from exp(x) ≥ 1 + x. We restrict this power bound to reciprocal numbers only after that step. Taking roots can lose reciprocity.

The [translation proofs](translation.txt#L9-L128) relate the [underlying target](translation.txt#L1-L7) in both directions to a maximum over roots and to an algebraic integer whose inverse is a conjugate. They establish equivalence without assuming the bound. [Lean printed the types and axioms](translation.txt#L130-L161).

## What passed locally on 18 December 2026?

| Check | Evidence |
| --- | --- |
| Q1 · Proof dependencies | [Lean output](inputs.txt#L1-L49) and the exported proofs use only `propext`, `Classical.choice` and `Quot.sound`. |
| Q2 · Mathematical meaning | [Separate AI reviews](review.txt) checked definitions, examples and endpoints. The question writer saw the proposed ranges and project exposition before freezing the questions, without reading the Lean proofs. |
| Q3 · Statement agreement | The [inspector](inspector.txt#L1-L40) required direct proof references, checked axioms and ran Lake’s `compareAt` on exported types, referenced definitions and 26 primitives with no definition holes. |
| Q4 · Clean isolated build | Unverified. The local runs used cached imports. |
| Q5 · Replay with independent kernels | Unverified. |

The [ten primary statements](accepted.txt#L7-L38) overlap. Besides reciprocity, they cover nonreciprocal cases with k roots strictly inside the unit circle, counted with multiplicity. [Exact ranges](review.txt#L15-L34) include k = 4 from d = 124 and k = 5 from d = 155. A [separate comparison](accepted.txt#L40-L56) accepted only k = 4, 13 ≤ d ≤ 31. These verdicts apply only to the named statements. They leave the full conjecture open in this audit.

## Why compare the exports?

The [first attempt](mismatch.txt) had identical reciprocal headers but different implicit proofs of `IsDomain ℂ` in the root calculation. The [adapter](proofs.txt#L14-L16) gave local priority to the question’s instance. The corrected run and the [deliberate restriction](control.txt#L1-L23) used the same frozen question export, configuration and inspector as the first attempt. Only the corrected statement matched.

## Check the records

Run `python verify.py` here with Python 3. It checks [file hashes](SHA256SUMS), compares the 11 question and proof headers with the recorded pass list, and checks both rejections. This checks published text. Repeating Lake’s comparison requires the omitted private exports.

Each `.txt` block names its source and inclusive line range. Lines preserve the original text in UTF-8 with LF endings. The question excerpts stop before the placeholder bodies. [Source hashes](sources.sha256) pin original bytes and [export logs](inputs.txt#L51-L109) record the export hashes. Given the original audit archive, `python verify.py PATH_TO_ORIGINAL_LEAN_DIRECTORY` also checks each source hash and excerpt.
