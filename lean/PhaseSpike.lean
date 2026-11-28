import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open MeasureTheory
namespace Stage56Phase

theorem positive_spike_cost {F : ℝ → ℝ} {x h : ℝ} (hh : 0 ≤ h)
    (hs : ∀ a b : ℝ, a ≤ b → F b - F a ≤ b - a) (hx : h ≤ F x)
    (hint : IntervalIntegrable (fun y => |F y|) volume (x - h/2) x) :
    h^2 / 4 ≤ ∫ y in (x - h/2)..x, |F y| := by
  have order : x - h/2 ≤ x := by linarith
  have lower : ∀ y ∈ Set.Icc (x - h/2) x, h/2 ≤ |F y| := by
    intro y hy
    have hxy := hs y x hy.2
    have := le_abs_self (F y)
    linarith [hy.1]
  have step := intervalIntegral.integral_mono_on order
    (intervalIntegrable_const : IntervalIntegrable (fun _ : ℝ => h/2) volume (x-h/2) x) hint lower
  rw [intervalIntegral.integral_const, smul_eq_mul] at step
  linarith only [step, show (x - (x-h/2)) * (h/2) = h^2/4 by ring]

theorem negative_spike_cost {F : ℝ → ℝ} {x h : ℝ} (hh : 0 ≤ h)
    (hs : ∀ a b : ℝ, a ≤ b → F b - F a ≤ b - a) (hx : F x ≤ -h)
    (hint : IntervalIntegrable (fun y => |F y|) volume x (x + h/2)) :
    h^2 / 4 ≤ ∫ y in x..(x + h/2), |F y| := by
  have order : x ≤ x + h/2 := by linarith
  have lower : ∀ y ∈ Set.Icc x (x + h/2), h/2 ≤ |F y| := by
    intro y hy
    have hxy := hs x y hy.1
    have := neg_abs_le (F y)
    linarith [hy.2]
  have step := intervalIntegral.integral_mono_on order
    (intervalIntegrable_const : IntervalIntegrable (fun _ : ℝ => h/2) volume x (x+h/2)) hint lower
  rw [intervalIntegral.integral_const, smul_eq_mul] at step
  linarith only [step, show (x+h/2-x) * (h/2) = h^2/4 by ring]

end Stage56Phase
