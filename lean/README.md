# No-smoothing note: Lean 4 formalisation, scope (b), partial

Lean 4.36.0 with Mathlib v4.36.0 (same pin as `research/paper13-lean`). No `sorry`, no `native_decide`, no `admit`, no new axiom.
`axioms.txt` is the output of `AxiomCheck.lean`: every main theorem depends only on propext, Classical.choice, Quot.sound.

In the note these are Proposition 17 (Lean "Prop 16"), Theorem 13 (Lean "Thm 27") and Theorem 15 (Lean "Thm 23"); the Lean files formalise only the scalar and real-variable steps.

Build: `lake build` (modules `NoSmoothing.Uniqueness`, `NoSmoothing.Convexity`), then `lake env lean AxiomCheck.lean`.

| Note statement | Lean theorem | File | Constants |
|---|---|---|---|
| Prop 16(b), scalar condition: 2/delta = m pi delta iff 1/kappa0 = m, m a positive integer | `prop16b` (`condB_iff`) | NoSmoothing/Uniqueness.lean | none, exact |
| Prop 16(c): (a) and (b) hold iff kappa0 = 1 iff delta = sqrt(2/pi) | `prop16c` (`condA_and_condB_iff`, `kappa0_eq_one_iff`) | NoSmoothing/Uniqueness.lean | none, exact |
| Prop 16 image depth identity and order gap 2j-1 >= 1 | `image_depth`, `order_gap` | NoSmoothing/Uniqueness.lean | none |
| Convexity and slope lemma (round 3 Prop 14, round 4 Thm 23, round 5 Thm 27), f convex on [0,inf), f' = 2E | `ConvexDrift.slope_bound`, `.drift_bound` (Thm 27a), `.quad_to_linear` (Thm 23, (a) implies (b)), `.linear_to_quad` (Thm 23, (b) implies (a); Thm 27b) | NoSmoothing/Convexity.lean | free real parameters c (the ln 2), F, alpha, beta, a, b, M, each a named hypothesis of its theorem |

## Not done (left out, not sorried)

Lemma 21, Lemma 24 and the m_inf sandwich are not in this commit: the work stopped at the context limit before they compiled. m_inf has no closed form (it is the maximum of 2u/(e^{2u}+1), about 0.278465); the sandwich would enter as the proved rational bound 2785/10000. Lemmas 21 and 24 need no constants.
