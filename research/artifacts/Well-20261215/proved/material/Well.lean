import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
open Set Filter MeasureTheory Topology Real
noncomputable section

namespace BVE.Well

def Dirichlet (L : ℝ) (w : ℝ → ℝ) (μ : ℝ) : Prop :=
  ∃ u v : ℝ → ℝ, ContinuousOn u (Icc 0 L) ∧ ContinuousOn v (Icc 0 L) ∧
    u 0 = 0 ∧ u L = 0 ∧ (∃ x ∈ Ioo 0 L, u x ≠ 0) ∧
    ∀ x ∈ Icc 0 L, u x = (∫ t in (0 : ℝ)..x, v t) ∧
      v x = v 0 - μ * (∫ t in (0 : ℝ)..x, w t * u t)

def Spectrum (L : ℝ) (w : ℝ → ℝ) (E : ℕ → ℝ) : Prop :=
  StrictMono E ∧ ∀ μ, Dirichlet L w μ ↔ ∃ n, μ = E n

def C (k : ℝ) (x : ℝ) : ℝ := Real.cos (2 * k * Real.pi * x)

def direction (x : ℝ) : ℝ := C 1 x - (1 / 8 : ℝ) * C 2 x

def density (s x : ℝ) : ℝ := 1 + s * direction x

def IsWell (w : ℝ → ℝ) : Prop :=
  ContDiff ℝ ⊤ w ∧ (∀ x ∈ Icc (0 : ℝ) 1, (1:ℝ)/2 < w x ∧ w x < (3:ℝ)/2 ∧ w (1-x) = w x) ∧
  StrictAntiOn w (Icc 0 (1/2)) ∧ StrictMonoOn w (Icc (1/2) 1)

axiom regular_first_variation : ∀ h : ℝ → ℝ, Continuous h →
    ∃ E : ℝ → ℕ → ℝ, (∀ᶠ s in 𝓝 (0 : ℝ), Spectrum 1 (fun x => 1 + s * h x) (E s)) ∧
      ∀ n : ℕ, E 0 n = (((n : ℝ)+1) * Real.pi)^2 ∧
        HasDerivAt (fun s => E s n)
          (-(E 0 n) * (∫ x in (0 : ℝ)..1,
            h x * (2 * Real.sin (((n : ℝ)+1) * Real.pi * x)^2))) 0

private theorem compare_enum {L : ℝ} {w : ℝ → ℝ} {E F : ℕ → ℝ}
    (e : Spectrum L w E) (f : Spectrum L w F) (n : ℕ) : E n ≤ F n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    obtain ⟨m, eq⟩ := (e.2 (F n)).mp ((f.2 (F n)).mpr ⟨n, rfl⟩)
    rw [eq]
    apply e.1.monotone
    by_contra! lt
    exact (f.1 lt).not_ge (by rw [eq]; exact ih m lt)

private theorem wave (x : ℝ) : C 2 x = 2 * (C 1 x)^2 - 1 := by
  unfold C
  rw [show (2:ℝ) * 2 * π * x = 2 * (2 * 1 * π * x) by ring, Real.cos_two_mul]

private theorem mirror (x : ℝ) : direction (1 - x) = direction x := by
  have he : C 1 (1-x) = C 1 x := by
    unfold C
    rw [show (2:ℝ) * 1 * π * (1-x) = 2 * π - (2 * 1 * π * x) by ring, Real.cos_two_pi_sub]
  unfold direction
  rw [wave, wave x, he]

private theorem left_half : StrictAntiOn direction (Icc 0 (1/2)) := by
  intro x hx y hy hxy
  have h : ∀ t ∈ Icc (0:ℝ) (1/2), 2 * 1 * π * t ∈ Icc (0:ℝ) π := by
    intro t ht
    constructor
    · exact mul_nonneg (by positivity) ht.1
    · nlinarith [mul_le_mul_of_nonneg_left ht.2 Real.pi_pos.le]
  have hc : C 1 y < C 1 x :=
    Real.strictAntiOn_cos (h x hx) (h y hy) (mul_lt_mul_of_pos_left hxy (by positivity))
  have u : 0 < 1 - (C 1 x + C 1 y) / 4 := by
    have hu : C 1 x ≤ 1 := Real.cos_le_one _
    linarith
  unfold direction
  rw [wave, wave x]
  nlinarith [mul_pos (sub_pos.mpr hc) u]

private theorem shape (s : ℝ) (hs : 0 < s) (hb : s < 4/9) : IsWell (density s) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold density direction C
    fun_prop
  · intro x _
    have ax : -1 ≤ C 1 x := Real.neg_one_le_cos _
    have bx : C 1 x ≤ 1 := Real.cos_le_one _
    have ay : -1 ≤ C 2 x := Real.neg_one_le_cos _
    have by' : C 2 x ≤ 1 := Real.cos_le_one _
    unfold density
    rw [mirror]
    refine ⟨?_, ?_, rfl⟩
    · have lo : -(9:ℝ)/8 ≤ direction x := by unfold direction; linarith
      nlinarith [mul_le_mul_of_nonneg_left lo hs.le]
    · have hi : direction x ≤ (9:ℝ)/8 := by unfold direction; linarith
      nlinarith [mul_le_mul_of_nonneg_left hi hs.le]
  · intro x hx y hy hxy
    exact add_lt_add_right (mul_lt_mul_of_pos_left (left_half hx hy hxy) hs) _
  · intro x hx y hy hxy
    have flip : ∀ z ∈ Icc (1/2:ℝ) 1, 1-z ∈ Icc (0:ℝ) (1/2) := by
      intro z hz
      constructor <;> linarith [hz.1,hz.2]
    have he := left_half (flip y hy) (flip x hx) (by linarith)
    rw [mirror, mirror] at he
    exact add_lt_add_right (mul_lt_mul_of_pos_left he hs) _

