import DSide
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
def missing (f : List Ed) : List Ed → Nat
  | [] => 0
  | z::e => (if z ∈ f then 0 else 1) + missing f e

theorem missBound (f e : List Ed) : missing f e ≤ e.length := by
  induction e with
  | nil => exact Nat.le_refl 0
  | cons z e ih =>
    rw [missing,List.length_cons]
    split <;> omega

theorem missCommon (f e : List Ed) (h : missing f e < e.length) :
    ∃ z, z ∈ e ∧ z ∈ f := by
  induction e with
  | nil => simp at h
  | cons z e ih =>
    by_cases hz : z ∈ f
    · exact ⟨z,List.mem_cons_self ..,hz⟩
    · rw [missing,if_neg hz,List.length_cons] at h
      obtain ⟨w,hw,hf⟩ := ih (by omega)
      exact ⟨w,List.mem_cons_of_mem _ hw,hf⟩

theorem width (ds : List Int) (R C : Region) (e : List Ed) (h : real R C ds e) :
    e.length=2*ds.length := by
  induction ds generalizing R C e with
  | nil => rw [real] at h; subst e; rfl
  | cons d ds ih =>
    rw [real] at h
    obtain ⟨x,y,t,_,rfl,H⟩ := h
    have ht := ih _ _ _ H
    simp only [pair,List.length_cons]
    omega


end DeficitTwoFull
