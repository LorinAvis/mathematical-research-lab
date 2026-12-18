import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Chord68

theorem pivot_cost (x e q r y z i : ℝ) :
    x*e-e*(q-r)-e*(y-q-z-i)=e*(x-y+r+z+i) := by
  ring

theorem pivot_bound (x e q r y z i a M : ℝ) (he : 0 ≤ e) (ha : 0 ≤ a)
    (h : x-y+r+z+i ≤ M) :
    a*(x*e-e*(q-r)-e*(y-q-z-i)) ≤ a*e*M := by
  rw [pivot_cost, ← mul_assoc]
  exact mul_le_mul_of_nonneg_left h (mul_nonneg ha he)

theorem index_sum (i r u d q' : ℝ) (hd : d=i+r) (hq : q'=u-i-r) :
    i*(i+1)/2+r*(2*u-r+1)/2=d*(d+1)/2+r*q' := by
  rw [hd, hq]
  ring

theorem moment_cancel (a p x d r q' W J : ℝ) (hp : p=x+d) :
    a*p^2/2-(a*x^2/2+a*x*d+a*(d*(d+1)/2+r*q'-W)-a*r*q'-J)
      = a*W-a*d/2+J := by
  rw [hp]
  ring

theorem tail_heights (r n v : ℝ) :
    r*(n-r)+r*(r+1)/2-v=r*n-r^2/2+r/2-v := by
  ring

theorem chord_budget (t s δ G E : ℝ) (ht : 0 ≤ t) (hs : 1-δ ≤ s)
    (h : s*t-t^2/2+t/2-E ≤ G) :
    (3/2-δ)*t-t^2/2-E ≤ G := by
  linarith [mul_le_mul_of_nonneg_right hs ht]

theorem slope_budget (t S G δ E : ℝ) (ht : 0 < t) (h : G ≤ t*S+t^2/2)
    (hg : (3/2-δ)*t-t^2/2-E ≤ G) :
    3/2-δ-t-E/t ≤ S := by
  rw [sub_le_comm, le_div_iff₀ ht]
  linarith

theorem gap_budget (t S δ g E : ℝ) (ht : 0 < t) (h : t*S-t^2/2-E ≤ g)
    (hs : 3/2-δ ≤ S) :
    9/8-(t-3/2)^2/2-t*δ-E ≤ g := by
  linarith [mul_le_mul_of_nonneg_left hs ht.le]

theorem transfer_liminf (G : ℕ → ℝ → ℝ) (S : ℕ → ℝ)
    (h : ∀ t : ℝ, 0 < t → t < 1/100 → ∀ ε : ℝ, 0 < ε →
      ∃ n₀ : ℕ, ∀ n ≥ n₀, 3*t/2-t^2/2-ε ≤ G n t ∧ G n t-ε ≤ t*S n+t^2/2) :
    ∀ δ : ℝ, 0 < δ → ∃ n₀ : ℕ, ∀ n ≥ n₀, 3/2-δ ≤ S n := by
  intro δ hδ
  let t : ℝ := min (δ/2) (1/200)
  have ht : 0 < t := lt_min (by linarith) (by norm_num)
  have hb : t < 1/100 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hd : t ≤ δ/2 := min_le_left _ _
  have he : 0 < δ*t/4 := div_pos (mul_pos hδ ht) (by norm_num)
  obtain ⟨n₀, hh⟩ := h t ht hb _ he
  refine ⟨n₀, ?_⟩
  intro n hn
  obtain ⟨h1,h2⟩ := hh n hn
  apply le_of_mul_le_mul_left _ ht
  linarith only [h1,h2, mul_le_mul_of_nonneg_left hd ht.le]

theorem gap_liminf (S g : ℕ → ℝ)
    (h : ∀ ε : ℝ, 0 < ε → ∃ n₀ : ℕ, ∀ n ≥ n₀,
          3/2-ε ≤ S n ∧ 3*S n/2-9/8-ε ≤ g n) :
    ∀ δ : ℝ, 0 < δ → ∃ n₀ : ℕ, ∀ n ≥ n₀, 9/8-δ ≤ g n := by
  intro δ hδ
  obtain ⟨n₀,hh⟩ := h (δ/3) (by linarith)
  refine ⟨n₀, ?_⟩
  intro n hn
  obtain ⟨h1,h2⟩ := hh n hn
  linarith

end Chord68
