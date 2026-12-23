import SL.Analysis.LegendreNormalization
import SL.Analysis.LegendrePolynomialBasis

namespace SL.Analysis
open Polynomial
noncomputable section

def legendre_integral_functional (N : ℕ) : Polynomial ℝ →ₗ[ℝ] ℝ where
  toFun P := polynomial_interval_integral (P * legendre_real N)
  map_add' P Q := by rw [add_mul, polynomial_interval_integral_add]
  map_smul' A P := by
    change polynomial_interval_integral ((A • P) * legendre_real N) =
      A * polynomial_interval_integral (P * legendre_real N)
    rw [Polynomial.smul_eq_C_mul, mul_assoc, polynomial_interval_integral_C_mul]

theorem legendre_integral_functional_eq (N : ℕ) :
    legendre_integral_functional N =
      (2 / (2 * (N : ℝ) + 1)) • legendre_real_polynomial_basis.coord N := by
  apply legendre_real_polynomial_basis.ext
  intro M
  change polynomial_interval_integral
      (legendre_real_polynomial_basis M * legendre_real N) =
    (2 / (2 * (N : ℝ) + 1)) * legendre_real_polynomial_basis.repr
      (legendre_real_polynomial_basis M) N
  rw [legendre_real_polynomial_basis_apply, ← legendre_real_polynomial_basis_apply M,
    Module.Basis.repr_self_apply, legendre_real_polynomial_basis_apply]
  by_cases HM : M = N
  · subst M
    simp only [ite_true, mul_one, legendre_real_integral_sq]
  · simp only [HM, ite_false, mul_zero]
    exact legendre_real_integral_orthogonal M N (Ne.symm HM)

theorem legendre_real_repr_integral (P : Polynomial ℝ) (N : ℕ) :
    legendre_real_polynomial_basis.repr P N * (2 / (2 * (N : ℝ) + 1)) =
      polynomial_interval_integral (P * legendre_real N) := by
  have H := congrArg (fun L : Polynomial ℝ →ₗ[ℝ] ℝ => L P)
    (legendre_integral_functional_eq N)
  simpa only [legendre_integral_functional, LinearMap.coe_mk, AddHom.coe_mk,
    LinearMap.smul_apply, Module.Basis.coord_apply, smul_eq_mul, mul_comm] using H.symm

/-- Degree, all lower polynomial moments, and the leading coefficient uniquely characterize Pn. -/
theorem legendre_real_characterization (P : Polynomial ℝ) (N : ℕ) (A : ℝ)
    (HP : P.degree ≤ N)
    (HOrthogonal : ∀ Q : Polynomial ℝ, Q.degree < N →
      polynomial_interval_integral (P * Q) = 0)
    (HCoeff : P.coeff N = A * (legendre_real N).leadingCoeff) :
    P = Polynomial.C A * legendre_real N := by
  classical
  let B := legendre_real_polynomial_basis.repr P N
  have HCoord : ∀ K : ℕ, K ≠ N → legendre_real_polynomial_basis.repr P K = 0 := by
    intro K HKN
    have HIntegral : polynomial_interval_integral (P * legendre_real K) = 0 := by
      rcases lt_or_gt_of_ne HKN with HK | HK
      · apply HOrthogonal
        rw [legendre_real_degree]
        exact_mod_cast HK
      · rw [mul_comm]
        apply legendre_real_integral_mul_lower
        exact HP.trans_lt (by exact_mod_cast HK)
    have HZero : legendre_real_polynomial_basis.repr P K *
        (2 / (2 * (K : ℝ) + 1)) = 0 := by
      rw [legendre_real_repr_integral, HIntegral]
    exact (mul_eq_zero.mp HZero).resolve_right (div_ne_zero (by norm_num) (by positivity))
  have HReconstruction : P = B • legendre_real N := by
    apply legendre_real_polynomial_basis.repr.injective
    rw [map_smul, ← legendre_real_polynomial_basis_apply N, Module.Basis.repr_self]
    apply Finsupp.ext
    intro K
    by_cases HK : K = N
    · subst K
      simp [B]
    · simp [Ne.symm HK, HCoord K HK]
  have HB : B = A := by
    apply mul_right_cancel₀ (legendre_real_leadingCoeff_pos N).ne'
    calc
      _ = P.coeff N := by
        rw [HReconstruction, Polynomial.coeff_smul]
        simpa only [legendre_real_natDegree, smul_eq_mul] using
          congrArg (fun T : ℝ => B * T) (Polynomial.coeff_natDegree (p := legendre_real N)).symm
      _ = _ := HCoeff
  rw [HReconstruction, HB, Polynomial.smul_eq_C_mul]

