import SL.Analysis.LegendreRodrigues
import Mathlib.Algebra.Polynomial.Sequence

namespace SL.Analysis
open Polynomial
noncomputable section

def legendre_real_sequence : Polynomial.Sequence ℝ where
  elems' := legendre_real
  degree_eq' := legendre_real_degree

def legendre_real_polynomial_basis : Module.Basis ℕ ℝ (Polynomial ℝ) :=
  legendre_real_sequence.basis (fun N =>
    isUnit_iff_ne_zero.mpr (legendre_real_leadingCoeff_pos N).ne')

theorem legendre_real_polynomial_basis_apply (N : ℕ) :
    legendre_real_polynomial_basis N = legendre_real N :=
  Polynomial.Sequence.basis_eq_self _ _ N

theorem legendre_real_polynomial_linearIndependent : LinearIndependent ℝ legendre_real :=
  legendre_real_sequence.linearIndependent

theorem legendre_real_polynomial_span :
    Submodule.span ℝ (Set.range legendre_real) = ⊤ :=
  legendre_real_sequence.span (fun N =>
    isUnit_iff_ne_zero.mpr (legendre_real_leadingCoeff_pos N).ne')

theorem legendre_real_polynomial_span_degreeLT (M : ℕ) :
    Submodule.span ℝ (legendre_real '' Set.Iio M) = Polynomial.degreeLT ℝ M :=
  legendre_real_sequence.span_degreeLT (fun N _ =>
    isUnit_iff_ne_zero.mpr (legendre_real_leadingCoeff_pos N).ne')

def legendre_complex (N : ℕ) : Polynomial ℂ := (legendre_real N).map Complex.ofRealHom

theorem legendre_complex_degree (N : ℕ) : (legendre_complex N).degree = N := by
  rw [legendre_complex, Polynomial.degree_map_eq_of_injective Complex.ofRealHom.injective,
    legendre_real_degree]

def legendre_complex_sequence : Polynomial.Sequence ℂ where
  elems' := legendre_complex
  degree_eq' := legendre_complex_degree

def legendre_complex_polynomial_basis : Module.Basis ℕ ℂ (Polynomial ℂ) :=
  legendre_complex_sequence.basis (fun N =>
    isUnit_iff_ne_zero.mpr (Polynomial.leadingCoeff_ne_zero.mpr (legendre_complex_sequence.ne_zero N)))

theorem legendre_complex_polynomial_basis_apply (N : ℕ) :
    legendre_complex_polynomial_basis N = legendre_complex N :=
  Polynomial.Sequence.basis_eq_self _ _ N

theorem legendre_complex_polynomial_linearIndependent : LinearIndependent ℂ legendre_complex :=
  legendre_complex_sequence.linearIndependent

theorem legendre_complex_polynomial_span :
    Submodule.span ℂ (Set.range legendre_complex) = ⊤ :=
  legendre_complex_sequence.span (fun N =>
    isUnit_iff_ne_zero.mpr (Polynomial.leadingCoeff_ne_zero.mpr (legendre_complex_sequence.ne_zero N)))

theorem legendre_complex_polynomial_span_degreeLT (M : ℕ) :
    Submodule.span ℂ (legendre_complex '' Set.Iio M) = Polynomial.degreeLT ℂ M :=
  legendre_complex_sequence.span_degreeLT (fun N _ =>
    isUnit_iff_ne_zero.mpr (Polynomial.leadingCoeff_ne_zero.mpr (legendre_complex_sequence.ne_zero N)))

end
end SL.Analysis
