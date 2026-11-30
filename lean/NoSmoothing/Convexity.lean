import Mathlib

/-!
# The convexity and slope lemma (round 3 Prop 14, round 4 Thm 23, round 5 Thm 27)

Abstract setting. `f : ℝ → ℝ` is differentiable with `f' = 2 E` (in the notes
`f = f_L = ln ∫ e^{2 t λ} dμ` and `E` is the tilted mean of `A`), and `f` is convex on `[0,∞)`.
The drift of the notes is `<g(Q)> = f'/4 = E/2`.

No numerical constant enters: `c` (the `ln 2` of the notes), `F`, `α`, `β`, `a`, `b`, `M` are
free real parameters named in each statement.
-/

namespace NoSmoothing

/-- Standing hypotheses: `f' = 2 E` everywhere, `f` convex on `[0, ∞)`. -/
structure ConvexDrift (f E : ℝ → ℝ) : Prop where
  deriv_eq : ∀ t, HasDerivAt f (2 * E t) t
  convex : ConvexOn ℝ (Set.Ici (0 : ℝ)) f

variable {f E : ℝ → ℝ}

/-- Slope bound: for `0 ≤ t < s`, `2 E t ≤ (f s - f t)/(s - t)`. -/
theorem ConvexDrift.slope_bound (h : ConvexDrift f E) {t s : ℝ} (ht : 0 ≤ t) (hts : t < s) :
    2 * E t ≤ (f s - f t) / (s - t) := by
  have hs : 0 ≤ s := ht.trans hts.le
  have := h.convex.deriv_le_slope (Set.mem_Ici.2 ht) (Set.mem_Ici.2 hs) hts
    (h.deriv_eq t).differentiableAt
  rw [(h.deriv_eq t).deriv, slope_def_field] at this
  exact this

/-- `E` is nondecreasing on `[0, ∞)`. -/
theorem ConvexDrift.E_mono (h : ConvexDrift f E) {t s : ℝ} (ht : 0 ≤ t) (hts : t ≤ s) :
    E t ≤ E s := by
  have hm := h.convex.monotoneOn_deriv (fun x _ => (h.deriv_eq x).differentiableAt)
    (Set.mem_Ici.2 ht) (Set.mem_Ici.2 (ht.trans hts)) hts
  rw [(h.deriv_eq t).deriv, (h.deriv_eq s).deriv] at hm
  linarith

