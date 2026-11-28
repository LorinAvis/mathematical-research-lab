import Mathlib.Analysis.NormedSpace.FunctionSeries
import Mathlib.Topology.Order
import Mathlib.Topology.Compactness.Compact
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Measure.MeasureSpace

/-! Pathwise compactness step for the finite-target coefficient (S36).
The variable A selects which points of a single summable configuration are retained. -/
open Set
namespace IndependentReview

abbrev Bits := ℕ → Bool

def allowed (A : Set ℕ) : Set Bits := {b | ∀ i, i ∉ A → b i = false}

noncomputable def subsum (w : ℕ → ℝ) (b : Bits) : ℝ :=
  ∑' i, if b i then w i else 0

noncomputable def reachable (w : ℕ → ℝ) (A : Set ℕ) : Set ℝ :=
  subsum w '' allowed A

theorem continuous_subsum (w : ℕ → ℝ) (hw : Summable (fun i => ‖w i‖)) :
    Continuous (subsum w) := by
  apply continuous_tsum (u := fun i => ‖w i‖) _ hw
  · intro i b
    cases h : b i <;> simp [h]
  · intro i
    have hc : Continuous (fun bit : Bool => if bit then w i else 0) :=
      continuous_of_discreteTopology
    exact hc.comp (continuous_apply i)

theorem closed_allowed (A : Set ℕ) : IsClosed (allowed A) := by
  have ident : allowed A = ⋂ i ∈ Aᶜ, {b : Bits | b i = false} := by
    ext b
    simp [allowed]
  rw [ident]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq (continuous_apply i) continuous_const

/-- Infinite binary subsums commute with a decreasing intersection of point configurations. -/
theorem reachable_iInter (w : ℕ → ℝ) (hw : Summable (fun i => ‖w i‖))
    (A : ℕ → Set ℕ) (hA : Antitone A) :
    reachable w (⋂ n, A n) = ⋂ n, reachable w (A n) := by
  ext z
  constructor
  · rintro ⟨b, hb, hz⟩
    refine mem_iInter.mpr fun n => ⟨b, ?_, hz⟩
    exact fun i hi => hb i fun hall => hi (mem_iInter.mp hall n)
  · intro hz
    let F : ℕ → Set Bits := fun n => allowed (A n) ∩ {b | subsum w b = z}
    have hclosed (n : ℕ) : IsClosed (F n) :=
      (closed_allowed _).inter (isClosed_eq (continuous_subsum w hw) continuous_const)
    have hne (n : ℕ) : (F n).Nonempty := by
      obtain ⟨b, hb, he⟩ := mem_iInter.mp hz n
      exact ⟨b, hb, he⟩
    have hmono (n : ℕ) : F (n+1) ⊆ F n := by
      intro b hb
      exact ⟨fun i hi => hb.1 i (fun ha => hi (hA (Nat.le_succ n) ha)), hb.2⟩
    obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      F hmono hne (hclosed 0).isCompact hclosed
    have hevery := mem_iInter.mp hb
    refine ⟨b, ?_, (hevery 0).2⟩
    intro i hi
    by_contra h
    apply hi
    exact mem_iInter.mpr fun n => Classical.byContradiction fun hn => h ((hevery n).1 i hn)

/-- Every target may have its own representation in the same decreasing environment. -/
theorem targets_iInter {ι : Type*} (y : ι → ℝ) (w : ℕ → ℝ)
    (hw : Summable (fun i => ‖w i‖)) (A : ℕ → Set ℕ) (hA : Antitone A) :
    (∀ i, y i ∈ reachable w (⋂ n, A n)) ↔ ∀ n i, y i ∈ reachable w (A n) := by
  rw [reachable_iInter w hw A hA]
  exact ⟨fun h n i => mem_iInter.mp (h i) n, fun h i => mem_iInter.mpr fun n => h n i⟩

#print axioms continuous_subsum
#print axioms reachable_iInter
#print axioms targets_iInter

open MeasureTheory Filter
open scoped Topology ENNReal

/-- The exact observation window for simultaneous, separately representable targets. -/
noncomputable def targetWindow {ι : Type*} (y : ι → ℝ) (w : ℕ → ℝ) (A : Set ℕ) : Set ℝ :=
  Icc 0 1 ∩ ⋂ i, (fun t : ℝ => t * y i) ⁻¹' reachable w A

/-- Pathwise convergence of the actual geometric observable V_y, for any Borel measure
finite on [0,1], including Lebesgue length. No boundary continuity of the hit is assumed. -/
theorem targetWindow_measure_limit {ι : Type*} (y : ι → ℝ) (w : ℕ → ℝ)
    (hw : Summable (fun i => ‖w i‖)) (A : ℕ → Set ℕ) (hA : Antitone A)
    (μ : Measure ℝ) (hμ : μ (Icc 0 1) ≠ ∞) :
    Tendsto (fun n => μ (targetWindow y w (A n))) atTop
      (𝓝 (μ (targetWindow y w (⋂ n, A n)))) := by
  have closedR (s : Set ℕ) : IsClosed (reachable w s) :=
    ((closed_allowed s).isCompact.image (continuous_subsum w hw)).isClosed
  have meas (n : ℕ) : MeasurableSet (targetWindow y w (A n)) :=
    (isClosed_Icc.inter (isClosed_iInter fun i =>
      (closedR (A n)).preimage (continuous_id.mul continuous_const))).measurableSet
  have mono : Antitone (fun n => targetWindow y w (A n)) := by
    intro m n hmn t ht
    refine ⟨ht.1, mem_iInter.mpr fun i => ?_⟩
    obtain ⟨b, hb, he⟩ := mem_iInter.mp ht.2 i
    exact ⟨b, fun j hj => hb j (fun h => hj (hA hmn h)), he⟩
  have common : targetWindow y w (⋂ n, A n) = ⋂ n, targetWindow y w (A n) := by
    ext t
    simp only [targetWindow, mem_inter_iff, mem_iInter, mem_preimage]
    rw [targets_iInter (fun i => t * y i) w hw A hA]
    exact ⟨fun h n => ⟨h.1,h.2 n⟩, fun h => ⟨(h 0).1, fun n => (h n).2⟩⟩
  rw [common]
  apply tendsto_measure_iInter_atTop (fun n => (meas n).nullMeasurableSet) mono
  exact ⟨0, ne_top_of_le_ne_top hμ (measure_mono inter_subset_left)⟩

#print axioms targetWindow_measure_limit
end IndependentReview
