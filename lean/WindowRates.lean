import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

import Mathlib.MeasureTheory.Integral.Bochner.Basic

open scoped BigOperators
open MeasureTheory Filter

namespace IndependentStage56

private theorem power_bound {x y a b : ℝ} {j : ℕ}
    (h : x ≤ y+a*j) (hab : (2 : ℝ)^a ≤ b) :
    (2 : ℝ)^x ≤ 2^y*b^j := by
  calc
    _ ≤ (2 : ℝ)^(y+a*j) := Real.rpow_le_rpow_of_exponent_le (by norm_num) h
    _ = 2^y*((2 : ℝ)^a)^j := by
      rw [Real.rpow_add (by norm_num), Real.rpow_mul (by norm_num), Real.rpow_natCast]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Real.rpow_nonneg (by norm_num) _) hab _) (Real.rpow_nonneg (by norm_num) _)

/-- Sum the actual shifted shallow and deep envelopes over all depths, and
include the rounding correction. beta is kept variable throughout. -/
theorem sum_conditional_rows (p q : ℕ → ℝ) (L c β A B C : ℝ)
    (hL : 0 < L) (hb : 2/5 ≤ β) (hb' : β ≤ 9/20)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hq : Summable q)
    (hsmall : ∀ d : ℕ, (d : ℝ) < L →
      |p d-q d| ≤ A*(2 : ℝ)^(-β*d+((d : ℝ)-L)/2))
    (hdeep : ∀ d : ℕ, L ≤ (d : ℝ) → |p d-q d| ≤ B*(2 : ℝ)^(-β*d))
    (hround : |(∑' d, q d)-(L+c)| ≤ C*(2 : ℝ)^(-L)) :
    |(∑' d, p d)-(L+c)| ≤ (32*A+5*B+C)*(2 : ℝ)^(-β*L) := by
  let D : ℕ := ⌈L⌉₊
  let scale := (2 : ℝ)^(-β*L)
  have hscale : 0 ≤ scale := Real.rpow_nonneg (by norm_num) _
  have hDlo : L ≤ (D : ℝ) := Nat.le_ceil _
  have hDhi : (D : ℝ)-1 < L := by
    have hD : 0 < D := Nat.ceil_pos.mpr hL
    have h := (Nat.lt_ceil.mp (show D-1 < D by omega) : ((D-1 : ℕ) : ℝ) < L)
    rwa [Nat.cast_sub (by omega : 1 ≤ D), Nat.cast_one] at h
  have g1 : (2 : ℝ)^(-(1/20 : ℝ)) ≤ 31/32 := by
    apply (pow_le_pow_iff_left₀ (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (20 : ℕ) ≠ 0)).mp
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have g2 : (2 : ℝ)^(-(2/5 : ℝ)) ≤ 4/5 := by
    apply (pow_le_pow_iff_left₀ (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (5 : ℕ) ≠ 0)).mp
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have hh (d : ℕ) (hd : d < D) :
      |p d-q d| ≤ (A*scale)*(31/32 : ℝ)^(D-1-d) := by
    have hdL : (d : ℝ) < L := Nat.lt_ceil.mp hd
    have hz : ((D-1-d : ℕ) : ℝ) = (D : ℝ)-1-(d : ℝ) := by
      rw [Nat.cast_sub (by omega : d ≤ D-1), Nat.cast_sub (by omega : 1 ≤ D), Nat.cast_one]
    have he : -β*(d : ℝ)+((d : ℝ)-L)/2 ≤ -β*L+(-(1/20 : ℝ))*((D-1-d : ℕ) : ℝ) := by
      rw [hz]
      nlinarith [mul_nonneg (sub_nonneg.mpr hb') (sub_nonneg.mpr hdL.le)]
    simpa [scale,mul_assoc] using (hsmall d hdL).trans (mul_le_mul_of_nonneg_left (power_bound he g1) hA)
  have hd (j : ℕ) : |p (j+D)-q (j+D)| ≤ (B*scale)*(4/5 : ℝ)^j := by
    have hpos : (0 : ℝ) ≤ β := by linarith
    have hL' : L ≤ ((j+D : ℕ) : ℝ) := by rw [Nat.cast_add]; linarith [Nat.cast_nonneg (α := ℝ) j]
    have he : -β*((j+D : ℕ) : ℝ) ≤ -β*L+(-(2/5 : ℝ))*(j : ℝ) := by
      rw [Nat.cast_add]
      nlinarith [mul_nonneg hpos (sub_nonneg.mpr hDlo),mul_nonneg (sub_nonneg.mpr hb) (Nat.cast_nonneg (α := ℝ) j)]
    simpa [scale,mul_assoc] using (hdeep (j+D) hL').trans (mul_le_mul_of_nonneg_left (power_bound he g2) hB)
  have geom (b : ℝ) (h0 : 0 ≤ b) (h1 : b < 1) (a : ℝ) :
      (∑' j : ℕ, a*b^j) = a*(1-b)⁻¹ := by rw [tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  have head : |∑ d ∈ Finset.range D, (p d-q d)| ≤ (A*scale)*32 := by
    calc
      _ ≤ ∑ d ∈ Finset.range D, |p d-q d| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ d ∈ Finset.range D, (A*scale)*(31/32 : ℝ)^(D-1-d) :=
        Finset.sum_le_sum (fun d h => hh d (Finset.mem_range.mp h))
      _ = ∑ d ∈ Finset.range D, (A*scale)*(31/32 : ℝ)^d :=
        Finset.sum_range_reflect (fun d => (A*scale)*(31/32 : ℝ)^d) D
      _ ≤ ∑' d : ℕ, (A*scale)*(31/32 : ℝ)^d := by
        apply ((summable_geometric_of_lt_one (by norm_num : 0 ≤ (31/32 : ℝ))
          (by norm_num : (31/32 : ℝ) < 1)).mul_left (A*scale)).sum_le_tsum
        intro n _
        positivity
      _ = _ := by rw [geom _ (by norm_num) (by norm_num)]; norm_num
  have gg := (summable_geometric_of_lt_one (by norm_num : 0 ≤ (4/5 : ℝ)) (by norm_num : (4/5 : ℝ) < 1)).mul_left (B*scale)
  have hsum : Summable (fun j => |p (j+D)-q (j+D)|) := Summable.of_nonneg_of_le (fun _ => abs_nonneg _) hd gg
  have tail : |∑' j, (p (j+D)-q (j+D))| ≤ (B*scale)*5 := by
    calc
      _ ≤ ∑' j, |p (j+D)-q (j+D)| := by
        simpa [Real.norm_eq_abs] using (norm_tsum_le_tsum_norm (f:=fun j => p (j+D)-q (j+D))
          (by simpa [Real.norm_eq_abs] using hsum))
      _ ≤ ∑' j : ℕ, (B*scale)*(4/5 : ℝ)^j := hsum.tsum_le_tsum hd gg
      _ = _ := by rw [geom _ (by norm_num) (by norm_num)]; norm_num
  have hdiff : Summable (fun d => p d-q d) := by
    rw [← summable_nat_add_iff D]
    apply Summable.of_norm_bounded _ gg
    simpa [Real.norm_eq_abs] using hd
  have hp : Summable p := by simpa only [sub_add_cancel] using hdiff.add hq
  have split := (hp.sub hq).sum_add_tsum_nat_add D
  have eq : (∑' d, p d)-(L+c) = (∑ d ∈ Finset.range D, (p d-q d))+
      (∑' j, (p (j+D)-q (j+D)))+((∑' d, q d)-(L+c)) := by linarith [hp.tsum_sub hq]
  have corr : |(∑' d, q d)-(L+c)| ≤ C*scale := hround.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
      (show -L ≤ -β*L by nlinarith [mul_nonneg (show 0 ≤ 1-β by linarith) hL.le])) hC)
  rw [eq]
  calc
    _ ≤ (|∑ d ∈ Finset.range D, (p d-q d)|+|∑' j, (p (j+D)-q (j+D))|)+|(∑' d, q d)-(L+c)| :=
      (abs_add_le _ _).trans (add_le_add_right (abs_add_le _ _) _)
    _ ≤ _ := by dsimp only [scale] at *; linarith

/-- The same all-depth conclusion in the original positive threshold v. -/
theorem pointwise_at_mass (p q : ℕ → ℝ) (v c β A B C : ℝ)
    (hv : 0 < v) (hv1 : v < 1) (hb : 2/5 ≤ β) (hb' : β ≤ 9/20)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hq : Summable q)
    (hsmall : ∀ d : ℕ, (d : ℝ) < Real.logb 2 v⁻¹ →
      |p d-q d| ≤ A*(2 : ℝ)^(-β*d+((d : ℝ)-Real.logb 2 v⁻¹)/2))
    (hdeep : ∀ d : ℕ, Real.logb 2 v⁻¹ ≤ (d : ℝ) → |p d-q d| ≤ B*(2 : ℝ)^(-β*d))
    (hround : |(∑' d, q d)-(Real.logb 2 v⁻¹+c)| ≤ C*v) :
    |(∑' d, p d)-(Real.logb 2 v⁻¹+c)| ≤ (32*A+5*B+C)*v^β := by
  let L := Real.logb 2 v⁻¹
  have hL : 0 < L := Real.logb_pos (by norm_num) ((one_lt_inv₀ hv).mpr hv1)
  have h2 : (2 : ℝ)^L = v⁻¹ := Real.rpow_logb (by norm_num) (by norm_num) (inv_pos.mpr hv)
  have hpow : (2 : ℝ)^(-L) = v := by rw [Real.rpow_neg (by norm_num),h2,inv_inv]
  have hc : |(∑' d, q d)-(L+c)| ≤ C*(2 : ℝ)^(-L) := by rw [hpow]; exact hround
  have answer := sum_conditional_rows p q L c β A B C hL hb hb' hA hB hC hq hsmall hdeep hc
  have idx : -β*L=(-L)*β := by ring
  rwa [idx,Real.rpow_mul (by norm_num),hpow] at answer


/-- Invert the one-sided relative transport cost without an inverse moment
assumption on the finite-depth window. -/
theorem inverse_transport_cost {δ D A : ℝ} (hδ : 0 ≤ δ) (hD : 0 < D)
    (hA : 0 ≤ A) (hcost : δ - D*Real.log (1+δ/D) ≤ A) :
    δ ≤ A + Real.sqrt (2*D*A) := by
  let y := Real.log (1+δ/D)
  have hy : 0 ≤ y := Real.log_nonneg (by linarith [div_nonneg hδ hD.le])
  have he : Real.exp y = 1+δ/D := Real.exp_log (by positivity)
  have hq := Real.quadratic_le_exp_of_nonneg hy
  rw [he] at hq
  have hstep := (le_div_iff₀ hD).mp (show y+y^2/2 ≤ δ/D by linarith)
  change δ - D*y ≤ A at hcost
  have hs : D*y^2 ≤ 2*A := by nlinarith
  have hmul := mul_le_mul_of_nonneg_left hs hD.le
  have hz := Real.sq_sqrt (show 0 ≤ 2*D*A by positivity)
  have hroot : D*y ≤ Real.sqrt (2*D*A) := by
    nlinarith [Real.sqrt_nonneg (2*D*A), sq_nonneg (D*y-Real.sqrt (2*D*A))]
  linarith

/-- Interpolation on an actual measure space for nonnegative crossing
probabilities. With the sup and integral crossing estimates this is the
local L^p step preceding the stopped change of measure. -/
theorem integrated_crossing_power {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (J : Ω → ℝ) {p B A : ℝ} (hp : 1 ≤ p) (hB : 0 ≤ B)
    (h0 : ∀ᵐ x ∂μ, 0 ≤ J x) (hcap : ∀ᵐ x ∂μ, J x ≤ B)
    (hint : Integrable J μ) (hintp : Integrable (fun x => (J x)^p) μ)
    (havg : ∫ x, J x ∂μ ≤ A) :
    ∫ x, (J x)^p ∂μ ≤ B^(p-1)*A := by
  have hpow : ∀ᵐ x ∂μ, (J x)^p ≤ B^(p-1)*J x := by
    filter_upwards [h0,hcap] with x hx hx'
    have heq : (J x)^p = (J x)^(p-1)*J x := by
      simpa only [sub_add_cancel] using (Real.rpow_add_one' (y:=p-1) hx (by linarith : p-1+1 ≠ 0))
    rw [heq]
    exact mul_le_mul_of_nonneg_right (Real.rpow_le_rpow hx hx' (by linarith)) hx
  calc
    _ ≤ ∫ x, B^(p-1)*J x ∂μ := integral_mono_ae hintp (hint.const_mul _) hpow
    _ = B^(p-1)*(∫ x, J x ∂μ) := integral_const_mul _ _
    _ ≤ _ := mul_le_mul_of_nonneg_left havg (Real.rpow_nonneg hB _)

#print axioms inverse_transport_cost
#print axioms integrated_crossing_power
#print axioms pointwise_at_mass
end IndependentStage56
