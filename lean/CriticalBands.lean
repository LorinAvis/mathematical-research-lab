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

open scoped BigOperators

namespace IndependentStage55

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
include the rounding correction. The exponent is kept variable throughout. -/
theorem sum_critical_rows (p q : ℕ → ℝ) (L c γ A B C : ℝ)
    (hL : 0 < L) (hb : 2/5 ≤ γ) (hb' : γ ≤ 81/100)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hq : Summable q)
    (hsmall : ∀ d : ℕ, (d : ℝ) < L →
      |p d-q d| ≤ A*(2 : ℝ)^(-γ*d+((d : ℝ)-L)))
    (hdeep : ∀ d : ℕ, L ≤ (d : ℝ) → |p d-q d| ≤ B*(2 : ℝ)^(-γ*d))
    (hround : |(∑' d, q d)-(L+c)| ≤ C*(2 : ℝ)^(-L)) :
    |(∑' d, p d)-(L+c)| ≤ (16*A+5*B+C)*(2 : ℝ)^(-γ*L) := by
  let D : ℕ := ⌈L⌉₊
  let scale := (2 : ℝ)^(-γ*L)
  have hscale : 0 ≤ scale := Real.rpow_nonneg (by norm_num) _
  have hDlo : L ≤ (D : ℝ) := Nat.le_ceil _
  have hDhi : (D : ℝ)-1 < L := by
    have hD : 0 < D := Nat.ceil_pos.mpr hL
    have h := (Nat.lt_ceil.mp (show D-1 < D by omega) : ((D-1 : ℕ) : ℝ) < L)
    rwa [Nat.cast_sub (by omega : 1 ≤ D), Nat.cast_one] at h
  have g1 : (2 : ℝ)^(-(19/200 : ℝ)) ≤ 15/16 := by
    apply (pow_le_pow_iff_left₀ (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (200 : ℕ) ≠ 0)).mp
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have g2 : (2 : ℝ)^(-(2/5 : ℝ)) ≤ 4/5 := by
    apply (pow_le_pow_iff_left₀ (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (5 : ℕ) ≠ 0)).mp
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have hh (d : ℕ) (hd : d < D) :
      |p d-q d| ≤ (A*scale)*(15/16 : ℝ)^(D-1-d) := by
    have hdL : (d : ℝ) < L := Nat.lt_ceil.mp hd
    have hz : ((D-1-d : ℕ) : ℝ) = (D : ℝ)-1-(d : ℝ) := by
      rw [Nat.cast_sub (by omega : d ≤ D-1), Nat.cast_sub (by omega : 1 ≤ D), Nat.cast_one]
    have he : -γ*(d : ℝ)+((d : ℝ)-L) ≤ -γ*L+(-(19/200 : ℝ))*((D-1-d : ℕ) : ℝ) := by
      rw [hz]
      nlinarith [mul_nonneg (sub_nonneg.mpr hb') (sub_nonneg.mpr hdL.le)]
    simpa [scale,mul_assoc] using (hsmall d hdL).trans (mul_le_mul_of_nonneg_left (power_bound he g1) hA)
  have hd (j : ℕ) : |p (j+D)-q (j+D)| ≤ (B*scale)*(4/5 : ℝ)^j := by
    have hpos : (0 : ℝ) ≤ γ := by linarith
    have hL' : L ≤ ((j+D : ℕ) : ℝ) := by rw [Nat.cast_add]; linarith [Nat.cast_nonneg (α := ℝ) j]
    have he : -γ*((j+D : ℕ) : ℝ) ≤ -γ*L+(-(2/5 : ℝ))*(j : ℝ) := by
      rw [Nat.cast_add]
      nlinarith [mul_nonneg hpos (sub_nonneg.mpr hDlo),mul_nonneg (sub_nonneg.mpr hb) (Nat.cast_nonneg (α := ℝ) j)]
    simpa [scale,mul_assoc] using (hdeep (j+D) hL').trans (mul_le_mul_of_nonneg_left (power_bound he g2) hB)
  have geom (b : ℝ) (h0 : 0 ≤ b) (h1 : b < 1) (a : ℝ) :
      (∑' j : ℕ, a*b^j) = a*(1-b)⁻¹ := by rw [tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  have head : |∑ d ∈ Finset.range D, (p d-q d)| ≤ (A*scale)*16 := by
    calc
      _ ≤ ∑ d ∈ Finset.range D, |p d-q d| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ d ∈ Finset.range D, (A*scale)*(15/16 : ℝ)^(D-1-d) :=
        Finset.sum_le_sum (fun d h => hh d (Finset.mem_range.mp h))
      _ = ∑ d ∈ Finset.range D, (A*scale)*(15/16 : ℝ)^d :=
        Finset.sum_range_reflect (fun d => (A*scale)*(15/16 : ℝ)^d) D
      _ ≤ ∑' d : ℕ, (A*scale)*(15/16 : ℝ)^d := by
        apply ((summable_geometric_of_lt_one (by norm_num : 0 ≤ (15/16 : ℝ))
          (by norm_num : (15/16 : ℝ) < 1)).mul_left (A*scale)).sum_le_tsum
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
      (show -L ≤ -γ*L by nlinarith [mul_nonneg (show 0 ≤ 1-γ by linarith) hL.le])) hC)
  rw [eq]
  calc
    _ ≤ (|∑ d ∈ Finset.range D, (p d-q d)|+|∑' j, (p (j+D)-q (j+D))|)+|(∑' d, q d)-(L+c)| :=
      (abs_add_le _ _).trans (add_le_add_right (abs_add_le _ _) _)
    _ ≤ _ := by dsimp only [scale] at *; linarith


/-- Exact logarithmic mass of a crossing segment inside [t,2t], bounded in
ordinary and reciprocal coordinates. Clip the endpoints of the segment first. -/
theorem band_crossing {t l u : ℝ} (ht : 0 < t) (hlo : t ≤ l) (hlu : l ≤ u)
    (hhi : u ≤ 2*t) :
    Real.log (u/l) ≤ min ((u-l)/t) (2*t*(l⁻¹-u⁻¹)) := by
  have hl : 0 < l := lt_of_lt_of_le ht hlo
  have hu : 0 < u := lt_of_lt_of_le hl hlu
  have ha := Real.log_le_sub_one_of_pos (div_pos hu hl)
  have eq : u/l-1=(u-l)/l := by field_simp
  rw [eq] at ha
  apply le_min
  · exact ha.trans (div_le_div_of_nonneg_left (sub_nonneg.mpr hlu) ht hlo)
  · have hx : (u-l)/l=u*(l⁻¹-u⁻¹) := by field_simp; ring
    rw [hx] at ha
    exact ha.trans (mul_le_mul_of_nonneg_right hhi
      (sub_nonneg.mpr ((inv_le_inv₀ hu hl).mpr hlu)))

/-- Infinite sum of positive, absolute row errors at the real threshold v.
The assumptions are the two transport envelopes for the integrals on [2^d v,2^(d+1)v].
An O(v) reference term may be added separately. -/
theorem critical_band_sum (J : ℕ → ℝ) (v γ A B : ℝ)
    (hv : 0 < v) (hv1 : v < 1) (hg : 2/5 ≤ γ) (hg' : γ ≤ 81/100)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hJ : ∀ d, 0 ≤ J d)
    (hs : ∀ d : ℕ, (d : ℝ) < Real.logb 2 v⁻¹ →
      J d ≤ A*(2 : ℝ)^(-γ*d+((d : ℝ)-Real.logb 2 v⁻¹)))
    (hd : ∀ d : ℕ, Real.logb 2 v⁻¹ ≤ (d : ℝ) → J d ≤ B*(2 : ℝ)^(-γ*d)) :
    (∑' d, J d) ≤ (16*A+5*B)*v^γ := by
  let L := Real.logb 2 v⁻¹
  have hL : 0 < L := Real.logb_pos (by norm_num) ((one_lt_inv₀ hv).mpr hv1)
  have h2 : (2 : ℝ)^L = v⁻¹ := Real.rpow_logb (by norm_num) (by norm_num) (inv_pos.mpr hv)
  have hpow : (2 : ℝ)^(-L) = v := by rw [Real.rpow_neg (by norm_num),h2,inv_inv]
  have H := sum_critical_rows J (fun _ => 0) L (-L) γ A B 0 hL hg hg' hA hB
    (by norm_num) summable_zero
    (fun d h => by simpa only [sub_zero,abs_of_nonneg (hJ d)] using hs d h)
    (fun d h => by simpa only [sub_zero,abs_of_nonneg (hJ d)] using hd d h) (by simp)
  have idx : -γ*L=(-L)*γ := by ring
  rw [idx,Real.rpow_mul (by norm_num),hpow] at H
  simpa [abs_of_nonneg (tsum_nonneg hJ)] using H

#print axioms band_crossing
#print axioms critical_band_sum
end IndependentStage55