private theorem mean (k : ℕ) (p : k ≠ 0) : (∫ x in (0:ℝ)..1, C k x) = 0 := by
  have hn : (2:ℝ) * k * π ≠ 0 := by positivity
  unfold C
  rw [intervalIntegral.integral_comp_mul_left Real.cos hn, integral_cos, mul_zero, mul_one]
  have hh := Real.sin_nat_mul_pi (2*k)
  push_cast at hh
  rw [hh, Real.sin_zero, sub_zero, smul_zero]

private theorem mode (m n : ℝ) :
    (∫ x in (0:ℝ)..1, C m x * (2 * Real.sin (n * π * x)^2)) =
    (∫ x in (0:ℝ)..1, C m x) -
      (1/2 : ℝ) * ((∫ x in (0:ℝ)..1, C (n+m) x) + (∫ x in (0:ℝ)..1, C (n-m) x)) := by
  have id : (fun x => C m x * (2 * Real.sin (n * π * x)^2)) =
      fun x => C m x - (1/2 : ℝ) * (C (n+m) x + C (n-m) x) := by
    funext x
    unfold C
    rw [show 2*(n+m)*π*x = 2*(n*π*x) + 2*m*π*x by ring,
        show 2*(n-m)*π*x = 2*(n*π*x) - 2*m*π*x by ring,
        Real.cos_add, Real.cos_sub, Real.cos_two_mul_eq_one_sub]
    ring
  rw [id, intervalIntegral.integral_sub, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add] <;> apply Continuous.intervalIntegrable <;> unfold C <;> fun_prop

private theorem moment (n : ℝ) :
    (∫ x in (0:ℝ)..1, direction x * (2 * Real.sin (n * π * x)^2)) =
    ((∫ x in (0:ℝ)..1, C 1 x) - (1/2 : ℝ) * ((∫ x in (0:ℝ)..1, C (n+1) x) +
      (∫ x in (0:ℝ)..1, C (n-1) x))) - (1/8 : ℝ) *
    ((∫ x in (0:ℝ)..1, C 2 x) - (1/2 : ℝ) * ((∫ x in (0:ℝ)..1, C (n+2) x) +
      (∫ x in (0:ℝ)..1, C (n-2) x))) := by
  unfold direction
  simp_rw [sub_mul, mul_assoc (1/8:ℝ)]
  rw [intervalIntegral.integral_sub, intervalIntegral.integral_const_mul, mode, mode] <;>
    apply Continuous.intervalIntegrable <;> unfold C <;> fun_prop

private theorem moments :
    (∫ x in (0:ℝ)..1, direction x * (2 * Real.sin (2 * π * x)^2)) = 1 / 16 ∧
    (∫ x in (0:ℝ)..1, direction x * (2 * Real.sin (3 * π * x)^2)) = 0 := by
  have c0 : (∫ x in (0:ℝ)..1, C 0 x) = 1 := by simp [C]
  have c1 := mean 1 (by decide)
  have c2 := mean 2 (by decide)
  have c3 := mean 3 (by decide)
  have c4 := mean 4 (by decide)
  have c5 := mean 5 (by decide)
  norm_num at c1 c2 c3 c4 c5
  rw [moment, moment 3]
  norm_num [c0,c1,c2,c3,c4,c5]

theorem counterexample : ∀ᶠ s in 𝓝[>] (0 : ℝ), IsWell (density s) ∧
    (∃ E, Spectrum 1 (density s) E) ∧
    ∀ E, Spectrum 1 (density s) E → (9:ℝ)/4 < E 2 / E 1 := by
  obtain ⟨E,he,h⟩ := regular_first_variation direction (by unfold direction C; fun_prop)
  obtain ⟨a,da⟩ := h 1
  obtain ⟨b,db⟩ := h 2
  norm_num at a b da db
  rw [moments.1] at da
  rw [moments.2] at db
  have deriv := (db.const_mul 4).sub (da.const_mul 9)
  have pos : 0 < 4 * -(E 0 2 * 0) - 9 * -(E 0 1 * (1/16)) := by
    rw [a]
    nlinarith [Real.pi_pos, sq_pos_of_pos Real.pi_pos]
  have inc := (hasDerivAt_iff_tendsto_slope_left_right.mp deriv).2.eventually
    (lt_mem_nhds pos)
  have base : 4 * E 0 2 - 9 * E 0 1 = 0 := by rw [a,b]; ring
  have den : ∀ᶠ s in 𝓝 (0:ℝ), 0 < E s 1 :=
    da.continuousAt.eventually (lt_mem_nhds (show 0 < E 0 1 by rw [a]; positivity))
  have small : ∀ᶠ s in 𝓝 (0:ℝ), s < 4/9 := gt_mem_nhds (by norm_num)
  filter_upwards [inc, he.filter_mono nhdsWithin_le_nhds, den.filter_mono nhdsWithin_le_nhds,
    small.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with s hs sp dp hb hp
  change 0 < s at hp
  refine ⟨shape s hp hb, ⟨E s, sp⟩, ?_⟩
  intro F hf
  have eq : F = E s := funext fun n =>
    le_antisymm (compare_enum hf sp n) (compare_enum sp hf n)
  rw [eq, lt_div_iff₀ dp]
  rw [slope_def_field] at hs
  change 0 < ((4 * E s 2 - 9 * E s 1) - (4 * E 0 2 - 9 * E 0 1)) / (s - 0) at hs
  rw [base, sub_zero, sub_zero, lt_div_iff₀ hp] at hs
  linarith

end BVE.Well
