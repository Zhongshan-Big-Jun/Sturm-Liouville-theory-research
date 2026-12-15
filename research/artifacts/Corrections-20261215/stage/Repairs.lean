import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open Filter Real

namespace BVE

/-- A positive linear lower bound for m ≥ 1 forces S / log to diverge. -/
private theorem linear_over_log {S : ℕ → ℝ} {a : ℝ} (ha : 0 < a)
    (hS : ∀ m : ℕ, 1 ≤ m → ((m : ℝ) - 1) * a ≤ S m) :
    Tendsto (fun m : ℕ => S m / log m) atTop atTop := by
  refine tendsto_atTop.2 fun b => ?_
  let M := max b 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  have small := isLittleO_log_id_atTop.bound (show 0 < a / 2 / M by positivity)
  filter_upwards [eventually_ge_atTop 2, tendsto_natCast_atTop_atTop.eventually small]
    with m hm h
  have hm' : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hl : 0 < log m := log_pos (by linarith)
  simp only [id_eq, Real.norm_eq_abs, abs_of_pos hl,
    abs_of_nonneg (Nat.cast_nonneg m : (0 : ℝ) ≤ m)] at h
  apply (le_div_iff₀ hl).2
  calc
    b * log m ≤ M * log m := mul_le_mul_of_nonneg_right (le_max_left _ _) hl.le
    _ ≤ M * (a / 2 / M * m) := mul_le_mul_of_nonneg_left h hM.le
    _ = a / 2 * m := by field_simp
    _ ≤ ((m : ℝ) - 1) * a := by nlinarith
    _ ≤ S m := hS m (by omega)

/-- Subtracting any fixed multiple of log still leaves at least log on a tail. -/
private theorem exp_dominates {S : ℕ → ℝ}
    (h : Tendsto (fun m : ℕ => S m / log m) atTop atTop) (d : ℝ) :
    Tendsto (fun m : ℕ => exp (S m - d * log m)) atTop atTop := by
  have hl : Tendsto (fun m : ℕ => log m) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  apply tendsto_exp_atTop.comp (f := fun m : ℕ => S m - d * log m)
  refine tendsto_atTop_mono' _ ?_ hl
  filter_upwards [hl.eventually (eventually_gt_atTop 0),
    h.eventually (eventually_ge_atTop (d + 1))] with m hm hb
  linarith only [(le_div_iff₀ hm).mp hb]

