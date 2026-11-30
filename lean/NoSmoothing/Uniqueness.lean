import Mathlib

/-!
# Proposition 16 (b), (c): scalar uniqueness (round 3)

With `kappa0 = pi * delta^2 / 2`:
* (a) `kappa0 ∈ {1,2,...}`;
* (b) `2/delta` is a positive integer multiple of `pi * delta`, iff `1/kappa0 ∈ {1,2,...}`;
* (c) both hold iff `kappa0 = 1`, iff `delta = sqrt (2/pi)`.

No numerical constant enters: everything is exact.
-/

namespace NoSmoothing

open Real

/-- `kappa0 = pi delta^2 / 2`. -/
noncomputable def kappa0 (δ : ℝ) : ℝ := π * δ ^ 2 / 2

lemma kappa0_pos {δ : ℝ} (hδ : 0 < δ) : 0 < kappa0 δ := by
  unfold kappa0; positivity

/-- Image depth identity: `pi δ (k + 1/2) + 2j/δ = pi δ (k + 1/2 + j/kappa0)`. -/
theorem image_depth {δ : ℝ} (hδ : 0 < δ) (k j : ℝ) :
    π * δ * (k + 1/2) + 2 * j / δ = π * δ * (k + 1/2 + j / kappa0 δ) := by
  have hπ : π ≠ 0 := Real.pi_ne_zero
  unfold kappa0
  field_simp

/-- (a): condition on `kappa0` alone. -/
def CondA (δ : ℝ) : Prop := ∃ n : ℕ, 0 < n ∧ kappa0 δ = n

/-- (b), as the source states it: `2/δ` is a positive integer multiple of `π δ`. -/
def CondB (δ : ℝ) : Prop := ∃ m : ℕ, 0 < m ∧ 2 / δ = m * (π * δ)

/-- (b) equivalent form: `1/kappa0 ∈ {1,2,...}`. -/
def CondB' (δ : ℝ) : Prop := ∃ m : ℕ, 0 < m ∧ 1 / kappa0 δ = m

theorem condB_iff {δ : ℝ} (hδ : 0 < δ) : CondB δ ↔ CondB' δ := by
  have hπ : π ≠ 0 := Real.pi_ne_zero
  have hk := kappa0_pos hδ
  have key : ∀ m : ℝ, 2 / δ = m * (π * δ) ↔ 1 / kappa0 δ = m := by
    intro m
    unfold kappa0
    constructor
    · intro h
      field_simp at h ⊢
      nlinarith [h]
    · intro h
      field_simp at h ⊢
      nlinarith [h]
  constructor
  · rintro ⟨m, hm, h⟩; exact ⟨m, hm, (key m).1 h⟩
  · rintro ⟨m, hm, h⟩; exact ⟨m, hm, (key m).2 h⟩

/-- (c): both conditions hold iff `kappa0 = 1`. -/
theorem condA_and_condB_iff {δ : ℝ} (hδ : 0 < δ) :
    (CondA δ ∧ CondB δ) ↔ kappa0 δ = 1 := by
  have hk := kappa0_pos hδ
  rw [condB_iff hδ]
  constructor
  · rintro ⟨⟨n, hn, h1⟩, ⟨m, hm, h2⟩⟩
    -- kappa0 = n and 1/kappa0 = m, so n * m = 1 in ℕ
    have hnm : (n : ℝ) * m = 1 := by
      rw [← h1, ← h2]; field_simp
    have hnm' : n * m = 1 := by exact_mod_cast hnm
    have hn1 : n = 1 := Nat.eq_one_of_mul_eq_one_right hnm'
    rw [h1, hn1]; simp
  · intro h
    refine ⟨⟨1, one_pos, by simpa using h⟩, ⟨1, one_pos, by simp [h]⟩⟩

/-- `kappa0 = 1` iff `δ = sqrt (2/π)` (for `δ > 0`). -/
theorem kappa0_eq_one_iff {δ : ℝ} (hδ : 0 < δ) : kappa0 δ = 1 ↔ δ = Real.sqrt (2 / π) := by
  have hπ : 0 < π := Real.pi_pos
  unfold kappa0
  constructor
  · intro h
    have h2 : δ ^ 2 = 2 / π := by field_simp; linarith
    rw [← h2, Real.sqrt_sq hδ.le]
  · intro h
    have : δ ^ 2 = 2 / π := by
      rw [h, Real.sq_sqrt (by positivity)]
    rw [this]; field_simp

/-- Proposition 16 (c), scalar content: for `δ > 0`, (a) and (b) hold iff `δ = sqrt (2/π)`. -/
theorem prop16c {δ : ℝ} (hδ : 0 < δ) :
    (CondA δ ∧ CondB δ) ↔ δ = Real.sqrt (2 / π) :=
  (condA_and_condB_iff hδ).trans (kappa0_eq_one_iff hδ)

/-- Proposition 16 (b): the scalar condition, in the two forms of the source. -/
theorem prop16b {δ : ℝ} (hδ : 0 < δ) : CondB δ ↔ CondB' δ := condB_iff hδ

/-- At `kappa0 = 1` the image of the `j`-th term lands on `w_{k+j}`, zero order `2(k+j)+1`
exceeds pole order `2k+2` by `2j-1 ≥ 1` (arithmetic of the source, `j ≥ 1`). -/
theorem order_gap (k j : ℕ) (hj : 1 ≤ j) : 2 * (k + j) + 1 = (2 * k + 2) + (2 * j - 1) ∧ 1 ≤ 2 * j - 1 := by
  omega

end NoSmoothing
