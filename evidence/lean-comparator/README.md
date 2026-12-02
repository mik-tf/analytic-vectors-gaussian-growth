# Lean comparator check

The Lean comparator is a check that a machine-checked proof proves exactly the statements it claims to prove. It compares a frozen statement file with a solution file and accepts only if every statement is proved from the permitted axioms.

`Challenge.lean` holds the definitions and the statements of the eight Lean theorems of the paper's table "Machine-checked statements", each with a `sorry` proof. It is the trusted statement file and imports Mathlib only. `Solution.lean` imports the proofs from `lean/NoSmoothing/` (the files `Uniqueness.lean` and `Convexity.lean`). The script that generated `Challenge.lean` is not part of this archive.

The check ran `lake comparator --config comparator.json` with Lean 4.36.0 and Mathlib v4.36.0, under the external kernel nanoda and then the default Lean kernel. The permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

What the logs show:

- `logs/comparator.log`: both kernels accept the solution, and the run ends with "Your solution is okay!".
- `logs/axiomcheck.log`: each of the eight theorems depends only on `propext`, `Classical.choice` and `Quot.sound`.
- `logs/build.log`: the build of the Lean files.

Host names are removed from the logs.

Correspondence with the paper. The Lean theorem names `prop16b`, `prop16c`, `image_depth` and `order_gap` formalise scalar steps of Proposition 17. The name `ConvexDrift.slope_bound` formalises a real-variable step of Theorems 13 and 15, and `ConvexDrift.drift_bound` one of Theorem 13(a). The names `ConvexDrift.quad_to_linear` and `ConvexDrift.linear_to_quad` formalise the two directions of the real-variable step of Theorem 15 (and `linear_to_quad` also that of Theorem 13(b)). The comments in `Challenge.lean` use draft labels: "Round 5 Thm 27" is Theorem 13, "round 4 Thm 23" is Theorem 15, "Round 3 Prop 14" is an earlier, equivalent form of the implication (a) implies (b) of Theorem 15, "round 4 Lemma D" is Lemma D of the paper, which is statement (b) of Theorem 15, and "Proposition 16" is Proposition 17. The Lean files formalise only the scalar and real-variable steps; the operator-theoretic steps are proved in the paper.
