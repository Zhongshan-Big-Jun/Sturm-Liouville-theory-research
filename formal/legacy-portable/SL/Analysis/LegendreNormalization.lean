import SL.Analysis.LegendreOrthogonality
import Mathlib.Data.Nat.Choose.Central

namespace SL.Analysis
open Polynomial MeasureTheory
noncomputable section

theorem polynomial_interval_integral_sub (P Q : Polynomial ℝ) :
    polynomial_interval_integral (P - Q) =
      polynomial_interval_integral P - polynomial_interval_integral Q := by
  unfold polynomial_interval_integral
  simp only [Polynomial.eval_sub]
  exact intervalIntegral.integral_sub
    ((continuous_iff_continuousAt.mpr (fun X => (P.hasDerivAt X).continuousAt)).intervalIntegrable _ _)
    ((continuous_iff_continuousAt.mpr (fun X => (Q.hasDerivAt X).continuousAt)).intervalIntegrable _ _)

theorem polynomial_iterate_derivative_natDegree (P : Polynomial ℝ) :
    Polynomial.derivative^[P.natDegree] P =
      Polynomial.C ((P.natDegree.factorial : ℝ) * P.leadingCoeff) := by
  apply Polynomial.ext
  intro K
  rw [Polynomial.coeff_iterate_derivative]
  by_cases HK : K = 0
  · subst K
    simp only [zero_add, Nat.descFactorial_self, nsmul_eq_mul,
      Polynomial.coeff_C, ite_true, Polynomial.coeff_natDegree]
  · have HZero : P.coeff (K + P.natDegree) = 0 :=
      Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
    simp [HZero, HK]

theorem legendre_real_highest_derivative (N : ℕ) :
    Polynomial.derivative^[N] (legendre_real N) =
      Polynomial.C ((N.factorial : ℝ) * (legendre_real N).leadingCoeff) := by
  simpa only [legendre_real_natDegree] using polynomial_iterate_derivative_natDegree (legendre_real N)

theorem legendre_real_leadingCoeff_recurrence (N : ℕ) :
    ((N : ℝ) + 1) * (legendre_real (N + 1)).leadingCoeff =
      (2 * (N : ℝ) + 1) * (legendre_real N).leadingCoeff := by
  have HNat : (N + 1) * ((N + 1 + (N + 1)).choose (N + 1)) =
      2 * (2 * N + 1) * ((N + N).choose N) := by
    simpa only [Nat.centralBinom, Nat.two_mul] using Nat.succ_mul_centralBinom_succ N
  have HReal : ((N : ℝ) + 1) * ((N + 1 + (N + 1)).choose (N + 1) : ℝ) =
      2 * (2 * (N : ℝ) + 1) * ((N + N).choose N : ℝ) := by exact_mod_cast HNat
  rw [legendre_real_leadingCoeff, legendre_real_leadingCoeff, pow_succ]
  have HTwo : (2 : ℝ) ^ N ≠ 0 := pow_ne_zero N (by norm_num)
  field_simp [HTwo]
  nlinarith [HReal]

def legendre_kernel (N : ℕ) : Polynomial ℝ := (1 - Polynomial.X ^ 2) ^ N

theorem legendre_kernel_derivative_recurrence (N : ℕ) :
    (Polynomial.X * legendre_kernel (N + 1)).derivative =
      Polynomial.C (2 * (N : ℝ) + 3) * legendre_kernel (N + 1) -
        Polynomial.C (2 * ((N : ℝ) + 1)) * legendre_kernel N := by
  dsimp only [legendre_kernel]
  rw [Polynomial.derivative_mul, Polynomial.derivative_X, one_mul,
    Polynomial.derivative_pow_succ, Polynomial.derivative_sub,
    Polynomial.derivative_one, Polynomial.derivative_X_pow]
  apply Polynomial.funext
  intro T
  simp [pow_succ]
  ring

/-- The kernel integral recurrence is obtained from the actual endpoint FTC. -/
theorem legendre_kernel_integral_recurrence (N : ℕ) :
    (2 * (N : ℝ) + 3) * polynomial_interval_integral (legendre_kernel (N + 1)) =
      2 * ((N : ℝ) + 1) * polynomial_interval_integral (legendre_kernel N) := by
  have H := polynomial_interval_integral_derivative (Polynomial.X * legendre_kernel (N + 1))
  rw [legendre_kernel_derivative_recurrence, polynomial_interval_integral_sub,
    polynomial_interval_integral_C_mul, polynomial_interval_integral_C_mul] at H
  simp [legendre_kernel] at H
  exact sub_eq_zero.mp H

