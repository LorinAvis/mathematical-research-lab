import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Measure.Stieltjes
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.Lebesgue.DominatedConvergence

open Set MeasureTheory Function
open Filter
open scoped ENNReal Topology

namespace IndependentReview

noncomputable section

/-- The Stieltjes measure associated with the identity is ordinary length on ℝ. -/
private abbrev lengthMeasure : Measure ℝ := StieltjesFunction.id.measure

/-- Integrated tail excess for an ordered coupling. Each individual random variable
may have infinite first moment. -/
theorem orderedTailArea {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ] {X Y : Ω → ℝ}
    (hx : Measurable X) (hy : Measurable Y) (hxy : ∀ o, X o ≤ Y o) :
    (∫⁻ t : ℝ, (μ {o | t < Y o} - μ {o | t < X o}) ∂StieltjesFunction.id.measure) =
      ∫⁻ o, ENNReal.ofReal (Y o - X o) ∂μ := by
  classical
  let event (t : ℝ) := {o : Ω | X o ≤ t ∧ t < Y o}
  have he (t : ℝ) : MeasurableSet (event t) :=
    (measurableSet_le hx measurable_const).inter (measurableSet_lt measurable_const hy)
  have tail (t : ℝ) : μ {o | t < Y o} - μ {o | t < X o} = μ (event t) := by
    have inc : {o | t < X o} ⊆ {o | t < Y o} := fun o ho => lt_of_lt_of_le ho (hxy o)
    rw [← measure_diff inc (measurableSet_lt measurable_const hx).nullMeasurableSet
      (measure_ne_top _ _)]
    congr 1
    ext o
    simp only [event, mem_diff, mem_setOf_eq, not_lt, and_comm]
  have joint : MeasurableSet {p : ℝ × Ω | X p.2 ≤ p.1 ∧ p.1 < Y p.2} :=
    (measurableSet_le (hx.comp measurable_snd) measurable_fst).inter
      (measurableSet_lt measurable_fst (hy.comp measurable_snd))
  let kernel (t : ℝ) (o : Ω) : ℝ≥0∞ := (event t).indicator 1 o
  have mk : Measurable (uncurry kernel) := by
    exact measurable_one.indicator joint
  calc
    _ = ∫⁻ t, ∫⁻ o, kernel t o ∂μ ∂lengthMeasure := by
      apply lintegral_congr
      intro t
      exact (tail t).trans (lintegral_indicator_one (he t)).symm
    _ = ∫⁻ o, ∫⁻ t, kernel t o ∂lengthMeasure ∂μ :=
      lintegral_lintegral_swap mk.aemeasurable
    _ = _ := by
      apply lintegral_congr
      intro o
      change (∫⁻ t, (Ico (X o) (Y o)).indicator 1 t ∂lengthMeasure) = _
      simp [lengthMeasure, lintegral_indicator_one measurableSet_Ico]

/-- The numerator in the implicit renewal formula for H = A (H' + C').
The overlap C' may depend on H'. -/
theorem energyRenewalNumerator {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ] {A H C : Ω → ℝ}
    (ma : Measurable A) (mh : Measurable H) (mc : Measurable C)
    (ha : ∀ o, 0 ≤ A o) (hc : ∀ o, 0 ≤ C o) :
    (∫⁻ t : ℝ,
      (μ {o | t < A o * (H o + C o)} - μ {o | t < A o * H o}) ∂StieltjesFunction.id.measure) =
      ∫⁻ o, ENNReal.ofReal (A o * C o) ∂μ := by
  have area := orderedTailArea μ (ma.mul mh) (ma.mul (mh.add mc))
    (fun o => mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (hc o)) (ha o))
  simpa [Pi.mul_apply, Pi.add_apply, mul_add] using area

/-- Final renewal argument for the energy tail, with its remaining stochastic inputs
explicit. For the Poisson model the clock is log, the finite measure is the restriction
of the renewal measure to the negative half-line, and c = 1/(1 - log 2). -/
theorem energyTailLimitOfRenewal {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (H : Ω → ℝ) (negativePart : Measure ℝ) [IsFiniteMeasure negativePart]
    (g : ℝ → ℝ≥0∞) (c B : ℝ≥0∞) (hc : c ≠ ∞) (hb : B ≠ ∞)
    (hg : Measurable g) (hbounded : ∀ x, g x ≤ B)
    (hdecay : Tendsto g atTop (𝓝 0))
    (clock : ℝ → ℝ) (hclock : Tendsto clock atTop atTop)
    (hrenewal : ∀ᶠ t : ℝ in atTop, ENNReal.ofReal t * μ {o | t < H o} =
      (∫⁻ y, g (clock t - y) ∂negativePart) +
        c * ∫⁻ y in Iic (clock t), g y ∂StieltjesFunction.id.measure) :
    Tendsto (fun t : ℝ => ENNReal.ofReal t * μ {o | t < H o}) atTop
      (𝓝 (c * ∫⁻ y, g y ∂StieltjesFunction.id.measure)) := by
  have hneg : Tendsto (fun x : ℝ => ∫⁻ y, g (x - y) ∂negativePart) atTop (𝓝 0) := by
    have dz := tendsto_lintegral_filter_of_dominated_convergence
      (μ := negativePart) (l := (atTop : Filter ℝ))
      (F := fun x y : ℝ => g (x - y)) (f := fun _ => 0) (fun _ => B)
      (Eventually.of_forall fun x => hg.comp (measurable_const.sub measurable_id))
      (Eventually.of_forall fun x => Eventually.of_forall fun y => hbounded (x - y))
      (by simpa using ENNReal.mul_ne_top hb (measure_ne_top negativePart univ))
      (Eventually.of_forall fun y => hdecay.comp (tendsto_atTop.2 fun a =>
        eventually_atTop.2 ⟨a + y, fun x hx => (le_sub_iff_add_le).2 hx⟩))
    simpa using dz
  have hpos := tendsto_measure_Iic_atTop (StieltjesFunction.id.measure.withDensity g)
  simp only [withDensity_apply _ measurableSet_Iic, withDensity_apply _ MeasurableSet.univ,
    Measure.restrict_univ] at hpos
  have hlim := (hneg.add ((ENNReal.continuous_const_mul hc).continuousAt.tendsto.comp hpos)).comp hclock
  simpa only [zero_add, Function.comp_apply] using
    hlim.congr' (hrenewal.mono fun _ h => h.symm)

#print axioms IndependentReview.orderedTailArea
#print axioms IndependentReview.energyRenewalNumerator
#print axioms IndependentReview.energyTailLimitOfRenewal

end
end IndependentReview
