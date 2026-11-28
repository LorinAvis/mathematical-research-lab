import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.FunProp

open Filter Topology
open scoped BigOperators

namespace IndependentStage56

private theorem summable_tail {r : ℝ} (h₀ : 0 ≤ r) (h₁ : r < 1) (m : ℕ) :
    Summable (fun j : ℕ => r ^ (2 ^ (m + j))) :=
  Summable.of_nonneg_of_le (fun _ => pow_nonneg h₀ _)
    (fun j => pow_le_pow_of_le_one h₀ h₁.le
      (le_trans (Nat.le_add_left j m) (show m+j < 2^(m+j) from Nat.lt_two_pow_self).le))
    (summable_geometric_of_lt_one h₀ h₁)

theorem positive_tail_diverges (m : ℕ) :
    Tendsto (fun r : ℝ => ∑' j : ℕ, r ^ (2 ^ (m + j))) (𝓝[<] 1) atTop := by
  rw [tendsto_atTop]
  intro b
  obtain ⟨k, hk⟩ := exists_nat_gt b
  have cont : Continuous (fun r : ℝ => ∑ j ∈ Finset.range k, r ^ (2 ^ (m + j))) := by
    fun_prop
  have close_limit : Tendsto (fun r : ℝ => ∑ j ∈ Finset.range k, r ^ (2 ^ (m+j)))
      (𝓝[<] 1) (𝓝 (k : ℝ)) := by
    simpa using (cont.tendsto 1).mono_left nhdsWithin_le_nhds
  have positive : ∀ᶠ r : ℝ in 𝓝[<] 1, 0 < r :=
    (eventually_gt_nhds (show (0:ℝ) < 1 by norm_num)).filter_mono nhdsWithin_le_nhds
  filter_upwards [close_limit.eventually (Ioi_mem_nhds hk), positive, self_mem_nhdsWithin] with r hr h₀ h₁
  exact hr.le.trans ((summable_tail h₀.le h₁ m).sum_le_tsum (Finset.range k)
    fun j _ => pow_nonneg h₀.le _)

private theorem dyadic_root_tail (ζ : ℂ) (m : ℕ) (hζ : ζ^(2^m)=1) (r : ℝ) (j : ℕ) :
    ((r : ℂ)*ζ)^(2^(m+j)) = (↑(r^(2^(m+j))) : ℂ) := by
  have unit : ζ^(2^(m+j)) = 1 := by
    rw [pow_add, pow_mul, hζ, one_pow]
  rw [mul_pow, unit, mul_one, Complex.ofReal_pow]

/-- The real part of the full lacunary series diverges radially at each dyadic root. -/
theorem dyadic_radial_divergence (ζ : ℂ) (m : ℕ) (hζ : ζ^(2^m)=1) :
    Tendsto (fun r : ℝ => (∑' j : ℕ, ((r : ℂ)*ζ)^(2^j)).re) (𝓝[<] 1) atTop := by
  let p := fun r : ℝ => (∑ j ∈ Finset.range m, ((r : ℂ)*ζ)^(2^j)).re
  have cont : Continuous p := by dsimp [p]; fun_prop
  have hp : Tendsto p (𝓝[<] 1) (𝓝 (p 1)) := (cont.tendsto 1).mono_left nhdsWithin_le_nhds
  have limits := hp.add_atTop (positive_tail_diverges m)
  apply limits.congr'
  have positive : ∀ᶠ r : ℝ in 𝓝[<] 1, 0 < r :=
    (eventually_gt_nhds (show (0:ℝ) < 1 by norm_num)).filter_mono nhdsWithin_le_nhds
  filter_upwards [positive, self_mem_nhdsWithin] with r h₀ h₁
  let f := fun j : ℕ => ((r : ℂ)*ζ)^(2^j)
  have eq_tail : (fun j => f (j+m)) = (fun j : ℕ => (↑(r^(2^(m+j))) : ℂ)) := by
    funext j
    simpa [f, Nat.add_comm j m] using dyadic_root_tail ζ m hζ r j
  have tail : Summable (fun j => f (j+m)) := by
    rw [eq_tail]
    exact Complex.summable_ofReal.mpr (summable_tail h₀.le h₁ m)
  have full : Summable f := (summable_nat_add_iff m).mp tail
  change p r + (∑' j : ℕ, r ^ 2 ^ (m+j)) = (∑' j, f j).re
  rw [← full.sum_add_tsum_nat_add m, eq_tail, ← Complex.ofReal_tsum, Complex.add_re, Complex.ofReal_re]

#check @dyadic_radial_divergence
#print axioms dyadic_radial_divergence

end IndependentStage56
