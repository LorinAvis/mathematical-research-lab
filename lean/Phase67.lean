import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Phase67

theorem square_gap (h t : ℝ) :
    h*t - t^2/2 = h^2/2 - (t-h)^2/2 := by
  ring

theorem cross_depth {A C u v d e : ℝ}
    (ha : A ≤ u+d/2) (hc : v-d/2 ≤ C) (hb : C ≤ A+e) :
    v ≤ u+d+e := by
  linarith

theorem persist_left {u v h ε d e : ℝ} (hv : h+ε ≤ v)
    (hb : v ≤ u+d+e) (hd : d ≤ ε/2) (he : e ≤ ε/6) :
    h+ε/3 ≤ u := by
  linarith

theorem persist_right {u v h ε d e : ℝ} (hu : u ≤ h-ε)
    (hb : v ≤ u+d+e) (hd : d ≤ ε/2) (he : e ≤ ε/6) :
    v ≤ h-ε/3 := by
  linarith

theorem predecessor_one {x y r : ℝ} (ha : x ≤ y) (hb : y+(r-1)^2/4 ≤ x) :
    r = 1 ∧ y = x := by
  have hz : (r-1)^2 = 0 := by linarith [sq_nonneg (r-1)]
  have hr := sq_eq_zero_iff.mp hz
  constructor <;> linarith

def Back (f : ℝ → ℝ) := ∀ x : ℝ, ∃ r : ℝ, 0 ≤ r ∧ f (x-r)+(r-1)^2/4 ≤ f x

theorem forward {f : ℝ → ℝ} {w : ℝ} (hf : ∀ x, f (x+w) ≤ f x) (x : ℝ) (n : ℕ) :
    f (x+n*w) ≤ f x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul, ← add_assoc]
    exact (hf _).trans ih

theorem minimum_left {f : ℝ → ℝ} {w : ℝ} (hc : Continuous f) (hw : 0 < w)
    (hf : ∀ x, f (x+w) ≤ f x) (T : ℝ) :
    ∃ t ≤ T, ∀ x ≤ T, f t ≤ f x := by
  obtain ⟨t, ht, hm⟩ := isCompact_Icc.exists_isMinOn
    (Set.nonempty_Icc.mpr (show T-w ≤ T by linarith)) hc.continuousOn
  refine ⟨t, ht.2, ?_⟩
  intro x hx
  let n := ⌊(T-x)/w⌋₊
  have h1 : (n:ℝ)*w ≤ T-x :=
    (le_div_iff₀ hw).mp (Nat.floor_le (div_nonneg (sub_nonneg.mpr hx) hw.le))
  have h2 : T-x < ((n:ℝ)+1)*w :=
    (div_lt_iff₀ hw).mp (Nat.lt_floor_add_one _)
  have h3 : x+n*w ∈ Set.Icc (T-w) T := by constructor <;> linarith
  exact (hm h3).trans (forward hf x n)

theorem propagate {f : ℝ → ℝ} {T t : ℝ} (hb : Back f) (ht : t ≤ T)
    (hm : ∀ x ≤ T, f t ≤ f x) (j : ℕ) :
    f (t-j) = f t := by
  induction j with
  | zero => simp
  | succ j ih =>
    obtain ⟨r, hr, h⟩ := hb (t-j)
    have h0 : (0:ℝ) ≤ j := Nat.cast_nonneg _
    have hp := (predecessor_one (ih.le.trans (hm (t-j-r) (by linarith))) h)
    rw [Nat.cast_succ, ← sub_sub, ← hp.1, hp.2, ih]

def Offsets (w : ℝ) : Set ℝ := {s | ∃ n j : ℕ, s = n*w-j}

theorem rigid {f : ℝ → ℝ} {w : ℝ} (hc : Continuous f) (hw : 0 < w)
    (hf : ∀ x, f (x+w) ≤ f x) (hb : Back f) (hd : Dense (Offsets w))
    (x y : ℝ) : f x = f y := by
  obtain ⟨t, ht, hm⟩ := minimum_left hc hw hf (max x y)
  have hu : ∀ z : ℝ, f z ≤ f t := by
    have hs : Offsets w ⊆ {s : ℝ | f (t+s) ≤ f t} := by
      rintro _ ⟨n, j, rfl⟩
      change f (t + (n*w-j)) ≤ f t
      rw [show t + (n*w-j) = (t-j)+n*w by ring]
      exact (forward hf _ n).trans (propagate hb ht hm j).le
    have hcl : IsClosed {s : ℝ | f (t+s) ≤ f t} :=
      isClosed_le (hc.comp (continuous_const.add continuous_id)) continuous_const
    intro z
    have hz : f (t+(z-t)) ≤ f t := closure_minimal hs hcl (hd (z-t))
    rwa [show t+(z-t)=z by ring] at hz
  exact (hu x).antisymm (hm x (le_max_left _ _)) |>.trans
    ((hm y (le_max_right _ _)).antisymm (hu y))

theorem packet {a c z : ℝ} (hz : z^2 = a*c) (q : ℝ) :
    (a*q-z)^2 = a^2*q^2+a*c-2*a*q*z := by
  rw [← hz]
  ring

theorem tariff (u : ℝ) : (1-u)+3*u/4=(2-u/2)/2 := by
  ring

theorem refund (γ τ ε : ℝ) : -(γ-τ-ε)-τ = -γ+ε := by
  ring

end Phase67
