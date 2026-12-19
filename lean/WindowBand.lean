import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

open Filter Topology
namespace WindowBand

theorem geometric_tail {q : ℝ} (h0 : 0 ≤ q) (h1 : q < 1) (r : ℕ) :
    HasSum (fun d : ℕ => if d < r then (0 : ℝ) else (1-q)*q^d) (q^r) := by
  let f : ℕ → ℝ := fun d => if d < r then 0 else (1-q)*q^d
  have tail : HasSum (fun n => f (n+r)) (q^r) := by
    have h := ((hasSum_geometric_of_lt_one h0 h1).mul_left (1-q)).mul_right (q^r)
    have hne : 1-q ≠ 0 := ne_of_gt (sub_pos.mpr h1)
    simpa only [f, not_lt.mpr (Nat.le_add_left r _), if_false, pow_add,
      mul_inv_cancel₀ hne, one_mul, mul_assoc] using h
  have hprefix : (∑ d ∈ Finset.range r, f d) = 0 := by
    exact Finset.sum_eq_zero fun d hd => if_pos (Finset.mem_range.mp hd)
  change HasSum f _
  have h := (hasSum_nat_add_iff r (f := f)).mp tail
  simpa only [hprefix, add_zero] using h

theorem layer_tail {q : ℝ} (h0 : 0 ≤ q) (h1 : q < 1) (r : ℕ) (e : ℕ → ℝ)
    {u : ℝ} (heu : HasSum (fun d : ℕ => (1-q)*q^d*e d) u) :
    HasSum (fun d : ℕ => (1-q)*q^d*((if d < r then 0 else 1) - e d)) (q^r-u) := by
  have h := (geometric_tail h0 h1 r).sub heu
  refine h.congr_fun ?_
  intro d
  split <;> simp [mul_sub]

theorem moving_band {α : Type*} (f : ℕ → ℕ → α → ℝ) (x : ℕ → α)
    (u : ℕ → ℕ → ℝ) {C ρ : ℝ} (hr : 0 ≤ ρ) (hr' : ρ < 1)
    (hu : ∀ j, Tendsto (fun n => u n j) atTop (𝓝 0))
    (hsmall : ∀ n j y, |f n j y| ≤ u n j)
    (henv : ∀ n j y, |f n j y| ≤ C * ρ^j) :
    Tendsto (fun n => ∑' j, f n j (x n)) atTop (𝓝 0) := by
  have hb := ((hasSum_geometric_of_lt_one hr hr').mul_left C).summable
  have hpt : ∀ j, Tendsto (fun n => f n j (x n)) atTop (𝓝 (0 : ℝ)) := by
    intro j
    exact squeeze_zero_norm (fun n => by rw [Real.norm_eq_abs]; exact hsmall n j (x n)) (hu j)
  have h := tendsto_tsum_of_dominated_convergence
    (f := fun n j => f n j (x n)) (g := fun _ => 0) hb hpt
    (Eventually.of_forall fun n j => by rw [Real.norm_eq_abs]; exact henv n j (x n))
  simpa using h

theorem exp_error {b s h : ℝ} (h0 : 0 ≤ b) (h1 : b ≤ 1) (hh : |b*h| ≤ 1) :
    |1 - (1-Real.exp (-b))*s - Real.exp (-(b*h))| ≤
      b*|s-h| + b^2*|s| + (b*h)^2 := by
  have hA := Real.abs_exp_sub_one_sub_id_le (x := -b) (by rwa [abs_neg, abs_of_nonneg h0])
  have hB := Real.abs_exp_sub_one_sub_id_le (x := -(b*h)) (by rwa [abs_neg])
  rw [neg_sq] at hA hB
  rw [show 1 - (1-Real.exp (-b))*s - Real.exp (-(b*h)) =
    -(b*(s-h)) + (Real.exp (-b)-1-(-b))*s -
       (Real.exp (-(b*h))-1-(-(b*h))) by ring]
  refine (abs_sub _ _).trans (add_le_add ?_ hB)
  refine (abs_add_le _ _).trans ?_
  rw [abs_neg, abs_mul, abs_of_nonneg h0, abs_mul]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right hA (abs_nonneg _))

theorem phase_mix {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (z : ℝ) (m : ℕ) :
    q^(m+1)*((1-z)/(1-q)) + q^m*((z-q)/(1-q)) = q^m*z := by
  have hne : 1-q ≠ 0 := ne_of_gt (sub_pos.mpr h1)
  have _hq : q ≠ 0 := ne_of_gt h0
  rw [pow_succ]
  field_simp
  ring

end WindowBand
