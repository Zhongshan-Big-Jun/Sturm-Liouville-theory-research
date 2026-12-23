import Mathlib.Data.Complex.Basic
import Mathlib.RingTheory.Polynomial.DegreeLT
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

import Mathlib.RingTheory.Polynomial.ShiftedLegendre

namespace SL.Analysis
open Polynomial
noncomputable section

def shifted_legendre_real (N : ℕ) : Polynomial ℝ :=
  (Polynomial.shiftedLegendre N).map (Int.castRingHom ℝ)

def legendre_real (N : ℕ) : Polynomial ℝ :=
  (shifted_legendre_real N).comp (Polynomial.C (1 / 2 : ℝ) +
    Polynomial.C (-1 / 2 : ℝ) * Polynomial.X)

theorem shifted_legendre_real_eval_zero (N : ℕ) : (shifted_legendre_real N).eval 0 = 1 := by
  rw [← Polynomial.coeff_zero_eq_eval_zero]
  simp [shifted_legendre_real, Polynomial.coeff_shiftedLegendre]

theorem shifted_legendre_real_eval_symm (N : ℕ) (X : ℝ) :
    (shifted_legendre_real N).eval X =
      (-1 : ℝ) ^ N * (shifted_legendre_real N).eval (1 - X) := by
  have H := congrArg (fun P : Polynomial ℤ => (P.map (Int.castRingHom ℝ)).eval X)
    (Polynomial.neg_one_pow_mul_shiftedLegendre_comp_one_sub_X_eq N)
  simpa [shifted_legendre_real, Polynomial.map_comp] using H.symm

theorem legendre_real_eval (N : ℕ) (X : ℝ) :
    (legendre_real N).eval X = (shifted_legendre_real N).eval ((1 - X) / 2) := by
  rw [legendre_real, Polynomial.eval_comp]
  congr 1
  simp only [Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_mul, Polynomial.eval_X]
  ring

theorem legendre_real_eval_one (N : ℕ) : (legendre_real N).eval 1 = 1 := by
  rw [legendre_real_eval]
  norm_num
  exact shifted_legendre_real_eval_zero N

theorem legendre_real_eval_neg (N : ℕ) (X : ℝ) :
    (legendre_real N).eval (-X) = (-1 : ℝ) ^ N * (legendre_real N).eval X := by
  rw [legendre_real_eval, legendre_real_eval]
  have HA : (1 - -X) / 2 = (1 + X) / 2 := by ring
  have HB : 1 - (1 + X) / 2 = (1 - X) / 2 := by ring
  rw [HA]
  simpa only [HB] using shifted_legendre_real_eval_symm N ((1 + X) / 2)

theorem legendre_real_eval_neg_one (N : ℕ) : (legendre_real N).eval (-1) = (-1 : ℝ) ^ N := by
  calc
    _ = (-1 : ℝ) ^ N * (legendre_real N).eval 1 := legendre_real_eval_neg N 1
    _ = _ := by rw [legendre_real_eval_one, mul_one]

theorem legendre_real_zero : legendre_real 0 = 1 := by
  apply Polynomial.funext
  intro X
  simp [legendre_real, shifted_legendre_real, Polynomial.shiftedLegendre]

theorem legendre_real_one : legendre_real 1 = Polynomial.X := by
  apply Polynomial.funext
  intro X
  rw [legendre_real_eval]
  simp [shifted_legendre_real, Polynomial.shiftedLegendre, Finset.sum_range_succ]
  ring

