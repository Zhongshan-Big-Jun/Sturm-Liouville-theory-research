import SL.Analysis.LegendreRodrigues
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace SL.Analysis
open Polynomial MeasureTheory
noncomputable section

private theorem polynomial_eval_continuous (P : Polynomial ℝ) :
    Continuous (fun X : ℝ => P.eval X) :=
  continuous_iff_continuousAt.mpr (fun X => (P.hasDerivAt X).continuousAt)

def polynomial_interval_integral (P : Polynomial ℝ) : ℝ :=
  ∫ X in (-1 : ℝ)..1, P.eval X

theorem polynomial_interval_integral_add (P Q : Polynomial ℝ) :
    polynomial_interval_integral (P + Q) =
      polynomial_interval_integral P + polynomial_interval_integral Q := by
  unfold polynomial_interval_integral
  simp only [Polynomial.eval_add]
  exact intervalIntegral.integral_add ((polynomial_eval_continuous P).intervalIntegrable _ _)
    ((polynomial_eval_continuous Q).intervalIntegrable _ _)

theorem polynomial_interval_integral_C_mul (A : ℝ) (P : Polynomial ℝ) :
    polynomial_interval_integral (Polynomial.C A * P) = A * polynomial_interval_integral P := by
  unfold polynomial_interval_integral
  simp only [Polynomial.eval_mul, Polynomial.eval_C]
  exact intervalIntegral.integral_const_mul A _

theorem polynomial_interval_integral_derivative (P : Polynomial ℝ) :
    polynomial_interval_integral P.derivative = P.eval 1 - P.eval (-1) :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun X _ => P.hasDerivAt X)
    ((polynomial_eval_continuous P.derivative).intervalIntegrable _ _)

theorem polynomial_interval_integral_derivative_mul (P Q : Polynomial ℝ) :
    polynomial_interval_integral (P.derivative * Q) =
      P.eval 1 * Q.eval 1 - P.eval (-1) * Q.eval (-1) -
        polynomial_interval_integral (P * Q.derivative) := by
  have H := polynomial_interval_integral_derivative (P * Q)
  rw [Polynomial.derivative_mul, polynomial_interval_integral_add] at H
  simp only [Polynomial.eval_mul] at H
  linarith

/-- Repeated integration by parts, with all actual endpoint terms discharged. -/
theorem polynomial_interval_integral_iterate_derivative_mul (P Q : Polynomial ℝ) (N : ℕ)
    (HP : ∀ J < N, (Polynomial.derivative^[J] P).eval 1 = 0 ∧
      (Polynomial.derivative^[J] P).eval (-1) = 0) :
    polynomial_interval_integral (Polynomial.derivative^[N] P * Q) =
      (-1 : ℝ) ^ N * polynomial_interval_integral (P * Polynomial.derivative^[N] Q) := by
  induction N generalizing Q with
  | zero => simp
  | succ N IH =>
    rw [Function.iterate_succ_apply', polynomial_interval_integral_derivative_mul,
      (HP N (by omega)).1, (HP N (by omega)).2]
    simp only [zero_mul, sub_zero, zero_sub]
    have HNext := IH Q.derivative (fun J HJ => HP J (by omega))
    rw [HNext, ← Function.iterate_succ_apply, pow_succ]
    ring

theorem rodrigues_kernel_derivative_eval_zero (N J : ℕ) (HJ : J < N)
    (X : ℝ) (HX : X ^ 2 = 1) :
    (Polynomial.derivative^[J] (((Polynomial.X : Polynomial ℝ) ^ 2 - 1) ^ N)).eval X = 0 := by
  obtain ⟨Q, HQ⟩ := Polynomial.pow_sub_dvd_iterate_derivative_pow
    ((Polynomial.X : Polynomial ℝ) ^ 2 - 1) N J
  rw [HQ, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_sub,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, HX, sub_self,
    zero_pow (by omega), zero_mul]

/-- Rodrigues proves orthogonality against every lower-degree polynomial. -/
theorem legendre_real_integral_mul_lower (N : ℕ) (Q : Polynomial ℝ) (HQ : Q.degree < N) :
    polynomial_interval_integral (legendre_real N * Q) = 0 := by
  have HD : polynomial_interval_integral
      (Polynomial.derivative^[N] (((Polynomial.X : Polynomial ℝ) ^ 2 - 1) ^ N) * Q) = 0 := by
    rw [polynomial_interval_integral_iterate_derivative_mul _ Q N (fun J HJ =>
      ⟨rodrigues_kernel_derivative_eval_zero N J HJ 1 (by norm_num),
        rodrigues_kernel_derivative_eval_zero N J HJ (-1) (by norm_num)⟩),
      Polynomial.iterate_derivative_eq_zero_of_degree_lt HQ, mul_zero]
    simp [polynomial_interval_integral]
  have H := congrArg (fun P : Polynomial ℝ => polynomial_interval_integral (P * Q))
    (legendre_real_rodrigues N)
  rw [mul_assoc, polynomial_interval_integral_C_mul, HD] at H
  exact (mul_eq_zero.mp H).resolve_left (mul_ne_zero (pow_ne_zero N (by norm_num))
    (by exact_mod_cast Nat.factorial_ne_zero N))

theorem legendre_real_integral_mul_of_lt (N M : ℕ) (HM : M < N) :
    polynomial_interval_integral (legendre_real N * legendre_real M) = 0 := by
  apply legendre_real_integral_mul_lower
  rw [legendre_real_degree]
  exact_mod_cast HM

theorem legendre_real_integral_orthogonal (N M : ℕ) (HM : M ≠ N) :
    polynomial_interval_integral (legendre_real N * legendre_real M) = 0 := by
  rcases lt_or_gt_of_ne HM with H | H
  · exact legendre_real_integral_mul_of_lt N M H
  · rw [mul_comm]
    exact legendre_real_integral_mul_of_lt M N H

end
end SL.Analysis
