import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open MeasureTheory

namespace Independent56

/-- Inversion of the actual one-sided relative transport profile. -/
theorem relative_profile_tail {δ u D : ℝ} (hδ : 0 ≤ δ) (hD : 0 < D)
    (h : δ - D * Real.log (1 + δ / D) ≤ u) :
    δ ≤ u + Real.sqrt (2 * D * u) := by
  let y := Real.log (1 + δ / D)
  have hdiv : 0 ≤ δ / D := div_nonneg hδ hD.le
  have hy : 0 ≤ y := Real.log_nonneg (by linarith)
  have ex : Real.exp y = 1 + δ / D := Real.exp_log (by linarith)
  have q := Real.quadratic_le_exp_of_nonneg hy
  rw [ex] at q
  have q' := mul_le_mul_of_nonneg_left q hD.le
  have hd : D * (δ / D) = δ := by field_simp
  change δ - D * y ≤ u at h
  have hy2 : D * y^2 ≤ 2*u := by nlinarith
  have hu : 0 ≤ u := by nlinarith [mul_nonneg hD.le (sq_nonneg y)]
  have z : (D*y)^2 ≤ 2*D*u := by
    nlinarith [mul_le_mul_of_nonneg_left hy2 hD.le]
  have hz := Real.sq_sqrt (show 0 ≤ 2*D*u by positivity)
  have hpos := Real.sqrt_nonneg (2*D*u)
  have bound : D*y ≤ Real.sqrt (2*D*u) := by nlinarith
  linarith

/-- The renewal computation's square-root increment identity for a stationary
affine recursion. Equal expectations and the mixed-moment factorization are
explicit premises, so arbitrary models with these two properties are allowed. -/
theorem stationary_root_increment {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (V : Ω → ℝ) (c m ρ : ℝ) (hc : 0 < c) (hv : ∀ ω, 0 ≤ V ω)
    (h1 : Integrable (fun ω => Real.sqrt (c + V ω)) μ)
    (h2 : Integrable (fun ω => Real.sqrt (V ω)) μ)
    (hm : (∫ ω, Real.sqrt (c + V ω) ∂μ) = m)
    (hr : (∫ ω, Real.sqrt (V ω) ∂μ) = ρ*m) :
    (1-ρ)*m = ∫ ω, c/(Real.sqrt (c+V ω) + Real.sqrt (V ω)) ∂μ := by
  have eq (ω : Ω) : c/(Real.sqrt (c+V ω) + Real.sqrt (V ω)) =
      Real.sqrt (c+V ω) - Real.sqrt (V ω) := by
    have pos : 0 < c + V ω := add_pos_of_pos_of_nonneg hc (hv ω)
    have den := add_pos_of_pos_of_nonneg (Real.sqrt_pos.2 pos) (Real.sqrt_nonneg (V ω))
    apply (div_eq_iff den.ne').2
    nlinarith [Real.sq_sqrt pos.le, Real.sq_sqrt (hv ω)]
  simp_rw [eq]
  rw [integral_sub h1 h2, hm, hr]
  ring

#print axioms relative_profile_tail
#print axioms stationary_root_increment
end Independent56
