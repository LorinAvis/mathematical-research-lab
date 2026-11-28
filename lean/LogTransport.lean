import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Review55Log

/-- Relative loss pays the log-distance cost on either side of a strict crossing. -/
theorem log_crossing {y w t z : ℝ}
    (hw : 0 < w) (ht : 0 < t) (hyz : y ≤ z) (hwz : w ≤ z)
    (cross : (y ≤ t ∧ t < w) ∨ (w ≤ t ∧ t < y)) :
    1 - Real.exp (-|Real.log (w / t)|) ≤ (2 * z - y - w) / z := by
  have hz := lt_of_lt_of_le hw hwz
  have split : (2 * z - y - w) / z = 2 - y / z - w / z := by
    field_simp
  rw [split]
  have hwt : 0 < w / t := div_pos hw ht
  rcases cross with ⟨hy, ht'⟩ | ⟨hw', ht'⟩
  · have hlog := Real.log_nonneg ((one_le_div ht).mpr ht'.le)
    rw [abs_of_nonneg hlog, Real.exp_neg, Real.exp_log hwt, inv_div]
    have h₁ := (div_le_div_of_nonneg_right hy hz.le).trans
      (div_le_div_of_nonneg_left ht.le hw hwz)
    have h₂ := (div_le_one hz).mpr hwz
    linarith
  · have hlog := Real.log_nonpos hwt.le ((div_le_one ht).mpr hw')
    rw [abs_of_nonpos hlog, neg_neg, Real.exp_log hwt]
    have h₁ := div_le_div_of_nonneg_left hw.le ht (ht'.le.trans hyz)
    have h₂ := (div_le_one hz).mpr hyz
    linarith

/-- Concave scaling of the log-distance cost for every probability mass in [0,1]. -/
theorem cost_chord (x u : ℝ) (hu : 0 ≤ u) (hu' : u ≤ 1) :
    u * (1 - Real.exp (-x)) ≤ 1 - Real.exp (-(u*x)) := by
  have h := convexOn_exp.2 (Set.mem_univ (-x)) (Set.mem_univ (0 : ℝ))
    hu (sub_nonneg.mpr hu') (show u + (1-u) = 1 by ring)
  simp [smul_eq_mul] at h
  linarith

#print axioms log_crossing
#print axioms cost_chord

/-- The quadratic loss survives integration, including the cases u=0 and u=1. -/
theorem integrated_cost_chord (a u : ℝ) (hu : 0 ≤ u) (hu' : u ≤ 1) :
    u ^ 2 * (∫ x in (0 : ℝ)..(1 : ℝ), 1 - Real.exp (-(a*x))) ≤
    u * (∫ x in (0 : ℝ)..(1 : ℝ), 1 - Real.exp (-(u*(a*x)))) := by
  have f : Continuous (fun x : ℝ => u * (1 - Real.exp (-(a*x)))) :=
    continuous_const.mul (continuous_const.sub (Real.continuous_exp.comp
      (continuous_const.mul continuous_id).neg))
  have g : Continuous (fun x : ℝ => 1 - Real.exp (-(u*(a*x)))) :=
    continuous_const.sub (Real.continuous_exp.comp
      (continuous_const.mul (continuous_const.mul continuous_id)).neg)
  have h := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume)
    (show (0 : ℝ) ≤ 1 by norm_num)
    (f.intervalIntegrable 0 1) (g.intervalIntegrable 0 1)
    (fun x _ => cost_chord (a*x) u hu hu')
  rw [intervalIntegral.integral_const_mul] at h
  simpa only [pow_two, mul_assoc] using mul_le_mul_of_nonneg_left h hu

#print axioms integrated_cost_chord
end Review55Log
