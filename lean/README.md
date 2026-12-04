# Formal verification of A296550

From the project root, run both commands with Lean 4.15.0 on `PATH`. Each source imports only `Std`.

```sh
lean lean/BoardCount.lean
lean lean/WidthCounts.lean
```

Both commands exit with status zero on the recorded runs. Their raw output is in [lean-check.log](lean-check.log) and [width-check.log](width-check.log), respectively.

## Four columns

[BoardCount.lean](BoardCount.lean) starts from the six-neighbour board predicate.

| Theorem in `FourColumns` | Statement checked |
| --- | --- |
| `boards_complete`, `boards_distinct` | The board enumeration covers every length-`n` list of four-bit rows exactly once. |
| `literalToWays` | Counting boards that satisfy the six-neighbour predicate equals the two-row transfer calculation, for arbitrary top boundary rows. |
| `recurrence`, `initialValues` | The literal board count satisfies `a(n+7) = a(n+6) + 2*a(n+3) + a(n)` for every `n ≥ 0`, with initial values `1,1,1,3,5,7,10,17` for `n = 0,…,7`. |
| `compositions_complete`, `compositions_distinct`, `boardToCompositions` | The board count equals the number of ordered lists of 1s and 7s summing to `2*n+2`. |
| `generatingFunctionCoefficients` | After omitting the empty board, every coefficient satisfies the identity `(1-x-2*x^4-x^7) F = x+2*x^3+2*x^4+x^6+x^7`. |

`finiteIdentity` checks the finite transfer identity for all 256 boundary states by `native_decide`. The passage to arbitrary height is an induction. The small initial-value lemmas also use `native_decide`, so the trust audit lists `Lean.ofReduceBool` along with `propext`, `Classical.choice`, and `Quot.sound`. The geometric interpretation of compositions as bar tilings is proved in the accompanying paper.

## Five and six columns

[WidthCounts.lean](WidthCounts.lean) checks the finite polynomial identities arising from the centre-spacing model. The [geometric proof](../structural/width-threshold.md) classifies the board components, and the [paper](../output/pdf/paper.pdf) derives the spacing model and its state equations. Those two steps are supplied in prose.

Let `A_i` be the proposed numerator of the continuation series in column `i`, `Q` its common denominator, and `P/Q` the proposed generating function for positive-height boards. The model has three states for width five and four states for width six. For zero-based columns, `g(i,j) = 4 − max(0,j−i)`.

| Theorem in `WidthCounts` | Polynomial certificate |
| --- | --- |
| `widthFiveStateEquations`, `widthSixStateEquations` | Componentwise, `(1−x) A_i − Σ_j x^g(i,j) A_j = Q`. |
| `widthFiveOutput`, `widthSixOutput` | The positive-height generating function satisfies the output identity `(1−x)P = xQ + x³ Σ_i A_i`. |
| `denominatorConstants` | Both denominator polynomials have constant term one. |

Coefficients are integers stored in ascending degree order. All five theorem proofs use `decide`, and Lean reports no axiom dependencies for them.