/-- A5. One argument for either sequence, with the product starting at k = 2. -/
theorem recurrence_growth :
    ∀ (c : ℝ) (A B u : ℕ → ℝ), 0 < c → u 0 = 0 → u 1 = 1 →
    (∀ m : ℕ, 2 ≤ m → c * u m = A m * u (m - 1) - B m * u (m - 2)) →
    (∀ m : ℕ, 2 ≤ m → 0 ≤ B m) →
    (∀ m : ℕ, 2 ≤ m → c + 7 * (m : ℝ) / 2 ≤ A m - B m) →
    let S := fun m : ℕ => ∑ k ∈ Finset.Icc 2 m, Real.log ((A k - B k) / c)
    let P := fun m : ℕ => ∏ k ∈ Finset.Icc 2 m, (A k - B k) / c
    (∀ m : ℕ, 2 ≤ m →
      c * u m = (A m - B m) * u (m - 1) + B m * (u (m - 1) - u (m - 2)) ∧
      u (m - 1) ≤ (1 + 7 * (m : ℝ) / (2 * c)) * u (m - 1) ∧
      (1 + 7 * (m : ℝ) / (2 * c)) * u (m - 1) ≤ u m) ∧
    (∀ m : ℕ, 1 ≤ m →
      ((m : ℝ) - 1) * Real.log (1 + 7 / c) ≤ S m ∧ S m ≤ Real.log (u m) ∧
      P m = Real.exp (S m) ∧ P m ≤ u m) ∧
    Filter.Tendsto (fun m : ℕ => S m / Real.log m) Filter.atTop Filter.atTop ∧
    ∀ d : ℝ, 0 < d →
      (∀ m : ℕ, 1 ≤ m → Real.exp (S m - d * Real.log m) = P m / (m : ℝ) ^ d ∧
        P m / (m : ℝ) ^ d ≤ u m / (m : ℝ) ^ d) ∧
      Filter.Tendsto (fun m : ℕ => Real.exp (S m - d * Real.log m)) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun m : ℕ => P m / (m : ℝ) ^ d) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun m : ℕ => u m / (m : ℝ) ^ d) Filter.atTop Filter.atTop := by
  intro c A B u hc h₀ h₁ hrec hB hgap S P
  let r := fun k : ℕ => (A k - B k) / c
  have hsplit (m : ℕ) (hm : 2 ≤ m) :
      c * u m = (A m - B m) * u (m - 1) + B m * (u (m - 1) - u (m - 2)) := by
    rw [hrec m hm]
    ring
  have hr (m : ℕ) (hm : 2 ≤ m) : 1 + 7 * (m : ℝ) / (2 * c) ≤ r m := by
    apply (le_div_iff₀ hc).2
    calc
      _ = c + 7 * (m : ℝ) / 2 := by field_simp
      _ ≤ _ := hgap m hm
  have hmin (m : ℕ) (hm : 2 ≤ m) : 1 + 7 / c ≤ r m := by
    apply (le_div_iff₀ hc).2
    have h : (2 : ℝ) ≤ m := by exact_mod_cast hm
    rw [add_mul, one_mul, div_mul_cancel₀ _ hc.ne']
    linarith only [h, hgap m hm]
  have hpos (m : ℕ) (hm : 2 ≤ m) : 0 < r m :=
    lt_of_lt_of_le (by positivity) (hmin m hm)
  have step (m : ℕ) (hm : 2 ≤ m) (h : u (m - 2) ≤ u (m - 1)) :
      r m * u (m - 1) ≤ u m := by
    unfold r
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ hc).2
    rw [mul_comm (u m), hsplit m hm]
    exact le_add_of_nonneg_right (mul_nonneg (hB m hm) (sub_nonneg.mpr h))
  have mono (n : ℕ) : 0 ≤ u n ∧ u n ≤ u (n + 1) := by
    induction n with
    | zero => simp [h₀, h₁]
    | succ n ih =>
      have hn := ih.1.trans ih.2
      have h : 1 ≤ r (n + 2) :=
        (le_add_of_nonneg_right (by positivity : (0 : ℝ) ≤ 7 / c)).trans (hmin _ (by omega))
      exact ⟨hn, (le_mul_of_one_le_left hn h).trans (step (n + 2) (by omega) ih.2)⟩
  have advance (m : ℕ) (hm : 2 ≤ m) : r m * u (m - 1) ≤ u m := by
    apply step m hm
    simpa only [show m - 2 + 1 = m - 1 by omega] using (mono (m - 2)).2
  have estimates (m : ℕ) (hm : 1 ≤ m) :
      ((m : ℝ) - 1) * log (1 + 7 / c) ≤ S m ∧ P m ≤ u m := by
    induction m, hm using Nat.le_induction with
    | base => simp [S, P, h₁]
    | succ n hn ih =>
      have hn' : 2 ≤ n + 1 := by omega
      constructor
      · change _ ≤ ∑ k ∈ Finset.Icc 2 (n + 1), log (r k)
        rw [Finset.sum_Icc_succ_top hn', Nat.cast_add, Nat.cast_one]
        have hlog := Real.log_le_log (by positivity) (hmin _ hn')
        change ((n : ℝ) + 1 - 1) * log (1 + 7 / c) ≤ S n + log (r (n + 1))
        linarith only [ih.1, hlog]
      · change (∏ k ∈ Finset.Icc 2 (n + 1), r k) ≤ _
        rw [Finset.prod_Icc_succ_top hn', mul_comm]
        exact (mul_le_mul_of_nonneg_left ih.2 (hpos _ hn').le).trans (advance _ hn')
  have hprod (m : ℕ) : P m = exp (S m) := by
    unfold S P
    rw [Real.exp_sum]
    exact Finset.prod_congr rfl fun k hk => (exp_log (hpos k (Finset.mem_Icc.mp hk).1)).symm
  have hlim := linear_over_log (S := S) (a := log (1 + 7 / c))
    (log_pos (lt_add_of_pos_right _ (by positivity))) (fun m hm => (estimates m hm).1)
  refine ⟨?_, ?_, hlim, ?_⟩
  · intro m hm
    have hn := (mono (m - 1)).1
    exact ⟨hsplit m hm, le_mul_of_one_le_left hn (le_add_of_nonneg_right (by positivity)),
      (mul_le_mul_of_nonneg_right (hr m hm) hn).trans (advance m hm)⟩
  · intro m hm
    obtain ⟨low, high⟩ := estimates m hm
    refine ⟨low, ?_, hprod m, high⟩
    rw [hprod m] at high
    simpa only [log_exp] using Real.log_le_log (exp_pos _) high
  · intro d _
    have hdiv (m : ℕ) (hm : 1 ≤ m) :
        exp (S m - d * log m) = P m / (m : ℝ) ^ d ∧ P m / (m : ℝ) ^ d ≤ u m / (m : ℝ) ^ d := by
      have hm' : (0 : ℝ) < m := by exact_mod_cast hm
      constructor
      · rw [hprod, exp_sub, rpow_def_of_pos hm', mul_comm d]
      · exact div_le_div_of_nonneg_right (estimates m hm).2 (by positivity)
    have he := exp_dominates hlim d
    have hp : Tendsto (fun m : ℕ => P m / (m : ℝ) ^ d) atTop atTop :=
      he.congr' ((eventually_ge_atTop 1).mono fun m hm => (hdiv m hm).1)
    exact ⟨hdiv, he, hp, tendsto_atTop_mono' _
      ((eventually_ge_atTop 1).mono fun m hm => (hdiv m hm).2) hp⟩

/-- B1. L refers to the repetition; μ refers to the cell itself. -/
theorem cell_ratio :
    ∀ (n : ℕ) (μ L : ℕ → ℝ), 0 < n → 0 < μ 1 →
    L n = (n : ℝ) ^ 2 * μ 1 → L (2 * n) = (n : ℝ) ^ 2 * μ 2 →
    0 < L n ∧ L (2 * n) / L n = μ 2 / μ 1 := by
  intro n μ L hn hμ h₁ h₂
  have h : 0 < (n : ℝ) ^ 2 := by positivity
  rw [h₁, h₂]
  exact ⟨mul_pos h hμ, mul_div_mul_left _ _ h.ne'⟩

/-- B4. The corrected strict lower bound on π, from the sine of π/12. -/
private theorem pi_chain :
    Real.sin (Real.pi / 12) < Real.pi / 12 ∧
    3 * (Real.sqrt 6 - Real.sqrt 2) < Real.pi ∧
    (3 * (Real.sqrt 6 - Real.sqrt 2)) ^ 2 = 36 * (2 - Real.sqrt 3) ∧
    36 * (2 - 17321 / 10000 : ℝ) < 36 * (2 - Real.sqrt 3) ∧
    (31 / 10 : ℝ) ^ 2 < 36 * (2 - 17321 / 10000) ∧
    31 / 10 < Real.pi := by
  have hs := sin_lt (show 0 < π / 12 by positivity)
  have h6 : √6 = √2 * √3 := by rw [← sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]; norm_num
  have hangle : sin (π / 12) = (√6 - √2) / 4 := by
    rw [show π / 12 = π / 4 - π / 6 by ring, sin_sub, sin_pi_div_four, cos_pi_div_six,
      cos_pi_div_four, sin_pi_div_six, h6]
    ring
  have hπ : 3 * (√6 - √2) < π := by linarith only [hs, hangle]
  have hsquare : (3 * (√6 - √2)) ^ 2 = 36 * (2 - √3) := by
    rw [h6, ← mul_sub_one, mul_pow, mul_pow, sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
    linarith only [sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]
  have h3 : √3 < 17321 / 10000 := (sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)
  have upper : 36 * (2 - 17321 / 10000 : ℝ) < 36 * (2 - √3) := by linarith only [h3]
  have lower : (31 / 10 : ℝ) ^ 2 < 36 * (2 - 17321 / 10000) := by norm_num
  refine ⟨hs, hπ, hsquare, upper, lower, ?_⟩
  have h₆₂ : √2 < √6 := sqrt_lt_sqrt (by norm_num) (by norm_num)
  apply lt_trans _ hπ
  apply (sq_lt_sq₀ (by norm_num) (mul_nonneg (by norm_num) (sub_nonneg.mpr h₆₂.le))).mp
  rw [hsquare]
  exact lower.trans upper

/-- Every remainder here vanishes at zero. The mean value theorem transfers
    the strict sign of the preceding remainder to the next one. -/
private theorem rise (f g : ℝ → ℝ) (h₀ : f 0 = 0) (hd : ∀ t, HasDerivAt f (g t) t)
    (hg : ∀ t, 0 < t → 0 < g t) (x : ℝ) (hx : 0 < x) : 0 < f x := by
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope f g hx hc.continuousOn (fun t _ => hd t)
  have hp := hg t ht.1
  rwa [he, h₀, sub_zero, sub_zero, div_pos_iff_of_pos_right hx] at hp

/-- The successive signs give both sides of the cosine enclosure and the
    upper sine estimate without evaluating an infinite series numerically. -/
private theorem trig_bounds (x : ℝ) (hx : 0 < x) :
    cos x < 1 - x ^ 2 / 2 + x ^ 4 / 24 ∧
    1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 < cos x ∧
    sin x < x - x ^ 3 / 6 + x ^ 5 / 120 := by
  let c₂ := fun t : ℝ => 1 - t ^ 2 / 2
  let s₃ := fun t : ℝ => t - t ^ 3 / 6
  let c₄ := fun t : ℝ => c₂ t + t ^ 4 / 24
  let s₅ := fun t : ℝ => s₃ t + t ^ 5 / 120
  let c₆ := fun t : ℝ => c₄ t - t ^ 6 / 720
  have dc₂ (t : ℝ) : HasDerivAt c₂ (-t) t := by
    convert! (((hasDerivAt_pow 2 t).div_const 2).const_sub 1) using 1
    norm_num
  have ds₃ (t : ℝ) : HasDerivAt s₃ (c₂ t) t := by
    convert! ((hasDerivAt_id' t).sub ((hasDerivAt_pow 3 t).div_const 6)) using 1
    norm_num [c₂]
    ring
  have dc₄ (t : ℝ) : HasDerivAt c₄ (-s₃ t) t := by
    convert! ((dc₂ t).add ((hasDerivAt_pow 4 t).div_const 24)) using 1
    norm_num [s₃]
    ring
  have ds₅ (t : ℝ) : HasDerivAt s₅ (c₄ t) t := by
    convert! ((ds₃ t).add ((hasDerivAt_pow 5 t).div_const 120)) using 1
    norm_num [c₄]
    ring
  have dc₆ (t : ℝ) : HasDerivAt c₆ (-s₅ t) t := by
    convert! ((dc₄ t).sub ((hasDerivAt_pow 6 t).div_const 720)) using 1
    norm_num [s₅]
    ring
  have h₂ := rise (fun t => cos t - c₂ t) (fun t => t - sin t) (by simp [c₂])
    (fun t => by simpa only [neg_sub_neg] using! (hasDerivAt_cos t).sub (dc₂ t))
    (fun _ ht => sub_pos.mpr (sin_lt ht))
  have h₃ := rise (fun t => sin t - s₃ t) (fun t => cos t - c₂ t) (by simp [s₃])
    (fun t => (hasDerivAt_sin t).sub (ds₃ t)) h₂
  have h₄ := rise (fun t => c₄ t - cos t) (fun t => sin t - s₃ t) (by simp [c₄, c₂])
    (fun t => by simpa only [neg_sub_neg] using! (dc₄ t).sub (hasDerivAt_cos t)) h₃
  have h₅ := rise (fun t => s₅ t - sin t) (fun t => c₄ t - cos t) (by simp [s₅, s₃])
    (fun t => (ds₅ t).sub (hasDerivAt_sin t)) h₄
  have h₆ := rise (fun t => cos t - c₆ t) (fun t => s₅ t - sin t) (by simp [c₆, c₄, c₂])
    (fun t => by simpa only [neg_sub_neg] using! (hasDerivAt_cos t).sub (dc₆ t)) h₅
  exact ⟨sub_pos.mp (h₄ x hx), sub_pos.mp (h₆ x hx), sub_pos.mp (h₅ x hx)⟩

/-- B4. Exact comparisons at x = 10/9 and at the endpoint Γ. -/
theorem endpoint_bound :
    let q := Real.sqrt (2 / 3)
    let Γ := Real.arccos (q / (1 + q))
    let x : ℝ := 10 / 9
    let U := 1 - x ^ 2 / 2 + x ^ 4 / 24
    let C := U - x ^ 6 / 720
    let D := x - x ^ 3 / 6 + x ^ 5 / 120
    (Real.sin (Real.pi / 12) < Real.pi / 12 ∧
      3 * (Real.sqrt 6 - Real.sqrt 2) < Real.pi ∧
      (3 * (Real.sqrt 6 - Real.sqrt 2)) ^ 2 = 36 * (2 - Real.sqrt 3) ∧
      36 * (2 - 17321 / 10000 : ℝ) < 36 * (2 - Real.sqrt 3) ∧
      (31 / 10 : ℝ) ^ 2 < 36 * (2 - 17321 / 10000) ∧
      31 / 10 < Real.pi) ∧
    2247 / 2753 < q ∧
    Real.cos x < U ∧ U = 8783 / 19683 ∧ (8783 / 19683 : ℝ) < 2247 / 5000 ∧
    2247 / 5000 < Real.cos Γ ∧ Real.cos Γ = q / (1 + q) ∧
    0 < Γ ∧ Γ < x ∧ x < Real.pi / 2 ∧
    0 < C ∧ C < Real.cos x ∧ 0 < Real.sin x ∧ Real.sin x < D ∧
    Real.cot x < Real.cot Γ ∧ C / D < Real.cot x ∧ C / D = 2121769 / 4288410 ∧
    2 * (31 / 10 - 10 / 9) * (2121769 / 4288410) < 2 * (Real.pi - Γ) * Real.cot Γ ∧
    2 * (31 / 10 - 10 / 9 : ℝ) * (2121769 / 4288410) = 379796651 / 192978450 ∧
    (5263 / 2753 : ℝ) < 379796651 / 192978450 ∧
    (5263 / 2753 : ℝ) = 3 - 4 / 3 * (2247 / 2753) ∧
    3 - 4 / 3 * q < 3 - 4 / 3 * (2247 / 2753) ∧
    3 - 2 * (Real.pi - Γ) * Real.cot Γ < 4 * q / 3 := by
  intro q Γ x U C D
  have hπ := pi_chain.2.2.2.2.2
  have hx : 0 < x := by norm_num [x]
  have hxπ : x < π / 2 := by unfold x; linarith only [hπ]
  have hxπ' : x < π := hxπ.trans (half_lt_self pi_pos)
  have hq : 2247 / 2753 < q := (lt_sqrt (by norm_num)).2 (by norm_num)
  have hq₀ : 0 < q := by linarith only [hq]
  have hden : 0 < 1 + q := by positivity
  have harg : q / (1 + q) < 1 := (div_lt_one hden).2 (by linarith)
  have hΓ : 0 < Γ := arccos_pos.mpr harg
  have hcos : cos Γ = q / (1 + q) :=
    cos_arccos (le_trans (by norm_num) (div_pos hq₀ hden).le) harg.le
  have hcosΓ : 2247 / 5000 < cos Γ := by
    rw [hcos, lt_div_iff₀ hden]
    linarith only [hq]
  obtain ⟨hU, hC, hD⟩ := trig_bounds x hx
  change cos x < U at hU
  change C < cos x at hC
  change sin x < D at hD
  have hUeq : U = 8783 / 19683 := by norm_num [U, x]
  have hcmp : (8783 / 19683 : ℝ) < 2247 / 5000 := by norm_num
  have hΓx : Γ < x := by
    have ht : cos x < cos Γ := hU.trans (hUeq ▸ hcmp.trans hcosΓ)
    exact lt_of_not_ge fun h => ht.not_ge (cos_le_cos_of_nonneg_of_le_pi hx.le
      (arccos_le_pi _) h)
  have hC₀ : 0 < C := by norm_num [C, U, x]
  have hs := sin_pos_of_pos_of_lt_pi hx hxπ'
  have hsΓ := sin_pos_of_pos_of_lt_pi hΓ (hΓx.trans hxπ')
  have hcot : cot x < cot Γ := by
    rw [cot_eq_cos_div_sin, cot_eq_cos_div_sin, div_lt_div_iff₀ hs hsΓ]
    have hd := sin_pos_of_pos_of_lt_pi (sub_pos.mpr hΓx) (by linarith only [hxπ', hΓ])
    rw [sin_sub] at hd
    linarith only [hd]
  have hlow : C / D < cot x := by
    rw [cot_eq_cos_div_sin]
    exact (div_lt_div_of_pos_left hC₀ hs hD).trans (div_lt_div_of_pos_right hC hs)
  have hrat : C / D = 2121769 / 4288410 := by norm_num [C, U, D, x]
  have hw : 2 * (31 / 10 - 10 / 9) * (2121769 / 4288410) < 2 * (π - Γ) * cot Γ := by
    have hangle : 2 * (31 / 10 - 10 / 9) < 2 * (π - Γ) := by
      unfold x at hΓx
      linarith only [hπ, hΓx]
    have hc : 2121769 / 4288410 < cot Γ := by rw [← hrat]; exact hlow.trans hcot
    exact (mul_lt_mul_of_pos_right hangle (by norm_num : (0 : ℝ) < 2121769 / 4288410)).trans
      (mul_lt_mul_of_pos_left hc (by linarith only [hangle]))
  have heq : 2 * (31 / 10 - 10 / 9 : ℝ) * (2121769 / 4288410) = 379796651 / 192978450 :=
    by norm_num
  have hgt : (5263 / 2753 : ℝ) < 379796651 / 192978450 := by norm_num
  have heq' : (5263 / 2753 : ℝ) = 3 - 4 / 3 * (2247 / 2753) := by norm_num
  have hlt : 3 - 4 / 3 * q < 3 - 4 / 3 * (2247 / 2753) := by linarith only [hq]
  refine ⟨pi_chain, hq, hU, hUeq, hcmp, hcosΓ, hcos, hΓ, hΓx, hxπ, hC₀, hC, hs, hD,
    hcot, hlow, hrat, hw, heq, hgt, heq', hlt, ?_⟩
  linarith only [hw, heq, hgt, heq', hlt]

/-- The three local implications and inequalities of results/ERRATA.md. -/
theorem repairs :
  (∀ (c : ℝ) (A B u : ℕ → ℝ), 0 < c → u 0 = 0 → u 1 = 1 →
    (∀ m : ℕ, 2 ≤ m → c * u m = A m * u (m - 1) - B m * u (m - 2)) →
    (∀ m : ℕ, 2 ≤ m → 0 ≤ B m) →
    (∀ m : ℕ, 2 ≤ m → c + 7 * (m : ℝ) / 2 ≤ A m - B m) →
    let S := fun m : ℕ => ∑ k ∈ Finset.Icc 2 m, Real.log ((A k - B k) / c)
    let P := fun m : ℕ => ∏ k ∈ Finset.Icc 2 m, (A k - B k) / c
    (∀ m : ℕ, 2 ≤ m →
      c * u m = (A m - B m) * u (m - 1) + B m * (u (m - 1) - u (m - 2)) ∧
      u (m - 1) ≤ (1 + 7 * (m : ℝ) / (2 * c)) * u (m - 1) ∧
      (1 + 7 * (m : ℝ) / (2 * c)) * u (m - 1) ≤ u m) ∧
    (∀ m : ℕ, 1 ≤ m →
      ((m : ℝ) - 1) * Real.log (1 + 7 / c) ≤ S m ∧ S m ≤ Real.log (u m) ∧
      P m = Real.exp (S m) ∧ P m ≤ u m) ∧
    Filter.Tendsto (fun m : ℕ => S m / Real.log m) Filter.atTop Filter.atTop ∧
    ∀ d : ℝ, 0 < d →
      (∀ m : ℕ, 1 ≤ m → Real.exp (S m - d * Real.log m) = P m / (m : ℝ) ^ d ∧
        P m / (m : ℝ) ^ d ≤ u m / (m : ℝ) ^ d) ∧
      Filter.Tendsto (fun m : ℕ => Real.exp (S m - d * Real.log m)) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun m : ℕ => P m / (m : ℝ) ^ d) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun m : ℕ => u m / (m : ℝ) ^ d) Filter.atTop Filter.atTop) ∧
  (∀ (n : ℕ) (μ L : ℕ → ℝ), 0 < n → 0 < μ 1 →
    L n = (n : ℝ) ^ 2 * μ 1 → L (2 * n) = (n : ℝ) ^ 2 * μ 2 →
    0 < L n ∧ L (2 * n) / L n = μ 2 / μ 1) ∧
  (let q := Real.sqrt (2 / 3)
    let Γ := Real.arccos (q / (1 + q))
    let x : ℝ := 10 / 9
    let U := 1 - x ^ 2 / 2 + x ^ 4 / 24
    let C := U - x ^ 6 / 720
    let D := x - x ^ 3 / 6 + x ^ 5 / 120
    (Real.sin (Real.pi / 12) < Real.pi / 12 ∧
      3 * (Real.sqrt 6 - Real.sqrt 2) < Real.pi ∧
      (3 * (Real.sqrt 6 - Real.sqrt 2)) ^ 2 = 36 * (2 - Real.sqrt 3) ∧
      36 * (2 - 17321 / 10000 : ℝ) < 36 * (2 - Real.sqrt 3) ∧
      (31 / 10 : ℝ) ^ 2 < 36 * (2 - 17321 / 10000) ∧
      31 / 10 < Real.pi) ∧
    2247 / 2753 < q ∧
    Real.cos x < U ∧ U = 8783 / 19683 ∧ (8783 / 19683 : ℝ) < 2247 / 5000 ∧
    2247 / 5000 < Real.cos Γ ∧ Real.cos Γ = q / (1 + q) ∧
    0 < Γ ∧ Γ < x ∧ x < Real.pi / 2 ∧
    0 < C ∧ C < Real.cos x ∧ 0 < Real.sin x ∧ Real.sin x < D ∧
    Real.cot x < Real.cot Γ ∧ C / D < Real.cot x ∧ C / D = 2121769 / 4288410 ∧
    2 * (31 / 10 - 10 / 9) * (2121769 / 4288410) < 2 * (Real.pi - Γ) * Real.cot Γ ∧
    2 * (31 / 10 - 10 / 9 : ℝ) * (2121769 / 4288410) = 379796651 / 192978450 ∧
    (5263 / 2753 : ℝ) < 379796651 / 192978450 ∧
    (5263 / 2753 : ℝ) = 3 - 4 / 3 * (2247 / 2753) ∧
    3 - 4 / 3 * q < 3 - 4 / 3 * (2247 / 2753) ∧
    3 - 2 * (Real.pi - Γ) * Real.cot Γ < 4 * q / 3) :=
  ⟨recurrence_growth, cell_ratio, endpoint_bound⟩

end BVE

