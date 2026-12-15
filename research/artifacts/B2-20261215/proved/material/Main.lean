import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open Set Filter MeasureTheory Topology
noncomputable section

namespace BVE

def Admissible (L a b : ℝ) (w : ℝ → ℝ) : Prop :=
  AEMeasurable w (volume.restrict (Ioo 0 L)) ∧
  ∀ᵐ x ∂volume.restrict (Ioo 0 L), a ≤ w x ∧ w x ≤ b

def Dirichlet (L : ℝ) (w : ℝ → ℝ) (μ : ℝ) : Prop :=
  ∃ u v : ℝ → ℝ, ContinuousOn u (Icc 0 L) ∧ ContinuousOn v (Icc 0 L) ∧
    u 0 = 0 ∧ u L = 0 ∧ (∃ x ∈ Ioo 0 L, u x ≠ 0) ∧
    ∀ x ∈ Icc 0 L, u x = (∫ t in (0 : ℝ)..x, v t) ∧
      v x = v 0 - μ * (∫ t in (0 : ℝ)..x, w t * u t)

def Spectrum (L : ℝ) (w : ℝ → ℝ) (E : ℕ → ℝ) : Prop :=
  StrictMono E ∧ ∀ μ, Dirichlet L w μ ↔ ∃ n, μ = E n

def ratio (E : ℕ → ℝ) (n : ℕ) : ℝ := E (n + 1) / E n

def Ratios (L a b : ℝ) : Set ℝ :=
  {r | ∃ w E, Admissible L a b w ∧ Spectrum L w E ∧ ∃ n, r = ratio E n}

axiom regular_growth : ∀ (L a b : ℝ) (w : ℝ → ℝ), 0 < L → 0 < a → a ≤ b →
    BVE.Admissible L a b w → ∃ E : ℕ → ℝ, BVE.Spectrum L w E ∧ (∀ n, 0 < E n) ∧
      ∃ c : ℝ, 0 < c ∧ Filter.Tendsto (fun n : ℕ => E n / ((n : ℝ) + 1)^2)
        Filter.atTop (nhds c)

private theorem compare_enum {L : ℝ} {w : ℝ → ℝ} {E F : ℕ → ℝ}
    (e : Spectrum L w E) (f : Spectrum L w F) (n : ℕ) : E n ≤ F n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    obtain ⟨m, eq⟩ := (e.2 (F n)).mp ((f.2 (F n)).mpr ⟨n, rfl⟩)
    rw [eq]
    apply e.1.monotone
    by_contra! lt
    exact (f.1 lt).not_ge (by rw [eq]; exact ih m lt)

private theorem successive (E : ℕ → ℝ) (pos : ∀ n, 0 < E n)
    (c : ℝ) (hc : 0 < c)
    (limit : Tendsto (fun n : ℕ => E n / ((n : ℝ) + 1)^2) atTop (𝓝 c)) :
    Tendsto (ratio E) atTop (𝓝 1) := by
  have next := limit.comp (tendsto_add_atTop_nat 1)
  have scale : Tendsto (fun n : ℕ => (1 + 1 / ((n : ℝ) + 1))^2) atTop (𝓝 1) := by
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))).pow 2
  have lim := (next.div limit hc.ne').mul scale
  rw [div_self hc.ne', one_mul] at lim
  refine lim.congr' (Eventually.of_forall ?_)
  intro n
  change E (n+1) / (((n+1 : ℕ) : ℝ) + 1)^2 / (E n / ((n : ℝ) + 1)^2) *
    (1 + 1 / ((n : ℝ) + 1))^2 = E (n+1) / E n
  rw [Nat.cast_add, Nat.cast_one]
  have hn := pos n
  field_simp

theorem b2 : ∀ (L a b : ℝ), 0 < L → 0 < a → a ≤ b →
    (∀ w : ℝ → ℝ, BVE.Admissible L a b w →
      (∃ E, BVE.Spectrum L w E) ∧
      ∀ E, BVE.Spectrum L w E →
        (∀ n, 1 < BVE.ratio E n) ∧ Filter.Tendsto (BVE.ratio E) Filter.atTop (nhds 1)) ∧
    IsGLB (BVE.Ratios L a b) 1 ∧ 1 ∉ BVE.Ratios L a b := by
  intro L a b hL ha hab
  have fixed : ∀ w : ℝ → ℝ, Admissible L a b w →
      (∃ E, Spectrum L w E) ∧ ∀ E, Spectrum L w E →
        (∀ n, 1 < ratio E n) ∧ Tendsto (ratio E) atTop (𝓝 1) := by
    intro w hw
    obtain ⟨F, f, pos, c, hc, hlim⟩ := regular_growth L a b w hL ha hab hw
    refine ⟨⟨F, f⟩, ?_⟩
    intro E e
    have he : E = F := funext fun n => le_antisymm (compare_enum e f n) (compare_enum f e n)
    rw [he]
    exact ⟨fun n => (one_lt_div (pos n)).mpr (f.1 (Nat.lt_succ_self n)),
      successive F pos c hc hlim⟩
  have lower : ∀ r ∈ Ratios L a b, 1 < r := by
    rintro _ ⟨w, E, hw, e, n, rfl⟩
    exact ((fixed w hw).2 E e).1 n
  have constant : Admissible L a b (fun _ => a) :=
    ⟨aemeasurable_const, Eventually.of_forall fun _ => ⟨le_rfl, hab⟩⟩
  obtain ⟨E, hE⟩ := (fixed _ constant).1
  refine ⟨fixed, ⟨fun r hr => (lower r hr).le, ?_⟩, fun h => (lt_irrefl _) (lower 1 h)⟩
  intro r hr
  exact ge_of_tendsto' ((fixed _ constant).2 E hE).2 fun n =>
    hr (show ratio E n ∈ Ratios L a b from ⟨_, E, constant, hE, n, rfl⟩)

end BVE