/-- If `E ≥ 0` on `[0,∞)`, `f` is nondecreasing there. -/
theorem ConvexDrift.f_mono (h : ConvexDrift f E) (hE : ∀ t, 0 ≤ t → 0 ≤ E t) {t s : ℝ}
    (ht : 0 ≤ t) (hts : t ≤ s) : f t ≤ f s := by
  have hmon : MonotoneOn f (Set.Ici (0 : ℝ)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact (continuous_iff_continuousAt.2 fun x => (h.deriv_eq x).continuousAt).continuousOn
    · exact fun x _ => (h.deriv_eq x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Ici] at hx
      rw [(h.deriv_eq x).deriv]
      have := hE x (le_of_lt hx)
      linarith
  exact hmon (Set.mem_Ici.2 ht) (Set.mem_Ici.2 (ht.trans hts)) hts

/-- Round 5 Thm 27(a) (and round 4 Lemma D, first step). If `E ≥ 0`, `f 0 ≥ -c`,
`0 ≤ t ≤ T < T'` and `f T' ≤ F`, then `2 E t ≤ (F + c)/(T' - T)`. -/
theorem ConvexDrift.drift_bound (h : ConvexDrift f E) (hE : ∀ t, 0 ≤ t → 0 ≤ E t)
    {c F T T' t : ℝ} (h0 : -c ≤ f 0) (hF : f T' ≤ F) (ht0 : 0 ≤ t) (htT : t ≤ T) (hTT : T < T') :
    2 * E t ≤ (F + c) / (T' - T) := by
  have hlt : t < T' := lt_of_le_of_lt htT hTT
  have hsl := h.slope_bound ht0 hlt
  have hft : -c ≤ f t := h0.trans (h.f_mono hE le_rfl ht0)
  have hnum : f T' - f t ≤ F + c := by linarith
  have hnn : 0 ≤ F + c := by
    have : f 0 ≤ f T' := h.f_mono hE le_rfl (ht0.trans hlt.le)
    linarith
  calc 2 * E t ≤ (f T' - f t) / (T' - t) := hsl
    _ ≤ (F + c) / (T' - t) := by
        apply div_le_div_of_nonneg_right hnum (by linarith)
    _ ≤ (F + c) / (T' - T) := by
        apply div_le_div_of_nonneg_left hnn (by linarith) (by linarith)

/-- Round 3 Prop 14 / round 4 Thm 23, (a) implies (b): quadratic bound gives linear drift.
Hypotheses: `E ≥ 0`, `f 0 ≥ -c`, `f t ≤ α + β t²` for `t ≥ 0`, `β ≥ 0`.
Conclusion: `2 E t ≤ (α + c + 4β) + 4β t` for all `t ≥ 0`. -/
theorem ConvexDrift.quad_to_linear (h : ConvexDrift f E) (hE : ∀ t, 0 ≤ t → 0 ≤ E t)
    {c α β : ℝ} (h0 : -c ≤ f 0) (hβ : 0 ≤ β) (hq : ∀ t, 0 ≤ t → f t ≤ α + β * t ^ 2)
    {t : ℝ} (ht : 0 ≤ t) : 2 * E t ≤ (α + c + 4 * β) + 4 * β * t := by
  have hαc : 0 ≤ α + c := by
    have := hq 0 le_rfl
    simp at this
    linarith
  rcases le_total 1 t with h1 | h1
  · -- t ≥ 1: slope from t to 2t
    have hsl := h.slope_bound ht (show t < 2 * t by linarith)
    have hft : -c ≤ f t := h0.trans (h.f_mono hE le_rfl ht)
    have hf2 := hq (2 * t) (by linarith)
    have htpos : 0 < t := by linarith
    have : (f (2 * t) - f t) / (2 * t - t) ≤ (α + c) / t + 4 * β * t := by
      rw [show 2 * t - t = t by ring, div_le_iff₀ htpos]
      have e : ((α + c) / t + 4 * β * t) * t = α + c + 4 * β * t ^ 2 := by
        field_simp
      rw [e]; nlinarith
    have h2 : (α + c) / t ≤ α + c := by
      rw [div_le_iff₀ htpos]; nlinarith
    linarith
  · -- t ≤ 1: monotonicity of E, reduce to t = 1
    have h1' := h.E_mono ht h1
    have hsl := h.slope_bound (show (0:ℝ) ≤ 1 by norm_num) (show (1:ℝ) < 2 by norm_num)
    have hf1 : -c ≤ f 1 := h0.trans (h.f_mono hE le_rfl (by norm_num))
    have hf2 := hq 2 (by norm_num)
    have : (f 2 - f 1) / (2 - 1) ≤ α + c + 4 * β := by
      norm_num; nlinarith
    nlinarith [mul_nonneg hβ ht]

/-- Round 4 Thm 23 (b) implies (a) and round 5 Thm 27(b): linear drift bound gives
a quadratic bound on `f`. Hypotheses: `f 0 ≤ 0` and `E t ≤ 2 (a + b t)` (that is
`f' ≤ 4 (a + b t)`) for `t ≥ 0`. Conclusion: `f t ≤ 4 a t + 2 b t²` for `t ≥ 0`.
(`b = 0`, `a = M` is the bounded-drift case: `f t ≤ 4 M t`.) -/
theorem ConvexDrift.linear_to_quad (h : ConvexDrift f E) {a b : ℝ} (h0 : f 0 ≤ 0)
    (hlin : ∀ t, 0 ≤ t → E t ≤ 2 * (a + b * t)) {t : ℝ} (ht : 0 ≤ t) :
    f t ≤ 4 * a * t + 2 * b * t ^ 2 := by
  set k : ℝ → ℝ := fun s => 4 * a * s + 2 * b * s ^ 2 - f s with hk
  have hkd : ∀ s, HasDerivAt k (4 * a + 4 * b * s - 2 * E s) s := by
    intro s
    have h1 : HasDerivAt (fun s : ℝ => 4 * a * s + 2 * b * s ^ 2) (4 * a + 4 * b * s) s := by
      have := ((hasDerivAt_id' s).const_mul (4 * a)).add
        ((hasDerivAt_pow 2 s).const_mul (2 * b))
      exact this.congr_deriv (by push_cast; ring)
    exact h1.sub (h.deriv_eq s)
  have hmon : MonotoneOn k (Set.Ici (0 : ℝ)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact (continuous_iff_continuousAt.2 fun x => (hkd x).continuousAt).continuousOn
    · exact fun x _ => (hkd x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Ici] at hx
      rw [(hkd x).deriv]
      have := hlin x (le_of_lt hx)
      linarith
  have := hmon (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 ht) ht
  simp only [hk] at this
  simp at this
  linarith

end NoSmoothing
