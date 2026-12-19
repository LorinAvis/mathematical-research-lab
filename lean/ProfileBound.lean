import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open Finset

namespace ProfileBound

/-- From individual blocks to the norm of their sum. The last block need not be full. -/
theorem weighted_blocks {ι κ E : Type*} [NormedAddCommGroup E]
    (S : Finset ι) (J : Finset κ) (w : ι → ℝ) (V : κ → ι → E)
    (M : ℝ) (e : κ → ℝ) (hw : ∀ i ∈ S, 0 ≤ w i)
    (hv : ∀ j ∈ J, ∑ i ∈ S, w i * ‖V j i‖^2 ≤ M * e j) :
    ∑ i ∈ S, w i * ‖∑ j ∈ J, V j i‖^2 ≤ (J.card : ℝ) * M * ∑ j ∈ J, e j := by
  calc
    _ ≤ ∑ i ∈ S, (J.card : ℝ) * ∑ j ∈ J, w i * ‖V j i‖^2 := by
      refine sum_le_sum fun i hi => ?_
      rw [← mul_sum, mul_left_comm (J.card : ℝ)]
      apply mul_le_mul_of_nonneg_left _ (hw i hi)
      exact (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le J (fun j => V j i)) 2).trans
        (sq_sum_le_card_mul_sum_sq (s := J) (f := fun j => ‖V j i‖))
    _ = (J.card : ℝ) * ∑ j ∈ J, ∑ i ∈ S, w i * ‖V j i‖^2 := by
      rw [← mul_sum, sum_comm]
    _ ≤ (J.card : ℝ) * ∑ j ∈ J, M * e j :=
      mul_le_mul_of_nonneg_left (sum_le_sum hv) (by positivity)
    _ = _ := by rw [← mul_sum, mul_assoc]

/-- The same nonnegative weights are used in each of the five sums. -/
theorem mixed_fourth {ι : Type*} (S : Finset ι) (w P Q U : ι → ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i) :
    (∑ i ∈ S, w i * P i ^ 2 * Q i * U i)^4 ≤
      ((∑ i ∈ S, w i * P i ^ 4) * (∑ i ∈ S, w i * Q i ^ 4)) *
      ((∑ i ∈ S, w i * P i ^ 4 * U i ^ 2) * (∑ i ∈ S, w i * U i ^ 2)) := by
  have h₁ : (∑ i ∈ S, w i * P i ^ 2 * Q i * U i)^2 ≤
      (∑ i ∈ S, w i * P i ^ 2 * Q i ^ 2) * (∑ i ∈ S, w i * P i ^ 2 * U i ^ 2) := by
    apply sum_sq_le_sum_mul_sum_of_sq_eq_mul
    · intro i hi; have := hw i hi; positivity
    · intro i hi; have := hw i hi; positivity
    · intro i _; ring
  have h₂ : (∑ i ∈ S, w i * P i ^ 2 * Q i ^ 2)^2 ≤
      (∑ i ∈ S, w i * P i ^ 4) * (∑ i ∈ S, w i * Q i ^ 4) := by
    apply sum_sq_le_sum_mul_sum_of_sq_eq_mul
    · intro i hi; have := hw i hi; positivity
    · intro i hi; have := hw i hi; positivity
    · intro i _; ring
  have h₃ : (∑ i ∈ S, w i * P i ^ 2 * U i ^ 2)^2 ≤
      (∑ i ∈ S, w i * P i ^ 4 * U i ^ 2) * (∑ i ∈ S, w i * U i ^ 2) := by
    apply sum_sq_le_sum_mul_sum_of_sq_eq_mul
    · intro i hi; have := hw i hi; positivity
    · intro i hi; have := hw i hi; positivity
    · intro i _; ring
  rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul]
  apply (pow_le_pow_left₀ (sq_nonneg _) h₁ 2).trans
  rw [mul_pow]
  exact mul_le_mul h₂ h₃ (sq_nonneg _) ((sq_nonneg _).trans h₂)

theorem bracket_max (x y a b : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    x^2*a + x*y*(a+b) + y^2*b ≤ 4 * (max x y)^2 * max a b := by
  have h₁ : x ≤ max x y := le_max_left _ _
  have h₂ : y ≤ max x y := le_max_right _ _
  have h₃ : a ≤ max a b := le_max_left _ _
  have h₄ : b ≤ max a b := le_max_right _ _
  calc
    _ ≤ (max x y)^2 * max a b + max x y * max x y * (max a b + max a b) +
        (max x y)^2 * max a b := by gcongr
    _ = _ := by ring

/-- A1 and the peak change give hgap. The two fourth-root budgets imply A2. -/
theorem endpoint_gap (x y a b u R r n k A C δ : ℝ)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hu : 0 ≤ u) (hR : 0 ≤ R) (hn : 0 < n) (hA : 0 < A) (hC : 0 < C)
    (hd : 0 ≤ δ) (hk : u^2 ≤ k) (hr : R^4 = r)
    (hx4 : x^4 ≤ A*n^2) (hy4 : y^4 ≤ A*n^2)
    (ha4 : a^4 ≤ C*n^2) (hb4 : b^4 ≤ C*n^2)
    (hgap : δ*n^2 ≤ u*R*(x^2*a + x*y*(a+b) + y^2*b)) :
    δ^4/(256*A^2*C)*n^2 ≤ k^2*r := by
  have hm : (max x y)^4 ≤ A*n^2 := by
    rcases le_total x y with h | h
    · rwa [max_eq_right h]
    · rwa [max_eq_left h]
  have hm' : (max a b)^4 ≤ C*n^2 := by
    rcases le_total a b with h | h
    · rwa [max_eq_right h]
    · rwa [max_eq_left h]
  have hk0 : 0 ≤ k := (sq_nonneg _).trans hk
  have hpeak := hgap.trans (mul_le_mul_of_nonneg_left
    (bracket_max x y a b hx hy ha hb) (mul_nonneg hu hR))
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity : 0 < 256*A^2*C)]
  apply le_of_mul_le_mul_right _ (by positivity : 0 < n^6)
  calc
    _ = (δ*n^2)^4 := by ring
    _ ≤ (u*R*(4 * (max x y)^2 * max a b))^4 :=
      pow_le_pow_left₀ (by positivity) hpeak 4
    _ = 256 * (u^2)^2 * R^4 * ((max x y)^4)^2 * (max a b)^4 := by ring
    _ ≤ 256 * k^2 * R^4 * (A*n^2)^2 * (C*n^2) := by gcongr
    _ = _ := by rw [← hr]; ring

end ProfileBound
