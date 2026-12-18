import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Audit67
-- Scale w=B/m, u_i=q_i/B, y=2(lambda+tau).
theorem tangent (a y u : ℝ) (ha : 0 ≤ a) :
    2*a*y*u+(y^2-a) ≤ y^2*(a*u^2+1) := by
  linarith [mul_nonneg ha (sq_nonneg (y*u-1))]

theorem pressure {ι : Type*} (s : Finset ι) (u : ι → ℝ)
    (a y w d e : ℝ) (ha : 0 ≤ a) (hy : 0 ≤ y) (hw : 0 ≤ w)
    (cap : y^2 ≤ a) (mass : 1-d ≤ ∑ i ∈ s, w*u i)
    (count : (∑ _i ∈ s, w) ≤ y+e) :
    2*a*y*(1-d)+(y^2-a)*(y+e) ≤ y^2 * ∑ i ∈ s, w*(a*(u i)^2+1) := by
  have h1 := mul_le_mul_of_nonneg_left mass (show 0 ≤ 2*a*y from
    mul_nonneg (mul_nonneg (by linarith) ha) hy)
  have h2 := mul_le_mul_of_nonpos_left count (sub_nonpos.mpr cap)
  refine (add_le_add h1 h2).trans ?_
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  linarith [mul_le_mul_of_nonneg_left (tangent a y (u i) ha) hw]

theorem rate (c y : ℝ) :
    2*c^2*y+(y^2-c^2)*y-2*y^2*c = y*(c-y)^2 := by ring

theorem triangle {u e t : ℝ} (ht : 0 ≤ t) (h : t ≤ u-e) :
    t^2 ≤ (u-e)^2 := by
  linarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ u-e+t by linarith)]

end Audit67
#print axioms Audit67.tangent
#print axioms Audit67.pressure
#print axioms Audit67.rate
#print axioms Audit67.triangle
