import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace AffinePrimeGates

/-- Weight of all ordered draws with no repeated index. The set of still
    available primes is updated after every draw. -/
noncomputable def distinctMass {ι : Type*} [DecidableEq ι] (w : ι → ℝ) :
    ℕ → Finset ι → ℝ
  | 0, _ => 1
  | n+1, s => ∑ i ∈ s, w i * distinctMass w n (s.erase i)

/-- A lower bound for the distinct-draw term in the Kubilius model witness.
    With hi = max w and lo = (sum w) - n * hi it directly gives the
    small-collision factor for a growing number of prime choices. -/
theorem distinctMass_lower {ι : Type*} [DecidableEq ι] (w : ι → ℝ)
    (lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 ≤ hi) (n : ℕ) (s : Finset ι)
    (wpos : ∀ i ∈ s, 0 ≤ w i) (wcap : ∀ i ∈ s, w i ≤ hi)
    (budget : lo + (n : ℝ)*hi ≤ ∑ i ∈ s, w i) :
    lo^n ≤ distinctMass w n s := by
  induction n generalizing s with
  | zero => simp [distinctMass]
  | succ n ih =>
    have hsmall : lo ≤ ∑ i ∈ s, w i := by
      have hnon : 0 ≤ ((n+1 : ℕ) : ℝ)*hi := mul_nonneg (Nat.cast_nonneg _) hhi
      linarith
    calc
      lo^(n+1) = lo^n * lo := pow_succ _ _
      _ ≤ lo^n * (∑ i ∈ s, w i) := mul_le_mul_of_nonneg_left hsmall (pow_nonneg hlo _)
      _ = ∑ i ∈ s, w i * lo^n := by
        rw [mul_comm, Finset.sum_mul]
      _ ≤ distinctMass w (n+1) s := by
        unfold distinctMass
        apply Finset.sum_le_sum
        intro i his
        apply mul_le_mul_of_nonneg_left _ (wpos i his)
        apply ih (s.erase i)
        · intro j hj
          exact wpos j (Finset.mem_of_mem_erase hj)
        · intro j hj
          exact wcap j (Finset.mem_of_mem_erase hj)
        · have he := Finset.sum_erase_add s w his
          rw [Nat.cast_succ] at budget
          linarith [wcap i his]

/-- An empirical law is entirely supported on s. The model may have an
    infinite alphabet: all omitted model atoms are represented by its one
    remaining mass 1-sum b. This identity computes the whole TV distance. -/
theorem finiteSupportOverlap {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    (total : ∑ i ∈ s, a i = 1) :
    ((∑ i ∈ s, |a i-b i|) + (1-(∑ i ∈ s, b i)))/2 =
      1 - ∑ i ∈ s, min (a i) (b i) := by
  have hpoint (i : ι) : |a i-b i| = a i+b i-2*min (a i) (b i) := by
    by_cases h : a i ≤ b i
    · rw [min_eq_left h, abs_of_nonpos (sub_nonpos.mpr h)]
      ring
    · have h' := le_of_not_ge h
      rw [min_eq_right h', abs_of_nonneg (sub_nonneg.mpr h')]
      ring
  simp_rw [hpoint]
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, total]
  ring

#print axioms distinctMass_lower
#print axioms finiteSupportOverlap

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

end AffinePrimeGates