theorem legendre_difference_endpoints (N : ℕ) :
    (legendre_real (N + 2) - legendre_real N).eval 1 = 0 ∧
      (legendre_real (N + 2) - legendre_real N).eval (-1) = 0 := by
  simp only [Polynomial.eval_sub, legendre_real_eval_one, sub_self, legendre_real_eval_neg_one]
  norm_num [pow_add]

/-- The same-parity difference has exactly the next Legendre derivative. -/
theorem legendre_real_difference_derivative (N : ℕ) :
    (legendre_real (N + 2) - legendre_real N).derivative =
      Polynomial.C (2 * (N : ℝ) + 3) * legendre_real (N + 1) := by
  apply legendre_real_characterization _ (N + 1) (2 * (N : ℝ) + 3)
  · apply (Polynomial.degree_le_iff_coeff_zero _ _).mpr
    intro K HK
    have HK' : N + 1 < K := by exact_mod_cast HK
    rw [Polynomial.derivative_sub, Polynomial.coeff_sub, Polynomial.coeff_derivative,
      Polynomial.coeff_derivative,
      Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [legendre_real_natDegree]; omega),
      Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [legendre_real_natDegree]; omega)]
    simp
  · intro Q HQ
    have HQD : Q.derivative.degree < N := by
      apply (Polynomial.degree_lt_iff_coeff_zero _ _).mpr
      intro K HK
      rw [Polynomial.coeff_derivative,
        Polynomial.coeff_eq_zero_of_degree_lt (HQ.trans_le (by exact_mod_cast (Nat.add_le_add_right HK 1))),
        zero_mul]
    rw [polynomial_interval_integral_derivative_mul,
      (legendre_difference_endpoints N).1, (legendre_difference_endpoints N).2,
      zero_mul, zero_mul, sub_zero, zero_sub, sub_mul, polynomial_interval_integral_sub,
      legendre_real_integral_mul_lower (N + 2) Q.derivative
        (HQD.trans_le (by exact_mod_cast (show N ≤ N + 2 by omega))),
      legendre_real_integral_mul_lower N Q.derivative HQD]
    simp
  · rw [Polynomial.derivative_sub, Polynomial.coeff_sub, Polynomial.coeff_derivative,
      Polynomial.coeff_derivative]
    have HLow : (legendre_real N).coeff (N + 1 + 1) = 0 :=
      Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [legendre_real_natDegree]; omega)
    have HTop : (legendre_real (N + 2)).coeff (N + 1 + 1) =
        (legendre_real (N + 2)).leadingCoeff := by
      simpa only [legendre_real_natDegree, Nat.add_assoc] using
        Polynomial.coeff_natDegree (p := legendre_real (N + 2))
    rw [HLow, zero_mul, sub_zero, HTop]
    calc
      _ = (((N + 1 : ℕ) : ℝ) + 1) * (legendre_real (N + 1 + 1)).leadingCoeff := by
        push_cast
        ring
      _ = (2 * ((N + 1 : ℕ) : ℝ) + 1) * (legendre_real (N + 1)).leadingCoeff :=
        legendre_real_leadingCoeff_recurrence (N + 1)
      _ = _ := by push_cast; ring

end
end SL.Analysis
