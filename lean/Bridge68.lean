import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open MeasureTheory
open scoped ENNReal
namespace Bridge68
theorem prefix_gap (p : ℕ → ℝ) (w : ℝ) (n : ℕ) (hw : 0 ≤ w)
    (step : ∀ i < n, p i + w < p (i+1)) :
    ∀ i j : ℕ, i < j → j ≤ n → p i + w < p j := by
  intro i j hij hj
  induction j with
  | zero => omega
  | succ j ih =>
    have u := step j (by omega)
    by_cases he : i = j
    · exact by rw [he]; exact u
    · have v := ih (by omega) (by omega)
      linarith

theorem prefix_packing [MeasurableSpace ℝ] (μ : Measure ℝ) (p : ℕ → ℝ)
    (w : ℝ) (n : ℕ) (hw : 0 ≤ w) (step : ∀ i < n, p i + w < p (i+1))
    (A : ℕ → Set ℝ) (Y : Set ℝ) (x : ℝ≥0∞)
    (box : ∀ i ≤ n, A i ⊆ Set.Icc (p i) (p i+w))
    (sub : ∀ i ≤ n, A i ⊆ Y) (meas : ∀ i ≤ n, MeasurableSet (A i))
    (mass : ∀ i ≤ n, μ (A i) = x) :
    (n+1) • x ≤ μ Y := by
  have sep := prefix_gap p w n hw step
  have hd : Set.PairwiseDisjoint (↑(Finset.range (n+1)) : Set ℕ) A := by
    intro i hi j hj hne
    have li : i ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
    have lj : j ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    apply Set.disjoint_left.mpr
    intro t ti tj
    obtain ⟨i1,i2⟩ := box i li ti
    obtain ⟨j1,j2⟩ := box j lj tj
    rcases lt_or_gt_of_ne hne with h|h
    · exact (not_lt_of_ge (j1.trans i2)) (sep i j h lj)
    · exact (not_lt_of_ge (i1.trans j2)) (sep j i h li)
  have hm : ∀ i ∈ Finset.range (n+1), MeasurableSet (A i) :=
    fun i hi => meas i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))
  have inc : (⋃ i ∈ Finset.range (n+1), A i) ⊆ Y :=
    Set.iUnion_subset fun i => Set.iUnion_subset fun hi =>
      sub i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))
  have h := measure_mono (μ := μ) inc
  rw [measure_biUnion_finset hd hm, Finset.sum_congr rfl
    (g := fun _ => x) (fun i hi => mass i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))),
    Finset.sum_const, Finset.card_range] at h
  exact h

theorem heavy_net (x e c q r y z i : ℝ) (he : c ≤ e) (hr : r ≤ q) :
    x*c-e*(q-r)-c*(y-q-z-i) ≤ c*(x-y+r+z+i) := by
  linarith only [mul_nonneg (sub_nonneg.mpr he) (sub_nonneg.mpr hr)]

theorem chain_drop (d u b a c : ℝ) (h1 : d^2 ≤ c*(u+b))
    (h2 : u ≤ a-d+b) (hc : 0 < c) :
    d + d^2/c ≤ a+2*b := by
  rw [← le_sub_iff_add_le', div_le_iff₀ hc]
  linarith only [h1, mul_le_mul_of_nonneg_left h2 hc.le]


def shift (S : Set ℝ) (u : ℝ) : Set ℝ := {x | x-u ∈ S}
def base (S A : Set ℝ) (D : Finset ℝ) : Set ℝ :=
  {s | s ∈ S ∧ ∀ d ∈ D, s+d ∈ A}
theorem flip_cover (S T A : Set ℝ) (D F : Finset ℝ)
    (diff : ∀ d ∈ D, ∀ e ∈ D, d-e ∈ F)
    (rep : ∀ t, t ∈ T ↔ ∃ s ∈ S, ∃ d ∈ D, t = s+d) :
    T ⊆ (⋃ d ∈ D, shift (base S A D) d) ∪ (⋃ u ∈ F, shift (T \ A) u) := by
  intro t ht
  obtain ⟨s, hs, d, hd, eq⟩ := (rep t).mp ht
  by_cases ok : ∀ e ∈ D, s+e ∈ A
  · left
    apply Set.mem_iUnion₂.mpr
    refine ⟨d,hd,?_⟩
    change t-d ∈ base S A D
    rw [eq, add_sub_cancel_right]
    exact ⟨hs,ok⟩
  · right
    push_neg at ok
    obtain ⟨e,he,hbad⟩ := ok
    apply Set.mem_iUnion₂.mpr
    refine ⟨d-e,diff d hd e he,?_⟩
    change t-(d-e) ∈ T \ A
    rw [show t-(d-e) = s+e by linarith]
    exact ⟨(rep _).mpr ⟨s,hs,e,he,rfl⟩,hbad⟩

theorem flip_mass [MeasurableSpace ℝ] (μ : Measure ℝ)
    (inv : ∀ E : Set ℝ, ∀ u : ℝ, μ (shift E u) = μ E)
    (S T A : Set ℝ) (D F : Finset ℝ)
    (diff : ∀ d ∈ D, ∀ e ∈ D, d-e ∈ F)
    (rep : ∀ t, t ∈ T ↔ ∃ s ∈ S, ∃ d ∈ D, t = s+d) :
    μ T ≤ D.card • μ (base S A D) + F.card • μ (T \ A) := by
  have cap (E : Set ℝ) (L : Finset ℝ) :
      μ (⋃ u ∈ L, shift E u) ≤ L.card • μ E := by
    refine (measure_biUnion_finset_le L (shift E)).trans ?_
    simp only [inv, Finset.sum_const, le_refl]
  exact (measure_mono (flip_cover S T A D F diff rep)).trans
    ((measure_union_le _ _).trans (add_le_add (cap _ D) (cap _ F)))

end Bridge68
#print axioms Bridge68.prefix_gap
#print axioms Bridge68.prefix_packing
#print axioms Bridge68.heavy_net
#print axioms Bridge68.chain_drop

#print axioms Bridge68.flip_cover
#print axioms Bridge68.flip_mass