theorem legendre_kernel_weighted_integral (N : ℕ) :
    (2 * (N : ℝ) + 1) * (legendre_real N).leadingCoeff *
      polynomial_interval_integral (legendre_kernel N) = (2 : ℝ) ^ (N + 1) := by
  induction N with
  | zero => norm_num [legendre_real_zero, legendre_kernel, polynomial_interval_integral]
  | succ N IH =>
    rw [Nat.cast_add, Nat.cast_one]
    have HC : 2 * ((N : ℝ) + 1) + 1 = 2 * (N : ℝ) + 3 := by ring
    rw [HC]
    calc
      _ = (legendre_real (N + 1)).leadingCoeff *
          ((2 * (N : ℝ) + 3) * polynomial_interval_integral (legendre_kernel (N + 1))) := by ring
      _ = (legendre_real (N + 1)).leadingCoeff *
          (2 * ((N : ℝ) + 1) * polynomial_interval_integral (legendre_kernel N)) := by
        rw [legendre_kernel_integral_recurrence]
      _ = 2 * (((N : ℝ) + 1) * (legendre_real (N + 1)).leadingCoeff *
          polynomial_interval_integral (legendre_kernel N)) := by ring
      _ = 2 * ((2 * (N : ℝ) + 1) * (legendre_real N).leadingCoeff *
          polynomial_interval_integral (legendre_kernel N)) := by
        rw [legendre_real_leadingCoeff_recurrence]
      _ = 2 * (2 : ℝ) ^ (N + 1) := by rw [IH]
      _ = (2 : ℝ) ^ (N + 1) * 2 := mul_comm _ _
      _ = _ := (pow_succ (2 : ℝ) (N + 1)).symm

theorem rodrigues_kernel_eq_legendre_kernel (N : ℕ) :
    ((Polynomial.X : Polynomial ℝ) ^ 2 - 1) ^ N =
      Polynomial.C ((-1 : ℝ) ^ N) * legendre_kernel N := by
  have H : ((Polynomial.X : Polynomial ℝ) ^ 2 - 1) =
      Polynomial.C (-1 : ℝ) * (1 - Polynomial.X ^ 2) := by simp
  rw [H, mul_pow, Polynomial.C_pow]
  rfl

theorem legendre_real_integral_sq_kernel (N : ℕ) :
    (2 : ℝ) ^ N * polynomial_interval_integral (legendre_real N * legendre_real N) =
      (legendre_real N).leadingCoeff * polynomial_interval_integral (legendre_kernel N) := by
  let K : Polynomial ℝ := (Polynomial.X ^ 2 - 1) ^ N
  have HD := polynomial_interval_integral_iterate_derivative_mul K (legendre_real N) N
    (fun J HJ => ⟨rodrigues_kernel_derivative_eval_zero N J HJ 1 (by norm_num),
      rodrigues_kernel_derivative_eval_zero N J HJ (-1) (by norm_num)⟩)
  have H := congrArg (fun P : Polynomial ℝ => polynomial_interval_integral (P * legendre_real N))
    (legendre_real_rodrigues N)
  rw [mul_assoc, polynomial_interval_integral_C_mul] at H
  change (2 : ℝ) ^ N * (N.factorial : ℝ) *
      polynomial_interval_integral (legendre_real N * legendre_real N) =
        polynomial_interval_integral (Polynomial.derivative^[N] K * legendre_real N) at H
  rw [HD, legendre_real_highest_derivative,
    mul_comm K (Polynomial.C ((N.factorial : ℝ) * (legendre_real N).leadingCoeff)),
    polynomial_interval_integral_C_mul] at H
  dsimp only [K] at H
  rw [rodrigues_kernel_eq_legendre_kernel, polynomial_interval_integral_C_mul] at H
  have HSign : (-1 : ℝ) ^ N * (-1 : ℝ) ^ N = 1 := by rw [← mul_pow]; norm_num
  apply mul_left_cancel₀ (show (N.factorial : ℝ) ≠ 0 by exact_mod_cast Nat.factorial_ne_zero N)
  calc
    _ = (2 : ℝ) ^ N * (N.factorial : ℝ) *
        polynomial_interval_integral (legendre_real N * legendre_real N) := by ring
    _ = (-1 : ℝ) ^ N * ((N.factorial : ℝ) * (legendre_real N).leadingCoeff *
        ((-1 : ℝ) ^ N * polynomial_interval_integral (legendre_kernel N))) := H
    _ = (N.factorial : ℝ) * ((legendre_real N).leadingCoeff *
        polynomial_interval_integral (legendre_kernel N)) * ((-1 : ℝ) ^ N * (-1 : ℝ) ^ N) := by ring
    _ = _ := by rw [HSign, mul_one]

/-- Exact standard Legendre square norm, all natural degrees including zero. -/
theorem legendre_real_integral_sq (N : ℕ) :
    polynomial_interval_integral (legendre_real N * legendre_real N) = 2 / (2 * (N : ℝ) + 1) := by
  have HNorm : (2 * (N : ℝ) + 1) *
      polynomial_interval_integral (legendre_real N * legendre_real N) = 2 := by
    apply mul_right_cancel₀ (show (2 : ℝ) ^ N ≠ 0 from pow_ne_zero N (by norm_num))
    calc
      _ = (2 * (N : ℝ) + 1) * ((2 : ℝ) ^ N *
          polynomial_interval_integral (legendre_real N * legendre_real N)) := by ring
      _ = (2 * (N : ℝ) + 1) * (legendre_real N).leadingCoeff *
          polynomial_interval_integral (legendre_kernel N) := by
        rw [legendre_real_integral_sq_kernel]; ring
      _ = (2 : ℝ) ^ (N + 1) := legendre_kernel_weighted_integral N
      _ = 2 * (2 : ℝ) ^ N := by rw [pow_succ]; ring
  apply (eq_div_iff (by positivity : 2 * (N : ℝ) + 1 ≠ 0)).mpr
  simpa only [mul_comm] using HNorm

end
end SL.Analysis
