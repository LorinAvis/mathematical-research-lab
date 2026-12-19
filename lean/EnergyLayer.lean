import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.MeasureTheory.Function.SpecialFunctions.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open MeasureTheory Filter

noncomputable section

namespace EnergyLayer

theorem cubic (B u : ℝ) (hB : 0 ≤ B) (hu : 0 ≤ u) :
    2 * u^2 * (B-u) ≤ (8/27:ℝ) * B^3 := by
  nlinarith only [mul_nonneg (sq_nonneg (3*u - 2*B)) (show 0 ≤ 6*u + 2*B by positivity)]

theorem cost_homogeneous (B u c : ℝ) (hu : 0 ≤ u) (hc : 0 ≤ c) (hcb : c ≤ B) :
    u^2 * min c (max 0 (B+c-2*u)) ≤ (8/27:ℝ) * B^2 * c := by
  have hb := hc.trans hcb
  rcases le_total (2*u) B with h | h
  · have hs : u^2 ≤ (8/27:ℝ) * B^2 := by
      nlinarith only [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ B + 2*u by positivity),
        sq_nonneg B]
    exact (mul_le_mul_of_nonneg_left (min_le_left _ _) (sq_nonneg u)).trans
      (mul_le_mul_of_nonneg_right hs hc)
  rcases le_or_gt (B+c-2*u) 0 with h0 | h0
  · rw [max_eq_left h0, min_eq_right hc, mul_zero]
    positivity
  have hb' : 0 < B := by linarith
  rw [max_eq_right h0.le]
  have hclip : B * min c (B+c-2*u) ≤ 2 * (B-u) * c := by
    refine (mul_le_mul_of_nonneg_left (min_le_right _ _) hb).trans ?_
    nlinarith only [mul_nonneg (sub_nonneg.mpr hcb) (sub_nonneg.mpr h)]
  apply le_of_mul_le_mul_left _ hb'
  nlinarith only [mul_le_mul_of_nonneg_left hclip (sq_nonneg u),
    mul_le_mul_of_nonneg_right (cubic B u hb hu) hc]

theorem cost_unit (u w : ℝ) (hu : 0 ≤ u) (hw : 0 ≤ w) (hw' : w ≤ 1) :
    u^2 * min w (max 0 (1+w-2*u)) ≤ (8/27:ℝ) * w := by
  simpa using cost_homogeneous 1 u w hu hw hw'

theorem cost_attained :
    (2/3:ℝ)^2 * min 1 (max 0 (1+1-2*(2/3:ℝ))) = (8/27:ℝ) * 1 := by
  norm_num [min_def, max_def]

def kernel (B t y c : ℝ) : ℝ :=
  2 * min c (max 0 (B+c-2*(t/y))) / y^2

theorem kernel_bound (B t y c : ℝ) (ht : 0 < t) (hy : 1 ≤ y)
    (hc : 0 ≤ c) (hcb : c ≤ B) :
    0 ≤ kernel B t y c ∧ kernel B t y c ≤ min 1 ((8/27:ℝ) * (B/t)^2) * (2*c) := by
  have hy' : 0 < y := by linarith
  have hx := cost_homogeneous B (t/y) c (by positivity) hc hcb
  let z := min c (max 0 (B+c-2*(t/y)))
  change (t/y)^2 * z ≤ _ at hx
  change 0 ≤ 2*z/y^2 ∧ 2*z/y^2 ≤ _
  have hz : 0 ≤ z := le_min hc (le_max_left _ _)
  refine ⟨by positivity, ?_⟩
  rw [min_mul_of_nonneg _ _ (show 0 ≤ 2*c by positivity), one_mul]
  apply le_min
  · apply (div_le_iff₀ (sq_pos_of_pos hy')).mpr
    have hz' : z ≤ c := min_le_left _ _
    nlinarith only [hz', mul_nonneg hc (show 0 ≤ y^2-1 by nlinarith)]
  · rw [div_pow, div_mul_eq_mul_div] at hx
    have hxy := (div_le_iff₀ (sq_pos_of_pos hy')).mp hx
    rw [div_pow, mul_div_assoc' (8/27:ℝ) (B^2) (t^2), div_mul_eq_mul_div]
    apply (div_le_div_iff₀ (sq_pos_of_pos hy') (sq_pos_of_pos ht)).mpr
    nlinarith only [hxy]

theorem layer_integral {ν : Measure ℝ} {K : ℝ → ℝ} {B t : ℝ}
    (ht : 0 < t) (hK : Integrable K ν)
    (ha : ∀ᵐ y ∂ν, 1 ≤ y ∧ 0 ≤ K y ∧ K y ≤ B)
    (hm : (∫ y, 2 * K y ∂ν) ≤ 1) :
    Integrable (fun y => kernel B t y (K y)) ν ∧
    0 ≤ (∫ y, kernel B t y (K y) ∂ν) ∧
    (∫ y, kernel B t y (K y) ∂ν) ≤ min 1 ((8/27:ℝ) * (B/t)^2) := by
  let M := min 1 ((8/27:ℝ) * (B/t)^2)
  have hM : 0 ≤ M := le_min zero_le_one (by positivity)
  have hmaj := (hK.const_mul (2:ℝ)).const_mul M
  have hc : ∀ᵐ y ∂ν, 0 ≤ kernel B t y (K y) ∧
      kernel B t y (K y) ≤ M * (2 * K y) := by
    filter_upwards [ha] with y h
    exact kernel_bound B t y (K y) ht h.1 h.2.1 h.2.2
  have hker : Integrable (fun y => kernel B t y (K y)) ν := by
    refine hmaj.mono' ?_ ?_
    · have h1 := hK.aemeasurable
      have h2 : AEMeasurable (fun y => t/y) ν := aemeasurable_const.div aemeasurable_id
      have h3 : AEMeasurable (fun y => B+K y-2*(t/y)) ν :=
        (aemeasurable_const.add h1).sub (aemeasurable_const.mul h2)
      have h4 : AEMeasurable (fun y : ℝ => y^2) ν := (measurable_id.pow_const 2).aemeasurable
      exact (aemeasurable_const.mul (h1.min (aemeasurable_const.max h3)) |>.div h4).aestronglyMeasurable
    · filter_upwards [hc] with y h
      change ‖kernel B t y (K y)‖ ≤ _
      rw [Real.norm_eq_abs, abs_of_nonneg h.1]
      exact h.2
  refine ⟨hker, integral_nonneg_of_ae (hc.mono fun _ h => h.1), ?_⟩
  refine (integral_mono_ae hker hmaj (hc.mono fun _ h => h.2)).trans ?_
  rw [integral_const_mul]
  exact (mul_le_mul_of_nonneg_left hm hM).trans (le_of_eq (mul_one M))

theorem tail_scale (k P t c : ℝ) (ht : 0 < t)
    (h : 0 ≤ k-t*P ∧ k-t*P ≤ c/t) :
    0 ≤ k/t-P ∧ k/t-P ≤ c/t^2 := by
  rw [show k/t-P = (k-t*P)/t by field_simp,
    show c/t^2 = (c/t)/t by rw [div_div, sq]]
  exact ⟨div_nonneg h.1 ht.le, div_le_div_of_nonneg_right h.2 ht.le⟩

theorem tail_twice (k P t : ℝ) (ht : 0 < t)
    (h : 0 ≤ k-t*P ∧ k-t*P ≤ 2*k/t) :
    0 ≤ k/t-P ∧ k/t-P ≤ 2*k/t^2 :=
  tail_scale k P t (2*k) ht h

end EnergyLayer