theorem factorial_mul_shifted_legendre_real (N : ℕ) :
    Polynomial.C (N.factorial : ℝ) * shifted_legendre_real N =
      Polynomial.derivative^[N] ((Polynomial.X : Polynomial ℝ) ^ N * (1 - Polynomial.X) ^ N) := by
  have H := congrArg (Polynomial.map (Int.castRingHom ℝ))
    (Polynomial.factorial_mul_shiftedLegendre_eq N)
  rw [← Polynomial.iterate_derivative_map] at H
  have HCast : (Int.castRingHom ℝ) (N.factorial : ℤ) = (N.factorial : ℝ) := by
    change ((N.factorial : ℤ) : ℝ) = (N.factorial : ℝ)
    norm_cast
  simpa only [shifted_legendre_real, Polynomial.map_mul, Polynomial.map_pow,
    Polynomial.map_sub, Polynomial.map_one, Polynomial.map_X, Polynomial.map_natCast,
    ← Polynomial.C_eq_natCast, Polynomial.map_C, HCast] using H

theorem iterate_derivative_comp_affine (P : Polynomial ℝ) (A B : ℝ) (N : ℕ) :
    Polynomial.derivative^[N] (P.comp (Polynomial.C A + Polynomial.C B * Polynomial.X)) =
      Polynomial.C (B ^ N) *
        (Polynomial.derivative^[N] P).comp (Polynomial.C A + Polynomial.C B * Polynomial.X) := by
  induction N with
  | zero => simp
  | succ N IH =>
    rw [Function.iterate_succ_apply', IH, Polynomial.derivative_C_mul, Polynomial.derivative_comp]
    simp only [Polynomial.derivative_add, Polynomial.derivative_C,
      Polynomial.derivative_C_mul, Polynomial.derivative_X, zero_add, mul_one]
    rw [Function.iterate_succ_apply', pow_succ, Polynomial.C_mul]
    ring

/-- Standard [-1,1] Rodrigues normalization, with the P1=X convention. -/
theorem legendre_real_rodrigues (N : ℕ) :
    Polynomial.C ((2 : ℝ) ^ N * N.factorial) * legendre_real N =
      Polynomial.derivative^[N] (((Polynomial.X : Polynomial ℝ) ^ 2 - 1) ^ N) := by
  let Q : Polynomial ℝ := Polynomial.C (1 / 2 : ℝ) + Polynomial.C (-1 / 2 : ℝ) * Polynomial.X
  let F : Polynomial ℝ := Polynomial.X ^ N * (1 - Polynomial.X) ^ N
  have HS : Polynomial.C (N.factorial : ℝ) * legendre_real N =
      (Polynomial.derivative^[N] F).comp Q := by
    have H := congrArg (fun P : Polynomial ℝ => P.comp Q) (factorial_mul_shifted_legendre_real N)
    simpa only [Polynomial.mul_comp, Polynomial.C_comp, legendre_real, Q, F] using H
  have HBase : Q * (1 - Q) =
      Polynomial.C (-1 / 4 : ℝ) * (Polynomial.X ^ 2 - 1) := by
    apply Polynomial.funext
    intro T
    simp only [Q, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_one,
      Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_pow]
    ring
  have HF : F.comp Q =
      Polynomial.C ((-1 / 4 : ℝ) ^ N) * (Polynomial.X ^ 2 - 1) ^ N := by
    dsimp only [F]
    rw [Polynomial.mul_comp, Polynomial.pow_comp, Polynomial.pow_comp,
      Polynomial.sub_comp, Polynomial.one_comp, Polynomial.X_comp, ← mul_pow,
      HBase, mul_pow, Polynomial.C_pow]
  have HA : Polynomial.C ((-1 / 4 : ℝ) ^ N) ≠ (0 : Polynomial ℝ) :=
    Polynomial.C_ne_zero.mpr (pow_ne_zero N (by norm_num))
  apply mul_left_cancel₀ HA
  calc
    _ = Polynomial.C ((-1 / 2 : ℝ) ^ N) * (Polynomial.C (N.factorial : ℝ) * legendre_real N) := by
      have HScalar : ((-1 / 4 : ℝ) ^ N) * ((2 : ℝ) ^ N * N.factorial) =
          ((-1 / 2 : ℝ) ^ N) * N.factorial := by
        rw [← mul_assoc, ← mul_pow]
        norm_num
      rw [← mul_assoc, ← Polynomial.C_mul, HScalar, Polynomial.C_mul, mul_assoc]
    _ = Polynomial.C ((-1 / 2 : ℝ) ^ N) * (Polynomial.derivative^[N] F).comp Q := by rw [HS]
    _ = Polynomial.derivative^[N] (F.comp Q) :=
      (iterate_derivative_comp_affine F (1 / 2) (-1 / 2) N).symm
    _ = _ := by rw [HF, Polynomial.iterate_derivative_C_mul]

theorem shifted_legendre_real_natDegree (N : ℕ) :
    (shifted_legendre_real N).natDegree = N := by
  rw [shifted_legendre_real, Polynomial.natDegree_map_eq_of_injective
    (Int.castRingHom ℝ).injective_int, Polynomial.natDegree_shiftedLegendre]

theorem shifted_legendre_real_leadingCoeff (N : ℕ) :
    (shifted_legendre_real N).leadingCoeff = (-1 : ℝ) ^ N * ((N + N).choose N : ℝ) := by
  rw [Polynomial.leadingCoeff, shifted_legendre_real_natDegree]
  simp [shifted_legendre_real, Polynomial.coeff_shiftedLegendre]

private theorem legendre_affine_natDegree :
    (Polynomial.C (1 / 2 : ℝ) + Polynomial.C (-1 / 2 : ℝ) * Polynomial.X).natDegree = 1 := by
  rw [Polynomial.natDegree_C_add, Polynomial.natDegree_C_mul (by norm_num), Polynomial.natDegree_X]

private theorem legendre_affine_leadingCoeff :
    (Polynomial.C (1 / 2 : ℝ) + Polynomial.C (-1 / 2 : ℝ) * Polynomial.X).leadingCoeff = -1 / 2 := by
  rw [Polynomial.leadingCoeff, legendre_affine_natDegree]
  simp

theorem legendre_real_natDegree (N : ℕ) : (legendre_real N).natDegree = N := by
  rw [legendre_real, Polynomial.natDegree_comp, shifted_legendre_real_natDegree,
    legendre_affine_natDegree, mul_one]

theorem legendre_real_ne_zero (N : ℕ) : legendre_real N ≠ 0 := by
  intro H
  have HE := legendre_real_eval_one N
  rw [H, Polynomial.eval_zero] at HE
  norm_num at HE

/-- The classical positive leading coefficient, including degree zero. -/
theorem legendre_real_leadingCoeff (N : ℕ) :
    (legendre_real N).leadingCoeff = ((N + N).choose N : ℝ) / (2 : ℝ) ^ N := by
  rw [legendre_real, Polynomial.leadingCoeff_comp (by rw [legendre_affine_natDegree]; decide),
    shifted_legendre_real_leadingCoeff, legendre_affine_leadingCoeff,
    shifted_legendre_real_natDegree]
  have HS : (-1 : ℝ) ^ N * (-1 / 2 : ℝ) ^ N = (1 / 2 : ℝ) ^ N := by
    rw [← mul_pow]
    norm_num
  calc
    _ = ((N + N).choose N : ℝ) * ((-1 : ℝ) ^ N * (-1 / 2 : ℝ) ^ N) := by ring
    _ = ((N + N).choose N : ℝ) / (2 : ℝ) ^ N := by rw [HS, div_pow, one_pow, mul_one_div]

theorem legendre_real_leadingCoeff_pos (N : ℕ) : 0 < (legendre_real N).leadingCoeff := by
  rw [legendre_real_leadingCoeff]
  apply div_pos
  · exact_mod_cast Nat.choose_pos (show N ≤ N + N by omega)
  · positivity

theorem legendre_real_degree (N : ℕ) : (legendre_real N).degree = N := by
  rw [Polynomial.degree_eq_natDegree (legendre_real_ne_zero N), legendre_real_natDegree]

end
end SL.Analysis
