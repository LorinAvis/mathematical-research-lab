import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic

open scoped BigOperators

namespace IndependentReview56

/-- A crossing of an increasing lower gate and decreasing upper gate is
    detected by at least one gate on the two endpoints of the larger box. -/
theorem monotoneBoxBoundary {α : Type*} [Preorder α] (up down : α → Prop)
    (grows : ∀ {a b}, a ≤ b → up a → up b)
    (falls : ∀ {a b}, a ≤ b → down b → down a)
    {x z top : α} (hxz : x ≤ z) (hzt : z ≤ top)
    (changed : ¬ ((up x ∧ down x) ↔ (up z ∧ down z))) :
    (¬ (up x ↔ up top)) ∨ (¬ (down x ↔ down top)) := by
  classical
  by_cases same : up x ↔ up top
  · right
    intro other
    apply changed
    constructor
    · rintro ⟨hup, hdown⟩
      exact ⟨grows hxz hup, falls hzt (other.mp hdown)⟩
    · rintro ⟨hup, hdown⟩
      exact ⟨same.mpr (grows hzt hup), falls hxz hdown⟩
  · exact Or.inl same

/-- A bound on each congruence cell on the actual boundary controls the
    actual joint bad mass. With first or second hit moments, the cells are
    one prime or an ordered pair of primes; no independence is assumed. -/
theorem weightedJointTailFromCells {α β : Type*} (bad : Finset α) (cells : Finset β)
    (w : α → ℝ) (hit : α → β → ℝ) (cellBound : β → ℝ)
    (d : ℝ) (j : ℕ) (wpos : ∀ x ∈ bad, 0 ≤ w x)
    (many : ∀ x ∈ bad, d^j ≤ ∑ c ∈ cells, hit x c)
    (onBoundary : ∀ c ∈ cells, (∑ x ∈ bad, w x * hit x c) ≤ cellBound c) :
    d^j * (∑ x ∈ bad, w x) ≤ ∑ c ∈ cells, cellBound c := by
  calc
    d^j * (∑ x ∈ bad, w x) = ∑ x ∈ bad, w x * d^j := by
      rw [mul_comm, Finset.sum_mul]
    _ ≤ ∑ x ∈ bad, w x * (∑ c ∈ cells, hit x c) := by
      apply Finset.sum_le_sum
      intro x hx
      exact mul_le_mul_of_nonneg_left (many x hx) (wpos x hx)
    _ = ∑ c ∈ cells, ∑ x ∈ bad, w x * hit x c := by
      simp_rw [Finset.mul_sum]
      exact Finset.sum_comm
    _ ≤ ∑ c ∈ cells, cellBound c := Finset.sum_le_sum onBoundary

#print axioms monotoneBoxBoundary
#print axioms weightedJointTailFromCells

end IndependentReview56
